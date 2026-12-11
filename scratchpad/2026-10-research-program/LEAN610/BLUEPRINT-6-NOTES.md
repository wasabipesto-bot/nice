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

## 3. Log

- 22:46 UTC read the brief, README, PROOF.md (all), NOTES/SKETCH/check output, his `Basic.lean` and
  `Statements.lean`, `WeylTop` (all statements; `Basic`, `VanDerCorput`, `Vinogradov` in full),
  `DigitSumCore/Basic.lean`, `Dist.lean`.
- 22:53 UTC rebuilt `Scratch6.Bridge` on eventeo: success.
