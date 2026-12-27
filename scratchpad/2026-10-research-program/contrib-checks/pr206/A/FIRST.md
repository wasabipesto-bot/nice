# PR 206, referee A: what I expect, written before reading the proofs (date -u: 2026-12-27 20:31 UTC)

Read so far: the brief, the assignments, `W3/C4-AP.md` §1-§2.4, `NOTES.md` §1 (statement only).

**The test.** For x in the TZ3 progression (multiples of M_x, one class r mod b-1, x/B in [1/2, 3/4)), D(x) is the
common top-digit string (cap s) of (xB)^2 and (xB+B-1)^2, then the same for the cubes. D_d(x): the same with cap d in
each, and both strings must reach length d; pass = the 2d letters pairwise distinct, nonzero, outside E_0 (2s nonzero
letters). For e = 0 the band x/B in [1/2,3/4) lies inside [U/b, U); for e = 1 (U/b = B) it is empty: §4 must force e = 0
or redefine the band. Since the two ends differ by < (2x+1)B^2, the top d digits of (xB)^2 are those of t^2, t = x/B, to
depth d << s (common prefix fails only near a cell boundary: proportion O(b^(d-s)) per head). So D_d(x) is, up to
those boundary cases, (top d base-b digits of t^2, top d of t^3).

**Random count.** 2d letters i.i.d. uniform on [0, b): P(distinct, nonzero, outside E_0) = (b-1-2s)_(2d)/b^(2d)
exactly; with d = theta*s, s ~ b/10 this is exp(-Theta(b)), while the class has N = B/(4(b-1)M_x) = b^(F+O(1)) points,
F = s(q/2 - pi_1) <= s/3 (about s/9 at q = 2/9): so N*density is still b^(Theta(s)) and the claim is not vacuous.

**Where the model is wrong a priori.** (1) The two heads are functions of ONE real t: the top d digits of t^2 fix t to
~b^(-d), hence the top d digits of t^3 up to O(1) choices. The pair lives on ~b^(d+O(1)) of the b^(2d) cells. A product
law for 2d letters is then a statement about averaged conditionals: at each depth the cell of t is the intersection of
a square cell and a cube cell, so the new digit u_i ranges over a sub-block of [0,b), and v_i ~ c*u_i + f mod b with
c = (3/2)t non-integer. (2) The first letters are confined: u_1 in [b/4, 9b/16), v_1 in [b/8, 27b/64), u_1 != v_1
always; so the first factor depends on how E_0 meets those ranges (E_0 must be chosen, or averaged). (3) Per-step
relative errors must be o(1/d) = o(1/b) for the product over d ~ theta*b/10 steps to be 1+o(1); likewise ~d^2 letter
pairs each with collision probability 1/b need relative accuracy o(1/b). An O(1/b) relative error per step is NOT enough.
(4) The grid: for d > F the digits at depths F..d are not archimedean functions of the grid point, they come from
k^2 h^2 and k^3 h^3 modulo b^(-d) (h = M_x/B): Weyl sums of degrees 2, 3 with N = b^F terms at frequencies up to
b^d in each coordinate. The claimed range theta < 4/9 = (4/3)(1/3) suggests d up to (4/3)F with F -> s/3: I expect
the hardest step there, and that the gain against the trivial bound N must beat both b^d/N and the exp(Theta(b))
factor of the event (an error relative to a quantity of size exp(-Theta(b))).

**Hardest, in order.** The discrete estimate beyond the grid resolution (TRANSFER §2-§3); the summed per-step errors;
the start with a set E_0 tied to one (Y0) class (the first letters' ranges); e and the band at the chosen bases.
