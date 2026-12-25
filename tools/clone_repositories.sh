#!/bin/sh
# clone_repositories.sh - shallow-clone the active repositories of a list, or bring
# existing clones up to date, eight at a time.
#
#   sh tools/clone_repositories.sh results/repositories.tsv CLONE_DIR
#
# The website's repository is skipped: it is no Perl distribution, and its images take
# more room than all the others together.  Prints the repositories that could not be
# read; they are left out of the survey.
list=$1 dir=$2
[ -f "$list" ] && [ -n "$dir" ] || { echo "usage: $0 LIST CLONE_DIR" >&2; exit 2; }
GIT_TERMINAL_PROMPT=0; export GIT_TERMINAL_PROMPT
mkdir -p "$dir"
awk -F'\t' '!/^#/ && $2 != "archived" && $1 !~ /\/pdlporters\.github\.com$/ { print $1 }' "$list" |
  xargs -P 8 -n 1 sh -c '
    to=$0/${1#*/}
    if [ -d "$to/.git" ]; then
      git -C "$to" fetch -q --depth 1 origin HEAD </dev/null && git -C "$to" reset -q --hard FETCH_HEAD
    else
      git clone -q --depth 1 "https://github.com/$1" "$to" </dev/null
    fi || echo "not readable: $1" >&2
    exit 0' "$dir"
