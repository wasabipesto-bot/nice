#!/bin/bash
# round-15 phase-2 audit: Mathlib-importing compiles in my tree, one module at a time, one lock acquisition each.
# usage: mbatch15.sh LIST NAME   (NAME.run.log; NAME.driver.log with end line "END <time> status N";
# every process it starts writes "PID <role> <pid>" / "GONE <role> <pid>" to pids.log)
cd ~/research/f12s-r15-audit/p2 || exit 1
export PATH=$HOME/.elan/bin:$PATH
A=$HOME/research
export LEAN_PATH=$PWD/build:$(cat $A/f12s-r8-audit/leanpath.txt):$A/f12s-r8-audit/build:$A/f12s-r10-audit/build:$A/f12s-r11-audit/build:$A/f12s-r12-audit/build:$A/f12s-r13-audit/runs:$A/f12s-r13-audit/build:$A/f12s-r14-audit/runs:$A/f12s-r14-audit/build
LIST=$1; NAME=$2
echo "PID mbatch $$ $NAME $(date -u +%FT%TZ)" >> pids.log
echo "START $(date -u +%FT%TZ)" > $NAME.driver.log
status=0
for M in $(cat $LIST); do
  h=$(sha256sum src/$M.lean | cut -c1-64)
  grep -q "^$h  $M.lean" ivory-src.sha256 || grep -q "^$h  $M.lean" extra-src.sha256 || { echo "SHA MISMATCH $M" >> $NAME.driver.log; status=9; break; }
  flock -w 5000 $A/pr-lean.lock nice -n 10 python3 -I -c "
import subprocess,resource,sys,time,datetime,os
pids=open('pids.log','a')
pids.write('PID mpy %d $M\n'%os.getpid()); pids.flush()
a=open('/proc/meminfo').read().split('MemAvailable:')[1].split()[0]
t0=datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%S'); t=time.time()
p=subprocess.Popen(['timeout','900','lean','-o','build/$M.olean','src/$M.lean'],stdout=open('logs/$M.log','w'),stderr=subprocess.STDOUT)
pids.write('PID mlean %d $M\n'%p.pid); pids.flush()
p.wait()
pids.write('GONE mlean %d $M\n'%p.pid)
print('$M exit',p.returncode,'start',t0,'wall %.1f s peak %d MB avail_before %d MB'%(time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024,int(a)//1024),flush=True)
pids.write('GONE mpy %d $M\n'%os.getpid()); pids.close()
sys.exit(p.returncode)" >> $NAME.run.log 2>&1 || { echo "FAILED $M" >> $NAME.driver.log; status=1; break; }
done
echo "END $(date -u +%FT%TZ) status $status" >> $NAME.driver.log
echo "GONE mbatch $$ $NAME $(date -u +%FT%TZ)" >> pids.log
