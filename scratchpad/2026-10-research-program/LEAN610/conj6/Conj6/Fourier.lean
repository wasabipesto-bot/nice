import DigitSumCore.Fourier
import DigitSumCore.Dist

/-!
# `Conj6.Fourier`: exact finite Fourier expansion of digit events (BLUEPRINT-6 §4 D3, §5.5; replaces
PROOF §4.2–4.5)

Milestone S2. Proved at S0 (copied from `scratch-6/Scratch6/Try1.lean`): `cen_eq_image` (helper),
`sum_ee_cen` (F0), `abs_le_of_mem_cen`. Proved at S2: F1–F8 as stated, with four helpers
(`ee_fsum`, `digit_mod_pow`, `filter_digit_eq`, `dcoef_eq`) that are not in the blueprint's list.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- centred residues modulo `n` -/
def cen (n : ℕ) : Finset ℤ := Finset.Ico (-((n / 2 : ℕ) : ℤ)) ((n : ℤ) - ((n / 2 : ℕ) : ℤ))

/-- helper (not in the blueprint's list): `cen n` as a translate of `range n` -/
theorem cen_eq_image (n : ℕ) :
    cen n = (range n).image (fun k : ℕ => (k : ℤ) - ((n / 2 : ℕ) : ℤ)) := by
  ext h
  simp only [cen, Finset.mem_Ico, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨(h + ((n / 2 : ℕ) : ℤ)).toNat, ?_, ?_⟩ <;> omega
  · rintro ⟨k, hk, rfl⟩
    omega

theorem abs_le_of_mem_cen {n : ℕ} {h : ℤ} (hh : h ∈ cen n) : 2 * |h| ≤ n := by
  simp only [cen, Finset.mem_Ico] at hh
  rcases abs_cases h with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega

/-- (F0) -/
theorem sum_ee_cen (n : ℕ) (hn : 0 < n) (t : ℤ) :
    ∑ h ∈ cen n, ee ((h : ℝ) * (t : ℝ) / n) = if (n : ℤ) ∣ t then (n : ℂ) else 0 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [cen_eq_image, Finset.sum_image (by intro a _ b _ hab; simpa using hab)]
  generalize ((n / 2 : ℕ) : ℤ) = c
  have hsplit : ∀ k : ℕ, ee ((((k : ℤ) - c : ℤ) : ℝ) * (t : ℝ) / n)
      = ee (-(c : ℝ) * (t : ℝ) / n) * ee ((k : ℝ) * (t : ℝ) / n) := by
    intro k
    rw [← ee_add]
    congr 1
    push_cast
    ring
  simp_rw [hsplit]
  rw [← Finset.mul_sum, DigitSum.sum_ee_div n hn t]
  split_ifs with hd
  · obtain ⟨m, rfl⟩ := hd
    have : -(c : ℝ) * (((n : ℤ) * m : ℤ) : ℝ) / n = ((-c * m : ℤ) : ℝ) := by
      push_cast
      field_simp
    rw [this, ee_intCast, one_mul]
  · simp

/-- the Fourier coefficient at `h` of the indicator of `digit_t = c` on `ℤ/b^(t+1)` -/
noncomputable def dcoef (b t c : ℕ) (h : ℤ) : ℂ :=
  ((b : ℂ) ^ (t + 1))⁻¹ *
    ∑ k ∈ (range (b ^ (t + 1))).filter (fun k => DigitSum.digit b t k = c),
      ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))

/-- the weight of the frequency `h` at position `t` (`= ‖dcoef b t c h‖` for every digit `c < b`) -/
noncomputable def wt (b t : ℕ) (h : ℤ) : ℝ :=
  ((b : ℝ) ^ (t + 1))⁻¹ * ‖∑ k ∈ range (b ^ t), ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))‖

/-- helper: `ee` of a finite sum over any index type is the product -/
theorem ee_fsum {α : Type*} (s : Finset α) (g : α → ℝ) :
    ee (∑ i ∈ s, g i) = ∏ i ∈ s, ee (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [ee]
  | insert a s ha ih => rw [sum_insert ha, prod_insert ha, ee_add, ih]

/-- helper: digit `t` only depends on the residue modulo `b^(t+1)` -/
theorem digit_mod_pow (b t m : ℕ) :
    DigitSum.digit b t (m % b ^ (t + 1)) = DigitSum.digit b t m := by
  unfold DigitSum.digit
  rw [pow_succ, Nat.mod_mul_right_div_self, Nat.mod_mod]

/-- helper: the residues `< b^(t+1)` with digit `t` equal to `c` -/
theorem filter_digit_eq {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) :
    (range (b ^ (t + 1))).filter (fun k => DigitSum.digit b t k = c) =
      (range (b ^ t)).image (fun k' => c * b ^ t + k') := by
  have hbt : 0 < b ^ t := pow_pos (by omega) t
  ext k
  rw [Finset.mem_filter, Finset.mem_range, Finset.mem_image]
  simp only [Finset.mem_range]
  unfold DigitSum.digit
  constructor
  · rintro ⟨hk, hd⟩
    refine ⟨k % b ^ t, Nat.mod_lt _ hbt, ?_⟩
    have h1 : k / b ^ t < b := by
      rw [Nat.div_lt_iff_lt_mul hbt]
      rw [pow_succ] at hk
      calc k < b ^ t * b := hk
        _ = b * b ^ t := mul_comm _ _
    rw [Nat.mod_eq_of_lt h1] at hd
    rw [← hd]
    exact Nat.div_add_mod' k (b ^ t)
  · rintro ⟨k', hk', rfl⟩
    have h1 : (c * b ^ t + k') / b ^ t = c := by
      rw [add_comm, Nat.add_mul_div_right _ _ hbt, Nat.div_eq_of_lt hk', zero_add]
    refine ⟨?_, by rw [h1, Nat.mod_eq_of_lt hc]⟩
    rw [pow_succ]
    calc c * b ^ t + k' < c * b ^ t + b ^ t := by omega
      _ = (c + 1) * b ^ t := by ring
      _ ≤ b * b ^ t := Nat.mul_le_mul_right _ hc
      _ = b ^ t * b := mul_comm _ _

/-- helper: `dcoef` factored through the shift by `c·b^t` -/
theorem dcoef_eq {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) (h : ℤ) :
    dcoef b t c h = ((b : ℂ) ^ (t + 1))⁻¹ *
      (ee (-(h : ℝ) * ((c * b ^ t : ℕ) : ℝ) / (b : ℝ) ^ (t + 1)) *
        ∑ k ∈ range (b ^ t), ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))) := by
  have hinj : Set.InjOn (fun k' : ℕ => c * b ^ t + k') (↑(Finset.range (b ^ t)) : Set ℕ) := by
    intro x _ y _ hxy
    simpa using hxy
  unfold dcoef
  rw [filter_digit_eq hb t hc, Finset.sum_image hinj]
  congr 1
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← ee_add]
  congr 1
  push_cast
  ring

/-- (F1) -/
theorem digit_expand {b : ℕ} (hb : 2 ≤ b) (t c m : ℕ) :
    (if DigitSum.digit b t m = c then (1 : ℂ) else 0) =
      ∑ h ∈ cen (b ^ (t + 1)), dcoef b t c h * ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1)) := by
  have hnpos : 0 < b ^ (t + 1) := pow_pos (by omega) _
  have hnR : (((b ^ (t + 1) : ℕ) : ℝ)) = (b : ℝ) ^ (t + 1) := by push_cast; ring
  set F := (range (b ^ (t + 1))).filter (fun k => DigitSum.digit b t k = c) with hF
  have step : ∀ h ∈ cen (b ^ (t + 1)),
      dcoef b t c h * ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1)) =
        ((b : ℂ) ^ (t + 1))⁻¹ * ∑ k ∈ F, ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1)) *
          ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1)) := by
    intro h _
    unfold dcoef
    rw [mul_assoc, Finset.sum_mul]
  have key : ∀ k ∈ F, ∑ h ∈ cen (b ^ (t + 1)), ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1)) *
      ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1))
        = if k = m % b ^ (t + 1) then ((b ^ (t + 1) : ℕ) : ℂ) else 0 := by
    intro k hk
    have hk' : k < b ^ (t + 1) := Finset.mem_range.mp (Finset.mem_filter.mp hk).1
    have hc := sum_ee_cen (b ^ (t + 1)) hnpos ((m : ℤ) - (k : ℤ))
    have hiff : (((b ^ (t + 1) : ℕ) : ℤ) ∣ (m : ℤ) - (k : ℤ)) ↔ k = m % b ^ (t + 1) := by
      rw [← Nat.modEq_iff_dvd, Nat.ModEq, Nat.mod_eq_of_lt hk']
    have hterm : ∀ h : ℤ, ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1)) *
        ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1))
          = ee ((h : ℝ) * ((((m : ℤ) - (k : ℤ) : ℤ)) : ℝ) / ((b ^ (t + 1) : ℕ) : ℝ)) := by
      intro h
      rw [← ee_add, hnR]
      congr 1
      push_cast
      ring
    simp_rw [hterm]
    rw [hc]
    by_cases hkm : k = m % b ^ (t + 1)
    · rw [ite_eq_left (hiff.mpr hkm), ite_eq_left hkm]
    · rw [ite_eq_right (fun hd => hkm (hiff.mp hd)), ite_eq_right hkm]
  rw [Finset.sum_congr rfl step, ← Finset.mul_sum, Finset.sum_comm, Finset.sum_congr rfl key,
    Finset.sum_ite_eq']
  have hmem : m % b ^ (t + 1) ∈ F ↔ DigitSum.digit b t m = c := by
    rw [hF, Finset.mem_filter, Finset.mem_range, digit_mod_pow]
    exact ⟨fun h => h.2, fun h => ⟨Nat.mod_lt _ hnpos, h⟩⟩
  have hb0 : (b : ℂ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  by_cases hd : DigitSum.digit b t m = c
  · rw [ite_eq_left hd, ite_eq_left (hmem.mpr hd)]
    push_cast
    rw [inv_mul_cancel₀ (pow_ne_zero _ hb0)]
  · rw [ite_eq_right hd, ite_eq_right (fun h => hd (hmem.mp h)), mul_zero]

/-- (F2) -/
theorem dcoef_zero {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) :
    dcoef b t c 0 = (b : ℂ)⁻¹ := by
  rw [dcoef_eq hb t hc]
  have hee0 : ee 0 = 1 := by simp [ee]
  simp only [Int.cast_zero, neg_zero, zero_mul, zero_div, hee0, one_mul, Finset.sum_const,
    Finset.card_range, nsmul_eq_mul, mul_one]
  have hb0 : (b : ℂ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  push_cast
  rw [pow_succ]
  field_simp

/-- (F2) -/
theorem norm_dcoef_le {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) (h : ℤ) :
    ‖dcoef b t c h‖ ≤ wt b t h := by
  rw [dcoef_eq hb t hc, norm_mul, norm_mul, norm_ee, one_mul, norm_inv, norm_pow,
    Complex.norm_natCast]
  exact le_rfl

theorem wt_nonneg (b t : ℕ) (h : ℤ) : 0 ≤ wt b t h := by
  unfold wt; positivity

/-- (F3) -/
theorem wt_le_inv {b : ℕ} (hb : 2 ≤ b) (t : ℕ) (h : ℤ) : wt b t h ≤ (b : ℝ)⁻¹ := by
  unfold wt
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hS : ‖∑ k ∈ range (b ^ t), ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))‖ ≤ (b : ℝ) ^ t := by
    refine (norm_sum_le _ _).trans ?_
    simp [norm_ee]
  refine (mul_le_mul_of_nonneg_left hS (by positivity)).trans_eq ?_
  rw [pow_succ]
  field_simp

/-- (F4) -/
theorem wt_le_abs {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1))) (h0 : h ≠ 0) :
    wt b t h ≤ 1 / (2 * |(h : ℝ)|) := by
  unfold wt
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hnpos : (0 : ℝ) < (b : ℝ) ^ (t + 1) := by positivity
  have h2 := abs_le_of_mem_cen hh
  have h2' : 2 * |(h : ℝ)| ≤ (b : ℝ) ^ (t + 1) := by
    have : ((2 * |h| : ℤ) : ℝ) ≤ (((b ^ (t + 1) : ℕ) : ℤ) : ℝ) := by exact_mod_cast h2
    push_cast at this
    exact this
  have hhpos : 0 < |(h : ℝ)| := abs_pos.mpr (Int.cast_ne_zero.mpr h0)
  have habs : |(h : ℝ) / (b : ℝ) ^ (t + 1)| = |(h : ℝ)| / (b : ℝ) ^ (t + 1) := by
    rw [abs_div, abs_of_pos hnpos]
  have hd : distInt ((h : ℝ) / (b : ℝ) ^ (t + 1)) = |(h : ℝ)| / (b : ℝ) ^ (t + 1) := by
    have := DigitSum.distInt_eq_abs ((h : ℝ) / (b : ℝ) ^ (t + 1)) 0 (by
      rw [Int.cast_zero, sub_zero, habs, div_le_iff₀ hnpos]
      linarith)
    rw [this, Int.cast_zero, sub_zero, habs]
  have hdpos : 0 < distInt ((h : ℝ) / (b : ℝ) ^ (t + 1)) := by
    rw [hd]; positivity
  have hg := DigitSum.norm_geom_ee_le ((h : ℝ) / (b : ℝ) ^ (t + 1)) (b ^ t) hdpos
  have hrw : ∀ k : ℕ, ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))
      = ee (-(k : ℝ) * ((h : ℝ) / (b : ℝ) ^ (t + 1))) := fun k => by congr 1; ring
  simp_rw [hrw]
  rw [hd] at hg
  refine (mul_le_mul_of_nonneg_left hg (by positivity)).trans_eq ?_
  field_simp

/-- (F5) the weight vanishes at every non-zero frequency divisible by `b` -/
theorem wt_eq_zero_of_dvd {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1)))
    (h0 : h ≠ 0) (hd : (b : ℤ) ∣ h) : wt b t h = 0 := by
  obtain ⟨h₁, rfl⟩ := hd
  unfold wt
  have hbt : 0 < b ^ t := pow_pos (by omega) t
  have hb0 : (b : ℝ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  have hrw : ∀ k : ℕ, ee (-((((b : ℤ) * h₁ : ℤ)) : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))
      = ee ((k : ℝ) * (((-h₁ : ℤ)) : ℝ) / ((b ^ t : ℕ) : ℝ)) := by
    intro k
    congr 1
    push_cast
    rw [pow_succ]
    field_simp
  simp_rw [hrw]
  rw [DigitSum.sum_ee_div (b ^ t) hbt (-h₁), ite_eq_right, norm_zero, mul_zero]
  rintro ⟨q, hq⟩
  have h2 := abs_le_of_mem_cen hh
  have hq0 : q ≠ 0 := by
    rintro rfl
    apply h0
    have : h₁ = 0 := by linarith
    rw [this, mul_zero]
  have hN : (b : ℤ) * h₁ = -((((b ^ (t + 1) : ℕ)) : ℤ) * q) := by
    have : h₁ = -((((b ^ t : ℕ)) : ℤ) * q) := by linarith
    rw [this]
    push_cast
    ring
  rw [hN, abs_neg, abs_mul, abs_of_pos (by exact_mod_cast pow_pos (by omega : 0 < b) (t + 1))] at h2
  have := Int.one_le_abs hq0
  have hNpos : (0 : ℤ) < ((b ^ (t + 1) : ℕ) : ℤ) := by exact_mod_cast pow_pos (by omega : 0 < b) (t + 1)
  nlinarith

/-- (F6) -/
theorem sum_wt_le {b : ℕ} (hb : 2 ≤ b) {t : ℕ} (ht : t + 1 ≤ b) :
    ∑ h ∈ cen (b ^ (t + 1)), wt b t h ≤ (b : ℝ) ^ 2 := by
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hnpos : 0 < b ^ (t + 1) := pow_pos (by omega) _
  have h0mem : (0 : ℤ) ∈ cen (b ^ (t + 1)) := by
    simp only [cen, Finset.mem_Ico]
    omega
  rw [← Finset.add_sum_erase _ _ h0mem]
  have hw0 : wt b t 0 ≤ (b : ℝ)⁻¹ := wt_le_inv hb t 0
  have hinv : (b : ℝ)⁻¹ ≤ 1 / 2 := by
    rw [inv_le_comm₀ hb0 (by norm_num)]; linarith
  -- the non-zero frequencies
  set n := b ^ (t + 1) with hn
  let f : ℤ → ℝ := fun h => 1 / (2 * |(h : ℝ)|)
  have hf0 : ∀ h, 0 ≤ f h := fun h => by positivity
  set P := (Icc 1 n).image (fun j : ℕ => (j : ℤ)) with hP
  set N := (Icc 1 n).image (fun j : ℕ => -(j : ℤ)) with hNdef
  have hsub : (cen n).erase 0 ⊆ P ∪ N := by
    intro h hh
    rw [Finset.mem_erase] at hh
    have h2 := abs_le_of_mem_cen hh.2
    rw [Finset.mem_union, hP, hNdef, Finset.mem_image, Finset.mem_image]
    rcases lt_or_gt_of_ne hh.1 with hneg | hpos
    · rw [abs_of_neg hneg] at h2
      right
      refine ⟨(-h).toNat, ?_, ?_⟩
      · rw [Finset.mem_Icc]; constructor <;> omega
      · omega
    · rw [abs_of_pos hpos] at h2
      left
      refine ⟨h.toNat, ?_, ?_⟩
      · rw [Finset.mem_Icc]; constructor <;> omega
      · omega
  have hdisj : Disjoint P N := by
    rw [Finset.disjoint_left]
    intro a ha hb'
    rw [hP, Finset.mem_image] at ha
    rw [hNdef, Finset.mem_image] at hb'
    obtain ⟨i, hi, rfl⟩ := ha
    obtain ⟨j, hj, hji⟩ := hb'
    rw [Finset.mem_Icc] at hi hj
    omega
  have hPsum : ∑ h ∈ P, f h = ∑ j ∈ Icc 1 n, (1 / 2 : ℝ) * (j : ℝ)⁻¹ := by
    rw [hP, Finset.sum_image (by intro x _ y _ hxy; simpa using hxy)]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [f, Int.cast_natCast, Nat.abs_cast]
    ring
  have hNsum : ∑ h ∈ N, f h = ∑ j ∈ Icc 1 n, (1 / 2 : ℝ) * (j : ℝ)⁻¹ := by
    rw [hNdef, Finset.sum_image (by intro x _ y _ hxy; simpa using hxy)]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [f, Int.cast_neg, Int.cast_natCast, abs_neg, Nat.abs_cast]
    ring
  have hH : ∑ j ∈ Icc 1 n, (j : ℝ)⁻¹ ≤ 1 + Real.log n := by
    have := harmonic_le_one_add_log n
    simpa only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast] using this
  have hlog : Real.log n ≤ (b : ℝ) * ((b : ℝ) - 1) := by
    rw [hn, Nat.cast_pow, Real.log_pow]
    have h1 := Real.log_le_sub_one_of_pos hb0
    have h2 : ((t + 1 : ℕ) : ℝ) ≤ b := by exact_mod_cast ht
    have h3 : 0 ≤ Real.log (b : ℝ) := Real.log_nonneg (by linarith)
    calc ((t + 1 : ℕ) : ℝ) * Real.log b ≤ (b : ℝ) * Real.log b := by gcongr
      _ ≤ (b : ℝ) * ((b : ℝ) - 1) := by gcongr
  have hrest : ∑ h ∈ (cen n).erase 0, wt b t h ≤ 1 + Real.log n := by
    calc ∑ h ∈ (cen n).erase 0, wt b t h ≤ ∑ h ∈ (cen n).erase 0, f h := by
          refine Finset.sum_le_sum fun h hh => ?_
          rw [Finset.mem_erase] at hh
          exact wt_le_abs hb t hh.2 hh.1
      _ ≤ ∑ h ∈ P ∪ N, f h := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hf0 h)
      _ = ∑ h ∈ P, f h + ∑ h ∈ N, f h := Finset.sum_union hdisj
      _ = ∑ j ∈ Icc 1 n, (j : ℝ)⁻¹ := by
          rw [hPsum, hNsum, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun j _ => ?_
          ring
      _ ≤ 1 + Real.log n := hH
  nlinarith

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the frequency vectors of a configuration `pos : ι → (power, position)` -/
def Freq (b : ℕ) (pos : ι → ℕ × ℕ) : Finset (ι → ℤ) :=
  Fintype.piFinset (fun i => cen (b ^ ((pos i).2 + 1)))

/-- the weight of a frequency vector -/
noncomputable def Wt (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) : ℝ := ∏ i, wt b (pos i).2 (fq i)

/-- the phase of a frequency vector at the root `n` -/
noncomputable def phase (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (n : ℕ) : ℝ :=
  ∑ i, (fq i : ℝ) * (n : ℝ) ^ (pos i).1 / (b : ℝ) ^ ((pos i).2 + 1)

/-- (F7) -/
theorem joint_expand {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (v : ι → ℕ) (n : ℕ) :
    (if ∀ i, DigitSum.digit b (pos i).2 (n ^ (pos i).1) = v i then (1 : ℂ) else 0) =
      ∑ fq ∈ Freq b pos, (∏ i, dcoef b (pos i).2 (v i) (fq i)) * ee (phase b pos fq n) := by
  have hprod : (if ∀ i, DigitSum.digit b (pos i).2 (n ^ (pos i).1) = v i then (1 : ℂ) else 0)
      = ∏ i, (if DigitSum.digit b (pos i).2 (n ^ (pos i).1) = v i then (1 : ℂ) else 0) := by
    rw [Fintype.prod_boole]
  rw [hprod]
  simp_rw [digit_expand hb]
  rw [Finset.prod_univ_sum]
  unfold Freq
  refine Finset.sum_congr rfl fun fq _ => ?_
  rw [Finset.prod_mul_distrib]
  congr 1
  unfold phase
  rw [ee_fsum]
  refine Finset.prod_congr rfl fun i _ => ?_
  push_cast
  rfl

/-- (F8) -/
theorem sum_Wt_le {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ fq ∈ Freq b pos, Wt b pos fq ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι := by
  unfold Freq Wt
  rw [← Finset.prod_univ_sum]
  calc ∏ i, ∑ h ∈ cen (b ^ ((pos i).2 + 1)), wt b (pos i).2 h ≤ ∏ _i : ι, (b : ℝ) ^ 2 :=
        Finset.prod_le_prod₀ (fun i _ => Finset.sum_nonneg fun h _ => wt_nonneg _ _ _)
          (fun i _ => sum_wt_le hb (hp i))
    _ = ((b : ℝ) ^ 2) ^ Fintype.card ι := by rw [Finset.prod_const, Finset.card_univ]

end config

end Conj6
