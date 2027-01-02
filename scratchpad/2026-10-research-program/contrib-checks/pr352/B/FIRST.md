# FIRST.md, referee B of pull request 352 (written before reading the contribution's proofs)

Source read for this page: C4.38 `full-heads/NOTES.md` §2.2 (lines 146 to 171) and the one-paragraph summary of the
end statements in the assignments file. Nothing of the contribution's proofs.

## What §2.2 says (first sentence block), with quantifiers

On either piece of I = [1/2, 199/200) split at 2/3, F = faster power, S = slower, g = S o F^(-1), so g(u) = u^(3/2)
(left piece, F = t^2, u in [1/4, 4/9]) or g(u) = u^(2/3) (right piece, F = t^3, u in [8/27, (199/200)^3]). Claim:
the phases {b g(k/b)}, k running over the integers with k/b in the piece ("fast left endpoints"), are
asymptotically uniform as b -> infinity, and the same on each FIXED subinterval of the piece. Quantifiers: for every
fixed subinterval [u1, u2] and every fixed arc [x, x+l) of the circle, #{k : k/b in [u1,u2], {b g(k/b)} in arc}
= l * #{k} + o(b) as b -> infinity. The proof sketch: for each fixed h != 0, the second derivative in k of
h b g(k/b) is h g''(k/b)/b, of size ~|h|/b; van der Corput's second-derivative estimate (C4.73) gives
|sum_k e(h b g(k/b))| = O_h(sqrt b); Weyl's criterion (trigonometric approximation of indicators) gives
equidistribution. No rate is asserted; the implied constant may depend on h (and on the piece). The "slow orders"
(phases of the fast power at slow left endpoints) use g^(-1): u^(2/3) on the left, u^(3/2) on the right; the slow
power t^3 on the left starts at exactly (1/2)^3 = 1/8.

## What a finite statement must contain

For a window of consecutive integers k = A, ..., A+n-1 with k/b inside a compact [c1, c2] with c1 > 0 and
q in {3/2, 2/3}: for every arc (closed, open or half-open; length l in [0,1]),
|#{j < n : {b((A+j)/b)^q} in arc} - l n| <= E(n, b, T) with E/b -> 0 along a choice T = T(b) -> infinity,
uniformly in the window and the arc. Expected shape (Erdős–Turán with a smoother of degree D):
E <= c0 n / D + sum_{1<=|h|<=D} w_h |S_h|, and, from C4.73 with the second derivative between
m|h|/b and M|h|/b: |S_h| <= 4 C (n-1) sqrt(mu) + 9/sqrt(mu) ~ sqrt(|h| b) + sqrt(b/|h|).
My own derivation of the second derivative: phi(j) = h b ((A+j)/b)^q, phi'' = h q(q-1) x^(q-2)/b, x = (A+j)/b.
q = 3/2: |q(q-1)| x^(-1/2) in [3/4, 3/4 sqrt 8] = [0.75, 2.12] on x in [1/8, 1];
q = 2/3: |q(q-1)| x^(-4/3) in [2/9, (2/9)*16] = [0.222, 3.556]. So |phi''| in [|h|/(5b), 16|h|/b] on [1/8, 1]
for both q, with slack (2/9 > 1/5; 32/9 < 16).

## What would refute it / tests

A window, q and arc with the count off by more than the bound; a tie class (phase exactly an integer, e.g.
b = 64, x = 1/4 or 1/16 with q = 3/2: 64*(1/4)^(3/2) = 8) landing on an arc endpoint that the statement treats
the wrong way; the case n = 0 or n = 1; A real and not integer; A exactly b/8 or A + n - 1 = b exactly; q = 1
(phases integers, no cancellation: a bound that held there would be wrong). The bound is of size 700 T^3 sqrt b,
so it says nothing below b of order 10^14: at reachable b only the inner statements (second derivative ends,
the single-mode bound of C4.73 at given parameters, the arithmetic of the constants) can be tested, plus the
true error for information.

## Where I expect it weakest

(1) Whether "arc" includes every endpoint convention (the test function f is allowed to be anything between the
open and closed indicator?). (2) The range: n <= b must come from the window; whether the error 11n/T is in n and
12b/T uses n <= b. (3) The window [1/8, 1] covers the record's four cases only if every u-range lies in it:
[1/4, 4/9], [8/27, 0.985], and the slow ones [1/8, 8/27] (t^3 on the left, g^(-1) = u^(2/3)) and
[4/9, 0.990] (t^2 on the right, u^(3/2)). (4) The statement is for fixed phase ranges of integers k with no
thresholds moving with the slope, no forbidden digits, no long-cell counting: §2.2's count of long cells and the
0.608 / 0.007 b conclusions are not in it. (5) Natural subtraction max(n-1, 0) in Lean at n = 0.
