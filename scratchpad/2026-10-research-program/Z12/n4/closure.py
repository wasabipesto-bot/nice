#!/usr/bin/env python3
"""N4 (ours): the package modules needed by the nine N4 Lean modules, by text.

Reads `import` lines only (no Lean is run). Sources of the package modules: the package folder, and
for its generated modules the auditor's regeneration `Z12/audit-lean/gen39/`. Prints the direct
imports, the transitive closure inside the package (names only), and a comparison with the
auditor's build order when that file is given.

usage: python3 -I closure.py <n4-lean dir> <package dir> <gen dir> [order.txt]
"""
import io
import os
import re
import sys

EXTERNAL = ("Mathlib", "Lean", "Init", "Std", "Batteries", "Aesop", "Qq", "ProofWidgets",
            "Plausible", "LeanSearchClient", "ImportGraph")
IMPORT = re.compile(r"^\s*(?:public\s+)?import\s+(.+?)\s*$")


def imports_of(path):
    out = []
    for line in io.open(path, encoding="utf-8"):
        m = IMPORT.match(line)
        if m:
            out.extend(m.group(1).split())
    return out


def locate(mod, pkg, gen):
    rel = mod.replace(".", "/") + ".lean"
    for base in (pkg, gen):
        p = os.path.join(base, rel)
        if os.path.isfile(p):
            return p
    p = os.path.join(gen, mod.split(".")[-1] + ".lean")
    return p if os.path.isfile(p) else None


def main():
    n4, pkg, gen = sys.argv[1], sys.argv[2], sys.argv[3]
    order = sys.argv[4] if len(sys.argv) > 4 else None
    mine = sorted(f for f in os.listdir(os.path.join(n4, "N4")) if f.endswith(".lean"))
    direct = {}
    for f in mine:
        for m in imports_of(os.path.join(n4, "N4", f)):
            if not m.startswith("N4."):
                direct.setdefault(m, []).append("N4." + f[:-5])
    print("direct imports of the package (module: imported by):")
    for m in sorted(direct):
        print("  %s: %s" % (m, ", ".join(direct[m])))
    seen, missing, external, stack = {}, [], set(), sorted(direct)
    while stack:
        m = stack.pop()
        if m in seen:
            continue
        if m.split(".")[0] in EXTERNAL:
            external.add(m.split(".")[0])
            continue
        p = locate(m, pkg, gen)
        if p is None:
            missing.append(m)
            continue
        seen[m] = "gen" if p.startswith(gen) else "pkg"
        stack.extend(imports_of(p))
    names = sorted(seen)
    print("transitive closure inside the package: %d modules (%d read in the package folder, %d in the "
          "regenerated folder)" % (len(names), sum(v == "pkg" for v in seen.values()),
                                   sum(v == "gen" for v in seen.values())))
    print("not found as text (neither folder): %s" % (", ".join(sorted(missing)) or "none"))
    print("outside libraries reached: %s" % ", ".join(sorted(external)))
    if order:
        built = [l.strip() for l in io.open(order, encoding="utf-8") if l.strip()]
        bs = set(built)
        print("auditor's order: %d modules; closure modules absent from it: %s" % (
            len(built), ", ".join(n for n in names if n not in bs) or "none"))
        print("modules of the auditor's order NOT needed by N4: %d" % len([b for b in built if b not in seen]))
        print("  " + " ".join(b for b in built if b not in seen))
    print("CLOSURE " + " ".join(names))


main()
