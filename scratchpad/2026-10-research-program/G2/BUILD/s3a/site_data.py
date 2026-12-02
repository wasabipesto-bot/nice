#!/usr/bin/env python3
"""Simulated n-range history for the site's local database: claims.csv and submissions.csv for bases 35 and 40.
usage: site_data.py FIELDS_CSV OUTDIR   (FIELDS_CSV: id,base_id,range_size ordered by id)"""
import csv, json, math, sys, datetime
fields = [(int(r[0]), int(r[1]), int(r[2])) for r in csv.reader(open(sys.argv[1]))]
out = sys.argv[2]
users = ["alice", "bob", "carol", "dave", "erin"]
t0 = datetime.datetime(2026, 11, 1, tzinfo=datetime.timezone.utc)
def dist(b, size):
    w = [math.exp(-((k - 0.62 * b) ** 2) / (2 * (0.07 * b) ** 2)) for k in range(1, b + 1)]
    s = sum(w); c = [int(size * x / s) for x in w]
    c[w.index(max(w))] += size - sum(c)
    return [{"num_uniques": k, "count": c[k - 1], "niceness": k / b, "density": c[k - 1] / size}
            for k in range(1, b + 1)]
claims, subs = [], []
def add(fid, mode, user, i, d, numbers):
    cid = len(claims) + 1
    t = t0 + datetime.timedelta(seconds=i * 97)
    claims.append([cid, fid, mode, t.isoformat(), "synthetic"])
    subs.append([cid, fid, mode, t.isoformat(), 1.0, user, "synthetic", "3.4.8", "false",
                 json.dumps(d) if d else "", json.dumps(numbers)])
i = 0
b40 = [f for f in fields if f[1] == 40]
for n, (fid, b, size) in enumerate(f for f in fields if f[1] == 35):
    i += 1; add(fid, "detailed", users[n % 5], i, dist(b, size), [])
for n, (fid, b, size) in enumerate(b40[:4000]):
    for r in range(5):
        i += 1; add(fid, "niceonly", users[(n + r) % 5], i, None, [])
for n, (fid, b, size) in enumerate(b40[:2000]):
    i += 1
    near = [{"number": 1916284264916 + 1000000000 * n + 77, "num_uniques": 37, "base": 40, "niceness": 37 / 40}] if n % 400 == 0 else []
    add(fid, "detailed", users[n % 5], i, dist(b, size), near)
csv.writer(open(f"{out}/claims.csv", "w")).writerows(claims)
csv.writer(open(f"{out}/submissions.csv", "w")).writerows(subs)
print(len(claims), "claims and submissions")
