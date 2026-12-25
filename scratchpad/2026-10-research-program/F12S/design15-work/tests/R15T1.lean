import R15Defs

/-!
# Round 15 design, test proofs (`R15T1`): the scalars with the smallest margins

TEST FILE of the designer (`F12S/DESIGN-ROUND15.md` Part 4), not a leg: the scalar steps of K3 `mass41`
(`t1_mass`), of K5 `count_end41` (`t1_pos`) and of K5a `count_setup41` in the third row (`t1_k5a3`, `t1_sa3`),
proved from nothing but the definitions. A builder may copy them into his leg. Part of a Lean check of the
assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S F12S.R12 F12S.R14

/-- K3, the scalar step: `R²S²/P − P²(R + S)/(2·3001)² ≥ .003·S²·R` for `S = ⌊.04P⌋`, `R = ⌊.004P⌋`,
`P ≥ 2^20` (round 12's `k3_scalar` with the constants of TD §6.3) -/
theorem t1_mass {P S R : ℝ} (hP : 1048576 ≤ P) (hS1 : 4 / 100 * P - 1 ≤ S) (hS2 : S ≤ 4 / 100 * P)
    (hR1 : 4 / 1000 * P - 1 ≤ R) (hR2 : R ≤ 4 / 1000 * P) :
    3 / 1000 * S ^ 2 * R ≤ R ^ 2 * S ^ 2 / P - P ^ 2 * (R + S) / 36024004 := by
  have hP0 : 0 < P := by linarith
  have ha : 399 / 10000 * P ≤ S := by linarith
  have hb : 39 / 10000 * P ≤ R := by linarith
  have ha0 : 0 ≤ 399 / 10000 * P := by positivity
  have hS2' : (399 / 10000 * P) ^ 2 ≤ S ^ 2 := pow_le_pow_left₀ ha0 ha 2
  have hS0 : 0 ≤ S := by linarith
  have hR0 : 0 ≤ R := by linarith
  have h1 : (399 / 10000 * P) ^ 2 * (39 / 10000 * P) ≤ S ^ 2 * R :=
    mul_le_mul hS2' hb (by positivity) (by positivity)
  have hRd : 9 / 10000 * P ≤ R - 3 / 1000 * P := by linarith
  have h2 : (399 / 10000 * P) ^ 2 * (39 / 10000 * P) * (9 / 10000 * P) ≤ S ^ 2 * R * (R - 3 / 1000 * P) :=
    mul_le_mul h1 hRd (by positivity) (by positivity)
  have h3 : P ^ 3 * (R + S) ≤ P ^ 3 * (44 / 1000 * P) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have hP4 : 0 ≤ P ^ 4 := by positivity
  rw [show R ^ 2 * S ^ 2 / P - P ^ 2 * (R + S) / 36024004 = (R ^ 2 * S ^ 2 - P ^ 3 * (R + S) / 36024004) / P by
    field_simp, le_div_iff₀ hP0]
  nlinarith [h2, h3]

/-- K5, the real inequality of the count: `.003·H₀·S > P·√P` for `P ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋`
(round 12's `k5_main` with `.003`) -/
theorem t1_pos {P H S : ℝ} (hP : 36028797018963968 ≤ P) (hH : P / 10000 - 1 ≤ H) (hS : 4 / 100 * P - 1 ≤ S) :
    P * √P < 3 / 1000 * H * S := by
  have hP0 : 0 ≤ P := by linarith
  obtain ⟨s, hs⟩ : ∃ s, s = √P := ⟨_, rfl⟩
  have hss : s * s = P := by rw [hs]; exact Real.mul_self_sqrt hP0
  have hs0 : 0 ≤ s := by rw [hs]; exact Real.sqrt_nonneg _
  have hs8 : 100000000 ≤ s := by
    by_contra hc; push_neg at hc
    have := mul_lt_mul'' hc hc hs0 hs0
    nlinarith
  have h1 : 9999 / 100000000 * (s * s) ≤ H := by
    have : (1 : ℝ) ≤ (s * s) / 100000000 := by
      rw [le_div_iff₀ (by norm_num)]; nlinarith
    rw [hss] at this ⊢; linarith
  have h2 : 399 / 10000 * (s * s) ≤ S := by rw [hss]; linarith
  have hHS : (9999 / 100000000 * (s * s)) * (399 / 10000 * (s * s)) ≤ H * S :=
    mul_le_mul h1 h2 (by positivity) (by linarith [show 0 ≤ 9999 / 100000000 * (s * s) by positivity])
  have h3 : s * s * s < 3 / 1000 * ((9999 / 100000000 * (s * s)) * (399 / 10000 * (s * s))) := by
    have hcs : (1 : ℝ) < 3 / 1000 * (9999 / 100000000) * (399 / 10000) * s := by nlinarith
    have hs3 : 0 < s * s * s := by positivity
    nlinarith [mul_lt_mul_of_pos_left hcs hs3]
  rw [← hs]
  have hPs : P * s = s * s * s := by rw [← hss]
  linarith

/-- K5a in the third row (`d = 3`, `g = 3`, `l = λ = 1`, `N₀ = P = 2^i`, `m = 3P`, the pairs `(1, 3)` and
`(3, 3)`): the drift `d|t|λH₀/m ≤ .00031`, the arc `N₀·(1 − .9837) − 8 > 4lR`, the cube room
`E′ − 7 − 2qλH₀ ≥ .115m` at `q = 3`, and the square room `l(2S + 2) ≤ E′ − 3` -/
theorem t1_k5a3 {i : ℕ} (hi : 58 ≤ i) :
    100000 * (9 * H0c (2 ^ i)) ≤ 31 * (3 * 2 ^ i) ∧
    40000 * Rcn41 (2 ^ i) + 80000 < 163 * 2 ^ i ∧
    115 * (3 * 2 ^ i) + 1000 * (7 + 6 * H0c (2 ^ i)) ≤ 1000 * E41' (3 * 2 ^ i) ∧
    2 * Scn (2 ^ i) + 2 + 3 ≤ E41' (3 * 2 ^ i) := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  norm_num at h2i
  have hEd' : E41' (3 * 2 ^ i) = (116 * (3 * 2 ^ i) + 1000 - 1) / 1000 := rfl
  unfold H0c Rcn41 Scn
  omega

/-- K5a in the third row, the pair `(1, 3)`: `|δ(0)| ≤ (s₀ − c·d|t|/q)/2 + d|t|/m < .983` with `s₀ = 3`,
`c = .115`, `d|t|/q = 9` (the main term is `.9825`) -/
theorem t1_sa3 {m : ℚ} (hm : 18000 < m) : (3 - 115 / 1000 * 9) / 2 + 9 / m < 983 / 1000 := by
  have hm0 : 0 < m := by linarith
  have h : 9 / m < 1 / 2000 := by
    rw [div_lt_div_iff₀ hm0 (by norm_num)]
    linarith
  linarith

end F12S.R15
