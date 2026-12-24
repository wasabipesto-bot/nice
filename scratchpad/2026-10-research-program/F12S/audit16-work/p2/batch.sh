#!/bin/bash
# round-11 phase-2 audit rebuild (auditor's own tree): usage batch.sh Mod1 Mod2 ...  (foreground; one lock acquisition)
cd ~/research/f12s-r11-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat ~/research/f12s-r8-audit/leanpath.txt):$HOME/research/f12s-r8-audit/build:$HOME/research/f12s-r10-audit/build:$PWD/build
printf '%s\n' "$@" > batch.txt
echo "WAIT $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) avail_MB $(free -m | awk '/Mem:/{print $7}') $*"
set -o pipefail
flock -w 240 ~/research/pr-lean.lock bash -c '
set -o pipefail; s=$SECONDS
echo "LOCK $(date -u +%T)"
while read M; do
  [ $((SECONDS-s)) -ge 150 ] && { echo "DEFER $M"; continue; }
  a=$(free -m | awk "/Mem:/{print \$7}"); [ "$a" -lt 8000 ] && { echo "LOWMEM $a DEFER $M"; continue; }
  h=$(sha256sum src/$M.lean | cut -c1-64)
  grep -q "$h  $M.lean" ivory-src.sha256 || grep -q "$h  $M.lean" audit-src.sha256 || { echo "SHA MISMATCH $M"; exit 9; }
  t0=$(date -u +%T)
  nice -n 10 python3 -I -c "
import subprocess,resource,sys,time
t=time.time()
r=subprocess.run([\"timeout\",\"300\",\"lean\",\"-o\",\"build/$M.olean\",\"src/$M.lean\"],stdout=open(\"logs/$M.log\",\"w\"),stderr=subprocess.STDOUT)
print(\"$M exit\",r.returncode,\"start $t0 wall %.1f s peak %d MB\"%(time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024))
sys.exit(r.returncode)" | tee -a run.log || { echo "FAILED $M"; exit 1; }
done < batch.txt' || echo "LOCK-OR-FAIL status $?"
echo "END $(date -u +%T)"
