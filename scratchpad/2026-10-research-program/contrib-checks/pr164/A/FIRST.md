# PR 164 referee A: first reading (statement only, before the proof)

Objects (checked against W2/P1-CONJECTURE-T.md §1): T_i(b) = #{r mod b^i : the i low digits of r^2 and the i low
digits of r^3 (zero padded) are 2i pairwise distinct values}. Children of a live r: r + z b^i, 0 <= z < b. Loss
L(r) = b - #live children. Sum over live r of L(r) = b T_i - T_(i+1). Same objects as our P1 entries.

Statement: there is a function eps(b) -> 0 as b -> infinity over ALL integers b (no restriction on the shape of b)
such that for every b and every integer 1 <= i <= D = ceil(ln b): b T_i - T_(i+1) >= (4i - eps(b)) b^i.
Not effective (no explicit eps, no explicit threshold). Consequence: since T_i <= b^i, loss >= 2i T_i, i.e.
Conjecture T at levels 1..D for all b >= some unspecified b0.

What would refute it: a sequence of bases b -> infinity and levels i <= ln b with (b T_i - T_(i+1))/b^i <= 4i - c,
c > 0 fixed. Candidates: bases with many small prime factors (gcd(2u,b), gcd(3u^2,b) large for many u, digit
correlations), squares / high prime powers (s_b ~ sqrt b dead at level 1), b = 2q (TB.2/TB.3 exceptional nodes).
Model value: b M_i - M_(i+1) = M_i (4i + 1 - 2i(2i+1)/b), so normalised loss should be about 4i + 1 - O(i^2/b).

Small exact tests: (b T_1 - T_2)/b and (b T_2 - T_3)/b^2 for b up to a few hundred, all shapes; see whether the
normalised loss minus 4i stays bounded below by something tending to 0 (it is an asymptotic claim, so finite
data can only suggest, e.g. a family with a persistent deficit). Lemmas: the gcd tail Pr(g > G), the single-hit
average g[A = d mod g] over all parents, dead-parent fraction.

Expected weak points: (a) the average of a single hit count over all parents, equidistribution of A - d mod g
jointly with g, at level 1 (old letters are low digits of u^2, u^3 themselves: algebraic correlation), uniformly
in the shape of b; (b) Bonferroni: union >= sum of singles - pair overlaps needs an UPPER bound on overlaps of
opposite-word pairs, uniformly in i up to ln b (number of pairs ~ 16 i^2, each must be o(1/i^2)); (c) restriction
to live parents (an upper bound on hits at dead parents); (d) the error 4i * o(1/log b) must be uniform in i.
