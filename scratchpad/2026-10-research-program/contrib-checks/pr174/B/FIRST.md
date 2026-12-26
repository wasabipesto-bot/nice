# Referee B, pull request 174: before reading the proof

## The statement in my words

For integers b >= 2, 1 <= s <= 7, B = b^s, write W(x, y) = floor((xB + y)^3 / (bB^2)) mod B. A rectangle is a pair
(X, Y), X a set of integers in [B, bB), Y a set in [0, B), |Y| = n >= 2, |X| = m, such that for every y in Y the map
x -> W(x, y) is constant on X (the constant may depend on y). Claim 1: there is ONE number K (no dependence on b,
s) with m n <= K b^(1/3) B for all such b, s, X, Y. Claim 2: there are kappa > 0 and b_0 with m n <= b^(4/3 - kappa)
whenever s = 1, b >= b_0.

It is the object (W*) at e = 1 of our record: same window, same ranges, n >= 2, no fibre hypothesis.

## Where it is empty, where data bites

m <= (b - 1)B and n <= B always, so m n <= (b - 1)B^2 trivially. m = 1 gives m n <= B, always inside the bound.
Since the claim is for ONE absolute K and only existence is asserted, Claim 1 restricted to finitely many (b, s)
is empty (take K large); it has content only uniformly as b -> infinity. Claim 2 is asymptotic: no finite data
refute or confirm it. Data can: (i) show the size of the constant K any proof must allow (max m n / (b^(1/3) B)),
(ii) show whether the ratio grows with b (a growing ratio over a long range would be evidence against Claim 1),
(iii) test every finite intermediate lemma exactly.

## Heuristic

Column y: frac(P_y(x)) with P_y(x) = (x + y/B)^3 / b lies in a bin of width 1/B. Two columns y, y': the difference
is a quadratic in x with leading coefficient 3(y - y')/(bB), so its fractional part must lie in an interval of
width < 2/B. Random model: m about bB * B^(-n) for n columns, so large rectangles must come from structure:
x in progressions where the cubic is nearly periodic mod 1 (steps t with 3x^2 t/b near an integer, i.e. t a
multiple of a divisor of b, or x near multiples where the y-dependence is slow). The extremal shape suggested by
the bound is m about b^(1/3), n about B: a short run or progression of x whose cubes agree in the top window for
most y. I expect the true maxima to be well below the bound at s = 1 (b^(4/3) is huge next to the trivial B = b).

## Where a proof of this shape is weakest

Uniformity of constants that come from geometry of numbers or from many-divisor b (the divisor function of b
must not enter); an asymptotic power saving at s = 1 whose threshold or kappa is not computed; the hand-over
between the regimes (period small / large) at the boundary; uses of 172 outside b >= 210, s >= 8.

## Exact search (how it is exhaustive)

Every rectangle with m >= 2 has two smallest columns y1 < y2 in Y, and X lies in one class of x under
(W(x, y1), W(x, y2)). For each pair (y1, y2) and each class C with |C| >= 2, a branch and bound over subsets X of C
(anchor = least element, columns restricted to {y1} and [y2, B)) maximises m * |{y : W(., y) constant on X}|; the
bound |Y| * (|X| + candidates) prunes only branches that cannot beat the best. Rectangles with m = 1 give B.
So the reported maximum is the exact maximum over closed rectangles. Program: `search.c` here and on the M4.
