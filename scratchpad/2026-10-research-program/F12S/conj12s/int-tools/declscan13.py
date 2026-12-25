#!/usr/bin/env python3
"""INT13 diagnosis: scan R13/, R14/, R15/ (and, for reference, the rest of the package) for declaration names with their
namespace (namespace/section/end tracked; comments removed); report names declared in modules of two different
rounds, by module pair. Limits: a source scan; names made by macros, `deriving`, `structure` projections or
auto-generated equation lemmas are not seen. Usage: python3 -I -B int-tools/declscan13.py <package dir>"""
import re, sys, pathlib, collections
pkg = pathlib.Path(sys.argv[1]).resolve()
KW = r"(?:theorem|lemma|def|abbrev|instance|structure|inductive|class|opaque|axiom|example)"
def decls(f):
    t = re.sub(r"/-.*?-/", "", f.read_text(), flags=re.S); t = re.sub(r"--.*", "", t)
    ns, out = [], []
    for l in t.split("\n"):
        m = re.match(r"\s*namespace\s+(\S+)", l)
        if m: ns.append(m.group(1)); continue
        m = re.match(r"\s*section\b\s*(\S*)", l)
        if m: ns.append(None); continue
        m = re.match(r"\s*end\b\s*(\S*)", l)
        if m and ns: ns.pop(); continue
        m = re.match(r"\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*" + KW + r"\s+([^\s:(\[{]+)", l)
        if m and not l.lstrip().startswith("example"):
            name = m.group(1)
            if name.startswith("_root_."): full = name[7:]
            else: full = ".".join([x for x in ns if x] + [name])
            out.append(full)
    return out
where = collections.defaultdict(list)
for d in ("R13", "R14", "R15"):
    for f in sorted((pkg / d).glob("*.lean")):
        for n in decls(f): where[n].append((d, f.stem))
pairs = collections.defaultdict(list)
for n, locs in where.items():
    rounds = {d for d, _ in locs}
    if len(rounds) > 1:
        for i in range(len(locs)):
            for j in range(i + 1, len(locs)):
                if locs[i][0] != locs[j][0]:
                    pairs[(locs[i][1], locs[j][1])].append(n)
names = {n for v in pairs.values() for n in v}
print(f"clashing names: {len(names)}; module pairs: {len(pairs)}")
by = collections.Counter(tuple(sorted({a[:3], b[:3]})) for a, b in pairs)
print("pairs by rounds:", dict(by))
top = sorted(names); print("namespaces of clashing names:", collections.Counter(n.rsplit(".", 1)[0] if "." in n else "(root)" for n in top))
for (a, b), v in sorted(pairs.items()):
    print(f"{a}\t{b}\t{len(v)}\t{' '.join(sorted(v)[:6])}")
