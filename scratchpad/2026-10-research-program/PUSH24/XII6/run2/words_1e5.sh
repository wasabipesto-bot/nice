#!/bin/sh
# run2: c12x fast vs c12_128 search (no sieve) on three blocks near 10^5 that contain words through the digit sum
# (the 2026-12-15 write-up found exact-checked words at 100,665, 101,625, 104,265): words and per-base surv/dsok/nice.
cd ~/claude/c12-run2
X=${X:-c12x_v2}
date -u
: > s128_1e5b.out; : > x_1e5b.out
for r in "100600 100700" "101600 101650" "104250 104280"; do
  set -- $r
  C12_WORDS=1 ./c12_128 search $1 $2 >> s128_1e5b.out
  ./$X fast $1 $2 >> x_1e5b.out
done
grep "^W" s128_1e5b.out | sort > a_1e5b.txt; grep "^W" x_1e5b.out | cut -d" " -f1-6 | sort > b_1e5b.txt
echo "words: c12_128 $(wc -l < a_1e5b.txt), c12x $(wc -l < b_1e5b.txt)"; cmp a_1e5b.txt b_1e5b.txt && echo "words IDENTICAL"
grep "^W" x_1e5b.out
awk '/^b / && $4 != "-" {print $2, $18, $20, $22}' s128_1e5b.out | sort > c_1e5b.txt
awk '/^S /{b=$2; for(i=1;i<=NF;i++){split($i,kv,"="); v[kv[1]]=kv[2]}; print b, v["surv"], v["dsok"], v["nice"]}' x_1e5b.out | sort > d_1e5b.txt
echo "bases: $(wc -l < c_1e5b.txt) / $(wc -l < d_1e5b.txt); bases with survivors: $(awk '$2>0' d_1e5b.txt | wc -l)"
cmp c_1e5b.txt d_1e5b.txt && echo "per-base surv, dsok, nice IDENTICAL"
date -u
