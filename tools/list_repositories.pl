#!/usr/bin/env perl
# list_repositories.pl - write the list of repositories to survey, as
# "owner/name <TAB> active|archived|other" lines, sorted.  Only the active ones are surveyed;
# "other" marks the repositories in %OTHER below, which hold no PDL distribution.
#
#   perl tools/list_repositories.pl [ORG] > results/repositories.tsv
#
# Asks GitHub's public API with curl, without logging in (60 requests per hour; this
# needs one per 100 repositories).  Default ORG: PDLPorters.
use strict;
use warnings;
use JSON::PP;

my %OTHER = map +($_ => 1), (
  'Devel--Cover',             # copy of the test coverage tool
  'pdlporters.github.com',    # the website: larger than all the others together
);
my $org = shift // 'PDLPorters';
die "bad organisation name '$org'\n" if $org !~ /^[A-Za-z0-9-]+$/;
my @repos;
for (my $page = 1; ; $page++) {
  my $url = "https://api.github.com/orgs/$org/repos?per_page=100&page=$page";
  open my $fh, '-|', 'curl', '-sS', '-H', 'Accept: application/vnd.github+json', $url or die "curl: $!\n";
  my $got = eval { decode_json(do { local $/; <$fh> }) };
  close $fh;
  die "GitHub gave no repository list: ", (ref $got eq 'HASH' ? $got->{message} : $@ || 'unknown answer'), "\n"
    if ref $got ne 'ARRAY';
  push @repos, @$got;
  last if @$got < 100;
}
print "$_->{full_name}\t", ($_->{archived} ? 'archived' : $OTHER{ $_->{full_name} =~ s{.*/}{}r } ? 'other' : 'active'), "\n"
  for sort { lc $a->{full_name} cmp lc $b->{full_name} } @repos;
