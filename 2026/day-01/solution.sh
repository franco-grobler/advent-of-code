#!/usr/bin/env bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
input_file="$SCRIPT_DIR/input.txt"
top_count=3

sort "$input_file" |
  uniq -c |
  sort -nr |
  head -n "$top_count" |
  sed -E "s/^ *[0-9]+ //" |
  tr "\n" "*" |
  sed -E "s/\*$//" |
  bc

sort "$input_file" |
  uniq -c |
  sort -nr |
  tail -n "$top_count" |
  sed -E "s/^ *[0-9]+ //" |
  tr "\n" "*" |
  sed -E "s/\*$//" |
  bc
