#!/bin/bash
# compile one extra module of the auditor (AuditR12) in the audit tree, foreground, one lock acquisition
cd ~/research/f12s-r12-audit || exit 1
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH=$(cat ~/research/f12s-r8-audit/leanpath.txt):$HOME/research/f12s-r8-audit/build:$HOME/research/f12s-r10-audit/build:$HOME/research/f12s-r11-audit/build:$PWD/build
M=$1
h=$(sha256sum src/$M.lean | cut -c1-64); grep -q "$h  $M.lean" audit-src.sha256 || { echo "SHA MISMATCH $M"; exit 9; }
echo "load $(cut -d' ' -f1 /proc/loadavg) avail_MB $(free -m | awk '/Mem:/{print $7}')"
flock -w 400 ~/research/pr-lean.lock nice -n 10 python3 -I -c "
import subprocess,resource,sys,time,datetime
t0=datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%S'); t=time.time()
r=subprocess.run(['timeout','400','lean','-o','build/$M.olean','src/$M.lean'],stdout=open('logs/$M.log','w'),stderr=subprocess.STDOUT)
print('$M exit',r.returncode,'start',t0,'wall %.1f s peak %d MB'%(time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024),flush=True)
sys.exit(r.returncode)" | tee -a run.log
