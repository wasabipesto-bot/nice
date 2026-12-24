#!/bin/bash
# round-12 phase-2 audit rebuild from empty (auditor's own tree); detached; one lock acquisition per module
cd ~/research/f12s-r12-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat ~/research/f12s-r8-audit/leanpath.txt):$HOME/research/f12s-r8-audit/build:$HOME/research/f12s-r10-audit/build:$HOME/research/f12s-r11-audit/build:$PWD/build
echo "START $(date -u +%FT%TZ) load $(cut -d' ' -f1 /proc/loadavg) avail_MB $(free -m | awk '/Mem:/{print $7}')"
status=0
for M in $(cat order-all.txt); do
  h=$(sha256sum src/$M.lean | cut -c1-64)
  grep -q "$h  $M.lean" ivory-src.sha256 || grep -q "$h  $M.lean" extra-src.sha256 || { echo "SHA MISMATCH $M"; status=9; break; }
  flock -w 3000 ~/research/pr-lean.lock nice -n 10 python3 -I -c "
import subprocess,resource,sys,time,datetime
a=open('/proc/meminfo').read().split('MemAvailable:')[1].split()[0]
t0=datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%S'); t=time.time()
r=subprocess.run(['timeout','900','lean','-o','build/$M.olean','src/$M.lean'],stdout=open('logs/$M.log','w'),stderr=subprocess.STDOUT)
print('$M exit',r.returncode,'start',t0,'wall %.1f s peak %d MB avail_before %d MB'%(time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024,int(a)//1024),flush=True)
sys.exit(r.returncode)" >> run.log 2>&1 || { echo "FAILED $M"; status=1; break; }
done
echo "END $(date -u +%FT%TZ) status $status"
