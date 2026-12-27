import Band

/-!
# N13 leg C2 (ours): adapter from the contributed `Lumen.Band.band_separate` to the package's separation

The package's consumer `separateAG` states the separation with natural numbers `R W Q U V` (cast to the
integers in its conclusion), signed integers `r j C`, the guard `V ≤ U*R^10 ∨ (U*R^10 ∣ V ∧ r≠0)` and the
nonzero condition `r*U+j*V ≠ 0`; the contributed `Lumen.Band.separate` states it over the integers with the
weaker guard `V ≤ U*R^10 ∨ r ≠ 0` and the second comparison `V ≤ U*R^28 ∨ U*R^28 ∣ V`.
`separate_nat` carries the one to the other: naturals to integers by casts, the guard by projection (the r = 0
branch stays with the size alternative), the zero coefficient excluded as before. `band_both` is the producer
side, `Lumen.Band.both` with the scale written as the package writes it, for any base `b ≥ 2`.
-/
namespace Niceness.Fam

/-- The separation in the package's shape, at any `R ≥ 2`: the one-prime field is replaced by the second
comparison at `R^28`. -/
theorem separate_nat {R W Q U V : ℕ} (hR : 2 ≤ R) (up : 0 < U) (qp : 0 < Q)
    (eq : U*Q = R^42*W) (den : R^730 ∣ Q) {r j C : ℤ}
    (v : V ≤ U*R^10 ∨ (U*R^10 ∣ V ∧ r ≠ 0)) (w : V ≤ U*R^28 ∨ U*R^28 ∣ V)
    (hr : |r| ≤ (R:ℤ)) (hj : |j| ≤ (R:ℤ)) (hc : 0 < C) (hm : C < (R:ℤ)^700)
    (z : r*U+j*V ≠ 0) :
    ¬ (R:ℤ)^42*W ∣ C*(r*U+j*V) := by
  have eqn : (R:ℤ)^42*W = U*Q := by exact_mod_cast eq.symm
  have hd : (R:ℤ)^730 ∣ Q := by exact_mod_cast den
  refine Lumen.Band.separate (by exact_mod_cast hR) (by exact_mod_cast up) (by positivity)
    (by exact_mod_cast qp) eqn hd hc hm hr hj z ?_ ?_
  · rcases v with h|h
    · exact Or.inl (by exact_mod_cast h)
    · exact Or.inr h.2
  · rcases w with h|h
    · exact Or.inl (by exact_mod_cast h)
    · exact Or.inr (by exact_mod_cast h)

/-- The producer side: a band of start `b^s` and width `b^l` against the modulus `(b^g)^42*b^w` has a scale
that satisfies both comparisons, at `R^10` and at `R^28`, against any `U = b^u`; any base `b ≥ 2`. -/
theorem band_both {b g w s l u : ℕ} (hb : 2 ≤ b)
    (fits : b^s * b^l ∣ ((b^g)^42 * b^w)^2) :
    (((b^g)^42*b^w)^2/(b^s*b^l) ≤ b^u*(b^g)^10 ∨ b^u*(b^g)^10 ∣ ((b^g)^42*b^w)^2/(b^s*b^l)) ∧
    (((b^g)^42*b^w)^2/(b^s*b^l) ≤ b^u*(b^g)^28 ∨ b^u*(b^g)^28 ∣ ((b^g)^42*b^w)^2/(b^s*b^l)) :=
  Lumen.Band.both b g w s l u hb fits

end Niceness.Fam
