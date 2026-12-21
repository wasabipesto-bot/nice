Working notes of the referee for AGENDA line B (input to CHECK-B.md; not a report).

Digit recursion. r < b^i, i >= 1, rr = r + t*b^i.
rr^2 = r^2 + 2rt*b^i + t^2*b^(2i); 2i >= i+1, so rr^2 = r^2 + 2rt*b^i (mod b^(i+1)) and
floor(rr^2 / b^i) = floor(r^2 / b^i) + 2rt + t^2*b^i exactly (no carry into position i from below: r^2 mod b^i is
untouched). Digit i = (c + 2rt) mod b = (c + 2 r0 t) mod b, c = digit_i(r^2), r0 = r mod b. Valid for EVERY base b.
rr^3 = r^3 + 3r^2 t b^i + ...: digit i = (c' + 3 r0^2 t) mod b. Valid for every b.
Bijection in t iff gcd(2 r0, b) = 1 (square) / gcd(3 r0, b) = 1 (cube).
Level 1: r0 survives iff r0^2 != r0^3 (mod b), i.e. b does not divide r0^2 (r0 - 1). Prime b: r0 not in {0, 1}: T_1 = b - 2.
So for prime b >= 3 every surviving r has r0 a unit; for b odd 2 r0 is a unit.
