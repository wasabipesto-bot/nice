#!/usr/bin/env python3
"""measure.py CMD...  run CMD (stdin/stdout/stderr inherited), then print to stderr its wall time and the
peak resident memory of the largest process in its tree (getrusage RUSAGE_CHILDREN ru_maxrss), and exit
with its exit code. Stand-in for /usr/bin/time -v, which eventeo does not have."""
import sys, time, subprocess, resource
t0 = time.time()
rc = subprocess.call(sys.argv[1:])
wall = time.time() - t0
ru = resource.getrusage(resource.RUSAGE_CHILDREN)
sys.stderr.write("MEASURE wall_s=%.1f peak_rss_MiB=%.0f user_s=%.1f sys_s=%.1f exit=%d\n"
                 % (wall, ru.ru_maxrss / 1024, ru.ru_utime, ru.ru_stime, rc))
sys.exit(rc)
