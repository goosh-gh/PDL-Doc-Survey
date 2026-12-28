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
{
  my $copy = decode_json(do { open my $in, '<', "$dir/out2.json" or die $!; local $/; <$in> });
  $copy->{repositories}{$_} = { %{ $copy->{repositories}{'PDL-Toy'} }, hook => '' } for qw(PDL-Perldl2 PDL-Bare);
  put('out3.json', JSON::PP->new->utf8->encode($copy));
  my $out = qx{"$^X" "$FindBin::Bin/../tools/write_report.pl" "$dir/out3.json" "$dir/list2.tsv" 2>/dev/null};
  like $out, qr/^Not in the first three lists: PDL-Perldl2 \(a shell\)\.$/m, 'a shell is not expected to have functions';
  like $out, qr/^## No pdldoc hook \(1\)\n\n.*\n\nPDL-Bare$/m, 'and is not in the lists';
}

# Commits after the latest tag, on made-up repositories
SKIP: {
  skip 'no git', 20 if system('git --version >/dev/null 2>&1') != 0;
  local @ENV{qw(GIT_CONFIG_GLOBAL GIT_CONFIG_NOSYSTEM GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL)} =
    ('/dev/null', 1, ('t', 't@example.com') x 2);
  my $git = sub { my $repo = shift; system('git', "--git-dir=$dir/h/$repo.git", @_) == 0 or die "git @_ failed" };
  my $pipe = sub { my ($repo, $in, @args) = @_;    # what a git command makes of a text
    put('in', $in);
    chomp(my $out = qx{git --git-dir="$dir/h/$repo.git" @args < "$dir/in"});
    $out };
  my (%tree, $n);
  my $commit = sub { my ($repo, $subject, $day, $branch, $file, $second) = @_;
    local @ENV{qw(GIT_AUTHOR_DATE GIT_COMMITTER_DATE)} = ("2026-01-${day}T12:00:00Z") x 2;
    my $at = "refs/heads/" . ($branch // 'main');
    my $top = $tree{$repo} //= {};
    if (length($file //= 'lib.pm')) {
      my $blob = $pipe->($repo, ++$n, qw(hash-object -w --stdin));
      $top->{ $file =~ s{/.*}{}r } = $file =~ m{/(.*)} ? '040000 tree ' . $pipe->($repo, "100644 blob $blob\t$1\n", 'mktree') : "100644 blob $blob";
    }
    my $tree = $pipe->($repo, join('', map "$top->{$_}\t$_\n", sort keys %$top), 'mktree');
    chomp(my $parent = qx{git --git-dir="$dir/h/$repo.git" rev-parse -q --verify $at});
    open my $p, '-|', 'git', "--git-dir=$dir/h/$repo.git", 'commit-tree', $tree, (map +('-p', $_), grep length, $parent, $second // ()), '-m', $subject or die $!;
    chomp(my $id = <$p>); close $p;
    $git->($repo, 'update-ref', $at, $id) };
  make_path("$dir/h");
  for (qw(Ahead Even Untagged Site)) {
    system('git', 'init', '-q', '--bare', "$dir/h/$_.git") == 0 or die 'git init failed';
    $git->($_, qw(symbolic-ref HEAD refs/heads/main));
    $commit->($_, 'first', '01');
  }
  $git->('Ahead', qw(tag 0.1 main));
  $commit->('Ahead', 'second', '02');
  $git->('Ahead', qw(tag 0.2 main));
  $commit->('Ahead', "change $_", "0$_") for 3 .. 8;
  $commit->('Ahead', 'a | b <c> d_e', '09');
  $git->('Ahead', qw(branch side 0.1));
  $commit->('Ahead', 'elsewhere', '10', 'side');
  $git->('Ahead', qw(tag 0.9 side));
  $git->('Even', qw(tag release/1.0 main));
  $commit->('Even', 'CI only', '03', 'main', '.github/ci.yml');
  $commit->('Even', 'no file', '04', 'main', '');
  $commit->('Even', 'a merge', '05', 'main', '', 'release/1.0');
  $commit->('Untagged', 'build file', '02', 'main', 'Makefile.PL');
  $commit->('Untagged', 'CI only', '03', 'main', '.travis.yml');
  put('list3.tsv', join '', map("Org/$_\tactive\n", qw(Ahead Even Untagged Site Missing)), "Org/Old\tarchived\n");
  my $said = qx{"$^X" "$FindBin::Bin/../tools/count_commits_after_tag.pl" "$dir/h" "$dir/list3.tsv" 2>&1 >"$dir/tags.json"};
  is $said, "no history: Missing\n", 'count runs, and names the repository without a history';
  open $fh, '<', "$dir/tags.json" or die $!;
  my $t = decode_json(do { local $/; <$fh> })->{repositories};
  is_deeply [sort keys %$t], [qw(Ahead Even Missing Site Untagged)], 'only the active repositories';
  is $t->{Ahead}{tag}, '0.2', 'latest tag of the default branch, not of another one';
  is $t->{Ahead}{tag_date}, '2026-01-02', 'its date';
  is $t->{Ahead}{count}, 7, 'commits after it';
  is $t->{Ahead}{commits}[0]{subject}, 'a | b <c> d_e', 'newest first';
  is $t->{Even}{count}, 0, 'none that count after the tag';
  is_deeply [map $_->{skipped}, @{ $t->{Even}{commits} }], [qw(merge empty ci)], 'and why';
  ok !exists $t->{Untagged}{tag}, 'no tag';
  is $t->{Untagged}{count}, 2, 'all commits count then, the first one too, but not the CI one';
  ok $t->{Untagged}{distribution} && !$t->{Site}{distribution}, 'distribution or not';
  $summary = qx{"$^X" "$FindBin::Bin/../tools/write_report.pl" "$dir/out2.json" "$dir/list2.tsv" "$dir/tags.json" 2>&1 >"$dir/REPORT.md"};
  like $summary, qr/^ +1 repositories with some\n +1 without a tag, all commits counted\n +1 with none\n +1 not readable$/m, 'summary: tags';
  open $fh, '<', "$dir/REPORT.md" or die $!;
  my $report = do { local $/; <$fh> };
  like $report, qr{^\| \[Ahead\]\(https://github.com/Org/Ahead\) \| 2026-01-09 \| 0\.2 \| 2026-01-02 \| \[7\]\(\S+/compare/0\.2\.\.\.HEAD\) \| 0 \|}m, 'row of the table';
  like $report, qr{^\| \[Untagged\]\(\S+\) \| 2026-01-02 \| none \| - \| \[2\]\(https://github.com/Org/Untagged/commits/HEAD\) \| 1 \| build file<br>first \|$}m, 'row without a tag';
  like $report, qr{a \\\| b &lt;c> d\\_e<br>change 8<br>change 7<br>change 6<br>change 5<br>and 2 more \|$}m, 'subjects, escaped and cut';
  like $report, qr/^Nothing to count after the latest tag \(1\): Even release\/1\.0 \(3 not counted\)$/m, 'repositories with none';
  like $report, qr/\[Ahead\].*\[Untagged\]/s, 'latest commits first';
  like $report, qr/^## Commits after.*^## Function documentation.*^## No pdldoc hook/ms, 'commits before the documentation';
  like $report, qr/^No tag, and no .* \(1\): Site$/m, 'repositories that hold no distribution';
}

{    # find_installable.pl, on the made-up distribution, which is not installed
  my $run = sub { qx{"$^X" @{[ map qq{"-I$_"}, @INC ]} "$FindBin::Bin/../tools/find_installable.pl" --survey "$dir/out.json" @_ 2>&1} };
  my $found = $run->('"reference line"');
  like $found, qr/^reference line\n  installed here: 0\n  not installed: 1\n    listed +PDL::Toy \[PDL-Toy\] +Has a reference line\.$/m, 'a function that is not installed';
  like $run->('sumover'), qr/^  installed here: [1-9].*\n    sumover +PDL::Ufunc /m, 'and one that is';
  like $run->('silent'), qr/not installed: 0$/m, 'subs without POD left out';
}

{    # list_open_issues.pl, with a curl that gives made-up answers
  my $item = sub {
    my ($repo, $number, $title, $updated, %more) = @_;
    return { repository_url => "https://api.github.com/repos/Org/$repo", number => $number, title => $title,
      html_url => "https://github.com/Org/$repo/$number", user => { login => 'someone' }, comments => 0,
      created_at => '2026-01-01T00:00:00Z', updated_at => "${updated}T00:00:00Z", %more };
  };
  put('answer.issue.1', encode_json({ total_count => 3, items => [ $item->('Quiet', 1, 'a_b and `c_d` <e>', '2026-01-02'), $item->('Busy', 7, 'seven', '2026-01-03') ] }));
  put('answer.issue.2', encode_json({ total_count => 3, items => [ $item->('Busy', 5, 'five', '2026-01-04', comments => 1) ] }));
  put('answer.pull-request.1', encode_json({ total_count => 1, items => [ $item->('Busy', 9, 'nine', '2026-01-05', draft => JSON::PP::true, comments => 2) ] }));
  put('bin/curl', <<"E9");
#!$^X
my (\$kind, \$page) = \$ARGV[-1] =~ /is:open\\+is:([a-z-]+)&.*&page=(\\d+)\$/ or die "url: \$ARGV[-1]";
open my \$fh, '<', "$dir/answer.\$kind.\$page" or die "\$!";
print while <\$fh>;
E9
  chmod 0755, "$dir/bin/curl";
  local $ENV{PATH} = "$dir/bin:$ENV{PATH}";
  my $list = qx{"$^X" "$FindBin::Bin/../tools/list_open_issues.pl" Org 2>&1};
  like $list, qr/: 3 issues and 1 pull requests in 2 repositories\.$/m, 'open issues: totals, from two pages';
  like $list, qr{^\| \[Busy\]\(\S+\) \| \[2\]\(\S+/issues\) \| \[1\]\(\S+/pulls\) \| 2026-01-05 \|\n\| \[Quiet\]}m, 'numbers, latest activity first';
  like $list, qr{^- \[9\]\(\S+\) nine \[draft\] \(someone, opened 2026-01-01, updated 2026-01-05, 2 comments\)$}m, 'a pull request';
  like $list, qr/\[5\].*, 1 comment\)\n- \[7\]/, 'issues, latest first';
  like $list, qr/a\\_b and `c_d` \\<e\\>/, 'title escaped outside code';
  put('answer.issue.1', '{"message":"API rate limit exceeded"}');
  $list = qx{"$^X" "$FindBin::Bin/../tools/list_open_issues.pl" Org 2>&1};
  is $list, "GitHub gave no list of open issues: API rate limit exceeded\n", 'and an error is reported';
}
done_testing;
