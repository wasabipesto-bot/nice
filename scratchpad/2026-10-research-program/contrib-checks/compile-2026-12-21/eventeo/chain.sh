#!/usr/bin/env bash
# chain.sh <dir> <mod>... : one file at a time, stop at the first failure
dir=$1; shift
for m in "$@"; do
  bash "$dir/one.sh" "$dir" "$m" || { echo "FAILED $m $(date -u +%FT%TZ)" >> "$dir/chain.status"; exit 1; }
  echo "ok $m $(date -u +%FT%TZ)" >> "$dir/chain.status"
done
echo "chain done $(date -u +%FT%TZ)" >> "$dir/chain.status"
