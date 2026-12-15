import F12B.Blocks
import F12B.Freq

/-!
# F12B.Decomp: what niceness gives (PROOF §2 last paragraphs, §5 first paragraphs; CHECK-B (g))

The anchor (a square block is a linear block of distinct labels), the forcing of a relation on a
cube block by a square block, and the decomposition of the alphabet into the labels of the linear
blocks and the set `Sf` (quadratic blocks plus a few removed positions).
-/

namespace F12B

open Finset WeylTop

/-- a digit is below the base -/
theorem dc_dig_lt {b : ℕ} (hb : 0 < b) (x i : ℕ) : Niceness.dig b x i < b := by
  unfold Niceness.dig
  exact Nat.mod_lt _ hb

/-- the positions of a block are below its length -/
theorem dc_blk_lt {n : ℕ} {e : Fin n → ℕ} {q len ε k : ℕ} (hk : k ∈ blk e q len ε) : k < len := by
  unfold blk at hk
  exact mem_range.mp (mem_filter.mp hk).1

/-- a family of pairwise different digits that are linear labels except where the digit is `m`
has at most `m / gcd(s, m) + 2` members -/
theorem dc_family_card {m B s y₀ N : ℕ} (hm : 1 ≤ m) (dg : ℕ → ℕ)
    (hd : ∀ i < N, ∀ i' < N, i ≠ i' → dg i ≠ dg i')
    (hlab : ∀ i < N, dg i = linLab m B s y₀ i ∨ dg i = m) :
    N ≤ m / Nat.gcd s m + 2 := by
  classical
  obtain ⟨Z, hZ⟩ : ∃ Z : Finset ℕ, Z = (range N).filter (fun i => dg i ≠ linLab m B s y₀ i) :=
    ⟨_, rfl⟩
  have hZc : Z.card ≤ 2 := by
    have : Z.card ≤ 1 := by
      rw [Finset.card_le_one]
      intro i hi i' hi'
      rw [hZ, mem_filter, mem_range] at hi hi'
      have e1 : dg i = m := (hlab i hi.1).resolve_left hi.2
      have e2 : dg i' = m := (hlab i' hi'.1).resolve_left hi'.2
      by_contra hne
      exact hd i hi.1 i' hi'.1 hne (e1.trans e2.symm)
    omega
  apply linLab_card hm B s y₀ N Z hZc
  intro i hi i' hi' hiZ hi'Z hne
  have g1 : dg i = linLab m B s y₀ i := by
    by_contra h
    exact hiZ (by rw [hZ, mem_filter, mem_range]; exact ⟨hi, h⟩)
  have g2 : dg i' = linLab m B s y₀ i' := by
    by_contra h
    exact hi'Z (by rw [hZ, mem_filter, mem_range]; exact ⟨hi', h⟩)
  rw [← g1, ← g2]
  exact hd i hi i' hi' hne

/-- the same family has length at most three periods -/
theorem dc_family_bound {m B s y₀ N : ℕ} (hm : 1 ≤ m) (dg : ℕ → ℕ)
    (hd : ∀ i < N, ∀ i' < N, i ≠ i' → dg i ≠ dg i')
    (hlab : ∀ i < N, dg i = linLab m B s y₀ i ∨ dg i = m) :
    N * Nat.gcd s m ≤ 3 * m := by
  have h1 := dc_family_card hm dg hd hlab
  have hg : Nat.gcd s m ≤ m := Nat.gcd_le_right s (by omega)
  have h2 : m / Nat.gcd s m * Nat.gcd s m ≤ m := Nat.div_mul_le_self _ _
  calc N * Nat.gcd s m ≤ (m / Nat.gcd s m + 2) * Nat.gcd s m := Nat.mul_le_mul_right _ h1
    _ = m / Nat.gcd s m * Nat.gcd s m + 2 * Nat.gcd s m := by ring
    _ ≤ 3 * m := by omega

/-- the square digit on a block, with the junction sums of the block -/
theorem dc_sq_blk {m n u v a c : ℕ} (hm : 2 ≤ m) (ha : a < m + 1) (hc : c < m + 1)
    (hT : TwoRun (m + 1) n u v a c) {ε k : ℕ}
    (hk : k ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε) :
    Niceness.dig (m + 1) (n ^ 2) k = sLab (m + 1) (X2 u v a c ε) (U2 u v a c ε) k ∨
      (Niceness.dig (m + 1) (n ^ 2) k = m ∧ sLab (m + 1) (X2 u v a c ε) (U2 u v a c ε) k = 0 ∧
        (m : ℤ) ∣ X2 u v a c ε) := by
  have hc' := blk_const (je2 u v) (jz2 (a : ℤ) (c : ℤ)) 3 _ ε hk
  have hX : X2 u v a c k = X2 u v a c ε := hc'.1
  have hU : U2 u v a c k = U2 u v a c ε := hc'.2.1
  rw [← hX, ← hU]
  have := sq_dig (by omega) ha hc hT (blk_free _ _ _ _ hk)
  simp only [Nat.add_sub_cancel] at this
  exact this

/-- the cube digit on a block, with the junction sums of the block -/
theorem dc_cu_blk {m n u v a c : ℕ} (hm : 2 ≤ m) (ha : a < m + 1) (hc : c < m + 1)
    (hT : TwoRun (m + 1) n u v a c) {ε k : ℕ}
    (hk : k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε) :
    Niceness.dig (m + 1) (n ^ 3) k
        = qLab (m + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k ∨
      (Niceness.dig (m + 1) (n ^ 3) k = m ∧
        qLab (m + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k = 0 ∧
        (m : ℤ) ∣ X3 u v a c ε) := by
  have hc' := blk_const (je3 u v) (jz3 (a : ℤ) (c : ℤ)) 4 _ ε hk
  have hX : X3 u v a c k = X3 u v a c ε := hc'.1
  have hU : U3 u v a c k = U3 u v a c ε := hc'.2.1
  have hA : A3 u v a c k = A3 u v a c ε := hc'.2.2
  have hB : B3 u v a c k = B3 u v a c ε := by unfold B3; rw [hX, hU]
  rw [← hX, ← hU, ← hA, ← hB]
  have := cube_dig (by omega) ha hc hT (blk_free _ _ _ _ hk)
  simp only [Nat.add_sub_cancel] at this
  exact this

/-- **the period of a square block**: its length is at most `m / gcd(X, m) + 2` -/
theorem anchor_gcd {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (ε : ℕ) (hε : ε ∈ jvals (je2 u v)) :
    ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card - 2)
        * Int.gcd (X2 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ b - 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have hm : 2 ≤ m := by omega
  obtain ⟨-, -, hinj2, -⟩ := hN
  obtain ⟨k₁, N, hI⟩ := blk_interval (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε
  have hcard : (blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε).card = N := by
    rw [hI, Nat.card_Ico]; omega
  rw [hcard]
  have hmem : ∀ i < N, k₁ + i ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε := by
    intro i hi; rw [hI, mem_Ico]; omega
  obtain ⟨B, y₀, hlin⟩ := sLab_linear hm (X2 u v a c ε) (U2 u v a c ε) k₁
  have hle := dc_family_card (m := m) (B := B) (s := ((-X2 u v a c ε) % (m : ℤ)).toNat) (y₀ := y₀)
    (N := N) (by omega) (fun i => Niceness.dig (m + 1) (n ^ 2) (k₁ + i))
    (fun i hi i' hi' hne => hinj2 _ (dc_blk_lt (hmem i hi)) _ (dc_blk_lt (hmem i' hi')) (by omega))
    (fun i hi => by
      rcases dc_sq_blk hm ha hc hT (hmem i hi) with h | h
      · left; rw [h, hlin]
      · right; exact h.1)
  rw [gcd_step (by omega)] at hle
  calc (N - 2) * Int.gcd (X2 u v a c ε) (m : ℤ)
      ≤ (m / Int.gcd (X2 u v a c ε) (m : ℤ)) * Int.gcd (X2 u v a c ε) (m : ℤ) :=
        Nat.mul_le_mul_right _ (Nat.sub_le_iff_le_add.mpr hle)
    _ ≤ m := Nat.div_mul_le_self _ _

/-- **a square block forces a relation on a cube block** (PROOF §3 "Forcing", §5 "the anchor") -/
theorem block_relation {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hX2 hG hbig hforce ⊢
  have hm : 2 ≤ m := by omega
  have hlen := (tworun_len (by omega) hu hT).1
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
    have h7 : 1 ≤ A ^ 7 := Nat.one_le_pow _ _ hA
    have : m * m ≤ G ^ 2 * A ^ 7 := by
      calc m * m ≤ G * G := Nat.mul_le_mul hG hG
        _ = G ^ 2 * 1 := by ring
        _ ≤ G ^ 2 * A ^ 7 := Nat.mul_le_mul_left _ h7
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
  have hforce' : 48 * (LL m : ℝ) * (m + 1) * (64 * (LL m : ℝ) ^ 2 * (m + 1))
      ≤ A * ((N₂ : ℝ) * N₃) := by exact_mod_cast hforce
  exact force_relation hm _ _ _ _ k₃ N₃ hN3 N₂ (linLab m B s y₀) hB hdisj _ hW G A hG hA hbig
    hpos hforce'


/-- `e(0) = 1` -/
theorem dc_ee_zero : ee 0 = 1 := by
  have := ee_intCast 0
  simpa using this

/-- `e(d x) = e(x)^d` -/
theorem dc_ee_natmul (x : ℝ) (d : ℕ) : ee ((d : ℝ) * x) = ee x ^ d := by
  induction d with
  | zero => simpa using dc_ee_zero
  | succ d ih =>
    rw [pow_succ, ← ih, ← ee_add]
    congr 1
    push_cast
    ring

/-- a nonzero signed residue gives a nontrivial character value -/
theorem dc_ee_ne_one {b : ℕ} (hb : 0 < b) {h : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ (b : ℤ)) :
    ee ((h : ℝ) / b) ≠ 1 := by
  intro h1
  have h2 := four_distInt_le_norm_ee_sub_one ((h : ℝ) / b)
  rw [h1, sub_self, norm_zero] at h2
  have h3 : |(h : ℝ) / b - round ((h : ℝ) / b)| = 0 :=
    le_antisymm (by unfold distInt at h2; linarith) (abs_nonneg _)
  have h4 : (h : ℝ) / b = round ((h : ℝ) / b) := by
    have := abs_eq_zero.mp h3; linarith
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have h5 : |(h : ℝ) / b| ≤ 1 / 2 := by
    rw [abs_div, abs_of_pos hbR, div_le_iff₀ hbR]
    have : ((2 * |h| : ℤ) : ℝ) ≤ ((b : ℤ) : ℝ) := by exact_mod_cast hh
    push_cast at this
    linarith
  rw [h4] at h5
  have h6 : |round ((h : ℝ) / b)| < 1 := by
    have : ((|round ((h : ℝ) / b)| : ℤ) : ℝ) < 1 := by push_cast; linarith
    exact_mod_cast this
  have h7 : round ((h : ℝ) / b) = 0 := Int.abs_lt_one_iff.mp h6
  rw [h7, Int.cast_zero, div_eq_zero_iff] at h4
  rcases h4 with h4 | h4
  · exact h0 (by exact_mod_cast h4)
  · exact absurd h4 (ne_of_gt hbR)

/-- the exponential sum of the whole alphabet vanishes at a nonzero signed residue -/
theorem dc_fsum_range_zero {b : ℕ} (hb : 0 < b) {h : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ (b : ℤ)) :
    fsum b (range b) h = 0 := by
  unfold fsum
  have hb' : (b : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  have e1 : ∀ d ∈ range b, ee ((h : ℝ) * (d : ℝ) / b) = ee ((h : ℝ) / b) ^ d := by
    intro d _
    rw [← dc_ee_natmul]
    congr 1
    ring
  rw [sum_congr rfl e1, geom_sum_eq (dc_ee_ne_one hb h0 hh), ← dc_ee_natmul]
  have e2 : (b : ℝ) * ((h : ℝ) / b) = ((h : ℤ) : ℝ) := by field_simp
  rw [e2, ee_intCast, sub_self, zero_div]

theorem dc_sres_abs {M : ℕ} {j : ℤ} (hj : j ∈ sres M) : 2 * |j| ≤ (M : ℤ) := by
  unfold sres at hj
  rw [mem_Ico] at hj
  rcases abs_cases j with ⟨h1, _⟩ | ⟨h1, _⟩ <;> rw [h1] <;> omega

theorem dc_zero_mem_sres {M : ℕ} (hM : 0 < M) : (0 : ℤ) ∈ sres M := by
  unfold sres
  rw [mem_Ico]
  omega

theorem dc_sres_card (M : ℕ) : (sres M).card = M := by
  unfold sres
  rw [Int.card_Ico]
  omega

/-- the ℓ¹ norm of the transform of the whole alphabet -/
theorem dc_fsum_range_l1 {b : ℕ} (hb : 0 < b) : ∑ h ∈ sres b, ‖fsum b (range b) h‖ ≤ b := by
  classical
  rw [← sum_erase_add _ _ (dc_zero_mem_sres hb)]
  have e : ∑ h ∈ (sres b).erase 0, ‖fsum b (range b) h‖ = 0 := by
    apply sum_eq_zero
    intro h hh
    rw [dc_fsum_range_zero hb (ne_of_mem_erase hh) (dc_sres_abs (mem_of_mem_erase hh)), norm_zero]
  rw [e, zero_add]
  unfold fsum
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

/-- the digits of a nice number exhaust the alphabet -/
theorem dc_nice_surj {b n : ℕ} (hb : 0 < b) (hN : NiceDig b n) {d : ℕ} (hd : d < b) :
    (∃ k < Niceness.len b (n ^ 2), Niceness.dig b (n ^ 2) k = d) ∨
      (∃ k < Niceness.len b (n ^ 3), Niceness.dig b (n ^ 3) k = d) := by
  classical
  obtain ⟨hlen, hcross, hinj2, hinj3⟩ := hN
  have hi2 : Set.InjOn (Niceness.dig b (n ^ 2)) ↑(range (Niceness.len b (n ^ 2))) := by
    intro i hi j hj hij
    by_contra hne
    exact hinj2 i (mem_range.mp (mem_coe.mp hi)) j (mem_range.mp (mem_coe.mp hj)) hne hij
  have hi3 : Set.InjOn (Niceness.dig b (n ^ 3)) ↑(range (Niceness.len b (n ^ 3))) := by
    intro i hi j hj hij
    by_contra hne
    exact hinj3 i (mem_range.mp (mem_coe.mp hi)) j (mem_range.mp (mem_coe.mp hj)) hne hij
  have hdisj : Disjoint ((range (Niceness.len b (n ^ 2))).image (Niceness.dig b (n ^ 2)))
      ((range (Niceness.len b (n ^ 3))).image (Niceness.dig b (n ^ 3))) := by
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hx
    obtain ⟨j, hj, hj'⟩ := mem_image.mp hx'
    exact hcross i (mem_range.mp hi) j (mem_range.mp hj) hj'.symm
  have hsub : (range (Niceness.len b (n ^ 2))).image (Niceness.dig b (n ^ 2))
      ∪ (range (Niceness.len b (n ^ 3))).image (Niceness.dig b (n ^ 3)) ⊆ range b := by
    intro x hx
    rcases mem_union.mp hx with h | h
    · obtain ⟨i, -, rfl⟩ := mem_image.mp h
      exact mem_range.mpr (dc_dig_lt hb _ _)
    · obtain ⟨i, -, rfl⟩ := mem_image.mp h
      exact mem_range.mpr (dc_dig_lt hb _ _)
  have heq := eq_of_subset_of_card_le hsub (by
    rw [card_union_of_disjoint hdisj, card_image_of_injOn hi2, card_image_of_injOn hi3]
    simp only [card_range]
    omega)
  have hmem : d ∈ (range (Niceness.len b (n ^ 2))).image (Niceness.dig b (n ^ 2))
      ∪ (range (Niceness.len b (n ^ 3))).image (Niceness.dig b (n ^ 3)) := by
    rw [heq]; exact mem_range.mpr hd
  rcases mem_union.mp hmem with h | h
  · obtain ⟨k, hk, hk'⟩ := mem_image.mp h
    exact Or.inl ⟨k, mem_range.mp hk, hk'⟩
  · obtain ⟨k, hk, hk'⟩ := mem_image.mp h
    exact Or.inr ⟨k, mem_range.mp hk, hk'⟩

/-- the label of a square position, with the junction sums at that position -/
def dcLab2 (u v a c b k : ℕ) : ℕ := sLab b (X2 u v a c k) (U2 u v a c k) k

/-- the label of a cube position, with the junction sums at that position -/
def dcLab3 (u v a c b k : ℕ) : ℕ :=
  qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k

theorem dcLab2_blk {u v a c b ε k L : ℕ} (hk : k ∈ blk (je2 u v) 3 L ε) :
    dcLab2 u v a c b k = sLab b (X2 u v a c ε) (U2 u v a c ε) k := by
  have hc' := blk_const (je2 u v) (jz2 (a : ℤ) (c : ℤ)) 3 _ ε hk
  have hX : X2 u v a c k = X2 u v a c ε := hc'.1
  have hU : U2 u v a c k = U2 u v a c ε := hc'.2.1
  unfold dcLab2
  rw [hX, hU]

theorem dcLab3_blk {u v a c b ε k L : ℕ} (hk : k ∈ blk (je3 u v) 4 L ε) :
    dcLab3 u v a c b k
      = qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k := by
  have hc' := blk_const (je3 u v) (jz3 (a : ℤ) (c : ℤ)) 4 _ ε hk
  have hX : X3 u v a c k = X3 u v a c ε := hc'.1
  have hU : U3 u v a c k = U3 u v a c ε := hc'.2.1
  have hA : A3 u v a c k = A3 u v a c ε := hc'.2.2
  have hB : B3 u v a c k = B3 u v a c ε := by unfold B3; rw [hX, hU]
  unfold dcLab3
  rw [hX, hU, hA, hB]

/-- a square block of a nice number: the ℓ¹ norm of the transform of its labels -/
theorem dc_sq_family_l1 {m n u v a c : ℕ} (hm : 2 ≤ m) (ha : a < m + 1) (hc : c < m + 1)
    (hT : TwoRun (m + 1) n u v a c)
    (hinj2 : ∀ i < Niceness.len (m + 1) (n ^ 2), ∀ j < Niceness.len (m + 1) (n ^ 2), i ≠ j →
      Niceness.dig (m + 1) (n ^ 2) i ≠ Niceness.dig (m + 1) (n ^ 2) j) (ε : ℕ) :
    ∑ h ∈ sres (m + 1), ‖∑ k ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε,
        ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))‖
      ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
  obtain ⟨k₁, N, hI⟩ := blk_interval (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε
  have hmem : ∀ i < N, k₁ + i ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε := by
    intro i hi; rw [hI, mem_Ico]; omega
  obtain ⟨B, y₀, hlin⟩ := sLab_linear hm (X2 u v a c ε) (U2 u v a c ε) k₁
  have hfam := dc_family_bound (m := m) (B := B) (s := ((-X2 u v a c ε) % (m : ℤ)).toNat) (y₀ := y₀)
    (N := N) (by omega) (fun i => Niceness.dig (m + 1) (n ^ 2) (k₁ + i))
    (fun i hi i' hi' hne => hinj2 _ (dc_blk_lt (hmem i hi)) _ (dc_blk_lt (hmem i' hi')) (by omega))
    (fun i hi => by
      rcases dc_sq_blk hm ha hc hT (hmem i hi) with h | h
      · left; rw [h, hlin]
      · right; exact h.1)
  have heq : ∀ h : ℤ, ∑ k ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε,
        ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))
      = esum (m + 1) N (linLab m B ((-X2 u v a c ε) % (m : ℤ)).toNat y₀) h := by
    intro h
    rw [hI, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
    unfold esum
    apply sum_congr rfl
    intro i hi
    rw [dcLab2_blk (hmem i (mem_range.mp hi)), hlin]
  rw [sum_congr rfl (fun h _ => by rw [heq h])]
  exact linear_estimate hm B _ y₀ N hfam

/-- a cube block with `m ∣ q X` of a nice number: the ℓ¹ norm of the transform of its labels,
split into the `q` classes modulo `q` -/
theorem dc_cu_family_l1 {m n u v a c : ℕ} (hm : 2 ≤ m) (ha : a < m + 1) (hc : c < m + 1)
    (hT : TwoRun (m + 1) n u v a c)
    (hinj3 : ∀ i < Niceness.len (m + 1) (n ^ 3), ∀ j < Niceness.len (m + 1) (n ^ 3), i ≠ j →
      Niceness.dig (m + 1) (n ^ 3) i ≠ Niceness.dig (m + 1) (n ^ 3) j)
    (ε q : ℕ) (hq : 1 ≤ q) (hdiv : (m : ℤ) ∣ q * X3 u v a c ε) :
    ∑ h ∈ sres (m + 1), ‖∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
        ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))‖
      ≤ q * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
  obtain ⟨k₁, N, hI⟩ := blk_interval (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε
  have hmem : ∀ j < N, k₁ + j ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε := by
    intro j hj; rw [hI, mem_Ico]; omega
  have hcls : ∀ ρ < q, ∃ B s y₀ : ℕ, (∀ h : ℤ,
      ∑ i ∈ range ((N + q - 1 - ρ) / q),
          ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) : ℝ) / ((m + 1 : ℕ) : ℝ))
        = esum (m + 1) ((N + q - 1 - ρ) / q) (linLab m B s y₀) h) ∧
      (N + q - 1 - ρ) / q * Nat.gcd s m ≤ 3 * m := by
    intro ρ hρ
    obtain ⟨B, s, y₀, hlin⟩ := qLab_linear hm (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε)
      (B3 u v a c ε) q (k₁ + ρ) hq hdiv
    have hpos : ∀ i < (N + q - 1 - ρ) / q, ρ + q * i < N := by
      intro i hi
      have h1 : (i + 1) * q ≤ N + q - 1 - ρ := (Nat.le_div_iff_mul_le (by omega)).mp hi
      have h2 : (i + 1) * q = q * i + q := by ring
      rw [h2] at h1
      omega
    have hmem' : ∀ i < (N + q - 1 - ρ) / q,
        k₁ + (ρ + q * i) ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε :=
      fun i hi => hmem _ (hpos i hi)
    have hlab : ∀ i < (N + q - 1 - ρ) / q,
        dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) = linLab m B s y₀ i := by
      intro i hi
      rw [dcLab3_blk (hmem' i hi), ← add_assoc, hlin]
    refine ⟨B, s, y₀, fun h => ?_, ?_⟩
    · unfold esum
      apply sum_congr rfl
      intro i hi
      rw [hlab i (mem_range.mp hi)]
    · apply dc_family_bound (by omega) (fun i => Niceness.dig (m + 1) (n ^ 3) (k₁ + (ρ + q * i)))
      · intro i hi i' hi' hne
        apply hinj3 _ (dc_blk_lt (hmem' i hi)) _ (dc_blk_lt (hmem' i' hi'))
        intro heq
        apply hne
        have : q * i = q * i' := by omega
        exact Nat.eq_of_mul_eq_mul_left (by omega) this
      · intro i hi
        rcases dc_cu_blk hm ha hc hT (hmem' i hi) with h | h
        · left; rw [h, ← add_assoc, hlin]
        · right; exact h.1
  have hsplit : ∀ h : ℤ, ∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
        ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q),
          ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) : ℝ) / ((m + 1 : ℕ) : ℝ)) := by
    intro h
    rw [hI, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
    exact sum_range_classes q N hq
      (fun j => ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + j) : ℝ) / ((m + 1 : ℕ) : ℝ)))
  calc ∑ h ∈ sres (m + 1), ‖∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
        ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))‖
      = ∑ h ∈ sres (m + 1), ‖∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q),
          ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) : ℝ)
            / ((m + 1 : ℕ) : ℝ))‖ := by
        apply sum_congr rfl; intro h _; rw [hsplit h]
    _ ≤ ∑ h ∈ sres (m + 1), ∑ ρ ∈ range q, ‖∑ i ∈ range ((N + q - 1 - ρ) / q),
          ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) : ℝ)
            / ((m + 1 : ℕ) : ℝ))‖ := sum_le_sum (fun h _ => norm_sum_le _ _)
    _ = ∑ ρ ∈ range q, ∑ h ∈ sres (m + 1), ‖∑ i ∈ range ((N + q - 1 - ρ) / q),
          ee ((h : ℝ) * (dcLab3 u v a c (m + 1) (k₁ + (ρ + q * i)) : ℝ)
            / ((m + 1 : ℕ) : ℝ))‖ := sum_comm
    _ ≤ ∑ ρ ∈ range q, 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
        apply sum_le_sum
        intro ρ hρ
        obtain ⟨B, s, y₀, hs, hb⟩ := hcls ρ (mem_range.mp hρ)
        rw [sum_congr rfl (fun h _ => by rw [hs h])]
        exact linear_estimate hm B s y₀ _ hb
    _ = q * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
        rw [sum_const, card_range, nsmul_eq_mul]

/-- **the decomposition of the alphabet of a nice two-run number.**  `QS`: junction values whose
cube blocks are kept as quadratic blocks (`m ∤ X`); `LS`: junction values whose cube blocks are
split into `q` linear classes (`m ∣ q X`); all square blocks are linear.  `Sf` is the set of labels
outside the linear blocks, `R` the labels of `Sf` outside the quadratic blocks. -/
theorem nice_decomp {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (QS LS : Finset ℕ) (hQS : QS ⊆ jvals (je3 u v)) (hLS : LS ⊆ jvals (je3 u v))
    (hdisj : Disjoint QS LS)
    (hQ : ∀ ε ∈ QS, ¬ ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c ε)
    (q : ℕ) (hq : 1 ≤ q) (hL : ∀ ε ∈ LS, ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε) :
    ∃ Sf R : Finset ℕ, Sf ⊆ range b ∧ R ⊆ range b ∧
      (∀ h : ℤ, fsum b Sf h
        = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
            ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
          + fsum b R h) ∧
      R.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
          (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card + 60 ∧
      ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (3 + 64 * (LL (b - 1) : ℝ) ^ 2 * (6 + 10 * q)) * b ∧
      ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ≤ Sf.card ∧
      ∀ ε₂ ∈ jvals (je2 u v),
        Sf.card + (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card ≤ b + 2 := by
  classical
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hQ hL ⊢
  have hm : 2 ≤ m := by omega
  have hb0 : 0 < m + 1 := by omega
  have hN0 := hN
  obtain ⟨-, hcross, hinj2, hinj3⟩ := hN0
  -- the blocks of different junction values are disjoint
  have hpd2 : (↑(jvals (je2 u v)) : Set ℕ).PairwiseDisjoint
      (fun ε => blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε) :=
    fun ε hε ε' hε' hne => blk_disjoint _ _ _ hε hε' hne
  have hpdQ : (↑QS : Set ℕ).PairwiseDisjoint
      (fun ε => blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε) :=
    fun ε hε ε' hε' hne => blk_disjoint _ _ _ (hQS hε) (hQS hε') hne
  have hpdL : (↑LS : Set ℕ).PairwiseDisjoint
      (fun ε => blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε) :=
    fun ε hε ε' hε' hne => blk_disjoint _ _ _ (hLS hε) (hLS hε') hne
  -- the linear positions (all square blocks, the cube blocks of `LS`) and the quadratic ones
  obtain ⟨Lin2, hLin2⟩ : ∃ s : Finset ℕ, s = (jvals (je2 u v)).biUnion
      (fun ε => blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε) := ⟨_, rfl⟩
  obtain ⟨Lin3, hLin3⟩ : ∃ s : Finset ℕ, s = LS.biUnion
      (fun ε => blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε) := ⟨_, rfl⟩
  obtain ⟨Qp, hQp⟩ : ∃ s : Finset ℕ, s = QS.biUnion
      (fun ε => blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε) := ⟨_, rfl⟩
  have hLin2lt : ∀ k ∈ Lin2, k < Niceness.len (m + 1) (n ^ 2) := by
    intro k hk; rw [hLin2, mem_biUnion] at hk; obtain ⟨ε, -, hk⟩ := hk; exact dc_blk_lt hk
  have hLin3lt : ∀ k ∈ Lin3, k < Niceness.len (m + 1) (n ^ 3) := by
    intro k hk; rw [hLin3, mem_biUnion] at hk; obtain ⟨ε, -, hk⟩ := hk; exact dc_blk_lt hk
  have hQplt : ∀ k ∈ Qp, k < Niceness.len (m + 1) (n ^ 3) := by
    intro k hk; rw [hQp, mem_biUnion] at hk; obtain ⟨ε, -, hk⟩ := hk; exact dc_blk_lt hk
  have hQpLin3 : ∀ k ∈ Qp, k ∉ Lin3 := by
    intro k hk hk'
    rw [hQp, mem_biUnion] at hk
    rw [hLin3, mem_biUnion] at hk'
    obtain ⟨ε, hε, hk⟩ := hk
    obtain ⟨ε', hε', hk'⟩ := hk'
    have hne : ε ≠ ε' := fun h => disjoint_left.mp hdisj hε (h ▸ hε')
    exact disjoint_left.mp (blk_disjoint _ _ _ (hQS hε) (hLS hε') hne) hk hk'
  -- digits against labels
  have hsq : ∀ k ∈ Lin2, Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k ∨
      (Niceness.dig (m + 1) (n ^ 2) k = m ∧ dcLab2 u v a c (m + 1) k = 0) := by
    intro k hk
    rw [hLin2, mem_biUnion] at hk
    obtain ⟨ε, -, hk⟩ := hk
    rw [dcLab2_blk hk]
    rcases dc_sq_blk hm ha hc hT hk with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h.1, h.2.1⟩
  have hcu : ∀ k ∈ Lin3, Niceness.dig (m + 1) (n ^ 3) k = dcLab3 u v a c (m + 1) k ∨
      (Niceness.dig (m + 1) (n ^ 3) k = m ∧ dcLab3 u v a c (m + 1) k = 0) := by
    intro k hk
    rw [hLin3, mem_biUnion] at hk
    obtain ⟨ε, -, hk⟩ := hk
    rw [dcLab3_blk hk]
    rcases dc_cu_blk hm ha hc hT hk with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h.1, h.2.1⟩
  have hqp : ∀ ε ∈ QS, ∀ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
      Niceness.dig (m + 1) (n ^ 3) k
        = qLab (m + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k := by
    intro ε hε k hk
    rcases dc_cu_blk hm ha hc hT hk with h | h
    · exact h
    · exact absurd h.2.2 (hQ ε hε)
  -- good and exceptional linear positions
  obtain ⟨G2, hG2⟩ : ∃ s : Finset ℕ, s = Lin2.filter
      (fun k => Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k) := ⟨_, rfl⟩
  obtain ⟨E2, hE2⟩ : ∃ s : Finset ℕ, s = Lin2.filter
      (fun k => ¬ Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k) := ⟨_, rfl⟩
  obtain ⟨G3, hG3⟩ : ∃ s : Finset ℕ, s = Lin3.filter
      (fun k => Niceness.dig (m + 1) (n ^ 3) k = dcLab3 u v a c (m + 1) k) := ⟨_, rfl⟩
  obtain ⟨E3, hE3⟩ : ∃ s : Finset ℕ, s = Lin3.filter
      (fun k => ¬ Niceness.dig (m + 1) (n ^ 3) k = dcLab3 u v a c (m + 1) k) := ⟨_, rfl⟩
  have hE2m : ∀ k ∈ E2, k ∈ Lin2 ∧ Niceness.dig (m + 1) (n ^ 2) k = m ∧
      dcLab2 u v a c (m + 1) k = 0 := by
    intro k hk; rw [hE2, mem_filter] at hk; exact ⟨hk.1, (hsq k hk.1).resolve_left hk.2⟩
  have hE3m : ∀ k ∈ E3, k ∈ Lin3 ∧ Niceness.dig (m + 1) (n ^ 3) k = m ∧
      dcLab3 u v a c (m + 1) k = 0 := by
    intro k hk; rw [hE3, mem_filter] at hk; exact ⟨hk.1, (hcu k hk.1).resolve_left hk.2⟩
  have hE2c : E2.card ≤ 1 := by
    rw [card_le_one]
    intro k hk k' hk'
    by_contra hne
    obtain ⟨l1, d1, -⟩ := hE2m k hk
    obtain ⟨l2, d2, -⟩ := hE2m k' hk'
    exact hinj2 k (hLin2lt k l1) k' (hLin2lt k' l2) hne (d1.trans d2.symm)
  have hE3c : E3.card ≤ 1 := by
    rw [card_le_one]
    intro k hk k' hk'
    by_contra hne
    obtain ⟨l1, d1, -⟩ := hE3m k hk
    obtain ⟨l2, d2, -⟩ := hE3m k' hk'
    exact hinj3 k (hLin3lt k l1) k' (hLin3lt k' l2) hne (d1.trans d2.symm)
  have hi2 : Set.InjOn (Niceness.dig (m + 1) (n ^ 2)) ↑Lin2 := by
    intro i hi j hj hij
    by_contra hne
    exact hinj2 i (hLin2lt i (mem_coe.mp hi)) j (hLin2lt j (mem_coe.mp hj)) hne hij
  have hi3 : Set.InjOn (Niceness.dig (m + 1) (n ^ 3)) ↑(range (Niceness.len (m + 1) (n ^ 3))) := by
    intro i hi j hj hij
    by_contra hne
    exact hinj3 i (mem_range.mp (mem_coe.mp hi)) j (mem_range.mp (mem_coe.mp hj)) hne hij
  have hG2Lin : G2 ⊆ Lin2 := by rw [hG2]; exact filter_subset _ _
  have hG3Lin : G3 ⊆ Lin3 := by rw [hG3]; exact filter_subset _ _
  have hG3r : G3 ⊆ range (Niceness.len (m + 1) (n ^ 3)) :=
    fun k hk => mem_range.mpr (hLin3lt k (hG3Lin hk))
  have hQpr : Qp ⊆ range (Niceness.len (m + 1) (n ^ 3)) := fun k hk => mem_range.mpr (hQplt k hk)
  -- the sets of digits, `Sf` and `R`
  obtain ⟨I2, hI2⟩ : ∃ s : Finset ℕ, s = G2.image (Niceness.dig (m + 1) (n ^ 2)) := ⟨_, rfl⟩
  obtain ⟨I3, hI3⟩ : ∃ s : Finset ℕ, s = G3.image (Niceness.dig (m + 1) (n ^ 3)) := ⟨_, rfl⟩
  obtain ⟨Q3, hQ3⟩ : ∃ s : Finset ℕ, s = Qp.image (Niceness.dig (m + 1) (n ^ 3)) := ⟨_, rfl⟩
  obtain ⟨Sf, hSf⟩ : ∃ s : Finset ℕ, s = range (m + 1) \ (I2 ∪ I3) := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ s : Finset ℕ, s = Sf \ Q3 := ⟨_, rfl⟩
  have hI2sub : I2 ⊆ range (m + 1) := by
    intro x hx; rw [hI2] at hx; obtain ⟨k, -, rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (dc_dig_lt hb0 _ _)
  have hI3sub : I3 ⊆ range (m + 1) := by
    intro x hx; rw [hI3] at hx; obtain ⟨k, -, rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (dc_dig_lt hb0 _ _)
  have hI23 : Disjoint I2 I3 := by
    rw [disjoint_left]; intro x hx hx'
    rw [hI2] at hx; rw [hI3] at hx'
    obtain ⟨k, hk, rfl⟩ := mem_image.mp hx
    obtain ⟨k', hk', hk''⟩ := mem_image.mp hx'
    exact hcross k (hLin2lt k (hG2Lin hk)) k' (hLin3lt k' (hG3Lin hk')) hk''.symm
  have hQ3Sf : Q3 ⊆ Sf := by
    intro x hx
    rw [hQ3] at hx
    obtain ⟨k, hk, rfl⟩ := mem_image.mp hx
    rw [hSf, mem_sdiff, mem_union, not_or]
    refine ⟨mem_range.mpr (dc_dig_lt hb0 _ _), ?_, ?_⟩
    · intro h; rw [hI2] at h
      obtain ⟨k', hk', hk''⟩ := mem_image.mp h
      exact hcross k' (hLin2lt k' (hG2Lin hk')) k (hQplt k hk) hk''
    · intro h; rw [hI3] at h
      obtain ⟨k', hk', hk''⟩ := mem_image.mp h
      have : k' = k := hi3 (mem_coe.mpr (hG3r hk')) (mem_coe.mpr (hQpr hk)) hk''
      exact hQpLin3 k hk (this ▸ hG3Lin hk')
  have hSfr : Sf ⊆ range (m + 1) := by rw [hSf]; exact sdiff_subset
  have hRr : R ⊆ range (m + 1) := by rw [hR]; exact sdiff_subset.trans hSfr
  -- (b) the quadratic blocks inside `Sf`
  have hdecQ : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
          ee ((h : ℝ) * (qLab (m + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε)
            (B3 u v a c ε) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        + fsum (m + 1) R h := by
    intro h
    have key : ∑ d ∈ Q3, ee ((h : ℝ) * (d : ℝ) / ((m + 1 : ℕ) : ℝ))
        = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
          ee ((h : ℝ) * (qLab (m + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε)
            (B3 u v a c ε) k : ℝ) / ((m + 1 : ℕ) : ℝ)) := by
      rw [hQ3, sum_image (hi3.mono (coe_subset.mpr hQpr)), hQp, sum_biUnion hpdQ]
      apply sum_congr rfl
      intro ε hε
      apply sum_congr rfl
      intro k hk
      rw [hqp ε hε k hk]
    unfold fsum
    rw [hR, ← sum_sdiff hQ3Sf, key]
    ring
  -- (c) the remainder `R`
  obtain ⟨SA, hSA⟩ : ∃ s : Finset ℕ, s = ((range (Niceness.len (m + 1) (n ^ 2))).filter
      (fun k => ∀ ε ∈ jvals (je2 u v), k ∉ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε)).image
      (Niceness.dig (m + 1) (n ^ 2)) := ⟨_, rfl⟩
  obtain ⟨SB, hSB⟩ : ∃ s : Finset ℕ, s = ((range (Niceness.len (m + 1) (n ^ 3))).filter
      (fun k => ∀ ε ∈ jvals (je3 u v), k ∉ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε)).image
      (Niceness.dig (m + 1) (n ^ 3)) := ⟨_, rfl⟩
  obtain ⟨SC, hSC⟩ : ∃ s : Finset ℕ, s = ((jvals (je3 u v) \ (QS ∪ LS)).biUnion
      (fun ε => blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε)).image
      (Niceness.dig (m + 1) (n ^ 3)) := ⟨_, rfl⟩
  have hRsub : R ⊆ SA ∪ SB ∪ SC ∪ E2.image (Niceness.dig (m + 1) (n ^ 2))
      ∪ E3.image (Niceness.dig (m + 1) (n ^ 3)) := by
    intro x hx
    rw [hR, mem_sdiff, hSf, mem_sdiff, mem_union, not_or] at hx
    obtain ⟨⟨hxr, hxI2, hxI3⟩, hxQ3⟩ := hx
    simp only [mem_union]
    rcases dc_nice_surj hb0 hN (mem_range.mp hxr) with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
    · by_cases hb2 : ∀ ε ∈ jvals (je2 u v), k ∉ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε
      · left; left; left; left
        rw [hSA]
        exact mem_image.mpr ⟨k, mem_filter.mpr ⟨mem_range.mpr hk, hb2⟩, rfl⟩
      · simp only [not_forall, not_not] at hb2
        obtain ⟨ε, hε, hkε⟩ := hb2
        have hkL : k ∈ Lin2 := by rw [hLin2, mem_biUnion]; exact ⟨ε, hε, hkε⟩
        by_cases hg : Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k
        · exfalso; apply hxI2; rw [hI2]
          exact mem_image.mpr ⟨k, by rw [hG2, mem_filter]; exact ⟨hkL, hg⟩, rfl⟩
        · left; right
          exact mem_image.mpr ⟨k, by rw [hE2, mem_filter]; exact ⟨hkL, hg⟩, rfl⟩
    · by_cases hb3 : ∀ ε ∈ jvals (je3 u v), k ∉ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε
      · left; left; left; right
        rw [hSB]
        exact mem_image.mpr ⟨k, mem_filter.mpr ⟨mem_range.mpr hk, hb3⟩, rfl⟩
      · simp only [not_forall, not_not] at hb3
        obtain ⟨ε, hε, hkε⟩ := hb3
        by_cases hεQ : ε ∈ QS
        · exfalso; apply hxQ3; rw [hQ3]
          exact mem_image.mpr ⟨k, by rw [hQp, mem_biUnion]; exact ⟨ε, hεQ, hkε⟩, rfl⟩
        by_cases hεL : ε ∈ LS
        · have hkL : k ∈ Lin3 := by rw [hLin3, mem_biUnion]; exact ⟨ε, hεL, hkε⟩
          by_cases hg : Niceness.dig (m + 1) (n ^ 3) k = dcLab3 u v a c (m + 1) k
          · exfalso; apply hxI3; rw [hI3]
            exact mem_image.mpr ⟨k, by rw [hG3, mem_filter]; exact ⟨hkL, hg⟩, rfl⟩
          · right
            exact mem_image.mpr ⟨k, by rw [hE3, mem_filter]; exact ⟨hkL, hg⟩, rfl⟩
        · left; left; right
          rw [hSC]
          refine mem_image.mpr ⟨k, ?_, rfl⟩
          rw [mem_biUnion]
          exact ⟨ε, by rw [mem_sdiff, mem_union, not_or]; exact ⟨hε, hεQ, hεL⟩, hkε⟩
  have hRc : R.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
      (blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε).card + 60 := by
    have h1 := card_le_card hRsub
    have hA : SA.card ≤ 18 := by
      rw [hSA]
      exact card_image_le.trans ((blk_cover (je2 u v) 3 _ ⟨5, rfl⟩).trans (by norm_num))
    have hB : SB.card ≤ 40 := by
      rw [hSB]
      exact card_image_le.trans ((blk_cover (je3 u v) 4 _ ⟨9, rfl⟩).trans (by norm_num))
    have hC : SC.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
        (blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε).card := by
      rw [hSC]
      exact card_image_le.trans card_biUnion_le
    have hD : (E2.image (Niceness.dig (m + 1) (n ^ 2))).card ≤ 1 := card_image_le.trans hE2c
    have hE : (E3.image (Niceness.dig (m + 1) (n ^ 3))).card ≤ 1 := card_image_le.trans hE3c
    have u1 := card_union_le (SA ∪ SB ∪ SC ∪ E2.image (Niceness.dig (m + 1) (n ^ 2)))
      (E3.image (Niceness.dig (m + 1) (n ^ 3)))
    have u2 := card_union_le (SA ∪ SB ∪ SC) (E2.image (Niceness.dig (m + 1) (n ^ 2)))
    have u3 := card_union_le (SA ∪ SB) SC
    have u4 := card_union_le SA SB
    omega
  -- (c') the sizes of `Sf`
  have hQc : ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε).card ≤ Sf.card := by
    rw [← card_biUnion hpdQ, ← hQp]
    calc Qp.card = Q3.card := by
          rw [hQ3, card_image_of_injOn (hi3.mono (coe_subset.mpr hQpr))]
      _ ≤ Sf.card := card_le_card hQ3Sf
  have hsqc : ∀ ε₂ ∈ jvals (je2 u v),
      Sf.card + (blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε₂).card ≤ m + 1 + 2 := by
    intro ε₂ hε₂
    have h1 : Sf.card + I2.card ≤ m + 1 := by
      have hd : Disjoint Sf I2 := by
        rw [disjoint_left]; intro x hx hx'
        rw [hSf, mem_sdiff, mem_union, not_or] at hx
        exact hx.2.1 hx'
      have := card_le_card (union_subset hSfr hI2sub)
      rw [card_union_of_disjoint hd, card_range] at this
      exact this
    have h2 : I2.card = G2.card := by
      rw [hI2, card_image_of_injOn (hi2.mono (coe_subset.mpr hG2Lin))]
    have h3 : blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε₂ ⊆ G2 ∪ E2 := by
      intro k hk
      have hkL : k ∈ Lin2 := by rw [hLin2, mem_biUnion]; exact ⟨ε₂, hε₂, hk⟩
      rw [mem_union, hG2, hE2, mem_filter, mem_filter]
      by_cases hg : Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k
      · exact Or.inl ⟨hkL, hg⟩
      · exact Or.inr ⟨hkL, hg⟩
    have h4 := (card_le_card h3).trans (card_union_le G2 E2)
    omega
  -- (a) the ℓ¹ norm of `Sf`
  obtain ⟨F2, hF2⟩ : ∃ F : ℕ → ℤ → ℂ, F = fun (ε : ℕ) (h : ℤ) =>
      ∑ k ∈ blk (je2 u v) 3 (Niceness.len (m + 1) (n ^ 2)) ε,
        ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)) := ⟨_, rfl⟩
  obtain ⟨F3, hF3⟩ : ∃ F : ℕ → ℤ → ℂ, F = fun (ε : ℕ) (h : ℤ) =>
      ∑ k ∈ blk (je3 u v) 4 (Niceness.len (m + 1) (n ^ 3)) ε,
        ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)) := ⟨_, rfl⟩
  have hA2 : ∀ h : ℤ, ∑ k ∈ G2, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 2) k : ℝ)
        / ((m + 1 : ℕ) : ℝ)) + (E2.card : ℂ) = ∑ ε ∈ jvals (je2 u v), F2 ε h := by
    intro h
    have e1 : ∑ k ∈ G2, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 2) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        = ∑ k ∈ G2, ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)) := by
      apply sum_congr rfl; intro k hk; rw [hG2, mem_filter] at hk; rw [hk.2]
    have e2 : ∑ k ∈ E2, ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        = (E2.card : ℂ) := by
      rw [Finset.sum_eq_card_nsmul (b := (1 : ℂ)) (fun k hk => by
        rw [(hE2m k hk).2.2, Nat.cast_zero, mul_zero, zero_div, dc_ee_zero]), nsmul_eq_mul, mul_one]
    have e3 := sum_filter_add_sum_filter_not Lin2
      (fun k => Niceness.dig (m + 1) (n ^ 2) k = dcLab2 u v a c (m + 1) k)
      (fun k => ee ((h : ℝ) * (dcLab2 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)))
    rw [← hG2, ← hE2] at e3
    rw [e1, ← e2, e3, hLin2, sum_biUnion hpd2, hF2]
  have hA3 : ∀ h : ℤ, ∑ k ∈ G3, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 3) k : ℝ)
        / ((m + 1 : ℕ) : ℝ)) + (E3.card : ℂ) = ∑ ε ∈ LS, F3 ε h := by
    intro h
    have e1 : ∑ k ∈ G3, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 3) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        = ∑ k ∈ G3, ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)) := by
      apply sum_congr rfl; intro k hk; rw [hG3, mem_filter] at hk; rw [hk.2]
    have e2 : ∑ k ∈ E3, ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        = (E3.card : ℂ) := by
      rw [Finset.sum_eq_card_nsmul (b := (1 : ℂ)) (fun k hk => by
        rw [(hE3m k hk).2.2, Nat.cast_zero, mul_zero, zero_div, dc_ee_zero]), nsmul_eq_mul, mul_one]
    have e3 := sum_filter_add_sum_filter_not Lin3
      (fun k => Niceness.dig (m + 1) (n ^ 3) k = dcLab3 u v a c (m + 1) k)
      (fun k => ee ((h : ℝ) * (dcLab3 u v a c (m + 1) k : ℝ) / ((m + 1 : ℕ) : ℝ)))
    rw [← hG3, ← hE3] at e3
    rw [e1, ← e2, e3, hLin3, sum_biUnion hpdL, hF3]
  have hfull : ∀ h : ℤ, fsum (m + 1) Sf h
      + (∑ k ∈ G2, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 2) k : ℝ) / ((m + 1 : ℕ) : ℝ))
        + ∑ k ∈ G3, ee ((h : ℝ) * (Niceness.dig (m + 1) (n ^ 3) k : ℝ) / ((m + 1 : ℕ) : ℝ)))
      = fsum (m + 1) (range (m + 1)) h := by
    intro h
    unfold fsum
    rw [hSf, ← sum_sdiff (union_subset hI2sub hI3sub)]
    congr 1
    rw [sum_union hI23, hI2, hI3, sum_image (hi2.mono (coe_subset.mpr hG2Lin)),
      sum_image (hi3.mono (coe_subset.mpr hG3r))]
  have hpt : ∀ h : ℤ, ‖fsum (m + 1) Sf h‖ ≤ ‖fsum (m + 1) (range (m + 1)) h‖ + 2
      + (∑ ε ∈ jvals (je2 u v), ‖F2 ε h‖ + ∑ ε ∈ LS, ‖F3 ε h‖) := by
    intro h
    have e := hfull h
    have a2 := hA2 h
    have a3 := hA3 h
    have key : fsum (m + 1) Sf h = fsum (m + 1) (range (m + 1)) h + ((E2.card : ℂ) + (E3.card : ℂ))
        - ∑ ε ∈ jvals (je2 u v), F2 ε h - ∑ ε ∈ LS, F3 ε h := by
      linear_combination e - a2 - a3
    rw [key]
    have n1 := norm_sub_le (fsum (m + 1) (range (m + 1)) h + ((E2.card : ℂ) + (E3.card : ℂ))
      - ∑ ε ∈ jvals (je2 u v), F2 ε h) (∑ ε ∈ LS, F3 ε h)
    have n2 := norm_sub_le (fsum (m + 1) (range (m + 1)) h + ((E2.card : ℂ) + (E3.card : ℂ)))
      (∑ ε ∈ jvals (je2 u v), F2 ε h)
    have n3 := norm_add_le (fsum (m + 1) (range (m + 1)) h) ((E2.card : ℂ) + (E3.card : ℂ))
    have n4 : ‖(E2.card : ℂ) + (E3.card : ℂ)‖ ≤ 2 := by
      rw [← Nat.cast_add, Complex.norm_natCast]
      exact_mod_cast (by omega : E2.card + E3.card ≤ 2)
    have n5 := norm_sum_le (jvals (je2 u v)) (fun ε => F2 ε h)
    have n6 := norm_sum_le LS (fun ε => F3 ε h)
    linarith
  have hK : (0 : ℝ) ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1) := by positivity
  have hsum2 : ∑ h ∈ sres (m + 1), ∑ ε ∈ jvals (je2 u v), ‖F2 ε h‖
      ≤ 6 * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
    rw [sum_comm]
    calc ∑ ε ∈ jvals (je2 u v), ∑ h ∈ sres (m + 1), ‖F2 ε h‖
        ≤ ∑ ε ∈ jvals (je2 u v), 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
          apply sum_le_sum; intro ε _; rw [hF2]; exact dc_sq_family_l1 hm ha hc hT hinj2 ε
      _ = (jvals (je2 u v)).card * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
          rw [sum_const, nsmul_eq_mul]
      _ ≤ 6 * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
          apply mul_le_mul_of_nonneg_right _ hK
          have : (jvals (je2 u v)).card ≤ 6 := by
            unfold jvals; exact card_image_le.trans (by simp)
          exact_mod_cast this
  have hsum3 : ∑ h ∈ sres (m + 1), ∑ ε ∈ LS, ‖F3 ε h‖
      ≤ 10 * (q * (64 * (LL m : ℝ) ^ 2 * (m + 1))) := by
    rw [sum_comm]
    have hqK : (0 : ℝ) ≤ q * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by positivity
    calc ∑ ε ∈ LS, ∑ h ∈ sres (m + 1), ‖F3 ε h‖
        ≤ ∑ ε ∈ LS, q * (64 * (LL m : ℝ) ^ 2 * (m + 1)) := by
          apply sum_le_sum; intro ε hε; rw [hF3]
          exact dc_cu_family_l1 hm ha hc hT hinj3 ε q hq (hL ε hε)
      _ = LS.card * (q * (64 * (LL m : ℝ) ^ 2 * (m + 1))) := by
          rw [sum_const, nsmul_eq_mul]
      _ ≤ 10 * (q * (64 * (LL m : ℝ) ^ 2 * (m + 1))) := by
          apply mul_le_mul_of_nonneg_right _ hqK
          have : LS.card ≤ 10 := by
            refine (card_le_card hLS).trans ?_
            unfold jvals; exact card_image_le.trans (by simp)
          exact_mod_cast this
  have hl1 : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖
      ≤ (3 + 64 * (LL m : ℝ) ^ 2 * (6 + 10 * q)) * ((m + 1 : ℕ) : ℝ) := by
    have hc2 : ∑ h ∈ sres (m + 1), (2 : ℝ) = 2 * ((m + 1 : ℕ) : ℝ) := by
      rw [sum_const, dc_sres_card, nsmul_eq_mul]; ring
    have hfl := dc_fsum_range_l1 hb0
    calc ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖
        ≤ ∑ h ∈ sres (m + 1), (‖fsum (m + 1) (range (m + 1)) h‖ + 2
            + (∑ ε ∈ jvals (je2 u v), ‖F2 ε h‖ + ∑ ε ∈ LS, ‖F3 ε h‖)) :=
          sum_le_sum (fun h _ => hpt h)
      _ = ∑ h ∈ sres (m + 1), ‖fsum (m + 1) (range (m + 1)) h‖ + ∑ h ∈ sres (m + 1), (2 : ℝ)
            + (∑ h ∈ sres (m + 1), ∑ ε ∈ jvals (je2 u v), ‖F2 ε h‖
              + ∑ h ∈ sres (m + 1), ∑ ε ∈ LS, ‖F3 ε h‖) := by
          simp only [sum_add_distrib]
      _ ≤ ((m + 1 : ℕ) : ℝ) + 2 * ((m + 1 : ℕ) : ℝ)
            + (6 * (64 * (LL m : ℝ) ^ 2 * (m + 1)) + 10 * (q * (64 * (LL m : ℝ) ^ 2 * (m + 1)))) := by
          linarith
      _ = (3 + 64 * (LL m : ℝ) ^ 2 * (6 + 10 * q)) * ((m + 1 : ℕ) : ℝ) := by
          push_cast; ring
  exact ⟨Sf, R, hSfr, hRr, hdecQ, hRc, hl1, hQc, hsqc⟩

/-- a sum over a block of positions as a block sum from its first position -/
theorem blk_sum_eq_qsum {b : ℕ} {n : ℕ} (e : Fin n → ℕ) (len ε : ℕ) (X U α β : ℤ) :
    ∃ k₁ N : ℕ, N = (blk e 4 len ε).card ∧ ∀ h : ℤ,
      ∑ k ∈ blk e 4 len ε, ee ((h : ℝ) * (qLab b X U α β k : ℝ) / b) = qsum b X U α β k₁ N h := by
  obtain ⟨k₁, N, hI⟩ := blk_interval e 4 len ε
  refine ⟨k₁, N, by rw [hI, Nat.card_Ico]; omega, fun h => ?_⟩
  rw [hI, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
  rfl

end F12B
