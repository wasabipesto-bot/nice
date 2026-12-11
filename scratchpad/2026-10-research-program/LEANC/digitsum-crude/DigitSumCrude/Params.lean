import DigitSumCore.Generic
import DigitSumCore.Exponents

/-!
# The crude parameters and the generic hypotheses for them (BLUEPRINT §3.15, §5.2, §5.3)

The names `crL2 … crG` are this skeleton's: BLUEPRINT §5.2 gives the values in a table only.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the crude edge size `D_cr = 2g(L₂ + 1)(a' + A + 5)`, `L₂ = ⌊log₂ b⌋ + 1` -/
def Dcr (d b a' A : ℕ) : ℕ := 2 * gE d * (Nat.log 2 b + 2) * (a' + A + 5)

/-- `L₂ = ⌊log₂ b⌋ + 1` -/
def crL2 (b : ℕ) : ℕ := Nat.log 2 b + 1
/-- `m₁ = a' + A + 5` (the crude `m₁`, not the left end of the interval) -/
def crM (a' A : ℕ) : ℕ := a' + A + 5
/-- `K₁ = 2e·m₁ + a' + 1` -/
def crK1 (d a' A : ℕ) : ℕ := 2 * expE d * crM a' A + a' + 1
/-- `K₂ = 2f·m₁ + 2` -/
def crK2 (d a' A : ℕ) : ℕ := 2 * expF d * crM a' A + 2
/-- `Λ = K₁·L₂` (D5) -/
def crLam (d b a' A : ℕ) : ℕ := crK1 d a' A * crL2 b
/-- the levels `T(j) = b^(2m₁)·4^j`; `T₀ = T 0` -/
def crT (b a' A j : ℕ) : ℕ := b ^ (2 * crM a' A) * 4 ^ j
/-- `W = 2D + 34·g·L₂·m₁²`, the lower end of `w` -/
def crW (d b a' A : ℕ) : ℕ := 2 * Dcr d b a' A + 34 * gE d * crL2 b * crM a' A ^ 2
/-- `G = ⌊log₂ b⌋ + 5` -/
noncomputable def crG (b : ℕ) : ℝ := (Nat.log 2 b : ℝ) + 5

/-- `4k ≤ 2^k` for `k ≥ 4` -/
theorem four_mul_le_two_pow {k : ℕ} (hk : 4 ≤ k) : 4 * k ≤ 2 ^ k := by
  induction k, hk using Nat.le_induction with
  | base => norm_num
  | succ k hk ih => rw [pow_succ]; omega

/-- `(μ+1)^K·(μ−K) ≤ μ^(K+1)` for `K ≤ μ` (§5.3 (K′), the step) -/
theorem succ_pow_mul_le (μ : ℕ) : ∀ K, K ≤ μ → (μ + 1) ^ K * (μ - K) ≤ μ ^ (K + 1) := by
  intro K
  induction K with
  | zero => intro _; simp
  | succ K ih =>
    intro hK
    have h := ih (by omega)
    obtain ⟨j, rfl⟩ : ∃ j, μ = K + 1 + j := ⟨μ - (K + 1), by omega⟩
    have e1 : K + 1 + j - (K + 1) = j := by omega
    have e2 : K + 1 + j - K = j + 1 := by omega
    rw [e1]; rw [e2] at h
    calc (K + 1 + j + 1) ^ (K + 1) * j = (K + 1 + j + 1) ^ K * ((K + 1 + j + 1) * j) := by ring
      _ ≤ (K + 1 + j + 1) ^ K * ((K + 1 + j) * (j + 1)) := by
          apply Nat.mul_le_mul_left; nlinarith
      _ = (K + 1 + j) * ((K + 1 + j + 1) ^ K * (j + 1)) := by ring
      _ ≤ (K + 1 + j) * (K + 1 + j) ^ (K + 1) := Nat.mul_le_mul_left _ h
      _ = (K + 1 + j) ^ (K + 1 + 1) := by ring

/-- `(μ+1)^K ≤ 2μ^K` for `μ ≥ 2K` -/
theorem succ_pow_le_two_mul {μ K : ℕ} (hμ : 2 * K ≤ μ) (hμ0 : 0 < μ) :
    (μ + 1) ^ K ≤ 2 * μ ^ K := by
  have h := succ_pow_mul_le μ K (by omega)
  have h2 : μ ≤ 2 * (μ - K) := by omega
  have : (μ + 1) ^ K * μ ≤ 2 * μ ^ K * μ := by
    calc (μ + 1) ^ K * μ ≤ (μ + 1) ^ K * (2 * (μ - K)) := Nat.mul_le_mul_left _ h2
      _ = 2 * ((μ + 1) ^ K * (μ - K)) := by ring
      _ ≤ 2 * μ ^ (K + 1) := Nat.mul_le_mul_left _ h
      _ = 2 * μ ^ K * μ := by ring
  exact Nat.le_of_mul_le_mul_right this hμ0

/-- (K′) in natural numbers: `(n + 5)^(2g) ≤ 2^n` for `n ≥ 2g(2⌈log₂ g⌉ + 3)` -/
theorem threshold_nat {g : ℕ} (hg : 10 ≤ g) (n : ℕ) (hn : 2 * g * (2 * Nat.clog 2 g + 3) ≤ n) :
    (n + 5) ^ (2 * g) ≤ 2 ^ n := by
  set k := Nat.clog 2 g with hk
  have hgk : g ≤ 2 ^ k := Nat.le_pow_clog (by norm_num) g
  have hk4 : 4 ≤ k := by
    by_contra h
    have : 2 ^ k ≤ 2 ^ 3 := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have h4k := four_mul_le_two_pow hk4
  have h16 : 16 ≤ 2 ^ k := by
    calc 16 = 2 ^ 4 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk4
  have hE5 : 2 * g * (2 * k + 3) + 5 ≤ 2 ^ (2 * k + 3) := by
    have hp : 2 ^ (2 * k + 3) = 8 * (2 ^ k * 2 ^ k) := by ring
    have hgk4 := Nat.mul_le_mul hgk h4k
    rw [hp]
    generalize 2 ^ k = X at *
    nlinarith
  induction n, hn using Nat.le_induction with
  | base =>
    calc (2 * g * (2 * k + 3) + 5) ^ (2 * g) ≤ (2 ^ (2 * k + 3)) ^ (2 * g) :=
          Nat.pow_le_pow_left hE5 _
      _ = 2 ^ (2 * g * (2 * k + 3)) := by rw [← pow_mul, mul_comm]
  | succ n hn ih =>
    have h3 : 2 * g * 3 ≤ 2 * g * (2 * k + 3) := Nat.mul_le_mul_left _ (by omega)
    have hμ : 2 * (2 * g) ≤ n + 5 := by omega
    calc (n + 1 + 5) ^ (2 * g) = (n + 5 + 1) ^ (2 * g) := by ring_nf
      _ ≤ 2 * (n + 5) ^ (2 * g) := succ_pow_le_two_mul hμ (by omega)
      _ ≤ 2 * 2 ^ n := Nat.mul_le_mul_left _ ih
      _ = 2 ^ (n + 1) := by ring

/-- (K′) `G^(2g) ≤ b` -/
theorem crude_threshold {g b : ℕ} (hg : 10 ≤ g) (hb : 2 ^ (2 * g * (2 * Nat.clog 2 g + 3)) ≤ b) :
    ((Nat.log 2 b : ℝ) + 5) ^ (2 * g) ≤ b := by
  have hb0 : b ≠ 0 := by
    intro h; rw [h] at hb; exact absurd hb (Nat.not_le.mpr (pow_pos (by norm_num) _))
  have hn := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := threshold_nat hg _ hn
  have h2 := Nat.pow_log_le_self 2 hb0
  exact_mod_cast h1.trans h2

theorem log_le_G {b : ℕ} (hb : 2 ≤ b) : Real.log b + 4 ≤ (Nat.log 2 b : ℝ) + 5 := by
  have hlt := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
  have hltR : (b : ℝ) < (2 : ℝ) ^ (Nat.log 2 b + 1) := by exact_mod_cast hlt
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hlog := Real.log_lt_log hbpos hltR
  rw [Real.log_pow] at hlog
  have h2 : Real.log 2 ≤ 1 := by
    have := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2); linarith
  have hn : (0 : ℝ) ≤ ((Nat.log 2 b + 1 : ℕ) : ℝ) := by positivity
  push_cast at hlog hn
  nlinarith


/-- §5.3 in natural numbers: every linear inequality between the crude parameters -/
theorem crude_arith {e f a' A L m : ℕ} (he : 2 ≤ e) (hef : e ≤ f) (hA : 1 ≤ A)
    (hm : m = a' + A + 5) :
    2 * e * m + a' + 1 + 2 ≤ (2 * e + f) * m ∧
    2 * (2 * e * m + a' + 1) + 1 ≤ 2 * (2 * e + f) * (L + 2) * m ∧
    2 * f * m + 2 + 1 ≤ 2 * (2 * e + f) * (L + 2) * m ∧
    (2 * e * m + a' + 1) + (2 * f * m + 2) + 2 ≤ 2 * (2 * e + f) * (L + 2) * m ∧
    (2 * e * m + a' + 1) * (L + 1) ≤ 2 * (2 * e + f) * (L + 2) * m ∧
    2 * (2 * e * m + a' + 1) + 1 + (2 * f * m + 2 + 1) ≤ 2 * (2 * e + f) * (m + a' + 1) ∧
    A + 1 + (2 * f * m + 2) + 2 * m ≤ 2 * (2 * e + f) * (L + 2) * m ∧
    34 * (L + 1) * m * (2 * e * m + a' + 1 + 2) ≤ 34 * (2 * e + f) * (L + 1) * m ^ 2 ∧
    2 * e * m + a' + 1 + 2 + 2 * m ≤ 34 * (2 * e + f) * (L + 1) * m ^ 2 ∧
    2 * a' + 4 ≤ 2 * (2 * e + f) * (a' + 1) := by
  subst hm
  have hem : 2 * (a' + A + 5) ≤ e * (a' + A + 5) := Nat.mul_le_mul_right _ he
  have hfm : e * (a' + A + 5) ≤ f * (a' + A + 5) := Nat.mul_le_mul_right _ hef
  have hL : 0 ≤ L * ((2 * e + f) * (a' + A + 5)) := Nat.zero_le _
  have h1 : 2 * e * (a' + A + 5) + a' + 1 + 2 ≤ (2 * e + f) * (a' + A + 5) := by nlinarith
  refine ⟨h1, by nlinarith, by nlinarith, by nlinarith, ?_, by nlinarith, by nlinarith, ?_, ?_, by nlinarith⟩
  · have := Nat.mul_le_mul_right (L + 1) (le_trans (Nat.le_add_right _ 2) h1)
    nlinarith
  · have := Nat.mul_le_mul_left (34 * (L + 1) * (a' + A + 5)) h1
    nlinarith
  · have hm1 : 1 ≤ a' + A + 5 := by omega
    have : (2 * e + f) * (a' + A + 5) ≤ (2 * e + f) * (a' + A + 5) * ((L + 1) * (a' + A + 5)) :=
      Nat.le_mul_of_pos_right _ (by positivity)
    nlinarith

/-- the exponent facts used (`expo_props`, `expE_ge_two`) -/
theorem expo_facts {d : ℕ} (hd : 2 ≤ d) : 10 ≤ gE d ∧ expE d ≤ expF d ∧ 2 ≤ expE d := by
  obtain ⟨h1, h2, -, -⟩ := expo_props d hd
  obtain ⟨n, rfl⟩ : ∃ n, d = n + 2 := ⟨d - 2, by omega⟩
  exact ⟨h1, h2, expE_ge_two n⟩

/-- the base is large: `b ≥ 2^60` from (K′)'s threshold -/
theorem crude_b_ge {d b : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b) : 2 ^ 60 ≤ b := by
  have hg := (expo_facts hd).1
  have : 60 ≤ 2 * gE d * (2 * Nat.clog 2 (gE d) + 3) := by nlinarith
  exact (Nat.pow_le_pow_right (by norm_num) this).trans hb1

theorem crG_ge_one (b : ℕ) : (1 : ℝ) ≤ crG b := by
  unfold crG; have : (0 : ℝ) ≤ Nat.log 2 b := Nat.cast_nonneg _; linarith

/-- `G^(2g) ≤ b` for the crude `G` -/
theorem crG_pow_le {d b : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b) :
    crG b ^ (2 * gE d) ≤ (b : ℝ) :=
  crude_threshold (expo_facts hd).1 hb1

/-- `Q_{T₀} ≤ b^(K₁)` -/
theorem crude_hQ {d b a' A : ℕ} (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) :
    QT b (expA d) (expE d) a' (crT b a' A 0) ≤ b ^ crK1 d a' A := by
  have ha : 2 ^ expA d ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  unfold QT crT crK1
  rw [pow_zero, mul_one, ← pow_mul]
  calc 2 ^ expA d * b ^ a' * b ^ (2 * crM a' A * expE d)
      ≤ b * b ^ a' * b ^ (2 * crM a' A * expE d) := by gcongr
    _ = b ^ (2 * expE d * crM a' A + a' + 1) := by ring

/-- `4·V_{T₀} ≤ b^(K₂)` -/
theorem crude_hV4 {d b a' A : ℕ} (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) :
    4 * VT b (expC d) (expF d) 1 (crT b a' A 0) ≤ b ^ crK2 d a' A := by
  have hc : 2 ^ (expC d + 1) * 4 ≤ b := by
    calc 2 ^ (expC d + 1) * 4 = 2 ^ (expC d + 3) := by ring
      _ ≤ 2 ^ (2 * expA d + expC d + 4) := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ ≤ b := hb2
  have hb : 2 ≤ b := le_trans (by have := Nat.one_le_two_pow (n := expC d + 1); omega) hc
  unfold VT crT crK2
  rw [pow_zero, mul_one, ← pow_mul, pow_one]
  calc 4 * (2 ^ (expC d + 1) * b * b ^ (2 * crM a' A * expF d))
      = (2 ^ (expC d + 1) * 4) * b * b ^ (2 * crM a' A * expF d) := by ring
    _ ≤ b * b * b ^ (2 * crM a' A * expF d) := by gcongr
    _ = b ^ (2 * expF d * crM a' A + 2) := by ring

/-- `p_{T₀} ≤ 2K₁ + 1` -/
theorem crude_hp {d b a' A : ℕ} (hb : 2 ≤ b) (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) :
    pT b (expA d) (expE d) a' (crT b a' A 0) ≤ 2 * crK1 d a' A + 1 := by
  unfold pT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  have h := crude_hQ (A := A) (a' := a') hb2
  calc 2 * QT b (expA d) (expE d) a' (crT b a' A 0) ^ 2 ≤ b * (b ^ crK1 d a' A) ^ 2 := by gcongr
    _ = b ^ (2 * crK1 d a' A + 1) := by ring

/-- `s_{T₀} ≤ K₂ + 1` -/
theorem crude_hs {d b a' A : ℕ} (hb : 2 ≤ b) (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) :
    sT b (expC d) (expF d) 1 (crT b a' A 0) ≤ crK2 d a' A + 1 := by
  unfold sT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  have h := crude_hV4 (A := A) (a' := a') hb2
  calc 2 * VT b (expC d) (expF d) 1 (crT b a' A 0) + 1 ≤ 4 * VT b (expC d) (expF d) 1 (crT b a' A 0) := by
        have : 0 < VT b (expC d) (expF d) 1 (crT b a' A 0) := by
          unfold VT crT
          exact Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos (by omega) _))
            (pow_pos (Nat.mul_pos (pow_pos (by omega) _) (by positivity)) _)
        omega
    _ ≤ b ^ crK2 d a' A := h
    _ ≤ b ^ (crK2 d a' A + 1) := Nat.pow_le_pow_right (by omega) (by omega)

/-- one term of `hsmall` (D4, crude summation): `≤ 4·2^(−j)/b^(A+3)` -/
theorem crude_term {d b a' A : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) (j : ℕ) :
    2 * (b : ℝ) * crG b ^ (pT b (expA d) (expE d) a' (crT b a' A (j + 1))
        + sT b (expC d) (expF d) 1 (crT b a' A (j + 1))) / (crT b a' A j : ℝ)
      ≤ 4 * (1 / 2 : ℝ) ^ j / (b : ℝ) ^ (A + 3) := by
  obtain ⟨hg, hef, he2⟩ := expo_facts hd
  have hb10 : 10 ≤ b := le_trans (by norm_num) (crude_b_ge hd hb1)
  have hbR : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hG1 := crG_ge_one b
  have hk : crG b ^ (2 * (2 * expE d + expF d)) ≤ (b : ℝ) := crG_pow_le hd hb1
  have hT1 : 1 ≤ crT b a' A (j + 1) := by
    unfold crT; exact Nat.mul_pos (pow_pos (by omega) _) (by positivity)
  have hGn := G_pow_le (κ₀ := 1) (a' := a') (by omega) hG1 hb2 hk hT1
  set p := pT b (expA d) (expE d) a' (crT b a' A (j + 1)) with hp
  set s := sT b (expC d) (expF d) 1 (crT b a' A (j + 1)) with hs
  set n := p + s - (2 * a' + 1 + 3) with hn
  have hTsq : (crT b a' A (j + 1) : ℝ) = ((b : ℝ) ^ crM a' A * 2 ^ (j + 1)) ^ 2 := by
    unfold crT; push_cast
    rw [mul_pow, ← pow_mul, ← pow_mul, show (4 : ℝ) = 2 ^ 2 by norm_num, ← pow_mul]; ring
  have hGn' : crG b ^ n ≤ (b : ℝ) ^ crM a' A * 2 ^ (j + 1) := by
    rw [hTsq] at hGn
    exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).mp hGn
  have hps : crG b ^ (p + s) ≤ crG b ^ (2 * a' + 4) * crG b ^ n := by
    rw [← pow_add]; exact pow_le_pow_right₀ hG1 (by omega)
  have hc0 : crG b ^ (2 * a' + 4) ≤ (b : ℝ) ^ (a' + 1) := by
    calc crG b ^ (2 * a' + 4) ≤ crG b ^ (2 * (2 * expE d + expF d) * (a' + 1)) :=
          pow_le_pow_right₀ hG1 (by nlinarith)
      _ = (crG b ^ (2 * (2 * expE d + expF d))) ^ (a' + 1) := pow_mul _ _ _
      _ ≤ (b : ℝ) ^ (a' + 1) := pow_le_pow_left₀ (by positivity) hk _
  have hGps : crG b ^ (p + s) ≤ (b : ℝ) ^ (a' + 1) * ((b : ℝ) ^ crM a' A * 2 ^ (j + 1)) :=
    hps.trans (mul_le_mul hc0 hGn' (by positivity) (by positivity))
  have hTj : (crT b a' A j : ℝ) = (b : ℝ) ^ (2 * crM a' A) * 4 ^ j := by
    unfold crT; push_cast; ring
  rw [hTj, div_le_div_iff₀ (by positivity) (by positivity)]
  have hm : crM a' A = a' + A + 5 := rfl
  have h24 : (1 / 2 : ℝ) ^ j * 4 ^ j = 2 ^ j := by rw [← mul_pow]; norm_num
  calc 2 * (b : ℝ) * crG b ^ (p + s) * (b : ℝ) ^ (A + 3)
      ≤ 2 * (b : ℝ) * ((b : ℝ) ^ (a' + 1) * ((b : ℝ) ^ crM a' A * 2 ^ (j + 1))) * (b : ℝ) ^ (A + 3) := by
        gcongr
    _ = 4 * ((1 / 2 : ℝ) ^ j * 4 ^ j) * (b : ℝ) ^ (2 * crM a' A) := by
        rw [h24, hm]; ring
    _ = 4 * (1 / 2 : ℝ) ^ j * ((b : ℝ) ^ (2 * crM a' A) * 4 ^ j) := by ring

/-- §5.3: the crude instance of `CoreHyp` with `E_small = 8/b^(A+3)` -/
theorem crude_coreHyp {d b a' A w : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) (hA : 1 ≤ A) (hw : crW d b a' A ≤ w) :
    CoreHyp b w (Dcr d b a' A) (expA d) (expE d) (expC d) (expF d) a' 1 (crK1 d a' A)
      (crK2 d a' A) (crLam d b a' A) (crT b a' A 0) (crG b) (crT b a' A)
      (8 / (b : ℝ) ^ (A + 3)) := by
  obtain ⟨hg, hef, he2⟩ := expo_facts hd
  have hb10 : 10 ≤ b := le_trans (by norm_num) (crude_b_ge hd hb1)
  have hb2' : 2 ≤ b := by omega
  obtain ⟨F1, F2, F3, F4, F5, -, -, -, -, -⟩ :=
    crude_arith (L := Nat.log 2 b) he2 hef hA (rfl : crM a' A = a' + A + 5)
  have hK1 : crK1 d a' A = 2 * expE d * crM a' A + a' + 1 := rfl
  have hK2 : crK2 d a' A = 2 * expF d * crM a' A + 2 := rfl
  have hDd : Dcr d b a' A = 2 * (2 * expE d + expF d) * (Nat.log 2 b + 2) * crM a' A := rfl
  have hW : crW d b a' A = 2 * Dcr d b a' A + 34 * gE d * crL2 b * crM a' A ^ 2 := rfl
  refine ⟨hb10, by omega, log_le_G hb2', ?_, crude_hQ hb2, ?_, by omega, ?_, ?_,
    (crude_hp hb2' hb2).trans (by omega), (crude_hs hb2' hb2).trans (by omega), ?_, rfl, ?_⟩
  · unfold crT; simp only [pow_zero, mul_one]; exact Nat.one_le_pow _ _ (by omega)
  · have := crude_hV4 (A := A) (a' := a') hb2; omega
  · unfold crLam crL2; exact stabIndex_log hb2' _
  · unfold crLam crL2; rw [hDd]; exact F5
  · refine strictMono_nat_of_lt_succ fun j => ?_
    unfold crT
    have : 0 < b ^ (2 * crM a' A) * 4 ^ j := Nat.mul_pos (pow_pos (by omega) _) (by positivity)
    rw [pow_succ, ← mul_assoc]; omega
  · intro J
    calc _ ≤ ∑ j ∈ range J, 4 * (1 / 2 : ℝ) ^ j / (b : ℝ) ^ (A + 3) :=
          Finset.sum_le_sum fun j _ => crude_term hd hb1 hb2 j
      _ = 4 / (b : ℝ) ^ (A + 3) * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
      _ ≤ 4 / (b : ℝ) ^ (A + 3) * 2 := by gcongr; exact sum_geometric_two_le J
      _ = 8 / (b : ℝ) ^ (A + 3) := by ring

/-- `8/b^(A+3) + 6/b^(A+4) ≤ 1/b^(A+2)` (`8b + 6 ≤ b²`) -/
theorem eadd_final {B : ℝ} (hB : 10 ≤ B) (A : ℕ) :
    8 / B ^ (A + 3) + 6 / B ^ (A + 4) ≤ 1 / B ^ (A + 2) := by
  have hB0 : 0 < B := by linarith
  have e3 : B ^ (A + 3) = B ^ (A + 2) * B := by ring
  have e4 : B ^ (A + 4) = B ^ (A + 2) * (B * B) := by ring
  have hX : 0 < B ^ (A + 2) := by positivity
  calc 8 / B ^ (A + 3) + 6 / B ^ (A + 4) = ((8 * B + 6) / (B * B)) * (1 / B ^ (A + 2)) := by
        rw [e3, e4]; field_simp
    _ ≤ 1 * (1 / B ^ (A + 2)) := by
        gcongr
        rw [div_le_one (by positivity)]; nlinarith
    _ = 1 / B ^ (A + 2) := one_mul _

/-- §5.3: `E_small + E_big ≤ b^(−(A+2))` when `W ≤ w ≤ b^A` -/
theorem crude_Eadd {d b a' A w : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) (hA : 1 ≤ A) (hw : crW d b a' A ≤ w)
    (hwA : w ≤ b ^ A) :
    8 / (b : ℝ) ^ (A + 3) + Ebig b w (Dcr d b a' A) (expA d) (expE d) (expC d) (expF d) a' 1
        (crK1 d a' A) (crK2 d a' A) (crT b a' A 0) (crG b)
      ≤ 1 / (b : ℝ) ^ (A + 2) := by
  obtain ⟨hg, hef, he2⟩ := expo_facts hd
  have hb10 : 10 ≤ b := le_trans (by norm_num) (crude_b_ge hd hb1)
  have hb2' : 2 ≤ b := by omega
  obtain ⟨-, -, -, -, -, F6, F7, F8, F9, -⟩ :=
    crude_arith (L := Nat.log 2 b) he2 hef hA (rfl : crM a' A = a' + A + 5)
  have hK1 : crK1 d a' A = 2 * expE d * crM a' A + a' + 1 := rfl
  have hK2 : crK2 d a' A = 2 * expF d * crM a' A + 2 := rfl
  have hDd : Dcr d b a' A = 2 * (2 * expE d + expF d) * (Nat.log 2 b + 2) * crM a' A := rfl
  have hW : crW d b a' A = 2 * Dcr d b a' A
      + 34 * (2 * expE d + expF d) * (Nat.log 2 b + 1) * crM a' A ^ 2 := rfl
  have hgE : gE d = 2 * expE d + expF d := rfl
  set m := crM a' A with hm_def
  have hm : m = a' + A + 5 := rfl
  set K₁ := crK1 d a' A
  set K₂ := crK2 d a' A
  set D := Dcr d b a' A
  set N := w - 2 * D with hN_def
  set B : ℝ := (b : ℝ) with hB_def
  have hB0 : (0 : ℝ) < B := by rw [hB_def]; exact_mod_cast (by omega : 0 < b)
  have hB1 : (1 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast (by omega : 1 ≤ b)
  have hB10 : (10 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast hb10
  -- the weight `G^(p₀+s₀) ≤ b^(m₁+a'+1)`
  have hps : pT b (expA d) (expE d) a' (crT b a' A 0) + sT b (expC d) (expF d) 1 (crT b a' A 0)
      ≤ 2 * gE d * (m + a' + 1) := by
    have h1 := crude_hp (A := A) (a' := a') hb2' hb2
    have h2 := crude_hs (A := A) (a' := a') hb2' hb2
    rw [hgE]; omega
  have hGps : crG b ^ (pT b (expA d) (expE d) a' (crT b a' A 0)
      + sT b (expC d) (expF d) 1 (crT b a' A 0)) ≤ B ^ (m + a' + 1) := by
    calc _ ≤ crG b ^ (2 * gE d * (m + a' + 1)) := pow_le_pow_right₀ (crG_ge_one b) hps
      _ = (crG b ^ (2 * gE d)) ^ (m + a' + 1) := pow_mul _ _ _
      _ ≤ B ^ (m + a' + 1) := pow_le_pow_left₀ (by unfold crG; positivity) (crG_pow_le hd hb1) _
  -- facts on `N' = w − 2D`
  have hNW : 34 * (2 * expE d + expF d) * (Nat.log 2 b + 1) * m ^ 2 ≤ N := by omega
  have hq : 34 * (Nat.log 2 b + 1) * m ≤ N / (K₁ + 2) := by
    rw [Nat.le_div_iff_mul_le (by omega)]
    exact F8.trans hNW
  have hN2 : K₁ + 2 + 2 * m ≤ N := F9.trans hNW
  have hNA : (N : ℝ) ≤ B ^ A := by
    rw [hB_def]; exact_mod_cast (Nat.sub_le _ _).trans hwA
  -- term (i)
  have t1 : 2 * Real.pi * (N : ℝ) * B ^ K₂ / B ^ D ≤ 1 / B ^ (2 * m) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h8 : 2 * Real.pi * (N : ℝ) ≤ B * B ^ A := by
      have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg _
      nlinarith [Real.pi_le_four, Real.pi_pos, pow_pos hB0 A]
    calc 2 * Real.pi * (N : ℝ) * B ^ K₂ * B ^ (2 * m) ≤ B * B ^ A * B ^ K₂ * B ^ (2 * m) := by
          gcongr
      _ = B ^ (A + 1 + K₂ + 2 * m) := by ring
      _ ≤ B ^ D := pow_le_pow_right₀ hB1 (by omega)
      _ = 1 * B ^ D := (one_mul _).symm
  -- term (ii)
  have t2 : (24 / 25 : ℝ) ^ (N / (K₁ + 2)) ≤ 1 / B ^ (2 * m) := by
    have hL : B ≤ (2 : ℝ) ^ (Nat.log 2 b + 1) := by
      rw [hB_def]; exact_mod_cast (Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b).le
    calc (24 / 25 : ℝ) ^ (N / (K₁ + 2)) ≤ (24 / 25 : ℝ) ^ (17 * (2 * m * (Nat.log 2 b + 1))) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by nlinarith)
      _ = ((24 / 25 : ℝ) ^ 17) ^ (2 * m * (Nat.log 2 b + 1)) := pow_mul _ _ _
      _ ≤ (1 / 2 : ℝ) ^ (2 * m * (Nat.log 2 b + 1)) :=
          pow_le_pow_left₀ (by norm_num) rho_pow _
      _ = 1 / ((2 : ℝ) ^ (Nat.log 2 b + 1)) ^ (2 * m) := by
          rw [one_div_pow, ← pow_mul, mul_comm (Nat.log 2 b + 1)]
      _ ≤ 1 / B ^ (2 * m) := by
          gcongr
  -- term (iii)
  have t3 : B ^ (K₁ + 2) / B ^ N ≤ 1 / B ^ (2 * m) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← pow_add]
    exact pow_le_pow_right₀ hB1 (by omega)
  have hE : Ebig b w D (expA d) (expE d) (expC d) (expF d) a' 1 K₁ K₂ (crT b a' A 0) (crG b)
      ≤ 2 * B ^ (m + a' + 1) * (1 / B ^ (2 * m) + 1 / B ^ (2 * m) + 1 / B ^ (2 * m)) := by
    unfold Ebig
    gcongr
  have hsplit : B ^ (2 * m) = B ^ (m + a' + 1) * B ^ (A + 4) := by
    rw [← pow_add]; congr 1; omega
  have h6 : 2 * B ^ (m + a' + 1) * (1 / B ^ (2 * m) + 1 / B ^ (2 * m) + 1 / B ^ (2 * m))
      = 6 / B ^ (A + 4) := by
    rw [hsplit]; field_simp; ring
  rw [h6] at hE
  have hfin := eadd_final hB10 A
  linarith

end DigitSum
