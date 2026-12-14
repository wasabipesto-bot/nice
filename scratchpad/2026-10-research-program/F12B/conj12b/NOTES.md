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
| FOURIER | all 19 of `Fourier`; all 5 of `Tail` | open |
| BINS | all 9 of `Bins`; both of `Shift` | open |
| LINEAR | all 6 of `Linear`; all 3 of `Drift` | **done** (LE, 2026-12-14): all 9 proved; `sorryAx` only through `harm_le`, `LL_mono` (Scale) and `linLab_expand`, `binc_norm_le_one`, `binc_env` (Bins) |
| FREQ | the 4 of `Freq`: `bdig_lt`, `qsum_expand`, `bin_weyl`, `freq_lemma` | open (starts after the referee's pass) |
| BINARY-A | in `Binary`: `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist` | open (starts after the referee's pass) |
| BINARY-B | in `Binary`: `chain_fourier`, `smooth_idem`, `binary_obstruction` | open (starts after the referee's pass) |
| DIGITS | all 8 of `Junctions`; in `TwoRun`: `tworun_exp2`, `tworun_exp3`, `jz2_abs`, `jz3_abs`, `sq_dig`, `cube_dig`, `sLab_zero_phase`, `qLab_zero_phase` | **done** (DJ, 2026-12-14): all 16 proved, three standard axioms, no statement changed |
| XVALS | in `TwoRun`: `X2_top`, `X2_bot`, `X3_top`, `X3_bot`, `X3_mid_lo`, `X3_mid_hi`, `X3_gap_hi1`, `X3_gap_hi2`, `X3_gap_lo1`, `X3_gap_lo2`, `X3_form`; in `Blocks`: `blk_const`, `blk_free`, `blk_interval`, `blk_disjoint`, `blk_cover`, `end_hi`, `end_lo`, `mid_blocks`, `short_blocks_hi`, `short_blocks_lo` | open |
| LINFORM | in `Blocks`: `sLab_linear`, `qLab_linear`, `gcd_step`, `nice_sum`, `nice_extreme` | **done** (LF, `e38f13c`): all 5 proved, standard axioms only, no statement changed |
| DECOMP | all 4 of `Decomp` | open |
| SHORT | all 4 of `Short`; the 10 of `Scale` | open (starts after the referee's pass) |
| LONG | all 7 of `Long` | open (starts after the referee's pass) |

Shared modules: `Binary` (BINARY-A, BINARY-B), `TwoRun` (DIGITS, XVALS), `Blocks` (XVALS, LINFORM): each leg
touches only its own lemmas and puts its auxiliary lemmas immediately above the lemma they serve, so that the
hand-ins merge.

## For the director

(nothing yet)

## Corrections from the referee's pass on §5.5–§6

(none yet; the referee's report is `F12B/REFEREE.md` when it exists)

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
