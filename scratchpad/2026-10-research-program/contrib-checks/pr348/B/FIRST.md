# FIRST.md, referee B, pull request 348 (written before reading any proof of the contribution)

Sources read for this file: C4.38 §2.3 (`contrib/lumen/full-heads/NOTES.md`, display (3) and the paragraphs
after it), the statement `pair` of 346 (`PPRecord.lean`, with `Span` of `PPStrip.lean`), and the statement of
`power_scale` as the assignments file transcribes it. No contributed proof read.

## What the record says (C4.38 §2.3)

Fixed j >= 1, level-j parent J with fast index A = floor(b^j F); m = b^(j+1); digits r in a subinterval of
{0..b-1} that depends on J; weights w_r in [0,1], the SAME for all parents at this base (fixed before the
exceptional set). Claim: for all but o(b^j) long parents, for every interval of the circle, the weighted count of
the phases m g((bA+r)/m) mod 1 is length x weight sum + o(b); errors uniform in w, exceptional parents may depend
on w. Route: display (3), (1/b) max over index intervals J' of |sum_{r in J'} w_r e(h alpha(t) r)| -> 0 in
measure in t, for each FIXED integer h != 0 (orthogonality over alpha, pushforward density, q fixed endpoints,
Chebyshev, finite union; the max over 2^b masks must NOT go inside); then summation by parts to the actual
phase; then long parents; then Fejer and a mesh of endpoints for all intervals. The "o" constants depend on j, h,
and the tolerance; the statement is for b large at fixed j.

## What a finite statement must contain to do the work of (3) and the summation by parts

For one fixed weight sequence (|w_r| <= 1 suffices), one mode h, parents A + j (j < n) in the range the record
uses (A >= B/8 covers t >= 1/2 for both F = t^2 and F = t^3 and the slow sides; A + n <= B is F < 1), B = b^j,
m = bB, phases h m ((b(A+j)+r)/m)^q with q in {3/2, 2/3} (g and g^(-1) on both pieces):
  - the max over cuts 0 <= a <= c <= b taken INSIDE, per parent (the record's J' depends on the parent);
  - a bound on the number of parents where that max exceeds eps b, of order o(B) for fixed eps, h, with the
    dependence on h explicit enough that 350 can sum over |h| <= H;
  - no parent-dependent weights.

## My reading of the offered end statement (as transcribed), every quantifier

For all positive integers D, b, all real B, A, h, all naturals n, q in {3/2, 2/3}, all w : N -> C:
if |h| >= 1, 32|h| <= D, D^5 <= b <= B, B/8 <= A, A + n <= B, |w_r| <= 1 for all r, then with
P_j = max_{0<=a<=c<=b} |sum_{a<=r<c} w_r e(h m ((b(A+j)+r)/m)^q)|, m = bB:
  (i) D^2 sum_{j<n} P_j^2 <= 64 B b^2;  (ii) for every eps > 0, D^2 eps^2 #{j < n : P_j >= eps b} <= 64 B.

## My own derivation (to be compared with the contribution)

One block R of L^2 consecutive digits, fixed w: sum_j |sum_{r in R} w_r e(phi_j(r))|^2
= sum_{r,s in R} w_r conj(w_s) sum_j e(phi_j(r) - phi_j(s)). Diagonal <= n L^2. Off-diagonal: each unordered pair
r < s twice (conjugate), |sum_j| <= 10B/(pi |h| (s-r)) by `pair`, whose `short` needs 32|h|(s-r) <= B, implied by
32|h|L^2 <= B (s - r <= L^2 - 1). With |h| >= 1: off <= (20B/pi) sum_{d=1}^{L^2-1} (L^2-d)/d
= (20B/pi)(L^2 H_{L^2-1} - L^2 + 1). Expect the contribution to bound this by 7 B L^3 (H_N grows like log N, so
L^3 gives away a factor L / log L; 20/pi = 6.37 < 7).
Whole interval [a,c): full blocks of a fixed division into K = floor(b/L^2) blocks plus two pieces of length
< L^2 each (trivial bound): |S| <= sum_k |S_k| + 2L^2, |S|^2 <= 2K sum_k |S_k|^2 + 8L^4, so
sum_j P_j^2 <= 8nL^4 + 2K sum_k (nL^2 + 7BL^3) <= 8nL^4 + 2K^2 n L^2 + 14 K^2 B L^3. The transcribed constant 56
should be at least this (2K^2 n L^2 <= 2K^2 B L^3 since n <= B, L >= 1: 16 suffices; 56 = room or a cruder split).
L = D^2: need 32|h|D^4 <= B: from 32|h| <= D and D^5 <= b <= B. Then 8nD^8 <= 8Bb^2/D^2 (n <= B, D^10 <= b^2) and
56 K^2 B D^6 <= 56 B b^2/D^2; total 64 B b^2/D^2. (ii) by Chebyshev.

## What would refute it; small exact cases

- A fixed mask, parameters in range, with D^2 sum P_j^2 > 64 B b^2. Needs D >= 32, b >= 2^25, n ~ B: not
  computable. A PARENT-DEPENDENT mask (w = conj of the phases) gives P_j = b and breaks it from D = 9 on paper
  (7/8 D^2 > 64), the quadrant binary mask (P_j >= b/(4 sqrt 2)) from D = 49: this is why the order of quantifiers
  is the whole content.
- Inner statements at small sizes: the block bound at L = 1, 2 and L up to ~16 (nontrivial from L ~ 10:
  n L^4 vs n L^2 + 7 B L^3 with n <= 7B/8); the interval bound at L = 1, 2 (trivially true: 56 K^2 B L^3 >> n b^2
  unless L > 64); q = 1 with integer h makes every phase an integer: the block sum is then L^2 and the statement
  must fail at L >= 10 (a mutant that must fail).

## Where I expect it to be weakest

(1) The order of quantifiers in the printed `power_scale` (is w outside the parents, is the max inside the sum,
could `peak` pick a cut that is not achieved or not in [0, b]); (2) real h: `pair` needs 0 < |h| and the Span
fields with r, s REAL digits: check r < s, 0 <= r, s <= b for digits of a block (s <= b at the last block);
(3) Lean division: K = b / L^2 as natural division, b / L^2 = 0 when L^2 > b, D = 0 excluded?; (4) n <= B used
for 8nD^8 (n is a natural, B real: from A >= B/8 > 0 and A + n <= B); (5) rpow at negative base excluded by
A >= B/8 > 0; (6) whether what is delivered is in the record's parents (long cells, several cells per fast index)
and units (fast and slow). Against the record: delivers (3) for the ACTUAL phase, real h up to D/32, explicit
exceptional count 64 B/(D^2 eps^2); does not deliver the count in intervals of the circle (that is 350), nor long
parents, nor j fixed with b large as an asymptotic statement beyond the explicit one.
