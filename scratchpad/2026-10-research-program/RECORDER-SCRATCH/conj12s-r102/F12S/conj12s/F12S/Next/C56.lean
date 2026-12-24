import Combine
import F12S.C70.Bridge
import F12S.Next.Defs

/-!
# `c12_56_holds`: the field `c12_56` (C12.56) from `Lumen.NineTranslates.nine_translates`

DESIGN-NEXT.md Part 2, item 1. The divisor split of `nine-translates/NOTES.md` ("Written application"):
U = m/9; D = the {2,3}-part of U and H the rest, or, when that part is 1, D = the least prime of U and
H = U/D (then H ≥ D, so H² ≥ U > 1333² and H ≥ 1334). Bézout turns the coprimalities into the certificates
of `nine_translates`; `Z_eq_lab` turns its labels into `lab`.
-/

namespace F12S.Next.C56
open F12S F12S.C70 F12S.Next

/-- a prime other than 2, 3, 5 is at least 7 -/
theorem seven_le_of_prime {p : ℕ} (hp : p.Prime) (h2 : p ≠ 2) (h3 : p ≠ 3) (h5 : p ≠ 5) : 7 ≤ p := by
  have := hp.two_le
  by_contra h
  interval_cases p <;> simp_all <;> exact absurd hp (by decide)

/-- `Nat.Coprime 6 H` from `¬ 2 ∣ H` and `¬ 3 ∣ H` -/
theorem cop6 {H : ℕ} (h2 : ¬ 2 ∣ H) (h3 : ¬ 3 ∣ H) : Nat.Coprime 6 H := by
  have c2 : Nat.Coprime 2 H := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr h2
  have c3 : Nat.Coprime 3 H := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
  show Nat.Coprime (2 * 3) H
  exact Nat.coprime_mul_iff_left.mpr ⟨c2, c3⟩

/-- the 2,3-part split of U = m/9 or the least-prime split (nine-translates/NOTES.md, "Written application") -/
theorem split56 (m : ℕ) (hm : 16000000 < m) (h5 : ¬ 5 ∣ m) (hC : Cond56 m) :
    ∃ D H : ℕ, m = 9 * D * H ∧ 2 ≤ D ∧ 7 ≤ H ∧ Nat.Coprime 6 H ∧
      (H ≤ 1333 → (2 ∣ D ∨ 3 ∣ D) ∧ Nat.Coprime H D) := by
  obtain ⟨h9, hnp, p, hp, hpU, hp2, hp3⟩ := hC
  set U := m / 9 with hUdef
  have hmU : m = 9 * U := (Nat.mul_div_cancel' h9).symm
  have hU : 1777778 ≤ U := by omega
  have hU0 : U ≠ 0 := by omega
  obtain ⟨a, U1, hU1, hUa⟩ := Nat.exists_eq_pow_mul_and_not_dvd hU0 2 (by decide)
  have hU10 : U1 ≠ 0 := by rintro rfl; simp at hUa; omega
  obtain ⟨b, H, hH3, hU1b⟩ := Nat.exists_eq_pow_mul_and_not_dvd hU10 3 (by decide)
  have hH2 : ¬ 2 ∣ H := fun h => hU1 (hU1b ▸ Dvd.dvd.mul_left h _)
  have hUH : U = (2 ^ a * 3 ^ b) * H := by rw [hUa, hU1b]; ring
  have hp5 : p ≠ 5 := by
    rintro rfl
    exact h5 (hmU ▸ Dvd.dvd.mul_left hpU 9)
  have hp7 := seven_le_of_prime hp hp2 hp3 hp5
  by_cases hD : 2 ≤ 2 ^ a * 3 ^ b
  · -- the {2,3}-part split
    refine ⟨2 ^ a * 3 ^ b, H, by rw [hmU, hUH]; ring, hD, ?_, cop6 hH2 hH3, ?_⟩
    · -- the prime p divides H
      have hcop : Nat.Coprime p (2 ^ a * 3 ^ b) := by
        apply Nat.Coprime.mul_right
        · exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hp Nat.prime_two).mpr hp2)
        · exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hp Nat.prime_three).mpr hp3)
      have hpH : p ∣ H := hcop.dvd_of_dvd_mul_left (hUH ▸ hpU)
      have hH0 : H ≠ 0 := by rintro rfl; simp at hUH; omega
      exact le_trans hp7 (Nat.le_of_dvd (Nat.pos_of_ne_zero hH0) hpH)
    · intro _
      refine ⟨?_, ?_⟩
      · rcases Nat.eq_zero_or_pos a with ha | ha
        · rcases Nat.eq_zero_or_pos b with hb | hb
          · subst ha; subst hb; simp at hD
          · exact Or.inr (Dvd.dvd.mul_left (dvd_pow_self 3 hb.ne') _)
        · exact Or.inl (Dvd.dvd.mul_right (dvd_pow_self 2 ha.ne') _)
      · apply Nat.Coprime.mul_right
        · exact Nat.Coprime.pow_right _
            (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hH2))
        · exact Nat.Coprime.pow_right _
            (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hH3))
  · -- the least-prime split: U is prime to 6
    have h1 : 2 ^ a * 3 ^ b = 1 := by
      have : 0 < 2 ^ a * 3 ^ b := by positivity
      omega
    have hUH' : U = H := by rw [hUH, h1, one_mul]
    have hU6 : Nat.Coprime 6 U := hUH' ▸ cop6 hH2 hH3
    have hU1' : U ≠ 1 := by omega
    set D := U.minFac with hDdef
    have hDp : D.Prime := Nat.minFac_prime hU1'
    have hDU : D ∣ U := Nat.minFac_dvd U
    have hUDH : U = D * (U / D) := (Nat.mul_div_cancel' hDU).symm
    have hH1 : U / D ≠ 1 := by
      intro h
      rw [h, mul_one] at hUDH
      exact hnp (hUDH ▸ hDp)
    have hH0 : U / D ≠ 0 := by intro h; rw [h, mul_zero] at hUDH; omega
    have hHdvd : U / D ∣ U := Nat.div_dvd_of_dvd hDU
    have hDle : D ≤ U / D := by
      have hq := Nat.minFac_prime hH1
      exact le_trans (Nat.minFac_le_of_dvd hq.two_le (dvd_trans (Nat.minFac_dvd _) hHdvd))
        (Nat.minFac_le (Nat.pos_of_ne_zero hH0))
    have hbig : 1334 ≤ U / D := by
      by_contra hc
      have h' : U / D ≤ 1333 := by omega
      have : D * (U / D) ≤ 1333 * 1333 := Nat.mul_le_mul (le_trans hDle h') h'
      omega
    refine ⟨D, U / D, by rw [hmU, mul_assoc, ← hUDH], hDp.two_le, by omega,
      Nat.Coprime.coprime_dvd_right hHdvd hU6, fun h => absurd h (by omega)⟩

/-- the relation in `HeavyNine.classes` form, with X = 27y³ -/
theorem classes_of56 {m x : ℕ} {Q : ℕ} {A T : ℤ} (hg : gN m x = 9) (hQ : (Q, T.natAbs) ∈ NineCls)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + T) :
    ∃ y e : ℤ, (e = 1 ∨ e = -1) ∧ (x : ℤ) ^ 3 = 27 * y ^ 3 ∧ Lumen.HeavyNine.classes m ((x : ℤ) ^ 3) A e := by
  have h9 : 9 ∣ x ^ 2 := by
    have := Nat.gcd_dvd_right m (x ^ 2)
    unfold gN at hg
    rwa [hg] at this
  have h3 : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow (dvd_trans (by norm_num) h9)
  obtain ⟨k, rfl⟩ := h3
  have hT : ∀ t : ℕ, T.natAbs = t → T = t ∨ T = -t := fun t h => by omega
  simp only [NineCls, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hQ
  refine ⟨k, ?_⟩
  rcases hQ with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ <;>
  · rcases hT _ h with rfl | rfl
    · refine ⟨1, Or.inl rfl, by push_cast; ring, ?_⟩
      unfold Lumen.HeavyNine.classes
      push_cast at hR ⊢
      first
        | exact Or.inl (by linear_combination hR)
        | exact Or.inr (Or.inl (by linear_combination hR))
        | exact Or.inr (Or.inr (Or.inl (by linear_combination hR)))
        | exact Or.inr (Or.inr (Or.inr (Or.inl (by linear_combination hR))))
    · refine ⟨-1, Or.inr rfl, by push_cast; ring, ?_⟩
      unfold Lumen.HeavyNine.classes
      push_cast at hR ⊢
      first
        | exact Or.inl (by linear_combination hR)
        | exact Or.inr (Or.inl (by linear_combination hR))
        | exact Or.inr (Or.inr (Or.inl (by linear_combination hR)))
        | exact Or.inr (Or.inr (Or.inr (Or.inl (by linear_combination hR))))

/-- parity: 2 ∣ D → 2 ∤ X (m even forces x odd since gcd(x², m) = 9) -/
theorem odd_X {m x D H : ℕ} (hg : gN m x = 9) (hm : m = 9 * D * H) (hD : 2 ∣ D) : ¬ (2 : ℤ) ∣ (x : ℤ) ^ 3 := by
  intro h
  have h' : 2 ∣ x ^ 3 := by exact_mod_cast h
  have hx : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow h'
  have hm2 : 2 ∣ m := hm ▸ Dvd.dvd.mul_right (Dvd.dvd.mul_left hD 9) H
  have := Nat.dvd_gcd hm2 (dvd_pow hx two_ne_zero)
  unfold gN at hg
  rw [hg] at this
  omega

/-- C12.56 as the field `c12_56` states it -/
theorem c12_56_holds : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → ¬ 5 ∣ m → Cond56 m → 1 ≤ x → x < m →
    gN m x = 9 → (Q, T.natAbs) ∈ NineCls → (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + T →
    Window12 m ((x : ℤ) ^ 3) := by
  intro m x Q A T hm h5 hC _ _ hg hQ hR a
  obtain ⟨D, H, hmDH, hD, hH, h6, hfac⟩ := split56 m hm h5 hC
  obtain ⟨y, e, he, hy, hcl⟩ := classes_of56 hg hQ hR
  obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.mpr h6
  obtain ⟨i, j, hi, hij, hj, hZ⟩ := Lumen.NineTranslates.nine_translates (m : ℤ) ((x : ℤ) ^ 3) y A e H D u (-v) a
    hcl he hy (by rw [hmDH]; push_cast; ring) (by exact_mod_cast hD) (by exact_mod_cast hH)
    (by push_cast at huv; linear_combination huv)
    (fun h2 => odd_X hg hmDH (by exact_mod_cast h2)) (by exact_mod_cast hm)
    (fun hH' => by
      obtain ⟨h23, hc⟩ := hfac (by exact_mod_cast hH')
      obtain ⟨u', v', h'⟩ := Nat.isCoprime_iff_coprime.mpr hc
      refine ⟨by exact_mod_cast h23, u', -v', by linear_combination h'⟩)
  exact ⟨i, j, hi, hij, hj, by rw [← Z_eq_lab, ← Z_eq_lab]; exact hZ⟩

end F12S.Next.C56
