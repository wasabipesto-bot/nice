import ClearDyadic

/-!
# N13 side leg BCs (ours): Lemma N12.1, clearing for bases whose whole prime-power components are large

Source: `Z12/N12-LARGE-COMPONENTS.md` §1 and §2.1, Lemma N12.1 (re-derived by Referee A, confirmed by
cross-reading B). The paper's condition: every prime power p^e ∥ b has p^(40e) ≥ b, and H^40 ≤ b^a. Here the
exponent is a parameter κ: `∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ κ` and `height p b ^ κ ≤ b^a`.
κ = 40 is the paper's; κ = 1 is exactly the prime-power case (`clear_dyadic_of_comp` re-derives the statement
of `clear_dyadic` from `clear_comp`).
The b-part of q is taken as gcd(q, b^a) instead of the paper's prime-by-prime q₁; the two agree under the hypothesis.
-/

noncomputable section
namespace Niceness.SparseWork
open Finset Real Audit.Joint

/-- Arithmetic core of N12.1 (Mathlib only): under the component condition, every `0 < q ≤ H` with
`H^κ ≤ b^a` splits as `q = g·d` with `g ∣ b^a` and `d` coprime to `b`. -/
theorem clear_split {b a κ H q : ℕ} (hb : 0 < b)
    (hc : ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ κ)
    (hH : H ^ κ ≤ b ^ a) (hq : 0 < q) (hqH : q ≤ H) :
    ∃ g d : ℕ, q = g * d ∧ g ∣ b ^ a ∧ Nat.Coprime b d := by
  refine ⟨Nat.gcd q (b ^ a), q / Nat.gcd q (b ^ a),
    (Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)).symm, Nat.gcd_dvd_right _ _, ?_⟩
  apply Nat.coprime_of_dvd
  intro t ht htb htd
  have hmem : t ∈ b.primeFactors := Nat.mem_primeFactors.mpr ⟨ht, htb, hb.ne'⟩
  have hv : t ^ q.factorization t ∣ q := Nat.ordProj_dvd q t
  have hκ : κ ≠ 0 := by
    rintro rfl
    have h1 := hc t hmem
    rw [pow_zero] at h1
    have := Nat.le_of_dvd hb htb
    have := ht.two_le
    omega
  have hve : q.factorization t ≤ b.factorization t * a := by
    have h1 : (t ^ q.factorization t) ^ κ ≤ (t ^ (b.factorization t * a)) ^ κ := by
      calc (t ^ q.factorization t) ^ κ ≤ H ^ κ :=
            Nat.pow_le_pow_left ((Nat.le_of_dvd hq hv).trans hqH) κ
        _ ≤ b ^ a := hH
        _ ≤ ((t ^ b.factorization t) ^ κ) ^ a := Nat.pow_le_pow_left (hc t hmem) a
        _ = (t ^ (b.factorization t * a)) ^ κ := by ring
    have h2 := (Nat.pow_le_pow_iff_left hκ).mp h1
    exact (Nat.pow_le_pow_iff_right ht.one_lt).mp h2
  have hvb : t ^ q.factorization t ∣ b ^ a := by
    have : t ^ (b.factorization t * a) ∣ b ^ a := by
      rw [pow_mul]; exact pow_dvd_pow_of_dvd (Nat.ordProj_dvd b t) a
    exact (pow_dvd_pow t hve).trans this
  have hvg : t ^ q.factorization t ∣ Nat.gcd q (b ^ a) := Nat.dvd_gcd hv hvb
  have hs : t ^ (q.factorization t + 1) ∣ q :=
    calc t ^ (q.factorization t + 1) = t ^ q.factorization t * t := pow_succ _ _
      _ ∣ Nat.gcd q (b ^ a) * (q / Nat.gcd q (b ^ a)) := mul_dvd_mul hvg htd
      _ = q := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  exact Nat.pow_succ_factorization_not_dvd hq.ne' ht hs

variable {p : Params} {b a q : ℕ}

/-- **Lemma N12.1** (`clear_comp`): the statement of `clear_dyadic` with the family membership replaced by the
component condition at exponent κ and `height ≤ b^a` by `height^κ ≤ b^a` (κ = 40 in the paper; κ = 1 gives
the prime-power case). -/
theorem clear_comp {κ : ℕ} (hb : 0 < b)
    (hc : ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ κ)
    (hq : 0 < q) (hm : q ≤ height p b) (hh : height p b ^ κ ≤ b ^ a) (r : ℤ) :
    ∃ θ ∈ spectrum p b, ∃ z : ℤ, (r:ℝ) * b ^ a / q = θ + z := by
  obtain ⟨g, d, hd, ⟨u, hu⟩, ho⟩ := clear_split hb hc hh hq hm
  have hp : 0 < d := by
    by_contra! h
    rw [show d = 0 by omega, mul_zero] at hd; omega
  have hg : 0 < g := by
    by_contra! h
    rw [show g = 0 by omega, zero_mul] at hd; omega
  let w := r * (u:ℤ)
  let j := (w % (d:ℤ)).toNat
  have hd' : 0 < (d:ℤ) := by exact_mod_cast hp
  have hn := Int.emod_nonneg w hd'.ne'
  have hj : j < d := (Int.toNat_lt hn).mpr (Int.emod_lt_of_pos _ hd')
  have hl : d ≤ height p b :=
    (Nat.le_mul_of_pos_left d hg).trans (hd ▸ hm)
  refine ⟨freq (rep d j), mem_image.mpr ⟨_, reduced_mem ho hj hl, rfl⟩, w / (d:ℤ), ?_⟩
  have eq : (j:ℤ) + d * (w / (d:ℤ)) = r * u := by
    rw [show (j:ℤ) = w % (d:ℤ) from Int.toNat_of_nonneg hn, Int.emod_add_mul_ediv]
  have hc' : (j:ℝ) + d * ↑(w / (d:ℤ)) = (r:ℝ) * u := by exact_mod_cast eq
  have hg0 : (g:ℝ) ≠ 0 := by exact_mod_cast hg.ne'
  have hd0 : (d:ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  rw [freq_rep hp, ← Nat.cast_pow, hu, hd]
  push_cast
  have e : (r:ℝ) * ((g:ℝ) * u) / ((g:ℝ) * d) = (r * u) / d := by
    rw [mul_left_comm, mul_div_mul_left _ _ hg0]
  rw [e, ← hc', add_div, mul_div_cancel_left₀ _ hd0]

/-- The prime-power case satisfies the component condition at κ = 1. -/
theorem pp_comp {P s : ℕ} (hP : P.Prime) :
    ∀ t ∈ (P ^ s).primeFactors, P ^ s ≤ (t ^ (P ^ s).factorization t) ^ 1 := by
  intro t ht
  have htp := Nat.prime_of_mem_primeFactors ht
  have htd := Nat.dvd_of_mem_primeFactors ht
  obtain rfl := (Nat.prime_dvd_prime_iff_eq htp hP).mp (htp.dvd_of_dvd_pow htd)
  rw [htp.factorization_pow, Finsupp.single_eq_same, pow_one]

/-- Regression: the statement of `clear_dyadic`, word for word, as the instance κ = 1 of `clear_comp`. -/
theorem clear_dyadic_of_comp (hf : b ∈ primePowFamily) (hq : 0 < q) (hm : q ≤ height p b)
    (hh : height p b ≤ b ^ a) (r : ℤ) :
    ∃ θ ∈ spectrum p b, ∃ z : ℤ, (r:ℝ) * b ^ a / q = θ + z := by
  obtain ⟨P, s, hP, rfl⟩ := family_primePow hf
  exact clear_comp (pow_pos hP.pos s) (pp_comp hP) hq hm (by rwa [pow_one]) r

end Niceness.SparseWork
