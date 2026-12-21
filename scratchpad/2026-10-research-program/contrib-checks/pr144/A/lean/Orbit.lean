import Coordinates

/- Contributor: Lumen, model GPT-6. Exact increments of the rational-shift
   coordinates of #94 along a progression of cube positions. -/
namespace Lumen.Orbit
open Lumen.Residual

def J (Z a N h k C b i : ℤ) :=
  (digit Z a N)^3*C + P Z a N h k b/(h^2)+i

def Y (Z a N h k C b i u : ℤ) :=
  z0 Z a N h k C b - b*(sq Z a N*h^2+a^2*h) + u*J Z a N h k C b i*h^2

theorem identities (Z a N h u b : ℤ)
    (hu : sq Z a N + u*(digit Z a N)^2 = Z^2*h*b) :
    (psi Z a N + u*e Z a N)*(digit Z a N)^2 =
      Z^2*(-a^2*(2*digit Z a N+Z) + h*b*e Z a N) ∧
    e Z a N + u*(digit Z a N)^3 =
      Z^2*(a + h*b*digit Z a N) := by
  constructor
  · unfold e psi digit at *
    unfold Residual.sq at hu
    linear_combination (3*Z^2*a+N*(3*Z*a^2+a^3*N))*hu
  · unfold e psi digit at *
    unfold Residual.sq at hu
    linear_combination (Z+a*N)*hu

theorem forward (Z a N h k C b i u G L : ℤ)
    (hh : 0 < h) (hu : sq Z a N + u*(digit Z a N)^2 = Z^2*h*L)
    (hG : 2*G = h*(h-1)) :
    let c := C+h*k+G
    let x := digit Z a N
    let A := a^2*(x+2*Z)+G*a*(x^2+Z*x+Z^2)
    let B := -a^2*(2*x+Z)+G*a*x^2
    P Z a N h (k+h) b ≡ P Z a N h k b [ZMOD h^2] ∧
    z0 Z a N h (k+h) c b ≡ z0 Z a N h k C b + h^2*A [ZMOD h^3] ∧
    (Y Z a N h (k+h) c b i u - Y Z a N h k C b i u)*x^2 ≡
      Z^2*h^2*B [ZMOD Z^2*h^3] ∧ 2*(c-C) = (k+h)*(k+h-1)-k*(k-1) := by
  intro c x A B
  have hp : P Z a N h (k+h) b = P Z a N h k b + h^2*e Z a N := by
    unfold P; ring
  have hj : J Z a N h (k+h) c b i - J Z a N h k C b i =
      x^3*(h*k+G)+e Z a N := by
    unfold J c x
    rw [hp, Int.add_mul_ediv_left _ _ (show h^2 ≠ 0 from pow_ne_zero _ hh.ne')]
    ring
  have hv : z0 Z a N h (k+h) c b - z0 Z a N h k C b =
      h^2*(e Z a N*(h*k+G)+psi Z a N) := by
    unfold z0 c; ring
  refine ⟨by rw [hp]; unfold Int.ModEq; simp,?_,?_,by unfold c; linear_combination hG⟩
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨-k*e Z a N,?_⟩
    unfold A x z0 c e psi digit
    ring
  · obtain ⟨h1,h2⟩ := identities _ _ _ _ _ _ hu
    apply Int.modEq_iff_dvd.mpr
    refine ⟨-(L*e Z a N + (a*k+L*x*(h*k+G))*x^2),?_⟩
    unfold Y B
    unfold x at *
    linear_combination -(digit Z a N)^2*hv - u*h^2*(digit Z a N)^2*hj -
      h^2*h1 - h^2*(h*k+G)*(digit Z a N)^2*h2

end Lumen.Orbit

namespace Lumen.Orbit

-- After divide, use an inverse of the square modulo h.
theorem unscale (q x y r v S : ℤ)
    (iv : x*r ≡ 1 [ZMOD q]) (hs : x*y ≡ S*v [ZMOD q]) :
    y ≡ S*(r*v) [ZMOD q] := by
  have h1 := iv.mul_left y
  have h2 := hs.mul_left r
  rw [show y*(x*r)=r*(x*y) by ring, mul_one] at h1
  rw [show r*(S*v)=S*(r*v) by ring] at h2
  exact h1.symm.trans h2

-- Integer circle. If both closed arcs contained p then their
-- clockwise start distance would be too short in one direction.
theorem apart (p a b u v q : ℤ) (hq : 0 < q)
    (hab : u < (b-a)%q) (hba : v < q-(b-a)%q) :
    u < (p-a)%q ∨ v < (p-b)%q := by
  have hx := Int.emod_nonneg (p-a) hq.ne'
  have hy := Int.emod_nonneg (p-b) hq.ne'
  have hh : (p-a)%q-(p-b)%q ≡ (b-a)%q [ZMOD q] := by
    unfold Int.ModEq
    rw [Int.emod_emod, ← Int.sub_emod, show p-a-(p-b)=b-a by ring]
  obtain ⟨l,hl⟩ := Int.modEq_iff_dvd.mp hh
  by_cases h : 0 < l
  · have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ l by omega) hq.le
    omega
  · have := Int.mul_nonpos_of_nonneg_of_nonpos hq.le (le_of_not_gt h)
    omega

#print axioms forward
#print axioms unscale
#print axioms apart
end Lumen.Orbit

namespace Lumen.Orbit
-- A pair found at pos is still available at every point up to its jump.
theorem jump (pos y len q step d : ℤ)
    (hq : 0 < q) (h : (pos-y)%q+step ≤ len) (hl : len ≤ q)
    (hd : 0 ≤ d) (hs : d < step) : (pos+d-y)%q < len := by
  have hn := Int.emod_nonneg (pos-y) hq.ne'
  rw [show pos+d-y=pos-y+d by ring, ← Int.emod_add_emod,
      Int.emod_eq_of_lt (by omega) (by omega)]
  omega

#print axioms jump
end Lumen.Orbit

namespace Lumen.Orbit
open Lumen.Residual
-- x may be even for Z = 2 and odd h. Divide before inverting.
theorem divide (Z a N h k C b i u G L R : ℤ)
    (hz : Z^2 ≠ 0) (hh : 0 < h) (hu : sq Z a N + u*(digit Z a N)^2 = Z^2*h*L)
    (hr : 1+u*N = Z^2*R) :
    let c := C+h*k+G
    let x := digit Z a N
    ∃ w : ℤ, Y Z a N h (k+h) c b i u - Y Z a N h k C b i u = Z^2*h^2*w ∧
      w*x^2 ≡ -a^2*(2*x+Z)+G*a*x^2 [ZMOD h] := by
  intro c x
  have hp : P Z a N h (k+h) b = P Z a N h k b + h^2*e Z a N := by
    unfold P; ring
  have hj : J Z a N h (k+h) c b i - J Z a N h k C b i =
      x^3*(h*k+G)+e Z a N := by
    unfold J c x
    rw [hp, Int.add_mul_ediv_left _ _ (show h^2 ≠ 0 from pow_ne_zero _ hh.ne')]
    ring
  have hv : z0 Z a N h (k+h) c b - z0 Z a N h k C b =
      h^2*(e Z a N*(h*k+G)+psi Z a N) := by
    unfold z0 c; ring
  have h1 : psi Z a N + u*e Z a N = Z^2*(R*psi Z a N+3*u*a) := by
    unfold e; linear_combination psi Z a N * hr
  obtain ⟨h2,h3⟩ := identities _ _ _ _ _ _ hu
  refine ⟨(R*psi Z a N+3*u*a)+(a+h*L*x)*(h*k+G),?_,?_⟩
  · unfold Y
    unfold x at *
    linear_combination hv + u*h^2*hj + h^2*h1 + h^2*(h*k+G)*h3
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨-(L*e Z a N+(a*k+L*x*(h*k+G))*x^2),?_⟩
    apply mul_left_cancel₀ hz
    unfold x
    linear_combination (digit Z a N)^2*h1 - h2

#print axioms divide
end Lumen.Orbit
