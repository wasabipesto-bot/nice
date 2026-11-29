#!/bin/bash
# ab.sh RUN A B KIND...: timing, RTX 3060, two alternating rounds (round 2 in the other order) of bin/fx-A-bench-* /
# bin/B-bench-* (B given in full, e.g. fx-b3 or hk1), KIND among cu64n vk64n cu65 vk65: base 64 narrow (warm-up
# 4095, timed 77777, group 128, --no-cpu-check) or base 65 wide (warm-up 13731, timed 77777, group 128, no CPU
# check). Output $R/runs/RUN/ via run_b65.sh.
. "$HOME/research/scripts/env.sh"
S=$R/b65/scripts; RUN=$1; A=$2; B=$3; shift 3
N64="--threads 5 --fields 4095,77777 --group 128 --no-cpu-check"; W65="--base 65 --fields 13731,77777 --group 128"
c() { n=$1; tag=$2; rt=$3; ex=$4; shift 4; [ -e $R/fix/stop ] && { echo stopped >> $R/runs/$RUN/rc.txt; exit 0; }
  bash $S/run_b65.sh $RUN $n $tag/$ex $rt -- "$@"; }
for k in "$@"; do for r in 1 2; do
  if [ $r = 1 ]; then X=$A; Y=$B; else X=$B; Y=$A; fi
  for t in $X $Y; do
    case $k in
      cu64n) c ${k}_${t}_$r $t-bench-cuda cuda midout_bench $N64 ;;
      vk64n) c ${k}_${t}_$r $t-bench-spv vk midout_bench $N64 ;;
      cu65) c ${k}_${t}_$r $t-bench-cuda cuda midout_wide_bench $W65 ;;
      vk65) c ${k}_${t}_$r $t-bench-spv vk midout_wide_bench $W65 ;;
    esac
  done
done; done
echo done >> $R/runs/$RUN/done
