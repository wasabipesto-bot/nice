import DigitSumCrude.Flat
import DigitSumCrude.Params
import DigitSumCore.PolySize
import WeylTop

/-!
# The crude Theorem C (BLUEPRINT §5.1, §5.4, §5.5; Appendix B)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-! ## Helpers for §5.4 -/

/-- the lower half of `core_B`'s first step: flatness of `U_{w−2D}` gives `Lo ≤ U_w(s)` -/
theorem U_ge_of_flat {b w D : ℕ} (hb : 0 < b) (hw : 2 * D ≤ w) (s : ℤ) (Lo : ℝ)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) → Lo ≤ U b (w - 2 * D) (s - v)) :
    Lo ≤ U b w s := by
  have hconv : U b w s = ∑ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)),
      U b (2 * D) v * U b (w - 2 * D) (s - v) := by
    have := U_conv hb (2 * D) (w - 2 * D) s
    rwa [Nat.add_sub_cancel' hw] at this
  rw [hconv]
  calc Lo = ∑ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)), U b (2 * D) v * Lo := by
        rw [← Finset.sum_mul, sum_U hb, one_mul]
    _ ≤ _ := Finset.sum_le_sum fun v hv' => by
        rw [Finset.mem_Icc] at hv'; push_cast at hv'
        exact mul_le_mul_of_nonneg_left (hflat v hv'.1 hv'.2) (U_nonneg _ _ _)

/-- §5.3, last line: `W ≤ D²` -/
theorem crW_le_sq {d b a' A : ℕ} (hd : 2 ≤ d) : crW d b a' A ≤ Dcr d b a' A ^ 2 := by
  have hg := (expo_facts hd).1
  have hW : crW d b a' A = 2 * Dcr d b a' A + 34 * gE d * crL2 b * crM a' A ^ 2 := rfl
  have hD : Dcr d b a' A = 2 * gE d * (Nat.log 2 b + 2) * crM a' A := rfl
  have hL : crL2 b = Nat.log 2 b + 1 := rfl
  have hm : 5 ≤ crM a' A := by unfold crM; omega
  rw [hW, hD, hL]
  generalize gE d = g at *
  generalize Nat.log 2 b = L
  generalize crM a' A = m at *
  have h1 : g * (L + 1) * m ^ 2 ≤ g * (L + 2) * m * m := by
    have : g * (L + 1) ≤ g * (L + 2) := Nat.mul_le_mul_left _ (by omega)
    calc g * (L + 1) * m ^ 2 = g * (L + 1) * m * m := by ring
      _ ≤ g * (L + 2) * m * m := by gcongr
  have h2 : 20 * m ≤ g * (L + 2) * m := by
    have : 20 ≤ g * (L + 2) := by nlinarith
    exact Nat.mul_le_mul_right _ this
  have h3 := Nat.mul_le_mul_left (g * (L + 2) * m) (show 4 + 34 * m ≤ 4 * (g * (L + 2) * m) by omega)
  have e : (2 * g * (L + 2) * m) ^ 2 = 4 * ((g * (L + 2) * m) * (g * (L + 2) * m)) := by ring
  have e2 : 2 * (2 * g * (L + 2) * m) = 4 * (g * (L + 2) * m) := by ring
  rw [e, e2]
  generalize g * (L + 2) * m = X at *
  nlinarith

theorem four_mul_add_one_le {j : ℕ} (hj : 5 ≤ j) : 4 * j + 1 ≤ 2 ^ j := by
  induction j, hj using Nat.le_induction with
  | base => norm_num
  | succ j hj ih => rw [pow_succ]; omega

/-- `2^c·N ≤ 2^⌊N/2⌋` for `N ≥ 4c + 11` -/
theorem mul_le_two_pow_half {c N : ℕ} (hN : 4 * c + 11 ≤ N) : 2 ^ c * N ≤ 2 ^ (N / 2) := by
  obtain ⟨j, hj⟩ : ∃ j, N / 2 = c + j := ⟨N / 2 - c, by omega⟩
  have h := four_mul_add_one_le (j := j) (by omega)
  have hN2 : N ≤ 2 * (N / 2) + 1 := by omega
  calc 2 ^ c * N ≤ 2 ^ c * 2 ^ j := Nat.mul_le_mul_left _ (by omega)
    _ = 2 ^ (N / 2) := by rw [hj, pow_add]

/-- §5.4 step 3, the sizes: `√w ≥ 10⁶D`, `0.9√w ≤ R ≤ √w` for `R = ⌊√(w − 2D)⌋` -/
theorem crude_R_facts {w D : ℕ} (hD : 1 ≤ D) (hwD : 10 ^ 12 * D ^ 2 ≤ w) :
    10 ^ 6 * (D : ℝ) ≤ Real.sqrt w ∧ 0.9 * Real.sqrt w ≤ ((w - 2 * D).sqrt : ℝ) ∧
      (((w - 2 * D).sqrt : ℕ) : ℝ) ≤ Real.sqrt w := by
  have h2D : 2 * D ≤ w := by nlinarith
  have hwR : (10 : ℝ) ^ 12 * (D : ℝ) ^ 2 ≤ w := by exact_mod_cast hwD
  have hD1 : (1 : ℝ) ≤ D := by exact_mod_cast hD
  set x := Real.sqrt w with hx
  have hx0 : 0 ≤ x := Real.sqrt_nonneg _
  have hxx : x ^ 2 = w := Real.sq_sqrt (Nat.cast_nonneg _)
  have h6 : 10 ^ 6 * (D : ℝ) ≤ x := by
    rw [hx, Real.le_sqrt (by positivity) (Nat.cast_nonneg _)]; nlinarith
  have hNR : (((w - 2 * D : ℕ)) : ℝ) = x ^ 2 - 2 * D := by
    rw [Nat.cast_sub h2D, hxx]; push_cast; ring
  have hsN : Real.sqrt ((w - 2 * D : ℕ) : ℝ) ≤ x :=
    Real.sqrt_le_sqrt (by exact_mod_cast Nat.sub_le w (2 * D))
  have h95 : 0.95 * x ≤ Real.sqrt ((w - 2 * D : ℕ) : ℝ) := by
    rw [Real.le_sqrt (by positivity) (Nat.cast_nonneg _), hNR]
    nlinarith
  have hlo := Real.real_sqrt_lt_nat_sqrt_succ (a := w - 2 * D)
  have hhi := Real.nat_sqrt_le_real_sqrt (a := w - 2 * D)
  refine ⟨h6, ?_, hhi.trans hsN⟩
  nlinarith

/-- §5.4 steps 2–4 in natural numbers: the sizes of `D = 2g(L₂ + 1)m₁` against `w` -/
theorem crude_D_facts {d g L m a' w D : ℕ} (hd : 2 ≤ d) (hdg : d ≤ g) (hm : a' + 6 ≤ m)
    (hD : D = 2 * g * (L + 2) * m) (hwD : 10 ^ 12 * D ^ 2 ≤ w) :
    1 ≤ D ∧ a' + 2 * d + 3 ≤ D ∧ L + 1 ≤ D ∧ D ^ 2 ≤ w ∧ D ≤ w ∧ 2 * D ≤ w ∧ 6 * D + 23 ≤ w := by
  have hgm : d * (a' + 6) ≤ g * m := Nat.mul_le_mul hdg hm
  have hDg : 4 * (g * m) ≤ D := by rw [hD]; nlinarith
  have hD1 : 1 ≤ D := by nlinarith
  have hLD : L + 1 ≤ D := by
    have : 1 ≤ g * m := by nlinarith
    rw [hD]; nlinarith
  have hDD : D ≤ D ^ 2 := by nlinarith
  refine ⟨hD1, by nlinarith, hLD, by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩

/-- §5.4 step 4: `m ≥ 2b` (from `PolyData.size` and `w ≥ a' + 2d + 3`) -/
theorem m_large {P : ℤ[X]} {b w d a' m : ℕ} {m₁ : ℤ} (hb : 2 ≤ b)
    (PD : PolyData b w d a' 1 P m₁ m) (hw : a' + 2 * d + 3 ≤ w) : 2 * b ≤ m := by
  by_contra hlt
  rw [not_le] at hlt
  have hB : (2 : ℤ) ≤ b := by exact_mod_cast hb
  have hmb : (m : ℤ) ≤ (b : ℤ) ^ 2 := by
    have : (m : ℤ) < 2 * b := by exact_mod_cast hlt
    nlinarith
  have hl := PD.lead_le
  have hs := PD.size
  have h1 : (b : ℤ) ^ w ≤ 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ 1 := by
    calc (b : ℤ) ^ w ≤ 2 * P.leadingCoeff * (m : ℤ) ^ d * (b : ℤ) ^ 1 := hs
      _ ≤ 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ 1 := by gcongr
  have h2 : 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ 1 ≤ (b : ℤ) ^ (a' + 2 * d + 2) := by
    calc 2 * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ 1
        ≤ (b : ℤ) * (b : ℤ) ^ a' * ((b : ℤ) ^ 2) ^ d * (b : ℤ) ^ 1 := by gcongr
      _ = (b : ℤ) ^ (a' + 2 * d + 2) := by ring
  have h3 : (b : ℤ) ^ (a' + 2 * d + 3) ≤ (b : ℤ) ^ w := pow_le_pow_right₀ (by linarith) hw
  have h4 : (b : ℤ) ^ (a' + 2 * d + 3) = b * (b : ℤ) ^ (a' + 2 * d + 2) := by ring
  have h5 : 0 < (b : ℤ) ^ (a' + 2 * d + 2) := by positivity
  nlinarith

/-- **Theorem C, crude constants** (BLUEPRINT §5.1). -/
theorem crude_C (d : ℕ) (hd : 2 ≤ d) (b : ℕ)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (D : ℕ) (hD : D = Dcr d b a' (max 1 (Nat.clog b w))) (hwD : 10 ^ 12 * D ^ 2 ≤ w)
    (s : ℤ) (hs : 25 * (2 * s - w * ((b : ℤ) - 1)) ^ 2 ≤ (b : ℤ) ^ 2 * w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ, |ϑ| ≤ 4 * 10 ^ 5 * D / Real.sqrt w ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  intro count
  obtain ⟨hg, hef, he2⟩ := expo_facts hd
  have hdf : d ≤ expF d := (expo_props d hd).2.2.1
  have hb10 : 10 ≤ b := le_trans (by norm_num) (crude_b_ge hd hb1)
  have hb2' : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  subst hD
  set A := max 1 (Nat.clog b w) with hAdef
  have hA : 1 ≤ A := le_max_left _ _
  have hwA : w ≤ b ^ A :=
    (Nat.le_pow_clog (by omega) w).trans (Nat.pow_le_pow_right hb0 (le_max_right _ _))
  set D := Dcr d b a' A with hDdef
  have hDexp : D = 2 * gE d * (Nat.log 2 b + 2) * crM a' A := rfl
  have hdg : d ≤ gE d := by unfold gE; omega
  obtain ⟨hD1, hDa, hLD, hDw, hD2w, hw2D, hw6⟩ :=
    crude_D_facts (g := gE d) (L := Nat.log 2 b) (m := crM a' A) (a' := a') hd hdg
      (by unfold crM; omega) hDexp hwD
  have hWw : crW d b a' A ≤ w := (crW_le_sq hd).trans hDw
  have H := crude_coreHyp hd hb1 hb2 hA hWw
  have hE := crude_Eadd hd hb1 hb2 hA hWw hwA
  have PD := polyData_C hd hb2' hdeg hlead hpos ha' hH1 hH hm hm₁ hw
  have hm1 : 1 ≤ m := le_trans (Nat.one_le_pow _ _ (Nat.mul_pos (by omega) hH1)) hm
  have hcount : (count : ℝ) = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := count_eq hb2' PD s
  have hnb := nu_bracket hb2' hm1 P (m₁ : ℤ) s
  have hbR : (10 : ℝ) ≤ b := by exact_mod_cast hb10
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm1
  refine ⟨?_, ?_, ?_⟩
  -- the bracket for `(b − 1)ν`
  · by_cases h0 : RP b P s = 0
    · rw [h0, Nat.cast_zero, zero_mul, sub_zero] at hnb
      refine ⟨0, ?_, ?_⟩
      · rw [abs_zero]; exact div_nonneg (by linarith) (by linarith)
      · rw [h0, Nat.cast_zero, zero_mul]; exact abs_nonpos_iff.mp hnb
    · have hRP : (0 : ℝ) < RP b P s := by exact_mod_cast Nat.pos_of_ne_zero h0
      refine ⟨(((b : ℝ) - 1) * nu b P m₁ m s - RP b P s) / RP b P s, ?_, ?_⟩
      · rw [abs_div, abs_of_pos hRP, div_le_iff₀ hRP]; linarith
      · field_simp; ring
  -- the zero case
  · intro h0
    have := (RP_zero hb2' PD.range h0).2
    rw [this, mul_zero] at hcount
    exact_mod_cast hcount
  -- the main case
  · intro h0
    obtain ⟨h6, h9, hRx⟩ := crude_R_facts hD1 hwD
    set N := w - 2 * D with hNdef
    set R := N.sqrt with hRdef
    set x := Real.sqrt w with hxdef
    have hDR : (1 : ℝ) ≤ D := by exact_mod_cast hD1
    have hx0 : 0 < x := by linarith
    have hR3 : 3 ≤ R := by
      have : (3 : ℝ) ≤ R := by linarith
      exact_mod_cast this
    have hNbig : 8 * b * N ≤ 2 ^ (N / 2) := by
      have hbL : 8 * b ≤ 2 ^ (D + 3) := by
        have h1 := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
        have h2 : 2 ^ (Nat.log 2 b).succ ≤ 2 ^ D := Nat.pow_le_pow_right (by norm_num) hLD
        rw [pow_add]; omega
      have hN : 4 * (D + 3) + 11 ≤ N := by omega
      calc 8 * b * N ≤ 2 ^ (D + 3) * N := Nat.mul_le_mul_right _ hbL
        _ ≤ 2 ^ (N / 2) := mul_le_two_pow_half hN
    have hNR : (N : ℝ) = (w : ℝ) - 2 * D := by
      rw [hNdef, Nat.cast_sub hw2D]; push_cast; ring
    have hxx : x ^ 2 = w := Real.sq_sqrt (Nat.cast_nonneg _)
    -- the window: `5|2s − w(b − 1)| ≤ b√w`
    have hX : 5 * |2 * (s : ℝ) - w * ((b : ℝ) - 1)| ≤ b * x := by
      have hsR : (25 : ℝ) * (2 * (s : ℝ) - w * ((b : ℝ) - 1)) ^ 2 ≤ (b : ℝ) ^ 2 * w := by
        exact_mod_cast hs
      have hsq : (5 * |2 * (s : ℝ) - w * ((b : ℝ) - 1)|) ^ 2 ≤ ((b : ℝ) * x) ^ 2 := by
        rw [mul_pow, sq_abs, mul_pow, hxx]; linarith
      exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).mp hsq
    have hwin : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
        4 * |2 * (s - v) - N * ((b : ℤ) - 1)| ≤ (b : ℤ) * N.sqrt := by
      intro v hv0 hv1
      have hv0R : (0 : ℝ) ≤ v := by exact_mod_cast hv0
      have hv1R : (v : ℝ) ≤ 2 * D * ((b : ℝ) - 1) := by exact_mod_cast hv1
      have hY : |2 * ((s : ℝ) - v) - N * ((b : ℝ) - 1)|
          ≤ |2 * (s : ℝ) - w * ((b : ℝ) - 1)| + 2 * D * ((b : ℝ) - 1) := by
        rw [hNR, abs_le]
        have := le_abs_self (2 * (s : ℝ) - w * ((b : ℝ) - 1))
        have := neg_abs_le (2 * (s : ℝ) - w * ((b : ℝ) - 1))
        constructor <;> linarith
      have h8 : 8 * (D : ℝ) ≤ 0.1 * x := by linarith
      have hb8 := mul_le_mul_of_nonneg_left h8 (by linarith : (0 : ℝ) ≤ b)
      have hb9 := mul_le_mul_of_nonneg_left h9 (by linarith : (0 : ℝ) ≤ b)
      have key : (4 : ℝ) * |2 * ((s : ℝ) - v) - N * ((b : ℝ) - 1)| ≤ (b : ℝ) * R := by
        linarith
      exact_mod_cast key
    obtain ⟨Lo, Hi, hLo, hratio, hflat⟩ := U_flat D s hb10 hR3 hNbig hwin
    have hRpos : (0 : ℝ) < R := by have : (3 : ℝ) ≤ R := by exact_mod_cast hR3
                                   linarith
    have hLo0 : 0 < Lo := lt_of_lt_of_le (by positivity) hLo
    have hUw : Lo ≤ U b w s := U_ge_of_flat hb0 hw2D s Lo (fun v h0 h1 => (hflat v h0 h1).1)
    have hmb := m_large hb2' PD (hDa.trans hD2w)
    have hnu : 1 / 2 ≤ ((b : ℝ) - 1) * nu b P m₁ m s := by
      have hRP : (1 : ℝ) ≤ RP b P s := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr h0
      have hq : ((b : ℝ) - 1) / m ≤ 1 / 2 := by
        rw [div_le_iff₀ (by linarith)]
        have : (2 * b : ℝ) ≤ m := by exact_mod_cast hmb
        linarith
      have := (abs_le.mp hnb).1
      have := mul_le_mul_of_nonneg_left hq (by linarith : (0 : ℝ) ≤ RP b P s)
      linarith
    set mlow : ℝ := 1 / (96 * b * R) with hmlow
    have hmpos : 0 < mlow := by positivity
    have hmain : mlow ≤ ((b : ℝ) - 1) * nu b P m₁ m s * U b w s := by
      calc mlow = 1 / 2 * (1 / (48 * b * R)) := by rw [hmlow]; field_simp; ring
        _ ≤ ((b : ℝ) - 1) * nu b P m₁ m s * U b w s :=
            mul_le_mul hnu (hLo.trans hUw) (by positivity) (by linarith)
    obtain ⟨ϑ, hϑ, hprob⟩ := core_rel (invTop d (by omega)) (by omega) H PD s Lo Hi hLo0 hflat
      mlow (1 / (b : ℝ) ^ (A + 2)) hmpos hmain hE
    refine ⟨ϑ, ?_, ?_⟩
    · have hDx : 0 ≤ (D : ℝ) / x := by positivity
      have r1 : (Hi - Lo) / Lo ≤ 324480 * ((D : ℝ) / x) := by
        calc (Hi - Lo) / Lo ≤ 292032 * D / R := hratio
          _ ≤ 292032 * D / (0.9 * x) :=
              div_le_div_of_nonneg_left (by positivity) (by positivity) h9
          _ = 324480 * ((D : ℝ) / x) := by field_simp; norm_num
      have r2 : 1 / (b : ℝ) ^ (A + 2) / mlow ≤ 10 * ((D : ℝ) / x) := by
        have hBA : (0 : ℝ) < (b : ℝ) ^ (A + 2) := by positivity
        have e : 1 / (b : ℝ) ^ (A + 2) / mlow = 96 * b * R / (b : ℝ) ^ (A + 2) := by
          rw [hmlow]; field_simp
        rw [e, mul_div_assoc', div_le_div_iff₀ hBA hx0]
        have hwAR : (w : ℝ) ≤ (b : ℝ) ^ A := by exact_mod_cast hwA
        calc 96 * (b : ℝ) * R * x ≤ 96 * b * x * x := by gcongr
          _ = 96 * b * w := by rw [← hxx]; ring
          _ ≤ 10 * b * b * w := by
              have : (0 : ℝ) ≤ b * w := by positivity
              have := mul_le_mul_of_nonneg_right (show (96 : ℝ) ≤ 10 * b by linarith) this
              linarith
          _ ≤ 10 * b * b * (b : ℝ) ^ A := by gcongr
          _ ≤ 10 * D * (b : ℝ) ^ (A + 2) := by
              have : (b : ℝ) ^ (A + 2) = b * b * (b : ℝ) ^ A := by ring
              rw [this]
              have : (0 : ℝ) ≤ b * b * (b : ℝ) ^ A := by positivity
              have := mul_le_mul_of_nonneg_right (show (10 : ℝ) ≤ 10 * D by linarith) this
              linarith
      rw [mul_div_assoc]
      linarith
    · rw [hcount, hprob]; ring

/-- §5.5: `M·n² ≤ 2^n/4` for all large `n` (from `n²/2^n → 0`) -/
theorem eventually_sq_le_two_pow (M : ℝ) : ∃ K : ℕ, ∀ n ≥ K, M * (n : ℝ) ^ 2 ≤ 2 ^ n / 4 := by
  have h := tendsto_pow_const_div_const_pow_of_one_lt 2 (by norm_num : (1 : ℝ) < 2)
  have hM : 0 < 4 * (|M| + 1) := by positivity
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (h.eventually (gt_mem_nhds (inv_pos.mpr hM)))
  refine ⟨K, fun n hn => ?_⟩
  have h1 := hK n hn
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  rw [div_lt_iff₀ h2] at h1
  have h3 : (n : ℝ) ^ 2 * (4 * (|M| + 1)) ≤ 2 ^ n := by
    have := mul_lt_mul_of_pos_right h1 hM
    rw [inv_mul_eq_div, div_mul_cancel₀ _ hM.ne'] at this
    linarith
  have h4 : M * (n : ℝ) ^ 2 ≤ (|M| + 1) * (n : ℝ) ^ 2 :=
    mul_le_mul_of_nonneg_right (by linarith [le_abs_self M]) (by positivity)
  linarith

/-- §5.5: for fixed `d, b, P, a'` the range hypothesis holds and the errors tend to `0` -/
theorem crude_C_tendsto (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 2 ≤ b) (P : ℤ[X])
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (a' : ℕ) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
        10 ^ 12 * (Dcr d b a' (max 1 (Nat.clog b w))) ^ 2 ≤ w ∧
        4 * 10 ^ 5 * (Dcr d b a' (max 1 (Nat.clog b w)) : ℝ) / Real.sqrt w ≤ ε ∧
        ((b : ℝ) - 1) / m ≤ ε := by
  intro ε hε
  set C : ℕ := 2 * gE d * (Nat.log 2 b + 2) * (a' + 6) with hC
  set M : ℝ := max (10 ^ 12 * (C : ℝ) ^ 2) ((4 * 10 ^ 5 * C / ε) ^ 2) with hMdef
  obtain ⟨K, hK⟩ := eventually_sq_le_two_pow M
  set W₀ := 2 ^ (K + 1) + 2 with hW₀
  set H : ℕ := 1 + ∑ i ∈ range d, (P.coeff i).natAbs with hHdef
  have hH1 : 1 ≤ H := by omega
  have hH : ∀ i < d, |P.coeff i| ≤ H := by
    intro i hi
    have := Finset.single_le_sum (f := fun i => (P.coeff i).natAbs) (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.mpr hi)
    have h' : (P.coeff i).natAbs ≤ H := by omega
    rw [Int.abs_eq_natAbs]; exact_mod_cast h'
  refine ⟨max (max ((d * H) ^ 2) (b ^ W₀ + 2)) (⌈(b : ℝ) / ε⌉₊ + 1), fun m hm w hw => ?_⟩
  have hm1 : (d * H) ^ 2 ≤ m := le_trans (le_max_left _ _) (le_trans (le_max_left _ _) hm)
  have hm2 : b ^ W₀ + 2 ≤ m := le_trans (le_max_right _ _) (le_trans (le_max_left _ _) hm)
  have hm3 : ⌈(b : ℝ) / ε⌉₊ + 1 ≤ m := le_trans (le_max_right _ _) hm
  -- `w ≥ W₀`
  have hPm : ((b ^ W₀ : ℕ) : ℤ) ≤ P.eval (m : ℤ) := by
    have hs := (poly_size hdeg hd hlead hH1 hH hm1).1
    have hmZ : (b ^ W₀ : ℤ) + 2 ≤ (m : ℤ) := by exact_mod_cast hm2
    have hb0 : (0 : ℤ) ≤ (b : ℤ) ^ W₀ := by positivity
    have h1 : (m : ℤ) ^ 2 ≤ (m : ℤ) ^ d := pow_le_pow_right₀ (by linarith) hd
    have h2 : (m : ℤ) ^ d ≤ P.leadingCoeff * (m : ℤ) ^ d :=
      le_mul_of_one_le_left (by positivity) hlead
    have h3 : 2 * (m : ℤ) ≤ (m : ℤ) ^ 2 := by nlinarith
    push_cast
    linarith
  have hwW : W₀ ≤ w := by
    have h0 : 0 ≤ P.eval (m : ℤ) := le_trans (by positivity) hPm
    have : b ^ W₀ ≤ (P.eval (m : ℤ)).toNat := (Int.le_toNat h0).mpr hPm
    rw [hw]; exact ((Nat.lt_digits_length_iff (by omega) _).mpr this).le
  -- `k = ⌈log₂ w⌉`
  set k := Nat.clog 2 w with hk
  have hk1 : K + 1 ≤ k := by
    by_contra hlt
    have : k ≤ K := by omega
    have := (Nat.clog_le_iff_le_pow (by norm_num : 1 < 2)).mp this
    have : 2 ^ K ≤ 2 ^ (K + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have : 0 < 2 ^ K := by positivity
    omega
  have hw1 : 1 < w := by
    have : 0 < 2 ^ K := by positivity
    have : 2 ^ (K + 1) = 2 * 2 ^ K := by ring
    omega
  have hwk : 2 ^ (k - 1) < w := by
    have := Nat.pow_pred_clog_lt_self 2 hw1
    simpa [hk, Nat.pred_eq_sub_one] using this
  have hA : max 1 (Nat.clog b w) ≤ k :=
    max_le (by omega) (Nat.clog_anti_left (by norm_num) hb)
  set Dv := Dcr d b a' (max 1 (Nat.clog b w)) with hDv
  have hDk : Dv ≤ C * (k + 1) := by
    rw [hDv, hC]; unfold Dcr
    rw [mul_assoc (2 * gE d * (Nat.log 2 b + 2))]
    apply Nat.mul_le_mul_left
    nlinarith
  have hDR : (Dv : ℝ) ≤ C * ((k : ℝ) + 1) := by exact_mod_cast hDk
  have hD0 : (0 : ℝ) ≤ Dv := Nat.cast_nonneg _
  have hMk := hK (k + 1) (by omega)
  have h2k : (2 : ℝ) ^ (k + 1) / 4 = 2 ^ (k - 1) := by
    obtain ⟨j, hj⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [hj, Nat.add_sub_cancel]; ring
  have hwR : (2 : ℝ) ^ (k - 1) < w := by exact_mod_cast hwk
  push_cast at hMk
  rw [h2k] at hMk
  have hMw : M * ((k : ℝ) + 1) ^ 2 < w := lt_of_le_of_lt hMk hwR
  have hk0 : (0 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 := by positivity
  refine ⟨?_, ?_, ?_⟩
  · have : (10 : ℝ) ^ 12 * (Dv : ℝ) ^ 2 ≤ w := by
      calc (10 : ℝ) ^ 12 * (Dv : ℝ) ^ 2 ≤ 10 ^ 12 * (C * ((k : ℝ) + 1)) ^ 2 := by gcongr
        _ = 10 ^ 12 * (C : ℝ) ^ 2 * ((k : ℝ) + 1) ^ 2 := by ring
        _ ≤ M * ((k : ℝ) + 1) ^ 2 := mul_le_mul_of_nonneg_right (le_max_left _ _) hk0
        _ ≤ w := hMw.le
    exact_mod_cast this
  · have hw0 : (0 : ℝ) < w := lt_of_le_of_lt (by positivity) hwR
    have hsw : 0 < Real.sqrt w := Real.sqrt_pos.mpr hw0
    rw [div_le_iff₀ hsw]
    have hsq : (4 * 10 ^ 5 * (Dv : ℝ)) ^ 2 ≤ (ε * Real.sqrt w) ^ 2 := by
      rw [mul_pow ε, Real.sq_sqrt hw0.le]
      calc (4 * 10 ^ 5 * (Dv : ℝ)) ^ 2 ≤ (4 * 10 ^ 5 * (C * ((k : ℝ) + 1))) ^ 2 := by gcongr
        _ = ε ^ 2 * ((4 * 10 ^ 5 * C / ε) ^ 2 * ((k : ℝ) + 1) ^ 2) := by field_simp
        _ ≤ ε ^ 2 * (M * ((k : ℝ) + 1) ^ 2) := by
            gcongr; exact le_max_right _ _
        _ ≤ ε ^ 2 * w := by gcongr
    exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).mp hsq
  · have hmR : (⌈(b : ℝ) / ε⌉₊ : ℝ) + 1 ≤ m := by exact_mod_cast hm3
    have hc := Nat.le_ceil ((b : ℝ) / ε)
    have hmpos : (0 : ℝ) < m := by linarith [Nat.cast_nonneg (α := ℝ) ⌈(b : ℝ) / ε⌉₊]
    rw [div_le_iff₀ hmpos]
    rw [div_le_iff₀ hε] at hc
    nlinarith

end DigitSum
