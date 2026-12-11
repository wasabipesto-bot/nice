import DigitSumExact.Defs
import DigitSumCore.Smooth

/-!
# λ_b (BLUEPRINT §3.16 `Lambda`; PROOF §0.1, Lemma 6.1 (b))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem lam_eq {b : ℕ} (hb : 1 < b) : lam b = b.primeFactors.sup' (Nat.nonempty_primeFactors.mpr hb)
    fun p => Real.log b / (b.factorization p * Real.log p) := by
  unfold lam
  simp only [hb, ↓reduceDIte]

/-- the term of a prime `p ∣ b` lies in `[1, log₂ b]` -/
private theorem lam_term {b p : ℕ} (hb : 1 < b) (hp : p ∈ b.primeFactors) :
    1 ≤ Real.log b / (b.factorization p * Real.log p) ∧
      Real.log b / (b.factorization p * Real.log p) ≤ Real.log b / Real.log 2 := by
  obtain ⟨hpp, hpb, hb0⟩ := Nat.mem_primeFactors.mp hp
  have hv : 1 ≤ b.factorization p := hpp.factorization_pos_of_dvd hb0 hpb
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast hpp.two_le
  have hlp : Real.log 2 ≤ Real.log p := Real.log_le_log (by norm_num) hp2
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hvR : (1 : ℝ) ≤ b.factorization p := by exact_mod_cast hv
  have hden : Real.log 2 ≤ b.factorization p * Real.log p := by nlinarith
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  have hlb : 0 < Real.log b := Real.log_pos hbR
  constructor
  · rw [one_le_div (by linarith)]
    have hle : ((p ^ b.factorization p : ℕ) : ℝ) ≤ b := by exact_mod_cast Nat.ordProj_le p hb0
    have := Real.log_le_log (by exact_mod_cast pow_pos hpp.pos _) hle
    rwa [Nat.cast_pow, Real.log_pow] at this
  · exact div_le_div_of_nonneg_left hlb.le hl2 hden

/-- `1 ≤ λ_b` -/
theorem one_le_lam {b : ℕ} (hb : 2 ≤ b) : 1 ≤ lam b := by
  have hb1 : 1 < b := by omega
  obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.mpr hb1
  rw [lam_eq hb1]
  exact le_trans (lam_term hb1 hp).1
    (Finset.le_sup' (fun p => Real.log b / (b.factorization p * Real.log p)) hp)

/-- `λ_b ≤ L = log₂ b` -/
theorem lam_le_logb {b : ℕ} (hb : 2 ≤ b) : lam b ≤ Real.logb 2 b := by
  have hb1 : 1 < b := by omega
  rw [lam_eq hb1]
  exact Finset.sup'_le _ _ fun p hp => (lam_term hb1 hp).2

/-- `λ_b = 1` for a prime power `b` -/
theorem lam_prime_pow {p j : ℕ} (hp : p.Prime) (hj : 1 ≤ j) : lam (p ^ j) = 1 := by
  have hb2 : 2 ≤ p ^ j :=
    le_trans hp.two_le (Nat.le_self_pow (by omega) p)
  refine le_antisymm ?_ (one_le_lam hb2)
  rw [lam_eq (by omega)]
  refine Finset.sup'_le _ _ fun q hq => ?_
  rw [Nat.primeFactors_prime_pow (by omega) hp, Finset.mem_singleton] at hq
  subst hq
  rw [hp.factorization_pow, Finsupp.single_eq_same, Nat.cast_pow, Real.log_pow]
  have : 0 < (j : ℝ) * Real.log q :=
    mul_pos (by exact_mod_cast (by omega : 0 < j)) (Real.log_pos (by exact_mod_cast hp.one_lt))
  rw [div_self this.ne']

/-- Lemma 6.1 (b): `⌈λ_b K⌉` is a stabilisation index for denominators `≤ b^K` -/
theorem stabIndex_lam {b : ℕ} (hb : 2 ≤ b) (K : ℕ) : StabIndex b K ⌈lam b * K⌉₊ := by
  intro δ hδ ⟨i, hi⟩
  have hb0 : b ≠ 0 := by omega
  have hb1 : 1 < b := by omega
  have hbi : b ^ i ≠ 0 := pow_ne_zero _ hb0
  have hδ0 : δ ≠ 0 := by rintro rfl; exact hbi (zero_dvd_iff.mp hi)
  rw [← Nat.factorization_le_iff_dvd hδ0 (pow_ne_zero _ hb0)]
  intro p
  rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]
  by_cases hp : p ∈ b.primeFactors
  · obtain ⟨hpp, hpb, -⟩ := Nat.mem_primeFactors.mp hp
    set v := δ.factorization p
    set u := b.factorization p
    have hu : 1 ≤ u := hpp.factorization_pos_of_dvd hb0 hpb
    have huR : (0 : ℝ) < u := by exact_mod_cast hu
    have hlp : 0 < Real.log p := Real.log_pos (by exact_mod_cast hpp.one_lt)
    have hpv : ((p ^ v : ℕ) : ℝ) ≤ ((b ^ K : ℕ) : ℝ) := by
      exact_mod_cast (Nat.ordProj_le p hδ0).trans hδ
    have hv : (v : ℝ) * Real.log p ≤ K * Real.log b := by
      have := Real.log_le_log (by exact_mod_cast pow_pos hpp.pos _) hpv
      rwa [Nat.cast_pow, Nat.cast_pow, Real.log_pow, Real.log_pow] at this
    have ht : Real.log b / (u * Real.log p) ≤ lam b := by
      rw [lam_eq hb1]
      exact Finset.le_sup' (fun p => Real.log b / (b.factorization p * Real.log p)) hp
    have hΛ : lam b * K ≤ (⌈lam b * K⌉₊ : ℝ) := Nat.le_ceil _
    have hK : (0 : ℝ) ≤ K := Nat.cast_nonneg _
    have key : (v : ℝ) ≤ (⌈lam b * K⌉₊ : ℝ) * u := by
      calc (v : ℝ) ≤ K * Real.log b / Real.log p := by rw [le_div_iff₀ hlp]; exact hv
        _ = Real.log b / (u * Real.log p) * K * u := by field_simp
        _ ≤ lam b * K * u := by gcongr
        _ ≤ (⌈lam b * K⌉₊ : ℝ) * u := by gcongr
    exact_mod_cast key
  · have h0 : δ.factorization p = 0 := by
      by_cases hpp : p.Prime
      · apply Nat.factorization_eq_zero_of_not_dvd
        intro hpδ
        exact hp (Nat.mem_primeFactors.mpr ⟨hpp, hpp.dvd_of_dvd_pow (hpδ.trans hi), hb0⟩)
      · exact Nat.factorization_eq_zero_of_not_prime _ hpp
    rw [h0]
    exact Nat.zero_le _

/-- PROOF §0.3, parenthesis: for a prime power `b`, `D = K₁ + K₂ + a' + ⌈2.2A + m₀/3⌉ + 4` -/
theorem params_D_primePow {b : ℕ} (hb : IsPrimePow b) (d a' κ₀ : ℕ) (A : ℝ) :
    (params d b a' κ₀ A).D = (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + a'
      + ⌈2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3⌉₊ + 4 := by
  obtain ⟨p, k, hp, hk, rfl⟩ := (isPrimePow_nat_iff b).mp hb
  have hl : lam (p ^ k) = 1 := lam_prime_pow hp hk
  simp only [params, hl, one_mul, Nat.ceil_natCast]

end DigitSum
