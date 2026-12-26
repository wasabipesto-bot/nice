# PR 174 referee A: statement before the proof

Statement (NOTES lines 11-27). There is a real K such that for every integer b >= 2, every s in {1,...,7},
B = b^s, every X subset of [B, bB) and Y subset of [0, B) of sizes m, n with n >= 2 such that for each y in Y
the value floor((xB+y)^3/(bB^2)) mod B is the same for all x in X: m*n <= K*b^(1/3)*B.
Second claim: there are kappa > 0 and b0 such that at s = 1, B = b, every such (X, Y) with b >= b0 has
m*n <= b^(4/3 - kappa).

Object: the (W*) window of the assignments at e = 1 (same window, same ranges, n >= 2, no fibre hypothesis). Yes.

Emptiness: m <= (b-1)B and n <= B always, so m*n <= (b-1)B^2. At s = 1: m*n <= (b-1)b, and K*b^(4/3) beats this
only when b^(2/3) > K roughly; for any fixed K the s = 1 claim is a statement about large b only. The claim
"some K exists" is EMPTY for each fixed b (finite), so its content is purely the uniformity in b; no finite
computation can test it. What data can show: maxima of m*n / (b^(1/3) B) over b in reach (a trend), and the
lemmas at small instances.

Refutation would need: a family with m*n / (b^(1/3)B) unbounded as b grows, for some fixed s <= 7.

Expected weak points: (1) a proof by contradiction along a sequence gives no number K (NOTES line 33-34 already
concedes this); (2) "o(1)" subpower losses absorbed against a fixed power saving (need the saving to be a fixed
positive power, uniform); (3) uses of #172 lemmas outside their hypotheses (b >= 210, s >= 8 there); (4) the s = 1
argument: an exponent kappa that depends on the subsequence (existence by compactness gives kappa but is it
uniform?); (5) the passage "bounded bases leave finitely many choices".
