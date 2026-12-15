# conj12b: hand-over notes (package of line F12B)

Integration repository: `~/research/leanc/conj12b/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only). Library `F12B`, nineteen modules. Authority for every definition and statement:
`F12B/BLUEPRINT-F12B.md` (Appendix C lists every statement, module by module; §9 gives the marks and the route for
each lemma; §4–§6 the paper proofs; §7 the departures from the written proof; §10 the risks; Appendix A the
pitfalls). Skeleton S0: commit `0a3173c`, every module exit 0 (2026-12-14 23:11 UTC), 132 statements, 123 with
`sorry`, 9 proved in the skeleton besides the contributor's own (`LumenChain`, `LumenLift`: no `sorry`): among them
`conj12_large`, `conj12_above`, `core` in `Main` (derived from the other statements), `force_relation` in `Freq`,
`tworun_len` in `TwoRun`, `big_of_numeral` in `Scale`.

Target (`Check.lean` ascribes it verbatim):

```lean
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

## Layout and building

- `lakefile.toml`: package `conj12b`; requires mathlib `v4.36.0`, the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`), and two finished packages by path:
  `../weyl-top` (library `WeylTop`) and `../conj12p` (library `F12`). `.lake/packages` is a directory of absolute
  links into finished packages. **Never `lake update`, never `lake exe cache get`, never build or touch
  `../weyl-top` or `../conj12p`.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 1500 lake build F12B.<Module>`
  (about 26 s per module with `sorry`, more when the machine is busy).
- All modules in order, one Lean process at a time: `./build.sh <logname>` (in a clone, edit its `cd` line first).
  `Check.lean` ascribes the final theorem to its target statement and prints the axioms:
  `lake env lean Check.lean`.
- **The numeral `10 ^ (10 ^ 9)`** occurs in `Scale` and `Main` only; nothing may evaluate it (blueprint §3,
  Appendix A.1).

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj12b c12b-r && mkdir -p c12b-r/.lake && ln -s ../../conj12b/.lake/packages c12b-r/.lake/packages
```

Hand-in: `F12B/BRIEF-LEG.md`.

## Legs and their statements (this table and the blueprint's §9 are the authority, not the launch message)

| leg | statements (every one is a `sorry` of the skeleton) | status |
|---|---|---|
| FOURIER | all 19 of `Fourier`; all 5 of `Tail` | **done** (FR, `9d556eb`, merged `7c0ac1f`): all 24 proved, no statement changed; `sorryAx` only in `spaced_sum`, through `harm_le` (`Scale`) |
| BINS | all 9 of `Bins`; both of `Shift` | **done** (BN, merge `86707a4`) |
| LINEAR | all 6 of `Linear`; all 3 of `Drift` | **done** (LE, 2026-12-14): all 9 proved; `sorryAx` only through `harm_le`, `LL_mono` (Scale) and `linLab_expand`, `binc_norm_le_one`, `binc_env` (Bins) |
| FREQ | the 4 of `Freq`: `bdig_lt`, `qsum_expand`, `bin_weyl`, `freq_lemma` | **done** (FQ, `6527c22`, merged `58e661f`): all 4 proved, no statement changed; `Freq` has no `sorry` |
| BINARY-A | in `Binary`: `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist` | **done** (BA, `cf2e813`): all 5 proved, no statement changed; `sorryAx` only in the three lifts, through `freq_lemma` (`Freq`) |
| BINARY-B | in `Binary`: `chain_fourier`, `smooth_idem`, `binary_obstruction` | **done** (BB, `fced783`, integration merge `c1a8585`): all 3 proved, no statement changed; `chain_fourier`, `smooth_idem` standard axioms; `binary_obstruction` `sorryAx` only through `big_mode`, `lifts_exist` (BINARY-A, at hand-in time) |
| DIGITS | all 8 of `Junctions`; in `TwoRun`: `tworun_exp2`, `tworun_exp3`, `jz2_abs`, `jz3_abs`, `sq_dig`, `cube_dig`, `sLab_zero_phase`, `qLab_zero_phase` | **done** (DJ, 2026-12-14): all 16 proved, three standard axioms, no statement changed |
| XVALS | in `TwoRun`: `X2_top`, `X2_bot`, `X3_top`, `X3_bot`, `X3_mid_lo`, `X3_mid_hi`, `X3_gap_hi1`, `X3_gap_hi2`, `X3_gap_lo1`, `X3_gap_lo2`, `X3_form`; in `Blocks`: `blk_const`, `blk_free`, `blk_interval`, `blk_disjoint`, `blk_cover`, `end_hi`, `end_lo`, `mid_blocks`, `short_blocks_hi`, `short_blocks_lo` | **done** (XV, merge `c288096`): all 21 proved, three standard axioms, no `sorryAx`, no statement changed |
| LINFORM | in `Blocks`: `sLab_linear`, `qLab_linear`, `gcd_step`, `nice_sum`, `nice_extreme` | **done** (LF, `e38f13c`): all 5 proved, standard axioms only, no statement changed |
| DECOMP | all 4 of `Decomp` | **done (DC)**: all 4 proved, no statement changed, no hypothesis added |
| SHORT | all 4 of `Short`; the 10 of `Scale` | **done** (SH, `a9fd11b`, merged `de27e0c`): all 14 proved, no statement changed; `Scale` on standard axioms; `Short`: `gcd_cube_le` standard, the other three `sorryAx` only through other legs' lemmas |
| LONG | all 7 of `Long` | **done** (LG, `7edb18d`, merged `056300c`): all 7 proved, no statement changed, no hypothesis added; `mixed_gcd`, `mixed_ne` standard axioms; the other five `sorryAx` at the hand-in only through the four statements of `Decomp` |

Shared modules: `Binary` (BINARY-A, BINARY-B), `TwoRun` (DIGITS, XVALS), `Blocks` (XVALS, LINFORM): each leg
touches only its own lemmas and puts its auxiliary lemmas immediately above the lemma they serve, so that the
hand-ins merge.

## For the director

(nothing yet)

## Corrections from the referee's pass on §5.5–§6

The referee's report is `F12B/REFEREE.md` (finished 2026-12-14 23:40 UTC; scripts and outputs `F12B/referee/`).
**Verdict: no statement is wrong.** All 47 statements of `Scale`, `Tail`, `Drift`, `Freq`, `Binary`, `Decomp`,
`Short`, `Long` are sound as stated; every ledger exponent recomputed exactly; `Main`'s split matches `short_case`
and `long_case`. **What a leg needs from it (no statement changes):**

1. **`linLab_card`** (`Linear`, leg LINEAR): the blueprint's proof "three disjoint pairs (i, i + period)" fails for
   period P ∈ {1, 2}. Use pigeonhole instead: by `linLab_period` the labels take at most P = m/gcd(s, m) values;
   the at least N − 2 indices outside Z have pairwise different labels, so N − 2 ≤ P. The statement is true.
2. **`freq_lemma`, Step 5** (leg FREQ): the strict inequality 4G²A⁵ < m needs A ≥ 2: first derive A > 48Λ from
   `hE` together with ‖qsum‖ ≤ N ≤ m < m + 1; the bound |p| ≤ 2GA⁵ uses m ≥ 4, which comes from `hbig`.
3. **`nice_decomp`** (leg DECOMP), a hint: define the removed linear positions as those with digit = label; the
   exceptions are then exactly the positions with digit ≠ label, which forces digit = b − 1 and label = 0, so there
   is at most one, and the ℓ¹ identity (a) of §6.2 needs no separate zero-phase bookkeeping.
4. Without effect on any statement: §5.2 says Σ|binc| ≤ 2Λ(M) − 1 while `sum_binc_le` states ≤ 2·LL M (§5.5 uses
   the latter); the size condition "T⁴⁶⁹⁹" of §6.5 occurs nowhere (the real one is 121·T⁴⁶²⁴ < m); the 64 in
   `X3_form`/`form_relation` is generous (the true maximum is 32).

## Hand-over sections

(one per runner, newest last)

### LF (leg LINFORM), 2026-12-14

- Commit `e38f13c` (clone `c12b-lf`), handed in; `./build.sh handin-lf`: all 19 modules exit 0. Only
  `F12B/Blocks.lean` changed (+206 lines); the 10 XVALS lemmas there are untouched (still `sorry`).
- Proved: `sLab_linear`, `qLab_linear`, `gcd_step`, `nice_sum`, `nice_extreme`. `#print axioms`: `propext`,
  `Classical.choice`, `Quot.sound` (`gcd_step`: `propext`, `Quot.sound`); no `sorryAx`.
- Auxiliary lemmas (prefix `lf_`, each just above the lemma it serves): `lf_lab_div` ((m+1)(r+MN)/(mM) = N + [mM ≤
  (m+1)r + MN] for r < M, N < m: the common digit computation of squares (M = m) and cubes (M = m²)),
  `lf_bdig_of` (`bdig (m+1) p Y` from m^p ∣ Y − (ρ + MN)), `lf_prog_dvd` (m ∣ A + iD − ((A mod m) + (D mod m)·i) mod m),
  `lf_two_choose` (2·C(n,2) = n(n−1) in ℤ), `lf_parts` (injectivity and disjointness from `NiceDig`).
- Witnesses as in blueprint §4.4. Cubes: with q·X = m·w, qY(k₀+qi) = qY(k₀) + m²·i·D + m³·w·q·C(i,2),
  D = βq + Xk₀q + X·C(q,2) − w (one `linear_combination`); B = ⌊qY(k₀)/m²⌋ mod m, s = D mod m,
  y₀ = ⌈(m³ − (m+1)ρ₀)/m²⌉ written as `(m*m^2 - (m+1)*ρ + m^2 - 1) / m^2`.
- Unused hypotheses (statements left as they are): `hq : 1 ≤ q` in `qLab_linear`, `hb` in `nice_extreme`.

### DJ (leg DIGITS, 2026-12-14)

Clone `~/research/leanc/c12b-dj`; commits `a82cb85` (Junctions), `ce87b98` (TwoRun), merged with `e38f13c`.
**All 16 statements of the leg proved, no statement or definition changed, no hypothesis added**;
`#print axioms` of each: `propext`, `Classical.choice`, `Quot.sound` (or a subset). `Junctions` has no `sorry`;
in `TwoRun` only the eleven XVALS lemmas remain `sorry`.

- Auxiliary lemmas (in `Junctions`, each above the lemma it serves): `choose_shift` (C(k+j,2) = C(j,2) +
  (k+j−1)k − C(k,2) over ℤ, from `F12.choose_two_mul_two`), `Zlo_mul_bound` (|Zlo|·b^q ≤ Σ|z|·b^k, avoids the
  natural subtraction of `Zlo_bound`), `two_m_pow_lt` ((2(b−1))^p < b^(p+1), p = 2, 3, b ≥ 3).
- `sq_dig`/`cube_dig` derive `m ∣ X` inline (three lines, the argument of `sLab_zero_phase`) because the
  zero-phase lemmas stand below them in `TwoRun`; nothing was moved, so XVALS's region is untouched.
- Patterns that worked: `Zhi_mod_sq/cube` by `simp only [defs, Finset.mul_sum, Finset.sum_mul,
  ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]` (merges everything into one
  sum), then `Finset.dvd_sum`, `split_ifs`, `Nat.exists_eq_add_of_lt` (e = k + j + 1) and `linear_combination`
  against `F12.pow_b_mod_sq/cube` (via `Nat.modEq_iff_dvd`, `push_cast`). Expansions: `Fin.sum_univ_succ`,
  `Matrix.cons_val_*`, `push_cast`, `linear_combination (…) * hT.1`. `jz*_abs`: `abs_mul, abs_pow, abs_neg,
  Nat.abs_cast` then `nlinarith [pow_le_pow_left₀ h0 hd p]` with a + c + |c − a| ≤ 2(b − 1).
- `Niceness.dig` cast to ℤ: `unfold Niceness.dig; push_cast; rfl` gives `↑N / ↑b ^ k % ↑b`.

### LE (leg LINEAR, 2026-12-14)

- **All 9 statements proved, no statement changed, no hypothesis added.** `Linear`: `linLab_lt`, `linLab_period`
  (`propext`, `Quot.sound`), `linLab_card` (three standard axioms), `sum_inv_distInt`, `sum_geom_full`,
  `linear_estimate` (`sorryAx` only through `harm_le`, `LL_mono` of `Scale`, and for `linear_estimate` also
  `linLab_expand`, `binc_norm_le_one`, `binc_env` of `Bins`). `Drift`: `sum_range_classes`, `qY_class`,
  `drift_bound` (three standard axioms; no `sorryAx`).
- Auxiliary lemmas (names are global in `F12B`, later legs must not reuse them): in `Linear`
  `dvd_mul_period`, `linLab_add_period`, `abs_le_distInt_lin` (|x| ≤ ½ ⇒ |x| ≤ ‖x‖), `min_le_distInt`,
  `sum_range_mul_periodic`, `sum_range_mul_coprime` (l ↦ l·a mod M permutes `range M`), `sum_Ico_int_eq`
  (`Ico c (c+n)` in ℤ to `range n`), `sum_range_shift_periodic`; in `Drift` `abs_le_distInt_drift` (same as
  `abs_le_distInt_lin`; `Drift` does not import `Linear`).
- Route as §5.3 with these constants: envelope env(0) = 3, env(j) = 3/|j| (from `binc_env`, 2|j| − 1 ≥ |j|),
  Σ env ≤ 3 + 6Λ ≤ 9Λ (both halves of `sres m` injected into `Icc 1 m`, `harm_le m`); per bin
  Σ_h |G_{h+j}| ≤ (Ng + mΛ) + N ≤ 7mΛ; total 63Λ²m. `sum_geom_full`: g = gcd, M = m/g, a = s/g; each term
  ≤ Fb(l·a mod M) (N at 0, 1/(2‖x/M‖) else, `linear_sum_bound`), periodic in l with period M, then the unit
  permutation. `drift_bound`: classes mod 2R (R = r.toNat), the phase identity by `linear_combination` with
  μ = m⁻¹ and the relation m·μ = 1 as a third hypothesis (no `field_simp`).
- `linear_estimate` needs `set_option maxHeartbeats 1000000 in` (default times out; whole module ≈ 90 s).

### FR (leg FOURIER, 2026-12-14)

- Clone `~/research/leanc/c12b-fr`; commit `9d556eb`, merged as `7c0ac1f`; `./build.sh handin-fr`: all 19 modules
  exit 0 (23:32–23:40 UTC). Only `F12B/Fourier.lean` (+235 net) and `F12B/Tail.lean` (+73 net) changed.
- **All 24 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms`: the 19 of
  `Fourier` on `propext`, `Classical.choice`, `Quot.sound`; in `Tail` the four divisibility lemmas on `propext`,
  `Quot.sound`; `spaced_sum` has `sorryAx` only through `harm_le` (`Scale`, leg SHORT).
- Auxiliary lemmas (global names in `F12B`; later legs must not reuse them): `sum_shift_range` (periodic sum over
  `range M` from any start), `cross_gen` (the coincidence identity for two label families on arbitrary index
  `Finset`s; `cross_count` and `parseval_fsum` are its instances), `sq_norm_cast` (((‖z‖ : ℂ))² = z·conj z),
  `norm_coef_le` (‖coef b h g‖ ≤ b⁻¹ Σ‖g d‖). In `Tail`, `dvd_mul_gcd` now stands first (the other three use it).
- Patterns that worked: ℓ² identities by `Complex.ofReal_injective`, `push_cast`, `simp_rw [sq_norm_cast]`, then
  `map_sum`, `Finset.sum_mul_sum`, `Finset.sum_comm`; `ee x * conj (ee y)` by `ee_mul_conj` with the difference
  written as `((n : ℤ) : ℝ) * h / b` so that `orth_sres` / `F12.sum_ee_full_period` rewrite; "b ∣ x − y with
  0 ≤ x, y < b" by `Int.eq_zero_of_abs_lt_dvd` and `abs_lt`/`omega`; `sum_sres_eq_range` by `Finset.sum_nbij'`
  with `Int.toNat` (omega handles it) and `Int.induction_on` for the shift; `spaced_sum` by splitting at
  ⌊j/D⌋ = 0 and `Finset.sum_image` (its hypothesis is a `Set.InjOn`) into `Icc 1 M`, then `harm_le M`.
- Hand-in: merge `26eee08` in `conj12b`, `logs/handin-le.log` all 19 modules exit 0 (23:58 UTC).
  `linLab_card` was proved by the pigeonhole of the referee's correction 1 (i ↦ i mod P on the ≥ N − 2 indices
  outside Z), not the blueprint's route; it holds for every period, including 1 and 2.

### BA (leg BINARY-A, 2026-12-15)

- Clone `~/research/leanc/c12b-ba`; commit `cf2e813` (merged with master as `fc2e1ea`). Only `F12B/Binary.lean`
  changed (+336 lines), all of it above `chain_fourier`; the three BINARY-B lemmas are untouched.
- **All 5 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms`:
  `big_mode`, `block_of_mode` on `propext`, `Classical.choice`, `Quot.sound`; `lift_fine`, `lift_coarse`,
  `lifts_exist` add `sorryAx` only through `freq_lemma` (leg FREQ).
- Auxiliary lemmas (global names in `F12B`, prefix `ba_`, each above its first user): `ba_LL_pos` (1 ≤ Λ),
  `ba_fsum_zero` (F(0) = |S|), `ba_mul_pow_lt` (c < H, k < n ⇒ c·H^k < H^n: every power comparison of the leg),
  `ba_32H` (32H ≤ H³⁵ for H ≥ 33), `ba_abs_term`, `ba_triple_bound` (the `Rep.triple` integer ≤ 4·P·R³),
  `ba_natAbs_lt` (|x| < m + 1 ⇒ the `natAbs` form `Lumen.Lift` wants).
- Routes as §5.6. `big_mode`: take h₀ maximising ‖F‖ on `(sres b).erase 0` (−1 is in it since b ≥ 2 follows
  from `hmean`), then Σ_{h≠0}‖F‖² = b|S| − |S|² ≤ ‖F(h₀)‖·H·b and 400(b|S| − |S|²) ≥ 19b² (`nlinarith` with
  the product (20|S| − b)(19b − 20|S|)). `block_of_mode`: maximise ‖E_i‖ over Q (Q = ∅ is contradictory).
  `lifts_exist`: `choose` a pair (p, r) for every h, equal to (0, 1) at 0 and off S, the `lift_fine` pair on
  S \ {0}; pairs are triples with k = 0 and the pair (0, 1); the coarse pair of h₀ equals the fine one by
  `Rep.unique` (|pr′ − p′r| ≤ 2H¹⁸⁸ + 2H⁸⁹ < m + 1), so r ≤ |p|·r′ ≤ |p|·H⁷.
- Patterns: ℚ → ℝ by `Rat.cast_div, Rat.cast_intCast`; additivity by `div_add_div`, `div_eq_div_iff`, then
  `linear_combination -key'` with the `Rep.triple` identity cast to ℚ by `exact_mod_cast`. Binary builds in ≈ 25 s.
- Hand-in: merge `ca22d79` in `conj12b` (auto-merged with BB's `Binary`), `logs/handin-ba.log` all 19 modules
  exit 0 (00:37 UTC 2026-12-15). Mirror `F12B/Binary.lean` updated.

### BN (leg BINS, 2026-12-15)

- Clone `~/research/leanc/c12b-bn`; commits `dcc2635` (Shift), `026d9e2` (Bins), merged as `86707a4`;
  `./build.sh handin-bn`: all 19 modules exit 0 (23:58–00:07 UTC). Only `F12B/Bins.lean` (+251 net) and
  `F12B/Shift.lean` (+99 net) changed.
- **All 11 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms`:
  `shift_orth`, `shift_bound`, `binc_norm_le_one`, `binc_norm_le`, `distInt_small` on the three standard axioms;
  `sorryAx` (checked before FOURIER's hand-in) only through `sres_abs` (`distInt_bin`, `binc_env`),
  `orth_sres` (`bin_expand`, `bdig_expand`, `linLab_expand`), both now proved by FR, and `harm_le` (`sum_binc_le`;
  `Scale`, leg SHORT).
- Auxiliary lemmas (global names in `F12B`): `shift_diff`, `sum_two_mul_le_sq` (Shift); `distInt_neg`,
  `distInt_eq_abs` (|x| ≤ ½ ⇒ ‖x‖ = |x|), `sum_Icc_sym` (Σ_{|j|≤n} [j=0 ? 1 : 1/|j|] = 1 + 2H(n)) (Bins).
- Patterns: `shift_bound` follows `F12.gauss_fejer` (shift errors by `Finset.sum_range_add` twice); `binc_norm_le`
  by `Finset.sum_Ico_eq_sum_range` + `linear_sum_bound`; `bdig_expand` with Y' = (Y mod m^p).toNat,
  `Nat.div_add_mod`, `Int.mul_ediv_add_emod`, and each phase difference written as `+ ((z : ℤ) : ℝ)` then
  `ee_add`, `ee_intCast`; `field_simp` + `linear_combination (-(j : ℝ)) * hdyR`. `sum_binc_le` gives in fact
  2Λ − 1 (via LL(M/2) + 1 ≤ LL M, `Nat.log_div_base`).


### XV (leg XVALS), 2026-12-15

- Clone `~/research/leanc/c12b-xv`; commits `7a20d68` (TwoRun), `29e0ee9` (Blocks), merged with master as
  `0814351`, integration merge `c288096`; `./build.sh handin-xv`: all 19 modules exit 0 (Main 00:14:58).
  +256 / −21 lines in `TwoRun` and `Blocks`; no other file touched.
- **All 21 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms` of each:
  `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. `TwoRun` and `Blocks` now have no `sorry`.
- Auxiliary lemmas (each just above the lemma it serves): `xv_jz3_split` (jz3 t as a combination of a³, a²c, ac², c³
  with explicit coefficient vectors), `xv_abs_ite_le` (for `X3_form`); `xv_blk_convex` (for `blk_interval`);
  `xv_Ico_le_card` (t − s ≤ |blk e q len ε| when ε + q ≤ s, t ≤ len and every junction is ≤ ε or ≥ t; serves
  `end_hi` … `short_blocks_lo`).
- Pattern for the X-values: `simp only [.., je3, ..]` inside the `if` breaks the `Decidable` instance ("simp made no
  progress", type mismatch `k.decLt (je3 u v 0)`); what works is one `have eᵢ : k < … / ¬ k < … := by omega` per
  junction, then `simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, …, e8]` and `ring`. For junction side
  conditions: `intro j; fin_cases j <;> simp [je3] <;> omega`. `X3_form` witnesses: xᵢ = Σ_t [k < e_t]·cᵢ(t)
  (the true maximum of the coefficient sum is 32, as the referee says).

### BB (leg BINARY-B, 2026-12-15)

- Clone `~/research/leanc/c12b-bb`; commits `dd30aa4`, `fced783` (merged with master as `69e18ad`), integration
  merge `c1a8585`; `./build.sh handin-bb`: all 19 modules exit 0 (Main 00:22:10 UTC). Only `F12B/Binary.lean`
  changed (+287 lines), all of it from just above `chain_fourier` to the end; the five BINARY-A lemmas untouched
  (BA's hand-in was still queued on the lock when mine went in: BA's insertions end at `lifts_exist`, mine start
  after the blank line below it).
- **All 3 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms`:
  `chain_fourier`, `smooth_idem` on `propext`, `Classical.choice`, `Quot.sound`; `binary_obstruction` adds
  `sorryAx` only through `big_mode` and `lifts_exist` (both proved by BA; after BA's merge it should enter only
  through `freq_lemma`).
- Auxiliary lemmas (global names, prefix `bb_`): `bb_coef_smul_chi` (above `chain_fourier`); `bb_norm_acoef`
  (‖b⁻¹·conj x‖ = ‖x‖/b), `bb_sum_acoef_le` (Σ_{h∈S}‖a_h‖ ≤ H for S ⊆ sres b), `bb_norm_trig_le` (pointwise
  bound of Σ c_h χ_h) (above `smooth_idem`; `binary_obstruction` uses them too).
- Routes as §5.7. `chain_fourier`: `Lumen.Chain.chain` with u_h = a_h • χ_h, products by `smul_mul_smul_comm`,
  `chi_mul`, then `coef_chi`; `simp only [value, deriv, smul_smul]`. `smooth_idem`: f − P = Σ_{sres b \ S} a_h χ_h
  (`inversion_fsum`, `Finset.sum_sdiff`), `l2_of_coeffs`, P − P² = (f − P)(P + f − 1) by `linear_combination`,
  H³⁴·Σ_{∉S}|a_h|² ≤ 1, (H+2)² ≤ H³. `binary_obstruction`: S as a `filter`; L(P) = a_{h₀} by `sum_eq_single`
  + `sres_inj`; p − g = L((1 − 2•P)(P − P²)); each of `hg`, `he` via its square and `sq_le_one_iff₀`;
  `Complex.norm_ratCast` for ‖(q : ℂ)‖.
- Patterns: `obtain ⟨a, ha⟩ : ∃ a, a = fun h => … := ⟨fun h => …, rfl⟩` (the anonymous `⟨_, rfl⟩` fails to
  elaborate); for an `if` indicator state it pointwise (`∀ d, f d = if …`). `simp only [ha, bb_norm_acoef, …]`
  pushes casts first and misses the lemma: `rw [ha]; beta_reduce; rw [bb_norm_acoef, Nat.cast_add, Nat.cast_one]`.
  Binary builds in ≈ 35 s.

### SH (leg SHORT, 2026-12-15)

- Clone `~/research/leanc/c12b-sh`; commits `2b094d1` (Scale), `a9fd11b` (Short), merged as `de27e0c`;
  `./build.sh handin-sh` (00:22–00:30 UTC): all 19 modules exit 0. Only `F12B/Scale.lean` (+120) and
  `F12B/Short.lean` (+330) changed. **All 14 statements proved, no statement or definition changed, no hypothesis
  added.**
- `#print axioms`: the 11 of `Scale` (with `big_of_numeral`) and `gcd_cube_le` on `propext`, `Classical.choice`,
  `Quot.sound`. `long_end_gcd`, `short_relation`, `short_case`: `sorryAx` only through `anchor_gcd`,
  `block_relation`, `nice_decomp`, `blk_sum_eq_qsum` (Decomp), `end_hi`, `end_lo`, `short_blocks_hi/lo`,
  `blk_disjoint` (Blocks), `X2_top`, `X2_bot`, `X3_top`, `X3_bot`, `X3_gap_hi1/hi2/lo1/lo2` (TwoRun),
  `binary_obstruction` (Binary), as they stood at the hand-in.
- Auxiliary lemmas (global names): in `Scale` `harm_tail_le` (Σ over `Ioc k n` of 1/j ≤ 1 if n − k ≤ k + 1),
  `dyadic_aux` ((j+1)·8·10⁶ < 2^j for j ≥ 31; strict, so that `x − 1` follows); in `Short` `sh_len` (b ≤ 5L,
  len(n³) ≤ b − 1, ≤ 3L), `sh_mem`, `sh_gcd_neg`, `sh_not_dvd` (gcd(X, m) ≤ G < m ⇒ m ∤ X), `sh_gcd_two`,
  `sh_end_gcd` (anchor_gcd on a long end, generic in the digit), `sh_rel` (block_relation with G = 121, A = T,
  generic), `sh_bin` (the whole BinData of §6.3, generic in the long digit x, short length w, long length ℓ and
  the three quadratic blocks; `short_case` instantiates it twice: (a, v, u; 3v, L+2v, 2L+v; anchor L+v) and
  (c, u, v; 2L, v+u, 0; anchor 0)).
- Numeral: `10 ^ (10 ^ 9)` occurs only in `big_of_numeral` (unchanged); everything else is for variable `e`.
- Pitfalls met: `omega` with 8000000-sized constants hits maxRecDepth (use `linarith` / `Nat.le_sub_one_of_lt`);
  **`assumption` (and `omega`) in a context holding `hB : Big b` or `∃`-hypotheses timed out at `whnf` or failed in
  the kernel**: use `exact h`, keep existentials out of the context before `omega`; `set QS := {…}` then
  `simp only [hQSdef]` timed out (use `obtain ⟨QS, hQSdef⟩ : ∃ QS, QS = {…} := ⟨_, rfl⟩`); `congr 1` on an
  equation of `fsum`/`qsum` sums timed out (rewrite with `Finset.sum_congr` instead). Short builds in ≈ 25 s.

### FQ (leg FREQ, 2026-12-15)

- Clone `~/research/leanc/c12b-fq`; commits `78650b9`, `6527c22` (merged with master as `5e4d4ee`), integration
  merge `58e661f`; `./build.sh handin-fq` (00:37–00:47 UTC): all 19 modules exit 0. Only `F12B/Freq.lean` changed
  (+702 / −4). **All 4 statements proved, no statement or definition changed, no hypothesis added.**
- `#print axioms` (in the clone, before the others' latest merges): `bdig_lt` on the three standard axioms;
  `qsum_expand`, `bin_weyl`, `freq_lemma` (and so `force_relation`) had `sorryAx` only through lemmas of other legs
  (`bdig_expand`, `shift_bound`, `binc_*`, `sum_binc_le`, `distInt_small`, `LL_cube`, `drift_bound`, `spaced_sum`),
  all handed in by now; re-check with `Check.lean`.
- Auxiliary lemmas (global names, prefix `fq_`, above `freq_lemma`): `fq_spaced_int` (`spaced_sum` on both sides
  of 0 for a spaced `Finset ℤ`: Σ 1/|j| ≤ 2(1/J + Λ/D)), `fq_nu_ne` (h + j·b ≠ 0), `fq_gap` (two bad bins j < j′
  are ≥ ⌊m/(G·A⁴)⌋ apart, via `bad_spacing`), `fq_near` (at most one bad bin with |j| ≤ A³), `fq_coef_inv`
  (‖c_j‖ ≤ 1/|j|), `fq_norm_S` (‖Σ_{i<N} e(·)‖ ≤ N), `fq_lift` (Step 5: r = g·d₀, p, the signed residue e₀ of
  2pX), `fq_align` (Step 7: q·e₀ = 2p·τ).
- Route as §5.5 with one simplification in Step 2: the far bad bins are taken all at once (any d), spaced by
  `bad_spacing` (d·d′ < A⁴) with D₁ = ⌊m/(G·A⁴)⌋, which gives the same 2m/A³ + 12ΛGA⁴ without a union over d.
  The referee's correction 2 is used as written: A > 48Λ from `hE` and ‖E‖ ≤ N ≤ m, so A ≥ 49; m ≥ 4 from `hbig`.
  "Bad" is `∃ d ∈ Ico 1 (A²), m ∣ d·ν·X` (natural d; a negative d of `bin_weyl` is replaced by `natAbs`).
- **`freq_lemma` needs `set_option maxHeartbeats 1600000 in` and takes ≈ 4 min to elaborate** (Freq builds in
  ≈ 245 s); splitting it further would cut that if it matters.

### LG (leg LONG, 2026-12-15)

- Clone `~/research/leanc/c12b-lg`; commits `7333a64`, `7edb18d`, merged as `056300c`; `./build.sh handin-lg`: all 19
  modules exit 0 (00:47–00:54 UTC). Only `F12B/Long.lean` changed (70 → 717 lines, +654/−7).
- **All 7 statements proved, no statement or definition changed, no hypothesis added.** `#print axioms`: `mixed_gcd`,
  `mixed_ne` on `propext`, `Classical.choice`, `Quot.sound`; `form_relation`, `long_gcd`, `long_ends`, `long_common`,
  `long_case` with `sorryAx` at the hand-in only through `anchor_gcd`, `block_relation`, `nice_decomp`,
  `blk_sum_eq_qsum` (`Decomp`, merged by DC right after as `83a5840`).
- Auxiliary lemmas (prefix `lg_`, global in `F12B`): `lg_absorb`/`lg_zabsorb` (c·T^k ≤ T^(k+1), ℕ/ℤ), `lg_w_large`
  (T < w), `lg_gcd_num`, `lg_not_dvd`, `lg_gcd_cube` (a copy of `gcd_cube_le`: `Long` does not import `Short`),
  `lg_anchor` (the longer square end: m ∤ X, b ≤ 20·N₂), `lg_force` (`block_relation` with A = T³⁸ against any cube
  block with w ≤ N₃ + 6), `lg_abs_mul`, `lg_mix`, `lg_gcd_le`, `lg_ledger` (the `allFour` ledger), `lg_sign` (D ≥ 1),
  `lg_inQS` (m ∤ D·x for gcd(x, m) ≤ 4T⁷⁴: the "T⁴⁶⁹⁹" of §6.5).
- Route as §6.4 with: both cube ends in QS (from `long_gcd`, not `long_end_gcd`), so the mean needs no case split;
  every exponent is an integer power of t = ↑(Tsc (b−1)) closed by `ring` + `lg_zabsorb` + `pow_le_pow_right₀`.
- Pitfalls: `congr 1` on the `hdec` sums and `Finset.single_le_sum` against a `set` filter both hang in `whnf`
  (use `congrArg (· + _)` and `sum_le_sum_of_subset` on a singleton); prove the `BinData` fields as separate
  `have`s, then the anonymous constructor. `Long` builds in ≈ 45 s; one harmless warning ("exponent 4630 exceeds the
  threshold", nothing evaluated) at `hH`.

### DC (leg DECOMP), 2026-12-15

- **All 4 statements of `Decomp` proved** (`anchor_gcd`, `block_relation`, `nice_decomp`, `blk_sum_eq_qsum`); no
  statement or definition changed, no hypothesis added. Clone `c12b-dc`, commits `727063a`, `729e84d`, `84e7261`,
  `e47bc0a`; hand-in merge `83a5840`, `logs/handin-dc.log` all 19 modules exit 0 (00:54–01:00 UTC).
  `#print axioms` of each against the integration build: `propext`, `Classical.choice`, `Quot.sound` (no
  `sorryAx`; no module of the package contains `sorry` after this hand-in). `Decomp.lean` +375 lines (876 in all).
- Auxiliary names (all prefixed `dc_`/`dcLab`, global in `F12B`): `dc_dig_lt`, `dc_blk_lt`, `dc_family_card`,
  `dc_family_bound` (a family of pairwise different digits that are `linLab` labels except where the digit is m:
  N ≤ m/gcd + 2, N·gcd ≤ 3m; serves all three uses), `dc_sq_blk`, `dc_cu_blk` (`sq_dig`/`cube_dig` with the block's
  junction sums via `blk_const`), `dc_ee_zero`, `dc_ee_natmul`, `dc_ee_ne_one`, `dc_fsum_range_zero`,
  `dc_fsum_range_l1` (Σ_h ‖fsum b (range b) h‖ ≤ b, geometric sum), `dc_sres_abs`, `dc_zero_mem_sres`,
  `dc_sres_card`, `dc_nice_surj` (digits exhaust `range b`), defs `dcLab2`, `dcLab3` (labels with the junction sums of
  the position itself) with `dcLab2_blk`, `dcLab3_blk`, `dc_sq_family_l1`, `dc_cu_family_l1` (ℓ¹ ≤ 64Λ²b per square
  block, ≤ q·64Λ²b per LS cube block via `sum_range_classes`).
- `nice_decomp` route (as the referee's hint 3): linear positions Lin2 (all square blocks), Lin3 (blocks of LS);
  G = digit = own label, E = the rest (digit = m, label = 0, at most one each by injectivity);
  Sf = range b \ (dig(G2) ∪ dig(G3)), R = Sf \ dig(QS positions). (a) is the identity
  fsum Sf = fsum(range b) + #E − Σ block sums, then triangle inequality and Σ over `sres b`; (b) by `sum_sdiff`,
  `sum_image`, `sum_biUnion`; R ⊆ (uncovered squares, ≤ 18) ∪ (uncovered cubes, ≤ 40) ∪ (blocks outside QS ∪ LS) ∪
  dig(E2) ∪ dig(E3); the last bound uses |dig(G2)| ≥ |blk2 ε₂| − 1, giving even ≤ b + 1.
- `block_relation` does not use `anchor_gcd` (no exception when m ∤ X2); `hu`, `hε`, `hε₂`, `hε₃` are unused
  hypotheses (statements left as they are).
- Pattern: name big Finsets with `obtain ⟨S, hS⟩ : ∃ s, s = … := ⟨_, rfl⟩` and rewrite membership with `hS`; avoid
  `rw [add_comm]` near `m + 1` (it rewrites the ℕ sum first); use `ring` instead.

