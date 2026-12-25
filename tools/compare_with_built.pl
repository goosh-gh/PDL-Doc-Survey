#!/usr/bin/env perl
# compare_with_built.pl - check the survey against pdldoc databases from real builds.
#
#   perl tools/compare_with_built.pl results/functions.json DB [DB ...]
#
# Each DB is a blib/lib/PDL/Pdldoc/<DISTNAME>.db that "make" wrote (PDL 2.106 or later).
# Prints, for each one, the functions pdldoc lists and those that the survey missed.
use strict;
use warnings;
use JSON::PP;
use PDL::Doc;
use File::Basename qw(basename);

my ($json, @db) = @ARGV;
die "usage: $0 functions.json DB [DB ...]\n" if !@db;
open my $fh, '<', $json or die "$json: $!\n";
my $j = decode_json(do { local $/; <$fh> });
my %have;
$_->{source} =~ /^pdldoc/ and $have{ lc $_->{repo} }{"$_->{module}::$_->{name}"} = 1 for @{ $j->{functions} };
my ($total, $missed, $dists) = (0, 0, 0);
for my $db (@db) {
  my $dist = basename($db, '.db');
  my $syms = PDL::Doc->new($db)->gethash;
  my @f;
  for my $name (grep /^\w[\w:]*$/, sort keys %$syms) {
    push @f, map "${_}::$name", grep +($syms->{$name}{$_}{Ref} // '') !~ /^(?:Module|Manual|Script):/, sort keys %{ $syms->{$name} };
  }
  next if !@f;
  my @miss = grep !$have{ lc $dist }{$_}, @f;
  $dists++; $total += @f; $missed += @miss;
  printf "%-28s %4d  missed %d %s\n", $dist, scalar @f, scalar @miss, "@miss";
}
print "$dists distributions, $total functions, $missed missed\n";
