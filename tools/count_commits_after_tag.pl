#!/usr/bin/env perl
# count_commits_after_tag.pl - for each active repository, find the latest tag of the default
# branch and the commits made after it.
#
#   perl tools/count_commits_after_tag.pl HISTORY_DIR results/repositories.tsv \
#        > results/commits_after_tag.json
#
# HISTORY_DIR is what tools/clone_histories.sh made.  The latest tag is the one that
# "git describe --tags --abbrev=0 HEAD" gives: the nearest one in the history of HEAD, so tags
# on other branches do not count.  Without any tag, all the commits of the branch are taken.
#
# The JSON has every commit, newest first.  Those with a "skipped" are not part of "count":
#   ci     changes only files of a CI service (see $CI below)
#   merge  a merge; the commits that it brings in are looked at one by one
#   empty  changes no file
use strict;
use warnings;
use Encode qw(decode);
use JSON::PP;
use POSIX qw(strftime);

my ($dir, $list) = @ARGV;
die "usage: $0 HISTORY_DIR repositories.tsv\n" if !defined $list or !-d $dir;

my $CI = qr{^(?:\.github/|\.circleci/|(?:\.travis|\.?appveyor|\.cirrus|\.gitlab-ci)\.yml$)};
my %BUILD = map +($_ => 1), qw(Makefile.PL Build.PL dist.ini);

# Output lines of a git command, or nothing if it fails.
sub git { my ($repo, @args) = @_;
  open my $fh, '-|', 'git', "--git-dir=$repo", qw(-c core.quotePath=false -c log.showRoot=true), @args or die "git: $!\n";
  my @lines = map decode('UTF-8', $_), <$fh>;
  close $fh or return;
  chomp @lines;
  @lines }

my %repos;
open my $l, '<', $list or die "$list: $!\n";
while (<$l>) {
  my ($owner, $name) = m{^([^#\t/]+)/([^/\t]+)\tactive$} or next;
  my $git = "$dir/$name.git";
  my $r = $repos{$name} = { url => "https://github.com/$owner/$name" };
  my ($head) = -d $git ? git($git, qw(rev-parse --quiet --verify HEAD)) : ();
  if (!$head) { warn "no history: $name\n"; next }
  $r->{head} = $head;
  $r->{distribution} = (grep $BUILD{$_}, git($git, qw(ls-tree --name-only HEAD))) ? JSON::PP::true : JSON::PP::false;
  my $range = 'HEAD';
  if (git($git, qw(tag --merged HEAD))) {
    my ($tag) = git($git, qw(describe --tags --abbrev=0 HEAD));
    die "$name: git describe failed\n" if !defined $tag;
    $r->{tag} = $tag;
    ($r->{tag_date}) = git($git, 'for-each-ref', '--format=%(creatordate:short)', "refs/tags/$tag");
    $range = "refs/tags/$tag..HEAD";
  }
  # A line that starts with a tab is a commit; the names of its files follow.
  my (@commits, @files);
  for (git($git, qw(log --no-show-signature --no-renames --name-only --date=short --format=%x09%H%x09%cd%x09%P%x09%s), $range, '--')) {
    if (s/^\t//) {
      my ($id, $date, $parents, $subject) = split /\t/, $_, 4;
      push @commits, { commit => $id, date => $date, subject => $subject // '' };
      $commits[-1]{skipped} = 'merge' if $parents =~ / /;
      push @files, [];
    } elsif (length) { push @{ $files[-1] }, $_ }
  }
  for (grep !$commits[$_]{skipped}, 0 .. $#commits) {
    my @f = @{ $files[$_] };
    $commits[$_]{skipped} = @f ? 'ci' : 'empty' if !grep $_ !~ $CI, @f;
  }
  $r->{commits} = \@commits;
  $r->{count} = grep !$_->{skipped}, @commits;
}
die "$list names no active repository\n" if !%repos;
print JSON::PP->new->utf8->canonical->indent->indent_length(1)->space_after->encode({
  generated => strftime('%Y-%m-%dT%H:%M:%SZ', gmtime), repositories => \%repos });
