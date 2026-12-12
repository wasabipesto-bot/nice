# XII-2: the g = 4 slow families, kill test first (written 2026-12-12 03:57 UTC, before the work)

Notation: b the base, m = b − 1, L = ⌈b/5⌉, a nice two-run root n = [a]^u [c]^v needs u ≤ K(a), v ≤ J(c), u + v = L
(`DAN12/C12/SKETCH.md`). Family (exact definition used throughout): 4 | m, M = m/4, x = 2r with 0 < r < 2M and
r³ ≡ t (mod 2M), t ∈ {±1, ±2}. Equivalently x³ = P·m + 8t with 4 | P (P = 4p, p = (r³ − t)/(2M)); then
gcd(x², m) = 4 automatically. This is the dialogue's "g = 4, τ = 8t ∈ {±8, ±16}, 4 | P" (its T7/T10 filter).

## Step 1: kill test (hole (v) of the dialogue)

c = m − 2 at the LOW end, M = 2P (P prime), a in the family at the high end; every base ≤ 12,000 (further if
cheap), exact big integers, without the digit-sum congruence. For each end-passing word: values shared between the
three mirrored square segments of n² ([L+v, 2L), [L, L+v), [v, min(2v, L)), 5 positions trimmed at each boundary)
and the forced low digits of m − 2 (square 4k + 8, cube m − R_k + ε_k). Also every other segment of n², n³ against
the same forced digits, and a run over all a (not only the family) if cheap.
**Kill criterion:** one end-passing word with no such collision ⇒ the approach as stated is dead; write KILLTEST.md
with the word and stop.
Independent re-checks (my own code from the definitions, not the liaison's lib): (i) long runs (≥ 0.075·m) of
family digits only for M prime or 2·prime; (ii) the cross-end conic classification and point count on a sample.

## Step 2: plan for the proof (expected shape, to be revised by what is true)

1. Lemma 5 (2-adic digit sum) exactly; consequence: t = ±2 digits and M odd are dead in every base (exact algebra:
   r³ ≡ ±2 (mod 2M) forces M odd).
2. An *effective* reflection-wall lemma: replace the dialogue's equidistribution by an exact sweep of the symmetric
   pairs around a wall (the common residue moves as t·e²/(4M), the "no-collision" windows have width ≈ 2e/M, so two
   pairs at e ≈ 1 and e ≈ √M already force a collision). Expected output: explicit bounds J, K ≤ M/(2D)·(…) + O(√M)
   with explicit constants for each admissible wall modulus D, hence explicit closure whenever M has a small odd
   factor, 8 | M, or the quotient p has the wrong parity.
3. When M has no prime ≡ 1 (mod 3) (and 9 ∤ M), the family is {2, m − 2}: closed explicitly.
4. What remains (expected: M = 2P, P prime ≡ 1 mod 3, and thin sets of M with two large factors) needs the
   dialogue's Lemmas 4/6 (Weil on a conic, middle-segment strip); try to make them explicit or name the step.

**Kill criteria for step 2:** a lemma statement with a counterexample in check.py that cannot be repaired; or the
explicit wall lemma failing (then everything is asymptotic and I say which step is ineffective).
