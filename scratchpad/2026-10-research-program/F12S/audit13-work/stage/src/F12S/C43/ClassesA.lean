import F12S.C43.ExclH
import F12S.C43.ExclI
import F12S.C43.StepsS1

/-!
# C43 C1–C5: classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49) (owner L0-C)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
Statements as in the skeleton. Each class: S1 `steps12` (with the bound `hb` named at the call), then XII16 §6
Steps 3–5. Exclusions used: C1 heavy X2 `excl_H` (D = p₁); C2 heavy A odd `excl_IV_odd_gen` (D = 1), A even
`excl_IV_even_gen` (D = p₁) (the forms of Lemma 8(c) with N₁ of any parity, proved beside X4/X5 by their owners);
C3 `four16_odd`; C4 none; C5 odd m X3 `excl_both` (D = 1), heavy X2 `excl_H` (D = p₁). Helpers carry `ca_`.
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## Helpers -/

theorem ca_le_fact {m p k : ℕ} (hp : p.Prime) (hm : m ≠ 0) (h : p ^ k ∣ m) : k ≤ m.factorization p :=
  (hp.pow_dvd_iff_le_factorization hm).mp h

theorem ca_lt_fact {m p k : ℕ} (hp : p.Prime) (hm : m ≠ 0) (h : ¬ p ^ k ∣ m) : m.factorization p < k := by
  by_contra hc
  exact h ((hp.pow_dvd_iff_le_factorization hm).mpr (by omega))

theorem ca_v2_ne_one {m : ℕ} (hm : m ≠ 0) (hA : m % 4 ≠ 2) : m.factorization 2 ≠ 1 := by
  intro h
  have a : 2 ∣ m := by
    have := (Nat.prime_two.pow_dvd_iff_le_factorization hm).mpr (show 1 ≤ m.factorization 2 by omega)
    simpa using this
  have b : ¬ 4 ∣ m := fun h4 => by
    have := ca_le_fact Nat.prime_two hm (show 2 ^ 2 ∣ m by simpa using h4)
    omega
  omega

/-- g = p prime: v_p(m) = 1 (XII16 Step 0) -/
theorem ca_sq_free {m x p : ℕ} (hp : p.Prime) (hg : gN m x = p) : ¬ p ^ 2 ∣ m := by
  intro h
  have hgd : Nat.gcd m (x ^ 2) = p := hg
  have hpx2 : p ∣ x ^ 2 := by rw [← hgd]; exact Nat.gcd_dvd_right _ _
  have hpx : p ∣ x := hp.dvd_of_dvd_pow hpx2
  have h2 := Nat.dvd_gcd h (pow_dvd_pow_of_dvd hpx 2)
  rw [hgd] at h2
  have := Nat.le_of_dvd hp.pos h2
  have := hp.two_le
  nlinarith

theorem ca_cop {H p : ℕ} (hp : p.Prime) (h : ¬ p ∣ H) : Nat.Coprime H p :=
  Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr h)

theorem ca_pi3 (m : ℕ) : piPart 3 m = 2 ^ m.factorization 2 * 3 ^ m.factorization 3 := by
  simp [piPart]

theorem ca_pi4 (m : ℕ) : piPart 4 m = 2 ^ m.factorization 2 := by
  simp [piPart]

theorem ca_pi7 (m : ℕ) : piPart 7 m = 2 ^ m.factorization 2 * 7 ^ m.factorization 7 := by
  simp [piPart]

theorem ca_pow_small {a B j : ℕ} (k : ℕ) (h : 2 ^ a * k ≤ B) (_hk : 1 ≤ k) (hB : B < 2 ^ (j + 1) * k) :
    a ≤ j := by
  by_contra hc
  have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show j + 1 ≤ a by omega)
  have := Nat.mul_le_mul_right k this
  omega

theorem ca_pow_big {a : ℕ} (k : ℕ) (j : ℕ) (h : 110 ≤ 2 ^ a * k) (hB : 2 ^ j * k < 110) : j + 1 ≤ a := by
  by_contra hc
  have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show a ≤ j by omega)
  have := Nat.mul_le_mul_right k this
  omega

/-- the least prime factor of an odd cofactor H > 1 -/
theorem ca_minFac {H : ℕ} (hH1 : H ≠ 1) (h2 : ¬ 2 ∣ H) :
    ∃ p H', p.Prime ∧ H = p * H' ∧ ¬ 2 ∣ p ∧ 3 ≤ p ∧ p ≤ H := by
  have hH0 : H ≠ 0 := by rintro rfl; exact h2 (dvd_zero 2)
  have hp : H.minFac.Prime := Nat.minFac_prime hH1
  obtain ⟨H', hH'⟩ : H.minFac ∣ H := Nat.minFac_dvd H
  have hp2 : ¬ 2 ∣ H.minFac := fun h => h2 (h.trans (Nat.minFac_dvd H))
  have := hp.two_le
  exact ⟨H.minFac, H', hp, hH', hp2, by omega, Nat.minFac_le (by omega)⟩

/-! ## 3a. Classes C1–C5 (XII16 §6) -/

/-- (3; 1; 9): S = 3·2^a with v₃(m) = 1. S ≤ 10 → S = 3 (S = 6 has m ≡ 2 mod 4) → 3P; heavy (H ≤ 449):
H = 1 → 3·2^a, H > 1 → X2 with D = p₁ ≥ 5, N₀ = m/(3p₁) -/
theorem c391 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 3 1 9) : IsGP 3 m ∨ IsGPow2 3 m := by
  have hS := steps12 (u := 3) (hb := 449) (by simp [ElevenT]) rfl (by norm_num) h
  obtain ⟨hm, hA, h1, hx, hR, -, hL, hg, rfl, hT⟩ := h
  have hm0 : m ≠ 0 := by omega
  obtain ⟨e, he, hR'⟩ := s1_rel (u := 3) hR hg (by rw [hT])
  have h9 : ¬ 3 ^ 2 ∣ m := ca_sq_free Nat.prime_three hg
  have hv3 : m.factorization 3 = 1 :=
    le_antisymm (by have := ca_lt_fact Nat.prime_three hm0 h9; omega)
      (ca_le_fact Nat.prime_three hm0 (by simpa using s1_gdvd hg))
  have hv2 : m.factorization 2 ≠ 1 := ca_v2_ne_one hm0 hA.2
  have hSH := piPart_mul 3 m
  have h2H : ¬ 2 ∣ m / piPart 3 m := piPart_ndvd hm0 Nat.prime_two (two_dvd_piPart 3 m)
  have h3H : ¬ 3 ∣ m / piPart 3 m := piPart_ndvd hm0 Nat.prime_three (three_dvd_piPart (Or.inl rfl))
  generalize m / piPart 3 m = H at hS hSH h2H h3H
  rw [ca_pi3, hv3, pow_one] at hS hSH
  generalize m.factorization 2 = a at hS hSH hv2
  rcases hS with ⟨hS, hP⟩ | ⟨hS, hHb⟩
  · left
    have ha : a ≤ 1 := ca_pow_small (j := 1) 3 hS (by norm_num) (by norm_num)
    have ha0 : a = 0 := by omega
    subst ha0
    exact ⟨H, hP, by rw [← hSH]; ring⟩
  · right
    by_cases hH1 : H = 1
    · exact ⟨a, by rw [← hSH, hH1]; ring⟩
    · exfalso
      obtain ⟨p, H', hp, hH', hp2, hp3, hpH⟩ := ca_minFac hH1 h2H
      have hp3' : ¬ 3 ∣ p := fun h3 => h3H (h3.trans ⟨H', hH'⟩)
      have hp5 : 5 ≤ p := by
        have : p ≠ 4 := by rintro rfl; exact hp2 (by norm_num)
        have : p ≠ 3 := by rintro rfl; exact hp3' dvd_rfl
        omega
      have hmD : m = 3 * p * (2 ^ a * H') := by rw [← hSH, hH']; ring
      generalize 2 ^ a * H' = N at hmD
      have hN3 : ¬ 3 ∣ N := by
        rintro ⟨k, rfl⟩; apply h9; rw [hmD]; exact ⟨p * k, by ring⟩
      have hpb : p ≤ 449 := by omega
      have hNb : 7000000 ≤ N := by nlinarith [Nat.mul_le_mul_right N hpb]
      exact excl_H m x 1 3 p N 3 A e (by omega) h1 hx he le_rfl hmD (by omega) (by norm_num) (by norm_num)
        hR' (by omega) (ca_cop Nat.prime_three hN3) (by omega)
        (by nlinarith [Nat.mul_le_mul_right N hp5]) hL

/-- (4; 1; 8): S = 2^a, a ≥ 2. S ≤ 10 → 4P, 8P; heavy (a ≥ 7, H ≤ 241): H = 1 → 2^a; otherwise A odd →
`excl_IV_odd_gen` with D = 1, N₁ = m/16; A even → `excl_IV_even_gen` with D = p₁, N₁ = m/(16p₁) -/
theorem c418 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 1 8) : IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m := by
  have hS := steps12 (u := 2) (hb := 241) (by simp [ElevenT]) rfl (by norm_num) h
  obtain ⟨hm, hA, h1, hx, hR, -, hL, hg, rfl, hT⟩ := h
  have hm0 : m ≠ 0 := by omega
  obtain ⟨e, he, hR'⟩ := s1_rel (u := 2) hR hg (by rw [hT])
  have hv2 : 2 ≤ m.factorization 2 := ca_le_fact Nat.prime_two hm0 (by simpa using s1_gdvd hg)
  have hSH := piPart_mul 4 m
  have h2H : ¬ 2 ∣ m / piPart 4 m := piPart_ndvd hm0 Nat.prime_two (two_dvd_piPart 4 m)
  generalize m / piPart 4 m = H at hS hSH h2H
  rw [ca_pi4] at hS hSH
  generalize m.factorization 2 = a at hS hSH hv2
  rcases hS with ⟨hS, hP⟩ | ⟨hS, hHb⟩
  · have ha : a ≤ 3 := ca_pow_small (j := 3) 1 (by simpa using hS) (by norm_num) (by norm_num)
    interval_cases a
    · exact Or.inl ⟨H, hP, by rw [← hSH]; ring⟩
    · exact Or.inr (Or.inl ⟨H, hP, by rw [← hSH]; ring⟩)
  · have ha : 7 ≤ a := ca_pow_big (j := 6) 1 (by simpa using hS) (by norm_num)
    obtain ⟨b, rfl⟩ : ∃ b, a = b + 7 := ⟨a - 7, by omega⟩
    by_cases hH1 : H = 1
    · exact Or.inr (Or.inr ⟨b + 7, by rw [← hSH, hH1]; ring⟩)
    · exfalso
      rcases Int.emod_two_eq_zero_or_one A with hAe | hAo
      · obtain ⟨p, H', hp, hH', hp2, hp3, hpH⟩ := ca_minFac hH1 h2H
        have hmD : m = 4 * p * (4 * (2 ^ b * 8 * H')) := by rw [← hSH, hH']; ring
        generalize 2 ^ b * 8 * H' = N at hmD
        have hpb : p ≤ 241 := by omega
        have hNb : 2000000 ≤ N := by nlinarith [Nat.mul_le_mul_right N hpb]
        exact excl_IV_even_gen m x 1 4 p N 2 A e (by omega) h1 hx he le_rfl hmD (by omega) (by norm_num)
          (by norm_num) hR' hAe (by omega) (by norm_num) (by omega)
          (by nlinarith [Nat.mul_le_mul_right N hp3]) hL
      · have hmD : m = 4 * 1 * (4 * (2 ^ b * 8 * H)) := by rw [← hSH]; ring
        generalize 2 ^ b * 8 * H = N at hmD
        exact excl_IV_odd_gen m x 1 4 1 N 2 A e (by omega) h1 hx he le_rfl hmD (by norm_num) (by norm_num)
          (by norm_num) hR' hAo (by norm_num) (by omega) (by omega) hL

/-- (4; 1; 16): v₂(m) = 2 (`four16_odd`), so S = 4 and m = 4P -/
theorem c4116 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 1 16) : IsGP 4 m := by
  have hS := steps12 (u := 4) (hb := 721) (by simp [ElevenT]) rfl (by norm_num) h
  obtain ⟨hm, hA, h1, hx, hR, -, hL, hg, rfl, hT⟩ := h
  have hm0 : m ≠ 0 := by omega
  obtain ⟨e, he, hR'⟩ := s1_rel (u := 4) hR hg (by rw [hT])
  have h8 : ¬ 8 ∣ m := F12S.C57.four16_odd A e hg he (by push_cast at hR'; linear_combination hR')
  have hv2 : m.factorization 2 = 2 :=
    le_antisymm (by have := ca_lt_fact Nat.prime_two hm0 (show ¬ 2 ^ 3 ∣ m by simpa using h8); omega)
      (ca_le_fact Nat.prime_two hm0 (by simpa using s1_gdvd hg))
  have hSH := piPart_mul 4 m
  generalize m / piPart 4 m = H at hS hSH
  rw [ca_pi4, hv2] at hS hSH
  rcases hS with ⟨-, hP⟩ | ⟨hS, -⟩
  · exact ⟨H, hP, by rw [← hSH]; ring⟩
  · norm_num at hS

/-- (4; 2; 16): S = 2^a, a ≥ 2. S ≤ 10 → 4P, 8P; heavy: a ≥ 7, H odd, H ≤ 2177 (S1 alone) -/
theorem c4216 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 2 16) :
    IsGP 4 m ∨ IsGP 8 m ∨ ∃ e H, 4 ≤ e ∧ H % 2 = 1 ∧ H ≤ 2177 ∧ m = 2 ^ e * H := by
  have hS := steps12 (u := 4) (hb := 2177) (by simp [ElevenT]) rfl (by norm_num) h
  obtain ⟨hm, -, -, -, -, -, -, hg, -, -⟩ := h
  have hm0 : m ≠ 0 := by omega
  have hv2 : 2 ≤ m.factorization 2 := ca_le_fact Nat.prime_two hm0 (by simpa using s1_gdvd hg)
  have hSH := piPart_mul 4 m
  have h2H : ¬ 2 ∣ m / piPart 4 m := piPart_ndvd hm0 Nat.prime_two (two_dvd_piPart 4 m)
  generalize m / piPart 4 m = H at hS hSH h2H
  rw [ca_pi4] at hS hSH
  generalize m.factorization 2 = a at hS hSH hv2
  rcases hS with ⟨hS, hP⟩ | ⟨hS, hHb⟩
  · have ha : a ≤ 3 := ca_pow_small (j := 3) 1 (by simpa using hS) (by norm_num) (by norm_num)
    interval_cases a
    · exact Or.inl ⟨H, hP, by rw [← hSH]; ring⟩
    · exact Or.inr (Or.inl ⟨H, hP, by rw [← hSH]; ring⟩)
  · have ha : 7 ≤ a := ca_pow_big (j := 6) 1 (by simpa using hS) (by norm_num)
    exact Or.inr (Or.inr ⟨a, H, by omega, by omega, hHb, hSH.symm⟩)

/-- (7; 1; 49): S = 7·2^a with v₇(m) = 1. S ≤ 10 → m = 7H odd → X3 with D = 1; heavy (H ≤ 1921): H = 1 →
7·2^a, H > 1 → X2 with D = p₁, N₀ = m/(7p₁) -/
theorem c7 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 7 1 49) : IsGPow2 7 m := by
  have hS := steps12 (u := 7) (hb := 1921) (by simp [ElevenT]) rfl (by norm_num) h
  obtain ⟨hm, hA, h1, hx, hR, -, hL, hg, rfl, hT⟩ := h
  have hm0 : m ≠ 0 := by omega
  have hp7 : (7 : ℕ).Prime := by norm_num
  obtain ⟨e, he, hR'⟩ := s1_rel (u := 7) hR hg (by rw [hT])
  have h49 : ¬ 7 ^ 2 ∣ m := ca_sq_free hp7 hg
  have hv7 : m.factorization 7 = 1 :=
    le_antisymm (by have := ca_lt_fact hp7 hm0 h49; omega)
      (ca_le_fact hp7 hm0 (by simpa using s1_gdvd hg))
  have hSH := piPart_mul 7 m
  have h2H : ¬ 2 ∣ m / piPart 7 m := piPart_ndvd hm0 Nat.prime_two (two_dvd_piPart 7 m)
  have h7H : ¬ 7 ∣ m / piPart 7 m := piPart_ndvd hm0 hp7 (seven_dvd_piPart rfl)
  generalize m / piPart 7 m = H at hS hSH h2H h7H
  rw [ca_pi7, hv7, pow_one] at hS hSH
  generalize m.factorization 2 = a at hS hSH
  rcases hS with ⟨hS, -⟩ | ⟨hS, hHb⟩
  · exfalso
    have ha : a ≤ 0 := ca_pow_small (j := 0) 7 hS (by norm_num) (by norm_num)
    have ha0 : a = 0 := by omega
    subst ha0
    have hmD : m = 7 * 1 * H := by rw [← hSH]; ring
    have hcop : Nat.Coprime H (2 * 7) :=
      Nat.coprime_mul_iff_right.mpr ⟨ca_cop Nat.prime_two h2H, ca_cop hp7 h7H⟩
    exact excl_both m x 1 7 1 H 7 A e (by omega) h1 hx he le_rfl hmD (by norm_num) (by norm_num)
      (by norm_num) hR' (by norm_num) hcop (by omega) (by omega) hL
  · by_cases hH1 : H = 1
    · exact ⟨a, by rw [← hSH, hH1]; ring⟩
    · exfalso
      obtain ⟨p, H', hp, hH', hp2, hp3, hpH⟩ := ca_minFac hH1 h2H
      have hmD : m = 7 * p * (2 ^ a * H') := by rw [← hSH, hH']; ring
      generalize 2 ^ a * H' = N at hmD
      have hN7 : ¬ 7 ∣ N := by
        rintro ⟨k, rfl⟩; apply h49; rw [hmD]; exact ⟨p * k, by ring⟩
      have hpb : p ≤ 1921 := by omega
      have hNb : 700000 ≤ N := by nlinarith [Nat.mul_le_mul_right N hpb]
      exact excl_H m x 1 7 p N 7 A e (by omega) h1 hx he le_rfl hmD (by omega) (by norm_num) (by norm_num)
        hR' (by omega) (ca_cop hp7 hN7) (by omega)
        (by nlinarith [Nat.mul_le_mul_right N hp3]) hL

end F12S.C43
