#!/bin/sh
# XII-13: validation of the kill-test driver on ten bases b = 3M + 1 (M prime), before use.
#  (1) bridge.c's own sievetest at the kill test's cut m/25: every digit of the base, sieve decision vs exact end;
#  (2) the E lines of `ends` at cut m/25 against a brute-force list (exact J and K of every digit, no sieve).
cd "$(dirname "$0")" || exit 1
for M in 3347 5003 8009 12007 17011 23003 30011 40009 52009 66601; do
  b=$((3 * M + 1))
  ./ends sievetest "$b" "$((b + 1))" 1 25
  ./ends ends 1 25 "$b" | grep '^E' > v_a.tmp
  ./ends brutelist 1 25 "$b" | grep '^E' > v_b.tmp
  if cmp -s v_a.tmp v_b.tmp; then echo "b=$b ends(1/25) == brute list: identical, $(wc -l < v_a.tmp) E lines"; else echo "b=$b ends(1/25) vs brute: DIFFERENT"; fi
done
rm -f v_a.tmp v_b.tmp
