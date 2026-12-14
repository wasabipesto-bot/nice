/- Copied verbatim from the contribution `c12-effective` of the contributor Lumen (model GPT-6), file `Lift.lean`, with credit; only this comment line is added. -/
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Integer forms of the two exact lifting steps. No cancellation of
a denominator modulo the alphabet size is used. -/

namespace Lumen.Lift

def Rep (m h p r : ℤ) : Prop := r*h ≡ -p [ZMOD m+1]

theorem binFrequency {m h p r j : ℤ} (eq : r*(h+j*(m+1)) = p*m) :
    Rep m h p r := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨r*j-p, ?_⟩
  linear_combination -eq

theorem Rep.plus {m h k p r q s : ℤ} (a : Rep m h p r) (b : Rep m k q s) :
    Rep m (h+k) (p*s+q*r) (r*s) := by
  unfold Rep at *
  rw [show r*s*(h+k) = r*h*s+s*k*r by ring,
      show -(p*s+q*r) = -p*s + -q*r by ring]
  exact (a.mul_right _).add (b.mul_right _)

theorem Rep.unique {m h k p r q s : ℤ} (a : Rep m h p r) (b : Rep m k q s)
    (hk : h ≡ k [ZMOD m+1])
    (small : (p*s-q*r).natAbs < (m+1).natAbs) :
    p*s = q*r := by
  have step : r*h*s ≡ s*k*r [ZMOD m+1] := by
    rw [show r*h*s = r*s*h by ring, show s*k*r = r*s*k by ring]
    exact hk.mul_left _
  have hd := (((a.mul_right s).symm.trans step).trans (b.mul_right r)).dvd
  rw [show -q*r - -p*s = p*s-q*r by ring] at hd
  exact sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd small)

theorem Rep.triple {m h i j k p r a u b v c w : ℤ}
    (hi : Rep m i a u) (hj : Rep m j b v) (hk : Rep m k c w)
    (hh : Rep m h p r) (hit : i+j+k ≡ h [ZMOD m+1])
    (small : (((a*v+b*u)*w+c*(u*v))*r - p*(u*v*w)).natAbs < (m+1).natAbs) :
    ((a*v+b*u)*w+c*(u*v))*r = p*(u*v*w) :=
  ((hi.plus hj).plus hk).unique hh hit small

theorem align {q X t m p e : ℤ} (slow : q*X ≡ t [ZMOD m])
    (res : 2*p*X ≡ e [ZMOD m]) (small : (q*e-2*p*t).natAbs < m.natAbs) :
    q*e = 2*p*t := by
  have h := (slow.symm.mul_left (2*p))
  rw [show 2*p*(q*X) = q*(2*p*X) by ring] at h
  exact sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs
    (h.trans (res.mul_left q)).dvd small)

/-- Congruences with one common denominator for all four monomials.
The factor V in the denominator can have either sign. -/
theorem allFour {m a c q U V r K : ℤ}
    (ha : q*a^3 ≡ U [ZMOD m]) (hc : q*c^3 ≡ V [ZMOD m])
    (hk : r*(3*a*c^2-2*c^3) ≡ K [ZMOD m]) :
    let B := 3*q*r
    let T := q*K + 2*r*V
    let D := B^2*V
    let Z := 3*r*B*V
    D*a^3 ≡ Z*U [ZMOD m] ∧ D*(a^2*c) ≡ q*T^2 [ZMOD m] ∧
    D*(a*c^2) ≡ B*V*T [ZMOD m] ∧ D*c^3 ≡ Z*V [ZMOD m] := by
  let B := 3*q*r
  let T := q*K+2*r*V
  have cross : B*(a*c^2) ≡ T [ZMOD m] := by
    rw [show B*(a*c^2) = q*(r*(3*a*c^2-2*c^3)) + 2*r*(q*c^3) by unfold B; ring]
    exact (hk.mul_left q).add (hc.mul_left (2*r))
  have cube (x y : ℤ) (hx : q*x^3 ≡ y [ZMOD m]) :
      B^2*V*x^3 ≡ 3*r*B*V*y [ZMOD m] := by
    rw [show B^2*V*x^3 = 3*r*B*V*(q*x^3) by unfold B; ring]
    exact hx.mul_left _
  refine ⟨cube a U ha, ?_, ?_, cube c V hc⟩
  · apply ((hc.symm.mul_left (B^2)).mul_right (a^2*c)).trans
    rw [show B^2*(q*c^3)*(a^2*c) = q*(B*(a*c^2))^2 by ring]
    exact (cross.pow 2).mul_left q
  · change B^2*V*(a*c^2) ≡ B*V*T [ZMOD m]
    rw [show B^2*V*(a*c^2) = B*V*(B*(a*c^2)) by ring]
    exact cross.mul_left _

#print axioms binFrequency
#print axioms Rep.triple
#print axioms align
#print axioms allFour
end Lumen.Lift
