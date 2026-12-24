import R11E6Top
import R11Z2Val
import F12S.Next.C0

/-!
# Round 11, leg L25: F1 `pair_shape` (EB's first paragraph; the last line of §1; XII2 Lemma 5)

By [C12] (`Next.c12_0_holds`) `u + v = L = ⌈b/5⌉`, `K(a) ≥ u`, `J(c) ≥ v`. The endpoint ends are tiny (`J(0) ≤ 1`,
`J(m) ≤ 2`, `K(m) ≤ 7`: `R8SFinal`), every other end is `< Etop P = P + 1030` (E6), so both digits lie in `[1, m)`
and each run is `≥ L − (P + 1029) ≥ E8 P` (exact: `171` to spare at worst). Odd digits have both ends `< E8 P`
(`odd_ends8`), so both digits are even. If both were `≡ 0 (mod 4)`, then `4 ∣ n` (the base is `≡ 1 (mod 4)`), so
`v₂(n) ≥ 2`, against Z2: `2·v₂(n) + 1 = v₂(8P) = 3`.
`odd_ends8` (leg L15b, builder 1) enters as the explicit hypothesis `l20_O` (its frozen type) in `l25_main`, and is
discharged by `odd_ends8` (L15b DONE, imported through `R11E6Top`) in `pair_shape`.
Helpers carry the prefix `l25_`.
-/

namespace F12S.R11

open F12S F12S.R8.S Niceness

/-- F1 against the frozen type of `odd_ends8` -/
theorem l25_main (hO : l20_O) {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hac : a ≠ c) (ha0 : a ≠ 0) (ha : a < 8 * P + 1) (hc : c < 8 * P + 1)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n) :
    PairShape P u v a c := by
  have hPo : P % 2 = 1 := Nat.odd_iff.1 (hP.odd_of_ne_two (by omega))
  obtain ⟨hL, hJ, hK⟩ := Next.c12_0_holds (8 * P + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
  have hLw : Lw (8 * P + 1) = (8 * P + 5) / 5 := by unfold Lw cdiv; omega
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have hEt : Etop P = P + 1030 := rfl
  have hTop := l20_main hO hP hP2
  have hOdd := hO hP hP2
  -- the high end of `a`
  have hu' : (1 ≤ a ∧ a < 8 * P ∧ u < Etop P) ∨ (a = 8 * P ∧ u ≤ 7) := by
    rcases Nat.lt_or_ge a (8 * P) with ham | ham
    · left
      refine ⟨by omega, ham, ?_⟩
      by_contra hge
      push Not at hge
      exact (hTop a (by omega) ham).2 (KGe_mono hK hge)
    · right
      have ham' : a = 8 * P := by omega
      refine ⟨ham', ?_⟩
      rw [ham'] at hK
      by_contra hge
      push Not at hge
      exact not_KGe_top (8 * P) u (by omega) (by omega) hK
  -- the low end of `c`
  have hv' : (1 ≤ c ∧ c < 8 * P ∧ v < Etop P) ∨ v ≤ 2 := by
    rcases Nat.eq_zero_or_pos c with hc0 | hc0
    · right
      rw [hc0] at hJ
      by_contra hge
      push Not at hge
      exact not_JGe_zero (8 * P) v (by omega) (by omega) hJ
    rcases Nat.lt_or_ge c (8 * P) with hcm | hcm
    · left
      refine ⟨hc0, hcm, ?_⟩
      by_contra hge
      push Not at hge
      exact (hTop c hc0 hcm).1 (JGe_mono hJ hge)
    · right
      have hcm' : c = 8 * P := by omega
      rw [hcm'] at hJ
      by_contra hge
      push Not at hge
      exact not_JGe_top (8 * P) v (by omega) (by omega) hJ
  have hL' := hL
  rw [hLw] at hL'
  obtain ⟨ha1, ham, hut⟩ : 1 ≤ a ∧ a < 8 * P ∧ u < Etop P := by
    rcases hu' with h | h
    · exact h
    · exfalso
      rcases hv' with h' | h' <;> omega
  obtain ⟨hc1, hcm, hvt⟩ : 1 ≤ c ∧ c < 8 * P ∧ v < Etop P := by
    rcases hv' with h | h
    · exact h
    · exfalso
      omega
  have huE : E8 P ≤ u := by omega
  have hvE : E8 P ≤ v := by omega
  -- both digits even
  have hae : Even a := by
    by_contra hodd
    exact (hOdd a ha1 ham hodd).2 (KGe_mono hK huE)
  have hce : Even c := by
    by_contra hodd
    exact (hOdd c hc1 hcm hodd).1 (JGe_mono hJ hvE)
  -- not both `≡ 0 (mod 4)`
  have h4 : ¬ (4 ∣ a ∧ 4 ∣ c) := by
    rintro ⟨h4a, h4c⟩
    have hz := xii2_lemma5_val (m := 8 * P) (by omega) (dvd_mul_of_dvd_left (by norm_num) P) hu hv hd hN hae hce
    have h8 : (8 * P).factorization 2 = 3 := by
      have hPodd : Odd P := Nat.odd_iff.2 hPo
      rw [show 8 * P = 2 ^ 3 * P by ring, F12S.R10.z1_fac hPodd]
    have hn4 : 4 ∣ n := by
      have hs := Nat.modEq_digits_sum 4 (8 * P + 1) (by omega) n
      rw [hd, List.sum_append, List.sum_replicate, List.sum_replicate, smul_eq_mul, smul_eq_mul] at hs
      have hdv : 4 ∣ v * c + u * a := dvd_add (dvd_mul_of_dvd_right h4c v) (dvd_mul_of_dvd_right h4a u)
      have h0 : (v * c + u * a) % 4 = 0 := Nat.mod_eq_zero_of_dvd hdv
      unfold Nat.ModEq at hs
      exact Nat.dvd_of_mod_eq_zero (by rw [hs]; exact h0)
    have hn0 : n ≠ 0 := by
      rintro rfl
      rw [Nat.digits_zero] at hd
      have := congrArg List.length hd
      simp at this <;> omega
    have hfac : 2 ≤ n.factorization 2 :=
      (Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two hn0).1 (by norm_num; exact hn4)
    omega
  exact ⟨ha1, ham, hc1, hcm, hac, hae, hce, hL, huE, hvE, hut, hvt, h4, hJ, hK⟩

/-- **F1** `pair_shape` (EB's first paragraph and the last line of §1; XII2 Lemma 5 for "not both ≡ 0 mod 4") -/
theorem pair_shape {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (ha : a < 8 * P + 1) (hc : c < 8 * P + 1)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n) :
    PairShape P u v a c :=
  l25_main odd_ends8 hP hP2 hu hv hac ha0 ha hc hd hN

end F12S.R11
