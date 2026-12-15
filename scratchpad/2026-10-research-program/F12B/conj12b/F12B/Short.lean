import F12B.Decomp
import F12B.Binary

/-!
# F12B.Short: a short run, `min u v · T^37 ≤ m` (PROOF §5.1; CHECK-A GAP 4, SLIP 4; CHECK-B G3)
-/

namespace F12B

open Finset WeylTop

/-- the lengths: `b ≤ 5L`, `len(n³) ≤ b - 1`, `len(n³) ≤ 3L` -/
theorem sh_len {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hN : NiceDig b n) :
    b ≤ 5 * (u + v) ∧ Niceness.len b (n ^ 3) ≤ b - 1 ∧ Niceness.len b (n ^ 3) ≤ 3 * (u + v) := by
  have h := tworun_len hb hu hT
  have h1 := hN.1
  omega

/-- a junction value given by its index -/
theorem sh_mem {k : ℕ} (e : Fin k → ℕ) (t : Fin k) {x : ℕ} (h : e t = x) : x ∈ jvals e :=
  Finset.mem_image.mpr ⟨t, Finset.mem_univ _, h⟩

/-- `gcd(-x, m) = gcd(x, m)` -/
theorem sh_gcd_neg (x : ℤ) (m : ℕ) : Int.gcd (-x) (m : ℤ) = Int.gcd x (m : ℤ) := by
  show Nat.gcd (-x).natAbs (m : ℤ).natAbs = Nat.gcd x.natAbs (m : ℤ).natAbs
  rw [Int.natAbs_neg]

/-- a small gcd with `m` excludes divisibility by `m` -/
theorem sh_not_dvd {X : ℤ} {m G : ℕ} (hG : Int.gcd X (m : ℤ) ≤ G) (hGm : G < m) :
    ¬ (m : ℤ) ∣ X := by
  intro hd
  have h1 : (m : ℤ) ∣ (Int.gcd X (m : ℤ) : ℤ) := Int.dvd_coe_gcd hd dvd_rfl
  have h2 : m ∣ Int.gcd X (m : ℤ) := by exact_mod_cast h1
  have hpos : 0 < Int.gcd X (m : ℤ) := by
    apply Nat.pos_of_ne_zero
    intro h0
    rw [Int.gcd_eq_zero_iff] at h0
    omega
  have := Nat.le_of_dvd hpos h2
  omega

/-- `gcd(-2x, m) ≤ 2 gcd(x, m)` -/
theorem sh_gcd_two (x : ℤ) (m : ℕ) (hm : 0 < m) :
    Int.gcd (-(2 * x)) (m : ℤ) ≤ 2 * Int.gcd x (m : ℤ) := by
  show Nat.gcd (-(2 * x)).natAbs (m : ℤ).natAbs ≤ 2 * Nat.gcd x.natAbs (m : ℤ).natAbs
  rw [Int.natAbs_neg, Int.natAbs_mul, Int.natAbs_natCast]
  change Nat.gcd (2 * x.natAbs) m ≤ 2 * Nat.gcd x.natAbs m
  have hp := Nat.gcd_pos_of_pos_right x.natAbs hm
  apply Nat.le_of_dvd (by omega)
  rw [← Nat.gcd_mul_left]
  exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) (dvd_mul_of_dvd_right (Nat.gcd_dvd_right _ _) _)

/-- `gcd(x³, m)` divides `gcd(x², m)²` -/
theorem gcd_cube_le (x : ℤ) (m : ℕ) : Int.gcd (x ^ 3) m ≤ Int.gcd (x ^ 2) m ^ 2 := by
  show Nat.gcd (x ^ 3).natAbs (m : ℤ).natAbs ≤ Nat.gcd (x ^ 2).natAbs (m : ℤ).natAbs ^ 2
  rw [Int.natAbs_pow, Int.natAbs_pow, Int.natAbs_natCast]
  generalize x.natAbs = y
  have hd1 : Nat.gcd (y ^ 3) m ∣ y ^ 2 * Nat.gcd (y ^ 2) m := by
    rw [← Nat.gcd_mul_left]
    refine Nat.dvd_gcd ?_ ?_
    · exact dvd_trans (Nat.gcd_dvd_left _ _) ⟨y, by ring⟩
    · exact dvd_mul_of_dvd_right (Nat.gcd_dvd_right _ _) _
  have hd2 : Nat.gcd (y ^ 3) m ∣ Nat.gcd (y ^ 2) m ^ 2 := by
    have e : Nat.gcd (y ^ 2) m ^ 2 = Nat.gcd (y ^ 2 * Nat.gcd (y ^ 2) m) (m * Nat.gcd (y ^ 2) m) := by
      rw [Nat.gcd_mul_right, sq]
    rw [e]
    exact Nat.dvd_gcd hd1 (dvd_mul_of_dvd_left (Nat.gcd_dvd_right _ _) _)
  rcases Nat.eq_zero_or_pos (Nat.gcd (y ^ 2) m) with h0 | h0
  · have h := Nat.gcd_eq_zero_iff.mp h0
    have hy : y = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp h.1
    simp [hy, h.2]
  · exact Nat.le_of_dvd (by positivity) hd2

/-- a long square block bounds `gcd(x², m)` by `11`, hence `gcd(x³, m)` by `121` -/
theorem sh_end_gcd {b n u v a c : ℕ} (hb : 10 ^ 6 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x ℓ ε : ℕ) (hε : ε ∈ jvals (je2 u v))
    (hX : Int.gcd (X2 u v a c ε) ((b - 1 : ℕ) : ℤ) = Int.gcd ((x : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ))
    (hℓ : b ≤ 10 * ℓ) (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card + 4) :
    Int.gcd ((x : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧ Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121 := by
  have hA := anchor_gcd (by omega) hu ha hc hT hN ε hε
  rw [hX] at hA
  have h11 : Int.gcd ((x : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 := by
    by_contra hcon
    have h12 : 12 ≤ Int.gcd ((x : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) := by omega
    generalize Int.gcd ((x : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) = g at hA h12
    generalize (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card = N at hA h2
    have : (N - 2) * 12 ≤ (N - 2) * g := Nat.mul_le_mul_left _ h12
    omega
  refine ⟨h11, le_trans (gcd_cube_le _ _) ?_⟩
  calc _ ≤ 11 ^ 2 := Nat.pow_le_pow_left h11 2
    _ = 121 := by norm_num

/-- the longer end: its square block is long, so `gcd(x², m) ≤ 11`, and `gcd(x³, m) ≤ 121` -/
theorem long_end_gcd {b n u v a c : ℕ} (hb : 10 ^ 6 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) ∧
    (u ≤ v → Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) := by
  have hb2 : 2 ≤ b := by omega
  have hL := sh_len hb2 hu hT hN
  refine ⟨fun hvu => ?_, fun huv => ?_⟩
  · have e1 := end_hi hb2 hu hT
    refine sh_end_gcd hb hu ha hc hT hN a u ((u + v) + v) (sh_mem _ 1 (by simp [je2])) ?_
      (by omega) e1.1
    rw [X2_top le_rfl (by omega)]
  · have e1 := end_lo hb2 hu hT
    refine sh_end_gcd hb hu ha hc hT hN c v 0 (sh_mem _ 5 (by simp [je2])) ?_ (by omega) (by omega)
    rw [X2_bot (by omega), sh_gcd_neg]

/-- the forcing of `short_relation`, for a long end `x` of length `ℓ`: `block_relation` with
`G = 121`, `A = T` -/
theorem sh_rel {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x ℓ ε₂ ε₃ : ℕ)
    (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : Int.gcd (X2 u v a c ε₂) ((b - 1 : ℕ) : ℤ) ≤ 11)
    (hX3 : X3 u v a c ε₃ = (x : ℤ) ^ 3) (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hℓ : b ≤ 10 * ℓ)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ := by
  have hb36 := Big.large hB
  obtain ⟨hT36, hT3⟩ := Big.T_large hB
  have hT8 := Big.pow_le hB (k := 8) (by norm_num)
  set T := Tsc (b - 1) with hTdef
  set Λ := LL (b - 1) with hΛdef
  set N₂ := (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card with hN₂
  set N₃ := (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card with hN₃
  have hX2' : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ := sh_not_dvd hX2 (by omega)
  have hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ 121 := by rw [hX3]; exact hg
  have hbig : 4 * 121 ^ 2 * T ^ 7 ≤ b - 1 := by
    calc 4 * 121 ^ 2 * T ^ 7 ≤ T * T ^ 7 := Nat.mul_le_mul_right _ (le_trans (by norm_num) hT36)
      _ = T ^ 8 := by ring
      _ ≤ b - 1 := hT8
  obtain ⟨w, hw⟩ : ∃ w, w = ℓ - 6 := ⟨_, rfl⟩
  have hw1 : b ≤ 11 * w := by omega
  have hwN2 : w ≤ N₂ := by omega
  have hwN3 : w ≤ N₃ := by omega
  have hpos : 0 < N₂ * N₃ := Nat.mul_pos (by omega) (by omega)
  have hforce : 48 * Λ * b * (64 * Λ ^ 2 * b) ≤ T * (N₂ * N₃) := by
    calc 48 * Λ * b * (64 * Λ ^ 2 * b) = 3072 * Λ ^ 3 * (b * b) := by ring
      _ ≤ 3072 * Λ ^ 3 * ((11 * w) * (11 * w)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hw1 hw1)
      _ = 371712 * Λ ^ 3 * (w * w) := by ring
      _ ≤ 400000 * Λ ^ 3 * (w * w) :=
          Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by norm_num))
      _ ≤ T * (N₂ * N₃) := Nat.mul_le_mul hT3 (Nat.mul_le_mul hwN2 hwN3)
  obtain ⟨q, τ, hq1, hq2, hτ, hτ2, hd⟩ := block_relation (by omega) hu ha hc hT hN ε₂ ε₃ hε₂ hε₃
    hX2' 121 T hG (by omega) hbig hpos hforce
  rw [hX3] at hd
  have hP5 : 484 * T ^ 5 ≤ T ^ 6 := by
    calc 484 * T ^ 5 ≤ T * T ^ 5 := Nat.mul_le_mul_right _ (le_trans (by norm_num) hT36)
      _ = T ^ 6 := by ring
  have hP3 : 242 * T ^ 3 ≤ T ^ 6 := by
    calc 242 * T ^ 3 ≤ T * T ^ 3 := Nat.mul_le_mul_right _ (le_trans (by norm_num) hT36)
      _ = T ^ 4 := by ring
      _ ≤ T ^ 6 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hP5' : (484 : ℤ) * (T : ℤ) ^ 5 ≤ (T : ℤ) ^ 6 := by exact_mod_cast hP5
  have hP3' : (242 : ℤ) * (T : ℤ) ^ 3 ≤ (T : ℤ) ^ 6 := by exact_mod_cast hP3
  push_cast at hq2 hτ2
  refine ⟨q, τ, hq1, by linarith, hτ, by linarith, hd⟩

/-- the relation on the cube of the long digit (PROOF §5.1, first paragraph) -/
theorem short_relation {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ) := by
  have hb36 := Big.large hB
  have hb2 : 2 ≤ b := by omega
  have hL := sh_len hb2 hu hT hN
  have hg := long_end_gcd (by omega) hu hv ha hc hT hN
  refine ⟨fun hvu => ?_, fun huv => ?_⟩
  · have e1 := end_hi hb2 hu hT
    refine sh_rel hB hu ha hc hT hN a u ((u + v) + v) (2 * (u + v) + v)
      (sh_mem _ 1 (by simp [je2])) (sh_mem _ 1 (by simp [je3])) ?_ (X3_top le_rfl (by omega))
      (hg.1 hvu).2 (by omega) e1.1 e1.2
    rw [X2_top le_rfl (by omega)]
    exact (hg.1 hvu).1
  · have e1 := end_lo hb2 hu hT
    refine sh_rel hB hu ha hc hT hN c v 0 0
      (sh_mem _ 5 (by simp [je2])) (sh_mem _ 9 (by simp [je3])) ?_ (X3_bot (by omega))
      (hg.2 huv).2 (by omega) (by omega) (by omega)
    rw [X2_bot (by omega), sh_gcd_neg]
    exact (hg.2 huv).1

/-- the binary obstruction for a short run of length `w` and a long end `x` of length `ℓ`
(PROOF §5.1): three quadratic blocks `e₁, e₂, e₃` with `X = x³, -2x³, x³`, no linear cube
block, `H = T` -/
theorem sh_bin {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x w ℓ e₁ e₂ e₃ ε₂ : ℕ)
    (hw : w * Tsc (b - 1) ^ 37 ≤ b - 1) (hℓ : b ≤ 10 * ℓ)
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
    (hrel : ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ) : False := by
  have hb36 := Big.large hB
  have hb2 : 2 ≤ b := by omega
  have hb1 : b - 1 + 1 = b := by omega
  have hbR : ((b - 1 : ℕ) : ℝ) + 1 = (b : ℝ) := by exact_mod_cast hb1
  obtain ⟨hT36, hT3⟩ := Big.T_large hB
  have hL := sh_len hb2 hu hT hN
  have hΛ := hB.1
  have hT37 := Big.pow_le hB (k := 37) (by norm_num)
  have hT36' := Big.pow_le hB (k := 36) (by norm_num)
  have hT401 := Big.pow_le hB (k := 401) (by norm_num)
  set T := Tsc (b - 1) with hTdef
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
  have hk := fun ε => blk_sum_eq_qsum (b := b) (je3 u v) (Niceness.len b (n ^ 3)) ε (X3 u v a c ε) (U3 u v a c ε)
    (A3 u v a c ε) (B3 u v a c ε)
  choose k₁ N hNc hsum using hk
  -- the three quadratic blocks and the rest of the cube
  have hsumQS : ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      = (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₁).card + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₂).card
        + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card := by
    rw [hQSdef, Finset.sum_insert (by simp [h12, h13]), Finset.sum_insert (by simp [h23]),
      Finset.sum_singleton]
    ring
  have hall : ∑ ε ∈ jvals (je3 u v), (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ≤ (Niceness.len b (n ^ 3)) := by
    rw [← Finset.card_biUnion (fun ε hε ε' hε' hne => blk_disjoint _ _ _ hε hε' hne)]
    calc _ ≤ (range (Niceness.len b (n ^ 3))).card :=
          Finset.card_le_card (Finset.biUnion_subset.mpr (fun ε _ => Finset.filter_subset _ _))
      _ = (Niceness.len b (n ^ 3)) := Finset.card_range _
  have hsd : ∑ ε ∈ jvals (je3 u v) \ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      + ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card
      = ∑ ε ∈ jvals (je3 u v), (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card := Finset.sum_sdiff hQS
  rw [Finset.union_empty] at hRc
  have hRcard : R.card ≤ 6 * w + 74 := by omega
  -- the mean of `Sf`
  have hS1 := Finset.single_le_sum (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card)
    (fun _ _ => Nat.zero_le _) (show e₃ ∈ QS by simp [hQSdef])
  have hS2 := hSf2 ε₂ hε₂
  -- the powers of `T`
  have h24 : 24 ≤ T ^ 2 := le_trans (by omega) (Nat.le_self_pow (by norm_num) T)
  have hwa : 24 * (w * T ^ 35) ≤ w * T ^ 37 := by
    calc 24 * (w * T ^ 35) ≤ T ^ 2 * (w * T ^ 35) := Nat.mul_le_mul_right _ h24
      _ = w * T ^ 37 := by ring
  have hwb : 296 * T ^ 35 ≤ b - 1 := by
    calc 296 * T ^ 35 ≤ T * T ^ 35 := Nat.mul_le_mul_right _ (le_trans (by norm_num) hT36)
      _ = T ^ 36 := by ring
      _ ≤ b - 1 := hT36'
  have hΛ3 : Λ ≤ Λ ^ 3 := Nat.le_self_pow (by norm_num) Λ
  have hΛ2 : Λ ^ 2 ≤ Λ ^ 3 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hH : 1536 * Λ ≤ T := by omega
  have hWc : 3 + 1024 * Λ ^ 2 ≤ T := by omega
  have hWc' : (3 : ℝ) + 1024 * (Λ : ℝ) ^ 2 ≤ (T : ℝ) := by exact_mod_cast hWc
  have hT67 : T ^ 6 ≤ T ^ 7 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hT67' : ((T : ℤ)) ^ 6 ≤ (T : ℤ) ^ 7 := by exact_mod_cast hT67
  have D : BinData (b - 1) T Sf R QS (fun ε => X3 u v a c ε) (fun ε => U3 u v a c ε)
      (fun ε => A3 u v a c ε) (fun ε => B3 u v a c ε) k₁ N :=
    { hm := by omega
      hH := hH
      hHm := hT401
      hSf := by rw [hb1]; exact hSf
      hR := by rw [hb1]; exact hR
      hmean := by
        rw [hb1]
        constructor <;> omega
      hW := by
        rw [hb1, hbR]
        calc _ ≤ (3 + 64 * (Λ : ℝ) ^ 2 * (6 + 10 * ((1 : ℕ) : ℝ))) * b := hW
          _ ≤ (T : ℝ) * b := by
              apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
              push_cast
              linarith
      hRc := by
        rw [hb1]
        calc 2 * R.card * T ^ 35 ≤ 2 * (6 * w + 74) * T ^ 35 :=
              Nat.mul_le_mul_right _ (by omega)
          _ = 12 * (w * T ^ 35) + 148 * T ^ 35 := by ring
          _ ≤ b := by omega
      hQ := by rw [hQSdef]; exact le_trans Finset.card_le_three (by norm_num)
      hN := by
        intro i _
        rw [hNc i]
        calc (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) i).card ≤ (range (Niceness.len b (n ^ 3))).card :=
              Finset.card_le_card (Finset.filter_subset _ _)
          _ = (Niceness.len b (n ^ 3)) := Finset.card_range _
          _ ≤ b - 1 := hL.2.1
      hG := fun i hi => le_trans (hgcd i hi) (by omega)
      hrel := by
        intro i hi
        obtain ⟨q, τ, hq1, hq2, hτ, hτ2, hd⟩ := hrel
        push_cast at hq2 hτ2
        have hτa : |τ| ≤ (T : ℤ) ^ 7 := by linarith [abs_nonneg τ]
        have hq7 : q ≤ (T : ℤ) ^ 7 := by linarith
        simp only [hQSdef, Finset.mem_insert, Finset.mem_singleton] at hi
        rcases hi with h | h | h
        · refine ⟨q, τ, hq1, hq7, hτ, hτa, ?_⟩
          show _ ∣ q * X3 u v a c i - τ
          rw [h, hX₁]; exact hd
        · refine ⟨q, -(2 * τ), hq1, hq7, by omega, ?_, ?_⟩
          · rw [abs_neg, abs_mul]; norm_num; linarith
          · show _ ∣ q * X3 u v a c i - -(2 * τ)
            rw [h, hX₂]
            have e : q * -(2 * (x : ℤ) ^ 3) - -(2 * τ) = (-2) * (q * (x : ℤ) ^ 3 - τ) := by ring
            rw [e]
            exact Dvd.dvd.mul_left hd _
        · refine ⟨q, τ, hq1, hq7, hτ, hτa, ?_⟩
          show _ ∣ q * X3 u v a c i - τ
          rw [h, hX₃]; exact hd
      hdec := by
        intro h
        rw [hb1, hdec h, Finset.sum_congr rfl (fun ε _ => hsum ε h)] }
  exact binary_obstruction D

/-- **the short case** -/
theorem short_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * Tsc (b - 1) ^ 37 ≤ b - 1) : False := by
  have hb36 := Big.large hB
  have hb2 : 2 ≤ b := by omega
  have hL := sh_len hb2 hu hT hN
  obtain ⟨hT36, -⟩ := Big.T_large hB
  have hT37 : 15 ≤ Tsc (b - 1) ^ 37 :=
    le_trans (by omega : 15 ≤ Tsc (b - 1)) (Nat.le_self_pow (by norm_num) _)
  rcases le_total v u with hvu | huv
  · rw [min_eq_right hvu] at hw
    have h15 : v * 15 ≤ v * Tsc (b - 1) ^ 37 := Nat.mul_le_mul_left v hT37
    have h2v : 2 * v < u := by omega
    have hcov := short_blocks_hi hb2 hu hT h2v
    have e1 := end_hi hb2 hu hT
    exact sh_bin hB hu ha hc hT hN a v u (3 * v) ((u + v) + 2 * v) (2 * (u + v) + v) ((u + v) + v)
      hw (by omega) (sh_mem _ 3 (by simp [je3])) (sh_mem _ 2 (by simp [je3]))
      (sh_mem _ 1 (by simp [je3])) (by omega) (by omega) (by omega) (sh_mem _ 1 (by simp [je2]))
      (X3_gap_hi1 le_rfl (by omega)) (X3_gap_hi2 le_rfl (by omega)) (X3_top le_rfl (by omega))
      hcov e1.2 e1.1 ((long_end_gcd (by omega) hu hv ha hc hT hN).1 hvu).2
      ((short_relation hB hu hv ha hc hT hN).1 hvu)
  · rw [min_eq_left huv] at hw
    have h15 : u * 15 ≤ u * Tsc (b - 1) ^ 37 := Nat.mul_le_mul_left u hT37
    have h2u : 2 * u < v := by omega
    have hcov := short_blocks_lo hb2 hu hT h2u
    have e1 := end_lo hb2 hu hT
    exact sh_bin hB hu ha hc hT hN c u v (2 * (u + v)) (v + u) 0 0
      hw (by omega) (sh_mem _ 4 (by simp [je3])) (sh_mem _ 7 (by simp [je3] <;> omega))
      (sh_mem _ 9 (by simp [je3])) (by omega) (by omega) (by omega) (sh_mem _ 5 (by simp [je2]))
      (X3_gap_lo2 le_rfl (by omega)) (X3_gap_lo1 le_rfl (by omega)) (X3_bot (by omega))
      (by omega) (by omega) (by omega) ((long_end_gcd (by omega) hu hv ha hc hT hN).2 huv).2
      ((short_relation hB hu hv ha hc hT hN).2 huv)

end F12B
