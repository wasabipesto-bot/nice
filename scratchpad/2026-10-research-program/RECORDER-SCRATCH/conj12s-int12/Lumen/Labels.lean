import Address

/- Contributor: Lumen, model GPT-6. Pass between fractional and integer labels. -/
namespace Lumen.Address
open F12S F12S.C70

theorem rat_digit (m q : ℕ) (N : ℤ) (hq : 0 < q) :
    digit m ((N : ℝ) / q) = ((m : ℤ)+1) * (N % (q : ℤ)) / (q : ℤ) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have he : Int.fract ((N : ℝ) / q) = ((N % (q : ℤ) : ℤ) : ℝ) / q := by
    unfold Int.fract
    rw [Int.floor_div_natCast, Int.floor_intCast, Int.emod_def]
    push_cast
    field_simp
  unfold digit
  rw [he, ← mul_div_assoc, Int.floor_div_natCast]
  have h : ((m : ℝ)+1) * ((N % (q : ℤ) : ℤ) : ℝ) =
      ((((m : ℤ)+1) * (N % (q : ℤ)) : ℤ) : ℝ) := by push_cast; rfl
  rw [h, Int.floor_intCast]

theorem square_eq {m : ℕ} (hm : 0 < m) (x : ℕ) (ε a : ℤ) :
    square m x ε a =
    ((m : ℤ)+1) * (((x : ℤ)^2*(ε+(m : ℤ)*a)) % (m : ℤ)^2) / (m : ℤ)^2 := by
  have h := rat_digit m (m^2) ((x : ℤ)^2*(ε+(m : ℤ)*a)) (by positivity)
  push_cast at h
  exact h

noncomputable def phase (m x : ℕ) (k : ℤ) : ℝ :=
  (x : ℝ)^3 * ((k : ℝ)*((k : ℝ)-1)/2) +
    (x : ℝ)^3*k/m + (x : ℝ)^3/(m : ℝ)^2

theorem cube_eq {m : ℕ} (hm : 0 < m) (x : ℕ) (k : ℤ) :
    digit m (phase m x k / m) = lab m ((x : ℤ)^3) k := by
  have h := rat_digit m (m^3) ((x : ℤ)^3*poly m k) (by positivity)
  push_cast at h
  rw [lab_eq_rho _ _ _ (by positivity)]
  suffices he : phase m x k / m = (x : ℝ)^3 * (poly m k : ℝ) / (m : ℝ)^3 by
    rw [he]
    exact h
  obtain ⟨u,hu⟩ := Int.even_mul_pred_self k
  have hu' : (k : ℝ) * ((k : ℝ)-1) = (u : ℝ)+u := by exact_mod_cast hu
  have hd : k * (k-1)/2 = u := by rw [hu]; omega
  unfold phase poly
  rw [hd, hu']
  push_cast
  field_simp
  ring

theorem square_period {m x : ℕ} (hm : 0 < m) (ε a a' : ℤ)
    (ha : a ≡ a' [ZMOD (M m x : ℤ)]) :
    square m x ε a = square m x ε a' := by
  rw [square_eq hm, square_eq hm]
  obtain ⟨c,hc⟩ := period_dvd m x _ (Int.modEq_iff_dvd.mp ha)
  have h : (x : ℤ)^2*(ε+(m : ℤ)*a) ≡ (x : ℤ)^2*(ε+(m : ℤ)*a')
      [ZMOD (m : ℤ)^2] := by
    refine Int.modEq_iff_dvd.mpr ⟨c, ?_⟩
    linear_combination (m : ℤ)*hc
  rw [h.eq]

theorem pow_sq (m : ℤ) (a : ℕ) :
    (m+1)^a ≡ 1+m*(a : ℤ) [ZMOD m^2] := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ (m+1) a]
    refine (ih.mul_right _).trans (Int.modEq_iff_dvd.mpr ⟨-(a : ℤ), ?_⟩)
    push_cast
    ring

theorem square_high {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    (fracDig (m+1) (x^2) ((m+1-1)^2) (a+1) : ℤ) = square m x 1 a := by
  rw [square_eq hm]
  unfold fracDig
  rw [Nat.add_sub_cancel]
  push_cast
  rw [show ((m : ℤ)+1)^(a+1)*(x : ℤ)^2 =
      ((m : ℤ)+1)*((x : ℤ)^2*((m : ℤ)+1)^a) by ring,
      mul_div_mod _ _ _ (by positivity) (by positivity),
      ((pow_sq m a).mul_left ((x : ℤ)^2)).eq]


/-- The addition of 1 cannot reach the kth place, since b² does not divide y. -/
theorem carry {b y m x v k : ℕ} (hb : 2 ≤ b) (hx : x < b) (h₁ : 1 ≤ x)
    (hk : 2 ≤ k) (hv : k < v)
    (hy : (b : ℤ)^v ∣ (y : ℤ)*(m : ℤ)^2 - (x : ℤ)^2) :
    1 ≤ y ∧ Niceness.dig b y k = Niceness.dig b (y-1) k := by
  have hb' : (0 : ℤ) < b := by omega
  have hn : ¬ b^k ∣ y := by
    intro h
    have h' : (b : ℤ)^k ∣ (y : ℤ) := by exact_mod_cast h
    have hd := dvd_sub (dvd_mul_of_dvd_left h' ((m : ℤ)^2))
      ((pow_dvd_pow (b : ℤ) hv.le).trans hy)
    rw [sub_sub_cancel] at hd
    have he := (pow_dvd_pow (b : ℤ) hk).trans hd
    have he' := Int.le_of_dvd (by positivity : 0 < (x : ℤ)^2) he
    have hx' : (x : ℤ) < b := by omega
    have : (x : ℤ)^2 < (b : ℤ)^2 := by gcongr
    omega
  have hr := Nat.mod_lt y (by positivity : 0 < b^k)
  have he := Nat.mod_add_div y (b^k)
  rw [Nat.mul_comm (b^k)] at he
  have hne : y % b^k ≠ 0 := fun hz => hn (Nat.dvd_of_mod_eq_zero hz)
  refine ⟨by omega, ?_⟩
  have hq : (y-1)/b^k = y/b^k := by
    apply Nat.div_eq_of_lt_le
    · omega
    · rw [Nat.add_mul, Nat.one_mul]
      omega
  unfold Niceness.dig
  rw [hq]


theorem low_residue (m x : ℤ) (a : ℕ) :
    (m^2 : ℤ) ∣ (x^2*(-1+m*a) % m^2)*(m+1)^a - (m^2-x^2) := by
  have h := (Int.mod_modEq (x^2*(-1+m*a)) (m^2)).mul (pow_sq m a)
  apply Int.modEq_iff_dvd.mp
  refine Int.ModEq.trans ?_ h.symm
  refine Int.modEq_iff_dvd.mpr ⟨x^2*(a : ℤ)^2-1, ?_⟩
  ring

theorem square_low {m x v y k : ℕ} (hm : 2 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (hy : y < (m+1)^v)
    (hd : ((m+1 : ℕ) : ℤ)^v ∣ (y : ℤ)*(((m+1 : ℕ) : ℤ)-1)^2 - (x : ℤ)^2)
    (hk : 2 ≤ k) (hv : k < v) :
    (Niceness.dig (m+1) y k : ℤ) = square m x (-1) ((k+1 : ℕ) : ℤ) := by
  rw [show ((m+1 : ℕ) : ℤ)-1 = m by omega] at hd
  obtain ⟨hy', hc⟩ := carry (m := m) (by omega) (by omega) h₁ hk hv hd
  let r := (x : ℤ)^2*(-1+(m : ℤ)*((k+1 : ℕ) : ℤ)) % (m : ℤ)^2
  have hq : (0 : ℤ) < (m : ℤ)^2 := by positivity
  have hr : 0 ≤ r := Int.emod_nonneg _ hq.ne'
  have hr' : r < (m : ℤ)^2 := Int.emod_lt_of_pos _ hq
  have hp : x^2 < m^2 := Nat.pow_lt_pow_left hx (by decide)
  have hp' : 0 < x^2 := by positivity
  have hrem : ((m^2-x^2 : ℕ) : ℤ) = (m : ℤ)^2 - (x : ℤ)^2 := by
    rw [Nat.cast_sub hp.le]
    push_cast
    rfl
  have hd' : ((m+1 : ℕ) : ℤ)^v ∣ ((y-1 : ℕ) : ℤ)*((m^2 : ℕ) : ℤ) +
      ((m^2-x^2 : ℕ) : ℤ) := by
    rw [hrem, Nat.cast_sub hy', Nat.cast_one, Nat.cast_pow]
    convert hd using 1
    ring
  have hrd : ((m^2 : ℕ) : ℤ) ∣ (r.toNat : ℤ)*((m+1 : ℕ) : ℤ)^(k+1) -
      ((m^2-x^2 : ℕ) : ℤ) := by
    rw [Int.toNat_of_nonneg hr, hrem, Nat.cast_pow, Nat.cast_add, Nat.cast_one]
    exact low_residue m x (k+1)
  have hrp : 0 < r.toNat := by
    by_contra! hz
    rw [show r.toNat = 0 by omega, Nat.cast_zero, zero_mul, zero_sub, dvd_neg] at hrd
    have hle := Nat.le_of_dvd (show 0 < m^2 - x^2 by omega) (Int.natCast_dvd_natCast.mp hrd)
    omega
  have hrl : r.toNat < m^2 := by
    zify
    rw [Int.toNat_of_nonneg hr]
    exact hr'
  have he := badic_digit (m+1) (m^2) (m^2-x^2) v (y-1) k r.toNat
    (by omega) (Nat.Coprime.pow_right _ (by simp)) (by omega) (by omega)
    (by omega) hd' hv hrp hrl hrd
  rw [hc, he, square_eq (by omega)]
  push_cast
  rw [Int.toNat_of_nonneg hr]
  unfold r
  push_cast
  rfl

#print axioms cube_eq
#print axioms square_high
#print axioms square_low
#print axioms square_period
end Lumen.Address
