#!/bin/bash
# (round-14 phase-2 audit copy: LEAN_PATH adds the round-13 audit runs for R13Chk.olean)
# usage: krun14a.sh DIR Name [timeout_s] [rss_cap_MB]
# Mathlib-free compile of DIR/Name.lean to DIR/Name.olean on eventeo (a run module imports R14Chk, which imports
# R13Chk: no Mathlib, so the shared lock is not taken).  One process, nice 19.  Round 13's krun2.sh with one
# addition (lesson of round 13): EVERY process of the run is written to DIR/pids.log before it does any work,
#   PID <role> <pid> <Name> <UTC time>      roles: krun (this shell), watch (the python watcher), lean (the compiler)
#   GONE <role> <pid> <Name> <UTC time>     when that process has ended
# so that whoever has to stop a run reads the PIDs from the file and never searches the process table.
# The watcher looks at its own lean child ten times a second and kills it when its resident memory passes the
# cap (default 2000 MB) or the time limit (default 900 s).  One line per run in DIR/krun.log:
#   END Name exit <code> wall_s <s> user_s <s> peak_rss_MB <MB> <UTC time> [KILLED ...]
# A module whose .olean exists and is newer than its source is skipped (line SKIP), so a batch can be restarted.
DIR=$1
F=$2
T=${3:-900}
CAP=${4:-2000}
cd "$DIR" || exit 1
export LEAN_PATH=$PWD:$HOME/research/f12s-r13-audit/runs
L=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean
if [ -f "$F.olean" ] && [ "$F.olean" -nt "$F.lean" ]; then
  echo "SKIP $F $(date -u +%H:%M:%SZ)" >> krun.log
  exit 0
fi
echo "PID krun $$ $F $(date -u +%H:%M:%SZ)" >> pids.log
nice -n 19 python3 -I -W ignore -c "
import subprocess, resource, datetime, time, os, signal
log=open('krun.log','a')
pids=open('pids.log','a')
now=lambda: datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%SZ')
pids.write('PID watch %d $F %s\n'%(os.getpid(),now())); pids.flush()
log.write('START $F '+now()+'\n'); log.flush()
t=time.time()
p=subprocess.Popen(['$L','-o','$F.olean.part','$F.lean'],stdout=open('$F.log','w'),stderr=subprocess.STDOUT)
pids.write('PID lean %d $F %s\n'%(p.pid,now())); pids.flush()
killed=''
while p.poll() is None:
    time.sleep(0.1)
    try:
        rss=int(open('/proc/%d/statm'%p.pid).read().split()[1])*4096//2**20
    except Exception:
        rss=0
    if rss>$CAP or time.time()-t>$T:
        os.kill(p.pid, signal.SIGKILL); killed=' KILLED rss_MB %d'%rss
if p.returncode==0 and not killed:
    os.replace('$F.olean.part','$F.olean')
elif os.path.exists('$F.olean.part'):
    os.remove('$F.olean.part')
ru=resource.getrusage(resource.RUSAGE_CHILDREN)
pids.write('GONE lean %d $F %s\n'%(p.pid,now()))
log.write('END $F exit %d wall_s %.1f user_s %.1f peak_rss_MB %d %s%s\n'%(p.returncode,time.time()-t,ru.ru_utime+ru.ru_stime,ru.ru_maxrss//1024,now(),killed))
pids.write('GONE watch %d $F %s\n'%(os.getpid(),now())); pids.flush()
"
echo "GONE krun $$ $F $(date -u +%H:%M:%SZ)" >> pids.log
