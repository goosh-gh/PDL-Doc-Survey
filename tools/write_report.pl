#!/usr/bin/env perl
# write_report.pl - turn the survey's JSON into a Markdown report.
#
#   perl tools/write_report.pl results/functions.json results/repositories.tsv \
#        [results/commits_after_tag.json] [CLONE_DIR/devops/data/project.yml] > results/REPORT.md
#
# Also prints a short summary to standard error, for the terminal.
use strict;
use warnings;
use JSON::PP;

my ($json, $list, @more) = @ARGV;
die "usage: $0 functions.json repositories.tsv [commits_after_tag.json] [project.yml]\n" if !defined $list;
my ($after_tag) = grep /\.json$/, @more;
my ($project)   = grep /\.yml$/, @more;
my $SUBJECTS = 5;    # commits shown for each repository in the table; the JSON has them all
sub slurp { open my $f, '<', $_[0] or die "$_[0]: $!\n"; local $/; <$f> }
my $j = decode_json(slurp($json));
binmode STDOUT, ':encoding(UTF-8)';
my $R = $j->{repositories};
my @note = map { /^#\s*(.*)/ ? $1 : () } split /\n/, slurp($list);
# Not expected to have functions in pdldoc, so left out of the lists about it.
my %NO_DOCS = (
  'PDL-Filter'  => 'unfinished code',
  'PDL-Perldl2' => 'a shell',
  'PDLx-FFI'    => 'a stub',
);
my @src = qw(pdldoc pdldoc-noref pod code);
my %n; $n{ $_->{source} }++ for @{ $j->{functions} };
sub n { my ($r, @s) = @_; my $t = 0; $t += $R->{$r}{functions}{$_} // 0 for @s; $t }
my %count;
sub section { my ($title, $text, @names) = @_;
  $count{$title} = @names;
  print "## $title (", scalar @names, ")\n\n$text\n\n", (@names ? join(', ', @names) : 'None.'), "\n\n" }

my @all  = sort { lc $a cmp lc $b } keys %$R;
my @dist = grep !/^Alien-/ && ($R->{$_}{modules} || $R->{$_}{pd_files}), @all;
my @pdl  = grep $_ eq 'pdl' || /^(?:PDL|pdl)/ || $_ eq 'perl5-PGPLOT', @dist;
my @left = grep $NO_DOCS{$_}, @pdl, grep /^PDLx-/, @all;
@pdl = grep !$NO_DOCS{$_}, @pdl;

print "# Survey of the PDLPorters repositories\n\n";
print "Made ", substr($j->{generated}, 0, 10), " by `run_survey.sh` with PDL $j->{pdl_version}. It reads the default branch of each repository on GitHub, not the releases on CPAN.",
  (@note ? ' ' . join(' ', @note) : ''), "\n\n";
print "- [Commits after the latest tag](#commits-after-the-latest-tag)\n" if defined $after_tag;
print "- [Function documentation](#function-documentation)\n\n";

my (@ahead, @even, @tagged, @unread, @other);
if (defined $after_tag) {
  my $T = decode_json(slurp($after_tag));
  my $S = $T->{repositories};
  for (sort { lc $a cmp lc $b } keys %$S) {
    my $r = $S->{$_};
    push @{ !$r->{head} ? \@unread : !defined $r->{tag} && !$r->{distribution} ? \@other : $r->{count} ? \@ahead : \@even }, $_;
  }
  my %last = map +($_ => (grep !$_->{skipped}, @{ $S->{$_}{commits} })[0]{date}), @ahead;
  @ahead = sort { $last{$b} cmp $last{$a} || $S->{$b}{count} <=> $S->{$a}{count} || lc $a cmp lc $b } @ahead;
  @tagged = grep defined $S->{$_}{tag}, @ahead;
  my $text = sub { my $t = shift; $t =~ s/&/&amp;/g; $t =~ s/</&lt;/g; $t =~ s/([\\`*_\[\]|~])/\\$1/g; $t };
  print "## Commits after the latest tag\n\n",
    "Counted ", substr($T->{generated}, 0, 10), " on the default branch of all ", scalar keys %$S, " active repositories, those without functions included. ",
    "The latest tag is the nearest one in the history of the branch (`git describe --tags --abbrev=0`). ",
    "Where there is no tag, all the commits count. Tags were not compared with the releases on CPAN, so a release made without a tag is not seen here.\n\n",
    "Commits that change only CI files (`.github/` and the like) are not counted, nor are merges (the commits they bring in are) and commits that change no file; the column \"Not counted\" has their number. ",
    "Each count links to the commits on GitHub, where all of them are shown. The last column has the newest $SUBJECTS of the counted ones; `results/commits_after_tag.json` has every commit. The repositories with the latest commits come first.\n\n",
    "| Repository | Last commit | Latest tag | Tag date | Commits after it | Not counted | Newest commits |\n|---|---|---|---|---:|---:|---|\n";
  for (@ahead) {
    my $r = $S->{$_};
    my @c = grep !$_->{skipped}, @{ $r->{commits} };
    my $left = @c - $SUBJECTS;
    print "| [$_]($r->{url}) | $last{$_} | ", (defined $r->{tag} ? $text->($r->{tag}) . " | $r->{tag_date}" : 'none | -'),
      " | [", scalar @c, "]($r->{url}/", (defined $r->{tag} ? "compare/$r->{tag}...HEAD" : 'commits/HEAD'), ") | ", @{ $r->{commits} } - @c, " | ",
      join('<br>', (map $text->($_->{subject}), @c[0 .. ($left > 0 ? $SUBJECTS : @c) - 1]), $left > 0 ? "and $left more" : ()), " |\n";
  }
  print "\nNothing to count after the latest tag (", scalar @even, "): ",
    join(', ', map { my $n = @{ $S->{$_}{commits} }; "$_ " . $text->($S->{$_}{tag} // 'without a tag') . ($n ? " ($n not counted)" : '') } @even) || 'none', "\n\n";
  print "No tag, and no `Makefile.PL`, `Build.PL` or `dist.ini` (", scalar @other, "): ", join(', ', @other), "\n\n" if @other;
  print "History not readable (", scalar @unread, "): ", join(', ', @unread), "\n\n" if @unread;
}
print "## Function documentation\n\n";
print "From ", scalar @all, " repositories. The lists show whether a description exists, not whether it is correct.\n\n";
print "| Functions | Count | Meaning |\n|---|---:|---|\n";
my %mean = (
  'pdldoc'       => 'pdldoc lists it with a description (`=for ref`)',
  'pdldoc-noref' => 'pdldoc lists it without a description; the first sentence of its POD is used here',
  'pod'          => 'has POD, but outside the headings pdldoc reads',
  'code'         => 'public sub or export with no POD of its own; includes internal helpers',
);
print "| $_ | ", $n{$_} // 0, " | $mean{$_} |\n" for @src;
print "| total | ", scalar @{ $j->{functions} }, " | |\n\n";

print 'Not in the first three lists: ', join(', ', map "$_ ($NO_DOCS{$_})", sort keys %{{ map +($_ => 1), @left }}), ".\n\n" if @left;
section('No pdldoc hook', 'No `pdlpp_postamble` or `pdldoc_add` in the build files, so installing them adds nothing to pdldoc.', grep !$R->{$_}{hook}, @pdl);
section('Hook present, no function listed', 'pdldoc reads `=head2` under `=head1 FUNCTIONS`, `METHODS`, `CONSTRUCTORS` or `OPERATORS`, and found none.',
  grep $R->{$_}{hook} && !n($_, qw(pdldoc pdldoc-noref)) && !$R->{$_}{pd_failed}, @pdl);
section('Functions listed, none with a description', 'None of the functions that pdldoc lists has a `=for ref`. pdldoc does not read a `=for ref` that is under any other `=head1` than those four.',
  grep n($_, 'pdldoc-noref') && !n($_, 'pdldoc'), @pdl);
my @odd = grep $R->{$_}{odd_names}, @all;
section('Odd names', 'PDL::Doc splits `=head2 f($x, $y)` at the comma before it removes the parentheses, so `$y)` becomes another name of `f`. These are left out of the JSON.',
  map { my $r = $_; "$r: " . join ' ', map "`$_`", @{ $R->{$r}{odd_names} } } @odd);
section('.pd files read as text', '`PDL::PP` could not process them here, so functions that they define in loops may be missing.',
  map { my $r = $_; map "$r `$_`", @{ $R->{$r}{pd_failed} } } grep $R->{$_}{pd_failed}, @all);
section('No issue-notify.yml', 'No `.github/workflows/issue-notify.yml`.', grep !$R->{$_}{issue_notify}, @all);
if (defined $project and -f $project) {
  my %in = map +(lc $_ => 1), slurp($project) =~ m{github\.com/PDLPorters/([\w.-]+)}g;
  section('Not in devops data/project.yml', 'No entry with a PDLPorters URL.', grep !$in{lc $_}, @all);
}
print "## All repositories\n\n| Repository | Commit | Date | Hook | ", join(' | ', @src), " |\n|---|---|---|---|---:|---:|---:|---:|\n";
print "| $_ | ", substr($R->{$_}{commit}, 0, 7), " | $R->{$_}{date} | ", $R->{$_}{hook} || '-', " | ",
  join(' | ', do { my $r = $_; map n($r, $_), @src }), " |\n" for @all;

# --- summary for the terminal
my %status;
/^[^#\t]+\t(\w+)/ and $status{$1}++ for split /\n/, slurp($list);
my $left_out = join ', ', map "$status{$_} $_", grep $status{$_}, qw(archived other);
print STDERR "\n", scalar @all, " repositories surveyed, of ", $status{active} // 0, " active",
  ($left_out ? " (left out: $left_out)" : ''), "\n";
printf STDERR "%d functions\n", scalar @{ $j->{functions} };
printf STDERR "  %5d %s\n", $n{$_} // 0, $_ for @src;
print STDERR "Repositories by finding\n";
printf STDERR "  %5d %s\n", $count{$_}, $_
  for 'No pdldoc hook', 'Hook present, no function listed', 'Functions listed, none with a description', 'No issue-notify.yml';
printf STDERR "%d .pd files read as text\n", $count{'.pd files read as text'};
printf STDERR "Commits after the latest tag, without CI-only ones and merges\n  %5d repositories with some\n  %5d without a tag, all commits counted\n  %5d with none\n%s",
  scalar @tagged, @ahead - @tagged, scalar @even, @unread ? sprintf("  %5d not readable\n", scalar @unread) : '' if defined $after_tag;
print STDERR "\n";
