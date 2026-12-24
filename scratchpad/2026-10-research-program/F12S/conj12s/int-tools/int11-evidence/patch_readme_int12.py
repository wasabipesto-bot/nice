# one-off patch (INT12: rounds 11 and 12; INT11 audit reservation 1) applied to int-tools/gen_readme12.py
import pathlib
p=pathlib.Path("int-tools/gen_readme12.py"); t=p.read_text()
rep=[
('''     for s in ["13", "14", "15", "16"]]''','''     for s in ["13", "14", "15", "16", "17", "18"]]'''),
(''' "F12S.R10.c12_32_R10": "C12.32''',''' "F12S.R11.c12_34_R11": "C12.34 (the field `c12_34`), PROVED in Lean from its written proof (eight-bridge, with "
     "cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2 Lemma 5), "
     "round 11; a closed theorem, no hypothesis; audited as a stand-alone theorem (`AUDIT-R11.md`, verified with "
     "reservations); integration not yet audited",
 "F12S.R12.c12_39_R12": "C12.39 (the field `c12_39`), PROVED in Lean from its written proof (nine-dyadic, with XII5 "
     "Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed `Half.lean`, `Local.lean`), round 12; a closed theorem, no "
     "hypothesis; audited as a stand-alone theorem (`AUDIT-R12.md`, verified with reservations); integration not yet "
     "audited",
 "F12S.R10.c12_32_R10": "C12.32'''),
(''' ("F12S.R10.c12_32_R10", None,''',''' ("F12S.R11.c12_34_R11", None, "the field `c12_34` of `Remaining16`, in `remaining16_of_remaining17`",
  ["R11/R11F2Final.lean", "R11/R11Defs.lean", "R11/R11OddEnds.lean", "R11/R11CheckM3.lean"]),
 ("F12S.R12.c12_39_R12", None, "the field `c12_39` of `Remaining17`, in `remaining17_of_remaining18`",
  ["R12/R12F7Field.lean", "R12/R12Defs.lean", "R12/R12F2NoEnd.lean", "R12/R12K1Count.lean", "R12/R12K5aScal.lean",
   "R12/R12CheckM3.lean"]),
 ("F12S.R10.c12_32_R10", None,'''),
(''' "Remaining16": "removed, PROVED''',''' "Remaining17": "removed, PROVED in Lean from its written proof (round 11): `c12_34` (`F12S.R11.c12_34_R11`)",
 "Remaining18": "removed, PROVED in Lean from its written proof (round 12): `c12_39` (`F12S.R12.c12_39_R12`)",
 "Remaining16": "removed, PROVED'''),
('''        m = re.search(r"\\*\\*Verdict: ((?:yes|YES)[^*]*)\\*\\*", t)''','''        m = re.search(r"\\*\\*Verdict: ((?:yes|YES|VERIFIED)[^*]*)\\*\\*", t)'''),
('''          "stand-alone theorems (`AUDIT-R6.md` … `AUDIT-R10.md`)", "INT11")]''','''          "stand-alone theorems (`AUDIT-R6.md` … `AUDIT-R10.md`)", "INT11"),
         ("the integration of rounds 11 and 12 (round INT12: the copies in `R11/`, `R12/`, `Remaining17`, `Remaining18`, "
          "`CheckAll`, `build-all.sh`); the two theorems themselves are audited as stand-alone theorems "
          "(`AUDIT-R11.md`, `AUDIT-R12.md`)", "INT12")]'''),
('''GONE11 = ["c12_62", "c12_69", "c12_63i", "c12_55s", "c12_32"]   # INT11: removed from the written group (ranks 3, 4, 8, 9, 11)''',
 '''GONE11 = ["c12_62", "c12_69", "c12_63i", "c12_55s", "c12_39", "c12_32", "c12_34"]   # INT11, INT12: removed from the written group (ranks 3, 4, 8, 9, 10, 11, 12)'''),
('''assert len(written) == 5 and''','''assert len(written) == 3 and'''),
('''o.append("**Five fields of `Remaining11` are no longer hypotheses: `c12_69`, `c12_55s`, `c12_62` and `c12_32` are PROVED in "
         "Lean (the first three with numeric ledgers checked by the kernel); `c12_63i` is DERIVED''',
 '''o.append("**Seven fields of `Remaining11` are no longer hypotheses: `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34` and "
         "`c12_39` are PROVED in Lean (the first three with numeric ledgers checked by the kernel); `c12_63i` is DERIVED'''),
('''`Remaining16` is `Remaining15` without `c12_32`; in each''','''`Remaining16` is `Remaining15` without `c12_32`, `Remaining17` is `Remaining16` without `c12_34`, `Remaining18` is `Remaining17` without `c12_39`; in each'''),
('''Each of the five Lean theorems was "''','''Each of the seven Lean theorems was "'''),
('''their integration into this package (round INT11) has no independent "
         "audit yet (pending).''','''the integration of rounds 6 to 10 (round INT11) is audited (`AUDIT-INT11.md`, verified with reservations); "
         "the integration of rounds 11 and 12 (round INT12) has no independent audit yet (pending).'''),
('''`R9/`, `R10/` (and the track-N''','''`R9/`, `R10/`, `R11/`, `R12/` (and the track-N'''),
('''"as `AUDIT-R6.md` … `AUDIT-R10.md`. Kernel''','''"as `AUDIT-R6.md` … `AUDIT-R12.md`. Kernel'''),
('''o.append("**Round 10, `c12_32`''','''o.append("**Round 12, `c12_39` (C12.39, `contrib/lumen/nine-dyadic/`): `F12S.R12.c12_39_R12 : F12S.R12.Field39` "
         "(`R12/R12F7Field.lean`), a closed theorem whose type is the field's (the round-12 auditor: `Field39`'s body "
         "alpha- and strictly Expr-equal to the field's type, no hypothesis, `[propext, Classical.choice, Quot.sound]`, "
         "rebuilt from empty, closure re-checked by a second kernel; verdict \\"verified with reservations\\"). Audited "
         "as a stand-alone theorem; integration not yet audited.** Proved in Lean from its written proof (nine-dyadic, "
         "with XII5 Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed `Half.lean`, `Local.lean`, copied as "
         "`R12/R12Half.lean`, `R12/R12Local.lean`), 89 modules in `R12/`; it imports four round-11 modules as lemmas "
         "(`R11Y1Cert`, `R11M1Seg7`, `R11M1Quad`, `R11M2Cross`, with `R11Defs`) and the package's `LayerSin` (`R9/`), "
         "not the field `c12_34`. **One inner statement of its frozen design is false as frozen:** K1 `count2` fails "
         "at P = 1; the sources prove its negation (`k1_count2_false`) and the corrected `count2'` (one added "
         "hypothesis `0 ≤ Bq`), which is what the text needs and what `count_end` uses; nothing uses the false one. "
         "Its other reservations: 12 raised `set_option` lines (resource limits), routes other than the text's "
         "inside frozen statements (its point 5), sampled reading. What its auditor did NOT cover, in the auditor's "
         "words: \\"line-by-line reading of the proof bodies […]; rebuilding rounds 8, 10, 11, Mathlib and the author's "
         "package; the builders' own comparison scripts […]; elaboration with `autoImplicit=false` (all statements are "
         "strictly Expr-equal to the sketch); whether the README wording after an integration would be correct (no "
         "integration was done).\\" Details: `NOTES-INT12.md`.")
o.append("")
o.append("**Round 11, `c12_34` (C12.34, `contrib/lumen/eight-bridge/`): `F12S.R11.c12_34_R11 : F12S.R11.Field34` "
         "(`R11/R11F2Final.lean`), a closed theorem whose type is the field's (the round-11 auditor: `Field34`'s body "
         "alpha- and strictly Expr-equal to the field's type, no hypothesis, `[propext, Classical.choice, Quot.sound]`, "
         "rebuilt from empty, closure re-checked by a second kernel; verdict \\"verified with reservations\\"). Audited "
         "as a stand-alone theorem; integration not yet audited.** Proved in Lean from its written proof (eight-bridge, "
         "with cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2 "
         "Lemma 5), 64 modules in `R11/` (35 proof modules, 29 check modules), resting on audited round-10 and "
         "round-8 modules. Its reservations: six raised `maxHeartbeats` and three file-scope `maxRecDepth` (resource "
         "limits), several legs take routes or constants other than the text's inside frozen statements (its R3), "
         "sampled reading. What its auditor did NOT cover, in the auditor's words: \\"Line-by-line reading of the "
         "proof bodies […]. Rebuilding rounds 8 and 10 (taken from their audited trees with equal sources), Mathlib, "
         "Dan's package. The builders' own check scripts […]: not used; my comparisons replace them. Elaboration "
         "with `autoImplicit=false` (the 28 statements are strictly Expr-equal to the sketch […]).\\" Details: "
         "`NOTES-INT12.md`.")
o.append("")
o.append("**Round 10, `c12_32`'''),
('''"**Axioms.** Some results of rounds 6 to 10 depend''','''"**Axioms.** Some results of rounds 6 to 12 depend'''),
('''o.append("This file is generated by `int-tools/gen_readme11.py` from the sources; do not edit it by hand.")''',
 '''o.append("This file is generated by `int-tools/gen_readme12.py` from the sources; do not edit it by hand.")'''),
('''"`remaining13_of_remaining12`, `remaining14_of_remaining13`, `remaining15_of_remaining14` are bare projections; "''',
 '''"in `remaining15_of_remaining16`, `remaining16_of_remaining17`, `remaining17_of_remaining18` the fields `c12_32`, "
         "`c12_34`, `c12_39` are `F12S.R10.c12_32_R10`, `F12S.R11.c12_34_R11`, `F12S.R12.c12_39_R12`; "
         "`remaining13_of_remaining12` … `remaining18_of_remaining17` are bare projections; "'''),
('''the five theorems of rounds 6 to 10)")''','''the seven theorems of rounds 6 to 12)")'''),
('''"and is now derived; ranks 3 (`c12_62`), 4 (`c12_69`), 8 (`c12_63i`), 9 (`c12_55s`) and 11 (`c12_32`) are "
         "proved or derived in Lean by rounds 9, 6, 7, 8 and 10; none of these is listed):")''',
 '''"and is now derived; ranks 3 (`c12_62`), 4 (`c12_69`), 8 (`c12_63i`), 9 (`c12_55s`), 10 (`c12_39`), 11 "
         "(`c12_32`) and 12 (`c12_34`) are proved or derived in Lean by rounds 9, 6, 7, 8, 12, 10 and 11; none of these "
         "is listed):")'''),
('''o.append("Rounds 6 to 10 (round INT11), byte-identical''','''o.append("Rounds 6 to 12 (rounds INT11 and INT12), byte-identical'''),
('''the check files of its section B are not copied); hashes''','''the check files of its section B are not copied), "
         f"`R11/` ({cnt['R11']}: the 64 files of `r11-work/src`, sha256 = its auditor's list "
         "`F12S/audit16-work/p2/ivory-src.sha256`), "
         f"`R12/` ({cnt['R12']}: the 89 files of `r12-work/src`, sha256 = `F12S/audit17-work/p2/ivory-src.sha256`; its "
         "two contributed copies `R12Half`, `R12Local` carry the contributor's own first line, copied unchanged); hashes'''),
('''"`Remaining13.lean`, `Remaining14.lean`, `Remaining15.lean`, `Remaining16.lean` are written by "
         "`int-tools/gen_remaining12.py`; the first five differ from the builders' audited drafts in comments only, "
         "round 10 has no draft''','''"`Remaining13.lean`, `Remaining14.lean`, `Remaining15.lean`, `Remaining16.lean`, `Remaining17.lean`, "
         "`Remaining18.lean` are written by `int-tools/gen_remaining12.py`; the first five differ from the builders' "
         "audited drafts in comments only, rounds 10 to 12 have no draft'''),
]
for a,b in rep:
    assert t.count(a)==1, a[:80]; t=t.replace(a,b)
t=t.replace('''cnt = {d: len(list((pkg / d).glob("*.lean"))) for d in ("R6", "R7", "R8S", "R8N", "R9", "R10")}''',
            '''cnt = {d: len(list((pkg / d).glob("*.lean"))) for d in ("R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12")}''')
p.write_text(t); print("patched", len(rep))
