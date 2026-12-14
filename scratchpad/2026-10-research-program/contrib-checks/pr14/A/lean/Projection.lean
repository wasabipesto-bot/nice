import Continuity
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/- The companion Continuity.lean is the unchanged file from PR 2.
   See reproduce.sh for the temporary two-module build. -/

namespace Lumen.Runs
open Filter Topology Finset Lumen.Density

/-- After the upper junction cluster, the coefficient equals the
    leading retained digit to the relevant power. The arbitrary
    prefix enters only through a telescoping sum. -/
theorem top_sum (a : ℕ → ℤ) (ha : a 0 = 0) (t p : ℕ) :
    (∑ i ∈ range (t+1), (a (i+1) - a i))^p = a (t+1)^p := by
  rw [sum_range_sub, ha, sub_zero]

/-- m = g q, g = gcd(X,m). No fixed nonzero multiplier less
    than the order q can give zero modulo m. -/
theorem separated {m X g q j : ℤ} (hg : g = ↑(X.gcd m))
    (gp : 0 < g) (hm : m = g*q) (hj : j ≠ 0) (small : |j| < q) :
    ¬m ∣ j*X := by
  intro h
  have h' : m ∣ j*g := by
    rw [hg, Int.gcd_eq_gcd_ab, mul_add, ← mul_assoc, ← mul_assoc]
    exact dvd_add (dvd_mul_of_dvd_left h _)
      (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  rw [hm, mul_comm j] at h'
  have qj := Int.dvd_of_mul_dvd_mul_left gp.ne' h'
  exact small.not_ge (Int.le_of_dvd (abs_pos.mpr hj) ((dvd_abs _ _).mpr qj))

/-- The whole progression of possible remainders stays at distance
    at least g from zero. -/
theorem far {m X g q j : ℤ} (hg : g = ↑(X.gcd m))
    (gp : 0 < g) (hm : m = g*q) (hj : j ≠ 0) (small : |j| < q) (k : ℤ) :
    g ≤ |j*X - m*k| := by
  have hn : j*X - m*k ≠ 0 := by
    intro h
    exact separated hg gp hm hj small ⟨k, sub_eq_zero.mp h⟩
  apply Int.le_of_dvd (abs_pos.mpr hn)
  rw [dvd_abs, hg]
  exact dvd_sub (dvd_mul_of_dvd_right (Int.gcd_dvd_left X m) _)
    (dvd_mul_of_dvd_left (Int.gcd_dvd_right X m) _)

/-- The background has only a marginal law. No joint limit for hits
    between the background and the linear blocks is in this definition.
    mass denotes the integral of the good density divided by capacity c. -/
def WithBackground (c length mass : ℝ) : Prop :=
  ∃ (good back lin hits : ℕ → ℝ) (ρ : ℝ),
    Tendsto good atTop (𝓝 (c*mass)) ∧
    Tendsto back atTop (𝓝 ((1-c)*length)) ∧
    Tendsto lin atTop (𝓝 (ρ*length)) ∧
    Tendsto hits atTop (𝓝 (ρ*(c*mass))) ∧
    Tendsto (fun n => good n + lin n + back n) atTop (𝓝 length) ∧
    Tendsto hits atTop (𝓝 0)

theorem remove_background {c w m : ℝ} (hc : 0 < c)
    (h : WithBackground c w m) : LocalLaw w m := by
  obtain ⟨a,b,l,t,r,ha,hb,hl,ht,hs,h0⟩ := h
  have hadd : c*m + r*w + (1-c)*w = w :=
    tendsto_nhds_unique ((ha.add hl).add hb) hs
  have hhit : r*(c*m) = 0 := tendsto_nhds_unique ht h0
  have hz : (r/c)*m = 0 := by
    rcases mul_eq_zero.mp hhit with hr | hm
    · simp [hr]
    · simp [(mul_eq_zero.mp hm).resolve_left hc.ne']
  have he : m + r/c*w = w := by
    field_simp
    linarith
  refine ⟨fun _ => m, fun _ => (r/c)*w, fun _ => 0, r/c,
    tendsto_const_nhds, tendsto_const_nhds, ?_, ?_, tendsto_const_nhds⟩
  · rw [hz]
    exact tendsto_const_nhds
  · simp only [he]
    exact tendsto_const_nhds

/-- Conditional endgame for a continuous strip profile, in units of
    the total mass left after subtracting the uniform background. -/
theorem obstruction_with_background {ι : Type} (S : Finset ι) (s : ι → Strip)
    {R c : ℝ} (hR : 0 < R) (hc : 0 < c) (Q : ℝ → ℝ → ℝ)
    (hb : Bounds R (profile S s) Q) (hm : 0 < Q 0 R) (hl : Q 0 R < R)
    (hloc : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ R →
      ∃ u v : ℝ, a ≤ u ∧ u < v ∧ v ≤ b ∧ WithBackground c (v-u) (Q u v)) :
    False := by
  apply obstruction S s hR Q hb hm hl
  intro a b ha hab hb'
  obtain ⟨u,v,hu,huv,hv,H⟩ := hloc a b ha hab hb'
  exact ⟨u,v,hu,huv,hv,remove_background hc H⟩

#print axioms top_sum
#print axioms separated
#print axioms far
#print axioms remove_background
#print axioms obstruction_with_background

end Lumen.Runs
