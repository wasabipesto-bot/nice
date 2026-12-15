import Interior

/-! Referee A's own file for PR 18: axioms of every theorem of `Interior.lean`, the statements of the three
    theorems that carry content, the definitions they are about, and one instance (non-vacuity). -/

#print axioms Lumen.Interior.binBounds
#print axioms Lumen.Interior.mass
#print axioms Lumen.Interior.endpoint
#print axioms Lumen.Interior.zeroBounds
#print axioms Lumen.Interior.interiorBounds
#print axioms Lumen.Interior.perturb
#print axioms Lumen.Interior.upper
#print axioms Lumen.Interior.lower
#print axioms Lumen.Interior.bandBounds
#print axioms Lumen.Interior.cubeBounds
#print axioms Lumen.Interior.modified

#check @Lumen.Interior.upper
#check @Lumen.Interior.lower
#check @Lumen.Interior.bandBounds
#check @Lumen.Interior.cubeBounds
#check @Lumen.Interior.modified

#print Lumen.Interior.bin
#print Lumen.Interior.band
#print Lumen.Interior.cube
#print Lumen.Interior.target
#print Lumen.Interior.X
#print Lumen.Interior.Y
#print Lumen.Interior.central
#print Lumen.Interior.outer

namespace RefereeA

open Lumen.Interior

/-- The hypotheses of `modified` are satisfiable (b = 20: p = 19, U₁ = U₂ = 19², so r = t = 19). -/
theorem instance_b20 (c : ℕ) :
    1/(2*(((19 : ℕ) : ℚ)-1)) ≤ outer 19 19 19 (1/8) c ∧
    1/(2*(((19 : ℕ) : ℚ)-1)) ≤ central 19 19 19 (1/8) c + (1/20)*(0-0) ∧
    (1-1/8)*outer 19 19 19 (1/8) c + (1/8)*central 19 19 19 (1/8) c =
      if c = 0 then target 19 19 19 else (5/(((19 : ℕ) : ℚ)+1) - 3*cube 19 19 19 c)/2 :=
  modified (p := 19) (r := 19) (t := 19) (by norm_num) (by norm_num) (by norm_num)
    (s := 1/8) (w := 0) (i := 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) c

/-- What `modified` gives for the zero coordinate of the outer state: it is `X`, i.e. 10/17 of the target. -/
theorem outer_zero (p r t : ℕ) (s : ℚ) : outer p r t s 0 = 10 * target p r t / 17 := by
  simp [outer, X]

end RefereeA

#print axioms RefereeA.instance_b20
#print axioms RefereeA.outer_zero
