# PR 208, referee A: first statement (written before reading the contribution's proofs; 2026-12-27 21:10 UTC)

Sources: pinned `Statements.lean` 67–113, `Basic.lean` 20–85; `W3/C4-QS.md` §2; `W3/C4-Q.md` §1, §3.

**Family G.** 10 | b, so L = ⌊(b+3)/5⌋ = b/5, s = L/2 = b/10, e = L − 2s = 0, B = U = b^s. b = P·Q, gcd(P,Q) = 1,
P ≥ 3. With e = 0, Proposition G gives M_x = P^(2s), M_y = Q^s; the family conditions hold (primes of P: α = 2as,
γ = 0; primes of Q: α = 0, γ = as), so Lemma S holds: on F_x × F_y the window of (x, y) is win(y) = digits 2s … 3s−1
of y³ (zeros included), and Lemma Z: win(y) = s zeros iff y³ < b^(2s).

**Leading lists.** H(x) = top s digits of x² (= of (xB)²) followed by top s digits of x³. The pinned
D(x) = commonTop((xB)², (xB+B−1)², s) ++ commonTop((xB)³, (xB+B−1)³, s); each commonTop is either [] (lengths
differ) or a top-first prefix of the leading digits of (xB)^k capped at s. So D(x) is a sublist of H(x) (prefix of
each half). H rep-free and set(H) ⊆ Z imply D rep-free and set(D) ⊆ Z: a bound for H suffices for the X-side
condition of Corollary P′ (the converse direction is not needed for a construction).

**Band and range.** x ∈ [U/b, U) is the valid range. n = xB + y ∈ A_b needs len n² = 4s and len n³ = 6s, i.e.
n ≥ b^(2s−1/3); so x/U ≥ b^(−1/3) suffices, and b^(−1/3) < 1/2 for b ≥ 9: the band x/U ∈ [1/2, 199/200) lies in I.
Grid: x = P^(2s)·m in the band; N ≈ (199/200 − 1/2)·U/P^(2s) = 0.495·(Q/P)^s. With P ≤ b^(1/8−ε),
U/P^(2s) ≥ b^(s(3/4+2ε)): about (3/4 + 2ε)s free base-b digits, far fewer than the 2s digits of H(x).

**My count.** If the 2s digits were independent and uniform, the fraction with all digits in Z (|Z| = z) and no
repeat is z(z−1)…(z−2s+1)/b^(2s) = (z)_(2s)/b^(2s) = p(z). For z = 7s: ln p(7s) ≈ s·∫₀² ln((7−t)/10) dt ≈ −1.03 s,
so p(7s) = e^(−Θ(s)) = b^(−o(s)) and N·p(z) = b^((3/4+2ε−o(1))s) → ∞. Where 7s likely enters: at depth k < 2s the
forbidden set Z^c ∪ {earlier digits} has at most b − z + 2s ≤ b/2 letters iff z ≥ b/2 + 2s = 7s: at least half the
digits stay allowed at every step.

**Can c·p(z) ≤ fraction ≤ C·p(z) hold uniformly over all Z of 7s digits, Z chosen after the grid?**
- A union bound over the ≤ 2^b = 2^(10s) alphabets is harmless in a random model (Chernoff with mean N·p ≫ b), so
  the statement is plausible; a proof must not use it in a way that needs per-Z probabilities.
- First digits: the top digit of x² lies in [b/4, 0.99b) with density ∝ u^(−1/2), of x³ in [b/8, 0.985b): Z can
  bias the first one or two levels by constant factors only (e.g. Z^c = 3s digits on [0.25b, 0.55b) keeps only
  about half the grid at the first square digit), not kill it: the measure of t whose square or cube top digit
  falls in a set of 0.3b digits is at most ≈ 0.242 + 0.252 < 0.495.
- Deeper levels: N has only ≈ b^(3s/4) points, so at depth > log_b N a cell of the digit tree holds O(1) grid
  points; the next digit is then a function of the parent, and the cube's top digits are (nearly) a function of the
  square's top digits (x² to within b^s fixes x to within ~1). A cell-by-cell near-uniformity statement cannot hold
  past depth ≈ 3s/4, so any proof must average over parents. **It fails if** the averaging bounds an exceptional
  set of parents by an absolute mass η·N that is not ≪ p(z)·N, or picks the exceptional set after Z (then a union
  over Z is hidden), or if Z can correlate with the deterministic parent → next-digit map (Z chosen to contain the
  digits that the grid's deterministic continuations favour, or exclude them). A Fourier/missing-digit approach is
  weak here: for a generic Z of density 0.7 the per-level ℓ¹ Fourier norm is about √b, and its s-fold product
  dwarfs any saving. Repetition-freeness makes the mask depend on the parent too.
- Upper bound: fails if H concentrates (many x with H(x) inside few digits): ruled out only by the same
  equidistribution, with errors relative to p(z), not absolute.
