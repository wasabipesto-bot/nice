#!/usr/bin/env python3
"""Run c12x over a list of bases with W workers, one base per program call, resumable.  (Python 3, standard library)

    nohup nice -n 19 python3 -I driver.py RUNDIR WORKERS > RUNDIR/driver.log 2>&1 &

RUNDIR must hold `work_order.txt` (one base per line) and the binary `c12x`.
Worker w (0 .. W-1) takes the lines i of work_order.txt with i % W == w, in order.  For each base b it runs
`c12x run b b` with stdout to RUNDIR/tmp/wW.cur and stderr to RUNDIR/tmp/wW.err, and then:
  - exit 0 and last line exactly "DONE b b": the output (the base's J/A/W lines, its S line and the DONE line, which
    is the per-base DONE marker) is appended to RUNDIR/out/wW.txt and flushed; the wall time to RUNDIR/out/tW.txt;
  - otherwise: a line "b exit=CODE" (CODE negative = killed by that signal; "badtail" when exit 0 without the
    DONE line) is appended to RUNDIR/FAILURES, the output and stderr are kept as RUNDIR/failed/b.out, b.err, and
    the worker goes on with its next base.
Resume: start the same command again.  At start every out/wW.txt is cut back to the end of its last "DONE" line
(a half-written tail from a kill is dropped), and every base with a "DONE b b" line in any out/w*.txt or a line in
FAILURES is skipped.  (Failed bases are not retried; delete their FAILURES line to retry them.)
Files: RUNDIR/DRIVER.pid (this process), RUNDIR/CHILDREN.pid (the running c12x PIDs, one per line, rewritten
whenever one starts or ends), RUNDIR/progress.txt (one line: done, failed, total, UTC time; rewritten after every
base), RUNDIR/FINISHED (written, with the same line, when no base is left).  SIGTERM to DRIVER.pid: the driver
kills its running children (by their PIDs), deletes their partial outputs and exits; a resume redoes those bases."""
import sys, os, subprocess, signal, time

d, W = sys.argv[1], int(sys.argv[2])
P = lambda *x: os.path.join(d, *x)
for sub in ('out', 'tmp', 'failed'):
    os.makedirs(P(sub), exist_ok=True)
prog = os.path.abspath(P('c12x'))
order = [int(x) for x in open(P('work_order.txt')) if x.strip()]
total = len(order)


def utc():
    return time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())


# resume: cut each output file back to its last DONE line, collect finished and failed bases
done = set()
for w in range(W):
    fn = P('out', 'w%d.txt' % w)
    if not os.path.exists(fn):
        continue
    data = open(fn, 'rb').read()
    parts = data.split(b'\n')           # the last part is the text after the last newline (b'' if none)
    keep, pos = 0, 0
    for ln in parts[:-1]:               # complete lines only
        pos += len(ln) + 1
        if ln.startswith(b'DONE '):
            keep = pos
    if keep != len(data):
        with open(fn, 'r+b') as f:
            f.truncate(keep)
        sys.stdout.write('%s resume: cut %d bytes from %s\n' % (utc(), len(data) - keep, fn))
    for ln in open(fn):
        if ln.startswith('DONE '):
            x, y = ln.split()[1:3]
            if x != y:
                raise SystemExit('bad DONE line in %s: %s' % (fn, ln))
            done.add(int(x))
failed = set()
if os.path.exists(P('FAILURES')):
    for ln in open(P('FAILURES')):
        if ln.strip():
            failed.add(int(ln.split()[0]))
queues = [[b for i, b in enumerate(order) if i % W == w and b not in done and b not in failed] for w in range(W)]
ndone, nfail = len(done & set(order)), len(failed & set(order))
open(P('DRIVER.pid'), 'w').write('%d\n' % os.getpid())
sys.stdout.write('%s start: pid %d, workers %d, total %d, already done %d, failed %d, to do %d\n'
                 % (utc(), os.getpid(), W, total, ndone, nfail, sum(map(len, queues))))
sys.stdout.flush()

running = {}          # pid -> (w, b, Popen, t0)


def write_children():
    with open(P('CHILDREN.pid.new'), 'w') as f:
        f.write(''.join('%d\n' % pid for pid in sorted(running)))
    os.replace(P('CHILDREN.pid.new'), P('CHILDREN.pid'))


def progress(final=False):
    line = 'done %d failed %d total %d at %s%s\n' % (ndone, nfail, total, utc(), ' FINISHED' if final else '')
    with open(P('progress.txt.new'), 'w') as f:
        f.write(line)
    os.replace(P('progress.txt.new'), P('progress.txt'))
    return line


def on_term(sig, frm):
    for pid, (w, b, p, t0) in list(running.items()):
        try:
            os.kill(pid, signal.SIGKILL)
            os.waitpid(pid, 0)
        except OSError:
            pass
        for x in ('cur', 'err'):
            try:
                os.remove(P('tmp', 'w%d.%s' % (w, x)))
            except OSError:
                pass
    running.clear(); write_children()
    sys.stdout.write('%s stopped by signal %d; resume redoes the bases that were running\n' % (utc(), sig))
    sys.stdout.flush()
    os._exit(0)


signal.signal(signal.SIGTERM, on_term)
signal.signal(signal.SIGINT, on_term)


def start(w):
    if not queues[w]:
        return
    b = queues[w].pop(0)
    fo = open(P('tmp', 'w%d.cur' % w), 'wb'); fe = open(P('tmp', 'w%d.err' % w), 'wb')
    p = subprocess.Popen([prog, 'run', str(b), str(b)], stdout=fo, stderr=fe)
    fo.close(); fe.close()
    running[p.pid] = (w, b, p, time.time())
    write_children()


progress()
for w in range(W):
    start(w)
while running:
    pid, status = os.wait()
    if pid not in running:
        continue
    w, b, p, t0 = running.pop(pid)
    dt = time.time() - t0
    code = os.WEXITSTATUS(status) if os.WIFEXITED(status) else -os.WTERMSIG(status)
    cur, err = P('tmp', 'w%d.cur' % w), P('tmp', 'w%d.err' % w)
    out = open(cur, 'rb').read()
    lines = out.rstrip(b'\n').split(b'\n')
    if code == 0 and out.endswith(b'\n') and lines[-1] == ('DONE %d %d' % (b, b)).encode():
        with open(P('out', 'w%d.txt' % w), 'ab') as f:
            f.write(out); f.flush(); os.fsync(f.fileno())
        with open(P('out', 't%d.txt' % w), 'a') as f:
            f.write('%d %.3f\n' % (b, dt))
        ndone += 1
    else:
        os.replace(cur, P('failed', '%d.out' % b)); os.replace(err, P('failed', '%d.err' % b))
        with open(P('FAILURES'), 'a') as f:
            f.write('%d exit=%s\n' % (b, code if code != 0 else 'badtail'))
        nfail += 1
        sys.stdout.write('%s FAILURE b=%d exit=%s\n' % (utc(), b, code if code != 0 else 'badtail')); sys.stdout.flush()
    write_children()
    progress()
    start(w)
line = progress(final=True)
open(P('FINISHED'), 'w').write(line)
sys.stdout.write('%s %s' % (utc(), line))
