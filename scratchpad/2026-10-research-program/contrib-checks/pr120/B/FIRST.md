# PR 120, referee B: first notes (written 2026-12-20 ~05:30 UTC)

Honesty note: PROOF.md was opened in one read, so these notes were written after a first pass over the
whole text, not before it. They record the attack plan before the line-by-line check.

## The four statements in my words

S1 (explicit joint law). Every integer base b, root n uniform on a nonempty union of classes mod b-1 inside
the one interval where len(n^2)+len(n^3) = b. Parameters m >= 45, c0 = 9/m, kappa = 20+5c0,
0 < delta < gamma < 1/kappa, omega = 1-kappa*gamma, U = ceil(max(2^(m+5)(m/45)^2, (A+k+6)/omega)),
D = ceil(16UB), d = 4D. If (1) holds [B >= 192, U <= b^(2/5), 2(2+ln b) <= b^(gamma-delta),
b^(1/5-3delta) >= 2^20 B^2], then for every specification x (interior tests V with Jb/|V| <= b^delta, at most
k arbitrary interior tests), every edge partition with <= b^delta intervals, there are R_y >= 0 independent of
x with |Pr(F_x, Y=y) - p_x Pr(Y=y)| <= p_x R_y and sum_y R_y <= b^-A. Table: delta = .001 from B = 192,
.010 from 256, .040 from 2048 (m = 45, gamma = .047, A+k+6 <= .013*2^50).

S2 (half count). b >= 2^256, nonempty setting: for an interval of floor(b/2) or ceil(b/2) labels,
Pr(count = floor(b/2)) >= .79/sqrt(b).

S3 (any delta < 1/20). For fixed delta < 1/20, S1 holds for all large b.

S4 (conditional). Partition labels into parts of sizes m_i, J_i intervals, J_i b/m_i <= b^delta;
E = exact totals; F = j <= k prescribed interior labels. With P_* the multinomial probability of the exact
histogram, eta = 2(d+k)^2/min m_i, eps = eta + (1+eta) b^-A:
|Pr(E and F)/(b^-j P_*) - 1| <= eps and |b^j Pr(F|E) - 1| <= 2eps/(1-eps); k = floor(b^.39) allowed eventually.

## What would refute them

- S1/S3: a hidden condition (M >= b^(Y0 U), w_i - 2D > b/3, 69UB <= b/100, the #118 absorption) failing at the
  table thresholds; a slope > kappa; a lost factor that is not relative to p_x.
- S2: a constant slip in (4) (binomial local law 17/s^2, the location/scale averaging) or the eligibility
  condition min(p,1-p) >= 2b^-delta failing at 2^256.
- S4: the iid conditional law given exact totals is NOT the uniform product law: it carries the factor
  b^v/(b)_v * prod (m_i)_{r_i}/m_i^{r_i} (sampling without replacement inside a part). For S4 to be true that
  factor must be within eps; for j ~ b^.39 it is exp(-O(j^2/min m_i)) -> 1 when min m_i >= b^(1-delta),
  delta < .22. So S4 is not refuted by this effect in principle; the question is whether eta covers it with
  the edges included (r_i also counts edge digits, whose law is not uniform).
- Division of small probabilities: Pr(E) can be b^(-b^delta/2)-small; an ABSOLUTE error b^-A would be useless.
  The proof must keep the error proportional to p_x before summing over completions.

## Small exact cases

- The completion-mass multinomial identity (exact rationals, many sizes).
- The falling-factorial bound behind eta.
- Envelope g(a) dominating every interval-union mean; G <= 2(2+ln b) b^delta.
- The pair count N^2/8, 1-cos >= 8x^2, Taylor and |z| bounds of §5, the binomial local law constant 17.
- Enumeration at b <= 30: half-count * sqrt(b) for both half sizes (odd b), conditional single and pair
  digit laws given balanced two- and three-part counts against 1 and against the without-replacement factor.

## Where a proof of this shape is weakest

1. The table (coverage with general c0) is #118 §§3-4 re-run at new exponents: only the substitutions are
   given here. Conditional on #118.
2. (5): #118 §5 (9) with a different envelope (one-digit, G ~ b^gamma instead of 5 + .64 log b).
3. The "test size hypotheses" at the endpoint: at b = 2^192, b^.001 = 2^.192 = 1.14, so every interior test
   needs |V| >= .875 b J and the edge partition must be a single interval. Probably near-vacuous.
4. k ~ b^.39: U then grows like b^.39/omega; every "fixed U" inequality must be rechecked with U ~ b^.39.
