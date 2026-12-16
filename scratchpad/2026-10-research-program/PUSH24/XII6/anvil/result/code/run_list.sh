#!/bin/bash
# run_list.sh LIST OUTDIR : c12pairs_e brute for each base in LIST (one at a time), skipping bases already done.
L=$1; O=$2; mkdir -p "$O"
while read -r b; do
  [ -s "$O/$b.out" ] && grep -q '^DONE' "$O/$b.out" && continue
  s=$(date +%s); ./c12pairs_e brute "$b" $((b + 1)) > "$O/$b.tmp" && mv "$O/$b.tmp" "$O/$b.out"
  echo "$b $(( $(date +%s) - s ))" >> "$O/times.txt"
done < "$L"
echo "list $L finished $(date -u +%FT%TZ)"
