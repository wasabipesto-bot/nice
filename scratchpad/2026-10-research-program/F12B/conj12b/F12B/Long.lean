import F12B.Decomp
import F12B.Binary

/-!
# F12B.Long: both runs long, `m < min u v · T^37` (PROOF §5.2; CHECK-A ledger; CHECK-B G4, S3)
-/

namespace F12B

open Finset WeylTop

/-- the mixed coefficient: `gcd(c²(3a - 2c), m)` divides `V²(27U - 8V)` (PROOF §5.2, "the
difference of cubes") -/
theorem mixed_gcd {m : ℕ} {a c q U V : ℤ} (ha : (m : ℤ) ∣ q * a ^ 3 - U)
    (hc : (m : ℤ) ∣ q * c ^ 3 - V) :
    (Int.gcd (c ^ 2 * (3 * a - 2 * c)) m : ℤ) ∣ V ^ 2 * (27 * U - 8 * V) := by
  have hU : U ≡ q * a ^ 3 [ZMOD m] := Int.modEq_iff_dvd.mpr ha
  have hV : V ≡ q * c ^ 3 [ZMOD m] := Int.modEq_iff_dvd.mpr hc
  have key : V ^ 2 * (27 * U - 8 * V)
      ≡ (q * c ^ 3) ^ 2 * (27 * (q * a ^ 3) - 8 * (q * c ^ 3)) [ZMOD m] :=
    (hV.pow 2).mul ((hU.mul_left 27).sub (hV.mul_left 8))
  have h1 := key.symm.dvd
  have hg1 := Int.gcd_dvd_right (c ^ 2 * (3 * a - 2 * c)) m
  have hg2 := Int.gcd_dvd_left (c ^ 2 * (3 * a - 2 * c)) m
  have h := dvd_add (hg1.trans h1) (hg2.mul_right (q ^ 3 * c ^ 4 * (9 * a ^ 2 + 6 * a * c + 4 * c ^ 2)))
  convert h using 1
  ring

/-- the two mixed remainders do not both vanish (CHECK-B S3) -/
theorem mixed_ne {U V : ℤ} (hU : U ≠ 0) :
    V ^ 2 * (27 * U - 8 * V) ≠ 0 ∨ U ^ 2 * (27 * V - 8 * U) ≠ 0 := by
  rcases em (V ^ 2 * (27 * U - 8 * V) = 0) with h1 | h1
  · right
    intro h2
    have e2 : 27 * V - 8 * U = 0 := (mul_eq_zero.mp h2).resolve_left (pow_ne_zero 2 hU)
    rcases mul_eq_zero.mp h1 with h | h
    · have hV : V = 0 := (pow_eq_zero_iff two_ne_zero).mp h
      apply hU
      linarith
    · apply hU
      linarith
  · exact Or.inl h1

/-- from the four monomials to every cube coefficient (PROOF §5.2, "Since the sum of absolute
coefficients … is at most 64") -/
theorem form_relation {m : ℕ} {u v a c : ℕ} {D r₀ r₁ r₂ r₃ : ℤ} {Rb : ℕ}
    (h₀ : (m : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀) (h₁ : (m : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁)
    (h₂ : (m : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂) (h₃ : (m : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃)
    (b₀ : |r₀| ≤ Rb) (b₁ : |r₁| ≤ Rb) (b₂ : |r₂| ≤ Rb) (b₃ : |r₃| ≤ Rb) (k : ℕ) :
    ∃ E : ℤ, |E| ≤ 64 * Rb ∧ (m : ℤ) ∣ D * X3 u v a c k - E := by
  obtain ⟨x₀, x₁, x₂, x₃, hX, hs⟩ := X3_form u v a c k
  refine ⟨x₀ * r₀ + x₁ * r₁ + x₂ * r₂ + x₃ * r₃, ?_, ?_⟩
  · have hR : (0 : ℤ) ≤ Rb := Int.natCast_nonneg _
    have t : ∀ x r : ℤ, |r| ≤ Rb → |x * r| ≤ |x| * Rb := fun x r hr => by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left hr (abs_nonneg x)
    calc |x₀ * r₀ + x₁ * r₁ + x₂ * r₂ + x₃ * r₃|
        ≤ |x₀ * r₀| + |x₁ * r₁| + |x₂ * r₂| + |x₃ * r₃| :=
          (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans
            (add_le_add (abs_add_le _ _) le_rfl)) le_rfl)
      _ ≤ |x₀| * Rb + |x₁| * Rb + |x₂| * Rb + |x₃| * Rb :=
          add_le_add (add_le_add (add_le_add (t _ _ b₀) (t _ _ b₁)) (t _ _ b₂)) (t _ _ b₃)
      _ = (|x₀| + |x₁| + |x₂| + |x₃|) * Rb := by ring
      _ ≤ 64 * Rb := mul_le_mul_of_nonneg_right hs hR
  · rw [hX]
    have h := dvd_add (dvd_add (dvd_add (h₀.mul_left x₀) (h₁.mul_left x₁)) (h₂.mul_left x₂))
      (h₃.mul_left x₃)
    convert h using 1
    ring

/-! ### Auxiliary lemmas of `long_gcd` (leg LONG) -/

/-- `c · T^k ≤ T^(k+1)` for `c ≤ T` -/
theorem lg_absorb {T c : ℕ} (hc : c ≤ T) (k : ℕ) : c * T ^ k ≤ T ^ (k + 1) := by
  rw [pow_succ']; exact Nat.mul_le_mul_right _ hc

/-- the same in `ℤ` -/
theorem lg_zabsorb {t c : ℤ} (hc : c ≤ t) (ht : 0 ≤ t) (k : ℕ) : c * t ^ k ≤ t ^ (k + 1) := by
  rw [pow_succ']; exact mul_le_mul_of_nonneg_right hc (pow_nonneg ht k)

/-- both runs long: the shorter run exceeds `T` -/
theorem lg_w_large {b u v : ℕ} (hB : Big b) (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    Tsc (b - 1) < min u v ∧ 10 ^ 36 ≤ Tsc (b - 1) := by
  have hTl := hB.T_large
  refine ⟨?_, hTl.1⟩
  by_contra hcon
  have h1 : min u v * Tsc (b - 1) ^ 37 ≤ Tsc (b - 1) * Tsc (b - 1) ^ 37 :=
    Nat.mul_le_mul_right _ (not_lt.mp hcon)
  have e : Tsc (b - 1) * Tsc (b - 1) ^ 37 = Tsc (b - 1) ^ 38 := by ring
  rw [e] at h1
  have h2 : Tsc (b - 1) ^ 38 ≤ b - 1 := hB.pow_le (by norm_num)
  exact absurd (lt_of_lt_of_le hw (h1.trans h2)) (lt_irrefl _)

/-- the numerical core of `long_gcd` -/
theorem lg_gcd_num {w N g m P : ℕ} (hN : w ≤ N + 4) (hw : m < w * P) (h12 : 12 ≤ w)
    (hg : (N - 2) * g ≤ m) : g ≤ 2 * P := by
  by_contra hcon
  have hg' : 2 * P + 1 ≤ g := by omega
  obtain ⟨x, rfl⟩ : ∃ x, w = x + 12 := ⟨w - 12, by omega⟩
  have h1 : x + 6 ≤ N - 2 := by omega
  have h2 : (x + 6) * (2 * P + 1) ≤ m := le_trans (Nat.mul_le_mul h1 hg') hg
  nlinarith

/-- a residue whose gcd with `m` is below `m` is not divisible by `m` -/
theorem lg_not_dvd {x : ℤ} {m B : ℕ} (hm : 0 < m) (hB : B < m) (hg : Int.gcd x m ≤ B) :
    ¬ (m : ℤ) ∣ x := by
  intro hd
  have h2 : m ∣ Int.gcd x m := Int.dvd_gcd hd dvd_rfl
  have h3 : 0 < Int.gcd x m := Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hm.ne')
  have := Nat.le_of_dvd h3 h2
  omega

/-- `gcd(x³, m) ≤ gcd(x², m)²` (the statement `gcd_cube_le` of `Short`, which `Long` does not
import) -/
theorem lg_gcd_cube (x : ℤ) {m : ℕ} (hm : 0 < m) : Int.gcd (x ^ 3) m ≤ Int.gcd (x ^ 2) m ^ 2 := by
  rw [Int.gcd_eq_natAbs, Int.gcd_eq_natAbs, Int.natAbs_pow, Int.natAbs_pow, Int.natAbs_natCast]
  have h1 : Nat.gcd (x.natAbs ^ 3) m ∣ Nat.gcd (x.natAbs ^ 2) m * Nat.gcd x.natAbs m := by
    rw [show x.natAbs ^ 3 = x.natAbs ^ 2 * x.natAbs by ring, Nat.gcd_comm, Nat.gcd_comm (x.natAbs ^ 2),
      Nat.gcd_comm x.natAbs]
    exact Nat.gcd_mul_right_dvd_mul_gcd m _ _
  have h2 : Nat.gcd x.natAbs m ≤ Nat.gcd (x.natAbs ^ 2) m :=
    Nat.le_of_dvd (Nat.gcd_pos_of_pos_right _ hm)
      (Nat.gcd_dvd_gcd_of_dvd_left _ (dvd_pow_self _ two_ne_zero))
  have h3 := Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_right _ hm)
    (Nat.gcd_pos_of_pos_right _ hm)) h1
  calc Nat.gcd (x.natAbs ^ 3) m ≤ Nat.gcd (x.natAbs ^ 2) m * Nat.gcd x.natAbs m := h3
    _ ≤ Nat.gcd (x.natAbs ^ 2) m * Nat.gcd (x.natAbs ^ 2) m := Nat.mul_le_mul_left _ h2
    _ = Nat.gcd (x.natAbs ^ 2) m ^ 2 := (sq _).symm

/-- both runs long: `gcd(a³, m), gcd(c³, m) ≤ 4 T^74` and neither `a²` nor `c²` vanishes mod `m` -/
theorem long_gcd {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2 := by
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  obtain ⟨hwT, hT36⟩ := lg_w_large hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 10 ^ 36 := by norm_num
    omega
  have hP : Tsc (b - 1) ^ 38 ≤ b - 1 := hB.pow_le (by norm_num)
  have hlt : 2 * Tsc (b - 1) ^ 37 < b - 1 := by
    have : 2 * Tsc (b - 1) ^ 37 < Tsc (b - 1) * Tsc (b - 1) ^ 37 :=
      Nat.mul_lt_mul_of_pos_right (by omega) (pow_pos (by omega) _)
    have e : Tsc (b - 1) * Tsc (b - 1) ^ 37 = Tsc (b - 1) ^ 38 := by ring
    omega
  -- the high run: square block at `L + v`
  have hmA : (u + v) + v ∈ jvals (je2 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hgA := anchor_gcd hb8 hu ha hc hT hN _ hmA
  rw [X2_top le_rfl (by omega)] at hgA
  have hA2 : Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 2 * Tsc (b - 1) ^ 37 := by
    have := (end_hi (by omega) hu hT).1
    exact lg_gcd_num (by have := min_le_left u v; omega) hw h12 hgA
  -- the low run: square block at `0`
  have hmC : 0 ∈ jvals (je2 u v) := Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩
  have hgC := anchor_gcd hb8 hu ha hc hT hN _ hmC
  rw [X2_bot (by omega), Int.neg_gcd] at hgC
  have hC2 : Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 2 * Tsc (b - 1) ^ 37 := by
    have := (end_lo (by omega) hu hT).1
    exact lg_gcd_num (by have := min_le_right u v; omega) hw h12 hgC
  have sq : ∀ g : ℕ, g ≤ 2 * Tsc (b - 1) ^ 37 → g ^ 2 ≤ 4 * Tsc (b - 1) ^ 74 := fun g hg => by
    calc g ^ 2 ≤ (2 * Tsc (b - 1) ^ 37) ^ 2 := Nat.pow_le_pow_left hg 2
      _ = 4 * Tsc (b - 1) ^ 74 := by ring
  refine ⟨(lg_gcd_cube _ (by omega)).trans (sq _ hA2), (lg_gcd_cube _ (by omega)).trans (sq _ hC2),
    lg_not_dvd (by omega) hlt hA2, lg_not_dvd (by omega) hlt hC2⟩

/-! ### Auxiliary lemmas of `long_ends` (leg LONG) -/

/-- the anchor: the square block of the longer end, with `m ∤ X` and length at least `b/20` -/
theorem lg_anchor {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ ε₂ ∈ jvals (je2 u v), ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ ∧
      b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card := by
  obtain ⟨-, -, hna, hnc⟩ := long_gcd hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hlen := tworun_len (by omega) hu hT
  have hb5 : b ≤ 5 * (u + v) := by have := hN.1; omega
  obtain ⟨hwT, hT36⟩ := lg_w_large hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 10 ^ 36 := by norm_num
    omega
  rcases le_total v u with hvu | huv
  · refine ⟨(u + v) + v, Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩, ?_, ?_⟩
    · rw [X2_top le_rfl (by omega)]; exact hna
    · have := (end_hi (by omega) hu hT).1
      have := min_le_left u v
      omega
  · refine ⟨0, Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩, ?_, ?_⟩
    · rw [X2_bot (by omega), dvd_neg]; exact hnc
    · have := (end_lo (by omega) hu hT).1
      have := min_le_right u v
      omega

/-- one forcing of the long case: the anchor against a cube block of length `≥ w - 6`, with
`A = T^38` -/
theorem lg_force {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37)
    (ε₂ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (h20 : b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card)
    (ε₃ : ℕ) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (h3 : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6)
    (G : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G)
    (hbig : 4 * G ^ 2 * (Tsc (b - 1) ^ 38) ^ 7 ≤ b - 1) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * (G : ℤ) * ((Tsc (b - 1) : ℤ) ^ 38) ^ 5 ∧ τ ≠ 0 ∧
      |τ| ≤ (G : ℤ) * ((Tsc (b - 1) : ℤ) ^ 38) ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hTl := hB.T_large
  have hT1 : 1 ≤ Tsc (b - 1) := le_trans (by norm_num) hTl.1
  have hA : 1 ≤ Tsc (b - 1) ^ 38 := Nat.one_le_pow _ _ hT1
  have h12 : 12 * Tsc (b - 1) ^ 37 ≤ b - 1 :=
    le_trans (lg_absorb (le_trans (by norm_num) hTl.1) 37) (hB.pow_le (by norm_num))
  have hN3 : b ≤ 2 * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * Tsc (b - 1) ^ 37 := by
    have := Nat.mul_le_mul_right (Tsc (b - 1) ^ 37) h3
    have e : ((blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6) * Tsc (b - 1) ^ 37
        = (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * Tsc (b - 1) ^ 37
          + 6 * Tsc (b - 1) ^ 37 := by ring
    have e2 : 2 * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * Tsc (b - 1) ^ 37
        = 2 * ((blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * Tsc (b - 1) ^ 37) := by ring
    omega
  have hforce : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b)
      ≤ Tsc (b - 1) ^ 38 * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card) := by
    have hL : 122880 * LL (b - 1) ^ 3 ≤ Tsc (b - 1) :=
      le_trans (Nat.mul_le_mul_right _ (by norm_num)) hTl.2
    have e1 : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b) * 40
        = (122880 * LL (b - 1) ^ 3) * (b * b) := by ring
    have e2 : Tsc (b - 1) ^ 38 * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card) * 40
        = Tsc (b - 1) * ((20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card)
          * (2 * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card * Tsc (b - 1) ^ 37)) := by
      ring
    have h40 := Nat.mul_le_mul hL (Nat.mul_le_mul h20 hN3)
    rw [← e1, ← e2] at h40
    exact Nat.le_of_mul_le_mul_right h40 (by norm_num)
  have hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card := by
    apply Nat.mul_pos
    · omega
    · rcases Nat.eq_zero_or_pos (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card with h | h
      · rw [h] at hN3; omega
      · exact h
  obtain ⟨q, τ, h1, h2, h3, h4, h5⟩ :=
    block_relation hb8 hu ha hc hT hN ε₂ ε₃ hε₂ hε₃ hX2 G (Tsc (b - 1) ^ 38) hG hA hbig hpos hforce
  exact ⟨q, τ, h1, by exact_mod_cast h2, h3, by exact_mod_cast h4, h5⟩

/-- both runs long: the two end relations with a common multiplier (PROOF §5.2, first display) -/
theorem long_ends {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 530 ∧ U ≠ 0 ∧ |U| ≤ Tsc (b - 1) ^ 454 ∧
      V ≠ 0 ∧ |V| ≤ Tsc (b - 1) ^ 454 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V := by
  obtain ⟨hga, hgc, -, -⟩ := long_gcd hB hu hv ha hc hT hN hw
  obtain ⟨ε₂, hε₂, hX2, h20⟩ := lg_anchor hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hTl := hB.T_large
  have hbig : 4 * (4 * Tsc (b - 1) ^ 74) ^ 2 * (Tsc (b - 1) ^ 38) ^ 7 ≤ b - 1 := by
    have e : 4 * (4 * Tsc (b - 1) ^ 74) ^ 2 * (Tsc (b - 1) ^ 38) ^ 7 = 64 * Tsc (b - 1) ^ 414 := by
      ring
    rw [e]
    exact le_trans (lg_absorb (le_trans (by norm_num) hTl.1) 414) (hB.pow_le (by norm_num))
  -- the cube end of the high run
  have hmA : 2 * (u + v) + v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hXA : X3 u v a c (2 * (u + v) + v) = (a : ℤ) ^ 3 := X3_top le_rfl (by omega)
  have hlA : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 := by
    have := (end_hi (by omega) hu hT).2
    have := min_le_left u v
    omega
  obtain ⟨q₁, τ₁, hq₁, hq₁', hτ₁, hτ₁', hd₁⟩ := lg_force hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmA
    hlA (4 * Tsc (b - 1) ^ 74) (by rw [hXA]; exact hga) hbig
  rw [hXA] at hd₁
  -- the cube end of the low run
  have hmC : 0 ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨9, Finset.mem_univ _, rfl⟩
  have hXC : X3 u v a c 0 = (c : ℤ) ^ 3 := X3_bot (by omega)
  have hlC : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 6 := by
    have := (end_lo (by omega) hu hT).2
    have := min_le_right u v
    omega
  obtain ⟨q₂, τ₂, hq₂, hq₂', hτ₂, hτ₂', hd₂⟩ := lg_force hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmC
    hlC (4 * Tsc (b - 1) ^ 74) (by rw [hXC]; exact hgc) hbig
  rw [hXC] at hd₂
  -- the ledger
  set t : ℤ := ((Tsc (b - 1) : ℕ) : ℤ) with ht_def
  have ht : (10 : ℤ) ^ 36 ≤ t := by rw [ht_def]; exact_mod_cast hTl.1
  have ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have ht1 : (1 : ℤ) ≤ t := le_trans (by norm_num) ht
  push_cast at hq₁' hτ₁' hq₂' hτ₂'
  have bq₁ : q₁ ≤ 16 * t ^ 264 := hq₁'.trans_eq (by ring)
  have bq₂ : q₂ ≤ 16 * t ^ 264 := hq₂'.trans_eq (by ring)
  have bτ₁ : |τ₁| ≤ 4 * t ^ 188 := hτ₁'.trans_eq (by ring)
  have bτ₂ : |τ₂| ≤ 4 * t ^ 188 := hτ₂'.trans_eq (by ring)
  have hpow : ∀ k l : ℕ, k ≤ l → t ^ k ≤ t ^ l := fun k l hkl => pow_le_pow_right₀ ht1 hkl
  have hc' : ∀ c : ℤ, 0 ≤ c → c ≤ 10 ^ 36 → ∀ k l : ℕ, k + 1 ≤ l → c * t ^ k ≤ t ^ l :=
    fun c hc0 hc k l hkl => (lg_zabsorb (hc.trans ht) ht0 k).trans (hpow _ _ hkl)
  refine ⟨q₁ * q₂, q₂ * τ₁, q₁ * τ₂, by nlinarith, ?_, mul_ne_zero (by omega) hτ₁, ?_,
    mul_ne_zero (by omega) hτ₂, ?_, ?_, ?_⟩
  · calc q₁ * q₂ ≤ (16 * t ^ 264) * (16 * t ^ 264) :=
          mul_le_mul bq₁ bq₂ (by omega) (by positivity)
      _ = 256 * t ^ 528 := by ring
      _ ≤ t ^ 530 := hc' 256 (by norm_num) (by norm_num) 528 530 (by norm_num)
  · calc |q₂ * τ₁| = q₂ * |τ₁| := by rw [abs_mul, abs_of_pos (by omega)]
      _ ≤ (16 * t ^ 264) * (4 * t ^ 188) := mul_le_mul bq₂ bτ₁ (abs_nonneg _) (by positivity)
      _ = 64 * t ^ 452 := by ring
      _ ≤ t ^ 454 := hc' 64 (by norm_num) (by norm_num) 452 454 (by norm_num)
  · calc |q₁ * τ₂| = q₁ * |τ₂| := by rw [abs_mul, abs_of_pos (by omega)]
      _ ≤ (16 * t ^ 264) * (4 * t ^ 188) := mul_le_mul bq₁ bτ₂ (abs_nonneg _) (by positivity)
      _ = 64 * t ^ 452 := by ring
      _ ≤ t ^ 454 := hc' 64 (by norm_num) (by norm_num) 452 454 (by norm_num)
  · have h := hd₁.mul_left q₂
    convert h using 1
    ring
  · have h := hd₂.mul_left q₁
    convert h using 1
    ring

/-! ### Auxiliary lemmas of `long_common` (leg LONG) -/

theorem lg_abs_mul {x y X Y : ℤ} (hx : |x| ≤ X) (hy : |y| ≤ Y) : |x * y| ≤ X * Y := by
  rw [abs_mul]; exact mul_le_mul hx hy (abs_nonneg _) ((abs_nonneg _).trans hx)

/-- the mixed remainder is small -/
theorem lg_mix {t U V : ℤ} (ht : 10 ^ 36 ≤ t) (hU : |U| ≤ t ^ 454) (hV : |V| ≤ t ^ 454) :
    |V ^ 2 * (27 * U - 8 * V)| ≤ t ^ 1363 := by
  have ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have h1 : |27 * U - 8 * V| ≤ 35 * t ^ 454 := by
    rw [abs_le] at hU hV ⊢
    constructor <;> linarith [hU.1, hU.2, hV.1, hV.2]
  have h2 : |V ^ 2| ≤ (t ^ 454) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hV 2
  calc |V ^ 2 * (27 * U - 8 * V)| ≤ (t ^ 454) ^ 2 * (35 * t ^ 454) := lg_abs_mul h2 h1
    _ = 35 * t ^ 1362 := by ring
    _ ≤ t ^ 1363 := lg_zabsorb (le_trans (by norm_num) ht) ht0 1362

/-- a gcd dividing a small nonzero integer is small -/
theorem lg_gcd_le {x Y t : ℤ} {m P : ℕ} (hd : (Int.gcd x m : ℤ) ∣ Y) (hY : Y ≠ 0)
    (hYb : |Y| ≤ t) (ht : t = (P : ℤ)) : Int.gcd x m ≤ P := by
  have h1 : Int.gcd x m ≤ Y.natAbs := Nat.le_of_dvd (Int.natAbs_pos.mpr hY) (Int.natCast_dvd.mp hd)
  have h2 : ((Y.natAbs : ℕ) : ℤ) ≤ (P : ℤ) := by rw [Int.natCast_natAbs, ← ht]; exact hYb
  have h3 : Y.natAbs ≤ P := by exact_mod_cast h2
  omega

/-- the ledger of `Lumen.Lift.allFour` (§6.5: B, C, D, Z and the four entries) -/
theorem lg_ledger {t q r K U V : ℤ} (ht : 10 ^ 36 ≤ t) (hq1 : 1 ≤ q) (hq : q ≤ t ^ 530)
    (hU : |U| ≤ t ^ 454) (hV : |V| ≤ t ^ 454) (hV0 : V ≠ 0) (hr1 : 1 ≤ r)
    (hr : r ≤ 4 * t ^ 1553) (hK : |K| ≤ t ^ 1477) :
    (3 * q * r) ^ 2 * V ≠ 0 ∧ |(3 * q * r) ^ 2 * V| ≤ t ^ 4624 ∧
    |3 * r * (3 * q * r) * V * U| ≤ t ^ 4550 ∧ |q * (q * K + 2 * r * V) ^ 2| ≤ t ^ 4550 ∧
    |3 * q * r * V * (q * K + 2 * r * V)| ≤ t ^ 4550 ∧
    |3 * r * (3 * q * r) * V * V| ≤ t ^ 4550 := by
  have ht0 : (0 : ℤ) ≤ t := le_trans (by norm_num) ht
  have ht1 : (1 : ℤ) ≤ t := le_trans (by norm_num) ht
  have hpow : ∀ k l : ℕ, k ≤ l → t ^ k ≤ t ^ l := fun k l hkl => pow_le_pow_right₀ ht1 hkl
  have hc' : ∀ c : ℤ, c ≤ 10 ^ 36 → ∀ k l : ℕ, k + 1 ≤ l → c * t ^ k ≤ t ^ l :=
    fun c hc k l hkl => (lg_zabsorb (hc.trans ht) ht0 k).trans (hpow _ _ hkl)
  have aq : |q| ≤ t ^ 530 := by rw [abs_of_pos (by omega)]; exact hq
  have ar : |r| ≤ 4 * t ^ 1553 := by rw [abs_of_pos (by omega)]; exact hr
  have a3 : |(3 : ℤ)| ≤ 3 := by norm_num
  have a2 : |(2 : ℤ)| ≤ 2 := by norm_num
  have aB : |3 * q * r| ≤ 3 * t ^ 530 * (4 * t ^ 1553) := lg_abs_mul (lg_abs_mul a3 aq) ar
  have aC : |q * K + 2 * r * V| ≤ 9 * t ^ 2007 := by
    have h1 : |q * K| ≤ t ^ 530 * t ^ 1477 := lg_abs_mul aq hK
    have h2 : |2 * r * V| ≤ 2 * (4 * t ^ 1553) * t ^ 454 := lg_abs_mul (lg_abs_mul a2 ar) hV
    calc |q * K + 2 * r * V| ≤ |q * K| + |2 * r * V| := abs_add_le _ _
      _ ≤ t ^ 530 * t ^ 1477 + 2 * (4 * t ^ 1553) * t ^ 454 := add_le_add h1 h2
      _ = 9 * t ^ 2007 := by ring
  have aB2 : |(3 * q * r) ^ 2| ≤ (3 * t ^ 530 * (4 * t ^ 1553)) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) aB 2
  have aC2 : |(q * K + 2 * r * V) ^ 2| ≤ (9 * t ^ 2007) ^ 2 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) aC 2
  refine ⟨mul_ne_zero (pow_ne_zero 2 (mul_ne_zero (mul_ne_zero (by norm_num) (by omega))
    (by omega))) hV0, ?_, ?_, ?_, ?_, ?_⟩
  · calc |(3 * q * r) ^ 2 * V| ≤ (3 * t ^ 530 * (4 * t ^ 1553)) ^ 2 * t ^ 454 :=
          lg_abs_mul aB2 hV
      _ = 144 * t ^ 4620 := by ring
      _ ≤ t ^ 4624 := hc' 144 (by norm_num) _ _ (by norm_num)
  · calc |3 * r * (3 * q * r) * V * U|
        ≤ 3 * (4 * t ^ 1553) * (3 * t ^ 530 * (4 * t ^ 1553)) * t ^ 454 * t ^ 454 :=
          lg_abs_mul (lg_abs_mul (lg_abs_mul (lg_abs_mul a3 ar) aB) hV) hU
      _ = 144 * t ^ 4544 := by ring
      _ ≤ t ^ 4550 := hc' 144 (by norm_num) _ _ (by norm_num)
  · calc |q * (q * K + 2 * r * V) ^ 2| ≤ t ^ 530 * (9 * t ^ 2007) ^ 2 := lg_abs_mul aq aC2
      _ = 81 * t ^ 4544 := by ring
      _ ≤ t ^ 4550 := hc' 81 (by norm_num) _ _ (by norm_num)
  · calc |3 * q * r * V * (q * K + 2 * r * V)|
        ≤ 3 * t ^ 530 * (4 * t ^ 1553) * t ^ 454 * (9 * t ^ 2007) :=
          lg_abs_mul (lg_abs_mul aB hV) aC
      _ = 108 * t ^ 4544 := by ring
      _ ≤ t ^ 4550 := hc' 108 (by norm_num) _ _ (by norm_num)
  · calc |3 * r * (3 * q * r) * V * V|
        ≤ 3 * (4 * t ^ 1553) * (3 * t ^ 530 * (4 * t ^ 1553)) * t ^ 454 * t ^ 454 :=
          lg_abs_mul (lg_abs_mul (lg_abs_mul (lg_abs_mul a3 ar) aB) hV) hV
      _ = 144 * t ^ 4544 := by ring
      _ ≤ t ^ 4550 := hc' 144 (by norm_num) _ _ (by norm_num)

/-- `D ≥ 1`: replace `D` and the remainders by their negatives if `D < 0` -/
theorem lg_sign {M D r₀ r₁ r₂ r₃ x₀ x₁ x₂ x₃ BD BR : ℤ} (hD : D ≠ 0) (hDb : |D| ≤ BD)
    (b₀ : |r₀| ≤ BR) (b₁ : |r₁| ≤ BR) (b₂ : |r₂| ≤ BR) (b₃ : |r₃| ≤ BR)
    (d₀ : M ∣ D * x₀ - r₀) (d₁ : M ∣ D * x₁ - r₁) (d₂ : M ∣ D * x₂ - r₂) (d₃ : M ∣ D * x₃ - r₃) :
    ∃ D' r₀' r₁' r₂' r₃' : ℤ, 1 ≤ D' ∧ D' ≤ BD ∧ |r₀'| ≤ BR ∧ |r₁'| ≤ BR ∧ |r₂'| ≤ BR ∧
      |r₃'| ≤ BR ∧ M ∣ D' * x₀ - r₀' ∧ M ∣ D' * x₁ - r₁' ∧ M ∣ D' * x₂ - r₂' ∧
      M ∣ D' * x₃ - r₃' := by
  have nd : ∀ x r : ℤ, M ∣ D * x - r → M ∣ -D * x - -r := fun x r h => by
    have := dvd_neg.mpr h
    convert this using 1
    ring
  rcases lt_or_gt_of_ne hD with h | h
  · refine ⟨-D, -r₀, -r₁, -r₂, -r₃, by omega, ?_, by rwa [abs_neg], by rwa [abs_neg],
      by rwa [abs_neg], by rwa [abs_neg], nd _ _ d₀, nd _ _ d₁, nd _ _ d₂, nd _ _ d₃⟩
    rw [abs_of_neg h] at hDb
    exact hDb
  · refine ⟨D, r₀, r₁, r₂, r₃, by omega, ?_, b₀, b₁, b₂, b₃, d₀, d₁, d₂, d₃⟩
    rw [abs_of_pos h] at hDb
    exact hDb

/-- both runs long: one multiplier for the four monomials (PROOF §5.2, `Lift.allFour` and the
ledger) -/
theorem long_common {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ Tsc (b - 1) ^ 4624 ∧
      |r₀| ≤ Tsc (b - 1) ^ 4550 ∧ |r₁| ≤ Tsc (b - 1) ^ 4550 ∧
      |r₂| ≤ Tsc (b - 1) ^ 4550 ∧ |r₃| ≤ Tsc (b - 1) ^ 4550 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃ := by
  obtain ⟨q, U, V, hq1, hq, hU0, hU, hV0, hV, hdA, hdC⟩ := long_ends hB hu hv ha hc hT hN hw
  obtain ⟨ε₂, hε₂, hX2, h20⟩ := lg_anchor hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hTl := hB.T_large
  have hbig : 4 * (Tsc (b - 1) ^ 1363) ^ 2 * (Tsc (b - 1) ^ 38) ^ 7 ≤ b - 1 := by
    have e : 4 * (Tsc (b - 1) ^ 1363) ^ 2 * (Tsc (b - 1) ^ 38) ^ 7 = 4 * Tsc (b - 1) ^ 2992 := by
      ring
    rw [e]
    exact le_trans (lg_absorb (le_trans (by norm_num) hTl.1) 2992) (hB.pow_le (by norm_num))
  have ht : (10 : ℤ) ^ 36 ≤ ((Tsc (b - 1) : ℕ) : ℤ) := by exact_mod_cast hTl.1
  have htP : ((Tsc (b - 1) : ℕ) : ℤ) ^ 1363 = ((Tsc (b - 1) ^ 1363 : ℕ) : ℤ) := by push_cast; rfl
  have hA' : q * (a : ℤ) ^ 3 ≡ U [ZMOD ((b - 1 : ℕ) : ℤ)] := (Int.modEq_iff_dvd.mpr hdA).symm
  have hC' : q * (c : ℤ) ^ 3 ≡ V [ZMOD ((b - 1 : ℕ) : ℤ)] := (Int.modEq_iff_dvd.mpr hdC).symm
  rcases mixed_ne (V := V) hU0 with hne | hne
  · -- the block `[v, v + w)`: `X₁ = c²(3a - 2c)`
    have hmv : v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨8, Finset.mem_univ _, rfl⟩
    have hXv : X3 u v a c v = (c : ℤ) ^ 2 * (3 * a - 2 * c) :=
      X3_mid_lo le_rfl (by have := min_le_left u v; have : 1 ≤ min u v := le_min hu hv; omega)
    have hlv : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 6 := by
      have := (mid_blocks (by omega) hu hv hT).1
      omega
    have hG : Int.gcd (X3 u v a c v) ((b - 1 : ℕ) : ℤ) ≤ Tsc (b - 1) ^ 1363 := by
      rw [hXv]; exact lg_gcd_le (mixed_gcd hdA hdC) hne (lg_mix ht hU hV) htP
    obtain ⟨r, K, hr1, hr, hK0, hK, hd⟩ :=
      lg_force hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmv hlv _ hG hbig
    rw [hXv] at hd
    push_cast at hr hK
    have hk : r * (3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3) ≡ K [ZMOD ((b - 1 : ℕ) : ℤ)] := by
      have := (Int.modEq_iff_dvd.mpr hd).symm
      convert this using 2
      ring
    have hall : _ ∧ _ ∧ _ ∧ _ := Lumen.Lift.allFour hA' hC' hk
    obtain ⟨e₀, e₁, e₂, e₃⟩ := hall
    obtain ⟨hD0, hDb, b₀, b₁, b₂, b₃⟩ :=
      lg_ledger ht hq1 hq hU hV hV0 hr1 (hr.trans_eq (by ring)) (hK.trans_eq (by ring))
    obtain ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
      lg_sign hD0 hDb b₀ b₁ b₂ b₃ e₀.symm.dvd e₁.symm.dvd e₂.symm.dvd e₃.symm.dvd
    exact ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
  · -- the block `[2L + v - w, 2L + v)`: `X₇ = a²(3c - 2a)`
    have hmv : 2 * (u + v) + v - min u v ∈ jvals (je3 u v) := by
      rcases le_total u v with h | h
      · exact Finset.mem_image.mpr ⟨2, Finset.mem_univ _, by
          show (u + v) + 2 * v = _
          rw [min_eq_left h]; omega⟩
      · exact Finset.mem_image.mpr ⟨4, Finset.mem_univ _, by
          show 2 * (u + v) = _
          rw [min_eq_right h]; omega⟩
    have hXv : X3 u v a c (2 * (u + v) + v - min u v) = (a : ℤ) ^ 2 * (3 * c - 2 * a) :=
      X3_mid_hi (by have := min_le_left u v; omega)
        (by have : 1 ≤ min u v := le_min hu hv; omega)
    have hlv : min u v
        ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 6 := by
      have := (mid_blocks (by omega) hu hv hT).2
      omega
    have hG : Int.gcd (X3 u v a c (2 * (u + v) + v - min u v)) ((b - 1 : ℕ) : ℤ)
        ≤ Tsc (b - 1) ^ 1363 := by
      rw [hXv]
      exact lg_gcd_le (mixed_gcd (a := (c : ℤ)) (c := (a : ℤ)) hdC hdA) hne (lg_mix ht hV hU) htP
    obtain ⟨r, K, hr1, hr, hK0, hK, hd⟩ :=
      lg_force hB hu ha hc hT hN hw ε₂ hε₂ hX2 h20 _ hmv hlv _ hG hbig
    rw [hXv] at hd
    push_cast at hr hK
    have hk : r * (3 * (c : ℤ) * (a : ℤ) ^ 2 - 2 * (a : ℤ) ^ 3) ≡ K [ZMOD ((b - 1 : ℕ) : ℤ)] := by
      have := (Int.modEq_iff_dvd.mpr hd).symm
      convert this using 2
      ring
    have hall : _ ∧ _ ∧ _ ∧ _ := Lumen.Lift.allFour hC' hA' hk
    obtain ⟨e₀, e₁, e₂, e₃⟩ := hall
    obtain ⟨hD0, hDb, b₀, b₁, b₂, b₃⟩ :=
      lg_ledger ht hq1 hq hV hU hU0 hr1 (hr.trans_eq (by ring)) (hK.trans_eq (by ring))
    have f₁ := e₂.symm.dvd
    have f₂ := e₁.symm.dvd
    rw [mul_comm (c : ℤ) ((a : ℤ) ^ 2)] at f₁
    rw [mul_comm ((c : ℤ) ^ 2) (a : ℤ)] at f₂
    obtain ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
      lg_sign hD0 hDb b₃ b₂ b₁ b₀ e₃.symm.dvd f₁ f₂ e₀.symm.dvd
    exact ⟨D, r₀, r₁, r₂, r₃, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-! ### Auxiliary lemma of `long_case` (leg LONG) -/

/-- the cube end of a long run is quadratic for the multiplier `D`: `m ∤ D·x`, because
`0 < gcd(x, m)·D ≤ 4 T^4698 < m` (`dvd_mul_gcd`) -/
theorem lg_inQS {b : ℕ} (hB : Big b) {D x : ℤ} (hD1 : 1 ≤ D)
    (hD : D ≤ ((Tsc (b - 1) : ℕ) : ℤ) ^ 4624)
    (hg : Int.gcd x ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74) :
    ¬ ((b - 1 : ℕ) : ℤ) ∣ D * x := by
  intro hd
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hTl := hB.T_large
  have h1 := dvd_mul_gcd (m := b - 1) (by omega) hd
  have hgpos : 0 < Int.gcd x ((b - 1 : ℕ) : ℤ) := Int.gcd_pos_of_ne_zero_right _ (by omega)
  have hgpos' : (0 : ℤ) < (Int.gcd x ((b - 1 : ℕ) : ℤ) : ℤ) := by exact_mod_cast hgpos
  have h2 := Int.le_of_dvd (mul_pos hgpos' (by omega)) h1
  have hg' : ((Int.gcd x ((b - 1 : ℕ) : ℤ) : ℕ) : ℤ) ≤ 4 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 74 := by
    exact_mod_cast hg
  have ht : (10 : ℤ) ^ 36 ≤ ((Tsc (b - 1) : ℕ) : ℤ) := by exact_mod_cast hTl.1
  have h3 : (Int.gcd x ((b - 1 : ℕ) : ℤ) : ℤ) * D
      ≤ 4 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 74 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4624 :=
    mul_le_mul hg' hD (by omega) (by positivity)
  have h4 : 4 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 74 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4624
      < ((Tsc (b - 1) : ℕ) : ℤ) ^ 4699 := by
    have e1 : 4 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 74 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4624
        = 4 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4698 := by ring
    have e2 : ((Tsc (b - 1) : ℕ) : ℤ) ^ 4699
        = ((Tsc (b - 1) : ℕ) : ℤ) * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4698 := by ring
    rw [e1, e2]
    exact mul_lt_mul_of_pos_right (by linarith) (by positivity)
  have h5 : ((Tsc (b - 1) : ℕ) : ℤ) ^ 4699 ≤ ((b - 1 : ℕ) : ℤ) := by
    exact_mod_cast hB.pow_le (by norm_num : 4699 ≤ 2000000)
  linarith

/-- **the long case** -/
theorem long_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) : False := by
  obtain ⟨D, r₀, r₁, r₂, r₃, hD1, hD, hr₀, hr₁, hr₂, hr₃, d₀, d₁, d₂, d₃⟩ :=
    long_common hB hu hv ha hc hT hN hw
  obtain ⟨hga, hgc, -, -⟩ := long_gcd hB hu hv ha hc hT hN hw
  have hb8 : 8 ≤ b := le_trans (by norm_num) hB.large
  have hTl := hB.T_large
  have hT1 : 1 ≤ Tsc (b - 1) := le_trans (by norm_num) hTl.1
  obtain ⟨hwT, -⟩ := lg_w_large hB hw
  have h12 : 12 ≤ min u v := by
    have : (12 : ℕ) ≤ 10 ^ 36 := by norm_num
    omega
  have hmin := min_le_left u v
  have hmin' := min_le_right u v
  have hlen := tworun_len (by omega) hu hT
  have hb5 : b ≤ 5 * (u + v) := by have := hN.1; omega
  have hb1 : b - 1 + 1 = b := by omega
  have ht : (10 : ℤ) ^ 36 ≤ ((Tsc (b - 1) : ℕ) : ℤ) := by exact_mod_cast hTl.1
  have ht1 : (1 : ℤ) ≤ ((Tsc (b - 1) : ℕ) : ℤ) := le_trans (by norm_num) ht
  -- every cube coefficient satisfies a relation with the multiplier `D` (`form_relation`)
  have hRb : ∀ r : ℤ, |r| ≤ ((Tsc (b - 1) : ℕ) : ℤ) ^ 4550 →
      |r| ≤ ((Tsc (b - 1) ^ 4550 : ℕ) : ℤ) := fun r h => by push_cast; exact h
  have hform : ∀ k, ∃ E : ℤ, |E| ≤ 64 * ((Tsc (b - 1) ^ 4550 : ℕ) : ℤ) ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c k - E := fun k =>
    form_relation d₀ d₁ d₂ d₃ (hRb _ hr₀) (hRb _ hr₁) (hRb _ hr₂) (hRb _ hr₃) k
  -- the split of the cube junction values by `m ∣ D·X`
  set LS := (jvals (je3 u v)).filter (fun ε => ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε) with hLS
  set QS := (jvals (je3 u v)).filter (fun ε => ¬ ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε) with hQS
  have hD0 : ((D.toNat : ℕ) : ℤ) = D := Int.toNat_of_nonneg (by omega)
  obtain ⟨Sf, R, hSf, hR, hdec, hRc, hW, hQc, hSf2⟩ := nice_decomp hb8 hu ha hc hT hN QS LS
    (filter_subset _ _) (filter_subset _ _) (disjoint_filter_filter_not _ _ _).symm
    (fun ε hε hd => (mem_filter.mp hε).2 (hd.mul_left D)) D.toNat (by omega)
    (fun ε hε => by rw [hD0]; exact (mem_filter.mp hε).2)
  have hUn : QS ∪ LS = jvals (je3 u v) := by
    rw [Finset.union_comm]
    exact filter_union_filter_not_eq _ _
  rw [hUn, Finset.sdiff_self, Finset.sum_empty] at hRc
  -- the two cube ends lie in `QS`
  have hmA : 2 * (u + v) + v ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩
  have hmC : 0 ∈ jvals (je3 u v) := Finset.mem_image.mpr ⟨9, Finset.mem_univ _, rfl⟩
  have hAQ : 2 * (u + v) + v ∈ QS := mem_filter.mpr ⟨hmA, by
    rw [X3_top le_rfl (by omega)]; exact lg_inQS hB hD1 hD hga⟩
  have hCQ : 0 ∈ QS := mem_filter.mpr ⟨hmC, by
    rw [X3_bot (by omega)]; exact lg_inQS hB hD1 hD hgc⟩
  have hsumQ : (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card ≤ Sf.card := by
    have hne : 2 * (u + v) + v ≠ 0 := by omega
    have hsub : ({2 * (u + v) + v, 0} : Finset ℕ) ⊆ QS := by
      intro x hx
      rw [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact hAQ
      · exact hCQ
    have := Finset.sum_le_sum_of_subset
      (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card) hsub
    rw [Finset.sum_pair hne] at this
    exact this.trans hQc
  -- the square ends bound `Sf` from above
  have hS2A := hSf2 _ (Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩ :
    (u + v) + v ∈ jvals (je2 u v))
  have hS2C := hSf2 _ (Finset.mem_image.mpr ⟨5, Finset.mem_univ _, rfl⟩ : 0 ∈ jvals (je2 u v))
  have eA := end_hi (by omega) hu hT
  have eC := end_lo (by omega) hu hT
  -- the blocks of `QS` as `qsum`s
  have hch : ∀ ε : ℕ, ∃ k₁ N : ℕ, N = (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ∧
      ∀ h : ℤ, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
        ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
        = qsum b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k₁ N h :=
    fun ε => blk_sum_eq_qsum (je3 u v) _ ε _ _ _ _
  choose k₁ N hNc hsum using hch
  -- the relation and the gcd on `QS`
  have hrelE : ∀ ε ∈ QS, ∃ E : ℤ, E ≠ 0 ∧ |E| ≤ 64 * ((Tsc (b - 1) : ℕ) : ℤ) ^ 4550 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * X3 u v a c ε - E := by
    intro ε hε
    obtain ⟨E, hE, hdE⟩ := hform ε
    refine ⟨E, ?_, by push_cast at hE; exact hE, hdE⟩
    rintro rfl
    exact (mem_filter.mp hε).2 (by simpa using hdE)
  have hH : Tsc (b - 1) ≤ Tsc (b - 1) ^ 4630 := Nat.le_self_pow (by norm_num : (4630 : ℕ) ≠ 0) _
  have fH : 1536 * LL (b - 1) ≤ Tsc (b - 1) ^ 4630 := by
    have h1 : LL (b - 1) ≤ LL (b - 1) ^ 3 := Nat.le_self_pow (by norm_num) _
    have := hTl.2
    omega
  have fHm : (Tsc (b - 1) ^ 4630) ^ 401 ≤ b - 1 := by
    rw [← pow_mul]; exact hB.pow_le (by norm_num)
  have fSf : Sf ⊆ range (b - 1 + 1) := by rw [hb1]; exact hSf
  have fR : R ⊆ range (b - 1 + 1) := by rw [hb1]; exact hR
  have fmean : b - 1 + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (b - 1 + 1) := by
    rw [hb1]; constructor <;> omega
  have fW : ∑ h ∈ sres (b - 1 + 1), ‖fsum (b - 1 + 1) Sf h‖
      ≤ ((Tsc (b - 1) ^ 4630 : ℕ) : ℝ) * (((b - 1 : ℕ) : ℝ) + 1) := by
    rw [hb1]
    have hbR : ((b - 1 : ℕ) : ℝ) + 1 = (b : ℝ) := by exact_mod_cast hb1
    rw [hbR]
    refine hW.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
    have hq : D.toNat ≤ Tsc (b - 1) ^ 4624 := Int.toNat_le.mpr (by push_cast; exact hD)
    have hL1 : 1 ≤ LL (b - 1) := by unfold LL; omega
    have hL2 : LL (b - 1) ^ 2 ≤ Tsc (b - 1) := by
      have : LL (b - 1) ^ 2 ≤ LL (b - 1) ^ 3 := Nat.pow_le_pow_right hL1 (by norm_num)
      have := hTl.2
      omega
    have hP1 : 1 ≤ Tsc (b - 1) ^ 4624 := Nat.one_le_pow _ _ hT1
    have h1 : 64 * LL (b - 1) ^ 2 * (6 + 10 * D.toNat)
        ≤ 64 * Tsc (b - 1) * (6 + 10 * Tsc (b - 1) ^ 4624) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left 64 hL2) (by omega)
    have e1 : 64 * Tsc (b - 1) * (6 + 10 * Tsc (b - 1) ^ 4624)
        = 384 * Tsc (b - 1) + 640 * (Tsc (b - 1) * Tsc (b - 1) ^ 4624) := by ring
    have h2 : Tsc (b - 1) ≤ Tsc (b - 1) * Tsc (b - 1) ^ 4624 := Nat.le_mul_of_pos_right _ hP1
    have h3 : 1027 * (Tsc (b - 1) * Tsc (b - 1) ^ 4624)
        ≤ Tsc (b - 1) * (Tsc (b - 1) * Tsc (b - 1) ^ 4624) :=
      Nat.mul_le_mul_right _ (le_trans (by norm_num) hTl.1)
    have e2 : Tsc (b - 1) * (Tsc (b - 1) * Tsc (b - 1) ^ 4624) = Tsc (b - 1) ^ 4626 := by ring
    have h4 : Tsc (b - 1) ^ 4626 ≤ Tsc (b - 1) ^ 4630 := Nat.pow_le_pow_right hT1 (by norm_num)
    have hnat : 3 + 64 * LL (b - 1) ^ 2 * (6 + 10 * D.toNat) ≤ Tsc (b - 1) ^ 4630 := by
      omega
    exact_mod_cast hnat
  have fRc : 2 * R.card * (Tsc (b - 1) ^ 4630) ^ 35 ≤ b - 1 + 1 := by
    rw [hb1]
    have e : (Tsc (b - 1) ^ 4630) ^ 35 = Tsc (b - 1) ^ 162050 := by rw [← pow_mul]
    rw [e]
    have h1 := Nat.mul_le_mul_right (Tsc (b - 1) ^ 162050) (show 2 * R.card ≤ 120 by omega)
    have h2 := lg_absorb (c := 120) (le_trans (by norm_num) hTl.1) 162050
    have h3 : Tsc (b - 1) ^ (162050 + 1) ≤ b - 1 := hB.pow_le (by norm_num)
    omega
  have fQ : QS.card ≤ 16 := by
    refine (Finset.card_filter_le _ _).trans ((Finset.card_image_le).trans ?_)
    simp
  have fN : ∀ ε ∈ QS, N ε ≤ b - 1 := by
    intro ε hε
    rw [hNc ε]
    have h1 := Finset.sum_le_sum_of_subset
      (f := fun ε => (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card)
      (Finset.singleton_subset_iff.mpr hε)
    rw [Finset.sum_singleton] at h1
    omega
  have fG : ∀ ε ∈ QS, Int.gcd (X3 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ Tsc (b - 1) ^ 4630 := by
    intro ε hε
    obtain ⟨E, hE0, hE, hdE⟩ := hrelE ε hε
    have hgE : (Int.gcd (X3 u v a c ε) ((b - 1 : ℕ) : ℤ) : ℤ) ∣ E := by
      have h := dvd_sub ((Int.gcd_dvd_left (X3 u v a c ε) ((b - 1 : ℕ) : ℤ)).mul_left D)
        ((Int.gcd_dvd_right (X3 u v a c ε) ((b - 1 : ℕ) : ℤ)).trans hdE)
      rwa [sub_sub_cancel] at h
    have h1 := Nat.le_of_dvd (Int.natAbs_pos.mpr hE0) (Int.natCast_dvd.mp hgE)
    have h2 : E.natAbs ≤ 64 * Tsc (b - 1) ^ 4550 := by
      have : ((E.natAbs : ℕ) : ℤ) ≤ ((64 * Tsc (b - 1) ^ 4550 : ℕ) : ℤ) := by
        rw [Int.natCast_natAbs]; push_cast; exact hE
      exact_mod_cast this
    have h3 := lg_absorb (c := 64) (le_trans (by norm_num) hTl.1) 4550
    have h4 : Tsc (b - 1) ^ (4550 + 1) ≤ Tsc (b - 1) ^ 4630 :=
      Nat.pow_le_pow_right hT1 (by norm_num)
    omega
  have frel : ∀ ε ∈ QS, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ ((Tsc (b - 1) ^ 4630 : ℕ) : ℤ) ^ 7 ∧ τ ≠ 0 ∧
      |τ| ≤ ((Tsc (b - 1) ^ 4630 : ℕ) : ℤ) ^ 7 ∧ ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε - τ := by
    intro ε hε
    obtain ⟨E, hE0, hE, hdE⟩ := hrelE ε hε
    refine ⟨D, E, hD1, ?_, hE0, ?_, hdE⟩
    · push_cast
      rw [← pow_mul]
      exact hD.trans (pow_le_pow_right₀ ht1 (by norm_num))
    · push_cast
      rw [← pow_mul]
      exact hE.trans ((lg_zabsorb (le_trans (by norm_num) ht) (by positivity) 4550).trans
        (pow_le_pow_right₀ ht1 (by norm_num)))
  have fdec : ∀ h : ℤ, fsum (b - 1 + 1) Sf h
      = ∑ ε ∈ QS, qsum (b - 1 + 1) (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε)
          (k₁ ε) (N ε) h + fsum (b - 1 + 1) R h := by
    intro h
    rw [hb1, hdec h]
    exact congrArg (· + fsum b R h) (Finset.sum_congr rfl fun ε _ => hsum ε h)
  exact binary_obstruction (m := b - 1) (H := Tsc (b - 1) ^ 4630) (Sf := Sf) (R := R) (Q := QS)
    (X := fun ε => X3 u v a c ε) (U := fun ε => U3 u v a c ε) (α := fun ε => A3 u v a c ε)
    (β := fun ε => B3 u v a c ε) (k₁ := k₁) (N := N)
    ⟨by omega, fH, fHm, fSf, fR, fmean, fW, fRc, fQ, fN, fG, frel, fdec⟩

end F12B

