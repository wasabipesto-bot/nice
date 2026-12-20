# PR 118, referee A: before reading the proof

Statement (my words). For every k >= 125 with 4 not dividing k, b = 2^k: fix any residue class n ≡ n_1 (mod b-1)
inside the "length interval" (the n for which n^2 and n^3 together have exactly b digits in base b, C10 §0).
Then among the n of that class in the interval, the proportion whose two words (digits of n^2 then n^3, b
digits in all) have exactly b/2 digits < b/2 is >= 0.79/sqrt(b). Quantifiers: for all k, for all classes;
the class is nonempty and has M elements, M possibly as small as about b^{(2b-7)/15}/(b) ... (huge anyway).

What refutes it: one (k, class) with proportion < 0.79/sqrt b; impossible to test directly at k >= 125.
Indirect refutations: a numerical margin of the proof that fails at k = 125 (or at some larger k, e.g. a
margin that is not monotone); a lemma false on small instances (the short-block rational approximation, the
divisor bound, the weighted two-digit Fourier factor).

Small exact tests: the two-digit Fourier factor at k where b = 2^k is small (k = 3..12); the cubic-sum
inverse lemma with exact rational coefficients; Weyl/van der Corput inequalities with exact constants.

Expected weak point: §3, keeping the same rational when the block grows: a rational a/q with |alpha - a/q|
small at scale N0 need not be good at scale N >> N0 (the tolerance shrinks like N^-3); a proof must use
that the long-block sum's largeness forces approximation at scale N with a denominator dividing (a multiple
of) q, and the "paying only for divisors" step may hide a count over all q. Also the margin arithmetic at
k = 125: log b ≈ 86.6, so exponents like 0.64 log b per digit and tail exponent 21 must be checked tightly.
