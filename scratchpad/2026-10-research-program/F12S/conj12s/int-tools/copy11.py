#!/usr/bin/env python3
"""INT11 copy step (rounds 6, 7, 8): read the auditors' file lists, check every source's sha256 against them,
check module names for clashes with the package, copy byte-identical (shutil.copyfile, then a byte comparison),
write R6/SHA256SUMS, R7/SHA256SUMS, R8S/SHA256SUMS (standard format, paths relative to that directory, origin in a
comment line above each group) and int-tools/stages11.sha256 (the four stage files, paths relative to the package).
Copies the generators and their inputs (not Lean) into R6/gen/, R7/gen/, R8S/gen/ (hashes in the same lists).
Refuses to overwrite an existing file whose bytes differ. No audited file is edited (sources are only read).

Lists of record:
  round 6: F12S/audit11-work/INTEGRATION-SHA256SUMS (225 entries; AUDIT-R6.md, Phase 2), plus R6CheckM3
           (r6-work/src, sha256 beeb2fd5..., named in AUDIT-R6.md as needed for the build check);
  round 7: r7-work/pkg/MANIFEST-R7.txt (its sha256 9964d30b... is the one AUDIT-R7.md Phase 2 names; 45 modules),
           plus R7CheckAll 1a9a908e... and pkg/F12S/Remaining13.lean 88416e25... (AUDIT-R7.md Phase 2, item 3);
  round 8: the block at the end of AUDIT-R8.md ("Files the integration must copy byte-identical"), plus
           R8SCheckAll 6609be85... and pkg/F12S/Remaining14.lean 64d2b1cf... (AUDIT-R8.md, "Remaining for the
           integration", item 2).
Usage: python3 -I int-tools/copy11.py <package dir> [--dry]"""
import hashlib, re, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
DRY = "--dry" in sys.argv
F12S = pkg.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()

entries = []   # (round dir or 'F12S', module/file name, origin path relative to F12S/, expected sha256)

# ---- round 6
L6 = [l.split() for l in (F12S / "audit11-work/INTEGRATION-SHA256SUMS").read_text().split("\n") if l.strip()]
assert len(L6) == 225, len(L6)
for h, p in L6:
    if p.startswith("r6-work/pkg/F12S/"):
        entries.append(("F12S", pathlib.Path(p).name, p, h))
    else:
        entries.append(("R6", pathlib.Path(p).name, p, h))
entries.append(("R6", "R6CheckM3.lean", "r6-work/src/R6CheckM3.lean",
                "beeb2fd58752587d35c2e9c9ea12bdb5dde525df0af4fe28109bfb3bc4370ac3"))

# ---- round 7
man7 = F12S / "r7-work/pkg/MANIFEST-R7.txt"
assert sha(man7) == "9964d30bbe540edaabd3137e74a61a05e2c1b4c3634bd13afbee7a34fbf7450f"
rows7 = re.findall(r"^(R7\w+)\s+(\d+) lines \| ([0-9a-f]{64}) \|", man7.read_text(), re.M)
assert len(rows7) == 45, len(rows7)
for m, _, h in rows7:
    entries.append(("R7", m + ".lean", f"r7-work/src/{m}.lean", h))
entries.append(("R7", "R7CheckAll.lean", "r7-work/src/R7CheckAll.lean",
                "1a9a908e3fe5248247cd3bd383ad311c26342c4e254943c23e9d8c2cbf29cc46"))
entries.append(("F12S", "Remaining13.lean", "r7-work/pkg/F12S/Remaining13.lean",
                "88416e2556dd34d1858bbce4bc6358ae05c7ed62da0a57ca0f1fb9413da7884d"))

# ---- round 8
a8 = (F12S / "r8-work/AUDIT-R8.md").read_text()
blk = a8[a8.index("## Files the integration must copy byte-identical"):]
blk = blk[blk.index("```") + 3:]; blk = blk[:blk.index("```")]
L8 = [l.split() for l in blk.split("\n") if l.strip()]
assert len(L8) == 76, len(L8)
six = {pathlib.Path(p).name: h for _, n, p, h in [(None, None, p, h) for h, p in L6]}
seen8 = set()
n8dup = 0
for p, h in L8:
    name = pathlib.Path(p).name
    if p.startswith("r6-work/"):
        # a round-6 file: must be in round 6's list with the same hash (copied once, into R6/)
        assert six.get(name) == h, ("round-8 list names a round-6 file not in round 6's list", p, h)
        continue
    assert p.startswith("r8-work/src/R8S"), p
    if name in seen8:
        n8dup += 1; continue
    seen8.add(name)
    entries.append(("R8S", name, p, h))
entries.append(("R8S", "R8SCheckAll.lean", "r8-work/src/R8SCheckAll.lean",
                "6609be859e1b57e2e6e480072c0a9215b7b2d59787d6ff49c8c879de6e5c1714"))
entries.append(("F12S", "Remaining14.lean", "r8-work/pkg/F12S/Remaining14.lean",
                "64d2b1cf53b3a2da3ece42ab90fd0b56384f13d2a1aab7e4ae8d8be52534a99e"))

# ---- every source against its list
bad = [(d, n, p, h, sha(F12S / p)) for d, n, p, h in entries if sha(F12S / p) != h]
assert not bad, ("HASH MISMATCH", bad)
names = [(d, n) for d, n, _, _ in entries]
assert len(names) == len(set(names)), "duplicate target"
mods = [n[:-5] for d, n, _, _ in entries if d != "F12S"]
assert len(mods) == len(set(mods)), "duplicate module across rounds"

# ---- name-clash check against the package as it stands (before copying)
existing = set()
for f in list(pkg.glob("Lumen/*.lean")) + list(pkg.glob("*.lean")) + list(pkg.glob("probe-tools/*.lean")) \
        + list(pkg.glob("Generated/*.lean")):
    existing.add(f.stem)
existing |= {d.name for d in pkg.iterdir() if d.is_dir()}           # top-level directories = module prefixes
clash = sorted(set(mods) & existing)
for d in ("R6", "R7", "R8S"):
    if (pkg / d).exists() and not DRY:
        pass  # a rerun: files are checked byte for byte below
stage_clash = [n for d, n, _, _ in entries if d == "F12S" and (pkg / "F12S" / n).exists()
               and sha(pkg / "F12S" / n) != dict(((dd, nn), hh) for dd, nn, _, hh in entries)[(d, n)]]
mention = []
for f in pkg.rglob("*.lean"):
    if f.parts[len(pkg.parts)] in ("R6", "R7", "R8S"):
        continue
    t = f.read_text()
    if re.search(r"^import\s+(R6|R7|R8S)\w*", t, re.M) or re.search(r"\bF12S\.(R6|R7|R8)\.", t):
        mention.append(str(f.relative_to(pkg)))
print(f"entries {len(entries)}: R6 {sum(d == 'R6' for d, *_ in entries)}, R7 {sum(d == 'R7' for d, *_ in entries)}, "
      f"R8S {sum(d == 'R8S' for d, *_ in entries)}, F12S {sum(d == 'F12S' for d, *_ in entries)}; "
      f"round-8 list: {len(L8)} lines, {n8dup} repeated, round-6 files in it all in round 6's list")
print("name clashes with package modules/directories:", clash or "none")
print("existing stage files with other bytes:", stage_clash or "none")
print("existing package .lean files (outside R6/R7/R8S) importing R6*/R7*/R8S* or naming F12S.R6./R7./R8.:",
      mention or "none")
if clash or stage_clash:
    sys.exit("STOP: clash")
if DRY:
    sys.exit(0)

# ---- generators and their inputs (copied, not run here)
GEN = {
 "R6": ["r6-work/gen/gen69.py", "r6-work/gen/emit69.py", "r6-work/gen/genN4.py", "r6-work/gen/genleaves.py",
        "r6-work/gen/splitproofs.py", "r6-work/gen/genlines.py", "r6-work/gen/linescover.py",
        "r6-work/gen/rows69all.py", "r6-work/gen/manifest.py", "r6-work/gen/gen_remaining12.py",
        "r6-work/pkg/MANIFEST-R6.txt",
        "../../../../niceness-conjectures/contrib/lumen/progression-grid/choices.txt"],
 "R7": ["r7-work/gen/gen63.py", "r7-work/gen/emit63.py", "r7-work/gen/split9.py", "r7-work/gen/choices63.txt",
        "r7-work/gen/genlines9.py", "r7-work/gen/port_line9.py", "r7-work/gen/gen_remaining13.py",
        "r7-work/gen/gen_manifest7.py", "r7-work/pkg/MANIFEST-R7.txt"],
 "R8S": ["r8-work/gen/gen55.py", "r8-work/gen/gen_int8.py", "r8-work/gen/gen_manifest8.py",
         "r8-work/pkg/MANIFEST-R8.txt"],
}
# R6's input choices.txt: from the read-only working copy ~/projects/niceness-conjectures at a3f59d7 (the file the
# round-6 auditor used, sha256 b3441632...); F12S/../../../../ = ~/projects/
assert sha(F12S / "../../../../niceness-conjectures/contrib/lumen/progression-grid/choices.txt").startswith("b34416324e45")
def put(src, dst):
    if dst.exists():
        assert dst.read_bytes() == src.read_bytes(), ("exists with other bytes", dst)
    else:
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src, dst)
    assert dst.read_bytes() == src.read_bytes(), dst   # the cmp
ncmp = 0
for d, n, p, h in entries:
    dst = pkg / d / n
    put(F12S / p, dst); ncmp += 1
    assert sha(dst) == h
ngen = 0
for d, lst in GEN.items():
    for p in lst:
        src = F12S / p
        dst = pkg / d / ("gen" if not p.endswith(".txt") or "MANIFEST" not in p else "") / src.name
        put(src, dst); ngen += 1

hdr = {
 "R6": "# R6/: round 6 (field c12_69), byte-identical copies (INT11). Lean: the 222 modules of MANIFEST-R6.txt (the import\n"
       "# closure of R6M3), R6Link (the 225 entries of F12S/audit11-work/INTEGRATION-SHA256SUMS minus the two stage files,\n"
       "# which are in int-tools/stages11.sha256) and R6CheckM3 (axiom prints). gen/: the generators (not run by INT11).\n"
       "# Check with: sha256sum -c SHA256SUMS (in this directory). Origin of each file: the comment above it, relative to F12S/.\n",
 "R7": "# R7/: round 7 (field c12_63i), byte-identical copies (INT11): the 45 modules of MANIFEST-R7.txt (sha256 9964d30b...)\n"
       "# and R7CheckAll (axiom prints). gen/: the generators. Check with: sha256sum -c SHA256SUMS (in this directory).\n",
 "R8S": "# R8S/: round 8 track S (field c12_55s), byte-identical copies (INT11): the round-8 files of the list at the end of\n"
        "# F12S/r8-work/AUDIT-R8.md (the round-6 files of that list are in R6/), and R8SCheckAll (axiom prints). gen/: the\n"
        "# generators. Check with: sha256sum -c SHA256SUMS (in this directory).\n",
}
for d in ("R6", "R7", "R8S"):
    out = [hdr[d]]
    for dd, n, p, h in entries:
        if dd == d:
            out.append(f"# <- {p}\n{h}  {n}\n")
    for p in GEN[d]:
        src = F12S / p
        rel = ("gen/" if not p.endswith(".txt") or "MANIFEST" not in p else "") + src.name
        out.append(f"# <- {p}\n{sha(src)}  {rel}\n")
    (pkg / d / "SHA256SUMS").write_text("".join(out))
st = ["# int-tools/stages11.sha256: the stage files of INT11, byte-identical copies of the builders' audited drafts.\n"
      "# Check with: sha256sum -c int-tools/stages11.sha256 (in the package directory).\n"]
for d, n, p, h in entries:
    if d == "F12S":
        st.append(f"# <- {p}\n{h}  F12S/{n}\n")
(pkg / "int-tools/stages11.sha256").write_text("".join(st))
print(f"copied and compared byte for byte: {ncmp} Lean files, {ngen} generator files")
