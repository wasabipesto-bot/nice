import R12K5End
import R15K5aSetup
import R15K3Mass
import R15K4Sep
import R15Defs

/-!
# Round 15, leg K5 (`R15K5End`): TD §6, conclusion

Leg module, proved (builder 2). The statement is the frozen one of `F12S/DESIGN-ROUND15.md` Part 3, unchanged.
Model module: `R12K5End`. Round 12's `count2'` and `quad2` are used as they are; K5a `count_setup41`, K4
`sep_noncube41` and K3 `mass41` give the set-up, the separation and the mass at the step `s = w·y²` (odd); the
count is positive since `.003·H₀·S > P·√P` at `P ≥ 2^55` (`k541_main`, the designer's test proof `t1_pos`), so one
of its terms is: a solution inside both triangles, which `count_setup41` turns into a square–cube match against
`Window.disjoint`. Helpers carry the prefix `k541_`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

lemma k541_triP_nonneg (N R : ℕ) (z₀ z : ℤ) : 0 ≤ triP N R z₀ z := by
  unfold triP
  refine Finset.sum_nonneg (fun z' _ => ?_)
  split_ifs
  · exact le_max_left _ _
  · exact le_rfl

/-- the real inequality of the count: `.003·H₀·S > P·√P` for `P ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋` (the
designer's test proof `t1_pos`) -/
lemma k541_main {P H S : ℝ} (hP : 36028797018963968 ≤ P) (hH : P / 10000 - 1 ≤ H) (hS : 4 / 100 * P - 1 ≤ S) :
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

set_option maxHeartbeats 1000000 in
/-- K5 `count_end41` (TD §6, conclusion): an end of length `E₀` in the row `d` has no relation with
`(q, |t|)` in `NonCube41 d` (from K5a, round 12's `count2'` with `Bq = H₀√P` from `quad2`, K3 with K4: the count
is positive, and a solution contradicts `Window.disjoint`). Round 12's `count_end` -/
theorem count_end41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    False := by
  have hrow' := hrow
  obtain ⟨hy, hr⟩ := hrow'
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hr with ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  obtain ⟨ε, A, lo, hi, k₀, p₀, u₀, z₀, U, V, c, hW, hUV, hmatch⟩ :=
    count_setup41 hi58 hrow hx1 hxm hend hrel hco hmem
  -- sizes: `P = 2^k ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋`, `R = ⌊.004P⌋`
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
  have hR1 : 1 ≤ Rcn41 (2 ^ kcnt d i) := by unfold Rcn41; omega
  have hRP : Rcn41 (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by unfold Rcn41; omega
  -- `y` odd
  obtain ⟨w, hw⟩ := hy
  have hwo : Odd ((wrow d : ℕ) : ℤ) := by
    unfold wrow; split
    · exact ⟨1, by norm_num⟩
    · exact ⟨0, by norm_num⟩
  have hs : Odd ((wrow d : ℤ) * (y : ℤ) ^ 2) := by
    have : Odd (y : ℤ) := ⟨w, by rw [hw]; push_cast; ring⟩
    exact hwo.mul this.pow
  have hcop : IsCoprime ((wrow d : ℤ) * (y : ℤ) ^ 2) ((2 ^ kcnt d i : ℕ) : ℤ) := by
    obtain ⟨m', hm'⟩ := hs
    have h2 : IsCoprime ((wrow d : ℤ) * (y : ℤ) ^ 2) 2 := ⟨1, -m', by rw [hm']; ring⟩
    have := h2.pow_right (n := kcnt d i)
    push_cast; exact this
  have hy' : Odd y := ⟨w, hw⟩
  -- (8) from K2, the separation from K4, the mass from K3, the count from K1 (corrected)
  have h8 := quad2 (k := kcnt d i) hH1 hHP (c := c) hUV
  have hsep := sep_noncube41 hi58 hd hy' hrel hmem
  have hM := mass41 hk20 hs hsep u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
  have hcnt := count2' (P := 2 ^ kcnt d i) (H₀ := H0c (2 ^ kcnt d i)) (S := Scn (2 ^ kcnt d i))
    (R := Rcn41 (2 ^ kcnt d i)) hP1 hH1 hS1 hSP hR1 hRP hcop
    (fun j => U * (j * (j - 1) / 2) + V * j + c) u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
    (Bq := (H0c (2 ^ kcnt d i) : ℝ) * √((2 ^ kcnt d i : ℕ) : ℝ)) h8 (by positivity)
  dsimp only at hcnt
  generalize hMdef : (∑ h ∈ Finset.Ioo ((Scn (2 ^ kcnt d i) : ℤ) + 1 - Scn (2 ^ kcnt d i))
      ((Scn (2 ^ kcnt d i) : ℤ) + 1 + Scn (2 ^ kcnt d i)),
      tri (Scn (2 ^ kcnt d i)) ((Scn (2 ^ kcnt d i) : ℤ) + 1) h *
        triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) = Mm at hcnt hM
  generalize hcdef : (∑ j ∈ Finset.Ioo (-(H0c (2 ^ kcnt d i) : ℤ)) (H0c (2 ^ kcnt d i)),
      ∑ h ∈ Finset.Ioo ((Scn (2 ^ kcnt d i) : ℤ) + 1 - Scn (2 ^ kcnt d i))
        ((Scn (2 ^ kcnt d i) : ℤ) + 1 + Scn (2 ^ kcnt d i)),
      if (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 then
        tri (H0c (2 ^ kcnt d i)) 0 j * tri (Scn (2 ^ kcnt d i)) ((Scn (2 ^ kcnt d i) : ℤ) + 1) h *
          triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) else 0) = cnt at hcnt
  -- the count is positive
  have hpos : 0 < cnt := by
    set Pr : ℝ := ((2 ^ kcnt d i : ℕ) : ℝ) with hPr
    set Hr : ℝ := (H0c (2 ^ kcnt d i) : ℝ) with hHr
    set Sr : ℝ := (Scn (2 ^ kcnt d i) : ℝ) with hSr
    set Rr : ℝ := (Rcn41 (2 ^ kcnt d i) : ℝ) with hRr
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
    have hkey := k541_main hPr0 hHr' hSr'
    obtain ⟨hc1, _⟩ := abs_le.mp hcnt
    have hMr : Hr ^ 2 * (3 / 1000 * Sr ^ 2 * Rr) / Pr ≤ Hr ^ 2 * Mm / Pr :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hM (by positivity)) hPpos.le
    have hid : Hr ^ 2 * (3 / 1000 * Sr ^ 2 * Rr) / Pr - Hr * √Pr * Sr * Rr =
        Hr * Sr * Rr / Pr * (3 / 1000 * Hr * Sr - Pr * √Pr) := by
      first | (field_simp; done) | (field_simp; ring)
    have hfac : 0 < Hr * Sr * Rr / Pr * (3 / 1000 * Hr * Sr - Pr * √Pr) := by
      apply mul_pos (by positivity); linarith
    linarith
  -- one term of the count is positive: a solution inside both triangles
  obtain ⟨j, h, hj, hh, hcong, hpos'⟩ : ∃ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) ∧
      |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) ∧
      (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 ∧
      0 < triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) := by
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
        have h0 := le_antisymm (hnone j h hjj hhh hc) (k541_triP_nonneg _ _ _ _)
        rw [h0, mul_zero]
      · exact le_rfl
    linarith
  obtain ⟨h1, h2, h3, h4, heq⟩ := hmatch j h hj hh hcong hpos'
  exact hW.disjoint _ _ h3 h4 h1 h2 heq

end F12S.R15
