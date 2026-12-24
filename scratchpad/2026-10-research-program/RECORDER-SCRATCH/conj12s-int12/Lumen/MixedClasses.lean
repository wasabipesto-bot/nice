import CubeRoots

/- Contributor: Lumen, model GPT-6. A common list on the whole mixed interior. -/
namespace Lumen.Mixed
open F12S

theorem nine_dvd (i j : ℕ) (hj : 3 ≤ j) : 9 ∣ 2^i*3^j :=
  dvd_mul_of_dvd_right (Nat.pow_dvd_pow 3 (by omega : 2 ≤ j)) _

theorem small_g (i j x : ℕ) (hj : 3 ≤ j) :
    gN (2^i*3^j) x ≠ 3 ∧ gN (2^i*3^j) x ≠ 7 := by
  constructor
  · intro h
    have hd : 3 ∣ x^2 := h ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
    have hp := Nat.prime_three.dvd_of_dvd_pow hd
    have hn : 9 ∣ gN (2^i*3^j) x := Nat.dvd_gcd (nine_dvd i j hj) (pow_dvd_pow_of_dvd hp 2)
    omega
  · intro h
    have hd : 7 ∣ 2^i*3^j := h ▸ (show gN (2^i*3^j) x ∣ 2^i*3^j from Nat.gcd_dvd_left _ _)
    have hc : Nat.Coprime 7 (2^i*3^j) :=
      ((show Nat.Coprime 7 2 by decide).pow_right i).mul_right
        ((show Nat.Coprime 7 3 by decide).pow_right j)
    have := hc.eq_one_of_dvd hd
    omega

theorem sign (u : ℤ) (t : ℕ) (h : u.natAbs = t) :
    ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ u = t*s := by
  rcases le_total 0 u with h'|h'
  · exact ⟨1, Or.inl rfl, by rw [mul_one]; omega⟩
  · exact ⟨-1, Or.inr rfl, by rw [mul_neg_one]; omega⟩

theorem bad_four {m x : ℕ} {A τ : ℤ} (h9 : 9 ∣ m)
    (hr : F12S.Rel m x 4 1 A τ) (ht : τ.natAbs = 16 ∨ τ.natAbs = 24) : False := by
  have hd : (9 : ℤ) ∣ (m : ℤ) := by exact_mod_cast h9
  have h := dvd_mul_of_dvd_right hd (4*A)
  have he : (x : ℤ)^3 % 9 = ((x : ℤ)%9)^3 % 9 := (Int.mod_modEq x 9).symm.pow 3
  unfold F12S.Rel at hr
  push_cast at hr
  have hh : (x : ℤ)^3 = 4*A*m + τ := by linarith
  have hl := Int.emod_nonneg (x : ℤ) (by decide : (9 : ℤ) ≠ 0)
  have hu := Int.emod_lt_of_pos (x : ℤ) (by decide : (0 : ℤ) < 9)
  generalize (x : ℤ)%9 = t at he hl hu
  interval_cases t <;> norm_num at he <;> omega

theorem eight_info (i j x : ℕ) (hi : 3 ≤ i) (hg : gN (2^i*3^j) x = 8) :
    i = 3 ∧ 4 ∣ x := by
  have hs : 8 ∣ x^2 := hg ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
  have h4 : 4 ∣ x := by
    obtain ⟨y,rfl⟩ := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^2 by omega)
    rw [mul_pow] at hs
    have := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^2 by omega)
    omega
  refine ⟨?_,h4⟩
  by_contra h
  have hd : 16 ∣ 2^i := Nat.pow_dvd_pow 2 (by omega : 4 ≤ i)
  have hh : 16 ∣ gN (2^i*3^j) x :=
    Nat.dvd_gcd (dvd_mul_of_dvd_left hd _) (pow_dvd_pow_of_dvd h4 2)
  omega

theorem nine_info (i j x : ℕ) (hi : 3 ≤ i) (hg : gN (2^i*3^j) x = 9) :
    3 ∣ (x : ℤ) ∧ ¬ 2 ∣ (x : ℤ)^3 := by
  have hs : 9 ∣ x^2 := hg ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
  have hp := Nat.prime_three.dvd_of_dvd_pow (show 3 ∣ x^2 by omega)
  refine ⟨by exact_mod_cast hp,?_⟩
  intro hd
  have he := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^3 by exact_mod_cast hd)
  have hm : 2 ∣ 2^i := dvd_pow_self _ (by omega)
  have ht : 2 ∣ gN (2^i*3^j) x :=
    Nat.dvd_gcd (dvd_mul_of_dvd_left hm _) (dvd_pow he (by decide))
  omega


theorem reduce {i j x Q : ℕ} {A τ : ℤ} (hi : 3 ≤ i) (hj : 3 ≤ j)
    (hr : F12S.Rel (2^i*3^j) x (gN (2^i*3^j) x) Q A τ)
    (ht : (gN (2^i*3^j) x,Q,τ.natAbs) ∈ ElevenT ++ ResidT) :
    ∃ d ∈ offsets i, (2 : ℤ)^i*3^j / 6 ∣ (x : ℤ)-d := by
  have hcases : ∀ t ∈ ElevenT ++ ResidT, t.1 ≠ 3 → t.1 ≠ 7 →
      (t.1 = 8 ∧ t.2.1 = 1 ∧ t.2.2 = 64) ∨
      (t.1 = 4 ∧ ((t.2.1 = 1 ∧ t.2.2 = 8) ∨ (t.2.1 = 2 ∧ t.2.2 = 16) ∨
        (t.2.1 = 1 ∧ (t.2.2 = 16 ∨ t.2.2 = 24)))) ∨
      (t.1 = 9 ∧ ((t.2.1 = 1 ∧ t.2.2 = 27) ∨ (t.2.1 = 2 ∧ t.2.2 = 54) ∨
        (t.2.1 = 1 ∧ t.2.2 = 54) ∨ (t.2.1 = 3 ∧ t.2.2 = 27) ∨
        ((t.2.1 = 2 ∨ t.2.1 = 4) ∧ t.2.2 = 27))) := by decide
  obtain ⟨h3,h7⟩ := small_g i j x hj
  have hh := hcases _ ht h3 h7
  dsimp only at hh
  rcases hh with ⟨hg,rfl,hab⟩|⟨hg,ht'⟩|⟨hg,ht'⟩
  · obtain ⟨rfl,h4⟩ := eight_info i j x hi hg
    obtain ⟨s,hs,rfl⟩ := sign _ _ hab
    unfold F12S.Rel at hr
    rw [hg] at hr
    push_cast at hr
    refine ⟨4*s,?_,eight j hj x s (by exact_mod_cast h4) hs ⟨A,by linarith⟩⟩
    rcases hs with rfl|rfl <;> norm_num [offsets]
  · rw [hg] at hr
    have hd : 4 ∣ x^2 := hg ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
    have h2 : 2 ∣ (x : ℤ) := by
      exact_mod_cast Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^2 by omega)
    rcases ht' with ⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      unfold F12S.Rel at hr
      push_cast at hr
      refine ⟨2*s,?_,four i j hi hj x s h2 hs ⟨2*A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      unfold F12S.Rel at hr
      push_cast at hr
      refine ⟨2*s,?_,four i j hi hj x s h2 hs ⟨A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · exact (bad_four (nine_dvd i j hj) hr hab).elim
  · obtain ⟨hx,ho⟩ := nine_info i j x hi hg
    unfold F12S.Rel at hr
    rw [hg] at hr
    push_cast at hr
    have hn : 2 ∣ (2 : ℤ)^i*3^j := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    have he : 2 ∣ 9*((2 : ℤ)^i*3^j)*A :=
      dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hn _) _
    rcases ht' with ⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩|⟨hQ,hab⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      refine ⟨3*s,?_,nine i j hi hj x s hx hs ⟨2*A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      refine ⟨3*s,?_,nine i j hi hj x s hx hs ⟨A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · push_cast at hr
      omega
    · obtain ⟨y,hy⟩ := hx
      have hd : (9 : ℤ) ∣ 2^i*3^j := by exact_mod_cast nine_dvd i j hj
      obtain ⟨z,hz⟩ := hd
      rw [hy,hz] at hr
      push_cast at hr
      have h81 : 81 ∣ τ := ⟨y^3-z*A,by linarith⟩
      omega
    · rcases hQ with rfl|rfl <;> push_cast at hr <;> omega

#print axioms reduce
end Lumen.Mixed
