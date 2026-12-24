import F12S.C43.ExclH
import F12S.C43.ExclI
import F12S.C43.StepsS1

/-!
# C43 C6–C10: classes (8;1;64), (9;1;27)/(9;3;27), (9;1;54), (9;2;27), (9;2;54) (owner L0-D)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
XII16 §6 Steps 0, 2–5 with Proposition L′'s constants: Step 4 (D = 1) by X3 `excl_both`, Step 5 by X2 `excl_H`
(D = p₁ or D = 3^(f−2)) and B′(iv) (D = 3^(f−2)), Steps 1–2 by S1 `steps12`.
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 3b.0 Arithmetic helpers -/

theorem tau_split {τ : ℤ} {T : ℕ} (h : τ.natAbs = T) : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ τ = e * T := by
  rcases Int.natAbs_eq τ with h' | h' <;> rw [h] at h'
  · exact ⟨1, Or.inl rfl, by rw [h']; ring⟩
  · exact ⟨-1, Or.inr rfl, by rw [h']; ring⟩

theorem decomp6 {m : ℕ} (hm : m ≠ 0) : ∃ e f H, ¬ 2 ∣ H ∧ ¬ 3 ∣ H ∧ m = 2 ^ e * 3 ^ f * H := by
  obtain ⟨e, m1, h2, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hm 2 (by norm_num)
  have hm1 : m1 ≠ 0 := by rintro rfl; exact h2 (dvd_zero 2)
  obtain ⟨f, H, h3, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hm1 3 (by norm_num)
  exact ⟨e, f, H, fun h => h2 (Dvd.dvd.mul_left h _), h3, by ring⟩

theorem cop2 {H : ℕ} (h2 : ¬ 2 ∣ H) : Nat.Coprime H 2 :=
  ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 h2).symm

theorem cop3 {H : ℕ} (h3 : ¬ 3 ∣ H) : Nat.Coprime H 3 :=
  ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).2 h3).symm

theorem cop6 {H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) : Nat.Coprime H (2 * 3) :=
  Nat.Coprime.mul_right (cop2 h2) (cop3 h3)

theorem cop12 {H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) : Nat.Coprime H (2 * 6) :=
  Nat.Coprime.mul_right (cop2 h2) (Nat.Coprime.mul_right (cop2 h2) (cop3 h3))

theorem not3W {e H : ℕ} (h3 : ¬ 3 ∣ H) : ¬ 3 ∣ 2 ^ e * H := by
  intro h
  rcases (Nat.Prime.dvd_mul Nat.prime_three).1 h with h | h
  · have := Nat.Prime.dvd_of_dvd_pow Nat.prime_three h; norm_num at this
  · exact h3 h

theorem odd3pow (j : ℕ) : 3 ^ j % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide))

theorem fact23 {e f H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) :
    (2 ^ e * 3 ^ f * H).factorization 2 = e ∧ (2 ^ e * 3 ^ f * H).factorization 3 = f := by
  have hH0 : H ≠ 0 := by rintro rfl; exact h2 (dvd_zero 2)
  rw [Nat.factorization_mul (by positivity) hH0, Nat.factorization_mul (by positivity) (by positivity),
    Nat.Prime.factorization_pow Nat.prime_two, Nat.Prime.factorization_pow Nat.prime_three]
  simp [Nat.factorization_eq_zero_of_not_dvd h2, Nat.factorization_eq_zero_of_not_dvd h3]

/-- the Π-part for g = 9 is 2^e·3^f, and H = m/S -/
theorem piPart9 {e f H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) :
    piPart 9 (2 ^ e * 3 ^ f * H) = 2 ^ e * 3 ^ f ∧
      (2 ^ e * 3 ^ f * H) / piPart 9 (2 ^ e * 3 ^ f * H) = H := by
  obtain ⟨a, b⟩ := fact23 (e := e) (f := f) h2 h3
  have hp : piPart 9 (2 ^ e * 3 ^ f * H) = 2 ^ e * 3 ^ f := by
    unfold piPart; rw [a, b]; simp
  refine ⟨hp, ?_⟩
  rw [hp]; exact Nat.mul_div_cancel_left H (by positivity)

/-- Step 0: g = 9 forces v₃(m) ≥ 2 -/
theorem f_ge2 {e f H : ℕ} (h3 : ¬ 3 ∣ H) (h9 : 9 ∣ 2 ^ e * 3 ^ f * H) : 2 ≤ f := by
  by_contra hf; push Not at hf
  have hc : Nat.Coprime 9 (2 ^ e) := Nat.Coprime.pow_right _ (by norm_num)
  have hcH : Nat.Coprime 9 H := by
    have := Nat.Coprime.pow_left 2 (cop3 h3).symm
    simpa using this
  have h' : 9 ∣ 2 ^ e * (3 ^ f * H) := by rwa [mul_assoc] at h9
  have h'' : 9 ∣ 3 ^ f := hcH.dvd_of_dvd_mul_right (hc.dvd_of_dvd_mul_left h')
  interval_cases f <;> norm_num at h''

/-- m ≢ 2 (mod 4) forces v₂(m) ≠ 1 -/
theorem e_ne1 {e f H : ℕ} (h2 : ¬ 2 ∣ H) (hA : (2 ^ e * 3 ^ f * H) % 4 ≠ 2) : e ≠ 1 := by
  rintro rfl
  apply hA
  have : Odd (3 ^ f * H) := Odd.mul (Odd.pow (by decide)) (Nat.odd_iff.mpr (by omega))
  obtain ⟨k, hk⟩ := this
  rw [pow_one, mul_assoc, hk]; omega

theorem nine_dvd {m x : ℕ} (hg : gN m x = 9) : 9 ∣ m := by
  have := Nat.gcd_dvd_left m (x ^ 2); unfold gN at hg; rwa [hg] at this

/-- f ≥ 2 and 2^e·3^f ≤ 10 force (e, f) = (0, 2) -/
theorem small_S {e f : ℕ} (hf : 2 ≤ f) (hs : 2 ^ e * 3 ^ f ≤ 10) : e = 0 ∧ f = 2 := by
  have h9 : 9 ≤ 3 ^ f := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hf)
  have h1 : 1 ≤ 2 ^ e := Nat.one_le_two_pow
  constructor
  · by_contra he
    have : 2 ≤ 2 ^ e := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (Nat.one_le_iff_ne_zero.2 he))
    nlinarith
  · by_contra hf'
    have : 27 ≤ 3 ^ f := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (by omega : 3 ≤ f))
    nlinarith

/-- 110 ≤ 3^f forces f ≥ 3 -/
theorem f_ge3 {f : ℕ} (hs : 110 ≤ 3 ^ f) : 3 ≤ f := by
  by_contra h; push Not at h
  have : 3 ^ f ≤ 3 ^ 2 := Nat.pow_le_pow_right (by norm_num) (by omega)
  omega

/-! ## 3b.1 The window inequalities (exact integers; hint (D − D₀)(H − H₀) ≥ 0 in product form) -/

theorem win_H_p {Q p N : ℕ} (hQ : Q ≤ 3) (hp : 3 ≤ p) (hp' : p ≤ 2688) (hN : 400000 ≤ N) :
    500 * (N + 3 * (2 * 3 + 1) * Q * p + 1) < 49 * (9 * p * N) := by
  have a : Q * p ≤ 3 * 2688 := Nat.mul_le_mul hQ hp'
  have b : 3 * N ≤ p * N := Nat.mul_le_mul_right _ hp
  nlinarith

theorem win_H_3 {Q t W : ℕ} (hQ : Q ≤ 3) (ht : 3 ≤ t) (hW : 2689 ≤ W) :
    500 * (W + 3 * (2 * 3 + 1) * Q * t + 1) < 49 * (9 * t * W) := by
  have a : Q * t ≤ 3 * t := Nat.mul_le_mul_right _ hQ
  have b : 3 * W ≤ t * W := Nat.mul_le_mul_right _ ht
  have c : t * 2689 ≤ t * W := Nat.mul_le_mul_left _ hW
  nlinarith

theorem win_IV_odd {Q t N : ℕ} (hQ : Q ≤ 2) (ht : 1 ≤ t) (hN : 10561 ≤ 4 * N) :
    500 * (N + 6 * (4 * 6 + 1) * Q * t + 1) < 49 * (9 * t * (4 * N)) := by
  have a : Q * t ≤ 2 * t := Nat.mul_le_mul_right _ hQ
  have b : 1 * N ≤ t * N := Nat.mul_le_mul_right _ ht
  have c : t * 2641 ≤ t * N := Nat.mul_le_mul_left _ (by omega)
  nlinarith

theorem win_IV_even {t N : ℕ} (ht : 1 ≤ t) (hN : 10561 ≤ 4 * N) :
    500 * (2 * N + 3 * (2 * 6 + 1) * 1 * t + 1) < 49 * (9 * t * (4 * N)) := by
  have b : 1 * N ≤ t * N := Nat.mul_le_mul_right _ ht
  have c : t * 2641 ≤ t * N := Nat.mul_le_mul_left _ (by omega)
  nlinarith

/-! ## 3b.2 B′(iv) with N₀ = 2^n·N₁′, n ≥ 2 (Lemma 8(c) as written): the form the classes with |τ| = 54 need.
X4 `excl_IV_odd` and X5 `excl_IV_even` as frozen take N₁ prime to 2u, i.e. n = 2 only; these are the same
statements with `hcop : Nat.Coprime N₁ (u / 2)` (= gcd(N₀, 2u) = 4 and gcd(N₀, u) = 2 when u ≡ 2 mod 4). -/

/-- X4 with N₁ = N₀/4 any integer prime to u/2 (Lemma 8(c), A odd) -/
def X4gen : Prop := ∀ (m x Q g D N₁ u : ℕ) (A e : ℤ), 16000000 < m → 1 ≤ x → x < m →
    (e = 1 ∨ e = -1) → 1 ≤ Q → m = g * D * (4 * N₁) → 0 < D → 0 < g →
    u % 4 = 2 → (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u → A % 2 = 1 →
    Nat.Coprime N₁ (u / 2) → 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁ →
    500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m → ¬ Long (m + 1) x

/-- X5 with N₁ = N₀/4 any integer prime to u/2 (Lemma 8(c), A even, Q·D odd) -/
def X5gen : Prop := ∀ (m x Q g D N₁ u : ℕ) (A e : ℤ), 16000000 < m → 1 ≤ x → x < m →
    (e = 1 ∨ e = -1) → 1 ≤ Q → m = g * D * (4 * N₁) → 0 < D → 0 < g →
    u % 4 = 2 → (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u → A % 2 = 0 →
    (Q * D) % 2 = 1 → Nat.Coprime N₁ (u / 2) → 2 * (2 * u + 3) ^ 2 ≤ 4 * N₁ →
    500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m → ¬ Long (m + 1) x

/-! ## 3b.3 Classes C6–C10 (XII16 §6) -/

/-- (8; 1; 64): never (Step 4, both types with D = 1) -/
theorem c8 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 8 1 64) : False := by
  obtain ⟨hm, hAdm, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩ := h
  subst hQ
  obtain ⟨s, hs, hτ⟩ := tau_split hT
  unfold Rel at hR; rw [hg, hτ] at hR
  unfold gN at hg
  have h8 : 8 ∣ m := by have := Nat.gcd_dvd_left m (x ^ 2); rwa [hg] at this
  have h8x : 8 ∣ x ^ 2 := by have := Nat.gcd_dvd_right m (x ^ 2); rwa [hg] at this
  obtain ⟨N₀, rfl⟩ := h8
  have hodd : ¬ 2 ∣ N₀ := by
    rintro ⟨k, rfl⟩
    have h2x : 2 ∣ x := Nat.Prime.dvd_of_dvd_pow Nat.prime_two (dvd_trans (by norm_num) h8x)
    obtain ⟨y, rfl⟩ := h2x
    have h2y : 2 ∣ y := by
      have h8y : 8 ∣ 4 * y ^ 2 := by rw [show 4 * y ^ 2 = (2 * y) ^ 2 by ring]; exact h8x
      have : 2 ∣ y ^ 2 := by generalize y ^ 2 = t at h8y; omega
      exact Nat.Prime.dvd_of_dvd_pow Nat.prime_two this
    obtain ⟨z, rfl⟩ := h2y
    have : 16 ∣ Nat.gcd (8 * (2 * k)) ((2 * (2 * z)) ^ 2) :=
      Nat.dvd_gcd ⟨k, by ring⟩ ⟨z ^ 2, by ring⟩
    rw [hg] at this; norm_num at this
  have hcop : Nat.Coprime N₀ (2 * 8) := by
    have := Nat.Coprime.pow_right 4 (cop2 hodd)
    simpa using this
  exact excl_both (8 * N₀) x 1 8 1 N₀ 8 A s (by omega) h1 hx hs le_rfl (by ring) one_pos (by norm_num)
    (by norm_num) (by push_cast at hR ⊢; linear_combination hR) (by norm_num) hcop (by norm_num; omega)
    (by norm_num; omega) hL

/-- (9; 1; 27) and (9; 3; 27): 9·2^e, or 3^f·W with f ≥ 3, W ≤ 2,688 -/
theorem c9odd {m x Q Q0 : ℕ} {A τ : ℤ} (hQ0 : Q0 = 1 ∨ Q0 = 3) (h : ClassHyp m x Q A τ 9 Q0 27) :
    IsGPow2 9 m ∨ Pow3W m 2688 (fun f _ => 3 ≤ f) := by
  have h' := h
  obtain ⟨hm, hAdm, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩ := h
  have hQ1 : 1 ≤ Q := by omega
  have hQ3 : Q ≤ 3 := by omega
  have hQodd : Q % 2 = 1 := by omega
  obtain ⟨s, hs, hτ⟩ := tau_split hT
  have h9 := nine_dvd hg
  unfold Rel at hR; rw [hg, hτ] at hR
  obtain ⟨e, f, H, h2, h3, rfl⟩ := decomp6 (by omega : m ≠ 0)
  have hf := f_ge2 h3 h9
  have he1 := e_ne1 h2 hAdm.2
  rcases Nat.lt_or_ge f 3 with hf3 | hf3
  · have hf2 : f = 2 := by omega
    subst hf2
    rcases Nat.eq_zero_or_pos e with rfl | hepos
    · -- Step 4: m = 9H odd, D = 1, N₀ = H prime to 6: both types
      exfalso
      have hm9 : 10200000000 ≤ 9 * H := by simpa using hm
      exact excl_both _ x Q 9 1 H 3 A s (by omega) h1 hx hs hQ1 (by ring) one_pos (by norm_num) (by norm_num)
        (by push_cast at hR ⊢; linear_combination hR) (by simpa using hQodd) (cop6 h2 h3) (by norm_num; omega)
        (by norm_num; omega) hL
    · -- Step 5, f = 2, e ≥ 2
      rcases Nat.lt_or_ge H 2 with hH1 | hH1
      · left
        have : H = 1 := by
          rcases Nat.lt_or_ge H 1 with h0 | h0
          · exact absurd (show 2 ∣ H by omega) h2
          · omega
        subst this
        exact ⟨e, by ring⟩
      · exfalso
        have hS := steps12 (g0 := 9) (Q0 := Q0) (T0 := 27) (u := 3) (hb := 2688)
          (by rcases hQ0 with rfl | rfl <;> decide) (by norm_num)
          (by rcases hQ0 with rfl | rfl <;> norm_num) h'
        obtain ⟨hp, hd⟩ := piPart9 (e := e) (f := 2) h2 h3
        rw [hd, hp] at hS
        have h36 : 36 ≤ 2 ^ e * 3 ^ 2 := by
          have : 4 ≤ 2 ^ e := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (by omega : 2 ≤ e))
          omega
        rcases hS with ⟨hs', _⟩ | ⟨_, hHb⟩
        · omega
        -- D = p₁, the least prime factor of H
        have hpP : (Nat.minFac H).Prime := Nat.minFac_prime (by omega)
        obtain ⟨H', hH'⟩ := Nat.minFac_dvd H
        set p := Nat.minFac H with hpdef
        have hp2 : p ≠ 2 := by
          intro hp2; apply h2; rw [hH', hp2]; exact dvd_mul_right 2 H'
        have hpodd : p % 2 = 1 := Nat.odd_iff.mp (hpP.odd_of_ne_two hp2)
        have hp3 : 3 ≤ p := by have := hpP.two_le; omega
        have hpH : p ≤ H := Nat.minFac_le (by omega)
        have h3' : ¬ 3 ∣ H' := fun h => h3 (by rw [hH']; exact Dvd.dvd.mul_left h p)
        have hmD : 2 ^ e * 3 ^ 2 * H = 9 * p * (2 ^ e * H') := by rw [hH']; ring
        have hN0 : 400000 ≤ 2 ^ e * H' := by
          have : 9 * p * (2 ^ e * H') ≤ 9 * 2688 * (2 ^ e * H') :=
            Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by omega))
          omega
        exact excl_H _ x Q 9 p (2 ^ e * H') 3 A s (by omega) h1 hx hs hQ1 hmD (by omega) (by norm_num)
          (by norm_num) (by push_cast at hR ⊢; linear_combination hR)
          (Nat.odd_iff.mp (Odd.mul (Nat.odd_iff.mpr hQodd) (Nat.odd_iff.mpr hpodd)))
          (cop3 (not3W h3')) (by norm_num; omega)
          (by rw [hmD]; exact win_H_p hQ3 hp3 (by omega) hN0) hL
  · -- Step 5, f ≥ 3: D = 3^(f−2), N₀ = W = 2^e·H
    obtain ⟨j, rfl⟩ : ∃ j, f = j + 3 := ⟨f - 3, by omega⟩
    by_cases hW : 2 ^ e * H ≤ 2688
    · exact Or.inr ⟨j + 3, 2 ^ e * H, not3W h3, hW, by omega, by ring⟩
    · exfalso
      have hmD : 2 ^ e * 3 ^ (j + 3) * H = 9 * 3 ^ (j + 1) * (2 ^ e * H) := by ring
      have ht : 3 ≤ 3 ^ (j + 1) := by
        have := Nat.pow_le_pow_right (show 0 < 3 by norm_num) (show 1 ≤ j + 1 by omega); simpa using this
      exact excl_H _ x Q 9 (3 ^ (j + 1)) (2 ^ e * H) 3 A s (by omega) h1 hx hs hQ1 hmD (by positivity)
        (by norm_num) (by norm_num) (by push_cast at hR ⊢; linear_combination hR)
        (Nat.odd_iff.mp (Odd.mul (Nat.odd_iff.mpr hQodd) (Odd.pow (by decide)))) (cop3 (not3W h3))
        (by norm_num; omega) (by rw [hmD]; exact win_H_3 hQ3 ht (by omega)) hL

/-- (9; 1; 54) from the B′(iv) lemmas in the form of Lemma 8(c) (`X4gen`, `X5gen`) -/
theorem c9154_of (hX4 : X4gen) (hX5 : X5gen) {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 1 54) :
    Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) := by
  have h' := h
  obtain ⟨hm, hAdm, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩ := h
  subst hQ
  obtain ⟨s, hs, hτ⟩ := tau_split hT
  have h9 := nine_dvd hg
  unfold Rel at hR; rw [hg, hτ] at hR
  obtain ⟨e, f, H, h2, h3, rfl⟩ := decomp6 (by omega : m ≠ 0)
  have hf := f_ge2 h3 h9
  have he1 := e_ne1 h2 hAdm.2
  rcases Nat.eq_zero_or_pos e with rfl | hepos
  · rcases Nat.lt_or_ge f 3 with hf3 | hf3
    · -- Step 4: m = 9H odd, D = 1
      have hf2 : f = 2 := by omega
      subst hf2
      exfalso
      have hm9 : 10200000000 ≤ 9 * H := by simpa using hm
      exact excl_both _ x 1 9 1 H 6 A s (by omega) h1 hx hs le_rfl (by ring) one_pos (by norm_num)
        (by norm_num) (by push_cast at hR ⊢; linear_combination hR) (by norm_num) (cop12 h2 h3)
        (by norm_num; omega) (by norm_num; omega) hL
    · -- odd m, f ≥ 3: Step 2(a) (S1)
      have hS := steps12 (g0 := 9) (Q0 := 1) (T0 := 54) (u := 6) (hb := 10560) (by decide) (by norm_num)
        (by norm_num) h'
      obtain ⟨hp, hd⟩ := piPart9 (e := 0) (f := f) h2 h3
      rw [hd, hp] at hS
      have h27 : 27 ≤ 3 ^ f := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hf3)
      rcases hS with ⟨hs', _⟩ | ⟨_, hH⟩
      · simp at hs'; omega
      · exact ⟨f, H, h3, hH, Or.inr ⟨by omega, hf3⟩, by ring⟩
  · -- 4 ∣ m: D = 3^(f−2), N₀ = W = 2^e·H
    by_cases hW : 2 ^ e * H ≤ 10560
    · refine ⟨f, 2 ^ e * H, not3W h3, hW, Or.inl ?_, by ring⟩
      exact Dvd.dvd.mul_right (by have := pow_dvd_pow 2 (show 2 ≤ e by omega); simpa using this) _
    · exfalso
      obtain ⟨k, rfl⟩ : ∃ k, e = k + 2 := ⟨e - 2, by omega⟩
      obtain ⟨j, rfl⟩ : ∃ j, f = j + 2 := ⟨f - 2, by omega⟩
      have hmD : 2 ^ (k + 2) * 3 ^ (j + 2) * H = 9 * 3 ^ j * (4 * (2 ^ k * H)) := by ring
      have hN : 10561 ≤ 4 * (2 ^ k * H) := by
        have : 2 ^ (k + 2) * H = 4 * (2 ^ k * H) := by ring
        omega
      have ht : 1 ≤ 3 ^ j := Nat.one_le_pow _ _ (by norm_num)
      have hcop : Nat.Coprime (2 ^ k * H) (6 / 2) := by norm_num; exact cop3 (not3W h3)
      rcases Int.emod_two_eq_zero_or_one A with hA | hA
      · exact hX5 _ x 1 9 (3 ^ j) (2 ^ k * H) 6 A s (by omega) h1 hx hs le_rfl hmD (by positivity)
          (by norm_num) (by norm_num) (by push_cast at hR ⊢; linear_combination hR) hA
          (by rw [one_mul]; exact odd3pow j) hcop (by norm_num; omega)
          (by rw [hmD]; exact win_IV_even ht hN) hL
      · exact hX4 _ x 1 9 (3 ^ j) (2 ^ k * H) 6 A s (by omega) h1 hx hs le_rfl hmD (by positivity)
          (by norm_num) (by norm_num) (by push_cast at hR ⊢; linear_combination hR) hA hcop
          (by norm_num; omega) (by rw [hmD]; exact win_IV_odd (by norm_num) ht hN) hL

/-- (9; 2; 27): 9P, or 2^e·3^f·H with H ≤ 2,688 (Steps 2–3 through S1) -/
theorem c9227 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 2 27) :
    IsGP 9 m ∨ ∃ e f H, 2 ≤ f ∧ (e, f) ≠ (0, 2) ∧ Nat.Coprime H 6 ∧ H ≤ 2688 ∧ m = 2 ^ e * 3 ^ f * H := by
  have h' := h
  obtain ⟨hm, hAdm, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩ := h
  have h9 := nine_dvd hg
  obtain ⟨e, f, H, h2, h3, rfl⟩ := decomp6 (by omega : m ≠ 0)
  have hf := f_ge2 h3 h9
  have hS := steps12 (g0 := 9) (Q0 := 2) (T0 := 27) (u := 3) (hb := 2688) (by decide) (by norm_num)
    (by norm_num) h'
  obtain ⟨hp, hd⟩ := piPart9 (e := e) (f := f) h2 h3
  rw [hd, hp] at hS
  rcases hS with ⟨hs, hP⟩ | ⟨hs, hH⟩
  · left
    obtain ⟨rfl, rfl⟩ := small_S hf hs
    exact ⟨H, hP, by ring⟩
  · right
    refine ⟨e, f, H, hf, ?_, by simpa using cop6 h2 h3, hH, rfl⟩
    rintro ⟨⟩
    simp_all

/-- (9; 2; 54) from `X4gen` (A odd as gcd(2, A) = 1) -/
theorem c9254_of (hX4 : X4gen) {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 2 54) :
    IsGP 9 m ∨ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) := by
  have h' := h
  obtain ⟨hm, hAdm, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩ := h
  subst hQ
  have hA : A % 2 = 1 := by
    rcases Int.emod_two_eq_zero_or_one A with h0 | h0
    · exfalso
      have := Int.dvd_gcd (c := 2) (dvd_refl _) (Int.dvd_of_emod_eq_zero h0)
      rw [hgcd] at this; norm_num at this
    · exact h0
  obtain ⟨s, hs, hτ⟩ := tau_split hT
  have h9 := nine_dvd hg
  unfold Rel at hR; rw [hg, hτ] at hR
  obtain ⟨e, f, H, h2, h3, rfl⟩ := decomp6 (by omega : m ≠ 0)
  have hf := f_ge2 h3 h9
  have he1 := e_ne1 h2 hAdm.2
  have hS := steps12 (g0 := 9) (Q0 := 2) (T0 := 54) (u := 6) (hb := 10560) (by decide) (by norm_num)
    (by norm_num) h'
  obtain ⟨hp, hd⟩ := piPart9 (e := e) (f := f) h2 h3
  rw [hd, hp] at hS
  rcases Nat.eq_zero_or_pos e with rfl | hepos
  · rcases hS with ⟨hs', hP⟩ | ⟨hs', hH⟩
    · left
      obtain ⟨-, rfl⟩ := small_S hf hs'
      exact ⟨H, hP, by ring⟩
    · right
      exact ⟨f, H, h3, hH, Or.inr ⟨by omega, f_ge3 (by simpa using hs')⟩, by ring⟩
  · right
    by_cases hW : 2 ^ e * H ≤ 10560
    · refine ⟨f, 2 ^ e * H, not3W h3, hW, Or.inl ?_, by ring⟩
      exact Dvd.dvd.mul_right (by have := pow_dvd_pow 2 (show 2 ≤ e by omega); simpa using this) _
    · exfalso
      obtain ⟨k, rfl⟩ : ∃ k, e = k + 2 := ⟨e - 2, by omega⟩
      obtain ⟨j, rfl⟩ : ∃ j, f = j + 2 := ⟨f - 2, by omega⟩
      have hmD : 2 ^ (k + 2) * 3 ^ (j + 2) * H = 9 * 3 ^ j * (4 * (2 ^ k * H)) := by ring
      have hN : 10561 ≤ 4 * (2 ^ k * H) := by
        have : 2 ^ (k + 2) * H = 4 * (2 ^ k * H) := by ring
        omega
      have ht : 1 ≤ 3 ^ j := Nat.one_le_pow _ _ (by norm_num)
      have hcop : Nat.Coprime (2 ^ k * H) (6 / 2) := by norm_num; exact cop3 (not3W h3)
      exact hX4 _ x 2 9 (3 ^ j) (2 ^ k * H) 6 A s (by omega) h1 hx hs (by norm_num) hmD (by positivity)
        (by norm_num) (by norm_num) (by push_cast at hR ⊢; linear_combination hR) hA hcop
        (by norm_num; omega) (by rw [hmD]; exact win_IV_odd le_rfl ht hN) hL

/-- `X5gen` is L0-E's `excl_IV_even_gen` -/
theorem x5gen_holds : X5gen := by
  unfold X5gen; exact excl_IV_even_gen

/-- `X4gen` is L0-B's `excl_IV_odd_gen` -/
theorem x4gen_holds : X4gen := by
  unfold X4gen; exact excl_IV_odd_gen

/-- (9; 1; 54): 3^f·W with (4 ∣ W or W odd, f ≥ 3), W ≤ 10,560 -/
theorem c9154 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 1 54) :
    Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) :=
  c9154_of x4gen_holds x5gen_holds h

/-- (9; 2; 54): 9P, or 3^f·W as for (9; 1; 54) -/
theorem c9254 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 2 54) :
    IsGP 9 m ∨ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) :=
  c9254_of x4gen_holds h

end F12S.C43
