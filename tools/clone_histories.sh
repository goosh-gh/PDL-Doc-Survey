#!/bin/sh
# clone_histories.sh - fetch the commit history and the tags of the active repositories of a
# list, with the names of the files but not their contents (30 MB for 98 repositories,
# December 2026), eight at a time.
#
#   sh tools/clone_histories.sh results/repositories.tsv HISTORY_DIR
#
# Makes HISTORY_DIR/NAME.git, anew each time, so that moved tags and renamed branches are right.
# Prints the repositories that could not be read.
list=$1 dir=$2
[ -f "$list" ] && [ -n "$dir" ] || { echo "usage: $0 LIST HISTORY_DIR" >&2; exit 2; }
GIT_TERMINAL_PROMPT=0; export GIT_TERMINAL_PROMPT
mkdir -p "$dir"
awk -F'\t' '!/^#/ && $2 == "active" { print $1 }' "$list" |
  xargs -P 8 -n 1 sh -c '
    to=$0/${1#*/}.git
    rm -rf "$to"
    git clone -q --bare --filter=blob:none "https://github.com/$1" "$to" </dev/null ||
      echo "history not readable: $1" >&2
    exit 0' "$dir"
