# Runs the survey on a small made-up distribution and checks each kind of function.
use strict;
use warnings;
use Test::More;
use File::Temp qw(tempdir);
use File::Path qw(make_path);
use FindBin;
use JSON::PP;

my $dir = tempdir(CLEANUP => 1);
sub put { my ($f, $t) = @_; (my $d = "$dir/$f") =~ s{/[^/]+$}{}; make_path($d); open my $fh, '>', "$dir/$f" or die $!; print $fh $t; close $fh }
my $eq = '=';    # keeps this file's own text from being read as POD
put('c/PDL-Toy/Makefile.PL', "# pdldoc_add in a comment does not count\nsub MY::postamble { pdlpp_postamble(\@x) }\n");
put('c/PDL-Toy/lib/PDL/Toy.pm', <<"E1");
package PDL::Toy;
our \@EXPORT_OK = qw(listed bare elsewhere silent);
${eq}head1 NAME

PDL::Toy - toy

${eq}head1 FUNCTIONS

${eq}head2 listed

${eq}for ref

Has a reference line.

${eq}head2 bare(\$x, \$y)

Described without C<for ref>. More text.

${eq}head2 twin(\$x, \$n), sibling(\$y)

Two functions in one heading.

${eq}head1 OTHER

${eq}over

${eq}item elsewhere(\$x)

An item in another section.

${eq}back

${eq}cut

sub listed {} sub x {}
sub bare {}
sub twin {}
sub sibling {}
sub elsewhere {}
sub silent {}
sub _private {}
sub DESTROY {}
1;
E1
put('c/PDL-Toy/lib/PDL/ToySplit.pm', "package PDL::ToySplit;\nsub apart {}\n1;\n");
put('c/PDL-Toy/lib/PDL/ToySplit.pod', "${eq}head1 NAME\n\nPDL::ToySplit - x\n\n${eq}head1 FUNCTIONS\n\n${eq}head2 apart\n\n${eq}for ref\n\nIn a .pod.\n\n${eq}cut\n");
put('c/PDL-Toy/lib/PDL/ToyPP.pd', <<"E2");
pp_def('twice', Pars => 'a(); [o]b()', Code => '\$b() = 2*\$a();', Doc => <<'EOD');
${eq}for ref

Twice the input.

${eq}cut

EOD
pp_done();
E2
put('c/PDL-Toy/lib/PDL/ToyBroken.pd', <<"E3");
die "needs a library\\n";
pp_def('thrice', Pars => 'a(); [o]b()', Code => '', Doc => <<'EOD');
${eq}for ref

Three times the input.

${eq}cut

EOD
E3
my $messages = qx{"$^X" @{[ map qq{"-I$_"}, @INC ]} "$FindBin::Bin/../tools/survey_documentation.pl" "$dir/c" "$dir/out.json" 2>&1};
is $?, 0, 'survey runs';
unlike $messages, qr/uninitialized/, 'without warnings';
open my $fh, '<', "$dir/out.json" or die $!;
my $j = decode_json(do { local $/; <$fh> });
my %f = map +($_->{name} => $_), @{ $j->{functions} };
my $r = $j->{repositories}{'PDL-Toy'};
is $f{listed}{source}, 'pdldoc', '=for ref';
is $f{listed}{ref}, 'Has a reference line.', 'its text';
is $f{bare}{source}, 'pdldoc-noref', 'no =for ref';
is $f{bare}{ref}, 'Described without for ref.', 'first sentence, formatting codes removed';
is $f{sibling}{alias_of}, 'twin', 'second function of a heading';
is $f{sibling}{ref}, 'Two functions in one heading.', 'shares its text';
is $f{elsewhere}{source}, 'pod', '=item in another section';
is $f{silent}{source}, 'code', 'no POD';
ok !$f{_private} && !$f{DESTROY}, 'private and special subs left out';
is $f{apart}{source}, 'pdldoc', 'POD in a separate .pod';
is $f{twice}{module}, 'PDL::ToyPP', 'pp_def through PDL::PP';
is $f{twice}{ref}, 'Twice the input.', 'its text';
like $f{twice}{signature} // '', qr/a\(\)/, 'its signature';
is $f{thrice}{ref}, 'Three times the input.', 'pp_def of a .pd that dies';
is_deeply $r->{pd_failed}, ['lib/PDL/ToyBroken.pd'], 'which is reported';
is $r->{hook}, 'pdlpp_postamble', 'hook, comments ignored';
ok !(grep !/^\w+$/, keys %f), 'no odd names';
put('c/PDL-Old/Makefile.PL', "1;\n");
put('c/PDL-Old/lib/PDL/Old.pm', "package PDL::Old;\nsub gone {}\n1;\n");
put('list.tsv', "# note\nOrg/PDL-Toy\tactive\nOrg/PDL-Old\tarchived\n");
is system($^X, (map "-I$_", @INC), "$FindBin::Bin/../tools/survey_documentation.pl", "$dir/c", "$dir/out2.json", "$dir/list.tsv"), 0, 'survey with a list runs';
open $fh, '<', "$dir/out2.json" or die $!;
is_deeply [keys %{ decode_json(do { local $/; <$fh> })->{repositories} }], ['PDL-Toy'], 'only the active repositories of the list';
put('list2.tsv', "Org/PDL-Toy\tactive\nOrg/PDL-Old\tarchived\nOrg/site\tother\n");
my $summary = qx{"$^X" "$FindBin::Bin/../tools/write_report.pl" "$dir/out2.json" "$dir/list2.tsv" 2>&1 >"$dir/REPORT.md"};
is $?, 0, 'report runs';
like $summary, qr/^1 repositories surveyed, of 1 active \(left out: 1 archived, 1 other\)$/m, 'summary: repositories';
like $summary, qr/^${\scalar keys %f} functions$/m, 'summary: functions';
ok -s "$dir/REPORT.md", 'report written';
done_testing;
