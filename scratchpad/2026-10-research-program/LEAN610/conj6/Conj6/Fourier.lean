import DigitSumCore.Fourier
import DigitSumCore.Dist

/-!
# `Conj6.Fourier`: exact finite Fourier expansion of digit events (BLUEPRINT-6 §4 D3, §5.5; replaces
PROOF §4.2–4.5)

Milestone S2. Proved at S0 (copied from `scratch-6/Scratch6/Try1.lean`): `cen_eq_image` (helper),
`sum_ee_cen` (F0), `abs_le_of_mem_cen`.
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

/-- (F1) -/
theorem digit_expand {b : ℕ} (hb : 2 ≤ b) (t c m : ℕ) :
    (if DigitSum.digit b t m = c then (1 : ℂ) else 0) =
      ∑ h ∈ cen (b ^ (t + 1)), dcoef b t c h * ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1)) := sorry

/-- (F2) -/
theorem dcoef_zero {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) :
    dcoef b t c 0 = (b : ℂ)⁻¹ := sorry

/-- (F2) -/
theorem norm_dcoef_le {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) (h : ℤ) :
    ‖dcoef b t c h‖ ≤ wt b t h := sorry

theorem wt_nonneg (b t : ℕ) (h : ℤ) : 0 ≤ wt b t h := by
  unfold wt; positivity

/-- (F3) -/
theorem wt_le_inv {b : ℕ} (hb : 2 ≤ b) (t : ℕ) (h : ℤ) : wt b t h ≤ (b : ℝ)⁻¹ := sorry

/-- (F4) -/
theorem wt_le_abs {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1))) (h0 : h ≠ 0) :
    wt b t h ≤ 1 / (2 * |(h : ℝ)|) := sorry

/-- (F5) the weight vanishes at every non-zero frequency divisible by `b` -/
theorem wt_eq_zero_of_dvd {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1)))
    (h0 : h ≠ 0) (hd : (b : ℤ) ∣ h) : wt b t h = 0 := sorry

/-- (F6) -/
theorem sum_wt_le {b : ℕ} (hb : 2 ≤ b) {t : ℕ} (ht : t + 1 ≤ b) :
    ∑ h ∈ cen (b ^ (t + 1)), wt b t h ≤ (b : ℝ) ^ 2 := sorry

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
      ∑ fq ∈ Freq b pos, (∏ i, dcoef b (pos i).2 (v i) (fq i)) * ee (phase b pos fq n) := sorry

/-- (F8) -/
theorem sum_Wt_le {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ fq ∈ Freq b pos, Wt b pos fq ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι := sorry

end config

end Conj6
