# FIRST (referee C, pull request 16) — written before reading the proof

Started 2026-12-15 03:13 UTC (`date -u`). What I had read when writing this: the theorem statement, and (by
taking the first 40 lines of `PROOF.md` in one read) also the section "1. Plan" and the first lines of section 2
(the junction count "at most K^p"). That is more than the statement; recorded as a small breach of the method.

## The statement, with every quantifier

For every integer b ≥ 2, every positive integer n and every integer k ≥ 1: IF the base-b digit strings of n² and
n³ (ordinary, no leading zeros), concatenated, contain each of the b digits 0,…,b−1 exactly once (so
len(n²)+len(n³) = b), AND the base-b digit string a_1…a_L of n has exactly k maximal constant runs, THEN
b − 1 < 10^(10^(30(k+1)³)).

No hypothesis on b − 1. Equivalent: for fixed k the bases that carry a k-run nice number are bounded by an
explicit function of k alone; k → ∞ with b at rate (log log b)^(1/3).

Sizes: k=1 gives m < 10^(10^240); k=2 gives m < 10^(10^810). The Lean theorem `F12B/conj12b` gives (for two runs)
b − 1 < 10^(10⁹)-type bound, which is far stronger; the claim at k=2 is implied by it, so consistency at k=2 is
only "the general argument specialises to a correct (weaker) statement", not a test of the exponent.

## What would refute it

A nice n in a base b > 10^(10^(30K³)) with k runs. No such base is reachable by computation (the smallest is
10^(10^240)); the theorem cannot be tested as a whole. Every test is of a lemma.

## Small exact cases that can test lemmas

1. (mn)^p = Σ Z_e b^e with at most K^p distinct exponents before cancellation, K = k+1: test on random k-run
   words in small bases, exactly. My own count: mn = Σ_{j=0}^{k} c_j b^{e_j} has K terms; (mn)^p has
   C(K+p−1, p) distinct multisets of exponents (≤ K^p): 3 → C(K+1,2), cubes C(K+2,3).
2. The digit formula of n^p = (mn)^p / m^p inside a gap between junctions (X, U, P_0 and the polynomial in the
   position i): exact comparison with the true digits for small b, including gaps of length 0 and 1.
3. Number of blocks: gaps of n² ≤ K² − 1 (or C(K+1,2) − 1), gaps of n³ ≤ K³ − 1; the count of "entries" that must
   avoid the scale gaps: one length per gap, and for each gap a slope/gcd/order; whatever "lifts" add.
4. The Fourier claim AC = A ⇒ P² ≃ cP: an exact identity plus an error; can be tested on Z/N for small N with
   arbitrary sets A ⊂ C and any frequency set S, with the error computed exactly (rational/cyclotomic arithmetic
   or high-precision floats with a stated tolerance).
5. Pigeonhole on scales: pure counting; exact.

## Where I expect a proof of this shape to be weakest

1. **The pigeonhole.** A doubly exponential bound 10^(10^(30K³)) with "5K³+1 scale intervals" means the scales
   are a tower H, H^T, H^(T²)… of ~5K³ levels inside log m. If the number of quantities that must avoid a gap is
   really ~cK³ with c > 5, or grows like K^4 or K^6 (pairs of blocks: gcds of pairs of slopes; lifts of gcds; triple
   sums of modes), the count fails. Count them independently.
2. **Uniformity in K of the two-run lemmas.** The two-run proof has ≤ 4 junctions for squares and ≤ 8 (or 10) for
   cubes; any constant there (number of blocks, number of bins, sum over blocks of an L¹ Fourier norm, union bound
   over blocks, "the largest block has density ≥ 1/9") becomes a power of K. The final exponent 30K³ must absorb
   all of them, including powers of K inside H or T.
3. **"Positive density on our scale"** for A and for the linear union: with K^3 blocks the largest cube block has
   density ≥ (3/5)/K³ only; if the largest cube block has intermediate gcd (neither small nor large+large order)
   the trichotomy must really be a trichotomy — this is exactly what the scale gap is for; check that nothing
   falls between.
4. **Triple sums of modes.** If the spectrum of A has size S, triple sums are S³ frequencies; the bound on the
   remaining cube blocks' coefficients must be uniform over them, and the sum of errors over S³ (or over the support
   of P²−cP) must be small against the main term, which is ≥ density² ~ K^(-6).
5. **The chain rule for P/c.** P²≃cP means Q=P/c is nearly idempotent; in the two-run proof this led to a
   contradiction through an integrality or "binary obstruction". Here c depends on the density of the background;
   division by c amplifies errors by 1/c ≤ ? — c must be bounded below in terms of K.
6. Degenerate cases: k=1 (repdigit: a_1 = … = a_L, K=2: mn = a(b^L − 1)), zero digits in n (a run of zeros: a_j=0
   internal; the word of n cannot start with 0), junction exponents that coincide (cancellation Z_e = 0), gaps of
   length < the smallest scale (the "small error"): their total length must be ≤ (number of gaps)·H-ish and
   absorbed.
7. b versus m = b−1 and the range 5L−3 ≤ b ≤ 5L (whether lengths 2L−1/3L−2 etc. are all covered).
