# FIRST (written before reading the proof)

**Statement, own words.** For all integers b >= 210, s >= 8, B = b^s, and all finite sets X of integers in [B, bB),
Y of integers in [0, B), with n = |Y| >= 2: if for every y in Y the map x -> W(x, y) = floor((xB + y)^3 / (bB^2)) mod B
is constant on X, then |X|·|Y| <= 1000·b^(1/3)·B. No condition on omega(b), no fibre hypothesis, no lower bound on B
beyond s >= 8.

**Reduction from the definition.** (xB + y)^3/(bB^2) = x^3·b^(s-1) + 3x^2 y/b + 3x y^2/(bB) + y^3/(bB^2); the first term
is an integer, so W(x, y) = (x^3 b^(s-1) + floor(3x^2 y/b + 3x y^2/(bB) + y^3/(bB^2))) mod B. Equality of windows at two
columns y0, y1 on X constrains the difference phase 3x^2 (y1 - y0)/b + 3x (y1^2 - y0^2)/(bB) modulo B up to the carries.

**Where it is empty / where data bites.** m <= (b-1)B and n <= B always. At b >= 210, s >= 8, B >= 210^8 = 3.8·10^18:
no rectangle can be enumerated, so the theorem itself is tested on NO data. Data can only bite on intermediate
statements, on their small-(b, s) analogues (b = 30, 210 at s = 1, 2; small b), and on the arithmetic of constants.

**What would refute it.** A (W*) rectangle with mn > 1000 b^(1/3) B at b >= 210, s >= 8 (out of reach); or a false
intermediate lemma (e.g. a gcd identity over many prime factors, as in the (30, 2) example with columns 4, 548, 629,
where pairwise gcd(3·delta, bB) are 24, 375, 27 but the joint G is 3: one class modulo a large M is NOT forced at
omega >= 3).

**Where a proof of this shape is weakest.** The removal of F = (3/2)^(omega-2): C4.21 pays F for the selector (a
weighted sum of up to omega column differences whose gcd with bB is G). Removing it needs either a count that does
not lose per prime, or a use of n large that makes the joint G large; at n = 2 (one difference) the loss should not
be present at all, so the danger is at 3 <= n <= omega + 1, where columns can be spread over different primes. Also:
any step "uniform in b" that hides a divisor-function factor d(b) or 2^omega (unbounded); any threshold on B silently
needed (C4.21 has B >= 2^60 b^(19/3); at s = 8, B = b^8 >= 2^60 b^(19/3) needs b^(5/3) >= 2^60, b >= 2^36: FALSE at
b = 210, so the claim must avoid that threshold entirely at s = 8..?).
