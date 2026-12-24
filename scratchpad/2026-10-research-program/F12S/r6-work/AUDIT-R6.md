# F12S round 6 (`c12_69` by numeric ledger): independent audit, phase 1 (reading)

Phase 1 written 2026-12-23 by an independent auditor working alone; first `date -u` in this audit 19:46:17 UTC,
file finished after 19:51:49 UTC (`date -u`). I built none of the audited files and edited none. Nothing was
compiled (phase 1 is reading only); eventeo was touched by ONE ssh call that ran only `sha256sum
~/research/f12s-r6/src/*.lean`. My evidence is in `F12S/audit11-work/`: `shacheck.py` (manifest against ivory),
`eventeo-src.sha256` + `evcmp.py` (manifest against eventeo), `closure.py`/`closure_R6M3.txt`/`closure_paths.txt`
(import closure of `R6M3` recomputed from ivory sources), `tcb_grep.txt`, `kthms.txt` (the 1,755 named kernel
theorems), `count199.py`/`count199.out` (the 199 rows recounted from the package's `InTable`).

## 0. Verdict of phase 1

**No defect found that could make `F12S.R6.c12_69_M3 : Field69` typecheck while the mathematics is wrong**, subject
to phase 2 (the rebuild from empty and `#print axioms`, which phase 1 cannot replace). Four defects, all in the
source of record, the integration drafts and the documentation (§7). The key structural fact: `c12_69_M3` is a
CLOSED term (`R6M3.lean`, no hypotheses), so once it compiles with standard axioms every corrected statement,
every soundness lemma and every checker conjunct is necessarily discharged; what the kernel cannot check is (a)
that `Field69` is the package field and that the field is the written claim, (b) the trusted computing base,
(c) the one closure file I could not read (`R6Tables69`, absent on ivory). (a) holds, (b) holds for 221 of 222
files, (c) is item 1 of phase 2.

Consequence for the wording: after a clean phase 2, `c12_69` is not "a hypothesis replaced by a ledger" but a
theorem of Lean whose finite part is kernel evaluation (`decide +kernel`, no `native_decide`). The director's
wording ("replaced by its numeric ledger: built, not audited", then "proved in Lean from its numeric ledger
(audited)") is accurate; it must never become "conjecture 12 proved": 19 hypotheses remain.

## 1. The statement — HOLDS

- `F12S.R6.Field69` (`src/R6Base.lean` l. 17–21) is character-for-character the type of `Remaining11.c12_69`
  (`F12S/conj12s/F12S/Remaining11.lean` l. 68–71, sha256 `0a16a7e2…`, the value R6Link's header names). Every
  name in it (`Adm`, `gN`, `dN`, `Long`, `InTable`, `ElevenU`, `ResidU`) is defined once, in `F12S/Defs.lean`
  (l. 69–126); `R6Base` imports only `F12S.Defs`, defines `Field69` before any other declaration, and the
  different `open` lines (`Real Finset F12S` vs `Niceness F12S.C70 F12S.Next F12S.C55`) cannot re-resolve these
  names (no `R6`, `Real`, `Finset` declaration of those names; elaboration in either context yields `F12S.*`).
  `Field69` is defined exactly once in the closure.
- **Link, direction.** Integration needs `Field69 → field`. That direction is in the draft itself:
  `remaining11_of_remaining12 … (h69 : Field69) : Remaining11 where … c12_69 := h69`
  (`pkg/F12S/Remaining12.lean` l. 83–103), which the elaborator accepts only if the types are defeq. `R6Link.lean`
  states both directions (`link69`, `link69'`), but it imports `R7Defs` and `R8SDefs` (rounds 7, 8, not audited,
  not in the manifest): it is a scratch file, not a package file (see D3).
- **Field against the text.** PG head (`niceness-conjectures/contrib/lumen/progression-grid/PROOF.md`, sha256
  `51d5b881…`, last commit `a3f59d7`) and referee A's "Statement that may be recorded"
  (`contrib-checks/pr102/CHECK-A.md` l. 12–19): M ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (4) = `Adm`; 1 ≤ x < m; g > 1;
  J or K ≥ ⌈m/10⌉ = `Long (m+1) x`; QX/g = mA + u ⇔ `Q·x³ = g(mA + u)` (g ∣ x² ∣ x³); gcd(Q, A) = 1; t = |u| > 0
  = `u ≠ 0`; (g, d, Q, t) in the table = `InTable` (my enumeration of `InTable`: 267 quadruples, 175 triples, as
  referee A); conclusion = eleven classes ++ (3,1,6), (4,1,6), (9,4,3) = `ElevenU ++ ResidU` (same lists).
  The text's certificate covers m ≤ 10⁹; the field asks only m < 10⁹ (weaker, harmless). Q ≥ 1 is implied by
  `InTable`. **No stronger, no weaker in a way that matters.**
- **The chain** (`R6M3` → `R6Ledger.c12_69_of_parts` → `R6Final.c12_69_of_ledger'` → `Ledger69'`). The five
  fields of `Ledger69'` (`R6Final.lean` l. 19–28) are each a statement about explicit finite data:
  `rows_ok` — every decoded row satisfies `Row.OK` = seven closed numeric facts about the row's rationals, π,
  `coef` (sines), √, logb (`R6LedgerDefs.lean` l. 43–124: N1 side conditions, N2 the constants S and b₀, N3 chord
  data per box direction, N4 prime-power class sums, N5 the budget with a tail bound, N6 far lines and caps, N7
  the integer elimination); `complete` — every `InTable` quadruple outside the 14 triples and the divisibility
  exclusion has a row (finite, against the PACKAGE's `InTable`); `lines_ok` — each of the 22 retests satisfies
  the closed numeric `Line4.OK`; `cover` — the §5 leaves check and cover every case block on `[lo0, sTop]`;
  `lines_cover` — every survivor with cap ≥ 1 is a line (1, −N) and each r ≤ cap is a retest, the §5 diagonal
  (g = 4, Q ∈ {3,4}, t = 2Q, N = 1, r ≤ 2) or the input (4,4,4,8). None restates the conclusion: the conclusion
  (membership in eleven ++ residuals) appears only as the exclusion inside `Complete`, i.e. as "no row needed".
- **Corrected statements** (`det_dvd'`, `axis_le'`, `joint'`, `box_le'`, `split'`, `row_sound'`, `fixed_line'`,
  and `Ledger69'`): the additions named in `BRIEF-LEG6.md` are `0 ≤ P.w`, `0 ≤ P.p` (from `SideOK`), `0 ≤ θ`
  (decoded from ℕ), `u ≠ 0` (a hypothesis of the field), `1 ≤ l.N`, `l.b₀ < l.S` (checked per retest), and the
  ledger field `lines_cover` (finite, kernel-checked by `coverOKs`). `R6Final` adds two things beyond the 17:39
  brief text: the guard `1 ≤ e.1.cap D` (director 17:50, `NOTES-A.md` l. 27; forced anyway, since r ≥ 1 and
  r ≤ cap) and the third disjunct (4,4,4,8), discharged in `c12_69_of_ledger'` (l. 716–725) by the PROVED A8
  `no_4_4_4_8` (`R6Arith.lean` l. 311): a finding, not an assumption. Each addition is of the admissible kind;
  and because M3 is closed, none can remain an assumption. I did not compare each primed statement's text
  against the brief word by word (immaterial to M3's correctness; see "not checked").

## 2. The checker against the text — HOLDS (no fourth bug)

- **The three fixed bugs are in the checker the batch runs** (`src/R6Check69.lean`, sha256 `85a32136…` = manifest
  = eventeo): `farOK` uses `qmax (hd/hn) (cd/cn)` = 1/min(h, c) (l. 370–373); `certOK` checks iZ, A1, V3, lZ
  (l. 247–250) and is called inside `n12OK` (l. 254); positivity of wd, hd, pd, cd, fd, Q, d, t (l. 234–235), hn,
  cn (l. 237–238).
- **Every piece connected.** `row_ok_of_pieces'` (`R6Check69SoundL.lean` l. 25–38) consumes tabsMatch, dirsEq,
  n12, n3, n4, n5, n6, n7, both `tabOK`, `sqOK`, `sq64OK`, `PPFacts`, `cls.length = pp.length`, and two functional
  hypotheses; `row69_ok_of` (`R6Row69OK.lean`) supplies all of them: `pp69_facts` (from kernel `PP.pp69_ok`),
  `cls69_len` (kernel), `sq69_ok`/`sq64_ok` (kernel, `R6Tab69OK_0`), `classes_sound69` (C's certificate),
  `tail_sound`. Each of 199 `row69_k_ok` (`R6Rows69OK_*`) passes the eight per-row kernel theorems and the two
  tables' `tabOK` theorems; `tabsMatch` ties the named tables to the row's parameters. `rows69_ok` (`R6M3`)
  supplies one theorem per element of `rows69` (199, `row69_0 … row69_198`, each once). All 1,755 named
  `decide +kernel` theorems are referenced somewhere besides their definition (none idle).
- **Vacuity review** (the kinds listed in the brief): `qsub` truncates only where the text has (·)₊ or where
  truncation makes the check stricter (`sideOK` last term: 1 − p − c truncated to 0 makes `qlt … 0` false);
  `n4Aux` returns false on a length mismatch of H and classes; `dirsEq` demands exactly `primAll 32`; list
  lengths are pinned (`lenN` = 4096, 64, 127, 32) so `chordSum`/`dot3`/`blkOK` cannot run short; `getC`'s
  default 0 is the same value in N3, N4, N5 and in `decode`, so it cannot make N4 pass against a different C;
  `completeOK` ranges over Q < 12, t < 43, g, d from `rowTbl`, and the range is PROVED (`inTable_range`), not
  assumed; empty leaf blocks (e.g. `lv_9_m2_0 = []`, the a = 0 block) are harmless because `caseBlock` admits
  only cases with `caseOK`, and the digit's own case is derived in Lean (`diag_case`, `mem_cases69`). I found no
  fourth bug; structurally none can survive, since each Boolean is consumed by a proved soundness theorem.

## 3. Trusted computing base — HOLDS for the 221 readable files

`grep` over the 221 closure files on ivory (all but `R6Tables69`): no `sorry`, `admit`, `axiom`, `native_decide`,
`ofReduceBool`, `trustCompiler`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `elab`, `notation`,
`infix*`, `instance`, `attribute`, `@[…]`, `export`, `scoped`, `#eval`, `run_cmd`, `initialize`, `autoImplicit`
(the `sorry` hits are doc comments saying "No `sorry`"). One `syntax`/`macro_rules`: the tactic `qpos`
(`R6Check69SoundA.lean` l. 96–105), a `first | assumption | apply qadd_pos … | norm_num` combinator: cannot
change a statement. `#print axioms cover69` in `R6Leaves69.lean` l. 39 (output only). `set_option`s:
`maxHeartbeats 0` (22), `maxHeartbeats 1000000 in` (1), `maxRecDepth 100000` (30 + 1 `in`): resource limits of
elaboration; `linter.unusedVariables/unusedTactic/constructorNameAsVariable false`: warnings. None touches
soundness. Namespaces: `F12S.R6`, `.C69`, `.L4`, `.LC`, `.PP`, `.Enc`; short names that recur (`decode`,
`forceN`, `M`, `sq69`, `sumB`) are in different namespaces (a true duplicate would not compile).

**`decide +kernel` count:** 1,756 actual uses (`by decide +kernel`); the manifest's 1,766 counts the string,
including 10 mentions in doc comments (SoundP 2→1, N4C 3→2, Lines69_0…_4 5→4 each, _5 3→2, R6Diag 1→0,
R6Ledger 1→0). Reconciled: rows 199 × 8 pieces = 1,592 (A 1,194 = 199 × {tm, dirs, n12, n3, n6, n7}; B4 199 n4;
B5 199 n5); tables 26 = 24 `tabOK` + `sqOK` + `sq64OK`; N4 certificate 15 = 11 `certBlock` (N4D_*) +
`pp69_len` and one inline `decide` (N4C) + `pidxCheck_true`, `primAll_length` (N4T); `pp69_ok` 1; `cls69_len` 1; lines 22 `checkLine`; `survData69_ok` 1;
`rows69_survData` 1; leaves 96 = 32 blocks × {check, block tag, cover chain}; `completeOK_rows69` 1. They decide
Boolean checker equalities on explicit literals (and two list equalities), nothing else.

## 4. The generated data — HOLDS

- Every emitted number enters through a kernel-checked Boolean whose soundness is proved: rows (S, b₀, μ, θ, B,
  C, Ulo, cP, cap, H, tailUb, certificates) through the eight per-row pieces; tables through `tabOK` (recomputed
  from `Enc.coefU`); `sq69`/`sq64` through `sqOK`; `pp69` through `ppOK`; `cls69` through the N4 certificate;
  survivors through `rows69_survData` + `survData69_ok`; retests through `checkLine` + `SideOK` by `norm_num`;
  leaves through `Leaf.check`/`coverChain`. A wrong number can only fail the build. The generated files hold
  only `def`s, `… = true := by decide +kernel`, and (`R6Rows69OK_*`, `R6Lines69_*`) applications of a soundness
  theorem; `R6Tables69` not read (D1).
- **199 = all the rows.** Recomputed from the package's `rowTbl`/`InTable` (`count199.out`): 267 quadruples −
  19 (eleven) − 5 (residuals) − 44 (gcd(g, Q·step) ∤ t) = 199, and the 199 encoded `(g, d, Q, t)` of
  `R6Rows69D_*` are exactly these (no duplicate, none missing). In Lean this is not trusted: `Complete` is
  kernel-checked over the proved range, and the divisibility exclusion is justified by A1 `step_dvd`, proved
  (`c12_69_of_ledger'` l. 690–693).
- **22 = 28 − 6 and the 34 pairs** (`survData69`, `R6LinesCover.lean` l. 137ff.): 23 survivor pairs, 16 with cap 0,
  7 with cap ≥ 1: (3,3,1,9) (1,−3) cap 3; (4,4,3,6) 9; (4,4,4,8) 6; (4,4,6,12) 2; (4,8,3,6) 9; (4,8,4,8) 4;
  (4,8,6,12) 1; sum 34 = 22 retests + 8 diagonal pairs (r ≤ 2 on the four rows with g = 4, Q ∈ {3,4}) + 4 parity
  pairs ((4,4,4,8), r = 3–6). The design's 28 = 34 − 6 ((4,4,4,8)'s cap); 28 − 6 diagonal pairs on the three §4
  lines = 22. The 22 `Line4` literals match this list (r = 1–3 for (3,3,1,9); 3–9 for both (4,d,3,6); 3–4 for
  (4,8,4,8); 1–2 for (4,4,6,12); 1 for (4,8,6,12)). Agrees with PG §4 and referee A.

## 5. Source of record — DEFECT D1

- Manifest sha256 against ivory: **221 of 222 match; `R6Tables69` is absent from ivory** (not in `src/`, not in
  `gen/lean*/`; NOTES-D l. 231 says "copies in `gen/lean/`", but it is not there). Generated files live in
  `gen/lean`, `gen/lean2`, `gen/lean3`, `gen/lean4` rather than `src/`; `R6Rows69All` is in both `src/` and
  `gen/lean4/` (identical).
- Manifest against eventeo (`~/research/f12s-r6/src/`): **222 of 222 match**, including `R6Tables69`
  (`a6d95d24…`). Every ivory `src/` file also present on eventeo is identical.
- My recomputed closure of `R6M3` from ivory sources equals the manifest's 222 modules; the build order has no
  violation. External imports: `F12S.Defs`, `Arc`, `Denominator`, `WeylTop.Basic`, `Mathlib` only (no
  `Remaining*`, no field: no circularity in Lean).
- `src/` files NOT in the manifest (none imported by a manifest file): the check files `R6CheckArith, CheckCosts,
  CheckD69, CheckD69T, CheckDiag, CheckDiagSound, CheckEnc, CheckFinal, CheckFixedLine, CheckJoint, CheckLedger,
  CheckLines69, CheckLinesCover, CheckMaster, CheckN4, CheckRow, CheckSplit, CheckTrap, CheckZero`, and
  `R6IntH, R6IntM3, R6Link, R6Remaining12`. eventeo's `src/` also holds 129 other modules (R7*, R8S*, R6XD*,
  `R6Rows69_meas`): none in the closure.
- Generators: the six manifest hashes match (`gen69.py 8db37242…`, `emit69.py 3bc1eff8…`, …). `genN4.py`,
  `genleaves.py`, `splitproofs.py`, `genlines.py`, `linescover.py` have no hash in the manifest (remark R2).

## 6. The integration drafts — HOLDS for the Lean, DEFECTS D2–D4 in script and README

- `pkg/F12S/Remaining12.lean` = `src/R6Remaining12.lean` (byte-identical); `R6IntH` = it except the module header.
  The structure's text equals `Remaining11`'s with exactly the `c12_69` block removed (script check: identical
  after removal; 19 fields). `remaining11_of_remaining12` is 19 bare projections plus `c12_69 := h69`;
  `remaining12_of_remaining11` 19 projections; `Remaining12M3.lean` / `R6IntM3.lean` supply `h69` by
  `F12S.R6.c12_69_M3` and nothing else.
- **D2** `pkg/build-all.sh`: `MODS` contains `F12S.Remaining12` but **not `F12S.Remaining12M3`**, and `CheckAll`
  is unchanged (expects 54 of 54; it prints no axioms of round 6; `R6CheckD69` prints axioms of 8 checker
  lemmas only, and its output is not tested). As drafted, the package build would never compile or axiom-check
  the headline `conj12_of_remaining12_M3` nor `c12_69_M3`.
- **D3** README draft: "`Field69` is definitionally the type of `Remaining11.c12_69` (`R6/R6Link.lean` …,
  compiled)": `R6Link` imports `R7Defs`, `R8SDefs` and is not in the build list; cite
  `remaining11_of_remaining12` (which is the link, elaborator-checked) or ship a round-6-only link file.
- **D4** README draft states "standard axioms only" for M3 before `R6M3` has been compiled; and its pre-M3
  paragraph (ledger as a hypothesis, `conj12_of_remaining12 : Remaining12 → Field69 → conj12`) and post-M3
  paragraph stand side by side: the final README must keep one. Otherwise it claims no more than allowed:
  "replaced by its numeric ledger: built, not audited", 19 hypotheses remain, not a Lean proof of conjecture 12.

## 7. Defects, most serious first

Nothing found that could let `c12_69_M3` typecheck with the mathematics wrong.

1. **D1** `R6Tables69` (370 lines, `a6d95d24…`, in the closure) is not on ivory, the source of record; I could
   not read it. Its numbers are kernel-checked by `tabOK`, but only a reading (or `#print axioms`) excludes an
   `axiom` or other declaration in it. Copy it to ivory; phase 2 reads it and regenerates it.
2. **D2** `pkg/build-all.sh` does not build `F12S.Remaining12M3` and checks no round-6 axioms (§6).
3. **D3** README cites `R6/R6Link.lean`, which depends on unaudited round-7/8 files and is not built (§6).
4. **D4** README asserts "standard axioms only" before the compile; two paragraphs for two milestones (§6).

Remarks (not defects): R1 manifest's kernel count 1,766 includes 10 comment mentions (actual 1,756; R6Diag and
R6Ledger have none). R2 five generators unhashed in the manifest. R3 the manifest labels generated data
(`R6Leaves69_D3/_D4/_D9`, "Generated by genleaves.py … Data only") as "hand-written". R4 `gen_remaining12.py`'s
docstring says the package draft imports `F12S.R6.Base`; the draft imports `R6Base`. R5 build-all's R6 list is
the manifest plus `R6CheckD69` (not in the manifest).

## 8. For phase 2 (rebuild from empty in `eventeo:~/research/f12s-r6-audit/`)

Mathlib and the package's 140 files reused read-only through `leanpath.txt` (as INT10); never `lake update`, `lake
exe cache get`, or a Mathlib build; every compile under `flock ~/research/pr-lean.lock`, `nice -n 10`,
`timeout 900`; touch no `keep-up.*`, no process of others.
1. Copy the 221 ivory files + `R6Tables69` from eventeo `src/`; `sha256sum -c` against the manifest (222 OK).
   Read `R6Tables69` in full (grep for every keyword of §3; only `def`s expected).
2. Regenerate on eventeo (`nice -n 10`, one process) with the manifest's commands into a fresh `regen/`:
   `emit69.py` modes shared, tables, batch, tabok, piecesB, okfiles; `genN4.py`; `genleaves.py` +
   `splitproofs.py`; `genlines.py`; `linescover.py --lean`; `cmp` every generated file (expected byte-identical;
   a difference is reported, not a defect by itself, since data only enters through kernel checks).
3. Compile the 222 modules in manifest order from an empty `build/`, one at a time; exit 0, no "declaration uses
   'sorry'" in any log. Expected ≈ 3.5 h of one core (rows ≈ 2.0 h, N4 ≈ 11 min, lines ≈ 8 min, leaves ≈ 7 min,
   soundness files ≈ 1 h); largest peak 7.9 GB (`R6Lines69_0`). `R6M3` itself unmeasured (`completeOK`,
   ≈ 15,500 tuples).
4. Then `R6IntH`, `R6IntM3` (= the drafts) and my own `Audit11.lean` (in my directory) with:
   `example (R : Remaining11) : F12S.R6.Field69 := R.c12_69`; `example (R : Remaining11) (h : F12S.R6.Field69) :
   Remaining11 := { R with c12_69 := h }`; an Expr comparison (MetaM `#eval`) of the value of `F12S.R6.Field69`
   with the field's type after `instantiateForall` (expect identical, not only defeq); `#print axioms` (expect
   exactly `[propext, Classical.choice, Quot.sound]`, no `Lean.ofReduceBool`, no `Lean.trustCompiler`) of:
   `F12S.R6.c12_69_M3`, `F12S.conj12_of_remaining12_M3`, `F12S.conj12_of_remaining12`,
   `F12S.remaining11_of_remaining12`, `F12S.remaining12_of_remaining11`, `F12S.R6.c12_69_of_ledger'`,
   `F12S.R6.c12_69_of_parts`, `F12S.R6.rows69_ok`, `F12S.R6.completeOK_rows69`, `F12S.R6.rows69_survData`,
   `F12S.R6.C69.complete_of_ok`, `F12S.R6.C69.row_ok_of_pieces'`, `F12S.R6.C69.row69_ok_of`,
   `F12S.R6.LC.lines_cover_of_survData`, `F12S.R6.L4.lines69_ok`, `F12S.R6.cover69`, `F12S.R6.row_sound'`,
   `F12S.R6.fixed_line'`, `F12S.R6.line_contra`, `F12S.R6.diag_contra`, `F12S.R6.no_4_4_4_8`, `F12S.R6.step_dvd`
   (namespaces as found; correct any I have wrong from the sources). Print `#check @F12S.R6.c12_69_M3` to see no
   hypothesis.
5. Optional (no kernel cost): compile `R6Link` only if `R7Defs`, `R8SDefs` are copied unchanged; not needed.

## 9. Not checked in phase 1

The soundness files and analytic layer (`R6Trap` … `R6Final`, ≈ 12,000 lines) were not read line by line: their
correctness is the kernel's (phase 2), and M3 being closed makes any gap a compile failure, not a hidden
assumption. The primed statements' texts were not compared word by word with the brief. PG §§1–5 were not
re-derived (design Part 5 and two referees did). `R6Tables69` unread. No generator was run (ivory rules).
The package modules `Arc`, `Denominator`, `WeylTop.Basic`, `F12S.Defs` are taken as audited in INT10.

## Rule log

Reading, `grep` and second-long `python3 -I` text scripts on ivory, each well under ten minutes, load 0.17 at
the end; these scripts were run without the `nice -n 19 ionice -c3 … ulimit` wrapper of IVORY-RULES rule 2 (a
slip of form: each was a sub-second text scan). One ssh call to eventeo, `sha256sum` only. Nothing written under
`/tmp` or `/dev/shm`; written only this file and `F12S/audit11-work/` (a 15 MB concatenation I made for a grep was
deleted). No builder file edited; nothing compiled, sent, posted or pushed; no `pkill`/`pgrep -f`; no `keep-up.*`
touched. Nothing of mine is running.

# Phase 1.5 (director's request, 2026-12-23; started 19:54:24 UTC by `date -u`)

No Lean compiled. On eventeo only my directory `~/research/f12s-r6-audit/gen/` was written; `~/research/f12s-r6/`
was only read (`cmp`, `sha256sum`); no lock, no `keep-up.*`.

## 1.5.2 The corrected statements, word by word

Frozen text = `F12S/sketch/round6/*.lean` (unchanged since 15:47 UTC); proved text = `r6-work/src/`. Compared by a
token diff of the whole statement (everything up to `:= by`); the "added" column is the COMPLETE difference.

| # | frozen (file:line) | proved (file:line) | difference, exactly | why (builder) | discharged in the chain at |
|---|---|---|---|---|---|
| 1 | A5 `det_dvd'` (`R6Defs` 116) | `det_dvd'` (`R6Arith` 257) | **none: identical**. The prime is the design's own name (avoids `Lumen.Projection.det_dvd`); listing it as a rule-5 correction in `BRIEF-LEG6.md` is a mislabel | — | used in `R6Line` 326, `R6Split` 282 with `0 < Z` |
| 2 | D4 `axis_le` (`R6Layer` 127) | `axis_le'` (`R6Costs` 142) | adds `(hw0 : 0 ≤ P.w) (hp0 : 0 ≤ P.p)` | false for negative weights | `R6Row` 241; `hw0`, `hp0` from `SideOK` (0 < h ≤ w, 0 < c ≤ p) at `R6Row` 176–177 |
| 3 | D3 `split` (`R6Layer` 117) | `split'` (`R6Split` 73) | adds `(hw0 : 0 ≤ P.w) (hp0 : 0 ≤ P.p)` | same defect as D4 | `R6Row` 219–220, same `hw0`, `hp0` |
| 4 | E3 `joint` (`R6Layer` 166) | `joint'` (`R6Joint` 253) | adds `(hθ : 0 ≤ θ)` | false for θ < 0 at I = 0 | inside `box_le'` (`R6Joint` 601), from its own `hθ` |
| 5 | E4 `box_le` (`R6Layer` 177) | `box_le'` (`R6Joint` 543) | adds `(hθ : 0 ≤ θ)` | same | `R6Row` 256–258; `hθ` derived at `R6Row` 248–252 from `Row.chords` (0 ≤ C(1,1) ≤ θ), a ledger fact |
| 6 | J1 `row_sound` (`R6Ledger` 136) | `row_sound'` (`R6Row` 154) | adds `(hu : u ≠ 0)` | `Row.OK` cannot exclude t = 0; the master inequality needs u ≠ 0 | `R6Final` 693–695: `hu` is a hypothesis of `Field69` itself |
| 7 | H1 `fixed_line` (`R6Ledger` 162) | `fixed_line'` (`R6Line` 483) | adds `(hu : u ≠ 0) (hN : 1 ≤ l.N) (hbS : (l.b₀ : ℝ) < l.S)` | as 6; N = 0 is not a line; s > 0 | `R6Final` 227 (in `line_contra`): `hu` from the field; `hN` from `lines_cover`'s `1 ≤ N` (`R6Final` 705); `hbS` the fourth conjunct of `Line4.OK` (kernel-checked per retest, `R6Final` 225–226) |
| 8 | `Ledger69` (`R6Ledger` 252, four fields) | `Ledger69'` (`R6Final` 19) | the four fields identical; adds `lines_cover` (with the guard `1 ≤ e.1.cap D` and three disjuncts: retest / §5 diagonal / (4,4,4,8)) | the frozen ledger does not tie retests to survivors | supplied by `LC.lines_cover_of_survData` (`R6Ledger`), i.e. kernel `survData69_ok` + `rows69_survData`; the third disjunct is closed by the proved A8 `no_4_4_4_8` (`R6Final` 716–725) |

Exceptions: (1) is no correction at all. Every addition is a positivity fact derivable from checked data, a
hypothesis already in `Field69`, or a finite kernel-checked field; none is a piece of the conclusion. Also checked:
every non-theorem declaration of the three sketch files is VERBATIM (whitespace-normalised, doc comments removed) in
`R6Base`/`R6LayerDefs`/`R6LedgerDefs` (46 declarations), except `Leaf.check`, `Cover` (sketch `sorry` bodies, now
builder C's in `R6Diag`) and `Ledger69` (replaced by `Ledger69'`).

## 1.5.1 Regeneration, byte for byte

Seven generators copied from ivory by one `scp` with `choices.txt` (from `niceness-conjectures/…/progression-grid/`,
sha256 `b3441632…`, identical to eventeo's `gen-d/choices.txt`); sha256 of `gen69.py`, `emit69.py` checked against
the manifest on eventeo (OK), the other five equal the hashes now in the manifest's addendum. Driver
`audit11-work/regen/run.sh` (copy on eventeo), launched detached 19:55:14 UTC, PID 59366, `ulimit -v 1500000`,
`nice -n 19`, one step at a time; finished 20:07:28 UTC, every step exit 0 (log `~/research/f12s-r6-audit/gen/run.log`).
Comparison `compare.sh` with `cmp` against `~/research/f12s-r6/src/` (read only):

- **162 of 162 regenerated Lean files byte-identical**: `R6Data69`, `R6Tables69` (emit69 shared, tables);
  `R6Rows69D_0…9`, `R6Rows69A_*` (40) (batch); `R6Tab69OK_0…2` (tabok); `R6Rows69B4_*` (50), `R6Rows69B5_*` (20)
  (piecesB); `R6Rows69OK_0…9`, `R6M3` (okfiles); `R6Lines69_0…5`, `R6Lines69` (`genlines.py --all`);
  `R6Leaves69_D3/_D4/_D9/_D`, `R6Leaves69_1…14`, `R6Leaves69` (genleaves + splitproofs; 11,273 leaves).
  `R6Ent69` is emitted but not used by anything (not in src).
- **N4 certificates `R6Check69N4D_1…11`: byte-identical with block size 40000** (genN4's second argument; the
  manifest and NOTES-C do not record it; 3000…38000 and 42000…50000 give other splits, 0 identical). Record the
  argument (remark R6).
- **`survData69`** (`linescover.py out/rows.json --lean`): sha256 `4afe3a75…` = ivory `gen/survData69.lean`, which is
  embedded verbatim in `R6LinesCover.lean` (checked). linescover's count: 199 rows, 34 pairs = 22 retests used (none
  unused) + 8 diagonal + 4 parity; it prints `BAD: form` for three cap-0 survivors with L ≠ 1: row 98 (8,8,8,8)
  (2,−1), row 130 (9,9,8,3) (4,−1), row 188 (9,27,8,3) (4,−1). These impose nothing (cap 0) and are exactly why
  `lines_cover` carries the guard `1 ≤ e.1.cap D`: without it the field would be FALSE on the data
  (`D = (1, −N)` fails). Consistent; noted for the record.
- Not regenerable: `R6Rows69All` (written by an inline script; read: 199 names `row69_0 … row69_198`, each once, plus
  one `decide +kernel`).

**Reading of the generators.**
- *Where numbers come from.* `gen69.py`, `emit69.py`, `genN4.py`, `genlines.py`, `genleaves.py` use only Python
  integers and `fractions.Fraction`; floats occur only in diagnostics (`summary.txt`: `muf`, `parts`, margins;
  `genlines --margins`) that are never written into Lean. Rounding is directed and in the safe sense everywhere:
  tables `cdiv` (up), square/fourth/sixth roots `isqrt_up`/`iroot_up`, `log₂` up for `lZ`, `LP`, down for `ua`
  (`loglo`), B, C, tailUb up, μ = ⌊(w·p − costs)·D⌋ − 1 (down), cap = ⌊V²/μ²⌋. The checker never relies on these
  directions: each is re-verified (`tabOK`, `sqOK`, `certOK` for iZ, A1, V3, lZ; `chordOK` for cP, ua, B, C;
  `ppOK` for LP; n5/n6 inequalities), so a wrong direction can only fail the kernel.
- *Does a generator consult the check to choose data?* Yes, in four places, none able to hide a case:
  (a) `surv` = the signed directions that FAIL the elimination (gen69 l. 247–252), but every survivor with cap ≥ 1
  must then be covered by a retest or the diagonal or (4,4,4,8) (`lines_cover`, kernel), and cap is fixed by the
  N6 inequality, which the kernel checks; (b) θ is chosen to minimise the bill and H_q raised to max(H_q, θ)
  (l. 203–205): any choice is sound because N4 checks the sums against the emitted H; (c) μ is "what is left"
  (l. 234–236): `0 < μ` and the budget are checked; (d) genleaves bisects until a j certifies and ASSERTS success
  (`assert cover(…)`): a failing case crashes the generator, it is never dropped; and the kernel's `caseBlock`
  enumerates the cases from Lean's own `caseOK`, so a leaf list that skipped a case fails `coverChain`.
  No generator drops a row: gen69/emit69 iterate over every line of `choices.txt`; failures are `assert`s.
- *The row list.* It is `choices.txt` (the contributor's 199 parameter lines), read in order — not derived from
  the checks, and not derived from the text's case list either. Its completeness is NOT trusted to the generator:
  `completeOK` (kernel) checks it against the package's `InTable` with the exclusions of the text, and the 199
  quadruples are exactly the required ones (§4; also matches PG §3's table: 7 rows to §§4–5, 192 removed in
  §§2–3, 44 by divisibility, 5 residuals). The retest list `RETESTS` in `genlines.py` is hard-coded from PG §4's
  table (parameters `AG` = PG §4's "930,4900,800" etc.) and is tied to the rows by the kernel's `lines_cover`.

## 1.5.3 D1 to D4

Looked at 19:55:41 UTC (only `R6Tables69` and `R6Link` changed, notes silent) and at 20:08:06 UTC (NOTES-D "Audit
repairs D1–D4", 20:06 UTC).
- **D1 repaired.** `gen/lean/R6Tables69.lean` on ivory, sha256 `a6d95d24…` = manifest = eventeo; read: 370 lines,
  `import R6Check69`, two `set_option` (maxRecDepth, maxHeartbeats), 24 `def tab_… : Tab69 where …` with numeric
  fields only; no theorem, axiom or other keyword of §3; and it regenerates byte for byte. All 222 manifest modules
  now match on ivory.
- **D3 repaired.** `src/R6Link.lean` (sha256 `600023f8…`) imports only `F12S.Remaining11` and `R6Base`; `link69`,
  `link69'`; it is in the build list after the closure.
- **D4 repaired.** README draft is one paragraph, current state, "replaced by its numeric ledger: built, not
  audited", axioms "to be printed by `R6CheckM3` … after M3", 19 hypotheses, not a Lean proof of conjecture 12.
- **D2 repaired, with a new defect D5 (fail-safe).** `build-all.sh` now builds `R6Link`, `F12S.Remaining12M3`,
  `R6CheckM3` (24 `#print axioms`, my §8 list plus the two links) and sets status 4 unless all 24 lines read exactly
  `depends on axioms: [propext, Classical.choice, Quot.sound]`. But Lean prints "`'X' does not depend on any
  axioms`" for a theorem without axioms, and that line also matches `grep -c "axioms"`: `link69`, `link69'`,
  `remaining11_of_remaining12`, `remaining12_of_remaining11` are bare projections/structure instances and very
  likely use no axiom, so the check would report FAILED on a correct build (the brief's rule 6 says "fewer is
  fine"). Fail-safe (a false alarm, never a false pass), but it must be fixed before the rebuild: accept a line
  iff it is the standard three or a subset, or "does not depend on any axioms".

## 1.5.4 What is left for the rebuild (phase 2)

Unchanged from §8, minus item 2 (regeneration: done, 174 files identical) and minus reading `R6Tables69` (done):
copy 222 files + `R6Link`, `R6CheckM3`, `R6IntH`/`R6IntM3` (or the package drafts) and `sha256sum -c`; build from
empty in manifest order (≈ 3.5 h of one core, peak 7.9 GB); my own check file (the two `example`s and the Expr
comparison of `Field69` with the field's type); `#print axioms` of the 24 (each the standard three or fewer; no
`Lean.ofReduceBool`, no `Lean.trustCompiler`); `#check @F12S.R6.c12_69_M3` shows no hypothesis. Fix D5 first if the
package script is to be the judge.

Remark R6: record genN4's block size (40000) in the manifest's regeneration commands.

Rule log of phase 1.5: one `scp` (generators, `choices.txt`, driver, compare script: two copies in all) and ssh
calls on eventeo; my processes: the driver PID 59366 (19:55:14–20:07:28 UTC) and, after it, six foreground
`genN4.py` runs (each `timeout 120`, `nice -n 19`, seconds). Nothing of mine is left running. One foreground call
waited for the driver to exit (`timeout 560 tail --pid=59366 -f /dev/null`, 20:07:28): a single bounded wait, no
loop, no polling, no sleep — noted because the director asked for "come back once". `~/research/f12s-r6/` only
read; no lock, no `keep-up.*`, no `pkill`/`pgrep -f`. On ivory only text scripts of under a second. Finished
after 20:08:06 UTC (`date -u`).

# Phase 2 — verdict and summary (written 2026-12-24 after 00:40 UTC)

**Verdict: YES.** The package's hypothesis `c12_69` may be replaced by `F12S.R6.c12_69_M3`. I rebuilt the theorem
from an empty build tree. Its type is exactly the field's type (Expr-identical) and carries no extra hypothesis.
It rests on the three standard axioms only. Its finite part is kernel evaluation (`decide +kernel`, no
`native_decide`, no `Lean.ofReduceBool`). This is a Lean proof of the FIELD only: the package stays a check of the
assembly of conjecture 12, with 19 hypotheses left.

**What the rebuild showed.**
- **The tree.** Everything was built in eventeo `~/research/f12s-r6-audit/`, in my own `build/`, starting empty.
  Mathlib and the package's 140 modules were used read-only (the INT10 audit rebuild, `f12s-audit10/build`).
  Sources came from ivory, and each sha256 was checked against the manifest before its compile.
- **Phase 2a.** The 131 Mathlib-free modules: 131 exit 0, 20:12–22:44 UTC.
- **Phase 2b.** The other 91 manifest modules (`R6M3` as repaired, `2dd4ffbe…`), plus `R6IntH`, `R6IntM3`,
  `R6Link` and `R6CheckM3S`: 95 exit 0, 22:49–23:55 UTC, Mathlib-dependent compiles only inside the lock. That
  makes **222 of 222** manifest modules.
- **`Audit11`, my own check file, first failed (exit 1).** I had put a doc comment before `#eval`, a syntax error
  of mine; the text proved nothing wrong. Corrected and compiled once in the lock (00:02 UTC): exit 0.
  - `AUDIT Expr identical: true`, `defeq: true`.
  - The two link `example`s typecheck.
  - `R6.c12_69_M3 : R6.Field69` and `conj12_of_remaining12_M3 : Remaining12 → Niceness.conj12`, so neither
    carries an extra hypothesis.
  - `#print axioms`: 24 results are `[propext, Classical.choice, Quot.sound]`, including `c12_69_M3`,
    `conj12_of_remaining12_M3`, `link69` and `link69'`; `rows69_survData` is `[propext]`.
- **Phase 2c.** The 55 hand-written statement files plus `R6M3`, `R6Rows69All` and the integration files,
  elaborated with `autoImplicit false` and `relaxedAutoImplicit false` (driver PID 136453, 00:02–00:17 UTC):
  55 exit 0.
  - No error, and no message about an auto-bound variable or an unknown identifier.
  - Each file shows the same number of warnings as in its normal compile; all of them are linter and
    deprecation warnings.
  - **No statement changes meaning when `autoImplicit` is off.**
- **Forbidden constructs.** I grepped all 228 sources (the closure, `R6Tables69`, the link, the integration
  drafts). Only the tactic macro `qpos` turned up; "partial" and "notation" occur in comments only.
- **Generated files.** 174 regenerated byte for byte (phase 1.5), and the repaired `R6M3` plus `R6Rows69OK_*`
  regenerated byte for byte from the edited `emit69.py`.

**Covered:**
- the statement: field = text = `Field69`, Expr-identical;
- the whole Lean development, by kernel and rebuild;
- the trusted base;
- the generated data and its generators (read, and run);
- the completeness counts: 199 rows and 22 retests;
- the corrected statements;
- the integration drafts.

**Not covered:**
- I did not read the analytic Lean proofs (`R6Trap` … `R6Final`) line by line; they are covered by the kernel.
- I did not re-derive the written proof PG §§1–6. I read the head, §3's table, §4 and §5 against the Lean data.
  §§1–2 and §6 I did not read in full.
- Lean's kernel and the GMP-accelerated `Nat` operations are trusted.
- The package's other modules are taken as audited at INT10.

**Left for the integration:**
- Copy the files byte-identical into `R6/`.
- `F12S/Remaining12.lean` as drafted: 19 fields, exactly `Remaining11` minus `c12_69`.
- `F12S/Remaining12M3.lean` with `conj12_of_remaining12_M3`, and `R6CheckM3` in `build-all.sh`.
- D5: the axiom check should also accept a subset of the three axioms, or "does not depend on any axioms". The
  names listed now all pass, but `rows69_survData` (`[propext]`) would fail if it were listed.
- Regenerate the stale `gen/manifest_R6M3.tsv`, which still holds the old R6M3 hash `add0b9bf…` at l. 222. The
  manifest's own table is now correct (l. 75 and l. 321: 236 lines, `2dd4ffbe…`, confirmed against the source).
- Record genN4's block size (40000).
- Fix the brief's mislabel of `det_dvd'`.
- README wording: "`c12_69` is proved in Lean from its numeric ledger (audited)", 19 hypotheses remain, not a
  Lean proof of conjecture 12.

**Files the integration must copy byte-identical:** the 225 entries of `F12S/audit11-work/INTEGRATION-SHA256SUMS`
(sha256 and ivory path), checked against the manifest's table with no mismatch. They are the 222 manifest modules,
plus `R6Link` (`600023f8…`), `pkg/F12S/Remaining12.lean` (`= src/R6Remaining12.lean`) and
`pkg/F12S/Remaining12M3.lean`. `R6CheckM3` (`beeb2fd5…`) is needed only for the build check.

# Phase 2a (Mathlib-free part, outside the lock; started 20:11:50 UTC, restarted 20:12:16 UTC)

**Files.** I derived the list from the import lines, not from labels (`audit11-work/mlfree.txt`). A module counts
as Mathlib-free if each of its imports is an `R6*` module that is itself Mathlib-free; any other import counts as
Mathlib. That gives 143 of the 222 modules. Removed for the 2.5 GB limit: `R6Check69N4D_1…11` (recorded ≤ 5.7 GB)
and `R6Check69N4C`, which imports them. That leaves **131 files**, in manifest order (`audit11-work/p2a/order.txt`):
`R6Enc, R6Check69, R6Check69P, R6Data69, R6Check69N4, R6Check69N4T, R6Tables69, R6Tab69OK_0…2, R6CheckLine`, the
`R6Rows69D_*` (10), `R6Rows69A_*` (40), `R6Rows69B4_*` (50) and `R6Rows69B5_*` (20).
- Recorded peaks: A ≤ 1.53 GB, B4 ≈ 1.9 GB (estimate), B5 (N5 0.8 GB per piece), Tab ≤ 1.65 GB, D ≤ 0.52 GB,
  N4T 2.5 GB.
- Recorded or estimated kernel time: A 40 × ≈ 65 s, B4 50 × ≈ 68 s, B5 20 × ≈ 40 s, Tab 3 × ≈ 62 s, D 10 × ≈ 5 s,
  N4T 21 s. **≈ 2.0 h of one core.**
- Sources: the ivory copies, each checked against the manifest's sha256 on ivory and again on eventeo
  (`sha256sum -c`: 131 OK). These are byte-identical to my regenerated files (phase 1.5).
- Toolchain: `lean-toolchain` copied from `~/research/f12s-r6/` (Lean 4.36.0). `LEAN_PATH` is my own `build/` only,
  with no Mathlib path at all, so a hidden Mathlib import would fail.

**Wrapper.** `~/research/f12s-r6-audit/run2a.sh` (copy in `audit11-work/p2a/`) compiles one file at a time:
`nice -n 19 python3 -I` runs `systemd-run --user --scope -p MemoryMax=4G timeout 900 lean -o build/F.olean src/F.lean`.
It writes one line per file to `run2a.log` (name, exit code, wall time, peak RSS of the child), and stops at the
first non-zero exit or the first "sorry"/"error" in a file's log.
- The first launch (20:11:50, driver PID 65683) set `ulimit -v`/`RLIMIT_AS` = 4 GB. Lean then cannot create its
  threads ("failed to create thread"; even with `-j1`). It stopped at the first file, with nothing built (log kept
  as `run2a.first.log`).
- I therefore cap memory with a systemd user scope (MemoryMax = 4 GB, real memory) instead of the address space.

**Run.** `free -g` before the start: 13 GB available (11 GB at the restart); load 6.5 from the other streams.
Driver **PID 65872, started 2026-12-23 20:12:16 UTC**.
- First results (one look, 20:12:49): `R6Enc` exit 0 in 0.8 s, 468 MB; `R6Check69` exit 0 in 1.8 s, 496 MB;
  `R6Check69P` exit 0 in 0.7 s, 466 MB.
- **Expected end:** about 2 h of kernel time at full speed. At `nice 19` beside two other streams on 6 cores, the
  estimate is 22:30–23:30 UTC.

Phase 2b (through the lock, after M3) covers the other 91 manifest modules: everything that imports Mathlib, plus
the N4 certificate files and `R6Check69N4C`. Then `F12S.Remaining12`, `R6Link`, `R6IntM3`/`Remaining12M3`,
`R6CheckM3` and my own check file follow. The 131 `.olean` files of phase 2a are reused from my own `build/`.

# Phase 2b (started 2026-12-23 22:49:56 UTC) — RUNNING

**Facts checked at 22:47 UTC.**
- Phase 2a ended at 22:44:28 UTC: 131 of 131 files exit 0, and PID 65872 is gone.
- `gen/lean4/R6M3.lean` is 236 lines with sha256 `2dd4ffbe…`, identical on eventeo; the "Repair by builder N"
  note is in NOTES-D.
- The manifest's header line for R6M3 is updated, but its per-file table (l. 321) still lists the old 37-line
  `add0b9bf…` (remark R7).

**Edited generator: byte-identical.** I re-ran the edited `emit69.py` (sha256 `e409a5cf…`) in mode `okfiles`
(eventeo `~/research/f12s-r6-audit/gen2/`, `nice 19`, 1.5 GB cap). It reproduces `R6M3.lean` and
`R6Rows69OK_0…9` byte for byte.

**Driver.**
- `~/research/f12s-r6-audit/driver2b.sh` (copy in `audit11-work/p2b/`), **PID 114228, started 22:49:56 UTC**. It
  logs to `driver2b.log`; its end marker is the file `DONE2B` plus a log line `END … status N`.
- It follows the pattern of the round-8 driver2.sh, which I read and did not edit; `wrap.py` is a byte-identical
  copy of theirs.
- `LEAN_PATH` = `f12s-r6/leanpath.txt` (Mathlib, read only) : my `build/` (the 131 phase-2a oleans) :
  `f12s-audit10/build` (the package's 140 modules, rebuilt from empty and audited at INT10, read only).
- The run has 151 entries:
  - the 91 remaining manifest modules, in manifest order, with R6M3 at `2dd4ffbe…`. `R6Check69N4D_*` and
    `R6Check69N4C` are Mathlib-free but go through the lock because of their 5.7 GB peak.
  - `R6IntH`, `R6IntM3`, `R6Link`, `R6CheckM3S`, and my `Audit11.lean`. That file holds the two link `example`s,
    the Expr identity of `Field69` with the field type, `#check @c12_69_M3`, and 25 `#print axioms`.
  - an elaboration pass with `autoImplicit false` and `relaxedAutoImplicit false` (no olean) over the 55
    hand-written statement files plus `R6M3`, `R6Rows69All`, `R6Link`, `R6IntH`, `R6IntM3`.
- The sha256 of every source is checked before its compile. Mathlib-dependent modules run in batches of ≤ 8 per
  acquisition of `~/research/pr-lean.lock`, with no new module after 150 s; Mathlib-free ones run in a 4 GB
  systemd scope.
- **Estimate:** about 1.5 h of compiling plus about 0.5 h for the autoImplicit pass, plus waits for the lock.
  **End expected 01:00–02:30 UTC.**

## Phase 2b result and the Audit11 failure (2026-12-24, 00:01–00:02 UTC)

**The failure was an error in MY check file, not a finding.** `logs/Audit11.log`:

```
src/Audit11.lean:13:89: error: unexpected token '#eval'; expected 'lemma'
src/Audit11.lean:14:11: error(lean.unknownIdentifier): Unknown identifier `MetaM`
```

I had put a doc comment (`/-- … -/`) in front of `#eval`, which Lean does not accept. The second error follows from
the first. In the same run the two link `example`s compiled without error. `#check` printed
`R6.c12_69_M3 : R6.Field69`, and all 25 `#print axioms` printed (below).

I changed the doc comment to a line comment and compiled once in the lock, as `Audit11b`, with no olean: exit 0
(00:02:03–00:02:09 UTC, 5.7 s, 6,676 MB). Its output:

```
AUDIT field type mentions self: false
AUDIT Expr identical: true
AUDIT Expr identical up to mdata/instantiation: true
AUDIT defeq: true
R6.c12_69_M3 : R6.Field69
conj12_of_remaining12_M3 : Remaining12 → Niceness.conj12
```

`#print axioms`: 24 of the 25 are exactly `[propext, Classical.choice, Quot.sound]`. They are `c12_69_M3`,
`conj12_of_remaining12_M3`, `conj12_of_remaining12`, `conj12_of_remaining11`, `remaining11_of_remaining12`,
`remaining12_of_remaining11`, `c12_69_of_ledger'`, `c12_69_of_parts`, `rows69_ok`, `completeOK_rows69`,
`complete_of_ok`, `row_ok_of_pieces'`, `row69_ok_of`, `lines_cover_of_survData`, `lines69_ok`, `cover69`,
`row_sound'`, `fixed_line'`, `line_contra`, `diag_contra`, `no_4_4_4_8`, `step_dvd`, `link69` and `link69'`. The
25th, `rows69_survData`, is `[propext]`, a subset. None shows `Lean.ofReduceBool` or `Lean.trustCompiler`.

On D5, the links and the projection theorems do carry the three axioms, so the strict 24-line check in
`build-all.sh` would pass on these names. It is still fragile for any result that has none.

**Phase 2b build.** Driver PID 114228, 22:49:56–23:55:43 UTC. Every input's sha256 was checked against the
manifest before compiling, with R6M3 at `2dd4ffbe…`. All 95 compiled with exit 0 and no "sorry": the 91 remaining
manifest modules, then `R6IntH`, `R6IntM3`, `R6Link` and `R6CheckM3S`. With phase 2a (131), **all 222 manifest
modules were built from an empty `build/` in my tree.**
- Package modules came read-only from the INT10 audit rebuild (`f12s-audit10/build`), and Mathlib read-only.
- Mathlib-dependent compiles ran only inside the lock.

**autoImplicit pass.** It runs as a separate driver: `driver2c.sh`, **PID 136453, started 00:02:18 UTC**, log
`driver2c.log`, marker `DONE2C`. It holds 55 elaborations with `-D autoImplicit=false -D relaxedAutoImplicit=false`
and no olean, in lock batches of ≤ 8 with no new module after 150 s. `build/` is not touched.
