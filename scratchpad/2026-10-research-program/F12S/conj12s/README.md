# conj12s: the assembly of conjecture 12 in Lean

`F12S.conj12_of_remaining10 : F12S.Remaining10 → Niceness.conj12` states that Dan Stoyell's conjecture 12 (`Niceness.conj12`, as stated in his package `NicenessConjectures`, rev pinned in `lakefile.toml`) follows from the 23 hypotheses of the structure `Remaining10`; it is a Lean check of the assembly of conjecture 12 and of some of its inputs, not a Lean proof of conjecture 12: the 23 hypotheses are recorded results that Lean does not prove.

22 of the 23 hypotheses are each the statement of one recorded result, two of them (`c12_45r`, `c12_46r`) narrowed to part of it; one (`c12_55s`) is a re-proof recorded inside the entry C12.55 (`divisor-ranks` §5.3) without an entry of its own at the time of the build.

**Latest round (INT9: `c12_37`, `c12_58` derived from six other fields, `Remaining10`): built on 2026-12-20 18:25:33–18:40:31 UTC (eventeo `date -u`; 118 of 118 files exit 0, no sorry, `CheckAll` 41 of 41 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT9.md` (own rebuild from empty; report last written 2026-12-20 19:01 UTC): no defect in the Lean, the copies or the record-level dependency of the six fields; its one finding (a sentence of this file that said too much about C12.58) and its remarks on stale status wording corrected after the report, at 19:01 UTC.**

**Previous round (INT8: `Remaining8` without `c12_55f`, `Remaining9` with `c12_45`, `c12_46` narrowed): built on 2026-12-20 16:38:36–16:53:22 UTC (eventeo `date -u`; 105 of 105 files exit 0, no sorry, `CheckAll` 32 of 32 axiom lines exactly `[propext, Classical.choice, Quot.sound]`); independent audit `AUDIT-INT8.md` (own rebuild from empty; report last written 2026-12-20 17:32 UTC): no defect in the Lean; its one finding (a stale row of this file's ranking table) and its two remarks on wording corrected after the report, at 17:32 UTC.**

**`c12_37` and `c12_58` are no longer hypotheses; they are DERIVED in Lean from six other hypotheses, which remain.** `Remaining10` is `Remaining9` without the fields `c12_37` (the row m = 2^e, e ≥ 24: C12.37) and `c12_58` (the row m = 7·2^i, 22 ≤ i ≤ 43: C12.58). `F12S.c12_37_of_six` and `F12S.c12_58_of_six` (`F12S/C37C58.lean`) derive each field's exact type from the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i` of the structure, which stay hypotheses, by the contributed `Lumen.Dyadic.c12_37` (pull request 134) and `Lumen.Seven.c12_58` (pull request 136), each checked by two AI referees and read by no person (`../../contrib-checks/pr134/`, `pr136/`), copied unmodified into `Lumen/`. So the written part and the exhaustive computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main theorem; what C12.37 stated now rests on those six fields; of C12.58 the package now has only the field's statement (no end of at least ⌈m/10⌉, hence no nice two-run number), which is weaker than its recorded bound 0.092·m (the old proofs remain an independent second route outside the package).

**`c12_55f` is NOT proved; it is no longer used.** `Remaining8` is `Remaining7` without the field `c12_55f` (C12.55 §5.2 with C12.47). It is bypassed: `F12S.C55.c12_55_holds'` (`F12S/C55/Assembly2.lean`) has exactly the type of the field `c12_55` of `Remaining3` and closes the class (4; 2; 16) above 9·10¹² by `c12_57_holds` and the whole-base rows that are already fields (the classes with g = 9 are closed in the same theorem by `c12_56_holds`; both are proved in Lean for every m > 16,000,000). So C12.55 §5.2 with C12.47 is no longer an input of the main theorem; `c12_43L0_holds` and `c12_55n_holds` stay proved but are no longer used by it (they were inputs of `c12_55_holds`, which the main theorem no longer goes through). What is left of the field itself: `F12S.c12_55f_of_shapes` (`F12S/Remaining8.lean`) proves its statement from its restriction to the four shapes m = 4P, 8P, 2^i, 3·2^i. `Remaining7` and `conj12_of_remaining7` stay as they were (26 hypotheses, `c12_55f` among them).

**`c12_45r`, `c12_46r`: two narrowed hypotheses.** `Remaining9` is `Remaining8` with two fields replaced in place by weaker ones. `c12_45r` is C12.45 only for 3 ≤ i ≤ 10 (no nice two-run number in base 2^i·3^j + 1 for 3 ≤ i ≤ 10, j ≥ 3, 2^i·3^j ≥ 10¹⁶); `c12_46r` is C12.46 only at its bases with i ≤ 10 or m < 10⁹ (194 of its 591 bases). What Lean now proves of the old fields: `F12S.Smooth.smooth_big` (`F12S/Smooth/Big.lean`, `Leaves.lean`): no nice two-run number at m = 2^i·3^j ≥ 10⁹ with i ≥ 11, j ≥ 3, given `c12_62` and `c12_63i` (it also takes the structure `In59`, of which it uses only the proved `c12_0`); from it `c12_45_holds'` and `c12_46_holds'` give the full fields. `remaining9_of_remaining8` shows the new fields are only weaker (nothing is strengthened); `remaining8_of_remaining9` rebuilds the old ones.

The hypothesis `c12_65a` (C12.65 (a)) is discharged by contributed Lean: `Lumen.FiniteSquare.c12_65a` (pull request 130, on top of pull requests 124, 126 and 128), checked by two AI referees and read by no person (`../../contrib-checks/pr130/`), copied unmodified into `Lumen/`; `F12S/C65a.lean` fills the field with the bare constant and `Remaining7` drops the field.

This file is generated by `int-tools/gen_readme10.py` from the sources; do not edit it by hand.

## Chain of structures

| structure | fields | theorem (file) | what changed from the previous one |
|---|---|---|---|
| `Inputs` | 19 | `conj12_of_inputs` (`F12S/Main.lean`) | the recorded results, one field each |
| `Remaining` | 17 | `conj12_of_remaining` (`F12S/Remaining.lean`) | removed, proved here: `propV` (`propV_holds`), `c12_70` (`c12_70_holds`) |
| `Remaining2` | 27 | `conj12_of_remaining2` (`F12S/Remaining2.lean`) | removed, proved here: `c12_59` (`c12_59_holds`), `c12_63` (`c12_63_holds`); added 12 (the inputs of the removed fields' proofs): `c12_0`, `c12_56`, `c12_57`, `c12_41`, `c12_58`, `c12_35`, `c12_40`, `c12_38`, `c12_46`, `c12_62`, `c12_63i`, `c12_55` |
| `Remaining3` | 24 | `conj12_of_remaining3` (`F12S/Remaining3.lean`) | removed, proved here: `c12_0` (`c12_0_holds`), `c12_56` (`c12_56_holds`), `c12_57` (`c12_57_holds`) |
| `Remaining4` | 29 | `conj12_of_remaining4` (`F12S/Remaining4.lean`) | removed, proved here: `c12_55` (`c12_55_holds`); added 6 (the inputs of the removed fields' proofs): `c12_43L0`, `c12_39`, `c12_45`, `c12_55n`, `c12_55f`, `c12_55s` |
| `Remaining5` | 28 | `conj12_of_remaining5` (`F12S/Remaining5.lean`) | removed, proved here: `c12_55n` (`c12_55n_holds`) |
| `Remaining6` | 27 | `conj12_of_remaining6` (`F12S/Remaining6.lean`) | removed, proved here: `c12_43L0` (`c12_43L0_holds`) |
| `Remaining7` | 26 | `conj12_of_remaining7` (`F12S/Remaining7.lean`) | removed, proved here: `c12_65a` (`c12_65a_holds`) |
| `Remaining8` | 25 | `conj12_of_remaining8` (`F12S/Remaining8.lean`) | removed, NOT proved: `c12_55f` (no longer used: `c12_55` is filled by `c12_55_holds'`, which does not need it); maps to `Remaining3` directly, not through `Remaining7` |
| `Remaining9` | 25 | `conj12_of_remaining9` (`F12S/Remaining9.lean`) | narrowed in place, not removed: `c12_45` → `c12_45r` (3 ≤ i ≤ 10), `c12_46` → `c12_46r` (i ≤ 10 or m < 10⁹); the rest is `smooth_big` |
| `Remaining10` | 23 | `conj12_of_remaining10` (`F12S/Remaining10.lean`) | removed, DERIVED in Lean from six other fields (which stay): `c12_37` (`c12_37_of_six`), `c12_58` (`c12_58_of_six`), by contributed Lean (pull requests 134, 136) |

Each `conj12_of_*` is derived from the previous one, where every kept field passes by bare projection, with one exception: `conj12_of_remaining8` goes to `Remaining3` directly (`Remaining8.toRemaining3`), not through `Remaining7`, since the bypass does not rebuild the field `c12_55f`. `remaining8_of_remaining7` shows that every field of `Remaining8` is a field of `Remaining7` (nothing added). In `remaining9_of_remaining10` the fields `c12_37`, `c12_58` are not projections but `c12_37_of_six`, `c12_58_of_six` fed by six projections; `remaining10_of_remaining9` shows that nothing is added.

## The 23 fields of `Remaining10`

Doc comments as they stand in `F12S/Remaining10.lean`.

| field | record | doc comment |
|---|---|---|
| `c12_1` | C12.1 | C12.1 (`DAN12/C12/`): exact computation, two programs (C12.1, C12.7), b % 5 ≠ 1 as run |
| `c12_9` | C12.9 | C12.9 (`PUSH24/XII6/run1e6/`): exact computation, one program; 5,309 bases re-run by C12.27 |
| `c12_44` | C12.44 | C12.44 (`PUSH24/XII6/anvil/RESULT.md`): exact computation, one cluster run; partial re-runs |
| `c12_15E` | C12.15 Theorem E | C12.15 Theorem E (`PUSH24/XII12/`): written with a computation (136,035,453 witnesses), checked twice + third reading |
| `c12_16` | C12.16 | C12.16 (`PUSH24/XII13/`): written with computations (range A, bridge, X, X₂), checked three times; conditional on (H) |
| `c12_32` | C12.32 | C12.32 (`contrib/lumen/four-bridge/`): contributed, written, checked twice |
| `c12_34` | C12.34 | C12.34 (`contrib/lumen/eight-bridge/`): contributed, written, checked twice (pairs form) |
| `c12_13` | C12.13 | C12.13 (`PUSH24/XII10/`, XII9 Cor. 5 below 1,777,778): written with computations, checked three times |
| `c12_64` | C12.64 | C12.64 (`contrib/lumen/unit-list/`, `contrib-checks/pr92/CHECK-A.md`): written with a ledger, checked twice. The form recorded in EXPERIMENTS (not A's sharpening t₀ ∈ {1, 8}, gcd(H_Z, 10) = 1). |
| `c12_65b` | C12.65 (b) | C12.65 (b) (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`): written with an exact certificate (68,027,880 rows) run twice; inside: Lemma T, C12.60, C12.62 |
| `c12_67` | C12.67 | C12.67 (`contrib/lumen/phase-box/`, `contrib-checks/pr98/CHECK-A.md`): written with a ledger, checked twice; uses C12.66 inside |
| `c12_68` | C12.68 | C12.68 (`contrib/lumen/box-descent/`, `contrib-checks/pr100/CHECK-A.md`): written with a calculation, checked twice |
| `c12_69` | C12.69 | C12.69 (`contrib/lumen/progression-grid/`, `contrib-checks/pr102/CHECK-A.md` §Statement): written, ledger + certificate, checked twice; not in Lean |
| `c12_41` | C12.41 | C12.41 (`contrib/lumen/three-dyadic/`, pr58): contributed proof, checked twice |
| `c12_35` | C12.35 | C12.35 (`contrib/lumen/ternary-ends/`, pr48): e ≥ 19 written, 16–18 computed; checked three times |
| `c12_40` | C12.40 | C12.40 (`contrib/lumen/nine-bridge/`, pr56): necessary list + finite computation; checked twice |
| `c12_38` | C12.38 | C12.38 (`contrib/lumen/mixed-bridge/`, pr52): written + end enumeration j = 14…18; checked twice |
| `c12_46r` | C12.46 | C12.46 RESTRICTED to its bases with i ≤ 10 or m < 10⁹, 194 of its 591 (`contrib/lumen/smooth-bridge/`, pr62; proof with a finite computation re-run in full; checked twice): the hypothesis that `F12S.Smooth.c12_46_holds'` takes; the rest (i ≥ 11 and m ≥ 10⁹) is `F12S.Smooth.smooth_big` (Lean, from `c12_62`, `c12_63i`) |
| `c12_62` | C12.62 | C12.62 (`contrib/lumen/two-lifts/`, pr88): written with a ledger, checked twice, third reading pr88 C |
| `c12_63i` | C12.63 (i) | C12.63 (i) (`contrib/lumen/spaced-lifts/`, pr90): written with a finite calculation, checked twice |
| `c12_39` | C12.39 | C12.39 (`contrib/lumen/nine-dyadic/`, pr54): written, checked twice + third check of its finite ingredient |
| `c12_45r` | C12.45 | C12.45 RESTRICTED to 3 ≤ i ≤ 10 (`contrib/lumen/smooth-interior/`, pr60; written, checked three times): the hypothesis that `F12S.Smooth.c12_45_holds'` takes; the rest of C12.45 (i ≥ 11) is `F12S.Smooth.smooth_big` (Lean, from `c12_62`, `c12_63i`) |
| `c12_55s` | C12.55 | C12.55, re-proof §5.3 (divisor-ranks §5.3 with C12.49 §§1–5 cited): at m = 7·2^i, i ≥ 41, a nice two-run number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs, C12.49's form); recorded inside C12.55 |

## The 16 proved statements (discharged fields, the two round-5 results, the two derivations of round INT9)

Proved in Lean here; any hypotheses they take (such as `Rows` or `In59`) are part of their stated types. The first file defines the theorem; the others are the main files of its proof (imports not repeated). `Lumen/` = contributed files, copied unmodified, hashes in `Lumen/SHA256SUMS`. Line counts by `wc -l`.

| theorem | fills | label (auditors' words) | files (lines) |
|---|---|---|---|
| `F12S.endpoints` | the proposition `Endpoints` taken by `conj12_of_inputs_E` |  | `F12S/Endpoints.lean` (108) |
| `F12S.propV_holds` | field `propV` of `Inputs` |  | `F12S/PropV.lean` (161) |
| `F12S.C70.c12_70_holds` | field `c12_70` of `Inputs` |  | `F12S/C70/Final.lean` (28), `F12S/C70/Shapes.lean` (402), `F12S/C70/Bridge.lean` (302), `Lumen/Nine.lean` (265), `Lumen/Wall.lean` (253), `Lumen/Scaled.lean` (129), `Lumen/Translate.lean` (357), `Lumen/Integral.lean` (168), `Lumen/Small.lean` (154) |
| `F12S.Next.c12_59_holds` | field `c12_59` of `Remaining` (from `Rows`, `In59`) |  | `F12S/Next/Assembly59.lean` (95), `F12S/Next/Shapes59.lean` (176), `F12S/Next/Fields.lean` (62), `F12S/Next/Defs.lean` (36) |
| `F12S.Next.c12_63_holds` | field `c12_63` of `Remaining` (from `Rows`, `In59`, `In63`) |  | `F12S/Next/Assembly63.lean` (33) |
| `F12S.Next.C56.c12_56_holds` | field `c12_56` of `In59` / `Remaining2` |  | `F12S/Next/C56.lean` (161), `Lumen/Large.lean` (190), `Lumen/Combine.lean` (47) |
| `F12S.Next.c12_0_holds` | field `c12_0` of `In59` / `Remaining2` |  | `F12S/Next/C0.lean` (511) |
| `F12S.C57.c12_57_holds` | field `c12_57` of `In59` / `Remaining2` |  | `F12S/C57/Final.lean` (45), `F12S/C57/Cases37.lean` (264), `F12S/C57/Cases48.lean` (279), `F12S/C57/Engines.lean` (207), `Lumen/Short.lean` (213) |
| `F12S.C55.c12_55_holds` | field `c12_55` of `Remaining3` (from `Rows`, `In59`, `c12_62`, `c12_63i`, `In55`) | C12.55's statement, proved in Lean from C12.62 and C12.63 (i) (from 10⁹) in place of C12.54 (a), (b), with the other inputs as recorded; not a formalisation of the recorded synthesis as written | `F12S/C55/Assembly.lean` (113), `F12S/C55/Table.lean` (227), `F12S/C55/Smooth.lean` (105), `F12S/C55/Defs.lean` (90) |
| `F12S.C55.N.c12_55n_holds` | field `c12_55n` of `In55` / `Remaining4` |  | `F12S/C55/C55n.lean` (156), `Lumen/Hit.lean` (266) |
| `F12S.C43.c12_43L0_holds` | field `c12_43L0` of `In55` / `Remaining5` | XII16 Theorem L₀ with Proposition L′, by a re-derivation of §6 with the engines' constants (audited: the same table for the same range) | `F12S/C43/Final.lean` (45), `F12S/C43/ClassesA.lean` (245), `F12S/C43/ClassesB.lean` (397), `F12S/C43/StepsS1.lean` (297), `F12S/C43/ExclI.lean` (265), `F12S/C43/ExclH.lean` (145), `F12S/C43/Engines.lean` (80) |
| `F12S.c12_65a_holds` | field `c12_65a` of `Remaining6` | C12.65 (a), by the contributed `Lumen.FiniteSquare.c12_65a` (pull request 130, on 124, 126, 128; checked by two AI referees, read by no person); the bare constant fills the field. The contributed `small_square` is stronger (|d| ≤ 10, t₀ ≥ 20) | `F12S/C65a.lean` (22), `Lumen/Exclusion.lean` (50), `Lumen/Grid.lean` (114), `Lumen/Compare.lean` (78), `Lumen/Upper.lean` (92), `Lumen/Zero.lean` (72), `Lumen/Pairing.lean` (130), `Lumen/Physical.lean` (144), `Lumen/Kernel.lean` (116), `Lumen/Cost.lean` (127), `Lumen/Tail.lean` (74), `Lumen/Block.lean` (114), `Lumen/Arc.lean` (70), `Lumen/Windows.lean` (105), `Lumen/Labels.lean` (170), `Lumen/Address.lean` (148), `Lumen/Denominator.lean` (132), `Lumen/LemmaC.lean` (56), `Lumen/Tent.lean` (96), `Lumen/Quadratic.lean` (98), `Lumen/Residues.lean` (95), `F12/Expsum.lean` (230), `F12/Forms.lean` (281), `F12/Digits.lean` (280), `F12/Defs.lean` (50), `WeylTop/VanDerCorput.lean` (127), `WeylTop/Vinogradov.lean` (120), `WeylTop/Expo.lean` (187), `WeylTop/Main.lean` (353), `WeylTop/Basic.lean` (187), `WeylTop.lean` (5) |
| `F12S.C55.c12_55_holds'` | field `c12_55` of `Remaining3`, in `Remaining8.toRemaining3` (from `Rows`, `In59`, `c12_62`, `c12_63i`, `c12_39`, `c12_45`, `c12_55s`; no `c12_55f`) | C12.55's statement from C12.56 and C12.57 (Lean) and the rows, without `c12_55f`, `c12_43L0`, `c12_55n` and without `In55` (blueprint B0); audited (`AUDIT-INT8.md`: identical to the field `c12_55` of `Remaining3`; `c12_55f`, `In55`, `c12_43L0_holds`, `c12_55n_holds` are outside the cone of the main theorem) | `F12S/C55/Assembly2.lean` (148) |
| `F12S.Smooth.smooth_big` | with `c12_45_holds'`, `c12_46_holds'`: the fields `c12_45`, `c12_46` of `Remaining8`, in `remaining8_of_remaining9` (from `c12_45r`, `c12_46r`, `c12_62`, `c12_63i`) | no nice two-run number at m = 2^i·3^j ≥ 10⁹ with i ≥ 11, j ≥ 3, given `c12_62` and `c12_63i` and, from `In59`, only the proved `c12_0` (blueprint B1); with it `c12_45_holds'`, `c12_46_holds'` give the full fields `c12_45`, `c12_46` from their restrictions. `F12S/Remaining9.lean` holds a copy of its proof that takes no `In59` (`F12S.Smooth.smooth_big_c0`, with `c12_0_holds` for `I.c12_0`), used to rebuild `c12_46`, because `In59` contains the full `c12_46`; audited (`AUDIT-INT8.md`: each copy differs from its original only in where `c12_0` comes from) | `F12S/Smooth/Big.lean` (130), `F12S/Smooth/Leaves.lean` (172) |
| `F12S.c12_37_of_six` | the field `c12_37` of `Remaining9`, in `remaining9_of_remaining10` (from six projections) | C12.37 (the row m = 2^e, e ≥ 24) DERIVED from the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i` (which stay hypotheses) by the contributed `Lumen.Dyadic.c12_37` (pull request 134; checked by two AI referees, read by no person); audited (`AUDIT-INT9.md`: hypotheses and conclusion identical to the fields at the expression level; no circularity found in Lean or in the record) | `F12S/C37C58.lean` (83), `Lumen/DyadicRow.lean` (42), `Lumen/Classes.lean` (117), `Lumen/Affine.lean` (126), `Lumen/Six.lean` (43), `Lumen/Roots.lean` (50), `Lumen/Pairs.lean` (66), `Lumen/DigitInputs.lean` (140) |
| `F12S.c12_58_of_six` | the field `c12_58` of `Remaining9`, in `remaining9_of_remaining10` (from six projections) | C12.58 (the row m = 7·2^i, 22 ≤ i ≤ 43) DERIVED from the same six fields by the contributed `Lumen.Seven.c12_58` (pull request 136, on the shared files of 134; checked by two AI referees, read by no person); audited (`AUDIT-INT9.md`: as above; the derived statement is the field, i.e. no end of at least ⌈m/10⌉, weaker than the recorded bound 0.092·m of C12.58) | `F12S/C37C58.lean` (83), `Lumen/SevenRow.lean` (123), `Lumen/CoverSeven.lean` (70), `Lumen/Ledger.lean` (893), `Lumen/SevenCheck.lean` (58), `Lumen/Roots.lean` (50), `Lumen/Pairs.lean` (66), `Lumen/DigitInputs.lean` (140) |

`CheckAll.lean` prints the axioms of every `conj12_of_*` theorem and of every theorem above.

## What a Lean proof of conjecture 12 would still need

**This section is the designers' assessment, not a result**: the ranking of `../DESIGN-ROUND5.md` §2.4 (written 2026-12-20, after `c12_65a` was discharged and before B0 and B1 entered the package) for the written hypotheses, and the per-field judgments of `../DESIGN-ROUND4.md` Part 1 for the others (Round 5 does not treat them). Where the two differ, Round 5 is given. Generated from those files.

**11 written hypotheses** (Round 5 §2.4; rank 1 there was `c12_55f`, now not used (blueprint B0, see above); rank 2, `c12_45`, is now `c12_45r`, i.e. only 3 ≤ i ≤ 10, since blueprint B1 (`smooth_big`) is in the package):

| rank | field | route | legs |
|---:|---|---|---|
| 2 | `c12_45r` | what is left, 3 ≤ i ≤ 10, is not reached by B1: the written route (projection estimates and a finite table), or the lead L1 of Round 5 §3.3 (an engine for many small walls) | ≈ 13 + evaluator |
| 3 | `c12_62` | follows from `c12_64`, `c12_65b` (cosmetic; not recommended) | < 1 |
| 4 | `c12_69` | written: layer + evaluator; or walls for the table (L3) | ≈ 5 + evaluator |
| 5 | `c12_64` | written: layer + evaluator | ≈ 7 + evaluator |
| 6 | `c12_67` | written: layer + evaluator | ≈ 7 + evaluator |
| 7 | `c12_68` | written: after `c12_67`; largest ledger | ≈ 5 + evaluator |
| 8 | `c12_63i` | written; or L3 | ≈ 8 + evaluator |
| 9 | `c12_55s` | written: pairs, cross tests, middle segment | ≈ 12 + evaluator |
| 10 | `c12_39` | written: pairs (necessary) | ≈ 12 + evaluator |
| 11 | `c12_32` | written: XII5 layer, few numbers | ≈ 12 |
| 12 | `c12_34` | written: XII5, XII8 layers | ≈ 19 |

Ranks 4 to 12 share layers (XII15 §§5–8 and the two-lift / spaced-lift tests for 4 to 8; XII5 and XII8 for 9 to 12), so the sum is less than the column suggests, but no single one is within eight legs.

**The 12 others** (14 in round INT8; `c12_37` and `c12_58`, both in this group, are now derived; exact computations, or written results resting on a computation; Round 4's judgment for each, in the designer's words; (F) and (I) are the two layers named in `../DESIGN-ROUND4.md` Part 1):

- `c12_1`: NEVER. Trusted: two programs (C12.1, C12.7)
- `c12_9`: NEVER. Trusted: one program; 5,309 bases re-run by a second (C12.27)
- `c12_44`: NEVER. Trusted: one run, merged and checksummed; 355 bases re-run by a different program
- `c12_15E`: NEVER (the analytic part LATER F, I). Trusted: `wit.c`/`wver.c`/`merge.py` run
- `c12_16`: NEVER (the written part LATER). Trusted: range A and the bridge, each run twice in full by independent programs (C12.72's "weakest inputs")
- `c12_13`: NEVER (the written part LATER). Trusted: the bridge run and re-run in full
- `c12_65b`: NEVER IN THE KERNEL. Trusted: the certificate, run by the contributor and re-implemented and run by referee A of pr94
- `c12_41`: NEVER. Trusted: certifier run by two referees' programs
- `c12_35`: NEVER (e ≥ 19 LATER). Trusted: re-runs by independent programs
- `c12_40`: NEVER. Trusted: re-run at all 37 exponents
- `c12_38`: NEVER for j = 14–18, which the gap needs; j ≥ 19 LATER (F, I)
- `c12_46r` (now narrowed to i ≤ 10 or m < 10⁹: 194 of its 591 bases): NEVER. Trusted: full re-run

## Known wording slips in comments

The doc comment of `c12_43L0` in the generated files `F12S/Remaining4.lean` and `F12S/Remaining5.lean` still says "checked three times"; it was corrected in `F12S/C55/Defs.lean` to "checked twice, with a third reading that tested the statements on data" after those files were generated, and they are left as audited (the field is discharged in `Remaining6`, so the list of remaining fields above is not affected).

## Copied sources

Every file below is a byte-identical copy; none is edited. Contributed files (from the working copy of `wasabipesto-bot/niceness-conjectures`, `contrib/lumen/<directory>/`) are compiled flat as top-level modules from `Lumen/`, hashes in `Lumen/SHA256SUMS`:

| `contrib/lumen/` directory | pull request | files in `Lumen/` |
|---|---|---|
| `nine-translates/` | earlier | `Large`, `Combine`, `Translate` |
| `six-classes/` | earlier | `Short`, `Scaled` |
| `divisor-ranks/` | earlier | `Hit` |
| `heavy-nine/` | earlier | `Nine` |
| `two-pair/` | earlier | `Wall` |
| `three-residuals/` | earlier | `Integral`, `Small` |
| `fejer-all/` | 124 | `Residues`, `Quadratic`, `Tent`, `LemmaC` |
| `off-line/` | 126 | `Denominator` |
| `square-address/` | 128 | `Address`, `Labels`, `Windows`, `Arc` |
| `finite-square/` | 130 | `Block`, `Kernel`, `Physical`, `Tail`, `Cost`, `Pairing`, `Zero`, `Upper`, `Compare`, `Grid`, `Exclusion` |
| `dyadic-row/` | 134 | `Pairs`, `Roots`, `Affine`, `Six`, `Classes`, `DigitInputs`, `DyadicRow` |
| `seven-row/` | 136 | `SevenCheck`, `Ledger`, `CoverSeven`, `SevenRow` |

Our own sources from other packages of the program, needed by the imports of the contributed files, copied under their own module names, origin and sha256 in `DEPS-SHA256SUMS`: `WeylTop/Basic.lean` ← `LEANC/weyl-top/WeylTop/Basic.lean`, `WeylTop/Expo.lean` ← `LEANC/weyl-top/WeylTop/Expo.lean`, `WeylTop/Vinogradov.lean` ← `LEANC/weyl-top/WeylTop/Vinogradov.lean`, `WeylTop/VanDerCorput.lean` ← `LEANC/weyl-top/WeylTop/VanDerCorput.lean`, `WeylTop/Main.lean` ← `LEANC/weyl-top/WeylTop/Main.lean`, `WeylTop.lean` ← `LEANC/weyl-top/WeylTop.lean`, `F12/Defs.lean` ← `F12/conj12p/F12/Defs.lean`, `F12/Digits.lean` ← `F12/conj12p/F12/Digits.lean`, `F12/Forms.lean` ← `F12/conj12p/F12/Forms.lean`, `F12/Expsum.lean` ← `F12/conj12p/F12/Expsum.lean` (origins relative to the research-program directory).

## How to rebuild

On a machine with the resolved packages (Mathlib and Dan's package already built, paths in `leanpath.txt`): `./build-all.sh` (directory chosen with `INTDIR=`). It deletes `build/`, compiles every `.lean` file of the package one at a time in dependency order with `lean -o` under a shared lock, stops at the first non-zero exit or the first `declaration uses 'sorry'`, and checks that every axiom line of `CheckAll` is exactly `[propext, Classical.choice, Quot.sound]`. The order is checked against the imports by `int-tools/toposort.py . --check build-all.sh`. The log of the last full run is `build-all.log`.

## Audits

- `AUDIT.md`: F12S `conj12s`: independent audit of the package. Verdict: **CLEAN WITH REMARKS.**
- `AUDIT-DISCHARGE.md`: F12S `conj12s`: audit of the first discharges (`propV`, `c12_70`, `Remaining`). Verdict: **CLEAN.**
- `AUDIT-NEXT.md`: F12S `conj12s`: audit of the next level (`Remaining2`, `c12_59_holds`, `c12_63_holds`) and of `c12_56_holds`. Verdict: **CLEAN.**
- `AUDIT-C0-C57.md`: F12S `conj12s`: audit of `c12_0_holds`, `c12_57_holds` and `Remaining3`. Verdict: **CLEAN WITH REMARKS.**
- `AUDIT-C55.md`: F12S `conj12s`: audit of `c12_55_holds`, `c12_55n_holds`, `Remaining4`, `Remaining5` and the integration files. Verdict: **CLEAN WITH REMARKS.**
- `AUDIT-C43.md`: F12S `conj12s`: audit of `c12_43L0_holds` (C43) and `Remaining6`. Verdict: **CLEAN.**
- `AUDIT-INT7.md`: F12S `conj12s`: audit of round INT7 (`c12_65a_holds`, `Remaining7`, the 30 copies). Verdict: **NO DEFECT IN THE LEAN OR IN THE COPIES. ONE WORDING DEFECT IN `README.md`.**
- `AUDIT-INT8.md`: F12S `conj12s`: audit of round INT8 (B0 `Remaining8` without `c12_55f`; B1 `smooth_big`, `Remaining9`). Verdict: **NO DEFECT IN THE LEAN. ONE WORDING DEFECT IN `README.md`.**
- `AUDIT-INT9.md`: F12S `conj12s`: audit of round INT9 (`c12_37`, `c12_58` derived from six fields; `Remaining10`). Verdict: **NO DEFECT IN THE LEAN, IN THE COPIES OR IN THE RECORD-LEVEL DEPENDENCY. ONE WORDING DEFECT IN `README.md`.**

Not yet audited: nothing in `build-all.sh`.

Outside the build, and not part of the package's theorem: the helper directories `int-tools/`, `l0a-tools/`, `probe-tools/` (scripts and data; `probe-tools/AxiomsY.lean` is built) and, next to the package in `F12S/`, the sketches, the prover work directories and the auditors' evidence: `audit-z/`, `audit-z2/`, `audit-z3/`, `audit7-work/`, `audit8-work/`, `audit9-work/`, `c43-l0b-work/`, `c57e-work/`, `conj12s-audit/`, `conj12s-audit2/`, `conj12s-audit3/`, `conj12s-audit4/`, `conj12s-audit5/`, `conj12s-audit6/`, `l0c-work/`, `l0d-work/`, `l0e-work/`, `sketch/`.
