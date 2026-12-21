# run a command; print wall time, peak RSS of children, exit code (stdlib only)
import resource, subprocess, sys, time
t0 = time.monotonic()
r = subprocess.run(sys.argv[1:])
w = time.monotonic() - t0
rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
print(f"=== wall {w:.1f} s, peak RSS {rss/1048576:.2f} GiB, exit {r.returncode}", flush=True)
sys.exit(r.returncode)
