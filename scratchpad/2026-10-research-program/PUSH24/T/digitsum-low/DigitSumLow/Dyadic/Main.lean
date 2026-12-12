import DigitSumLow.Dyadic.Generic
import DigitSumLow.Main

/-!
# Theorem T, stage 3 (BLUEPRINT-T §1.6, §2.3; stage S3, milestone D3)

Parameters `m := 2(a′ + κ₀ + 2A + 2k₂ + 7)`, `Y := 2(k − 1)m + a′ + κ₀ + 2A + 4`; levels
`T_j = (b^m·2^j)^k` (`lowT`); `E_small″ = 2^(k+1)·b·G^c₀·N/b^m` with
`N = a + 1 + e·k·(m(L + 1) + 2)`, `L = ⌊log₂ b⌋` (written out in the statements, as `low_coreHyp`
writes out `E_small`).

Auxiliary lemmas (D3): `sum_lin_geom_eq`; on the low exponents `lowE_step`, `lowF_step`,
`one_le_lowF`, `gD_ge` (from the definitions alone) and `lowE_le_lowF'`, `lowA_le_lowC'` (from
`lowExpo_props`); on the parameters `classes_le`, `low_termD`, `low_N_le`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the closed form of `Σ_{j<J} (A₀ + B₀·j)/2^j` -/
theorem sum_lin_geom_eq (A₀ B₀ : ℝ) (J : ℕ) :
    ∑ j ∈ range J, (A₀ + B₀ * j) / 2 ^ j
      = 2 * A₀ + 2 * B₀ - (2 * A₀ + B₀ * (2 * J + 2)) / 2 ^ J := by
  induction J with
  | zero => simp; ring
  | succ n ih =>
    rw [sum_range_succ, ih]; push_cast; field_simp; ring

/-- `Σ_{j<J} (A₀ + B₀·j)/2^j ≤ 2A₀ + 2B₀` (BLUEPRINT-T §1.6 "The shells"). -/
theorem sum_lin_geom (A₀ B₀ : ℝ) (hA₀ : 0 ≤ A₀) (hB₀ : 0 ≤ B₀) (J : ℕ) :
    ∑ j ∈ range J, (A₀ + B₀ * j) / 2 ^ j ≤ 2 * A₀ + 2 * B₀ := by
  rw [sum_lin_geom_eq]
  have hJ : (0 : ℝ) ≤ 2 * J + 2 := by positivity
  have h : 0 ≤ (2 * A₀ + B₀ * (2 * J + 2)) / 2 ^ J :=
    div_nonneg (by nlinarith) (by positivity)
  linarith

/-- the parameters of stage 3 -/
noncomputable def lowParamsD (e f k b a' κ₀ A : ℕ) : LowParams :=
  let k₂ := (k + 1) / Nat.log 2 b + 1
  let m := 2 * (a' + κ₀ + 2 * A + 2 * k₂ + 7)
  let K₁ := e * k * m + a' + 1
  let K₂ := f * k * m + κ₀ + 1
  let Y := 2 * (k - 1) * m + a' + κ₀ + 2 * A + 4
  let D := ⌈lam b * K₁⌉₊ + 2 * K₁ + K₂ + A + Y + 2
  { k₂ := k₂, m := m, K₁ := K₁, K₂ := K₂, Y := Y, D := D,
    W := 2 * D + 17 * (K₁ + 2) * Y * (Nat.log 2 b + 1) }

/-! ## The number of dyadic classes and one shell -/

/-- `I_T ≤ a + e·k·(m(L + 1) + j + 1)` for `T = (b^m·2^(j+1))^k` (§1.6 "The shells") -/
theorem classes_le (a e k m b j : ℕ) :
    Nat.log 2 (2 ^ a * ((b ^ m * 2 ^ (j + 1)) ^ k) ^ e)
      ≤ a + e * k * (m * (Nat.log 2 b + 1) + j + 1) := by
  have hb : b ≤ 2 ^ (Nat.log 2 b + 1) := (Nat.lt_pow_succ_log_self (by norm_num) b).le
  have hX : b ^ m * 2 ^ (j + 1) ≤ 2 ^ (m * (Nat.log 2 b + 1) + j + 1) := by
    calc b ^ m * 2 ^ (j + 1) ≤ (2 ^ (Nat.log 2 b + 1)) ^ m * 2 ^ (j + 1) := by gcongr
      _ = 2 ^ (m * (Nat.log 2 b + 1) + j + 1) := by
          rw [← pow_mul, ← pow_add]; congr 1; ring
  have h : 2 ^ a * ((b ^ m * 2 ^ (j + 1)) ^ k) ^ e
      ≤ 2 ^ (a + e * k * (m * (Nat.log 2 b + 1) + j + 1)) := by
    calc 2 ^ a * ((b ^ m * 2 ^ (j + 1)) ^ k) ^ e
        ≤ 2 ^ a * ((2 ^ (m * (Nat.log 2 b + 1) + j + 1)) ^ k) ^ e := by gcongr
      _ = _ := by rw [← pow_mul, ← pow_mul, ← pow_add]; congr 1; ring
  calc _ ≤ Nat.log 2 (2 ^ (a + e * k * (m * (Nat.log 2 b + 1) + j + 1))) := Nat.log_mono_right h
    _ = _ := Nat.log_pow (by norm_num) _

/-- one shell of the dyadic `hsmall` (§1.6): `≤ 2^k·b·G^c₀/b^m · (A₀ + B₀·j)/2^j` with
`A₀ = a + 1 + e·k·(m(L + 1) + 1)`, `B₀ = e·k` -/
theorem low_termD {b a e c f a' κ₀ k m : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hac : a ≤ c + 1) (hef : e ≤ f) (hb5 : 5 * 2 ^ (a + c + 4) ≤ b) (j : ℕ) :
    massD b a e c f a' κ₀ (lowT b k m (j + 1)) / (lowT b k m j : ℝ)
      ≤ 2 ^ k * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) / (b : ℝ) ^ m
          * ((((a + 1 + e * k * (m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ)
              + ((e * k : ℕ) : ℝ) * j) / 2 ^ j) := by
  have hX : 1 ≤ b ^ m * 2 ^ (j + 1) := Nat.mul_pos (pow_pos (by omega) _) (by positivity)
  have h := massD_le (a' := a') (κ₀ := κ₀) hb hk hX hK hac hef hb5
  have hT1 : lowT b k m (j + 1) = (b ^ m * 2 ^ (j + 1)) ^ k := rfl
  rw [hT1]
  have hIR : ((Nat.log 2 (2 ^ a * ((b ^ m * 2 ^ (j + 1)) ^ k) ^ e) + 1 : ℕ) : ℝ)
      ≤ ((a + 1 + e * k * (m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ) + ((e * k : ℕ) : ℝ) * j := by
    have hI := classes_le a e k m b j
    have hr : e * k * (m * (Nat.log 2 b + 1) + j + 1)
        = e * k * (m * (Nat.log 2 b + 1) + 1) + e * k * j := by ring
    have : Nat.log 2 (2 ^ a * ((b ^ m * 2 ^ (j + 1)) ^ k) ^ e) + 1
        ≤ (a + 1 + e * k * (m * (Nat.log 2 b + 1) + 1)) + e * k * j := by omega
    exact_mod_cast this
  set G := Real.log b + 4 with hGdef
  have hG0 : 0 ≤ G := by linarith [G_one_le b]
  set Gc := G ^ (2 * a' + κ₀ + 3) with hGc
  have hGc0 : 0 ≤ Gc := pow_nonneg hG0 _
  set Nj : ℝ := ((a + 1 + e * k * (m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ) + ((e * k : ℕ) : ℝ) * j
    with hNj
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have h' : massD b a e c f a' κ₀ ((b ^ m * 2 ^ (j + 1)) ^ k)
      ≤ Nj * (2 * (b : ℝ) * Gc * ((b ^ m * 2 ^ (j + 1) : ℕ) : ℝ) ^ (k - 1)) :=
    h.trans (mul_le_mul_of_nonneg_right hIR (by positivity))
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  have hk' : k' + 1 - 1 = k' := by omega
  rw [hk'] at h'
  have hTj : (lowT b (k' + 1) m j : ℝ) = ((b : ℝ) ^ m * 2 ^ j) ^ (k' + 1) := by
    unfold lowT; push_cast; ring
  have hXc : ((b ^ m * 2 ^ (j + 1) : ℕ) : ℝ) = ((b : ℝ) ^ m * 2 ^ j) * 2 := by
    push_cast; ring
  rw [hXc] at h'
  rw [hTj]
  have hY : (0 : ℝ) < (b : ℝ) ^ m * 2 ^ j := by positivity
  set Y := (b : ℝ) ^ m * 2 ^ j with hYdef
  calc massD b a e c f a' κ₀ ((b ^ m * 2 ^ (j + 1)) ^ (k' + 1)) / Y ^ (k' + 1)
      ≤ Nj * (2 * (b : ℝ) * Gc * (Y * 2) ^ k') / Y ^ (k' + 1) := by gcongr
    _ = 2 ^ (k' + 1) * (b : ℝ) * Gc / Y * Nj := by
        rw [mul_pow, pow_succ]; field_simp; ring
    _ = 2 ^ (k' + 1) * (b : ℝ) * Gc / (b : ℝ) ^ m * (Nj / 2 ^ j) := by
        rw [hYdef]; field_simp

/-! ## The low exponents (BLUEPRINT-T §1.5; facts needed in stage 3) -/

theorem lowE_step (d : ℕ) : WeylLow.lowE (d + 3) = 4 * WeylLow.lowE (d + 2) + 2 := rfl

theorem lowF_step (d : ℕ) :
    2 * WeylLow.lowF (d + 2) + 2 * WeylLow.lowE (d + 2) + 2 ≤ WeylLow.lowF (d + 3) :=
  (le_max_left _ _).trans (le_max_left _ _)

theorem one_le_lowF (d : ℕ) (hd : 2 ≤ d) : 1 ≤ WeylLow.lowF d := by
  obtain ⟨d', rfl⟩ | rfl : (∃ d', d = d' + 3) ∨ d = 2 :=
    if h : d = 2 then Or.inr h else Or.inl ⟨d - 3, by omega⟩
  · have := lowF_step d'; omega
  · decide

/-- `g″_d = e′_d + f′_d`: 6, 24, 92 for `d = 2, 3, 4` -/
def gD (d : ℕ) : ℕ := WeylLow.lowE d + WeylLow.lowF d

/-- `6 ≤ g″_d` (from the definitions alone; CHECK G2 asks for `e + f ≥ 6`) -/
theorem gD_ge (d : ℕ) (hd : 2 ≤ d) : 6 ≤ gD d := by
  obtain ⟨d', rfl⟩ | rfl : (∃ d', d = d' + 3) ∨ d = 2 :=
    if h : d = 2 then Or.inr h else Or.inl ⟨d - 3, by omega⟩
  · unfold gD
    have h1 := lowE_step d'
    have h2 := lowF_step d'
    have h3 := one_le_lowF (d' + 2) (by omega)
    omega
  · decide

theorem lowE_le_lowF' (d : ℕ) (hd : 2 ≤ d) : WeylLow.lowE d ≤ WeylLow.lowF d :=
  (WeylLow.lowExpo_props d hd).2.2.1

theorem lowA_le_lowC' (d : ℕ) (hd : 2 ≤ d) : WeylLow.lowA d ≤ WeylLow.lowC d + 1 :=
  (WeylLow.lowExpo_props d hd).2.2.2

/-! ## The instance and the error -/

/-- the `CoreHypD` instance of stage 3 (BLUEPRINT-T §2.3) -/
theorem low_coreHypD {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ e + f)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * a + c + 4) ≤ b) (hac : a ≤ c + 1) (hef : e ≤ f) (hA : 1 ≤ A)
    (hw : (lowParamsD e f k b a' κ₀ A).W ≤ w) :
    CoreHypD b w (lowParamsD e f k b a' κ₀ A).D a e c f a' κ₀ (lowParamsD e f k b a' κ₀ A).K₁
      (lowParamsD e f k b a' κ₀ A).K₂ ⌈lam b * (lowParamsD e f k b a' κ₀ A).K₁⌉₊
      (b ^ (k * (lowParamsD e f k b a' κ₀ A).m)) (lowT b k (lowParamsD e f k b a' κ₀ A).m)
      (2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        * ((a + 1 + e * k * ((lowParamsD e f k b a' κ₀ A).m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ)
        / (b : ℝ) ^ (lowParamsD e f k b a' κ₀ A).m) := by
  set P := lowParamsD e f k b a' κ₀ A with hP
  have hK1 : P.K₁ = e * k * P.m + a' + 1 := rfl
  have hK2 : P.K₂ = f * k * P.m + κ₀ + 1 := rfl
  have hD : P.D = ⌈lam b * P.K₁⌉₊ + 2 * P.K₁ + P.K₂ + A + P.Y + 2 := rfl
  have hW : P.W = 2 * P.D + 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := rfl
  have hb1024 := b_ge hk hg hK
  have hb2' : 2 ≤ b := by omega
  have hb2 : 2 ^ (2 * a + c + 4) ≤ b := (Nat.le_mul_of_pos_left _ (by norm_num)).trans hb3
  have hb5 : 5 * 2 ^ (a + c + 4) ≤ b :=
    (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_right (by norm_num) (by omega))).trans hb3
  have ha : 2 ^ a ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have ha1 : 2 ^ (2 * a + 1) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hc3 : 2 ^ (c + 3) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hp := low_hp (e := e) (a' := a') (k := k) (m := P.m) hb2' ha1
  have hs := low_hs (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hb2' hc3
  have hV4 := low_hV4 (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hc3
  rw [← hK1] at hp
  rw [← hK2] at hs hV4
  refine ⟨by omega, by omega, Nat.one_le_pow _ _ (by omega), ?_, by omega, by omega,
    stabIndex_lam hb2' _, by omega, by omega, by omega, lowT_mono b k P.m (by omega) (by omega),
    lowT_zero b k P.m, ?_⟩
  · rw [hK1]; exact low_hQ ha
  · intro J
    set Ec := 2 ^ k * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) / (b : ℝ) ^ P.m with hEc
    have hEc0 : 0 ≤ Ec := by
      rw [hEc]; have := G_one_le b; positivity
    calc _ ≤ ∑ j ∈ range J, Ec * ((((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ)
              + ((e * k : ℕ) : ℝ) * j) / 2 ^ j) :=
          Finset.sum_le_sum fun j _ => low_termD hb2' hk hK hac hef hb5 j
      _ = Ec * ∑ j ∈ range J, (((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ)
              + ((e * k : ℕ) : ℝ) * j) / 2 ^ j := by rw [Finset.mul_sum]
      _ ≤ Ec * (2 * ((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 1) : ℕ) : ℝ)
              + 2 * ((e * k : ℕ) : ℝ)) := by
          gcongr; exact sum_lin_geom _ _ (Nat.cast_nonneg _) (Nat.cast_nonneg _) J
      _ = _ := by rw [hEc]; push_cast; ring

/-- `N ≤ b^(k₂ + h + 4)` where `m = 2h` (§2.3 (1)) -/
theorem low_N_le {a e k b m h k₂ : ℕ} (hb : 4 ≤ b) (ha : 2 ^ a ≤ b) (he : 2 ^ e ≤ b)
    (hk : k ≤ b ^ k₂) (hm : m = 2 * h) :
    a + 1 + e * k * (m * (Nat.log 2 b + 1) + 2) ≤ b ^ (k₂ + h + 4) := by
  have ha1 : a + 1 ≤ b := Nat.lt_two_pow_self.trans_le ha
  have he1 : e ≤ b := Nat.lt_two_pow_self.le.trans he
  have hL : Nat.log 2 b + 1 ≤ b :=
    Nat.lt_two_pow_self.trans_le (Nat.pow_log_le_self 2 (by omega))
  have hh : 2 * h + 2 ≤ b ^ (h + 1) := by
    have h1 : h + 1 < 2 ^ (h + 1) := Nat.lt_two_pow_self
    have h2 : 2 ^ (h + 2) ≤ b ^ (h + 1) := by
      calc 2 ^ (h + 2) = 4 * 2 ^ h := by ring
        _ ≤ b * b ^ h := Nat.mul_le_mul hb (Nat.pow_le_pow_left (by omega) h)
        _ = b ^ (h + 1) := by ring
    have h3 : 2 ^ (h + 2) = 2 * 2 ^ (h + 1) := by ring
    omega
  have hX : m * (Nat.log 2 b + 1) + 2 ≤ b ^ (h + 2) := by
    have h1 : m * (Nat.log 2 b + 1) + 2 ≤ (2 * h + 2) * (Nat.log 2 b + 1) := by
      rw [hm]; ring_nf; omega
    calc _ ≤ (2 * h + 2) * (Nat.log 2 b + 1) := h1
      _ ≤ b ^ (h + 1) * b := Nat.mul_le_mul hh hL
      _ = b ^ (h + 2) := by ring
  have hekX : e * k * (m * (Nat.log 2 b + 1) + 2) ≤ b * b ^ k₂ * b ^ (h + 2) :=
    Nat.mul_le_mul (Nat.mul_le_mul he1 hk) hX
  have hb1 : b ≤ b ^ (k₂ + h + 3) := by
    calc b = b ^ 1 := (pow_one b).symm
      _ ≤ b ^ (k₂ + h + 3) := Nat.pow_le_pow_right (by omega) (by omega)
  have e1 : b * b ^ k₂ * b ^ (h + 2) = b ^ (k₂ + h + 3) := by ring
  have e2 : b ^ (k₂ + h + 4) = b * b ^ (k₂ + h + 3) := by ring
  have h2 : 2 * b ^ (k₂ + h + 3) ≤ b * b ^ (k₂ + h + 3) := Nat.mul_le_mul_right _ (by omega)
  omega

set_option maxHeartbeats 400000 in
/-- `E_small″ + E_big ≤ 2b^(−(2A+1))` (BLUEPRINT-T §2.3) -/
theorem low_EaddD {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ e + f)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * a + c + 4) ≤ b) (hac : a ≤ c + 1) (hef : e ≤ f) (hA : 1 ≤ A)
    (hw : (lowParamsD e f k b a' κ₀ A).W ≤ w) (hwA : w ≤ b ^ A) :
    2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        * ((a + 1 + e * k * ((lowParamsD e f k b a' κ₀ A).m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ)
        / (b : ℝ) ^ (lowParamsD e f k b a' κ₀ A).m
      + Ebig b w (lowParamsD e f k b a' κ₀ A).D a e c f a' κ₀ (lowParamsD e f k b a' κ₀ A).K₁
          (lowParamsD e f k b a' κ₀ A).K₂ (b ^ (k * (lowParamsD e f k b a' κ₀ A).m))
          (Real.log b + 4)
      ≤ 2 / (b : ℝ) ^ (2 * A + 1) := by
  set P := lowParamsD e f k b a' κ₀ A with hP
  have hk₂ : P.k₂ = (k + 1) / Nat.log 2 b + 1 := rfl
  have hm : P.m = 2 * (a' + κ₀ + 2 * A + 2 * P.k₂ + 7) := rfl
  have hK1 : P.K₁ = e * k * P.m + a' + 1 := rfl
  have hK2 : P.K₂ = f * k * P.m + κ₀ + 1 := rfl
  have hY : P.Y = 2 * (k - 1) * P.m + a' + κ₀ + 2 * A + 4 := rfl
  have hD : P.D = ⌈lam b * P.K₁⌉₊ + 2 * P.K₁ + P.K₂ + A + P.Y + 2 := rfl
  have hW : P.W = 2 * P.D + 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := rfl
  have hb1024 := b_ge hk hg hK
  have hb2' : 2 ≤ b := by omega
  have hb2 : 2 ^ (2 * a + c + 4) ≤ b := (Nat.le_mul_of_pos_left _ (by norm_num)).trans hb3
  have ha : 2 ^ a ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have ha1 : 2 ^ (2 * a + 1) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hc3 : 2 ^ (c + 3) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  set G := Real.log b + 4 with hGdef
  have hG1 : 1 ≤ G := G_one_le b
  set B : ℝ := (b : ℝ) with hB_def
  have hB0 : (0 : ℝ) < B := by rw [hB_def]; exact_mod_cast (by omega : 0 < b)
  have hB1 : (1 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast (by omega : 1 ≤ b)
  have hB8 : (8 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast (by omega : 8 ≤ b)
  have hGg : G ^ (e + f) ≤ B := G_le hk hK
  have hGc : G ^ (2 * a' + κ₀ + 3) ≤ B ^ (a' + κ₀ + 1) := G_c0_le (by omega) hGg
  -- `2^e ≤ b` (from `4^(e+f) ≤ G^(e+f) ≤ b`)
  have he : 2 ^ e ≤ b := by
    have h4 : (4 : ℝ) ^ (e + f) ≤ B := (pow_le_pow_left₀ (by norm_num) (G_four_le b) _).trans hGg
    have h4' : 4 ^ (e + f) ≤ b := by rw [hB_def] at h4; exact_mod_cast h4
    have h2 : 2 ^ e ≤ 4 ^ (e + f) :=
      (Nat.pow_le_pow_left (by norm_num) e).trans (Nat.pow_le_pow_right (by norm_num) (by omega))
    exact h2.trans h4'
  have hkk : k ≤ b ^ P.k₂ := by
    rw [hk₂]
    exact (Nat.lt_two_pow_self.trans (Nat.pow_lt_pow_right (by norm_num) (by omega))).le.trans
      (two_pow_le hb2')
  have hN := low_N_le (k₂ := P.k₂) (by omega) ha he hkk hm
  -- E_small″ ≤ b^(−(2A+1))
  have hEs : 2 ^ (k + 1) * B * G ^ (2 * a' + κ₀ + 3)
      * ((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ) / B ^ P.m
        ≤ 1 / B ^ (2 * A + 1) := by
    have h2 : (2 : ℝ) ^ (k + 1) ≤ B ^ P.k₂ := by
      rw [hk₂, hB_def]; exact_mod_cast two_pow_le hb2'
    have hNR : ((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ)
        ≤ B ^ (P.k₂ + (a' + κ₀ + 2 * A + 2 * P.k₂ + 7) + 4) := by
      rw [hB_def]; exact_mod_cast hN
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc 2 ^ (k + 1) * B * G ^ (2 * a' + κ₀ + 3)
          * ((a + 1 + e * k * (P.m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ) * B ^ (2 * A + 1)
        ≤ B ^ P.k₂ * B * B ^ (a' + κ₀ + 1)
          * B ^ (P.k₂ + (a' + κ₀ + 2 * A + 2 * P.k₂ + 7) + 4) * B ^ (2 * A + 1) := by
          gcongr
      _ = 1 * B ^ P.m := by rw [hm]; ring
  -- the weight `G^(p₀+s₀) ≤ b^(a′+κ₀+1)·b^(2(k−1)m)`
  have hp := low_hp (e := e) (a' := a') (k := k) (m := P.m) hb2' ha1
  have hs := low_hs (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hb2' hc3
  have hring : (2 * e + f) * k * P.m = 2 * (e * k * P.m) + f * k * P.m := by ring
  have hps : pT b a e a' (b ^ (k * P.m)) + sT b c f κ₀ (b ^ (k * P.m))
      ≤ 2 * a' + κ₀ + 3 + (2 * e + f) * k * P.m := by
    rw [hring]; omega
  have hG2 : G ^ (k * (2 * e + f)) ≤ (B ^ (k - 1)) ^ 2 := by
    calc G ^ (k * (2 * e + f)) ≤ G ^ (k * (e + f) * 2) :=
          pow_le_pow_right₀ hG1 (by nlinarith)
      _ = (G ^ (k * (e + f))) ^ 2 := pow_mul _ _ _
      _ ≤ (B ^ (k - 1)) ^ 2 := pow_le_pow_left₀ (pow_nonneg (by linarith) _) hK 2
  have hGps : G ^ (pT b a e a' (b ^ (k * P.m)) + sT b c f κ₀ (b ^ (k * P.m)))
      ≤ B ^ (a' + κ₀ + 1) * ((B ^ (k - 1)) ^ 2) ^ P.m := by
    calc _ ≤ G ^ (2 * a' + κ₀ + 3 + (2 * e + f) * k * P.m) := pow_le_pow_right₀ hG1 hps
      _ = G ^ (2 * a' + κ₀ + 3) * (G ^ (k * (2 * e + f))) ^ P.m := by
          rw [pow_add, ← pow_mul]; ring_nf
      _ ≤ B ^ (a' + κ₀ + 1) * ((B ^ (k - 1)) ^ 2) ^ P.m := by
          gcongr
  -- facts on `N′ = w − 2D`
  set N := w - 2 * P.D with hN_def
  have hNW : 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) ≤ N := by omega
  have hY1 : 1 ≤ P.Y := by omega
  have hq : 17 * (P.Y * (Nat.log 2 b + 1)) ≤ N / (P.K₁ + 2) := by
    rw [Nat.le_div_iff_mul_le (by omega)]
    calc 17 * (P.Y * (Nat.log 2 b + 1)) * (P.K₁ + 2)
        = 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := by ring
      _ ≤ N := hNW
  have hN2 : P.K₁ + 2 + P.Y ≤ N := by
    have h1 : P.K₁ + 2 + P.Y ≤ 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := by
      have key : ∀ x y z : ℕ, 1 ≤ x → 1 ≤ y → 1 ≤ z → x + y ≤ 17 * x * y * z := by
        intro x y z hx hy hz
        have h1 : x ≤ x * y := Nat.le_mul_of_pos_right x hy
        have h2 : y ≤ x * y := Nat.le_mul_of_pos_left y hx
        have h3 : x * y ≤ x * y * z := Nat.le_mul_of_pos_right _ hz
        have h4 : 17 * x * y * z = 17 * (x * y * z) := by ring
        omega
      exact key _ _ _ (by omega) hY1 (by omega)
    exact h1.trans hNW
  have hNA : (N : ℝ) ≤ B ^ A := by
    rw [hB_def]; exact_mod_cast (Nat.sub_le _ _).trans hwA
  -- term (i)
  have t1 : 2 * Real.pi * (N : ℝ) * B ^ P.K₂ / B ^ P.D ≤ 1 / B ^ P.Y := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h8 : 2 * Real.pi * (N : ℝ) ≤ B * B ^ A := by
      have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg _
      nlinarith [Real.pi_le_four, Real.pi_pos, pow_pos hB0 A]
    calc 2 * Real.pi * (N : ℝ) * B ^ P.K₂ * B ^ P.Y ≤ B * B ^ A * B ^ P.K₂ * B ^ P.Y := by
          gcongr
      _ = B ^ (A + 1 + P.K₂ + P.Y) := by ring
      _ ≤ B ^ P.D := pow_le_pow_right₀ hB1 (by omega)
      _ = 1 * B ^ P.D := (one_mul _).symm
  -- term (ii)
  have t2 : (24 / 25 : ℝ) ^ (N / (P.K₁ + 2)) ≤ 1 / B ^ P.Y := by
    have hL : B ≤ (2 : ℝ) ^ (Nat.log 2 b + 1) := by
      rw [hB_def]; exact_mod_cast (Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b).le
    calc (24 / 25 : ℝ) ^ (N / (P.K₁ + 2)) ≤ (24 / 25 : ℝ) ^ (17 * (P.Y * (Nat.log 2 b + 1))) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hq
      _ = ((24 / 25 : ℝ) ^ 17) ^ (P.Y * (Nat.log 2 b + 1)) := pow_mul _ _ _
      _ ≤ (1 / 2 : ℝ) ^ (P.Y * (Nat.log 2 b + 1)) :=
          pow_le_pow_left₀ (by norm_num) rho_pow _
      _ = 1 / ((2 : ℝ) ^ (Nat.log 2 b + 1)) ^ P.Y := by
          rw [one_div_pow, ← pow_mul, mul_comm (Nat.log 2 b + 1)]
      _ ≤ 1 / B ^ P.Y := by
          gcongr
  -- term (iii)
  have t3 : B ^ (P.K₁ + 2) / B ^ N ≤ 1 / B ^ P.Y := by
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← pow_add]
    exact pow_le_pow_right₀ hB1 hN2
  have hE : Ebig b w P.D a e c f a' κ₀ P.K₁ P.K₂ (b ^ (k * P.m)) G
      ≤ 2 * (B ^ (a' + κ₀ + 1) * ((B ^ (k - 1)) ^ 2) ^ P.m)
          * (1 / B ^ P.Y + 1 / B ^ P.Y + 1 / B ^ P.Y) := by
    unfold Ebig
    gcongr
  have hsplit : B ^ P.Y = B ^ (a' + κ₀ + 1) * ((B ^ (k - 1)) ^ 2) ^ P.m * B ^ (2 * A + 3) := by
    rw [hY, ← pow_mul, ← pow_mul]; ring
  have h6 : 2 * (B ^ (a' + κ₀ + 1) * ((B ^ (k - 1)) ^ 2) ^ P.m)
      * (1 / B ^ P.Y + 1 / B ^ P.Y + 1 / B ^ P.Y) = 6 / B ^ (2 * A + 3) := by
    rw [hsplit]; field_simp; ring
  rw [h6] at hE
  have hfin : 6 / B ^ (2 * A + 3) ≤ 1 / B ^ (2 * A + 1) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e3 : B ^ (2 * A + 3) = B ^ (2 * A + 1) * (B * B) := by ring
    rw [e3]
    have hX : 0 < B ^ (2 * A + 1) := by positivity
    have h66 : (6 : ℝ) ≤ B * B := by nlinarith
    rw [one_mul, mul_comm (6 : ℝ)]
    exact mul_le_mul_of_nonneg_left h66 hX.le
  have h2 : 2 / B ^ (2 * A + 1) = 1 / B ^ (2 * A + 1) + 1 / B ^ (2 * A + 1) := by ring
  rw [h2]
  linarith

/-- **Theorem T (stage 3)**: thresholds `(ln b + 4)^(k·g″_d) ≤ b^(k−1)`. -/
theorem low_C_dy (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (hW : (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  have hg6 := gD_ge d hd
  have hg : 5 ≤ WeylLow.lowE d + WeylLow.lowF d := by unfold gD at hg6; omega
  have hac := lowA_le_lowC' d hd
  have hef := lowE_le_lowF' d hd
  have hfd : d ≤ WeylLow.lowF d := (WeylLow.lowExpo_props d hd).2.1
  have hK' : (Real.log b + 4) ^ (k * (WeylLow.lowE d + WeylLow.lowF d)) ≤ (b : ℝ) ^ (k - 1) := hK
  have hb1024 := b_ge hk hg hK'
  have hA1 : 1 ≤ A := by rw [hAdef]; exact le_max_left _ _
  have hwA : w ≤ b ^ A := by
    rw [hAdef]
    exact (Nat.le_pow_clog (by omega) w).trans (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
  set p := lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A with hp
  have hDdef : p.D = ⌈lam b * p.K₁⌉₊ + 2 * p.K₁ + p.K₂ + A + p.Y + 2 := rfl
  have hWdef : p.W = 2 * p.D + 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) := rfl
  have hYdef : p.Y = 2 * (k - 1) * p.m + a' + 1 + 2 * A + 4 := rfl
  have hK1def : p.K₁ = WeylLow.lowE d * k * p.m + a' + 1 := rfl
  have hK2def : p.K₂ = WeylLow.lowF d * k * p.m + 1 + 1 := rfl
  have hmdef : p.m = 2 * (a' + 1 + 2 * A + 2 * p.k₂ + 7) := rfl
  have hbig : 17 * 2 * 4 * 1 ≤ 17 * (p.K₁ + 2) * p.Y * (Nat.log 2 b + 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (le_refl 17) (by omega)) (by omega)) (by omega)
  have hfkm : d * 2 * 1 ≤ WeylLow.lowF d * k * p.m :=
    Nat.mul_le_mul (Nat.mul_le_mul hfd hk) (by omega)
  subst hD
  have hD4 : 4 ≤ p.D := by omega
  have hN64 : 64 ≤ w - 2 * p.D := by omega
  have hwd : a' + 2 * d + 3 ≤ w := by omega
  exact low_C_gen_dy d _ _ _ _ (WeylLow.invTopLow d (by omega)) hd b (by omega) P hdeg hlead hpos
    a' ha' m hm m₁ hm₁ w hw A hAdef p.D p.K₁ p.K₂ _ _ _ _ hD4 hN64 hwd
    (low_coreHypD hk hg hK' hb3 hac hef hA1 hW) (low_EaddD hk hg hK' hb3 hac hef hA1 hW hwA)
    C hC0 hC s hs hlam

end DigitSum
