#!/bin/sh
# XII-9: the finite range below M0 = 10^6: the exact all-digit program (PUSH24/XII6/bridge.c, compiled unmodified
# inside ./ends) on every base b = 9M + 1, M prime, 1,000,000 < b < 9,000,001 (file fr_bases.txt).
#
#   for i in 0 1 2; do nohup nice -n 10 ./fr_run.sh $i 3 > fr_run.$i.log 2>&1 & done      three processes
#
# Process I of N takes the lines of fr_bases.txt whose index is I modulo N (cost is proportional to b, so the
# parts are balanced).  Each base's output is kept in fr/b_<base>.out and is complete iff its last line is
# "DONE b b+1"; complete bases are skipped, so the script can be stopped and restarted at any time.
# Verify with   python3 -I fr_merge.py fr_bases.txt fr        (exit 0 and "VERIFIED" iff complete and consistent).
cd "$(dirname "$0")" || exit 1
[ -x ends ] || cc -O2 -o ends ends.c || exit 1
[ -f fr_bases.txt ] || { python3 -I mkbases9.py range 111112 1000000 1 fr_bases && mv fr_bases.0.txt fr_bases.txt; } || exit 1
i=$1; n=$2
mkdir -p fr
k=0
while read -r b; do
  if [ $((k % n)) -eq "$i" ]; then
    f=fr/b_$b.out
    if ! tail -1 "$f" 2>/dev/null | grep -q "^DONE $b $((b + 1))\$"; then
      ./ends run "$b" "$((b + 1))" > "$f.tmp" && mv "$f.tmp" "$f" || { echo "$(date -u +%FT%TZ) FAIL $b" >> fr/progress.$i.log; exit 1; }
    fi
  fi
  k=$((k + 1))
done < fr_bases.txt
echo "$(date -u +%FT%TZ) ALL DONE part $i of $n" >> fr/progress.$i.log
