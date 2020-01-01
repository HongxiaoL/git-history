#!/bin/bash

START="2020-01-01"
END="2026-05-01"

current="$START"

while [[ "$current" < "$END" || "$current" == "$END" ]]; do
  echo "Generating commits for $current"

  num_commits=$((1 + RANDOM % 3))

  for ((i=0; i<num_commits; i++)); do
    hour=$((10 + RANDOM % 10))
    minute=$((RANDOM % 60))
    second=$((RANDOM % 60))

    commit_date="${current}T${hour}:${minute}:${second}"

    echo "update $current $i" > dummy.txt
    git add .
    GIT_COMMITTER_DATE="$commit_date" git commit -m "data: $current" --date="$commit_date"
  done

  current=$(date -d "$current +1 day" +%Y-%m-%d 2>/dev/null || date -v+1d -jf "%Y-%m-%d" "$current" +"%Y-%m-%d")
done