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

print "# Survey of PDL function documentation\n\n";
print "Made ", substr($j->{generated}, 0, 10), " by `run_survey.sh` with PDL $j->{pdl_version}, from ", scalar @all, " repositories.",
  (@note ? ' ' . join(' ', @note) : ''), "\n\n";
print "The survey reads the default branch of each repository on GitHub, not the releases on CPAN. It shows whether a description exists, not whether it is correct.\n\n";
print "For what has been committed since the last release, see [Commits after the latest tag](#commits-after-the-latest-tag).\n\n" if defined $after_tag;
print "| Functions | Count | Meaning |\n|---|---:|---|\n";
my %mean = (
  'pdldoc'       => 'pdldoc lists it with a description (`=for ref`)',
  'pdldoc-noref' => 'pdldoc lists it without a description; the first sentence of its POD is used here',
  'pod'          => 'has POD, but outside the headings pdldoc reads',
  'code'         => 'public sub or export with no POD of its own; includes internal helpers',
);
print "| $_ | ", $n{$_} // 0, " | $mean{$_} |\n" for @src;
print "| total | ", scalar @{ $j->{functions} }, " | |\n\n";

section('No pdldoc hook', 'No `pdlpp_postamble` or `pdldoc_add` in the build files, so installing them adds nothing to pdldoc.', grep !$R->{$_}{hook}, @pdl);
section('Hook present, no function listed', 'pdldoc reads `=head2` under `=head1 FUNCTIONS`, `METHODS`, `CONSTRUCTORS` or `OPERATORS`, and found none.',
  grep $R->{$_}{hook} && !n($_, qw(pdldoc pdldoc-noref)) && !$R->{$_}{pd_failed}, @pdl);
section('Functions listed, none with a description', 'No `=for ref` line.',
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
my (@ahead, @even, @untagged, @unread);
if (defined $after_tag) {
  my $T = decode_json(slurp($after_tag));
  my $S = $T->{repositories};
  for (sort { lc $a cmp lc $b } keys %$S) {
    push @{ !$S->{$_}{head} ? \@unread : !defined $S->{$_}{tag} ? \@untagged : @{ $S->{$_}{commits} } ? \@ahead : \@even }, $_;
  }
  @ahead = sort { @{ $S->{$b}{commits} } <=> @{ $S->{$a}{commits} } || lc $a cmp lc $b } @ahead;
  my $text = sub { my $t = shift; $t =~ s/&/&amp;/g; $t =~ s/</&lt;/g; $t =~ s/([\\`*_\[\]|~])/\\$1/g; $t };
  print "## Commits after the latest tag\n\n",
    "Counted ", substr($T->{generated}, 0, 10), " on the default branch of all ", scalar keys %$S, " active repositories, those without functions included. ",
    "The latest tag is the nearest one in the history of the branch (`git describe --tags --abbrev=0`). Merge commits count. ",
    "Each count links to the comparison on GitHub. The last column has the newest $SUBJECTS commits; `results/commits_after_tag.json` has them all. ",
    "Tags were not compared with the releases on CPAN.\n\n",
    "| Repository | Latest tag | Tag date | Commits after it | Newest commits |\n|---|---|---|---:|---|\n";
  for (@ahead) {
    my ($r, @c) = ($S->{$_}, @{ $S->{$_}{commits} });
    my $left = @c - $SUBJECTS;
    print "| [$_]($r->{url}) | ", $text->($r->{tag}), " | $r->{tag_date} | [", scalar @c, "]($r->{url}/compare/$r->{tag}...HEAD) | ",
      join('<br>', (map $text->($_->{subject}), @c[0 .. ($left > 0 ? $SUBJECTS : @c) - 1]), $left > 0 ? "and $left more" : ()), " |\n";
  }
  print "\nNo commits after the latest tag (", scalar @even, "): ", join(', ', map "$_ " . $text->($S->{$_}{tag}), @even) || 'none', "\n\n";
  print "No tag in the repository's history (", scalar @untagged, "); this does not mean that nothing was released: ", join(', ', @untagged) || 'none', "\n\n";
  print "History not readable (", scalar @unread, "): ", join(', ', @unread), "\n\n" if @unread;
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
printf STDERR "Commits after the latest tag\n  %5d repositories with some\n  %5d with none\n  %5d without a tag\n%s",
  scalar @ahead, scalar @even, scalar @untagged, @unread ? sprintf("  %5d not readable\n", scalar @unread) : '' if defined $after_tag;
print STDERR "\n";
