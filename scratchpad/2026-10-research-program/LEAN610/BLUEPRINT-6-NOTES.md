# BLUEPRINT-6 notes (second designer; started 2026-12-11 22:46 UTC)

Working notes for `LEAN610/BLUEPRINT-6.md` (the design of a Lean proof of `Niceness.conj6`). Newest entries at the
bottom of each section. A successor can continue from this file and the blueprint alone.

## 1. What the first designer left (run of 21:15–21:44 UTC, cut off), and what was kept

On eventeo, `~/research/leanc/scratch-6/`:

| file | what it is | verdict |
|---|---|---|
| `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`, `.lake/packages/*` | the scratch package: mathlib `v4.36.0` (links to `digitsum-crude`'s packages), his package pinned at `7eb2feab…` with `subDir = "conjectures/lean"` (a real clone beside the links), `WeylTop` and `digitsumCrude` by path | **kept unchanged.** Rebuilt at 22:53 UTC: `lake build Scratch6.Bridge` succeeds (18304 jobs, 18 s, everything replayed). |
| `Scratch6/Bridge.lean` (5.3 KB) | `Conj6.T6` (the theorem in convenient terms), and the bridge lemmas `len_eq`, `digit_mem_digits`, `mem_I`, `card_le_distinctLetters`, `theta_ok`, `conj6_of_T6`, **all proved** (no `sorry` except `T6_holds` itself); `theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds` type-checks | **kept.** I read every lemma against his `Basic.lean`; the bridge is right (see blueprint §1). θ = 633/1000 there; kept. |
| `Scratch6/Probe.lean` | `#check`s of Mathlib / `WeylTop` / `DigitSum` names | kept as a record; its log `logs/build-01.log` shows which guessed names do not exist (`Nat.digits_len`, `Nat.lt_base_pow_iff_digits_le`, `Finset.sum_Ioc_inv_sq_le_sub`, `Finset.sum_range_mul`, `Finset.range_mul`, `Finset.sum_range_choose_mul_neg_one_pow`) and which do (`Nat.getD_digits`, `Nat.length_digits`, `Nat.lt_base_pow_length_digits`, `Nat.base_pow_length_digits_le`, `Real.exp_one_gt_d9`, `Real.exp_one_lt_d9`, `Finset.prod_univ_sum`, `Fintype.card_piFinset`, `Int.alternating_sum_range_choose`, …). |
| `logs/build-01..03.log` | build 01: probe (names); build 02: one error in `len_eq` (`Nat.log_eq_of_pow_le_of_lt_pow` applied to `log + 1 = k.succ`); build 03: fixed, success | kept |

No notes, no blueprint text and no check script existed. The probe's choice of names (`Finset.prod_univ_sum`,
`Fintype.piFinset`, `DigitSum.sum_ee_div`, `DigitSum.norm_geom_ee_le`, `WeylTop.invTop`) suggests the first
designer was heading for the same departure as the one adopted below (exact finite Fourier expansion of digit
events + the inverse theorem), but nothing was written down, so nothing is inherited beyond the bridge.

## 2. Decisions (with the reason), in the order they were taken

1. **Bridge: yes.** The written theorem implies his statement through his definitions; checked in Lean
   (`conj6_of_T6` is proved, not `sorry`ed). Details in blueprint §1.
2. **Route for the equidistribution: leave the written route.** (22:50 UTC) Written route = Weyl differencing
   with a divisor bound (constant `C_ε = (16000/ln 2)^{π(2^16000)}`), Fejér smoothing of boxes in 𝕋^d with a
   four-level window ladder, a finite list 𝓛 of resonances. Adopted route = (i) `WeylTop.invTop` for d = 3, 2
   and `WeylTop.linear_sum_bound` applied to rational coefficients (a rational with ‖Qα‖ small is either a
   multiple of 1/Q or has a huge denominator): no divisor bound, losses polynomial in δ; (ii) **exact** finite
   Fourier expansion of the indicator of an interval of ℤ/b^T (no Fejér kernel, no integrals, no truncation of
   frequencies); (iii) one window threshold D instead of the ladder; (iv) the low part a is chosen by
   **averaging** the weight of bad frequencies over the greedy tree instead of a union bound over a finite list.
   Reasons: everything stays a finite sum; `DigitSum.sum_ee_div`, `DigitSum.norm_geom_ee_le`,
   `DigitSum.distInt_rat_ge`, `WeylTop.linear_sum_bound`, `WeylTop.invTop` exist; the δT₀ losses of the
   written proof disappear (only O(λ) + O(D) positions are discarded), which widens the numerical margin.
3. **Roots restricted to one leading digit:** n = c·b^{L−1} + x·b^s + a, x < b^{L−1−s}, with an explicit
   leading digit c depending on b mod 5 (so X = b^{L−1−s} exactly, no real roots b^{L−1/2}, no Lemma 1.1).

4. **Free prefix (the sketch's idea, dropped by the written proof, taken back).** (23:05 UTC) With the exact
   expansion the frequencies are not truncated, so "gcd(N_e, b^∞) ≤ H*" (PROOF Lemma 4.2) is not available;
   I first designed a weighted replacement (a lemma bounding the total weight of frequency vectors whose top
   numerator has a large b-smooth divisor, by an induction on prefix sums, with a count of the divisors of
   b^λ) and found it needs the same polylog ladder as the windows, hidden in a proof. Then: if the lowest λ
   digits of a are free, a resonance is a congruence mod b^λ on a uniformly distributed prefix, and
   "b ∤ numerator" (automatic: the Fourier coefficient of a digit vanishes at non-zero multiples of b) already
   gives a proportion ≤ b^(2κ)·2^−λ of resonant prefixes. No tameness lemma, no divisor count, no tree count,
   λ = O(log b), B = 2^100. The weighted lemma is NOT in the blueprint (not needed); the idea is recorded
   here in case the free prefix has to be given up.
5. **Frequencies are centred integers** (`cen n = Ico (−⌊n/2⌋) (n − ⌊n/2⌋)`), so |h| ≤ n/2, the weight bound is
   1/(2|h|), and the numerators are integers. Configurations are a finite index type ι with an injective
   `pos : ι → ℕ × ℕ`; `Main` uses ι = ↥J for J a `Finset (ℕ × ℕ)`.
6. **θ stays 633/1000** (the bridge is proved with it); the lemma `numerics` proves 0.637.

## 4. What was compiled in `scratch-6` (eventeo), in order

| log | module | result |
|---|---|---|
| `logs/build-01..03.log` | `Probe`, `Bridge` (first designer) | see §1 |
| 22:53 UTC (no log kept) | `Bridge` rebuilt | success, only `T6_holds` is `sorry` |
| `logs/build-04.log` | `Probe2`: 75 names | exist: `harmonic_le_one_add_log`, `Real.log_le_sub_one_of_pos`, `Equiv.piSplitAt`, `Finset.prod_univ_sum`, `Finset.prod_coe_sort`, `Fintype.mem_piFinset`, `Nat.Coprime.gcd_mul_left_cancel`, `Int.gcd_dvd_left`, `Int.gcd_eq_natAbs`, `Nat.count_modEq_card`, `Int.Ico_filter_modEq_card`, `Finset.card_powersetCard`, `Finset.mem_powersetCard`, `Finset.sum_boole`, `Finset.exists_mem_eq_sup`, `Finset.exists_le_of_sum_le`, `Nat.sqrt_le'`, `Nat.lt_succ_sqrt'`, `Nat.add_mul_div_right`, `Nat.pow_mod`, `Nat.mod_mod_of_dvd`, `Nat.mod_mul_right_div_self`, `Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`, `Finset.card_biUnion_le`, `Finset.card_insert_of_notMem`, `Finset.sum_comm'`, `Nat.Ico_succ_right_eq_insert_Ico`, `Finset.image_insert`, `Int.natAbs_dvd_natAbs`, `Finset.sum_fiberwise_of_maps_to`, `Finset.card_eq_sum_card_fiberwise`. **Do not exist:** `Nat.gcd_mul_dvd_mul_gcd`, `Nat.sqrt_lt_sqrt`, `Nat.div_mod_eq_mod_mul_div`, `Nat.gcd_le_of_dvd`, `Int.gcd_le_natAbs`. Deprecated: `Finset.Ico_insert_right` (use `Finset.insert_right_Ico`). |
| `logs/build-05..07.log` | `Defs` (all statements of the blueprint, `sorry`) | 05: `𝐡` (U+1D421) is not an identifier character: frequency vectors are named `fq`. 06: the linter `constructorNameAsVariable` hits the recursion limit on the statement of `es_chain` (numerals `2 ^ 80`): put `set_option linter.constructorNameAsVariable false in` **before the docstring**. |
| `logs/build-08.log` | `Defs` | **success**: every definition and main statement of blueprint §5 type-checks |
| `logs/build-09.log` | `Probe3` (`exact?` for gcd/choose facts) | found `Nat.gcd_mul_right_dvd_mul_gcd`, `Nat.gcd_mul_left`, `Nat.gcd_le_right`, `Int.gcd_dvd_right`, `Nat.sqrt_le_sqrt`, `Nat.choose_le_pow_div`, `Nat.choose_le_pow`, `Nat.descFactorial_eq_factorial_mul_choose`; `exact?` found nothing for "d ∣ b, d ≠ b ⇒ d ≤ b/2" and for C(n,2) ≤ n²/2 (use `Nat.choose_le_pow_div`) |
| `logs/build-10..11.log` | `Defs2` (helper statements; five proofs) | 10: `rw [pow_succ]` rewrote `10 ^ 8`. 11: **success**; proved: `int_of_dist_lt`, `bonferroni4'`, `big_ell`, `big_b`, `numerics'` |
| `logs/build-12.log` | `Probe4`: 79 names cited in blueprint §5 | all exist except `Finset.sum_eq_add_sum_diff_singleton` (use `Finset.add_sum_erase`) and `Finset.sum_int_cast` (use `Int.cast_sum`) |
| `logs/build-13..14.log` | `Try1` | 13: `push_cast` rewrote `((n/2 : ℕ) : ℤ)`. 14: **success, no `sorry`**: `weyl3_eq`, `weyl2_eq`, `inv3`, `inv2`, `cen_eq_image`, `sum_ee_cen'`, `abs_le_of_mem_cen'` |
| `logs/build-15..20.log` | `Try2` (`es_stage1'`), `Try3` (tests with `2 ^ 80`) | 15, 17, 18: "maximum recursion depth" in `positivity` and in `lt_of_le_of_lt h0 hX3` (both sides mention `(2:ℝ)^80`); 16: `norm_num`, explicit `pow_nonneg`, `positivity` under `maxRecDepth 10000` are fine; 19: with `set_option maxRecDepth 20000 in` the unification passes; `rw [inv_pow]` hit the wrong power. 20: **success, no `sorry`**: `es_stage1'` |

Files in `scratch-6/Scratch6/` at the end: `Bridge.lean` (proved), `Defs.lean`, `Defs2.lean` (statements),
`Try1.lean`, `Try2.lean` (proved), `Try3.lean`, `Probe*.lean` (throw-away). `Scratch6.lean` still imports only
`Scratch6.Probe` (first designer); build modules by name (`lake build Scratch6.Try2` builds everything needed).
The primed names (`bonferroni4'`, `numerics'`, `sum_ee_cen'`, `abs_le_of_mem_cen'`, `es_stage1'`) are the proved
copies of the `sorry` statements of `Defs.lean`/`Defs2.lean`; the skeleton leg should merge them.

## 3. Log

- 22:46 UTC read the brief, README, PROOF.md (all), NOTES/SKETCH/check output, his `Basic.lean` and
  `Statements.lean`, `WeylTop` (all statements; `Basic`, `VanDerCorput`, `Vinogradov` in full),
  `DigitSumCore/Basic.lean`, `Dist.lean`.
- 22:53 UTC rebuilt `Scratch6.Bridge` on eventeo: success.
- 22:54–23:12 UTC design of the departures (decisions 2–5 above), on paper.
- 23:13 UTC blueprint file started (§0, §1); 23:18 UTC `Defs.lean` compiles.
- 23:28 UTC `blueprint6_check.py` passes (4 s; the first version tried to write b^L for b = 2^300 and ran into
  the 300 s limit: for large b only the reduced inequalities (R) of D1 are checked). Note 2^100 ≡ 1 (mod 5):
  the least admissible base ≥ B is 2^100 + 1.
- 23:30–23:48 UTC blueprint §2–§7 and Appendix A written; `Defs2`, `Try1`, `Try2` compiled.
- 23:50 UTC `IDEAS.md` appended (blueprint 6).
- 23:51 UTC check script extended by §12 (toy exponential sums; a planted resonance needs an even h₃ when b is
  even, because n₀ is odd) and rerun: 10 `[ok]`, 2 `[info]`, 5 s.

## 5. For a successor

The blueprint is complete as a design. What a successor could still do before the skeleton leg, in order of
value: (1) have §4 (D2–D4) read by an independent agent; (2) prove `exists_class` and `es_stage3` in the scratch
package (they complete the pattern of `es_stage1`); (3) prove `card_lin_cong_le`; (4) decide between literal
`2 ^ 80` with `maxRecDepth` and named constants `CC`, `QQ` (blueprint §5, conventions).
