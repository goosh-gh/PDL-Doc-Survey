#!/bin/sh
# run_survey.sh - do the whole survey: list, clone, read, count, report.
#
#   sh run_survey.sh [CLONE_DIR]        (default: ./clones)
#
# PERL=... chooses the perl; it needs PDL 2.106 or later.  KEEP_LIST=1 uses
# results/repositories.tsv as it is instead of asking GitHub again.
set -e
cd "$(dirname "$0")"
perl=${PERL:-perl} clones=${1:-clones}
if [ -z "$KEEP_LIST" ]; then
  "$perl" tools/list_repositories.pl PDLPorters > results/repositories.tmp
  mv results/repositories.tmp results/repositories.tsv
fi
sh tools/clone_repositories.sh results/repositories.tsv "$clones"
"$perl" tools/survey_documentation.pl "$clones" results/functions.json results/repositories.tsv
sh tools/clone_histories.sh results/repositories.tsv "$clones/.history"
"$perl" tools/count_commits_after_tag.pl "$clones/.history" results/repositories.tsv > results/commits_after_tag.tmp
mv results/commits_after_tag.tmp results/commits_after_tag.json
"$perl" tools/write_report.pl results/functions.json results/repositories.tsv results/commits_after_tag.json "$clones/devops/data/project.yml" > results/REPORT.md
echo "wrote results/functions.json, results/commits_after_tag.json and results/REPORT.md"
