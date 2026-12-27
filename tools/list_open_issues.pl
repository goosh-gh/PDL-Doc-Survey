#!/usr/bin/env perl
# list_open_issues.pl - print the open issues and pull requests of all the repositories of an
# organisation as Markdown: first a table of the numbers, then the items of each repository.
# The repositories with the latest activity come first, and so do the items in each.
#
#   perl tools/list_open_issues.pl [ORG] > open_issues.md
#
# Asks GitHub's public search API with curl, without logging in (10 requests per minute; this
# needs one per 100 issues and one per 100 pull requests).  Default ORG: PDLPorters.
use strict;
use warnings;
use JSON::PP;
use POSIX qw(strftime);

my $org = shift // 'PDLPorters';
die "bad organisation name '$org'\n" if $org !~ /^[A-Za-z0-9-]+$/;

sub search {
  my ($kind) = @_;    # issue or pull-request
  my @items;
  for (my $page = 1; ; $page++) {
    my $url = "https://api.github.com/search/issues?q=org:$org+is:open+is:$kind&sort=updated&order=desc&per_page=100&page=$page";
    open my $fh, '-|', 'curl', '-sS', '-H', 'Accept: application/vnd.github+json', $url or die "curl: $!\n";
    my $got = eval { decode_json(do { local $/; <$fh> }) };
    close $fh;
    die "GitHub gave no list of open ${kind}s: ", (ref $got eq 'HASH' && $got->{message} || $@ || 'unknown answer'), "\n"
      if ref $got ne 'HASH' or ref $got->{items} ne 'ARRAY';
    push @items, @{ $got->{items} };
    if (@items >= $got->{total_count} or !@{ $got->{items} }) {
      warn "only ", scalar @items, " of the $got->{total_count} open ${kind}s are listed\n"
        if $got->{incomplete_results} or @items < $got->{total_count};
      return @items;
    }
  }
}
sub md { my ($s) = @_; $s =~ s{(`[^`]+`)|([\\*_\[\]<>|])}{$1 // "\\$2"}ge; $s }    # code spans stay as they are
sub day { substr $_[0], 0, 10 }

my %repo;
push @{ $repo{ $_->{repository_url} =~ s{.*/}{}r }{issue} }, $_ for search('issue');
push @{ $repo{ $_->{repository_url} =~ s{.*/}{}r }{pr} },    $_ for search('pull-request');
for my $r (values %repo) {
  $_ //= [] for @$r{qw(issue pr)};
  ($r->{updated}) = sort { $b cmp $a } map $_->{updated_at}, @{ $r->{issue} }, @{ $r->{pr} };
}
my @names = sort { $repo{$b}{updated} cmp $repo{$a}{updated} or lc $a cmp lc $b } keys %repo;
my %n;
for my $r (values %repo) { $n{$_} += @{ $r->{$_} } for qw(issue pr) }

binmode STDOUT, ':encoding(UTF-8)';
printf "# Open issues and pull requests of %s\n\n%s: %d issues and %d pull requests in %d repositories.\n\n",
  $org, strftime('%Y-%m-%d %H:%M UTC', gmtime), $n{issue} // 0, $n{pr} // 0, scalar @names;
print "| Repository | Issues | Pull requests | Last activity |\n|---|---:|---:|---|\n";
for my $name (@names) {
  my $url = "https://github.com/$org/$name";
  printf "| [%s](%s) | [%d](%s/issues) | [%d](%s/pulls) | %s |\n",
    $name, $url, scalar @{ $repo{$name}{issue} }, $url, scalar @{ $repo{$name}{pr} }, $url, day($repo{$name}{updated});
}
for my $name (@names) {
  print "\n## $name\n";
  for my $kind ([ pr => 'Pull requests' ], [ issue => 'Issues' ]) {
    my @items = sort { $b->{updated_at} cmp $a->{updated_at} } @{ $repo{$name}{ $kind->[0] } } or next;
    print "\n$kind->[1]:\n\n";
    printf "- [%d](%s) %s%s (%s, opened %s, updated %s%s)\n", $_->{number}, $_->{html_url}, md($_->{title}),
      ($_->{draft} ? ' [draft]' : ''), $_->{user}{login} // 'unknown', day($_->{created_at}), day($_->{updated_at}),
      ($_->{comments} ? ", $_->{comments} comment" . ($_->{comments} == 1 ? '' : 's') : '')
      for @items;
  }
}
