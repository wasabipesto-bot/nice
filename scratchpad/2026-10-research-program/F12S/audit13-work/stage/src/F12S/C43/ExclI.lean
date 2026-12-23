import F12S.C43.Engines

/-!
# F12S.C43.ExclI (DESIGN-ROUND4.md §2.2, role L0-B): XII16 Theorem B′ (i), (ii) and (iv) for A odd, in engine form.
Two wall engines with the centre given (`wallI`: the body of `Lumen.ThreeResiduals.placed`; `wallH`: type H at an
odd centre through `scaled_q` / `zero_half_q`), the Bézout step from `Nat.Coprime`, and the three exclusions, each
ending in `not_long_of_window`. The centre lemma of Lemma 8(c) for A odd is `center_quarter`.
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 1. Wall engines at a given centre -/

/-- a type I wall at the integral centre k (s = 2k): two equal digits in [k − 3cqD, k + 3cqD]
(the body of `Lumen.ThreeResiduals.placed`, with the centre given) -/
theorem wallI (m X q D g H B t k v c : ℤ) (hm : m = g * D * H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hx : q * X = m * B + g * t) (hw : g * t * (2 * k - 1) + 2 * B = g * H * v)
    (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 4 * |t| * (m + 1) ≤ c * m) :
    ∃ i j : ℤ, k - 3 * c * q * D ≤ i ∧ i < j ∧ j ≤ k + 3 * c * q * D ∧ digit m X i = digit m X j := by
  have hh : c < H := by nlinarith
  have hpos := mul_pos hq hd
  have hp : 2 ∣ 2 * k := dvd_mul_right _ _
  have pair_bound (u : ℤ) (hu : 1 ≤ u) (hu' : u ≤ 3 * c) :
      k - 3 * c * q * D ≤ left (2 * k) q D (2 * u) ∧ left (2 * k) q D (2 * u) < right (2 * k) q D (2 * u) ∧
        right (2 * k) q D (2 * u) ≤ k + 3 * c * q * D := by
    have hlo : 0 < u * (q * D) := mul_pos (by omega) hpos
    have hup : u * (q * D) ≤ 3 * c * (q * D) := mul_le_mul_of_nonneg_right hu' hpos.le
    have e1 : 2 * u * q * D = 2 * (u * (q * D)) := by ring
    have e2 : 3 * c * q * D = 3 * c * (q * D) := by ring
    unfold left right
    rw [e1, e2]
    omega
  by_cases hn : H ∣ 4 * t * q * D
  · have hsmall : 2 * |2 * drift m D (g * t)| < scale m := by
      have h2 := F12S.C57.small_drift m D g H (2 * t) c hm hd hg hM hh
        (by rw [abs_mul, abs_two]; linarith)
      have e : drift m D (g * (2 * t)) = 2 * drift m D (g * t) := by unfold drift; ring
      rwa [e] at h2
    have h1 := pair_bound 1 le_rfl (by omega)
    have h3 := pair_bound 3 (by decide) (by omega)
    rcases Lumen.ThreeResiduals.zero m X q D g H B t (2 * k) v hM hm hx hw hp hn hsmall with h | h
    · exact ⟨_, _, h1.1, h1.2.1, h1.2.2, h⟩
    · refine ⟨_, _, h1.1.trans h1.2.1.le, ?_, h3.2.2, h⟩
      unfold right
      rw [show (2 : ℤ) * 1 * q * D = 2 * (q * D) by ring, show (2 : ℤ) * 3 * q * D = 6 * (q * D) by ring]
      omega
  · obtain ⟨r, hr, hr', h⟩ :=
      Lumen.ThreeResiduals.nonzero m X q D g H B t (2 * k) v c hm hd hg hM hx hw hp hc ho hb ht hn
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := pair_bound r hr (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩
    · rw [show 6 * r = 2 * (3 * r) by ring] at h
      obtain ⟨h1, h2, h3⟩ := pair_bound (3 * r) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩

/-- a type H wall at the odd centre s (q·D odd, v even): two equal digits i < j with
s − 3cqD ≤ 2i and 2j ≤ s + 3cqD (`scaled_q` if H ∤ tqD, `zero_half_q` if H ∣ tqD) -/
theorem wallH (m X q D g H B t s v c : ℤ) (hm : m = g * D * H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hx : q * X = m * B + g * t) (hw : g * t * (s - 1) + 2 * B = g * H * v)
    (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v) (hc : 5 ≤ c) (ho : c % 2 = 1)
    (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m) :
    ∃ i j : ℤ, s - 3 * c * q * D ≤ 2 * i ∧ i < j ∧ 2 * j ≤ s + 3 * c * q * D ∧
      digit m X i = digit m X j := by
  have hh : c < H := by nlinarith
  have hpos := mul_pos hq hd
  have hb' (j : ℤ) (hj : 1 ≤ j) (hj' : j ≤ 3 * c) (hjo : j % 2 = 1) :
      s - 3 * c * q * D ≤ 2 * left s q D j ∧ left s q D j < right s q D j ∧
        2 * right s q D j ≤ s + 3 * c * q * D := by
    have hP : (j * (q * D)) % 2 = 1 := by rw [Int.mul_emod, hjo, hqD]; decide
    have hlo : 0 < j * (q * D) := mul_pos (by omega) hpos
    have hup : j * (q * D) ≤ 3 * c * (q * D) := mul_le_mul_of_nonneg_right hj' hpos.le
    have e1 : j * q * D = j * (q * D) := by ring
    have e2 : 3 * c * q * D = 3 * c * (q * D) := by ring
    unfold left right
    rw [e1, e2]
    omega
  by_cases hn : H ∣ t * q * D
  · have hsmall := F12S.C57.small_drift m D g H t c hm hd hg hM hh ht
    have h1 := hb' 1 le_rfl (by omega) (by decide)
    have h3 := hb' 3 (by decide) (by omega) (by decide)
    rcases zero_half_q m X q D g H B t s v hM hm hx hw hs hqD hv hn hsmall with h | h
    · exact ⟨_, _, h1.1, h1.2.1, h1.2.2, h⟩
    · refine ⟨_, _, by linarith [h1.1, h1.2.1], ?_, h3.2.2, h⟩
      unfold right
      rw [show (1 : ℤ) * q * D = q * D by ring, show (3 : ℤ) * q * D = 3 * (q * D) by ring]
      omega
  · obtain ⟨r, hr, hr', hro, h⟩ := scaled_q m X q D g H B t s v c hm hd hg hM hq hx hw hs hqD hv hc ho hb ht hn
    rcases h with h | h
    · obtain ⟨h1, h2, h3⟩ := hb' r hr (by omega) hro
      exact ⟨_, _, h1, h2, h3, h⟩
    · obtain ⟨h1, h2, h3⟩ := hb' (3 * r) (by omega) (by omega) (by omega)
      exact ⟨_, _, h1, h2, h3, h⟩

/-! ## 2. Arithmetic of the class relation -/

/-- Bézout for 2·(±u) and N from gcd(N, 2u) = 1 -/
theorem bez_of_cop (N u : ℕ) (e : ℤ) (he : e = 1 ∨ e = -1) (h : Nat.Coprime N (2 * u)) :
    ∃ z w : ℤ, 2 * (e * u) * z = 1 + N * w := by
  obtain ⟨α, β, hab⟩ : IsCoprime (N : ℤ) ((2 * u : ℕ) : ℤ) := Nat.isCoprime_iff_coprime.mpr h
  push_cast at hab
  refine ⟨e * β, -α, ?_⟩
  have he2 : e * e = 1 := by rcases he with rfl | rfl <;> norm_num
  linear_combination (2 * (u : ℤ) * β) * he2 + hab

/-- N odd from gcd(N, 2u) = 1 -/
theorem odd_of_cop (N u : ℕ) (h : Nat.Coprime N (2 * u)) : (N : ℤ) % 2 = 1 := by
  have h2 : Nat.Coprime N 2 := Nat.Coprime.coprime_dvd_right (dvd_mul_right 2 u) h
  have : ¬ 2 ∣ N := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mp h2.symm
  omega

/-- the standing size facts: |±u| = u, N ≤ m, 2(c + 2)² ≤ N and 4u ≤ m for c = 4u + 1 -/
theorem sizes (m g D N u : ℕ) (e : ℤ) (he : e = 1 ∨ e = -1) (hmD : m = g * D * N) (hD : 0 < D) (hg : 0 < g)
    (hN : 2 * (4 * u + 3) ^ 2 ≤ N) :
    |e * (u : ℤ)| = u ∧ (m : ℤ) = g * D * N ∧ 2 * ((4 * (u : ℤ) + 1) + 2) ^ 2 ≤ N ∧
      4 * |e * (u : ℤ)| * ((m : ℤ) + 1) ≤ (4 * u + 1) * m ∧ 2 * |e * (u : ℤ)| * ((m : ℤ) + 1) ≤ (4 * u + 1) * m := by
  have habs : |e * (u : ℤ)| = u := by rcases he with rfl | rfl <;> simp
  have hmD' : (m : ℤ) = g * D * N := by exact_mod_cast hmD
  have hb : 2 * ((4 * (u : ℤ) + 1) + 2) ^ 2 ≤ N := by
    rw [show (4 * (u : ℤ) + 1) + 2 = 4 * u + 3 by ring]; exact_mod_cast hN
  have hgD : (1 : ℤ) ≤ g * D := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero hg.ne' hD.ne')
  have hN0 : (0 : ℤ) ≤ N := by positivity
  have hNm : (N : ℤ) ≤ m := by rw [hmD']; nlinarith
  have hu0 : (0 : ℤ) ≤ u := by positivity
  have h4 : 4 * (u : ℤ) ≤ N := by nlinarith
  refine ⟨habs, hmD', hb, ?_, ?_⟩ <;> rw [habs] <;> nlinarith

/-! ## 3. The exclusions -/

/-- B′(i): type I walls, gcd(N₀, 2u) = 1 (`placed` with q = Q, c = 4u + 1) -/
theorem excl_I (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 1 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hcop : Nat.Coprime N₀ (2 * u))
    (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀) (hW : 500 * (N₀ + 6 * (4 * u + 1) * Q * D) < 49 * m) :
    ¬ Long (m + 1) x := by
  apply not_long_of_window m x hm h1 hx
  intro a
  obtain ⟨z, w, hz⟩ := bez_of_cop N₀ u e he hcop
  obtain ⟨-, hmD', hb, ht, -⟩ := sizes m g D N₀ u e he hmD hD hg hN
  have hN0 : (0 : ℤ) < N₀ := by have : 0 < N₀ := by nlinarith
                                exact_mod_cast this
  obtain ⟨k, v, hk, hk', hkv⟩ :=
    Lumen.ThreeResiduals.center (a + 3 * (4 * (u : ℤ) + 1) * Q * D) (e * u) z w N₀ (2 * A) hN0 hz
  have hw : (g : ℤ) * (e * u) * (2 * k - 1) + 2 * (g * A) = g * N₀ * v := by linear_combination (g : ℤ) * hkv
  obtain ⟨i, j, hi, hij, hj, hd⟩ := wallI m ((x : ℤ) ^ 3) Q D g N₀ (g * A) (e * u) k v (4 * u + 1) hmD'
    (by exact_mod_cast hD) (by exact_mod_cast hg) (by exact_mod_cast (by omega : 0 < m))
    (by exact_mod_cast hQ) (by linear_combination hR) hw (by omega) (by omega) hb ht
  have hW' : (500 : ℤ) * (N₀ + 2 * (3 * (4 * u + 1) * Q * D)) < 49 * m := by
    rw [show (2 : ℤ) * (3 * (4 * u + 1) * Q * D) = 6 * (4 * u + 1) * Q * D by ring]; exact_mod_cast hW
  refine ⟨i, j, ?_, hij, ?_, hd⟩
  · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
    omega
  · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
    omega

/-- B′(ii): both types, Q·D odd, gcd(N₀, 2u) = 1: walls in every N₀ consecutive s -/
theorem excl_both (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀)
    (hW : 1000 * (6 * (4 * u + 1) * Q * D + 1) + 500 * N₀ < 98 * m) : ¬ Long (m + 1) x := by
  apply not_long_of_window m x hm h1 hx
  intro a
  obtain ⟨z, w, hz⟩ := bez_of_cop N₀ u e he hcop
  obtain ⟨-, hmD', hb, ht, ht2⟩ := sizes m g D N₀ u e he hmD hD hg hN
  have hN0 : (0 : ℤ) < N₀ := by have : 0 < N₀ := by nlinarith
                                exact_mod_cast this
  have hNo := odd_of_cop N₀ u hcop
  have hqD : ((Q : ℤ) * D) % 2 = 1 := by exact_mod_cast hQD
  obtain ⟨s, v, hs, hs', hsv⟩ := F12S.C57.center_half (2 * a + 2 * (3 * (4 * (u : ℤ) + 1) * Q * D)) (e * u)
    (2 * z) w N₀ (2 * A - e * u) hN0 (by linear_combination hz)
  have hw : (g : ℤ) * (e * u) * (s - 1) + 2 * (g * A) = g * N₀ * v := by linear_combination (g : ℤ) * hsv
  have hW' : (1000 : ℤ) * (2 * (3 * (4 * u + 1) * Q * D) + 1) + 500 * N₀ < 98 * m := by
    rw [show (2 : ℤ) * (3 * (4 * u + 1) * Q * D) = 6 * (4 * u + 1) * Q * D by ring]; exact_mod_cast hW
  have hM : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have hx3 : (Q : ℤ) * (x : ℤ) ^ 3 = m * (g * A) + g * (e * u) := by linear_combination hR
  rcases Int.emod_two_eq_zero_or_one s with hse | hso
  · obtain ⟨k, rfl⟩ : ∃ k, s = 2 * k := ⟨s / 2, by omega⟩
    obtain ⟨i, j, hi, hij, hj, hd⟩ := wallI m ((x : ℤ) ^ 3) Q D g N₀ (g * A) (e * u) k v (4 * u + 1) hmD'
      (by exact_mod_cast hD) (by exact_mod_cast hg) hM (by exact_mod_cast hQ) hx3 hw (by omega) (by omega) hb ht
    refine ⟨i, j, ?_, hij, ?_, hd⟩
    · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
      omega
    · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
      omega
  · -- v is even: N₀·v = t(s − 1) + 2A with s odd and N₀ odd
    have hv : (2 : ℤ) ∣ v := by
      have hev : Even ((N₀ : ℤ) * v) := by
        have e1 : (N₀ : ℤ) * v = (e * u) * (s - 1) + 2 * A := by linear_combination -hsv
        rw [e1]
        exact (Even.mul_left (Int.even_iff.mpr (by omega)) _).add (even_two_mul A)
      rcases Int.even_mul.mp hev with h | h
      · exact absurd (Int.even_iff.mp h) (by omega)
      · exact even_iff_two_dvd.mp h
    obtain ⟨i, j, hi, hij, hj, hd⟩ := wallH m ((x : ℤ) ^ 3) Q D g N₀ (g * A) (e * u) s v (4 * u + 1) hmD'
      (by exact_mod_cast hD) (by exact_mod_cast hg) hM (by exact_mod_cast hQ) hx3 hw hso hqD hv (by omega)
      (by omega) hb ht2
    refine ⟨i, j, ?_, hij, ?_, hd⟩
    · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
      omega
    · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
      omega

/-- **The centre lemma of Lemma 8(c), A odd.** With A odd and tz = 1 + 2N·w (t = ±u′, u = 2u′): in every
N consecutive integers there is a type I centre k for the modulus 4N: 2t(2k − 1) + 2A = 4N·v (N need not be odd) -/
theorem center_quarter (a t z w N A : ℤ) (hN : 0 < N) (hA : A % 2 = 1)
    (hz : t * z = 1 + 2 * N * w) :
    ∃ k v : ℤ, a ≤ k ∧ k < a + N ∧ 2 * t * (2 * k - 1) + 2 * A = 4 * N * v := by
  have hzo : z % 2 = 1 :=
    Int.odd_iff.mp (Int.odd_mul.mp (Int.odd_iff.mpr
      (by rw [hz, show (1 : ℤ) + 2 * N * w = 1 + 2 * (N * w) by ring]; omega))).2
  have hyo : (-A * z) % 2 = 1 := Int.odd_iff.mp ((Int.odd_iff.mpr hA).neg.mul (Int.odd_iff.mpr hzo))
  obtain ⟨k0, hk0⟩ : ∃ k0, 2 * k0 = 1 + -A * z := ⟨(1 + -A * z) / 2, by omega⟩
  have hd := Int.emod_add_mul_ediv (k0 - a) N
  have h0 := Int.emod_nonneg (k0 - a) hN.ne'
  have h1 := Int.emod_lt_of_pos (k0 - a) hN
  refine ⟨a + (k0 - a) % N, -A * w - t * ((k0 - a) / N), by omega, by omega, ?_⟩
  have hk : a + (k0 - a) % N = k0 - N * ((k0 - a) / N) := by linarith
  rw [hk]
  linear_combination 2 * t * hk0 - 2 * A * hz

/-- B′(iv), A odd, in the general form of Lemma 8(c): u ≡ 2 (mod 4), N₀ = 4·N₁ with gcd(N₁, u/2) = 1 (N₁ may
be even); type I centres one class mod N₁ -/
theorem excl_IV_odd_gen (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 1)
    (hcop : Nat.Coprime N₁ (u / 2)) (hN : 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  apply not_long_of_window m x hm h1 hx
  intro a
  obtain ⟨-, hmD', hb, ht, -⟩ := sizes m g D (4 * N₁) u e he hmD hD hg hN
  have hN1 : (0 : ℤ) < N₁ := by have : 0 < N₁ := by nlinarith
                                exact_mod_cast this
  obtain ⟨u', hu'⟩ : ∃ u', u = 2 * u' := ⟨u / 2, by omega⟩
  have hc2 : Nat.Coprime (2 * N₁) u' := by
    rw [show u / 2 = u' by omega] at hcop
    exact Nat.Coprime.mul_left ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)) hcop
  obtain ⟨α, β, hab⟩ : IsCoprime ((2 * N₁ : ℕ) : ℤ) (u' : ℤ) := Nat.isCoprime_iff_coprime.mpr hc2
  push_cast at hab
  have he2 : e * e = 1 := by rcases he with rfl | rfl <;> norm_num
  obtain ⟨k, v, hk, hk', hkv⟩ := center_quarter (a + 3 * (4 * (u : ℤ) + 1) * Q * D) (e * u') (e * β) (-α) N₁ A
    hN1 hA (by linear_combination ((u' : ℤ) * β) * he2 + hab)
  have hw : (g : ℤ) * (e * u) * (2 * k - 1) + 2 * (g * A) = g * ((4 * N₁ : ℕ) : ℤ) * v := by
    rw [hu']; push_cast; linear_combination (g : ℤ) * hkv
  obtain ⟨i, j, hi, hij, hj, hd⟩ := wallI m ((x : ℤ) ^ 3) Q D g ((4 * N₁ : ℕ) : ℤ) (g * A) (e * u) k v (4 * u + 1)
    hmD' (by exact_mod_cast hD) (by exact_mod_cast hg) (by exact_mod_cast (by omega : 0 < m))
    (by exact_mod_cast hQ) (by linear_combination hR) hw (by omega) (by omega) hb ht
  have hW' : (500 : ℤ) * (N₁ + 2 * (3 * (4 * u + 1) * Q * D) + 1) < 49 * m := by
    rw [show (2 : ℤ) * (3 * (4 * u + 1) * Q * D) = 6 * (4 * u + 1) * Q * D by ring]; exact_mod_cast hW
  refine ⟨i, j, ?_, hij, ?_, hd⟩
  · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
    omega
  · generalize 3 * (4 * (u : ℤ) + 1) * Q * D = P at *
    omega

/-- B′(iv), A odd: u ≡ 2 (mod 4), N₀ = 4·N₁ with N₁ odd and prime to u; type I centres one class mod N₁ -/
theorem excl_IV_odd (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 1)
    (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x :=
  excl_IV_odd_gen m x Q g D N₁ u A e hm h1 hx he hQ hmD hD hg hu4 hR hA
    (Nat.Coprime.coprime_dvd_right ⟨4, by omega⟩ hcop) hN hW

end F12S.C43
