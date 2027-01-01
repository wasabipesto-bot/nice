"""Referee B, PR 335: import closure over file names and import lines only (reads files, writes one text file).

Model: each topic folder is built by itself, so an import X in topic T resolves to T/X.lean when that file
exists; otherwise to the unique topic that has X.lean; if several topics have X.lean it is AMBIGUOUS (all
candidates are reported and followed); Mathlib/Std/Lean/Init names are external.
Usage: python3 -I closure.py TREE OUT [ROOT_IMPORT ...]
"""
import os
import sys
from collections import defaultdict

tree, out = sys.argv[1], sys.argv[2]
args = sys.argv[3:]
PICK = {}  # (importer topic, name) -> chosen topic, given as topic:Name=choice
for a in [a for a in args if "=" in a]:
    k, v = a.split("=")
    t, n = k.split(":")
    PICK[(t, n)] = v
roots = [a for a in args if "=" not in a] or ["UTRecord", "ISRecord"]
EXTERNAL = ("Mathlib", "Std", "Lean", "Init", "Batteries", "Aesop", "Qq", "Plausible")


def imports_of(path):
    res = []
    with open(path, encoding="utf-8") as f:
        in_block = 0
        for line in f:
            s = line.strip()
            # crude block-comment skipping for the header
            if in_block or s.startswith("/-"):
                in_block += s.count("/-") - s.count("-/")
                continue
            if s.startswith("--") or not s:
                continue
            if s.startswith("import "):
                toks = s.split("--")[0].split()[1:]
                res.extend(toks)
                continue
            break  # header ends at first other line
    return res


files = {}  # (topic, module) -> imports
where = defaultdict(list)  # module -> [topics]
for topic in sorted(os.listdir(tree)):
    d = os.path.join(tree, topic)
    if not os.path.isdir(d):
        continue
    for fn in sorted(os.listdir(d)):
        if fn.endswith(".lean"):
            m = fn[:-5]
            files[(topic, m)] = imports_of(os.path.join(d, fn))
            where[m].append(topic)

lines = []
P = lines.append
dups_tree = {m: t for m, t in where.items() if len(t) > 1}
P(f"tree: {len(files)} Lean files in {len({t for t, _ in files})} topic folders; "
  f"{len(dups_tree)} module names occur in more than one folder")


def resolve(topic, name):
    if name.split(".")[0] in EXTERNAL:
        return "ext", []
    if (topic, name) in files:
        return "local", [(topic, name)]
    c = [(t, name) for t in where.get(name, [])]
    if len(c) == 1:
        return "unique", c
    if (topic, name) in PICK:
        return "picked", [(PICK[(topic, name)], name)]
    if not c:
        return "missing", []
    return "ambiguous", c


closure, external, ambiguous, missing = set(), set(), [], []
edges = defaultdict(list)
stack = [("<root>", r) for r in roots]
while stack:
    src, name = stack.pop()
    topic = src[0] if isinstance(src, tuple) else None
    kind, targets = resolve(topic, name) if topic else (
        ("ext", []) if name.split(".")[0] in EXTERNAL else
        ("unique", [(t, name) for t in where[name]]) if len(where.get(name, [])) == 1 else
        ("ambiguous" if where.get(name) else "missing", [(t, name) for t in where.get(name, [])]))
    if kind == "ext":
        external.add(name)
        continue
    if kind == "missing":
        missing.append((src, name))
        continue
    if kind in ("ambiguous", "picked"):
        ambiguous.append((src, name + (" (picked)" if kind == "picked" else ""), targets))
    for tgt in targets:
        edges[src].append(tgt)
        if tgt not in closure:
            closure.add(tgt)
            for imp in files[tgt]:
                stack.append((tgt, imp))

topics = sorted({t for t, _ in closure})
P(f"roots: {roots}; picks: {PICK}")
P(f"closure: {len(closure)} modules in {len(topics)} topics; {len(external)} distinct external imports")
P("topics: " + ", ".join(topics))
cnt = defaultdict(list)
for t, m in closure:
    cnt[m].append(t)
inside = {m: t for m, t in cnt.items() if len(t) > 1}
P(f"module names twice inside the closure: {len(inside)}: " +
  "; ".join(f"{m} in {', '.join(sorted(t))}" for m, t in sorted(inside.items())))
P(f"ambiguous resolutions met while walking: {len(ambiguous)}")
for src, name, tg in sorted(ambiguous, key=str):
    P(f"  {src} imports {name}: candidates {[t for t, _ in tg]}")
P(f"missing (non-external, no file): {missing}")
P("")
P("importers of each CRRecord (whole tree, by import lines; resolution from the importer's own folder):")
for (t, m), imps in sorted(files.items()):
    if "CRRecord" in imps:
        kind, tg = resolve(t, "CRRecord")
        P(f"  {t}/{m}.lean -> {kind} {[x[0] for x in tg]}  {'IN closure' if (t, m) in closure else 'outside'}")
P("")
P("per-topic module counts inside the closure:")
for t in topics:
    P(f"  {t}: {sum(1 for x in closure if x[0] == t)}")
P("")
P(f"duplicated names across the whole tree ({len(dups_tree)}):")
for m, t in sorted(dups_tree.items()):
    P(f"  {m}: {', '.join(t)}{'   <- in closure' if m in cnt else ''}")
# topological order (Kahn), ties by name, over the closure
indeg = {n: 0 for n in closure}
succ = defaultdict(list)
for src, tgts in edges.items():
    if src in closure:
        for tg in tgts:
            succ[tg].append(src)
            indeg[src] += 1
ready = sorted(n for n in closure if indeg[n] == 0)
order = []
while ready:
    n = ready.pop(0)
    order.append(n)
    for s in succ[n]:
        indeg[s] -= 1
        if indeg[s] == 0:
            ready.append(s)
            ready.sort()
P("")
P(f"a build order exists for all {len(order)} of {len(closure)} (cycle-free: {len(order) == len(closure)})")
P("  " + " ".join(f"{t}/{m}" for t, m in order))
with open(out, "w", encoding="utf-8") as f:
    f.write("\n".join(lines) + "\n")
print("\n".join(lines[:12]))
