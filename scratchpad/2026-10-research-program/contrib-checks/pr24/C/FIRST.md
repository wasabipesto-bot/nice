# PR 24, referee C: first notes

Honesty note: the theorem sits at the top of PROOF.md and I opened the file whole, so these notes were written
after one pass over the full text, not strictly before it. They record what I set out to test before checking
any step.

## Statement (every quantifier)

For every integer b with m = b - 1 >= 10^72000 (no condition on the factorisation of m), with L = ceil(b/5), for
all digits 1 <= a <= m, 0 <= c <= m (a = c allowed) and all u, v >= 1 with u + v = L, the word
n = [a]^u [c]^v (u copies of a followed by v copies of c, base b) satisfies D_b(n) <= (1 - 10^-12000) b, where
D_b(n) is the number of distinct digit values in the ordinary base-b expansions of n^2 and n^3 taken together.
Corollary: no nice number (n^2, n^3 together use each of the b digits exactly once) in such a base has a root
with at most two runs.

## What would refute it

A base b >= 10^72000 + 1 and such a word with more than (1 - 10^-12000) b distinct digits. Not testable directly;
only the lemmas are.

## Small exact tests planned

- Inverse estimate (5): |S_j|^2 <= 2 rho^2/d_j + 5 L0/m, in its unnormalised sharp form
  |Sum|^2 <= N + 2 N floor((N-1)/d) + 2 (groups) d (1 + ln d), on moduli with many small prime factors
  (30030, 60060, 2^k 3^l, 720720 is too large for m^3 exactly in floats but fine in ints) and on prime-power m.
- The class-mod-2r step: |Sum| <= r m / |E| with E the least remainder of 2pX.
- Spacing: distinct j with q | d_j (h+j) and q | d_j' (h+j') are at distance >= q/(d_j d_j').
- Cube expansion: the junction X values X_1 = c^2(3a-2c), X_7 = a^2(3c-2a), the end values, the short-regime
  group sums x^3, -2x^3, x^3, for all (u,v) small including u = v, u or v = 1, 2v = L etc.
- The valuation inequality gcd(y^3,m)^2 | gcd(y^2,m)^3.
- (9) by exact integers.

## Where a proof of this shape is likely weakest

- Imported lemmas from c12-density (CD) applied at new parameters: forcing with an anchor of density 1/20
  instead of 1/50, the model error at the new delta, the linear lemma.
- The new inverse estimate (3)/(5): the length-dependent constant, the spacing argument replacing CD's class
  count (needs g <= m^(3/100), i.e. depends on m), and the cost bound below 1/(2A) for A up to 10^10402.
- The additivity of lifts: product of four heights must stay below b; this is the likely binding inequality.
- The tiny-lift argument at h0 (uses the anchor's step being non-integral modulo r).
- Boundary of the two regimes and degenerate digits (c in {0, m}, a = c, w = 1).
