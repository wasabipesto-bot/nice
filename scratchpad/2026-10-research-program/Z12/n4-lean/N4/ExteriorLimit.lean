import N4.ExteriorRate
import Bands

/-!
# N4, part 4: the exterior estimate at every accuracy

`N4.exterior_rate` holds with the relative error `1000000000000 * etaR s`, and `etaR s` tends to 0
with the exponent `s` of the base `b = 2^s`. This gives the statement
`Niceness.Audit.Joint.ExteriorEstimate p` of the outside package (module `Assembly`), for every
parameter `p` with `0 < p.η ≤ 1/20`: the form that the package's
`Niceness.Audit.Joint.from_three_estimates` (module `Bands`) takes as its third hypothesis.

The two lower cutoffs on the base are handled as in the package's
`Niceness.Audit.Low.eventual_exterior`; its private lemma `exponent_cutoff` is restated and
proved again here. Nothing of the package is changed.
-/

noncomputable section
namespace N4
open Finset Niceness Niceness.Audit Niceness.Audit.Low

/-- Restated from the package's private `Niceness.Audit.Low.exponent_cutoff` (module
`LowComplete`), with the same proof. -/
theorem exponent_cutoff {b s n : ℕ} (h : 2^n ≤ b) (he : b = 2^s) : n ≤ s := by
  by_contra! h'
  exact (Nat.pow_lt_pow_right (by decide : 1 < 2) h').not_ge (h.trans_eq he)

theorem lt_two_pow_r (n : ℕ) : (n:ℝ) < (2:ℝ)^n := by
  induction n with
  | zero => norm_num
  | succ k ih =>
    have h1 : (1:ℝ) ≤ (2:ℝ)^k := one_le_pow₀ (by norm_num)
    rw [pow_succ]
    push_cast
    linarith

theorem etaR_le_inv_pow {s n : ℕ} (h : 9*(n+1) ≤ s) : etaR s ≤ 1/(2:ℝ)^n := by
  unfold etaR
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

/-- `etaR s ≤ 4 * b^(-1/9)` for `b = 2^s`, stated without real exponents: the ninth power of
`etaR s` is at most `4^9 / b`. -/
theorem etaR_pow_nine {b s : ℕ} (he : b = 2^s) : etaR s ^ 9 * (b:ℝ) ≤ 262144 := by
  have hp : (0:ℝ) < (2:ℝ)^((s/9-1)*9) := by positivity
  have hb : (b:ℝ) ≤ (2:ℝ)^((s/9-1)*9) * 262144 := by
    rw [he, Nat.cast_pow, Nat.cast_ofNat]
    calc (2:ℝ)^s ≤ (2:ℝ)^((s/9-1)*9+18) := pow_le_pow_right₀ (by norm_num) (by omega)
      _ = (2:ℝ)^((s/9-1)*9) * 262144 := by rw [pow_add]; norm_num
  have h9 : etaR s ^ 9 = 1/(2:ℝ)^((s/9-1)*9) := by
    unfold etaR
    rw [div_pow, one_pow, ← pow_mul]
  rw [h9, div_mul_eq_mul_div, one_mul, div_le_iff₀ hp]
  linarith

/-- The exterior count with its rate, in the package's constants and real numbers only: the
relative error is at most `10^12 * ε` for an `ε` with `ε^9 ≤ 4^9 / b`, that is, at most
`4 * 10^12 * b^(-1/9)`. -/
theorem exterior_rate_base {b : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η) (h₁ : p.η ≤ 1/20)
    (hf : b ∈ powTwoFamily) (hb : 2^120000 ≤ b) (hcut : 3840 ≤ Joint.guard p b)
    (t : Joint.Target b) :
    ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
      |(∑ n ∈ A b, Joint.assignments p b n t) -
        Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
        1000000000000 * ε * Joint.expectedInjections b (Joint.exteriorSize p b) := by
  obtain ⟨s,_,_,he⟩ := id hf
  have hs : 120000 ≤ s := exponent_cutoff hb he
  exact ⟨etaR s, etaR_pos s, etaR_pow_nine he, exterior_rate h₀ h₁ hf hs he hcut t⟩

/-- The exterior estimate of the package (`Assembly`, "Section 13"), for every guard density
`0 < p.η ≤ 1/20`. The package proves this statement only at the one accuracy `δ = 1/5`
(`Niceness.Audit.Low.eventual_exterior`). -/
theorem exterior_estimate {p : Joint.Params} (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20) :
    Joint.ExteriorEstimate p := by
  intro δ hδ
  obtain ⟨K,hK⟩ := exists_nat_gt (3840 / (3*p.η))
  obtain ⟨n,hn⟩ := exists_nat_gt (1000000000000/δ)
  refine ⟨max (max (2^120000) (5*K)) (2^(9*(n+1))), ?_⟩
  intro b hf hb
  obtain ⟨hb',hb₃⟩ := max_le_iff.mp hb
  obtain ⟨hb₁,hb₂⟩ := max_le_iff.mp hb'
  obtain ⟨s,_,_,he⟩ := id hf
  have hs : 120000 ≤ s := exponent_cutoff hb₁ he
  have hs' : 9*(n+1) ≤ s := exponent_cutoff hb₃ he
  clear hb hb' hb₁ hb₃
  have hkl : K ≤ rootLen b := by unfold rootLen; omega
  have hcut : 3840 ≤ Joint.guard p b := by
    apply Nat.le_floor
    have h' := (div_lt_iff₀ (by positivity : 0 < 3*p.η)).mp hK
    rw [mul_comm] at h'
    exact le_trans (by exact_mod_cast h'.le : ((3840:ℕ):ℝ) ≤ 3*p.η*K)
      (mul_le_mul_of_nonneg_left (by exact_mod_cast hkl) (by positivity))
  have hbig : 2^130 ≤ b := large_base he hs
  obtain ⟨hr,_⟩ := guard_room h₀.le h₁ (by omega : 512 ≤ b)
  have hsmall : 1000000000000 * etaR s ≤ δ := by
    have h1 : (n:ℝ) < (2:ℝ)^n := lt_two_pow_r n
    have h2 : 1000000000000 < (n:ℝ) * δ := (div_lt_iff₀ hδ).mp hn
    have h3 : etaR s ≤ 1/(2:ℝ)^n := etaR_le_inv_pow hs'
    have h5 : δ * (n:ℝ) < δ * (2:ℝ)^n := mul_lt_mul_of_pos_left h1 hδ
    have h4 : 1/(2:ℝ)^n ≤ δ/1000000000000 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      linarith
    linarith
  have hpred : 0 ≤ Joint.expectedInjections b (Joint.exteriorSize p b) := by
    unfold Joint.expectedInjections
    positivity
  refine ⟨?_, fun t => ?_⟩
  · show 4 * Joint.guard p b ≤ b
    omega
  · exact (exterior_rate h₀.le h₁ hf hs he hcut t).trans
      (mul_le_mul_of_nonneg_right hsmall hpred)

end N4

#print axioms N4.exterior_estimate
#print axioms N4.etaR_pow_nine
#print axioms N4.exterior_rate_base
