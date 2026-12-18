# PR 86 (short-direction), referee A: before reading the proof

Statement (my words). Let m = b − 1 ≥ M = 4·10¹⁰, E = ⌈m/10⌉. For every digit 1 ≤ x ≤ m − 1 with X = x³,
g = gcd(m, x²), d = gcd(m, X), J(x), K(x) the low/high ends of [C12]:
(U) if gcd(x, m) = 1 then J(x) < E and K(x) < E (claimed to use PR 84 for five "diagonal cases");
(N) if 5 ∤ m, m ≢ 2 (mod 4) and J(x) ≥ E or K(x) ≥ E, then there are integers Q ≥ 1, A, τ with
QX = g·m·A + τ, gcd(A, Q) = 1, and (g, Q, |τ|/g) is one of the eleven triples
(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)
— i.e. the eleven (g;Q;|τ|) classes of XII15 Theorem S (3;1;9),(4;1;8),(4;1;16),(4;2;16),(7;1;49),(8;1;64),
(9;1;27),(9;1;54),(9;2;27),(9;2;54),(9;3;27). Consequence claimed: with C12.59 (16·10⁶ < m < 9·10¹²) and
C12.55 / C12.54 above, no nice two-run number for m ≥ 4·10¹⁰.

What refutes it: a unit digit with a long end at some m ≥ 4·10¹⁰; or a non-unit long digit (5 ∤ m, m ≢ 2 mod 4)
outside the eleven classes. Direct search at m ≥ 4·10¹⁰ is possible only on samples / structured digits (referee B's
job). For me: the explicit directed inequalities, each as an exact interval and its failure threshold in m.

Small exact tests: the direction lemma and denominator bounds (general m) on small moduli; the resultant
identity in Eliminate.lean by polynomial arithmetic; the h of the five diagonals and 2048(h²+2)² ≤ 4·10¹⁰
(h ≤ 3: 2048·121 = 247,808; h = 9: 2048·83² = 14,108,672; h=24: 684,204,032 — all far below M).

Weakest points expected: (1) "a long end forces a large contribution on one line" — an averaging/pigeonhole
step whose constant must be computed exactly, and whether the wide lift's loss is really paid only once;
(2) the bound on the primitive direction (small coordinates + small denominator) — uniformity in m's
factorisation; (3) the finite calculation over 14,560 triples — completeness of the enumeration (every
(g, Q, τ) and every direction covered) and floating-point margins (1168 vs 1131 ppm, 3 %); (4) the boundary
cases of the progression argument (B = gcd(Q,t)); (5) whether "the eleven classes" with the same normalisation
(t = |τ|/g vs |τ|) is exactly C12.59's hypothesis; (6) the units: which digits are left to 84 and whether 84 is
stated for them (Z = ±1 only, h ≥ 2, gcd(a,h)=1).
