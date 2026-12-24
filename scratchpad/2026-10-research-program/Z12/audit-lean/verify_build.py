#!/usr/bin/env python3
# R3 audit (ours): checks of the finished rebuild from the copied evidence (eventeo-logs/), text only.
#  1. build.log: one start line, one line per module of order.txt in that order, every exit 0 (driver's and wrapper's),
#     no module twice, nothing skipped; the sha256 prefix logged at compile time against tree-sha256.txt.
#  2. tree-rehash.txt (sha256 of ~/research/nice1-audit/tree after the build) against tree-sha256.txt (before it).
#  3. every per-module log: no line with "error", no "sorry"; warnings by kind; every "depends on axioms" line
#     parsed and its axiom set checked against {propext, Classical.choice, Quot.sound}.
# Writes build-table.txt (module, end time, seconds, peak RSS GiB, sha prefix, axiom lines, warnings) and
# axioms-ours.txt (one line per printed declaration: module, declaration, axioms).
import re, sys, os, collections

D = os.path.dirname(os.path.abspath(__file__))
E = os.path.join(D, "eventeo-logs")
STD = {"propext", "Classical.choice", "Quot.sound"}

order = [l.strip() for l in open(os.path.join(E, "order.txt")) if l.strip()]
pre = {}
for l in open(os.path.join(D, "tree-sha256.txt")):
    h, p = l.split(None, 1)
    pre[p.strip()] = h
post = {}
rehash_time = None
for l in open(os.path.join(E, "tree-rehash.txt")):
    l = l.rstrip("\n")
    if re.fullmatch(r"\d{4}-\d\d-\d\dT[\d:]+Z", l):
        rehash_time = l
        continue
    h, p = l.split(None, 1)
    post[p.strip()] = h

lines = [l.rstrip("\n") for l in open(os.path.join(E, "build.log"))]
starts = [l for l in lines if l.startswith("start ")]
mod = re.compile(r"^(\d\d:\d\d:\d\dZ) (\S+) exit (\d+) seconds (\d+) sha256 ([0-9a-f]{16}) \[wall ([\d.]+) s, peak RSS ([\d.]+) GiB \((\d+) KiB\), exit (\d+)\]$")
rows = []
other = []
for l in lines:
    m = mod.match(l)
    if m:
        rows.append(m.groups())
    elif not l.startswith("start "):
        other.append(l)
print("build.log lines", len(lines), "start lines", len(starts), "module lines", len(rows), "other lines", other)
names = [r[1] for r in rows]
print("module lines equal order.txt, in order:", names == order, "| distinct", len(set(names)), "of", len(order))
print("driver exit codes:", dict(collections.Counter(r[2] for r in rows)), "| wrapper exit codes:", dict(collections.Counter(r[8] for r in rows)))
bad_sha = [n for (t, n, e, s, h, w, g, k, e2) in rows if pre.get(n.replace(".", "/") + ".lean", "")[:16] != h]
print("sha256 prefix at compile time differs from tree-sha256.txt:", len(bad_sha), bad_sha[:5])
print("tree-sha256.txt entries", len(pre), "| re-hash entries", len(post), "at", rehash_time,
      "| same set", set(pre) == set(post), "| differing files", [p for p in pre if post.get(p) != pre[p]][:5])
secs = [int(r[3]) for r in rows]
rss = [float(r[6]) for r in rows]
print("sum of compile seconds", sum(secs), "| longest", sorted(((int(r[3]), r[1]) for r in rows), reverse=True)[:6])
print("peak RSS GiB max", max(rss), [r[1] for r in rows if float(r[6]) == max(rss)], "| min", min(rss))
t = [r[0] for r in rows]
print("first module ends", t[0], "last", t[-1], "| times non-decreasing:", all(a <= b for a, b in zip(t, t[1:])))

ax_re = re.compile(r"^'([^']+)' depends on axioms: \[(.*)$")
noax_re = re.compile(r"^'([^']+)' does not depend on any axioms")
tot_ax = 0
nonstd = []
noax = []
errs = []
sorry = []
warn = collections.Counter()
per = {}
out_ax = []
for n in order:
    p = os.path.join(E, "logs", n.replace(".", "/") + ".log")
    txt = open(p, encoding="utf-8", errors="replace").read()
    L = txt.split("\n")
    na = 0
    nw = 0
    i = 0
    while i < len(L):
        l = L[i]
        if re.search(r"\berror\b", l) and not l.startswith("=== "):
            errs.append((n, l[:120]))
        if "sorry" in l.lower():
            sorry.append((n, l[:120]))
        if ": warning:" in l:
            nw += 1
            warn[re.sub(r"`[^`]*`", "`..`", l.split(": warning:", 1)[1].strip())[:70]] += 1
        m = ax_re.match(l)
        if m:
            body = m.group(2)
            j = i
            while "]" not in body and j + 1 < len(L):
                j += 1
                body += " " + L[j].strip()
            axs = [a.strip() for a in body.split("]")[0].split(",") if a.strip()]
            na += 1
            tot_ax += 1
            out_ax.append("%s\t%s\t%s" % (n, m.group(1), " ".join(sorted(axs))))
            if not set(axs) <= STD:
                nonstd.append((n, m.group(1), axs))
            i = j
        m2 = noax_re.match(l)
        if m2:
            noax.append((n, m2.group(1)))
            out_ax.append("%s\t%s\t(none)" % (n, m2.group(1)))
        i += 1
    per[n] = (na, nw)
print("logs read", len(order), "| lines with the word error:", len(errs), errs[:3], "| lines with sorry:", len(sorry), sorry[:3])
print("axiom lines", tot_ax, "in", sum(1 for n in order if per[n][0]), "modules | outside the three standard axioms:", len(nonstd), nonstd[:5])
print("'does not depend on any axioms' lines:", len(noax))
print("axiom sets:", dict(collections.Counter(l.split("\t")[2] for l in out_ax)))
print("warnings:", sum(warn.values()), "in", sum(1 for n in order if per[n][1]), "modules")
for k, v in warn.most_common():
    print("  %3d  %s" % (v, k))
with open(os.path.join(D, "build-table.txt"), "w") as f:
    f.write("# module\tend(UTC)\tseconds\tpeak RSS GiB\tsha256 prefix\taxiom lines\twarnings\n")
    for r in rows:
        f.write("%s\t%s\t%s\t%s\t%s\t%d\t%d\n" % (r[1], r[0], r[3], r[6], r[4], per[r[1]][0], per[r[1]][1]))
with open(os.path.join(D, "axioms-ours.txt"), "w") as f:
    f.write("\n".join(out_ax) + "\n")
