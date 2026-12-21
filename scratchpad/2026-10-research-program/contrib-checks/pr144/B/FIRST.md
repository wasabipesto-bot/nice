# PR 144 (shift-progressions), referee B: first notes

Written after reading `unit-residuals/PROOF.md` and `shift-progressions/NOTES.md` once (the NOTES interleave the
statement with the argument, so the statement could not be read alone).

## Statement in my words

For every base b with m = b − 1, 16,000,000 ≤ m < 10⁹, every unit digit x (gcd(x, m) = 1), every Z ∈ {±1, ±2}
with h := m/gcd(m, x − Z) in the ordinary caps (|Z| = 1: 10 ≤ h ≤ 100; |Z| = 2: 2 ≤ h ≤ 64), h ∤ (x + Z) (rows
with h | x + Z are the old program's skipped rows, not claimed here), and both ends ε = ±1: IF the key
(h, |Z|, s·A mod h, s·B mod h, gcd(e, h)) (s = sign Z) is among the 45,382 accepted keys, THEN there is an
integer k with εk ∈ [2, 16001] and a lift j with condition (1) of unit-residuals, hence (Lemma A + Lemma B(b) of
XII15) the end ε of x is not long. Not claimed: the 12,089 failing keys, h = 1 at |Z| = 2, the enlarged caps,
non-units, any Remaining field.

## What would refute it

A real (m, x, Z, ε) in range whose key is accepted but where no k = ε(r + nh), n < 160 (r the row's chosen
start, i its carry), satisfies (1); or a case where the arc tests say "safe" for a term but (1) fails at that
term; or a wrong increment A or B (phase not linear in n mod 1 as claimed); or the drift bounds l, u′ not
containing z³Cλ.

## Small exact tests

- The identities: δ, σ, (7), increments of V/h³ and Y/(Dh³) along k → k ± h, at real rows, exact rationals.
- Arc soundness ("good q, p not bad ⇒ (1) at that term") at real rows, many n each, selecting rows near arc
  boundaries (τ at ±g/(2h), cell near an integer): the adversarial-phase attack.
- Own exact covering decision (complete, not greedy) for the keys of sampled rows; for rows of passing keys, a
  direct exact search for the collision term.
- Real digits: exact J, K from long division / b-adic expansion, against ⌈m/10⌉, and the collision at actual
  digits (D(k) = square digit at the address).

## Where a proof of this shape is weakest

The choice of the start r and the carry i is row-dependent while the cover is per key: the band must hold for
every r of the start range and both signs; the reflection for Z < 0 (does sign·A, sign·B really reduce to the
positive key with the drift sign flipped?); the closed/half-open arcs and the integer scaling; the vacuous
band cut at 2/125; the overcount (keys counted by N mod h only).
