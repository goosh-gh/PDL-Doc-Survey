#!/usr/bin/env perl
# find_function.pl - look for functions in the survey's JSON by words.
#
#   perl tools/find_function.pl [--documented] WORD [WORD ...]
#
# Prints the functions whose name, module or description contains every WORD (any case),
# names that match first.  A description in [brackets] means pdldoc does not show it.
# --documented leaves out the subs that have no POD.
use strict;
use warnings;
use FindBin;
use JSON::PP;

my $documented = @ARGV && $ARGV[0] eq '--documented' ? shift : 0;
die "usage: $0 [--documented] WORD [WORD ...]\n" if !@ARGV;
my $file = "$FindBin::Bin/../results/functions.json";
open my $fh, '<', $file or die "$file: $! (run run_survey.sh first)\n";
my $j = decode_json(do { local $/; <$fh> });
binmode STDOUT, ':encoding(UTF-8)';
my @w = map quotemeta, @ARGV;
my @hit;
for my $f (@{ $j->{functions} }) {
  next if $documented and $f->{source} eq 'code';
  my $all = "$f->{name} $f->{module} $f->{ref}";
  next if grep $all !~ /$_/i, @w;
  my $rank = (grep $f->{name} =~ /^$_$/i, @w) ? 0 : (grep $f->{name} =~ /$_/i, @w) ? 1 : 2;
  push @hit, [ $rank + ($f->{source} eq 'code' ? 3 : 0), $f ];
}
for (sort { $a->[0] <=> $b->[0] || $a->[1]{name} cmp $b->[1]{name} || $a->[1]{module} cmp $b->[1]{module} } @hit) {
  my $f = $_->[1];
  my $ref = $f->{source} eq 'pdldoc' ? $f->{ref} : $f->{source} eq 'code' ? '[no POD]' : "[$f->{ref}]";
  printf "%-22s %-32s %s\n", $f->{name}, $f->{module}, length $ref > 100 ? substr($ref, 0, 97) . '...' : $ref;
}
exit(@hit ? 0 : 1);
