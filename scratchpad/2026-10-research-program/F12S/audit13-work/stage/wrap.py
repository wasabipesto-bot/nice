# usage: python3 -I wrap.py NAME REL [extra lean args...]  -> runs lean, appends one summary line to stdout
import subprocess, resource, datetime, time, sys, os
name, rel = sys.argv[1], sys.argv[2]
extra = sys.argv[3:]
out = 'build/' + rel[:-5] + '.olean'
os.makedirs(os.path.dirname(out), exist_ok=True)
log = 'logs/%s.log' % name
args = ['timeout', '900', 'lean'] + extra + (['-o', out] if '--no-olean' not in extra else []) + ['src/' + rel]
args = [a for a in args if a != '--no-olean']
t0 = datetime.datetime.utcnow().strftime('%H:%M:%S'); t = time.time()
r = subprocess.run(args, stdout=open(log, 'w'), stderr=subprocess.STDOUT)
peak = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024
txt = open(log).read()
sorry = 'declaration uses' in txt and 'sorry' in txt
print('%s exit %d %s-%s wall %.1f s peak %d MB%s' % (name, r.returncode, t0,
      datetime.datetime.utcnow().strftime('%H:%M:%S'), time.time() - t, peak, ' SORRY' if sorry else ''), flush=True)
sys.exit(3 if (r.returncode == 0 and sorry) else r.returncode)
