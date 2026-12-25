#!/bin/sh
# Summarise prof_*.out into one markdown table (run on the M4, not on ivory).
# Columns: set, closed nodes, m(r) for r = 2,3,4,5,6,8, the largest r with m(r) >= 2, max over r of m(r) r/(B b^(1/3)) and its r,
# m1(r) for r = 2,3,4,6, max over r of m1(r) r/(B b^(1/3)).
for f in prof_*_*.out; do
  awk -v F="$f" '
    /^PROF14/ { split($2, a, "="); split($3, c, "="); set = "(" a[2] ", " c[2] ")"; nodes = $8; sub(",", "", nodes) }
    /^  r=/ { r = substr($1, 3) + 0; sub(":", "", r); m = $2; q = $3; m1 = $5; q1 = $6;
              M[r] = m; M1[r] = m1; if (m >= 2) rmax = r; if (q + 0 > best) { best = q + 0; br = r } if (q1 + 0 > best1) { best1 = q1 + 0; br1 = r } }
    END { printf("| %s | %s | %s | %s | %s | %s | %s | %s | %d | %.4f (r = %d) | %s | %s | %s | %s | %.4f (r = %d) |\n",
                 set, nodes, M[2], M[3], M[4], M[5], M[6], M[8], rmax, best, br, M1[2], M1[3], M1[4], M1[6], best1, br1) }' "$f"
done
