# PR 72 (joint-cutoff), referee B: first notes

Written 2026-12-18 after reading the statement block, NOTES.md and (in the same sitting, before this file:
a deviation from the brief's order, recorded here) a first pass through PROOF.md.

## The statements, with quantifiers

(i-a) For every integer m >= 10^14 and every digit 1 <= x <= m-1 with gcd(x, m) = 1: J(x) < ceil(m/10) and
K(x) < ceil(m/10). No congruence condition on m.

(i-b) For every m >= 10^14 with 5 does not divide m and m not 2 mod 4, and every digit x with g = gcd(x^2, m) >= 2 and
J(x) >= ceil(m/10) or K(x) >= ceil(m/10): there are Q >= 1, A, tau with Q x^3 = g m A + tau, gcd(Q, A) = 1, and
(g; Q; |tau|) is one of the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27),
(9;1;54), (9;2;27), (9;2;54), (9;3;27).

(i-c) Hence: for every m >= 10^14 with m6 = m / (2^v2 3^v3) > 10,560, base m + 1 has no nice two-run number.

(ii) Conditional: IF pull requests 60, 62, 64 (in a modified form), 66 (Lean statement `nine`), 68 (in a modified
form) and the rows C12.35-41 hold, THEN no m >= 10^14 has a nice two-run number.

## What would refute it

- (i-a): a unit digit at some m >= 10^14 with a long end (out of reach of exact computation), or a failure of a
  lemma it uses at a modulus we can reach: the three-divisor block lemma, the reduced-denominator identity
  r(v) = Z / gcd(Z, l + nR), the axis bounds.
- (i-b): any ledger line whose margin does not exceed its cost at m = 10^14; a (g, Q, t) cell of the box
  Q <= 60, t <= 300 that no row covers; a non-kept triple for which D >= p - c or t^2/(Q^2 g) is a cube.
- (ii): a cell left by Theorem L0 / Proposition L' at 10^14 that lands in no input, or an input used outside the
  range where it is proved (64 from 10^16, 66 from 10^16, 68 from 2*10^17, 60 from 10^16, 62 below 10^16).

## Small exact cases

- The block lemma: Z with many small factors, all n, every block of 100.
- r(v) on real digits at real moduli against the definition m / gcd(m, Q^2 (l + nR) X).
- The handoff to 64: (4;2;16) digits; the identity "R X = 4x mod m" for g = 4.

## Where a proof of this shape is weakest

- Every place where XII15 / XII16 hide a size condition inside a "method" that is re-used at 10^14 (Lemma D(iii),
  the resultant bounds of Propositions 3, 7, Proposition 6's own 10^12, L0's 1.02*10^10).
- The handoffs of §5, which are written as remarks: 64's sweep at R <= 22, 68's windows with new f.
- The unit first pass (it was the binding line of XII15 at 1.72*10^17).
