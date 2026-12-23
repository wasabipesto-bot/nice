import EvalDefs
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# F12S.Eval: soundness of π and of the grid sine `sinLoX`/`sinHiX`
-/

namespace F12S.Eval

open Real Finset Filter Topology

/-! ## Operator forms of the explicit `Nat` applications -/

theorem eA (a b : ℕ) : Nat.add a b = a + b := rfl
theorem eM (a b : ℕ) : Nat.mul a b = a * b := rfl
theorem eP (a b : ℕ) : Nat.pow a b = a ^ b := rfl
theorem eS (a b : ℕ) : Nat.sub a b = a - b := rfl
theorem eDv (a b : ℕ) : Nat.div a b = a / b := rfl
theorem eMd (a b : ℕ) : Nat.mod a b = a % b := rfl

theorem cdiv_eq (a b : ℕ) : cdiv a b = (a + b - 1) / b := rfl

/-- `a ≤ cdiv a b * b` for `b > 0`. -/
theorem le_cdiv_mul (a b : ℕ) (hb : 0 < b) : a ≤ cdiv a b * b := by
  rw [cdiv_eq]
  have h1 := Nat.div_add_mod (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  have : b * ((a + b - 1) / b) = (a + b - 1) / b * b := Nat.mul_comm _ _
  omega

/-- real form: `a / b ≤ cdiv a b`. -/
theorem div_le_cdiv (a b : ℕ) (hb : 0 < b) : (a : ℝ) / b ≤ cdiv a b := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [div_le_iff₀ hb']
  exact_mod_cast le_cdiv_mul a b hb

/-- real form: `⌊a / b⌋ ≤ a / b`. -/
theorem div_le_div' (a b : ℕ) : ((a / b : ℕ) : ℝ) ≤ (a : ℝ) / b := Nat.cast_div_le

/-- truncated subtraction, upper side. -/
theorem sub_le_cast_tsub (a b : ℕ) : (a : ℝ) - b ≤ ((a - b : ℕ) : ℝ) := by
  rcases le_total b a with h | h
  · rw [Nat.cast_sub h]
  · rw [Nat.sub_eq_zero_of_le h]; simp; exact_mod_cast h

/-! ## π -/

theorem D_pos : (0 : ℝ) < (D : ℝ) := by norm_num [D]

theorem pi_lo : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) < π := by
  have h := Real.pi_gt_d20
  have e : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) = (3.14159265358979323846 : ℝ) := by
    norm_num [piLoN, piDen]
  rw [e]; exact h

theorem pi_hi : π < ((piHiN : ℕ) : ℝ) / (piDen : ℕ) := by
  have h := Real.pi_lt_d20
  have e : ((piHiN : ℕ) : ℝ) / (piDen : ℕ) = (3.14159265358979323847 : ℝ) := by
    norm_num [piHiN, piDen]
  rw [e]; exact h

/-! ## Taylor bounds for sin on [0, 2] -/

/-- `S n x = Σ_{i<n} (-1)^i x^(2i+1)/(2i+1)!` -/
noncomputable def S (n : ℕ) (x : ℝ) : ℝ :=
  ∑ i ∈ range n, (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ))

theorem sin_taylor {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) : S 10 x ≤ sin x ∧ sin x ≤ S 11 x := by
  have hs : Tendsto (fun n => ∑ i ∈ range n,
      (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ))) atTop (𝓝 (sin x)) := by
    have := (Real.hasSum_sin x).tendsto_sum_nat
    simpa only [mul_div_assoc] using this
  have anti : Antitone (fun i : ℕ => x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ)) := by
    refine antitone_nat_of_succ_le fun i => ?_
    have hf : ((2 * (i + 1) + 1).factorial : ℝ) =
        ((2 * i + 1).factorial : ℝ) * ((2 * i + 2) * (2 * i + 3)) := by
      rw [show 2 * (i + 1) + 1 = (2 * i + 1) + 1 + 1 by ring, Nat.factorial_succ,
        Nat.factorial_succ]
      push_cast; ring
    have hp : x ^ (2 * (i + 1) + 1) = x ^ (2 * i + 1) * x ^ 2 := by ring
    rw [hf, hp, mul_div_mul_comm]
    have hx2 : x ^ 2 ≤ (2 * (i : ℝ) + 2) * (2 * i + 3) := by
      have : (0 : ℝ) ≤ i := Nat.cast_nonneg i
      nlinarith
    have h1 : x ^ 2 / ((2 * (i : ℝ) + 2) * (2 * i + 3)) ≤ 1 := by
      rw [div_le_one (by positivity)]; exact hx2
    have h0' : 0 ≤ x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ) := by positivity
    calc _ ≤ x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ) * 1 := by gcongr
      _ = _ := mul_one _
  exact ⟨Antitone.alternating_series_le_tendsto hs anti 5,
    Antitone.tendsto_le_alternating_series hs anti 5⟩

/-! ## The integer polynomials -/

/-- real forms of `pe8`, `po` with the grid `d` -/
def PE8r (d y : ℝ) : ℝ :=
  51090942171709440000 * d ^ 20 * y + 425757851430912000 * d ^ 16 * y ^ 5 +
    140792940288000 * d ^ 12 * y ^ 9 + 8204716800 * d ^ 8 * y ^ 13 + 143640 * d ^ 4 * y ^ 17
def POr (d y : ℝ) : ℝ :=
  8515157028618240000 * d ^ 18 * y ^ 3 + 10137091700736000 * d ^ 14 * y ^ 7 +
    1279935820800 * d ^ 10 * y ^ 11 + 39070080 * d ^ 6 * y ^ 15 + 420 * d ^ 2 * y ^ 19

theorem S10_eq (d y : ℝ) (hd : d ≠ 0) :
    51090942171709440000 * d ^ 21 * S 10 (y / d) = PE8r d y - POr d y := by
  simp only [S, Finset.sum_range_succ, Finset.sum_range_zero, PE8r, POr]
  norm_num [Nat.factorial]
  field_simp
  ring

theorem S11_eq (d y : ℝ) (hd : d ≠ 0) :
    51090942171709440000 * d ^ 21 * S 11 (y / d) = PE8r d y + y ^ 21 - POr d y := by
  simp only [S, Finset.sum_range_succ, Finset.sum_range_zero, PE8r, POr]
  norm_num [Nat.factorial]
  field_simp
  ring

theorem PE8r_mono {d y y' : ℝ} (_hd : 0 ≤ d) (hy : 0 ≤ y) (h : y ≤ y') : PE8r d y ≤ PE8r d y' := by
  unfold PE8r; gcongr

theorem POr_mono {d y y' : ℝ} (_hd : 0 ≤ d) (hy : 0 ≤ y) (h : y ≤ y') : POr d y ≤ POr d y' := by
  unfold POr; gcongr

theorem pe8_cast (n : ℕ) : ((pe8 n : ℕ) : ℝ) = PE8r (D : ℕ) n := by
  simp only [pe8, eA, eM, eP, PE8r]; push_cast; ring

theorem pe10_cast (n : ℕ) : ((pe10 n : ℕ) : ℝ) = PE8r (D : ℕ) n + (n : ℝ) ^ 21 := by
  simp only [pe10, eA, eP]; push_cast; rw [pe8_cast]

theorem po_cast (n : ℕ) : ((po n : ℕ) : ℝ) = POr (D : ℕ) n := by
  simp only [po, eA, eM, eP, POr]; push_cast; ring

theorem sden_cast : ((sden : ℕ) : ℝ) = 51090942171709440000 * ((D : ℕ) : ℝ) ^ 20 := by
  simp only [sden, eM, eP]; push_cast; ring

theorem sden_pos : 0 < sden := by
  simp only [sden, eM, eP]; norm_num [D]

/-! ## The grid sine -/

/-- **Soundness of the grid sine.** If `0 ≤ x ≤ 2` and `l/D ≤ x ≤ h/D` then
`sinLoX l h / D ≤ sin x ≤ sinHiX l h / D` (stated multiplied by `D`). -/
theorem sinX_sound {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) {l h : ℕ}
    (hl : (l : ℝ) ≤ x * (D : ℕ)) (hh : x * (D : ℕ) ≤ h) :
    ((sinLoX l h : ℕ) : ℝ) ≤ (D : ℕ) * sin x ∧ (D : ℕ) * sin x ≤ ((sinHiX l h : ℕ) : ℝ) := by
  set d : ℝ := ((D : ℕ) : ℝ) with hd
  have dpos : 0 < d := D_pos
  set y := x * d with hy
  have hyx : y / d = x := by rw [hy]; field_simp
  have y0 : 0 ≤ y := by positivity
  have K0 : (0 : ℝ) < 51090942171709440000 * d ^ 20 := by positivity
  have hsd : ((sden : ℕ) : ℝ) = 51090942171709440000 * d ^ 20 := sden_cast
  have hsdp : (0 : ℝ) < (sden : ℕ) := by rw [hsd]; exact K0
  obtain ⟨tlo, thi⟩ := sin_taylor h0 h2
  have e10 := S10_eq d y dpos.ne'
  have e11 := S11_eq d y dpos.ne'
  rw [hyx] at e10 e11
  have sin0 : 0 ≤ sin x := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_gt_three])
  constructor
  · -- lower
    have key : (((pe8 l - po h : ℕ)) : ℝ) ≤ (sden : ℕ) * (d * sin x) := by
      rcases le_total (po h) (pe8 l) with hle | hle
      · rw [Nat.cast_sub hle, pe8_cast, po_cast, hsd]
        have m1 : PE8r d l ≤ PE8r d y := PE8r_mono dpos.le (Nat.cast_nonneg _) hl
        have m2 : POr d y ≤ POr d h := POr_mono dpos.le y0 hh
        have : 51090942171709440000 * d ^ 21 * S 10 x ≤ 51090942171709440000 * d ^ 21 * sin x := by
          gcongr
        nlinarith
      · rw [Nat.sub_eq_zero_of_le hle]; simp only [Nat.cast_zero]; positivity
    have h1 : ((sinLoX l h : ℕ) : ℝ) * (sden : ℕ) ≤ (((pe8 l - po h : ℕ)) : ℝ) := by
      unfold sinLoX; rw [eDv, eS]; exact_mod_cast Nat.div_mul_le_self _ _
    have := h1.trans key
    rw [mul_comm ((sden : ℕ) : ℝ)] at this
    exact le_of_mul_le_mul_right (by linarith) hsdp
  · -- upper
    have key : (sden : ℕ) * (d * sin x) ≤ (((pe10 h - po l : ℕ)) : ℝ) := by
      refine le_trans ?_ (sub_le_cast_tsub _ _)
      rw [pe10_cast, po_cast, hsd]
      have m1 : PE8r d y ≤ PE8r d h := PE8r_mono dpos.le y0 hh
      have m1' : y ^ 21 ≤ (h : ℝ) ^ 21 := by gcongr
      have m2 : POr d l ≤ POr d y := POr_mono dpos.le (Nat.cast_nonneg _) hl
      have : 51090942171709440000 * d ^ 21 * sin x ≤ 51090942171709440000 * d ^ 21 * S 11 x := by
        gcongr
      nlinarith
    have h1 : (((pe10 h - po l : ℕ)) : ℝ) ≤ ((sinHiX l h : ℕ) : ℝ) * (sden : ℕ) := by
      unfold sinHiX; rw [eS]; exact_mod_cast le_cdiv_mul _ _ sden_pos
    have := key.trans h1
    rw [mul_comm ((sden : ℕ) : ℝ)] at this
    exact le_of_mul_le_mul_right (by linarith) hsdp

end F12S.Eval
