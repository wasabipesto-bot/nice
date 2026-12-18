-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace Lumen.JointCutoff

/-- Remove an arbitrary common factor, including a nonprimitive step. -/
theorem remove (m x h z u : ℤ) (hh : h = (m.gcd x : ℤ)) (hm : m = h*z)
    (hn : h ≠ 0) : m ∣ x*u ↔ z ∣ u := by
  have h₁ : h ∣ x := hh.symm ▸ Int.gcd_dvd_right m x
  obtain ⟨y,hy⟩ := h₁
  have hb := hh.trans (Int.gcd_eq_gcd_ab m x)
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨m.gcdA x*u+k*m.gcdB x,?_⟩
    apply mul_left_cancel₀ hn
    linear_combination u*hb + (m.gcdB x)*hk + (m.gcdA x*u+k*m.gcdB x)*hm
  · rintro ⟨k,hk⟩
    exact ⟨y*k, by rw [hy,hm,hk]; ring⟩

/-- The denominator r of the original quadratic mode is characterized by
    the exact set of its multiples. No reduction of the indices is needed. -/
theorem denominator (m X q h z R l n t r j : ℤ)
    (hh : h = (m.gcd (q^2*X) : ℤ)) (hm : m = h*z) (hn : h ≠ 0)
    (ht : t = (z.gcd (l+n*R) : ℤ)) (hz : z = t*r) (ht0 : t ≠ 0) :
    m ∣ j*q^2*(l+n*R)*X ↔ r ∣ j := by
  rw [show j*q^2*(l+n*R)*X = (q^2*X)*((l+n*R)*j) by ring]
  exact (remove _ _ _ _ _ hh hm hn).trans (remove _ _ _ _ _ ht hz ht0)

/-- Bound the factor removed from the original modulus. -/
theorem factor (m X q h d : ℤ) (hh : h = (m.gcd (q^2*X) : ℤ))
    (hd : d = (m.gcd X : ℤ)) : h ∣ q^2*d := by
  have hm : h ∣ m := hh.symm ▸ Int.gcd_dvd_left m (q^2*X)
  have hx : h ∣ q^2*X := hh.symm ▸ Int.gcd_dvd_right m (q^2*X)
  rw [hd, Int.gcd_eq_gcd_ab]
  rw [show q^2*(m*m.gcdA X+X*m.gcdB X) =
      (q^2*m.gcdA X)*m + m.gcdB X*(q^2*X) by ring]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_right hm) (Int.dvd_mul_of_dvd_right hx)

/-- If R is invertible modulo z, gcd(z,nR) divides n. -/
theorem axis (R s z n k : ℤ) (hinv : R*s = 1+z*k) :
    (z.gcd (n*R) : ℤ) ∣ n := by
  have h := Int.dvd_add (Int.dvd_mul_of_dvd_right (b:=s) (Int.gcd_dvd_right z (n*R)))
    (Int.dvd_mul_of_dvd_right (b:=-n*k) (Int.gcd_dvd_left z (n*R)))
  rwa [show s*(n*R)+(-n*k)*z = n by linear_combination n*hinv] at h

#print axioms denominator
#print axioms factor
#print axioms axis
end Lumen.JointCutoff
