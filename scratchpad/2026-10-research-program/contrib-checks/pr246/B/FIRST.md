# FIRST (referee B, pull request 246), written before reading the contributed proofs, Lean files or check.py

Written 2026-12-29 11:58 UTC (date -u). Read so far: the record (offset-words NOTES §1 to §5.2, low-sampler §3.1
to §3.2, the EXPERIMENTS entries C4.36, C4.44, C4.47, C4.49 to C4.54, C4.56, the statements of continued-draw,
fine-density, legal-completions) and the contributed NOTES.md lines 1 to 72 (statement only).

## What (5) of C4.36 §5.1 says (my reading)

Setting. b = pR, gcd(p, R) = 1, offsets = residues mod R, each bin has p letters; zero deleted at the start.
A retained prefix at depth j (2j distinct nonzero letters, the lower root and frozen pairs) fixes the two classes
C_sq, C_cu modulo R^h of the two refreshed h-digit blocks (h = n + 1). The draw (§3.4, "without killing", C4.51's
`run`): letters exposed from the low end, in each pair the square letter first, then the cube letter; the letter at
block position t of a word lies in the bin c fixed by its prefix w (w + b^t·c ≡ C mod R^(t+1), display (3)); it is
uniform among the still unused nonzero letters of that bin and is deleted. S = unused nonzero letters at depth j.
λ_j = 1 − 2j/b (deterministic). D = max over the test family of §4 of |H(S) − λ_j^(a_H)|: the bin tests (|S ∩ bin|/p,
a = 1, the zero deletion included), and for EVERY class the ordinary (mod R^n) and narrow (mod R^(n+1)) tests on
n-digit words in [0, b^n): H = fraction of the class's words whose n digits are distinct and all in S; absolute
deviations, one D for all. (5) is stated in the case D < 1/10.

Event of (5), per slot σ ∈ {square, cube}, per z ∈ S, per set F with z ∈ F and |F| ≤ n (§5.2 takes F = the whole test
tuple, which contains z; C4.44 also F = {z}): A_σ = {the 2n letters of the first n drawn pairs all avoid F, and the
letter of slot σ at the last pair (block position n) equals z}; the other last letter is free (may be in F).
(5): Pr_draw(A_σ) = (b·λ_j)^(−1)·(1 + O(D + 1/p)), i.e. |b·λ_j·Pr(A_σ) − 1| ≤ C_n·(D + 1/p), with C_n depending on n
only (C4.44's third reading: exp(O(n)) is what the record means). Not conditioned on survival; with D < 1/10 and
large p no cap can intervene, so killed and continued draws agree.

## The explicit bound I expect from the recorded parts (derived here before reading the proofs)

Payoff f = indicator of A_σ on the endpoint. C4.54 `transfer` at t = T = 2(n+1): |u^T·P − M| ≤ E·M,
E = 4((3/2)^T − 1)(D + T/p), M = proposal average over legal endpoints = H_σ/p^T, H_σ = number of legal full word pairs
in A_σ (C4.56's H with the SELECTED word first; for the cube slot the classes exchanged, which is harmless because the
proposal is a product of two uniform word laws and legality is symmetric). C4.56 `full_hit`: a·L − c·|X||Y| ≤ H ≤ a·U,
c = n² + 5n|F| + 2n + 1, a = x·y, x = #distinct-in-S words of the narrow class X (n digits, mod R^(n+1), fixed by z mod R),
y = same in the ordinary class Y (mod R^n). Writing V = R|X|/p^n (|V − 1| ≤ R/p^n by C4.50 `counts`), the word tests
x/|X|, y/p^n ∈ u^n ± D and the bins L/p, U/p ∈ u ± D give b·M = V·q with |q − u^N| ≤ 3D + c/p (three factors, each in
[0,1], N = 2n + 1), so |b·M − u^N| ≤ δ := R/p^n + 3D + c/p and b·M ≤ 2. Then
u^N(b·u·P − 1) = b(u^T·P − M) + (b·M − u^N) gives u^N·|b·u·P − 1| ≤ b·M·E + δ, hence
|b·u·P − 1| ≤ (2E + δ)/u^N and ≤ E + (1 + E)δ/u^N. With |F| ≤ n (c ≤ 6n² + 2n + 1), T/p ≤ T(D + 1/p), R/p^n ≤ 1/p
(if R·p ≤ p^n, from Windows) and u ≥ 3/4: |b·u·P − 1| ≤ [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^N·(D + 1/p).
This is exactly the contributed K_n; I note that I knew the contributed statement when deriving it.

## What would refute it; small exact cases; where I expect weakness

Refutation: any start meeting the hypotheses with |b·u·P − 1| above the bound (precise form is the sharpest).
Exact tests: R = 1 (one bin; n = 1, p ≥ 27 for 20T ≤ 3p; D can be 0 with u = |S|/p; `precise` < 1 from p ≈ 100);
R = 2 needs n = 3 for Windows (p ≥ 54): needs a grouped exact computation (residues mod R^(n+1−t)), checked against
brute force at small p. Weak points expected: (1) whether `probability` reads the event from the endpoint digits of
`run` (actual shifts, carries) or from a proxy; (2) the cube slot: the square's last letter can be z, which removes
z; the exchange in the count must still match the draw; (3) WordTests demanded for every class, absolute, same D,
u in place of λ_j (fine if u := λ_j); (4) R/p^n absorbed via Windows only for n ≥ 1; (5) sizes: K_n ≈ 10^486 at
n = 800, so the estimate says nothing until D + 1/p < 10^(−487); the record's O(D + 1/p) at fixed n is exp(O(n)) and
no recorded estimate makes D that small; (6) Balanced and WordTests are hypotheses, not derived (the test family is
not indexed in Lean); (7) z ∈ F is required; z ∉ F is not what §5.2 needs but a careless record sentence could
suggest it.
