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
one; the designers' groups recounted (10 written, 10 others).
INT11 version (from gen_readme11.py): adds `Remaining12` (`c12_69` from round 6's numeric ledger,
`F12S.R6.c12_69_M3`), `Remaining13` (`c12_63i` derived from `c12_67`, `c12_68` and round 7's numeric ledger,
`F12S.R7.c12_63i_M3`), `Remaining14` (`c12_55s` from round 8's numeric ledger, `F12S.R8.S.c12_55s_M3`); the
copies in `R6/`, `R7/`, `R8S/` and the four stage files; one paragraph per round (statement, ledger, the auditors'
own "not covered" lists, corrected statements); the INT10 status line kept as the previous round, INT9's as the
earlier one (INT8's dropped); the designers' groups recounted (7 written, 10 others); the round reports
`AUDIT-R6.md`, `AUDIT-R7.md`, `AUDIT-R8.md` (verdict read from their phase-2 sections).
Usage: python3 -I int-tools/gen_readme12.py <package dir> ["<INT11 status line>"] [output file, default README.md]"""
# INT13 version (from gen_readme12.py, which stays): adds `Remaining19` (`c12_40`, round 13) and `Remaining20`
# (`c12_41` from rounds 14 and 15's halves), the copies in `R13/`, `R14/`, `R15/`, their audits.
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
OUT = pathlib.Path(sys.argv[3]) if len(sys.argv) > 3 else pkg / "README.md"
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
INT10 = "**Previous round (INT10: `c12_38`, `c12_46r`, `c12_45r` derived from six other fields, `c12_65b` narrowed to `c12_65o`, `Remaining11`): built on 2026-12-21 06:05:53–06:43:18 UTC (eventeo `date -u`; 140 of 140 files exit 0, no sorry, `CheckAll` 54 of 54 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT10.md` (own rebuild from empty; report last written 2026-12-21 07:14 UTC): no defect found in the Lean, the copies, the two generated files, the build scripts or the record-level dependency of the six fields; this file's status wording brought up to date after the report, at 07:15 UTC.**"
INT9 = "**Earlier round (INT9: `c12_37`, `c12_58` derived from six other fields, `Remaining10`): built on 2026-12-20 18:25:33–18:40:31 UTC (eventeo `date -u`; 118 of 118 files exit 0, no sorry, `CheckAll` 41 of 41 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT9.md` (own rebuild from empty; report last written 2026-12-20 19:01 UTC): no defect in the Lean, the copies or the record-level dependency of the six fields; its one finding (a sentence of this file that said too much about C12.58) and its remarks on stale status wording corrected after the report, at 19:01 UTC.**"
STATUS = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] else None  # round status line
# INT13 documentation step (after AUDIT-INT13.md became final): the state paragraph, used when no status is given
STATUS13 = "the 1,510-module tree was built on eventeo by the builder in steps, each module's last compile exit 0: 905 modules from an empty `build/` on 2026-12-24 02:38:42–05:12:16 UTC (`build-all.log`) and 37 incrementally 05:17:45–05:32:51 UTC (`build-incr.log`, round INT11), 156 incrementally 11:17:20–11:43:02 UTC (`build-incr12.log`, round INT12), and for round INT13 three incremental runs on 2026-12-25: 01:42:25–04:00:31 UTC (`build-incr13a.log`, 376 modules of rounds 13 and 14 and `Remaining19`, status 0), 05:06:15–05:12:45 UTC (`build-incr13b.log`, round 15's 36 modules exit 0, then `Remaining20` exit 1 on the duplicate names described below, status 1) and 05:25:21–05:35:08 UTC (`build-incr13c.log`, 27 modules after the repair, status 0). The integration of rounds 13 to 15 was then rebuilt from empty by an independent audit (`AUDIT-INT13.md`): 1,510 of 1,510 modules exit 0, no error, no sorry, all 23 axiom checks OK, the sources unchanged after the run; its final verdict is \"VERIFIED WITH RESERVATIONS\", and a second kernel (nanoda) re-checked the closure of the final theorem, 95,755 declarations with no errors and only the three standard axioms. `F12S.conj12_of_remaining20` depends on exactly `[propext, Classical.choice, Quot.sound]`. The 11 remaining hypotheses are `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o`, `c12_67`, `c12_68`, `c12_35`. This is a Lean check of the assembly of conjecture 12 from these 11 hypotheses, not a Lean proof of conjecture 12"
if STATUS is None:
    STATUS = STATUS13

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
     for s in ["", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"]] + \
    [("Remaining12", "F12S/Remaining12.lean", "conj12_of_remaining12_M3", "F12S/Remaining12M3.lean")] + \
    [(f"Remaining{s}", f"F12S/Remaining{s}.lean", f"conj12_of_remaining{s}", f"F12S/Remaining{s}.lean")
     for s in ["13", "14", "15", "16", "17", "18", "19", "20"]]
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
     "`c12_68`, `c12_69`, `c12_63i` (which stayed hypotheses; since INT11 `c12_69`, `c12_63i` are supplied in the main chain by rounds 6, 7) by the contributed `Lumen.Dyadic.c12_37` (pull request 134; "
     "checked by two AI referees, read by no person); audited (`AUDIT-INT9.md`: hypotheses and conclusion identical "
     "to the fields at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_65b_of_ordinary": "C12.65 (b) (the field `c12_65b`) from its ordinary cases `Lumen.UnitPairs.Ordinary` (the "
     "field `c12_65o`) by the contributed `Lumen.UnitPairs.c12_65b` (pull request 142; checked by two AI referees, "
     "read by no person): the two enlarged ranges (|Z| = 1, H ≤ 231 and |Z| = 2, H ≤ 159, each when m ∣ x³ − Z³) "
     "are `Lumen.UnitPairs.wide`, proved in Lean for every m ≥ 16,000,000; audited (`AUDIT-INT10.md`: identical to the field at the expression level; no circularity found in Lean or in the record)",
 "F12S.c12_38_of_six": "C12.38 (the row m = 4·3^j, j ≥ 14) DERIVED from the six fields `c12_64`, `c12_65b`, `c12_67`, "
     "`c12_68`, `c12_69`, `c12_63i` (which stayed hypotheses, since INT11 except `c12_69`, `c12_63i`, supplied in the main chain by rounds 6, 7; `c12_65b` itself rebuilt from `c12_65o`) by the "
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
 "F12S.R6.c12_69_M3": "C12.69 (the field `c12_69`), PROVED in Lean from a numeric ledger checked by the kernel "
     "(round 6); a closed theorem, no hypothesis; audited as a stand-alone theorem (`AUDIT-R6.md`, verdict yes: "
     "type Expr-identical to the field's); integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R7.c12_63i_M3": "C12.63 (i) (the field `c12_63i`), DERIVED in Lean from the fields `c12_67`, `c12_68` "
     "(which stay hypotheses) and a numeric ledger checked by the kernel (round 7); audited as a stand-alone "
     "theorem (`AUDIT-R7.md`, verdict yes); integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R13.c12_40_R13": "C12.40 (the field `c12_40`, bases 9·2^i + 1 with 21 ≤ i ≤ 57), PROVED in Lean from its "
     "written proof (nine-bridge with XII5) and 169 kernel runs, round 13; a closed theorem, no hypothesis; audited as "
     "a stand-alone theorem (`AUDIT-R13.md`, verified with reservations); its integration audited (`AUDIT-INT13.md`, "
     "verified with reservations)",
 "F12S.R14.c12_41_R15": "C12.41 (the field `c12_41`, bases 3·2^i + 1 with i ≥ 23) = `c12_41_of_halves c12_41a_R14 "
     "c12_41b_R15`: round 14's half (23 ≤ i ≤ 57, written proof and 51 kernel runs) and round 15's half (i ≥ 58, "
     "written proof); closed, no hypothesis; audited as stand-alone theorems (`AUDIT-R14.md`, `AUDIT-R15.md`, verified "
     "with reservations); their integration audited (`AUDIT-INT13.md`, verified with reservations)",
 "F12S.R11.c12_34_R11": "C12.34 (the field `c12_34`), PROVED in Lean from its written proof (eight-bridge, with "
     "cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2 Lemma 5), "
     "round 11; a closed theorem, no hypothesis; audited as a stand-alone theorem (`AUDIT-R11.md`, verified with "
     "reservations); integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R12.c12_39_R12": "C12.39 (the field `c12_39`), PROVED in Lean from its written proof (nine-dyadic, with XII5 "
     "Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed `Half.lean`, `Local.lean`), round 12; a closed theorem, no "
     "hypothesis; audited as a stand-alone theorem (`AUDIT-R12.md`, verified with reservations); integrated and audited "
     "(`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R10.c12_32_R10": "C12.32 (the field `c12_32`), PROVED in Lean from its written proof (four-bridge on "
     "cofactor-four, with XII5 Lemmas 1–8, XII7 Lemma R, XII2 Lemma 5), round 10; a closed theorem, no hypothesis; "
     "audited as a stand-alone theorem (`AUDIT-R10.md`, verdict yes, with notes); integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R9.c12_62_M3": "C12.62 (the field `c12_62`), PROVED in Lean from the written argument formalised and a "
     "numeric ledger checked by the kernel (round 9: 354 phase cases, four direction rounds, eight progression tests); "
     "a closed theorem, no hypothesis; audited as a stand-alone theorem (`AUDIT-R9.md`, verdict yes); integrated and audited "
     "(`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
 "F12S.R8.S.c12_55s_M3": "C12.55 re-proof §5.3 (the field `c12_55s`), PROVED in Lean from the written argument "
     "formalised and a numeric ledger of seven rows checked by the kernel (round 8); a closed theorem, no "
     "hypothesis; audited as a stand-alone theorem (`AUDIT-R8.md`, verdict yes); integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)",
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
 ("F12S.R6.c12_69_M3", None, "the field `c12_69` of `Remaining11`, in `remaining11_of_remaining12` (the parameter "
  "`h69`, supplied by `conj12_of_remaining12_M3`)",
  ["R6/R6M3.lean", "R6/R6Complete69.lean", "R6/R6Ledger.lean", "R6/R6Final.lean", "R6/R6Rows69All.lean",
   "R6/R6LinesCover.lean", "R6/R6Leaves69.lean", "R6/R6Check69.lean", "R6/R6Base.lean", "R6/R6Link.lean",
   "F12S/Remaining12M3.lean"]),
 ("F12S.R7.c12_63i_M3", None, "the field `c12_63i` of `Remaining12`, in `remaining12_of_remaining13` (fed by the "
  "projections `c12_67`, `c12_68`)",
  ["R7/R7M3.lean", "R7/R7M3H.lean", "R7/R7Ledger.lean", "R7/R7Final.lean", "R7/R7Rows9Ok.lean", "R7/R7Lines9.lean",
   "R7/R7Cover.lean", "R7/R7Check69M9.lean", "R7/R7Defs.lean", "R7/R7Link.lean"]),
 ("F12S.R13.c12_40_R13", None, "the field `c12_40` of `Remaining18`, in `remaining18_of_remaining19`",
  ["R13/R13F1Field.lean", "R13/R13Defs.lean", "R13/R13Fin.lean", "R13/R13S4Loops.lean", "R13/R13Chk.lean"]),
 ("F12S.R14.c12_41_R15", None, "the field `c12_41` of `Remaining19`, in `remaining19_of_remaining20`",
  ["R15/R15F9Field.lean", "R15/R15F9Half.lean", "R15/R15F8Half.lean", "R14/R14F1Field.lean", "R14/R14Defs.lean",
   "R14/R14Fin.lean", "R14/R14Chk.lean"]),
 ("F12S.R11.c12_34_R11", None, "the field `c12_34` of `Remaining16`, in `remaining16_of_remaining17`",
  ["R11/R11F2Final.lean", "R11/R11Defs.lean", "R11/R11OddEnds.lean", "R11/R11CheckM3.lean"]),
 ("F12S.R12.c12_39_R12", None, "the field `c12_39` of `Remaining17`, in `remaining17_of_remaining18`",
  ["R12/R12F7Field.lean", "R12/R12Defs.lean", "R12/R12F2NoEnd.lean", "R12/R12K1Count.lean", "R12/R12K5aScal.lean",
   "R12/R12CheckM3.lean"]),
 ("F12S.R10.c12_32_R10", None, "the field `c12_32` of `Remaining15`, in `remaining15_of_remaining16`",
  ["R10/R10F3Final.lean", "R10/R10Defs.lean", "R10/R10E1Class.lean", "R10/R10E3Even.lean", "R10/R10E4Last.lean",
   "R10/R10O1Class.lean", "R10/R10O2CaseI.lean", "R10/R10O3CaseII.lean"]),
 ("F12S.R9.c12_62_M3", None, "the field `c12_62` of `Remaining14`, in `remaining14_of_remaining15`",
  ["R9/R9M3.lean", "R9/R9E1Ledger.lean", "R9/R9M3H2.lean", "R9/R9M3H.lean", "R9/R9C6Phase.lean", "R9/R9F_CasesOK.lean",
   "R9/R9D3Shift.lean", "R9/R9B4Line.lean", "R9/R9Defs.lean", "R9/R9CheckM3.lean"]),
 ("F12S.R8.S.c12_55s_M3", None, "the field `c12_55s` of `Remaining13`, in `remaining13_of_remaining14`",
  ["R8S/R8SM3.lean", "R8S/R8SM3H.lean", "R8S/R8SFinal.lean", "R8S/R8SLedgerRows.lean", "R8S/R8SCheck.lean",
   "R8S/R8SDefs.lean", "R8S/R8SLink.lean"]),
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
 "Remaining12": "removed, PROVED in Lean from a numeric ledger (round 6): `c12_69` (`F12S.R6.c12_69_M3`); "
     "`conj12_of_remaining12` takes the field as a parameter `h69 : F12S.R6.Field69`, `conj12_of_remaining12_M3` "
     "(`F12S/Remaining12M3.lean`) supplies it",
 "Remaining13": "removed, DERIVED in Lean from `c12_67`, `c12_68` (which stay) and a numeric ledger (round 7): "
     "`c12_63i` (`F12S.R7.c12_63i_M3`); goes through `conj12_of_remaining12_M3`",
 "Remaining14": "removed, PROVED in Lean from a numeric ledger (round 8): `c12_55s` (`F12S.R8.S.c12_55s_M3`)",
 "Remaining19": "removed, PROVED in Lean from its written proof and kernel runs (round 13): `c12_40` (`F12S.R13.c12_40_R13`)",
 "Remaining20": "removed, PROVED in Lean from two halves (rounds 14, 15): `c12_41` (`F12S.R14.c12_41_R15`)",
 "Remaining17": "removed, PROVED in Lean from its written proof (round 11): `c12_34` (`F12S.R11.c12_34_R11`)",
 "Remaining18": "removed, PROVED in Lean from its written proof (round 12): `c12_39` (`F12S.R12.c12_39_R12`)",
 "Remaining16": "removed, PROVED in Lean from its written proof (round 10): `c12_32` (`F12S.R10.c12_32_R10`)",
 "Remaining15": "removed, PROVED in Lean from a numeric ledger (round 9): `c12_62` (`F12S.R9.c12_62_M3`)",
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
audits = sorted(pkg.glob("AUDIT*.md"), key=lambda p: (p.name.startswith("AUDIT-R"),
                                                       int(p.name[7:-3]) if p.name.startswith("AUDIT-R") else 0,
                                                       p.stat().st_mtime))   # round reports after, in round order
def audit_info(p):
    t = p.read_text()
    title = t.split("\n")[0].lstrip("# ").strip()
    m = re.search(r"## 0\. Verdict\s*\n\s*\n(\*\*[^*]+\*\*)", t)
    if re.match(r"AUDIT-R\d+\.md$", p.name):   # the round reports: final verdict in their phase-2 section
        title = title.replace(", phase 1 (reading)", "").replace("phase 1 (reading)", "").replace(", phase 1: reading audit", "").replace(", phase 1: a reading audit of the design", "")
        fin = re.findall(r"\*\*FINAL for ([^*]*?): (VERIFIED[^*]*)\*\*", t)   # INT13: round 15's form
        if fin:   # (whitespace, line breaks included, joined so that no bold verdict is broken)
            return title.strip(), "; ".join(f"**{' '.join(v.split())}** for {' '.join(w.split())}" for w, v in fin)
        m = re.search(r"\*\*Verdict: ((?:yes|YES|VERIFIED)[^*]*)\*\*", t)
        if m:
            return title.strip(), "**" + " ".join(m.group(1).split()) + "**"
    mf = re.search(r"\*\*Final verdict: ([^*]+)\*\*", t)   # an integration audit with a later final verdict (INT13 §11)
    if mf:
        return title, "**" + " ".join(mf.group(1).split()) + "** (its final verdict, §11)"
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
          "`Generated/OddCert.lean`, `F12S/C38C45C46.lean`, `Remaining11`", "Remaining11"),
         ("the integration of rounds 6 to 10 (round INT11: the copies in `R6/`, `R7/`, `R8S/`, `R8N/`, `R9/`, `R10/`, "
          "`Remaining12` … `Remaining16`, `CheckAll`, `build-all.sh`); the five theorems themselves are audited as "
          "stand-alone theorems (`AUDIT-R6.md` … `AUDIT-R10.md`)", "INT11"),
         ("the integration of rounds 11 and 12 (round INT12: the copies in `R11/`, `R12/`, `Remaining17`, `Remaining18`, "
          "`CheckAll`, `build-all.sh`); the two theorems themselves are audited as stand-alone theorems "
          "(`AUDIT-R11.md`, `AUDIT-R12.md`)", "INT12"),
         ("the integration of rounds 13, 14 and 15 (round INT13: the copies in `R13/`, `R14/`, `R15/`, `Remaining19`, "
          "`Remaining20`, `CheckAll`, `build-all.sh`, the driver's second lane); the theorems themselves are audited as "
          "stand-alone theorems (`AUDIT-R13.md`, `AUDIT-R14.md`, `AUDIT-R15.md`)", "INT13")]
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
GONE11 = ["c12_62", "c12_69", "c12_63i", "c12_55s", "c12_39", "c12_32", "c12_34"]   # INT11, INT12: removed from the written group (ranks 3, 4, 8, 9, 10, 11, 12)
assert all(f in F["Remaining11"] and f not in F[LAST] for f in GONE11)
written = [(r, f, route, legs) for r, f, route, legs in rank5 if f not in ("c12_55f", "c12_45") + tuple(GONE11)]
WR = {f for _, f, _, _ in written}
assert len(written) == 3 and WR <= {base(f) for f in F[LAST]}, WR
assert [f for _, f, _, _ in rank5 if f in GONE11] == GONE11
others = [f for f in F[LAST] if base(f) not in WR]
assert len(others) == 8, others   # INT13: `c12_40`, `c12_41` (Round 4's group) are proved
GONE9 = [f for f in F["Remaining9"] if f not in F["Remaining10"]]
assert sorted(GONE9) == ["c12_37", "c12_58"] and all(base(f) not in WR for f in GONE9), GONE9
GONE = [f for f in F["Remaining10"] if f not in F["Remaining11"] and f != "c12_65b"]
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
assert len(reproofs) == 0, reproofs      # INT11: the one re-proof field, `c12_55s`, is removed (round 8)
o.append(f"Each of the {NF} hypotheses is the statement of one recorded result, one of them (`c12_65o`) narrowed to "
         "part of it.")
o.append("")
o.append(f"**State: {STATUS if STATUS else 'not yet built'}.**")
o.append("")
STD = "a subset of `[propext, Classical.choice, Quot.sound]`"
o.append("**Nine fields of `Remaining11` are no longer hypotheses: `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, "
         "`c12_39`, `c12_40` and `c12_41` are PROVED in Lean (the first three with numeric ledgers checked by the kernel); `c12_63i` is DERIVED in Lean from the fields `c12_67`, `c12_68`, "
         "which remain hypotheses, and a numeric ledger checked by the kernel.** `Remaining12` is `Remaining11` "
         "without `c12_69`, `Remaining13` is `Remaining12` without `c12_63i`, `Remaining14` is `Remaining13` without "
         "`c12_55s`, `Remaining15` is `Remaining14` without `c12_62`, `Remaining16` is `Remaining15` without `c12_32`, `Remaining17` is `Remaining16` without `c12_34`, `Remaining18` is `Remaining17` without `c12_39`, `Remaining19` is `Remaining18` without `c12_40`, `Remaining20` is `Remaining19` without `c12_41`; in each, the other fields are copied verbatim "
         "(generated by `int-tools/gen_remaining12.py` and, for 19 and 20, `int-tools/gen_remaining13.py`; for 12 to 15 without comments identical to the builders' audited drafts) and pass by bare projection, and the converse map "
         "(`remaining12_of_remaining11`, …) shows that nothing is strengthened. Each of the nine Lean theorems (for `c12_41` its two halves) was "
         "built and audited as a STAND-ALONE theorem in its own round (independent auditor, own rebuild from empty, "
         "type compared with the package's field); the integration of rounds 6 to 10 (round INT11) is audited (`AUDIT-INT11.md`, verified with reservations); "
         "the integration of rounds 11 and 12 (round INT12) is audited (`AUDIT-INT12.md`, verified with reservations; a second kernel accepted the closure of the final theorem); the integration of rounds 13 to 15 (round INT13) is audited (`AUDIT-INT13.md`, verified with reservations; a second kernel accepted the closure of the final theorem). Each round's files are copied unmodified (except 18 files of round 14, changed by the namespace lines described below) into `R6/`, `R7/`, `R8S/`, `R9/`, `R10/`, `R11/`, `R12/`, `R13/`, `R14/`, `R15/` (and the track-N modules round 9 imports into `R8N/`) (hashes and origins in each "
         "directory's `SHA256SUMS`; the stage files in `int-tools/stages11.sha256`); the round reports are copied "
         "as `AUDIT-R6.md` … `AUDIT-R15.md`. Kernel evaluation is `decide +kernel` throughout, never "
         "`native_decide`; Lean's kernel and its GMP-accelerated `Nat` arithmetic are trusted.")
o.append("")
o.append("**Round 6, `c12_69` (C12.69, `contrib/lumen/progression-grid/`): `F12S.R6.c12_69_M3 : F12S.R6.Field69` "
         "(`R6/R6M3.lean`), a closed theorem whose type is the field's type (the round-6 auditor compared the two "
         "expressions: identical). Audited as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** The analytic "
         "layer (`R6/R6Final.lean`, `c12_69_of_ledger'`) derives `Field69` from a purely numeric ledger, which the "
         "kernel checks: the 199 rows of PG §3 (the contributor's 199 parameter lines, whose completeness "
         "`completeOK` checks against the package's `InTable` with the exclusions of the text), the 22 fixed-line "
         "retests of PG §4, the 11,273 certificate leaves of PG §5, and `lines_cover`, which ties every surviving "
         "direction with cap ≥ 1 of the rows to a retest, the §5 diagonal or the case (4,4,4,8). 222 modules "
         "(`R6/MANIFEST-R6.txt`), 1,756 uses of `decide +kernel` (the auditor's count). In `remaining11_of_remaining12` the field enters as the "
         "parameter `h69 : F12S.R6.Field69` of `conj12_of_remaining12`, and `conj12_of_remaining12_M3` "
         "(`F12S/Remaining12M3.lean`) supplies it by `c12_69_M3`; `R6/R6Link.lean` states the definitional link "
         "both ways. Corrected statements (rule 5; `AUDIT-R6.md` §1.5.2, each addition a positivity fact, a "
         "hypothesis already in `Field69` or a kernel-checked finite field): `axis_le'`, `split'` (add `0 ≤ P.w`, "
         "`0 ≤ P.p`), `joint'`, `box_le'` (add `0 ≤ θ`), `row_sound'` (adds `u ≠ 0`), `fixed_line'` (adds `u ≠ 0`, "
         "`1 ≤ N`, `b₀ < S`), and the ledger `Ledger69'` (adds `lines_cover`); `det_dvd'` is no correction (its "
         "statement is identical to the design's; the round brief mislabelled it). What its auditor did NOT cover, "
         "in the auditor's words: \"I did not read the analytic Lean proofs (`R6Trap` … `R6Final`) line by line; "
         "they are covered by the kernel. I did not re-derive the written proof PG §§1–6. I read the head, §3's "
         "table, §4 and §5 against the Lean data. §§1–2 and §6 I did not read in full. Lean's kernel and the "
         "GMP-accelerated `Nat` operations are trusted. The package's other modules are taken as audited at INT10.\"")
o.append("")
o.append("**Round 7, `c12_63i` (C12.63 (i), `contrib/lumen/spaced-lifts/`): `F12S.R7.c12_63i_M3 : F12S.R7.Field67 → "
         "F12S.R7.Field68 → F12S.R7.Field63` (`R7/R7M3.lean`): the field is DERIVED from the fields `c12_67` and "
         "`c12_68`, which remain hypotheses of `Remaining13`, and from a numeric ledger checked by the kernel; it is "
         "not a proof of C12.63 (i) from first principles. Audited as a stand-alone theorem; integrated and audited "
         "(`AUDIT-INT11.md`, `AUDIT-INT12.md`).** In `remaining12_of_remaining13` the field is `F12S.R7.c12_63i_M3 R.c12_67 R.c12_68`. The "
         "ledger: round 6's 199 rows and 22 fixed-line retests (valid for every m ≥ 16·10⁶), 5 rows and 6 "
         "fixed-line retests at M = 10⁹, and the coverage of every survivor (`Cover63'`); above 10⁹ the 5 rows "
         "exclude the three residual triples and the 6 retests replace PG §5. 45 modules beyond round 6's 222 "
         "(`R7/MANIFEST-R7.txt`), 41 `decide +kernel`. `R7/R7Link.lean` states the links of `Field63`, `Field67`, "
         "`Field68` to the package's fields. Corrected definitions (rule 5): `Cover63'`, `Ledger63'` (the guard "
         "1 ≤ cap, as round 6's `lines_cover`). Its auditor's verdict was conditional on round 6's verdict for the "
         "226 round-6 `.olean` files his tree took over; round 6's verdict is yes. What its auditor did NOT "
         "cover, in the auditor's words: \"The tactic proofs line by line (kernel-checked instead). I did not "
         "regenerate the generated files […]. The full written proofs of C12.66–C12.68 (headers and SL citations "
         "only). `R7CheckAll`/`R7CheckAllH` and the current `build-all.sh` […]: read, not compiled. Round 6's "
         "closure (his audit).\" (The generated files were regenerated byte for byte in round INT11, see below; "
         "`R7CheckAll` is compiled by this package's build.)")
o.append("")
o.append("**Round 8, `c12_55s` (C12.55 re-proof §5.3: divisor-ranks §5.3 with heavy-seven §§1–5 and divisor-ranks §1 "
         "(1)): `F12S.R8.S.c12_55s_M3 : F12S.R8.S.Field55s` (`R8S/R8SM3.lean`), a closed theorem whose type is "
         "the field's. Audited as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** It is `c12_55s_of_ledger` "
         "(`R8S/R8SFinal.lean`) applied to the stage theorems closed in `R8S/R8SM3H.lean`, `R8S/R8SM3.lean` (the "
         "separate-square test, the extraction, the cross-run windows, XII8 Lemma 3's middle segment, the stages "
         "of heavy-seven §§2–4) and to a numeric ledger of 7 rows, the table of divisor-ranks §5.3 with each row's "
         "error bound (1), checked by the kernel (`R8S/R8SLedgerRows.lean`, `ledger55_holds`). 73 modules in the "
         "closure of `R8SM3` (19 of round 6, 54 of round 8). `R8S/R8SLink.lean` states the link of `Field55s` to "
         "the package's field. Corrected statements (rule 5, each discharged inside `R8SM3H`/`R8SM3`, none in the "
         "final type): `test_sep'` (`2 < f·M55`), `stage_cross'` (`1 ≤ u`, `1 ≤ v`), `test_extract'` "
         "(`E85 m − 7 ≤ hi − lo`), Lemma F with `a₀ < 1/2` in place of `a₀ ≤ 1/2`. What its auditor did NOT "
         "cover, in the auditor's words: \"The internals of the proofs (they are kernel-checked). Heavy-seven "
         "`PROOF.md` §§1–5, which I did not read. The faithfulness of W1/W2/T1/T2/S5–S8 to those sections is not "
         "audited: it bears on the description 'from its written proof', not on correctness. Round 6's and round "
         "7's own audits. […] Track N (`R8N*`) and round 9.\"")
o.append("")
o.append("**Rounds 14 and 15, `c12_41` (C12.41, bases 3·2^i + 1, i ≥ 23): `F12S.R14.c12_41_R15 : F12S.R14.Field41` "
         "(`R15/R15F9Field.lean`) is `c12_41_of_halves c12_41a_R14 c12_41b_R15`, from round 14's "
         "`F12S.R14.c12_41a_R14 : Half41a` (23 ≤ i ≤ 57; `R14/R14F1Field.lean`; written proof with 576 kernel decisions in "
         "51 run modules) and round 15's `F12S.R14.c12_41b_R15 : Half41b` (i ≥ 58; `R15/R15F9Half.lean`). Closed, no "
         "hypothesis; `Field41` term-equal to the field. Audited as stand-alone theorems (round 14: verified with "
         "reservation R1; round 15: verified with reservations R1, R2 for the half and R1–R3 for the whole field; "
         "the second kernel accepted the whole field's closure); integration audited (`AUDIT-INT13.md`, verified with reservations).** Round 14's stubs of "
         "round 15's files are not carried: `R15F9Half` and `R15F9Field` come from round 15's sources. Round 15 adds "
         "three helper modules to its frozen chain (`R15K5aScal`, `R15K5aLem`, `R15V3Lem`) and imports rounds 12 and "
         "14 and the contributed `R15Local.lean` (its first line, naming its contributor, copied unchanged). Round 14's "
         "R1, in its auditor's words: \"the proof bodies were read in full only for the modules named in (4) and for "
         "the eight legs diffed line by line against their round-13 models; the glue, `R14Fin`, `R14Check`, `R14Dump` are "
         "covered by regeneration, compile and Expr checks; rounds 8, 10, 11, 12 are taken from their audited from-empty "
         "trees and round 13 from its auditor's tree, not rebuilt.\" Round 15's: \"R1. Reading: the eight new or "
         "generalised modules were read whole, eleven adapted legs as whole diffs; the diffs of those eight against their "
         "round-12 models, and `R15N1bTab`, `R15Check`, `R15Dump`, were not read line by line […]. R2. Rounds 8 and 10 to "
         "13 […] were taken from their audited from-empty trees, round 14 from its auditor's tree […]; not rebuilt here. "
         "R3. For the whole field: its lower half is round 14's verdict […], not re-audited by me beyond the second "
         "kernel's pass over its closure.\" Not covered (round 14): \"Line-by-line reading of the glue, `R14Fin` and the "
         "check files […]; rebuilding rounds 8 to 13 […]; the ends count; the kernel runs' content beyond their "
         "acceptance by two kernels; round 15 entirely; the integration\"; (round 15): \"line-by-line reading of every "
         "adapted leg beyond its diff against the model […]; rebuilding rounds 8 to 14 […]; the content of the kernel "
         "runs beyond their acceptance by two kernels; the integration itself.\" Round 15's routes are recorded in "
         "`AUDIT-R15.md` (4) (e.g. the builder's route in `R15W2MThree`). Details: `NOTES-INT13.md`.")
o.append("")
o.append("**The integration of rounds 13 to 15 is audited: final verdict \"VERIFIED WITH RESERVATIONS\" "
         "(`AUDIT-INT13.md` §0 and §11).** In the auditor's words: \"The integration of rounds 13 to 15 — "
         "`conj12_of_remaining20`, conjecture 12's statement from 11 named hypotheses — was rebuilt from empty by an "
         "independent audit and verified with reservations, and a second kernel (nanoda) re-checked its closure of "
         "95,755 declarations with no errors and only the three standard axioms; it is a Lean check of the assembly from "
         "those hypotheses and must not be called a Lean proof of conjecture 12.\" The second kernel (§11): \"Checked "
         "95755 declarations with no errors\", exit 0, wall 25,398.7 s on one thread, peak 4,101 MiB, admitted axioms "
         "exactly `propext`, `Classical.choice`, `Quot.sound`. The six standing reservations (`AUDIT-INT13.md` §0): "
         "(1) deviation from the audited bytes, recorded and harmless: 18 files of round 14 differ from what its auditor "
         "checked by the namespace lines (below), nothing else differs at byte or term level; (2) the builder's rebuild "
         "recipe is wrong: `B11_BMEM=2000M` would very probably kill 57 light modules that used more than 2,000 MB in the "
         "rebuild from empty (largest `R6Check69N4T`, 2,557,672 KiB); the working setting is `B11_BMEM=3000M`, the "
         "default; (3) duplicate declarations accepted by Lean's import rule, with no consequence: 46 constant names in "
         "two to four modules, 45 of them generated equation lemmas and one the hand-written `F12S.R6.C69.lenN_eq` with "
         "Expr-identical types, carried once by the export; (4) carried from the round audits, not re-judged: round 13's "
         "R1 (`chkT_sound`, `chkU_sound` only definitionally the frozen types) and R2, round 14's R1, round 15's R1–R3, "
         "rounds 11 and 12's raised `set_option` limits and round 12's false frozen K1 `count2` (not used); (5) remarks on "
         "this file, corrected by the builder after the audit (the corrections were read by the coordinator, not by the auditor); (6) `autoImplicit`: the build uses bare `lean`, so the lakefile's `autoImplicit = "
         "false` is not applied; the auditor elaborated `Remaining19`, `Remaining20` with it off (exit 0), not the 415 "
         "round files. What the result rests on, per the audit: the round audits `AUDIT-R6.md` … `AUDIT-R15.md` for the "
         "mathematics of each discharged field; Mathlib, taken built; the conjectures' author's package at the pinned rev; "
         "the Lean 4.36.0 kernel with its GMP arithmetic; nanoda. Not covered, per the audit: the truth of the 11 "
         "hypotheses; the proof bodies of rounds 13 to 15 beyond kernel acceptance; the faithfulness of the round Lean "
         "to the written texts; the generators of rounds 13 to 15 (not run); `autoImplicit`-off elaboration of the round "
         "files; whether the 45 merged equation lemmas have equal values (immaterial for theorems).")
o.append("")
o.append("**A deviation from the audited sources (round INT13): 18 files of round 14 differ from the files its auditor "
         "checked.** Rounds 13 and 14 both declared the same 296 kernel-run theorem names at the root namespace "
         "(`r6_23_0` … `r6_23_147` and `r6_24_0` … `r6_24_147`, in `R13Run6_{23,24}_k` and `R14Run6_{23,24}_k`, with "
         "different statements: each calls its own round's checker), so no module could import both rounds. "
         "`int-tools/ns14.py` therefore wraps round 14's 16 run files `R14Run6_{23,24}_k` in `namespace R14Runs6` … `end "
         "R14Runs6` and adds the line `open R14Runs6` to `R14Glue_23` and `R14Glue_24`; nothing else changes (no "
         "statement, no proof text, no import). The script starts from the auditor's files (kept unchanged in "
         "`int-tools/ns14-pristine/`, refused unless their hashes are the audited ones) and can be re-run to compare. "
         "The other 96 files of round 14, and all files of rounds 13 and 15, are byte-identical to their auditors' lists.")
o.append("")
o.append("**Round 13, `c12_40` (C12.40, bases 9·2^i + 1, 21 ≤ i ≤ 57): `F12S.R13.c12_40_R13 : F12S.R13.Field40` "
         "(`R13/R13F1Field.lean`), closed, no hypothesis, `Field40` term-equal to the field; proved in Lean from its "
         "written proof (nine-bridge with XII5) and 169 kernel run modules (each importing only the checker `R13Chk`). "
         "Audited as a stand-alone theorem (verified with reservations R1, R2; the second kernel accepted the full "
         "closure); integration audited (`AUDIT-INT13.md`, verified with reservations).** Reservation R1, in its auditor's words, unrepaired by the director's "
         "decision: \"`chkT_sound` and `chkU_sound` are proved with a type that is definitionally, but not "
         "syntactically, the frozen one: core's `instPowNat` against Mathlib's `NPow.toPow` in `2 ^ i`. The proposition "
         "is the same, and every use is kernel-checked, now by two kernels.\" R2: the proof bodies read in full only "
         "for the sampled modules; rounds 8, 10, 11, 12 taken from their audited trees. Not covered, in the auditor's "
         "words: " + "\"line-by-line reading of the sampled modules; the ends count; rebuilding rounds 8 to 12, Mathlib and the author's package (trusted pinned builds).\"" + " Details: `NOTES-INT13.md`.")
o.append("")
o.append("**Round 12, `c12_39` (C12.39, `contrib/lumen/nine-dyadic/`): `F12S.R12.c12_39_R12 : F12S.R12.Field39` "
         "(`R12/R12F7Field.lean`), a closed theorem whose type is the field's (the round-12 auditor: `Field39`'s body "
         "alpha- and strictly Expr-equal to the field's type, no hypothesis, `[propext, Classical.choice, Quot.sound]`, "
         "rebuilt from empty, closure re-checked by a second kernel; verdict \"verified with reservations\"). Audited "
         "as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** Proved in Lean from its written proof (nine-dyadic, "
         "with XII5 Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed `Half.lean`, `Local.lean`, copied as "
         "`R12/R12Half.lean`, `R12/R12Local.lean`), 89 modules in `R12/`; it imports four round-11 modules as lemmas "
         "(`R11Y1Cert`, `R11M1Seg7`, `R11M1Quad`, `R11M2Cross`, with `R11Defs`) and the package's `LayerSin` (`R9/`), "
         "not the field `c12_34`. **One inner statement of its frozen design is false as frozen:** K1 `count2` fails "
         "at P = 1; the sources prove its negation (`k1_count2_false`) and the corrected `count2'` (one added "
         "hypothesis `0 ≤ Bq`), which is what the text needs and what `count_end` uses; nothing uses the false one. "
         "Its other reservations: 12 raised `set_option` lines (resource limits), routes other than the text's "
         "inside frozen statements (its point 5), sampled reading. What its auditor did NOT cover, in the auditor's "
         "words: \"line-by-line reading of the proof bodies […]; rebuilding rounds 8, 10, 11, Mathlib and the author's "
         "package; the builders' own comparison scripts […]; elaboration with `autoImplicit=false` (all statements are "
         "strictly Expr-equal to the sketch); whether the README wording after an integration would be correct (no "
         "integration was done).\" Details: `NOTES-INT12.md`.")
o.append("")
o.append("**Round 11, `c12_34` (C12.34, `contrib/lumen/eight-bridge/`): `F12S.R11.c12_34_R11 : F12S.R11.Field34` "
         "(`R11/R11F2Final.lean`), a closed theorem whose type is the field's (the round-11 auditor: `Field34`'s body "
         "alpha- and strictly Expr-equal to the field's type, no hypothesis, `[propext, Classical.choice, Quot.sound]`, "
         "rebuilt from empty, closure re-checked by a second kernel; verdict \"verified with reservations\"). Audited "
         "as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** Proved in Lean from its written proof (eight-bridge, "
         "with cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2 "
         "Lemma 5), 64 modules in `R11/` (35 proof modules, 29 check modules), resting on audited round-10 and "
         "round-8 modules. Its reservations: six raised `maxHeartbeats` and three file-scope `maxRecDepth` (resource "
         "limits), several legs take routes or constants other than the text's inside frozen statements (its R3), "
         "sampled reading. What its auditor did NOT cover, in the auditor's words: \"Line-by-line reading of the "
         "proof bodies […]. Rebuilding rounds 8 and 10 (taken from their audited trees with equal sources), Mathlib, "
         "Dan's package. The builders' own check scripts […]: not used; my comparisons replace them. Elaboration "
         "with `autoImplicit=false` (the 28 statements are strictly Expr-equal to the sketch […]).\" Details: "
         "`NOTES-INT12.md`.")
o.append("")
o.append("**Round 10, `c12_32` (C12.32, `contrib/lumen/four-bridge/`): `F12S.R10.c12_32_R10 : F12S.R10.Field32` "
         "(`R10/R10F3Final.lean`), a closed theorem whose type is the field's (the round-10 auditor: `Field32`'s body "
         "Expr-equal to the field's type, no hypothesis, `[propext, Classical.choice, Quot.sound]`, rebuilt from empty; "
         "verdict \"yes, with notes\"). Audited as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** Proved in Lean "
         "from its written proof (four-bridge on cofactor-four, with XII5 Lemmas 1–8, XII7 Lemma R, XII2 Lemma 5): "
         "`field32_of_ends` from `even_ends` and `odd_ends`; no numeric ledger. 36 modules in `R10/` "
         "(`R10/MANIFEST-R10.txt`, section A), resting on four lemmas of round 8's `R8SFinal` and on `R6Base`. "
         "`CheckAll` checks `R.c12_32 : Field32` and the assignment `c12_32 := c12_32_R10`. What its auditor did NOT "
         "cover, in the auditor's words: \"Line-by-line reading of the proof bodies. They are kernel-checked; the "
         "faithfulness to the text is sampled as in §3, not proved. A rebuild of the section-A′ modules. […] An "
         "elaboration of the R10 files with `autoImplicit=false`. […] The 16 per-leg check files other than "
         "`R10CheckM3`. My `AuditR10` replaces them. The numeric tightness of the O3 margin beyond the builder's "
         "figures. The kernel checked the inequality itself.\" His notes (`AUDIT-R10.md` §3: the cases x = 1 and "
         "m − 1, and the changed constants of E1, E4, O2, O3) are recorded there.")
o.append("")
o.append("**Round 9, `c12_62` (C12.62, `contrib/lumen/two-lifts/`): `F12S.R9.c12_62_M3 : F12S.R9.Field62` "
         "(`R9/R9M3.lean`), a closed theorem whose type is the field's (the round-9 auditor: exact type, no "
         "hypotheses, `[propext, Classical.choice, Quot.sound]`, rebuilt from empty). Audited as a stand-alone theorem; "
         "integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`).** It is `c12_62_of_ledger` applied to the ledger `ledger62` "
         "(`R9/R9E1Ledger.lean`), checked by the kernel: 354 phase cases (layer I's `Case62`, `l6_cover`), four "
         "direction rounds, eight progression tests; with the Lean legs `two_shift` (`R9D3Shift`), `short_line` "
         "(`R9B4Line`), `phase_main` (`R9C6Phase`), `small4_not_long` (`R9M3H2`). 467 modules in the closure used "
         "here (425 of round 9 in `R9/`, 8 track-N modules of round 8 in `R8N/`, 24 of round 6, 10 of round 8 S); "
         "`R9/R9CheckM3.lean` checks that the field has exactly the type `Field62`. Deviation recorded by its auditor "
         "(the L10 copies in `R9D3Master`): round 6's lemmas are restated with 16000000 replaced by 1000000000, "
         "`master_gen` without its unused hypothesis `Adm m`, `SideOK` as `l10_SideOK9`; proved in the file. "
         "What its auditor did NOT cover, in the auditor's words: \"The written texts (two-lifts PROOF.md §§1–5, "
         "C12.60 unit-arcs NOTES §§1–3, XII15 Lemma T): not read, here or in phase 1. The proof bodies of the "
         "analytic legs and of L11's 19 files: not read. Their correctness rests on the kernel check above. Whether "
         "each Lean statement is what the written text states: not established by me. The design's §2.3 tests are "
         "the builders' and the designer's. The `.olean` files taken from the round-8 audit tree: trusted as that "
         "audit's rebuild, with source hashes equal.\" A proposal of round 9 to narrow `c12_65o` to bases below 10⁹ "
         "(`R9Follow65o`, `Remaining15n`) exists and is left for a later round; it is not in this package "
         "(`R9CheckAll`, which imports it, is not built).")
o.append("")
o.append("**Axioms.** Some results of rounds 6 to 15 depend on fewer than the three standard axioms "
         "(`F12S.R6.rows69_survData` on `[propext]` only, `F12S.R9.l6_cover` and round 13's `F12S.R13.chkT_sound`, "
         "`F12S.R13.chkU_sound` on `[propext, Quot.sound]`; kernel facts of "
         "rounds 7 and 8 on `[propext]` or on none); "
         f"from round INT11 on, `build-all.sh` accepts for each `#print axioms` line {STD} (the exact three, a proper "
         "subset, or \"does not depend on any axioms\", counted apart) and nothing else.")
o.append("")
o.append("**Generated Lean files of rounds 6 to 9 (data and certificates; they enter only through kernel checks, so "
         "the generators carry no logical weight).** All are copied byte-identical from the audited sources, with "
         "their generators beside them in `R6/gen/`, `R7/gen/`, `R8S/gen/`, `R9/gen/`. Round 6 (`gen69.py`, `emit69.py`, "
         "`genN4.py` with block size 40000, `genlines.py`, `linescover.py`, `genleaves.py`, `splitproofs.py`, "
         "`rows69all.py`, input `choices.txt`): regenerated byte for byte by the round-6 auditor (174 files, then "
         "`R6M3` and `R6Rows69OK_*` from the repaired `emit69.py`) and again in round INT11 (174 of 174). Round 7 (`gen63.py`, `emit63.py`, `split9.py`, "
         "`genlines9.py`, input `choices63.txt`): regenerated byte for byte in round INT11 (`R7Data9`, `R7Tables9`, "
         "the 15 `R7Rows9_*` files, `R7Lines9_0`, `R7Lines9_1`, `R7Lines9`); `R7Tabs9A`, `R7Tabs9B` were written by "
         "an inline script (text in `r7-work/NOTES-F.md`) and are copied. Round 8 (`gen55.py`): regenerated byte "
         "for byte by the round-8 auditor and again in round INT11 (33 files). Round 9 (`gen62.py`, `genprog62.py`, "
         "`genRounds.py`, `stream62.py`, …): copied; the round-9 auditor reports the regenerated data identical. The closure tables of the old "
         "manifests (`manifest_R6M3.tsv`, `manifest_R7M3.tsv`) carried the replaced `R6M3` hash `add0b9bf…`; they are "
         "regenerated over the copies by `int-tools/manifest11.py` (`int-tools/manifest_R6M3.tsv`, "
         "`manifest_R7M3.tsv`, `manifest_R8SM3.tsv`; only that row differs).")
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
         "remained hypotheses (since round INT11, `c12_69` and `c12_63i` are supplied by the Lean of rounds 6 and 7, see above), with `c12_65b` itself now resting on `c12_65o`. The contributed Lean of pull requests "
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
         "`c12_68`, `c12_69`, `c12_63i` of the structure, which stayed hypotheses (since INT11 except `c12_69`, `c12_63i`), by the contributed "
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
o.append("This file is generated by `int-tools/gen_readme13.py` from the sources; do not edit it by hand.")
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
         "in `remaining11_of_remaining12` the field `c12_69` is the parameter `h69` of `conj12_of_remaining12`, and "
         "`conj12_of_remaining12_M3 R := conj12_of_remaining12 R F12S.R6.c12_69_M3`; in `remaining12_of_remaining13` "
         "the field `c12_63i` is `F12S.R7.c12_63i_M3 R.c12_67 R.c12_68`, and `conj12_of_remaining13` goes through "
         "`conj12_of_remaining12_M3`; in `remaining13_of_remaining14` the field `c12_55s` is `F12S.R8.S.c12_55s_M3`; "
         "in `remaining14_of_remaining15` the field `c12_62` is `F12S.R9.c12_62_M3`; `remaining12_of_remaining11`, "
         "in `remaining15_of_remaining16`, `remaining16_of_remaining17`, `remaining17_of_remaining18` the fields `c12_32`, "
         "`c12_34`, `c12_39` are `F12S.R10.c12_32_R10`, `F12S.R11.c12_34_R11`, `F12S.R12.c12_39_R12`; "
         "in `remaining18_of_remaining19`, `remaining19_of_remaining20` the fields `c12_40`, `c12_41` are "
         "`F12S.R13.c12_40_R13`, `F12S.R14.c12_41_R15`; "
         "`remaining13_of_remaining12` … `remaining20_of_remaining19` are bare projections; "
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
o.append(f"## The {len(dis)} proved statements (discharged fields, the two round-5 results, the derivations of rounds INT9 and INT10, the theorems of rounds 6 to 15)")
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
o.append(f"**{len(written)} written hypotheses** (Round 5 §2.4; rank 1 there was `c12_55f`, now "
         "not used (blueprint B0, see above); rank 2, `c12_45`, was narrowed to `c12_45r` by blueprint B1 (`smooth_big`) "
         "and is now derived; ranks 3 (`c12_62`), 4 (`c12_69`), 8 (`c12_63i`), 9 (`c12_55s`), 10 (`c12_39`), 11 "
         "(`c12_32`) and 12 (`c12_34`) are proved or derived in Lean by rounds 9, 6, 7, 8, 12, 10 and 11; none of these "
         "is listed):")
o.append("")
o.append("| rank | field | route | legs |")
o.append("|---:|---|---|---|")
for r, f, route, legs in written:
    shown = next(x for x in F[LAST] if base(x) == f)
    o.append(f"| {r} | `{shown}` | {route} | {legs} |")
o.append("")
o.append(rk_after)
o.append("")
o.append(f"**The {len(others)} others** (`c12_37`, `c12_58` (INT9) and `c12_38`, "
         "`c12_46r` (INT10), all in this group, are now derived; `c12_40` and `c12_41` (INT13) are proved; `c12_65b` is narrowed to `c12_65o`; "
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
stale = [(f, s) for f, s in (("F12S/Remaining13.lean", "Built, not audited."), ("F12S/Remaining14.lean", "Built, not audited."),
                              ("F12S/Remaining14.lean", "(DRAFT, builder F, leg F-INT8)"))
         if s in (pkg / f).read_text()]
if stale:
    o.append("## Stage files: wording copied as audited" if not slip else "### Stage files: wording copied as audited")
    o.append("")
    o.append("The stage files are the builders' audited drafts, copied byte-identical (and regenerated byte for byte "
             "by `int-tools/gen_remaining12.py`), so their module doc comments keep the builders' wording: "
             + "; ".join(f"`{f}` says \"{s}\"" for f, s in stale) + ". They describe the state when the drafts were "
             "written; the labels in this file (\"audited as a stand-alone theorem; integrated and audited (`AUDIT-INT11.md`, `AUDIT-INT12.md`)\") "
             "supersede them.")
    o.append("")
o.append("## Copied sources")
o.append("")
o.append("Every file below is a byte-identical copy, except 18 files of round 14 (namespace lines added by `int-tools/ns14.py`, "
         "see the end of this section); no other is edited. Contributed files (from the working copy of "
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
cnt = {d: len(list((pkg / d).glob("*.lean"))) for d in ("R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12", "R13", "R14", "R15")}
o.append("Rounds 6 to 15 (rounds INT11 to INT13), byte-identical copies of the audited sources except 18 files of round 14 "
         "(`R14Run6_{23,24}_k`, `R14Glue_23`, `R14Glue_24`: the namespace lines of `int-tools/ns14.py`, pristine copies in "
         "`int-tools/ns14-pristine/`) (origins relative to `F12S/` "
         "in the comment above each hash), compiled flat as top-level modules: "
         f"`R6/` ({cnt['R6']} files: the 222 modules of `R6/MANIFEST-R6.txt`, `R6Link`, `R6CheckM3`), "
         f"`R7/` ({cnt['R7']}: the 45 modules of `R7/MANIFEST-R7.txt`, `R7CheckAll`), "
         f"`R8S/` ({cnt['R8S']}: the round-8 files of the closure of `R8SM3`, `R8SCheckM3`, `R8SLink`, "
         "`R8SCheckAll`; its round-6 files are those of `R6/`), "
         f"`R9/` ({cnt['R9']}: the round-9 modules of the closure of `R9M3`, `R9CheckM3`, `R9CheckFrozen`, `R9CheckAllA`, "
         f"`R9CheckL11`; list of record `F12S/audit14-work/AUDITED-SHA256.txt`), `R8N/` ({cnt['R8N']}: the track-N modules "
         "of round 8 that round 9 imports, nothing else of track N), "
         f"`R10/` ({cnt['R10']}: section A of `R10/MANIFEST-R10.txt`; the check files of its section B are not copied), "
         f"`R11/` ({cnt['R11']}: the 64 files of `r11-work/src`, sha256 = its auditor's list "
         "`F12S/audit16-work/p2/ivory-src.sha256`), "
         f"`R12/` ({cnt['R12']}: the 89 files of `r12-work/src`, sha256 = `F12S/audit17-work/p2/ivory-src.sha256`; its "
         "two contributed copies `R12Half`, `R12Local` carry the contributor's own first line, copied unchanged), "
         f"`R13/` ({cnt['R13']} Lean files: the 92 of `r13-work/src`, the 169 run modules and `R13Chk` from "
         "`audit19-work/p2/gen/`, `R13Defs` from the sketch; three text files in `R13/gen-text/`), "
         f"`R14/` ({cnt['R14']}: the 114 of `r14-work/src` less two text files in `R14/gen-text/`), "
         f"`R15/` ({cnt['R15']}: the 36 of `r15-work/src`, sha256 = `audit21-work/p2/integration-src.sha256`; `R15Local` "
         "carries the contributor's own first line, copied unchanged); hashes in each directory's `SHA256SUMS`, generators "
         "and their inputs in its `gen/`. The stage files `F12S/Remaining12.lean`, `Remaining12M3.lean`, "
         "`Remaining13.lean`, `Remaining14.lean`, `Remaining15.lean`, `Remaining16.lean`, `Remaining17.lean`, "
         "`Remaining18.lean` are written by `int-tools/gen_remaining12.py`, `Remaining19.lean` and `Remaining20.lean` by "
         "`int-tools/gen_remaining13.py`; the first five differ from the builders' audited drafts in comments only, "
         "rounds 10 to 15 have no draft (drafts' hashes in `int-tools/stages11.sha256`). "
         "`R9/R9M3.lean` keeps a stale comment (\"confirm the final module…\") in its import line; copied as audited.")
o.append("")
o.append("## How to rebuild")
o.append("")
o.append("On a machine with the resolved packages (Mathlib and Dan's package already built, paths in `leanpath.txt`): "
         "`./build-all.sh` (directory chosen with `INTDIR=`). It checks every source against the hash lists, deletes "
         "`build/`, and compiles every `.lean` file of the package with `lean -o` in dependency order (a module starts "
         "only when all its imports have compiled), in two lanes run by `int-tools/build11.py`: modules that import "
         "Mathlib (and the heavy Mathlib-free ones) one at a time under a shared lock, in batches of at most eight per "
         "acquisition; the light Mathlib-free modules (of rounds 6 to 9, and the 220 run modules of rounds 13 and 14 with "
         "their checkers `R13Chk`, `R14Chk`) outside the lock, each in a scope with a memory limit (`B11_BMEM`, default "
         "3000M); with `B11_LANESB=2` a second worker takes light modules beside the first, so that at most three "
         "compiles run at once. It stops "
         "at the first non-zero exit or the first `declaration uses 'sorry'`, and checks that every axiom line of "
         "`CheckAll` and of the rounds' check files names " + STD + " or no axiom, with the expected number of lines. "
         "The order is checked against the imports by `int-tools/toposort.py . --check build-all.sh`. The log of the "
         "last full run is `build-all.log`.")
o.append("")
mods = re.search(r'^MODS="([^"]*)"', (pkg / "build-all.sh").read_text(), re.M).group(1).split()
RDIR = {f.stem: d for d in ("R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12") for f in (pkg / d).glob("*.lean")}
srcs = {f"Lumen/{m}.lean" if m in LUMEN else (f"Generated/{m}.lean" if m in GENERATED else
        (f"{RDIR[m]}/{m}.lean" if m in RDIR else
        ("probe-tools/AxiomsY.lean" if m == "AxiomsY" else m.replace(".", "/") + ".lean"))) for m in mods}
present = [str(f.relative_to(pkg)) for f in sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean"))
           + sorted(pkg.glob("*.lean")) + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean"))
           + sorted(pkg.glob("F12/**/*.lean")) + sorted(pkg.glob("Generated/*.lean")) + sorted(pkg.glob("R6/*.lean"))
           + sorted(pkg.glob("R7/*.lean")) + sorted(pkg.glob("R8S/*.lean")) + sorted(pkg.glob("R8N/*.lean"))
           + sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean"))
           + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean"))]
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
def _later(n):  # folders of later rounds (round 13 and later, audits after INT12) are not described here
    m = re.fullmatch(r"(r|design|audit)(\d+)-work", n)
    return bool(m) and int(m.group(2)) >= (19 if m.group(1) == "audit" else 13)
outdirs = sorted(d.name for d in pkg.parent.iterdir() if d.is_dir() and d != pkg and not _later(d.name))
helpers = sorted(d.name for d in pkg.iterdir() if d.is_dir() and d.name.endswith("tools"))
o.append("Outside the build, and not part of the package's theorem: the helper directories "
         + ", ".join(f"`{h}/`" for h in helpers) + " (scripts and data; `probe-tools/AxiomsY.lean` is built) and, next to "
         "the package in `F12S/`, the sketches, the prover work directories and the auditors' evidence: "
         + ", ".join(f"`{d}/`" for d in outdirs) + ".")
o.append("")
OUT.write_text("\n".join(o))
print({s: len(F[s]) for s in F}, {"written": len(written), "others": len(others)}, [a[0] for a in ainfo], unaudited)
