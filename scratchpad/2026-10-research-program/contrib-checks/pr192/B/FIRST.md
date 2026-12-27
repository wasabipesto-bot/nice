# Referee B, PR 192: statement before the proof (written before reading §1 onwards)

Statement as read: for every integer b >= 210, every X subset [b, b^2), every Y subset [0, b) with n = |Y| >= 2,
if for every y in Y the map x -> floor((x + y/b)^3) mod b is constant on X, then m n <= 10000 b^(4/3), PROVIDED one
of: 2 <= n <= 160 (1000 at n = 2); n >= 10 b^(1/3); m^2 T <= 10^6 b^3; all t_y <= sqrt b; some t_y > sqrt b with
4 + 4H(t_y) <= 1000 sqrt(b/T). (t_y = b/gcd(b,y), T = lcm t_y.)

Notes: (xb+y)^3/b^3 = (x + y/b)^3, so the digit is floor((x+y/b)^3) mod b. Trivial bound mn < b^2 * b = b^3, so the
bound has content only when 10000 b^(4/3) < b^3, i.e. b > 10^(12/5) ~ 251.2 (b >= 252). For 210 <= b <= 251 it is
implied by the trivial bound.

What refutes it: explicit b, X, Y meeting one of the conditions with mn > 10000 b^(4/3). Since T | b and n <= T,
n >= 161 forces T >= 161 and b with many divisors.

Small exact tests: for small b (all b up to ~60), for each y, the fibres of x -> digit; for pairs (y1,y2) the
largest simultaneous fibre; check prefix bounds (1) and (2) against exhaustive maxima; at small prime powers the
local profile sum.

Expected weak points: the reduction to profiles and the CRT product (a local maximum per prime multiplied may not
bound a global maximum of a sum); the cover step at each scale (losses summed); the constant-chasing in §3 tails.
