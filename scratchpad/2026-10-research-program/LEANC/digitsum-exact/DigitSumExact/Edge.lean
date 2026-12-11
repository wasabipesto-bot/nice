import DigitSumExact.LLT.Main
import DigitSumExact.Defs
import DigitSumExact.Params

/-!
# The edge average (Lemma 8.2) and the size of ε(b, w, s) (§9.3)

BLUEPRINT §3.16 `Edge`, §6.1. `edge_pair` is the flatness pair `(Lo, Hi)` that `core_B` takes, with
`(Hi − Lo)/Lo = ε(b, w, s)` identically.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- Lemma 8.2 as a flatness pair for `core_B` (`N' = w − 2D`, `X = D(b − 1)`) -/
theorem edge_pair {b w D : ℕ} (hb : 64 ≤ b) (hw : 2 * D ≤ w) (hN : 4 ≤ w - 2 * D) (s : ℤ)
    (hpos : epsU (w - 2 * D) * Real.exp (uB b w D s) < Real.exp (-nuM b w D s)) :
    let Lo := (Real.exp (-uB b w D s) * Real.exp (-nuM b w D s) - epsU (w - 2 * D))
      / (Real.sqrt (sig2 b (w - 2 * D)) * Real.sqrt (2 * Real.pi))
    let Hi := (Real.exp (-uB b w D s) * Real.exp (nuP b w D s) + epsU (w - 2 * D))
      / (Real.sqrt (sig2 b (w - 2 * D)) * Real.sqrt (2 * Real.pi))
    0 < Lo ∧
    (∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) ∧
    (Hi - Lo) / Lo = epsB b w D s := by
  dsimp only
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  have hsig : 0 < sig2 b (w - 2 * D) := by
    unfold sig2
    have h1 : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
    have h2 : (0 : ℝ) < ((w - 2 * D : ℕ) : ℝ) := by exact_mod_cast (show 0 < w - 2 * D by omega)
    positivity
  set σ2 := sig2 b (w - 2 * D) with hσ2
  set S := Real.sqrt σ2 * Real.sqrt (2 * Real.pi) with hSdef
  have hS : 0 < S := mul_pos (Real.sqrt_pos.mpr hsig) (Real.sqrt_pos.mpr (by positivity))
  set u := uB b w D s with hu
  set np := nuP b w D s with hnp
  set nm := nuM b w D s with hnm
  set ε := epsU (w - 2 * D) with hε
  set E := Real.exp u with hE
  have haE : Real.exp (-u) * E = 1 := by rw [hE, ← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have hlo0 : 0 < Real.exp (-u) * Real.exp (-nm) - ε := by
    have h := mul_lt_mul_of_pos_left hpos (Real.exp_pos (-u))
    have e : Real.exp (-u) * (ε * E) = ε := by
      rw [mul_left_comm, haE, mul_one]
    linarith
  refine ⟨div_pos hlo0 hS, ?_, ?_⟩
  · intro v hv0 hv1
    have hv0R : (0 : ℝ) ≤ v := by exact_mod_cast hv0
    have hv1R : (v : ℝ) ≤ 2 * D * ((b : ℝ) - 1) := by exact_mod_cast hv1
    have hG := U_gaussian b (w - 2 * D) hb hN (s - v)
    rw [← hσ2, ← hSdef, ← hε] at hG
    set y0 : ℝ := (s : ℝ) - cen b w with hy0
    set X : ℝ := (D : ℝ) * ((b : ℝ) - 1) with hX
    have hX0 : 0 ≤ X := by
      have : (0 : ℝ) ≤ (b : ℝ) - 1 := by linarith
      positivity
    have hcN : cen b (w - 2 * D) = cen b w - X := by
      unfold cen; rw [hX, Nat.cast_sub hw]; push_cast; ring
    have hy : (((s - v : ℤ) : ℝ) - cen b (w - 2 * D)) = y0 + (X - v) := by
      rw [hcN, hy0]; push_cast; ring
    rw [hy] at hG
    set t : ℝ := X - v with ht
    have hta : |t| ≤ X := by rw [abs_le]; constructor <;> linarith
    have hyt : |y0 * t| ≤ |y0| * X := by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left hta (abs_nonneg _)
    have ht2 : t ^ 2 ≤ X ^ 2 := by
      rw [← sq_abs t]; exact pow_le_pow_left₀ (abs_nonneg _) hta 2
    have h1 := le_abs_self (y0 * t)
    have h2 := neg_abs_le (y0 * t)
    have hup : (y0 + t) ^ 2 ≤ y0 ^ 2 + 2 * |y0| * X + X ^ 2 := by nlinarith
    have hdn : y0 ^ 2 - 2 * |y0| * X ≤ (y0 + t) ^ 2 := by nlinarith [sq_nonneg t]
    have hσ0 : 0 < 2 * σ2 := by linarith
    -- the Gaussian factor between the two bounds
    have hglo : Real.exp (-u) * Real.exp (-nm) ≤ Real.exp (-(y0 + t) ^ 2 / (2 * σ2)) := by
      rw [← Real.exp_add, Real.exp_le_exp, hu, hnm]
      unfold uB nuM
      rw [← hσ2, ← hy0, ← hX]
      have e : -((y0) ^ 2 / (2 * σ2)) + -((2 * |y0| * X + X ^ 2) / (2 * σ2))
          = (-(y0 ^ 2 + 2 * |y0| * X + X ^ 2)) / (2 * σ2) := by ring
      rw [e, div_le_div_iff_of_pos_right hσ0]
      linarith
    have hghi : Real.exp (-(y0 + t) ^ 2 / (2 * σ2)) ≤ Real.exp (-u) * Real.exp np := by
      rw [← Real.exp_add, Real.exp_le_exp, hu, hnp]
      unfold uB nuP
      rw [← hσ2, ← hy0, ← hX]
      have e : -(y0 ^ 2 / (2 * σ2)) + |y0| * X / σ2 = (-(y0 ^ 2) + 2 * |y0| * X) / (2 * σ2) := by
        field_simp
      rw [e, div_le_div_iff_of_pos_right hσ0]
      linarith
    obtain ⟨hG1, hG2⟩ := abs_le.mp hG
    constructor
    · rw [div_le_iff₀ hS, mul_comm]; linarith
    · rw [le_div_iff₀ hS, mul_comm]; linarith
  · rw [← sub_div, div_div_div_cancel_right₀ hS.ne']
    unfold epsB
    rw [← hu, ← hnp, ← hnm, ← hε, ← hE]
    have hden : Real.exp (-nm) - ε * E ≠ 0 := by
      linarith
    rw [div_eq_div_iff hlo0.ne' hden]
    linear_combination (-(Real.exp np * ε + Real.exp (-nm) * ε)) * haE

/-- §9.3, the bound on `u` (abstract form): `y² ≤ C²b²W`, `C² ≤ 0.1089·L`, `N ≥ 0.99999·W`,
`b² − 1 ≥ 0.99999·b²` give `y²/(2σ²) ≤ 0.6535·L` with `σ² = N(b² − 1)/12` -/
theorem u_le {y C b W N L : ℝ} (hW : 0 < W) (hN : 0.99999 * W ≤ N) (hb : 0.99999 * b ^ 2 ≤ b ^ 2 - 1)
    (hL : 0 ≤ L) (hy : y ^ 2 ≤ C ^ 2 * b ^ 2 * W) (hC : C ^ 2 ≤ 0.1089 * L) :
    y ^ 2 / (2 * (N * (b ^ 2 - 1) / 12)) ≤ 0.6535 * L := by
  have hb2 : 0 < b ^ 2 := by nlinarith [sq_nonneg b]
  have hb1 : 0 < b ^ 2 - 1 := by nlinarith
  have hN0 : 0 < N := by nlinarith
  have hNb : 0.99999 * W * (0.99999 * b ^ 2) ≤ N * (b ^ 2 - 1) :=
    mul_le_mul hN hb (by positivity) hN0.le
  rw [div_le_iff₀ (by positivity)]
  have h1 : y ^ 2 ≤ 0.1089 * L * (b ^ 2 * W) := by
    calc y ^ 2 ≤ C ^ 2 * b ^ 2 * W := hy
      _ = C ^ 2 * (b ^ 2 * W) := by ring
      _ ≤ 0.1089 * L * (b ^ 2 * W) := mul_le_mul_of_nonneg_right hC (by positivity)
  have h2 := mul_le_mul_of_nonneg_left hNb hL
  nlinarith

/-- `w^{−1/3} ≤ 1/100` for `w ≥ 10⁶` -/
theorem rpow_third_le {W : ℝ} (hW : 10 ^ 6 ≤ W) : W ^ (-(1 / 3 : ℝ)) ≤ 1 / 100 := by
  have hW0 : 0 ≤ W := by linarith
  set c := W ^ (1 / 3 : ℝ) with hc
  have hc0 : 0 ≤ c := Real.rpow_nonneg hW0 _
  have hc3 : c ^ 3 = W := by
    rw [hc, ← Real.rpow_natCast, ← Real.rpow_mul hW0]; norm_num
  have hc100 : 100 ≤ c := by
    by_contra hlt
    rw [not_le] at hlt
    have : c ^ 3 < 100 ^ 3 := pow_lt_pow_left₀ hlt hc0 (by norm_num)
    linarith
  rw [Real.rpow_neg hW0, ← hc]
  rw [inv_le_comm₀ (by linarith) (by norm_num)]
  linarith

/-- `e^u ≤ w·w^{−1/3}` when `u ≤ 0.6535·ln w`, `w ≥ 1` -/
theorem exp_le_mul_third {W u : ℝ} (hW : 1 ≤ W) (hu : u ≤ 0.6535 * Real.log W) :
    Real.exp u ≤ W * W ^ (-(1 / 3 : ℝ)) := by
  have hW0 : 0 < W := by linarith
  calc Real.exp u ≤ Real.exp (Real.log W * 0.6535) := Real.exp_le_exp.mpr (by linarith)
    _ = W ^ (0.6535 : ℝ) := (Real.rpow_def_of_pos hW0 _).symm
    _ = W * W ^ (-0.3465 : ℝ) := by
        rw [show (0.6535 : ℝ) = 1 + (-0.3465) by norm_num, Real.rpow_add hW0, Real.rpow_one]
    _ ≤ W * W ^ (-(1 / 3 : ℝ)) :=
        mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hW (by norm_num)) hW0.le

/-- §9.3, `ν₊` (abstract form) -/
theorem nuP_bound {y C b sq D N lam : ℝ} (hb : 1000 ≤ b) (hC0 : 0 ≤ C) (hD : 0 ≤ D) (hsq : 0 < sq)
    (hs : |y| ≤ C * b * sq) (hlamsq : lam * sq = (C + 1) * D) (hlam0 : 0 ≤ lam)
    (hN : 0.99999 * sq ^ 2 ≤ N) :
    |y| * (D * (b - 1)) / (N * (b ^ 2 - 1) / 12) ≤ 12.001 * lam := by
  have hb1 : 0 ≤ b - 1 := by linarith
  have hb2 : 0 < b ^ 2 - 1 := by nlinarith
  have hN0 : 0 < N := by nlinarith
  rw [div_le_iff₀ (by positivity)]
  have hya : |y| * (D * (b - 1)) ≤ C * b * sq * (D * (b - 1)) :=
    mul_le_mul_of_nonneg_right hs (by positivity)
  refine hya.trans ?_
  have e1 : C * b ≤ (12.001 / 12 * 0.99999) * ((C + 1) * (b + 1)) := by nlinarith
  have e2 : 0 ≤ sq * D * (b - 1) := by positivity
  have e3 := mul_le_mul_of_nonneg_right e1 e2
  have e4 := mul_le_mul_of_nonneg_left hN (show 0 ≤ 12.001 / 12 * lam * (b ^ 2 - 1) by positivity)
  have e5 : (12.001 / 12 * 0.99999) * ((C + 1) * (b + 1)) * (sq * D * (b - 1))
      = 12.001 / 12 * lam * (b ^ 2 - 1) * (0.99999 * sq ^ 2) := by
    rw [show 12.001 / 12 * lam * (b ^ 2 - 1) * (0.99999 * sq ^ 2)
        = (12.001 / 12 * 0.99999) * (lam * sq) * sq * (b ^ 2 - 1) by ring, hlamsq]
    ring
  have e6 : C * b * sq * (D * (b - 1)) = C * b * (sq * D * (b - 1)) := by ring
  have e7 : 12.001 * lam * (N * (b ^ 2 - 1) / 12) = 12.001 / 12 * lam * (b ^ 2 - 1) * N := by ring
  rw [e6, e7]
  linarith

/-- §9.3, `X²/(2σ_N²)` (abstract form) -/
theorem nuX_bound {D b sq N lam : ℝ} (hD : 0 ≤ D) (hb : 1000 ≤ b) (hDsq : D ≤ lam * sq)
    (hD1000 : 1000 * D ≤ sq) (hlam0 : 0 ≤ lam) (hsq : 0 < sq) (hN : 0.99999 * sq ^ 2 ≤ N) :
    (D * (b - 1)) ^ 2 / (2 * (N * (b ^ 2 - 1) / 12)) ≤ 0.007 * lam := by
  have hb1 : 0 ≤ b - 1 := by linarith
  have hb2 : 0 < b ^ 2 - 1 := by nlinarith
  have hN0 : 0 < N := by nlinarith
  rw [div_le_iff₀ (by positivity)]
  have e1 : (b - 1) ^ 2 ≤ b ^ 2 - 1 := by nlinarith
  have e2 : D ^ 2 ≤ lam * sq * (sq / 1000) := by
    have : D ≤ sq / 1000 := by linarith
    exact pow_two D ▸ mul_le_mul hDsq this hD (by positivity)
  have e3 : D ^ 2 * (b - 1) ^ 2 ≤ lam * sq * (sq / 1000) * (b ^ 2 - 1) :=
    mul_le_mul e2 e1 (by positivity) (by positivity)
  have e5 := mul_le_mul_of_nonneg_left hN (show 0 ≤ lam * (b ^ 2 - 1) by positivity)
  have e6 : (D * (b - 1)) ^ 2 = D ^ 2 * (b - 1) ^ 2 := by ring
  have e7 : lam * sq * (sq / 1000) * (b ^ 2 - 1) = (1 / 1000 / 0.99999) * (lam * (b ^ 2 - 1) * (0.99999 * sq ^ 2)) := by
    ring
  have e8 : 0.007 * lam * (2 * (N * (b ^ 2 - 1) / 12)) = 0.007 / 6 * (lam * (b ^ 2 - 1) * N) := by ring
  have e9 : 0 ≤ lam * (b ^ 2 - 1) * (0.99999 * sq ^ 2) := by positivity
  rw [e6, e8]
  rw [e7] at e3
  nlinarith

/-- §9.3, the quotient: the hypothesis of (i) and `ε ≤ 25λ + 0.43q` from the four sizes -/
theorem quot_bound {np nm E lam q : ℝ} (hP0 : 0 ≤ np) (hP : np ≤ 12.001 * lam) (hM : nm ≤ 12.008 * lam)
    (hlam : lam ≤ 1 / 1000) (hlam0 : 0 ≤ lam) (hE0 : 0 ≤ E) (hE : E ≤ 0.2101 * q) (hq0 : 0 ≤ q)
    (hq1 : q ≤ 1 / 100) :
    E < Real.exp (-nm) ∧
    (Real.exp np - Real.exp (-nm) + 2 * E) / (Real.exp (-nm) - E) ≤ 25 * lam + 0.43 * q := by
  have hm1 : 1 - nm ≤ Real.exp (-nm) := by linarith [Real.add_one_le_exp (-nm)]
  have ha1 : Real.exp np * (1 - np) ≤ 1 := by
    have h1 : 1 - np ≤ Real.exp (-np) := by linarith [Real.add_one_le_exp (-np)]
    have h2 := mul_le_mul_of_nonneg_left h1 (Real.exp_pos np).le
    rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h2
  have ha0 := (Real.exp_pos np).le
  have hnp : np ≤ 0.012001 := by linarith
  have ha : Real.exp np ≤ 1.0122 := by nlinarith
  have hanp : Real.exp np - 1 ≤ np * 1.0122 := by nlinarith
  have hden : 0.98589 ≤ Real.exp (-nm) - E := by linarith
  refine ⟨by linarith, ?_⟩
  rw [div_le_iff₀ (by linarith)]
  have hsum0 : 0 ≤ 25 * lam + 0.43 * q := by positivity
  have := mul_le_mul_of_nonneg_left hden hsum0
  nlinarith

/-- §9.3 (the content of Theorem B (ii)): the hypothesis of (i) holds and
`ε(b, w, s) ≤ 25λ + 0.43·w^{−1/3}` -/
theorem epsB_le {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s) ∧
    epsB b w (params d b a' κ₀ A).D s
      ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) := by
  obtain ⟨-, -, hb151, -⟩ := K_of_B0 h.hd h.hb
  have h4 := item4 h.hd h.hb h.hκ h.hA h.hw.1
  have h8 := item8 h.hd h.hb h.hκ h.hA h.hw.1
  set D := (params d b a' κ₀ A).D with hDdef
  have hD4 : 4 ≤ D := by rw [hDdef]; simp only [params]; omega
  have h2D : 2 * D ≤ w := h4.2.2.2
  have hN64 : 64 ≤ w - 2 * D := h8.2.2.2
  have hbR : (2 : ℝ) ^ 151 ≤ b := by exact_mod_cast hb151
  have hb1000 : (1000 : ℝ) ≤ b := le_trans (by norm_num) hbR
  have hDR : (4 : ℝ) ≤ D := by exact_mod_cast hD4
  clear hbR hb151
  have hwpos : 0 < w := by omega
  set W : ℝ := (w : ℝ) with hWdef
  have hW0 : 0 < W := by rw [hWdef]; exact_mod_cast hwpos
  set sq := Real.sqrt W with hsq
  have hsq0 : 0 < sq := Real.sqrt_pos.mpr hW0
  have hsqsq : sq ^ 2 = W := Real.sq_sqrt hW0.le
  set lam := (C + 1) * D / sq with hlamdef
  have hlamsq : lam * sq = (C + 1) * D := by rw [hlamdef]; field_simp
  have hlam0 : 0 ≤ lam := by positivity
  have hDsq : (D : ℝ) ≤ lam * sq := by rw [hlamsq]; nlinarith
  have hD1000 : 1000 * (D : ℝ) ≤ sq := by
    have : 1000 * (lam * sq) ≤ sq := by nlinarith
    linarith
  have hWD : 10 ^ 6 * (D : ℝ) ^ 2 ≤ W := by rw [← hsqsq]; nlinarith
  have hW6 : (10 : ℝ) ^ 6 ≤ W := by nlinarith
  have hW1 : (1 : ℝ) ≤ W := by linarith
  -- `N = w − 2D`
  set Nr : ℝ := ((w - 2 * D : ℕ) : ℝ) with hNrdef
  have hNr : Nr = W - 2 * D := by rw [hNrdef, Nat.cast_sub h2D]; push_cast; ring
  have hNW : 0.99999 * W ≤ Nr := by rw [hNr]; nlinarith
  have hNle : Nr ≤ W := by rw [hNr]; linarith
  have hN0 : 0 < Nr := by linarith
  have hbb : 0.99999 * (b : ℝ) ^ 2 ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
  have hb2 : 0 < (b : ℝ) ^ 2 - 1 := by nlinarith
  have hσ : sig2 b (w - 2 * D) = Nr * ((b : ℝ) ^ 2 - 1) / 12 := by unfold sig2; rfl
  have hσ0 : 0 < sig2 b (w - 2 * D) := by rw [hσ]; positivity
  -- the window
  set y := (s : ℝ) - cen b w with hy
  have hL0 : 0 ≤ Real.log W := Real.log_nonneg hW1
  have hC2 : C ^ 2 ≤ 0.1089 * Real.log W := by
    have h1 : C ^ 2 ≤ (0.33 * Real.sqrt (Real.log W)) ^ 2 := pow_le_pow_left₀ hC0 hC 2
    rw [mul_pow, Real.sq_sqrt hL0] at h1; linarith
  have hy2 : y ^ 2 ≤ C ^ 2 * (b : ℝ) ^ 2 * W := by
    have h1 : |y| ^ 2 ≤ (C * b * sq) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) hs 2
    rw [sq_abs, mul_pow, mul_pow, hsqsq] at h1; exact h1
  -- `u ≤ 0.6535 ln w`, `ε_U e^u ≤ 0.2101 q`
  have hu : uB b w D s ≤ 0.6535 * Real.log W := by
    unfold uB; rw [hσ]; exact u_le hW0 hNW hbb hL0 hy2 hC2
  set q := W ^ (-(1 / 3 : ℝ)) with hq
  have hq0 : 0 ≤ q := Real.rpow_nonneg hW0.le _
  have hq1 : q ≤ 1 / 100 := rpow_third_le hW6
  have heu := exp_le_mul_third hW1 hu
  have hεU := epsU_le hN64
  have hεU0 : 0 ≤ epsU (w - 2 * D) := by
    unfold epsU
    have : (0 : ℝ) ≤ ((w - 2 * D : ℕ) : ℝ) - 1 := by rw [← hNrdef]; linarith
    positivity
  set E := epsU (w - 2 * D) * Real.exp (uB b w D s) with hE
  have hE0 : 0 ≤ E := by positivity
  have hEq : E ≤ 0.2101 * q := by
    calc E ≤ 0.21 / Nr * (W * q) := mul_le_mul hεU heu (Real.exp_pos _).le (by positivity)
      _ = 0.21 * (W / Nr) * q := by ring
      _ ≤ 0.21 * (1 / 0.99999) * q := by
          have hWN : W / Nr ≤ 1 / 0.99999 := by
            rw [div_le_div_iff₀ hN0 (by norm_num)]; linarith
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hWN (by norm_num)) hq0
      _ ≤ 0.2101 * q := mul_le_mul_of_nonneg_right (by norm_num) hq0
  -- `ν₊ ≤ 12.001λ`, `ν₋ ≤ 12.008λ`
  have hNW' : 0.99999 * sq ^ 2 ≤ Nr := by rw [hsqsq]; exact hNW
  have hP : nuP b w D s ≤ 12.001 * lam := by
    unfold nuP; rw [← hy, hσ]
    exact nuP_bound hb1000 hC0 (by linarith) hsq0 hs hlamsq hlam0 hNW'
  have hM : nuM b w D s = nuP b w D s
      + (D * ((b : ℝ) - 1)) ^ 2 / (2 * sig2 b (w - 2 * D)) := by
    unfold nuM nuP; field_simp
  have hX : (D * ((b : ℝ) - 1)) ^ 2 / (2 * sig2 b (w - 2 * D)) ≤ 0.007 * lam := by
    rw [hσ]; exact nuX_bound (by linarith) hb1000 hDsq hD1000 hlam0 hsq0 hNW'
  have hP0 : 0 ≤ nuP b w D s := by
    unfold nuP
    exact div_nonneg (mul_nonneg (abs_nonneg _) (mul_nonneg (Nat.cast_nonneg _) (by linarith))) hσ0.le
  have hMl : nuM b w D s ≤ 12.008 * lam := by rw [hM]; linarith only [hP, hX]
  have hq := quot_bound hP0 hP hMl hlam hlam0 hE0 hEq hq0 hq1
  refine ⟨hq.1, ?_⟩
  unfold epsB
  rw [mul_assoc (2 : ℝ)]
  exact hq.2

end DigitSum
