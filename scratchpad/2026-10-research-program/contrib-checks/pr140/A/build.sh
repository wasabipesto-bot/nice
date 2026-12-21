#!/bin/bash
# PR 140 referee A: compile contributed files (and my OddCert, my check file) one at a time on top of the
# full conj12s build copied from f12s-int/build. Never lake update / cache get / lake build.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/pr140-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p logs
for m in ${MODS:-MixedCheck CubeRoots MixedClasses Rotation SixPairs Gaps Boundary ShortStep BoundaryGaps OddCert FourThree}; do
  for try in 1 2 3 4 5; do
    av=$(free -g | awk '/^Mem:/{print $7}')
    [ "$av" -ge 9 ] && break
    echo "=== $m: only ${av} GB available at $(date -u +%FT%TZ), waiting 60 s" | tee -a summary.txt
    sleep 60
  done
  if [ "$av" -lt 9 ]; then echo "=== $m NOT COMPILED: memory" | tee -a summary.txt; break; fi
  echo "=== $m start $(date -u +%FT%TZ) avail ${av}G sha $(sha256sum src/$m.lean | cut -c1-16)" | tee -a summary.txt
  flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 python3 -I wrap.py timeout 900 lean -o build/$m.olean src/$m.lean > logs/$m.log 2>&1
  e=$?
  echo "=== $m end $(date -u +%FT%TZ) exit $e; $(tail -1 logs/$m.log)" | tee -a summary.txt
  [ $e -ne 0 ] && break
done
echo "=== done $(date -u +%FT%TZ)" | tee -a summary.txt
