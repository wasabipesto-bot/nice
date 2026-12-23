#!/usr/bin/env python3
# usage: run.py NAME [olean]  -- compiles src/NAME.lean, prints wall, peak RSS, exit code
import sys, subprocess, time, resource, os
name=sys.argv[1]; emit = len(sys.argv)>2
os.environ["PATH"]=os.path.expanduser("~/.elan/bin")+":"+os.environ["PATH"]
os.environ["LEAN_PATH"]=open("leanpath.txt").read().strip()+":"+os.path.abspath("build")
cmd=("ulimit -v 10000000; " if os.environ.get("NOULIM") is None else "")+"flock ~/research/pr-lean.lock nice -n 10 timeout 900 lake env lean -j1 "+("-o build/%s.olean "%name if emit else "")+"src/%s.lean"%name
t=time.time()
p=subprocess.run(["bash","-c",cmd],capture_output=True,text=True)
w=time.time()-t
r=resource.getrusage(resource.RUSAGE_CHILDREN)
out=p.stdout+p.stderr
open("logs/%s.log"%name,"w").write(out)
print(out[-6000:])
print("RESULT %s exit=%d wall=%.1fs cpu=%.1fs maxrss=%.0fMB"%(name,p.returncode,w,r.ru_utime+r.ru_stime,r.ru_maxrss/1024))
