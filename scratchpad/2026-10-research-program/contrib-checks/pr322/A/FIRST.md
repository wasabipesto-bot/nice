# PR 322 (claim 321, `clean-step`), referee A: FIRST.md

Written from the recorded text (`paired-heads/TRANSFER.md` §§1, 3, 4) and the assignment's summary of the
end statement only, before the contributed argument was read.

## What §1 says (the objects)

- Base b (integer), I = [1/2, 3/4) half-open, t = (j + ξ)/N in I for integer j, any 0 ≤ ξ < 1, real N > 0;
  "a uniform point": the uniform measure on the FINITE set of grid points in I. Probability = count/count.
- A_i = probability that the first i fractional digits of t² AND of t³ (2i digits together) are "jointly distinct
  and in Z", Z ⊆ {0, …, b − 1}; "use floors at terminating expansions": digit k of x is ⌊b^k x⌋ mod b (so at a
  b-adic rational the terminating expansion, never the one ending in b − 1's). Since t² < 9/16 and t³ < 27/64,
  the i-digit word of t² is ⌊b^i t²⌋ read with leading zeros (a leading zero is a digit 0 and counts).
- z_* = |Z|, p_i = (z_*)_{2i}/b^{2i} (falling factorial, = 0 when z_* < 2i).
- Step parameters: m = ⌊ci⌋, r = i − m, R_* = b^r.

## What §4 says at this step

- The sign construction turns (5) into a bound for the joint clean indicator times 4^i, also after "refreshing
  the final pair independently uniformly by Π" (the parent average over the b² children of the last pair).
- "A clean string at depth i − 1 has exactly (z_* − 2i + 2)(z_* − 2i + 1) ordered extensions. Hence (5) gives
  |A_i − (p_i/p_(i−1))A_(i−1)| ≪ 4^i b^(−γi/2)". Constant implied: depends on c, γ only; asserted for b large,
  z_* ≥ 3b/4, T ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d).
- The ratio p_i/p_(i−1) = (z_* − 2i + 2)(z_* − 2i + 1)/b² whenever p_(i−1) ≠ 0, i.e. z_* ≥ 2i − 2 (no need of
  z_* ≥ 3b/4 for the algebra). When z_* < 2i − 2 the ratio is 0/0 but A_i = A_(i−1) = 0.
- The step to (1) divides by p_i ≥ 4^(−i): that needs the error RELATIVE to p_i, i.e. 16^i b^(−γi/2) small.

## What a Lean statement must contain to be this sentence

1. An event that is word for word the record's: i digits of t² and i of t³, floors (so exact b-adic t²
   reads terminating), leading zeros kept, all 2i letters pairwise distinct (no letter shared between t² and t³
   words either), all in Z; the depth-i and depth-(i−1) events on the SAME sample.
2. The sample: the j with (j + ξ)/N in [1/2, 3/4), half-open; count/count (Lean's 0/0 = 0 only for an empty
   sample, which the record's hypotheses exclude).
3. The factor (z − 2i + 2)(z − 2i + 1)/b² with the ordered pairs over all b² (diagonal included in the
   denominator and failing), natural subtraction giving 0 when fewer than two letters remain.
4. Constant explicit (here 4^i·C₀·b^(−γi/2)), the record's hypotheses, and no hypothesis z_* ≥ 3b/4 needed
   for this line (it is needed only for the division).

## Where I expect it to fall short

- The identification of `prob` at depth r + m + 1 versus r + m with the pass of `delta`'s two terms: the
  parent address reads m digits of the torus point at scale b^(m−1) plus a node; an off-by-one in r, m or in
  which digit is "last" (units first vs last) would make both sides different events.
- `position`/`sliced`: slicing ⌊b^(r+m)x⌋ into ⌊b^r x⌋ and ⌊b^m{b^r x}⌋ uses x ≥ 0; the torus point is
  R·P(t) mod 1, so its address must be the fractional-part floor, also at integer R t² (boundary).
- `factor` as a Lean definition against p_i/p_(i−1): identical only under z ≥ 2i − 2; below, Lean has 0.
- SIZE: the bound is absolute and 4^i·C₀·b^(−γi/2) ≥ 1 unless b^(γ/2) > 4·C₀^(1/i); with γ < 1/500 that means
  b > 16^500 ≈ 10^602. Relative to p_i (≥ 4^(−i)) it needs b^(γ/2) > 16, b > 10^1204. Below these sizes the
  statement is weaker than the trivial |A_i − f·A_(i−1)| ≤ 1.
- It is not (1), not the stable form, not the stability requirement.
