#!/bin/bash
# plateau probe: beam W=6 C=3 FRAC=0.5 from seed (k d a r), one chunk of $5 seconds
k=$1; d=$2; a=$3; r=$4; secs=$5; tag=p${k}_${d}_${a}_${r}
python3 mkseed.py $k $d $a $r > seeds/$tag.txt; read h M < seeds/$tag.txt
L=$(( ((1<<k)+3)/5 )); T=$(( (1<<k)/2 ))
FRAC=0.5 nice -n 15 timeout $((secs+40)) ./inc beam $k $h $M 0 $((L-3)) $T 6 3 7 $secs runs/$tag.ck runs/$tag.log
tail -n +1 runs/$tag.log | awk "{print \$2, \$4}" | tr "\n" " "; echo
