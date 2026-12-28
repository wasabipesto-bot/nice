# Pull request 220 (`low-sampler`), reading R4: §3 with deadlines at growing block length, and the drift (4)

Third reader, alone. Notes read: `offset-words/NOTES.md` (O) §2 to §7, `paired-heads/NOTES.md` §2.1,
`low-sampler/NOTES.md` (L) §2 and §3. `C/FIRST.md` was written (12:10 UTC by `date -u`) before either check
report was opened. No computation: every step below is symbolic or exact arithmetic by hand; the M4 was not used.
Markers: **[D]** derived here, **[R]** only read (with where it was checked before).

## Failing step

**None.** (a) to (d) hold. Three slips of statement, none changing a conclusion (end of this file).

## What is taken as given

- **[R]** O at fixed block sizes: §3.1 box estimate, §3.2 line identity and Parseval bound, §3.4 class structure
  (re-derived by R1 at R <= p^(15/2), n = 800, and by R2 with the constants of `paired-heads` §2.1 at A = 9).
  Those mechanisms do not see n; I re-derived only where n, h, k0, t0 or A enter (list in `C/FIRST.md` §2).
- **[R]** The exponent bookkeeping of L §3.1/§3.3 re-derived by both referees (A, section (b); B, section (b)).
  Where my derivation meets it, it agrees: the box sum, the line margin i >= 200(A+1)(h+2), the cost
  2^(10i) against p^(-i/(400(A+1))), e^K = p^(o(1)), max A_i <= exp(p^(o(1))), the sum over s <= p^(A+1) steps.

Notation: k0 = A+1, t0 = (A+1)^2 + A + 2, n = (A+1)^3 + (A+1)(A+2) + A + 10, h = n+1; X_v = p^v/Q.

## (a) Tests with deadlines [D]

A1. Membership. Pair index d of the depth-i words holds positions d of both words; S_e = nonzero letters not
in pairs 0..e-1. Coordinate q with letter x_q counts at time i iff x_q is not in pairs 0..min(i, j_q)-1. So
1[tuple counts at i] = prod over pairs d < i of prod over the two slots of 1[letter at (d, slot) not in F_d],
F_d = {x_q : j_q > d}. A product over positions of {0,1}-indicators, each depending on one position.

A2. The cut. O§3.3 applies (1) to G(x)·phi(W), x = the lower r pairs, W = the upper m pairs. Its two devices are
per position: the fair sign of each digit (cost 4^i = 2^(2i)) and the bin variable Z_c inserted once per digit of
bin c (E Z_c^k = 16^(-k) F_c(k), cost 16^(2i)). A1 adds a third per-position factor, bounded by one, and
"nonzero" is a fourth. Every factor is a function of one position, so the integrand is G(x)·phi(W) with |G|,
|phi| <= 1. The cost 4^i·16^(2i) = 2^(10i) does not depend on the forbidden sets, on the deadlines or on n.

A3. Products. H_i^k = expectation over k independent tuples of prod_l 1[tuple l counts]; by A1 this is again a
per-position product with F_d = union over l of F_d^(l). Unions position by position: holds.

A4. Taylor. With 0 <= H_i, u_i <= w <= 1: exp(sigma t (H_i - u_i)) = e^(-sigma t u_i) sum_k (sigma t)^k H_i^k / k!,
a signed mixture of A3-tests of total variation <= e^(t u_i)·e^(t H_max) <= e^(2t). Holds (same as O§3.3 line 240).

A5. Projected path. The functional is a function of the depth-i root (all positions). In (2) the lower root
(depth j) is kept (O line 279: "before forgetting that root"); the last l' pairs are drawn. A1 is read on the
concatenation: prefix pairs < j from the root, pairs j..i-1 from the draw. Deadlines j_q <= j are fixed by the
prefix; deadlines inside the block are read on the drawn pairs. O§3.4's identity "weight x uniform class word =
draw from remaining letters, killed at the cap" does not involve f, so it holds for f of the whole path.
Hence (2) with error e_i = p^(-i/(1000(A+1))) for every such f, and for the sum over e^L signed tests:
log total cost = 10 i log 2 + 2t + L with t <= p^(.26), L = O(n (A+1) log p); against the gain
(1/(400(A+1)) - 1/(1000(A+1))) i log p = 3 i log p/(2000(A+1)): holds once log p >= 4621(A+1) (10 log 2 x
2000/3 = 4620.98) and i >= d0. **(a) holds.**

## (b) Growing n [D]: every n-dependent constant is exp(O(n)), not only exp(O(n^2))

B1. Atoms of class tests. Next letter at v >= k0+1 = A+2 remaining: X_v >= p^(v-A) >= p^2, and
(X/p + 1)/(X - 1) <= 4/p iff 3X >= p + 4: true. Top t-string at (v,t) = (n,t0), (t0,k0):
(X/b^t + 1)/(X - 1) <= 3/b^t iff 2X >= b^t + 3; v >= A + (A+1)t + 2 gives X >= p^2·p^((A+1)t) >= p^2 b^t, so
2X >= 2p^2 b^t > b^t + 3. Slack: n - (A+1)t0 - A = 10, t0 - (A+1)k0 - A = 2 (both >= 2). Atom <= 4/p at every
position (top k0 positions: <= 3/b). Constants absolute. Repeats: <= n^2 pairs x 4/p. **No n in an exponent.**
B2. Count of tests: Q^n + Q^(n+1) + Q(s+1) + b^40 <= e^L, L = (n+41) log b + O(1). Enters only as e^L in A5,
as log in the charge O§6.1 (7), as e^L in the initial potential and exp(O(K(L+1))) in the delayed sum. Not
polynomial in p any more (it is p^(O(nA))), but only L is ever paid. Holds.
B3. Refreshing l' <= h: m0 - l' >= i/(100(A+1)) - h - 1; need this >= i/(200(A+1)) + log_p 9 so that
(8p^(-i/20) + p^(l'-m0))^(1/2) <= 3p^(-i/(400(A+1))) is <= p^(-i/(400(A+1))) after the margin: true for
i >= 200(A+1)(h+2) (referee A's form), so for i >= d0 = p^(2/5) as h = O((log log p)^(3/10)).
B4. Density on the first n pairs: each of the 2n draws is uniform among m >= p - 1 - floor(p/2) - 2h >= p/3 letters
of its bin, the reference uniform among p: ratio <= 3, product <= 3^(2n) = 9^n.
B5. Narrow proportion: (p^n/Q + theta)/p^n, |theta| <= 1: Q^(-1)(1 + theta Q/p^n), Q/p^n <= p^(A-n) <= p^(-594) (n - A >= 594 at A = 7).
B6. The relative density lambda_j^(-2n)(1+...) (computed in C2): factor n(3/2)^(2n), and lambda_j^(-2n) <= (5/4)^(2n)
against the additive error of the reference probability.
B7. Target over the block: |u_(i-1) - u_j| <= k·2(h-1)/b <= 2nh/b; prefactor exp(O(t n h/p)) = 1 + o(1).
B8. Drift constant to potential: C_n = exp(O(n)) (C6 below); K >= C_n; t_i <= p^(1/4) e^(K/10); e^K = p^(o(1))
needs K = o(log p): n = O((log log p)^(3/10)) gives even exp(O(n^2)) = (log p)^(o(1)). Holds with room.
Nothing loses b^n, p^(cn) or n! as a factor: the only exponentials in n are 9^n, (3/2)^(2n), (5/4)^(2n), and the
test count Q^(n+1), which is paid only through its logarithm. Savings available (1/p, 1/b, e_i) are never
divided by more than exp(O(n)) = (log p)^(o(1)). **(b) holds.**

## (c) The drift (4) [D]

Setting: retained prefix at j = i-h, block of h pairs drawn from remaining letters, continued past the cap;
J = survival through the first n pairs; Z' = (H_i - u_i) - (H_(i-1) - u_(i-1)) for one test with k <= n
coordinates; k' = #{q : j_q >= i}. Only those k' coordinates can change at the last pair (pair i-1).

C1. |Z'|: H changes by the mass of tuples with a k'-coordinate equal to one of the 2 last letters:
<= k'·2·(4/p) <= 8n/p; u changes by w(prod with lambda_(i-1) - prod with lambda_i) <= k'·2/b. So
|Z'| <= 8n/p + 2n/b <= 10n/p (b >= p). **Holds**, C_n = 10n.
C2. E|Z'|: P(slot's last letter = z) <= 9^n (B4) x P_ref(final offset = z mod Q) x (3/p)
= 9^n Q^(-1)(1 + p^(A-n))·3/p <= 4·9^n/b. Sum over k' <= n coordinates, 2 slots, plus the target change:
E|Z'| <= 8n·9^n/b + 2n/b. **Holds.** If D_j >= 1/10, |E JZ'| <= E|Z'| <= 10 D_j (8n 9^n + 2n)/b: third bound.
C3. D_j < 1/10, no cap: the bin test of bin c with deadline s is |S_j ∩ c|/p, target lambda_j (bin 0: target off by
1/p). lambda_j >= 4/5 (j <= b/10) so |S_j ∩ c| >= (7/10 - 1/p)p, and during the block the uses of c stay
<= (3/10)p + 2h + 2 < floor(p/2): no cap. Holds.
C4. Density on distinct words in S_j: x_pi = p/m_pi, m_pi/p in [lambda_j - D_j - (2n+1)/p, lambda_j + D_j] and
>= 2/3; y = 1/lambda_j <= 5/4. |x_pi - y| = |lambda_j - m_pi/p|/(lambda_j m_pi/p) <= (15/8)(D_j + (2n+1)/p).
Telescoping 2n factors each <= 3/2: |prod x - y^(2n)| <= 2n(15/8)(3/2)^(2n-1)(D_j + (2n+1)/p), and y^(2n) >= 1, so
density = lambda_j^(-2n)(1 + c), |c| <= (15/4) n (3/2)^(2n-1)(D_j + (2n+1)/p). Notes: "n^2 3^(2n)". Holds.
C5. Hit estimate for z in S_j, avoid set F (z in F, |F| <= n): prescribe the slot's last offset c = z mod Q; under
the reference law the slot's first n letters form a narrow word (class mod Q^(n+1)), the other slot an ordinary
word, independent. P_ref(offset c) = Q^(-1)(1 + theta p^(A-n)). Given it: P(both distinct in S_j) =
H_j(narrow)·H_j(ordinary) = (w_N lambda^n + e1)(w_O lambda^n + e2), |e| <= D_j, w = 1 - O(n^2/p): equals
lambda^(2n) + O(D_j + n^2/p). Cross repeats <= n^2·4/p; hitting F <= 2n·n·4/p. Multiply by C4: P(first n pairs
give offset c and avoid F) = Q^(-1)[1 + c + (5/4)^(2n) O(D_j + n^2/p)]. Last letter: z available (z in F),
P = 1/m, |lambda_j/(m/p) - 1| <= (3/2)(D_j + (2n+2)/p). Product: (b lambda_j)^(-1)(1 + O(C_n (D_j + 1/p))),
C_n = O(n^3 (3/2)^(2n) (5/4)^(2n)) = exp(O(n)). Equal offsets: cube marginal (1 - 1/m)/(m - 1) = 1/m. Holds.
Read as an ADDITIVE error C_n(D_j+1/p)/(b lambda_j) (slip S2).
C6. Double hit (two specified slot/value events): <= 9^n Q^(-1)(1 + p^(A-n))·(3/p)^2 <= 10·9^n/(bp). Holds.
C7. Sandwich. Tuple counted at j. Lost at the last pair while counted at i-1 iff counted at i-1 and some
k'-coordinate letter is hit at pair i-1. For one coordinate q and one slot, E_q,slot := {counted at i-1, x_q hit}:
{all tuple letters avoided in pairs j..i-2, x_q hit} ⊆ E_q,slot ⊆ {x_q avoided in pairs j..i-2, x_q hit}.
Left: counted at i-1 because coordinates with j_q <= j already count at j, and every other coordinate's letter is
avoided through i-2 >= min(i-1, j_q) - 1 (deadline inside the block included); letters of the tuple outside S_j
are avoided automatically. Right: j_q >= i requires x_q in S_(i-1). Both outer events have probability
(b lambda_j)^(-1) + O(C_n (D_j + 1/p)/b) by C5 (F = tuple ∩ S_j, resp. {x_q}); x_q in S_j as j_q >= i > j.
Inclusion-exclusion over the 2k' events: double hits (C6) cost <= (2n)^2·10·9^n/(bp). Monotonicity:
S_(min(i-1, j_q)) ⊆ S_(min(j, j_q)), so a tuple not counted at j is not counted at i-1 ("cannot return").
Summing tuple masses over the tuples counted at j (k' is a constant of the test: deadlines are per coordinate):
E[H_(i-1) - H_i] = 2k' H_j/(b lambda_j) + O(C_n (D_j + 1/p)/b). Holds.
C8. Target loss: u_(i-1) - u_i = u_(i-1)(1 - (1 - 2/(b lambda_(i-1)))^(k')) = 2k' u_(i-1)/(b lambda_(i-1)) + O(k'^2/b^2);
u_(i-1) = u_j + O(nh/b), 1/lambda_(i-1) - 1/lambda_j = O(h/b): = 2k' u_j/(b lambda_j) + O(n^2 h/b^2). Holds.
C9. Third bound (D_j < 1/10, J = 1 by C3): E[JZ'] = -2k'(H_j - u_j)/(b lambda_j) + O(C_n(D_j+1/p)/b + n^2h/b^2);
|H_j - u_j| <= D_j, 2k'/lambda_j <= 5n/2, n^2 h/b^2 <= 1/(pb) eventually. |E JZ'| <= C_n (D_j + 1/p)/b. **(4) holds.**
Killing inside the block: (4) is stated for the continued draw; the kill draw of (2) coincides with it on J = 1
up to pair i-2 and differs only at the last pair, where (d) drops it.

## (d) First display of §3.3 [D]

D1. (2) at (i, h) and at (i-1, n), same j: nu_i V_i - nu_(i-1) V_(i-1) = nu_j E[1_surv,h V_i - 1_surv,n V_(i-1)]
+ theta(e_i + e_(i-1)). The first n pairs of the h-draw have the law of the n-draw (classes reduce; same cap rule),
so 1_surv,n = J on one space; 1_surv,h <= J and V_i >= 0 give 1_surv,h V_i <= J V_i^cont (last pair drawn without
kill). The kill is dropped only in the positive term: correct direction. e_i <= e_(i-1): error <= 2e_(i-1).
D2. J(V_i - V_(i-1)) = J sum_(H,sigma) e^(sigma t delta_(i-1)) (e^(sigma t Z') - 1), delta_e := H_e - u_e.
|t Z'| <= 10 n t/p = o(1) for t <= p^(.26): e^x - 1 = x + theta x^2 for |x| <= 1.
Prefactor: |delta_(i-1) - delta_j| <= 2h·8n/p + 2nh/b, so e^(sigma t delta_(i-1)) = e^(sigma t delta_j)(1 + theta' 40 t n h/p).
Then, relative to e^(sigma t delta_j): first order sigma t E[JZ'] <= t C_n (D_j + 1/p)/b (C9; for D_j >= 1/10 by C2);
prefactor error t·(40 t n h/p)·E|Z'| <= 40 t^2 n h C_n/(pb); quadratic t^2 E Z'^2 <= t^2 (10n/p) C_n/b.
With t^2 <= p^(.52), t <= p: total <= C_n' (1 + t D_j)/b, C_n' = exp(O(n)), independent of t. Summing over
(H, sigma) gives the display with C_n'. **(d) holds.** The constant does not depend on t, so the choice
K >= C_n' before t_i (O's "C independent of C_*") is legitimate.

## What the record may state (for this part)

L §3, (3) and (4) for b = pQ, p^6 <= Q <= p^A, A = O((log log p)^(1/10)), with the O tests at block length
n = (A+1)^3 + (A+1)(A+2) + A + 10, every bin at every deadline, and at most b^40 additional tests of length
<= 3 with atoms <= C/p, any deadlines: on nu_s-mass 1 - o(1), |H_s - u_s| <= p^(-1/10) for all tests at once;
threshold ineffective (log p >= 4621(A+1) is one of its conditions). This rests on O at fixed block sizes as
re-derived by R1/R2 for the mechanisms that do not see n, and on the bookkeeping re-derived by A and B.

## Slips (none changes a conclusion)

- S1 (L line 223-224; `paired-heads` line 116-117). "m0 - l' >= i/(200(A+1))" gives (8p^(-i/20) + p^(l'-m0))^(1/2)
  <= 3p^(-i/(400(A+1))), not <= p^(-i/(400(A+1))). Corrected line: m0 - l' >= i/(100(A+1)) - h - 1
  >= i/(200(A+1)) + 3 for i >= 200(A+1)(h+4), which holds at i >= d0. Cost: none.
- S2 (L lines 273, 289). "1 + O(C_n(D_j + 1/p))" is vacuous as a ratio when C_n D_j >= 1 (D_j may be near 1/10
  with C_n large). The bound used later is additive, (b lambda_j)^(-1) + O(C_n(D_j+1/p)/b), which C5 proves for
  all D_j < 1/10. Cost: none.
- S3 (L line 184). C_n is exp(O(n)) in every step (C1 to C9, D2); exp(O(n^2)) is a safe over-statement. The only
  place where the growth of n matters at all is e^K = p^(o(1)), true for either.

## What I did not check

O §3.1 to §3.4 at fixed block sizes beyond the places listed (taken from R1/R2); L §3.3's summation beyond the
first display and the points where it meets (a) to (d) (taken from A and B, agreeing with my C/D constants);
L §4 onwards; P (pull request 218). No code was run; no contributed script was read for this part.

## Rule slips of my own

None that I know of. Nothing written under /tmp or /dev/shm; no computation on ivory or on the M4; no plan file
written. Times are from `date -u` (12:10 and 12:11 UTC on 2026-12-28).
