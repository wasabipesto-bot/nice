# Pull request 276, referee A: what I expect before reading the proofs

Written after reading `TRANSFER.md` §1, §2.1 and §2.3, the entry C4.37 and the assignment's summary of the
claimed statements; before reading `NOTES.md` beyond its statements and before any Lean proof.

## The record's second estimate (C4.37 §2.1, second paragraph)

For every C ≥ 1 there is K_C such that: for a real phase φ, twice differentiable on an interval I of length M ≥ 1
in the summation variable, with μ ≤ |φ''| ≤ Cμ on I (μ > 0), |Σ_{j ∈ I ∩ Z} e(φ(j))| ≤ K_C (M√μ + 1/√μ).
Sketch: trivial bound for μ ≥ 1/16; otherwise φ' moves over a range of length ≤ CMμ, so meets O_C(1 + Mμ) unit
intervals [a, a + 1); near each integer (|φ' − a| < √μ) there are O(1 + 1/√μ) summands since φ' moves by ≥ μ per
step; the first estimate with δ = √μ on each remaining piece costs O(1/√μ). Total O_C(M√μ + 1/√μ).

Constants I expect from that sketch, with δ = √μ ≤ 1/2, i.e. μ ≤ 1/4:
- floors attained by the increments d_j = φ(j+1) − φ(j): at most V + 2 where V ≥ diameter of the d_j (the range
  [min, max] has length ≤ V and meets at most ⌊V⌋ + 2 integers' unit intervals);
- per floor a: lower piece d ∈ [a, a + δ), upper piece d ∈ (a + 1 − δ, a + 1): each holds ≤ ⌊δ/μ⌋ + 1 ≤ 1 + 1/√μ
  increments (gaps ≥ μ, one direction); middle d ∈ [a + δ, a + 1 − δ] costs ≤ q(δ/2) ≤ 2/(πδ) < 1/δ;
  per floor ≤ 2 + 3/δ ≤ 4/δ when δ ≤ 1/2;
- one unpaired last term: 1. Total |S| ≤ 1 + 4(V + 2)/√μ.
- With V = CMμ (|φ''| ≤ Cμ, span of sample points m ≤ M): 1 + 4CM√μ + 8/√μ ≤ 4CM√μ + 9/√μ (1 ≤ 1/√μ).
- μ > 1/4: |S| ≤ n ≤ M + 1 ≤ 2M < 4CM√μ (C ≥ 1, √μ > 1/2). So the record's cutoff 1/16 is replaced by 1/4.

## The record's piece bound (C4.37 §2.3, first paragraph)

Notation of §1: t = (j + ξ)/N, R_* = b^r, β = R_*/N, frequency k = (u, v) with K ≤ |k|_∞ < 2K, Λ = R_*K, phase
R_*(ut² + vt³), derivative in j: β(2ut + 3vt²), second derivative in j: (R_*/N²)(2u + 6vt). On a piece of a
partition interval J (length w) where the second derivative in j is ≥ c·Λa/N² in absolute value with constant sign
(0 < a ≤ 1) and the variation of the j-derivative is O(βKw) = o(1): unnormalised sum O(N/√(Λa)).
Expected Lean shape: μ = RB/N² with B = c·K·a, U = C′K an upper bound on |2u + 6vt| (from |u|, |v| < 2K, t ≤ 1),
V = 1 from (R/N)·w·U ≤ 1, then 1 + 12/√μ ≤ 13/√μ = 13N/√(RB). The record's "o(1)" and "√Λ/N = o(1)" become the
finite inequalities (R/N)wU ≤ 1 and RB/N² ≤ 1/4, true for large b; m/N ≤ w holds for points inside a half-open J of
length w (span of the samples < w).

## Where a formal statement could fall short

1. The second-difference gap: d_{j+1} − d_j must equal φ'' at a point (or bounded below by μ) with the same sign for
   every j; with separate mean value points for d_j and d_{j+1} the difference is not controlled by |φ''| ≥ μ. A
   double mean value (F(z+2) − 2F(z+1) + F(z) = φ''(ζ)) or the g(z+1) − g(z) trick is needed; and the sign must be
   one for all j (Darboux / continuity of h is not assumed?).
2. Index ranges: `Gaps` for j + 1 < m (i.e. j + 2 < n), `Span` for i, j < m; the middle run of a fibre must be
   contiguous and its differences inside one strip including the last index; boundary equalities d = a + δ and
   d = a + 1 − δ must go to the middle (strict outer pieces), δ = 1/2 makes the middle a single point.
3. The counting of floors across empty fibres (a jump of d over several integers) and negative d (floor < 0).
4. The derivative form: hypotheses only on the open span (r, r + m); no sample beyond r + m; n = 0, 1, 2.
5. M ≥ max(1, m) instead of "length M": fine if it is an upper bound on m; if Lean asks M ≥ n it is stronger.
6. The grid: whether R ≥ 0 / N > 0 / B > 0 are hypotheses; whether |2u + 6vt| ≥ B is on the open span only;
   whether the strip variable is j (index) with derivative (R/N)(2ut + 3vt²).
7. Whether the record's pieces (the sides of the vertex at distance a, the cut |t − t₀| ≤ Λ^{−1/3}) are of the form
   "consecutive grid points" required by the Lean (n consecutive j from k).

Refutation would be: a sequence meeting `Gaps`/`Span` with |S| > 1 + 4(V + 2)/√μ; small tests: quadratic phases
αj²/2 + βj with μ = |α| near 1/4 and near 0, n = 0..300, increments landing exactly on a + δ, a + 1 − δ.
