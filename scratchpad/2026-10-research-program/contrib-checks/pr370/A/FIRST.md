# FIRST.md, referee A of pull request 370 (written before reading any proof)

Statement read: the header of `NOTES.md` ("Local results") and the assignments paragraph only.

Setting. A covered fast cut of 368 (`ChildMatch.Cover q B b P Q u v`): scale m = bB >= 10000, G(x) = m(x/m)^q,
fast units [bP+i, bP+i+1] for u <= i < v <= b inside the fast parent, mapped into [bQ, bQ+b]; slow slope G' in
[2/3, 1]. For each accepted index i (in `both` of 368) a selected long portion (span) in unit i, with fast floor
label bP+i and slow floor label bQ+s_i throughout the span.

Claims, with quantifiers, as I read them:
- `Away`: K >= 1 integer, K*G'(t) <= K-1 for all real t in [bP+u, bP+v] (closed).
- `distance`: for all accepted i < j with s_i = i and s_j = j: j - i < K. `repeat_count`: #{accepted i : s_i = i} <= K.
- `loss`: for every finite set H of naturals (old digits), #(accepted) - #(fresh) <= K + 2#H, where fresh = accepted
  with s_i != i, i not in H, s_i not in H.
- `local_count`: 1000(K + 2#H) <= b and #both >= 0.006b imply #fresh >= 0.005b.

My own derivation. Put h(t) = (t - bP) - (G(t) - bQ); h' = 1 - G' >= 1/K on the interval. If x lies in the span of
i with s_i = i, then both t - bP and G(t) - bQ have floor i, so |h(x)| < 1. So all such spans lie in
h^{-1}((-1,1)), an interval of length at most 2K. With arbitrary points only, this gives j - i <= 2K - 1 (linear
example G - bQ = (1-1/K)(t - bP) + beta has about 2K-1 indices i whose unit meets the set {both floors = i}).
To get j - i < K one needs more: e.g. the two points compared at the same relative position, or spans of length
> 1/2, or a chord argument with left ends of the spans that are both integral-offset. The place I expect the proof to
be weakest: (a) the constant K vs 2K (which points are compared; whether the span is long or a single point);
(b) whether `Away` covers the points actually used (the spans lie in [bP+u, bP+v]? the last unit ends at bP+v);
(c) the loss 2#H: a digit h in H can hit index i = h (fast) and the index with s_i = h (slow); the slow map i -> s_i
must be injective on accepted indices for "at most one i per slow hit", which needs strict increase of the slow
labels (G increasing, spans ordered); (d) the arithmetic 0.006b - 0.001b = 0.005b exact, with casts.

What would refute: an instance of the 368 setting with K+1 same-pair indices, or a slow label repeated across two
accepted indices. Small exact tests: linear and power G with rational data, count indices with both floors equal,
as a function of the span length; both q = 3/2 and 2/3; slope near 1 (K large) and at the lower end 2/3 (K = 3:
3*(2/3) = 2 = K-1 holds with equality).
