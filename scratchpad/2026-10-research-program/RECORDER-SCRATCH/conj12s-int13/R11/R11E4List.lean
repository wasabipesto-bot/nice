import R11E1Ineq
import R11E2Rel
import R11E3Refl

/-!
# Round 11, leg L19: E4 `even_end_list` (EB §2.2, the table)

An even digit `x = 2y` with an end `≥ E8 P`: E1 gives `P ∤ x` and (7) for `Z = y³` at error `.127`; `P ∤ y³`; E2
gives `QY = 8Ph + t` with `Q ≤ 9`, `Q ≠ 8`, `gcd(h, Q) = 1`, `0 < |t| ≤ 17`, `|t| ≠ 16` for even `Q`; E3 excludes odd
`Q`, so `Q ∈ {2, 4, 6}`. Reducing modulo 8 (`y³` odd, or divisible by 8) gives the table; at `Q = 6`, `|t| = 6`
would put `3` in `h` (`P ≠ 3`), against `gcd(h, 6) = 1` (`l19_list`). Helpers carry the prefix `l19_`.
-/

namespace F12S.R11

open F12S

/-- the table of EB §2.2 from `QY = 8Ph + t`, `Q ∈ {2, 4, 6}` -/
theorem l19_list {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {y Q : ℕ} {h t : ℤ} (hQ : Q = 2 ∨ Q = 4 ∨ Q = 6)
    (hco : Int.gcd h Q = 1) (ht0 : t ≠ 0) (ht : |t| ≤ 17) (h16 : |t| ≠ 16)
    (hrel : (Q : ℤ) * (y : ℤ) ^ 3 = 8 * P * h + t) : EndList Q t y := by
  have ht' := abs_le.mp ht
  have h16' : t ≠ 16 ∧ t ≠ -16 := by
    constructor <;> intro e <;> rw [e] at h16 <;> norm_num at h16
  -- `Q = 6` excludes `|t| = 6`
  have h66 : Q = 6 → t ≠ 6 ∧ t ≠ -6 := by
    intro hQ6
    subst hQ6
    have key : ∀ u : ℤ, (8 : ℤ) * ((P : ℤ) * h) = 3 * u → False := by
      intro u hu
      have h3 : (3 : ℤ) ∣ 8 * ((P : ℤ) * h) := ⟨u, hu⟩
      rcases Int.prime_three.dvd_or_dvd h3 with h8 | hPh
      · have := Int.le_of_dvd (by norm_num) h8
        omega
      · rcases Int.prime_three.dvd_or_dvd hPh with h3P | h3h
        · have h3P' : (3 : ℕ) ∣ P := by exact_mod_cast h3P
          rcases hP.eq_one_or_self_of_dvd 3 h3P' with e | e <;> omega
        · obtain ⟨u', v', huv⟩ := Int.isCoprime_iff_gcd_eq_one.mpr hco
          obtain ⟨k, hk⟩ := h3h
          rw [hk] at huv
          push_cast at huv
          have h31 : (3 : ℤ) ∣ 1 := ⟨u' * k + 2 * v', by linarith⟩
          norm_num at h31
    constructor
    · intro e
      rw [e] at hrel
      exact key (2 * (y : ℤ) ^ 3 - 2) (by push_cast at hrel; linarith)
    · intro e
      rw [e] at hrel
      exact key (2 * (y : ℤ) ^ 3 + 2) (by push_cast at hrel; linarith)
  have hrel' : (Q : ℤ) * ((y : ℤ) ^ 3) = 8 * ((P : ℤ) * h) + t := by rw [hrel]; ring
  rcases Nat.even_or_odd y with hye | hyo
  · right
    refine ⟨hye, hQ, ?_⟩
    obtain ⟨a, ha⟩ := hye
    have hY : (y : ℤ) ^ 3 = 8 * ((a : ℤ) ^ 3) := by rw [ha]; push_cast; ring
    rw [hY] at hrel'
    generalize (a : ℤ) ^ 3 = c at hrel'
    generalize (P : ℤ) * h = w at hrel'
    have h8 : t = 8 ∨ t = -8 := by
      rcases hQ with rfl | rfl | rfl <;> push_cast at hrel' <;> omega
    rcases h8 with e | e <;> rw [e] <;> first | norm_num | decide | simp
  · left
    refine ⟨hyo, ?_⟩
    obtain ⟨a, ha⟩ := hyo
    have hY : (y : ℤ) ^ 3 = 2 * (4 * (a : ℤ) ^ 3 + 6 * (a : ℤ) ^ 2 + 3 * a) + 1 := by rw [ha]; push_cast; ring
    rw [hY] at hrel'
    generalize 4 * (a : ℤ) ^ 3 + 6 * (a : ℤ) ^ 2 + 3 * a = c at hrel'
    generalize (P : ℤ) * h = w at hrel'
    rcases hQ with rfl | rfl | rfl
    · left
      refine ⟨rfl, ?_⟩
      push_cast at hrel'
      have : t = 2 ∨ t = -2 ∨ t = 6 ∨ t = -6 ∨ t = 10 ∨ t = -10 ∨ t = 14 ∨ t = -14 := by omega
      rcases this with e | e | e | e | e | e | e | e <;> rw [e] <;> first | norm_num | decide | simp
    · right; left
      refine ⟨rfl, ?_⟩
      push_cast at hrel'
      have : t = 4 ∨ t = -4 ∨ t = 12 ∨ t = -12 := by omega
      rcases this with e | e | e | e <;> rw [e] <;> first | norm_num | decide | simp
    · right; right
      refine ⟨rfl, ?_⟩
      have h6 := h66 rfl
      push_cast at hrel'
      have : t = 2 ∨ t = -2 ∨ t = 10 ∨ t = -10 ∨ t = 14 ∨ t = -14 := by omega
      rcases this with e | e | e | e | e | e <;> rw [e] <;> first | norm_num | decide | simp

/-- **E4** `even_end_list` (EB §2.2, the table): an even digit `x = 2y` with an end `≥ E8 P` has an end relation of
the list -/
theorem even_end_list {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ∃ (Q : ℕ) (h t : ℤ), EndRel P (x / 2) Q h t := by
  obtain ⟨hPx, h7⟩ := end_ineq hP hP2 hx1 hxm hev hend
  have hPZ : ¬ (P : ℤ) ∣ ((x / 2 : ℕ) : ℤ) ^ 3 := by
    intro hd
    have hPi := Nat.prime_iff_prime_int.mp hP
    have h1 := hPi.dvd_of_dvd_pow hd
    have h2 : P ∣ x / 2 := by exact_mod_cast h1
    apply hPx
    obtain ⟨r, hr⟩ := hev
    have hx2 : x = 2 * (x / 2) := by omega
    rw [hx2]
    exact Dvd.dvd.mul_left h2 2
  obtain ⟨Q, h, t, hQ1, hQ9, hQ8, -, hco, ht0, ht17, h16, hrel⟩ := rel_of_ineq hP hP2 hPZ (by norm_num) h7
  have hQe : Even Q := by
    by_contra hQo
    rw [Nat.not_even_iff_odd] at hQo
    exact end_Qodd hP hP2 hx1 hxm hev hend hQo hQ9 ht0 ht17 hrel
  have hQ : Q = 2 ∨ Q = 4 ∨ Q = 6 := by
    obtain ⟨r, hr⟩ := hQe
    omega
  exact ⟨Q, h, t, hrel, hco, l19_list hP hP2 hQ hco ht0 ht17 (h16 hQe) hrel⟩

end F12S.R11
