# Referee C, PR 60 (smooth-interior): first notes, before reading the cited proofs in detail

Scope (ASSIGNMENTS-2026-12-18 §"PR 60, third reading"): the analytic inputs only.

Statement used: m = 2^i 3^j, i, j >= 3, m >= M = 10^16, E = ceil(.0888 m). If J(x) >= E or K(x) >= E, then
(after §§1-3) the digit satisfies a relation Q x^3 = g(mA + t), gcd(Q, A) = 1, with (g, Q, |t|) in a five-element
list. The analytic part claims: (U) for g = 1, a relation with Q <= 248, |t| <= 900 (XII5 Lemmas 2-9, Lemma 9 with
c_1 = 2 instead of 3, D = gcd(m, 2^20 3^12)); (P1) for g in {4, 8, 9}, XII15 Prop. 1 at bar .0888 gives Q <= 80,
|t| <= 400; (P2) XII15 Prop. 2 at bar .0888 excludes the listed rectangles; (R) XII16 Cor. 5(a)/(d) at the listed
centres.

What would refute the analytic part: (a) a place where 1/10 (or 3/40) enters XII15 Props 1-2 other than the arc
length, the window length and the drift; (b) a ledger line whose rigorous left side is not above the rigorous right
side at m = 10^16, or a monotonicity-in-m claim that fails; (c) a flaw in the two-residue count (e.g. the interval
of differences containing values on both sides of +-m/2, or a residue class count using non-unit s); (d) an XII16
use with q D = 2 and pairs (qD, 2qD), or a size hypothesis that fails.

Where I expect weakness: the two-residue count (it is new), the tails of the Fourier series in pass 2 with small
trapezoid widths (N = 4096 terms only, tail ~ 4/(pi^2 beta sqrt N)), and the uniformity of rectangle bounds
(using the worst end of each range in each term).

Tests planned: my own rigorous (integer fixed-point, directed rounding) evaluation of every ledger line at
m = 10^16 with N = 131072 terms, margins as intervals; exact small-case test of the two-residue count against
brute force at small mixed moduli (on the M4).
