# Pull request 356 (claim 355), referee B: FIRST.md

Written before reading any proof of the contribution (only the record's C4.38 §2.1, the statement of `count`,
the definitions `unit`, `Model`, `Long`, `hit`, `Piece`, `Cell`, `slopes`, `indicator`, `power`, `slope`,
`height`, `graph`, `speed`, the header of `comparison`, and the imported statements `stable`, `unshifted`,
`first_count` of 354 with their definitions `depth`, `left`, `right`, `rate`, `accept`, `Slopes`, `Trend`,
`Window`, `sample`, `point`).

## What the record asks for (C4.38 §2.1, level j = 1)

On a piece, fast coordinate F, slow S, g = S∘F^(-1), a = S'/F' = g'(u) in [2/3, 1], d(a) = 3/10(1 + 1/a) + 1/100
= 31/100 + 3/(10a), p_a = 2/5 + 19a/50. Cells: positive-length intersections with both floors fixed. A cell is
long if its fast span is >= d(a(t_J)), t_J its LEFT endpoint. In fast units, a full fast unit [x, x+1] with slow
coordinate Y(t) = b g((x+t)/b) (t in [0,1]) splits into cells [0, c_1), [c_1, c_2), ..., [c_k, 1), the c_i the
crossings Y(c_i) in Z. Since d(a) >= 61/100 > 1/2 a unit holds at most one long cell. For a straight line
Y = Y0 + a t, u = {Y0}: long cell exists iff u <= 1 - a d(a) (first cell) or u >= 1 - a(1 - d(a)) (second
cell), both weak (half-open cells); measure p_a. The record then says these formulas hold "for the curved grids
up to a vanishing enlargement or shrinkage", paying the tangent error O(b^-j) and the threshold variation O(b^-j).

## My own statement of what must be proved (derived, own constants)

(C) For Y continuous strictly increasing on [0,1] with Y(1) <= Y(0) + 1, F with values in [2/3, 1] on [0,1],
reference a in [2/3, 1], |F - a| <= e and |Y(t) - Y(0) - a t| <= e on [0,1] (no relation between Y and F needed):
  accept(-2e) <= hit <= accept(+2e), where accept(z) = [u <= 1 - a d(a) + z or u >= 1 - a(1-d(a)) - z].
My derivation: |d(F) - d(a)| = (3/10)|F - a|/(aF) <= (27/40) e, and a(d(F) - d(a)) <= (9/20) e. Lower, case 1
(r = 0): u + a t + e < 1 for t < d(F(0)) needs only a*d(F0) - a*d(a) + e <= 2e: slack >= (11/20)e. Lower, case 2:
Y(1) >= Y0 + a - e forces a crossing r, with a r <= 1 - u + e, r + d(F r) <= 1 - e/a + (27/40)e <= 1; Y < floor+2
on [r,1) from the span. Upper: r = 0 gives u <= 1 - a d(a) + e + (9/20)e; r a crossing gives
u >= 1 - a(1-d(a)) - e - (27/40)e. So the factor 2 has room (my constant: 1 + 27/40 = 67/40 suffices), and I
see NO use of e <= 1/20 in (C) (to be tested: a change that drops it should hold).
(U) For the actual units: x = A + i, Y = b((x+t)/b)^q, F = q((x+t)/b)^(q-1) (the true dY/dt), a = F(0). With
(x+t)/b in [1/8, 1]: |F'| <= max((3/4)sqrt(8), (2/9)*8^(4/3))/b = (32/9)/b, |Y''| the same, so e = (32/9)/b
suffices (the Lean `model` uses 16/b: room 4.5).
(N) Sum: by `stable` of 354 with f = indicator, z = 2e, |z| <= 1/10 (b >= 320 for e = 16/b):
|sum hit - sum rate| <= 50b/K + 2 z n = 50b/K + 64 n/b <= 50b/K + 56 (n <= 7b/8 from b/8 <= A, A + n <= b).
So I expect `count` TRUE with 64 not tight (56 from n <= 7b/8; about 12.5 with e = 32/(9b)).
Content: hit - rate lies in [-0.78, 0.35] per unit, so |difference| <= 0.78 n <= 0.6825 b trivially; the bound
says more only when 50/K + 64/b < 0.6825, i.e. K >= 74 and then b >= (700*74^8)^2, about 4*10^35.

## What would refute it; tests

- A unit where hit = 1 but u is outside the 2e-expanded test, or hit = 0 inside the 2e-contracted test (power
  graphs, both q, both ends x = b/8 and x + 1 = b, slope exactly 1 and exactly 2/3, a crossing exactly at the
  right end t = 1, no crossing, equality r + d(F r) = 1, Y(0) an integer).
- Abstract models (piecewise linear, exact rationals) that meet `Model` and break a changed statement.
Changes that must fail (planned): shift e instead of 2e; closed interval Icc in `Long`; r + d < 1 strict;
r + d <= 1 dropped; slope lower bound 2/3 lowered to 2/5; drift constant 16/b lowered to 3/b. Expected to
hold with room: dropping e <= 1/20; dropping the left-end condition (r = 0 or Y(r) integer); 64 -> 56.

## Where a proof of this shape should be weakest

The second case of the lower bound (a crossing must exist and end early enough: needs the span hypothesis and the
strict monotonicity); threshold evaluated at F(r), not at a (the variation of d); the half-open tie at
t = r + d; slope exactly 1 with u = 0 (two crossings, at t = 0 and t = 1); the last unit i = n - 1 must lie in
the slope range, which needs the Piece bound on the CLOSED [A, A+n]; level j = 1 only (the b of the grid is the
b of the power); A real, so the "units" are grid units only when A is an integer.
