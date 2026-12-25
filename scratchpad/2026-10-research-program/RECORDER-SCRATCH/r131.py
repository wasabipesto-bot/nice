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
def rep_in(p, head, old, new):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5); seg = t[i:j]
    assert seg.count(old) == 1, (head, old[:80], seg.count(old))
    LOG.append({"file": p, "line": t[:i + seg.index(old)].count("\n") + 1, "old": old, "new": new, "times": 1})
    files[p] = t[:i] + seg.replace(old, new) + t[j:]

E = "EXPERIMENTS.md"
ENTRY = (
"## F12S.23 Conjecture 12 in Lean, integration INT13: rounds 13, 14 and 15 integrated; `conj12_of_remaining20`, 11 hypotheses; audited (independent rebuild from empty, own statement comparison at the level of kernel terms, second kernel on the WHOLE integrated tree): VERIFIED WITH RESERVATIONS. A Lean check of the ASSEMBLY from the hypotheses; NOT a Lean proof of conjecture 12. (2026-12-25; builder 01:42–05:35 UTC; audit run of record 05:53:40–10:06:52 UTC, second kernel 10:06:52–17:10:10 UTC, final verdict 17:26 UTC; eventeo; `F12S/conj12s/AUDIT-INT13.md` (§0 and §11), `F12S/conj12s/NOTES-INT13.md`; the auditor's evidence folder is not published)\n"
"\n"
"- **Limits first.** Not a Lean proof of conjecture 12: the 11 hypotheses are assumed, not proved, in Lean. The result rests on the\n"
"  round audits (`AUDIT-R6.md` … `AUDIT-R15.md`) for the mathematics of each discharged field, on Mathlib and the conjectures' author's\n"
"  package at the pinned revision (trusted, not audited here), on the Lean 4.36.0 kernel with its GMP arithmetic, and on nanoda.\n"
"  **Not covered** (the report's list): the truth of the 11 hypotheses; the proof bodies of rounds 13 to 15 beyond kernel acceptance;\n"
"  the faithfulness of the round Lean to the written texts; the generators of rounds 13 to 15 (not run); `autoImplicit`-off\n"
"  elaboration of the round files; whether the 45 merged equation lemmas have equal values (immaterial for theorems by proof\n"
"  irrelevance).\n"
"- **What it is.** The final theorem `F12S.conj12_of_remaining20 : F12S.Remaining20 → Niceness.conj12` (closed, one binder; axioms\n"
"  exactly [propext, Classical.choice, Quot.sound]). `Remaining20` has exactly 11 fields, each Expr-identical to the field of its name in\n"
"  `Remaining11` … `Remaining18`: `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o`, `c12_67`, `c12_68`, `c12_35`.\n"
"  The two new discharges are exactly the audited stand-alone theorems: `c12_40 := F12S.R13.c12_40_R13 : Field40` (F12S.20) and\n"
"  `c12_41 := F12S.R14.c12_41_R15 : Field41`, which is `c12_41_of_halves c12_41a_R14 c12_41b_R15` (F12S.21, F12S.22); `Field40` and\n"
"  `Field41` are Expr-identical to the fields they fill. In Lean, audited and integrated: eight hypotheses proved (`c12_69`, `c12_55s`,\n"
"  `c12_62`, `c12_32`, `c12_34`, `c12_39`, `c12_40`, `c12_41`) and one DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain\n"
"  hypotheses).\n"
"- **The 18 changed round-14 files.** The round-14 files published inside the package differ from the files the round-14 audit checked\n"
"  by the namespace lines only (the 16 run files gained `namespace R14Runs6` … `end R14Runs6`, the 2 glue files `open R14Runs6`;\n"
"  Lean's import rule had rejected two rounds' theorems of equal name and different type), and the integration audit compared them at\n"
"  byte and term level: nothing else differs, and all 296 run theorems have Expr-identical types to the round-14 audit's compiled\n"
"  modules.\n"
"- **The builds.** The builder's three incremental runs on 2026-12-25: 01:42:25–04:00:31 UTC (376 modules of rounds 13 and 14 and\n"
"  `Remaining19`, status 0), 05:06:15–05:12:45 UTC (round 15's 36 modules exit 0, then `Remaining20` exit 1 on the duplicate names,\n"
"  status 1) and, after the repair, 05:25:21–05:35:08 UTC (27 modules, status 0). The audit's run of record: 1,510 of 1,510 modules\n"
"  from empty in its own folder, 05:53:40 to 10:04:40 UTC (4 h 11 min), each exit 0, no error and no sorry; the 23 axiom checks OK\n"
"  (`CheckAll`: 181 lines, 173 exactly the three, 5 a proper subset, 3 none); the sources unchanged after the run; the heaviest\n"
"  compile `MixedLedger` (9.40 GiB peak). Against the INT12-audited snapshot: 1,311 files identical, 8 changed (each diff read whole),\n"
"  491 new, 0 gone.\n"
"- **The second kernel, verbatim: \"Checked 95755 declarations with no errors\"** (nanoda, one thread, exit 0, ended 17:10:10 UTC, wall\n"
"  25,398.7 s, peak 4,101 MiB); it printed the final theorem, the structure and only the three axioms. The export: 1,026,616,574 bytes,\n"
"  19,219,708 lines, sha256 d8679a45309650564effac0437951d0db4a195ece60039f25948d7133efab319; **this sha256 was read after the run,\n"
"  not recorded before** (the auditor's own statement); the driver wrote the file from the run of record one second before its END\n"
"  line with \"sources-after OK\". Against INT12's 74,264: the 21,491 more are the closures of rounds 13 to 15; neither Lean's kernel\n"
"  nor the builder gives a count to compare.\n"
"- **The reservations that stand** (the report's 1 to 6): (1) the 18 round-14 files above, a recorded and harmless deviation from the\n"
"  audited bytes; (2) the builder's rebuild recipe was wrong (`B11_BMEM=2000M`; in the audit's from-empty build 57 light modules used\n"
"  more than 2,000 MB; the working setting is 3000M; corrected by the builder in dated notes after the audit); (3) 46 constant names\n"
"  declared in two to four modules, merged by Lean's import rule (45 generated equation lemmas, one hand-written `lenN_eq` with\n"
"  Expr-identical types), no consequence; (4) what is carried from the round audits and not re-judged (round 13: R1, R2; round 14: R1;\n"
"  round 15: R1–R3; rounds 11 and 12: raised limits, round 12's false frozen K1 `count2`, not used); (5) remarks on the package README\n"
"  (a stale lane description, an incomplete axioms paragraph, a line break), none saying more than is checked; (6) `autoImplicit`\n"
"  is not applied by the bare-`lean` build (the two new structure files elaborated with it off, the 415 round files not). The\n"
"  reservation on the second kernel is closed (§11).\n"
"- **The audit's sentence for the record:** \"The integration of rounds 13 to 15 — `conj12_of_remaining20`, conjecture 12's statement\n"
"  from 11 named hypotheses — was rebuilt from empty by an independent audit and verified with reservations, and a second kernel\n"
"  (nanoda) re-checked its closure of 95,755 declarations with no errors and only the three standard axioms; it is a Lean check of the\n"
"  assembly from those hypotheses and must not be called a Lean proof of conjecture 12.\"\n"
"- **After the audit's run, measured by the director (not audited):** the builder changed three documentation files (the package\n"
"  `README.md` through its generator, `NOTES-INT13.md`, `int-tools/gen_readme13.py`); the director compared the tree with the auditor's\n"
"  pinned list: 1,578 of 1,578 files identical (the three documentation files are not in that list); the only files modified since the\n"
"  audit's run began are those three and `AUDIT-INT13.md`; the README is byte-identical to its generator's output; the director read\n"
"  every changed README sentence and changed one clause (reservation 5's summary: the corrections were made by the builder after the\n"
"  audit and read by the coordinator, not by the auditor). The driver `int-tools/build11.py` was not edited. The auditor's last\n"
"  session was 38 seconds on an 850-byte log: a short job.\n"
"- **The published package** is the tree audited in INT13, snapshotted by the recorder (1,810 files; every row of\n"
"  `int-tools/MANIFEST-INT13.tsv` and of the auditor's pinned list matches). It is a Lean check of the assembly of the written proof of\n"
"  conjecture 12 from 11 hypotheses, not a Lean proof of conjecture 12.\n"
"\n")
t = get(E); i = t.index("## C4.14 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry F12S.23 inserted above C4.14", "times": 1})
S = f" [{DAY}: integrated and audited in INT13, 11 hypotheses: see F12S.23]"
rep_in(E, "## F12S.19 ", "`c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`) and one DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses).",
       "`c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`) and one DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses)" + S + ".")
rep_in(E, "## F12S.20 ", "- **State: NOT integrated.**", "- **State: NOT integrated" + S + ".**")
rep_in(E, "## F12S.21 ", "- **State: NOT integrated; the count stays 13.**", "- **State: NOT integrated; the count stays 13" + S + ".**")
rep_in(E, "## F12S.22 ", "- **State: NOT integrated; the count stays 13.**", "- **State: NOT integrated; the count stays 13" + S + ".**")
rep_in(E, "## F12S.22 ", "- **Next:** the integration of rounds 13, 14 and 15 is being built and will have its own audit; nothing of it is claimed.",
       "- **Next:** the integration of rounds 13, 14 and 15 is being built and will have its own audit; nothing of it is claimed" + S + ".")

RM = "PUBLIC/README.md"
rep(RM, "(AI-checked; in Lean only the assembly from 13 hypotheses)", "(AI-checked; in Lean only the assembly from 11 hypotheses)")
rep(RM, "(`F12S/conj12s/`, integrated and audited, with a second kernel on the whole tree, F12S.19): `conj12_of_remaining18 : Remaining18 → Niceness.conj12` derives Dan's statement, imported unchanged, from 13 recorded results taken as hypotheses; this is not a Lean proof of conjecture 12; six of the earlier hypotheses are proved in the package and one (`c12_63i`) is derived from two that remain; the hypotheses `c12_40` (F12S.20) and `c12_41` (both halves, F12S.21 and F12S.22) are proved in Lean as stand-alone audited theorems, not yet integrated;",
        "(`F12S/conj12s/`, integrated and audited, with a second kernel on the whole tree, F12S.23): `conj12_of_remaining20 : Remaining20 → Niceness.conj12` derives Dan's statement, imported unchanged, from 11 recorded results taken as hypotheses; this is not a Lean proof of conjecture 12; eight of the earlier hypotheses are proved in the package and one (`c12_63i`) is derived from two that remain;")
rep(RM, "(`F12S/conj12s/`, integrated and audited in round INT12, F12S.19; earlier rounds F12S.2–F12S.18): `conj12_of_remaining18 : Remaining18 → Niceness.conj12` derives Dan's statement, imported unchanged, from 13 recorded results taken as hypotheses (`c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o` (narrowed: the ordinary part of C12.65 (b)), `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`); this is not a Lean proof of conjecture 12. Six of the earlier hypotheses are proved in the package (`c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`; round 12 with one inner design statement corrected, the written text not affected) and one is DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses); the audit rebuilt the whole tree from empty, and a second kernel accepted the closure of the final theorem (\"Checked 74264 declarations with no errors\"). In addition, two hypotheses are proved in Lean as stand-alone theorems, audited with a second kernel, not yet integrated: `c12_40` (no nice two-run number in base 9·2^i + 1 for 21 ≤ i ≤ 57; F12S.20, verified with reservations) and `c12_41` (base 3·2^i + 1 for every i ≥ 23, from two halves: 23 ≤ i ≤ 57, F12S.21, and i ≥ 58, F12S.22; each verified with reservations); the package still has 13 hypotheses.",
        "(`F12S/conj12s/`, integrated and audited in round INT13, F12S.23; earlier rounds F12S.2–F12S.22): `conj12_of_remaining20 : Remaining20 → Niceness.conj12` derives Dan's statement, imported unchanged, from 11 recorded results taken as hypotheses (`c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o` (narrowed: the ordinary part of C12.65 (b)), `c12_67`, `c12_68`, `c12_35`); this is not a Lean proof of conjecture 12. Eight of the earlier hypotheses are proved in the package (`c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`, `c12_40`, `c12_41`; round 12 with one inner design statement corrected, the written text not affected) and one is DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses); the integration audit rebuilt the whole tree from empty and verified it with reservations, and a second kernel accepted the closure of the final theorem (\"Checked 95755 declarations with no errors\"). The round-14 files inside the package differ from the files the round-14 audit checked by namespace lines only, and the integration audit compared them at byte and term level.")
rep(RM, "C12.40 and C12.41 have since been proved in Lean as stand-alone theorems, F12S.20 to F12S.22)",
        "C12.40 and C12.41 have since been proved in Lean and integrated, F12S.20 to F12S.23)", n=2)
rep(RM, "(the 13 hypotheses of the package; `c12_40` and `c12_41` among them are proved separately, not yet integrated)", "(the 11 hypotheses of the package)")

OP = "PUBLIC/OPEN.md"
rep(OP, "the assembly from 13 named hypotheses (integrated and audited, F12S.19)", "the assembly from 11 named hypotheses (integrated and audited, F12S.23)")
rep(OP, "(`conj12_of_remaining18`: Dan's statement\n  from 13 named hypotheses; integrated and audited, F12S.19, a second kernel on the whole tree;",
        "(`conj12_of_remaining20`: Dan's statement\n  from 11 named hypotheses; integrated and audited, F12S.23, a second kernel on the whole tree;")
rep(OP, "  discharge the 13 hypotheses, items (x)–(x5).", "  discharge the 11 hypotheses, items (x)–(x5).")
rep(OP, "- **(x) The 13 remaining hypotheses of `F12S/conj12s/` (`Remaining18`):** `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`,\n"
        "  `c12_65o`, `c12_67`, `c12_68`, `c12_41`, `c12_35`, `c12_40`. Of the 20 of `Remaining11`, `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`,\n"
        "  `c12_39` are proved in the package and `c12_63i` derived (F12S.16, F12S.19).",
        "- **(x) The 11 remaining hypotheses of `F12S/conj12s/` (`Remaining20`):** `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`,\n"
        "  `c12_65o`, `c12_67`, `c12_68`, `c12_35`. Of the 20 of `Remaining11`, `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`,\n"
        "  `c12_39`, `c12_40`, `c12_41` are proved in the package and `c12_63i` derived (F12S.16, F12S.19, F12S.23).")
rep(OP, "  C12.40); what is trusted in place of those computations", "  C12.40; C12.40 and C12.41 have since been proved in Lean and integrated, F12S.23); what is trusted in place of those computations")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RS = "PUBLIC/RESULTS.md"
rep(RS, "(iii) Lean: `F12S.conj12_of_remaining18 : Remaining18 → Niceness.conj12`\n  derives his statement from 13 named hypotheses,",
        "(iii) Lean: `F12S.conj12_of_remaining20 : Remaining20 → Niceness.conj12`\n  derives his statement from 11 named hypotheses,")
rep(RS, "hypotheses of the earlier stage `Remaining11` (five of them since proved or derived in Lean)",
        "hypotheses of the earlier stage `Remaining11` (nine of the 20 since proved or derived in Lean)")
rep(RS, "- **Start.** [`Remaining18.lean`](F12S/conj12s/F12S/Remaining18.lean), structure `Remaining18` (lines 22 to 66):\n  the 13 hypotheses,",
        "- **Start.** [`Remaining20.lean`](F12S/conj12s/F12S/Remaining20.lean), structure `Remaining20` (lines 23 to 64):\n  the 11 hypotheses,")

PP = "PUBLIC/publish.py"
rep(PP, '_PIN = SRC / "RECORDER-SCRATCH/conj12s-int12"', '_PIN = SRC / "RECORDER-SCRATCH/conj12s-int13"', log=False)
rep(PP, "# Round 115 (2026-12-24): the pin moved",
        f"# Round 131 ({DAY}): the pin moved to the tree audited in INT13 (F12S.23), snapshotted by the recorder at {ST} UTC to\n"
        "# RECORDER-SCRATCH/conj12s-int13/ (1,810 files; every row of int-tools/MANIFEST-INT13.tsv and of the auditor's pinned list matches).\n"
        "# The INT12 and INT11 snapshots stay on disk.\n"
        "# Round 115 (2026-12-24): the pin moved", log=False)
rep(PP, '"C4.14", "F12S.22"', '"C4.14", "F12S.23", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "_PIN conj12s-int12", "new": "_PIN conj12s-int13; comment; ID F12S.23", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: F12S.23 recorded (INT13: rounds 13 to 15 integrated, `conj12_of_remaining20`, 11 hypotheses; audited once, VERIFIED WITH RESERVATIONS; second kernel on the whole, \"Checked 95755 declarations with no errors\"; the pin moved to the INT13 snapshot; not a Lean proof of conjecture 12).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 131):** F12S.23 recorded: the integration INT13 (rounds 13 to 15) audited, VERIFIED WITH "
    "RESERVATIONS, second kernel \"Checked 95755 declarations with no errors\"; the package goes from 13 to 11 hypotheses (not a Lean proof of conjecture 12); "
    "the pin moved to `RECORDER-SCRATCH/conj12s-int13/` (1,810 files, manifest and pinned list matching); superseded notes in F12S.19 to F12S.22; README, "
    "OPEN, RESULTS; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 131 done).** F12S.23 recorded (INT13, 11 hypotheses); the pin moved to the INT13 snapshot\n"
    "  (1,810 files); superseded notes in F12S.19 to F12S.22; README row 12 and section, OPEN, RESULTS; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-25j.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r131_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
