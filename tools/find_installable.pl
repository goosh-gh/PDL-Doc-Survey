#!/usr/bin/env perl
# find_installable.pl - like apropos, but also over functions that are not installed here.
#
#   perl tools/find_installable.pl [--survey functions.json] WORD ['TWO WORDS' ...]
#   perl tools/find_installable.pl [--survey functions.json] --shared
#
# A prototype.  Puts the documented functions of the survey in a pdldoc database, in a
# temporary file, and searches it with PDL::Doc's own search, in the name and the description.
# Each argument is one search.  Prints the matches in the pdldoc databases installed here,
# then those of the survey whose module is not in these databases, exact names first, with
# the repository in brackets.  A module installed without a pdldoc database counts as not
# installed.  --shared lists the names that more than one repository has.
# The survey describes the PDLPorters repositories on GitHub: a function listed here may not
# be in a CPAN release.
use strict;
use warnings;
use File::Temp;
use FindBin;
use JSON::PP;
use PDL::Doc;

my $json = "$FindBin::Bin/../results/functions.json";
(undef, $json) = splice @ARGV, 0, 2 if @ARGV > 1 and $ARGV[0] eq '--survey';
my @words = @ARGV;
die "usage: $0 [--survey functions.json] WORD ['TWO WORDS' ...] | --shared\n" if !@words;
my $survey = do { local $/; open my $fh, '<', $json or die "$json: $!\n"; decode_json(<$fh>) };
my (%syms, %repo);
for my $f (@{ $survey->{functions} }) {
  next if $f->{source} eq 'code';
  $repo{ $f->{module} } = $f->{repo};
  $syms{ $f->{name} }{ $f->{module} } = { Module => $f->{module}, Ref => $f->{ref} // '' };
}
binmode STDOUT, ':encoding(UTF-8)';

if ($words[0] eq '--shared') {
  for my $name (sort { lc $a cmp lc $b or $a cmp $b } keys %syms) {
    my %in = map { ($repo{$_} => 1) } keys %{ $syms{$name} };
    print "$name: ", join(', ', sort keys %{ $syms{$name} }), "\n" if keys %in > 1;
  }
  exit;
}

my $file = File::Temp->new(SUFFIX => '.db');
PDL::Doc->new_from_hash(\%syms)->savedb("$file");
my $all  = PDL::Doc->new("$file");
my $here = PDL::Doc->new(PDL::Doc::find_dbs());
my %installed = map { ($_ => 1) } map { keys %$_ } values %{ $here->gethash };

sub show {
  my ($word, $title, @found) = @_;
  print "  $title: ", scalar @found, "\n";
  for (sort { (lc $a->[0] ne lc $word) <=> (lc $b->[0] ne lc $word) or $a->[1] cmp $b->[1] or $a->[0] cmp $b->[0] } @found) {
    my ($name, $module, $entry) = @$_;
    printf "    %-24s %-30s %.70s\n", $name, $module . ($title eq 'not installed' ? " [$repo{$module}]" : ''),
      ($entry->{Ref} // '') =~ s/\s+/ /gr;
  }
}
for my $word (@words) {
  my $pattern = 'm/' . (quotemeta($word) =~ s{/}{\\/}gr) . '/';
  print "$word\n";
  show($word, 'installed here', $here->search($pattern, [ 'Name', 'Ref' ], 1));
  show($word, 'not installed', grep { !$installed{ $_->[1] } } $all->search($pattern, [ 'Name', 'Ref' ], 1));
}
