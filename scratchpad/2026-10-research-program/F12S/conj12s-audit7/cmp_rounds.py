# Every manifest module in R6/ R7/ R8S/ R8N/ R9/ R10/ (and the stage files) against the hashes the stand-alone
# audits audited. Usage: python3 -I cmp_rounds.py <F12S dir>
import re, pathlib, sys, hashlib
F = pathlib.Path(sys.argv[1]); pkg = F/"conj12s"
H = re.compile(r"\b([0-9a-f]{64})\b")
def lst(path, rnd):
    d = {}
    for l in (F/path).read_text().split("\n"):
        m = H.search(l)
        if not m: continue
        names = re.findall(r"([A-Za-z0-9_./]+)\.lean", l)
        for n in names:
            d.setdefault(pathlib.Path(n).name + ".lean", set()).add((m.group(1), rnd))
    return d
aud = {}
def merge(d):
    for k, v in d.items(): aud.setdefault(k, set()).update(v)
merge(lst("audit11-work/INTEGRATION-SHA256SUMS", "R6"))
merge(lst("r7-work/pkg/MANIFEST-R7.txt", "R7"))
for l in (F/"r7-work/pkg/MANIFEST-R7.txt").read_text().split("\n"):
    mm = re.match(r"^(\S+)\s+\d+ lines \| ([0-9a-f]{64})", l)
    if mm: aud.setdefault(mm.group(1) + ".lean", set()).add((mm.group(2), "R7"))
# R8: the list at the end of AUDIT-R8.md
t = (F/"r8-work/AUDIT-R8.md").read_text(); t = t[t.index("## Files the integration must copy byte-identical"):]
tmp = F/"conj12s-audit7/r8-list.txt"; tmp.write_text(t); merge(lst("conj12s-audit7/r8-list.txt", "R8"))
merge(lst("audit14-work/AUDITED-SHA256.txt", "R9"))
merge(lst("audit15-work/p2/ivory-src.sha256", "R10"))
# hashes named in the audit texts for single extra files (prefixes)
extra = {"R6CheckM3.lean": ("beeb2fd5", "R6 text"), "R7CheckAll.lean": ("1a9a908e", "R7 text"),
         "R8SCheckAll.lean": ("6609be85", "R8 text")}
rows = [l.split("\t") for l in (pkg/"int-tools/MANIFEST-INT11.tsv").read_text().split("\n")[1:] if l.strip()]
same = diff = none = 0
by = {}
for r in rows:
    m, s, h = r[0], r[1], r[2]
    top = s.split("/")[0]
    if top not in ("R6", "R7", "R8S", "R8N", "R9", "R10"): continue
    base = pathlib.Path(s).name
    cands = aud.get(base, set())
    if any(c[0] == h for c in cands):
        same += 1; rs = sorted({c[1] for c in cands if c[0] == h}); by[top] = by.get(top, 0) + 1
        if len({c[0] for c in cands}) > 1: print("NOTE several audited hashes for", base, sorted(cands))
    elif base in extra and h.startswith(extra[base][0]):
        same += 1; by[top] = by.get(top, 0) + 1; print("matched by audit-text prefix:", s, extra[base])
    elif cands:
        diff += 1; print("DIFFERS", s, h, sorted(cands))
    else:
        none += 1; print("NOT IN ANY AUDITED LIST", s, h)
print(f"round modules: identical {same} {by}, differing {diff}, not listed {none}")
