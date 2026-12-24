#!/usr/bin/env python3
"""Generate README.md of the package from its files: structure sizes and what changed between them, the fields of
the last structure with their doc comments, the discharged statements with files and line counts, the audit reports
present with their verdict lines, and the designer's assessment from ../DESIGN-ROUND4.md Part 1.
INT7 version (from gen_readme.py): adds Remaining7, c12_65a_holds, the copied sources, the round status line.
INT8 version (from gen_readme7.py): adds Remaining8 (B0, `c12_55f` not used) and Remaining9 (B1, `c12_45`, `c12_46`
narrowed), `c12_55_holds'` and `smooth_big` among the proved statements, and replaces the Round 4 map by the
designer's grouping of ../DESIGN-ROUND5.md §2.4 (11 written hypotheses ranked; the 14 others).
INT9 version (from gen_readme9.py after the INT8 audit's corrections): adds Remaining10 (`c12_37`, `c12_58` derived from
six other fields by contributed Lean, pull requests 134 and 136), the eleven copies, the two `*_of_six` theorems;
the INT8 status line is kept as the previous round.
INT10 version (from gen_readme10.py as corrected after the INT9 audit): adds Remaining11 (`c12_38`, `c12_46r`,
`c12_45r` derived from six other fields by contributed Lean, pull requests 138 and 140; `c12_65b` narrowed in place
to `c12_65o`, the rest being pull request 142), the eighteen copies, the two generated files of ours in `Generated/`,
the four theorems of `F12S/C38C45C46.lean`; the INT9 status line is kept as the previous round, INT8's as the earlier
one; the designers' groups recounted (10 written, 10 others)."""
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
LUMEN = ("Nine", "Wall", "Scaled", "Translate", "Integral", "Small", "Large", "Combine", "Short", "Hit",
         "Residues", "Quadratic", "Tent", "LemmaC", "Denominator", "Address", "Labels", "Windows", "Arc", "Block",
         "Kernel", "Physical", "Tail", "Cost", "Pairing", "Zero", "Upper", "Compare", "Grid", "Exclusion",
         "Pairs", "Roots", "Affine", "Six", "Classes", "DigitInputs", "DyadicRow", "SevenCheck", "Ledger", "CoverSeven",
         "SevenRow",
         "MixedCheck", "CubeRoots", "MixedClasses", "Rotation", "SixPairs", "Gaps", "OddGap", "Sweep", "MixedRow",
         "UpperRow", "Boundary", "ShortStep", "BoundaryGaps", "FourThree", "Rectangle", "Placement", "FourPairs",
         "Shifts")
GENERATED = ("MixedLedger", "OddCert")
# source directory in contrib/lumen/ and pull request of each contributed file (INT7 round and earlier)
SRCDIR = [("nine-translates/", "", ["Large", "Combine", "Translate"]), ("six-classes/", "", ["Short", "Scaled"]),
          ("divisor-ranks/", "", ["Hit"]), ("heavy-nine/", "", ["Nine"]), ("two-pair/", "", ["Wall"]),
          ("three-residuals/", "", ["Integral", "Small"]),
          ("fejer-all/", "124", ["Residues", "Quadratic", "Tent", "LemmaC"]), ("off-line/", "126", ["Denominator"]),
          ("square-address/", "128", ["Address", "Labels", "Windows", "Arc"]),
          ("finite-square/", "130", ["Block", "Kernel", "Physical", "Tail", "Cost", "Pairing", "Zero", "Upper",
                                     "Compare", "Grid", "Exclusion"]),
          ("dyadic-row/", "134", ["Pairs", "Roots", "Affine", "Six", "Classes", "DigitInputs", "DyadicRow"]),
          ("seven-row/", "136", ["SevenCheck", "Ledger", "CoverSeven", "SevenRow"]),
          ("mixed-list/", "138", ["MixedCheck", "CubeRoots", "MixedClasses", "Rotation", "SixPairs", "Gaps", "OddGap",
                                  "Sweep", "MixedRow", "UpperRow"]),
          ("four-three/", "140", ["Boundary", "ShortStep", "BoundaryGaps", "FourThree"]),
          ("unit-pairs/", "142", ["Rectangle", "Placement", "FourPairs", "Shifts"])]
assert sorted(n for _, _, ns in SRCDIR for n in ns) == sorted(LUMEN)
INT9 = "**Previous round (INT9: `c12_37`, `c12_58` derived from six other fields, `Remaining10`): built on 2026-12-20 18:25:33–18:40:31 UTC (eventeo `date -u`; 118 of 118 files exit 0, no sorry, `CheckAll` 41 of 41 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT9.md` (own rebuild from empty; report last written 2026-12-20 19:01 UTC): no defect in the Lean, the copies or the record-level dependency of the six fields; its one finding (a sentence of this file that said too much about C12.58) and its remarks on stale status wording corrected after the report, at 19:01 UTC.**"
INT8 = "**Earlier round (INT8: `Remaining8` without `c12_55f`, `Remaining9` with `c12_45`, `c12_46` narrowed): built on 2026-12-20 16:38:36–16:53:22 UTC (eventeo `date -u`; 105 of 105 files exit 0, no sorry, `CheckAll` 32 of 32 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT8.md` (own rebuild from empty; report last written 2026-12-20 17:32 UTC): no defect in the Lean; its one finding (a stale row of this file's ranking table) and its two remarks on wording corrected after the report, at 17:32 UTC.**"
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
     for s in ["", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"]]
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
 "F12S.C55.c12_55_holds'": "C12.55's statement from C12.56 and C12.57 (Lean) and the rows, without `c12_55f`, "
     "`c12_43L0`, `c12_55n` and without `In55` (blueprint B0); audited (`AUDIT-INT8.md`: identical to the field `c12_55` of "
     "`Remaining3`; `c12_55f`, `In55`, `c12_43L0_holds`, `c12_55n_holds` are outside the cone of the main theorem)",
 "F12S.Smooth.smooth_big": "no nice two-run number at m = 2^i·3^j ≥ 10⁹ with i ≥ 11, j ≥ 3, given `c12_62` and "
     "`c12_63i` and, from `In59`, only the proved `c12_0` (blueprint B1); with it `c12_45_holds'`, `c12_46_holds'` give the full fields `c12_45`, `c12_46` "
     "from their restrictions. `F12S/Remaining9.lean` holds a copy of its proof that takes no `In59` "
     "(`F12S.Smooth.smooth_big_c0`, with `c12_0_holds` for `I.c12_0`), used to rebuild `c12_46`, because `In59` "
     "contains the full `c12_46`; audited (`AUDIT-INT8.md`: each copy differs from its original only in where "
     "`c12_0` comes from)",
 "F12S.c12_37_of_six": "C12.37 (the row m = 2^e, e ≥ 24) DERIVED from the six fields `c12_64`, `c12_65b`, `c12_67`, "
     "`c12_68`, `c12_69`, `c12_63i` (which stay hypotheses) by the contributed `Lumen.Dyadic.c12_37` (pull request 134; "
     "checked by two AI referees, read by no person); audited (`AUDIT-INT9.md`: hypotheses and conclusion identical "
     "to the fields at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_65b_of_ordinary": "C12.65 (b) (the field `c12_65b`) from its ordinary cases `Lumen.UnitPairs.Ordinary` (the "
     "field `c12_65o`) by the contributed `Lumen.UnitPairs.c12_65b` (pull request 142; checked by two AI referees, "
     "read by no person): the two enlarged ranges (|Z| = 1, H ≤ 231 and |Z| = 2, H ≤ 159, each when m ∣ x³ − Z³) "
     "are `Lumen.UnitPairs.wide`, proved in Lean for every m ≥ 16,000,000; audited (`AUDIT-INT10.md`: identical to the field at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_38_of_six": "C12.38 (the row m = 4·3^j, j ≥ 14) DERIVED from the six fields `c12_64`, `c12_65b`, `c12_67`, "
     "`c12_68`, `c12_69`, `c12_63i` (which stay hypotheses; `c12_65b` itself rebuilt from `c12_65o`) by the "
     "contributed `Lumen.FourThree.c12_38` (pull request 140, on six files of 138; checked by two AI referees, read by "
     "no person), with our generated `Generated/OddCert.lean`; audited (`AUDIT-INT10.md`: identical to the field at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_46r_of_six": "C12.46 restricted (i ≤ 10 or m < 10⁹) DERIVED from the same six fields by the contributed "
     "`Lumen.Mixed.c12_46r` (pull request 138; checked by two AI referees, read by no person), with our generated "
     "`Generated/MixedLedger.lean`; the contributed proof goes through `Lumen.Mixed.c12_46`, all 591 bases of C12.46; "
     "audited (`AUDIT-INT10.md`: identical to the field at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_45r_of_six": "C12.45 restricted (3 ≤ i ≤ 10, m ≥ 10¹⁶) DERIVED from the same six fields by the contributed "
     "`Lumen.Mixed.c12_45r` (pull request 138; checked by two AI referees, read by no person), by a Lean argument "
     "uniform in j (`Lumen.Mixed.upper`); in the source it does not call the ledger's `finite` (only "
     "`Lumen.Mixed.no_long`, below 10¹⁶, does), although `Lumen/MixedRow.lean`, which it imports, imports the ledger; "
     "audited (`AUDIT-INT10.md`: identical to the field at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_58_of_six": "C12.58 (the row m = 7·2^i, 22 ≤ i ≤ 43) DERIVED from the same six fields by the contributed "
     "`Lumen.Seven.c12_58` (pull request 136, on the shared files of 134; checked by two AI referees, read by no "
     "person); audited (`AUDIT-INT9.md`: as above; the derived statement is the field, i.e. no end of at least "
     "⌈m/10⌉, weaker than the recorded bound 0.092·m of C12.58)",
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
 ("F12S.C55.c12_55_holds'", None, "field `c12_55` of `Remaining3`, in `Remaining8.toRemaining3` (from `Rows`, `In59`, "
  "`c12_62`, `c12_63i`, `c12_39`, `c12_45`, `c12_55s`; no `c12_55f`)", ["F12S/C55/Assembly2.lean"]),
 ("F12S.Smooth.smooth_big", None, "with `c12_45_holds'`, `c12_46_holds'`: the fields `c12_45`, `c12_46` of `Remaining8`, "
  "in `remaining8_of_remaining9` (from `c12_45r`, `c12_46r`, `c12_62`, `c12_63i`)",
  ["F12S/Smooth/Big.lean", "F12S/Smooth/Leaves.lean"]),
 ("F12S.c12_37_of_six", None, "the field `c12_37` of `Remaining9`, in `remaining9_of_remaining10` (from six projections)",
  ["F12S/C37C58.lean"] + [f"Lumen/{n}.lean" for n in ("DyadicRow", "Classes", "Affine", "Six", "Roots", "Pairs",
   "DigitInputs")]),
 ("F12S.c12_58_of_six", None, "the field `c12_58` of `Remaining9`, in `remaining9_of_remaining10` (from six projections)",
  ["F12S/C37C58.lean"] + [f"Lumen/{n}.lean" for n in ("SevenRow", "CoverSeven", "Ledger", "SevenCheck", "Roots",
   "Pairs", "DigitInputs")]),
 ("F12S.c12_65b_of_ordinary", None, "the field `c12_65b` of `Remaining10`, in `remaining10_of_remaining11` (from the "
  "projection `c12_65o`)", ["F12S/C38C45C46.lean"] + [f"Lumen/{n}.lean" for n in ("Shifts", "FourPairs", "Placement",
  "Rectangle")]),
 ("F12S.c12_38_of_six", None, "the field `c12_38` of `Remaining10`, in `remaining10_of_remaining11` (from five "
  "projections and the rebuilt `c12_65b`)", ["F12S/C38C45C46.lean"] + [f"Lumen/{n}.lean" for n in ("FourThree",
  "BoundaryGaps", "ShortStep", "Boundary", "Gaps", "SixPairs", "Rotation", "MixedClasses", "CubeRoots", "MixedCheck")]
  + ["Generated/OddCert.lean"]),
 ("F12S.c12_46r_of_six", None, "the field `c12_46r` of `Remaining10`, in `remaining10_of_remaining11` (as above)",
  ["F12S/C38C45C46.lean"] + [f"Lumen/{n}.lean" for n in ("UpperRow", "MixedRow", "OddGap", "Gaps", "SixPairs",
  "Rotation", "MixedClasses", "CubeRoots", "MixedCheck")] + ["Generated/MixedLedger.lean"]),
 ("F12S.c12_45r_of_six", None, "the field `c12_45r` of `Remaining10`, in `remaining10_of_remaining11` (as above)",
  ["F12S/C38C45C46.lean"] + [f"Lumen/{n}.lean" for n in ("UpperRow", "MixedRow", "OddGap", "Gaps", "SixPairs",
  "Rotation", "MixedClasses", "CubeRoots", "MixedCheck")]),
]
for full, _, _, files in dis:
    assert re.search(rf"^theorem {re.escape(full.split('.')[-1])}(?=\s)", (pkg / files[0]).read_text(), re.M), (full, files[0])
byfield = {f: full for full, f, _, _ in dis if f}

def recid(doc):
    m = re.match(r"(C12\.\d+(?: \((?:a|b|i)\)| Theorem E)?)", doc)
    return m.group(1) if m else "?"

CHANGE = {
 "Remaining8": "removed, NOT proved: `c12_55f` (no longer used: `c12_55` is filled by `c12_55_holds'`, which does not "
     "need it); maps to `Remaining3` directly, not through `Remaining7`",
 "Remaining9": "narrowed in place, not removed: `c12_45` → `c12_45r` (3 ≤ i ≤ 10), `c12_46` → `c12_46r` (i ≤ 10 or "
     "m < 10⁹); the rest is `smooth_big`",
 "Remaining10": "removed, DERIVED in Lean from six other fields (which stay): `c12_37` (`c12_37_of_six`), `c12_58` "
     "(`c12_58_of_six`), by contributed Lean (pull requests 134, 136)",
 "Remaining11": "removed, DERIVED in Lean from six other fields (which stay): `c12_38` (`c12_38_of_six`), `c12_46r` "
     "(`c12_46r_of_six`), `c12_45r` (`c12_45r_of_six`), by contributed Lean (pull requests 140, 138); narrowed in "
     "place: `c12_65b` → `c12_65o` (`Lumen.UnitPairs.Ordinary`; the field is rebuilt by `c12_65b_of_ordinary`, "
     "pull request 142)",
}

def changed(prev, cur):
    if cur in CHANGE:
        return CHANGE[cur]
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
         ("`F12S/C65a.lean` (`c12_65a_holds`), `Remaining7` and the copies of round INT7", "Remaining7"),
         ("`F12S/C55/Assembly2.lean` (`c12_55_holds'`), `Remaining8`", "Remaining8"),
         ("`F12S/Smooth/Leaves.lean`, `F12S/Smooth/Big.lean` (`smooth_big`), `Remaining9`", "Remaining9"),
         ("the eleven copies of pull requests 134 and 136, `F12S/C37C58.lean`, `Remaining10`", "Remaining10"),
         ("the eighteen copies of pull requests 138, 140 and 142, the two generated files `Generated/MixedLedger.lean`, "
          "`Generated/OddCert.lean`, `F12S/C38C45C46.lean`, `Remaining11`", "Remaining11")]
unaudited = [u for u, key in units if not any(v and key in title for _, title, v in ainfo)]

# designer's assessment: DESIGN-ROUND4.md Part 1 (per-field judgments) and DESIGN-ROUND5.md §2.4 (ranking)
D = (pkg.parent / "DESIGN-ROUND4.md").read_text()
part1 = D[D.index("## Part 1."):D.index("## Part 2.")]
rows4 = {f: j for _, f, what, j in re.findall(r"^\| (\d+) \| `([A-Za-z0-9_]+)` \| (.*?) \| (.*?) \|$", part1, re.M)}
assert len(rows4) == 28
D5 = (pkg.parent / "DESIGN-ROUND5.md").read_text()
rk = D5[D5.index("### 2.4 Ranking"):D5.index("### 2.5 Defects")]
rank5 = re.findall(r"^\| *(\d+) \| `([A-Za-z0-9_]+)` \| (.*?) \| (.*?) \|$", rk, re.M)
assert len(rank5) == 12, rank5
rk_after = " ".join(rk[rk.index("Ranks 4 to 12"):].split())
NARROW = {"c12_45r": "c12_45", "c12_46r": "c12_46", "c12_65o": "c12_65b"}
base = lambda f: NARROW.get(f, f)
written = [(r, f, route, legs) for r, f, route, legs in rank5 if f not in ("c12_55f", "c12_45")]
WR = {f for _, f, _, _ in written}
assert len(written) == 10 and WR <= {base(f) for f in F[LAST]}, WR
others = [f for f in F[LAST] if base(f) not in WR]
assert len(others) == 10, others
GONE9 = [f for f in F["Remaining9"] if f not in F["Remaining10"]]
assert sorted(GONE9) == ["c12_37", "c12_58"] and all(base(f) not in WR for f in GONE9), GONE9
GONE = [f for f in F["Remaining10"] if f not in F[LAST] and f != "c12_65b"]
assert sorted(GONE) == ["c12_38", "c12_45r", "c12_46r"], GONE
assert base("c12_45r") == "c12_45" and [f for f in ("c12_38", "c12_46r") if base(f) in WR] == []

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
assert len(reproofs) == 1, reproofs
o.append(f"{NF - len(reproofs)} of the {NF} hypotheses are each the statement of one recorded result, one of them "
         "(`c12_65o`) narrowed to part of it; one (`" + reproofs[0] + "`) is a re-proof recorded inside the "
         "entry C12.55 (`divisor-ranks` " + sec[reproofs[0]] + ") without an entry of its own at the time of the build.")
o.append("")
if STATUS:
    o.append(f"**Latest round (INT10: `c12_38`, `c12_46r`, `c12_45r` derived from six other fields, `c12_65b` narrowed "
             f"to `c12_65o`, `Remaining11`): {STATUS}.**")
    o.append("")
o.append(INT9)
o.append("")
o.append(INT8)
o.append("")
o.append("**`c12_38`, `c12_46r` and `c12_45r` are no longer hypotheses; they are DERIVED in Lean from six other "
         "hypotheses, which remain. `c12_65b` is replaced by the narrower `c12_65o`.** `Remaining11` is `Remaining10` "
         "without the fields `c12_38` (the row m = 4·3^j, j ≥ 14: C12.38), `c12_46r` and `c12_45r` (the mixed powers "
         "m = 2^i·3^j outside what `smooth_big` covers: C12.46 at its bases with i ≤ 10 or m < 10⁹, C12.45 for "
         "3 ≤ i ≤ 10), and with the field `c12_65b` (C12.65 (b)) replaced in place by `c12_65o : "
         "Lumen.UnitPairs.Ordinary`, its ordinary cases only (|Z| = 1 with H ≤ 100, |Z| = 2 with H ≤ 64). "
         "`F12S.c12_38_of_six`, `F12S.c12_46r_of_six` and `F12S.c12_45r_of_six` (`F12S/C38C45C46.lean`) derive each "
         "field's exact type from the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`, by the "
         "contributed `Lumen.FourThree.c12_38` (pull request 140) and `Lumen.Mixed.c12_46r`, `Lumen.Mixed.c12_45r` "
         "(pull request 138); `F12S.c12_65b_of_ordinary` rebuilds the full field `c12_65b` from `c12_65o` by the "
         "contributed `Lumen.UnitPairs.c12_65b` (pull request 142), whose two enlarged ranges (|Z| = 1 with H ≤ 231, "
         "|Z| = 2 with H ≤ 159, each when m ∣ x³ − Z³) are `Lumen.UnitPairs.wide`, proved in Lean. So the six fields "
         "remain hypotheses, with `c12_65b` itself now resting on `c12_65o`. The contributed Lean of pull requests "
         "138, 140, 142 was checked by two AI referees each and read by no person (`../../contrib-checks/pr138/`, "
         "`pr140/`, `pr142/`), and is copied unmodified into `Lumen/`. "
         "`remaining11_of_remaining10` shows that nothing is strengthened (`c12_65o` follows from `c12_65b` in one line).")
o.append("")
o.append("**Two generated files are OURS, not the contributor's.** `Lumen/MixedRow.lean` (138) imports `MixedLedger` "
         "and `Lumen/FourThree.lean` (140) imports `OddCert`; the contributor's scripts generate them and they are not "
         "in the repository, and we do not run contributed scripts. The two files in `Generated/` were generated by "
         "the referees' own scripts (`Generated/myledger.py`, referee A of 138; `Generated/gen_cert.py`, referee A of "
         "140), written from the package's definitions, and regenerated byte for byte in this round (hashes, dates and "
         "commands in `Generated/SHA256SUMS`). What each certifies, checked by the Lean kernel, so the generators carry "
         "no logical weight: `MixedLedger` proves `Lumen.Mixed.finite`: `Good i j` for every 2^i·3^j with i, j ≥ 3 "
         "between 16,000,000 and 10¹⁶ (591 bases; one `decide +kernel` per base checks, for every candidate digit "
         "(m/6)·r + d and both its ends, a repeat witness inside the window); `OddCert` proves the six theorems "
         "`Lumen.FourThree.r1n` … `r5p`: for every t ≥ 9000, the digit (m/6)·r ± 3 (r = 1, 3, 5) of m = 972 + 1944·t "
         "has a witness `Seven.hit`, by polynomial inequalities (no `decide`). The contributor's own generated files "
         "(sha256 `e13c0c57…`, `5aba2957…` in the referees' reports) were not compiled.")
o.append("")
o.append("**No longer inputs of the main theorem:** the written proof and end enumeration (j = 14…18) of C12.38; the "
         "proof with its finite computation of C12.46 (restricted part); the written proof of C12.45 for 3 ≤ i ≤ 10; "
         "and the two enlarged ranges of C12.65 (b). The old proofs remain an independent second route outside the package.")
o.append("")
o.append("**`c12_37` and `c12_58` (round INT9) are no longer hypotheses; they are DERIVED in Lean from six other hypotheses, which "
         "remain.** `Remaining10` is `Remaining9` without the fields `c12_37` (the row m = 2^e, e ≥ 24: C12.37) and "
         "`c12_58` (the row m = 7·2^i, 22 ≤ i ≤ 43: C12.58). `F12S.c12_37_of_six` and `F12S.c12_58_of_six` "
         "(`F12S/C37C58.lean`) derive each field's exact type from the six fields `c12_64`, `c12_65b`, `c12_67`, "
         "`c12_68`, `c12_69`, `c12_63i` of the structure, which stay hypotheses, by the contributed "
         "`Lumen.Dyadic.c12_37` (pull request 134) and `Lumen.Seven.c12_58` (pull request 136), each checked by two AI "
         "referees and read by no person (`../../contrib-checks/pr134/`, `pr136/`), copied unmodified into `Lumen/`. "
         "So the written part and the exhaustive computation of C12.37 and the certifier run of C12.58 are no longer "
         "inputs of the main theorem; what C12.37 stated now rests on those six fields; of C12.58 the package now has only the field's "
         "statement (no end of at least ⌈m/10⌉, hence no nice two-run number), which is weaker than its recorded "
         "bound 0.092·m (the old proofs remain an "
         "independent second route outside the package).")
o.append("")
o.append("**`c12_55f` is NOT proved; it is no longer used.** `Remaining8` is `Remaining7` without the field `c12_55f` "
         "(C12.55 §5.2 with C12.47). It is bypassed: `F12S.C55.c12_55_holds'` (`F12S/C55/Assembly2.lean`) has exactly "
         "the type of the field `c12_55` of `Remaining3` and closes the class (4; 2; 16) above 9·10¹² by "
         "`c12_57_holds` and the whole-base rows that are already fields (the classes with g = 9 are closed in the "
         "same theorem by `c12_56_holds`; both are proved in Lean for every m > 16,000,000). So C12.55 §5.2 with C12.47 is no longer an input of the main theorem; "
         "`c12_43L0_holds` and `c12_55n_holds` stay proved but are no longer used by it (they were inputs of "
         "`c12_55_holds`, which the main theorem no longer goes through). What is left of the field itself: "
         "`F12S.c12_55f_of_shapes` (`F12S/Remaining8.lean`) proves its statement from its restriction to the four shapes "
         "m = 4P, 8P, 2^i, 3·2^i. `Remaining7` and `conj12_of_remaining7` stay as they were (26 hypotheses, "
         "`c12_55f` among them).")
o.append("")
o.append("**`c12_45r`, `c12_46r`: two narrowed hypotheses of `Remaining9` and `Remaining10`, derived in "
         "`Remaining11` (above).** `Remaining9` is `Remaining8` with two fields replaced in "
         "place by weaker ones. `c12_45r` is C12.45 only for 3 ≤ i ≤ 10 (no nice two-run number in base "
         "2^i·3^j + 1 for 3 ≤ i ≤ 10, j ≥ 3, 2^i·3^j ≥ 10¹⁶); `c12_46r` is C12.46 only at its bases with i ≤ 10 or "
         "m < 10⁹ (194 of its 591 bases). What Lean now proves of the old fields: `F12S.Smooth.smooth_big` "
         "(`F12S/Smooth/Big.lean`, `Leaves.lean`): no nice two-run number at m = 2^i·3^j ≥ 10⁹ with i ≥ 11, j ≥ 3, "
         "given `c12_62` and `c12_63i` (it also takes the structure `In59`, of which it uses only the proved "
         "`c12_0`); from it `c12_45_holds'` and `c12_46_holds'` give the full fields. "
         "`remaining9_of_remaining8` shows the new fields are only weaker (nothing is strengthened); "
         "`remaining8_of_remaining9` rebuilds the old ones; `smooth_big` is still used by the main theorem.")
o.append("")
o.append("The hypothesis `c12_65a` (C12.65 (a)) is discharged by contributed Lean: `Lumen.FiniteSquare.c12_65a` "
         "(pull request 130, on top of pull requests 124, 126 and 128), checked by two AI referees and read by no person "
         "(`../../contrib-checks/pr130/`), copied unmodified into `Lumen/`; `F12S/C65a.lean` fills the field with the "
         "bare constant and `Remaining7` drops the field.")
o.append("")
o.append("This file is generated by `int-tools/gen_readme11.py` from the sources; do not edit it by hand.")
o.append("")
o.append("## Chain of structures")
o.append("")
o.append("| structure | fields | theorem (file) | what changed from the previous one |")
o.append("|---|---|---|---|")
for k, (s, p, t, f) in enumerate(chain):
    ch = "the recorded results, one field each" if k == 0 else changed(chain[k - 1][0], s)
    o.append(f"| `{s}` | {len(F[s])} | `{t}` (`{f}`) | {ch} |")
o.append("")
o.append("Each `conj12_of_*` is derived from the previous one, where every kept field passes by bare projection, "
         "with one exception: `conj12_of_remaining8` goes to `Remaining3` directly (`Remaining8.toRemaining3`), not "
         "through `Remaining7`, since the bypass does not rebuild the field `c12_55f`. `remaining8_of_remaining7` shows "
         "that every field of `Remaining8` is a field of `Remaining7` (nothing added). In `remaining9_of_remaining10` "
         "the fields `c12_37`, `c12_58` are not projections but `c12_37_of_six`, `c12_58_of_six` fed by six projections; "
         "`remaining10_of_remaining9` shows that nothing is added. In `remaining10_of_remaining11` the field `c12_65b` is "
         "`c12_65b_of_ordinary` of the projection `c12_65o`, and `c12_38`, `c12_46r`, `c12_45r` are `c12_38_of_six`, "
         "`c12_46r_of_six`, `c12_45r_of_six` fed by five projections and the rebuilt `c12_65b`; "
         "`remaining11_of_remaining10` shows that nothing is strengthened.")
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
o.append(f"## The {len(dis)} proved statements (discharged fields, the two round-5 results, the derivations of rounds INT9 and INT10)")
o.append("")
o.append("Proved in Lean here; any hypotheses they take (such as `Rows` or `In59`) are part of their stated types. The "
         "first file defines the theorem; the others are the main files of its proof (imports not repeated). "
         "`Lumen/` = contributed files, copied unmodified, hashes in `Lumen/SHA256SUMS`; `Generated/` = our generated "
         "files, hashes in `Generated/SHA256SUMS`. Line counts by `wc -l`.")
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
o.append("**This section is the designers' assessment, not a result**: the ranking of `../DESIGN-ROUND5.md` §2.4 (written "
         "2026-12-20, after `c12_65a` was discharged and before B0 and B1 entered the package) for the written "
         "hypotheses, and the per-field judgments of `../DESIGN-ROUND4.md` Part 1 for the others (Round 5 does not "
         "treat them). Where the two differ, Round 5 is given. Generated from those files.")
o.append("")
o.append(f"**{len(written)} written hypotheses** (11 in round INT9; Round 5 §2.4; rank 1 there was `c12_55f`, now "
         "not used (blueprint B0, see above); rank 2, `c12_45`, was narrowed to `c12_45r` by blueprint B1 (`smooth_big`) "
         "and is now derived (round INT10), so it is no longer listed):")
o.append("")
o.append("| rank | field | route | legs |")
o.append("|---:|---|---|---|")
for r, f, route, legs in written:
    shown = next(x for x in F[LAST] if base(x) == f)
    o.append(f"| {r} | `{shown}` | {route} | {legs} |")
o.append("")
o.append(rk_after)
o.append("")
o.append(f"**The {len(others)} others** (14 in round INT8, 12 in INT9; `c12_37`, `c12_58` (INT9) and `c12_38`, "
         "`c12_46r` (INT10), all in this group, are now derived; `c12_65b` is narrowed to `c12_65o`; "
         "exact computations, or written results resting on a computation; Round 4's "
         "judgment for each, in the designer's words; (F) and (I) are the two layers named in `../DESIGN-ROUND4.md` Part 1):")
o.append("")
for f in others:
    j = rows4[base(f)]
    extra = (" (Round 4's row is for `c12_65b`; now narrowed to the ordinary cases, the two enlarged ranges being "
             "`Lumen.UnitPairs.wide`, Lean)") if f == "c12_65o" else ""
    o.append(f"- `{f}`{extra}: {j}")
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
o.append("Generated files of ours (not copies; see above), compiled as top-level modules from `Generated/`, hashes, "
         "generators and dates in `Generated/SHA256SUMS`: " + ", ".join(f"`{g}`" for g in GENERATED) + ".")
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
srcs = {f"Lumen/{m}.lean" if m in LUMEN else (f"Generated/{m}.lean" if m in GENERATED else
        ("probe-tools/AxiomsY.lean" if m == "AxiomsY" else m.replace(".", "/") + ".lean")) for m in mods}
present = [str(f.relative_to(pkg)) for f in sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean"))
           + sorted(pkg.glob("*.lean")) + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean"))
           + sorted(pkg.glob("F12/**/*.lean")) + sorted(pkg.glob("Generated/*.lean"))]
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
print({s: len(F[s]) for s in F}, {"written": len(written), "others": len(others)}, [a[0] for a in ainfo], unaudited)
