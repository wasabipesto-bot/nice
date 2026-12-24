#!/bin/bash
# usage: krun.sh Name [timeout_s] [rss_cap_MB]
# Mathlib-free compile of Name.lean in ~/research/design13 (no Mathlib import, so not under the shared lock);
# one process, nice 19; the wrapper kills its own lean child (by its recorded PID) when the child's resident
# memory passes the cap (default 2500 MB); wall time and peak RSS as in the rounds' compile.sh
cd ~/research/design13 || exit 1
export LEAN_PATH=$PWD
L=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean
T=${2:-1500}
CAP=${3:-2500}
F=$1
nice -n 19 python3 -I -W ignore -c "
import subprocess, resource, datetime, time, os, signal
log=open('krun.log','a')
now=lambda: datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%SZ')
log.write('START $F '+now()+'\n'); log.flush()
t=time.time()
p=subprocess.Popen(['$L','-o','$F.olean','$F.lean'],stdout=open('$F.log','w'),stderr=subprocess.STDOUT)
killed=''
while p.poll() is None:
    time.sleep(0.1)
    try:
        rss=int(open('/proc/%d/statm'%p.pid).read().split()[1])*4096//2**20
    except Exception:
        rss=0
    if rss>$CAP or time.time()-t>$T:
        os.kill(p.pid, signal.SIGKILL); killed=' KILLED rss_MB %d'%rss
log.write('END $F exit %d wall_s %.1f peak_rss_MB %d %s%s\n'%(p.returncode,time.time()-t,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss//1024,now(),killed))
"
