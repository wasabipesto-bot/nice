# PR 94, referee B: the statement before reading the proof

Setting: M = 16,000,000; every m = b − 1 ≥ M (no condition on the factorisation of m); every digit x with
1 ≤ x < m and gcd(x, m) = 1; X = x³; E = ⌈m/10⌉; J, K the ends of [C12] (XII15 §0–§1).

(a) For every such (m, x): if there is an integer d with 1 ≤ |d| ≤ 5 and x² ≡ d (mod m), and m‖X/m‖ ≥ 21,
then J(x) < E and K(x) < E. (Claimed with no finite computation.)

(b) For every such (m, x) and every Z ∈ {1, −1, 2, −2}, with h = m/gcd(m, x − Z): if (|Z| = 1 and h ≤ 100) or
(|Z| = 1, X ≡ Z³ mod m and h ≤ 231) or (|Z| = 2 and h ≤ 64) or (|Z| = 2, X ≡ Z³ and h ≤ 159), then J(x) < E and
K(x) < E. For m ≥ 10⁹ by C12.62; for M ≤ m < 10⁹ by an interval certificate over grouped rows.

(c) Conditional: if PR 92's list is correct (every unit long end at m ≥ M satisfies (1) x² ≡ ±N, 1 ≤ N ≤ 5, or
(2) a rational shift with the caps of (b), with the t₀ refinement), then no unit digit has a long end for m ≥ M.

What refutes it: one (m, x) in the hypotheses with an end ≥ E. For (c), a case of 92's list not covered by (a)
or (b): e.g. x² ≡ d with m‖X/m‖ ≤ 20 but not a rational shift within caps; the t₀ ≤ 20 branch of 92 delivers
X ≡ Z³ and the larger caps, which (b) covers only "when X ≡ Z³" — check the match exactly; the t₀ > 20 branch of
92 delivers either a small square (then (a) needs m‖X/m‖ ≥ 21 — that is t₀ ≥ 21, matches) or caps 100/64.

Small exact tests: exact J, K from the definitions (long division in base b of x²/m², X/m³ and their periodic
low digits) at real m ≥ 16e6 for (i) x = Z + a·m/h, all h ≤ caps and just beyond; (ii) x with x² ≡ d, built by
taking m | x² − d; (iii) random units. Compute the full ends (they should be O(√m) or so, far below m/10).

Where I expect weakness: (a) the claim "no finite computation" means an inequality at m = M; the constant 21
and the tent/Fejér step; the case d a square (d = 1, 4) where x ≡ ±√d-ish, which overlaps (b); x = ±1, ±2
themselves (h = 1). (b): coverage of the grouping (N only known modulo something; endpoints m = M and m just
below 10⁹; Z = ±2 with h even, x − Z even, and the unit condition); rows skipped and sent to C12.60 at
m ≥ 2048(h²+2)² which fails for h ≥ 10 at m = M.
