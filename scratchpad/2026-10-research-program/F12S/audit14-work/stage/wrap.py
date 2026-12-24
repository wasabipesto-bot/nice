# audit 14 (round 9): python3 -I wrap.py NAME REL [extra lean args...] [--no-olean] -> runs lean, prints one summary line
import subprocess, resource, datetime, time, sys, os
name, rel = sys.argv[1], sys.argv[2]
extra = [a for a in sys.argv[3:] if a != '--no-olean']
noolean = '--no-olean' in sys.argv[3:]
out = 'build/' + rel[:-5] + '.olean'
os.makedirs(os.path.dirname(out), exist_ok=True)
log = 'logs/%s.log' % name
args = ['timeout', '900', 'lean'] + extra + ([] if noolean else ['-o', out]) + ['src/' + rel]
now = lambda: datetime.datetime.now(datetime.timezone.utc).strftime('%H:%M:%S')
t0 = now(); t = time.time()
r = subprocess.run(args, stdout=open(log, 'w'), stderr=subprocess.STDOUT)
peak = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024
txt = open(log).read()
sorry = 'declaration uses' in txt and 'sorry' in txt
print('%s exit %d %s-%s wall %.1f s peak %d MB%s' % (name, r.returncode, t0, now(), time.time() - t, peak,
      ' SORRY' if sorry else ''), flush=True)
sys.exit(3 if (r.returncode == 0 and sorry) else r.returncode)
