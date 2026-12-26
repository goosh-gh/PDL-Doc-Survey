#!/usr/bin/env perl
# write_report.pl - turn the survey's JSON into a Markdown report.
#
#   perl tools/write_report.pl results/functions.json results/repositories.tsv \
#        [CLONE_DIR/devops/data/project.yml] > results/REPORT.md
#
# Also prints a short summary to standard error, for the terminal.
use strict;
use warnings;
use JSON::PP;

my ($json, $list, $project) = @ARGV;
die "usage: $0 functions.json repositories.tsv [project.yml]\n" if !defined $list;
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
printf STDERR "%d .pd files read as text\n\n", $count{'.pd files read as text'};
