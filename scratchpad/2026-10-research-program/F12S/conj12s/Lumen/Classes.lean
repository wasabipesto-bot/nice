import Affine
import Six

/- Contributor: Lumen, model GPT-6. Specialize both lists to the dyadic row. -/
namespace Lumen.Dyadic
open F12S

theorem size (e : ℕ) (he : 24 ≤ e) : 16000000 < 2^e :=
  lt_of_lt_of_le (show 16000000 < 2^24 by decide) (Nat.pow_le_pow_right (by decide) he)

theorem factor (e r : ℕ) (h : r ≤ e) : (↑(2^e : ℕ) : ℤ) = 2^r*2^(e-r) := by
  push_cast
  rw [← pow_add, Nat.add_sub_of_le h]

theorem even_digit {e x : ℕ} (he : 24 ≤ e) (hc : ¬ Nat.Coprime x (2^e))
    (hg : gN (2^e) x ≤ 10) :
    gN (2^e) x = 4 ∧ ∃ y : ℤ, (x : ℤ) = 2*y ∧ ¬ 2 ∣ y^3 := by
  have hd : 2 ∣ x := by
    by_contra hn
    exact hc ((Nat.coprime_two_left.mpr (by rw [Nat.odd_iff]; omega)).symm.pow_right e)
  obtain ⟨y,rfl⟩ := hd
  have hd16 : 16 ∣ 2^e := Nat.pow_dvd_pow 2 (by omega : 4 ≤ e)
  have hy : ¬ 2 ∣ y := by
    rintro ⟨v,rfl⟩
    have hf : 16 ∣ gN (2^e) (2*(2*v)) :=
      Nat.dvd_gcd hd16 ⟨v^2,by ring⟩
    have hpos : 0 < gN (2^e) (2*(2*v)) :=
      Nat.gcd_pos_of_pos_left _ (by positivity)
    omega
  have h4 : 4 ∣ gN (2^e) (2*y) :=
    Nat.dvd_gcd (by omega) ⟨y^2,by ring⟩
  have h8 : ¬ 8 ∣ gN (2^e) (2*y) := by
    intro h
    have hs := h.trans (Nat.gcd_dvd_right (2^e) ((2*y)^2))
    rw [mul_pow] at hs
    exact hy (Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^2 by omega))
  have hpos : 0 < gN (2^e) (2*y) := Nat.gcd_pos_of_pos_left _ (by positivity)
  refine ⟨by omega, y, by push_cast; rfl, ?_⟩
  intro h
  exact hy (Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ y^3 by exact_mod_cast h))

theorem four_cases (Q u : ℕ) (h : (4,Q,u) ∈ ElevenT) :
    (Q = 1 ∧ u = 8) ∨ (Q = 1 ∧ u = 16) ∨ (Q = 2 ∧ u = 16) := by
  simpa [ElevenT] using h

theorem aff {e x : ℕ} (he : 24 ≤ e) (h₁ : 1 ≤ x) (hx : x < 2^e)
    (y s : ℤ) (hy : (x : ℤ) = 2*y) (hs : s = 1 ∨ s = -1)
    (hd : (2 : ℤ)^(e-2) ∣ y^3-s) : Blocked (2^e) x := by
  have hm : (↑(2^e : ℕ) : ℤ) = 4*2^(e-2) := by simpa using factor e 2 (by omega)
  let t : ℤ := 2^(e-13)
  have ht : 1 ≤ t := by have : 0 < t := by unfold t; positivity
                        omega
  have hmt : (↑(2^e : ℕ) : ℤ) = 8192*t := by simpa [t] using factor e 13 (by omega)
  have heq : (2 : ℤ)^e = 8192*t := by simpa using hmt
  rcases small _ hm hx h₁ y s hy hs hd with h|h|h|h
  · rw [heq, h]; exact two t ht
  · rw [heq, show (x : ℤ) = -2+8192*t by omega]; exact last t ht
  · rw [heq, show (x : ℤ) = 2+4096*t by omega]; exact plus t ht
  · rw [heq, show (x : ℤ) = -2+4096*t by omega]; exact minus t ht

theorem signed (u : ℤ) (t : ℕ) (h : u.natAbs = t) :
    ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ u = t*s := by
  rcases le_total 0 u with h'|h'
  · exact ⟨1, Or.inl rfl, by rw [mul_one]; omega⟩
  · exact ⟨-1, Or.inr rfl, by rw [mul_neg_one]; omega⟩


theorem classified {e x Q : ℕ} {A τ : ℤ} (he : 24 ≤ e) (h₁ : 1 ≤ x) (hx : x < 2^e)
    (hc : ¬ Nat.Coprime x (2^e)) (hr : F12S.Rel (2^e) x (gN (2^e) x) Q A τ)
    (ht : (gN (2^e) x,Q,τ.natAbs) ∈ ElevenT ∨
       (2^e < 10^9 ∧ (gN (2^e) x,Q,τ.natAbs) ∈ ResidT)) :
    ¬ Long (2^e+1) x := by
  intro hl
  have hm := size e he
  have hg := (Address.long (by omega) h₁ hx hl).1
  obtain ⟨hg4,y,hy,ho⟩ := even_digit he hc hg
  rw [hg4] at hr ht
  unfold F12S.Rel at hr
  rw [hy] at hr
  push_cast at hr
  have h2 : (2 : ℤ)^e = 4*2^(e-2) := by simpa using factor e 2 (by omega)
  apply Blocked.short hm.le h₁ hx _ hl
  push_cast
  rcases ht with ht|⟨hb,ht⟩
  · rw [h2] at hr
    rcases four_cases Q _ ht with ⟨rfl,habs⟩|⟨rfl,habs⟩|⟨rfl,habs⟩
    · obtain ⟨s,hs,rfl⟩ := signed _ _ habs
      apply aff he h₁ hx y s hy hs
      refine ⟨2*A,?_⟩
      push_cast at hr
      linarith
    · obtain ⟨s,_,rfl⟩ := signed _ _ habs
      exfalso
      apply ho
      refine ⟨2^(e-2)*A+s,?_⟩
      push_cast at hr
      linarith
    · obtain ⟨s,hs,rfl⟩ := signed _ _ habs
      apply aff he h₁ hx y s hy hs
      refine ⟨A,?_⟩
      push_cast at hr
      linarith
  · have h30 : e ≤ 29 := by
      by_contra! h
      have := Nat.pow_le_pow_right (by decide : 0 < 2) (show 30 ≤ e by omega)
      omega
    obtain ⟨rfl,habs⟩ : Q = 1 ∧ τ.natAbs = 24 := by simpa [ResidT] using ht
    obtain ⟨s,hs,rfl⟩ := signed _ _ habs
    have h : (↑(2^e : ℕ) : ℤ) = 2*2^(e-1) := by simpa using factor e 1 (by omega)
    have ha : (2 : ℤ)^e = 2*2^(e-1) := by simpa using h
    rw [ha] at hr
    push_cast at hr
    have hd : (2 : ℤ)^(e-1) ∣ y^3 - 3*s := ⟨A,by linarith⟩
    simpa using residual (e-1) (by omega) (by omega) h h₁ hx y s hy hs hd

#print axioms classified
end Lumen.Dyadic
