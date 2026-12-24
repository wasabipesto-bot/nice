#!/usr/bin/env python3
"""Generate README.md of the package from its files: structure sizes and what changed between them, the fields of
the last structure with their doc comments, the discharged statements with files and line counts, the audit reports
present with their verdict lines, and the designer's assessment from ../DESIGN-ROUND4.md Part 1.
INT7 version (from gen_readme.py): adds Remaining7, c12_65a_holds, the copied sources, the round status line."""
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
LUMEN = ("Nine", "Wall", "Scaled", "Translate", "Integral", "Small", "Large", "Combine", "Short", "Hit",
         "Residues", "Quadratic", "Tent", "LemmaC", "Denominator", "Address", "Labels", "Windows", "Arc", "Block",
         "Kernel", "Physical", "Tail", "Cost", "Pairing", "Zero", "Upper", "Compare", "Grid", "Exclusion")
# source directory in contrib/lumen/ and pull request of each contributed file (INT7 round and earlier)
SRCDIR = [("nine-translates/", "", ["Large", "Combine", "Translate"]), ("six-classes/", "", ["Short", "Scaled"]),
          ("divisor-ranks/", "", ["Hit"]), ("heavy-nine/", "", ["Nine"]), ("two-pair/", "", ["Wall"]),
          ("three-residuals/", "", ["Integral", "Small"]),
          ("fejer-all/", "124", ["Residues", "Quadratic", "Tent", "LemmaC"]), ("off-line/", "126", ["Denominator"]),
          ("square-address/", "128", ["Address", "Labels", "Windows", "Arc"]),
          ("finite-square/", "130", ["Block", "Kernel", "Physical", "Tail", "Cost", "Pairing", "Zero", "Upper",
                                     "Compare", "Grid", "Exclusion"])]
assert sorted(n for _, _, ns in SRCDIR for n in ns) == sorted(LUMEN)
STATUS = sys.argv[2] if len(sys.argv) > 2 else None  # round status line, e.g. "integration built on ...; audit pending"

def fields(path, struct):
    lines = (pkg / path).read_text().split("\n")
    i = next(k for k, l in enumerate(lines) if l.startswith(f"structure {struct} : Prop where")) + 1
    out, doc = [], []
    while i < len(lines) and not re.match(r"^(namespace|end|theorem)\b", lines[i]):
        l = lines[i]
        if l.startswith("  /--"):
            doc = [l]
            while not doc[-1].rstrip().endswith("-/"):
                i += 1; doc.append(lines[i])
        else:
            m = re.match(r"^  ([A-Za-z0-9_]+) :", l)
            if m:
                d = " ".join(x.strip() for x in doc)
                d = re.sub(r"^/--\s*", "", d); d = re.sub(r"\s*-/$", "", d)
                out.append((m.group(1), d)); doc = []
        i += 1
    return out

def nlines(p):
    return len((pkg / p).read_text().rstrip("\n").split("\n"))

chain = [("Inputs", "F12S/Inputs.lean", "conj12_of_inputs", "F12S/Main.lean")] + \
    [(f"Remaining{s}", f"F12S/Remaining{s}.lean", f"conj12_of_remaining{s}", f"F12S/Remaining{s}.lean")
     for s in ["", "2", "3", "4", "5", "6", "7"]]
for s, p, t, f in chain:
    assert re.search(rf"^theorem {t}\b", (pkg / f).read_text(), re.M), t
F = {s: [n for n, _ in fields(p, s)] for s, p, _, _ in chain}
LAST, LASTFILE, LASTTHM = chain[-1][0], chain[-1][1], chain[-1][2]

# discharged statements: (full name, field it fills, where, files of its proof; the first defines it)
LABEL = {
 "F12S.C55.c12_55_holds": "C12.55's statement, proved in Lean from C12.62 and C12.63 (i) (from 10⁹) in place of "
     "C12.54 (a), (b), with the other inputs as recorded; not a formalisation of the recorded synthesis as written",
 "F12S.c12_65a_holds": "C12.65 (a), by the contributed `Lumen.FiniteSquare.c12_65a` (pull request 130, on 124, "
     "126, 128; checked by two AI referees, read by no person); the bare constant fills the field. The contributed `small_square` is "
     "stronger (|d| ≤ 10, t₀ ≥ 20)",
 "F12S.C43.c12_43L0_holds": "XII16 Theorem L₀ with Proposition L′, by a re-derivation of §6 with the engines' "
     "constants (audited: the same table for the same range)",
}
dis = [
 ("F12S.endpoints", None, "the proposition `Endpoints` taken by `conj12_of_inputs_E`", ["F12S/Endpoints.lean"]),
 ("F12S.propV_holds", "propV", "field `propV` of `Inputs`", ["F12S/PropV.lean"]),
 ("F12S.C70.c12_70_holds", "c12_70", "field `c12_70` of `Inputs`",
  ["F12S/C70/Final.lean", "F12S/C70/Shapes.lean", "F12S/C70/Bridge.lean", "Lumen/Nine.lean", "Lumen/Wall.lean",
   "Lumen/Scaled.lean", "Lumen/Translate.lean", "Lumen/Integral.lean", "Lumen/Small.lean"]),
 ("F12S.Next.c12_59_holds", "c12_59", "field `c12_59` of `Remaining` (from `Rows`, `In59`)",
  ["F12S/Next/Assembly59.lean", "F12S/Next/Shapes59.lean", "F12S/Next/Fields.lean", "F12S/Next/Defs.lean"]),
 ("F12S.Next.c12_63_holds", "c12_63", "field `c12_63` of `Remaining` (from `Rows`, `In59`, `In63`)",
  ["F12S/Next/Assembly63.lean"]),
 ("F12S.Next.C56.c12_56_holds", "c12_56", "field `c12_56` of `In59` / `Remaining2`",
  ["F12S/Next/C56.lean", "Lumen/Large.lean", "Lumen/Combine.lean"]),
 ("F12S.Next.c12_0_holds", "c12_0", "field `c12_0` of `In59` / `Remaining2`", ["F12S/Next/C0.lean"]),
 ("F12S.C57.c12_57_holds", "c12_57", "field `c12_57` of `In59` / `Remaining2`",
  ["F12S/C57/Final.lean", "F12S/C57/Cases37.lean", "F12S/C57/Cases48.lean", "F12S/C57/Engines.lean",
   "Lumen/Short.lean"]),
 ("F12S.C55.c12_55_holds", "c12_55", "field `c12_55` of `Remaining3` (from `Rows`, `In59`, `c12_62`, `c12_63i`, `In55`)",
  ["F12S/C55/Assembly.lean", "F12S/C55/Table.lean", "F12S/C55/Smooth.lean", "F12S/C55/Defs.lean"]),
 ("F12S.C55.N.c12_55n_holds", "c12_55n", "field `c12_55n` of `In55` / `Remaining4`",
  ["F12S/C55/C55n.lean", "Lumen/Hit.lean"]),
 ("F12S.C43.c12_43L0_holds", "c12_43L0", "field `c12_43L0` of `In55` / `Remaining5`",
  ["F12S/C43/Final.lean", "F12S/C43/ClassesA.lean", "F12S/C43/ClassesB.lean", "F12S/C43/StepsS1.lean",
   "F12S/C43/ExclI.lean", "F12S/C43/ExclH.lean", "F12S/C43/Engines.lean"]),
 ("F12S.c12_65a_holds", "c12_65a", "field `c12_65a` of `Remaining6`",
  ["F12S/C65a.lean"] + [f"Lumen/{n}.lean" for n in ("Exclusion", "Grid", "Compare", "Upper", "Zero", "Pairing",
   "Physical", "Kernel", "Cost", "Tail", "Block", "Arc", "Windows", "Labels", "Address", "Denominator", "LemmaC",
   "Tent", "Quadratic", "Residues")] + [f"F12/{n}.lean" for n in ("Expsum", "Forms", "Digits", "Defs")]
  + [f"WeylTop/{n}.lean" for n in ("VanDerCorput", "Vinogradov", "Expo", "Main", "Basic")] + ["WeylTop.lean"]),
]
for full, _, _, files in dis:
    assert re.search(rf"^theorem {full.split('.')[-1]}\b", (pkg / files[0]).read_text(), re.M), (full, files[0])
byfield = {f: full for full, f, _, _ in dis if f}

def recid(doc):
    m = re.match(r"(C12\.\d+(?: \((?:a|b|i)\)| Theorem E)?)", doc)
    return m.group(1) if m else "?"

def changed(prev, cur):
    rem = [f for f in F[prev] if f not in F[cur]]
    add = [f for f in F[cur] if f not in F[prev]]
    parts = []
    proved = [f for f in rem if f in byfield]
    other = [f for f in rem if f not in byfield]
    if proved:
        parts.append("removed, proved here: " + ", ".join(f"`{f}` (`{byfield[f].split('.')[-1]}`)" for f in proved))
    if other:
        parts.append("removed: " + ", ".join(f"`{f}`" for f in other))
    if add:
        parts.append(f"added {len(add)} (the inputs of the removed fields' proofs): " + ", ".join(f"`{f}`" for f in add))
    return "; ".join(parts)

# audits
audits = sorted(pkg.glob("AUDIT*.md"), key=lambda p: p.stat().st_mtime)
def audit_info(p):
    t = p.read_text()
    title = t.split("\n")[0].lstrip("# ").strip()
    m = re.search(r"## 0\. Verdict\s*\n\s*\n(\*\*[^*]+\*\*)", t)
    return title, (m.group(1) if m and "@@" not in m.group(1) else None)  # placeholder = in progress
ainfo = [(p.name, *audit_info(p)) for p in audits]
units = [("the `F12S/C55/` files (`c12_55_holds`, `c12_55n_holds`)", "c12_55_holds"), ("`Remaining4`", "Remaining4"),
         ("`Remaining5`", "Remaining5"), ("the `F12S/C43/` files (`c12_43L0_holds`)", "c12_43L0"),
         ("`Remaining6`", "Remaining6"),
         ("`F12S/C65a.lean` (`c12_65a_holds`), `Remaining7` and the copies of round INT7", "Remaining7")]
unaudited = [u for u, key in units if not any(v and key in title for _, title, v in ainfo)]

# designer's assessment, DESIGN-ROUND4.md Part 1
D = (pkg.parent / "DESIGN-ROUND4.md").read_text()
part1 = D[D.index("## Part 1."):D.index("## Part 2.")]
leg = {k: re.search(rf"\*\*\({k}\)\*\* (.+?)(?=\n  - \*\*\(|\n- \*\*NEVER)", part1, re.S).group(1) for k in ("F", "I")}
leg = {k: " ".join(v.split()) for k, v in leg.items()}
rows = re.findall(r"^\| (\d+) \| `([A-Za-z0-9_]+)` \| (.*?) \| (.*?) \|$", part1, re.M)
assert len(rows) == 28
groups = {"DO NOW": [], "LATER": [], "NEVER": []}
for _, f, what, j in rows:
    if f in byfield:
        continue  # discharged in this package
    g = "DO NOW" if "DO NOW" in j else ("NEVER" if j.startswith("NEVER") else "LATER")
    groups[g].append((f, j))
assert sorted(f for g in groups.values() for f, _ in g) == sorted(F[LAST]), "design fields != last structure"

o = []
o.append("# conj12s: the assembly of conjecture 12 in Lean")
o.append("")
NF = len(F[LAST])
R = fields(LASTFILE, LAST)
reproofs = [n for n, d in R if d.startswith("C12.55, re-proof")]
sec = {n: re.search(r"re-proof (§[\d.]+)", d).group(1) for n, d in R if n in reproofs}
o.append(f"`F12S.{LASTTHM} : F12S.{LAST} → Niceness.conj12` states that Dan Stoyell's conjecture 12 "
         f"(`Niceness.conj12`, as stated in his package `NicenessConjectures`, rev pinned in `lakefile.toml`) follows "
         f"from the {NF} hypotheses of the structure `{LAST}`; it is a Lean check of the assembly of conjecture 12 and "
         f"of some of its inputs, not a Lean proof of conjecture 12: the {NF} hypotheses are recorded results that "
         "Lean does not prove.")
o.append("")
o.append(f"{NF - len(reproofs)} of the {NF} hypotheses are each the statement of one recorded result; "
         + ("two" if len(reproofs) == 2 else str(len(reproofs))) + " ("
         + ", ".join(f"`{n}`" for n in reproofs) + ") are re-proofs recorded inside the entry C12.55 (`divisor-ranks` "
         + " and ".join(sec[n] for n in reproofs) + ") without an entry of their own at the time of the build.")
o.append("")
if STATUS:
    o.append(f"**Latest round (INT7: `c12_65a`, `Remaining7`): {STATUS}.**")
    o.append("")
o.append("The hypothesis `c12_65a` (C12.65 (a)) is discharged by contributed Lean: `Lumen.FiniteSquare.c12_65a` "
         "(pull request 130, on top of pull requests 124, 126 and 128), checked by two AI referees and read by no person "
         "(`../../contrib-checks/pr130/`), copied unmodified into `Lumen/`; `F12S/C65a.lean` fills the field with the "
         "bare constant and `Remaining7` drops the field.")
o.append("")
o.append("This file is generated by `int-tools/gen_readme7.py` from the sources; do not edit it by hand.")
o.append("")
o.append("## Chain of structures")
o.append("")
o.append("| structure | fields | theorem (file) | what changed from the previous one |")
o.append("|---|---|---|---|")
for k, (s, p, t, f) in enumerate(chain):
    ch = "the recorded results, one field each" if k == 0 else changed(chain[k - 1][0], s)
    o.append(f"| `{s}` | {len(F[s])} | `{t}` (`{f}`) | {ch} |")
o.append("")
o.append("Each `conj12_of_*` is derived from the previous one: every kept field passes by bare projection.")
o.append("")
o.append(f"## The {len(R)} fields of `{LAST}`")
o.append("")
o.append(f"Doc comments as they stand in `{LASTFILE}`.")
o.append("")
o.append("| field | record | doc comment |")
o.append("|---|---|---|")
for n, d in R:
    o.append(f"| `{n}` | {recid(d)} | {d.replace('|', '\\|')} |")
o.append("")
o.append(f"## The {len(dis)} discharged statements")
o.append("")
o.append("Proved in Lean here; any hypotheses they take (such as `Rows` or `In59`) are part of their stated types. The "
         "first file defines the theorem; the others are the main files of its proof (imports not repeated). "
         "`Lumen/` = contributed files, copied unmodified, hashes in `Lumen/SHA256SUMS`. Line counts by `wc -l`.")
o.append("")
o.append("| theorem | fills | label (auditors' words) | files (lines) |")
o.append("|---|---|---|---|")
for full, _, what, files in dis:
    o.append(f"| `{full}` | {what} | {LABEL.get(full, '')} | " + ", ".join(f"`{f}` ({nlines(f)})" for f in files) + " |")
o.append("")
o.append("`CheckAll.lean` prints the axioms of every `conj12_of_*` theorem and of every theorem above.")
o.append("")
o.append("## What a Lean proof of conjecture 12 would still need")
o.append("")
o.append("**This section is the designer's assessment (`../DESIGN-ROUND4.md` Part 1, written before `c12_43L0` and `c12_65a` were "
         "discharged), not a result.** It is generated from that file; fields already discharged here are left out.")
o.append("")
o.append(f"- **Do now: {len(groups['DO NOW'])}**" + (" (" + ", ".join(f"`{f}`" for f, _ in groups["DO NOW"]) + ")" if groups["DO NOW"] else "") + ".")
o.append(f"- **Later: {len(groups['LATER'])}**, each needing a layer that does not exist in Lean; the two named there:")
o.append(f"  - **(F)** {leg['F']}")
o.append(f"  - **(I)** {leg['I']}")
o.append("")
o.append("  Fields: " + "; ".join(f"`{f}` {re.sub(r'^LATER ', '', j)}" for f, j in groups["LATER"]) + ".")
o.append(f"- **Never in the kernel: {len(groups['NEVER'])}**: the field rests on a computation too large for a kernel "
         "to replay. What is trusted instead, in the designer's words:")
for f, j in groups["NEVER"]:
    m = re.search(r"Trusted: (.*)$", j)
    o.append(f"  - `{f}`: " + (m.group(1) if m else "no trust clause; judgment: " + j))
o.append("")
old43 = "written, checked three times. Stated for the eleven classes"
new43 = "written, checked twice, with a third reading that tested the statements on data."
slip = [f for f in ("F12S/Remaining4.lean", "F12S/Remaining5.lean") if old43 in (pkg / f).read_text()]
if slip and new43 in (pkg / "F12S/C55/Defs.lean").read_text():
    o.append("## Known wording slips in comments")
    o.append("")
    o.append("The doc comment of `c12_43L0` in the generated files " + " and ".join(f"`{f}`" for f in slip)
             + " still says \"checked three times\"; it was corrected in `F12S/C55/Defs.lean` to \"checked twice, with a "
             "third reading that tested the statements on data\" after those files were generated, and they are left as "
             f"audited (the field is discharged in `Remaining6`, so the list of remaining fields above is not affected).")
    o.append("")
o.append("## Copied sources")
o.append("")
o.append("Every file below is a byte-identical copy; none is edited. Contributed files (from the working copy of "
         "`wasabipesto-bot/niceness-conjectures`, `contrib/lumen/<directory>/`) are compiled flat as top-level modules "
         "from `Lumen/`, hashes in `Lumen/SHA256SUMS`:")
o.append("")
o.append("| `contrib/lumen/` directory | pull request | files in `Lumen/` |")
o.append("|---|---|---|")
for d, pr, ns in SRCDIR:
    o.append(f"| `{d}` | {pr or 'earlier'} | " + ", ".join(f"`{n}`" for n in ns) + " |")
o.append("")
deps = [l.split() for l in (pkg / "DEPS-SHA256SUMS").read_text().split("\n") if l and not l.startswith("#")]
o.append("Our own sources from other packages of the program, needed by the imports of the contributed files, copied "
         "under their own module names, origin and sha256 in `DEPS-SHA256SUMS`: "
         + ", ".join(f"`{d[1]}` ← `{d[2]}`" for d in deps) + " (origins relative to the research-program directory).")
o.append("")
o.append("## How to rebuild")
o.append("")
o.append("On a machine with the resolved packages (Mathlib and Dan's package already built, paths in `leanpath.txt`): "
         "`./build-all.sh` (directory chosen with `INTDIR=`). It deletes `build/`, compiles every `.lean` file of the "
         "package one at a time in dependency order with `lean -o` under a shared lock, stops at the first non-zero exit "
         "or the first `declaration uses 'sorry'`, and checks that every axiom line of `CheckAll` is exactly "
         "`[propext, Classical.choice, Quot.sound]`. The order is checked against the imports by "
         "`int-tools/toposort.py . --check build-all.sh`. The log of the last full run is `build-all.log`.")
o.append("")
mods = re.search(r'^MODS="([^"]*)"', (pkg / "build-all.sh").read_text(), re.M).group(1).split()
srcs = {f"Lumen/{m}.lean" if m in LUMEN else ("probe-tools/AxiomsY.lean" if m == "AxiomsY" else m.replace(".", "/") + ".lean")
        for m in mods}
present = [str(f.relative_to(pkg)) for f in sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean"))
           + sorted(pkg.glob("*.lean")) + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean"))
           + sorted(pkg.glob("F12/**/*.lean"))]
outside = [f for f in present if f not in srcs]
if outside:
    o.append("Files present but not in `build-all.sh` when this page was generated (not part of the theorem above): "
             + ", ".join(f"`{f}`" for f in outside) + ".")
    o.append("")
o.append("## Audits")
o.append("")
for name, title, v in ainfo:
    o.append(f"- `{name}`: {title}. Verdict: " + (v if v else "none yet (the report is in progress)."))
o.append("")
o.append("Not yet audited: " + ("; ".join(unaudited) if unaudited else "nothing in `build-all.sh`") + ".")
o.append("")
outdirs = sorted(d.name for d in pkg.parent.iterdir() if d.is_dir() and d != pkg)
helpers = sorted(d.name for d in pkg.iterdir() if d.is_dir() and d.name.endswith("tools"))
o.append("Outside the build, and not part of the package's theorem: the helper directories "
         + ", ".join(f"`{h}/`" for h in helpers) + " (scripts and data; `probe-tools/AxiomsY.lean` is built) and, next to "
         "the package in `F12S/`, the sketches, the prover work directories and the auditors' evidence: "
         + ", ".join(f"`{d}/`" for d in outdirs) + ".")
o.append("")
(pkg / "README.md").write_text("\n".join(o))
print({s: len(F[s]) for s in F}, {g: len(v) for g, v in groups.items()}, [a[0] for a in ainfo], unaudited)
