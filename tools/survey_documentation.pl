#!/usr/bin/env perl
# survey_documentation.pl - find every function of a set of PDL distributions from their
# source trees, without building them, and record how well each one is documented.
#
#   perl tools/survey_documentation.pl CLONE_DIR OUT.json [results/repositories.tsv]
#
# For each repository under CLONE_DIR (with a list: those it calls active, so that clones
# left from an earlier run do not count):
#   1. .pd files are run through PDL::PP, which writes the .pm with its POD.  Nothing is
#      compiled, so the C libraries that a distribution wraps are not needed.  A .pd that
#      cannot be processed (it runs a missing program, say) is read as text instead, and
#      named under "pd_failed".
#   2. PDL::Doc's own parser reads every .pm and .pod: this is what pdldoc would show.
#   3. What PDL::Doc does not list is looked for in the rest of the POD (=head2, =head3 and
#      =item) and in the "sub" lines, so functions outside its conventions appear too.
#
# Every function gets a "source": pdldoc (listed by PDL::Doc, with a =for ref line),
# pdldoc-noref (listed, without one), pod (described elsewhere in the POD), or
# code (a public sub with no POD).
#
# Step 1 runs Perl code from the repositories: use it on repositories you trust.
# Needs PDL 2.106 or later, installed.
use strict;
use warnings;
use Cwd qw(abs_path);
use File::Find;
use File::Copy qw(copy);
use File::Path qw(make_path);
use File::Temp qw(tempdir);
use File::Basename qw(dirname basename);
use JSON::PP;
use POSIX qw(strftime);
use PDL ();
use PDL::Doc;

my ($clones, $out, $list) = @ARGV;
die "usage: $0 CLONE_DIR OUT.json [repositories.tsv]\n" if !defined $out or !-d $clones;
$clones = abs_path($clones);
my $tmp = tempdir(CLEANUP => 1);
my $SKIP = qr{(?:^|/)(?:\.git|t|xt|inc|blib|examples?|local|dot-git|share|maint)(?:/|$)};
my $PP_TIMEOUT = 60;    # seconds for one .pd
my %RANK = (pdldoc => 0, 'pdldoc-noref' => 1, pod => 2, code => 3);

my %active;
if (defined $list) {
  open my $l, '<', $list or die "$list: $!\n";
  m{^[^#\t]*/([^/\t]+)\tactive$} and $active{$1} = 1 while <$l>;
  die "$list names no active repository\n" if !%active;
}
my (%repos, @functions);
opendir my $dh, $clones or die "$clones: $!\n";
for my $repo (sort { lc $a cmp lc $b } grep { !/^\./ && -d "$clones/$_" && (!%active || $active{$_}) } readdir $dh) {
  my ($info, $funcs) = survey(abs_path("$clones/$repo"), $repo);
  next if !$info;
  $repos{$repo} = $info;
  push @functions, @$funcs;
  printf STDERR "%-34s %4d functions\n", $repo, scalar @$funcs;
}
open my $fh, '>', $out or die "$out: $!\n";
print $fh JSON::PP->new->utf8->canonical->indent->indent_length(1)->space_after->encode({
  generated    => strftime('%Y-%m-%dT%H:%M:%SZ', gmtime),
  pdl_version  => "$PDL::VERSION",
  repositories => \%repos,
  functions    => \@functions,
});
close $fh or die "$out: $!\n";

sub slurp { open my $f, '<', $_[0] or return ''; local $/; scalar <$f> // '' }

sub survey {
  my ($dir, $repo) = @_;
  my (@pm, @pd, @build);
  find({ no_chdir => 1, wanted => sub {
    my $rel = substr $File::Find::name, length($dir) + 1 > length $File::Find::name ? length $dir : length($dir) + 1;
    if ($rel =~ $SKIP) { $File::Find::prune = 1 if -d; return }
    return if !-f or -l;
    push @pm, $rel    if /\.(?:pm|pod)$/;
    push @pd, $rel    if /\.pd$/;
    push @build, $rel if m{(?:^|/)(?:Makefile\.PL|Build\.PL|dist\.ini)$};
  } }, $dir);
  return if !@build;    # not a Perl distribution
  my $build = join "\n", map { s/^\s*#.*//gmr } map slurp("$dir/$_"), @build;
  my %info = (
    commit   => scalar(qx{git -C "$dir" rev-parse HEAD 2>/dev/null}) =~ s/\s//gr,
    date     => scalar(qx{git -C "$dir" log -1 --format=%cs 2>/dev/null}) =~ s/\s//gr,
    hook     => join('+', ($build =~ /\bpdlpp_postamble/ ? 'pdlpp_postamble' : ()),
                          ($build =~ /\b(?:pdldoc_add|doc_distro)\b/ ? 'pdldoc_add' : ())),
    issue_notify => -f "$dir/.github/workflows/issue-notify.yml" ? JSON::PP::true : JSON::PP::false,
    modules  => 0,
    pd_files => scalar @pd,
  );
  my (%f, @failed);
  for my $file (sort @pm) { read_module($repo, $file, slurp("$dir/$file"), \%f, \%info) }
  for my $file (sort @pd) {
    my $text = pp_generated_pm($dir, $file, $build);
    if (defined $text) { read_module($repo, $file, $text, \%f, \%info) }
    else {
      push @failed, $file;
      read_module($repo, $file, pod_from_pp_defs(slurp("$dir/$file"), $build, $file), \%f, \%info);
    }
  }
  $info{pd_failed} = \@failed if @failed;
  my @f = map $f{$_}, sort keys %f;
  $info{functions}{$_->{source}}++ for @f;
  (\%info, \@f);
}

sub module_of_pd {
  my ($file, $text, $build) = @_;
  return $1 =~ s{/}{::}gr if $file =~ m{^lib/(.+)\.pd$};
  return $1 if $text =~ /^=head1\s+NAME\s+([A-Za-z_][\w:]+)/m;
  return $1 if $build =~ /\Q${\basename($file)}\E["']?\s*,[^\]]*?\b(PDL::[\w:]+)/s;
  'PDL::' . ucfirst basename($file, '.pd');
}

# For a .pd that PDL::PP could not process here: its literal POD, plus a =head2 for each
# pp_def with the "=for ref" text found in it.  Definitions made in loops are missed.
sub pod_from_pp_defs {
  my ($text, $build, $file) = @_;
  my $mod = module_of_pd($file, $text, $build);
  my $pod = '';
  my @chunk = split /^[ \t]*pp_def\b/m, $text;
  my $rest = shift(@chunk) // '';
  for (@chunk) {
    $rest .= "\n\n$1" if /^(=head[12]\b.*)/ms;    # POD that follows the definition
    my ($name) = /^\s*\(?\s*["']([A-Za-z]\w*)["']/ or next;
    my ($ref) = /^=for\s+ref\s*\n\s*(\S.*?)\n\s*\n/ms;
    $pod .= "=head2 $name\n\n" . (defined $ref ? "=for ref\n\n$ref\n\n" : '');
  }
  "=head1 NAME\n\n$mod\n\n=head1 FUNCTIONS\n\n$pod=head1 OTHER\n\n=cut\n\n$rest";
}

# Run one .pd through PDL::PP in a scratch copy of its distribution; return the .pm text.
sub pp_generated_pm {
  my ($dir, $file, $build) = @_;
  my $work = "$tmp/work";
  system 'rm', '-rf', $work;
  system 'cp', '-R', $dir, $work and return;
  my $text = slurp("$dir/$file");
  my $mod = module_of_pd($file, $text, $build);
  # a .pd of the "lib" layout is run from the top, the others from their own directory
  my ($cwd, $arg) = $file =~ m{^lib/} ? ($work, $file) : ($work . '/' . dirname($file), basename($file));
  my $argbase = $arg =~ s/\.pd$//r;
  my $pid = fork // return;
  if (!$pid) {
    chdir $cwd or POSIX::_exit(1);
    open STDIN, '<', '/dev/null'; open STDOUT, '>', "$tmp/pp.log"; open STDERR, '>&', \*STDOUT;
    alarm $PP_TIMEOUT;    # kept across exec
    exec $^X, (map "-I$_", @INC), "-I$work", "-I$work/lib", '-MPDL::PP=' . join(',', $mod, $mod, $argbase, '', ''), $arg
      or POSIX::_exit(1);
  }
  waitpid $pid, 0;
  my $pm = "$cwd/$argbase.pm";
  if ($? or !-f $pm) {
    my ($why) = grep /\S/ && !/^\s*(?:Warning|Use of)/, split /\n/, slurp("$tmp/pp.log");
    $why //= $? & 127 ? "stopped by signal " . ($? & 127) : undef;
    warn "  $file: PDL::PP wrote no .pm: ", ($why // 'no message') =~ s{ \(you may need.*}{}r, "\n";
    return;
  }
  slurp($pm);
}

sub squash { my $t = shift // ''; $t =~ s/\s+/ /g; $t =~ s/^ | $//g; $t }

# C<x>, L<text|target> and the like -> plain text
sub plain {
  my $t = shift // '';
  1 while $t =~ s/L<(?:([^|<>]*)\|)?([^<>]*)>/defined $1 ? $1 : $2/ge
       or $t =~ s/[A-Z]<<+\s+(.*?)\s+>>+/$1/g
       or $t =~ s/[BCFISXZ]<([^<>]*)>/$1/g;
  $t =~ s/E<lt>/</g; $t =~ s/E<gt>/>/g;
  squash($t);
}

sub first_sentence {
  my $t = plain(shift);
  $t = $1 if $t =~ /^(.{12,}?[.!?])(?=\s+[A-Z(])/;
  length $t > 300 ? substr($t, 0, 297) . '...' : $t;
}

# Add the functions of one module's text to %$found (key: module, name).
sub read_module {
  my ($repo, $file, $text, $found, $info) = @_;
  my ($module) = $text =~ /^=head1\s+NAME\s+(?:[A-Z]<)?([A-Za-z_][\w:]*)/m;
  ($module) = $text =~ /^\s*package\s+([\w:]+)/m if !defined $module;
  return if !defined $module;
  $info->{modules}++;
  my $add = sub {
    my ($name, %v) = @_;
    # a module's POD can be in a separate .pod: keep the better documented of the two
    my $old = $found->{"$module\0$name"};
    return if $old && $RANK{ $old->{source} } <= $RANK{ $v{source} };
    $found->{"$module\0$name"} = { name => $name, module => $module, repo => $repo, file => $file, %v };
  };

  # --- 2. what PDL::Doc finds
  my $syms = do { local $SIG{__WARN__} = sub {}; eval { PDL::Doc::scantext($text, $file) } } || {};
  my $desc = pod_descriptions($text);
  for my $name (sort keys %$syms) {
    for my $v (values %{ $syms->{$name} }) {
      next if ($v->{Ref} // '') =~ /^(?:Module|Manual|Script):/;
      if ($name !~ /^\w[\w:]*$/) {    # part of an argument list, see "Odd names" in the report
        push @{ $info->{odd_names} }, $name;
        next;
      }
      my $to = $v->{Crossref};
      my $ref = squash($v->{Ref} // (defined $to ? $syms->{$to}{ $v->{Module} // '' }{Ref} : undef));
      my $sig = squash($v->{Sig});
      $add->($name,
        source => length $ref ? 'pdldoc' : 'pdldoc-noref',
        ref    => length $ref ? $ref : first_sentence(($desc->{$name} // $desc->{ $to // '' } // {})->{text}),
        (length $sig ? (signature => $sig) : ()),
        (defined $v->{Usage} ? (usage => $v->{Usage} =~ s/^\s+|\s+$//gr) : ()),
        (defined $to ? (alias_of => $to) : ()));
    }
  }

  # --- 3. the rest: other POD, then undocumented public subs.  Only names that the code
  # really defines or exports count, so that ordinary headings are not taken for functions.
  my $code = $text =~ s/^=[a-zA-Z].*?(?:^=cut\b[^\n]*\n|\z)//gmsr;
  $code =~ s{^__(?:END|DATA)__\n.*}{}ms;
  my %sub = map +($_ => 1), $code =~ /^[ \t]*sub\s+([A-Za-z]\w*)\b/gm;
  $sub{$_} = 1 for map { grep /^[A-Za-z]\w*$/, split ' ', $_ } $code =~ /\@EXPORT(?:_OK)?\s*=\s*qw\s*[(\[{\/]([^)\]}\/]*)/g;
  for my $name (sort keys %sub) {
    next if $name =~ /^(?:[A-Z][A-Z_0-9]*|import|unimport|bootstrap|[A-Z][A-Z0-9]+_\w+)$/;    # DESTROY, constants ...
    next if $file =~ /\.pod$/;
    my $d = $desc->{$name};
    $add->($name, source => $d ? 'pod' : 'code', ref => $d ? first_sentence($d->{text}) : '',
      ($d && $d->{heading} =~ /[(\$\@%]/ ? (usage => $d->{heading}) : ()));
  }
}

# name => { heading, text } for each =head2/=head3/=head4/=item that starts with a name
sub pod_descriptions {
  my ($text) = @_;
  my (%d, @cur, $format);
  my $in_pod = 0;
  for my $para (split /\n[ \t]*\n+/, $text) {
    $para =~ s/^\n+//;
    if ($para =~ /^=cut\b/) { $in_pod = 0; @cur = (); next }
    if ($para =~ /^=(head[1-4]|item|begin|for|over|back|end|pod|encoding)\b[ \t]*(.*)/s) {
      my ($cmd, $rest) = ($1, plain($2));
      $in_pod = 1;
      next if $cmd =~ /^(?:for|over|begin|end|pod|encoding)$/;
      if ($cmd eq 'back') { @cur = (); next }
      @cur = () if $cmd ne 'item' or !@cur or grep length $d{$_}{text}, @cur;
      next if $cmd eq 'head1';
      # "$x->name(...)", "PDL::X->name(...)", "$r = name(...)", "name, other"
      my $h = $rest =~ s/^(?:my\s+)?[\$\@%(][^=]*=\s*//r;
      $h =~ s/^(?:[\$\w:]+->)//;
      my @names = grep defined, map { /^\s*([A-Za-z]\w*)\s*$/ ? $1 : undef } split /,/, $h =~ s/\s*[(\[{].*//sr;
      for my $n (@names) { next if $d{$n}; $d{$n} = { heading => $rest, text => '' }; push @cur, $n }
      next;
    }
    next if !$in_pod or !@cur or $para =~ /^[ \t]/;
    for my $n (@cur) { $d{$n}{text} = $para if !length $d{$n}{text} }
  }
  \%d;
}
