import F12C.Freq

/-!
# F12C.Decomp: forcing a relation on a cube block, log-free (BLUEPRINT-F12C §6.1)

`F12B.nice_decomp`, `anchor_gcd`, `blk_sum_eq_qsum`, `dc_*` are reused unchanged.  Only
`block_relation` is restated, on `force_lf`.
-/

namespace F12C

open Finset WeylTop F12B

/-- a square block without zero phase forces a relation on a cube block of small gcd
(the proof of `F12B.block_relation` with `force_lf` in place of `force_relation`) -/
theorem block_relation_lf {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A A₁ : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hA₁ : 48 * LL (b - 1) * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * G * A ^ 3 ∧ τ ≠ 0 ∧ |τ| ≤ 32 * G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hX2 hG hA₁ hbig hforce ⊢
  have hm : 2 ≤ m := by omega
  have hlen := (tworun_len (by omega) hu hT).1
  have hA1 : 1 ≤ A₁ := by
    have hL1 : 1 ≤ LL m := Nat.succ_pos _
    calc 1 ≤ 48 * 1 * 1 := by norm_num
      _ ≤ 48 * LL m * A := Nat.mul_le_mul (Nat.mul_le_mul_left _ hL1) hA
      _ ≤ A₁ := hA₁
  obtain ⟨hL, hcross, hinj2, -⟩ := hN
  obtain ⟨k₁, N₂, hI2⟩ := blk_interval (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε₂
  obtain ⟨k₃, N₃, hI3⟩ := blk_interval (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε₃
  have hc2 : (blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε₂).card = N₂ := by
    rw [hI2, Nat.card_Ico]; omega
  have hc3 : (blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε₃).card = N₃ := by
    rw [hI3, Nat.card_Ico]; omega
  have hN3 : N₃ ≤ m := by
    have h1 : (blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε₃).card
        ≤ Niceness.len (m + 1) (n ^ 3) := by
      unfold blk; exact (card_filter_le _ _).trans (card_range _).le
    omega
  rw [hc2, hc3] at hpos hforce
  have hmem2 : ∀ i < N₂, k₁ + i ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε₂ := by
    intro i hi; rw [hI2, mem_Ico]; omega
  have hmem3 : ∀ i < N₃, k₃ + i ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε₃ := by
    intro i hi; rw [hI3, mem_Ico]; omega
  obtain ⟨B, y₀, hlin⟩ := sLab_linear hm (X2 u v a c ε₂) (U2 u v a c ε₂) k₁
  set s := ((-X2 u v a c ε₂) % (m : ℤ)).toNat with hs
  have hd2 : ∀ i < N₂, Niceness.dig (m + 1) (n ^ 2) (k₁ + i) = linLab m B s y₀ i := by
    intro i hi
    rcases dc_sq_blk hm ha hc hT (hmem2 i hi) with h | h
    · rw [h, hlin]
    · exact absurd h.2.2 hX2
  have hX3 : ¬ (m : ℤ) ∣ X3 u v a c ε₃ := by
    intro hdvd
    have hg : Int.gcd (X3 u v a c ε₃) (m : ℤ) = m := by
      have := Int.gcd_eq_right (by positivity : (0 : ℤ) ≤ m) hdvd
      exact_mod_cast this
    rw [hg] at hG
    have h7 : 1 ≤ A₁ ^ 7 := Nat.one_le_pow _ _ hA1
    have : m * m ≤ G ^ 2 * A₁ ^ 7 := by
      calc m * m ≤ G * G := Nat.mul_le_mul hG hG
        _ = G ^ 2 * 1 := by ring
        _ ≤ G ^ 2 * A₁ ^ 7 := Nat.mul_le_mul_left _ h7
    nlinarith
  have hd3 : ∀ i < N₃, Niceness.dig (m + 1) (n ^ 3) (k₃ + i)
      = qLab (m + 1) (X3 u v a c ε₃) (U3 u v a c ε₃) (A3 u v a c ε₃) (B3 u v a c ε₃) (k₃ + i) := by
    intro i hi
    rcases dc_cu_blk hm ha hc hT (hmem3 i hi) with h | h
    · exact h
    · exact absurd h.2.2 hX3
  have hB : ∀ i < N₂, linLab m B s y₀ i < m + 1 := by
    intro i hi; rw [← hd2 i hi]; exact dc_dig_lt (by omega) _ _
  have hdisj : ∀ i < N₂, ∀ i' < N₃, linLab m B s y₀ i
      ≠ qLab (m + 1) (X3 u v a c ε₃) (U3 u v a c ε₃) (A3 u v a c ε₃) (B3 u v a c ε₃) (k₃ + i') := by
    intro i hi i' hi'
    rw [← hd2 i hi, ← hd3 i' hi']
    exact hcross _ (dc_blk_lt (hmem2 i hi)) _ (dc_blk_lt (hmem3 i' hi'))
  have hfam : N₂ * Nat.gcd s m ≤ 3 * m :=
    dc_family_bound (by omega) (fun i => Niceness.dig (m + 1) (n ^ 2) (k₁ + i))
      (fun i hi i' hi' hne => hinj2 _ (dc_blk_lt (hmem2 i hi)) _ (dc_blk_lt (hmem2 i' hi')) (by omega))
      (fun i hi => Or.inl (hd2 i hi))
  have hW := linear_estimate hm B s y₀ N₂ hfam
  have hforce' : ((m : ℝ) + 1) * (64 * (LL m : ℝ) ^ 2 * (m + 1))
      ≤ A * ((N₂ : ℝ) * N₃) := by exact_mod_cast hforce
  exact force_lf hm _ _ _ _ k₃ N₃ hN3 N₂ (linLab m B s y₀) hB hdisj _ hW G A A₁ hG hA hA₁ hbig
    hpos hforce'

end F12C
