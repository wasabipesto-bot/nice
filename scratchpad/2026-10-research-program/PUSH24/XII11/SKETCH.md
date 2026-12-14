# XII-11 sketch: the reflection-progression cover check, rules fixed before any run (2026-12-14 13:40 UTC)

Notation: b ≢ 1 (mod 5), m = b − 1, L = ⌈b/5⌉, h = ⌈L/2⌉, X = x³, Φ(k) = (X/m)·k(k−1)/2 + Xk/m² + X/m³,
cube digit C(k) = ⌊b{Φ(k)}⌋ (k ≥ 0 high end, k ≤ −1 low end; `XII2/PROOF.md` Lemma N). g = gcd(x², m),
d = gcd(x³, m), n = m/d, Y = X/d.

## What is computed (the cover check, per base, no loop over digits)

Window N = h − 6. For every value d = gcd(x³, m) that occurs among digits with g ≤ 9, and each parity π ∈ {odd, even}
for which n has divisors a ≥ 2 of parity π: for j = 1, 2, … compute

  need(j) = min over divisors a | n, a ≡ π (mod 2), with D = da, M = m/D, r = a/gcd(a, M) > 1, gcd(j, M) = 1,
            S = ⌊(N − aj)/M⌋ ≥ 3, H = ⌊(S−1)²/4⌋, of ⌊ b·max(4DH, 2Dr) / (mH) ⌋        (∞ if no a qualifies)

and stop at the first j with max(need(1..j)) ≤ j (**pass**, J = j) or need(j) = ∞ (**fail**). Exact integers
(`unsigned __int128`). The class d is **certified** if some parity passes. Step count = Σ (j-steps × divisors tried).

Claimed consequence (to be re-derived in `PROOF-NOTES.md` before it is used): every digit x with gcd(x³, m) = d has a
cube–cube collision C(k) = C(k′) with k, k′ in every set of N consecutive integers; hence J(x) ≤ N − 1 < h and
K(x) ≤ N + 5 < h. Digits with g ≥ 11 have J ≤ m/g + 2, K ≤ m/g + 4 < h (square period; g = 10 is impossible as 5 ∤ m).
A base all of whose classes are certified has no pair with K(a) + J(c) ≥ L (such a pair has an end ≥ h).

## Kill test (soundness), fixed now

Data: the exact E lines of `XII6` (`val/run_*.out` for 1,001–100,000 and `run1e6/` for 100,001–10⁶, every base
b ≢ 1 mod 5, every digit with an end ≥ h, exact, plus any pass-2 lines).
- **A1 (full, every base 1,001 ≤ b ≤ 10⁶, b ≢ 1 mod 5):** run the cover check at N = h − 6. For every E line
  (b, x, side, e) with g(x) ≤ 9: if the class d(x) is certified → **violation**.
- **A2 (sharper, every E line with g ≤ 9 in the same range):** run the cover check for the class d(x) at the largest
  window the datum contradicts: N = e for a J line (certificate ⇒ J ≤ N − 1), N = e − 6 for a K line
  (certificate ⇒ K ≤ N + 5). Certified there → **violation**.
- **B (stress, sampled, cube-only):** on sampled bases, find for each class the smallest N* at which it is certified
  (bisection; pass is monotone in N), then compute for every digit of the class the exact cube-only run of distinct
  C(k) from k = −1 downward and from k = 0 upward (definitional closed form of `bridge.c`, validated against its
  `digtest`), and for a sample of digits the longest distinct window in a stretch of positions. Any run ≥ N* →
  **violation**.
- **One violation kills the lemma as implemented: stop, report the instance.** Sampling in A only if A exceeds two
  hours on two eventeo processes (then say what was sampled).

## Coverage (10⁶ < b ≤ 10⁷, b ≢ 1 mod 5)

Classes of m: `prime`; `GP` (m/P(m) ∈ {2,…,9}); `2a3b` (m = 2^i·3^j); the rest by P(m): `R>2/3` (P > m^{2/3}),
`R13-23`, `R<1/3`. Per base: pass/fail of each class, steps, number of uncertified digits with g ≤ 9 (count formula
from the factorisation). **Cheap exact treatment:** `bridge.c`'s probe sieve at cut h (both ends) and its exact
ends, run on the uncertified digits only; the base is **closed after treatment** if none of them has an end ≥ h.
"Cheap" = uncertified digits ≤ m/4 (≤ a quarter of a full bridge run); bases above that are counted as
**remaining (cover too weak)** and their treatment is measured on a sample only. Bases where a treated digit has an
end ≥ h are **remaining (long end)**.

## Verdict rule, fixed now

**Works** iff the kill test has no violation AND at least half of the bases 10⁶ < b ≤ 10⁷ (b ≢ 1 mod 5) outside the
classes {prime, GP (G ≤ 9), 2a3b} are closed (completely, or after the cheap exact treatment). Otherwise **fails**.
Also reported, not part of the verdict: the fraction closed by the cover check alone.
