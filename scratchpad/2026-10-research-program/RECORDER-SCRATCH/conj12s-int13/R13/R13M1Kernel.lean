import R10X1Ft

/-!
# Round 13, leg M12 (`R13M1Kernel`): `x1_I_le_one` and `sub_kernel` (XII5 Lemma 9, "Poisson on nℤ")

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statements M1, M2 of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

M1: `x1_I z = ∫₀² f(v)·2cos(2πvz) dv ≤ ∫₀² 2f(v) dv = 1`, since `f ≥ 0` on `[0, 2]`.
M2: round 10's `x1_kernel_eq` at `θ = Δ/B` writes the kernel as `Σ_n B·x1_I(B·n − Δ)`; at most one `n` has
`|B·n − Δ| < 1/2` (since `B ≥ 1`), that term is at most `B` (M1), and every other term is `≤ 0`
(`x1_I_nonpos`). Helpers carry the prefix `m12_`.
-/

namespace F12S.R13

open Real Finset F12S F12S.R10

lemma m12_f_nonneg {v : ℝ} (h2 : v ≤ 2) : 0 ≤ (2 - v + Real.sin (π * v) / π) / 4 := by
  have hs : Real.sin (π * v) = -Real.sin (π * (2 - v)) := by
    rw [show π * (2 - v) = 2 * π - π * v by ring, Real.sin_two_pi_sub]
    ring
  have hl := Real.sin_le (show 0 ≤ π * (2 - v) by nlinarith [Real.pi_pos])
  have h3 : -(2 - v) ≤ Real.sin (π * v) / π := by
    rw [hs, le_div_iff₀ Real.pi_pos]
    nlinarith [Real.pi_pos]
  have : 0 ≤ 2 - v + Real.sin (π * v) / π := by linarith
  positivity

lemma m12_int_one : ∫ v in (0:ℝ)..2, (2 - v + Real.sin (π * v) / π) / 4 * 2 = 1 := by
  have hpi := Real.pi_pos
  have hpi0 : π ≠ 0 := hpi.ne'
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun v => (2 * v - v ^ 2 / 2 - Real.cos (π * v) / π ^ 2) / 2)]
  · have c1 : Real.cos (π * 2) = 1 := by rw [mul_comm]; exact Real.cos_two_pi
    simp only [c1, mul_zero, Real.cos_zero]
    field_simp
    ring
  · intro v _
    have hc1 : HasDerivAt (fun v => Real.cos (π * v)) (-Real.sin (π * v) * π) v := by
      simpa using ((hasDerivAt_id v).const_mul π).cos
    have hl : HasDerivAt (fun v : ℝ => 2 * v) 2 v := by
      simpa using (hasDerivAt_id v).const_mul 2
    have hq : HasDerivAt (fun v : ℝ => v ^ 2 / 2) v v := by
      have := (hasDerivAt_pow 2 v).div_const 2
      convert this using 1
      push_cast; ring
    have h := ((hl.sub hq).sub (hc1.div_const (π ^ 2))).div_const 2
    convert h using 1
    field_simp
    ring
  · apply Continuous.intervalIntegrable
    fun_prop

/-- M1 `x1_I_le_one`: the Fourier transform of `Fmin` is at most its value `1` at zero -/
theorem x1_I_le_one (z : ℝ) : x1_I z ≤ 1 := by
  rw [← m12_int_one]
  unfold x1_I
  apply intervalIntegral.integral_mono_on (by norm_num)
  · apply Continuous.intervalIntegrable
    fun_prop
  · apply Continuous.intervalIntegrable
    fun_prop
  · intro v hv
    have hf := m12_f_nonneg hv.2
    have hc := Real.cos_le_one (2 * π * v * z)
    nlinarith

/-- M2 `sub_kernel` (XII5 Lemma 9, "Poisson on nℤ"): for a real period `B ≥ 1` the kernel
`Σ_h f(h/B)·e(h·Δ/B)` has real part at most `B`, and at most `0` when no `B·v` is within `1/2` of `Δ`.
From round 10's `x1_kernel_eq`, `x1_I_nonpos` and M1 -/
theorem sub_kernel {B : ℝ} (hB : 1 ≤ B) (Δ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ B ∧
      ((∀ v : ℤ, 1 / 2 ≤ |B * (v : ℝ) - Δ|) →
        (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ 0) := by
  have hB0 : 0 < B := by linarith
  rw [x1_kernel_eq hB (Δ / B) Hs hHs, ← Complex.ofReal_tsum, Complex.ofReal_re]
  have harg : ∀ n : ℤ, B * ((n : ℝ) - Δ / B) = B * n - Δ := by
    intro n
    rw [mul_sub, mul_div_cancel₀ Δ hB0.ne']
  constructor
  · by_cases hs : Summable (fun n : ℤ => B * x1_I (B * ((n : ℝ) - Δ / B)))
    · by_cases hex : ∃ n0 : ℤ, |B * (n0 : ℝ) - Δ| < 1 / 2
      · obtain ⟨n0, hn0⟩ := hex
        have hle : ∀ n : ℤ, B * x1_I (B * ((n : ℝ) - Δ / B)) ≤ if n = n0 then B else 0 := by
          intro n
          rw [harg n]
          split_ifs with h
          · have := x1_I_le_one (B * n - Δ)
            nlinarith
          · have hfar : 1 / 2 ≤ |B * (n : ℝ) - Δ| := by
              by_contra hc'
              have hc := not_le.mp hc'
              obtain ⟨a1, a2⟩ := abs_lt.mp hc
              obtain ⟨b1, b2⟩ := abs_lt.mp hn0
              rcases lt_or_gt_of_ne h with hlt | hgt
              · have h1 : n + 1 ≤ n0 := hlt
                have h2 : (n : ℝ) + 1 ≤ n0 := by exact_mod_cast h1
                nlinarith
              · have h1 : n0 + 1 ≤ n := hgt
                have h2 : (n0 : ℝ) + 1 ≤ n := by exact_mod_cast h1
                nlinarith
            have := x1_I_nonpos hfar
            nlinarith
        exact hasSum_le hle hs.hasSum (hasSum_ite_eq n0 B)
      · have hex : ∀ n : ℤ, 1 / 2 ≤ |B * (n : ℝ) - Δ| := fun n => not_lt.mp fun h => hex ⟨n, h⟩
        refine (tsum_nonpos fun n => ?_).trans (by linarith)
        rw [harg n]
        have := x1_I_nonpos (hex n)
        nlinarith
    · rw [tsum_eq_zero_of_not_summable hs]
      linarith
  · intro hv
    refine tsum_nonpos fun n => ?_
    rw [harg n]
    have := x1_I_nonpos (hv n)
    nlinarith

end F12S.R13
