-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace Lumen.Residual
set_option maxHeartbeats 3000000

def digit (Z a N : ℤ) := Z+a*N
def sq (Z a N : ℤ) := 2*Z*a+a^2*N
def psi (Z a N : ℤ) := 3*Z*a^2+a^3*N
def e (Z a N : ℤ) := 3*Z^2*a+N*psi Z a N
def P (Z a N h k b : ℤ) := h*e Z a N*k+psi Z a N-b*sq Z a N*h
def z0 (Z a N h k C b : ℤ) :=
  h^2*e Z a N*C+h*psi Z a N*k+a^3+b*sq Z a N*h^2
def cube (x m k C : ℤ) := x^3*(C*m^2+k*m+1)

-- Clear m^2 in A = j + t. Here v is floor(P/h^2)+i.
theorem lift (Z a N h k C b v : ℤ) :
    let x := digit Z a N
    let m := h*N
    cube x m k C - b*x^2*m =
      (x^3*C+v)*m^2+(P Z a N h k b-h^2*v)*N^2+
      ((Z^3*k-b*Z^2)*m+3*Z^2*a*N+Z^3) := by
  dsimp [digit, cube, P, sq, e, psi]
  ring

-- Clear m^3 in the cell, using x^2 in place of its residue.
theorem cell (Z a N h k C b : ℤ) :
    let x := digit Z a N
    let m := h*N
    cube x m k C + b*x^2*m^2 =
      z0 Z a N h k C b*N^3 + (Z^3*C+b*Z^2)*m^2 +
      3*Z^2*a*k*N*m+3*Z*a^2*N^2+Z^3*k*m+3*Z^2*a*N+Z^3 := by
  dsimp [digit, cube, z0, sq, e, psi]
  ring

-- Clear m^3 in D Rj/m = F/m - b x^2/m^2 - t/m + uj/h.
theorem address (m Z R j u N F b x t : ℤ)
    (hR : Z^2*R = 1+u*N) (hF : F-b*x^2*m = j*m^2+t) :
    Z^2*R*j*m^2 = F-b*x^2*m-t+u*N*j*m^2 := by
  linear_combination j*m^2*hR-hF

-- Shifting N by D h^2 l preserves the lift remainder, but
-- contributes a^3 l/h times u to the square address modulo one.
theorem shift (Z a N h k b D l : ℤ) :
    P Z a (N+D*h^2*l) h k b ≡
      P Z a N h k b + D*h^2*l*a^3 [ZMOD D*h^3] := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨a^2*l*(b-k*(3*Z+2*a*N+a*D*h^2*l)), ?_⟩
  unfold P e psi sq
  ring

theorem stable (Z a N h k C b D l : ℤ) :
    z0 Z a (N+D*h^2*l) h k C b ≡
      z0 Z a N h k C b [ZMOD D*h^3] := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨-a^2*l*(h*C*(3*Z+2*a*N+a*D*h^2*l)+a*k+b*h), ?_⟩
  unfold z0 e psi sq
  ring

#print axioms lift
#print axioms cell
#print axioms address
#print axioms shift
#print axioms stable

-- In the sheared test, after multiplying the binomial coefficient
-- by m, replacing its numerator by n*x changes it by a multiple of m.
theorem binomial (m x R n l : ℤ) (hi : R*x^2 ≡ 1 [ZMOD m]) :
    (n*R+m*l)*x^3 ≡ n*x [ZMOD m] := by
  obtain ⟨b,hb⟩ := Int.modEq_iff_dvd.mp hi
  apply Int.modEq_iff_dvd.mpr
  refine ⟨n*x*b-l*x^3, ?_⟩
  linear_combination n*x*hb

-- The address determines the integer part needed in (2) modulo m.
theorem locate (m d R j p : ℤ) (hi : R*d ≡ 1 [ZMOD m]) :
    d*(R*j-m*p) ≡ j [ZMOD m] := by
  obtain ⟨b,hb⟩ := Int.modEq_iff_dvd.mp hi
  apply Int.modEq_iff_dvd.mpr
  refine ⟨j*b+d*p, ?_⟩
  linear_combination j*hb

#print axioms binomial
#print axioms locate
end Lumen.Residual
