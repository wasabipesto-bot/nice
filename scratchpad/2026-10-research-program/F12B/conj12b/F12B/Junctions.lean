import F12B.Defs

/-!
# F12B.Junctions: digits of `N` from an expansion `m^p N = Σ_t z_t b^(e_t)` (PROOF §2, formula (1);
CHECK-A GAP 3)
-/

namespace F12B

open Finset

variable {n : ℕ}

theorem split_hi_lo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    ∑ t, z t * (b : ℤ) ^ e t = Zhi b e z k * (b : ℤ) ^ (k + 1) + Zlo b e z k := by
  unfold Zhi Zlo
  rw [Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun t _ => ?_
  rcases lt_or_ge k (e t) with h | h
  · have h' : ¬ e t ≤ k := by omega
    simp only [h, h', ↓reduceIte, add_zero]
    rw [mul_assoc, ← pow_add]
    congr 2
    omega
  · have h' : ¬ k < e t := by omega
    simp only [h, h', ↓reduceIte, zero_mul, zero_add]

/-- the part below `k` is small when the junctions at or below `k` are at least `q` below -/
theorem Zlo_bound {b : ℕ} (hb : 1 ≤ b) (e : Fin n → ℕ) (z : Fin n → ℤ) (k q : ℕ)
    (hfree : ∀ t, e t ≤ k → e t + q ≤ k) :
    |Zlo b e z k| ≤ (∑ t, |z t|) * (b : ℤ) ^ (k - q) := by
  have hb' : (1 : ℤ) ≤ b := by exact_mod_cast hb
  unfold Zlo
  calc |∑ t, (if e t ≤ k then z t * (b : ℤ) ^ e t else 0)|
      ≤ ∑ t, |(if e t ≤ k then z t * (b : ℤ) ^ e t else 0)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ t, |z t| * (b : ℤ) ^ (k - q) := by
        refine Finset.sum_le_sum fun t _ => ?_
        split_ifs with h
        · rw [abs_mul, abs_pow, Nat.abs_cast]
          have := hfree t h
          exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hb' (by omega)) (abs_nonneg _)
        · rw [abs_zero]; positivity
    _ = (∑ t, |z t|) * (b : ℤ) ^ (k - q) := (Finset.sum_mul _ _ _).symm

/-- the part above `k` modulo `m²` (`b = m + 1`) -/
theorem Zhi_mod_sq (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 2 ∣ Zhi (m + 1) e z k - sY m (JX e z k) (JU e z k) k := by
  simp only [Zhi, sY, JX, JU, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  refine Finset.dvd_sum fun t _ => ?_
  split_ifs with h
  · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_lt h
    rw [hj, show k + j + 1 - k - 1 = j by omega]
    have hp := (Nat.modEq_iff_dvd.mp (F12.pow_b_mod_sq m j))
    push_cast at hp ⊢
    obtain ⟨r, hr⟩ := hp
    exact ⟨-(z t) * r, by linear_combination (-(z t)) * hr⟩
  · simp

/-- the binomial identity `C(e - k - 1, 2) = C(e - 1, 2) - k (e - 2) + C(k, 2)` behind formula (1),
with `e = k + j + 1` -/
theorem choose_shift (k j : ℕ) :
    (((k + j).choose 2 : ℕ) : ℤ)
      = ((j.choose 2 : ℕ) : ℤ) + ((k : ℤ) + j - 1) * k - ((k.choose 2 : ℕ) : ℤ) := by
  have h1 := F12.choose_two_mul_two (k + j)
  have h2 := F12.choose_two_mul_two j
  have h3 := F12.choose_two_mul_two k
  push_cast at h1
  have h4 : (2 : ℤ) * (((k + j).choose 2 : ℕ) : ℤ)
      = 2 * (((j.choose 2 : ℕ) : ℤ) + ((k : ℤ) + j - 1) * k - ((k.choose 2 : ℕ) : ℤ)) := by
    linear_combination h1 - h2 + h3
  linarith

/-- the part above `k` modulo `m³` (`b = m + 1`): formula (1) of the written proof -/
theorem Zhi_mod_cube (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 3 ∣ Zhi (m + 1) e z k
      - qY m (JX e z k) (JU e z k) (JA e z k) (-(JU e z k - 2 * JX e z k)) k := by
  simp only [Zhi, qY, JX, JU, JA, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
  refine Finset.dvd_sum fun t _ => ?_
  split_ifs with h
  · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_lt h
    rw [hj, show k + j + 1 - k - 1 = j by omega, show k + j + 1 - 1 = k + j by omega]
    have hc := choose_shift k j
    have hp := (Nat.modEq_iff_dvd.mp (F12.pow_b_mod_cube m j))
    push_cast at hp ⊢
    obtain ⟨r, hr⟩ := hp
    exact ⟨-(z t) * r, by linear_combination (-(z t)) * hr - ((m : ℤ) ^ 2 * z t) * hc⟩
  · simp

/-- between junctions the three sums do not change -/
theorem J_const (e : Fin n → ℕ) (z : Fin n → ℤ) {k₁ k : ℕ} (hk : k₁ ≤ k)
    (hfree : ∀ t, e t ≤ k₁ ∨ k < e t) :
    JX e z k = JX e z k₁ ∧ JU e z k = JU e z k₁ ∧ JA e z k = JA e z k₁ := by
  have hc : ∀ t, (k < e t ↔ k₁ < e t) := fun t => by rcases hfree t with h | h <;> omega
  refine ⟨?_, ?_, ?_⟩ <;>
    exact Finset.sum_congr rfl fun t _ => by simp only [hc t]

/-- the part below `k`, scaled by `b^q`, when the junctions at or below `k` are `q` below -/
theorem Zlo_mul_bound {b : ℕ} (e : Fin n → ℕ) (z : Fin n → ℤ) (k q : ℕ) (hb : 1 ≤ b)
    (hfree : ∀ t, e t ≤ k → e t + q ≤ k) :
    |Zlo b e z k| * (b : ℤ) ^ q ≤ (∑ t, |z t|) * (b : ℤ) ^ k := by
  have hb' : (1 : ℤ) ≤ b := by exact_mod_cast hb
  unfold Zlo
  calc |∑ t, (if e t ≤ k then z t * (b : ℤ) ^ e t else 0)| * (b : ℤ) ^ q
      ≤ (∑ t, |(if e t ≤ k then z t * (b : ℤ) ^ e t else 0)|) * (b : ℤ) ^ q :=
        mul_le_mul_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) (by positivity)
    _ = ∑ t, |(if e t ≤ k then z t * (b : ℤ) ^ e t else 0)| * (b : ℤ) ^ q := Finset.sum_mul _ _ _
    _ ≤ ∑ t, |z t| * (b : ℤ) ^ k := by
        refine Finset.sum_le_sum fun t _ => ?_
        split_ifs with h
        · rw [abs_mul, abs_pow, Nat.abs_cast, mul_assoc, ← pow_add]
          have := hfree t h
          exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hb' (by omega)) (abs_nonneg _)
        · rw [abs_zero, zero_mul]; positivity
    _ = (∑ t, |z t|) * (b : ℤ) ^ k := (Finset.sum_mul _ _ _).symm

/-- `(2m)^p < b^(p+1)` for `p = 2, 3` and `b ≥ 3` -/
theorem two_m_pow_lt {b p : ℕ} (hb : 3 ≤ b) (hp : p = 2 ∨ p = 3) :
    (2 * ((b : ℤ) - 1)) ^ p < (b : ℤ) ^ (p + 1) := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le hb
  push_cast
  have hx : (0 : ℤ) ≤ x := by positivity
  rcases hp with rfl | rfl
  · have e : (3 + (x : ℤ)) ^ (2 + 1) - (2 * (3 + (x : ℤ) - 1)) ^ 2
        = (x : ℤ) ^ 3 + 5 * (x : ℤ) ^ 2 + 11 * x + 11 := by ring
    nlinarith [pow_nonneg hx 3, pow_nonneg hx 2]
  · have e : (3 + (x : ℤ)) ^ (3 + 1) - (2 * (3 + (x : ℤ) - 1)) ^ 3
        = (x : ℤ) ^ 4 + 4 * (x : ℤ) ^ 3 + 6 * (x : ℤ) ^ 2 + 12 * x + 17 := by ring
    nlinarith [pow_nonneg hx 4, pow_nonneg hx 3, pow_nonneg hx 2]

/-- **the digit at a position `p + 1` above the last junction**: `⌊b {Z/m^p}⌋` when the phase is
not zero, and `0` or `b - 1` when it is -/
theorem dig_of_junctions {b N p k : ℕ} (hb : 3 ≤ b) (hp : p = 2 ∨ p = 3)
    (e : Fin n → ℕ) (z : Fin n → ℤ)
    (hexp : ((b : ℤ) - 1) ^ p * (N : ℤ) = ∑ t, z t * (b : ℤ) ^ e t)
    (hz : ∑ t, |z t| ≤ (2 * ((b : ℤ) - 1)) ^ p)
    (hfree : ∀ t, e t ≤ k → e t + p + 1 ≤ k) :
    (¬ ((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = bdig b p (Zhi b e z k)) ∧
    (((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = 0 ∨ Niceness.dig b N k = b - 1) := by
  have hbk : (0 : ℤ) < (b : ℤ) ^ k := by positivity
  have hE : ((b : ℤ) - 1) ^ p * N = Zhi b e z k * (b : ℤ) ^ (k + 1) + Zlo b e z k := by
    rw [hexp, split_hi_lo]
  -- the part below `k` is less than `b^k` in absolute value
  have hlo : |Zlo b e z k| < (b : ℤ) ^ k := by
    have hmul := Zlo_mul_bound (b := b) e z k (p + 1) (by omega) (fun t ht => by
      have := hfree t ht; omega)
    have hpow := two_m_pow_lt hb hp
    have h3 : |Zlo b e z k| * (b : ℤ) ^ (p + 1) < (b : ℤ) ^ k * (b : ℤ) ^ (p + 1) :=
      calc |Zlo b e z k| * (b : ℤ) ^ (p + 1) ≤ (∑ t, |z t|) * (b : ℤ) ^ k := hmul
        _ ≤ (2 * ((b : ℤ) - 1)) ^ p * (b : ℤ) ^ k := mul_le_mul_of_nonneg_right hz hbk.le
        _ < (b : ℤ) ^ (p + 1) * (b : ℤ) ^ k := mul_lt_mul_of_pos_right hpow hbk
        _ = (b : ℤ) ^ k * (b : ℤ) ^ (p + 1) := mul_comm _ _
    exact lt_of_mul_lt_mul_right h3 (by positivity)
  obtain ⟨hlo1, hlo2⟩ := abs_lt.mp hlo
  have hm0 : (0 : ℤ) ≤ ((b : ℤ) - 1) ^ p := pow_nonneg (by omega) p
  have hN0 : (0 : ℤ) ≤ ((b : ℤ) - 1) ^ p * N := mul_nonneg hm0 (by positivity)
  have hbk1 : (b : ℤ) ^ (k + 1) = (b : ℤ) * (b : ℤ) ^ k := by ring
  have hb3 : (3 : ℤ) ≤ b := by exact_mod_cast hb
  have hdig : ((Niceness.dig b N k : ℕ) : ℤ) = (N : ℤ) / (b : ℤ) ^ k % (b : ℤ) := by
    unfold Niceness.dig; push_cast; rfl
  have hcast : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by omega
  constructor
  · intro hnd
    -- the part above `k` is nonnegative
    have hZ0 : 0 ≤ Zhi b e z k := by
      by_contra hneg
      have h1 : Zhi b e z k ≤ -1 := by omega
      have h2 : Zhi b e z k * (b : ℤ) ^ (k + 1) ≤ -1 * (b : ℤ) ^ (k + 1) :=
        mul_le_mul_of_nonneg_right h1 (by positivity)
      have h3 : (3 : ℤ) * (b : ℤ) ^ k ≤ (b : ℤ) * (b : ℤ) ^ k :=
        mul_le_mul_of_nonneg_right hb3 hbk.le
      have hE' := hE
      rw [hbk1] at h2 hE'
      linarith
    obtain ⟨Z, hZ⟩ := Int.eq_ofNat_of_zero_le hZ0
    have hQ : ((b : ℤ) - 1) ^ p = (((b - 1) ^ p : ℕ) : ℤ) := by push_cast [hcast]; rfl
    have hQpos : 0 < (b - 1) ^ p := pow_pos (by omega) _
    have hcop : Nat.Coprime ((b - 1) ^ p) b := by
      apply Nat.Coprime.pow_left
      have : b = (b - 1) + 1 := by omega
      conv => rhs; rw [this]
      exact (Nat.coprime_self_add_right).mpr (Nat.coprime_one_right _)
    have hnd' : ¬ (b - 1) ^ p ∣ b * Z := by
      intro hd
      apply hnd
      rw [hZ, hQ]
      exact Int.natCast_dvd_natCast.mpr (hcop.dvd_of_dvd_mul_left hd)
    have h1 : (b - 1) ^ p * N < Z * b ^ (k + 1) + b ^ k := by
      have : ((((b - 1) ^ p * N : ℕ)) : ℤ) < ((Z * b ^ (k + 1) + b ^ k : ℕ) : ℤ) := by
        push_cast
        rw [← hZ]
        have := hE
        rw [hQ] at this
        push_cast at this
        linarith
      exact_mod_cast this
    have h2 : Z * b ^ (k + 1) < (b - 1) ^ p * N + b ^ k := by
      have : ((Z * b ^ (k + 1) : ℕ) : ℤ) < ((((b - 1) ^ p * N + b ^ k : ℕ)) : ℤ) := by
        push_cast
        rw [← hZ]
        have := hE
        rw [hQ] at this
        push_cast at this
        linarith
      exact_mod_cast this
    rw [F12.dig_of_approx (by omega) hQpos hnd' h1 h2]
    unfold bdig
    rw [hZ, ← Nat.cast_pow, ← Int.natCast_mod, Int.toNat_natCast]
  · rintro ⟨y, hy⟩
    have hm1 : (1 : ℤ) ≤ ((b : ℤ) - 1) ^ p := one_le_pow₀ (by omega)
    set w : ℤ := (N : ℤ) - y * (b : ℤ) ^ (k + 1) with hw
    have hZlo : Zlo b e z k = ((b : ℤ) - 1) ^ p * w := by
      rw [hw, mul_sub, hE, hy]; ring
    have hwlt : |w| < (b : ℤ) ^ k := by
      have : |w| ≤ |Zlo b e z k| := by
        rw [hZlo, abs_mul, abs_of_nonneg hm0]
        nlinarith [abs_nonneg w]
      linarith
    obtain ⟨hw1, hw2⟩ := abs_lt.mp hwlt
    have hNw : (N : ℤ) = w + (y * b) * (b : ℤ) ^ k := by rw [hw, hbk1]; ring
    rcases le_or_gt 0 w with hw0 | hw0
    · left
      have hq : (N : ℤ) / (b : ℤ) ^ k = y * b := by
        rw [hNw, Int.add_mul_ediv_right _ _ hbk.ne', Int.ediv_eq_zero_of_lt hw0 hw2, zero_add]
      have : ((Niceness.dig b N k : ℕ) : ℤ) = 0 := by
        rw [hdig, hq, Int.mul_emod_left]
      exact_mod_cast this
    · right
      have hq : (N : ℤ) / (b : ℤ) ^ k = y * b - 1 := by
        have : (N : ℤ) = (w + (b : ℤ) ^ k) + (y * b - 1) * (b : ℤ) ^ k := by rw [hNw]; ring
        rw [this, Int.add_mul_ediv_right _ _ hbk.ne', Int.ediv_eq_zero_of_lt (by linarith)
          (by linarith), zero_add]
      have hr : (y * b - 1) % (b : ℤ) = (b : ℤ) - 1 := by
        have : y * b - 1 = ((b : ℤ) - 1) + (y - 1) * b := by ring
        rw [this, Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by omega)]
      have : ((Niceness.dig b N k : ℕ) : ℤ) = ((b - 1 : ℕ) : ℤ) := by
        rw [hdig, hq, hr, hcast]
      exact_mod_cast this

/-- `bdig` depends on the phase numerator modulo `m^p` only -/
theorem bdig_congr {b p : ℕ} {Y Y' : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y - Y') :
    bdig b p Y = bdig b p Y' := by
  have e : Y % (((b - 1 : ℕ) : ℤ)) ^ p = Y' % (((b - 1 : ℕ) : ℤ)) ^ p :=
    (Int.modEq_iff_dvd.mpr h).symm
  unfold bdig
  rw [e]

/-- a vanishing phase numerator gives the digit `0` -/
theorem bdig_zero {b p : ℕ} {Y : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y) : bdig b p Y = 0 := by
  unfold bdig
  rw [Int.emod_eq_zero_of_dvd h]
  simp

end F12B
