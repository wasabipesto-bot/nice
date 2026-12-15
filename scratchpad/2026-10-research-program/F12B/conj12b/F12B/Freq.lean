import F12B.Bins
import F12B.Linear
import F12B.Shift
import F12B.Tail
import F12B.Drift

/-!
# F12B.Freq: the Frequency lemma and the forcing of a relation (PROOF §3; CHECK-C §1(c)–(g))
-/

namespace F12B

open Finset WeylTop

theorem bdig_lt {b p : ℕ} (hb : 2 ≤ b) (hp : 1 ≤ p) (Y : ℤ) : bdig b p Y < b := by
  unfold bdig
  have hM : 0 < (b - 1) ^ p := pow_pos (by omega) _
  have hMz : (0 : ℤ) < (((b - 1 : ℕ) : ℤ)) ^ p := by exact_mod_cast hM
  have h1 : (Y % (((b - 1 : ℕ) : ℤ)) ^ p).toNat < (b - 1) ^ p := by
    have h2 := Int.emod_lt_of_pos Y hMz
    have h3 := Int.emod_nonneg Y hMz.ne'
    have h4 : (((b - 1) ^ p : ℕ) : ℤ) = (((b - 1 : ℕ) : ℤ)) ^ p := by push_cast; ring
    omega
  rw [Nat.div_lt_iff_lt_mul hM]
  exact Nat.mul_lt_mul_of_pos_left h1 (by omega)

/-- the exponential sum of a quadratic block as a sum over the bins -/
theorem qsum_expand {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) :
    qsum (m + 1) X U α β k₁ N h
      = ∑ j ∈ sres (m ^ 3), binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ∑ i ∈ range N,
              ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) := by
  unfold qsum esum qLab
  simp only [Nat.add_sub_cancel]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [bdig_expand hm 3 (by norm_num) h]
  push_cast
  rfl

/-- a bin whose second difference has order at least `A²` is small -/
theorem bin_weyl {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A)
    (ν : ℤ) (hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * ν * X) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / A + (A : ℝ) ^ 2 := by
  have hmR : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  have hAR : (0 : ℝ) < A := by exact_mod_cast hA
  have hord' : ∀ d : ℤ, 0 < |d| → |d| < ((A ^ 2 : ℕ) : ℤ) → ¬ (m : ℤ) ∣ (ν * X) * d := by
    intro d hd hdA hdv
    apply hord d hd (by exact_mod_cast hdA)
    have e : d * ν * X = (ν * X) * d := by ring
    rw [e]; exact hdv
  have hSB := shift_bound (by omega : 0 < m) (ν * X) (A ^ 2) N (Nat.one_le_pow _ _ hA) hN hord'
    ((ν : ℝ) * β / m - (ν : ℝ) * X / (m : ℝ) ^ 2)
    ((ν : ℝ) * X / (m : ℝ) ^ 3 + (ν : ℝ) * (U - X) / (m : ℝ) ^ 2 + (ν : ℝ) * α / m) k₁
  have heq : ∀ i ∈ range N,
      ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)
        = ee (((ν * X : ℤ) : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m
            + ((ν : ℝ) * β / m - (ν : ℝ) * X / (m : ℝ) ^ 2) * ((k₁ + i : ℕ) : ℝ)
            + ((ν : ℝ) * X / (m : ℝ) ^ 3 + (ν : ℝ) * (U - X) / (m : ℝ) ^ 2 + (ν : ℝ) * α / m)) := by
    intro i _
    congr 1
    unfold qY
    push_cast
    field_simp
    ring
  rw [Finset.sum_congr rfl heq]
  set S := ‖∑ i ∈ range N, ee (((ν * X : ℤ) : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m
            + ((ν : ℝ) * β / m - (ν : ℝ) * X / (m : ℝ) ^ 2) * ((k₁ + i : ℕ) : ℝ)
            + ((ν : ℝ) * X / (m : ℝ) ^ 3 + (ν : ℝ) * (U - X) / (m : ℝ) ^ 2 + (ν : ℝ) * α / m))‖
    with hS
  push_cast at hSB
  have hsq : Real.sqrt ((N : ℝ) * m * (A : ℝ) ^ 2) ≤ m * A := by
    rw [show (m : ℝ) * A = Real.sqrt (((m : ℝ) * A) ^ 2) from (Real.sqrt_sq (by positivity)).symm]
    apply Real.sqrt_le_sqrt
    have : (N : ℝ) ≤ m := by exact_mod_cast hN
    nlinarith [sq_nonneg (A : ℝ)]
  have key : (A : ℝ) ^ 2 * S ≤ m * A + (A : ℝ) ^ 4 := by
    have := hSB
    nlinarith
  rw [show (m : ℝ) / A + (A : ℝ) ^ 2 = (m * A + (A : ℝ) ^ 4) / (A : ℝ) ^ 2 by field_simp]
  rw [le_div_iff₀ (by positivity)]
  linarith

/-- `spaced_sum` on both sides of zero, for a spaced set of integers -/
theorem fq_spaced_int {T : Finset ℤ} {D J Mb : ℕ} (hD : 1 ≤ D) (hJ : 1 ≤ J)
    (hT : ∀ j ∈ T, (J : ℤ) < |j| ∧ |j| ≤ Mb)
    (hsp : ∀ j ∈ T, ∀ j' ∈ T, j < j' → j + D ≤ j') :
    ∑ j ∈ T, (1 : ℝ) / |(j : ℝ)| ≤ 2 * (1 / J + (LL Mb : ℝ) / D) := by
  rw [← Finset.sum_filter_add_sum_filter_not T (fun j => 0 < j)]
  have hpos : ∑ j ∈ T.filter (fun j => 0 < j), (1 : ℝ) / |(j : ℝ)| ≤ 1 / J + (LL Mb : ℝ) / D := by
    have e : ∑ j ∈ T.filter (fun j => 0 < j), (1 : ℝ) / |(j : ℝ)|
        = ∑ n ∈ (T.filter (fun j => 0 < j)).image Int.toNat, (1 : ℝ) / n := by
      rw [Finset.sum_image]
      · refine Finset.sum_congr rfl (fun j hj => ?_)
        have hj0 := (Finset.mem_filter.mp hj).2
        have h1 : ((j.toNat : ℕ) : ℤ) = j := Int.toNat_of_nonneg hj0.le
        have h2 : ((j.toNat : ℕ) : ℝ) = (j : ℝ) := by exact_mod_cast h1
        rw [h2, abs_of_pos (by exact_mod_cast hj0)]
      · intro x hx y hy hxy
        have hx0 := (Finset.mem_filter.mp hx).2
        have hy0 := (Finset.mem_filter.mp hy).2
        omega
    rw [e]
    apply spaced_sum hD hJ
    · intro n hn
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hn
      obtain ⟨hjT, hj0⟩ := Finset.mem_filter.mp hj
      have := hT j hjT
      rw [abs_of_pos hj0] at this
      omega
    · intro n hn n' hn' hlt
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hn
      obtain ⟨j', hj', rfl⟩ := Finset.mem_image.mp hn'
      obtain ⟨hjT, hj0⟩ := Finset.mem_filter.mp hj
      obtain ⟨hjT', hj0'⟩ := Finset.mem_filter.mp hj'
      have := hsp j hjT j' hjT' (by omega)
      omega
  have hneg : ∑ j ∈ T.filter (fun j => ¬ 0 < j), (1 : ℝ) / |(j : ℝ)| ≤ 1 / J + (LL Mb : ℝ) / D := by
    have e : ∑ j ∈ T.filter (fun j => ¬ 0 < j), (1 : ℝ) / |(j : ℝ)|
        = ∑ n ∈ (T.filter (fun j => ¬ 0 < j)).image (fun j => (-j).toNat), (1 : ℝ) / n := by
      rw [Finset.sum_image]
      · refine Finset.sum_congr rfl (fun j hj => ?_)
        have hj0 := (Finset.mem_filter.mp hj).2
        have h1 : (((-j).toNat : ℕ) : ℤ) = -j := Int.toNat_of_nonneg (by omega)
        have h2 : (((-j).toNat : ℕ) : ℝ) = -(j : ℝ) := by exact_mod_cast h1
        rw [h2, abs_of_nonpos (by exact_mod_cast (not_lt.mp hj0))]
      · intro x hx y hy hxy
        have hx0 := (Finset.mem_filter.mp hx).2
        have hy0 := (Finset.mem_filter.mp hy).2
        simp only at hxy
        omega
    rw [e]
    apply spaced_sum hD hJ
    · intro n hn
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hn
      obtain ⟨hjT, hj0⟩ := Finset.mem_filter.mp hj
      have := hT j hjT
      rw [abs_of_nonpos (not_lt.mp hj0)] at this
      omega
    · intro n hn n' hn' hlt
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hn
      obtain ⟨j', hj', rfl⟩ := Finset.mem_image.mp hn'
      obtain ⟨hjT, hj0⟩ := Finset.mem_filter.mp hj
      obtain ⟨hjT', hj0'⟩ := Finset.mem_filter.mp hj'
      have := hsp j' hjT' j hjT (by omega)
      omega
  linarith

/-- the frequency `h + j b` of a bin is not zero -/
theorem fq_nu_ne {m : ℕ} {h : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1) (j : ℤ) :
    h + j * ((m : ℤ) + 1) ≠ 0 := by
  intro hz
  rcases eq_or_ne j 0 with rfl | hj
  · simp at hz; exact h0 hz
  · have e : h = -(j * ((m : ℤ) + 1)) := by linarith
    have h1 : 1 ≤ |j| := Int.one_le_abs hj
    have h2 : |h| = |j| * ((m : ℤ) + 1) := by
      rw [e, abs_neg, abs_mul, abs_of_pos (by positivity : (0 : ℤ) < (m : ℤ) + 1)]
    have : (m : ℤ) + 1 ≤ |h| := by rw [h2]; nlinarith
    have : (0 : ℤ) < |h| := abs_pos.mpr h0
    linarith

/-- two bad bins `j < j'` lie at least `m / (G A⁴)` apart -/
theorem fq_gap {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {G A : ℕ} (hG : Int.gcd X m ≤ G) {h j j' : ℤ}
    {d d' : ℕ} (hd : d < A ^ 2) (hd' : d' < A ^ 2) (hd1 : 1 ≤ d) (hd1' : 1 ≤ d')
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X)
    (hlt : j < j') : j + ((m / (G * A ^ 4) : ℕ) : ℤ) ≤ j' := by
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hdv := bad_spacing hm h2 h1
  have hprod : Int.gcd X m * d' * d ≤ G * A ^ 2 * A ^ 2 :=
    Nat.mul_le_mul (Nat.mul_le_mul hG hd'.le) hd.le
  have hpos : (0 : ℤ) < (Int.gcd X m : ℤ) * (d' * d * (j' - j)) := by
    have : (0 : ℤ) < (Int.gcd X m : ℤ) := by exact_mod_cast hg1
    have : (0 : ℤ) < (d' : ℤ) := by exact_mod_cast hd1'
    have : (0 : ℤ) < (d : ℤ) := by exact_mod_cast hd1
    have : (0 : ℤ) < j' - j := by linarith
    positivity
  have hle := Int.le_of_dvd hpos hdv
  have hprodz : ((Int.gcd X m : ℕ) : ℤ) * d' * d ≤ ((G * A ^ 4 : ℕ) : ℤ) := by
    have : G * A ^ 2 * A ^ 2 = G * A ^ 4 := by ring
    rw [this] at hprod; exact_mod_cast hprod
  have hmK : (m : ℤ) ≤ ((G * A ^ 4 : ℕ) : ℤ) * (j' - j) := by
    calc (m : ℤ) ≤ (Int.gcd X m : ℤ) * (d' * d * (j' - j)) := hle
      _ = ((Int.gcd X m : ℕ) : ℤ) * d' * d * (j' - j) := by ring
      _ ≤ ((G * A ^ 4 : ℕ) : ℤ) * (j' - j) :=
          mul_le_mul_of_nonneg_right hprodz (by linarith)
  have hK : 0 < G * A ^ 4 := by
    rcases Nat.eq_zero_or_pos (G * A ^ 4) with h0 | h0
    · exfalso
      have h00 : ((G * A ^ 4 : ℕ) : ℤ) = 0 := by exact_mod_cast h0
      rw [h00, zero_mul] at hmK; omega
    · exact h0
  have hdivle : (m / (G * A ^ 4)) * (G * A ^ 4) ≤ m := Nat.div_mul_le_self _ _
  have hdivz : ((m / (G * A ^ 4) : ℕ) : ℤ) * ((G * A ^ 4 : ℕ) : ℤ) ≤ (m : ℤ) := by
    exact_mod_cast hdivle
  have hKz : (0 : ℤ) < ((G * A ^ 4 : ℕ) : ℤ) := by exact_mod_cast hK
  have : ((m / (G * A ^ 4) : ℕ) : ℤ) ≤ j' - j := by
    by_contra hc
    have hc' : j' - j < ((m / (G * A ^ 4) : ℕ) : ℤ) := not_le.mp hc
    have : ((G * A ^ 4 : ℕ) : ℤ) * (j' - j) < ((G * A ^ 4 : ℕ) : ℤ) * ((m / (G * A ^ 4) : ℕ) : ℤ) :=
      mul_lt_mul_of_pos_left hc' hKz
    linarith
  linarith

/-- at most one bad bin with `|j| ≤ A³` -/
theorem fq_near {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {G A : ℕ} (hG : Int.gcd X m ≤ G)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ m) {h j j' : ℤ}
    {d d' : ℕ} (hd : d < A ^ 2) (hd' : d' < A ^ 2) (hd1 : 1 ≤ d) (hd1' : 1 ≤ d')
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X)
    (hj : |j| ≤ (A : ℤ) ^ 3) (hj' : |j'| ≤ (A : ℤ) ^ 3) : j = j' := by
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hdv := bad_spacing hm h1 h2
  have hprod : Int.gcd X m * d * d' ≤ G * A ^ 2 * A ^ 2 :=
    Nat.mul_le_mul (Nat.mul_le_mul hG hd.le) hd'.le
  have hprodz : ((Int.gcd X m : ℕ) : ℤ) * d * d' ≤ (G : ℤ) * (A : ℤ) ^ 4 := by
    have : G * A ^ 2 * A ^ 2 = G * A ^ 4 := by ring
    rw [this] at hprod; exact_mod_cast hprod
  have hG1 : (1 : ℤ) ≤ G := by exact_mod_cast le_trans hg1 hG
  have hjj : |j - j'| ≤ 2 * (A : ℤ) ^ 3 := by
    calc |j - j'| ≤ |j| + |j'| := abs_sub _ _
      _ ≤ 2 * (A : ℤ) ^ 3 := by linarith
  have hnn : (0 : ℤ) ≤ ((Int.gcd X m : ℕ) : ℤ) * d * d' := by positivity
  have habs : |(Int.gcd X m : ℤ) * (d * d' * (j - j'))| ≤ (G : ℤ) * (A : ℤ) ^ 4 * (2 * (A : ℤ) ^ 3) := by
    have e : (Int.gcd X m : ℤ) * (d * d' * (j - j')) = (((Int.gcd X m : ℕ) : ℤ) * d * d') * (j - j') := by
      ring
    rw [e, abs_mul, abs_of_nonneg hnn]
    exact mul_le_mul hprodz hjj (abs_nonneg _) (by positivity)
  have hbigz : (4 : ℤ) * G ^ 2 * A ^ 7 ≤ m := by exact_mod_cast hbig
  have hA0 : (0 : ℤ) ≤ A := by positivity
  have hlt : |(Int.gcd X m : ℤ) * (d * d' * (j - j'))| < m := by
    have : (G : ℤ) * (A : ℤ) ^ 4 * (2 * (A : ℤ) ^ 3) = 2 * G * A ^ 7 := by ring
    rw [this] at habs
    rcases eq_or_lt_of_le (show (0 : ℤ) ≤ (A : ℤ) ^ 7 by positivity) with hA7 | hA7
    · rw [← hA7] at habs; have : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
      linarith
    · nlinarith
  have hz := Int.eq_zero_of_abs_lt_dvd hdv hlt
  have hg0 : (Int.gcd X m : ℤ) ≠ 0 := by exact_mod_cast (show Int.gcd X m ≠ 0 by omega)
  have hd0 : (d : ℤ) ≠ 0 := by exact_mod_cast (show d ≠ 0 by omega)
  have hd0' : (d' : ℤ) ≠ 0 := by exact_mod_cast (show d' ≠ 0 by omega)
  rcases mul_eq_zero.mp hz with h | h
  · exact absurd h hg0
  rcases mul_eq_zero.mp h with h | h
  · rcases mul_eq_zero.mp h with h | h
    · exact absurd h hd0
    · exact absurd h hd0'
  · linarith

/-- the envelope in the form `‖c_j‖ ≤ 1/|j|` -/
theorem fq_coef_inv {M : ℕ} (hM : 2 ≤ M) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : ‖binc M 0 ((j : ℝ) + κ)‖ ≤ 1 / |(j : ℝ)| := by
  have h1 := binc_env hM 0 hj hj0 hκ
  have hj1 : (1 : ℝ) ≤ |(j : ℝ)| := by
    have := Int.one_le_abs hj0
    rw [← Int.cast_abs]; exact_mod_cast this
  rw [le_div_iff₀ (by linarith)]
  have : ‖binc M 0 ((j : ℝ) + κ)‖ * |(j : ℝ)| ≤ ‖binc M 0 ((j : ℝ) + κ)‖ * (2 * |(j : ℝ)| - 1) :=
    mul_le_mul_of_nonneg_left (by linarith) (norm_nonneg _)
  linarith

theorem fq_norm_S (N : ℕ) (f : ℕ → ℝ) : ‖∑ i ∈ range N, ee (f i)‖ ≤ N := by
  calc ‖∑ i ∈ range N, ee (f i)‖ ≤ ∑ i ∈ range N, ‖ee (f i)‖ := norm_sum_le _ _
    _ = N := by simp [norm_ee]

/-- Step 5 of §5.5: the lift `r ν = p m` of a bad bin and the residue `e₀` of `2 p X` -/
theorem fq_lift {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {G A : ℕ} (hG : Int.gcd X m ≤ G) (hA2 : 2 ≤ A)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ m) {h j : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hj : |j| ≤ (A : ℤ) ^ 3) {d : ℕ} (hd : d < A ^ 2) (hd1 : 1 ≤ d)
    (hdv : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) :
    ∃ r p e₀ : ℤ, 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ 2 * |e₀| ≤ m ∧ (m : ℤ) ∣ 2 * p * X - e₀ := by
  have hν0 : h + j * ((m : ℤ) + 1) ≠ 0 := fq_nu_ne h0 hh j
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hG1 : 1 ≤ G := le_trans hg1 hG
  have hmz : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  have hA1 : 1 ≤ A := by omega
  have hm4 : 4 ≤ m := by
    have : 1 ≤ G ^ 2 * A ^ 7 := Nat.mul_le_mul (Nat.one_le_pow _ _ hG1) (Nat.one_le_pow _ _ hA1)
    have h2 : 4 * G ^ 2 * A ^ 7 = 4 * (G ^ 2 * A ^ 7) := by ring
    omega
  have hrd := bad_den hm hdv
  obtain ⟨p, hp⟩ := hrd
  have hrd' : (Int.gcd X m * d : ℕ) ≤ G * A ^ 2 := Nat.mul_le_mul hG hd.le
  have hr1 : 1 ≤ Int.gcd X m * d := Nat.mul_le_mul hg1 hd1
  have hrep : ((Int.gcd X m * d : ℕ) : ℤ) * (h + j * (m + 1)) = p * m := by
    push_cast; linear_combination hp
  have hp0 : p ≠ 0 := by
    rintro rfl
    rw [zero_mul] at hrep
    rcases mul_eq_zero.mp hrep with h1 | h1
    · have : ((Int.gcd X m * d : ℕ) : ℤ) ≥ 1 := by exact_mod_cast hr1
      linarith
    · exact hν0 h1
  set r : ℤ := ((Int.gcd X m * d : ℕ) : ℤ) with hrdef
  have hr1z : 1 ≤ r := by rw [hrdef]; exact_mod_cast hr1
  have hrG : r ≤ (G : ℤ) * (A : ℤ) ^ 2 := by rw [hrdef]; exact_mod_cast hrd'
  -- the size of p
  have hνb : 2 * |h + j * ((m : ℤ) + 1)| ≤ ((m : ℤ) + 1) * (2 * (A : ℤ) ^ 3 + 1) := by
    have e1 : |h + j * ((m : ℤ) + 1)| ≤ |h| + |j| * ((m : ℤ) + 1) := by
      calc |h + j * ((m : ℤ) + 1)| ≤ |h| + |j * ((m : ℤ) + 1)| := abs_add_le _ _
        _ = |h| + |j| * ((m : ℤ) + 1) := by
          rw [abs_mul, abs_of_pos (by positivity : (0 : ℤ) < (m : ℤ) + 1)]
    have e2 : |j| * ((m : ℤ) + 1) ≤ (A : ℤ) ^ 3 * ((m : ℤ) + 1) :=
      mul_le_mul_of_nonneg_right hj (by positivity)
    nlinarith
  have hpm : |p| * m = r * |h + j * ((m : ℤ) + 1)| := by
    have := congrArg abs hrep
    rw [abs_mul, abs_mul, abs_of_pos (by linarith : (0 : ℤ) < r), abs_of_pos hmz] at this
    linarith
  have hA3 : (1 : ℤ) ≤ (A : ℤ) ^ 3 := by exact_mod_cast Nat.one_le_pow _ _ hA1
  have hm4z : (4 : ℤ) ≤ m := by exact_mod_cast hm4
  have hcore : ((m : ℤ) + 1) * (2 * (A : ℤ) ^ 3 + 1) ≤ 4 * (A : ℤ) ^ 3 * m := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hA3) (sub_nonneg.mpr hm4z)]
  have hpb : 2 * |p| * m ≤ 4 * (G : ℤ) * (A : ℤ) ^ 5 * m := by
    calc 2 * |p| * m = r * (2 * |h + j * ((m : ℤ) + 1)|) := by linear_combination 2 * hpm
      _ ≤ (G : ℤ) * (A : ℤ) ^ 2 * (((m : ℤ) + 1) * (2 * (A : ℤ) ^ 3 + 1)) :=
          mul_le_mul hrG hνb (by positivity) (by positivity)
      _ ≤ (G : ℤ) * (A : ℤ) ^ 2 * (4 * (A : ℤ) ^ 3 * m) :=
          mul_le_mul_of_nonneg_left hcore (by positivity)
      _ = 4 * (G : ℤ) * (A : ℤ) ^ 5 * m := by ring
  have hpG : |p| ≤ 2 * G * A ^ 5 := by
    have : 2 * |p| ≤ 4 * (G : ℤ) * (A : ℤ) ^ 5 := le_of_mul_le_mul_right hpb hmz
    linarith
  -- m does not divide 2 p X
  have hndv : ¬ (m : ℤ) ∣ 2 * p * X := by
    intro hdv2
    have h1 := dvd_mul_gcd hm hdv2
    have hlt : |(Int.gcd X m : ℤ) * (2 * p)| < m := by
      rw [abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ (Int.gcd X m : ℤ))]
      have hgG : ((Int.gcd X m : ℕ) : ℤ) ≤ G := by exact_mod_cast hG
      have hA57 : (A : ℤ) ^ 5 < (A : ℤ) ^ 7 := by
        have : (1 : ℤ) < A := by exact_mod_cast (show 1 < A by omega)
        exact pow_lt_pow_right₀ this (by norm_num)
      have hbigz : (4 : ℤ) * G ^ 2 * A ^ 7 ≤ m := by exact_mod_cast hbig
      have hG1z : (1 : ℤ) ≤ G := by exact_mod_cast hG1
      calc ((Int.gcd X m : ℕ) : ℤ) * (|(2 : ℤ)| * |p|)
          ≤ (G : ℤ) * (2 * (2 * G * A ^ 5)) := by
            rw [abs_two]
            exact mul_le_mul hgG (by linarith) (by positivity) (by positivity)
        _ = 4 * G ^ 2 * A ^ 5 := by ring
        _ < 4 * G ^ 2 * A ^ 7 := by
            have : (0 : ℤ) < 4 * G ^ 2 := by positivity
            nlinarith
        _ ≤ m := hbigz
    have hz := Int.eq_zero_of_abs_lt_dvd h1 hlt
    rcases mul_eq_zero.mp hz with h2 | h2
    · have : (Int.gcd X m : ℤ) ≥ 1 := by exact_mod_cast hg1
      linarith
    · exact hp0 (by linarith)
  -- the signed residue
  set x := 2 * p * X % m with hx
  have hx0 : 0 ≤ x := Int.emod_nonneg _ hmz.ne'
  have hxm : x < m := Int.emod_lt_of_pos _ hmz
  have hxdv : (m : ℤ) ∣ 2 * p * X - x := by
    rw [hx, Int.emod_def]; exact ⟨2 * p * X / m, by ring⟩
  have hxne : x ≠ 0 := by
    intro hx0'
    apply hndv
    rw [hx0', sub_zero] at hxdv
    exact hxdv
  refine ⟨r, p, if 2 * x ≤ m then x else x - m, hr1z, hrG, hp0, hpG, hrep, ?_, ?_, ?_⟩
  · split_ifs <;> omega
  · split_ifs with hc
    · rw [abs_of_nonneg hx0]; exact hc
    · rw [abs_of_neg (by omega)]; omega
  · split_ifs
    · exact hxdv
    · have e : 2 * p * X - (x - m) = (2 * p * X - x) + m := by ring
      rw [e]; exact dvd_add hxdv (dvd_refl _)

/-- Step 7: the relation of the lift agrees with every small relation -/
theorem fq_align {m : ℕ} {X p e₀ q τ : ℤ} {G A K : ℕ} (hA : 1 ≤ A)
    (he : (m : ℤ) ∣ 2 * p * X - e₀) (heG : |e₀| ≤ G * A ^ 3) (hpG : |p| ≤ 2 * G * A ^ 5)
    (hq : 1 ≤ q) (hqK : q ≤ K) (hτK : |τ| ≤ K) (hdiv : (m : ℤ) ∣ q * X - τ)
    (hKbig : 5 * K * G * A ^ 5 < m) : q * e₀ = 2 * p * τ := by
  have hdv : (m : ℤ) ∣ q * e₀ - 2 * p * τ := by
    have e : q * e₀ - 2 * p * τ = 2 * p * (q * X - τ) - q * (2 * p * X - e₀) := by ring
    rw [e]; exact dvd_sub (dvd_mul_of_dvd_right hdiv _) (dvd_mul_of_dvd_right he _)
  have hA35 : (A : ℤ) ^ 3 ≤ (A : ℤ) ^ 5 :=
    pow_le_pow_right₀ (by exact_mod_cast hA) (by norm_num)
  have hK0 : (0 : ℤ) ≤ K := by positivity
  have hG0 : (0 : ℤ) ≤ G := by positivity
  have hbnd : |q * e₀ - 2 * p * τ| < m := by
    have hKz : (5 : ℤ) * K * G * A ^ 5 < m := by exact_mod_cast hKbig
    have h1 : |q * e₀| ≤ (K : ℤ) * (G * A ^ 5) := by
      rw [abs_mul, abs_of_pos (by linarith)]
      exact mul_le_mul hqK (le_trans heG (mul_le_mul_of_nonneg_left hA35 hG0))
        (abs_nonneg _) hK0
    have h2 : |2 * p * τ| ≤ (2 * (2 * G * A ^ 5)) * (K : ℤ) := by
      rw [abs_mul, abs_mul, abs_two]
      exact mul_le_mul (by linarith) hτK (abs_nonneg _) (by positivity)
    calc |q * e₀ - 2 * p * τ| ≤ |q * e₀| + |2 * p * τ| := abs_sub _ _
      _ ≤ (K : ℤ) * (G * A ^ 5) + (2 * (2 * G * A ^ 5)) * (K : ℤ) := add_le_add h1 h2
      _ = 5 * K * G * A ^ 5 := by ring
      _ < m := hKz
  have := Int.eq_zero_of_abs_lt_dvd hdv hbnd
  linarith

set_option maxHeartbeats 1600000 in
/-- **Frequency lemma** (PROOF §3, (2) and (3), with the constants of the blueprint) -/
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1) := by
  classical
  -- basic facts
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hG1 : 1 ≤ G := le_trans hg1 hG
  have hGR : (1 : ℝ) ≤ G := by exact_mod_cast hG1
  have hL1 : (1 : ℝ) ≤ (LL m : ℝ) := by
    unfold LL; exact_mod_cast (Nat.le_add_left 1 _)
  obtain ⟨E, hEdef⟩ : ∃ E, E = qsum (m + 1) X U α β k₁ N h := ⟨_, rfl⟩
  rw [← hEdef] at hE ⊢
  have hEN : ‖E‖ ≤ m := by
    rw [hEdef]; unfold qsum
    exact le_trans (norm_esum_le _ _ _ _) (by exact_mod_cast hN)
  -- A > 48 Λ (the referee's correction), hence A ≥ 49
  have hA48 : 48 * (LL m : ℝ) < A := by
    by_contra hc
    have hc' : (A : ℝ) ≤ 48 * (LL m : ℝ) := not_lt.mp hc
    have : (A : ℝ) * ‖E‖ ≤ 48 * (LL m : ℝ) * m :=
      mul_le_mul hc' hEN (norm_nonneg _) (by positivity)
    nlinarith
  have hA49 : 49 ≤ A := by
    have : (48 : ℝ) < A := by linarith
    have : 48 < A := by exact_mod_cast this
    omega
  have hAR : (49 : ℝ) ≤ A := by exact_mod_cast hA49
  have hA2 : 2 ≤ A := by omega
  -- sizes
  have hGA4 : G * A ^ 4 ≤ m := by
    have : G * A ^ 4 ≤ 4 * G ^ 2 * A ^ 7 := by
      have h1 : 1 ≤ 4 * G * A ^ 3 := by
        have := Nat.one_le_pow 3 A (by omega); nlinarith
      calc G * A ^ 4 = (G * A ^ 4) * 1 := by ring
        _ ≤ (G * A ^ 4) * (4 * G * A ^ 3) := Nat.mul_le_mul_left _ h1
        _ = 4 * G ^ 2 * A ^ 7 := by ring
    omega
  have h18 : 18 * (G * A ^ 5) ≤ m := by
    have h1 : 18 ≤ 4 * G * A ^ 2 := by nlinarith
    have : 18 * (G * A ^ 5) ≤ 4 * G ^ 2 * A ^ 7 := by
      calc 18 * (G * A ^ 5) ≤ (4 * G * A ^ 2) * (G * A ^ 5) := Nat.mul_le_mul_right _ h1
        _ = 4 * G ^ 2 * A ^ 7 := by ring
    omega
  have hA3m : 2 * A ^ 3 + 1 ≤ m := by
    have : A ^ 3 ≤ G * A ^ 4 := by
      calc A ^ 3 ≤ A ^ 4 := Nat.pow_le_pow_right (by omega) (by norm_num)
        _ ≤ G * A ^ 4 := Nat.le_mul_of_pos_left _ (by omega)
    have : 2 * A ^ 3 + 1 ≤ 18 * (G * A ^ 5) := by
      have : A ^ 3 ≤ G * A ^ 5 := by
        calc A ^ 3 ≤ A ^ 5 := Nat.pow_le_pow_right (by omega) (by norm_num)
          _ ≤ G * A ^ 5 := Nat.le_mul_of_pos_left _ (by omega)
      have : 1 ≤ A ^ 3 := Nat.one_le_pow _ _ (by omega)
      omega
    omega
  have hmm3 : m ≤ m ^ 3 := by
    calc m = m ^ 1 := (pow_one m).symm
      _ ≤ m ^ 3 := Nat.pow_le_pow_right hm0 (by norm_num)
  have hM2 : 2 ≤ m ^ 3 := le_trans hm hmm3
  have hM0 : 0 < m ^ 3 := by omega
  -- the bins
  have hκ : |(h : ℝ) / ((m : ℝ) + 1)| ≤ 1 / 2 := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1), div_le_iff₀ (by positivity)]
    have : 2 * |(h : ℝ)| ≤ (m : ℝ) + 1 := by
      rw [← Int.cast_abs]; exact_mod_cast hh
    linarith
  set κ : ℝ := (h : ℝ) / ((m : ℝ) + 1) with hκdef
  set c : ℤ → ℂ := fun j => binc (m ^ 3) 0 ((j : ℝ) + κ) with hcdef
  set S : ℤ → ℂ := fun j => ∑ i ∈ range N,
      ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) with hSdef
  have hexp : E = ∑ j ∈ sres (m ^ 3), c j * S j := by
    rw [hEdef]; exact qsum_expand hm X U α β k₁ N h
  have hcast : ∀ j : ℤ, (((h + j * ((m : ℤ) + 1)) : ℤ) : ℝ) = (h : ℝ) + (j : ℝ) * ((m : ℝ) + 1) := by
    intro j; push_cast; ring
  have hSN : ∀ j, ‖S j‖ ≤ m := fun j => le_trans (fq_norm_S N _) (by exact_mod_cast hN)
  have hc1 : ∀ j, ‖c j‖ ≤ 1 := fun j => binc_norm_le_one hM0 0 _
  have hcsum : ∑ j ∈ sres (m ^ 3), ‖c j‖ ≤ 6 * (LL m : ℝ) := by
    have h1 := sum_binc_le hM2 0 hκ
    have h2 : (LL (m ^ 3) : ℝ) ≤ 3 * (LL m : ℝ) := by exact_mod_cast LL_cube m
    exact le_trans h1 (by linarith)
  have hnorm : ‖E‖ ≤ ∑ j ∈ sres (m ^ 3), ‖c j‖ * ‖S j‖ := by
    rw [hexp]
    refine le_trans (norm_sum_le _ _) (le_of_eq ?_)
    exact Finset.sum_congr rfl (fun j _ => norm_mul _ _)
  -- the bad bins
  let bad : ℤ → Prop := fun j => ∃ d ∈ Finset.Ico 1 (A ^ 2), (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X
  set Sg := (sres (m ^ 3)).filter (fun j => ¬ bad j) with hSg
  set Sb := (sres (m ^ 3)).filter bad with hSb
  set Sf := Sb.filter (fun j => (A : ℤ) ^ 3 < |j|) with hSf
  set Sn := Sb.filter (fun j => ¬ (A : ℤ) ^ 3 < |j|) with hSn
  have hsplit : ∑ j ∈ sres (m ^ 3), ‖c j‖ * ‖S j‖
      = ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sn, ‖c j‖ * ‖S j‖ := by
    rw [← Finset.sum_filter_add_sum_filter_not (sres (m ^ 3)) bad,
      ← Finset.sum_filter_add_sum_filter_not ((sres (m ^ 3)).filter bad) (fun j => (A : ℤ) ^ 3 < |j|)]
    ring
  -- Step 1: the good bins
  have hgood : ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ ≤ 6 * (LL m : ℝ) * ((m : ℝ) / A + (A : ℝ) ^ 2) := by
    have hb : ∀ j ∈ Sg, ‖S j‖ ≤ (m : ℝ) / A + (A : ℝ) ^ 2 := by
      intro j hj
      have hnb := (Finset.mem_filter.mp hj).2
      have hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * (h + j * ((m : ℤ) + 1)) * X := by
        intro d hd0 hdA hdv
        apply hnb
        refine ⟨d.natAbs, ?_, ?_⟩
        · have e : ((d.natAbs : ℕ) : ℤ) = |d| := Int.natCast_natAbs d
          rw [Finset.mem_Ico]
          constructor
          · have : (0 : ℤ) < ((d.natAbs : ℕ) : ℤ) := by rw [e]; exact hd0
            exact_mod_cast this
          · have : ((d.natAbs : ℕ) : ℤ) < ((A ^ 2 : ℕ) : ℤ) := by rw [e]; push_cast; exact hdA
            exact_mod_cast this
        · rw [Int.natCast_natAbs]
          rcases abs_choice d with hd | hd
          · rw [hd]; exact hdv
          · rw [hd]
            have e : -d * (h + j * ((m : ℤ) + 1)) * X = -(d * (h + j * ((m : ℤ) + 1)) * X) := by ring
            rw [e]; exact (dvd_neg).mpr hdv
      have hw := bin_weyl hm X U α β k₁ N hN A hA (h + j * ((m : ℤ) + 1)) hord
      rw [hcast] at hw
      exact hw
    calc ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ ≤ ∑ j ∈ Sg, ‖c j‖ * ((m : ℝ) / A + (A : ℝ) ^ 2) :=
          Finset.sum_le_sum (fun j hj => mul_le_mul_of_nonneg_left (hb j hj) (norm_nonneg _))
      _ = (∑ j ∈ Sg, ‖c j‖) * ((m : ℝ) / A + (A : ℝ) ^ 2) := by rw [Finset.sum_mul]
      _ ≤ (6 * (LL m : ℝ)) * ((m : ℝ) / A + (A : ℝ) ^ 2) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
            (fun _ _ _ => norm_nonneg _)) hcsum
  -- Step 2: the bad bins far out
  set D₁ := m / (G * A ^ 4) with hD₁
  have hGA0 : 0 < G * A ^ 4 := Nat.mul_pos (by omega) (pow_pos (by omega) _)
  have hD1 : 1 ≤ D₁ := Nat.div_pos hGA4 hGA0
  have hmD : (m : ℝ) ≤ 2 * (G * A ^ 4 : ℕ) * D₁ := by
    have h1 : m < (G * A ^ 4) * (m / (G * A ^ 4) + 1) := Nat.lt_mul_div_succ m hGA0
    have h2 : m ≤ 2 * (G * A ^ 4) * D₁ := by
      rw [hD₁]; nlinarith
    exact_mod_cast h2
  have hfar : ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ ≤ 2 * (m : ℝ) / (A : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A : ℝ) ^ 4 := by
    have hinv : ∀ j ∈ Sf, ‖c j‖ ≤ 1 / |(j : ℝ)| := by
      intro j hj
      obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
      have hjs := (Finset.mem_filter.mp hjb).1
      have hj0 : j ≠ 0 := by
        rintro rfl; simp at hjA
        have : (0 : ℤ) ≤ (A : ℤ) ^ 3 := by positivity
        linarith
      exact fq_coef_inv hM2 hjs hj0 hκ
    have hsp := fq_spaced_int (T := Sf) (D := D₁) (J := A ^ 3) (Mb := m ^ 3) hD1
      (Nat.one_le_pow _ _ (by omega))
      (by
        intro j hj
        obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
        have hjs := (Finset.mem_filter.mp hjb).1
        have := sres_abs hjs
        constructor
        · push_cast; exact hjA
        · have h0' : (0 : ℤ) ≤ |j| := abs_nonneg _
          push_cast at this ⊢; linarith)
      (by
        intro j hj j' hj' hlt
        obtain ⟨hjb, -⟩ := Finset.mem_filter.mp hj
        obtain ⟨hjb', -⟩ := Finset.mem_filter.mp hj'
        obtain ⟨-, d, hd, hdv⟩ := Finset.mem_filter.mp hjb
        obtain ⟨-, d', hd', hdv'⟩ := Finset.mem_filter.mp hjb'
        rw [Finset.mem_Ico] at hd hd'
        exact fq_gap hm hG hd.2 hd'.2 hd.1 hd'.1 hdv hdv' hlt)
    have hLL3 : (LL (m ^ 3) : ℝ) ≤ 3 * (LL m : ℝ) := by exact_mod_cast LL_cube m
    have hD1R : (1 : ℝ) ≤ D₁ := by exact_mod_cast hD1
    have hmD' : (m : ℝ) / D₁ ≤ 2 * G * (A : ℝ) ^ 4 := by
      rw [div_le_iff₀ (by linarith)]; push_cast at hmD; linarith
    calc ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ ≤ ∑ j ∈ Sf, 1 / |(j : ℝ)| * m :=
          Finset.sum_le_sum (fun j hj => mul_le_mul (hinv j hj) (hSN j) (norm_nonneg _) (by positivity))
      _ = (∑ j ∈ Sf, 1 / |(j : ℝ)|) * m := by rw [Finset.sum_mul]
      _ ≤ (2 * (1 / ((A ^ 3 : ℕ) : ℝ) + (LL (m ^ 3) : ℝ) / D₁)) * m :=
          mul_le_mul_of_nonneg_right hsp (by positivity)
      _ = 2 * (m : ℝ) / (A : ℝ) ^ 3 + 2 * (LL (m ^ 3) : ℝ) * ((m : ℝ) / D₁) := by
          push_cast; ring
      _ ≤ 2 * (m : ℝ) / (A : ℝ) ^ 3 + 2 * (3 * (LL m : ℝ)) * (2 * G * (A : ℝ) ^ 4) := by
          gcongr
      _ = 2 * (m : ℝ) / (A : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A : ℝ) ^ 4 := by ring
  -- Step 4: the good and the far bins make less than half of `‖E‖`
  set R := ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ with hRdef
  have hAp : (0 : ℝ) < A := by linarith
  have hL0 : (0 : ℝ) ≤ (LL m : ℝ) := by linarith
  have hR : (A : ℝ) * R ≤ 8 * (LL m : ℝ) * m := by
    have e1 : (A : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A + (A : ℝ) ^ 2))
        = 6 * (LL m : ℝ) * m + 6 * (LL m : ℝ) * (A : ℝ) ^ 3 := by
      field_simp
    have e2 : (A : ℝ) * (2 * (m : ℝ) / (A : ℝ) ^ 3) ≤ m := by
      rw [show (A : ℝ) * (2 * (m : ℝ) / (A : ℝ) ^ 3) = 2 * m / (A : ℝ) ^ 2 by field_simp]
      rw [div_le_iff₀ (by positivity)]
      have hA2sq : (2 : ℝ) ≤ (A : ℝ) ^ 2 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left hA2sq hmR.le]
    have e3 : (A : ℝ) ^ 3 ≤ G * (A : ℝ) ^ 5 := by
      calc (A : ℝ) ^ 3 ≤ (A : ℝ) ^ 5 := pow_le_pow_right₀ (by linarith) (by norm_num)
        _ = 1 * (A : ℝ) ^ 5 := by ring
        _ ≤ G * (A : ℝ) ^ 5 := mul_le_mul_of_nonneg_right hGR (by positivity)
    have e4 : 18 * ((G : ℝ) * (A : ℝ) ^ 5) ≤ m := by exact_mod_cast h18
    have e3' := mul_le_mul_of_nonneg_left e3 hL0
    have e4' := mul_le_mul_of_nonneg_left e4 hL0
    have e6 : (m : ℝ) ≤ (LL m : ℝ) * m := by nlinarith
    have hRle : R ≤ 6 * (LL m : ℝ) * ((m : ℝ) / A + (A : ℝ) ^ 2)
        + (2 * (m : ℝ) / (A : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A : ℝ) ^ 4) := add_le_add hgood hfar
    calc (A : ℝ) * R ≤ (A : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A + (A : ℝ) ^ 2)
          + (2 * (m : ℝ) / (A : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A : ℝ) ^ 4)) :=
          mul_le_mul_of_nonneg_left hRle hAp.le
      _ = (A : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A + (A : ℝ) ^ 2))
          + (A : ℝ) * (2 * (m : ℝ) / (A : ℝ) ^ 3) + 12 * (LL m : ℝ) * (G * (A : ℝ) ^ 5) := by ring
      _ ≤ 8 * (LL m : ℝ) * m := by linarith
  have h2R : 2 * R < ‖E‖ := by
    have : (A : ℝ) * (2 * R) < (A : ℝ) * ‖E‖ := by nlinarith
    exact lt_of_mul_lt_mul_left this hAp.le
  have hRnn : 0 ≤ R := add_nonneg (Finset.sum_nonneg (fun j _ => by positivity))
    (Finset.sum_nonneg (fun j _ => by positivity))
  have hEsplit : ‖E‖ ≤ R + ∑ j ∈ Sn, ‖c j‖ * ‖S j‖ := by
    rw [hRdef]; linarith [hnorm, hsplit]
  -- Step 3: exactly one bad bin near zero
  have hSn_ne : Sn.Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro he
    rw [he, Finset.sum_empty] at hEsplit
    linarith [norm_nonneg E]
  obtain ⟨j₀, hj₀⟩ := hSn_ne
  obtain ⟨hj₀b, hj₀A⟩ := Finset.mem_filter.mp hj₀
  obtain ⟨hj₀s, d₀, hd₀, hdv₀⟩ := Finset.mem_filter.mp hj₀b
  rw [Finset.mem_Ico] at hd₀
  have hj₀A' : |j₀| ≤ (A : ℤ) ^ 3 := not_lt.mp hj₀A
  have hSn1 : Sn = {j₀} := by
    apply Finset.eq_singleton_iff_unique_mem.mpr
    refine ⟨hj₀, fun j hj => ?_⟩
    obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
    obtain ⟨-, d, hd, hdv⟩ := Finset.mem_filter.mp hjb
    rw [Finset.mem_Ico] at hd
    exact fq_near hm hG hbig hd.2 hd₀.2 hd.1 hd₀.1 hdv hdv₀ (not_lt.mp hjA) hj₀A'
  rw [hSn1, Finset.sum_singleton] at hEsplit
  have hE2 : ‖E‖ ≤ 2 * (‖c j₀‖ * ‖S j₀‖) := by linarith
  -- Step 5: the lift
  obtain ⟨r, p, e₀, hr1, hrG, hp0, hpG, hrep, he0, he2, hediv⟩ :=
    fq_lift hm hG hA2 hbig h0 hh hj₀A' hd₀.2 hd₀.1 hdv₀
  -- Step 6: the drift
  have hdrift := drift_bound hm X U α β k₁ N (h + j₀ * ((m : ℤ) + 1)) r p e₀ hr1 hrep hediv he0 he2
  rw [hcast] at hdrift
  change ‖S j₀‖ * |(e₀ : ℝ)| ≤ (r : ℝ) * m at hdrift
  have hS0 : (m : ℝ) ≤ A * ‖S j₀‖ := by
    have h1 : ‖c j₀‖ * ‖S j₀‖ ≤ ‖S j₀‖ := by
      have := hc1 j₀
      nlinarith [norm_nonneg (S j₀)]
    have h2 : (A : ℝ) * ‖E‖ ≤ A * (2 * ‖S j₀‖) := mul_le_mul_of_nonneg_left (by linarith) hAp.le
    nlinarith
  have hrR : (r : ℝ) ≤ G * (A : ℝ) ^ 2 := by exact_mod_cast hrG
  have hr0 : (0 : ℝ) < r := by exact_mod_cast hr1
  have heG : |e₀| ≤ G * A ^ 3 := by
    have h1 : |(e₀ : ℝ)| * m ≤ (r : ℝ) * A * m := by
      calc |(e₀ : ℝ)| * m ≤ |(e₀ : ℝ)| * (A * ‖S j₀‖) :=
            mul_le_mul_of_nonneg_left hS0 (abs_nonneg _)
        _ = A * (‖S j₀‖ * |(e₀ : ℝ)|) := by ring
        _ ≤ A * ((r : ℝ) * m) := mul_le_mul_of_nonneg_left hdrift hAp.le
        _ = (r : ℝ) * A * m := by ring
    have h2 : |(e₀ : ℝ)| ≤ (r : ℝ) * A := le_of_mul_le_mul_right h1 hmR
    have h3 : |(e₀ : ℝ)| ≤ G * (A : ℝ) ^ 3 := by nlinarith
    have h4 : ((|e₀| : ℤ) : ℝ) ≤ (((G : ℤ) * (A : ℤ) ^ 3 : ℤ) : ℝ) := by
      push_cast; exact h3
    exact_mod_cast h4
  refine ⟨j₀, r, p, e₀, hj₀A', hr1, hrG, hp0, hpG, hrep, he0, heG, hediv, ?_⟩
  -- Step 7
  intro q τ K hq hqK hτ hτK hdiv hKbig
  have hal := fq_align hA hediv heG hpG hq hqK hτK hdiv hKbig
  have hKe : 2 * |p| ≤ (K : ℤ) * |e₀| := by
    have h1 : q * |e₀| = 2 * |p| * |τ| := by
      have := congrArg abs hal
      rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by linarith : (0 : ℤ) < q), abs_two] at this
      linarith
    have hτ1 : 1 ≤ |τ| := Int.one_le_abs hτ
    have h2 : 2 * |p| ≤ 2 * |p| * |τ| := by nlinarith [abs_nonneg p]
    have h3 : q * |e₀| ≤ (K : ℤ) * |e₀| := mul_le_mul_of_nonneg_right hqK (abs_nonneg _)
    linarith
  have hKeR : 2 * |(p : ℝ)| ≤ (K : ℝ) * |(e₀ : ℝ)| := by
    have := (Int.cast_le (R := ℝ)).mpr hKe
    push_cast at this; exact this
  -- the coefficient of the bin `j₀`
  have hθ : 2 * |(j₀ : ℝ) + κ| ≤ ((m ^ 3 : ℕ) : ℝ) := by
    have h1 : |(j₀ : ℝ) + κ| ≤ (A : ℝ) ^ 3 + 1 / 2 := by
      have : |(j₀ : ℝ)| ≤ (A : ℝ) ^ 3 := by
        have := (Int.cast_le (R := ℝ)).mpr hj₀A'
        push_cast at this; exact this
      calc |(j₀ : ℝ) + κ| ≤ |(j₀ : ℝ)| + |κ| := abs_add_le _ _
        _ ≤ (A : ℝ) ^ 3 + 1 / 2 := add_le_add this hκ
    have h2 : (2 * A ^ 3 + 1 : ℕ) ≤ m ^ 3 := le_trans hA3m hmm3
    have h3 : (2 * (A : ℝ) ^ 3 + 1) ≤ ((m ^ 3 : ℕ) : ℝ) := by exact_mod_cast h2
    linarith
  have hb := binc_norm_le hM0 0 ((j₀ : ℝ) + κ)
  rw [distInt_small hM0 hθ] at hb
  have hcθ : ‖c j₀‖ * (2 * |(j₀ : ℝ) + κ|) ≤ 1 := by
    have e : 2 * ((m ^ 3 : ℕ) : ℝ) * (|(j₀ : ℝ) + κ| / ((m ^ 3 : ℕ) : ℝ)) = 2 * |(j₀ : ℝ) + κ| := by
      field_simp
    rw [e] at hb; exact hb
  have hθν : |(j₀ : ℝ) + κ| * ((m : ℝ) + 1) = |(h : ℝ) + j₀ * ((m : ℝ) + 1)| := by
    rw [show (h : ℝ) + j₀ * ((m : ℝ) + 1) = ((j₀ : ℝ) + κ) * ((m : ℝ) + 1) by
      rw [hκdef]; field_simp; ring, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  have hrepR : (r : ℝ) * ((h : ℝ) + j₀ * ((m : ℝ) + 1)) = p * m := by
    have := congrArg (Int.cast : ℤ → ℝ) hrep
    push_cast at this; exact this
  have hrν : (r : ℝ) * |(h : ℝ) + j₀ * ((m : ℝ) + 1)| = |(p : ℝ)| * m := by
    have := congrArg abs hrepR
    rw [abs_mul, abs_mul, abs_of_pos hr0, abs_of_pos hmR] at this
    exact this
  have hcs1 : ‖c j₀‖ * (2 * |(p : ℝ)| * m) ≤ (r : ℝ) * ((m : ℝ) + 1) := by
    have h1 := mul_le_mul_of_nonneg_right hcθ
      (by positivity : (0 : ℝ) ≤ (r : ℝ) * ((m : ℝ) + 1))
    have e : ‖c j₀‖ * (2 * |(j₀ : ℝ) + κ|) * ((r : ℝ) * ((m : ℝ) + 1))
        = ‖c j₀‖ * (2 * |(p : ℝ)| * m) := by
      rw [show ‖c j₀‖ * (2 * |(p : ℝ)| * m) = ‖c j₀‖ * 2 * (|(p : ℝ)| * m) by ring, ← hrν, ← hθν]
      ring
    rw [e, one_mul] at h1; exact h1
  have hcs2 : ‖S j₀‖ * (2 * |(p : ℝ)|) ≤ (K : ℝ) * r * m := by
    calc ‖S j₀‖ * (2 * |(p : ℝ)|) ≤ ‖S j₀‖ * ((K : ℝ) * |(e₀ : ℝ)|) :=
          mul_le_mul_of_nonneg_left hKeR (norm_nonneg _)
      _ = (K : ℝ) * (‖S j₀‖ * |(e₀ : ℝ)|) := by ring
      _ ≤ (K : ℝ) * ((r : ℝ) * m) := mul_le_mul_of_nonneg_left hdrift (by positivity)
      _ = (K : ℝ) * r * m := by ring
  have h3 := mul_le_mul hcs1 hcs2 (by positivity) (by positivity)
  have hfin : 2 * (p : ℝ) ^ 2 * ‖E‖ * m ≤ (r : ℝ) ^ 2 * K * ((m : ℝ) + 1) * m := by
    have hp2 : (p : ℝ) ^ 2 = |(p : ℝ)| ^ 2 := (sq_abs _).symm
    calc 2 * (p : ℝ) ^ 2 * ‖E‖ * m ≤ 2 * (p : ℝ) ^ 2 * (2 * (‖c j₀‖ * ‖S j₀‖)) * m := by
          gcongr
      _ = (‖c j₀‖ * (2 * |(p : ℝ)| * m)) * (‖S j₀‖ * (2 * |(p : ℝ)|)) := by rw [hp2]; ring
      _ ≤ ((r : ℝ) * ((m : ℝ) + 1)) * ((K : ℝ) * r * m) := h3
      _ = (r : ℝ) ^ 2 * K * ((m : ℝ) + 1) * m := by ring
  exact le_of_mul_le_mul_right hfin hmR

/-- **Forcing a relation** (PROOF §3, last paragraph): a family of labels of small ℓ¹ norm that
avoids the labels of a quadratic block gives `q X ≡ τ (mod m)` with small `q`, `τ ≠ 0` -/
theorem force_relation {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (hpos : 0 < NB * N)
    (hforce : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ := by
  have hq : ∀ i < N, qLab (m + 1) X U α β (k₁ + i) < m + 1 :=
    fun i _ => bdig_lt (by omega) (by norm_num) _
  have hf := forcing (Nat.succ_pos m) NB N labB (fun i => qLab (m + 1) X U α β (k₁ + i)) hB hq hdisj
  have hne : ((sres (m + 1)).erase 0).Nonempty := by
    refine ⟨1, Finset.mem_erase.mpr ⟨one_ne_zero, ?_⟩⟩
    unfold sres
    rw [Finset.mem_Ico]
    constructor <;> omega
  obtain ⟨h, hh, hmax⟩ :=
    Finset.exists_max_image _ (fun h => ‖qsum (m + 1) X U α β k₁ N h‖) hne
  have hh' := Finset.mem_erase.mp hh
  have hposR : (0 : ℝ) < (NB : ℝ) * N := by exact_mod_cast hpos
  have hsum : (NB : ℝ) * N ≤ ‖qsum (m + 1) X U α β k₁ N h‖ * W := by
    calc (NB : ℝ) * N
        ≤ ∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖
            * ‖esum (m + 1) N (fun i => qLab (m + 1) X U α β (k₁ + i)) h'‖ := hf
      _ ≤ ∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖
            * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          apply Finset.sum_le_sum
          intro h' hh''
          exact mul_le_mul_of_nonneg_left (hmax h' hh'') (norm_nonneg _)
      _ = (∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖)
            * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          rw [Finset.sum_mul]
      _ ≤ W * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
          exact le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
            (fun _ _ _ => norm_nonneg _)) hW
      _ = ‖qsum (m + 1) X U α β k₁ N h‖ * W := mul_comm _ _
  have hWpos : 0 < W := by
    by_contra hW0
    have hW0' : W ≤ 0 := not_lt.mp hW0
    have : ‖qsum (m + 1) X U α β k₁ N h‖ * W ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (norm_nonneg _) hW0'
    linarith
  have hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ := by
    have h1 : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by
      calc 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N) := hforce
        _ ≤ A * (‖qsum (m + 1) X U α β k₁ N h‖ * W) :=
            mul_le_mul_of_nonneg_left hsum (Nat.cast_nonneg A)
        _ = A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by ring
    exact le_of_mul_le_mul_right h1 hWpos
  have hh2 : 2 * |h| ≤ m + 1 := by
    have := sres_abs hh'.2
    exact_mod_cast this
  obtain ⟨j, r, p, e₀, -, -, -, hp0, hp, -, he0, he, hdiv, -⟩ :=
    freq_lemma hm X U α β k₁ N hN G A hG hA hbig h hh'.1 hh2 hE
  rcases lt_or_gt_of_ne hp0 with hneg | hpos'
  · refine ⟨-(2 * p), -e₀, by omega, ?_, neg_ne_zero.mpr he0, by rwa [abs_neg], ?_⟩
    · rw [abs_of_neg hneg] at hp
      linarith
    · have h3 : -(2 * p) * X - -e₀ = -(2 * p * X - e₀) := by ring
      rw [h3]
      exact (dvd_neg).mpr hdiv
  · refine ⟨2 * p, e₀, by omega, ?_, he0, he, hdiv⟩
    rw [abs_of_pos hpos'] at hp
    linarith

end F12B
