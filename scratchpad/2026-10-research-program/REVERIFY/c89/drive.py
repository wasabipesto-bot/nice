#!/usr/bin/env python3
"""Resumable driver: run a list of segments (n0 count step) through a binary, one process
at a time, appending each binary's output to LOG; stops starting new segments after
BUDGET wall seconds.  Segments already in LOG (an S line with the same n0 count step) are
skipped.  Usage:
  drive.py BIN LOG BUDGET segfile          segfile lines: n0 count step
  drive.py --make SEGFILE lo hi step size r1 r2 ...   split [lo,hi] classes into segments
"""
import subprocess
import sys
import time


def make(segfile, lo, hi, step, size, classes):
    with open(segfile, "w") as f:
        for r in classes:
            n0 = lo + ((r - lo) % step)
            total = (hi - n0) // step + 1 if n0 <= hi else 0
            i = 0
            while i < total:
                c = min(size, total - i)
                f.write(f"{n0 + i * step} {c} {step}\n")
                i += c


def done_set(log):
    s = set()
    try:
        for line in open(log):
            p = line.split()
            if p and p[0] == "S":
                s.add((int(p[1]), int(p[2]), int(p[3])))
    except FileNotFoundError:
        pass
    return s


def run(binp, log, budget, segfile):
    t0 = time.time()
    done = done_set(log)
    segs = [tuple(int(x) for x in l.split()) for l in open(segfile) if l.strip()]
    todo = [s for s in segs if s not in done]
    ran = 0
    for s in todo:
        if time.time() - t0 > budget:
            break
        out = subprocess.run(["nice", "-n", "15", binp] + [str(x) for x in s],
                             capture_output=True, text=True)
        if out.returncode != 0:
            print("ERROR", s, out.returncode, out.stderr.strip())
            sys.exit(1)
        lines = out.stdout.splitlines()
        assert lines and any(l.startswith("S ") for l in lines), out.stdout
        with open(log, "a") as f:
            f.write(out.stdout)
        ran += 1
    left = len(todo) - ran
    print(f"ran {ran} segments, {left} left, wall {time.time() - t0:.0f}s")


if __name__ == "__main__":
    if sys.argv[1] == "--make":
        a = sys.argv[2:]
        make(a[0], int(a[1]), int(a[2]), int(a[3]), int(a[4]), [int(x) for x in a[5:]])
    else:
        run(sys.argv[1], sys.argv[2], float(sys.argv[3]), sys.argv[4])
