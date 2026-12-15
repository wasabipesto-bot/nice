#!/usr/bin/env python3
"""Continuation verifier, 2026-12-15: run queue.txt ("B n0 count step") with at most TWO
child processes at a time (nice -n 15 cubeH<B>, built with -DHITONLY), waiting for both;
appends each child's output to run_h<B>.log; skips chunks already present (S line with the same
n0 count step) in run_h<B>.log or in the first verifier's run_cu<B>.log.  Starts no new chunk
after WALL seconds; every child runs under `timeout` set so that it ends by DEAD = WALL + 75
seconds after the start (a chunk killed there is counted as timed out and rerun next time).  Appends a line "T <utc> chunks <k> cpu_children <s>" to tally.txt.
Not detached: the caller waits for it.  Usage: drive2.py WALL [MAXCHUNKS]"""
import os
import resource
import subprocess
import sys
import time

WALL = float(sys.argv[1])
MAXC = int(sys.argv[2]) if len(sys.argv) > 2 else 10 ** 9


def done_set(fns):
    s = set()
    for fn in fns:
        if os.path.exists(fn):
            for line in open(fn):
                p = line.split()
                if p and p[0] == "S":
                    s.add((int(p[1]), int(p[2]), int(p[3])))
    return s


t0 = time.time()
queue = [tuple(int(x) for x in l.split()) for l in open("queue.txt") if l.strip()]
done = {b: done_set([f"run_h{b}.log", f"run_cu{b}.log"]) for b in (27, 28, 30)}
todo = [q for q in queue if q[1:] not in done[q[0]]]
running = []
started = finished = 0
errors = 0
timedout = 0
while todo or running:
    while todo and len(running) < 2 and time.time() - t0 < WALL and started < MAXC:
        b, n0, c, h = todo.pop(0)
        left = int(WALL + 75 - (time.time() - t0))
        p = subprocess.Popen(["timeout", str(left), "nice", "-n", "15", f"./cubeH{b}", str(n0), str(c), str(h)],
                             stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        running.append((p, b))
        started += 1
    if not running:
        break
    fin = [r for r in running if r[0].poll() is not None]
    if not fin:
        time.sleep(0.5)
        continue
    p, b = fin[0]
    running.remove(fin[0])
    out, err = p.communicate()
    if p.returncode == 124:
        timedout += 1
        continue
    if p.returncode != 0 or not any(l.startswith("S ") for l in out.splitlines()):
        print("ERROR", b, p.args, p.returncode, err.strip())
        errors += 1
        continue
    with open(f"run_h{b}.log", "a") as f:
        f.write(out)
    finished += 1
ru = resource.getrusage(resource.RUSAGE_CHILDREN)
cpu = ru.ru_utime + ru.ru_stime
with open("tally.txt", "a") as f:
    f.write(f"T {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())} chunks {finished} "
            f"cpu_children {cpu:.1f} errors {errors} timedout {timedout}\n")
print(f"finished {finished} chunks, errors {errors}, timed out {timedout}, left {len(todo)}, wall {time.time() - t0:.0f}s, "
      f"child cpu {cpu:.0f}s")
