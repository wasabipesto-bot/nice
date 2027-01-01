# Own program (referee A, pr335): closure of JointTransferCheck over import lines of the working copy.
# Reads file names and import lines only. Usage: python3 -I closure.py <contrib/lumen dir>
import sys, os
from collections import defaultdict

root = sys.argv[1]
TOPICS31 = """first-derivative second-derivative fejer vertex-shell near-vertex far-intervals
shell-energy dyadic-energy finite-saving polynomial-tests boundary-strips
finite-smoothing product-smoothing smoother-spectrum parent-cancellation
digit-centering translation-square sampled-diagonal high-lags translated-test
sample-shift paired-replacement bin-signs clean-redraw clean-step stable-endpoint
uniform-transfer integral-mean continuous-time continuous-response integral-six""".split()
print("topics in list:", len(TOPICS31), "distinct:", len(set(TOPICS31)))

files = defaultdict(list)          # stem -> [topic/file]
alltopics = sorted(d for d in os.listdir(root) if os.path.isdir(os.path.join(root, d)))
nfiles = 0
for t in alltopics:
    for dp, dn, fn in os.walk(os.path.join(root, t)):
        for f in fn:
            if f.endswith(".lean"):
                rel = os.path.relpath(os.path.join(dp, f), root)
                files[f[:-5]].append(rel)
                nfiles += 1
print("topic folders:", len(alltopics), "lean files:", nfiles)
dups = {k: v for k, v in files.items() if len(v) > 1}
print("duplicated stems across tree:", len(dups))

def imports(rel):
    out = []
    with open(os.path.join(root, rel), encoding="utf-8") as fh:
        for line in fh:
            s = line.strip()
            if s.startswith("import "):
                out += s.split()[1:]
    return out

def resolve(name, importer):
    c = files.get(name, [])
    if len(c) == 1:
        return c[0]
    if name == "CRRecord":
        return ("continuous-response/CRRecord.lean" if importer == "integral-six/ISSpace.lean"
                else "clean-redraw/CRRecord.lean")
    # other duplicate: prefer same topic as importer, else report
    same = [x for x in c if x.split("/")[0] == importer.split("/")[0]]
    if len(same) == 1:
        return same[0]
    in31 = [x for x in c if x.split("/")[0] in TOPICS31]
    if len(in31) == 1:
        print(f"  RESOLVED-BY-LIST {name} from {importer}: {c} -> {in31[0]}")
        return in31[0]
    raise SystemExit(f"AMBIGUOUS {name} from {importer}: {c}")

start = "joint-imports/JointTransferCheck.lean"
seen, todo, mathlib = {}, [start], set()
importers = defaultdict(set)
while todo:
    f = todo.pop()
    if f in seen:
        continue
    seen[f] = []
    for m in imports(f):
        if m.startswith("Mathlib"):
            mathlib.add(m); continue
        r = resolve(m, f)
        importers[r].add(f)
        seen[f].append(r)
        todo.append(r)

mods = sorted(seen)
print("closure files incl. root:", len(mods), "excl. root:", len(mods) - 1)
tops = sorted({m.split("/")[0] for m in mods} - {"joint-imports"})
print("closure topics:", len(tops))
print("  in closure, not in list:", sorted(set(tops) - set(TOPICS31)))
print("  in list, not in closure:", sorted(set(TOPICS31) - set(tops)))
stems = defaultdict(list)
for m in mods:
    stems[os.path.basename(m)[:-5]].append(m)
print("stems twice inside closure:", {k: v for k, v in stems.items() if len(v) > 1})
print("closure stems duplicated elsewhere in tree:")
for k in sorted(stems):
    if k in dups:
        print("  ", k, "->", files[k])
# duplicates among all files of the 31 topics (what stage.py checks)
s31 = defaultdict(list)
for k, v in files.items():
    for x in v:
        if x.split("/")[0] in TOPICS31 and x.count("/") == 1:
            s31[k].append(x)
print("stems twice among the 31 topics' files:", {k: v for k, v in s31.items() if len(v) > 1})
print("files of the 31 topics:", sum(len(v) for v in s31.values()))
print("closure files per topic, and files of topic not in closure:")
for t in TOPICS31:
    allf = sorted(x for v in files.values() for x in v if x.split("/")[0] == t)
    inc = [x for x in allf if x in seen]
    print(f"  {t}: {len(inc)}/{len(allf)}", "not used:" if len(inc) < len(allf) else "",
          " ".join(os.path.basename(x) for x in allf if x not in seen))
print("importers of clean-redraw/CRRecord:", sorted(importers["clean-redraw/CRRecord.lean"]))
print("importers of continuous-response/CRRecord:", sorted(importers["continuous-response/CRRecord.lean"]))
# all files in whole tree importing CRRecord
allimp = sorted(x for v in files.values() for x in v if "CRRecord" in imports(x))
print("every file of the tree with an 'import CRRecord' line:", allimp)
print("mathlib imports in closure:", len(mathlib), sorted(mathlib))
# closure of each root separately
def clo(f0):
    s, td = set(), [f0]
    while td:
        f = td.pop()
        if f in s: continue
        s.add(f); td += seen.get(f, [])
    return s
u = clo("uniform-transfer/UTRecord.lean"); i6 = clo("integral-six/ISRecord.lean")
print("UTRecord closure:", len(u), " ISRecord closure:", len(i6), " common:", len(u & i6), " union:", len(u | i6))
print("CR files in UT closure:", sorted(x for x in u if x.endswith("CRRecord.lean")))
print("CR files in IS closure:", sorted(x for x in i6 if x.endswith("CRRecord.lean")))
# descendants (inside the closure) of each CRRecord file, themselves included
def desc(target):
    d, changed = {target}, True
    while changed:
        changed = False
        for f, deps in seen.items():
            if f not in d and any(x in d for x in deps):
                d.add(f); changed = True
    return d
d1 = desc("clean-redraw/CRRecord.lean"); d2 = desc("continuous-response/CRRecord.lean")
print("downstream of clean-redraw CRRecord (incl.):", len(d1), sorted(os.path.basename(x)[:-5] for x in d1))
print("downstream of continuous-response CRRecord (incl.):", len(d2), sorted(os.path.basename(x)[:-5] for x in d2))
print("union:", len(d1 | d2), " closure minus union:", len(seen) - len(d1 | d2))
