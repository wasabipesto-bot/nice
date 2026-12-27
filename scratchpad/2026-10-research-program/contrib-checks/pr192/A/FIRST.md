# PR 192, referee A: first notes (written 03:34 UTC, after one continuous read of NOTES.md; the statement
was not isolated before the proof was seen, so this is not a blind prediction)

Statement. For every integer b >= 210, every X subset of [b, b^2) (size m), every Y subset of [0, b) (size n >= 2)
such that for every y in Y the digit floor((xb+y)^3/b^3) mod b takes one value on all of X: with t_y = b/gcd(b,y),
T = lcm t_y, H as defined, mn <= 10000 b^(4/3) as soon as ONE of: n <= 160; n >= 10 b^(1/3); m^2 T <= 10^6 b^3;
max t_y <= sqrt b; some t_y > sqrt b with 4 + 4H(t_y) <= 1000 sqrt(b/T). Constant 1000 when n = 2.

Refutation would be: an instance meeting one of the conditions with mn > 10000 b^(4/3) (binds only from b >= 252,
since mn < b^3 always).

Expected weak points: the local profile-pair sum of §2 (three cases, CRT, "fixed targets"); the replacement step
(8) in §5 (a cover of two intervals in the full domain, citing C4.25 §3 lemmas proved on a single interval list);
the endpoint terms of (9) (log bounds, J); the products of §3 (tails); whether the open range is the exact
complement of the listed conditions.
