import F12C.Scale
import F12C.Binary
import F12C.Decomp

/-!
# F12C.Short: the short case, `w·16·Λ^36 ≤ m` (BLUEPRINT-F12C §6.2)

Reused unchanged from `F12B.Short`: `sh_len`, `sh_mem`, `sh_gcd_neg`, `sh_not_dvd`, `sh_gcd_two`,
`gcd_cube_le`, `sh_end_gcd`, `long_end_gcd`.  The four statements below are those of F12B with the new
ledger: `A = 7744Λ²`, relation height `7744⁴Λ⁶`, `BinP` with `W = 1024Λ² + 3`, `G = 242`,
`K = 7744⁴Λ⁶`, `Θ = Λ^36`.
-/

namespace F12C

open Finset WeylTop F12B

theorem sh_rel_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x ℓ ε₂ ε₃ : ℕ)
    (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : Int.gcd (X2 u v a c ε₂) ((b - 1 : ℕ) : ℤ) ≤ 11)
    (hX3 : X3 u v a c ε₃ = (x : ℤ) ^ 3) (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hℓ : b ≤ 10 * ℓ)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ := by
  have hb36 := Large.base_large hB
  have hΛ0 := hB.1
  set Λ := LL (b - 1) with hΛdef
  set N₂ := (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card with hN₂
  set N₃ := (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card with hN₃
  have hX2' : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ := sh_not_dvd hX2 (by omega)
  have hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ 121 := by rw [hX3]; exact hg
  have hbig : 4 * 121 ^ 2 * (48 * Λ * (7744 * Λ ^ 2)) ^ 7 ≤ b - 1 := by
    calc 4 * 121 ^ 2 * (48 * Λ * (7744 * Λ ^ 2)) ^ 7
        = (4 * 121 ^ 2 * (48 * 7744) ^ 7) * Λ ^ 21 := by ring
      _ ≤ Λ ^ (21 + 7) := hB.absorb (by norm_num) 21
      _ ≤ b - 1 := hB.pow_le (by norm_num)
  have hΛ2 : 1 ≤ Λ ^ 2 := Nat.one_le_pow _ _ (by omega)
  have hA : 1 ≤ 7744 * Λ ^ 2 := by omega
  obtain ⟨w, hw⟩ : ∃ w, w = ℓ - 6 := ⟨_, rfl⟩
  have hw1 : b ≤ 11 * w := by omega
  have hwN2 : w ≤ N₂ := by omega
  have hwN3 : w ≤ N₃ := by omega
  have hpos : 0 < N₂ * N₃ := Nat.mul_pos (by omega) (by omega)
  have hforce : b * (64 * Λ ^ 2 * b) ≤ 7744 * Λ ^ 2 * (N₂ * N₃) := by
    calc b * (64 * Λ ^ 2 * b) = 64 * Λ ^ 2 * (b * b) := by ring
      _ ≤ 64 * Λ ^ 2 * ((11 * w) * (11 * w)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hw1 hw1)
      _ = 7744 * Λ ^ 2 * (w * w) := by ring
      _ ≤ 7744 * Λ ^ 2 * (N₂ * N₃) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hwN2 hwN3)
  obtain ⟨q, τ, hq1, hq2, hτ, hτ2, hd⟩ := block_relation_lf (by omega) hu ha hc hT hN ε₂ ε₃ hε₂ hε₃
    hX2' 121 (7744 * Λ ^ 2) (48 * Λ * (7744 * Λ ^ 2)) hG hA le_rfl hbig hpos hforce
  rw [hX3] at hd
  have key : (32 : ℤ) * 121 * (7744 * (Λ : ℤ) ^ 2) ^ 3 * 2 = 7744 ^ 4 * (Λ : ℤ) ^ 6 := by ring
  have hnn : (0 : ℤ) ≤ (7744 * (Λ : ℤ) ^ 2) ^ 3 := by positivity
  push_cast at hq2 hτ2 ⊢
  refine ⟨q, τ, hq1, by nlinarith, hτ, by nlinarith, hd⟩

/-- the relation of the longer digit (it does not use the hypothesis on `w`) -/
theorem short_relation_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ) := by
  have hb36 := Large.base_large hB
  have hb2 : 2 ≤ b := by omega
  have hL := sh_len hb2 hu hT hN
  have hg := long_end_gcd (by omega) hu hv ha hc hT hN
  refine ⟨fun hvu => ?_, fun huv => ?_⟩
  · have e1 := end_hi hb2 hu hT
    refine sh_rel_c hB hu ha hc hT hN a u ((u + v) + v) (2 * (u + v) + v)
      (sh_mem _ 1 (by simp [je2])) (sh_mem _ 1 (by simp [je3])) ?_ (X3_top le_rfl (by omega))
      (hg.1 hvu).2 (by omega) e1.1 e1.2
    rw [X2_top le_rfl (by omega)]
    exact (hg.1 hvu).1
  · have e1 := end_lo hb2 hu hT
    refine sh_rel_c hB hu ha hc hT hN c v 0 0
      (sh_mem _ 5 (by simp [je2])) (sh_mem _ 9 (by simp [je3])) ?_ (X3_bot (by omega))
      (hg.2 huv).2 (by omega) (by omega) (by omega)
    rw [X2_bot (by omega), sh_gcd_neg]
    exact (hg.2 huv).1

theorem sh_bin_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x w ℓ e₁ e₂ e₃ ε₂ : ℕ)
    (hw : w * (16 * LL (b - 1) ^ 36) ≤ b - 1) (hℓ : b ≤ 10 * ℓ)
    (he₁ : e₁ ∈ jvals (je3 u v)) (he₂ : e₂ ∈ jvals (je3 u v)) (he₃ : e₃ ∈ jvals (je3 u v))
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) (hε₂ : ε₂ ∈ jvals (je2 u v))
    (hX₁ : X3 u v a c e₁ = (x : ℤ) ^ 3) (hX₂ : X3 u v a c e₂ = -(2 * (x : ℤ) ^ 3))
    (hX₃ : X3 u v a c e₃ = (x : ℤ) ^ 3)
    (hcov : 3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₁).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₂).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6 * w + 14)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hrel : ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ) : False := by
  have hb36 := Large.base_large hB
  have hb2 : 2 ≤ b := by omega
  have hb1 : b - 1 + 1 = b := by omega
  have hbR : ((b - 1 : ℕ) : ℝ) + 1 = (b : ℝ) := by exact_mod_cast hb1
  have hL := sh_len hb2 hu hT hN
  have hΛ0 := hB.1
  set Λ := LL (b - 1) with hΛdef
  obtain ⟨QS, hQSdef⟩ : ∃ QS : Finset ℕ, QS = {e₁, e₂, e₃} := ⟨_, rfl⟩
  have hQS : QS ⊆ jvals (je3 u v) := by
    intro y hy
    simp only [hQSdef, Finset.mem_insert, Finset.mem_singleton] at hy
    rcases hy with h | h | h
    · rw [h]; exact he₁
    · rw [h]; exact he₂
    · rw [h]; exact he₃
  have hgcd : ∀ ε ∈ QS, Int.gcd (X3 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ 242 := by
    intro ε hε
    simp only [hQSdef, Finset.mem_insert, Finset.mem_singleton] at hε
    rcases hε with h | h | h
    · rw [h, hX₁]; omega
    · rw [h, hX₂]; exact le_trans (sh_gcd_two _ _ (by omega)) (by omega)
    · rw [h, hX₃]; omega
  have hQnd : ∀ ε ∈ QS, ¬ ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c ε :=
    fun ε hε => sh_not_dvd (hgcd ε hε) (by omega)
  obtain ⟨Sf, R, hSf, hR, hdec, hRc, hW, hSfc, hSf2⟩ := nice_decomp (by omega) hu ha hc hT hN
    QS ∅ hQS (Finset.empty_subset _) (Finset.disjoint_empty_right _) hQnd 1 le_rfl (by simp)
  have hk := fun ε => blk_sum_eq_qsum (b := b) (je3 u v) (Niceness.len b (n ^ 3)) ε (X3 u v a c ε)
    (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε)
  choose k₁ N hNc hsum using hk
  -- the three quadratic blocks and the rest of the cube
  have hsumQS : ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      = (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₁).card
        + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₂).card
        + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card := by
    rw [hQSdef, Finset.sum_insert (by simp [h12, h13]), Finset.sum_insert (by simp [h23]),
      Finset.sum_singleton]
    ring
  have hall : ∑ ε ∈ jvals (je3 u v), (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      ≤ (Niceness.len b (n ^ 3)) := by
    rw [← Finset.card_biUnion (fun ε hε ε' hε' hne => blk_disjoint _ _ _ hε hε' hne)]
    calc _ ≤ (range (Niceness.len b (n ^ 3))).card :=
          Finset.card_le_card (Finset.biUnion_subset.mpr (fun ε _ => Finset.filter_subset _ _))
      _ = (Niceness.len b (n ^ 3)) := Finset.card_range _
  have hsd : ∑ ε ∈ jvals (je3 u v) \ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      + ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      = ∑ ε ∈ jvals (je3 u v), (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card :=
    Finset.sum_sdiff hQS
  rw [Finset.union_empty] at hRc
  have hRcard : R.card ≤ 6 * w + 74 := by omega
  -- the mean of `Sf`
  have hS1 := Finset.single_le_sum (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card)
    (fun _ _ => Nat.zero_le _) (show e₃ ∈ QS by simp [hQSdef])
  have hS2 := hSf2 ε₂ hε₂
  -- the powers of `Λ` (the ledger of BLUEPRINT-F12C §6.2)
  have hw' : 16 * (w * Λ ^ 36) ≤ b - 1 := by
    calc 16 * (w * Λ ^ 36) = w * (16 * Λ ^ 36) := by ring
      _ ≤ b - 1 := hw
  have h592 : 592 * Λ ^ 36 ≤ b - 1 :=
    calc 592 * Λ ^ 36 ≤ Λ ^ (36 + 1) := hB.absorb (by norm_num) 36
      _ ≤ b - 1 := hB.pow_le (by norm_num)
  have hΛ2 : 3 ≤ Λ ^ 2 := le_trans (by norm_num) (Nat.pow_le_pow_left hΛ0 2)
  have hW1 : 1024 * Λ ^ 2 + 3 ≤ 1025 * Λ ^ 2 := by omega
  have hΘ : 2 ^ 72 * 242 ^ 2 * (7744 ^ 4 * Λ ^ 6) * (1024 * Λ ^ 2 + 3) ^ 10 ≤ Λ ^ 36 :=
    calc 2 ^ 72 * 242 ^ 2 * (7744 ^ 4 * Λ ^ 6) * (1024 * Λ ^ 2 + 3) ^ 10
        ≤ 2 ^ 72 * 242 ^ 2 * (7744 ^ 4 * Λ ^ 6) * (1025 * Λ ^ 2) ^ 10 :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hW1 10)
      _ = (2 ^ 72 * 242 ^ 2 * 7744 ^ 4 * 1025 ^ 10) * Λ ^ 26 := by ring
      _ ≤ Λ ^ (26 + 10) := hB.absorb (by norm_num) 26
  have hfine : 4 * 242 ^ 2 * (48 * Λ * (32 * Λ ^ 36)) ^ 7 ≤ b - 1 :=
    calc 4 * 242 ^ 2 * (48 * Λ * (32 * Λ ^ 36)) ^ 7
        = (4 * 242 ^ 2 * (48 * 32) ^ 7) * Λ ^ 259 := by ring
      _ ≤ Λ ^ (259 + 4) := hB.absorb (by norm_num) 259
      _ ≤ b - 1 := hB.pow_le (by norm_num)
  have hadd : 2 ^ 63 * 242 ^ 4 * (Λ ^ 36) ^ 9 ≤ b - 1 :=
    calc 2 ^ 63 * 242 ^ 4 * (Λ ^ 36) ^ 9 = (2 ^ 63 * 242 ^ 4) * Λ ^ 324 := by ring
      _ ≤ Λ ^ (324 + 4) := hB.absorb (by norm_num) 324
      _ ≤ b - 1 := hB.pow_le (by norm_num)
  have D : BinP (b - 1) (1024 * Λ ^ 2 + 3) 242 (7744 ^ 4 * Λ ^ 6) (Λ ^ 36) Sf R QS
      (fun ε => X3 u v a c ε) (fun ε => U3 u v a c ε)
      (fun ε => A3 u v a c ε) (fun ε => B3 u v a c ε) k₁ N :=
    { hm := by omega
      hW2 := by omega
      hG1 := by norm_num
      hK1 := Nat.mul_pos (by norm_num) (pow_pos (by omega) _)
      hΘ := hΘ
      hfine := hfine
      hadd := hadd
      hSf := by rw [hb1]; exact hSf
      hR := by rw [hb1]; exact hR
      hmean := by
        rw [hb1]
        constructor <;> omega
      hW := by
        rw [hb1, hbR]
        calc _ ≤ (3 + 64 * (Λ : ℝ) ^ 2 * (6 + 10 * ((1 : ℕ) : ℝ))) * b := hW
          _ = ((1024 * Λ ^ 2 + 3 : ℕ) : ℝ) * b := by push_cast; ring
      hRc := by
        rw [hb1]
        calc 2 * R.card * Λ ^ 36 ≤ 2 * (6 * w + 74) * Λ ^ 36 :=
              Nat.mul_le_mul_right _ (by omega)
          _ = 12 * (w * Λ ^ 36) + 148 * Λ ^ 36 := by ring
          _ ≤ b := by omega
      hQ := by rw [hQSdef]; exact le_trans Finset.card_le_three (by norm_num)
      hN := by
        intro i _
        rw [hNc i]
        calc (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) i).card
            ≤ (range (Niceness.len b (n ^ 3))).card :=
              Finset.card_le_card (Finset.filter_subset _ _)
          _ = (Niceness.len b (n ^ 3)) := Finset.card_range _
          _ ≤ b - 1 := hL.2.1
      hG := fun i hi => hgcd i hi
      hrel := by
        intro i hi
        obtain ⟨q, τ, hq1, hq2, hτ, hτ2, hd⟩ := hrel
        push_cast at hq2 hτ2 ⊢
        have hτa : |τ| ≤ 7744 ^ 4 * (Λ : ℤ) ^ 6 := by linarith [abs_nonneg τ]
        simp only [hQSdef, Finset.mem_insert, Finset.mem_singleton] at hi
        rcases hi with h | h | h
        · refine ⟨q, τ, hq1, hq2, hτ, hτa, ?_⟩
          show _ ∣ q * X3 u v a c i - τ
          rw [h, hX₁]; exact hd
        · refine ⟨q, -(2 * τ), hq1, hq2, by omega, ?_, ?_⟩
          · rw [abs_neg, abs_mul]; norm_num; linarith
          · show _ ∣ q * X3 u v a c i - -(2 * τ)
            rw [h, hX₂]
            have e : q * -(2 * (x : ℤ) ^ 3) - -(2 * τ) = (-2) * (q * (x : ℤ) ^ 3 - τ) := by ring
            rw [e]
            exact Dvd.dvd.mul_left hd _
        · refine ⟨q, τ, hq1, hq2, hτ, hτa, ?_⟩
          show _ ∣ q * X3 u v a c i - τ
          rw [h, hX₃]; exact hd
      hdec := by
        intro h
        rw [hb1, hdec h, Finset.sum_congr rfl (fun ε _ => hsum ε h)] }
  exact binary_obstruction_p D

/-- **the short case** -/
theorem short_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * (16 * LL (b - 1) ^ 36) ≤ b - 1) : False := by
  have hb36 := Large.base_large hB
  have hb2 : 2 ≤ b := by omega
  have hL := sh_len hb2 hu hT hN
  have hP1 : 1 ≤ LL (b - 1) ^ 36 := Nat.one_le_pow _ _ (lt_of_lt_of_le (by norm_num) hB.1)
  have hT37 : 15 ≤ 16 * LL (b - 1) ^ 36 := by omega
  rcases le_total v u with hvu | huv
  · rw [min_eq_right hvu] at hw
    have h15 : v * 15 ≤ v * (16 * LL (b - 1) ^ 36) := Nat.mul_le_mul_left v hT37
    have h2v : 2 * v < u := by omega
    have hcov := short_blocks_hi hb2 hu hT h2v
    have e1 := end_hi hb2 hu hT
    exact sh_bin_c hB hu ha hc hT hN a v u (3 * v) ((u + v) + 2 * v) (2 * (u + v) + v) ((u + v) + v)
      hw (by omega) (sh_mem _ 3 (by simp [je3])) (sh_mem _ 2 (by simp [je3]))
      (sh_mem _ 1 (by simp [je3])) (by omega) (by omega) (by omega) (sh_mem _ 1 (by simp [je2]))
      (X3_gap_hi1 le_rfl (by omega)) (X3_gap_hi2 le_rfl (by omega)) (X3_top le_rfl (by omega))
      hcov e1.2 e1.1 ((long_end_gcd (by omega) hu hv ha hc hT hN).1 hvu).2
      ((short_relation_c hB hu hv ha hc hT hN).1 hvu)
  · rw [min_eq_left huv] at hw
    have h15 : u * 15 ≤ u * (16 * LL (b - 1) ^ 36) := Nat.mul_le_mul_left u hT37
    have h2u : 2 * u < v := by omega
    have hcov := short_blocks_lo hb2 hu hT h2u
    have e1 := end_lo hb2 hu hT
    exact sh_bin_c hB hu ha hc hT hN c u v (2 * (u + v)) (v + u) 0 0
      hw (by omega) (sh_mem _ 4 (by simp [je3])) (sh_mem _ 7 (by simp [je3] <;> omega))
      (sh_mem _ 9 (by simp [je3])) (by omega) (by omega) (by omega) (sh_mem _ 5 (by simp [je2]))
      (X3_gap_lo2 le_rfl (by omega)) (X3_gap_lo1 le_rfl (by omega)) (X3_bot (by omega))
      (by omega) (by omega) (by omega) ((long_end_gcd (by omega) hu hv ha hc hT hN).2 huv).2
      ((short_relation_c hB hu hv ha hc hT hN).2 huv)

end F12C
