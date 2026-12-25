import Hit
import F12S.C55.Defs

/-!
# `c12_55n_holds`: the field `c12_55n` (C12.55 §5.1) from `Lumen.RankHit.nine`

DESIGN-C55.md §5. The divisor split: gcd(x², m) = 9 gives 9 ∣ m; with H = m₆ (the part of m prime to 6) and
m = 2^e·n₂, n₂ = 3^f·H, 9 ∣ 3^f, so m = 9·R·H with R = 2^e·3^f/9. The size 7000·H ≤ R follows from
m ≥ 9·10¹² and H ≤ 10,560 (9·7000·10560² = 7,025,356,800,000 < 9·10¹²); R > 1 and R ∣ 2^e·3^f give
2 ∣ R ∨ 3 ∣ R; 2 ∣ R ⇒ 2 ∣ m ⇒ x odd. Bézout gives 6z = 1 + Hw. `nine` gives the m/20 window in its own
label `RankHit.Z`, which is `lab` (`Zr_eq_lab`).
-/

namespace F12S.C55.N
open F12S F12S.C70 F12S.Next F12S.C55

/-- `Nat.Coprime 6 H` from `¬ 2 ∣ H` and `¬ 3 ∣ H` -/
theorem cop6' {H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) : Nat.Coprime 6 H := by
  have c2 : Nat.Coprime 2 H := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr h2
  have c3 : Nat.Coprime 3 H := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
  show Nat.Coprime (2 * 3) H
  exact Nat.coprime_mul_iff_left.mpr ⟨c2, c3⟩

/-- the divisor split: 9 ∣ m gives m = 9·R·m₆ with m₆ prime to 6 and R a {2,3}-number -/
theorem split55 {m : ℕ} (hm : 0 < m) (h9 : 9 ∣ m) :
    ∃ R : ℕ, m = 9 * R * m6 m ∧ ¬ 2 ∣ m6 m ∧ ¬ 3 ∣ m6 m ∧ (1 < R → 2 ∣ R ∨ 3 ∣ R) := by
  set n2 := m / 2 ^ m.factorization 2 with hn2def
  have hm2 : 2 ^ m.factorization 2 * n2 = m := Nat.ordProj_mul_ordCompl_eq_self m 2
  have hn2 : ¬ 2 ∣ n2 := Nat.not_dvd_ordCompl Nat.prime_two hm.ne'
  have hn20 : n2 ≠ 0 := by rintro h; rw [h, mul_zero] at hm2; omega
  have hH : m6 m = n2 / 3 ^ n2.factorization 3 := rfl
  have hn3 : 3 ^ n2.factorization 3 * m6 m = n2 := by
    rw [hH]; exact Nat.ordProj_mul_ordCompl_eq_self n2 3
  have h3 : ¬ 3 ∣ m6 m := by rw [hH]; exact Nat.not_dvd_ordCompl Nat.prime_three hn20
  have h2 : ¬ 2 ∣ m6 m := fun h => hn2 (dvd_trans h (Dvd.intro_left _ hn3))
  -- 9 ∣ n₂, then 9 ∣ 3^f
  have h9n : 9 ∣ n2 := by
    have hc : Nat.Coprime 9 (2 ^ m.factorization 2) :=
      Nat.Coprime.pow_right _ (by norm_num)
    exact hc.dvd_of_dvd_mul_left (hm2.symm ▸ h9)
  have h9f : 9 ∣ 3 ^ n2.factorization 3 := by
    have hc3 : Nat.Coprime 3 (m6 m) := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
    have hc : Nat.Coprime 9 (m6 m) := by
      show Nat.Coprime (3 ^ 2) (m6 m)
      exact Nat.Coprime.pow_left 2 hc3
    exact hc.dvd_of_dvd_mul_right (hn3.symm ▸ h9n)
  obtain ⟨t, ht⟩ := h9f
  refine ⟨2 ^ m.factorization 2 * t, ?_, h2, h3, ?_⟩
  · calc m = 2 ^ m.factorization 2 * (3 ^ n2.factorization 3 * m6 m) := by rw [hn3, hm2]
      _ = 9 * (2 ^ m.factorization 2 * t) * m6 m := by rw [ht]; ring
  · intro h1
    rcases Nat.eq_zero_or_pos (m.factorization 2) with he | he
    · right
      rw [he, pow_zero, one_mul] at h1 ⊢
      have htd : t ∣ 3 ^ n2.factorization 3 := ⟨9, by rw [ht]; ring⟩
      obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp htd
      rcases Nat.eq_zero_or_pos k with hk0 | hk0
      · rw [hk, hk0, pow_zero] at h1; omega
      · rw [hk]; exact dvd_pow_self 3 hk0.ne'
    · left
      exact Dvd.dvd.mul_right (dvd_pow_self 2 he.ne') _

/-- the size: m ≥ 9·10¹², m = 9·R·H and H ≤ 10,560 give 7000·H ≤ R -/
theorem size55 {m R H : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (hmR : m = 9 * R * H) (h10 : H ≤ 10560) :
    7000 * H ≤ R := by
  by_contra hc
  push Not at hc
  have hRH : R * H ≤ 7000 * H * H := Nat.mul_le_mul_right H hc.le
  have hHH : 7000 * H * H ≤ 7000 * 10560 * 10560 :=
    Nat.mul_le_mul (Nat.mul_le_mul_left _ h10) h10
  have : m ≤ 9 * (7000 * 10560 * 10560) := by
    rw [hmR, mul_assoc]; exact Nat.mul_le_mul_left 9 (le_trans hRH hHH)
  norm_num at this hm
  omega

/-- the relation in `RankHit.classes` form (the five g = 9 classes of `ElevenT`), with X = 27y³ -/
theorem classes_of55 {m x Q : ℕ} {A τ : ℤ} (hg : gN m x = 9) (hR : Rel m x 9 Q A τ)
    (hE : (9, Q, τ.natAbs) ∈ ElevenT) :
    ∃ y e : ℤ, (e = 1 ∨ e = -1) ∧ (x : ℤ) ^ 3 = 27 * y ^ 3 ∧ Lumen.RankHit.classes m ((x : ℤ) ^ 3) A e := by
  have h9 : 9 ∣ x ^ 2 := by
    have := Nat.gcd_dvd_right m (x ^ 2)
    unfold gN at hg
    rwa [hg] at this
  have h3 : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow (dvd_trans (by norm_num) h9)
  obtain ⟨k, rfl⟩ := h3
  have hT : ∀ t : ℕ, τ.natAbs = t → τ = t ∨ τ = -t := fun t h => by omega
  unfold Rel at hR
  have n3 : ((9 : ℕ) = 3) ↔ False := by decide
  have n4 : ((9 : ℕ) = 4) ↔ False := by decide
  have n7 : ((9 : ℕ) = 7) ↔ False := by decide
  have n8 : ((9 : ℕ) = 8) ↔ False := by decide
  simp only [ElevenT, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false, n3, n4, n7, n8, true_and,
    false_and, false_or] at hE
  refine ⟨k, ?_⟩
  rcases hE with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ <;>
    · rcases hT _ h with rfl | rfl
      · refine ⟨1, Or.inl rfl, by push_cast; ring, ?_⟩
        unfold Lumen.RankHit.classes
        push_cast at hR ⊢
        first
          | exact Or.inl (by linear_combination hR)
          | exact Or.inr (Or.inl (by linear_combination hR))
          | exact Or.inr (Or.inr (Or.inl (by linear_combination hR)))
          | exact Or.inr (Or.inr (Or.inr (Or.inl (by linear_combination hR))))
          | exact Or.inr (Or.inr (Or.inr (Or.inr (by linear_combination hR))))
      · refine ⟨-1, Or.inr rfl, by push_cast; ring, ?_⟩
        unfold Lumen.RankHit.classes
        push_cast at hR ⊢
        first
          | exact Or.inl (by linear_combination hR)
          | exact Or.inr (Or.inl (by linear_combination hR))
          | exact Or.inr (Or.inr (Or.inl (by linear_combination hR)))
          | exact Or.inr (Or.inr (Or.inr (Or.inl (by linear_combination hR))))
          | exact Or.inr (Or.inr (Or.inr (Or.inr (by linear_combination hR))))

/-- parity: 2 ∣ R → 2 ∤ X (m even forces x odd since gcd(x², m) = 9) -/
theorem odd_X55 {m x R H : ℕ} (hg : gN m x = 9) (hm : m = 9 * R * H) (hR : 2 ∣ R) :
    ¬ (2 : ℤ) ∣ (x : ℤ) ^ 3 := by
  intro h
  have h' : 2 ∣ x ^ 3 := by exact_mod_cast h
  have hx : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow h'
  have hm2 : 2 ∣ m := hm ▸ Dvd.dvd.mul_right (Dvd.dvd.mul_left hR 9) H
  have := Nat.dvd_gcd hm2 (dvd_pow hx two_ne_zero)
  unfold gN at hg
  rw [hg] at this
  omega

/-- the label of `Hit.lean` is `lab` -/
theorem Zr_eq_lab (m X k : ℤ) : Lumen.RankHit.Z m X k = lab m X k := by
  rw [← Z_eq_lab]
  unfold Lumen.RankHit.Z Lumen.HeavyNine.Z Lumen.RankHit.raw Lumen.HeavyNine.raw
  rfl

/-- C12.55 §5.1 as the field `c12_55n` states it -/
theorem c12_55n_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 9 * 10 ^ 12 ≤ m → 1 ≤ x → x < m → gN m x = 9 →
    Rel m x 9 Q A τ → (9, Q, τ.natAbs) ∈ ElevenT → 7 ≤ m6 m → m6 m ≤ 10560 → Window20 m ((x : ℤ) ^ 3) := by
  intro m x Q A τ hm _ _ hg hR hE h7 h10 a
  have h9 : 9 ∣ m := by
    have := Nat.gcd_dvd_left m (x ^ 2)
    unfold gN at hg
    rwa [hg] at this
  obtain ⟨R, hmR, h2, h3, h23⟩ := split55 (by omega) h9
  have hsize := size55 hm hmR h10
  have hR1 : 1 < R := by omega
  obtain ⟨y, e, he, hy, hcl⟩ := classes_of55 hg hR hE
  obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.mpr (cop6' h2 h3)
  obtain ⟨l, hl1, hl2, hl3, hZ⟩ := Lumen.RankHit.nine (m : ℤ) ((x : ℤ) ^ 3) y A e (m6 m : ℤ) (R : ℤ) u (-v) a
    hcl he hy (by exact_mod_cast hmR) (by exact_mod_cast h7)
    (by push_cast at huv; linear_combination huv) (by exact_mod_cast hsize)
    (by rcases h23 hR1 with h | h
        · exact Or.inl (by exact_mod_cast h)
        · exact Or.inr (by exact_mod_cast h))
    (fun h2R => odd_X55 hg hmR (by exact_mod_cast h2R))
  exact ⟨l, l + 2 * R, hl1, hl2, hl3, by rw [← Zr_eq_lab, ← Zr_eq_lab]; exact hZ⟩

end F12S.C55.N
