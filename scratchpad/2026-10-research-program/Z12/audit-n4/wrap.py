# N4 audit (auditor's own): run one lean compile, record start, exit, wall time and peak RSS.
import subprocess, resource, time, datetime, sys, os
R, F = sys.argv[1], sys.argv[2]
now = lambda: datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
print('LOCKED ' + F + ' ' + now(), flush=True)
t = time.time()
olean = R + '/build/' + F + '.olean'
cmd = ['systemd-run', '--user', '--scope', '-q', '-p', 'MemoryMax=10G', '-p', 'MemorySwapMax=0',
       'timeout', '1500', 'lean', '-o', olean, F + '.lean']
with open(R + '/logs/' + F + '.log', 'w') as log:
    r = subprocess.run(cmd, stdin=subprocess.DEVNULL, stdout=log, stderr=subprocess.STDOUT)
if r.returncode != 0 and os.path.exists(olean):
    os.remove(olean)
peak = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024
print('DONE %s %s wall_s %.1f peak_rss_MB %d' % (F, now(), time.time() - t, peak), flush=True)
print('EXIT %d %s' % (r.returncode, F), flush=True)
