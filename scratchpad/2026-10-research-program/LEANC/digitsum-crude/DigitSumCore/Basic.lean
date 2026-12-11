import WeylTop.Basic

/-!
# Digits, digit sums, finite averages, the polynomial data (BLUEPRINT §2.2–§2.8, §3.1)

PROOF §0.1 and Lemma 7.1. `CoreHyp` and `Ebig` are in `DigitSumCore.Compare`; `phi` is in
`DigitSumCore.Phi`; `BSmooth`, `StabIndex`, `xJ` are in `DigitSumCore.Smooth`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-! ## Digits (§2.2) -/

/-- `digit_i(N)` in base `b` -/
def digit (b i N : ℕ) : ℕ := N / b ^ i % b

/-- the sum of the `w` lowest base-`b` digits (padding with zeros) -/
def dsum (b w N : ℕ) : ℕ := ∑ i ∈ range w, digit b i N

theorem digit_lt {b : ℕ} (i N : ℕ) (hb : 0 < b) : digit b i N < b := Nat.mod_lt _ hb

theorem digit_succ (b i N : ℕ) : digit b (i + 1) N = digit b i (N / b) := by
  simp [digit, pow_succ', Nat.div_div_eq_div_mul]

theorem dsum_succ (b w N : ℕ) : dsum b (w + 1) N = N % b + dsum b w (N / b) := by
  simp [dsum, Finset.sum_range_succ', digit_succ, add_comm]
  simp [digit]

theorem dsum_eq_digits_sum {b w N : ℕ} (hb : 2 ≤ b) (h : N < b ^ w) :
    dsum b w N = (Nat.digits b N).sum := by
  induction w generalizing N with
  | zero => simp at h; subst h; simp [dsum]
  | succ w ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [dsum, digit]
    · rw [dsum_succ, Nat.digits_def' (by omega) hN, List.sum_cons, ih]
      rw [pow_succ] at h
      exact Nat.div_lt_of_lt_mul (by rwa [mul_comm] at h)

theorem sum_digit_mul_pow {b w N : ℕ} (h : N < b ^ w) :
    ∑ i ∈ range w, digit b i N * b ^ i = N := by
  induction w generalizing N with
  | zero => simp at h; simp [h]
  | succ w ih =>
    rcases Nat.eq_zero_or_pos b with rfl | hb
    · simp at h
    have hN : N / b < b ^ w := by
      rw [Nat.div_lt_iff_lt_mul hb, ← pow_succ]; exact h
    rw [Finset.sum_range_succ']
    simp only [digit_succ, pow_succ']
    have : ∑ i ∈ range w, digit b i (N / b) * (b * b ^ i) = b * (N / b) := by
      calc ∑ i ∈ range w, digit b i (N / b) * (b * b ^ i)
          = b * ∑ i ∈ range w, digit b i (N / b) * b ^ i := by
            rw [Finset.mul_sum]; congr 1; ext i; ring
        _ = b * (N / b) := by rw [ih hN]
    have hmd := Nat.mod_add_div N b
    rw [this]; simp only [digit, pow_zero, Nat.div_one, mul_one]; linarith

theorem digit_le {b : ℕ} (i N : ℕ) (hb : 0 < b) : digit b i N ≤ b - 1 := by
  have := digit_lt i N hb; omega

theorem dsum_le {b : ℕ} (w N : ℕ) (hb : 0 < b) : dsum b w N ≤ w * (b - 1) := by
  unfold dsum
  calc ∑ i ∈ range w, digit b i N ≤ ∑ _i ∈ range w, (b - 1) :=
        Finset.sum_le_sum fun i _ => digit_le i N hb
    _ = w * (b - 1) := by simp

/-- Lemma 7.1 -/
theorem dsum_modEq {b w N : ℕ} (hb : 2 ≤ b) (h : N < b ^ w) :
    (dsum b w N : ℤ) ≡ N [ZMOD ((b : ℤ) - 1)] := by
  have hN : (N : ℤ) = ∑ i ∈ range w, (digit b i N : ℤ) * (b : ℤ) ^ i := by
    conv_lhs => rw [← sum_digit_mul_pow h]
    push_cast; rfl
  rw [hN, dsum, Int.modEq_iff_dvd]
  push_cast
  rw [← Finset.sum_sub_distrib]
  apply Finset.dvd_sum
  intro i _
  have h1 : (b : ℤ) - 1 ∣ (b : ℤ) ^ i - 1 := by simpa using sub_dvd_pow_sub_pow (b : ℤ) 1 i
  rw [show (digit b i N : ℤ) * (b : ℤ) ^ i - (digit b i N : ℤ)
      = (digit b i N : ℤ) * ((b : ℤ) ^ i - 1) by ring]
  exact Dvd.dvd.mul_left h1 _

/-! ## Finite averages and probabilities (§2.4) -/

/-- average over `t < M` -/
noncomputable def avg (M : ℕ) (F : ℕ → ℝ) : ℝ := (∑ t ∈ range M, F t) / M

/-- probability over `t < M` -/
noncomputable def prob (M : ℕ) (p : ℕ → Prop) [DecidablePred p] : ℝ :=
  ((range M).filter p).card / M

theorem prob_eq_avg (M : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    prob M p = avg M (fun t => if p t then 1 else 0) := by
  unfold prob avg; rw [Finset.sum_boole]

theorem avg_mono {M : ℕ} {F G : ℕ → ℝ} (h : ∀ t < M, F t ≤ G t) : avg M F ≤ avg M G := by
  unfold avg
  exact div_le_div_of_nonneg_right
    (Finset.sum_le_sum fun t ht => h t (Finset.mem_range.1 ht)) (Nat.cast_nonneg M)

theorem prob_nonneg (M : ℕ) (p : ℕ → Prop) [DecidablePred p] : 0 ≤ prob M p := by
  unfold prob; positivity

theorem prob_le_one (M : ℕ) (p : ℕ → Prop) [DecidablePred p] : prob M p ≤ 1 := by
  unfold prob
  rcases Nat.eq_zero_or_pos M with rfl | hM
  · simp
  · rw [div_le_one (by exact_mod_cast hM)]
    exact_mod_cast (Finset.card_filter_le _ _).trans (Finset.card_range M).le

theorem avg_const {M : ℕ} (hM : 0 < M) (c : ℝ) : avg M (fun _ => c) = c := by
  unfold avg
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  field_simp

/-! ## The polynomial and its values (§2.6) -/

/-- the value `P(m₁ + t)` as a natural number (`0` if negative) -/
noncomputable def pval (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ := (P.eval (m₁ + t)).toNat

/-- `s_P(n)` for `n = m₁ + t`: the sum of the `w` lowest digits of `P(n)` -/
noncomputable def sP (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ := dsum b w (pval P m₁ t)

/-- the sum of the digits at the `2D` edge positions `[0, D) ∪ [w − D, w)` -/
noncomputable def sEdge (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ :=
  ∑ i ∈ range D, digit b i (pval P m₁ t) + ∑ i ∈ Ico (w - D) w, digit b i (pval P m₁ t)

/-- the sum of the digits at the middle positions `[D, w − D)` -/
noncomputable def sMid (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ :=
  ∑ i ∈ Ico D (w - D), digit b i (pval P m₁ t)

theorem sP_eq {b w D : ℕ} (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) (hw : 2 * D ≤ w) :
    sP b w P m₁ t = sEdge b w D P m₁ t + sMid b w D P m₁ t := by
  unfold sP sEdge sMid dsum
  rw [← Finset.sum_range_add_sum_Ico _ (show D ≤ w by omega),
    ← Finset.sum_Ico_consecutive _ (show D ≤ w - D by omega) (show w - D ≤ w by omega)]
  ring

theorem sEdge_le {b : ℕ} (w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) (hb : 0 < b) :
    sEdge b w D P m₁ t ≤ 2 * D * (b - 1) := by
  unfold sEdge
  have h1 : ∑ i ∈ range D, digit b i (pval P m₁ t) ≤ D * (b - 1) := by
    calc _ ≤ ∑ _i ∈ range D, (b - 1) := Finset.sum_le_sum fun i _ => digit_le i _ hb
      _ = D * (b - 1) := by simp
  have h2 : ∑ i ∈ Ico (w - D) w, digit b i (pval P m₁ t) ≤ D * (b - 1) := by
    calc _ ≤ ∑ _i ∈ Ico (w - D) w, (b - 1) := Finset.sum_le_sum fun i _ => digit_le i _ hb
      _ = (w - (w - D)) * (b - 1) := by simp
      _ ≤ D * (b - 1) := Nat.mul_le_mul_right _ (by omega)
  linarith

/-- `ν_I(s)` for `I = {m₁, …, m₁ + M − 1}` -/
noncomputable def nu (b : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (s : ℤ) : ℝ :=
  prob M fun t => P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]

/-- `R_P(s)` -/
noncomputable def RP (b : ℕ) (P : ℤ[X]) (s : ℤ) : ℕ :=
  ((range (b - 1)).filter fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD ((b : ℤ) - 1)]).card

/-- the polynomial, the interval and the size hypothesis (S) -/
structure PolyData (b w d a' κ₀ : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) : Prop where
  deg : P.natDegree = d
  lead_pos : 0 < P.leadingCoeff
  lead_le : P.leadingCoeff ≤ (b : ℤ) ^ a'
  range : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w
  size : (b : ℤ) ^ w ≤ 2 * P.leadingCoeff * (M : ℤ) ^ d * (b : ℤ) ^ κ₀

/-! ## Z, arcs, levels (§2.7, §2.8) -/

/-- `Z(h) = E_{n∈I} e(h·P(n)/b^w)` -/
noncomputable def Zc (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M h : ℕ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M, ee ((h : ℝ) * (pval P m₁ t : ℝ) / (b : ℝ) ^ w)

/-- `h/b^w` is within `V·b^{−w}` of a rational with denominator `≤ Q` -/
def InArc (b w Q V h : ℕ) : Prop :=
  ∃ r : ℚ, r.den ≤ Q ∧ |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (V : ℝ) / (b : ℝ) ^ w

/-- `Q_T = 2^a b^{a'} T^e` -/
def QT (b a e a' T : ℕ) : ℕ := 2 ^ a * b ^ a' * T ^ e
/-- `V_T = 2^{c+1} b^{κ₀} T^f` -/
def VT (b c f κ₀ T : ℕ) : ℕ := 2 ^ (c + 1) * b ^ κ₀ * T ^ f
/-- `p_T = ⌈log_b(2Q_T²)⌉` -/
def pT (b a e a' T : ℕ) : ℕ := Nat.clog b (2 * QT b a e a' T ^ 2)
/-- `s_T = ⌈log_b(2V_T + 1)⌉` -/
def sT (b c f κ₀ T : ℕ) : ℕ := Nat.clog b (2 * VT b c f κ₀ T + 1)

end DigitSum
