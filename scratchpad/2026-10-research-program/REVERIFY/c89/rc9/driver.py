#!/usr/bin/env python3
"""RC9 driver (2026-12-16): full independent recount of conjecture 9's chunks with the
verifier's cube.c, on the M4.  Usage (from the run directory):

  nohup nice -n 19 python3 -I driver.py QUEUE OUTDIR BINPREFIX NPROC > driver.log 2>&1 &

QUEUE lines "B n0 count step".  Each chunk runs as BINPREFIX<B> n0 count step (the children
inherit niceness 19), at most NPROC at a time.  stdout goes to OUTDIR/<B>/<n0>.tmp and is renamed
to OUTDIR/<B>/<n0>.txt only when the child exited 0 and its last line is the S line of that
chunk: a chunk is done iff its .txt exists, and a restart skips done chunks (stale .tmp files are
overwritten).  For every finished chunk one line "<utc> <B> <S line>" is appended to
OUTDIR/progress.txt; failures go to OUTDIR/errors.txt and are not retried in this run.  When
every chunk of QUEUE is done and no child is left, the line "all done" is appended to progress.txt.
PIDs: OUTDIR/pids_at_launch.txt gets one line per launch (driver PID, first NPROC child PIDs);
OUTDIR/workers_now.txt always holds the driver PID and the PIDs of the running children."""
import os
import subprocess
import sys
import time

QUEUE, OUT, BIN, NPROC = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])


def utc():
    return time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())


def path(b, n0, ext):
    return os.path.join(OUT, str(b), f"{n0}.{ext}")


def write_now(running):
    tmp = os.path.join(OUT, "workers_now.tmp")
    with open(tmp, "w") as f:
        f.write(f"driver {os.getpid()}\n")
        for p, _ in running:
            f.write(f"worker {p.pid}\n")
    os.replace(tmp, os.path.join(OUT, "workers_now.txt"))


queue = [tuple(int(x) for x in l.split()) for l in open(QUEUE) if l.strip()]
for b in {q[0] for q in queue}:
    os.makedirs(os.path.join(OUT, str(b)), exist_ok=True)
todo = [q for q in queue if not os.path.exists(path(q[0], q[1], "txt"))]
print(f"{utc()} driver pid {os.getpid()}: {len(queue)} chunks, {len(queue) - len(todo)} done, "
      f"{len(todo)} to run, {NPROC} processes", flush=True)
running = []
logged = False
errors = 0
while todo or running:
    changed = False
    while todo and len(running) < NPROC:
        b, n0, c, h = todo.pop(0)
        fo = open(path(b, n0, "tmp"), "w")
        p = subprocess.Popen([f"{BIN}{b}", str(n0), str(c), str(h)], stdout=fo,
                             stderr=subprocess.PIPE, text=True)
        fo.close()
        running.append((p, (b, n0, c, h)))
        changed = True
    if not logged and (len(running) == NPROC or not todo):
        with open(os.path.join(OUT, "pids_at_launch.txt"), "a") as f:
            f.write(f"{utc()} driver {os.getpid()} workers {' '.join(str(p.pid) for p, _ in running)}\n")
        logged = True
    fin = [r for r in running if r[0].poll() is not None]
    for r in fin:
        p, (b, n0, c, h) = r
        running.remove(r)
        changed = True
        err = p.stderr.read()
        p.stderr.close()
        lines = open(path(b, n0, "tmp")).read().splitlines()
        last = lines[-1].split() if lines else []
        ok = (p.returncode == 0 and len(last) == 10 and last[0] == "S"
              and [int(x) for x in last[1:4]] == [n0, c, h])
        if ok:
            os.replace(path(b, n0, "tmp"), path(b, n0, "txt"))
            with open(os.path.join(OUT, "progress.txt"), "a") as f:
                f.write(f"{utc()} {b} {' '.join(last)}\n")
        else:
            errors += 1
            with open(os.path.join(OUT, "errors.txt"), "a") as f:
                f.write(f"{utc()} {b} {n0} {c} {h} rc={p.returncode} err={err.strip()!r}\n")
    if changed:
        write_now(running)
    if not fin:
        time.sleep(1)
missing = [q for q in queue if not os.path.exists(path(q[0], q[1], "txt"))]
with open(os.path.join(OUT, "progress.txt"), "a") as f:
    f.write("all done\n" if not missing else f"{utc()} stopped: {len(missing)} chunks not done, {errors} errors\n")
print(f"{utc()} driver exits: missing {len(missing)}, errors {errors}", flush=True)
