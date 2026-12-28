# PR 214, referee B: FIRST (written before the contribution's proofs were read; 2026-12-28 03:27 UTC by `date -u`)

Read so far: the assignment's summary of the claim, the check reports of C4.36–C4.39, the pinned definitions, TRANSFER §1.

**Own derivation.** b = pQ, B = b^s = p^sQ^s, b = 10s so rootLen = 2s and the window is digits 2s..3s−1 of n³.
x = p^s·h + p^(2s)·t, y = Q^s·η, n = xB + y. n³ = x³B³ + 3x²yB² + 3xy²B + y³.
- 3x²yB²: x² is divisible by p^(2s), y by Q^s, so x²yB² is divisible by p^(4s)Q^(3s): ≡ 0 mod B³.
- 3xy²B = 3·(p^s h + p^(2s) t)·Q^(2s)η²·p^sQ^s = 3Q^(3s)p^(2s)η²h + 3Q^(3s)p^(3s)η²t ≡ 3Q^sη²h·B² (mod B³).
So n³ ≡ y³ + 3Q^sη²h·B² (mod B³): digits below 2s are those of y³ (x, t, h invisible), and the window value is
w = (⌊y³/B²⌋ + 3Q^sη²h) mod B. It does not depend on t. Likewise n² ≡ y² (mod B) (2xyB ≡ 0 mod B²), so E(y) is unchanged.
**Dependence on h, digit by digit.** w ≡ ⌊y³/B²⌋ (mod Q^s): the Q-part is frozen. Digit i of w is d_i = c_i + Q·a_i with
c_i = d_i mod Q fixed by w mod Q^(i+1) and w mod b^i (hence by h mod p^i), and
a_i ≡ const(h mod p^i) + 3·Q^(s−i−1)·η²·h_i (mod p), h_i the i-th base-p digit of h. For p ∤ 3η the map h_i ↦ a_i is a
bijection of Z/p: each new base-p digit of h moves digit i of the window through the whole offset bin {c_i + Q·a}.
If at most ⌊p/2⌋ letters of E(y) lie in each bin (the cap), at least ⌈p/2⌉ values of h_i keep d_i out of E(y), so
for each such η at least ⌈p/2⌉^s values h < p^s give E(y) ∩ W = ∅. Pigeonhole over h: one h serves ≥ (#η)·2^(−s) of the η;
then pigeonhole over (set E, set W, residue) costs ≤ 4^b·b = e^(O(s)). That is my reconstruction of how the Y side
should go; the X side is C4.38's count on the grid x ≡ p^s h (mod p^(2s)), x ≡ r (mod b−1), alphabet [b] ∖ (E ∪ W),
z ≥ 7s; TRANSFER allows any real offset ξ ∈ [0, 1), and the class gives ξ = (ρ + h/p^s)/(b−1) mod 1.

**Where I expect it to break.** (1) C4.36 was checked for R ≤ p⁷ (b ≤ p⁸); Q ≥ p^(7+δ) is outside, and PR 206's
extension to p^A was checked in outline only. (2) The cap must be a property of the counted classes (C4.36's weights
lose mass only at the cap: is "every retained class has load ≤ ⌊p/2⌋ in every bin" what its §7 count gives?). (3) The
C4.38 count on a translate: its §2 start and its grid step are written for multiples of P^(2s); uniformity in h and in
the alphabet (which depends on h and on the pigeonholed W) must hold with constants independent of both. (4) p ∤ 3η and
p > 3 needed for the bijection; η = 0 mod p classes excluded. (5) Window ∩ E only for the Y side; the X side must
avoid the union over Y of the windows: this is why W must be pigeonholed to ONE set (cost C(b, ≤ s) ≤ 2^b).
(6) κ: |Y| ≈ p^s e^(−O(s)) = b^((log_b p) s − o(s)), log_b p ∈ [2/17, 1/(8+δ)]: κ < 1/(8+δ) only; "every κ < 1/8"
needs δ → 0 along the bases.

**Plan for (g).** My own transcription of len, dig, lowDigits, rootLen, rootBound, A_b, commonTop, forcedDigits,
joinWindow, JoinPasses, JoinInput. (i) Window formula: at small splits (p, Q, s) with b = pQ = 10s (e.g. (3,10,3),
(5,4,2), (3,20,6), (5,8,4), (7,10,7) where 10 | b), exhaustively over h < p^s, η < Q-relevant range (η < p^s), t in a
range: joinWindow(x, y) against lowDigits((⌊y³/B²⌋ + 3Q^sη²h) mod B, s); E(y) and lowDigits of n² against y.
Mutants: Q^(s−1) or Q^(s+1) in the shift term, no factor 3, window at position 2s+1, all must fail. (ii) The h-bijection
per digit and the cap count: for each η, #h with W ∩ E = ∅ against the product bound; mutant: cap removed (a bin with > p/2
letters of E must be able to block). (iii) Band, A_b, JoinInput on the translated progression. (iv) Search for an actual
all-pass product at a small split: for each h, group η by (E, W-set, residue), take X = translated rows in class −t with
D(x) nodup missing E ∪ W, pigeonhole on set D; check every pair with JoinPasses; compare h = 0. (v) An instance of the
Lean `from_counts` hypotheses, read from the Lean text, checked pair by pair.
