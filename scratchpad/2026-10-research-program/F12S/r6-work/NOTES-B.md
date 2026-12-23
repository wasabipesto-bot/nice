# NOTES-B (builder B, round 6)

**FOR BUILDER D: `tail_sound` DONE (19:10 UTC), your exact statement.** `src/R6Check69SoundT2.lean` (56 lines, sha256
`be10b259df6eec22`, imports `R6Check69SoundT`, `R6Check69SoundG`; exit 0, 5.4 s, 6.6 GB), namespace `F12S.R6.C69`:

    theorem tail_sound (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (r : Row69) (tx ty : Tab69)
        (fx : TabFacts tx) (fy : TabFacts ty) (gx : TabFacts2 sq tx) (gy : TabFacts2 sq ty) (hsq : sqOK sq = true)
        (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
        (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
        ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
          outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ)

Your `htail` (in `R6Check69SoundJ`/`L`) is `fun gx gy ht => tail_sound pp sq r tx ty fx fy gx gy hsq hm h12 ht`.
Bridge: `tailTab_of_facts sq t (f : TabFacts t) (g : TabFacts2 sq t) (hsq : sqOK sq = true) : TailTab sq t`. Axioms of
both: propext, Classical.choice, Quot.sound (`R6CheckD69T`, re-run 19:1x UTC, sha256 `5071339a35ad49fc`).
**FOR BUILDER F:** at 10⁹ use `tail_core … (tailTab_of_facts sq tx fx gx hsq) (tailTab_of_facts sq ty fy gy hsq) …
(Z0M Mc r) …`.

**FOR BUILDER D (N5 tail): DONE 19:05 UTC.** `R6Check69SoundT.lean` (imports `R6Check69SoundC`, `R6Split`; 795 lines,
sha256 `0524ee91c353c71a`, exit 0, 13.7 s, 6.7 GB), namespace `F12S.R6.C69`:

    theorem tail_sound_tab (pp) (sq) (r : Row69) (tx ty : Tab69) (fx : TailTab sq tx) (fy : TailTab sq ty)
        (hsq : sqOK sq = true) (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
        (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
        ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
          outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ)

This is your goal `tail_sound` with `TabFacts sq t` replaced by my structure `TailTab sq t` (your new fields, as in your
goals section: `len`, `col`, `sxq`, `sx33`, `sx`, `bmlen`, `bmslen`, `bm`, `bms`, `sbm`, `sbms`; I wrote the list
accesses in `bm`, `bms` as `t.xs[32 + 32 * b + j]! ≤ t.bm[b]!`, `t.xs[…]! * sq[…]! ≤ t.bms[b]!`, for `b < 127`, `j < 32`,
with no index side condition). Your `TabFacts` (as built, 19:05) does not yet have these fields. Once it does,
`tail_sound` is two lines: build `TailTab sq t` from `TabFacts sq t` (`getElem!_pos` turns your `t.xs[i]` into
`t.xs[i]!`), then `exact tail_sound_tab …`. Out of `N12` the proof uses only `pos`, `Z0big` (for `0 < Z₀`), `A1`,
`V3`. Ingredients: `out_le` (built, `R6Split`), `coef_abs_le`, `int_tail`, `tele_sum` (`R6Trap`), your
`sum_le_list`, `sqOKAux_sound`, `qv_add`, `qv_mul`, `qle_iff`, `Z0N_eq`, `forceQ_eq`.

**FOR BUILDER F (round 7, general scale):** the core lemma does not depend on M at all:

    theorem tail_core (sq) (r : Row69) (tx ty : Tab69) (fx : TailTab sq tx) (fy : TailTab sq ty)
        (hsq : sqOK sq = true) (hm : tabsMatch tx ty r = true)
        (hwd : 0 < r.wd) (hhd : 0 < r.hd) (hhn : 0 < r.hn) (hpd : 0 < r.pd) (hcd : 0 < r.cd) (hcn : 0 < r.cn)
        (Z₀ : ℕ) (hZ0 : 0 < Z₀)
        (hA1 : (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) ≤ (r.A1 : ℝ) / (D : ℕ))
        (hV3 : ((32 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (r.V3 : ℝ) / (D : ℕ))
        (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
        ∀ {Z : ℕ} {R : ℤ}, Z₀ ≤ Z → IsCoprime R (Z : ℤ) → outEx (decP r) (Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ)

Z₀ enters ONLY through `0 < Z₀` and the two root certificates `A1`, `V3` at that Z₀ (no size fact). For `budgetM`
use `Z₀ := Z0M Mc r` with your `N12M Mc`'s `A1`, `V3`, `pos` and `0 < Z0M Mc r`.

**pp69:** see the next item (`PPFacts`, `pp69_facts`), M-independent.

**FOR BUILDERS C AND D (`pp69`): DONE 18:29 UTC.** `R6Check69P.lean` (no Mathlib; `PP.ppOK`) and
`R6Check69SoundP.lean` (imports `R6Check69P`, `R6EncSound`, `R6LedgerDefs`, `R6Data69`): in namespace `F12S.R6.C69`
exactly your text `structure PPFacts (pp)` (fields `nodup`, `mem`, `minFac`, `log`) and
`theorem pp69_facts : PPFacts pp69` (from `PP.pp69_ok : PP.ppOK C69.pp69 = true` by `decide +kernel`); also
`PP.pp_sum pp h f : ∑ q ∈ (Icc 2 Qmax).filter (IsPrimePow ∧ ¬5∣·), f q = ((pp.map Prod.fst).map f).sum`.

**FOR BUILDER A (M3 assembly, `lines_cover`):** in `R6LinesCover` (namespace `F12S.R6.LC`):

    theorem lines_cover_of_survData (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69)
        (hrs : rs.map survData = survData69) :
        LinesCoverProp (rs.map fun r => (C69.decode pp r, r.surv)) L4.lines69

`LinesCoverProp rows lines` is word for word the field `lines_cover` of your `Ledger69'` (`R6Final.lean` l. 22–25,
with the guard `1 ≤ e.1.cap D`), so the field is this theorem by `exact` (or `Iff.rfl`/one `simpa`). With D's rows
term `rows69 : List C69.Row69` (leg 12, not yet built) and D's prime-power list `pp69`, the one remaining line is
`hrs : rows69.map survData = survData69 := by decide +kernel` (or `rfl`), provided D's ledger rows are
`rows69.map fun r => (C69.decode pp69 r, r.surv)`. General form: `cover_sound pp rs ls : coverOK ls rs = true →
LinesCoverProp (rs.map …) (ls.map L4.decode)`; `lines69_eq : L4.lines69 = lines69E.map L4.decode`.

**FOR THE DESIGNER (round 7):** measured cost of one fixed-line retest = 19.7 s kernel for 4 × 4,096 + 128 = 16,512
coefficient enclosures plus certificate loops, i.e. **≈ 1.2 ms per coefficient term in a real checker** (the pilot's
0.39–0.44 ms is the bare term); 4 retests per file = 85 s wall, 7.9 GB peak (6.5 GB of it the Mathlib import).

**`lines_cover` checker: first STOPPED (17:44 UTC), then DONE after the director's repair (guard `1 ≤ cap`), see the leg entry below.** Original finding: Field text used: builder
A's, `src/R6Final.lean` l. 22–25 (A's adds `1 ≤ N` and a third disjunct `g = 4 ∧ d = 4 ∧ Q = 4 ∧ t = 8` to the
brief's text; A's wins). Data: builder D's generator output `~/research/f12s-r6/gen-d/out/rows.json` on eventeo
(199 rows, sha256 `e0d7290c665da97a…`, 16:29:58 UTC); count by our `gen/linescover.py` (sha256 `635c4680bf157cf7`).
- **Three survivors are not of the form (1, −N):** row 98 (g,d,Q,t) = (8,8,8,8) survivor (2, −1); row 130 =
  (9,9,8,3) survivor (4, −1); row 188 = (9,27,8,3) survivor (4, −1). All three have cap 0. The field's
  `∃ N, 1 ≤ N ∧ D = (1, −N)` is false for them, so `lines_cover` is false on these rows as generated.
- Everything else agrees: 23 rows with survivors (D lists cap-0 survivors too; referee A skips them), 34 pairs
  (survivor, 1 ≤ r ≤ cap) = 22 retests (each of the 22 matches exactly one pair, none unused) + 8 diagonal
  (g = 4, Q ∈ {3,4}, t = 2Q, N = 1, r ≤ 2: rows (4,4,3,6), (4,4,4,8), (4,8,3,6), (4,8,4,8), r = 1, 2) + 4 parity
  ((4,4,4,8), r = 3–6, A's third disjunct). Caps on the lines with retests: 3, 9, 6 [(4,4,4,8)], 2, 9, 4, 1.
- Not adjusted. Possible repairs (the director's choice, not mine): weaken the field's first clause to survivors with
  `1 ≤ cap D` (e.g. `∀ D ∈ e.2, 1 ≤ e.1.cap D → ∃ N, …`), or have the generator omit cap-0 survivors (if `Row.OK`
  allows it), or allow any primitive (L, −N) when cap = 0.


**`R6LayerDefs`: DONE** (2026-12-23 16:18:29 UTC, exit 0, 4.5 s, 6,518 MB): `src/R6LayerDefs.lean`, 71 lines, sha256
`34bebd951e4b5769112c4fe02a30e6b9f5fb274a046aa85122bc4bd97658b07c`, imports `R6Base` only. Contents, verbatim from
`sketch/round6/R6Layer.lean` (checked by script: every block occurs in the sketch): `Par`, `SideOK`, `wt`, `alpha`,
`clip`, `axisEx`, `boxEx`, `outEx`, `lineEx`, `fP`, `boxDirs`, `blockMaxSum`. No theorem.

**Proposed change (leg 7), E3 `joint` and E4 `box_le`:** both false when `θ < 0` at `I = 0` (then `boxDirs 0`
is empty and, with `Qmax = 0`, every hypothesis is vacuous: the left sides are 0, the right sides `θ·log₂Z₀ < 0`).
Proved as `joint'`, `box_le'` with the one added hypothesis `(hθ : 0 ≤ θ)` after `H` (script check: identical to the
frozen statements otherwise). For `I ≥ 1` it follows from `hC` (the direction (1, 1) is in the box); the checker can
also test `0 ≤ θ` directly.

**Proposed change (leg 6), D4 `axis_le`:** false as stated when `P.p < 0` or `P.w < 0` (the axis weights are
`|coef p c 0| = |p|`, `|coef w h 0| = |w|`, but the right side multiplies by `P.p`, `P.w`; with p = w = −1/2 and
s = −1 the left side is positive, the right side negative). Proved as `axis_le'` with two added hypotheses
`(hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)` (both follow from `SideOK`: 0 < h ≤ w, 0 < c ≤ p).


## Leg 16 preparation (round 6): DONE as a draft (17:52 UTC), nothing applied to `F12S/conj12s/`

- `gen/gen_remaining12.py` (ours): `Remaining12` = the 19 field blocks of `Remaining11` other than `c12_69`, verbatim
  (token check against the source), `remaining11_of_remaining12 (R) (h69 : F12S.R6.Field69)`,
  `remaining12_of_remaining11`, `conj12_of_remaining12 (R) (h69)`. Outputs: `pkg/F12S/Remaining12.lean` (package
  draft, `import R6Base`) and the test copy `src/R6Remaining12.lean`: compiled exit 0, 4.7 s, 6.6 GB (17:51:57 UTC).
  At M2 the field is `c12_69_of_ledger' hL` (builder A, not yet in `R6Final`); at M3 `hL` is the kernel ledger.
- `gen/gen_build_all.py` → `pkg/build-all.sh` (draft, `bash -n` ok, not run): the package script with the 49 round-6
  modules inserted after `F12S.Remaining11` in import order, compiled from a folder `R6/` as flat modules, then
  `F12S.Remaining12`. **Proposal (deviation from the design's `F12S/R6/*.lean` names):** copy the files
  unmodified into `R6/` as flat modules (as `Lumen/`, `Generated/`), so no import is renamed and every sha256 stays
  that of `r6-work/src/`; the audit compares hashes. The module list must be regenerated at leg 16 proper (legs 12,
  13, 15 still change).
- `pkg/README-R6-draft.md`: the README sentences ("`c12_69` is replaced by its numeric ledger"; "a Lean check of the
  assembly, not a Lean proof of conjecture 12"; 19 hypotheses plus the ledger until M3 and the audit).

## Leg 14, `lines_cover`: `R6LinesCover`, `R6CheckLinesCover` — DONE (17:48 UTC)

| file | lines | sha256 (16) | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6LinesCover.lean` (imports `R6Check69SoundA`, `R6Lines69`) | 350 | `2ddf90f754ef9e1a` | 0 | 6.8 s (17:48:18) | 6,563 MB |
| `src/R6CheckLinesCover.lean` | 9 | `391e055d1fafbf27` | 0 | 4.3 s (17:49:54) | 6,510 MB |
| `gen/linescover.py` (count + `--lean` table) | — | `4c58fc538ae2cab3` | — | — | — |
| `gen/linescover.out` (its output: the evidence) | — | `efb68e4064580b3a` | | | |
| `gen/survData69.lean` (generated table, pasted into `R6LinesCover`) | — | `4afe3a75ef8b5793` | | | |

- Axioms: `cover_sound`, `lines_cover_of_survData`: propext, Classical.choice, Quot.sound; the kernel run
  `survData69_ok : coverOKs lines69E survData69 = true` (`decide +kernel`, well under a second) uses none.
- The checker tests the count's partition: cap 0 → nothing; else `(1, −N)`, `N ≥ 1`, and each `1 ≤ r ≤ cap` is
  a retest of `lines69`, or a g = 4 diagonal (Q ∈ {3,4}, t = 2Q, N = 1, r ≤ 2), or the row (4,4,4,8).
- `linescover.out` still prints the three cap-0 survivors (rows 98, 130, 188) under "BAD: form": with the guard they
  impose nothing; the Lean checker exempts them by `cap == 0`.
- What remains: the link `rows69.map survData = survData69` to builder D's Lean rows (not yet generated).

## Leg 14, lines half: `R6CheckLine`, `R6CheckLineSound`, `gen/genlines.py`, `R6Lines69*` — DONE

All compiled on eventeo with `compile.sh` (exit 0; times from inside the lock, 2026-12-23 UTC):

| file | lines | sha256 (16) | wall | peak RSS |
|---|---:|---|---:|---:|
| `src/R6CheckLine.lean` (imports `R6Enc` only; Mathlib-free) | 135 | `08f29e3c9ab619cc` | 0.6 s | 480 MB |
| `src/R6CheckLineSound.lean` (imports `R6CheckLine`, `R6EncSound`, `R6LedgerDefs`) | 456 | `81730f134f4c3e2d` | 37.5 s (17:22:57) | 6.7 GB |
| `src/R6Lines69_0.lean` (`sq69` + retests 0–3) | 58 | `6d5c2a1bbfdb1fc4` | 89.0 s (17:24:48) | 7,904 MB |
| `src/R6Lines69_1 … _4.lean` (retests 4–7, 8–11, 12–15, 16–19) | 55 each | `c2100f1f…`, `772b4736…`, `9de76235…`, `b9dabaf8…` | 82–87 s each | 7.8 GB |
| `src/R6Lines69_5.lean` (retests 20–21) | 35 | `2baf04c5ac6654c8` | 41.3 s | 7.4 GB |
| `src/R6Lines69.lean` (`lines69`, `lines69_ok`) | 27 | `e157bc3a70667d20` | 4.4 s (17:41:25) | 6.5 GB |
| `src/R6CheckLines69.lean` (axioms) | 8 | `a3e0729929fc979a` | 4.3 s | 6.5 GB |
| `gen/genlines.py` (run on eventeo, `nice -n 10`, one process) | 192 | `2ae4cb787ad1d0bb` | seconds | — |

- **Interface for leg 15 (`R6Final`):** namespace `F12S.R6.L4`; `lines69 : List Line4` (the 22 decoded retests) and
  `lines69_ok : ∀ l ∈ lines69, l.OK`. Soundness: `line_ok_of_check (sq : List ℕ) (e : Line69)
  (hs : SideOK e.g e.Q e.t (decode e).P) (h : checkLine sq e = true) : (decode e).OK`. Axioms of
  `line_ok_of_check`, `ln3_check`, `lines69_ok`: propext, Classical.choice, Quot.sound only (no `ofReduceBool`,
  no `trustCompiler`).
- **The 22 retests** (from referee A's `ledger.py`, PG §4's table AG of parameters): (3,3,1,9) line (1,−3) r = 1–3;
  (4,4,3,6) r = 3–9; (4,4,6,12) r = 1–2; (4,8,3,6) r = 3–9; (4,8,4,8) r = 3–4; (4,8,6,12) r = 1 (all on (1,−1)
  except the first). (4,4,4,8) is excluded by A8; r = 1, 2 on (4,4,3,6), (4,8,3,6), (4,8,4,8) are the kept survivors.
- **Measured:** one retest 19.7 s of kernel type checking (profiler, retest 3), about 4× the design's 5 s
  estimate (4 × 4,096 coefficient enclosures + 128, plus the certificate loops); 4 retests per file ≈ 85 s,
  7.9 GB peak (6.5 GB of it the Mathlib import). **Smallest margin:** retest 3, (4,4,3,6) r = 3: 2.660·10⁻³
  (float estimate of the exact expression, `genlines.py --margins`; our enclosures lose < 10⁻¹²), as in the record.
- **Checker design:** everything `Nat` on the grid D = 2⁶⁴ except the final comparison, done in core `Rat` (exact);
  √ by generator certificates (`sq_j`, `cJ`, `cI`, `gk_k`), the ceiling by a certificate `K ≥ N(w + h)`;
  `SideOK` is not in the checker: it is a hypothesis of `line_ok_of_check` and proved per retest by
  `norm_num [decode, SideOK, lnI]`. Own small helpers (`forceN`, `lenL`, …) in `F12S.R6.L4`, following builder D's
  conventions but not importing D's in-progress `R6Check69` (so a change there cannot break leg 14).
- **Deviations:** (1) the generated data are split into `R6Lines69_0 … _5` plus the aggregator `R6Lines69` (each
  compile under two minutes); (2) the axiom check file is `R6CheckLines69` (the name `R6CheckLine` is the checker,
  as the coordinator named it); (3) `line_ok_of_check` takes `SideOK` as a hypothesis (above). No frozen statement
  touched. Note for later legs: a lemma whose conclusion is `_ < max _ _` did not unify with `Line4.OK`'s last
  conjunct (whnf ran into `Real` internals); going through `lt_max_iff` first works (`final_or`).

## Leg 7: `R6Joint` (E1–E4) — DONE

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Joint.lean` (imports `R6Costs`) | 616 | `1ba51591ec779bbc3c994e7bb3cc27fb58991a046a5bc179d4d4c58f75c957ec` | 0 | 14.1 s (16:34:33–16:34:47 UTC) | 6,660 MB |
| `src/R6CheckJoint.lean` | 8 | `9e0da7b02ff9f6cd77ed4beebb46d04245e48e6939879ca4316b1ae1b973df4c` | 0 | 4.4 s (16:35:01 UTC) | 6,513 MB |

- `chord`, `clipped_dir`: verbatim (script check). E3, E4 as `joint'`, `box_le'` (+ `0 ≤ θ`, see top). Axioms: the
  standard three. No `sorry`.
- Exported helpers: `conv_term` (convexity of max(0, b·2^{t/2} − s) along a chord), `coef_abs_natAbs`,
  `rpow_quarter_pow4`, `rpow_negquarter_pow4`, `box_class_unique` (two box directions with q ∣ L + nR, q > 2I², are
  equal), `boxF` (the summand of `boxEx`), `boxF_neg`, `boxEx_half` (boxEx = 2·Σ over i > 0, j ≠ 0),
  `half_eq_dirs` (that half = Σ over `boxDirs I` and k ≤ min(I/L, I/|n|) of the multiples k·(L, n)).
- Proof notes: E1 by the weighted AM–GM on 2^{λU/2}; E2: α ≤ √(k·G/Z) (from `den_multiple`) ≤ √(k/Z₀)·2^{t_P/2}
  ⇔ (z − a)(z − z₀) ≥ 0 in log₂, and clip = √(k/Z₀)·2^{U_P/2} (fourth powers equal); E3 by the von Mangoldt identity
  Σ_{q ∣ G} Λ(q) = log G (`ArithmeticFunction.vonMangoldt_sum`), the swap Σ_P Σ_{q ∣ Z} = Σ_{q ∣ Z} Σ_P, H_q for
  q ≤ Qmax and at most one direction per class above Qmax (determinant, |Ln′ − L′n| ≤ 2I²); E4 by the reindexing
  above, then `clipped_dir`, `chord` (with `Ulo ≤ U_P`) and `joint'`.

## Leg 6: `R6Costs` (D1, D2, D4, F1, G2, G3) — DONE

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Costs.lean` (imports `R6Trap`, `R6Arith`, `R6LayerDefs`) | 510 | `67980a065b77143822f2067ae0558d5676f4b1cd1d325320383d2ac60d1a3d44` | 0 | 25.1 s (16:23:10–16:23:35 UTC) | 6,660 MB |
| `src/R6CheckCosts.lean` | 11 | `7755253eca0f44ef56d6ea617ed96a90a7ba789f8b6226581cab9103d17a3d30` | 0 | 4.3 s (16:24:14 UTC) | 6,511 MB |

- `rho_split`, `S_mono`, `rank_three`, `far_line`, `line_tail`: statements verbatim (script check). D4 as
  `axis_le'` = the frozen `axis_le` plus `(hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)` (script check: identical
  otherwise); the false `axis_le` itself is not in the file. Axioms: the standard three for all six. No `sorry`.
- Exported helpers (names not in any sketch): `alpha_le_of` (Z₀ ≤ a·r ⇒ 1/√r ≤ √(a/Z₀)), `sqrt_coef_summable`
  (√|j|·|coef w h j| summable), `axis_series_summable`, `coef_abs_le_inv` (|coef w h n| ≤ 1/(π|n|)),
  `sqrt_le_self'`, `hasSum_inv_succ_sq` (Σ 1/(k+1)² = π²/6).
- Proof notes: G2 uses |coef| ≤ 1/(π|m|) on one factor and the inverse-square bound on the other, √K ≤ K and
  Σ 1/K² = π²/6 ≤ 5/3; G3 bounds the terms K ≥ 65 by the telescoping 1/((K−1)K) − 1/(K(K+1)) (tail ≤ D₀/66,560 ≤
  D₀/40,960), via `Real.tsum_le_of_sum_range_le` (no summability needed); F1 via
  g₁g₂g₃ ≤ G₁₂G₁₃G₂₃·lcm(g₁, lcm(g₂, g₃)) and 4d₁d₂ ≤ (d₁ + d₂)²; D1 by the two branches of `rho`; D2 by
  √m(fM − 1) ≤ √M(fm − 1) ⇔ (√m − √M)(1 + f√m√M) ≥ 0.

## Leg 4: `R6Enc`, `R6EncSound` (numeric enclosures) — DONE

Compiled on eventeo `~/research/f12s-r6/` with `compile.sh` (no `ulimit`, so no `-j1` needed), times from inside the lock:

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Enc.lean` (no imports, Mathlib-free) | 121 | `a57b239e4734965f63e88b0ef02b26b976b901b3a453e888620e6f25955c712b` | 0 | 0.4 s (16:07:55 UTC) | 468 MB |
| `src/R6EncSound.lean` (imports `R6Enc`, `R6Base`) | 556 | `36d3f7f7ecef189f46097bdf7460da5fe8c0e3727b280afa58662ab61dd3fcfd` | 0 | 8.3 s (16:08:35–16:08:43 UTC) | 6,615 MB |
| `src/R6CheckEnc.lean` | 44 | `180cd3a308c89fd8fcd37974200f0a36f6b673bf6d34ecb4999cf1086ce40342` | 0 | 6.3 s (16:08:47–16:08:54 UTC) | 6,656 MB |

- Namespace `F12S.R6.Enc` (not `F12S.R6`, to keep `D`, `cdiv`, `S` apart from the package's `F12S.cdiv` and from
  later leg names). Source headers name each pilot file taken over and its sha256.
- **Checker (`R6Enc`)**: `D = 2^64`, `piLoN piHiN piDen`, `cdiv`, `redN`, `xLo`, `xHi`, `pe8 pe10 po sden`, `sinHiX`,
  `absSinHiN`, `absSinHi`, `sumS`, `sumB`, `coefU` (= the pilot's `coefHi`), `checkS`, `checkB`, `rootLoOK`,
  `rootHiOK`, `rootLoOKQ`, `rootHiOKQ`, `logUpOK`, `logLoOK`, `allS`. **Dropped** from the pilot: the lower sine
  (`sinLoX`, `absSinLoN`, `absSinLo`; design §3.2: no sine lower bound needed) and every in-kernel candidate
  function (`force`, `rootNewton`, `rootFloor`, `rootLo`, `rootHi`, `logLo`, `logUp`): roots and logs come from the
  generator as certificates.
- **Soundness (`R6EncSound`)**: `pi_lo`, `pi_hi`; `sin_le_taylor`; `sinHiX_sound`; `absSinHiN_sound`,
  `absSinHi_sound`, `absSinHi_rat` (|sin πq| ≤ absSinHi q.num q.den / D); `coefU_le` (j : ℕ, j > 0, `coefR`);
  `coefU_sound` (n : ℤ ≠ 0, the expression of `coef`); **`coef_abs_le_coefU`**: `|coef (wn/wd) (hn/hd) n| ≤
  coefU wn wd hn hd |n| / D²` against `F12S.R6.coef` (new); `checkS_sound`, `checkB_sound`, `sumS_eq`, `sumB_eq`;
  `rootLoOK_sound`, `rootHiOK_sound`, `rootLoOKQ_sound`, `rootHiOKQ_sound` (k-th roots as `rpow (k:ℝ)⁻¹`, k = 2, 4, 6
  by argument), `sqrtLo_sound`, `sqrtHi_sound`, `sqrtLoQ_sound`, `sqrtHiQ_sound` (new: rational certificates for √),
  `logUpOK_sound`, `logLoOK_sound` (log₂ with certificate a/m), `allS_sound`.
- Axioms (R6CheckEnc): all ⊆ {propext, Classical.choice, Quot.sound}; no `Lean.ofReduceBool`, no
  `Lean.trustCompiler`. No `sorry`/`native_decide`/forbidden keyword.
- **Measured row** (`row4096` in `R6CheckEnc`, through my files): Σ_{j=1}^{4096} |sin(πj/7)|·|sin(3πj/1024)| /
  (π²·(3/1024)·j²) ≤ 1206/1000, by `checkS_sound … (by decide +kernel)`: **kernel type checking 1.56 s**
  (profiler), i.e. 0.38 ms per coefficient term (pilot: 0.39–0.44 ms); whole file 6.3 s wall, peak 6,656 MB (of which
  ≈ 6.5 GB is the Mathlib import via `R6Base`).
- **Second reading of the pilot's proofs**: I read `EvalDefs.lean`, `EvalSin.lean`, `EvalAbs.lean`, `EvalSum.lean`,
  `EvalRoot.lean` in full. Statements checked against their meaning: the Taylor sandwich S₁₀ ≤ sin ≤ S₁₁ on [0, 2]
  (alternating series, terms antitone since x² ≤ 6 ≤ (2i+2)(2i+3)); the integer polynomials are tied to S₁₁ by
  `S11_eq` (proved, so the 21!/(2i+1)!·D^(20−2i) coefficients are checked by Lean, not trusted); the reduction
  a mod b and b − r keeps x = πm/b ∈ [0, π/2] ⊂ [0, 2]; π from Mathlib's 20 digits with strict bounds; `coefU`
  rounds every step upward (cdiv, upper sines, π lower in the denominator); the certificate checks are exact
  integer inequalities; `logLoOK_sound` needs no p > 0 (a false check otherwise). No defect found, no hidden
  hypothesis. Changes in the take-over: only the deletions above (upper halves kept), renames, and the new bridge.
- Leg 6 not started: at 16:08:59 UTC `NOTES-A.md` says leg 1 "in progress" (only `R6Base` recorded as done), although
  `build/R6Trap.olean` exists (11:08 local); per the coordinator's instruction I hand back after leg 4.

## Leg 2: `R6Arith` (A1–A9) — DONE

Compiled on eventeo `~/research/f12s-r6/` with `compile.sh` (times from inside the lock):

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Arith.lean` | 421 | `7e05ce34753027e270ab75e061130b48e5c149ba74fb3f7a3e0d9a119ca08c4c` | 0 | 7.2 s (16:04:27–16:04:35 UTC) | 6,630 MB |
| `src/R6CheckArith.lean` | 14 | `70a97ecd86276913e3608cb590ec7f7c1118093f83d6e5bb0b2036a4fa4201fc` | 0 | 4.3 s (16:04:46–16:04:50 UTC) | 6,509 MB |

- Imports: `R6Base`, `Arc` (for `Lumen.Address.long`, the bound g ≤ 10 used in A9), `Denominator`
  (`Lumen.Projection.den`). The design's leg table names `F12S.Defs` and `Lumen/Denominator` only; `Arc` is added for
  A9 (the design's §2.2 cites XII15 Lemma B for A9, which is `long`). Module names are flat (`Arc`, `Denominator`).
- Statements A1 `step_dvd`, A2 `e_bounds`, A3 `den_eq`, A4 `R_unit`, `axis_den`, A5 `det_dvd'`, A6 `den_multiple`,
  A7 `elim5`, A8 `no_4_4_4_8`, A9 `gd_rows`: verbatim from `sketch/round6/R6Defs.lean` (checked by a script comparing
  the whitespace-normalised statement text: all ten identical). No `sorry`, no forbidden keyword.
- Axioms (R6CheckArith): all ten ⊆ {propext, Classical.choice, Quot.sound}; `den_eq`, `det_dvd'`, `den_multiple`
  use only propext, Quot.sound.
- Public helpers in the file (namespace `F12S.R6`), usable by later legs: `div_gcd_mul` (m/gcd(m,ab) =
  (m/gcd(m,a))/gcd(m/gcd(m,a), b)), `igcd` (Int.gcd ↑Z b = Nat.gcd Z |b|, rfl), `g_pos`, `g_dvd_e`, `Z_mul_e`,
  `Z_pos`, `x2_eq` (x² = g·y), `rel_cancel` (Q·(x·y) = mA + u), `Z_dvd_r_mul` (Z ∣ r(i,j)·(i + jR)),
  `le_abs_mul_div`.
- Proof notes: A4 by an explicit Bezout witness (y, f·c) with x² = g·y, e = g·f, g − Rx² = m·c; A7 shows
  m ∣ R³u² − gQ² first (explicit witness, `linear_combination`), then H₀ = gcd(Z, L + nR); A9 by `interval_cases`
  on g ≤ 10 and d ∣ g² with g ∣ d. Several hypotheses of the frozen statements are unused (linter silenced
  with `set_option linter.unusedVariables false`): superfluous, not wrong, so no change proposed.
- Deviations: none in statements. Private copies: none. Added hypotheses: none.
- Lemma names differing from older Mathlib, for later legs: `Nat.gcd_mul_dvd_mul_gcd` does not exist here (use the
  GCDMonoid `gcd_mul_dvd_mul_gcd`); `Int.natAbs_ofNat` does not exist (use `Int.natAbs_natCast`).

Leg 4 readiness: the pilot's `e0-work/NOTES-E0.md` has its "## Interface" section and a final compile (16:00–16:02
UTC); leg 4 can start from `e0-work/src/` as it stands.
