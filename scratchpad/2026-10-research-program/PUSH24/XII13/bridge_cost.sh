#!/bin/sh
# XII-13: cost sample of the class-restricted prober (not the run itself).  ./bridge_cost.sh > bridge_cost.out
# For each chunk of 2,000 values of M: time of the list generation (Python, mkdig3.py) and of the prober (C).
cd "$(dirname "$0")" || exit 1
t() { date +%s.%N; }
for spec in "t1all 3700000 7 100" "t1all 7000000 7 100" "t1all 10800000 7 100" "t1small 10820000 7 100" "t1small 25000000 7 100" "t1small 44180000 7 100" "t3s2 3700000 7 100" "t3s2 7870000 7 100" "t3s1 3700000 13 100" "k3 3700000 13 100"; do
  set -- $spec
  a=$(t); python3 -I mkdig3.py "$1" "$2" "$(( $2 + 2000 ))" > cost.tmp; b=$(t)
  ./probe3 run "$3" "$4" < cost.tmp > cost.out.tmp; c=$(t)
  awk -v mode="$1" -v lo="$2" -v a="$a" -v b="$b" -v c="$c" '$1=="S"{n++; split($4,x,"="); d+=x[2]; split($5,y,"="); u+=y[2]; split($6,z,"="); p+=z[2]} END{printf "%s M in [%d, %d): primes %d, digits %d, undecided digit-ends %d, cube digits computed %d (%.1f per digit-end), lists %.2f s, probe %.3f s\n", mode, lo, lo+2000, n, d, u, p, (d ? p/(2*d) : 0), b-a, c-b}' cost.out.tmp
done
rm -f cost.tmp cost.out.tmp
