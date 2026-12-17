#!/usr/bin/env python3
"""RC9 2026-12-16: published per-chunk level counts for every conj-9 chunk, read from the
published runs' C lines (output only).  Run from the program root:
  python3 -I REVERIFY/c89/rc9/make_pub.py
Writes REVERIFY/c89/rc9/pub_all.txt, lines "B n0 cand exact rep0 repmax repother", and checks
that the chunks agree with queue.txt (same set, each once) and with pub_cu*.txt where present."""
import glob
LOGS = {27: "CUBE/runs/b27.log", 28: "CUBE/runs/b28.log", 30: "CUBE/runs/m4/b30_p*.log"}
D = "REVERIFY/c89/"
out = {}
for b, pat in LOGS.items():
    for fn in sorted(glob.glob(pat)):
        for line in open(fn):
            if line.startswith("C "):
                kv = dict(p.split("=", 1) for p in line.split() if "=" in p)
                k = (b, int(kv["n0"]))
                v = (int(kv["cand"]), int(kv["exact"]), int(kv["rep0"]), int(kv["repmax"]), int(kv["repother"]))
                if k in out and out[k] != v:
                    raise SystemExit(f"conflicting duplicate {k}")
                out[k] = v
q = [tuple(int(x) for x in l.split()) for l in open(D + "queue.txt") if l.strip()]
qs = {(b, n0): c for b, n0, c, h in q}
assert len(qs) == len(q), "queue has duplicates"
assert set(qs) == set(out), (len(qs), len(out))
assert all(qs[k] == out[k][0] for k in qs)
for b in (27, 28, 30):
    for l in open(D + f"pub_cu{b}.txt"):
        p = l.split()
        kv = dict(x.split("=") for x in p[2:])
        assert out[(b, int(p[0]))] == (int(p[1]), int(kv["exact"]), int(kv["rep0"]), int(kv["repmax"]), int(kv["repother"]))
with open(D + "rc9/pub_all.txt", "w") as f:
    for (b, n0), v in sorted(out.items()):
        f.write(f"{b} {n0} " + " ".join(map(str, v)) + "\n")
for b in (27, 28, 30):
    ks = [v for (bb, _), v in out.items() if bb == b]
    print(b, "chunks", len(ks), "cand", sum(v[0] for v in ks), "exact", sum(v[1] for v in ks),
          "rep0", sum(v[2] for v in ks), "repmax", sum(v[3] for v in ks), "repother", sum(v[4] for v in ks))
