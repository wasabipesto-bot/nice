import CoverSeven

/- Contributor: Lumen, model GPT-6. The full finite 7·2^i row from six hypotheses. -/
namespace Lumen.Seven
open F12S Lumen.Dyadic

theorem size (i : ℕ) (hi : 22 ≤ i) : 16000000 < 7*2^i :=
  lt_of_lt_of_le (show 16000000 < 7*2^22 by decide)
    (Nat.mul_le_mul_left 7 (Nat.pow_le_pow_right (by decide) hi))

theorem adm (i : ℕ) (hi : 22 ≤ i) : Adm (7*2^i) := by
  have hc : Nat.Coprime 5 (7*2^i) :=
    (show Nat.Coprime 5 7 by decide).mul_right ((show Nat.Coprime 5 2 by decide).pow_right i)
  have hd : 4 ∣ 2^i := Nat.pow_dvd_pow 2 (by omega : 2 ≤ i)
  exact ⟨fun h => by have := hc.eq_one_of_dvd h; omega, by omega⟩

theorem restrict_g {i x : ℕ} (hi : 22 ≤ i) (h : gN (7*2^i) x ≤ 10) :
    ¬ 3 ∣ gN (7*2^i) x ∧ ¬ 8 ∣ gN (7*2^i) x ∧ ¬ 4 ∣ x := by
  have hn : ¬ 4 ∣ x := by
    rintro ⟨k,rfl⟩
    have hf : 16 ∣ 2^i := Nat.pow_dvd_pow 2 (by omega : 4 ≤ i)
    have hd : 16 ∣ gN (7*2^i) (4*k) :=
      Nat.dvd_gcd (by omega) ⟨k^2,by ring⟩
    have hpos : 0 < gN (7*2^i) (4*k) := Nat.gcd_pos_of_pos_left _ (by positivity)
    omega
  refine ⟨?_,?_,hn⟩
  · intro h3
    have hc : Nat.Coprime 3 (7*2^i) :=
      (show Nat.Coprime 3 7 by decide).mul_right ((show Nat.Coprime 3 2 by decide).pow_right i)
    have := hc.eq_one_of_dvd (h3.trans (Nat.gcd_dvd_left _ (x^2)))
    omega
  · intro h8
    have hsq : 8 ∣ x^2 := h8.trans (Nat.gcd_dvd_right _ _)
    obtain ⟨y,rfl⟩ := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^2 by omega)
    rw [mul_pow] at hsq
    have := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^2 by omega)
    omega

theorem sign (u : ℤ) (t : ℕ) (h : u.natAbs = t) :
    ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ u = t*s := by
  rcases le_total 0 u with h'|h'
  · exact ⟨1, Or.inl rfl, by rw [mul_one]; omega⟩
  · exact ⟨-1, Or.inr rfl, by rw [mul_neg_one]; omega⟩

theorem by_list {i x Q : ℕ} {A τ : ℤ} (hi : 22 ≤ i) (hi' : i ≤ 43)
    (hx : 1 ≤ x) (hx' : x < 7*2^i)
    (hr : F12S.Rel (7*2^i) x (gN (7*2^i) x) Q A τ)
    (ht : (gN (7*2^i) x,Q,τ.natAbs) ∈ ElevenT ++ ResidT) :
    ¬ Long (7*2^i+1) x := by
  intro hl
  have hm := size i hi
  obtain ⟨h3,h8,h4⟩ := restrict_g hi (Address.long (by omega) hx hx' hl).1
  have hcases : ∀ t ∈ ElevenT ++ ResidT, ¬ 3 ∣ t.1 → ¬ 8 ∣ t.1 →
      (t.1 = 7 ∧ t.2.1 = 1 ∧ t.2.2 = 49) ∨
      (t.1 = 4 ∧ ((t.2.1 = 1 ∧ t.2.2 = 8) ∨ (t.2.1 = 2 ∧ t.2.2 = 16) ∨
        (t.2.1 = 1 ∧ t.2.2 = 16) ∨ (t.2.1 = 1 ∧ t.2.2 = 24))) := by decide
  have hh := hcases _ ht h3 h8
  dsimp only at hh
  have hxl : (0 : ℤ) < x := by omega
  have hxu : (x : ℤ) < 7*2^i := by exact_mod_cast hx'
  apply short hm.le hx hx' _ hl
  push_cast
  unfold F12S.Rel at hr
  rcases hh with ⟨hg,rfl,hab⟩|⟨hg,ht'⟩
  · have hd : 7 ∣ x^2 := hg ▸ (show gN (7*2^i) x ∣ x^2 from Nat.gcd_dvd_right _ _)
    have h7 : 7 ∣ (x : ℤ) := by
      exact_mod_cast (show Nat.Prime 7 by decide).dvd_of_dvd_pow hd
    obtain ⟨s,hs,rfl⟩ := sign _ _ hab
    rw [hg] at hr
    push_cast at hr
    exact sevens i s x hxl hxu (all_valid i hi hi' s hs) h7 ⟨7*A,by linarith⟩
  · have hd : 4 ∣ x^2 := hg ▸ (show gN (7*2^i) x ∣ x^2 from Nat.gcd_dvd_right _ _)
    have h2 : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^2 by omega)
    have h2' : 2 ∣ (x : ℤ) := by exact_mod_cast h2
    rw [hg] at hr
    rcases ht' with ⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      exact fours i hi s x hs hxl hxu (all_valid i hi hi' s hs) h2' ⟨2*A,by linarith⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      exact fours i hi s x hs hxl hxu (all_valid i hi hi' s hs) h2' ⟨A,by linarith⟩
    · obtain ⟨s,_,rfl⟩ := sign _ _ hab
      obtain ⟨y,rfl⟩ := h2
      push_cast at hr
      have hp : (2 : ℤ)^i = 4*2^(i-2) := by
        rw [show (4 : ℤ) = 2^2 by decide, ← pow_add, Nat.add_sub_of_le (by omega)]
      rw [hp] at hr
      have hv : (2 : ℤ) ∣ (y : ℤ)^3 := ⟨7*2^(i-2)*A+s,by linarith⟩
      have := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^3 by exact_mod_cast hv)
      omega
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      exact absurd (show (7 : ℤ) ∣ (x : ℤ)^3 - 24*s from ⟨4*2^i*A,by linarith⟩)
        (no_three x s hs)

theorem no_long (I : Given) (i : ℕ) (hi : 22 ≤ i) (hi' : i ≤ 43) (x : ℕ)
    (hxe : x ≤ 7*2^i) : ¬ Long (7*2^i+1) x := by
  intro hl
  have hm := size i hi
  obtain ⟨h₁,hx⟩ := long_digit_range hm hxe hl
  by_cases hc : Nat.Coprime x (7*2^i)
  · exact unit_not_long I hm.le h₁ hx hc hl
  have hg : 1 < gN (7*2^i) x := by
    have h : Nat.gcd x (7*2^i) ∣ gN (7*2^i) x := Nat.dvd_gcd (Nat.gcd_dvd_right x _)
      ((Nat.gcd_dvd_left _ _).trans (dvd_pow_self x two_ne_zero))
    have hpos : 0 < gN (7*2^i) x := Nat.gcd_pos_of_pos_left _ (by positivity)
    have hle := Nat.le_of_dvd hpos h
    have hp : 0 < Nat.gcd x (7*2^i) := Nat.gcd_pos_of_pos_left _ h₁
    unfold Nat.Coprime at hc
    omega
  obtain ⟨_,_,_,hr,ht⟩ := from_table I hm.le (adm i hi) h₁ hx hg hl
  exact by_list hi hi' h₁ hx hr (List.mem_append.mpr (ht.imp_right And.right)) hl

theorem c12_58 (I : Given) : ∀ i, 22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1) := by
  intro i hi hi' n h
  obtain ⟨x,hx,hl⟩ := long_digit (size i hi) h
  exact no_long I i hi hi' x hx hl

#print axioms by_list
#print axioms no_long
#print axioms c12_58
end Lumen.Seven
