# Referee B, pull request 176: before reading the proof

Written from the statement ("Result and scope" of NOTES.md, main ee2a9408) and our definitions only
(`EX/CONDITIONAL.md` §0, `EX/Q-SQUARES.md` §1 table of I_b, `PUBLIC/OPEN.md` P13, `EXPERIMENTS.md` EX.1, EX.6).

## The statement, with every quantifier

Fix τ ∈ (0, 1]. There are η = η(τ) > 0 and b₀ = b₀(τ) such that for every admissible base b ≥ b₀
(b mod 5 ≠ 1, b mod 4 ≠ 3; prime power or not, even or odd), with L = ⌈b/5⌉ (= ⌊(b+3)/5⌋ for admissible b),
N = b^L, for every S ⊆ {0, …, L−1} with |S| ≥ τL and every choice of units c_j mod b (j ∈ S):

  |E_(n∈A_b) e(Σ_(j∈S) c_j d_(L+j)(n³)²/b)| ≤ N^(−η),

and the same for the uniform average over each single class n ≡ a (mod b − 1) inside I_b (A_b is a union of such
classes, so the class form implies the A_b form). The reading I hold the text to: η depends on τ only, b₀ on τ only,
uniform over S (placement included: endpoints 0 and L − 1) and over the units. Our Lemma Q restricts S to
[.01L, .99L]; the claim is wider. Our (O1) asks only (1/2 − τ′)L < |S| ≤ .98L.

Definitions used (ours): I_b = the n with len(n²) + len(n³) = b; on I_b n has L digits; b = 5L − r, r ∈ {0,1,2,3}:
I_b = [b^(L−1/3), b^L), [b^(L−1/2), b^(L−1/3)), [b^(L−2/3), b^(L−1/2)), [b^(L−1), b^(L−2/3)) for r = 0, 1, 2, 3
(integer endpoints by exact comparison of n² and n³ lengths, not by real powers). A_b = {n ∈ I_b :
n²(n+1) ≡ b(b−1)/2 (mod b−1)}. d_j(u) = ⌊u/b^j⌋ mod b.

## Units: trivial bound and square-root cancellation

- Trivial bound: 1. Square-root cancellation over A_b: about |A_b|^(−1/2); |A_b| ≈ (#classes/(b−1))·|I_b|, and
  |I_b| ≥ N/(2b^(2/3)), so |A_b|^(−1/2) ≈ N^(−1/2)·b^(O(1)). The claimed N^(−η) sits between: η ≤ 1/2 is all one
  can hope for (a random model gives η → 1/2 against the count of roots, the phase product model gives much more:
  for independent uniform digits |mean_d e(c d²/b)|^|S| ≈ b^(−|S|/2) = N^(−|S|/(2L)) ≥ N^(−1/2)).
- In the e^(−Kb) units of Lemma Q: N^(−η) = exp(−η·L·ln b) ≈ exp(−(η/5)·b ln b), so it beats e^(−Kb) for every K.

## The smallest admissible bases (what the statement says there)

Admissible b ≤ 32 (b mod 5 ≠ 1, b mod 4 ≠ 3): 4, 5, 8, 9, 10, 12, 13, 14, 17, 18, 20, 22, 24, 25, 28, 29, 30, 32;
L = 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7. The statement is asymptotic, with no η and no b₀: at
these bases it says nothing checkable. Data can (i) show a resonance: a set S with |S| ≥ L/2 and units whose
average stays near the trivial bound or far above |A_b|^(−1/2) and does not decay with L; (ii) refute any lemma that
has a finite form (carry patterns, wrap identity, a four-corner identity, a pairing congruence, a count of
exceptional pieces).

## What would refute the statement or a likely lemma

1. A family (b, S, c) with |S| ≥ τL whose |average| is bounded below (say ≥ 0.1) as b grows, or decays only like
   b^(−O(1)) (no power of N). The natural candidates: c constant; S the whole band; S at the top end (digits near
   2L − 1 of n³, where n³ is smooth in n on short intervals, i.e. the "slope" of the top cube digits is
   3n²·h/b^(2L+j) and nearly constant); S at the bottom end (digit L of n³ is a function of n mod b^(L+1) only,
   i.e. of all of n: no obstruction there, but the low digits of n³ are a polynomial map mod b^k with
   structure: n³ mod b^k is not equidistributed when b is not squarefree, e.g. cubes mod 8, mod 9).
2. Composite b: e(c d²/b) with d² mod b. For b = 2^k or 4 | b, the map d ↦ d² mod b is far from bijective and
   mean_d e(c d²/b) can be large (Gauss sums at b = 2^k: |mean| = 2^(−k/2)·√2 for odd c, fine; at b = 4m the
   Gauss sum mean is 0 or √(2/b)); so the per-digit means are still ≤ √(2/b). No obvious resonance per digit.
3. The relation (R) of EX.6: on A_b, Σ of ALL digits ≡ fixed (mod b − 1). That is linear, not quadratic, but it
   means a phase that is a function of all digits together can be constant on A_b. A quadratic analogue
   (Σ c_j d_j² mod b constant on a class) would refute the claim; I test whole-band constant c.
4. Likely lemmas and their tests: (a) short progressions n = n₀ + h·m: d_(L+j)((n₀+hm)³) for j near the top
   is a linear progression in m with a slope 3n₀²h/b^(L+j) plus a quadratic twist; the carry pattern from the
   lower digits must be fixed on pieces; the counting of pieces where carries change is exactly testable.
   (b) Any "four-corner" identity of second differences of d² (with carries fixed): d² as a quadratic has
   Δ_h1 Δ_h2 (x²) = 2h1h2, testable exactly with carries. (c) Any pairing/congruence on a piece of the root
   interval: exact integer statements testable at b ≤ 30.

## Where a proof of this shape is weakest (expected)

- Past half the band the ℓ¹ cost of the quadratic factors (√b each) beats the Weyl saving; our line (EX.6, EX.11)
  stops at |S| < L/2. A proof must avoid paying √b per position. If it differences first and expands only
  carries and intervals, the claim "carries cost b^(o(1)) per position at every position" is the step I expect
  to fail: carries in the cube's middle digits are not local functions of few digits of n.
- Uniformity in the shift h: the frequencies after differencing depend on h and n; bounds that are proved for
  fixed frequencies and then summed over b^(Θ(L)) frequency patterns lose exactly the saving.
- The exceptional set of the "exact congruence" step: a count of pieces must beat |A_b| by a power of N; a count
  of 11^(16(L+1)) choices is b^(O(L/ln b))·… = N^(O(1/ln b)) = N^(o(1)): fine only if every other loss is also
  N^(o(1)) and the constant 16 is not multiplied by something of size ln b.
- Composite b: congruences mod b with zero divisors (the pairing congruence may have gcd(·, b) > 1 solutions).
