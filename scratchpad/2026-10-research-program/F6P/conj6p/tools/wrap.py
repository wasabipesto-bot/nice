# run a command, print wall time, peak RSS of the children and the exit code (eventeo has no /usr/bin/time)
import resource, subprocess, sys, time
t = time.time(); r = subprocess.run(sys.argv[1:])
print("=== wall %.1f s, peak RSS %d MiB, exit %d" % (time.time() - t,
      resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024, r.returncode), flush=True)
sys.exit(r.returncode)
