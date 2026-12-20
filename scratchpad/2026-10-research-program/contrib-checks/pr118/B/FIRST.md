# PR 118, referee B: first notes

(Written after one continuous first reading of PROOF.md; the statement and the proof were in one file and were read
together. Recorded honestly: these are not "before the proof" notes in the strict sense.)

## Statement, with quantifiers

For every k >= 125 with 4 ∤ k, b = 2^k: let I be the set of n whose ordinary base-b words of n^2 and n^3 have
total length b (C10 Lemma 1.1: an interval with fixed lengths w2 + w3 = b, each >= (2b-7)/5). For EVERY residue
class n ≡ n1 (mod b-1) inside I (not only sieve classes), with n uniform on that class, P(S(n) = b/2) >= 0.79/√b,
where S counts digits < b/2 over both words, leading digits included. Hence the same on the sieve A_b (union of
classes with (b-1) | n^2 + n^3).

## What would refute it

- an exact small instance of a lemma that fails: the envelope g(a,a') of C10.3 (6) below an exact digit factor;
  Σ_a P_a g(a,a') > G·P_{a'}; the mass of a word above G^w; (8) violated by an actual quadratic sum; the
  divisor-of-r bound for Σ_{h,k} F_L(hkξ) exceeded; (4) violated by an actual cubic block;
- an inequality between explicit quantities false at k = 125 ((11) G^21.05 <= b is the obvious tight one);
- a step that is uniform in r, M, T only by assertion.

## Small exact cases

- b = 4, 8, 16, 32, 64: exact digit factors on fine t meshes; full-word masses by enumeration (b^w small);
- cubic exponential sums with ξ = a/r + ν, block lengths up to ~10^4 to 10^6, exact rational phases;
- quadratic sums for (8) with A near p/(2q), N << M;
- the true half-count proportion per class at b = 8 and 32 by enumeration (b = 32: about 10^9 values of n),
  b = 64, 128 by sampling.

## Where a proof of this shape is weakest (expected)

- §3: whether the SAME reduced a/r is legitimately reused at the parent (the lifting hypothesis L^3|ν| <= 27R
  must come from the child, and the lifting must not need anything block-specific); whether τ only of r enters.
- §4: the pigeonhole over g = (h,r) and the bound d_h <= 4√(Λg/r) (uses (6) on the WHOLE interval: needs
  M^2|ν| < 1/2).
- §5: whether the weight P_a really closes the chain (a first-order transfer argument) and the constant
  5 + .64 log b against 2/π ≈ .6366.
- (11) at k = 125: tight.
