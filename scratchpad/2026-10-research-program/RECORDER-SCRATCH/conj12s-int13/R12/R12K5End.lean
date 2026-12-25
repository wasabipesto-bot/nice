import R12K5aSetup
import R12K1Count
import R12K2Quad
import R12K3Mass
import R12K4Sep

/-!
# Round 12, leg L21 (K5 `count_end`): no relation with a pair of `NonCube d` at an end of length `E`

The skeleton `count_end_skel` of `F12S/sketch/round12/R12Skel.lean` with its sub-goals closed: K5a
`count_setup`, K2 `quad2`, K4 `sep_noncube`, K3 `mass2` and K1 — **in its corrected form `count2'`** (the frozen
`count2` is false at `P = 1`, see `R12K1Count`; here `P ≥ 2^55` and `Bq = H₀·√P ≥ 0`). The count is positive since
`.05·H₀·S > P·√P` (`k5_main`), so one of its terms is: a solution inside both triangles, which `count_setup` turns
into a square–cube match against `Window.disjoint`. Helpers carry the prefix `k5_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

lemma k5_triP_nonneg (N R : ℕ) (z₀ z : ℤ) : 0 ≤ triP N R z₀ z := by
  unfold triP
  refine Finset.sum_nonneg (fun z' _ => ?_)
  split_ifs
  · exact le_max_left _ _
  · exact le_rfl

/-- the real inequality of the count: `.05·H₀·S > P·√P` for `P ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋` -/
lemma k5_main {P H S : ℝ} (hP : 36028797018963968 ≤ P) (hH : P / 10000 - 1 ≤ H) (hS : 4 / 100 * P - 1 ≤ S) :
    P * √P < 5 / 100 * H * S := by
  have hP0 : 0 ≤ P := by linarith
  obtain ⟨s, hs⟩ : ∃ s, s = √P := ⟨_, rfl⟩
  have hss : s * s = P := by rw [hs]; exact Real.mul_self_sqrt hP0
  have hs0 : 0 ≤ s := by rw [hs]; exact Real.sqrt_nonneg _
  have hs8 : 100000000 ≤ s := by
    by_contra hc; push Not at hc
    have := mul_lt_mul'' hc hc hs0 hs0
    nlinarith
  have h1 : 9999 / 100000000 * (s * s) ≤ H := by
    have : (1 : ℝ) ≤ (s * s) / 100000000 := by
      rw [le_div_iff₀ (by norm_num)]; nlinarith
    rw [hss] at this ⊢; linarith
  have h2 : 399 / 10000 * (s * s) ≤ S := by rw [hss]; linarith
  have hHS : (9999 / 100000000 * (s * s)) * (399 / 10000 * (s * s)) ≤ H * S :=
    mul_le_mul h1 h2 (by positivity) (by linarith [show 0 ≤ 9999 / 100000000 * (s * s) by positivity])
  have h3 : s * s * s < 5 / 100 * ((9999 / 100000000 * (s * s)) * (399 / 10000 * (s * s))) := by
    have hcs : (1 : ℝ) < 5 / 100 * (9999 / 100000000) * (399 / 10000) * s := by nlinarith
    have hs3 : 0 < s * s * s := by positivity
    nlinarith [mul_lt_mul_of_pos_left hcs hs3]
  rw [← hs]
  have hPs : P * s = s * s * s := by rw [← hss]
  linarith

set_option maxHeartbeats 1000000 in
/-- K5 `count_end` (ND §4, conclusion): an end of length `E` in the row `d` has no relation with `(q, |t|)` in
`NonCube d` (from K5a, K1 with `Bq = H₀√P` from K2, K3 with K4: the count is positive since
`(H₀/P)(S/P)·.05·√P > 1`, and a solution contradicts `Window.disjoint`) -/
theorem count_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) : False := by
  have hrow' := hrow
  obtain ⟨hy, hr⟩ := hrow'
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hr with ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  obtain ⟨ε, A, lo, hi, k₀, p₀, u₀, z₀, U, V, c, hW, hUV, hmatch⟩ :=
    count_setup hi58 hrow hx1 hxm hend hrel hco hmem
  -- sizes: `P = 2^k ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋`, `R = ⌊.06P⌋`
  have hk55 : 55 ≤ kcnt d i := by unfold kcnt; split <;> omega
  have hk20 : 20 ≤ kcnt d i := by omega
  have hPbig : 36028797018963968 ≤ 2 ^ kcnt d i := by
    have := Nat.pow_le_pow_right (by norm_num : 1 ≤ 2) hk55
    norm_num at this; exact this
  have hP1 : 1 ≤ 2 ^ kcnt d i := Nat.one_le_two_pow
  have hH1 : 1 ≤ H0c (2 ^ kcnt d i) := by unfold H0c; omega
  have hHP : 1600 * H0c (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by unfold H0c; omega
  have hS1 : 1 ≤ Scn (2 ^ kcnt d i) := by unfold Scn; omega
  have hSP : Scn (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by unfold Scn; omega
  have hR1 : 1 ≤ Rcn (2 ^ kcnt d i) := by unfold Rcn; omega
  have hRP : Rcn (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by unfold Rcn; omega
  -- `y` odd
  obtain ⟨w, hw⟩ := hy
  have hs : Odd ((y : ℤ) ^ 2) := by
    have : Odd (y : ℤ) := ⟨w, by rw [hw]; push_cast; ring⟩
    exact this.pow
  have hcop : IsCoprime ((y : ℤ) ^ 2) ((2 ^ kcnt d i : ℕ) : ℤ) := by
    obtain ⟨m', hm'⟩ := hs
    have h2 : IsCoprime ((y : ℤ) ^ 2) 2 := ⟨1, -m', by rw [hm']; ring⟩
    have := h2.pow_right (n := kcnt d i)
    push_cast; exact this
  have hy' : Odd y := ⟨w, hw⟩
  -- (8) from K2, the separation from K4, the mass from K3, the count from K1 (corrected)
  have h8 := quad2 (k := kcnt d i) hH1 hHP (c := c) hUV
  have hsep := sep_noncube hi58 hd hy' hrel hmem
  have hM := mass2 hk20 hs hsep u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
  have hcnt := count2' (P := 2 ^ kcnt d i) (H₀ := H0c (2 ^ kcnt d i)) (S := Scn (2 ^ kcnt d i))
    (R := Rcn (2 ^ kcnt d i)) hP1 hH1 hS1 hSP hR1 hRP hcop
    (fun j => U * (j * (j - 1) / 2) + V * j + c) u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
    (Bq := (H0c (2 ^ kcnt d i) : ℝ) * √((2 ^ kcnt d i : ℕ) : ℝ)) h8 (by positivity)
  dsimp only at hcnt
  generalize hMdef : (∑ h ∈ Finset.Ioo ((Scn (2 ^ kcnt d i) : ℤ) + 1 - Scn (2 ^ kcnt d i))
      ((Scn (2 ^ kcnt d i) : ℤ) + 1 + Scn (2 ^ kcnt d i)),
      tri (Scn (2 ^ kcnt d i)) ((Scn (2 ^ kcnt d i) : ℤ) + 1) h *
        triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2)) = Mm at hcnt hM
  generalize hcdef : (∑ j ∈ Finset.Ioo (-(H0c (2 ^ kcnt d i) : ℤ)) (H0c (2 ^ kcnt d i)),
      ∑ h ∈ Finset.Ioo ((Scn (2 ^ kcnt d i) : ℤ) + 1 - Scn (2 ^ kcnt d i))
        ((Scn (2 ^ kcnt d i) : ℤ) + 1 + Scn (2 ^ kcnt d i)),
      if (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 then
        tri (H0c (2 ^ kcnt d i)) 0 j * tri (Scn (2 ^ kcnt d i)) ((Scn (2 ^ kcnt d i) : ℤ) + 1) h *
          triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) else 0) = cnt at hcnt
  -- the count is positive
  have hpos : 0 < cnt := by
    set Pr : ℝ := ((2 ^ kcnt d i : ℕ) : ℝ) with hPr
    set Hr : ℝ := (H0c (2 ^ kcnt d i) : ℝ) with hHr
    set Sr : ℝ := (Scn (2 ^ kcnt d i) : ℝ) with hSr
    set Rr : ℝ := (Rcn (2 ^ kcnt d i) : ℝ) with hRr
    have hPr0 : (36028797018963968 : ℝ) ≤ Pr := by rw [hPr]; exact_mod_cast hPbig
    have hHr' : Pr / 10000 - 1 ≤ Hr := by
      have h := Nat.lt_div_mul_add (a := 2 ^ kcnt d i) (by norm_num : 0 < 10000)
      have h' : ((2 ^ kcnt d i : ℕ) : ℝ) < ((2 ^ kcnt d i / 10000 * 10000 + 10000 : ℕ) : ℝ) := by
        exact_mod_cast h
      rw [hHr, hPr]; unfold H0c; push_cast at h' ⊢; linarith
    have hSr' : 4 / 100 * Pr - 1 ≤ Sr := by
      have h := Nat.lt_div_mul_add (a := 4 * 2 ^ kcnt d i) (by norm_num : 0 < 100)
      have h' : ((4 * 2 ^ kcnt d i : ℕ) : ℝ) < ((4 * 2 ^ kcnt d i / 100 * 100 + 100 : ℕ) : ℝ) := by
        exact_mod_cast h
      rw [hSr, hPr]; unfold Scn; push_cast at h' ⊢; linarith
    have hH0 : (1 : ℝ) ≤ Hr := by rw [hHr]; exact_mod_cast hH1
    have hS0 : (1 : ℝ) ≤ Sr := by rw [hSr]; exact_mod_cast hS1
    have hR0 : (1 : ℝ) ≤ Rr := by rw [hRr]; exact_mod_cast hR1
    have hPpos : (0 : ℝ) < Pr := by linarith
    have hkey := k5_main hPr0 hHr' hSr'
    obtain ⟨hc1, _⟩ := abs_le.mp hcnt
    have hMr : Hr ^ 2 * (5 / 100 * Sr ^ 2 * Rr) / Pr ≤ Hr ^ 2 * Mm / Pr :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hM (by positivity)) hPpos.le
    have hid : Hr ^ 2 * (5 / 100 * Sr ^ 2 * Rr) / Pr - Hr * √Pr * Sr * Rr =
        Hr * Sr * Rr / Pr * (5 / 100 * Hr * Sr - Pr * √Pr) := by
      first | (field_simp; done) | (field_simp; ring)
    have hfac : 0 < Hr * Sr * Rr / Pr * (5 / 100 * Hr * Sr - Pr * √Pr) := by
      apply mul_pos (by positivity); linarith
    linarith
  -- one term of the count is positive: a solution inside both triangles
  obtain ⟨j, h, hj, hh, hcong, hpos'⟩ : ∃ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) ∧
      |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) ∧
      (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 ∧
      0 < triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) := by
    by_contra hnone
    push Not at hnone
    have hle0 : cnt ≤ 0 := by
      rw [← hcdef]
      refine Finset.sum_nonpos (fun j hjm => Finset.sum_nonpos (fun h hhm => ?_))
      split_ifs with hc
      · rw [Finset.mem_Ioo] at hjm hhm
        have hjj : |j| < (H0c (2 ^ kcnt d i) : ℤ) := abs_lt.mpr ⟨by linarith, by linarith⟩
        have hhh : |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) :=
          abs_lt.mpr ⟨by linarith, by linarith⟩
        have h0 := le_antisymm (hnone j h hjj hhh hc) (k5_triP_nonneg _ _ _ _)
        rw [h0, mul_zero]
      · exact le_rfl
    linarith
  obtain ⟨h1, h2, h3, h4, heq⟩ := hmatch j h hj hh hcong hpos'
  exact hW.disjoint _ _ h3 h4 h1 h2 heq

end F12S.R12

#print axioms F12S.R12.count_end
