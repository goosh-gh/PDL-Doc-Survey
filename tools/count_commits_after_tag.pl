#!/usr/bin/env perl
# count_commits_after_tag.pl - for each active repository, find the latest tag of the default
# branch and the commits made after it.
#
#   perl tools/count_commits_after_tag.pl HISTORY_DIR results/repositories.tsv \
#        > results/commits_after_tag.json
#
# HISTORY_DIR is what tools/clone_histories.sh made.  The latest tag is the one that
# "git describe --tags --abbrev=0 HEAD" gives: the nearest one in the history of HEAD, so tags
# on other branches do not count.  The commits are those of "git log TAG..HEAD", merges
# included, newest first.
use strict;
use warnings;
use Encode qw(decode);
use JSON::PP;
use POSIX qw(strftime);

my ($dir, $list) = @ARGV;
die "usage: $0 HISTORY_DIR repositories.tsv\n" if !defined $list or !-d $dir;

# Output lines of a git command, or nothing if it fails.
sub git { my ($repo, @args) = @_;
  open my $fh, '-|', 'git', "--git-dir=$repo", @args or die "git: $!\n";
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
  next if !git($git, qw(tag --merged HEAD));
  my ($tag) = git($git, qw(describe --tags --abbrev=0 HEAD));
  die "$name: git describe failed\n" if !defined $tag;
  $r->{tag} = $tag;
  ($r->{tag_date}) = git($git, 'for-each-ref', '--format=%(creatordate:short)', "refs/tags/$tag");
  $r->{commits} = [ map { my ($id, $date, $subject) = split /\t/, $_, 3;
      +{ commit => $id, date => $date, subject => $subject // '' } }
    git($git, qw(log --no-show-signature --date=short --format=%H%x09%cd%x09%s), "refs/tags/$tag..HEAD", '--') ];
}
die "$list names no active repository\n" if !%repos;
print JSON::PP->new->utf8->canonical->indent->indent_length(1)->space_after->encode({
  generated => strftime('%Y-%m-%dT%H:%M:%SZ', gmtime), repositories => \%repos });
