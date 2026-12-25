import R10Z1Lem5
import R10E2Odd
import R8SFinal
import R10E1Class
import R10E3Even
import R10E4Last
import R10O1Class
import R10O2CaseI
import R10O3CaseII

/-!
# Round 10, leg L15: F1 `even_ends`, F2 `odd_ends`, F3 `field32_of_ends`, and F4 `c12_32_R10`

F1, F2 and F4 were first proved here as `f1_even_ends_h`, `f2_odd_ends_h`, `c12_32_R10_h` with the frozen types
of E1, E3, E4, O1, O2, O3 as explicit hypotheses (rule 6). FINAL STEP (milestone M3): those six legs are DONE and
imported (E1 `R10E1Class`, E3 `R10E3Even`, E4 `R10E4Last`, O1 `R10O1Class`, O2 `R10O2CaseI`, O3 `R10O3CaseII`);
the frozen F1 `even_ends`, F2 `odd_ends` and F4 `c12_32_R10 : Field32` are at the end, with no hypothesis.

F3 (F's introduction): by [C12] (`Next.c12_0_holds`) `u + v = ⌈b/5⌉`, `K(a) ≥ u`, `J(c) ≥ v`. Each end is bounded:
`J(0) ≤ 1`, `J(m) ≤ 2`, `K(m) ≤ 7` (`not_JGe_zero`, `not_JGe_top`, `not_KGe_top` of `R8SFinal`, audit note N1), an
even digit `< Eeven P`, an odd one `< Eodd P`. Two even digits in `[1, m)` are excluded by Z1 (`v₂(4P) = 2` is
even; XII14 Corollary 4). Every other pair has `u + v < ⌈(4P + 1)/5⌉` (P odd: slack ≥ 10).
-/

namespace F12S.R10

open F12S

theorem f3_fac {e d : ℕ} (hd : Odd d) : (2 ^ e * d).factorization 2 = e := by
  have hd0 : d ≠ 0 := by rintro rfl; exact (Nat.not_even_iff_odd.2 hd) ⟨0, rfl⟩
  have hnd : ¬ 2 ∣ d := fun h => (Nat.not_even_iff_odd.2 hd) (even_iff_two_dvd.2 h)
  rw [Nat.factorization_mul (by positivity) hd0, Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hnd, add_zero]
  first
    | simp [Nat.Prime.factorization_self Nat.prime_two]
    | rw [Nat.Prime.factorization_pow Nat.prime_two]; simp
    | simp [Nat.factorization_pow]

theorem f3_JGe_mono {b x E E' : ℕ} (h : JGe b x E) (hE : E' ≤ E) : JGe b x E' := by
  obtain ⟨w, h1, h2, h3⟩ := h
  exact ⟨w, by omega, h2, h3⟩

/-- F3 `field32_of_ends` (F's introduction: XII14 Corollary 4 via Z1, [C12] via `Next.c12_0_holds`, the endpoint
ends via `R8SFinal`; the length count `(P/2 + 140) + (3P/10 − 150) < ⌈(4P + 1)/5⌉`) -/
theorem field32_of_ends (h : ∀ P, P.Prime → 4000000 ≤ P → EvenEnds P ∧ OddEnds P) : Field32 := by
  unfold Field32 NoTwoRun
  intro P hP hP4 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := hT
  obtain ⟨hEv, hOd⟩ := h P hP hP4
  have hPo : P % 2 = 1 := Nat.odd_iff.1 (hP.odd_of_ne_two (by omega))
  obtain ⟨hL, hJ, hK⟩ := Next.c12_0_holds (4 * P + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
  have hLw : Lw (4 * P + 1) = (4 * P + 5) / 5 := by unfold Lw cdiv; omega
  have hEe : Eeven P = (P + 1) / 2 + 140 := rfl
  have hEo : Eodd P = (3 * P + 9) / 10 - 150 := by unfold Eodd cdiv; omega
  -- the high end of `a`
  have hu' : u ≤ 7 ∨ (Even a ∧ a < 4 * P ∧ u < Eeven P) ∨ u < Eodd P := by
    rcases Nat.lt_or_ge a (4 * P) with ham | ham
    · by_cases hae : Even a
      · right; left
        refine ⟨hae, ham, ?_⟩
        by_contra hge; push_neg at hge
        exact (hEv a (by omega) ham hae).2 (F12S.R8.S.KGe_mono hK hge)
      · right; right
        by_contra hge; push_neg at hge
        exact (hOd a (by omega) ham hae).2 (F12S.R8.S.KGe_mono hK hge)
    · left
      have ham' : a = 4 * P := by omega
      rw [ham'] at hK
      by_contra hge; push_neg at hge
      exact F12S.R8.S.not_KGe_top (4 * P) u (by omega) (by omega) hK
  -- the low end of `c`
  have hv' : v ≤ 2 ∨ (Even c ∧ 1 ≤ c ∧ c < 4 * P ∧ v < Eeven P) ∨ v < Eodd P := by
    rcases Nat.eq_zero_or_pos c with hc0 | hc0
    · left
      rw [hc0] at hJ
      by_contra hge; push_neg at hge
      exact F12S.R8.S.not_JGe_zero (4 * P) v (by omega) (by omega) hJ
    rcases Nat.lt_or_ge c (4 * P) with hcm | hcm
    · by_cases hce : Even c
      · right; left
        refine ⟨hce, hc0, hcm, ?_⟩
        by_contra hge; push_neg at hge
        exact (hEv c hc0 hcm hce).1 (f3_JGe_mono hJ hge)
      · right; right
        by_contra hge; push_neg at hge
        exact (hOd c hc0 hcm hce).1 (f3_JGe_mono hJ hge)
    · left
      have hcm' : c = 4 * P := by omega
      rw [hcm'] at hJ
      by_contra hge; push_neg at hge
      exact F12S.R8.S.not_JGe_top (4 * P) v (by omega) (by omega) hJ
  -- two even digits in `[1, m)`: Z1 (XII14 Corollary 4)
  have hZ : ¬ (Even a ∧ Even c ∧ 1 ≤ c) := by
    rintro ⟨hae, hce, hc1⟩
    have h1 := xii2_lemma5 (m := 4 * P) (by omega) (dvd_mul_right 4 P) hu hv hac ha0 (by omega) ha hc hd hN
      hae hce
    have hPodd : Odd P := Nat.odd_iff.2 hPo
    rw [show 4 * P = 2 ^ 2 * P by ring, f3_fac hPodd] at h1
    exact absurd (Nat.odd_iff.1 h1) (by norm_num)
  rw [hLw] at hL
  rw [hEe, hEo] at hu' hv'
  rcases hu' with h1 | ⟨hae, -, h1⟩ | h1 <;> rcases hv' with h2 | ⟨hce, hc1, -, h2⟩ | h2
  all_goals first
    | omega
    | exact hZ ⟨hae, hce, hc1⟩

/-! ## Stage 1: F1, F2, F4 from the other legs' frozen types as explicit hypotheses -/

/-- F1 against the frozen types of E1, E3, E4 (E2 is `even_oddq`, proved) -/
theorem f1_even_ends_h
    (hE1 : ∀ {P x : ℕ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
        (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t)
    (hE3 : ∀ {P x q : ℕ} {a t : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      1 ≤ q → q ≤ 7 → Even q → t ≠ 0 → |t| ≤ 12 → Int.gcd a q = 1 →
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t →
      ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2))
    (hE4 : ∀ {P x : ℕ} {ε a : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      (ε = 1 ∨ ε = -1) → Odd a → ((x / 2 : ℕ) : ℤ) ^ 3 = P * a + ε → Even (x / 2) → False)
    {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : EvenEnds P := by
  intro x hx1 hxm hev
  by_contra hc
  have hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P) := by
    by_contra hn; exact hc (not_or.1 hn)
  obtain ⟨q, a, t, hq1, hq7, ht0, ht, hco, hrel⟩ := hE1 hP hP4 hx1 hxm hev hend
  by_cases hqe : Even q
  · obtain ⟨ε, a', hε, ha', hY, hh⟩ := hE3 hP hP4 hx1 hxm hev hend hq1 hq7 hqe ht0 ht hco hrel
    exact hE4 hP hP4 hx1 hxm hev hend hε ha' hY hh
  · exact even_oddq hP hP4 hx1 hxm hev hend hq1 hq7 hqe ht0 ht hco hrel

/-- F2 against the frozen types of O1, O2, O3 -/
theorem f2_odd_ends_h
    (hO1 : ∀ {P x : ℕ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
          (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
      (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ))
    (hO2 : ∀ {P x q : ℕ} {A τ : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) → Odd A → Int.gcd A q = 1 → Odd τ → |τ| ≤ 121 →
      (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ → False)
    (hO3 : ∀ {P x : ℕ} {A τ : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      Odd τ → |τ| ≤ 121 → (x : ℤ) ^ 3 = 4 * P * A + τ → False)
    {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : OddEnds P := by
  intro x hx1 hxm hod
  by_contra hc
  have hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P) := by
    by_contra hn; exact hc (not_or.1 hn)
  rcases hO1 hP hP4 hx1 hxm hod hend with ⟨q, A, τ, hq, hA, hco, hτ, hτ1, hrel⟩ | ⟨A, τ, hτ, hτ1, hrel⟩
  · exact hO2 hP hP4 hx1 hxm hod hend hq hA hco hτ hτ1 hrel
  · exact hO3 hP hP4 hx1 hxm hod hend hτ hτ1 hrel

/-- F4 against the six frozen types (stage 1); the hypothesis-free `c12_32_R10` follows when E1, E3, E4, O1–O3
are DONE -/
theorem c12_32_R10_h
    (hE1 : ∀ {P x : ℕ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
        (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t)
    (hE3 : ∀ {P x q : ℕ} {a t : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      1 ≤ q → q ≤ 7 → Even q → t ≠ 0 → |t| ≤ 12 → Int.gcd a q = 1 →
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t →
      ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2))
    (hE4 : ∀ {P x : ℕ} {ε a : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
      (JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) →
      (ε = 1 ∨ ε = -1) → Odd a → ((x / 2 : ℕ) : ℤ) ^ 3 = P * a + ε → Even (x / 2) → False)
    (hO1 : ∀ {P x : ℕ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
          (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
      (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ))
    (hO2 : ∀ {P x q : ℕ} {A τ : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) → Odd A → Int.gcd A q = 1 → Odd τ → |τ| ≤ 121 →
      (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ → False)
    (hO3 : ∀ {P x : ℕ} {A τ : ℤ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → ¬ Even x →
      (JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) →
      Odd τ → |τ| ≤ 121 → (x : ℤ) ^ 3 = 4 * P * A + τ → False) : Field32 :=
  field32_of_ends (fun _ hP hP4 =>
    ⟨f1_even_ends_h hE1 hE3 hE4 hP hP4, f2_odd_ends_h hO1 hO2 hO3 hP hP4⟩)

/-! ## Final step (M3): the frozen F1, F2, F4 with no hypothesis -/

/-- F1 `even_ends` (E1–E4) -/
theorem even_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : EvenEnds P :=
  f1_even_ends_h even_class even_evenq even_last hP hP4

/-- F2 `odd_ends` (O1–O3) -/
theorem odd_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : OddEnds P :=
  f2_odd_ends_h odd_class odd_caseI odd_caseII hP hP4

/-- F4: the field (proved here from F1–F3, no `sorry` of its own) -/
theorem c12_32_R10 : Field32 :=
  field32_of_ends (fun _ hP hP4 => ⟨even_ends hP hP4, odd_ends hP hP4⟩)

end F12S.R10
