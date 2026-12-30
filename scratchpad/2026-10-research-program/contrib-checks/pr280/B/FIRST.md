# PR 280, referee B: FIRST.md (written from the record and the statement only, before the contributed proof)

Sources read so far: `paired-heads/TRANSFER.md` §§1 to 2.3; `EXPERIMENTS.md` C4.37; the "Statement" section of
`vertex-shell/NOTES.md` (lines 1 to 41). Not yet read: the rest of NOTES.md, the Lean, check.py, PR 278.

## 1. The set §2.2 counts (record)

Frequencies k = (u, v) in Z², in the shell K ≤ |k|_∞ = max(|u|, |v|) < 2K (closed below, open above), 1 ≤ K ≤ 2D
(the record says "dyadic shells"; K is not said to be a power of two in the display, only through "dyadic"),
with v ≠ 0, t0 = −u/(3v) in the CLOSED [1/4, 1], and (3): ‖βu²/(3v)‖ ≤ 2δ (non-strict, closed radius),
δ = min(β, K^(−1/3)), ‖·‖ the distance to the nearest integer. β = R_*/N > 0; in the record β ≤ b^(−5γi) < 1.
Claim: #{such k} = O(K^(5/3)), the constant absolute (uniform in β, N, ξ, b). The contributed statement:
the same set with R real, R ≥ 1, R³ = K, δ = min(β, 1/R), 0 < β ≤ 1, any positive integer K, and
# ≤ 525π²R^5, per v at most 105π²R² values of u. As read from the statement, the set agrees with (3) clause by
clause (I check every clause against the Lean text later).

Consequences of the vertex condition (mine): u = −3v·t0 with t0 in [1/4, 1], so u ≠ 0, sign u = −sign v,
3|v|/4 ≤ |u| ≤ 3|v|. With the shell: |v| ≥ max/3 ≥ K/3, |u| ≥ K/4, both < 2K. |X| = β|u|·t0 ≤ 2βK (strict
since |u| < 2K). The map (u, v) → (−u, −v) preserves the set (X → −X), so the count is twice the count for v > 0.

## 2. My own proof sketch

**β ≤ K^(−1/3) (δ = β).** Fix v > 0 (u < 0); a = |u| runs over an interval in [3v/4, min(3v, 2K)). X(a) =
βa²/(3v) is increasing in a with gaps X(a+1) − X(a) = β(2a+1)/(3v) > 2βa/(3v) ≥ β/2. A closed window
[z − 2δ, z + 2δ] of length 4δ ≤ 4β holds m values with m − 1 gaps each > β/2, so m − 1 < 8: at most 8 values of
u per integer z (9 is a safe but not sharp constant; 8 if the gap bound is strict, which it is). Witnesses z: the
integers in [−2δ, 2βK + 2δ], at most 2βK + 4δ + 1 ≤ 6βK + 1 of them. Per v: ≤ 8(6βK + 1) ≤ 8(6R² + 1) ≤ 56R².
Number of v: K/3 ≤ |v| < 2K, at most 2(2K − 1) < 4R³. Total ≤ 224R^5 ≪ 525π²R^5 ≈ 5181R^5.
Multiplicity: distinct u give distinct X for fixed v (monotone in |u|, one sign), so no double count; a pair with
two nearest integers (X exactly half-integer, possible only if 2δ ≥ 1/2) is still one pair: the count is of pairs,
not of (pair, witness), so ties cost nothing in the bound as long as the per-z count is summed over z (an upper
bound) and not equated.

**β > K^(−1/3) (δ = 1/R).** Fejér kernel F_H(x) = H^(−1)|Σ_(0≤a<H) e(ax)|² = Σ_(|h|<H)(1 − |h|/H)e(hx) ≥ 4H/π²
for ‖x‖ ≤ 1/(2H). With 2δ = 2/R ≤ 1/(2H), i.e. H ≤ R/4: per v, #{u: ‖X‖ ≤ 2/R} ≤ (π²/(4H)) Σ_u F_H(X(u)) ≤
(π²/(4H))(n + 2Σ_(1≤h<H)|Σ_u e(hX(u))|), n = number of u summed (record: all |u| ≤ 2K, n = 4K + 1). The phase
h·βu²/(3v) has second difference 2hβ/(3|v|) =: μ_h, constant, so the second-derivative estimate (C4.73:
|Σ| ≤ 4CM√μ + 9/√μ, C = 1, M = n − 1 = 4K) gives |A_h| ≤ 16K√μ_h + 9/√μ_h. With |v| ≥ K/3, μ_h ≤ 2hβ/K, and
|v| < 2K, μ_h > hβ/(3K). Sum over h < H: Σ√h ≤ (2/3)H^(3/2), Σh^(−1/2) ≤ 2√H. Per v:
(π²/4)[(4K + 1)/H + 2·16K√(2β/K)(2/3)H^(3/2)/H + 2·9√(3K/β)·2√H/H]. With H = ⌊R/10⌋ ≥ R/20 (R ≥ 20, so H ≥ 2)
and H ≤ R/10, β ≤ 1, β > 1/R: first ≤ 20(4R³+1)/R ≤ 81R²; second ≤ (64/3)√(2KH) ≤ (64/3)√(0.2)R² ≈ 9.6R²;
third ≤ 36√(3K/(Hβ)) ≤ 36√(3·20·R³·R/R)... = 36√60·R² ≈ 279R². Sum ≈ 370R², times π²/4: ≈ 92π²R². So the
constant 105π² per v is about what this route gives (I expect the contributor's 105 to come from such a sum with
slightly different term constants), and 525 = 105 × 5 with "at most 5K = 5R³ values of v" (my count: < 4K).
β ≤ 1 is used in the second term; dropping it, the term grows like √β.

**R < 20 (K < 8000), β > 1/R.** Trivial: per v at most #{u: 3|v|/4 ≤ |u| ≤ 3|v|, |u| < 2K} ≤ 2K < 2R³ < 40R².
So the three ranges cover all K ≥ 1, 0 < β ≤ 1 provided the trivial range is R < 20 and the Fourier range is
R ≥ 20 (K ≥ 8000 exactly when R ≥ 20, since R³ = K). The ranges meet at β = 1/R: there both formulas give
δ = β = 1/R; the case split must put β = 1/R in one of them (either works: spacing needs δ ≤ β, Fejér needs
δ = 1/R ≤ 1/(4H)·... and β ≥ 1/R for the third term).

## 3. Where the bound must fail if a hypothesis is dropped

- β > 1 allowed: β = 3·L with L a common multiple of all |v| < 2K makes every X an integer, so every cone pair
  counts: ≈ c·K² pairs (c ≈ 3 on my reckoning), above 5181K^(5/3) once K^(1/3) > 5181/c, K ≈ 6·10^9. Not
  reachable by enumeration; true in principle. So β ≤ 1 (or any bound) is needed for a uniform constant.
- Vertex condition dropped (v ≠ 0 only, u free in the shell): for v with |v| small, X = βu²/(3v) with v = ±1,
  β = 3: all integers; even with β ≤ 1, β = 1, v = ±1 or ±3: X = u²/3 or u²/9 hits for a positive proportion of u,
  so the per-v bound K^(2/3) fails for |v| bounded. The vertex condition (|v| ≳ K) is essential for per-v.
- v = 0 allowed: undefined; the set must exclude it.
- Radius: 2δ with δ = min(β, R^(−1)); with δ = K^(−1/3) in the spacing range (β tiny), the per-z count would
  become ≈ 4δ/(β/2), unbounded as β → 0: the min with β is essential for the spacing argument.
- Shell open above vs closed: changes the count by the pairs with max = 2K; the bound has room, but the
  equivalence `mem_pairs` must match the record's "< 2K".

## 4. Degenerate cases to compute

K = 1 (R = 1): pairs (u, v) = (∓1, ±1) only (t0 = 1/3), X = ±β/3 within 2β of 0: count 2 for every β. K = 2..7;
K = 7999, 8000 (R = 20 exactly, H = 2), 8001; β = 1; β = 1/R exactly (K a cube) and the nearest rationals on both
sides; β very small (count 0 for K > 32: |X| ≥ βK/16 > 2β); ties ‖X‖ = 2δ exactly (rational β: find pairs at
equality; for δ = 1/R irrational, equality impossible unless R rational, i.e. K a cube); v < 0 (symmetry);
u = 0 (excluded by t0 > 0); t0 = 1/4 and t0 = 1 exactly (u = −3v/4 needs 4 | v; u = −3v); the shell boundary
max = K and max = 2K.

## 5. How I handle R exactly

Never compute R. β = p/q rational. δ = β iff β ≤ 1/R iff p³K ≤ q³. Distance: num = p·u², den = 3q|v|,
r = num mod den, d = min(r, den − r); ‖X‖ = d/den. If δ = β: test d·q ≤ 2p·den. If δ = 1/R: d/den ≤ 2/R iff
d³·K ≤ 8·den³. Bounds: count ≤ 525π²R^5 is compared exactly via count ≤ 525·π²·K^(5/3): I use rational
enclosures of π² (π² ∈ [9.8696044, 9.8696045]) and compare count³ with (525π²)³K^5 using integer/rational cubes
(lower enclosure of π² for a "holds" verdict). Per v: count_v³ ≤ (105π²)³K² likewise.

## 6. Where I expect a proof of this shape to be weakest

(i) The witness count in the spacing range (range of X: does it use |u| < 2K and t0 ≤ 1, or a cruder bound;
8βK + 1 in the statement of the assignment is cruder than mine, fine). (ii) Both signs of u for one v: only one sign
can occur under the vertex condition; if the argument sums over |u| ≤ 2K both signs, it must double the per-z count.
(iii) The Fejér range: H ≥ 1 needs R ≥ 10; R in [10, 20) must go to the trivial bound; the use of |v| ≥ K/3
(only from the vertex condition) in both directions of μ_h. (iv) The interval length n = 4K + 1 vs the actual
number of u. (v) The number of v (5K) and the constant 525. (vi) The cast between R and K (R real with R³ = K:
fine, every K ≥ 1 has one). (vii) Whether the finite set in Lean is a Finset over a box large enough to contain
every solution (box |u|, |v| < 2K or ≤ 2K) — a filter over too small a box would make `mem_pairs` false.
