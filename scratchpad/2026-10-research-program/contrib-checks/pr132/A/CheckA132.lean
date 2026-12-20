import Apply
import F12S.Remaining9

/-! Referee A, PR 132: axioms of the main theorems, the part of the field `c12_55f` that `fours` gives,
and that this part never meets the four residual shapes of `F12S.c12_55f_of_shapes`. -/

open F12S

/-- the statement of the field `c12_55f` (verbatim from `Remaining7`), restricted to moduli having an odd
divisor t, 7 ≤ t ≤ 3000, with 2t ∣ m: this is what `fours` proves of the field -/
theorem checkA132_field_part : ∀ m x (A τ : ℤ), 9 * 10 ^ 12 ≤ m → Adm m → 1 ≤ x → x < m → gN m x = 4 →
    Rel m x 4 2 A τ → τ.natAbs = 16 → Int.gcd 2 A = 1 →
    (∃ t, Odd t ∧ 7 ≤ t ∧ t ≤ 3000 ∧ 2 * t ∣ m) → ¬ Long (m + 1) x := by
  intro m x A τ hm _ h1 hx _ hR hτ _ ⟨t, ho, ht, hu, hd⟩
  exact Lumen.CubePair.fours hm h1 hx hR hτ ho ht hu hd

theorem checkA132_cop {t : ℕ} (ho : Odd t) (k : ℕ) : Nat.Coprime t (2 ^ k) :=
  ((Nat.coprime_two_left.mpr ho).pow_left k).symm

/-- the divisor hypothesis of `fours` (odd t, 7 ≤ t ≤ 3000, 2t ∣ m, m ≥ 9·10¹²) is never met at the four shapes
left open by `c12_55f_of_shapes` -/
theorem checkA132_disjoint (m t : ℕ) (hm : 9 * 10 ^ 12 ≤ m)
    (hS : IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ F12S.Next.IsGPow2 3 m)
    (ho : Odd t) (ht : 7 ≤ t) (hu : t ≤ 3000) (hd : 2 * t ∣ m) : False := by
  have htm : t ∣ m := dvd_trans (dvd_mul_left t 2) hd
  norm_num at hm
  rcases hS with ⟨P, hP, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩
  · have hc : Nat.Coprime t (2 ^ 2) := checkA132_cop ho 2
    have h' : t ∣ 2 ^ 2 * P := by simpa using htm
    have htP : t ∣ P := by
      first
        | exact hc.dvd_of_dvd_mul_left h'
        | exact hc.dvd_of_dvd_mul_right h'
        | exact hc.dvd_of_dvd_mul_left (by rwa [mul_comm] at h')
        | exact hc.dvd_of_dvd_mul_right (by rwa [mul_comm] at h')
    rcases hP.eq_one_or_self_of_dvd t htP with h | h <;> omega
  · have hc : Nat.Coprime t (2 ^ 3) := checkA132_cop ho 3
    have h' : t ∣ 2 ^ 3 * P := by simpa using htm
    have htP : t ∣ P := by
      first
        | exact hc.dvd_of_dvd_mul_left h'
        | exact hc.dvd_of_dvd_mul_right h'
        | exact hc.dvd_of_dvd_mul_left (by rwa [mul_comm] at h')
        | exact hc.dvd_of_dvd_mul_right (by rwa [mul_comm] at h')
    rcases hP.eq_one_or_self_of_dvd t htP with h | h <;> omega
  · have := (checkA132_cop ho i).eq_one_of_dvd htm
    omega
  · have hc := checkA132_cop ho i
    have ht3 : t ∣ 3 := by
      first
        | exact hc.dvd_of_dvd_mul_left htm
        | exact hc.dvd_of_dvd_mul_right htm
        | exact hc.dvd_of_dvd_mul_left (by rwa [mul_comm] at htm)
        | exact hc.dvd_of_dvd_mul_right (by rwa [mul_comm] at htm)
    have := Nat.le_of_dvd (by norm_num) ht3
    omega

#check @Lumen.CubePair.no_long
#check @Lumen.CubePair.fours
#check @Lumen.CubePair.shape
#print axioms Lumen.CubePair.no_long
#print axioms Lumen.CubePair.fours
#print axioms Lumen.CubePair.shape
#print axioms Lumen.CubePair.force
#print axioms checkA132_field_part
#print axioms checkA132_disjoint
#print axioms F12S.c12_55f_of_shapes
#print axioms F12S.conj12_of_remaining9
