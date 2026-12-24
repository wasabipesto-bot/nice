import F12S.C43.Engines

/-!
# C43 X2, X5: Theorem B′(iii) and B′(iv) A even, type H walls (owner L0-E)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
Both exclusions go through one window lemma `window_H` (XII16 Proposition 7 with the type H walls of
Proposition 6, here E1 `scaled_q` / E2 `zero_half_q`): half-integral centres s = 2k + 1, k in every L
consecutive integers, positions in [a, a + L + 3c·qD + 1). X2 takes L = N₀ (Lemma 8(b), `center_half` modulo N₀);
X5 takes L = 2N₁ = N₀/2 (Lemma 8(c): with u = 2u′, A = 2A′ the wall condition is 2N₁ | ϵu′k + A′, and u′ is odd
and prime to N₁, so a unit modulo 2N₁; N₁ may be even: `excl_IV_even_gen`).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-- positions with q: (s ∓ j·q·D)/2 = (s ∓ j·1·(qD))/2 -/
theorem left_q (s q D j : ℤ) : left s q D j = left s 1 (q * D) j := by
  unfold left; congr 1; ring

theorem right_q (s q D j : ℤ) : right s q D j = right s 1 (q * D) j := by
  unfold right; congr 1; ring

/-- Proposition 7 with type H walls (E1/E2): if every L consecutive integers contain a k with
g·t·2k + 2B = g·H·2v, two equal labels lie in every window [a, a + L + 3c·qD + 1) -/
theorem window_H (m X q D g H B t c L : ℤ) (hm : m = g * D * H) (hD : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hqD : (q * D) % 2 = 1) (hx : q * X = m * B + g * t)
    (hcen : ∀ a : ℤ, ∃ k v : ℤ, a ≤ k ∧ k < a + L ∧ g * t * (2 * k) + 2 * B = g * H * (2 * v))
    (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m)
    (hwidth : 500 * (L + 3 * c * (q * D) + 1) < 49 * m) : Window m X := by
  intro a
  have hh : c < H := by nlinarith
  have hqD0 : 0 < q * D := mul_pos hq hD
  obtain ⟨k, v, hk, hk', he⟩ := hcen (a + (3 * c * (q * D) - 1) / 2)
  have hw : g * t * ((2 * k + 1) - 1) + 2 * B = g * H * (2 * v) := by
    rw [show (2 * k + 1) - 1 = 2 * k by ring]; exact he
  have hs : (2 * k + 1) % 2 = 1 := by omega
  have hv : (2 : ℤ) ∣ 2 * v := dvd_mul_right 2 v
  have hb' := F12S.C57.half_bound a k (q * D) c L m hqD0 hqD ho hk hk' hwidth
  by_cases hn : H ∣ t * q * D
  · have hsmall : 2 * |drift m D (g * t)| < scale m :=
      F12S.C57.small_drift m D g H t c hm hD hg hM hh ht
    have h1 := hb' 1 (by decide) (by omega) (by decide)
    have h3 := hb' 3 (by decide) (by omega) (by decide)
    rcases zero_half_q m X q D g H B t (2 * k + 1) (2 * v) hM hm hx hw hs hqD hv hn hsmall with h | h
    · rw [left_q _ q D 1, right_q _ q D 1] at h
      exact ⟨_, _, h1.1, h1.2.1, h1.2.2, h⟩
    · rw [right_q _ q D 1, right_q _ q D 3] at h
      refine ⟨_, _, h1.1.trans h1.2.1.le, ?_, h3.2.2, h⟩
      unfold right; omega
  · obtain ⟨r, hr, hr', hro, h⟩ := scaled_q m X q D g H B t (2 * k + 1) (2 * v) c hm hD hg hM hq hx hw hs
      hqD hv hc ho hb ht hn
    rw [left_q _ q D r, right_q _ q D r, left_q _ q D (3 * r), right_q _ q D (3 * r)] at h
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := hb' r hr (by omega) hro
      exact ⟨_, _, h1, h2, h3, h⟩
    · obtain ⟨h1, h2, h3⟩ := hb' (3 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩

/-- the multiplier c = 2u + 1 against the drift: 2u ≤ m gives 2|±u|(m + 1) ≤ (2u + 1)m -/
theorem drift_u (m u e : ℤ) (he : e = 1 ∨ e = -1) (hu0 : 0 ≤ u) (hum : 2 * u ≤ m) :
    2 * |e * u| * (m + 1) ≤ (2 * u + 1) * m := by
  have hu : |e * u| = u := by rcases he with rfl | rfl <;> simp [abs_of_nonneg hu0]
  rw [hu]; nlinarith

/-- B′(iii): type H walls, Q·D odd, gcd(N₀, u) = 1 (`scaled_q` / `zero_half_q`, c = 2u + 1) -/
theorem excl_H (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ u) (hN : 2 * (2 * u + 3) ^ 2 ≤ N₀)
    (hW : 500 * (N₀ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  apply not_long_of_window m x hm h1 hx
  obtain ⟨a0, b0, hab⟩ : IsCoprime (N₀ : ℤ) (u : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  have hNm : N₀ ≤ m := by
    rw [hmD]; exact Nat.le_mul_of_pos_left _ (Nat.mul_pos hg hD)
  have hum : 2 * u ≤ m := by nlinarith
  have hN0 : (0 : ℤ) < N₀ := by exact_mod_cast (show 0 < N₀ by nlinarith)
  have hm' : (m : ℤ) = g * D * N₀ := by rw [hmD]; push_cast; ring
  have hqD : ((Q : ℤ) * D) % 2 = 1 := by exact_mod_cast hQD
  refine window_H (m : ℤ) ((x : ℤ) ^ 3) Q D g N₀ (g * A) (e * u) (2 * u + 1) N₀ hm' (by exact_mod_cast hD)
    (by exact_mod_cast hg) (by exact_mod_cast (show 0 < m by omega)) (by exact_mod_cast hQ) hqD
    (by linear_combination hR) ?_ (by have : (2 : ℤ) ≤ u := by exact_mod_cast hu
                                      omega) (by omega) ?_
    (drift_u _ _ _ he (by positivity) (by exact_mod_cast hum)) ?_
  · intro a
    obtain ⟨k, v, hk, hk', hkv⟩ := F12S.C57.center_half a (e * u) (e * b0) (-a0) N₀ A hN0
      (by rcases he with rfl | rfl <;> linear_combination hab)
    exact ⟨k, v, hk, hk', by linear_combination 2 * (g : ℤ) * hkv⟩
  · have : ((2 * (2 * u + 3) ^ 2 : ℕ) : ℤ) ≤ N₀ := by exact_mod_cast hN
    push_cast at this; linarith
  · have : ((500 * (N₀ + 3 * (2 * u + 1) * Q * D + 1) : ℕ) : ℤ) < ((49 * m : ℕ) : ℤ) := by
      exact_mod_cast hW
    push_cast at this; linarith

/-- B′(iv), A even, in the generality of Lemma 8(c): N₀ = 4·N₁ with N₁ of any parity, gcd(N₁, u/2) = 1 (so
gcd(N₀, u) = 2); type H walls one class of s modulo N₀ (Q·D odd). The frozen `excl_IV_even` (N₁ odd) is the
special case below. -/
theorem excl_IV_even_gen (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 0)
    (hQD : (Q * D) % 2 = 1) (hcop : Nat.Coprime N₁ (u / 2)) (hN : 2 * (2 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  apply not_long_of_window m x hm h1 hx
  obtain ⟨u', rfl⟩ : ∃ u', u = 2 * u' := ⟨u / 2, by omega⟩
  have hu' : u' % 2 = 1 := by omega
  obtain ⟨A', rfl⟩ : (2 : ℤ) ∣ A := Int.dvd_of_emod_eq_zero hA
  -- Lemma 8(c): u′ is a unit modulo 2N₁
  have hc1 : Nat.Coprime N₁ u' := by
    rwa [show 2 * u' / 2 = u' by omega] at hcop
  have hc2 : Nat.Coprime 2 u' := (Nat.coprime_two_left).mpr (Nat.odd_iff.mpr hu')
  obtain ⟨a0, b0, hab⟩ : IsCoprime ((2 * N₁ : ℕ) : ℤ) (u' : ℤ) :=
    Nat.isCoprime_iff_coprime.mpr (Nat.coprime_mul_iff_left.mpr ⟨hc2, hc1⟩)
  push_cast at hab
  have hNm : 4 * N₁ ≤ m := by
    rw [hmD]; exact Nat.le_mul_of_pos_left _ (Nat.mul_pos hg hD)
  have hum : 2 * (2 * u') ≤ m := by nlinarith
  have hN0 : (0 : ℤ) < 2 * N₁ := by
    have : 0 < N₁ := by nlinarith
    exact_mod_cast (show 0 < 2 * N₁ by omega)
  have hm' : (m : ℤ) = g * D * (4 * N₁) := by rw [hmD]; push_cast; ring
  have hqD : ((Q : ℤ) * D) % 2 = 1 := by exact_mod_cast hQD
  refine window_H (m : ℤ) ((x : ℤ) ^ 3) Q D g (4 * N₁) (g * (2 * A')) (e * (2 * u')) (2 * (2 * u') + 1)
    (2 * N₁) hm' (by exact_mod_cast hD) (by exact_mod_cast hg) (by exact_mod_cast (show 0 < m by omega))
    (by exact_mod_cast hQ) hqD (by push_cast at hR; linear_combination hR) ?_
    (by have : (1 : ℤ) ≤ u' := by exact_mod_cast (show 1 ≤ u' by omega)
        omega) (by omega) ?_ (drift_u _ _ _ he (by positivity) (by exact_mod_cast hum)) ?_
  · intro a
    obtain ⟨k, v, hk, hk', hkv⟩ := F12S.C57.center_half a (e * u') (e * b0) (-a0) (2 * N₁) A' hN0
      (by rcases he with rfl | rfl <;> linear_combination hab)
    exact ⟨k, v, hk, hk', by linear_combination 4 * (g : ℤ) * hkv⟩
  · have : ((2 * (2 * (2 * u') + 3) ^ 2 : ℕ) : ℤ) ≤ ((4 * N₁ : ℕ) : ℤ) := by exact_mod_cast hN
    push_cast at this; linarith
  · have : ((500 * (2 * N₁ + 3 * (2 * (2 * u') + 1) * Q * D + 1) : ℕ) : ℤ) < ((49 * m : ℕ) : ℤ) := by
      exact_mod_cast hW
    push_cast at this; linarith

/-- B′(iv), A even: type H walls one class of s modulo N₀ = 4·N₁ (Q·D odd) -/
theorem excl_IV_even (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 0)
    (hQD : (Q * D) % 2 = 1) (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (2 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x :=
  excl_IV_even_gen m x Q g D N₁ u A e hm h1 hx he hQ hmD hD hg hu4 hR hA hQD
    (Nat.Coprime.coprime_dvd_right ⟨4, by omega⟩ hcop) hN hW

end F12S.C43
