import Ladder.Loc
import Ladder.Blocks
import DigitSumCore.Envelope

/-!
# KNice5.LocF: `Loc` for a digit function close to `1` in ℓ² (BLUEPRINT-V §5.4, V-D4)

Replaces PROOF Lemma 3.1 (b) (an integral over [0,1] of `ε` and `ε′`) by a finite Taylor
expansion of `ε` around the centre of each cell and Parseval over the `b` centres.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `S(f)² = Σ_{c<b} |f(c) − 1|²` -/
noncomputable def Sq (b : ℕ) (f : ℕ → ℂ) : ℝ := ∑ c ∈ range b, ‖f c - 1‖ ^ 2

/-- the centred moments `E_j(x) = (1/b) Σ_c (f(c) − 1)(c − c₀)^j e(−(c − c₀)x)`, `c₀ = (b−1)/2` -/
noncomputable def Emom (b : ℕ) (f : ℕ → ℂ) (j : ℕ) (x : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)
    * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)

/-- the bound of `|lf − phi|` on the cell `a`: Taylor at the centre `(a + 1/2)/b` to order `b` -/
noncomputable def Bcell (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ :=
  ∑ j ∈ range b, (Real.pi / b) ^ j / (j.factorial : ℝ) * ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖
    + 4 * (Real.pi / 2) ^ b / (b.factorial : ℝ)

/-- the envelope of `f` -/
noncomputable def gF (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ := min 1 (env b 0 a + Bcell b f a)

theorem lf_sub_phi (b : ℕ) (f : ℕ → ℂ) (t : ℝ) :
    lf b f t - phi b t = (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ee (-(c : ℝ) * t) := by
  unfold lf phi
  rw [← mul_sub, ← Finset.sum_sub_distrib]
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  ring

/-! ### Auxiliary lemmas (VL) -/

private theorem ee_zero₁ : ee 0 = 1 := by simpa using ee_intCast 0

/-- Cauchy–Schwarz in the form `Σ x ≤ √n · √(Σ x²)` -/
theorem sum_le_sqrt_card_mul (n : ℕ) (x : ℕ → ℝ) :
    ∑ i ∈ range n, x i ≤ Real.sqrt n * Real.sqrt (∑ i ∈ range n, x i ^ 2) := by
  rw [← Real.sqrt_mul (Nat.cast_nonneg _)]
  refine (le_abs_self _).trans (Real.abs_le_sqrt ?_)
  have := sq_sum_le_card_mul_sum_sq (s := range n) (f := x)
  simpa using this

/-- `(1/b)·(√b·X) = X/√b` -/
theorem inv_mul_sqrt_mul {b : ℝ} (hb : 0 < b) (X : ℝ) :
    b⁻¹ * (Real.sqrt b * X) = X / Real.sqrt b := by
  have hs : 0 < Real.sqrt b := Real.sqrt_pos.2 hb
  have e : b⁻¹ = (Real.sqrt b)⁻¹ * (Real.sqrt b)⁻¹ := by
    rw [← mul_inv, Real.mul_self_sqrt hb.le]
  rw [e]
  field_simp

/-- the sum over the cell centres -/
theorem sum_ee_centres {b c c' : ℕ} (hb : 0 < b) (hc : c < b) (hc' : c' < b) :
    ∑ a ∈ range b, ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b))
      = if c = c' then (b : ℂ) else 0 := by
  have hb' : (b : ℝ) ≠ 0 := by positivity
  have e : ∀ a ∈ range b, ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b))
      = ee (((c' : ℝ) - c) / (2 * b)) * ee ((a : ℝ) * ((((c' : ℤ) - c : ℤ)) : ℝ) / b) := by
    intro a _
    rw [← ee_add]
    congr 1
    push_cast
    field_simp
    ring
  rw [Finset.sum_congr rfl e, ← Finset.mul_sum, sum_ee_div b hb]
  by_cases h : c = c'
  · subst h
    simp [ee_zero₁]
  · have hnd : ¬ (b : ℤ) ∣ ((c' : ℤ) - c) := by
      intro hd
      apply h
      have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
      omega
    rw [if_neg hnd, if_neg h, mul_zero]

/-- `ε(s) = e(−c₀ s)·(1/b) Σ_c p(c) e(−(c−c₀)x) e(−(c−c₀)(s−x))` -/
theorem eps_decomp (b : ℕ) (f : ℕ → ℂ) (s x : ℝ) :
    lf b f s - phi b s = ee (-(((b : ℝ) - 1) / 2) * s) * ((b : ℂ)⁻¹ * ∑ c ∈ range b,
      (f c - 1) * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)
        * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x))) := by
  rw [lf_sub_phi]
  simp_rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [show -(c : ℝ) * s = -(((b : ℝ) - 1) / 2) * s + (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x
      + -((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x)) by ring, ee_add, ee_add]
  ring

/-- Taylor for `ee` (`Complex.exp_bound'`) -/
theorem ee_taylor (w : ℝ) (n : ℕ) (h : 2 * Real.pi * |w| / ((n : ℝ) + 1) ≤ 1 / 2) :
    ‖ee w - ∑ j ∈ range n, (2 * Real.pi * Complex.I * (w : ℂ)) ^ j / (j.factorial : ℂ)‖
      ≤ (2 * Real.pi * |w|) ^ n / n.factorial * 2 := by
  have hn : ‖2 * Real.pi * Complex.I * (w : ℂ)‖ = 2 * Real.pi * |w| := by
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_I, Complex.norm_real, Complex.norm_real,
      Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos Real.pi_pos]
    norm_num
  have := Complex.exp_bound' (x := 2 * Real.pi * Complex.I * (w : ℂ)) (n := n)
    (by rw [hn, Nat.cast_succ]; exact h)
  rw [hn] at this
  exact this

/-- the Taylor split inside the finite sum -/
theorem taylor_split (b n : ℕ) (P : ℕ → ℂ) (d : ℕ → ℝ) (δ : ℝ) :
    (b : ℂ)⁻¹ * ∑ c ∈ range b, P c * ee (-(d c) * δ)
      = ∑ j ∈ range n, ((-(2 * Real.pi * Complex.I * (δ : ℂ))) ^ j / (j.factorial : ℂ))
            * ((b : ℂ)⁻¹ * ∑ c ∈ range b, P c * (((d c) ^ j : ℝ) : ℂ))
        + (b : ℂ)⁻¹ * ∑ c ∈ range b, P c * (ee (-(d c) * δ)
            - ∑ j ∈ range n, (2 * Real.pi * Complex.I * ((-(d c) * δ : ℝ) : ℂ)) ^ j
                / (j.factorial : ℂ)) := by
  have hM : ∑ j ∈ range n, ((-(2 * Real.pi * Complex.I * (δ : ℂ))) ^ j / (j.factorial : ℂ))
            * ((b : ℂ)⁻¹ * ∑ c ∈ range b, P c * (((d c) ^ j : ℝ) : ℂ))
      = (b : ℂ)⁻¹ * ∑ c ∈ range b, P c * ∑ j ∈ range n,
          (2 * Real.pi * Complex.I * ((-(d c) * δ : ℝ) : ℂ)) ^ j / (j.factorial : ℂ) := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun j _ => ?_
    rw [show 2 * Real.pi * Complex.I * ((-(d c) * δ : ℝ) : ℂ)
        = (-(2 * Real.pi * Complex.I * (δ : ℂ))) * ((d c : ℝ) : ℂ) by push_cast; ring, mul_pow]
    push_cast
    ring
  rw [hM, ← mul_add, ← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  ring

/-- `4 b 2^b ≤ b!` for `b ≥ 8` -/
theorem four_mul_two_pow_le_factorial {b : ℕ} (hb : 8 ≤ b) : 4 * b * 2 ^ b ≤ b.factorial := by
  induction b, hb using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [Nat.factorial_succ, pow_succ]
    have h1 := Nat.mul_le_mul_left (n + 1) ih
    have h2 := Nat.mul_le_mul_right ((n + 1) * 2 ^ n) hn
    nlinarith

theorem Bcell_nonneg (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : 0 ≤ Bcell b f a := by
  unfold Bcell
  have hpi := Real.pi_pos
  refine add_nonneg (Finset.sum_nonneg fun j _ => mul_nonneg ?_ (norm_nonneg _)) (by positivity)
  exact div_nonneg (pow_nonneg (div_nonneg hpi.le (Nat.cast_nonneg _)) _) (Nat.cast_nonneg _)

/-- V-D4 (i): `|lf − phi| ≤ S/√b` everywhere (PROOF Lemma 3.1 (a)) -/
theorem norm_eps_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (t : ℝ) :
    ‖lf b f t - phi b t‖ ≤ Real.sqrt (Sq b f) / Real.sqrt b := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [lf_sub_phi, norm_mul, norm_inv, Complex.norm_natCast]
  have h1 := norm_sum_le (range b) (fun c => (f c - 1) * ee (-(c : ℝ) * t))
  have h2 : ∑ c ∈ range b, ‖(f c - 1) * ee (-(c : ℝ) * t)‖ = ∑ c ∈ range b, ‖f c - 1‖ := by
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [norm_mul, norm_ee, mul_one]
  have h3 := sum_le_sqrt_card_mul b (fun c => ‖f c - 1‖)
  rw [← inv_mul_sqrt_mul hb']
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [h2] at h1
  exact h1.trans h3

/-- V-D4 (ii): Taylor to order `b` around the centre of the cell (★★★) -/
theorem norm_eps_le_cell {b a : ℕ} {t : ℝ} {z : ℤ} (hb : 2 ≤ b) {f : ℕ → ℂ}
    (hf : ∀ c, ‖f c‖ ≤ 1) (ha : a < b) (h1 : (a : ℝ) / b ≤ t - z)
    (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖lf b f t - phi b t‖ ≤ Bcell b f a := by
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_d2
  obtain ⟨s, rfl⟩ : ∃ s : ℝ, t = s + z := ⟨t - z, by ring⟩
  simp only [add_sub_cancel_right] at h1 h2
  rw [lf_add_int, phi_add_int]
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x = ((a : ℝ) + 1 / 2) / b := ⟨_, rfl⟩
  have hδ : |s - x| ≤ 1 / (2 * b) := by
    have e1 : (a : ℝ) / b = x - 1 / (2 * b) := by rw [hx]; field_simp; ring
    have e2 : ((a : ℝ) + 1) / b = x + 1 / (2 * b) := by rw [hx]; field_simp; ring
    rw [abs_le]; constructor <;> linarith
  have hd : ∀ c ∈ range b, |(c : ℝ) - ((b : ℝ) - 1) / 2| ≤ ((b : ℝ) - 1) / 2 := by
    intro c hc
    have h' : (c : ℝ) + 1 ≤ b := by exact_mod_cast Finset.mem_range.1 hc
    have h0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    rw [abs_le]; constructor <;> linarith
  -- the size of the Taylor variable
  have hW : ∀ c ∈ range b, 2 * Real.pi * |-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x)|
      ≤ Real.pi * ((b : ℝ) - 1) / (2 * b) := by
    intro c hc
    rw [abs_mul, abs_neg]
    have h3 := mul_le_mul (hd c hc) hδ (abs_nonneg _) (by linarith)
    have e : Real.pi * ((b : ℝ) - 1) / (2 * b) = 2 * Real.pi * (((b : ℝ) - 1) / 2 * (1 / (2 * b))) := by
      field_simp
    rw [e]
    exact mul_le_mul_of_nonneg_left h3 (by positivity)
  have hK2 : Real.pi * ((b : ℝ) - 1) / (2 * b) ≤ Real.pi / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hKb : Real.pi * ((b : ℝ) - 1) / (2 * b) / ((b : ℝ) + 1) ≤ 1 / 2 := by
    rw [div_div, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have key := taylor_split b b (fun c => (f c - 1) * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x))
    (fun c => (c : ℝ) - ((b : ℝ) - 1) / 2) (s - x)
  beta_reduce at key
  rw [eps_decomp b f s x, norm_mul, norm_ee, one_mul, key]
  refine (norm_add_le _ _).trans ?_
  unfold Bcell
  rw [← hx]
  refine add_le_add ?_ ?_
  · -- the main term
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    have hE : (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)
        * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ) = Emom b f j x := by
      unfold Emom
      congr 1
      refine Finset.sum_congr rfl fun c _ => ?_
      ring
    rw [hE, norm_mul]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [norm_div, norm_pow, Complex.norm_natCast]
    refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
    refine pow_le_pow_left₀ (norm_nonneg _) ?_ j
    rw [norm_neg, norm_mul, norm_mul, norm_mul, Complex.norm_I, Complex.norm_real, Complex.norm_real,
      Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos Real.pi_pos]
    have e : Real.pi / b = 2 * Real.pi * (1 / (2 * b)) := by field_simp
    rw [e, show ‖(2 : ℂ)‖ = 2 by norm_num, mul_one]
    exact mul_le_mul_of_nonneg_left hδ (by positivity)
  · -- the remainder
    rw [norm_mul, norm_inv, Complex.norm_natCast]
    have hR : ∀ c ∈ range b, ‖(f c - 1) * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)
        * (ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x))
          - ∑ j ∈ range b, (2 * Real.pi * Complex.I
              * ((-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x) : ℝ) : ℂ)) ^ j / (j.factorial : ℂ))‖
        ≤ 2 * ((Real.pi / 2) ^ b / b.factorial * 2) := by
      intro c hc
      rw [norm_mul, norm_mul, norm_ee, mul_one]
      have hp : ‖f c - 1‖ ≤ 2 := by
        have := norm_sub_le (f c) 1
        rw [norm_one] at this
        linarith [hf c]
      have hT := ee_taylor (-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x)) b
        (by
          refine le_trans ?_ hKb
          exact div_le_div_of_nonneg_right (hW c hc) (by positivity))
      have hT2 : (2 * Real.pi * |-((c : ℝ) - ((b : ℝ) - 1) / 2) * (s - x)|) ^ b / b.factorial * 2
          ≤ (Real.pi / 2) ^ b / b.factorial * 2 := by
        gcongr
        exact (hW c hc).trans hK2
      exact mul_le_mul hp (hT.trans hT2) (norm_nonneg _) (by norm_num)
    have hS := (norm_sum_le _ _).trans (Finset.sum_le_sum hR)
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hS
    calc (b : ℝ)⁻¹ * ‖_‖ ≤ (b : ℝ)⁻¹ * (b * (2 * ((Real.pi / 2) ^ b / b.factorial * 2))) :=
          mul_le_mul_of_nonneg_left hS (by positivity)
      _ = 4 * (Real.pi / 2) ^ b / (b.factorial : ℝ) := by
          field_simp
          ring

/-- V-D4 (iii): Parseval over the `b` cell centres -/
theorem parseval_centres {b : ℕ} (hb : 0 < b) (v : ℕ → ℂ) :
    ∑ a ∈ range b, ‖(b : ℂ)⁻¹ * ∑ c ∈ range b, v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b))‖ ^ 2
      = (b : ℝ)⁻¹ * ∑ c ∈ range b, ‖v c‖ ^ 2 := by
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  apply Complex.ofReal_injective
  push_cast
  have hconj : ∀ w : ℂ, ((‖w‖ : ℂ)) ^ 2 = w * (starRingEnd ℂ) w := fun w => (Complex.mul_conj' w).symm
  simp_rw [hconj]
  have hterm : ∀ a ∈ range b,
      ((b : ℂ)⁻¹ * ∑ c ∈ range b, v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b)))
        * (starRingEnd ℂ) ((b : ℂ)⁻¹ * ∑ c ∈ range b, v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b)))
      = (b : ℂ)⁻¹ ^ 2 * ∑ c ∈ range b, ∑ c' ∈ range b,
          v c * (starRingEnd ℂ) (v c') * ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b)) := by
    intro a _
    rw [map_mul, map_sum, map_inv₀, map_natCast,
      show ∀ (B S T : ℂ), B * S * (B * T) = B ^ 2 * (S * T) from fun B S T => by ring,
      Finset.sum_mul_sum]
    congr 1
    have : ∀ c ∈ range b, ∀ c' ∈ range b,
        v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b))
          * (starRingEnd ℂ) (v c' * ee (-(c' : ℝ) * (((a : ℝ) + 1 / 2) / b)))
        = v c * (starRingEnd ℂ) (v c') * ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b)) := by
      intro c _ c' _
      rw [map_mul, mul_mul_mul_comm, ee_mul_conj]
      congr 2
      ring
    exact Finset.sum_congr rfl fun c hc => Finset.sum_congr rfl fun c' hc' => this c hc c' hc'
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum, Finset.sum_comm]
  have hin : ∀ c ∈ range b,
      ∑ a ∈ range b, ∑ c' ∈ range b,
          v c * (starRingEnd ℂ) (v c') * ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b))
        = v c * (starRingEnd ℂ) (v c) * b := by
    intro c hc
    rw [Finset.sum_comm]
    have : ∀ c' ∈ range b, ∑ a ∈ range b,
          v c * (starRingEnd ℂ) (v c') * ee (((c' : ℝ) - c) * (((a : ℝ) + 1 / 2) / b))
        = if c = c' then v c * (starRingEnd ℂ) (v c') * b else 0 := by
      intro c' hc'
      rw [← Finset.mul_sum, sum_ee_centres hb (Finset.mem_range.1 hc) (Finset.mem_range.1 hc'),
        mul_ite, mul_zero]
    rw [Finset.sum_congr rfl this, Finset.sum_ite_eq, if_pos hc]
  rw [Finset.sum_congr rfl hin, ← Finset.sum_mul]
  field_simp

/-- V-D4 (iv): `Σ_a |E_j(centre a)| ≤ (b/2)^j·S` -/
theorem sum_norm_Emom_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (j : ℕ) :
    ∑ a ∈ range b, ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖ ≤ ((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hE : ∀ x : ℝ, ‖Emom b f j x‖ = ‖(b : ℂ)⁻¹ * ∑ c ∈ range b,
      (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ) * ee (-(c : ℝ) * x)‖ := by
    intro x
    have e : Emom b f j x = ee (((b : ℝ) - 1) / 2 * x) * ((b : ℂ)⁻¹ * ∑ c ∈ range b,
        (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ) * ee (-(c : ℝ) * x)) := by
      unfold Emom
      simp_rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [show -((c : ℝ) - ((b : ℝ) - 1) / 2) * x = ((b : ℝ) - 1) / 2 * x + -(c : ℝ) * x by ring,
        ee_add]
      ring
    rw [e, norm_mul, norm_ee, one_mul]
  rw [Finset.sum_congr rfl fun a _ => hE _]
  have h1 := sum_le_sqrt_card_mul b (fun a => ‖(b : ℂ)⁻¹ * ∑ c ∈ range b,
      (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ) * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b))‖)
  beta_reduce at h1
  rw [parseval_centres hb] at h1
  have hv : ∀ c ∈ range b, ‖(f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)‖ ^ 2
      ≤ (((b : ℝ) / 2) ^ j) ^ 2 * ‖f c - 1‖ ^ 2 := by
    intro c hc
    have h' : (c : ℝ) + 1 ≤ b := by exact_mod_cast Finset.mem_range.1 hc
    have h0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have hd : |(c : ℝ) - ((b : ℝ) - 1) / 2| ≤ (b : ℝ) / 2 := by
      rw [abs_le]; constructor <;> linarith
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_pow, mul_pow, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact pow_le_pow_left₀ (by positivity) (pow_le_pow_left₀ (abs_nonneg _) hd j) 2
  have h2 : ∑ c ∈ range b, ‖(f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)‖ ^ 2
      ≤ (((b : ℝ) / 2) ^ j) ^ 2 * Sq b f := by
    unfold Sq
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum hv
  refine h1.trans ?_
  calc Real.sqrt b * Real.sqrt ((b : ℝ)⁻¹ * ∑ c ∈ range b,
        ‖(f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)‖ ^ 2)
      ≤ Real.sqrt b * Real.sqrt ((b : ℝ)⁻¹ * ((((b : ℝ) / 2) ^ j) ^ 2 * Sq b f)) := by
        gcongr
    _ = ((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f) := by
        rw [← Real.sqrt_mul hb'.le, ← mul_assoc, mul_inv_cancel₀ hb'.ne', one_mul,
          Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]

/-- `e^{π/2} < 5` -/
theorem exp_pi_half_lt : Real.exp (Real.pi / 2) < 5 := by
  have hpi := Real.pi_lt_d2
  have h1 : Real.exp (Real.pi / 2) ≤ Real.exp (1 + 0.575) := Real.exp_le_exp.2 (by linarith)
  rw [Real.exp_add] at h1
  have h2 := Real.exp_bound' (x := 0.575) (by norm_num) (by norm_num) (n := 5) (by norm_num)
  have h3 := Real.exp_one_lt_d9
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at h2
  norm_num at h2
  have h4 : 0 < Real.exp 0.575 := Real.exp_pos _
  have h5 : 0 < Real.exp 1 := Real.exp_pos _
  nlinarith

/-- V-D4 (v): `Σ_a B(a) ≤ 5 S + 1` -/
theorem sum_Bcell_le {b : ℕ} (hb : 8 ≤ b) (f : ℕ → ℂ) :
    ∑ a ∈ range b, Bcell b f a ≤ 5 * Real.sqrt (Sq b f) + 1 := by
  have hb0 : 0 < b := by omega
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_d2
  have hS0 : 0 ≤ Real.sqrt (Sq b f) := Real.sqrt_nonneg _
  unfold Bcell
  rw [Finset.sum_add_distrib, Finset.sum_comm, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hmain : ∑ j ∈ range b, ∑ a ∈ range b,
        (Real.pi / b) ^ j / (j.factorial : ℝ) * ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖
      ≤ Real.sqrt (Sq b f) * ∑ j ∈ range b, (Real.pi / 2) ^ j / (j.factorial : ℝ) := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ => ?_
    rw [← Finset.mul_sum]
    have h := mul_le_mul_of_nonneg_left (sum_norm_Emom_le hb0 f j)
      (div_nonneg (pow_nonneg (div_nonneg hpi.le hbpos.le) j) (Nat.cast_nonneg j.factorial))
    refine h.trans (le_of_eq ?_)
    have e : (Real.pi / b) ^ j * ((b : ℝ) / 2) ^ j = (Real.pi / 2) ^ j := by
      rw [← mul_pow]; congr 1; field_simp
    rw [show (Real.pi / b) ^ j / (j.factorial : ℝ) * (((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f))
        = (Real.pi / b) ^ j * ((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f) / (j.factorial : ℝ) by ring, e]
    ring
  have hexp := (Real.sum_le_exp_of_nonneg (by positivity : (0 : ℝ) ≤ Real.pi / 2) b).trans
    exp_pi_half_lt.le
  have hrem : (b : ℝ) * (4 * (Real.pi / 2) ^ b / (b.factorial : ℝ)) ≤ 1 := by
    have hf : ((4 * b * 2 ^ b : ℕ) : ℝ) ≤ (b.factorial : ℝ) := by
      exact_mod_cast four_mul_two_pow_le_factorial hb
    push_cast at hf
    have hp : (Real.pi / 2) ^ b ≤ 2 ^ b := pow_le_pow_left₀ (by positivity) (by linarith) b
    have hfac : (0 : ℝ) < b.factorial := by exact_mod_cast Nat.factorial_pos b
    rw [mul_div_assoc', div_le_one hfac]
    nlinarith
  nlinarith

/-- PROOF Lemma 3.2: `|φ| ≤ 6/7` away from the integers -/
theorem norm_phi_le_67 {b : ℕ} {t : ℝ} (hb : 8 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi b t‖ ≤ 6 / 7 := by
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast hb
  have hd := (tau_two_thirds (by omega : 4 ≤ b)).trans ht
  have hd0 : 0 < distInt t := lt_of_lt_of_le (by positivity) hd
  rcases le_or_gt (1 / (b : ℝ)) (distInt t) with h | h
  · refine (norm_phi_le_inv (by omega) hd0).trans ?_
    have h1 : 1 ≤ (b : ℝ) * distInt t := by rwa [div_le_iff₀' (by positivity)] at h
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  · refine (norm_phi_le_near (by omega) h.le).trans ?_
    have hd2 : (2 / (3 * (b : ℝ))) ^ 2 ≤ distInt t ^ 2 := pow_le_pow_left₀ (by positivity) hd 2
    have e : (2 / (3 * (b : ℝ))) ^ 2 = 4 / (9 * (b : ℝ) ^ 2) := by field_simp; ring
    rw [e, div_le_iff₀ (by positivity)] at hd2
    have hs := rho_scalar hbR (sq_nonneg (distInt t)) (by nlinarith)
    have key : 1 / 7 ≤ ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * b) := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity)]; nlinarith
    linarith

/-- **PROOF Lemma 3.3 in the form used** (V-D4): `Loc` with `g = gF`, `ρ = 9/10` -/
theorem loc_F {b : ℕ} (hb : 8 ≤ b) {f : ℕ → ℂ} (hf : ∀ c, ‖f c‖ ≤ 1) {G : ℝ}
    (hG : Real.log b + 5 + 5 * Real.sqrt (Sq b f) ≤ G)
    (hS : Real.sqrt (Sq b f) ≤ 3 / 70 * Real.sqrt b) :
    Loc b f (gF b f) G (9 / 10) := by
  have hb2 : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  have hbR : (8 : ℝ) ≤ b := by exact_mod_cast hb
  have hlog : 0 ≤ Real.log b := Real.log_nonneg (by linarith)
  have hS0 : 0 ≤ Real.sqrt (Sq b f) := Real.sqrt_nonneg _
  refine ⟨hf, fun a => le_min zero_le_one (add_nonneg (env_nonneg _ _ _) (Bcell_nonneg _ _ _)),
    fun a => min_le_left _ _, ?_, by linarith, ?_, by norm_num, ?_⟩
  · calc ∑ a ∈ range b, gF b f a ≤ ∑ a ∈ range b, (env b 0 a + Bcell b f a) :=
          Finset.sum_le_sum fun a _ => min_le_right _ _
      _ = ∑ a ∈ range b, env b 0 a + ∑ a ∈ range b, Bcell b f a := Finset.sum_add_distrib
      _ ≤ (Real.log b + 4) + (5 * Real.sqrt (Sq b f) + 1) :=
          add_le_add (sum_env_le hb2 0) (sum_Bcell_le hb f)
      _ ≤ G := by linarith
  · intro a t z ha h1 h2
    have hphi : ‖phi b t‖ ≤ env b 0 a := by
      simpa using norm_phi_le_env (c := 0) hb2 ha h1 h2
    have hcell := norm_eps_le_cell hb2 hf ha h1 h2
    have hlf1 := norm_lf_le_one hb0 hf t
    have htri := norm_sub_norm_le (lf b f t) (phi b t)
    have hlm := norm_lmean_le_one hb0 hf
    have hph1 := norm_phi_le_one hb0 t
    have hlmphi : ‖lmean b f * phi b t‖ ≤ ‖phi b t‖ := by
      rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) hlm
    have hB := Bcell_nonneg b f a
    exact ⟨le_min hlf1 (by linarith), le_min (hlmphi.trans hph1) (by linarith)⟩
  · intro t ht
    have h67 := norm_phi_le_67 hb ht
    have heps := norm_eps_le hb0 f t
    have hsb : Real.sqrt (Sq b f) / Real.sqrt b ≤ 3 / 70 := by
      rw [div_le_iff₀ (Real.sqrt_pos.2 (by linarith))]; linarith
    have htri := norm_sub_norm_le (lf b f t) (phi b t)
    have hlm := norm_lmean_le_one hb0 hf
    have hlmphi : ‖lmean b f * phi b t‖ ≤ ‖phi b t‖ := by
      rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) hlm
    exact ⟨by linarith, by linarith⟩

end KNice5
