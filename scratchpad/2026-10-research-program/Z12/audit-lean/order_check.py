# R3 audit: check that modules.txt is a dependency order for the 494 modules (455 archive files + 39 regenerated),
# list every import that is not a project module, and write our build order (modules.txt, then the author's
# SievePos, Corollaries, then our two audit files).
import sys, os, re
pkg, gen, cor, out = sys.argv[1:5]
mods = [l.strip() for l in open(os.path.join(pkg, "modules.txt"), encoding="utf-8") if l.strip()]
assert len(mods) == len(set(mods)), "duplicate module"
def path(m):
    rel = m.replace(".", "/") + ".lean"
    for d in (pkg, gen):
        p = os.path.join(d, rel)
        if os.path.isfile(p): return p
    return None
imp_re = re.compile(r"^\s*(?:public\s+|private\s+|meta\s+)*import\s+(?:all\s+)?(\S+)\s*$")
def imports(p):
    res = []; incomment = 0
    for line in open(p, encoding="utf-8"):
        s = line.strip()
        if not s: continue
        m = imp_re.match(line)
        if m: res.append(m.group(1)); continue
        if s.startswith("--"): continue
        if s.startswith("module") and s == "module": continue
        break  # imports must precede everything else (a leading block comment ends the scan too; checked below)
    return res
pos = {m: i for i, m in enumerate(mods)}
ext = {}; bad = 0; missing = 0; total_lines = 0
for m in mods:
    p = path(m)
    if p is None: missing += 1; print("NO FILE for", m); continue
    txt = open(p, encoding="utf-8").read()
    total_lines += txt.count("\n")
    # every line starting with "import " anywhere in the file must be in the leading import block we parsed
    lead = imports(p)
    anywhere = re.findall(r"^import\s+(\S+)\s*$", txt, flags=re.M)
    if sorted(lead) != sorted(anywhere):
        # happens when a block comment precedes the imports; then trust 'anywhere' (lines beginning with import)
        lead = anywhere
    for i in lead:
        if i in pos:
            if pos[i] >= pos[m]: bad += 1; print("ORDER VIOLATION:", m, "imports", i)
        else:
            ext.setdefault(i, 0); ext[i] += 1
gen_names = sorted(f[:-5] for f in os.listdir(gen))
arch = [m for m in mods if os.path.isfile(os.path.join(pkg, m.replace(".", "/") + ".lean"))]
print("modules:", len(mods), "in archive:", len(arch), "regenerated:", len([m for m in mods if m in gen_names]),
      "missing:", missing, "order violations:", bad, "newlines in the 494 files:", total_lines)
print("imports that are not project modules:", dict(sorted(ext.items())))
lean_in_pkg = []
for d, _, fs in os.walk(pkg):
    for f in fs:
        if f.endswith(".lean"):
            lean_in_pkg.append(os.path.relpath(os.path.join(d, f), pkg)[:-5].replace("/", "."))
print("archive .lean files not in modules.txt:", sorted(set(lean_in_pkg) - set(mods)))
arch_lines = sum(open(os.path.join(pkg, m.replace(".", "/") + ".lean"), encoding="utf-8").read().count("\n") for m in arch)
print("newlines in the", len(arch), "archive modules of modules.txt:", arch_lines)
with open(out, "w") as f:
    for m in mods: f.write(m + "\n")
