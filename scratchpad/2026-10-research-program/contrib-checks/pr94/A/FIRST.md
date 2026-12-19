# PR 94, referee A: first notes (2026-12-18 ~23:57 UTC)

Note: `PROOF.md` is short and I opened it in one read, so the proof text was on screen when I wrote this.
The notes below are still about the statement only.

Statement (quantifiers): for every m = b − 1 with m ≥ M = 16,000,000 and every x with 1 ≤ x < m, gcd(x, m) = 1, X = x³:
(a) if there is an integer d with 1 ≤ |d| ≤ 5, x² ≡ d (mod m), and m‖X/m‖ ≥ 21, then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉;
(b) for every Z ∈ {±1, ±2}, with h = m/gcd(m, x − Z): if (|Z| = 1 and h ≤ 100) or (|Z| = 1, h ≤ 231, X ≡ Z³ (mod m))
or (|Z| = 2 and h ≤ 64) or (|Z| = 2, h ≤ 159, X ≡ Z³), then both ends are short. For m ≥ 10⁹ this is C12.62; the new
content is 16,000,000 ≤ m < 10⁹ (a finite certificate over residue classes) plus C12.60 (|Z| = 1, 2 ≤ h ≤ 9) and
Lemma T (h = 1, |Z| = 1);
(c) conditional on 92's list (x² ≡ ±N, N ≤ 5; or H_Z ≤ 231/159, refined by t₀), no unit has a long end for m ≥ M.

What would refute it: a real (m, x) in the families with a long end (B tests this); or a single row/shift/m sub-range
of the certificate where no k gives a certified collision (my own certificate would find it); or a coverage hole: a
pair (m, x) of the claim whose (h, Z, a, N mod Dh², shift n, ε) is not among the rows.

Small exact tests: the identities x² = D + cN, X = Z³ + Ne, the expansions of t_i and of the cell and the address (7)
in exact rationals on random (h, Z, a, N, k, ε); the construction of u; the invariance under N → N + Dh²l.

Where I expect weakness: (a) the Fourier test with a translated tent (positivity, the n = 0 row, where 21 enters);
(b) the grouping of N modulo Dh² and the induced address shift (integer parts lost on division by D = 4; whether
u mod Dh is well defined), the handling of h = 1 and of Z = ±2 at h = 1 (x = 2, m − 2), and the skipped rows h | u;
the certificate's error radii (δ is large for large k; the λ² and λ³ terms).
