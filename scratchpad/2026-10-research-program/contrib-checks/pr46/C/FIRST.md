# Referee C, PR 46 (smooth-ends): before reading the proof

**Statement.** For every e ≥ 24, m = 2^e, b = m + 1, E = ⌈m/10⌉: for every digit 1 ≤ x ≤ m − 1, J(x) < E and
K(x) < E ([C12] ends, XII2 §0); for x = 0 only J matters and J(0) = 0; x = m has J ≤ 1, K = 2. Consequence: since a
nice two-run word has u + v = L = ⌈b/5⌉ with u ≤ K(a), v ≤ J(c), one of u, v ≥ L/2 ≥ m/10, i.e. ≥ E (check:
L = ⌈(m+1)/5⌉, so max(u,v) ≥ ⌈L/2⌉ ≥ (m+1)/10, hence ≥ E): contradiction, no nice two-run number. Proof: written for
e ≥ 30, exhaustive computation for 24 ≤ e ≤ 29.

**Refutation.** One digit x at some e ≥ 24 with J(x) ≥ E or K(x) ≥ E.

**Small exact tests.** Exact J, K for all x at e ≤ 12 (own brute force by long division); flagged long ends at
e = 7, 8 exist (48 and 14), none for 9 ≤ e ≤ 12 — the theorem's conclusion holds there already; e = 13 … 23 by the
validated fast program (all x including 4 | x); the "special" digits of the proof (x = 2y, cube residues near
small multiples of m/d) at e = 30 … 34 with exact digit evaluation.

**Expected weak points.** (i) Exponential-sum bounds modulo 2^e: the quadratic Gauss sum modulo a power of two
vanishes or has size √(2m) depending on parity of the linear coefficient — a lemma proved for odd/prime modulus
may silently fail. (ii) Reflection arguments that divide by 2 (centres c with 2c − 1 ≡ …): invertibility of 2 fails;
the "half shift" must be exact. (iii) The digit x = 2y where gcd(x², m) = 4, d = 8: the square progression has
period m/4, only 2.5× the window. (iv) The thresholds at e = 30: constants like 2b/T < 40.1 become tight at small
T/m ratios.
