#!/bin/bash
# referee run on the M4: one process chain, sequential
cd ~/claude/w2-p4-ref || exit 1
cc -O2 -o ref ref.c -lm || exit 1
date -u > run_m4.out
./ref count 29 0,1 1,2 26,27,28 2,5,9,13 >> run_m4.out
date -u >> run_m4.out
for b in 5 7 11 13 17 19 23 29 31 37 41 43 47; do ./ref low $b 3 >> low.out; done
for b in 53 59 61 67 71 73 79 83 89 97 101 103 107 109 113 127 131 137 139 149 151 157 163 167 173 179 181 191 193 197 199; do ./ref low $b 2 >> low.out; done
for b in 4 6 8 9 12 16 18 25 27 30 32 36 48 49 60 64 72 81 100; do ./ref low $b 3 >> lowc.out; done
for b in 125 128 144 210 243 256; do ./ref low $b 2 >> lowc.out; done
date -u >> run_m4.out
echo done >> run_m4.out
