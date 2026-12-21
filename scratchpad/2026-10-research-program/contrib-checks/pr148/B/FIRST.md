# PR 148, referee B: first reading (statement only; written before reading the proof)

## The statement in my own words

Base b, L = ⌊(b+3)/5⌋. I_b = {n ≥ 0 : len_b(n²) + len_b(n³) = b} (Dan, `Basic.lean`: `lengthRoots b 2 3`; the
range bound `b^rootBound` does not cut anything off). For an integer y and a cutoff c let
R_c(y) = (⌊d_i(y)/2⌋)_{i ≥ c}, d_i(y) = ⌊y/bⁱ⌋ mod b (finitely many nonzero entries).

**rigid.** For every b ≥ 64 with 5 ∤ b, and all n, n' ∈ I_b: if R_{L−2}(n²) = R_{L−2}(n'²) and
R_{2L−3}(n³) = R_{2L−3}(n'³), then n = n'.

**diameter.** Same hypotheses with cutoffs L−2+r and 2L−3+r (r ≥ 0): then |n − n'| < b^r.

**family.** For b = 2^k in Dan's family (k ≥ 3, 4 ∤ k) with b ≥ 64: the map n ↦ (records) is injective on A_b.

Pair index: Dan's label pairs are {2i, 2i+1}; ⌊d/2⌋ = i is exactly the pair of the label d. So the records are
the pair-index sequence of the high parts of the two powers.

## What would refute it

Two distinct n ≠ n' in I_b (b ≥ 64, 5 ∤ b) whose squares agree digit-by-digit up to the low bit at every position
≥ L−2 and whose cubes do so at every position ≥ 2L−3.

## Reduction (my own, before reading the proof)

Let n > n', D = n − n', x = n + n'. Digit differences at recorded positions are in {−1, 0, 1}, so
A := n² − n'² = Dx = Σ_{i ≥ L−2} δ_i bⁱ + t and B := n³ − n'³ = D(3x² + D²)/4 = Σ_{i ≥ 2L−3} ε_i bⁱ + t',
δ, ε ∈ {−1,0,1}, |t| < b^{L−2}, |t'| < b^{2L−3}. Since A ≥ x ≥ 2b^{L−1}+1 and B ≥ 3x²/4 ≥ 3b^{2L−2}, the top
nonzero signed digit is +1 at positions j ≥ L−1, k ≥ 2L−2 and |A − b^j| < b^j/(b−1), |B − b^k| < b^k/(b−1).
Then (4/3)·B/A = x + D²/(3x) ∈ [x, 4x/3), and (4/3)B/A = (4/3)b^u·ρ with u = k − j, ρ ∈ ((b−2)/b, b/(b−2)).
So b^u(b−2)/b < x ≤ (4/3)b^u·b/(b−2) (up to strictness).
Length classes: b = 5L−3+s, s = (b+3) mod 5; s = 0, 1, 2 give n ∈ [b^{L−1}, b^{L−2/3}), [b^{L−2/3}, b^{L−1/2}),
[b^{L−1/2}, b^{L−1/3}); s = 4 (b ≡ 1 mod 5) gives I_b = ∅; s = 3 (5 | b) gives n ∈ [b^{L−1/3}, b^L), the case that
breaks the argument (x can sit near (4/3)b^L). So for 5 ∤ b: 2b^{L−1} < x < 2b^{L−1/3}.
u ≤ L−1 is impossible once (4/3)·b/(b−2) < 2 (b > 6); u ≥ L is impossible once b^{1/3}(b−2)/b ≥ 2 (b ≥ 14).
**Expectation:** rigidity holds for every b ≥ 14 with 5 ∤ b, so the threshold 64 is a convenience, and fails (if
at all) only at small bases or at 5 | b. The diameter claim follows the same way for D ≥ b^r.

## Small exact tests planned

- Exhaustive: every base b ≤ 63 with |I_b| small enough (hash all records, report every collision), at the stated
  cutoffs and with both cutoffs raised by 1, 2 (to see where rigidity first fails and that the diameter bound
  holds); also 5 | b as a control (expect collisions).
- b = 64 … ~200, 5 ∤ b: random n ∈ I_b, partners n − D for D = 1 … ~2b and n ± b^r, n ± c·b^r; and a targeted
  search near the extremal shape (D ≈ (3/4)b^e, x ≈ (4/3)b^u) where a collision would have to live.

## Where a proof of this shape is weakest

- The tail bound: the cutoffs L−2 and 2L−3 are exactly where the tail drops below the size of A and B; an
  off-by-one in the minimum of x (n' ≥ b^{L−1}) or in |t| would break it.
- The length classes: whether the proof really uses x < 2b^{L−1/3} (needs 5 ∤ b) and treats the class b ≡ 1 mod 5.
- "Zeros above the top": when len(n²) ≠ len(n'²) the record compares a top digit with 0; my reduction handles it.
- The consequence: positions in the concatenated word coincide only if the square lengths are equal (they are:
  lengths are monotone and sum to b).
