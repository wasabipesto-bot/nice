# pr206 / B: first statement, written before reading the proofs (2026-12-27, after 20:34 UTC)

Read so far: the brief, the assignment, `W3/C4-AP.md` §1.1, §2.2, §2.4, `W3/C4-PROVE.md` §1, and `NOTES.md` §1 (statement only).

**Family.** b = p·P₂·Q, pairwise coprime, P₂ = 2^α, Q = 5^γ, p prime (P₁ = p). L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s,
B = b^s. Mx = p^(2s+e)·P₂^α₂·Q^a₀ (α₂, a₀ as in (X)). Prefix x = Mx·j. The band x/B ∈ [1/2, 3/4) lies in the domain
[U/b, U) only if e = 0, and the length clause λ(n) = b holds on it only if b = 10s: for n = xB + y, n ∈ [B²/2, B²)
gives len(n²) = 4s, len(n³) = 6s. b divisible by 10 gives both. Put t = x/B ∈ [1/2, 3/4).

**Progression.** Mx is prime to b − 1, so a class r mod b − 1 fixes j mod b − 1; the class meets the band in
N ≈ B/(4(b−1)Mx) points, spacing h = (b−1)Mx/B in t. log_b N = s(q/2 − π) + O(1) (q = log_b Q, π = log_b p), and the
suffix side needs q < 2/3 − 2π, so log_b N < s/3.

**Shortened test.** (xB)² and (xB+B−1)² differ by about 2tb^(3s) on numbers of size t²b^(4s): they share ≈ s leading
digits (the cubes ≈ s − 1). For d well below s, D_d(x) = (the d digits of ⌊b^d t²⌋) ++ (the d digits of ⌊b^d t³⌋),
apart from x whose two ends straddle a digit boundary at depth d (relative measure ≈ b^(−(s−d))). Test: 2d letters,
distinct, nonzero, outside E₀ (|E₀| = 2s nonzero distinct letters).

**Random-model count.** Letters independent uniform on [0, b): P = (b−1−2s)(b−2−2s)···(b−2s−2d)/b^(2d)
= (b−1−2s)_(2d)/b^(2d), the main term of (1). Three things it ignores, to be tested:
1. The first letters are not uniform: ⌊bt²⌋ ∈ [b/4, 9b/16), ⌊bt³⌋ ∈ [b/8, 27b/64). The factor of the first pair depends
   on |E₀ ∩ these ranges|; for an arbitrary E₀ it is a constant ≠ 0.8², so (1) can hold only for E₀ "spread" there.
   Also ⌊bt²⌋ ≠ ⌊bt³⌋ always (t² − t³ ≥ 1/8): a factor 1 + O(1/b), harmless.
2. The 2d letters are not 2d free letters: on the curve t ↦ (t², t³) the d-digit cube head is fixed by the square head
   up to O(1) choices (t³ = t² − g(t), g = t²(1−t)). So the continuous pass measure μ_cont(d) is a sum over ≈ b^d
   cells of one variable, and whether μ_cont(d) = (1+o(1))·main needs proof: per-depth errors must be o(1/d) = o(1/b)
   summed over ≈ θb/5 letters. g′(2/3) = 0: near t = 2/3 the cube head is the square head minus a constant (window
   ≈ b^(−d/2), negligible in measure).
3. Sparse grid: for depth k ≤ log_b N the digits are archimedean (fixed by the position of t); for log_b N < k ≤ d they
   are fractional parts of A·j²/Q^(s−1−k), A′·j³/Q^(3s/2−k) (from the exponents: b^k t² = integer·j²/Q^(s−1−k) roughly),
   i.e. second derivative b^k h² < 1 in the whole claimed range when d < 2 log_b N: van der Corput regime, with
   points where the joint phase u·t² + v·t³ has zero second derivative (t = −u/3v, in the band for u/v ∈ (−9/4, −3/2)).

**Fewer points than cells.** At depth d the curve meets ≈ b^d cells (not b^(2d)); the grid has N per class. When
d > log_b N (which the claim needs: θ up to 4/9 > 1/3 > log_b N/s), a cell holds on average N·b^(−d) < 1 point, so
"proportion = main·(1+o(1))" cannot be a cell-by-cell statement. It can only mean: for the one union S_d of cells
(the passing heads, total measure ≈ main ≈ e^(−cb)), #{j ≤ N in class r : t_j ∈ S_d} = N·μ(S_d)·(1+o(1)), with
N·μ(S_d) = b^(Θ(s))·e^(−cb) → ∞. A naive Riemann count has an O(1) error per interval of S_d, i.e. O(b^d·main),
relative b^d/N > 1: useless. What would prove it: an induction on depth in which the error of adding a letter pair
is bounded on average over all surviving intervals (a mean-square / large-sieve bound for the sawtooth sums over the
interval endpoints √(m b^(−k)), ∛(m b^(−k)), i.e. van der Corput sums with phase ≈ b^k t²/h), with relative error per
step o(1/b) uniformly in r, and the inflection/stationary points of the joint phase handled. My expectation: the
weakest step is the size of the per-step error against 1/b (an O(1/b) error per step is O(1) in total), and the
uniformity in r near the depth where b^k h ≈ 1.

**Tests planned.** Bases b = p·2^α·5^γ with p² slightly below Q (N moderate at large b); exact counts per class for
depths on both sides of log_b N against (a) main, (b) μ_cont by fine integration, (c) adversarial E₀ (mutant:
E₀ inside [b/4, 9b/16) must break (1)); mutant grid (h replaced by a value making b^k h² integral: the test must see
the lattice); my own mean square over intervals near t = 2/3.
