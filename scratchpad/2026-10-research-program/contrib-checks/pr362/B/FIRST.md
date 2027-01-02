# FIRST.md, referee B of pull request 362 (written before reading any proof of the contribution)

Read so far: C4.38 §2 up to §2.2 (`contrib/lumen/full-heads/NOTES.md` lines 79 to 170), the entry C4.106 in
`EXPERIMENTS.md`, the Lean definitions `event`, `written` (C4.97), `letter` (C4.88 chain), `band`, `clean`,
`fraction`, `good`, `wide`, and the statements of `discrepancy`, `proportions`, `start` (C4.106), and the section
"Statement and scope" of the contribution's NOTES.md (lines 1 to 31). No proof of pull request 362 read.

## What the record asks at depth one

C4.38 §2, T = 1: for t uniform on I = [1/2, 199/200), b large, Z omitting at most 3b/10 of {0, ..., b - 1}:
P(first fractional digit of t^2 and of t^3 are distinct and both in Z) >= c(1) > 0. Floors at boundaries.

In Lean terms (C4.97, i = 1): `written b 1 t j = letter b 0 (t^2 or t^3)`, `letter b 0 x = floor(bx) - b*floor(x)`;
`event b 1 Z t` = the two letters are distinct (injective on Fin 2) and each equals (as an integer) a member of Z.
For t in I both t^2 in [1/4, 0.990025) and t^3 in [1/8, 0.985075) lie in [0, 1), so the letters are floor(b t^2),
floor(b t^3): no leading-zero question arises at depth one (the smallest value is >= b/8 >= 1 for b >= 8; note
t^3 is NOT in [1/4, 1): it starts at 1/8, contrary to the assignment's wording "x = t^2, t^3 in [1/4, 1)").

## My own derivation (the statement with every quantifier)

For all natural b >= b0, all finite Z subset of N with #({0..b-1} \ Z) <= 3b/10:
vol(E) >= c, E = {t in [1/2, 199/200): floor(bt^2) in Z, floor(bt^3) in Z, floor(bt^2) != floor(bt^3)}.

Direct route (not the record's route, much shorter): (i) t^2 - t^3 = t^2(1 - t) >= (199/200)^2/200 > 0.00495 on I,
so b t^2 - b t^3 > 1 once b >= 203 and the two floors differ: the distinctness costs nothing. (ii) For a letter a,
the square preimage {t in I: floor(bt^2) = a} is [sqrt(a/b), sqrt((a+1)/b)) cut to I, length <= 1/(2 sqrt(ab))
<= 1/b, and the cube preimage has length <= 1/(3 (a/b)^(2/3) b) <= 4/(3b). (iii) The removed set is the union over
the omitted letters D of both preimages; its measure is at most max over #D <= 3b/10 of sum_{a in D} (l2(a) + l3(a)),
which in the continuum limit is the integral of f2 + f3 (f2 = 1/(2 sqrt x) on [1/4, .990025), f3 = x^(-2/3)/3 on
[1/8, .985075)) over the 0.3 of x where f2 + f3 is largest. I expect this to be about 0.44 to 0.45, so vol(E) is
at least about 0.04 to 0.05 for large b by the union bound alone, far above 3/800 = 0.00375; the true minimum over
D is larger still (the two preimages of one letter overlap for no letter but the union bound ignores overlaps of
different letters). So: 3/800 should hold with room, and from a far smaller b than 4.9e69 (I expect from b of a
few hundred, once the distinctness and the end cells are handled). I will compute the union-bound minimum and the
exact minimum at small b.

Derived corollaries: vol(I) = 99/200 so vol(E)/vol(I) >= (3/800)/(99/200) = 1/132 exactly. With C4.106
`proportions` (needs 0 < b, 5 <= N): |good/wide - fraction| <= 8b/N <= 1/400 for N >= 3200b, so
good/wide >= 1/132 - 1/400 = 268/52800 > 264/52800 = 1/200. Here "fraction" must be `fraction b 1 Z`, i.e. the
clean event at T = 1 of C4.106 is exactly E. `alphabet`: Z subset of {0..b-1} with 10#Z >= 7b means
#omitted = b - #Z <= 3b/10: the same hypothesis.

## What would refute it / small exact cases

A Z omitting <= 3b/10 letters with vol(E) < 3/800 at some admissible b (impossible if my estimate is right). At
small b (outside the stated range) the same inequality is a finite claim I can test exactly: minimum of vol(E) over
all Z with #omitted <= floor(3b/10) for b = 8 ... 20 exhaustively, larger b by the greedy worst case. Tests of the
inner objects: the pullback intervals (sqrt and cube root at the letter endpoints, the ends of I, letters whose
preimage is cut by 1/2 or 199/200), their disjointness per power, any lower length claimed (1/(6b) is the record's
long-cell diameter; a cell length of 1/(4b) would be what 3/800 = 0.015 * 1/4 suggests).

## Where I expect a proof of this shape to be weakest

The contribution goes through 360's clean count (0.015b clean units) and a length per unit: the weak points are
(a) whether a "unit" of 358/360 is a real subinterval of I on which both floors are constant and equal to the
labels (the labels being floor(b t^2), floor(b t^3), not a shifted index), (b) whether distinct units give disjoint
subintervals (otherwise the volumes do not add), (c) the lower length per unit and the real scale (units in grid
units vs in t), (d) endpoint conventions (half-open intervals, t = 2/3 at the split, t = 199/200 excluded), and
(e) whether the hypotheses of the imported `clean_count` (b >= 4.9e69, #D <= 3b/10, D the omitted digits) are met
with D = {0..b-1} \ Z exactly, including letters of Z that are >= b and the real-vs-natural 3b/10.
