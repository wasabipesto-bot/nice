# PR 86 (`short-direction`), referee B: statement before the proof (written 2026-12-18, after `date -u` 17:50 UTC)

**Statement in my words.** Let m = b − 1 ≥ M = 4·10¹⁰, E = ⌈m/10⌉. For every digit 1 ≤ x ≤ m − 1, with X = x³,
g = gcd(m, x²), d = gcd(m, X), J(x), K(x) the low/high ends of [C12]:

(U) if gcd(x, m) = 1 then J(x) < E and K(x) < E (the author says five "diagonal cases" of this use #84);

(N) if in addition 5 ∤ m and m ≢ 2 (mod 4), and J(x) ≥ E or K(x) ≥ E, then there exist integers Q ≥ 1, A, τ with
Q·X = g·m·A + τ, gcd(A, Q) = 1, and (g, Q, |τ|/g) ∈ {(3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8),
(9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3)} — the same eleven classes (g; Q; |τ|) as XII15 Theorem S(a), so the
hypothesis of C12.59 for every such base with m ≥ 4·10¹⁰.

**What refutes it.** A unit digit with an end ≥ E at some m ≥ 4·10¹⁰; or, at such m with 5 ∤ m and m ≢ 2 (4), a
non-unit digit with a long end admitting no primitive relation from the list (e.g. g ∈ {3,4,7,8,9} with a relation
(Q, τ) just outside, or g = 2, 6 impossible anyway). Not testable by brute force at m ≥ 4·10¹⁰ except by structured
samples (the end is computable by the Lemma B characterisation at cost O(E) only at the cut — too costly; ends at
these m can be computed only for very special digits). So testing is of lemmas at general m.

**Small exact tests of lemmas.** Lemma D-type determinant/denominator statements for Q and B = gcd(Q, t) at real
moduli (smooth, prime·2^i, squares, 3^k·P, m with many divisors); the elimination identity after cancelling X
(resultant divisibility m | r₀·(…)) brute-forced over all digits at small m; the direction bound (primitive vector of
the heavy line has |l₀n₀| ≤ N₀) only as an inequality of Fourier sums, which I will re-derive.

**Where a proof of this shape is weakest.** (1) A "large contribution on one line" from a NON-positive lift: without
positivity on the line, the line mass can be negative/cancelling, so the derivation that one line has a large
|coefficient·Gauss sum| must come from the zero mode minus the off-line error, not from Lemma E; the bound on the
primitive direction then needs the decay of the trapezoid coefficients on that line and a lower bound on the zero
mode that is honest (w(1 − p) − errors). (2) The denominator bound on the line uses gcd(j, r₀) — the sum over j of
|c(jv₀)|·(gcd(j,r₀)/r₀)^{1/2} — careful with r₀ having small factors. (3) Thresholds: 4·10¹⁰ vs XII15's 10¹⁶ means
the off-line error (d/m)^{1/4}B₁ is ~ 30× larger; the margin "1168 vs 1131 millionths" is 3 %. (4) The reliance on
#84 at h where 84's size condition 2048(h²+2)² ≤ m must be checked. (5) Whether the unit claim at 4·10¹⁰ covers the
residual pairs (Q, |τ|) that XII15 left to Step 2 (the 18 pairs).
