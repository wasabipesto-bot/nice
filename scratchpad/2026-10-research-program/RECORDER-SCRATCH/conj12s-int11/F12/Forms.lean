import F12.Digits

/-!
# The digit forms (BLUEPRINT-F12 §2.4; written proof XII5 Lemma 1)

The square digits of both ends are an arithmetic progression modulo `m`, read modulo `b`; the cube
digit is the floor of `b` times the fractional part of a quadratic phase.
-/

namespace F12

open Finset

/-! ## Auxiliary lemmas (leg DIGITS) -/

/-- `b r / Q < b` for `r < Q`. -/
theorem mul_div_lt_of_lt' {b r Q : ℕ} (hb : 0 < b) (h : r < Q) : b * r / Q < b := by
  rw [Nat.div_lt_iff_lt_mul (by omega)]
  exact Nat.mul_lt_mul_of_pos_left h hb

/-- `x² = q m + s` with `q < m` for `x < m`. -/
theorem sq_div_lt {m x : ℕ} (hx : x < m) : x ^ 2 / m < m := by
  rw [Nat.div_lt_iff_lt_mul (by omega)]
  calc x ^ 2 = x * x := by ring
    _ < m * m := Nat.mul_lt_mul'' hx hx

/-- `(m + 1)(m N + w) / m² = N` when `N + w < m` (no carry). -/
theorem div_nocarry {m N w : ℕ} (h : N + w < m) : (m + 1) * (m * N + w) / m ^ 2 = N := by
  have h1 : N + w + 1 ≤ m := h
  have h2 := Nat.mul_le_mul_left m h1
  apply Nat.div_eq_of_lt_le
  · nlinarith
  · nlinarith

/-- `(m + 1)(m N + w) / m² = N + 1` when `N + w = l + m` with `l, w < m` (carry). -/
theorem div_carry {m N w l : ℕ} (hNw : N + w = l + m) (hl : l < m) (hw : w < m) :
    (m + 1) * (m * N + w) / m ^ 2 = N + 1 := by
  have h1 : l + 1 + m ≤ m + m := by omega
  have h2 := Nat.mul_le_mul_left m h1
  have h3 : m * (N + w) = m * (l + m) := by rw [hNw]
  apply Nat.div_eq_of_lt_le
  · nlinarith
  · nlinarith

/-- the core of `sqHi_form`, with `b = m + 1` -/
theorem sqHi_form_aux {m x k : ℕ} (hm : 2 ≤ m) :
    ((m + 1) * ((x ^ 2 * (1 + k * m)) % m ^ 2) / m ^ 2 + x ^ 2 % m) % (m + 1)
      = (x ^ 2 / m + (k + 1) * (x ^ 2 % m)) % m := by
  set s := x ^ 2 % m with hs_def
  set q := x ^ 2 / m with hq_def
  have hxq : x ^ 2 = m * q + s := (Nat.div_add_mod _ _).symm
  have hsm : s < m := Nat.mod_lt _ (by omega)
  set N := (q + k * s) % m with hN_def
  set t := (q + k * s) / m with ht_def
  have hNt : q + k * s = m * t + N := (Nat.div_add_mod _ _).symm
  have hNm : N < m := Nat.mod_lt _ (by omega)
  have hR : (x ^ 2 * (1 + k * m)) % m ^ 2 = m * N + s := by
    have hlt : m * N + s < m ^ 2 := by
      have : m * N + m ≤ m * m := by nlinarith
      rw [sq]; omega
    rw [← Nat.mod_eq_of_lt hlt]
    show Nat.ModEq _ _ _
    rw [Nat.modEq_iff_dvd]
    refine ⟨-(t : ℤ) - q * k, ?_⟩
    have hxq' : ((x : ℤ)) ^ 2 = m * q + s := by exact_mod_cast hxq
    have hNt' : (q : ℤ) + k * s = m * t + N := by exact_mod_cast hNt
    push_cast
    linear_combination (-(1 : ℤ) - k * m) * hxq' - (m : ℤ) * hNt'
  rw [hR]
  have hR2 : q + (k + 1) * s = (N + s) + m * t := by rw [add_mul, one_mul]; omega
  rw [hR2, Nat.add_mul_mod_self_left]
  rcases Nat.lt_or_ge (N + s) m with h | h
  · -- no carry
    have hq : (m + 1) * (m * N + s) / m ^ 2 = N := div_nocarry h
    rw [hq, Nat.mod_eq_of_lt h, Nat.mod_eq_of_lt (by omega)]
  · -- carry
    obtain ⟨r, hr⟩ : ∃ r, N + s = r + m := ⟨N + s - m, by omega⟩
    have hrm : r < m := by omega
    have hq : (m + 1) * (m * N + s) / m ^ 2 = N + 1 := div_carry hr hrm hsm
    rw [hq, hr, Nat.add_mod_right, Nat.mod_eq_of_lt hrm,
      show N + 1 + s = r + (m + 1) by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

/-- the core of `sqLo_form`, with `b = m + 1` -/
theorem sqLo_form_aux {m x i : ℕ} (hm : 2 ≤ m) (hx : x < m) (hs : 0 < x ^ 2 % m) :
    (m + 1) * ((x ^ 2 * (i * m + (m - 1))) % m ^ 2) / m ^ 2
      = ((i * (x ^ 2 % m) + (m - 1 - x ^ 2 / m)) % m + x ^ 2 % m + 1) % (m + 1) := by
  set s := x ^ 2 % m with hs_def
  set q := x ^ 2 / m with hq_def
  have hxq : x ^ 2 = m * q + s := (Nat.div_add_mod _ _).symm
  have hsm : s < m := Nat.mod_lt _ (by omega)
  have hqm : q < m := sq_div_lt hx
  obtain ⟨e, he⟩ : ∃ e, e = m - 1 - q := ⟨_, rfl⟩
  have he' : e + q + 1 = m := by omega
  rw [← he]
  set l := (i * s + e) % m with hl_def
  set t2 := (i * s + e) / m with ht2_def
  have hl : i * s + e = m * t2 + l := (Nat.div_add_mod _ _).symm
  have hlm : l < m := Nat.mod_lt _ (by omega)
  set N := (l + s) % m with hN_def
  set t1 := (l + s) / m with ht1_def
  have hN : l + s = m * t1 + N := (Nat.div_add_mod _ _).symm
  have hNm : N < m := Nat.mod_lt _ (by omega)
  obtain ⟨w, hw⟩ : ∃ w, w = m - s := ⟨_, rfl⟩
  have hw' : w + s = m := by omega
  have hR : (x ^ 2 * (i * m + (m - 1))) % m ^ 2 = m * N + w := by
    have hlt : m * N + w < m ^ 2 := by
      have : m * N + m ≤ m * m := by nlinarith
      rw [sq]; omega
    rw [← Nat.mod_eq_of_lt hlt]
    show Nat.ModEq _ _ _
    rw [Nat.modEq_iff_dvd]
    refine ⟨1 - ((t1 : ℤ) + t2) - q * i - q, ?_⟩
    have hxq' : ((x : ℤ)) ^ 2 = m * q + s := by exact_mod_cast hxq
    have hl' : (i : ℤ) * s + e = m * t2 + l := by exact_mod_cast hl
    have hN' : (l : ℤ) + s = m * t1 + N := by exact_mod_cast hN
    have he'' : (e : ℤ) + q + 1 = m := by exact_mod_cast he'
    have hw'' : (w : ℤ) + s = m := by exact_mod_cast hw'
    have hm1 : ((m - 1 : ℕ) : ℤ) = m - 1 := by omega
    push_cast [hm1]
    linear_combination (-(m : ℤ)) * hN' - (m : ℤ) * hl' - ((i : ℤ) * m + m - 1) * hxq'
      + (m : ℤ) * he'' + hw''
  rw [hR]
  rcases Nat.lt_or_ge (l + s) m with h | h
  · -- `N = l + s ≥ s`: the remainder carries
    have hNe : N = l + s := by rw [hN_def]; exact Nat.mod_eq_of_lt h
    have hq : (m + 1) * (m * N + w) / m ^ 2 = N + 1 :=
      div_carry (l := l) (by omega) hlm (by omega)
    rw [hq, Nat.mod_eq_of_lt (by omega)]
    omega
  · -- `N = l + s - m < s`: no carry
    have hNe : N + m = l + s := by
      have h2 : l + s - m < m := by omega
      have : N = l + s - m := by
        rw [hN_def, Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt h2]
      omega
    have hq : (m + 1) * (m * N + w) / m ^ 2 = N := div_nocarry (by omega)
    rw [hq, show l + s + 1 = N + (m + 1) by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

/-- `b ∣ (y mod b) - y` in `ℤ`. -/
theorem natCast_mod_sub_dvd (y b : ℕ) : (b : ℤ) ∣ ((y % b : ℕ) : ℤ) - y := by
  rw [Int.natCast_mod, Int.emod_def]
  exact ⟨-((y : ℤ) / b), by ring⟩

/-! ## The square digits -/

theorem sqHi_lt {b x k : ℕ} (hb : 2 ≤ b) : sqHi b x k < b := by
  unfold sqHi
  have : 0 < b - 1 := by omega
  exact mul_div_lt_of_lt' (by omega) (Nat.mod_lt _ (by positivity))

theorem sqLo_lt {b x i : ℕ} (hb : 2 ≤ b) : sqLo b x i < b := by
  unfold sqLo
  have : 0 < b - 1 := by omega
  exact mul_div_lt_of_lt' (by omega) (Nat.mod_lt _ (by positivity))

theorem cubeDig_lt {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) : cubeDig b x k < b := by
  unfold cubeDig
  have hQ : (0 : ℤ) < (((b - 1 : ℕ) : ℤ)) ^ 3 := by
    have : (1 : ℤ) ≤ ((b - 1 : ℕ) : ℤ) := by omega
    positivity
  have h1 := Int.emod_lt_of_pos (cubeNum (b - 1) x k) hQ
  apply mul_div_lt_of_lt' (by omega)
  have : 0 < b - 1 := by omega
  rw [Int.toNat_lt' (by positivity)]
  push_cast
  exact h1

/-- XII5 Lemma 1(b): with `x² = q m + s`, `(sqHi k + s) mod b = (q + (k+1) s) mod m`. -/
theorem sqHi_form {b x k : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (sqHi b x k + x ^ 2 % (b - 1)) % b
      = (x ^ 2 / (b - 1) + (k + 1) * (x ^ 2 % (b - 1))) % (b - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [sqHi, Nat.add_sub_cancel]
  exact sqHi_form_aux (by omega)

/-- XII5 Lemma 1(a) (positions `i ≥ 2` are the ones used): with `x² = q m + s`,
`sqLo i = ((i s + (m - 1 - q)) mod m + s + 1) mod b`. -/
theorem sqLo_form {b x i : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    sqLo b x i
      = ((i * (x ^ 2 % (b - 1)) + (b - 2 - x ^ 2 / (b - 1))) % (b - 1) + x ^ 2 % (b - 1) + 1) % b := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [sqLo, Nat.add_sub_cancel] at hx hs ⊢
  rw [show m + 1 - 2 = m - 1 by omega]
  exact sqLo_form_aux (by omega) hx hs

/-- the square digits in the form used by the certificate: `y ≡ A + (l₀ + p s) mod m (mod b)` -/
theorem sqHi_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqHi b x p : ℤ) - (-((x ^ 2 % (b - 1) : ℕ) : ℤ)
      + (((x ^ 2 / (b - 1) + x ^ 2 % (b - 1)) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ)) := by
  have h := sqHi_form (k := p) hb hx hs
  rw [show x ^ 2 / (b - 1) + (p + 1) * (x ^ 2 % (b - 1))
    = (x ^ 2 / (b - 1) + x ^ 2 % (b - 1)) + p * (x ^ 2 % (b - 1)) by ring] at h
  rw [← h]
  have h2 := dvd_neg.mpr (natCast_mod_sub_dvd (sqHi b x p + x ^ 2 % (b - 1)) b)
  push_cast at h2 ⊢
  convert h2 using 1
  ring

theorem sqLo_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqLo b x (p + 1) : ℤ) - ((((x ^ 2 % (b - 1) : ℕ) : ℤ) + 1)
      + (((x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1))) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ)) := by
  have h := sqLo_form (i := p + 1) hb hx hs
  rw [show (p + 1) * (x ^ 2 % (b - 1)) + (b - 2 - x ^ 2 / (b - 1))
    = (x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1))) + p * (x ^ 2 % (b - 1)) by ring] at h
  set l := ((x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1))) + p * (x ^ 2 % (b - 1))) % (b - 1)
  set s := x ^ 2 % (b - 1)
  rw [h]
  have h2 := natCast_mod_sub_dvd (l + s + 1) b
  push_cast at h2 ⊢
  convert h2 using 1
  ring

/-! ## The cube digit as the floor of a phase -/

theorem cubeDig_eq_floor {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) :
    cubeDig b x k = ⌊(b : ℝ) * Int.fract (phase (b - 1) x k)⌋₊ := by
  unfold cubeDig phase
  set M : ℕ := (b - 1) ^ 3 with hM
  have hMz : (((b - 1 : ℕ) : ℤ)) ^ 3 = ((M : ℕ) : ℤ) := by rw [hM]; push_cast; rfl
  have hMr : ((b - 1 : ℕ) : ℝ) ^ 3 = ((M : ℕ) : ℝ) := by rw [hM]; push_cast; rfl
  have hMpos : (0 : ℤ) < (M : ℤ) := by
    have : 1 ≤ b - 1 := by omega
    rw [hM]; positivity
  rw [hMz, hMr, Int.fract_div_intCast_eq_div_intCast_mod]
  have h0 := Int.emod_nonneg (cubeNum (b - 1) x k) hMpos.ne'
  set r := cubeNum (b - 1) x k % (M : ℤ)
  have hr : ((r : ℤ) : ℝ) = ((r.toNat : ℕ) : ℝ) := by
    have : (r.toNat : ℤ) = r := Int.toNat_of_nonneg h0
    rw [← this]; push_cast; rw [this]
  rw [hr, ← mul_div_assoc, ← Nat.cast_mul, Nat.floor_div_eq_div]

/-- `b · phase` is never an integer (so a phase never sits on the boundary of a digit cell) -/
theorem phase_not_int {b x : ℕ} (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (k z : ℤ) :
    (b : ℝ) * phase (b - 1) x k ≠ z := by
  intro h
  set m := b - 1 with hm_def
  have hm2 : 2 ≤ m := hp.two_le
  have hb : b = m + 1 := by omega
  unfold phase at h
  have hmr : (m : ℝ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have h' : (b : ℤ) * cubeNum m x k = z * (m : ℤ) ^ 3 := by
    have : (b : ℝ) * (cubeNum m x k : ℝ) = z * (m : ℝ) ^ 3 := by
      field_simp at h; linarith
    exact_mod_cast this
  have hpz : Prime (m : ℤ) := Nat.prime_iff_prime_int.mp hp
  have hdvd : (m : ℤ) ∣ (b : ℤ) * cubeNum m x k := by
    rw [h']; exact Dvd.intro_left (z * (m : ℤ) ^ 2) (by ring)
  unfold cubeNum at hdvd
  rcases hpz.dvd_or_dvd hdvd with h1 | h1
  · -- `m ∣ b = m + 1`
    rw [hb] at h1; push_cast at h1
    have : (m : ℤ) ∣ 1 := by
      have := dvd_sub h1 (dvd_refl (m : ℤ)); simpa using this
    have := Int.eq_one_of_dvd_one (by positivity) this
    omega
  rcases hpz.dvd_or_dvd h1 with h2 | h2
  · apply hx
    have := hpz.dvd_of_dvd_pow h2
    exact_mod_cast this
  · have : (m : ℤ) ∣ 1 := by
      have h3 : (m : ℤ) ∣ (m : ℤ) ^ 2 * (k * (k - 1) / 2) + m * k :=
        dvd_add (Dvd.intro ((m : ℤ) * (k * (k - 1) / 2)) (by ring)) (Dvd.intro k rfl)
      have := dvd_sub h2 h3; simpa using this
    have := Int.eq_one_of_dvd_one (by positivity) this
    omega

/-- the phase is a real quadratic polynomial in `k` -/
theorem phase_eq (m x : ℕ) (hm : 0 < m) (k : ℤ) :
    phase m x k = (x : ℝ) ^ 3 * ((k : ℝ) * (k - 1) / 2) / m + (x : ℝ) ^ 3 / (m : ℝ) ^ 2 * k
      + (x : ℝ) ^ 3 / (m : ℝ) ^ 3 := by
  unfold phase cubeNum
  have h2 := two_mul_choose_int k
  have hc : ((k * (k - 1) / 2 : ℤ) : ℝ) = (k : ℝ) * (k - 1) / 2 := by
    have : (2 : ℝ) * ((k * (k - 1) / 2 : ℤ) : ℝ) = (k : ℝ) * (k - 1) := by exact_mod_cast h2
    linarith
  have hmr : (m : ℝ) ≠ 0 := by positivity
  push_cast
  rw [hc]
  field_simp

end F12
