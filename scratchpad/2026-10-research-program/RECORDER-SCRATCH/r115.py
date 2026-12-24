import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
F19 = f"""## F12S.19 Conjecture 12 in Lean, integration INT12: rounds 11 and 12 integrated; `conj12_of_remaining18`, 13 hypotheses; audited (independent rebuild from empty, own statement comparison at the level of kernel terms, second kernel on the WHOLE integrated tree): VERIFIED WITH RESERVATIONS. A Lean check of the ASSEMBLY of the written proof of conjecture 12 from 13 named hypotheses; NOT a Lean proof of conjecture 12. ({DAY}; builder 11:17–11:43 UTC; audit run of record 12:05–14:48 UTC, second kernel 14:48–17:18 UTC, report closed 17:27 UTC; eventeo; `F12S/conj12s/AUDIT-INT12.md`, `F12S/conj12s/NOTES-INT12.md`; the auditor's evidence folder is not published)

- **What it is.** The final theorem `F12S.conj12_of_remaining18 : F12S.Remaining18 → Niceness.conj12` (closed, one binder; axioms exactly
  [propext, Classical.choice, Quot.sound]). `Remaining18` has exactly 13 fields, each Expr-identical to the `Remaining11` field of its name:
  `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o`, `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`. The two new
  discharges: `c12_34 := F12S.R11.c12_34_R11`, `c12_39 := F12S.R12.c12_39_R12` (`Field34`, `Field39` term-equal to the fields they fill);
  every other argument of the stage maps is a bare projection. In Lean, audited and integrated: six hypotheses proved (`c12_69`,
  `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`) and one DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses).
- **The builds.** The builder's incremental build: the 153 round modules, the two stage files and `CheckAll`, 11:17:20 to 11:43:02 UTC.
  The audit's run of record: 1,097 modules from empty in its own folder, 12:05:03 to 14:45:48 UTC, each exit 0, no error and no sorry,
  none of the builder's compiled files used; the heaviest compile `MixedLedger` (9.44 GiB peak); the axiom checks 18 of 18 OK (`CheckAll`:
  167 lines, 161 exactly the three, 3 a proper subset, 3 none, all as in INT11 or the exact three). The auditor's own check file: 48
  checks true and the four negative controls false. The 153 round modules byte-identical to the round audits' lists and to the rounds'
  sources; against the INT11-audited snapshot: 1,123 files identical, 12 changed (each judged), 184 new, 0 gone.
- **The second kernel, verbatim: "Checked 74264 declarations with no errors"** (nanoda, one thread, 14:48:02 to 17:18:08 UTC, exit 0,
  on the export of the run of record, sha256 39202dbd706bd87f14dd1754b5a5951f6341b393ec3c4d4455aed80967d61af8); it printed the final
  theorem and admitted exactly the three axioms. **This closes INT11's reservation 5**: INT11's final theorem `conj12_of_remaining16` lies
  inside the closure checked, and every INT11 file is byte-identical in this tree. What stays trusted is nanoda itself.
- **The reservations that remain** (the audit's 2 to 6): (2) 24 raised-limit `set_option` lines of rounds 11 and 12 (`maxHeartbeats` up
  to 10,000,000, `maxRecDepth` up to 100,000), resource limits only; (3) round 12's false frozen inner statement K1 `count2` (false at
  P = 1; its negation and the corrected `count2'` are proved, `count_end` uses `count2'`; the final theorem does not use the false
  statement); (4) the rounds' route deviations and the sampled reading of bodies (rounds 11 and 12); (5) INT11's reservation 3, unchanged:
  the round-9 draft hash is not recorded; (6) the round files are elaborated with bare `lean`, not with `autoImplicit` off (the two new
  stage files were). INT11's wording reservations 1, 2, 4 are repaired in this tree.
- **What it rests on** (trusted, not audited here): the round audits for the mathematics behind each discharged field; Mathlib; the
  conjectures' author's package at the pinned revision; the Lean 4.36.0 kernel. **Not covered:** the truth of the 13 hypotheses; the proof
  bodies of rounds 11 and 12 beyond kernel acceptance; the faithfulness of the round Lean to the written texts; the `autoImplicit`-off
  elaboration of the 153 round files; the generators of rounds 11 and 12 (not run by the auditor); nanoda's own correctness.
- The builder's slip (a first start reached INT11's folder on the build machine; only a log there changed, its hash equal to the
  package copy): confirmed harmless by the auditor.
- **The published package** is now this audited tree (a snapshot of 1,319 files; every manifest row matches). Its README status paragraph
  was brought to the audited state by the recorder (status text and the generator's "integration not yet audited" labels; no `.lean`
  file, manifest or report touched). Still not a Lean proof of conjecture 12.

"""
t = get(E); a = t.index("## Z12.5 ")
files[E] = t[:a] + F19 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "F12S.19 added above Z12.5", "times": 1})
SUP = " [Superseded 2026-12-24: integrated and audited, see F12S.19.]"
rep(E, "  rounds would leave 13, and that is not done.", "  rounds would leave 13, and that is not done." + SUP)
rep(E, "  still has 15 hypotheses; neither round 11 nor round 12 is integrated.]", "  still has 15 hypotheses; neither round 11 nor round 12 is integrated.]" + SUP)
rep(E, "  the standard three. What stays open: an independent re-check by a second kernel.",
       "  the standard three. What stays open: an independent re-check by a second kernel. [Superseded 2026-12-24: a second kernel accepted the\n  closure of INT12's final theorem, which contains INT11's; see F12S.19.]")
rep(E, "  The three wording reservations (1), (2), (4) are open: a change of a file of the audited tree would break the byte identity the\n  audit rests on; they go to the next integration.",
       "  The three wording reservations (1), (2), (4) are open: a change of a file of the audited tree would break the byte identity the\n  audit rests on; they go to the next integration. [Superseded 2026-12-24: repaired in INT12, see F12S.19.]")

RM = "PUBLIC/README.md"
rep(RM, "(`F12S/conj12s/`, integrated and audited in round INT11, F12S.16; earlier rounds F12S.2–F12S.15): `conj12_of_remaining16 : Remaining16 → Niceness.conj12` derives Dan's statement, imported unchanged, from 15 recorded results taken as hypotheses (`c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_34`, `c12_13`, `c12_64`, `c12_65o` (narrowed: the ordinary part of C12.65 (b)), `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`, `c12_39`); this is not a Lean proof of conjecture 12. Four of the earlier hypotheses are proved in the package (`c12_69`, `c12_55s`, `c12_62`, `c12_32`) and one is DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses); the audit's first kernel rebuilt the whole tree from empty, and a second kernel has not yet re-checked it (the replay stopped at resource limits). Separately, `c12_34` and `c12_39` are proved in Lean as stand-alone theorems from their written proofs and audited, each with a second kernel (F12S.17, F12S.18; round 12 with one inner design statement corrected, the written text not affected); they are not integrated, so the package still lists them as hypotheses.",
        "(`F12S/conj12s/`, integrated and audited in round INT12, F12S.19; earlier rounds F12S.2–F12S.18): `conj12_of_remaining18 : Remaining18 → Niceness.conj12` derives Dan's statement, imported unchanged, from 13 recorded results taken as hypotheses (`c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o` (narrowed: the ordinary part of C12.65 (b)), `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`); this is not a Lean proof of conjecture 12. Six of the earlier hypotheses are proved in the package (`c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`; round 12 with one inner design statement corrected, the written text not affected) and one is DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses); the audit rebuilt the whole tree from empty, and a second kernel accepted the closure of the final theorem (\"Checked 74264 declarations with no errors\").")
rep(RM, "Lean (`F12S/conj12s/`, integrated and audited, F12S.16): `conj12_of_remaining16 : Remaining16 → Niceness.conj12` derives Dan's statement, imported unchanged, from 15 recorded results taken as hypotheses; this is not a Lean proof of conjecture 12; four of the earlier hypotheses are proved in the package and one (`c12_63i`) is derived from two that remain; `c12_34` and `c12_39` are proved in Lean as stand-alone theorems and audited, not integrated (F12S.17, F12S.18);",
        "Lean (`F12S/conj12s/`, integrated and audited, with a second kernel on the whole tree, F12S.19): `conj12_of_remaining18 : Remaining18 → Niceness.conj12` derives Dan's statement, imported unchanged, from 13 recorded results taken as hypotheses; this is not a Lean proof of conjecture 12; six of the earlier hypotheses are proved in the package and one (`c12_63i`) is derived from two that remain;")
rep(RM, "a Lean proof of the whole (the 15 hypotheses of the package)", "a Lean proof of the whole (the 13 hypotheses of the package)")
rep(RM, "it derives conjecture 12 from 15 named hypotheses and is not a Lean proof of conjecture 12)", "it derives conjecture 12 from 13 named hypotheses and is not a Lean proof of conjecture 12)")

O = "PUBLIC/OPEN.md"
rep(O, "the assembly from 15 named hypotheses (integrated and audited, F12S.16),", "the assembly from 13 named hypotheses (integrated and audited, F12S.19),")
rep(O, "(`conj12_of_remaining16`: Dan's statement\n  from 15 named hypotheses; integrated and audited, F12S.16, the second kernel's replay not completed; not a Lean proof of\n  conjecture 12). `c12_34` and `c12_39` are proved as stand-alone theorems and audited (F12S.17, F12S.18), not integrated. What remains is to\n  discharge the 15 hypotheses,",
       "(`conj12_of_remaining18`: Dan's statement\n  from 13 named hypotheses; integrated and audited, F12S.19, a second kernel on the whole tree; not a Lean proof of\n  conjecture 12). What remains is to\n  discharge the 13 hypotheses,")
rep(O, "- **(x) The 15 remaining hypotheses of `F12S/conj12s/` (`Remaining16`).** Of the 20 of `Remaining11`, `c12_69`, `c12_55s`, `c12_62`,\n  `c12_32` are proved in the package and `c12_63i` derived (F12S.16); `c12_34` and `c12_39` are proved stand-alone, not integrated (F12S.17, F12S.18).",
       "- **(x) The 13 remaining hypotheses of `F12S/conj12s/` (`Remaining18`):** `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`,\n  `c12_65o`, `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`. Of the 20 of `Remaining11`, `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`,\n  `c12_39` are proved in the package and `c12_63i` derived (F12S.16, F12S.19).")
rep(O, "- **(x3) The 10 written hypotheses** need (x1) and (x2)", "- **(x3) The written hypotheses** (10 in `Remaining11`; three of them remain hypotheses: `c12_64`, `c12_67`, `c12_68`) need (x1) and (x2)")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

RS = "PUBLIC/RESULTS.md"
rep(RS, "(iii) Lean: `F12S.conj12_of_remaining16 : Remaining16 → Niceness.conj12`\n  derives his statement from 15 named hypotheses, recorded results that Lean does not prove (three are the\n  computations of (i)); integrated and audited, the second kernel's replay of it not completed; two of the 15\n  (`c12_34`, `c12_39`) are proved in Lean as stand-alone theorems and audited, not integrated.",
        "(iii) Lean: `F12S.conj12_of_remaining18 : Remaining18 → Niceness.conj12`\n  derives his statement from 13 named hypotheses, recorded results that Lean does not prove (three are the\n  computations of (i)); integrated and audited, re-checked as a whole by a second kernel.")
rep(RS, "- **Start.** [`Remaining16.lean`](F12S/conj12s/F12S/Remaining16.lean), structure `Remaining16` (lines 22 to 70):\n  the 15 hypotheses,",
        "- **Start.** [`Remaining18.lean`](F12S/conj12s/F12S/Remaining18.lean), structure `Remaining18` (lines 22 to 66):\n  the 13 hypotheses,")

PP = "PUBLIC/publish.py"
rep(PP, '_PIN = SRC / "RECORDER-SCRATCH/conj12s-int11"', '_PIN = SRC / "RECORDER-SCRATCH/conj12s-int12"', log=False)
rep(PP, '# Round 110 (2026-12-24): the published package F12S/conj12s/ is the tree audited in INT11 (F12S.16), snapshotted by the',
        '# Round 115 (2026-12-24): the pin moved to the tree audited in INT12 (F12S.19), snapshotted by the recorder at 17:29 UTC to\n'
        '# RECORDER-SCRATCH/conj12s-int12/ (1,319 files; every row of int-tools/MANIFEST-INT12.tsv matches). The INT11 snapshot stays on disk.\n'
        '# Round 110 (2026-12-24): the published package F12S/conj12s/ was the tree audited in INT11 (F12S.16), snapshotted by the', log=False)
rep(PP, '"Z12.5", "TL.4",', '"Z12.5", "TL.4", "F12S.19",', log=False)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: F12S.19 (INT12: rounds 11, 12 integrated; conj12_of_remaining18, 13 hypotheses; audited, verified with "
            "reservations; second kernel \"Checked 74264 declarations with no errors\" on the whole tree, closing INT11's reservation 5; not a Lean "
            "proof of conjecture 12). Pin moved to the INT12 snapshot. README, OPEN.md, RESULTS.md updated.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 115):** round 114 published (`91c8e908`) and synced. F12S.19 recorded: rounds 11 and 12 "
    "integrated (13 hypotheses), audited, and the whole tree re-checked by a second kernel; still not a Lean proof of conjecture 12. The "
    "published package moves to a snapshot of this audited tree (its README status brought to the audited state first).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 115 done).** F12S.19 recorded; package README regenerated with the audited status; snapshot\n"
    "  `RECORDER-SCRATCH/conj12s-int12/` (1,319 files, 1,097 manifest rows match); `_PIN` moved; README, OPEN.md, RESULTS.md; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-24m.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r115_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
