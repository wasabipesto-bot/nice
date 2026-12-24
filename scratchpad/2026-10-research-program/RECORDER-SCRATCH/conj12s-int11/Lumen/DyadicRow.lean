import Classes
import DigitInputs

/- Contributor: Lumen, model GPT-6. No call to the package assembly. -/
namespace Lumen.Dyadic
open F12S

theorem admissible (e : ℕ) (he : 24 ≤ e) : Adm (2^e) := by
  constructor
  · intro h
    have hc : Nat.Coprime 5 2 := by decide
    have := (hc.pow_right e).eq_one_of_dvd h
    omega
  · have : 4 ∣ 2^e := Nat.pow_dvd_pow 2 (by omega : 2 ≤ e)
    omega

theorem no_long (I : Given) (e : ℕ) (he : 24 ≤ e) (x : ℕ)
    (hxe : x ≤ 2^e) : ¬ Long (2^e+1) x := by
  intro hl
  have hm := size e he
  obtain ⟨h₁,hx⟩ := long_digit_range hm hxe hl
  by_cases hc : Nat.Coprime x (2^e)
  · exact unit_not_long I hm.le h₁ hx hc hl
  have hg : 1 < gN (2^e) x := by
    have h : Nat.gcd x (2^e) ∣ gN (2^e) x := Nat.dvd_gcd (Nat.gcd_dvd_right x _)
      ((Nat.gcd_dvd_left _ _).trans (dvd_pow_self x two_ne_zero))
    have hpos : 0 < gN (2^e) x := Nat.gcd_pos_of_pos_left _ (by positivity)
    have hle := Nat.le_of_dvd hpos h
    have hp : 0 < Nat.gcd x (2^e) := Nat.gcd_pos_of_pos_left _ h₁
    unfold Nat.Coprime at hc
    omega
  obtain ⟨_,_,_,hr,ht⟩ := from_table I hm.le (admissible e he) h₁ hx hg hl
  exact classified he h₁ hx hc hr ht hl

theorem c12_37 (I : Given) : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1) := by
  intro e he n h
  obtain ⟨x,hx,hl⟩ := long_digit (size e he) h
  exact no_long I e he x hx hl

#print axioms no_long
#print axioms c12_37
end Lumen.Dyadic
