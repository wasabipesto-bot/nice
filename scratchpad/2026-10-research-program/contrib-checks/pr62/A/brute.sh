#!/bin/bash
# usage: brute.sh lo hi outfile   -- all-digit run at every m = 2^i 3^j (i, j >= 3) with lo <= m < hi
lo=$1; hi=$2; out=$3
/opt/homebrew/bin/python3 -I -c "
f=sorted(2**i*3**j for i in range(3,60) for j in range(3,40) if $lo<=2**i*3**j<$hi)
print(' '.join(map(str,f)))" > $out.bases
for m in $(cat $out.bases); do ./cert A $m; done > $out 2>&1
echo DONE >> $out
