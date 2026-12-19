# PR 106, referee A: first notes (written after reading the statement §1 and §2's definitions; the NOTES file
is short and I read it once through before writing this, so this is not blind to §§2–4)

Statement (P). For every prime P and G in {3, 4, 8, 9} with 16,000,000 < m = GP < 10^9, b = m + 1,
E = ceil(m/10); for every integer x, 1 <= x < m, with gcd(x^2, m) = g and Q x^3 ≡ τ (mod g m) for τ ∈ {+T, -T},
(G, g, Q, T) ∈ {(3,3,1,18), (4,4,1,24), (8,4,1,24), (9,9,4,27)}: J(x) < E and K(x) < E (J, K as in [C12],
XII2 §0).

Refutation: one such (P, x) with J(x) >= E or K(x) >= E; or a digit of the family that the exhaustion misses
(then (P) is not established for it, not refuted).

My derivation of the digit sets (to be confirmed by code): x = 3y (G=3): y^3 ≡ ±2·3^-1 (mod P), one x per root;
G=4: x = 2y, y odd, y^3 ≡ ±3 (mod P), one x per root; G=8: x = 2y, y odd, y^3 ≡ ±3 (mod 4P), one x per root;
G=9: x = 3y, 4y^3 ≡ ±1 (mod 3P), one x per root. So digits = 2 × (number of roots of the + equation), and
-1 being a cube, the - sign has as many roots as the +.

Small exact tests: Lemma 1 square digits at both ends and the cube digit formula against b-adic digits computed
directly (Hensel / long division) in small bases; the implication "one equality inside the windows => not
(J >= E)" resp. K, by computing true J, K in small bases.

Weakest points expected: (i) root completeness for P ≡ 1 (mod 3) (cube roots in the 3-Sylow part);
(ii) the window edges (p = 2 at both ends, high k = 2 i.e. cube digit 3 after the point, z2 <= 1, z3 <= 2);
(iii) the step "J >= E => low E digits pairwise distinct" (monotonicity of the conditions in v and u);
(iv) the conditional (H): whether the relation delivered upstream (with gcd(Q, A) = 1) is covered (it is a
subset of the relation here, which has no coprimality).
