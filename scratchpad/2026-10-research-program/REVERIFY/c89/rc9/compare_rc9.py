#!/usr/bin/env python3
"""RC9 comparison (2026-12-16): the M4 recount of conjecture 9 against the published counts.
Usage:  python3 -I compare_rc9.py QUEUE PUB_ALL HITS_DIR RUNDIR [--partial]
  QUEUE     queue.txt (lines "B n0 count step"; every chunk of bases 27, 28, 30)
  PUB_ALL   pub_all.txt (lines "B n0 cand exact rep0 repmax repother", from the published C lines)
  HITS_DIR  directory with the published lists hits_b<B>.txt (lines "n code")
  RUNDIR    directory with <B>/<n0>.txt (one cube.c output per chunk) and progress.txt
Checks: every queue chunk has exactly one output (and one progress line), no output outside the
queue; each output's S line is that chunk with cand = count; its level counts (exact, rep0, repmax,
repother) equal the published per-chunk values; its X lines agree with its S line and, number for
number and code for code, with the published lists inside the chunk; per-base totals equal the
published P3 (97, 1,743, 509) and candidate totals.  Prints every disagreement and a last line EQUAL
or DIFFERENT.  --partial: compare only the chunks present (missing ones are counted, not errors;
totals are not checked)."""
import bisect
import os
import sys

QUEUE, PUB, HITS, RUN = sys.argv[1:5]
PARTIAL = "--partial" in sys.argv
P3 = {27: 97, 28: 1743, 30: 509}
NCAND = {27: 195528140641, 28: 7181322244728, 30: 13808714635451}
diffs = []


def diff(msg):
    diffs.append(msg)
    if len(diffs) <= 200:
        print("DIFF", msg)


queue = [tuple(int(x) for x in l.split()) for l in open(QUEUE) if l.strip()]
qkey = {}
for b, n0, c, h in queue:
    if (b, n0) in qkey:
        diff(f"queue lists chunk {b} {n0} twice")
    qkey[(b, n0)] = (c, h)
pub = {}
for l in open(PUB):
    p = [int(x) for x in l.split()]
    pub[(p[0], p[1])] = tuple(p[2:])
hits = {}
for b in (27, 28, 30):
    hl = sorted((int(l.split()[0]), int(l.split()[1])) for l in open(os.path.join(HITS, f"hits_b{b}.txt")) if l.strip())
    hits[b] = hl
prog = {}
pf = os.path.join(RUN, "progress.txt")
last = ""
if os.path.exists(pf):
    for l in open(pf):
        last = l.strip()
        p = l.split()
        if len(p) >= 4 and p[2] == "S":
            k = (int(p[1]), int(p[3]))
            prog[k] = prog.get(k, 0) + 1
if not PARTIAL and last != "all done":
    diff(f"progress.txt does not end with 'all done' (last line {last!r})")
for b in (27, 28, 30):
    d = os.path.join(RUN, str(b))
    for fn in (os.listdir(d) if os.path.isdir(d) else []):
        if fn.endswith(".txt") and (b, int(fn[:-4])) not in qkey:
            diff(f"output {b}/{fn} is not a queue chunk")
tot = {b: [0, 0, 0, 0, 0] for b in (27, 28, 30)}
done = {b: 0 for b in (27, 28, 30)}
missing = 0
for (b, n0), (c, h) in qkey.items():
    fn = os.path.join(RUN, str(b), f"{n0}.txt")
    if not os.path.exists(fn):
        missing += 1
        if not PARTIAL:
            diff(f"chunk {b} {n0}: no output")
        continue
    done[b] += 1
    if prog.get((b, n0), 0) != 1:
        diff(f"chunk {b} {n0}: {prog.get((b, n0), 0)} progress lines")
    lines = [l.split() for l in open(fn).read().splitlines()]
    S = [l for l in lines if l and l[0] == "S"]
    X = [l for l in lines if l and l[0] == "X"]
    if len(S) != 1 or lines[-1] != S[0] or len(S) + len(X) != len(lines):
        diff(f"chunk {b} {n0}: malformed output")
        continue
    s = [int(x) for x in S[0][1:9]]
    if s[:4] != [n0, c, h, c]:
        diff(f"chunk {b} {n0}: S line names {s[:4]}, queue {n0} {c} {h}")
    lev = tuple(s[4:8])
    pv = pub.get((b, n0))
    if pv is None or pv[0] != c:
        diff(f"chunk {b} {n0}: published chunk missing or cand differs ({pv})")
    elif lev != pv[1:]:
        diff(f"chunk {b} {n0}: levels mine {lev}, published {pv[1:]}")
    xs = sorted((int(x[1]), int(x[2])) for x in X)
    cnt = [sum(1 for _, k in xs if k == j) for j in range(4)]
    if tuple(cnt) != lev:
        diff(f"chunk {b} {n0}: X lines {cnt} disagree with own S line {lev}")
    hl = hits[b]
    i, j = bisect.bisect_left(hl, (n0, -1)), bisect.bisect_right(hl, (n0 + (c - 1) * h, 9))
    inside = [x for x in hl[i:j] if (x[0] - n0) % h == 0]
    if xs != inside:
        diff(f"chunk {b} {n0}: X lines differ from published list; only mine {sorted(set(xs) - set(inside))[:5]}, "
             f"only published {sorted(set(inside) - set(xs))[:5]}")
    for t, v in enumerate((c,) + lev):
        tot[b][t] += v
for b in (27, 28, 30):
    nq = sum(1 for k in qkey if k[0] == b)
    print(f"b={b}: chunks {done[b]} of {nq}, candidates {tot[b][0]:,} of {NCAND[b]:,}, "
          f"exact {tot[b][1]}, rep0 {tot[b][2]}, repmax {tot[b][3]}, repother {tot[b][4]}")
    if not PARTIAL:
        if tot[b][0] != NCAND[b]:
            diff(f"b={b}: candidates {tot[b][0]} != {NCAND[b]}")
        if tot[b][1] != P3[b]:
            diff(f"b={b}: P3 mine {tot[b][1]}, published {P3[b]}")
        pl = [sum(1 for _, k in hits[b] if k == j) for j in range(3)]
        if tot[b][1:4] != pl:
            diff(f"b={b}: levels mine {tot[b][1:4]}, published lists {pl}")
if PARTIAL:
    print(f"partial: {missing} queue chunks not present")
print(f"disagreements: {len(diffs)}")
print("EQUAL" if not diffs else "DIFFERENT")
