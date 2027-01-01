# PR 328, referee A: first statement (written 11:58 UTC on 2027-01-01)

Order, honestly stated: the recorded text (TRANSFER.md §1, §2.4, §3), issue 327, the entries C4.89/C4.90 and
their printed statements were read first; the six Lean files of 328 were then read in full (statements and the
short proofs in them) because the statements are inside them; `NOTES.md` of 328 (the prose argument) and
`check.py` were NOT read before this file.

## What §3 says at this step (fourth paragraph)

After Cauchy–Schwarz the quantity is E_t|A(t, z(t))|², E_t the uniform mean over the grid points
t = (j + ξ)/N in I = [1/2, 3/4). The record then makes three moves, each with an implied constant depending on
nothing (the "O" is absolute; the size is asserted for b large at the §1 parameters, T ≤ i ≤ d ≤ b/10,
N ≥ b^((1−c+6γ)d)):

1. **Freeze** t in the first argument of A on each cell J (length w, the §1 partition of I into
   ⌈|I|b^(m+3γi)⌉ half-open cells): cost O(DHβw) = O(b^(−3γi)) "by the gradient bound" (|∇F| ≪ D, the
   translate moves by hβP′(t), so a change of t by w changes A by ≪ D·Hβ·w, and |A|² by ≪ D·Hβ·w·sup|A|).
2. **Apply (4)** to the frozen test |A(t_J, ·)|², a polynomial of degree ≤ 2D, norm ≤ 4: the grid mean becomes
   Σ_J Pr(J)·∫|A(t_J, z)|² dz with error ≪ b^(−5γi).
3. **Unfreeze** t with continuous uniform measure on each J "at the same cost" O(DHβw), and **replace Pr(J) by
   w/|I|** at total cost O(1/(Nw)) "by counting grid points" (each J holds Nw + O(1) points, I holds N/4 + O(1)).
   Result: the left side of (6), (1/|I|)∫_I ∫|A(t, z)|² dz dt.

The right side of (6) follows from the spatial Parseval identity at each t (∫|A(t, z)|² dz = Σ_k |F̂(k)|²|p_k(t)|²)
and exchanging the finite sum with the t-integral.

## What must be shown for 328's claim (right side of (6) only)

With E(t) = Σ_k |a_k|²|p_k(t)|² (C4.89's `diagonal`, equal to the spatial mean of |A(t, ·)|² by `grid_mean`) and
S = 4∫_[1/2,3/4) E(t) dt (a real Lebesgue integral, factor 4 = 1/|I|):
|E_j|A(t_j, Z_j)|² − S| ≤ C·b^(−3γi) at the record's parameters, with an explicit C, the freezing and unfreezing
costs each O(DH|β|w), the weight cost O(1/(Nw)), and no loss in these rates (issue 327's kill rules).

Pieces needed: (a) |#J∩W / #W − 4w| ≤ O(1/N) per cell, summed over M = 1/(4w) cells to O(1/(Nw)), against
values of the diagonal bounded by 4 (|F| ≤ 2 ⇒ |A| ≤ 2 ⇒ E(t) ≤ 4); hypotheses Nw ≥ 2 and Mw = 1/4 (from the
grid structure of C4.80/C4.81 at the record's parameters); (b) the modulus of C4.90 (change of t by r costs
256πDH|β|r for both |A|² and E, on [0, 1]) applied at the freezing point: if that point is the cell MIDPOINT the
distance is ≤ w/2 in both the freeze and the unfreeze, so the two costs total B(w) = 256πDH|β|w, the same as
C4.90's single left-endpoint freeze B(w) (C4.90 paid 2B(w) for freeze + return); the quadrature of a continuous
function against its midpoint value on a cell of length w costs ≤ w·B(w/2), times 4 and M cells gives B(w/2);
(c) the constant: B(w) ≤ 512π·G^(−3) (C4.90's `scaled_cost`), the frozen error 4G^(−5) (C4.89's `frozen`),
the weight cost 16/(Nw) ≤ G^(−5) needing N ≥ 64MG^5 (from N ≥ R ≥ X³G^36), and 5G^(−5) ≤ G^(−3) (G ≥ 16);
total (512π + 1)G^(−3), G = b^(γi).

## Where I expect it to be weakest

- The end cells: the cell counts use the half-open windows [start, start + w) and their union must be exactly
  the window of I (no cell beyond 3/4, the last cell ending exactly at 3/4 requires Mw = 1/4 exactly).
- The midpoint must lie in [0, 1] and within w/2 of every point of the CLOSED cell (the integral sees the closed
  cell; the modulus of C4.90 is stated on [0, 1] with ≤).
- `frozen` must accept the midpoints as its arbitrary τ (C4.89 took any τ: check the index convention).
- Whether the "integral" is a genuine Lebesgue integral over the half-open interval with the factor 4, and
  integrability/continuity proved, not assumed.
- Whether Lean's `weight` is the count ratio on the same window as `empirical` (so the weights sum to one).
- What it does NOT do: the spatial integral of (6) (the integral over z) is not needed here because the
  diagonal is defined as a sum; the identity ∫|A|² dz = E(t) is then another statement (332); no response bounded.
- Mutants to test: equal weights 1/M vs 4w on unequal counts (must give an error not O(1/(Nw)) when counts differ
  only by O(1)? no: equal weights 1/M = 4w exactly, so the mutant "equal weights" is the same as 4w: must check
  what the assignment means; the meaningful wrong-weight control is using Pr(J) un-replaced or weights off by a
  factor); factor four dropped (error of size 3S/4); left endpoint (cost doubles to B(w) per side, total 2B(w),
  constant 1024π + 1); Nw just below 2 (full_count N/8 ≤ n may fail); H|β| just above G^(−1) (scaled_cost fails).
