import R9Defs
import R8NYw

/-!
# Round 9, leg L2, part A: B1 `series_U2` and the helpers of B2 (builder B)

TL §2 and §5 (`contrib/lumen/two-lifts/PROOF.md`). B1: the true series at `(w, h) = (.07, .029999)`,
`a = aTL` are below the finite upper values of the ledger (round 6's `tl_mass`, `tl_mom`; N1's `Ycoef_bounds`;
telescoping block tails). B2: the split of the aggregated sum into `C`, (5) or (6), and the line. Helper names
carry the prefix `l2_`.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R9

open Real Finset F12S F12S.R6 F12S.R6.C69 F12S.R8

/-! ## B1 -/

theorem l2_h2_pos : (0 : ℝ) < h2 := by unfold h2; norm_num

theorem l2_coef_xc (n : ℕ) (hn : 1 ≤ n) : |coef w2 h2 (n : ℤ)| = F12S.R8.S.xc w2 h2 n := by
  have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have hnr : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hd : (0 : ℝ) < π ^ 2 * h2 * ((n : ℤ) : ℝ) ^ 2 :=
    mul_pos (mul_pos (pow_pos pi_pos 2) l2_h2_pos) (pow_pos (by exact_mod_cast hnr) 2)
  unfold coef F12S.R8.S.xc
  rw [if_neg hn0, abs_div, abs_of_pos hd]
  push_cast
  rfl

/-- the envelope constant `K = 1/(π²h)` -/
noncomputable abbrev l2_K : ℝ := 1 / (π ^ 2 * h2)

theorem l2_K_pos : 0 < l2_K := by have := l2_h2_pos; unfold l2_K; positivity

theorem l2_env {n : ℤ} (hn : n ≠ 0) : |coef w2 h2 n| ≤ l2_K / ((n.natAbs : ℕ) : ℝ) ^ 2 := by
  have h := coef_abs_le (w := w2) l2_h2_pos hn
  rw [F12S.R8.NY.natAbs_sq]
  refine h.trans (le_of_eq ?_)
  unfold l2_K
  field_simp

theorem l2_ev (n : ℤ) : |coef w2 h2 n| = |coef w2 h2 (n.natAbs : ℤ)| := by
  rcases Int.natAbs_eq n with h | h
  · rw [← h]
  · conv_lhs => rw [h]
    rw [coef_neg]

theorem l2_Icc_range (f : ℕ → ℝ) : ∑ j ∈ Icc (1 : ℕ) 4096, f j = ∑ n ∈ range 4096, f (n + 1) := by
  rw [show Icc (1 : ℕ) 4096 = Ico 1 (1 + 4096) from rfl, Finset.sum_Ico_eq_sum_range]
  apply Finset.sum_congr rfl; intro n _; rw [add_comm]

theorem l2_u : (∑' j : ℤ, if j = 0 then 0 else |coef w2 h2 j|) ≤ F12S.R8.S.uU w2 h2 := by
  have h := tl_mass (c := fun n => |coef w2 h2 n|) l2_K_pos.le (fun n => abs_nonneg _) l2_ev
    (fun n hn => l2_env hn) (S1 := ∑ j ∈ Icc (1 : ℕ) 4096, F12S.R8.S.xc w2 h2 j)
    (le_of_eq (Finset.sum_congr rfl (fun j hj => l2_coef_xc j (Finset.mem_Icc.mp hj).1)))
  refine h.trans (le_of_eq ?_)
  unfold F12S.R8.S.uU
  rw [l2_Icc_range, Finset.mul_sum]
  unfold l2_K
  have := l2_h2_pos
  have hπ : π ≠ 0 := pi_ne_zero
  congr 1
  field_simp

theorem l2_D1 : (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * |coef w2 h2 j|) ≤ F12S.R8.S.u1U w2 h2 := by
  have h := tl_mom (c := fun n => |coef w2 h2 n|) l2_K_pos.le (fun n => abs_nonneg _) l2_ev
    (fun n hn => l2_env hn) (S2 := ∑ j ∈ Icc (1 : ℕ) 4096, √(j : ℝ) * F12S.R8.S.xc w2 h2 j)
    (le_of_eq (Finset.sum_congr rfl (fun j hj => by
      rw [l2_coef_xc j (Finset.mem_Icc.mp hj).1])))
  refine h.trans (le_of_eq ?_)
  unfold F12S.R8.S.u1U
  rw [l2_Icc_range, Finset.mul_sum]
  unfold l2_K
  have := l2_h2_pos
  have hπ : π ≠ 0 := pi_ne_zero
  congr 1
  · apply Finset.sum_congr rfl; intro n _; ring
  · field_simp; try ring

theorem l2_aTL_pos : 0 < aTL := by unfold aTL; norm_num
theorem l2_aTL_lt : aTL < 1 / 2 := by unfold aTL; norm_num

theorem l2_YR_eq : LayerI.C62.YR = YTL := by
  unfold LayerI.C62.YR YTL LayerI.C62.aR aTL
  norm_num [LayerI.C62.M]

theorem l2_Y_env {i : ℤ} (hi : i ≠ 0) : Ycoef aTL i ≤ YTL / ((i.natAbs : ℕ) : ℝ) ^ 2 := by
  have hb := (Ycoef_bounds l2_aTL_pos l2_aTL_lt.le hi).2
  rw [F12S.R8.NY.natAbs_sq]
  refine hb.trans (le_of_eq ?_)
  unfold YTL
  have : (i : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hi
  have := l2_aTL_pos
  have hπ : π ≠ 0 := pi_ne_zero
  field_simp

theorem l2_YTL_pos : 0 < YTL := by have := l2_aTL_pos; unfold YTL; positivity

theorem l2_K_bound : (∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) ≤ LayerI.C62.KU := by
  have hY := l2_YTL_pos
  set S64 : ℝ := ∑ j ∈ range 64, 1 / (((j + 1 : ℕ) : ℝ) * √((j + 1 : ℕ) : ℝ)) with hS64
  have h := int_tail (φ := fun k => if 0 < k then YTL * (1 / ((k : ℝ) * Real.sqrt k)) else 0)
    (fun k => by split_ifs <;> positivity) (C := YTL * (S64 + 1 / 4)) (by
      have : 0 ≤ S64 := Finset.sum_nonneg (fun j _ => by positivity)
      positivity)
    (fun T => by
      have ht := F12S.R8.NY.tele32 64 T
      rw [if_neg (by norm_num)] at ht
      have e64 : (2 : ℝ) / Real.sqrt ((64 : ℕ) : ℝ) = 1 / 4 := by
        rw [show ((64 : ℕ) : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
      rw [e64] at ht
      have hsmall : ∑ k ∈ T, (if 0 < k ∧ k ≤ 64 then 1 / ((k : ℝ) * Real.sqrt k) else 0) ≤ S64 := by
        rw [← Finset.sum_filter]
        calc ∑ k ∈ T.filter (fun k => 0 < k ∧ k ≤ 64), 1 / ((k : ℝ) * Real.sqrt k)
            ≤ ∑ k ∈ Icc (1 : ℕ) 64, 1 / ((k : ℝ) * Real.sqrt k) := by
              apply Finset.sum_le_sum_of_subset_of_nonneg
              · intro k hk; simp only [Finset.mem_filter] at hk; simp only [Finset.mem_Icc]; omega
              · intro k _ _; positivity
          _ = S64 := by
              rw [hS64, show Icc (1 : ℕ) 64 = Ico 1 (1 + 64) from rfl, Finset.sum_Ico_eq_sum_range]
              apply Finset.sum_congr rfl; intro n _; rw [add_comm]
      calc ∑ k ∈ T, (if 0 < k then YTL * (1 / ((k : ℝ) * Real.sqrt k)) else 0)
          = YTL * (∑ k ∈ T, (if 0 < k ∧ k ≤ 64 then 1 / ((k : ℝ) * Real.sqrt k) else 0) +
              ∑ k ∈ T, (if 64 < k then 1 / ((k : ℝ) * Real.sqrt k) else 0)) := by
            rw [← Finset.sum_add_distrib, Finset.mul_sum]
            apply Finset.sum_congr rfl; intro k _
            by_cases h1 : 0 < k <;> by_cases h2 : k ≤ 64 <;> simp [h1, h2] <;> omega
        _ ≤ YTL * (S64 + 1 / 4) := mul_le_mul_of_nonneg_left (add_le_add hsmall ht) hY.le)
    (fun n => if n = 0 then 0 else √|(n : ℝ)| * Ycoef aTL n)
    (fun n => by
      by_cases h0 : n = 0
      · subst h0; simp
      · simp only [if_neg h0]
        have hm : 0 < n.natAbs := Int.natAbs_pos.mpr h0
        rw [if_pos hm]
        have hm' : (0 : ℝ) < (n.natAbs : ℝ) := by exact_mod_cast hm
        have habs : |(n : ℝ)| = ((n.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
        rw [habs]
        calc √((n.natAbs : ℕ) : ℝ) * Ycoef aTL n ≤ √((n.natAbs : ℕ) : ℝ) * (YTL / ((n.natAbs : ℕ) : ℝ) ^ 2) :=
              mul_le_mul_of_nonneg_left (l2_Y_env h0) (Real.sqrt_nonneg _)
          _ = YTL * (1 / (((n.natAbs : ℕ) : ℝ) * √((n.natAbs : ℕ) : ℝ))) := by
              rw [F12S.R8.NY.sqrt_div_sq hm']; ring)
  refine h.trans (le_of_eq ?_)
  unfold LayerI.C62.KU
  rw [l2_YR_eq]
  ring

/-! ### the block bounds -/

/-- the `b`-th block `17+32b … 48+32b` -/
abbrev l2_blk (b : ℕ) : Finset ℤ := Icc ((17 : ℤ) + 32 * b) (48 + 32 * b)

theorem l2_blocks (z : ℤ → ℝ) (hz0 : ∀ j, 0 ≤ z j) (β : ℕ → ℝ)
    (hβ : ∀ b : ℕ, b < 127 → ∀ j ∈ l2_blk b, z j ≤ β b) (F : ℕ → ℝ) (hF0 : ∀ b, 0 ≤ F b)
    (hF : ∀ b : ℕ, 127 ≤ b → ∀ j ∈ l2_blk b, z j ≤ F b) {E : ℝ}
    (hE : ∀ n, ∑ b ∈ range n, (if 128 ≤ b then F b else 0) ≤ E) :
    ∑' b : ℕ, (⨆ j : l2_blk b, z j) ≤ ∑ b ∈ range 127, β b + F 127 + E := by
  have hβ0 : ∀ b, b < 127 → 0 ≤ β b := fun b hb =>
    le_trans (hz0 _) (hβ b hb (17 + 32 * (b : ℤ)) (by simp only [Finset.mem_Icc]; omega))
  set Mx : ℕ → ℝ := fun b => ⨆ j : l2_blk b, z j with hMx
  have hM0 : ∀ b, 0 ≤ Mx b := fun b => Real.iSup_nonneg (fun j => hz0 _)
  have hMβ : ∀ b, b < 127 → Mx b ≤ β b := fun b hb => Real.iSup_le (fun j => hβ b hb _ j.2) (hβ0 b hb)
  have hMF : ∀ b, 127 ≤ b → Mx b ≤ F b := fun b hb => Real.iSup_le (fun j => hF b hb _ j.2) (hF0 b)
  show ∑' b : ℕ, Mx b ≤ _
  apply Real.tsum_le_of_sum_range_le hM0
  intro n
  calc ∑ b ∈ range n, Mx b
      ≤ ∑ b ∈ range n, ((if b < 127 then β b else 0) + (if b = 127 then F 127 else 0) +
          (if 128 ≤ b then F b else 0)) := by
        apply Finset.sum_le_sum; intro b _
        by_cases h1 : b < 127
        · rw [if_pos h1, if_neg (by omega), if_neg (by omega)]; simpa using hMβ b h1
        · by_cases h2 : b = 127
          · subst h2; rw [if_neg (by omega), if_pos rfl, if_neg (by omega)]; simpa using hMF 127 le_rfl
          · rw [if_neg h1, if_neg h2, if_pos (by omega)]; simpa using hMF b (by omega)
    _ = ∑ b ∈ range n, (if b < 127 then β b else 0) + ∑ b ∈ range n, (if b = 127 then F 127 else 0) +
          ∑ b ∈ range n, (if 128 ≤ b then F b else 0) := by
        rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    _ ≤ ∑ b ∈ range 127, β b + F 127 + E := by
        apply add_le_add (add_le_add _ _) (hE n)
        · rw [← Finset.sum_filter]
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro b hb; simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢; omega
          · intro b hb _; exact hβ0 b (Finset.mem_range.mp hb)
        · rw [Finset.sum_ite_eq']
          split_ifs
          · exact le_rfl
          · exact hF0 127

theorem l2_blk_mem {b : ℕ} {j : ℤ} (hj : j ∈ l2_blk b) : 17 + 32 * (b : ℤ) ≤ j ∧ j ≤ 48 + 32 * (b : ℤ) :=
  Finset.mem_Icc.mp hj

/-- a block point as `17 + 32b + l`, `l < 32` -/
theorem l2_blk_pt {b : ℕ} {j : ℤ} (hj : j ∈ l2_blk b) :
    ∃ l : ℕ, l < 32 ∧ j = ((17 + 32 * b + l : ℕ) : ℤ) := by
  have h := l2_blk_mem hj
  exact ⟨(j - 17 - 32 * b).toNat, by omega, by push_cast; omega⟩

theorem l2_tail_sq (n : ℕ) :
    ∑ b ∈ range n, (if 128 ≤ b then l2_K / ((17 : ℝ) + 32 * b) ^ 2 else 0) ≤ l2_K / (32 * (32 * 128 + 1)) := by
  have hK := l2_K_pos
  have := F12S.R8.NY.tele_range (F := fun b => l2_K / ((17 : ℝ) + 32 * b) ^ 2)
    (G := fun b => l2_K / (32 * (32 * (b : ℝ) + 1))) 128 (fun b _ => by
      have hb : (0 : ℝ) ≤ b := Nat.cast_nonneg b
      push_cast
      have e : l2_K / (32 * (32 * (b : ℝ) + 1)) - l2_K / (32 * (32 * ((b : ℝ) + 1) + 1)) =
          l2_K * (1 / ((32 * (b : ℝ) + 1) * (32 * b + 33))) := by field_simp; ring
      rw [e, div_eq_mul_one_div l2_K]
      apply mul_le_mul_of_nonneg_left _ hK.le
      apply one_div_le_one_div_of_le (by positivity)
      nlinarith) (fun b => by positivity) n
  simpa using this

theorem l2_tail_32 (n : ℕ) :
    ∑ b ∈ range n, (if 128 ≤ b then l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b)) else 0) ≤
      l2_K / 16 / √(32 * 128 - 15) := by
  have hK := l2_K_pos
  have := F12S.R8.NY.tele_range (F := fun b => l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b)))
    (G := fun b => l2_K / 16 / √(32 * (b : ℝ) - 15)) 128 (fun b hb => by
      have hb' : (128 : ℝ) ≤ b := by exact_mod_cast hb
      have st := tl_step32 (x := 32 * (b : ℝ) - 15) (y := 17 + 32 * b) (by linarith) (by linarith)
      have e : 2 / ((17 : ℝ) + 32 * b - (32 * b - 15)) = 1 / 16 := by ring_nf
      rw [e] at st
      have := mul_le_mul_of_nonneg_left st hK.le
      push_cast
      have e2 : 32 * ((b : ℝ) + 1) - 15 = 17 + 32 * b := by ring
      rw [e2]
      have e3 : l2_K * (1 / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b))) =
          l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b)) := by ring
      have e4 : l2_K * (1 / 16 * (1 / √(32 * (b : ℝ) - 15) - 1 / √(17 + 32 * b))) =
          l2_K / 16 / √(32 * (b : ℝ) - 15) - l2_K / 16 / √(17 + 32 * b) := by ring
      linarith) (fun b => by positivity) n
  simpa using this

theorem l2_x_le_sup (b : ℕ) (hb : b < 127) (j : ℤ) (hj : j ∈ l2_blk b) :
    |coef w2 h2 j| ≤ (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => F12S.R8.S.xc w2 h2 (17 + 32 * b + l)) := by
  obtain ⟨l, hl, rfl⟩ := l2_blk_pt hj
  rw [l2_coef_xc _ (by omega)]
  exact Finset.le_sup' (fun l => F12S.R8.S.xc w2 h2 (17 + 32 * b + l)) (Finset.mem_range.mpr hl)

theorem l2_sx_le_sup (b : ℕ) (hb : b < 127) (j : ℤ) (hj : j ∈ l2_blk b) :
    √|(j : ℝ)| * |coef w2 h2 j| ≤ (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((17 + 32 * b + l : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + 32 * b + l)) := by
  obtain ⟨l, hl, rfl⟩ := l2_blk_pt hj
  rw [l2_coef_xc _ (by omega), Int.cast_natCast, abs_of_nonneg (Nat.cast_nonneg _)]
  exact Finset.le_sup' (fun l => √((17 + 32 * b + l : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + 32 * b + l))
    (Finset.mem_range.mpr hl)

theorem l2_env_blk (b : ℕ) (j : ℤ) (hj : j ∈ l2_blk b) :
    |coef w2 h2 j| ≤ l2_K / ((17 : ℝ) + 32 * b) ^ 2 := by
  have h := l2_blk_mem hj
  have hj0 : j ≠ 0 := by omega
  refine (l2_env hj0).trans ?_
  apply div_le_div_of_nonneg_left l2_K_pos.le (by positivity)
  have : (17 : ℝ) + 32 * b ≤ ((j.natAbs : ℕ) : ℝ) := by
    rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast (by omega : (0 : ℤ) < j))]
    exact_mod_cast h.1
  have h0 : (0 : ℝ) ≤ (17 : ℝ) + 32 * b := by positivity
  nlinarith

theorem l2_senv_blk (b : ℕ) (j : ℤ) (hj : j ∈ l2_blk b) :
    √|(j : ℝ)| * |coef w2 h2 j| ≤ l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b)) := by
  have h := l2_blk_mem hj
  have hj0 : j ≠ 0 := by omega
  have hjpos : (0 : ℤ) < j := by omega
  have habs : |(j : ℝ)| = ((j.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
  rw [habs]
  set y : ℝ := ((j.natAbs : ℕ) : ℝ) with hy
  have hy17 : (17 : ℝ) + 32 * b ≤ y := by
    rw [hy, Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast hjpos)]
    exact_mod_cast h.1
  have hy0 : 0 < y := by have : (0 : ℝ) ≤ b := Nat.cast_nonneg b; linarith
  calc √y * |coef w2 h2 j| ≤ √y * (l2_K / y ^ 2) := mul_le_mul_of_nonneg_left (l2_env hj0) (Real.sqrt_nonneg _)
    _ = l2_K / (y * √y) := F12S.R8.NY.sqrt_div_sq hy0
    _ ≤ l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b)) := by
        apply div_le_div_of_nonneg_left l2_K_pos.le (by positivity)
        exact mul_le_mul hy17 (Real.sqrt_le_sqrt hy17) (Real.sqrt_nonneg _) hy0.le

theorem l2_central_le (f : ℤ → ℝ) (g : ℕ → ℝ) (hf : ∀ j : ℤ, 1 ≤ j → j ≤ 16 → f j ≤ g (j - 1).toNat) :
    (⨆ j : Icc (1 : ℤ) 16, f j) ≤ (range 16).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) g := by
  haveI : Nonempty (Icc (1 : ℤ) 16) := ⟨⟨1, by simp⟩⟩
  apply ciSup_le
  rintro ⟨j, hj⟩
  have h := Finset.mem_Icc.mp hj
  refine (hf j h.1 h.2).trans ?_
  exact Finset.le_sup' g (Finset.mem_range.mpr (by omega))

theorem l2_b0 : (⨆ j : Icc (1 : ℤ) 16, |coef w2 h2 j|) +
    2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), |coef w2 h2 j|) ≤ b05U := by
  have hc := l2_central_le (fun j => |coef w2 h2 j|) (fun j => F12S.R8.S.xc w2 h2 (j + 1)) (fun j h1 h2 => by
    have e : j = (((j - 1).toNat + 1 : ℕ) : ℤ) := by push_cast; omega
    conv_lhs => rw [e]
    rw [l2_coef_xc _ (by omega)])
  have hb := l2_blocks (fun j => |coef w2 h2 j|) (fun j => abs_nonneg _)
    (fun b => (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => F12S.R8.S.xc w2 h2 (17 + 32 * b + l))) l2_x_le_sup
    (fun b => l2_K / ((17 : ℝ) + 32 * b) ^ 2) (fun b => by have := l2_K_pos; positivity)
    (fun b _ j hj => l2_env_blk b j hj) l2_tail_sq
  have hK := l2_K_pos
  have ht : l2_K / ((17 : ℝ) + 32 * ((127 : ℕ) : ℝ)) ^ 2 + l2_K / (32 * (32 * 128 + 1)) ≤
      (1 / (π ^ 2 * h2)) * (1 / 4080 ^ 2 + 1 / (32 * 4080)) := by
    rw [show (1 / (π ^ 2 * h2)) = l2_K from rfl]
    have h1 : l2_K / ((17 : ℝ) + 32 * ((127 : ℕ) : ℝ)) ^ 2 ≤ l2_K / 4080 ^ 2 :=
      div_le_div_of_nonneg_left hK.le (by norm_num) (by norm_num)
    have h2' : l2_K / (32 * (32 * 128 + 1) : ℝ) ≤ l2_K / (32 * 4080) :=
      div_le_div_of_nonneg_left hK.le (by norm_num) (by norm_num)
    calc _ ≤ l2_K / 4080 ^ 2 + l2_K / (32 * 4080) := add_le_add h1 h2'
      _ = _ := by ring
  unfold b05U
  linarith

theorem l2_b1 : (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * |coef w2 h2 j|) +
    2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * |coef w2 h2 j|) ≤ b15U := by
  have hc := l2_central_le (fun j => √|(j : ℝ)| * |coef w2 h2 j|)
    (fun j => √((j + 1 : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (j + 1)) (fun j h1 h2 => by
      have e : j = (((j - 1).toNat + 1 : ℕ) : ℤ) := by push_cast; omega
      conv_lhs => rw [e]
      rw [l2_coef_xc _ (by omega), Int.cast_natCast, abs_of_nonneg (Nat.cast_nonneg _)])
  have hb := l2_blocks (fun j => √|(j : ℝ)| * |coef w2 h2 j|)
    (fun j => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _))
    (fun b => (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((17 + 32 * b + l : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + 32 * b + l))) l2_sx_le_sup
    (fun b => l2_K / (((17 : ℝ) + 32 * b) * √((17 : ℝ) + 32 * b))) (fun b => by have := l2_K_pos; positivity)
    (fun b _ j hj => l2_senv_blk b j hj) l2_tail_32
  have hK := l2_K_pos
  have h4080 : (4080 : ℝ) ^ (3 / 2 : ℝ) = 4080 * √4080 := by
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one,
      Real.sqrt_eq_rpow]
  have hs1 : √(4080 : ℝ) ≤ √(4081 : ℝ) := Real.sqrt_le_sqrt (by norm_num)
  have hs0 : 0 < √(4080 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  have ht : l2_K / (((17 : ℝ) + 32 * ((127 : ℕ) : ℝ)) * √((17 : ℝ) + 32 * ((127 : ℕ) : ℝ))) +
      l2_K / 16 / √(32 * 128 - 15) ≤
      (1 / (π ^ 2 * h2)) * (1 / (4080 : ℝ) ^ (3 / 2 : ℝ) + 2 / (32 * √(4080 : ℝ))) := by
    rw [show (1 / (π ^ 2 * h2)) = l2_K from rfl, h4080]
    have e1 : (17 : ℝ) + 32 * ((127 : ℕ) : ℝ) = 4081 := by norm_num
    have e2 : (32 * 128 - 15 : ℝ) = 4081 := by norm_num
    rw [e1, e2]
    have h1 : l2_K / (4081 * √(4081 : ℝ)) ≤ l2_K / (4080 * √4080) :=
      div_le_div_of_nonneg_left hK.le (by positivity) (mul_le_mul (by norm_num) hs1 hs0.le (by norm_num))
    have h2' : l2_K / 16 / √(4081 : ℝ) ≤ l2_K / 16 / √4080 :=
      div_le_div_of_nonneg_left (by positivity) hs0 hs1
    calc _ ≤ l2_K / (4080 * √(4080 : ℝ)) + l2_K / 16 / √4080 := add_le_add h1 h2'
      _ = _ := by field_simp; ring
  unfold b15U
  linarith

/-- B1 -/
theorem series_U2 :
    let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    (∑' j : ℤ, if j = 0 then 0 else x j) ≤ F12S.R8.S.uU w2 h2 ∧
    (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j) ≤ F12S.R8.S.u1U w2 h2 ∧
    (∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) ≤ LayerI.C62.KU ∧
    (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j) ≤ b05U ∧
    (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j) ≤ b15U :=
  ⟨l2_u, l2_D1, l2_K_bound, l2_b0, l2_b1⟩

/-! ## B2: preliminaries -/

theorem l2_x_even : EvenW (fun j => |coef w2 h2 j|) := xw_evenW l2_h2_pos
theorem l2_Y_even : EvenW (Ycoef aTL) := yw_evenW l2_aTL_pos l2_aTL_lt
theorem l2_Y_hasSum : HasSum (Ycoef aTL) 1 := Ycoef_hasSum l2_aTL_pos l2_aTL_lt
theorem l2_Y0 : Ycoef aTL 0 = Y0TL := by unfold Ycoef Y0TL; simp
theorem l2_x0 : |coef w2 h2 0| = w2 := by unfold coef w2; simp; norm_num

theorem l2_Y_le_one (i : ℤ) : Ycoef aTL i ≤ 1 :=
  le_hasSum l2_Y_hasSum i (fun j _ => l2_Y_even.1 j)

theorem l2_rN_pos {m : ℕ} (hm : 1000000000 ≤ m) (R i j : ℤ) : 0 < rN m R i j :=
  rN_pos (by omega) R i j

theorem l2_inv_sqrt_le_one {m : ℕ} (hm : 1000000000 ≤ m) (R i j : ℤ) : 1 / √(rN m R i j : ℝ) ≤ 1 := by
  have h1 : (1 : ℝ) ≤ (rN m R i j : ℝ) := by exact_mod_cast l2_rN_pos hm R i j
  rw [div_le_one (Real.sqrt_pos.mpr (by linarith))]
  calc (1 : ℝ) = √1 := Real.sqrt_one.symm
    _ ≤ _ := Real.sqrt_le_sqrt h1

/-- `√m/T ≤ √M/T₀` -/
theorem l2_sqrt_T {m : ℕ} (hm : 1000000000 ≤ m) {T : ℕ} (hT : (m : ℝ) / 20 - 3 ≤ T) :
    √(m : ℝ) / T ≤ √(1000000000 : ℝ) / (1000000000 / 20 - 3) := by
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hT0 : (0 : ℝ) < T := by linarith
  set s := √(m : ℝ) with hs
  set S := √(1000000000 : ℝ) with hS
  have hs2 : s ^ 2 = m := Real.sq_sqrt (by linarith)
  have hS2 : S ^ 2 = 1000000000 := Real.sq_sqrt (by norm_num)
  have hS0 : 0 < S := Real.sqrt_pos.mpr (by norm_num)
  have hSs : S ≤ s := Real.sqrt_le_sqrt hmR
  calc s / T ≤ s / ((m : ℝ) / 20 - 3) := by
        apply div_le_div_of_nonneg_left (by positivity) (by linarith) hT
    _ ≤ S / (1000000000 / 20 - 3) := by
        rw [div_le_div_iff₀ (by linarith) (by norm_num)]
        rw [← hs2, ← hS2]
        nlinarith [mul_nonneg (sub_nonneg.mpr hSs) (by positivity : (0 : ℝ) ≤ s * S / 20 + 3)]

theorem l2_rho {m : ℕ} (hm : 1000000000 ≤ m) (R i j : ℤ) {T : ℕ} (hT : (m : ℝ) / 20 - 3 ≤ T) :
    Lumen.Fejer.rho T (rN m R i j) ≤ 1 / √(rN m R i j : ℝ) + √(m : ℝ) / T := by
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hT0 : 0 < T := by have : (0 : ℝ) < T := by linarith
                         exact_mod_cast this
  refine (Lumen.Fejer.rho_le T _ hT0 (l2_rN_pos hm R i j)).trans ?_
  apply add_le_add le_rfl
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  exact Real.sqrt_le_sqrt (by exact_mod_cast rN_le R i j)

theorem l2_axis_i {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {i : ℤ} (hi : i ≠ 0) :
    1 / √(rN m R i 0 : ℝ) ≤ √|(i : ℝ)| / √(1000000000 : ℝ) := by
  have hax := (axis_den (by omega : 0 < m) hR hi).2
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have h := alpha_le_of (Z₀ := 1000000000) (by norm_num) (le_trans hmR hax)
  rwa [Real.sqrt_div' _ (by norm_num)] at h

theorem l2_axis_j {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {j : ℤ} (hj : j ≠ 0) :
    1 / √(rN m R 0 j : ℝ) ≤ √|(j : ℝ)| / √(1000000000 : ℝ) := by
  have hax := (axis_den (by omega : 0 < m) hR hj).1
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have h := alpha_le_of (Z₀ := 1000000000) (by norm_num) (le_trans hmR hax)
  rwa [Real.sqrt_div' _ (by norm_num)] at h

/-- `A = M^{-1/4}`, `A² = 1/√M` -/
theorem l2_A_sq : ((1000000000 : ℝ) ^ (-(1 / 4 : ℝ))) ^ 2 = 1 / √(1000000000 : ℝ) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), Real.sqrt_eq_rpow]
  rw [show (-(1 / 4 : ℝ)) * ((2 : ℕ) : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg (by norm_num)]
  exact (one_div _).symm

theorem l2_sq_le {p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (h : p ^ 2 ≤ q ^ 2) : p ≤ q := by
  nlinarith [sq_nonneg (p - q), sq_nonneg (p + q)]

/-- (5)'s first bound: off the line, `1/√r ≤ M^{-1/4}(√|i| + √|j|)` -/
theorem l2_off5 {m r : ℕ} (hm : 1000000000 ≤ m) (hr : 0 < r) {i j : ℤ}
    (hbig : (m : ℝ) ≤ (r : ℝ) ^ 2 * ((i : ℝ) ^ 2 + (j : ℝ) ^ 2)) :
    1 / √(r : ℝ) ≤ (1000000000 : ℝ) ^ (-(1 / 4 : ℝ)) * (√|(i : ℝ)| + √|(j : ℝ)|) := by
  set A := (1000000000 : ℝ) ^ (-(1 / 4 : ℝ)) with hA
  have hA0 : 0 ≤ A := Real.rpow_nonneg (by norm_num) _
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  set q := (i : ℝ) ^ 2 + (j : ℝ) ^ 2 with hq
  have hq0 : 0 ≤ q := by positivity
  set σ := √|(i : ℝ)| + √|(j : ℝ)| with hσ
  have hσ0 : 0 ≤ σ := by positivity
  -- 1/r ≤ √q/√M
  have h1 : 1 / (r : ℝ) ≤ √q / √(1000000000 : ℝ) := by
    have hsm : √(1000000000 : ℝ) ≤ √(m : ℝ) := Real.sqrt_le_sqrt hmR
    have hsm2 : √(m : ℝ) ≤ r * √q := by
      rw [← Real.sqrt_sq hrR.le, ← Real.sqrt_mul (sq_nonneg _)]
      exact Real.sqrt_le_sqrt hbig
    have hS0 : 0 < √(1000000000 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
    rw [div_le_div_iff₀ hrR hS0]
    linarith
  -- √q ≤ |i| + |j| ≤ σ²
  have h2 : √q ≤ σ ^ 2 := by
    have hi := Real.sq_sqrt (abs_nonneg (i : ℝ))
    have hj := Real.sq_sqrt (abs_nonneg (j : ℝ))
    have hij : √q ≤ |(i : ℝ)| + |(j : ℝ)| := by
      apply Real.sqrt_le_iff.mpr
      constructor
      · positivity
      · rw [hq, ← sq_abs (i : ℝ), ← sq_abs (j : ℝ)]; nlinarith [abs_nonneg (i : ℝ), abs_nonneg (j : ℝ)]
    have : |(i : ℝ)| + |(j : ℝ)| ≤ σ ^ 2 := by
      rw [hσ]; nlinarith [Real.sqrt_nonneg |(i : ℝ)|, Real.sqrt_nonneg |(j : ℝ)|]
    linarith
  apply l2_sq_le (by positivity) (mul_nonneg hA0 hσ0)
  rw [div_pow, one_pow, Real.sq_sqrt hrR.le, mul_pow, l2_A_sq]
  calc 1 / (r : ℝ) ≤ √q / √(1000000000 : ℝ) := h1
    _ ≤ σ ^ 2 / √(1000000000 : ℝ) := div_le_div_of_nonneg_right h2 (Real.sqrt_nonneg _)
    _ = 1 / √(1000000000 : ℝ) * σ ^ 2 := by ring

/-- the denominators along the line: `r(kL, kn) = r/gcd(|k|, r)` -/
theorem l2_line_val {m : ℕ} (hm : 1000000000 ≤ m) (R : ℤ) (L : ℕ) (n k : ℤ) (hk : k ≠ 0) :
    1 / √(rN m R (k * L) (k * n) : ℝ) =
      √(Nat.gcd k.natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ) := by
  rw [rN_mul_int (by omega) R L n k hk]
  set r := rN m R L n with hr
  have hr0 : 0 < r := l2_rN_pos hm R L n
  set g := Nat.gcd k.natAbs r with hg
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_right _ hr0
  have hgd : g ∣ r := Nat.gcd_dvd_right _ _
  rw [Nat.cast_div hgd (by exact_mod_cast hg0.ne'), Real.sqrt_div' _ (Nat.cast_nonneg _)]
  have : 0 < √(g : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hg0)
  have : 0 < √(r : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hr0)
  field_simp

/-! ## B2: the line, `(6)`, rank three -/

/-- the vector `(i, j)` lies on the line `(L, n)` -/
def l2_on (L : ℕ) (n i j : ℤ) : Prop := ∃ k : ℤ, i = k * L ∧ j = k * n

theorem l2_off_c {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hcop : Int.gcd L n = 1) {i j : ℤ} (hi : i ≠ 0)
    (hoff : ¬ l2_on L n i j) : (L : ℤ) * j - i * n ≠ 0 := by
  intro h
  have hc : IsCoprime (L : ℤ) n := Int.isCoprime_iff_gcd_eq_one.mpr hcop
  have hdvd : (L : ℤ) ∣ i * n := ⟨j, by linarith⟩
  obtain ⟨k, hk⟩ := hc.dvd_of_dvd_mul_right hdvd
  apply hoff
  refine ⟨k, by rw [hk]; ring, ?_⟩
  have hL0 : (L : ℤ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
  have h' : (L : ℤ) * j = i * n := by linarith
  have : (L : ℤ) * j = (L : ℤ) * (k * n) := by rw [h', hk]; ring
  exact mul_left_cancel₀ hL0 this

/-- TL (4): `m ≤ r(L,n)·r(i,j)·|Lj − in|` off the line -/
theorem l2_four {m : ℕ} (hm : 1000000000 ≤ m) (R : ℤ) (L : ℕ) (n i j : ℤ) (hc : (L : ℤ) * j - i * n ≠ 0) :
    (m : ℤ) ≤ (rN m R L n : ℤ) * (rN m R i j : ℤ) * |(L : ℤ) * j - i * n| := by
  have hm0 : 0 < m := by omega
  set y1 : ℤ := (L : ℤ) + n * R
  set y2 : ℤ := i + j * R
  set g1 := Int.gcd (m : ℤ) y1
  set g2 := Int.gcd (m : ℤ) y2
  have hg1m : g1 ∣ m := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hg2m : g2 ∣ m := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  obtain ⟨t1, ht1⟩ := (Int.gcd_dvd_right (m : ℤ) y1)
  obtain ⟨t2, ht2⟩ := (Int.gcd_dvd_right (m : ℤ) y2)
  have hr1 : (rN m R L n : ℤ) * g1 = m := by
    unfold rN; exact_mod_cast Nat.div_mul_cancel hg1m
  have hr2 : (rN m R i j : ℤ) * g2 = m := by
    unfold rN; exact_mod_cast Nat.div_mul_cancel hg2m
  have hdvd : (m : ℤ) ∣ (rN m R L n : ℤ) * (rN m R i j : ℤ) * ((L : ℤ) * j - i * n) := by
    have e : (L : ℤ) * j - i * n = j * y1 - n * y2 := by simp only [y1, y2]; ring
    rw [e]
    refine ⟨(rN m R i j : ℤ) * j * t1 - (rN m R L n : ℤ) * n * t2, ?_⟩
    rw [ht1, ht2]
    linear_combination ((rN m R i j : ℤ) * j * t1) * hr1 - ((rN m R L n : ℤ) * n * t2) * hr2
  have hpos : 0 < (rN m R L n : ℤ) * (rN m R i j : ℤ) * |(L : ℤ) * j - i * n| := by
    have := l2_rN_pos hm R L n; have := l2_rN_pos hm R i j
    have : 0 < |(L : ℤ) * j - i * n| := abs_pos.mpr hc
    positivity
  have h' : (m : ℤ) ∣ |(rN m R L n : ℤ) * (rN m R i j : ℤ) * ((L : ℤ) * j - i * n)| := (dvd_abs _ _).mpr hdvd
  rw [abs_mul, abs_mul, abs_of_nonneg (Nat.cast_nonneg _), abs_of_nonneg (Nat.cast_nonneg _)] at h'
  exact Int.le_of_dvd hpos h'

/-- (6): off the line, `1/√r(i,j) ≤ √D2 (√|i| + √|j|)/√M` once `r(L,n)·max(L,N) ≤ D2` -/
theorem l2_off6 {m : ℕ} (hm : 1000000000 ≤ m) (R : ℤ) {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hcop : Int.gcd L n = 1)
    {D2 : ℕ} (hD : rN m R L n * max L n.natAbs ≤ D2) {i j : ℤ} (hi : i ≠ 0) (hoff : ¬ l2_on L n i j) :
    1 / √(rN m R i j : ℝ) ≤ √(D2 : ℝ) * (√|(i : ℝ)| + √|(j : ℝ)|) / √(1000000000 : ℝ) := by
  have hc := l2_off_c hL hcop hi hoff
  have h4 := l2_four hm R L n i j hc
  set r1 := rN m R L n
  set r2 := rN m R i j
  have hr2 : (0 : ℝ) < r2 := by exact_mod_cast l2_rN_pos hm R i j
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  -- |Lj − in| ≤ max(L,N)(|i|+|j|)
  have hcb : |(L : ℤ) * j - i * n| ≤ (max L n.natAbs : ℤ) * (|i| + |j|) := by
    have h1 : |(L : ℤ) * j - i * n| ≤ (L : ℤ) * |j| + |i| * |n| := by
      calc |(L : ℤ) * j - i * n| ≤ |(L : ℤ) * j| + |i * n| := abs_sub _ _
        _ = (L : ℤ) * |j| + |i| * |n| := by rw [abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ L)]
    have hLm : (L : ℤ) ≤ (max L n.natAbs : ℕ) := by exact_mod_cast le_max_left _ _
    have hnm : |n| ≤ (max L n.natAbs : ℕ) := by
      rw [Int.abs_eq_natAbs]; exact_mod_cast le_max_right _ _
    push_cast at hLm hnm ⊢
    nlinarith [abs_nonneg i, abs_nonneg j]
  have hmain : (m : ℝ) ≤ (r2 : ℝ) * ((D2 : ℝ) * (|(i : ℝ)| + |(j : ℝ)|)) := by
    have h5 : (m : ℤ) ≤ (r2 : ℤ) * ((r1 * max L n.natAbs : ℕ) * (|i| + |j|)) := by
      have := mul_le_mul_of_nonneg_left hcb (by positivity : (0 : ℤ) ≤ (r1 : ℤ) * r2)
      push_cast at this ⊢
      nlinarith
    have h6 : ((r1 * max L n.natAbs : ℕ) : ℤ) ≤ D2 := by exact_mod_cast hD
    have h7 : (m : ℤ) ≤ (r2 : ℤ) * ((D2 : ℤ) * (|i| + |j|)) := by
      have : 0 ≤ (r2 : ℤ) * (|i| + |j|) := by positivity
      nlinarith
    have := (Int.cast_le (R := ℝ)).mpr h7
    push_cast at this
    exact this
  set σ := √|(i : ℝ)| + √|(j : ℝ)| with hσ
  have hσ2 : |(i : ℝ)| + |(j : ℝ)| ≤ σ ^ 2 := by
    have hi' := Real.sq_sqrt (abs_nonneg (i : ℝ))
    have hj' := Real.sq_sqrt (abs_nonneg (j : ℝ))
    rw [hσ]; nlinarith [Real.sqrt_nonneg |(i : ℝ)|, Real.sqrt_nonneg |(j : ℝ)|]
  have hS0 : 0 < √(1000000000 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  apply l2_sq_le (by positivity) (by positivity)
  rw [div_pow, one_pow, Real.sq_sqrt hr2.le, div_pow, mul_pow, Real.sq_sqrt (Nat.cast_nonneg _),
    Real.sq_sqrt (by norm_num)]
  rw [div_le_div_iff₀ hr2 (by norm_num)]
  have hD0 : (0 : ℝ) ≤ D2 := Nat.cast_nonneg _
  nlinarith [mul_le_mul_of_nonneg_left hσ2 (mul_nonneg hD0 hr2.le)]

/-- rank three at diameter 32: no three `j` in a window of 32 all have `1/√r(i,j) > (32³/(4M²))^{1/6}` -/
theorem l2_rank {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) (i : ℤ) :
    ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ ≤ 32 →
      ¬ (((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < 1 / √(rN m R i j₁ : ℝ) ∧
        ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < 1 / √(rN m R i j₂ : ℝ) ∧
        ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < 1 / √(rN m R i j₃ : ℝ)) := by
  intro j₁ j₂ j₃ h12 h23 h13
  have hm0 : 0 < m := by omega
  obtain ⟨u, hu⟩ := gcd_shift hR
  have hprod := rank_three hm0 (j₁ + i * u) (j₂ + i * u) (j₃ + i * u) 32 (by omega) (by omega) (by omega)
  have hval : ∀ j : ℤ, (1 / √(rN m R i j : ℝ)) ^ 2 = (Int.gcd (m : ℤ) (j + i * u) : ℝ) / m := by
    intro j
    have hr := l2_rN_pos hm R i j
    have hg : Int.gcd (m : ℤ) (i + j * R) ∣ m := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
    have hg0 : 0 < Int.gcd (m : ℤ) (i + j * R) := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm0.ne')
    rw [div_pow, one_pow, Real.sq_sqrt (Nat.cast_nonneg _), ← hu]
    unfold rN
    rw [Nat.cast_div hg (by exact_mod_cast hg0.ne')]
    have : (0 : ℝ) < m := by exact_mod_cast hm0
    have : (0 : ℝ) < (Int.gcd (m : ℤ) (i + j * R) : ℝ) := by exact_mod_cast hg0
    field_simp
  have h3 := three_alpha (Z := m) (Z₀ := 1000000000) (I := 32) (by norm_num) hm
    (by push_cast at hprod ⊢; linarith) (hval j₁) (hval j₂) (hval j₃)
  push_cast at h3
  exact h3

/-! ## B2: the blocks of (5) -/

/-- the block of `j`: `0` for `|j| ≤ 16`, `b+1` for `17+32b … 48+32b`, `−(b+1)` for its negative -/
def l2_idx (j : ℤ) : ℤ :=
  if -16 ≤ j ∧ j ≤ 16 then 0 else if 0 < j then (j - 17) / 32 + 1 else -((-j - 17) / 32 + 1)

theorem l2_idx_diam {j j' : ℤ} (h : l2_idx j = l2_idx j') (hlt : j < j') : j' - j ≤ 32 := by
  unfold l2_idx at h
  split_ifs at h <;> omega

/-- the maximum over the block of index `t` -/
noncomputable def l2_M (z : ℤ → ℝ) (t : ℤ) : ℝ :=
  if t = 0 then ⨆ j : Icc (1 : ℤ) 16, z j
  else if 0 < t then ⨆ j : l2_blk (t - 1).toNat, z j else ⨆ j : l2_blk (-t - 1).toNat, z j

/-- `B(z) = max_{1≤j≤16} z + 2 Σ_b max_{block b} z` (the `b₀`, `b₁` of the statement) -/
noncomputable def l2_B (z : ℤ → ℝ) : ℝ :=
  (⨆ j : Icc (1 : ℤ) 16, z j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), z j)

theorem l2_le_M (z : ℤ → ℝ) (hev : ∀ j, z (-j) = z j) {j : ℤ} (hj : j ≠ 0) : z j ≤ l2_M z (l2_idx j) := by
  have bdd : ∀ (J : Finset ℤ), BddAbove (Set.range (fun k : J => z k)) := fun J => (Set.finite_range _).bddAbove
  unfold l2_M l2_idx
  by_cases hc : -16 ≤ j ∧ j ≤ 16
  · rw [if_pos hc, if_pos rfl]
    by_cases hp : 0 < j
    · exact le_ciSup (bdd (Icc 1 16)) ⟨j, by simp only [Finset.mem_Icc]; omega⟩
    · rw [← hev j]
      exact le_ciSup (bdd (Icc 1 16)) ⟨-j, by simp only [Finset.mem_Icc]; omega⟩
  · rw [if_neg hc]
    by_cases hp : 0 < j
    · rw [if_pos hp, if_neg (by omega), if_pos (by omega)]
      exact le_ciSup (bdd (l2_blk _)) ⟨j, by simp only [l2_blk, Finset.mem_Icc]; omega⟩
    · rw [if_neg hp, if_neg (by omega), if_neg (by omega), ← hev j]
      exact le_ciSup (bdd (l2_blk _)) ⟨-j, by simp only [l2_blk, Finset.mem_Icc]; omega⟩

theorem l2_blkmax_le_sum (z : ℤ → ℝ) (hz : ∀ j, 0 ≤ z j) (b : ℕ) :
    (⨆ j : l2_blk b, z j) ≤ ∑ t ∈ range 32, z ((17 : ℤ) + 32 * b + t) := by
  haveI : Nonempty (l2_blk b) := ⟨⟨17 + 32 * b, by simp only [l2_blk, Finset.mem_Icc]; omega⟩⟩
  apply ciSup_le
  rintro ⟨j, hj⟩
  have h := Finset.mem_Icc.mp hj
  have ht : (j - (17 + 32 * b)).toNat < 32 := by omega
  have := single_le_sum (f := fun t : ℕ => z ((17 : ℤ) + 32 * b + t)) (fun t _ => hz _) (mem_range.mpr ht)
  rwa [Int.toNat_of_nonneg (by omega), add_sub_cancel] at this

theorem l2_blk_summable (z : ℤ → ℝ) (hz : ∀ j, 0 ≤ z j) (hzs : Summable z) :
    Summable (fun b : ℕ => ⨆ j : l2_blk b, z j) := by
  have hs : Summable (fun b : ℕ => ∑ t ∈ range 32, z ((17 : ℤ) + 32 * b + t)) := by
    apply summable_sum
    intro t _
    have hinj : Function.Injective (fun b : ℕ => (17 : ℤ) + 32 * b + t) := by
      intro a b hab; simp only at hab; omega
    exact hzs.comp_injective hinj
  exact Summable.of_nonneg_of_le (fun b => Real.iSup_nonneg (fun j => hz _)) (fun b => l2_blkmax_le_sum z hz b) hs

/-- `Σ_{t ∈ T} M(t) ≤ B` for every finite set of block indices -/
theorem l2_sum_M (z : ℤ → ℝ) (hz : ∀ j, 0 ≤ z j) (hs : Summable (fun b : ℕ => ⨆ j : l2_blk b, z j))
    (T : Finset ℤ) : ∑ t ∈ T, l2_M z t ≤ l2_B z := by
  have hM0 : ∀ t, 0 ≤ l2_M z t := fun t => by
    unfold l2_M; split_ifs <;> exact Real.iSup_nonneg (fun j => hz _)
  set Mb : ℕ → ℝ := fun b => ⨆ j : l2_blk b, z j with hMb
  have hMb0 : ∀ b, 0 ≤ Mb b := fun b => Real.iSup_nonneg (fun j => hz _)
  rw [← Finset.sum_filter_add_sum_filter_not T (fun t => t = 0)]
  rw [← Finset.sum_filter_add_sum_filter_not (T.filter (fun t => ¬ t = 0)) (fun t => 0 < t)]
  have h0 : ∑ t ∈ T.filter (fun t => t = 0), l2_M z t ≤ ⨆ j : Icc (1 : ℤ) 16, z j := by
    rw [Finset.sum_filter]
    first | rw [Finset.sum_ite_eq'] | rw [Finset.sum_ite_eq]
    split_ifs
    · unfold l2_M; simp
    · exact Real.iSup_nonneg (fun j => hz _)
  have hpos : ∀ U : Finset ℤ, (∀ t ∈ U, 0 < t) → ∑ t ∈ U, l2_M z t ≤ ∑' b, Mb b := by
    intro U hU
    have e : ∑ t ∈ U, l2_M z t = ∑ b ∈ U.image (fun t => (t - 1).toNat), Mb b := by
      rw [Finset.sum_image (fun a ha b hb hab => by have := hU a ha; have := hU b hb; omega)]
      apply Finset.sum_congr rfl; intro t ht
      unfold l2_M; rw [if_neg (by have := hU t ht; omega), if_pos (hU t ht)]
    rw [e]; exact Summable.sum_le_tsum _ (fun b _ => hMb0 b) hs
  have hneg : ∀ U : Finset ℤ, (∀ t ∈ U, t < 0) → ∑ t ∈ U, l2_M z t ≤ ∑' b, Mb b := by
    intro U hU
    have e : ∑ t ∈ U, l2_M z t = ∑ b ∈ U.image (fun t => (-t - 1).toNat), Mb b := by
      rw [Finset.sum_image (fun a ha b hb hab => by have := hU a ha; have := hU b hb; omega)]
      apply Finset.sum_congr rfl; intro t ht
      unfold l2_M; rw [if_neg (by have := hU t ht; omega), if_neg (by have := hU t ht; omega)]
    rw [e]; exact Summable.sum_le_tsum _ (fun b _ => hMb0 b) hs
  have h1 := hpos ((T.filter (fun t => ¬ t = 0)).filter (fun t => 0 < t)) (fun t ht => (Finset.mem_filter.mp ht).2)
  have h2 := hneg ((T.filter (fun t => ¬ t = 0)).filter (fun t => ¬ 0 < t)) (fun t ht => by
    have := Finset.mem_filter.mp ht; have := Finset.mem_filter.mp this.1; omega)
  have hB : l2_B z = (⨆ j : Icc (1 : ℤ) 16, z j) + 2 * ∑' b, Mb b := rfl
  rw [hB]
  linarith

/-- per row `i` of (5): at most two `j` per block above the third-rank level -/
theorem l2_fiber (z a c : ℤ → ℝ) (hz0 : ∀ j, 0 ≤ z j) (hzev : ∀ j, z (-j) = z j) {A V κ : ℝ} (hA : 0 ≤ A)
    (hκ : 0 ≤ κ) (ha0 : a 0 ≤ V) (hc : ∀ j, V < a j → c j ≤ A * (κ + √|(j : ℝ)|))
    (hrank : ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ ≤ 32 → ¬ (V < a j₁ ∧ V < a j₂ ∧ V < a j₃))
    (hs0 : Summable (fun b : ℕ => ⨆ j : l2_blk b, z j))
    (hs1 : Summable (fun b : ℕ => ⨆ j : l2_blk b, √|(j : ℝ)| * z j)) (S : Finset ℤ) :
    ∑ j ∈ S, (if V < a j then z j * c j else 0) ≤
      2 * (A * (κ * l2_B z + l2_B (fun j => √|(j : ℝ)| * z j))) := by
  set z1 : ℤ → ℝ := fun j => √|(j : ℝ)| * z j with hz1
  have hz1ev : ∀ j, z1 (-j) = z1 j := fun j => by simp only [hz1, Int.cast_neg, abs_neg, hzev]
  have hz10 : ∀ j, 0 ≤ z1 j := fun j => mul_nonneg (Real.sqrt_nonneg _) (hz0 j)
  set T := S.image l2_idx
  rw [← Finset.sum_fiberwise_of_maps_to (g := l2_idx) (t := T) (fun j hj => Finset.mem_image_of_mem _ hj)]
  have hfib : ∀ t ∈ T, ∑ j ∈ S.filter (fun j => l2_idx j = t), (if V < a j then z j * c j else 0) ≤
      2 * (A * (κ * l2_M z t + l2_M z1 t)) := by
    intro t _
    set F := S.filter (fun j => l2_idx j = t)
    have hcard : (F.filter (fun j => V < a j)).card ≤ 2 := by
      by_contra hc3
      push_neg at hc3
      obtain ⟨p, q, w, hp, hq, hw, hpq, hpw, hqw⟩ := Finset.two_lt_card_iff.mp hc3
      simp only [Finset.mem_filter, F] at hp hq hw
      have hd : ∀ u v : ℤ, l2_idx u = t → l2_idx v = t → u < v → v - u ≤ 32 :=
        fun u v hu hv huv => l2_idx_diam (hu.trans hv.symm) huv
      rcases lt_trichotomy p q with h1 | h1 | h1 <;> rcases lt_trichotomy q w with h2 | h2 | h2 <;>
        rcases lt_trichotomy p w with h3 | h3 | h3 <;>
        first
        | exact absurd h1 hpq | exact absurd h2 hqw | exact absurd h3 hpw
        | exact hrank p q w h1 h2 (hd p w hp.1.2 hw.1.2 h3) ⟨hp.2, hq.2, hw.2⟩
        | exact hrank p w q h3 (by omega) (hd p q hp.1.2 hq.1.2 h1) ⟨hp.2, hw.2, hq.2⟩
        | exact hrank q p w h1 h3 (hd q w hq.1.2 hw.1.2 h2) ⟨hq.2, hp.2, hw.2⟩
        | exact hrank q w p h2 (by omega) (hd q p hq.1.2 hp.1.2 h1) ⟨hq.2, hw.2, hp.2⟩
        | exact hrank w p q h3 h1 (hd w q hw.1.2 hq.1.2 (by omega)) ⟨hw.2, hp.2, hq.2⟩
        | exact hrank w q p h2 h1 (hd w p hw.1.2 hp.1.2 (by omega)) ⟨hw.2, hq.2, hp.2⟩
        | omega
    have hone : ∀ j ∈ F.filter (fun j => V < a j), z j * c j ≤ A * (κ * l2_M z t + l2_M z1 t) := by
      intro j hj
      simp only [Finset.mem_filter, F] at hj
      have hj0 : j ≠ 0 := by intro h; rw [h] at hj; linarith [hj.2]
      have h1 : z j * c j ≤ z j * (A * (κ + √|(j : ℝ)|)) := mul_le_mul_of_nonneg_left (hc j hj.2) (hz0 j)
      have h2 : z j ≤ l2_M z t := hj.1.2 ▸ l2_le_M z hzev hj0
      have h3 : z1 j ≤ l2_M z1 t := hj.1.2 ▸ l2_le_M z1 hz1ev hj0
      have e : z j * (A * (κ + √|(j : ℝ)|)) = A * (κ * z j + z1 j) := by simp only [hz1]; ring
      rw [e] at h1
      refine h1.trans (mul_le_mul_of_nonneg_left ?_ hA)
      have := mul_le_mul_of_nonneg_left h2 hκ
      linarith
    rw [← Finset.sum_filter]
    calc ∑ j ∈ F.filter (fun j => V < a j), z j * c j
        ≤ ∑ j ∈ F.filter (fun j => V < a j), A * (κ * l2_M z t + l2_M z1 t) := Finset.sum_le_sum hone
      _ = (F.filter (fun j => V < a j)).card * (A * (κ * l2_M z t + l2_M z1 t)) := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ 2 * (A * (κ * l2_M z t + l2_M z1 t)) := by
          have hM0 : 0 ≤ l2_M z t := by unfold l2_M; split_ifs <;> exact Real.iSup_nonneg (fun j => hz0 _)
          have hM1 : 0 ≤ l2_M z1 t := by unfold l2_M; split_ifs <;> exact Real.iSup_nonneg (fun j => hz10 _)
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact_mod_cast hcard
  calc ∑ t ∈ T, ∑ j ∈ S.filter (fun j => l2_idx j = t), (if V < a j then z j * c j else 0)
      ≤ ∑ t ∈ T, 2 * (A * (κ * l2_M z t + l2_M z1 t)) := Finset.sum_le_sum hfib
    _ = 2 * (A * (κ * ∑ t ∈ T, l2_M z t + ∑ t ∈ T, l2_M z1 t)) := by
        rw [← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum]
    _ ≤ 2 * (A * (κ * l2_B z + l2_B z1)) := by
        have h0 := l2_sum_M z hz0 hs0 T
        have h1 := l2_sum_M z1 hz10 hs1 T
        have := mul_le_mul_of_nonneg_left h0 hκ
        have : κ * ∑ t ∈ T, l2_M z t + ∑ t ∈ T, l2_M z1 t ≤ κ * l2_B z + l2_B z1 := by linarith
        nlinarith

end F12S.R9
