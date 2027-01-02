# pr358, referee A: FIRST (written 2027-01-02 ~06:00 UTC)

Written after reading the statement lines of the six modules and of the 356 statements they use (the Lean
files carry statement and proof together, so the proof lines were in view; this note is derived from the
record, C4.38 §2.1 to §2.2, and my own arithmetic, not from them).

## What the statement should be (my own derivation)

Pieces of I = [1/2, 199/200), split at t = 2/3. Left piece: fast F = t^2 (F' = 2t > 3t^2 = S' iff t < 2/3),
slow S = t^3. Right piece: fast F = t^3, slow S = t^2. In fast coordinates x = bF(t), the slow coordinate is
G(x) = b(x/b)^q with q = 3/2 (left) or 2/3 (right), slope a(x) = G'(x) = q(x/b)^(q-1) = 3t/2 or 2/(3t).
Ranges: left x/b in [1/4, 4/9], a from 3/4 up to 1; right x/b in [8/27, (199/200)^3], a from 1 down to
400/597 (> 2/3 = 398/597). At the split the slope is 1 on BOTH sides (3/2 * 2/3 = 1 and 2/(3 * 2/3) = 1).

For every real b >= b0(K) and every integer K >= 1 (b0 = (700K^8)^2, the hypothesis of 356's count):
let A = ceil(bu), B = floor(bv); count the whole fast units [A+i, A+i+1], 0 <= i < B - A, whose slow graph
contains a long cell (356's `Long`). Then
  #left + #right >= b * W - (error of 356 per piece) * 2 - (telescoping) - (rounding),
  W = sum over pieces of [ (2/5)(v - u) + (19/50)(v^q - u^q) ]  ( = integral of (2/5)F' + (19/50)S' over I ).
My constants: Sum_i a(A+i) >= G(B) - G(A) - n * max|a'| * 1 >= Delta G - 16 (|a'| <= 16/b on the domain, n <= b),
costing (19/50) * 16 = 6.08; rounding: n > b(v-u) - 2 and Delta G > b(v^q - u^q) - 2 (slope <= 1 on each end
strip of length < 1), costing < 2 * (2/5 + 19/50) = 1.56. Per piece 64 + 6.08 + 1.56 = 71.64, two pieces
143.28 (the claim: 146, rounded up; room 2.72). Error 50b/K per piece from 356, 100b/K in all.

## What would refute it / small exact tests

- W different from 337879303/540000000 (exact rational check).
- A slope outside [2/3, 1] anywhere on either piece (both pieces' end slopes are computable exactly).
- Natural subtraction in B - A truncating (needs ceil(bu) <= floor(bv): b(v-u) >= 2 suffices).
- Rounding bound: test the exact losses A - bu in [0,1), bv - B in [0,1) at integral and non-integral ends.
- The telescoping inequality Sum slopes >= Delta G - 16 on actual pieces (rigorous floating / exact).
- The end statement has content only when W - 100/K > 0 (K >= 160), so b >= (700 * 160^8)^2 ~ 10^40:
  nothing of the end statement within reach; test its inner statements at moderate b, and the actual count
  against b * W empirically.

## Where a proof of this shape is weakest (expected)

- Applying 356's `count` needs `Piece` (b/8 <= A, A + n <= b, slope bounds on the closed [A, A+n]): the
  right piece ends at (199/200)^3 b < b, fine; the slope bound must hold on the whole real interval, not
  just at integer points.
- The telescoping direction: the lower bound needs Sum a_i >= Delta G - error, i.e. an upper bound of each
  increment by a_i + error; the sign of the drift differs on the two pieces (increasing / decreasing slope).
- The sum #first + #second is a sum of cardinalities of two index sets (offsets from different starts), not
  the cardinality of a union; whether units of the two pieces can coincide in t (they cannot: the left ends
  at t <= 2/3, the right starts at t >= 2/3) is not part of the statement.
- Real b: the Lean statement may take b real; the record's b is an integer (wider is harmless).
