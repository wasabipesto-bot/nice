import R9C6Phase8

/-!
# Round 9, leg L11, part 9: the whole alias sum of one line mode `k ≤ 32` (`R9C6Phase9`)

`Σ_j G(j) ≤ Σ_{i ≤ 2R₀} inner62(k, i) + 2/(3π⁴a²(R₀ − 32L − 1)³)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_aR_eq : LayerI.C62.aR = aTL := by
  unfold LayerI.C62.aR aTL LayerI.C62.M; norm_num

theorem l11_Icc_map (R₀ : ℕ) :
    Finset.Icc (-(R₀ : ℤ)) R₀ = (range (2 * R₀ + 1)).image (fun i : ℕ => (i : ℤ) - R₀) := by
  ext j
  simp only [mem_Icc, mem_image, mem_range]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨(j + R₀).toNat, by omega, by omega⟩
  · rintro ⟨i, hi, rfl⟩
    constructor <;> omega

set_option maxHeartbeats 1000000 in
theorem l11_jsum (hC5 : l11_C5Type) {m : ℕ} (hm : 1000000000 ≤ m) (L N r u k : ℕ) (hk : k ≤ 32)
    (hL1 : 1 ≤ L) (hL2 : L ≤ 2) (hr : 1 ≤ r) :
    Summable (l11_G m L N r u k) ∧
    ∑' j, l11_G m L N r u k j ≤
      ∑ i ∈ range (2 * LayerI.C62.Rr L + 1), LayerI.C62.inner62 L N r u k i +
        2 / (3 * π ^ 4 * LayerI.C62.aR ^ 2 * ((LayerI.C62.Rr L : ℝ) - 32 * L - 1) ^ 3) := by
  set R₀ := LayerI.C62.Rr L with hR₀
  set c : ℝ := ((32 * L + 1 : ℕ) : ℝ) with hc
  have hR₀ge : 32 * L + 32 ≤ R₀ := by rw [hR₀]; unfold LayerI.C62.Rr; omega
  have hcR : c + 1 ≤ (R₀ : ℝ) := by
    rw [hc]; have : ((32 * L + 1 : ℕ) : ℝ) + 1 ≤ ((32 * L + 32 : ℕ) : ℝ) := by push_cast; linarith
    exact this.trans (by exact_mod_cast hR₀ge)
  obtain ⟨hΦs, hΦt⟩ := l11_tail4_int hcR
  set G := l11_G m L N r u k with hG
  set K : ℝ := 1 / (π ^ 4 * aTL ^ 2) with hK
  have hK0 : 0 ≤ K := by positivity
  set Gin : ℤ → ℝ := fun j => if |j| ≤ (R₀ : ℤ) then G j else 0 with hGin
  set Gout : ℤ → ℝ := fun j => if |j| ≤ (R₀ : ℤ) then 0 else G j with hGout
  have hsplit : G = fun j => Gin j + Gout j := by
    funext j; simp only [hGin, hGout]; split_ifs <;> ring
  have hG0 := l11_G_nonneg m L N r u k
  -- the outer part
  have hout : ∀ j, Gout j ≤ K * (if (R₀ : ℤ) < |j| then 1 / ((|j| : ℝ) - c) ^ 4 else 0) := by
    intro j
    simp only [hGout]
    by_cases h1 : |j| ≤ (R₀ : ℤ)
    · rw [if_pos h1, if_neg (by omega)]; simp
    · rw [if_neg h1, if_pos (by omega)]
      have hj : c < (|j| : ℝ) := by
        have h3 : (R₀ : ℤ) < |j| := by omega
        have := (Int.cast_lt (R := ℝ)).mpr h3
        push_cast at this; linarith
      exact l11_G_tail hm L N r u k hk hL2 hr j hj
  have hout0 : ∀ j, 0 ≤ Gout j := by intro j; simp only [hGout]; split_ifs; exact le_rfl; exact hG0 j
  have houtS : Summable Gout := Summable.of_nonneg_of_le hout0 hout (hΦs.mul_left K)
  have houtT : ∑' j, Gout j ≤ K * (2 / (3 * ((R₀ : ℝ) - c) ^ 3)) := by
    refine (houtS.tsum_le_tsum hout (hΦs.mul_left K)).trans ?_
    rw [tsum_mul_left]
    exact mul_le_mul_of_nonneg_left hΦt hK0
  -- the inner part
  have hinZ : ∀ j ∉ Finset.Icc (-(R₀ : ℤ)) R₀, Gin j = 0 := by
    intro j hj
    simp only [hGin]
    rw [if_neg]
    intro h; apply hj; rw [mem_Icc]; exact abs_le.mp h
  have hinS : Summable Gin := summable_of_ne_finset_zero hinZ
  have hinT : ∑' j, Gin j = ∑ j ∈ Finset.Icc (-(R₀ : ℤ)) R₀, G j := by
    rw [tsum_eq_sum hinZ]
    apply sum_congr rfl
    intro j hj
    rw [mem_Icc] at hj
    simp only [hGin, if_pos (abs_le.mpr hj)]
  have hfin : ∑ j ∈ Finset.Icc (-(R₀ : ℤ)) R₀, G j ≤
      ∑ i ∈ range (2 * R₀ + 1), LayerI.C62.inner62 L N r u k i := by
    rw [l11_Icc_map, sum_image (fun a _ b _ h => by simpa using h)]
    apply sum_le_sum
    intro i _
    exact l11_G_le_inner hC5 hm L N r u k i
  have hS : Summable G := by rw [hsplit]; exact hinS.add houtS
  refine ⟨hS, ?_⟩
  have htot : ∑' j, G j = ∑' j, Gin j + ∑' j, Gout j := by
    rw [hsplit]; exact hinS.tsum_add houtS
  have hconv : K * (2 / (3 * ((R₀ : ℝ) - c) ^ 3)) =
      2 / (3 * π ^ 4 * LayerI.C62.aR ^ 2 * ((LayerI.C62.Rr L : ℝ) - 32 * L - 1) ^ 3) := by
    rw [l11_aR_eq, hK, hc, ← hR₀]; push_cast
    have : (R₀ : ℝ) - (32 * L + 1) = (R₀ : ℝ) - 32 * L - 1 := by ring
    rw [this]; field_simp
  rw [htot, hinT]
  linarith

end F12S.R9
