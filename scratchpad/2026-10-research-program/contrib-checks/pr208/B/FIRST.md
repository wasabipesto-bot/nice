# PR 208, referee B: before reading the proofs (written from the pinned definitions and C4-QS §2 only)

**Family G (my statement).** 10 | b, so L = rootLen b = b/5 = 2s, s = b/10, e = 0, B = b^s, U = b^s. b = PQ,
gcd(P,Q) = 1, 3 ≤ P ≤ b^(1/8−ε) (so Q ≥ b^(7/8+ε)). Prefix progression: x ≡ 0 (mod P^(2s)), x/B ∈ I = [1/2, 199/200),
x ≡ r (mod b−1) (compatible: gcd(P, b−1) = 1); about N|I| points, N = B/((b−1)P^(2s)) = (Q/P)^s/(b−1) ≥ b^((3/4+2ε)s)/b.
Suffix progression: y = Q^s·η, 0 ≤ η < P^s. On I every n = xB + y has len n² = 4s, len n³ = 6s, so λ(n) = b ((i) holds);
0 ∈ R_b since b is even ((ii) solvable).
**H(x)** = the first s digits of x² (positions s..2s−1, len x² = 2s) followed by the first s digits of x³ (positions
2s..3s−1). The pinned D(x) = commonTop(sq, s) ++ commonTop(cube, s); each commonTop is a prefix of the digits of
(xB)^j (or [] if lengths differ), capped at s: so D(x) is a sublist of H(x) (prefix ++ prefix). Nodup and letter sets pass
to sublists: a bound or a condition for H suffices for the join, never conversely.
**E(y)** = low s digits of y², then of y³ (= those of n², n³ since n ≡ y mod B). Each digit of E has at most P
possible values given the lower ones (y^j ≡ 0 mod Q^(js), y^j mod b^s fixed by η mod P^s).
**W(y).** n³/b^(2s) = x³B + 3x²y + 3xy²/B + y³/B²; P^(4s)Q^s | x²y and b^(2s) | xy², so the window
floor(n³/b^(2s)) mod b^s = floor(y³/b^(2s)) (< b^s): the digits 2s..3s−1 of y³, leading zeros included. Independent of x.
**My count.** For 2s independent uniform digits, Pr[all distinct and all in Z] = z(z−1)…(z−2s+1)/b^(2s) = p(z). Agrees.
7s = b − 3s: Z is what is left after removing the ≤ 2s letters of E(y) and ≤ s of W(y).

**Where it is weakest (expected).** (1) The grid is SPARSE at full depth: consecutive grid points differ in X = x/B by
(b−1)P^(2s)/b^s, i.e. P^(2s)(b−1) depth-s cells apart. Below depth about s(1 − 2log_b P) ≈ 3s/4 digits are not
"geometric" but arithmetic in t = x/P^(2s): {b^s X²} = {t²P^(3s)/Q^s}, {b^s X³} = {t³P^(4s)/Q^(2s)}, t-range length
T ≈ Q^s/(bP^s). Cubic sums of length T with denominator Q^(2s): Weyl differencing gives T^(−1/4)-type savings (q/T³ =
(P³/Q)^s b³ small), and the target set (2s distinct letters in Z) has huge Fourier mass, so only a digit-by-digit
argument can work; the error per digit must be summable over s digits uniformly in Z. (2) Uniformity in Z: about
2^b masks; a bad set of parents depending on Z, unioned over masks, would cost 2^b.
**Attempt to build a bad Z (7s digits, chosen after looking at the grid).** (A) Benford: leading digits of X² on I
have density ∝ u^(−1/2) on [1/4, 1); remove from Z the 3s digits [b/4, 0.55b): Pr[lead sq ∈ Z] ≈ 0.52 against 0.7 —
a constant factor only. Can the complement C (|C| = 0.3b) kill level 1 outright (every x with lead x² ∈ C or lead
x³ ∈ C)? Coverage per letter u: dx = du/(2√u) by squares + du/(3u^(2/3)) by cubes; best covering I found ([1/8,1/4) for
cubes, then [1/4, 0.43) for both) covers x ∈ [1/2, ≈0.75) of [1/2, 0.995): no kill; a constant loss. (B) Resonance:
near X = 2/3, X³ = X² − 4/27 + O(h²): the first k digits of the cube are a fixed function of those of the square when
|h| < b^(−k/2); Z with small |Z ∩ (Z − δ)| hurts there, but that set has measure b^(−k/2) ≪ p, negligible. (C) Within
a parent of width b^(−j+1) the b children's new digit pairs lie on a "line" (α + 2X₀i, γ + 3X₀²i) mod b; averaging over
parents gives exactly z'(z'−1)/b, so a bias must correlate Z with the parents' positions over many levels. I find no
construction giving more than a constant factor; random-model union bound: grid ≥ b^(3s/4), λ = grid·p = b^(Θ(s)),
deviations by a constant factor cost e^(−cλ) ≪ 2^(−b). Expect (1) true; the risk is in the proof's uniformity and
in the arithmetic depths > 3s/4.
**Small bases.** P ≤ b^(1/8) with P ≥ 3 needs b ≥ 3^8 = 6561 (b = 6600, P = 3, Q = 2200 barely); there p(7s) ≈ e^(−660).
So no base where (1) can be computed satisfies the hypotheses: b = 30…210 only RESEMBLE G (P too large relative to b).
At b = 60, P = 3 a residue class holds ≈ 740 grid points and grid·p ≈ 1: (1) is meaningless there.
