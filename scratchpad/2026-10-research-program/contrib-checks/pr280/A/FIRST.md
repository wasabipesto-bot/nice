# PR 280, referee A: what I expect, written from the record before reading the contributed proofs

Written 2026-12-30 (17:50 UTC, from `date -u`), from `paired-heads/TRANSFER.md` §§1 to 2.3, the entry C4.37 and
the assignment's statement of the claim only. Lean not compiled by me.

## The step (C4.37 `TRANSFER.md` §2.2), with its quantifiers

Given real β > 0 (in the record β = R_*/N ≤ b^(−5γi) < 1, so β ≤ 1 suffices; β > 1 never occurs) and an integer
K ≥ 1 (the record takes 1 ≤ K ≤ 2D and sums "geometrically", so K runs over a dyadic sequence; nothing restricts
it to powers of two in §2.2 itself). The counted set is

  P(K, β) = { (u, v) ∈ Z² : K ≤ max(|u|, |v|) < 2K (closed below, open above); v ≠ 0;
              1/4 ≤ −u/(3v) ≤ 1 (closed both ends); ‖βu²/(3v)‖ ≤ 2δ (closed, display (3)) },
  δ = min(β, K^(−1/3)).

Claim: #P(K, β) ≤ C·K^(5/3) with C absolute (uniform in β ∈ (0, 1] and K ≥ 1). The record's §2.3 uses it as
"the number of frequencies of the shell on (3)" with exactly this set (it uses (3) with ≤ and the same δ).

## What I derive in advance (to compare against)

- Vertex: u = −3v·t0, t0 ∈ [1/4, 1], so sign(u) = −sign(v), u ≠ 0, and 3|v|/4 ≤ |u| ≤ 3|v|. Then
  max(|u|, |v|) ≤ 3|v| gives |v| ≥ K/3 (so |v| ≥ ⌈K/3⌉), and |v| ≤ max < 2K. So #v ≤ 2·(2K − ⌈K/3⌉) < 4K,
  and for fixed v, u has ONE sign (the record's "fix a sign of u" is then automatic).
- Small β (β ≤ K^(−1/3), δ = β): for fixed v the values x(u) = β|u|²/(3|v|) (in absolute value; all of one sign,
  that of v) have consecutive gaps β(2|u|+1)/(3|v|) ≥ β(3|v|/2 + 1)/(3|v|) > β/2.
  A window of length 4δ = 4β about an integer holds at most 4β/(β/2) + 1 = 9 values ("nine per witness").
  The range of |x| is [3β|v|/16, 3β|v|], length (45/16)β|v| < (45/8)βK; integers within 2β of it number at most
  (45/8)βK + 4β + 1. So per v at most 9((45/8)βK + 4β + 1), which is ≤ 9(8βK + 1) when K ≥ 2 and needs a look
  at K = 1. With βK ≤ K^(2/3): per v ≤ 81K^(2/3) at worst (K ≥ 1). Ties (a value exactly midway, two nearest
  integers) do not matter if hits are counted by "some integer within 2δ" rather than by a nearest integer.
- Fourier regime (β ≥ K^(−1/3), δ = K^(−1/3) = 1/R): H = ⌊R/10⌋ ≥ 2 needs R ≥ 20 (K ≥ 8000); radius
  2/R ≤ 1/(2H) needs H ≤ R/4: true. A Fejér count of one v over |u| ≤ J = 2K (n = 4K + 1 samples, M = 4K)
  with a = β/(3v), L = 2|a| = 2β/(3|v|) ∈ (β/(3K), 2β/K]: the bound (π²/4)(n/H + 8M√(HL) + 36/√(HL)) gives
  terms ≈ (4K+1)/H ≤ 80R² + o, 32√(2HβK) ≤ 32R²/√5 (β ≤ 1, H ≤ R/10), 36√(3K... )/√(Hβ) ≤ 36√(3K/(Hβ)) with
  β ≥ 1/R, H ≥ R/20: ≤ 36√60·R^(3/2)... i.e. ≤ 36√3·R² once R ≥ 20. I expect per-v ≤ c·π²R² with c of order 40
  to 50 from these; 105 must dominate the largest of the three regimes after the same comparison.
- Bounded shells (R < 20 and β > 1/R): trivially #u per v ≤ 2·(3|v|) + 1 ≤ 12K, and 12K = 12R³ ≤ 240R²
  for R < 20: that exceeds 105π²R² ≈ 1036R²? No: 105π² ≈ 1036.3 > 240, so the trivial bound fits. Expect that.
- Sum over v: #v < 4K ≤ 5K, so 105π²R²·5K = 525π²R^5 = 525π²K^(5/3).

## What a finite statement must contain to replace §2.2

The set exactly as above (each inequality as written: shell closed/open, v ≠ 0, vertex interval closed, (3)
closed, radius 2δ with δ = min(β, K^(−1/3))); all K ≥ 1 (or at least every K the record uses), all 0 < β ≤ 1;
an explicit constant; no hidden hypothesis (R³ = K exact, R real).

## Where a formal statement could fall short

- `pairs` defined over a box |u|, |v| ≤ something smaller than the shell, or with u ≥ 0 only, or with the vertex
  test written as 1/4 < … or as u·v < 0 only; the nearest-integer distance defined via `round` (ties) rather than
  "some integer within 2δ"; the radius δ instead of 2δ; δ with R^(−1) not equal K^(−1/3) (R³ = K needed).
- The Fejér input applied with a hypothesis (H ≥ 1, radius ≤ 1/(2H), M ≥ n − 1, L > 0) that is not discharged
  for every v, or a count over a superset of the u (fine) versus a subset (not fine).
- The regime split: β = 1/R must fall in one branch; R < 20 with β > 1/R covered; K = 1 (R = 1, H = 0).
- The final constant: 525 = 5·105 needs #v ≤ 5K; per-v constant 105π² must cover all three regimes.
