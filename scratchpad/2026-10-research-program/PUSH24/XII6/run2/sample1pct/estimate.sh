#!/bin/bash
# Estimate of the sample's cost from the timing runs (run in ~/claude/c12-sample on the M4).
# timing/: the first 2 draws of every stratum (200 bases, one process): each stands for 600 of the 120,000 sample
# bases (300 of 60,000; 150 of 30,000).  timing_x/: 10 of the extra bases (one process).
# Extra bases outside the sample = lines of run/work_order.txt minus 120,000 (or minus the reduced sample size).
cd ~/claude/c12-sample
NX=$(awk 'NR==FNR{a[$1]=1;next} !($1 in a)' sample_bases.txt extra_bases.txt | wc -l)
awk -v nx="$NX" 'FNR==NR{s+=$2; n++; if ($2>mx) mx=$2; next} {xs+=$2; xn++}
  END{ mx_ = xs/xn;
       printf "timed sample bases %d, sum %.1f s, mean %.3f s, slowest %.3f s; extra bases timed %d, mean %.3f s; extra bases outside the sample %d\n", n, s, s/n, mx, xn, mx_, nx;
       for (k = 1; k <= 4; k *= 2) {
         per = 1200 / k; tot = s * per / 2 + nx * mx_;
         printf "sample %6d (+%d extra): one-process %.1f h; with 5 processes (ideal) %.2f h\n", 120000 / k, nx, tot/3600, tot/3600/5 } }' \
  timing/out/t0.txt timing_x/out/t0.txt
