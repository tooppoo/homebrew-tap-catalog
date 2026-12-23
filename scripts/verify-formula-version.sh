#!/usr/bin/env bash
set -euo pipefail

formula="$1"
command_name="$2"
info="$(brew info --json=v2 --formula "$formula")"
expected="$(jq -er '.formulae[0].versions.stable | strings | select(length > 0)' <<< "$info")"
url="$(jq -er '.formulae[0].urls.stable.url | strings | select(length > 0)' <<< "$info")"

case "$url" in
  */releases/download/"$expected"/*|*/releases/download/v"$expected"/*) ;;
  *)
    printf 'error: release URL does not contain the expected tag %s: %s\n' "$expected" "$url" >&2
    exit 1
    ;;
esac

output="$("$command_name" --version)"
printf '%s\n' "$output"
if ! awk -v expected="$expected" '{ for (i = 1; i <= NF; i++) if ($i == expected || $i == "v" expected) found = 1 } END { exit !found }' <<< "$output"; then
  printf 'error: %s --version does not report version %s\n' "$command_name" "$expected" >&2
  exit 1
fi
