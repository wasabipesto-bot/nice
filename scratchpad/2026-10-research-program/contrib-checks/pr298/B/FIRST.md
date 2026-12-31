# PR 298, referee B: first notes (written before reading the contributed proofs; from the statement in
# NOTES.md lines 12-42 and the assignment's summary only)

## The statement, in my words

For integers 1 <= D <= q and every real x: with B_a(t) = sum_{r<a} e(rt), e(t) = exp(2 pi i t),
w_j(x) = |B_D(x - j/q)|^2 / (D q), j = 0..q-1. Claims: (N) w_j(x) >= 0; (M) sum_j w_j(x) = 1;
(T) for all real x, y: sum_j |w_j(x) - w_j(y)| <= 4 pi D |x - y|; (Tail) for all rho > 0, the sum of w_j(x) over
the j with |x - j/q - n| >= rho for EVERY integer n (circle distance >= rho, ties included) is <= min(1, 8/(D rho)).
`record_kernel`: b >= 2, any natural i, any real c, gamma, m = floor(ci), D = ceil(b^(m + gamma i)), any q >= D,
rho = b^(-m - gamma i/2): the four properties with the tail <= 8 b^(-gamma i/2).

## What the recorded text (C4.37 = TRANSFER.md) uses of the Fejer kernel

F_D(x) = D^-1 |sum_{a<D} e(ax)|^2 (§2.2 defines F_H so; §2.4 and §3 use F_D at D = ceil(b^(m+gamma i))). Same
normalisation as w_j: w_j(x) = F_D(x - j/q)/q. Facts used:
1. F_D >= 0 and int F_D = 1 (§3: ||F||_inf <= 2 from |f| <= 2; §2.4: the smoothed strip indicator has integral
   O(b^m rho), and majorizes half the indicator, i.e. kernel mass within rho is >= 1/2).
2. F_D(x) << 1/(D ||x||^2), hence mass at circle distance > rho is O(1/(D rho)) (§2.4, "moves either coordinate
   by more than rho with probability O(1/(D rho)) = O(b^(-gamma i/2))"; §3 first paragraph "outside the strips a
   move of at most rho ... leaves f unchanged"). Implied constant absolute; the record needs D rho >= b^(gamma i/2).
3. ||F_D'||_{L^1} = O(D) (§3: ||grad F||_inf << D, by Cauchy-Schwarz with L^2 norms sqrt(D) and O(D^(3/2))).
4. F_D is a trigonometric polynomial of degree < D with coefficients 1 - |k|/D in [0, 1] (used in §2.4 to apply (4)
   to the smoothed strip indicator, of degree <= D <= 2D; in §3, "a polynomial test in z of degree at most 2D", and
   "Smoothing does not increase any coefficient", sum |F^|^2 <= 4).
5. Convolution is translation-equivariant and the smoothed function is defined on the whole torus (the translation
   average in §3).
The contribution offers 1-3 for discrete weights at q nodes. 4 and 5 are NOT among its claims; note for (4): as a
function of x, w_j(x) is itself a trig polynomial of degree < D, so the finite smoothing F(z) = sum_j w_j(z) f(j/q)
has degree < D, but its coefficients are (1 - |k|/D) times the DISCRETE Fourier coefficients of the samples
f(j/q), not f^(k): "smoothing does not increase any coefficient" does not transfer as written.

## Own derivations (what I expect)

Write K(t) = |B_D(t)|^2 / D = sum_{|k|<D} (1 - |k|/D) e(kt).
- (M): sum_j w_j(x) = sum_{|k|<D} (1 - |k|/D) e(kx) (1/q) sum_j e(-kj/q); the inner mean is 1 iff q | k. For
  q >= D the only such k is 0: mass exactly 1 at every real x. For q < D the multiples l q, 0 < |lq| < D, add
  2 sum_l (1 - lq/D) cos(2 pi l q x). At q = D - 1 (D >= 2; 2q >= D iff D >= 2): mass = 1 + (2/D) cos(2 pi (D-1) x),
  1 + 2/D at x = 0, 1 - 2/D at x = 1/(2(D-1)), exactly 1 where the cosine vanishes. So D <= q is necessary
  (as a "for all x" statement) and sufficient.
- Parseval: sum_j |sum_{a<D} c_a e(-aj/q)|^2 = q sum |c_a|^2 iff no two a, a' < D differ by a nonzero multiple of
  q, i.e. iff D <= q. Gives sum_j |B_D(x - j/q)|^2 = Dq.
- (T): ||u|^2 - |v|^2| <= (|u| + |v|)|u - v|; Cauchy-Schwarz; sum_j (|u_j| + |v_j|)^2 <= 4Dq; sum_j |u_j - v_j|^2 =
  q sum_{a<D} |e(ax) - e(ay)|^2 <= q sum_a (2 pi a |x-y|)^2 <= q D (2 pi D |x-y|)^2 (or q (2pi|x-y|)^2 (D-1)D(2D-1)/6,
  giving 4 pi D/sqrt(3) asymptotically). Total (1/(Dq)) * 2 sqrt(Dq) * sqrt(qD) 2 pi D |x-y| = 4 pi D |x - y|.
  The true constant: continuous total variation of F_D ~ D * TV((sin pi u/(pi u))^2) = D * 2(2 - 8/pi^2) ~ 2.38 D.
  I expect sup of sum|dw|/(D|x-y|) near 2.4 (maybe somewhat above, from the discreteness at q = D), well below
  4 pi = 12.566; the bound is trivial where 4 pi D|x-y| >= 2. Needs D <= q (Parseval twice). Period: w_j(x+1) =
  w_j(x), so a full-period translation gives 0, and the bound 4 pi D is trivially true there.
- (Tail): for ||t|| >= rho: K(t) = sin^2(pi D t)/(D sin^2(pi t)) <= 1/(4 D ||t||^2). The far nodes on each side
  at distances >= rho spaced 1/q: sum <= 2[f(rho)/q + int_rho^{1/2} f] with f = 1/(4Du^2): = 1/(2Dq rho^2) +
  1/(2D rho). If D rho >= 1 then rho >= 1/D >= 1/q and the sum is <= 1/(D rho). If D rho < 1, the bound 8/(D rho)
  exceeds 1 >= tail (mass one). So I expect a true constant about 1 or less (continuous heuristic:
  tail ~ 1/(pi^2 D rho) on average, so sup of tail * D rho probably 0.2-0.5), 8 with room. Needs q >= D for the
  mass-one fallback and for the rho >= 1/q step. Ties at exactly rho are included by "Far" (>=); excluding them
  only lowers the sum, so a strict-inequality mutant CANNOT fail the inequality (room, not a pass).
- rho > 1/2: no point of the circle is at distance >= rho > 1/2 from Z, far set empty, tail 0. rho = 1/2: only a
  node at exactly the antipode.
- D = 1: K = 1, w_j = 1/q; (T) gives 0; tail = #far/q <= 1 <= 8/rho (rho <= 1/2 when non-empty). All trivial.
- record_kernel: b^(m + gamma i) > 0 for every real exponent, so D >= 1; D rho >= b^(m+gamma i) b^(-m-gamma i/2) =
  b^(gamma i/2) provided the same m (an integer, floor) is used in D and rho; for gamma < 0 the tail bound
  8 b^(-gamma i/2) > 8 is trivial; for c < 0 check whether `splitIndex` is an Int floor or a Nat floor (both give
  a consistent m if used in both places). q = (2D+1) b^m is a multiple of b^m above 2D only if m >= 0 is natural.

## Hypotheses without which each must fail; degenerate cases to compute

D <= q for (M) (q = D - 1: 1 + 2/D at x = 0), for Parseval in (T) and (Tail). D >= 1 (D = 0: weights 0/0, Lean
division by zero gives 0 and mass 0: (M) fails). rho > 0 (rho <= 0: every node is far, tail = 1 > 8/(D rho) < 0).
For `short_block`-type lemmas: H rho >= 1 needed for |B_H(t)| <= H/2 at ||t|| >= rho. Cases: D = 1; q = D;
q = D - 1; x a node; x a half-mesh point; x negative; ties at distance exactly rho (rho = k/q, x a node);
rho = 1/2 and above; x, y one full period apart and across 0; |x - y| tiny (the ratio's limit).

## Where a formal statement may fall short of the record

It is a different object (finite sum over fixed nodes, weights depending on the evaluation point), so it can only
stand BESIDE facts 1-3; facts 4 and 5 for this object (degree, coefficients, translation average, integral
identity for the record's f) are not claimed. The tail controls "moves more than rho" for the nodes, not the
record's strip estimate, which needs (4) applied to a smoothed indicator. The record_kernel range: nothing is
needed of c, gamma there; any b >= 2 is allowed, so unlike C4.80/C4.81 it is not confined to b >= 500,010.
