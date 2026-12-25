# coverage of the certificates counted from the sources of record (r14-work/src): run theorems and glue uses
import os, re, sys
S = sys.argv[1]
thm = {}
cov = {}
for fn in sorted(os.listdir(S)):
    if not fn.startswith("R14Run"): continue
    src = open(os.path.join(S, fn)).read()
    imps = re.findall(r"^import (\S+)", src, re.M)
    assert imps == ["R14Chk"], fn
    for bad in ("sorry", "axiom", "native_decide", "set_option", "opaque", "implemented_by", "extern", "unsafe"):
        assert bad not in src, (fn, bad)
    for (name, stmt) in re.findall(r"^theorem (\S+) : (R14K\.\S+ [\d ]+= true) := by decide \+kernel$", src, re.M):
        thm[name] = (fn[:-5], stmt)
        mJ = re.match(r"R14K\.chkJ (\d+) (\d+) (\d+) (\d+) = true", stmt)
        mU = re.match(r"R14K\.chkU (\d+) (\d+) (\d+) = true", stmt)
        if mJ:
            i, h, n, j0 = map(int, mJ.groups()); cov.setdefault((i, "J%d" % h), []).extend(range(j0, j0 + n))
        elif mU:
            i, n, u0 = map(int, mU.groups()); cov.setdefault((i, "U"), []).extend(range(u0, u0 + n))
        else:
            raise SystemExit("odd theorem " + name)
    assert len(re.findall(r"^theorem ", src, re.M)) == len(re.findall(r"decide \+kernel$", src, re.M)), fn
ok = True
for i in range(23, 58):
    for k, want in (("J1", range(1, 6)), ("J2", range(1, 48)), ("J3", range(1, 6))):
        got = sorted(cov.pop((i, k), []))
        if got != list(want): ok = False; print("GAP/OVERLAP", i, k)
    got = sorted(cov.pop((i, "U"), []))
    if got != (list(range(74000)) if i <= 24 else []): ok = False; print("GAP/OVERLAP U", i)
if cov: ok = False; print("EXTRA", cov.keys())
used = set(); per = {}
for i in range(23, 58):
    g = open(os.path.join(S, "R14Glue_%d.lean" % i)).read()
    imps = re.findall(r"^import (\S+)", g, re.M)
    names = set(re.findall(r"\b(r[56]_\d+_[\d_]+)\b", g))
    for n in names:
        if n not in thm: ok = False; print("glue names unknown", n)
        elif not thm[n][1].startswith("R14K.chk") or (" %d " % i) not in thm[n][1][9:14] + " ": pass
    used |= names
    mods = {thm[n][0] for n in names if n in thm}
    if set(imps) != {"R14S5Fin"} | mods: ok = False; print("glue imports", i, imps, mods)
    if any(int(thm[n][1].split()[1]) != i for n in names): ok = False; print("glue uses another exponent", i)
print("run theorems %d in %d modules; used by the glue %d; unused %d; per-exponent ranges exact: %s" %
      (len(thm), len({v[0] for v in thm.values()}), len(used & set(thm)), len(set(thm) - used), ok))
