# INT13 documentation step (after AUDIT-INT13.md became final): patch int-tools/gen_readme13.py; run from F12S/conj12s
import pathlib
p=pathlib.Path("int-tools/gen_readme13.py"); t=p.read_text()
STATE = ("the 1,510-module tree was built on eventeo by the builder in steps, each module's last compile exit 0: 905 modules "
 "from an empty `build/` on 2026-12-24 02:38:42–05:12:16 UTC (`build-all.log`) and 37 incrementally 05:17:45–05:32:51 UTC "
 "(`build-incr.log`, round INT11), 156 incrementally 11:17:20–11:43:02 UTC (`build-incr12.log`, round INT12), and for round "
 "INT13 three incremental runs on 2026-12-25: 01:42:25–04:00:31 UTC (`build-incr13a.log`, 376 modules of rounds 13 and 14 "
 "and `Remaining19`, status 0), 05:06:15–05:12:45 UTC (`build-incr13b.log`, round 15's 36 modules exit 0, then "
 "`Remaining20` exit 1 on the duplicate names described below, status 1) and 05:25:21–05:35:08 UTC (`build-incr13c.log`, "
 "27 modules after the repair, status 0). The integration of rounds 13 to 15 was then rebuilt from empty by an "
 "independent audit (`AUDIT-INT13.md`): 1,510 of 1,510 modules exit 0, no error, no sorry, all 23 axiom checks OK, the "
 "sources unchanged after the run; its final verdict is \\\"VERIFIED WITH RESERVATIONS\\\", and a second kernel (nanoda) "
 "re-checked the closure of the final theorem, 95,755 declarations with no errors and only the three standard axioms. "
 "`F12S.conj12_of_remaining20` depends on exactly `[propext, Classical.choice, Quot.sound]`. The 11 remaining hypotheses "
 "are `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`, `c12_65o`, `c12_67`, `c12_68`, `c12_35`. This is "
 "a Lean check of the assembly of conjecture 12 from these 11 hypotheses, not a Lean proof of conjecture 12")
rep=[
('''STATUS = sys.argv[2] if len(sys.argv) > 2 else None  # round status line, e.g. "integration built on ...; audit pending"''',
 '''STATUS = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] else None  # round status line
# INT13 documentation step (after AUDIT-INT13.md became final): the state paragraph, used when no status is given
STATUS13 = "''' + STATE + '''"
if STATUS is None:
    STATUS = STATUS13'''),
('''        fin = re.findall(r"\\*\\*FINAL for ([^*]*?): (VERIFIED[^*]*)\\*\\*", t)   # INT13: round 15's form
        if fin:
            return title.strip(), "; ".join(f"**{v.strip()}** for {w}" for w, v in fin)''',
 '''        fin = re.findall(r"\\*\\*FINAL for ([^*]*?): (VERIFIED[^*]*)\\*\\*", t)   # INT13: round 15's form
        if fin:   # (whitespace, line breaks included, joined so that no bold verdict is broken)
            return title.strip(), "; ".join(f"**{' '.join(v.split())}** for {' '.join(w.split())}" for w, v in fin)'''),
('''    return title, (m.group(1) if m and "@@" not in m.group(1) else None)  # placeholder = in progress''',
 '''    mf = re.search(r"\\*\\*(Final verdict: [^*]+)\\*\\*", t)   # an integration audit with a later final verdict (INT13 §11)
    if mf:
        return title, "**" + " ".join(mf.group(1).split()) + "**"
    return title, (m.group(1) if m and "@@" not in m.group(1) else None)  # placeholder = in progress'''),
('''"a stand-alone theorem (`AUDIT-R13.md`, verified with reservations); integration not yet audited",''',
 '''"a stand-alone theorem (`AUDIT-R13.md`, verified with reservations); its integration audited (`AUDIT-INT13.md`, "
     "verified with reservations)",'''),
('''     "with reservations); integration not yet audited",''',
 '''     "with reservations); their integration audited (`AUDIT-INT13.md`, verified with reservations)",'''),
('''the integration of rounds 13 to 15 (round INT13) has no independent audit yet (pending).''',
 '''the integration of rounds 13 to 15 (round INT13) is audited (`AUDIT-INT13.md`, verified with reservations; a second kernel accepted the closure of the final theorem).'''),
('''the second kernel accepted the whole field's closure); integration not yet audited.**''',
 '''the second kernel accepted the whole field's closure); integration audited (`AUDIT-INT13.md`, verified with reservations).**'''),
('''"closure); integration not yet audited.** Reservation R1''',
 '''"closure); integration audited (`AUDIT-INT13.md`, verified with reservations).** Reservation R1'''),
('''"(`F12S.R6.rows69_survData` on `[propext]` only, `F12S.R9.l6_cover` on `[propext, Quot.sound]`; kernel facts of "''',
 '''"(`F12S.R6.rows69_survData` on `[propext]` only, `F12S.R9.l6_cover` and round 13's `F12S.R13.chkT_sound`, "
         "`F12S.R13.chkU_sound` on `[propext, Quot.sound]`; kernel facts of "'''),
('''"acquisition; the light Mathlib-free modules of rounds 6 to 9 outside the lock under a memory limit. It stops "''',
 '''"acquisition; the light Mathlib-free modules (of rounds 6 to 9, and the 220 run modules of rounds 13 and 14 with "
         "their checkers `R13Chk`, `R14Chk`) outside the lock, each in a scope with a memory limit (`B11_BMEM`, default "
         "3000M); with `B11_LANESB=2` a second worker takes light modules beside the first, so that at most three "
         "compiles run at once. It stops "'''),
('''o.append("**A deviation from the audited sources (round INT13)''',
 '''o.append("**The integration of rounds 13 to 15 is audited: final verdict \\"VERIFIED WITH RESERVATIONS\\" "
         "(`AUDIT-INT13.md` §0 and §11).** In the auditor's words: \\"The integration of rounds 13 to 15 — "
         "`conj12_of_remaining20`, conjecture 12's statement from 11 named hypotheses — was rebuilt from empty by an "
         "independent audit and verified with reservations, and a second kernel (nanoda) re-checked its closure of "
         "95,755 declarations with no errors and only the three standard axioms; it is a Lean check of the assembly from "
         "those hypotheses and must not be called a Lean proof of conjecture 12.\\" The second kernel (§11): \\"Checked "
         "95755 declarations with no errors\\", exit 0, wall 25,398.7 s on one thread, peak 4,101 MiB, admitted axioms "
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
         "this file, now corrected; (6) `autoImplicit`: the build uses bare `lean`, so the lakefile's `autoImplicit = "
         "false` is not applied; the auditor elaborated `Remaining19`, `Remaining20` with it off (exit 0), not the 415 "
         "round files. What the result rests on, per the audit: the round audits `AUDIT-R6.md` … `AUDIT-R15.md` for the "
         "mathematics of each discharged field; Mathlib, taken built; the conjectures' author's package at the pinned rev; "
         "the Lean 4.36.0 kernel with its GMP arithmetic; nanoda. Not covered, per the audit: the truth of the 11 "
         "hypotheses; the proof bodies of rounds 13 to 15 beyond kernel acceptance; the faithfulness of the round Lean "
         "to the written texts; the generators of rounds 13 to 15 (not run); `autoImplicit`-off elaboration of the round "
         "files; whether the 45 merged equation lemmas have equal values (immaterial for theorems).")
o.append("")
o.append("**A deviation from the audited sources (round INT13)'''),
]
for a,b in rep:
    assert t.count(a)==1, a[:80]; t=t.replace(a,b)
p.write_text(t); print("patched", len(rep))
