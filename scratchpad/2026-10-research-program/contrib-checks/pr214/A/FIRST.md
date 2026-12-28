# PR 214, referee A: FIRST.md (written before the contribution's proofs were read; 2026-12-28, 03:26 UTC by `date -u`)

Read so far: the brief, IVORY-RULES, the assignment (incl. its summary of the claim), the check reports of PR 204/206/208/210,
`PUBLIC/OPEN.md` §2 items 1, 8, 9, `W3/C4-QS.md` §1–§4. Nothing in `contrib/lumen/cube-lifts/` opened yet.

**(b)** (item 1(b)): there are c > 0 and infinitely many b with valid lists X, Y (`JoinInput b X Y`: no repeats, X in
[b^(L−s−1), b^(L−s)), Y in [0, b^s)) with |X|, |Y| ≥ 2^(c·b), `JoinPasses b x y` for EVERY (x, y) ∈ X × Y, and single
mask: one set D(x) on X, one set E(y) on Y, one residue mod b−1 on each side. **(Q)**: infinitely many b with valid lists
of ≥ 2^(b^c) entries each, every pair passing (no mask condition). Sides b^(κs) = 2^(κ·b·log₂b/10) give both, for any
κ > 0, at infinitely many b (b^(κs) ≥ 2^(cb) once log₂ b ≥ 10c/κ; ≥ 2^(b^c) for c < 1).

**Why family G could not.** On G (b = PQ, P^(2s) | x, Q^s | y, 10 | b) (xB+y)³ ≡ y³ mod B³, so the window of (x, y) is
W(y) = digits 2s…3s−1 of y³, the suffix's own window, the same for every prefix. A suffix can be in an all-pass rectangle
only if E(y) ∩ W(y) = ∅: the count V of such η < P^s (item 9) has no lower bound; C4.38 reduces G to V and stops.

**What a translate must do.** Take x ≡ p^s·h (mod p^(2s)), p^s | x, y = Q^s η. Then mod B³:
(xB+y)³ ≡ y³ + 3xBy² + 3x²B²y; x²y ≡ 0 mod B (p^(2s)Q^s | x²y), and xy² ≡ p^s h Q^(2s) η² = B·Q^s h η² (mod B²),
so the window is the s low digits of ⌊y³/B²⌋ + 3Q^s η² h, i.e. W(y) + Q^s·(3hη² mod p^s) mod B. E(y) and D(x) do not
change (n ≡ y mod B; D depends on x alone). With ONE h for all of X × Y, the shift is a function of η: h must move the
window of many η off E(y), and the prefix count of C4.38 must hold on the translated grid at that same h, with the
alphabet avoiding E and every window of Y. Averaging over h is free for existence (max ≥ mean) but only if the prefix
side holds at every h (or at the chosen h), with no average over h on that side; h = 0 must not be used.

**Where I expect it to break.**
1. Input 1: C4.36 was verified for R ≤ p⁷ (b ≤ p⁸) by both PR 204 referees; Q ∈ [p^(7+δ), p^(15/2)] is outside. PR 206
   §2.1's extension to R ≤ p^A was checked only in outline. Also C4.36 counts the low words only; here the joint event
   "low words clean AND the shifted window misses them" over η, for one h, is a new statement, not C4.36.
2. Input 2: C4.38 needs P ≤ b^(1/8−ε): with b = pQ, Q ≥ p^(7+δ) gives log_b p ≤ 1/(8+δ): that is where 7+δ comes from;
   Q ≤ p^(15/2) gives log_b p ≥ 2/17. TRANSFER's grid is t = (j+ξ)/N; a translate is another ξ, and the start (§2) is a
   continuum statement transferred at cost O(b^T/N) — uniform in ξ if stated so; but the modulus is now p^s·(grid of
   p^(2s)), and the alphabet depends on h through the windows: the order "h, then Y's windows, then Z, then count" must
   be the one the uniform-in-Z bound allows (it is uniform in Z, so any order costs nothing if Z ⊇ 7s letters).
3. The alphabet: prefix letters must avoid E (2s letters) and the union of the windows of the selected Y (up to b
   letters!) unless the selection goes per column as in C4.38/C4.39 (each column only needs its own window ∪ E ≤ 3s).
4. Constants: |Y| ≥ p^s e^(−O(s)) = b^((log_b p − o(1))s); κ < 1/8 needs δ → 0; check the 2^b, C(b,2s), (b−1) losses.
