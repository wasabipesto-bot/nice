import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-25"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
ENTRY = (
"## F12S.21 Conjecture 12 in Lean, round 14: one HALF of the hypothesis `c12_41` (no nice two-run number in base 3·2^i + 1 for 23 ≤ i ≤ 57) proved in Lean from its written proof as a stand-alone theorem, audited (independent rebuild from empty, own statement comparison at the level of kernel terms, second kernel on the whole closure): VERIFIED WITH RESERVATIONS; the field `c12_41` is NOT proved; NOT in the integrated tree. This is not a Lean proof of conjecture 12. (2026-12-24/25; design audit phase 1 to 23:09 UTC; three builders 23:11–23:40 UTC; audit phase 2 23:40–00:52 UTC; eventeo; `F12S/r14-work/AUDIT-R14.md` (\"Phase 2\"); the sources, notes, design and the auditor's evidence folder are not published)\n"
"\n"
"- **The theorem:** `F12S.R14.c12_41a_R14 : Half41a`: no nice two-run number in base 3·2^i + 1 for 23 ≤ i ≤ 57; axioms exactly\n"
"  [propext, Classical.choice, Quot.sound], no `sorryAx`. **It is one half of the hypothesis `c12_41` (i ≥ 23); the field is NOT\n"
"  proved by this round** (the half i ≥ 58 is a later round). `Field41` is term-equal to the field `c12_41` of `Remaining11` and of\n"
"  `Remaining18` in the integrated tree; `c12_41_R15 : Field41` typechecks from the two halves, and its only placeholder is the\n"
"  other half's stub (`sorryAx`).\n"
"- **How it was made:** a design with every statement frozen in a stub module; an independent audit of the design before the build\n"
"  (\"the design may be built as frozen\"; no frozen statement false); three builders; the round is the argument of round 13\n"
"  (F12S.20) with other constants. Built as frozen: no statement changed, no limit raised (the one `set_option` is the frozen\n"
"  linter line of the check file), one added import (`import R14Defs` in `R14S0Eq`, as the design audit's note N1 asked).\n"
"- **The rebuild:** a new tree from empty in the auditor's own folder; 114 sources, sha256 equal on both machines; the checker\n"
"  `R14Chk` compiled once and used throughout. The 51 kernel-run modules, 23:41:28–23:55:19 UTC: every one exit 0, none killed;\n"
"  2,461 CPU-seconds in all, the longest `R14Run6_23_0` 119.7 s, the highest peak 948 MB. Phase A (`R14Defs` and the 19 legs) and\n"
"  phase B (35 glue modules and the final, check and dump files): all exit 0, peaks to 6,651 MB. The 90 generated files regenerated\n"
"  byte for byte. Coverage counted from the sources: 576 kernel theorems in 51 modules, every exponent 23 to 57 covered exactly, no\n"
"  gap and no overlap. All 23 frozen statements alpha-equal and strictly equal to their stubs' types (23 of 23); in every `2 ^ i`\n"
"  the power instance is the library's, so round 13's reservation R1 does not recur. Greps: no forbidden construct.\n"
"- **The second kernel accepted:** nanoda on the whole closure of `c12_41a_R14` (export 361,376,101 bytes), 3 threads, exactly the\n"
"  three standard axioms permitted: exit 0 at 00:19:01 UTC after 617.9 s of wall time, peak 1,446 MiB; its final line, verbatim:\n"
"  \"Checked 53395 declarations with no errors\". The closure contains the 576 kernel-run theorems, so the runs were replayed by\n"
"  the second kernel. \"No defect was found: no false or weakened statement, no gap in the certificates' coverage, no failed run, no\n"
"  rejection by the second kernel.\"\n"
"- **The reservation.** **R1:** as in rounds 10 to 13, the proof bodies were read in full only for the modules the report names and\n"
"  for the eight legs compared line by line with their round-13 models; the glue, the final, check and dump files are covered by\n"
"  regeneration, compile and kernel-term checks; rounds 8, 10, 11 and 12 are taken from their audited from-empty trees and round 13\n"
"  from its auditor's tree, not rebuilt.\n"
"- **Not covered** (the auditor's list): line-by-line reading of the glue, `R14Fin` and the check files; rebuilding rounds 8 to 13,\n"
"  Mathlib and the conjectures' author's package; the ends count; the kernel runs' content beyond their acceptance by two\n"
"  kernels; round 15 entirely; the integration of round 14 into the package tree.\n"
"- **State: NOT integrated; the count stays 13.** The package's integrated and audited tree is still INT12 (F12S.19):\n"
"  `conj12_of_remaining18`, 13 hypotheses, `c12_40` and `c12_41` among them; the published package stays pinned at the INT12\n"
"  snapshot. A half of a hypothesis removes no hypothesis. The director's decision: rounds 13 and 14 are integrated together with\n"
"  the round for the other half of `c12_41`, in one integration with one integration audit, once that round is audited; if it\n"
"  fails, rounds 13 and 14 are integrated with `c12_41` narrowed to its open half. The package is a Lean check of the assembly of\n"
"  the written proof from hypotheses, not a Lean proof of conjecture 12.\n"
"- **Next:** the round for the other half (i ≥ 58) is designed, its design is audited, and it is being built; nothing of it is\n"
"  claimed.\n"
"\n")
t = get(E); i = t.index("## F12S.20 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry F12S.21 inserted above F12S.20", "times": 1})
rep(E, "round 13 is\n  integrated together with the next round, in one integration with one integration audit; after it 12 hypotheses would remain.\n",
       "round 13 is\n  integrated together with round 14 and the round for i ≥ 58 of `c12_41`, in one integration with one integration audit (see\n  F12S.21).\n")
rep(E, "- **Next:** a design for the first half of `c12_41` (bases 3·2^i + 1, 23 ≤ i ≤ 57) exists and is not yet audited; nothing of it\n  is claimed.\n",
       "- **Next:** see F12S.21.\n")

RM = "PUBLIC/README.md"
rep(RM, "the hypothesis `c12_40` is proved in Lean as a stand-alone audited theorem (F12S.20), not yet integrated;",
        "the hypothesis `c12_40` (F12S.20) and the half 23 ≤ i ≤ 57 of the hypothesis `c12_41` (F12S.21) are proved in Lean as stand-alone audited theorems, not yet integrated;")
rep(RM, "In addition, `c12_40` (no nice two-run number in base 9·2^i + 1 for 21 ≤ i ≤ 57) is proved in Lean as a stand-alone theorem, audited with a second kernel (F12S.20, verified with two reservations); it is not yet integrated, so the package still has 13 hypotheses.",
        "In addition, two stand-alone theorems are proved in Lean and audited with a second kernel, not yet integrated: `c12_40` (no nice two-run number in base 9·2^i + 1 for 21 ≤ i ≤ 57; F12S.20, verified with two reservations) and one half of `c12_41` (base 3·2^i + 1 for 23 ≤ i ≤ 57; F12S.21, verified with one reservation; the other half, i ≥ 58, is not proved); the package still has 13 hypotheses.")
rep(RM, "C12.40; C12.40 has since been proved in Lean as a stand-alone theorem, F12S.20)",
        "C12.40; C12.40 and the half 23 ≤ i ≤ 57 of C12.41 have since been proved in Lean as stand-alone theorems, F12S.20 and F12S.21)", n=2)
rep(RM, "`c12_40` among them is proved separately, not yet integrated)",
        "`c12_40` and half of `c12_41` among them are proved separately, not yet integrated)")

PP = "PUBLIC/publish.py"
rep(PP, '("F12S/r13-work/AUDIT-R13.md", "F12S/r13-work/AUDIT-R13.md"),',
        '("F12S/r13-work/AUDIT-R13.md", "F12S/r13-work/AUDIT-R13.md"), ("F12S/r14-work/AUDIT-R14.md", "F12S/r14-work/AUDIT-R14.md"),', log=False)
rep(PP, '"F12S.20", "F12S.1",', '"F12S.21", "F12S.20", "F12S.1",', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "COPY entry AUDIT-R14.md by name; ID F12S.21", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: F12S.21 recorded (round 14 of the Lean package: the half 23 ≤ i ≤ 57 of `c12_41` audited as a stand-alone theorem, VERIFIED WITH RESERVATIONS R1; a half-field, the field NOT proved; NOT integrated; still 13 hypotheses; not a Lean proof of conjecture 12).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:")
files[J] = t[:i] + (f"## {DAY}: recorder round 122; round 14 of the Lean package\n\n"
    f"- **Recorder, {DAY} {ST} UTC (round 122):** F12S.21 recorded: round 14 of the Lean package, `F12S.R14.c12_41a_R14 : Half41a` (bases 3·2^i + 1, "
    "23 ≤ i ≤ 57; one half of `c12_41`, the field not proved), audited, VERIFIED WITH RESERVATIONS (R1), second kernel \"Checked 53395 declarations "
    "with no errors\"; NOT integrated (13 hypotheses; pin unchanged; not a Lean proof of conjecture 12); F12S.20's integration and next lines brought "
    "to the current state; the audit report lifted by name; README section of conjecture 12; not pushed.\n\n") + t[i:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 122 done).** F12S.21 recorded (round 14, a half of `c12_41`, stand-alone, audited, not\n"
    "  integrated); F12S.20's two lines updated; `AUDIT-R14.md` on a COPY entry by name; README section of conjecture 12; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-25a.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r122_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
