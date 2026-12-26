# PR 180, referee A: before reading the proof

Statement (own words). For all integers b >= 2, 1 <= s <= 7, B = b^s, all finite X in [B, bB), Y in [0, B)
with |Y| = n >= 2, |X| = m, such that for every y in Y the integer floor((xB+y)^3/(bB^2)) mod B takes one value
for all x in X: m n <= K b^(1/3) B with K = 2^(2^96035). Finer: for every b with u = b^(1/48000) >= 2^40 and
tau(b) <= u: s = 1 gives m n < b^(4/3 - 1/48000); 2 <= s <= 7 gives m n <= 1000 b^(1/3) B. Every b >= b0 =
2^(2^96032) satisfies (A).

What refutes it: one (b, s, X, Y) with (A) violating the finer bound (cannot be computed: b >= 2^1920000); a
wrong step in the reduction; an implicit constant used; a ledger line u^k <= b^(p/q) with 48000 p/q < k (at the
actual k) or a margin consumed by a factor not counted (2^omega, 3^omega, tau, gcd caps, roundings).

Small exact tests possible: the divisor-type bound for collinear-gap triples (Q | ac(a+c)/gcd(a,c)); the count of
integers with ||f(z)|| < eps for a quadratic f in an interval; the union estimate over p intervals; Lagrange
coefficient bounds; the "Removing (A)" arithmetic (exact in exponents).

Expected weak points: (1) the junction below b0 is trivial and safe; the risk is only in the claim under (A)
for small (A)-bases, but the K statement does not depend on (A) bases below b0 (they are covered by the trivial
count anyway). So for K only the bounds for b >= b0 matter. (2) The extracted constants from cited notes (3^omega
factors vs 2^omega; caps of valuations at 3). (3) The iteration: interval counts multiply; losses per step
summed over 48000 steps. (4) Interpolation roundings (span, cells, denominators) flagged on 174.
