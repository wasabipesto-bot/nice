#!/usr/bin/env python3
"""INT11: regenerate the closure tables of builder D's gen/manifest.py (copy in R6/gen/manifest.py: same traversal and
the same columns: module, newline count, sha256, number of the text `decide +kernel`) over the package's copies in
R6/, R7/, R8S/ (modules found there; package, Lumen and Mathlib modules are not listed, as in manifest.py, whose
SRC held only round files). Replaces the stale tables r6-work/gen/manifest_R6M3.tsv, r7-work/gen/manifest_R7M3.tsv,
r7-work/gen/manifest_R6M3_now.tsv (old R6M3 hash add0b9bf...), which are not copied.
Writes int-tools/manifest_R6M3.tsv, manifest_R7M3.tsv, manifest_R8SM3.tsv; prints the differences to the old tables.
Usage: python3 -I int-tools/manifest11.py <package dir>"""
import hashlib, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
where = {}
for d in ("R6", "R7", "R8S"):
    for f in (pkg / d).glob("*.lean"):
        where[f.stem] = f
def table(root):
    seen, order = set(), []
    def visit(m):
        if m in seen: return
        seen.add(m)
        if m not in where: return
        for l in open(where[m], encoding="utf-8"):
            if l.startswith("import "): visit(l.split()[1])
        order.append(m)
    visit(root)
    rows = []
    for m in order:
        b = where[m].read_bytes(); t = b.decode("utf-8")
        rows.append("%s\t%d\t%s\t%d" % (m, t.count("\n"), hashlib.sha256(b).hexdigest(), t.count("decide +kernel")))
    return rows
F12S = pkg.parent
for root, old in (("R6M3", ["r6-work/gen/manifest_R6M3.tsv", "r7-work/gen/manifest_R6M3_now.tsv"]),
                  ("R7M3", ["r7-work/gen/manifest_R7M3.tsv"]), ("R8SM3", [])):
    rows = table(root)
    (pkg / f"int-tools/manifest_{root}.tsv").write_text("\n".join(rows) + "\n")
    print(f"{root}: {len(rows)} modules")
    for o in old:
        orows = [l for l in (F12S / o).read_text().split("\n") if l.strip()]
        diff = [(a, b) for a, b in zip(orows, rows) if a != b]
        print(f"  vs {o}: {len(orows)} rows, same order of names: {[r.split()[0] for r in orows] == [r.split()[0] for r in rows]}, "
              f"differing rows: {len(diff)}")
        for a, b in diff:
            print("    old:", a[:110]); print("    new:", b[:110])
