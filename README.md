# PDL-Doc-Survey

Lists the functions of the PDL distributions in the [PDLPorters](https://github.com/PDLPorters) organisation, read from their source without building them, and shows how each one is documented. Also counts the commits of each repository since its latest tag.

- [Commits after the latest tag](results/REPORT.md#commits-after-the-latest-tag): for each repository, its latest tag, the tag's date, and the number and subjects of the commits made since, without those that change only CI files; [`results/commits_after_tag.json`](results/commits_after_tag.json) has every commit
- [Function documentation](results/REPORT.md#function-documentation): what pdldoc lists for each repository, and what it misses
- [`results/functions.json`](results/functions.json): every function found, with module, description, signature and usage

The results are a snapshot. The report gives the date, and the commit read for each repository.

The survey reads the default branch of each repository on GitHub, not the releases on CPAN. It shows whether a description exists, not whether it is correct.

## Method

1. List the organisation's repositories and make shallow clones of the active ones, eight at a time. Two are skipped because they hold no PDL distribution: the website and a copy of Devel::Cover.
2. Run each `.pd` file through `PDL::PP`, which writes the `.pm` with its POD. Nothing is compiled, so OpenCV, HDF5 and the other wrapped libraries are not needed. A `.pd` that `PDL::PP` cannot process here is read as text, and named in the report.
3. Read every `.pm` and `.pod` with PDL::Doc's own parser. This gives what `pdldoc` lists.
4. Look for the remaining functions in the rest of the POD, in `sub` lines and in `@EXPORT` lists.
5. Fetch the commit history and tags of every active repository, with the names of the changed files but not their contents, and count the commits after the nearest tag in the history of the default branch, or all of them where there is no tag. Commits that change only CI files or nothing, and merges, are not counted. Tags are not compared with the releases on CPAN.

Each function in the JSON has a `source`:

| `source` | Meaning |
|---|---|
| `pdldoc` | pdldoc lists it, with a `=for ref` description |
| `pdldoc-noref` | pdldoc lists it without a description; `ref` is the first sentence of its POD |
| `pod` | documented outside the headings that pdldoc reads; `ref` as above |
| `code` | a public sub or export with no POD of its own, internal helpers included |

## Check against real builds

`tools/compare_with_built.pl` compares the JSON with the databases that `make` writes. For the 24 distributions that were built and have functions in their database, PDL itself included, the survey found all 1004 functions that pdldoc lists.

## Use

Needs `git`, `curl` and a perl with PDL 2.106 or later.

```sh
sh run_survey.sh                       # list, clone, read, count, report
perl tools/find_function.pl parquet    # search the JSON by words
perl tools/find_installable.pl 'moving average'    # like apropos, also over what is not installed
perl tools/list_open_issues.pl         # open issues and pull requests, as Markdown
prove t/
```

`run_survey.sh` ends with a summary: the repositories surveyed, the functions by `source`, the number of repositories for each finding, and the number with commits after their latest tag. To print the summary again from the saved results, without a new survey:

```sh
perl tools/write_report.pl results/functions.json results/repositories.tsv results/commits_after_tag.json > /dev/null
```

`tools/find_installable.pl` is a prototype. It puts the documented functions of the survey in a temporary pdldoc database, searches it with PDL::Doc's own search, and lists the matches of the installed pdldoc databases apart from those that are not installed. The survey reads GitHub, so a function that it lists may not be in a CPAN release.

`tools/list_open_issues.pl` is separate from the survey: it asks GitHub for the current state and saves nothing. It prints the number of open issues and pull requests of each repository, then their titles. GitHub's own lists: [issues](https://github.com/issues?q=is%3Aopen+is%3Aissue+org%3APDLPorters), [pull requests](https://github.com/pulls?q=is%3Aopen+is%3Apr+org%3APDLPorters).

Step 2 runs Perl code from the cloned repositories.

The clones go into `clones/` and take about 125 MB (December 2026). A second run fetches only what changed there, and the histories (30 MB, in `clones/.history/`) anew. The clones can be deleted afterwards: searching needs only `results/functions.json`.

| File | Purpose |
|---|---|
| `run_survey.sh` | the whole survey |
| `tools/list_repositories.pl` | repository list from GitHub's public API |
| `tools/clone_repositories.sh` | shallow clones, or updates of them |
| `tools/survey_documentation.pl` | steps 2 to 4 |
| `tools/clone_histories.sh` | commit histories and tags, without the contents of the files |
| `tools/count_commits_after_tag.pl` | step 5 |
| `tools/write_report.pl` | JSON to `REPORT.md` |
| `tools/find_function.pl` | word search |
| `tools/find_installable.pl` | search with PDL::Doc, installed and not installed apart |
| `tools/list_open_issues.pl` | open issues and pull requests of all the repositories |
| `tools/compare_with_built.pl` | check against built pdldoc databases |

## License

Copyright (c) 2026 by goosh_cpan. The same terms as Perl 5 itself; see `LICENSE`.
