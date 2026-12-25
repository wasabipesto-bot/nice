#!/usr/bin/env python3
"""INT13: duplicate declaration names across the modules of build-all.sh's MODS (the whole package; CheckAll imports
every one, directly or not). Same method as int-tools/declscan13.py: a source scan, comments removed, namespace/section/
end tracked; `private` declarations skipped (Lean mangles them per module); `_root_.` honoured. Limits: names made by
macros, `deriving`, structure projections/constructors, `instance` without a name, equation lemmas, `export` or
`mutual` blocks are not seen; a `namespace` opened by a macro is not seen.
Usage: python3 -I -B int-tools/declscan_all.py <package dir>"""
import re, sys, pathlib, collections
pkg = pathlib.Path(sys.argv[1]).resolve()
FLAT = ("Lumen", "probe-tools", "Generated", "R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12", "R13", "R14", "R15")
src = {}
for f in pkg.rglob("*.lean"):
    r = f.relative_to(pkg)
    if r.parts[0] in ("int-tools", "l0a-tools"): continue
    src[r.stem if (r.parts[0] in FLAT or len(r.parts) == 1) else ".".join(r.with_suffix("").parts)] = f
mods = re.search(r'^MODS="([^"]*)"', (pkg / "build-all.sh").read_text(), re.M).group(1).split()
KW = r"(?:theorem|lemma|def|abbrev|instance|structure|inductive|class|opaque|axiom)"
where = collections.defaultdict(list); ndecl = 0
for m in mods:
    t = re.sub(r"/-.*?-/", "", src[m].read_text(), flags=re.S); t = re.sub(r"--.*", "", t)
    ns = []
    for l in t.split("\n"):
        mm = re.match(r"\s*namespace\s+(\S+)", l)
        if mm: ns.append(mm.group(1)); continue
        mm = re.match(r"\s*(?:noncomputable\s+)?section\b", l)
        if mm: ns.append(None); continue
        if re.match(r"\s*end\b", l) and ns: ns.pop(); continue
        mm = re.match(r"\s*(?:@\[[^\]]*\]\s*)?((?:(?:private|protected|noncomputable|partial|unsafe|nonrec)\s+)*)" + KW + r"\s+([^\s:(\[{]+)", l)
        if mm:
            if "private" in mm.group(1): continue
            name = mm.group(2)
            if name.startswith("_root_."): full = name[7:]
            else: full = ".".join([x for y in ns if y for x in [y]] + [name])
            where[full].append(m); ndecl += 1
dup = {n: v for n, v in where.items() if len(set(v)) > 1}
pairs = collections.Counter(tuple(sorted(set(v)))[:2] for v in dup.values())
print(f"modules scanned {len(mods)}; declarations seen {ndecl}; distinct names {len(where)}; "
      f"names declared in more than one module: {len(dup)}; module pairs: {len(pairs)}")
for n, v in sorted(dup.items())[:60]:
    print(n, sorted(set(v)))
