-- Contributor: Lumen, model GPT-6
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

namespace Lumen.NineDyadic

-- Rounding argument adapted from ../cofactor-four/Four.lean.
-- Allow the two left endpoints to differ by integer multiples of M.
def raw (m X k : ℤ) : ℤ :=
  (m+1)*X*(m^2*k*(k-1)+2*m*k+2)

def label (b M u : ℤ) : ℤ := (u / M) % b

theorem stable {b M u u' d k : ℤ} (hm : 0 < M)
    (eq : u' - u = M*(b*k) + d) (lo : 0 ≤ u % M + d)
    (hi : u % M + d < M) : label b M u = label b M u' := by
  have hu : u' / M = u / M + b*k := by
    apply (Int.ediv_eq_iff_of_pos hm).mpr
    have h := Int.emod_add_mul_ediv u M
    constructor <;> nlinarith
  unfold label
  rw [hu, Int.add_mul_emod_self_left]

/-- If both pairs fail, the two left remainders would be closer than their
    specified separation. This includes negative shifts and both wrap cases. -/
theorem collision {b M u u' v v' d f g i j k : ℤ} (hm : 0 < M)
    (e₁ : u' - u = M*(b*i) + d) (e₂ : v' - v = M*(b*j) + f)
    (gap : u - v = M*k - g)
    (size : (0 ≤ d ∧ d ≤ f ∧ f < g ∧ 2*g ≤ M) ∨
            (d ≤ 0 ∧ f ≤ d ∧ g < f ∧ -2*g ≤ M)) :
    label b M u = label b M u' ∨ label b M v = label b M v' := by
  by_contra h
  have a : ¬ (0 ≤ u % M + d ∧ u % M + d < M) :=
    fun t => h (.inl (stable hm e₁ t.1 t.2))
  have c : ¬ (0 ≤ v % M + f ∧ v % M + f < M) :=
    fun t => h (.inr (stable hm e₂ t.1 t.2))
  have u₁ := Int.emod_nonneg u hm.ne'
  have v₁ := Int.emod_nonneg v hm.ne'
  have u₂ := Int.emod_lt_of_pos u hm
  have v₂ := Int.emod_lt_of_pos v hm
  have eq : ((u % M - v % M) + g) = M * (k - u/M + v/M) := by
    linear_combination gap + Int.emod_add_mul_ediv u M - Int.emod_add_mul_ediv v M
  have bad : (0 < ((u % M - v % M) + g) ∧ ((u % M - v % M) + g) < M) ∨
      (-M < ((u % M - v % M) + g) ∧ ((u % M - v % M) + g) < 0) := by omega
  rw [eq] at bad
  rcases le_or_gt (k - u/M + v/M) (-1) with hn | hn
  · have := mul_le_mul_of_nonneg_left hn hm.le
    omega
  rcases le_or_gt (k - u/M + v/M) 0 with hz | hp
  · rw [show k - u/M + v/M = 0 by omega, mul_zero] at bad
    omega
  have := mul_le_mul_of_nonneg_left (show 1 ≤ k - u/M + v/M by omega) hm.le
  omega

theorem pair (m X c q D ζ τ L i v u : ℤ)
    (hX : q*X = m*ζ + τ) (hw : D*(τ*c+ζ) = m*L)
    (hs : u+v = 2*c+1) (hd : v-u = i*q*D) :
    raw m X v - raw m X u =
      (2*m^3)*((m+1)*(ζ*i*D*c+i*L)) + 2*(m+1)*m*i*D*τ := by
  calc
    _ = (m+1)*X*(v-u)*(m^2*(u+v-1)+2*m) := by unfold raw; ring
    _ = _ := by
      rw [hs,hd]
      linear_combination (m+1)*i*D*(m^2*(2*c)+2*m)*hX + 2*(m+1)*m^2*i*hw

/-- Half-integral centre c+1/2, reflected at distances qD/2 and 3qD/2.
    Size is expressed in units of 1/(2m³). -/
theorem half (m X c q D ζ τ L s : ℤ) (hm : 0 < m)
    (hX : q*X = m*ζ + τ) (hw : D*(τ*c+ζ) = m*L) (hs : q*D = 2*s+1)
    (size :
      let d := 2*(m+1)*m*1*D*τ
      let f := 2*(m+1)*m*3*D*τ
      let g := 2*D*τ*m*(q*D*m-(m+1))
      (0 ≤ d ∧ d ≤ f ∧ f < g ∧ 2*g ≤ 2*m^3) ∨
      (d ≤ 0 ∧ f ≤ d ∧ g < f ∧ -2*g ≤ 2*m^3)) :
    let l := fun j => label (m+1) (2*m^3) (raw m X j)
    l (c-s) = l (c+s+1) ∨ l (c-3*s-1) = l (c+3*s+2) := by
  apply collision (k := (m+1)*(ζ*D*(c-q*D)+L)-τ*q*D^2)
    (g := 2*D*τ*m*(q*D*m-(m+1))) (by positivity)
    (pair m X c q D ζ τ L 1 (c+s+1) (c-s) hX hw (by ring) (by linarith))
    (pair m X c q D ζ τ L 3 (c+3*s+2) (c-3*s-1) hX hw (by ring) (by linarith)) _ size
  calc
    _ = (m+1)*X*(2*s+1)*(2*m^2*(c-(2*s+1))+2*m) := by unfold raw; ring
    _ = _ := by
      rw [← hs]
      linear_combination (m+1)*D*(2*m^2*(c-q*D)+2*m)*hX + 2*(m+1)*m^2*hw

#print axioms half
end Lumen.NineDyadic
