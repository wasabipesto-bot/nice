# R1, FIRST: where the size of R (or of b against p) enters O §2 to §7

Written after reading O (`offset-words/NOTES.md`) whole and before opening any check report of this batch
or the earlier lists. Notation: rho = log_p R, so b = pR = p^(rho+1); O assumes 6 <= rho <= 7; the reading
is at rho <= 15/2 (b <= p^(17/2)). s = floor(L/2) <= b/10 + 1/2 throughout.

Each entry: O's line, the inequality as O states it, whether R/b enters openly (OPEN) or silently (SILENT),
and my first estimate at rho = 15/2 (to be re-derived in `derive.md`).

| # | O line | As O states it | Kind | At rho = 15/2 (first look) |
|---|---|---|---|---|
| 1 | 12 | p^6 <= R <= p^7 | OPEN | hypothesis itself |
| 2 | 158-160 | "Summing over b^(2m) <= p^(16m) boxes ... since i >= d and i <= p^8" (total variation p^(-i/20)) | OPEN | exponents become 17m - D and 18m - floor(i/2) + D: about -8i/100 and -7i/100 against -5i/100; holds; breaks only at rho >= 17/2 |
| 3 | 125-126, 159 | interval of length N/b^m "up to rounding", "O(1/N) rounding error per box", summed over b^(2m) boxes | SILENT | b^(2m)/N <= p^((2rho+2)m - i), needs 2(rho+1)/100 < 19/20; trivial |
| 4 | 160 | "i <= p^8" | OPEN | i <= s <= p^(17/2)/10; not binding: (i log p)^2 p^(-eps i) is decreasing for i >= d |
| 5 | 241-245 | "even summed over polynomially many choices, the total error from (1) is at most eps_i = p^(-i/1000)" | SILENT | the number of choices is N_* = 2|H| <= 2(R + R^n + R^(n+1)), degree about 801 rho = 6007.5 in p; absorbed by p^(-3i/2000) only because i >= d = ceil(p^(2/5)) |
| 6 | 247-248 | "i >= d absorbs the Taylor costs and log p grows past the fixed separation constants" (2^(10i) against p^(-i/400)) | none (p only) | listed to show it does not move with R |
| 7 | 304 | "at most R + R^n + R^(n+1) tests, polynomial in p" | OPEN | degree 801 rho |
| 8 | 315-318 | "At positions u < n-8, v >= 9 ... at most p^(v-1)/R + 1 continuations, so its conditional probability is O(1/p)" | SILENT | ratio (p^(v-1)+R)/(p^v-R) is O(1/p) iff R = O(p^(v-1)); at v = 9 needs R = O(p^8): holds at rho = 15/2 |
| 9 | 324-330 | ((p^v/(R b^t)+1)/(p^v/R-1) <= 3/b^t for (v,t) = (800,80) and for v >= 80, t = 8, "using R <= p^7, b <= p^8" | OPEN | equivalent to b^t + 3 <= 2p^v/R: (800,80) p^680 vs p^792.5; (80,8) p^68 vs p^72.5; holds (breaks near rho = 8 for (80,8)) |
| 10 | 348-349 | proportion R^(-1)(1 + O(R/p^n)) | OPEN (trivial) | R/p^800 |
| 11 | 375, 380 | abs(Z) <= C/p "follows immediately from §4" (uses 1/b <= 1/p for the lambda change) | SILENT (b >= p only) | unaffected |
| 12 | 355-356 | 3/4 <= lambda_j <= 1 "up to the pinned depth" (uses s <= b/10 + 1/2) | SILENT (s against b, not p) | unaffected |
| 13 | 389-393 | prescribed last offset O(1/R), last letter 3/p, product O(1/b) | SILENT (b = pR identity) | unaffected |
| 14 | 424-426 | R^(-1)(1 + O(D + 1/p)): absorbs O(R/p^n) of entry 10 into O(1/p) | SILENT | needs R <= p^(n-1); trivial |
| 15 | 461-462 | lambda_(i-1)^a - lambda_i^a = 2a lambda_j^(a-1)/b + O(b^(-2)), absorbed in O((D+1/p)/b) | SILENT (b >= p) | unaffected |
| 16 | 475 | L_* = log N_* = O(log p) | SILENT | L_* <= log 6 + 801 rho log p: the O constant moves with rho, stays finite |
| 17 | 523 | p^(1/4) <= t_i <= e^K p^(1/4) for i <= s (uses (1+K/b)^s <= e^(Ks/b)) | SILENT (s/b) | unaffected |
| 18 | 545 | "2 eps_(i-1) <= 1/b eventually" | SILENT | needs (i-1)/1000 > (rho+1) + log_p 2; holds for i > d |
| 19 | 546 | c = O((1 + log p)/b) (c = q(L_*+2)) | SILENT via 16 | unaffected in form |
| 20 | 559-560 | small depths D = O((2d+1)/p + d/b) | none | unaffected |
| 21 | 563, 568-571 | M = O(h N_*); A_i <= M exp(ci); max A_i <= p^O(1) (uses c s = O(L_* s/b), s/b <= 1/10) | SILENT | exponent about (1 + K/10) 801 rho: polynomial, degree moves |
| 22 | 580-581 | mass with D >= 1/10 at most p^O(1) exp(-p^(1/4)/10) | SILENT via 21 | polynomial against exp(-p^(1/4)/10): unaffected |
| 23 | 592 | "There are at most p^8 steps" | OPEN | s <= p^(17/2)/10 steps: still polynomial; the sum of eps is geometric anyway |
| 24 | 102, 288-289, 399-401 | cap automatic through d; p - 1 - floor(p/2) choices for l <= h; "no cap can intervene" when D < 1/10 | none (p and lambda only) | checked: per-bin use averages 2s/R <= p/5 + O(1), independent of R |

Places checked and found free of R: §2 (union bound (4l+3)/p, weights (1-(2d+1)/p)^(-2d)); §3.2 (line identity,
p^(l-m), m > h); §3.3 (4^i 16^(2i), density 1 - 2 sum (3/16)^k = 7/13 > 0); §3.4 (class C needs only gcd(p,R) = 1;
p^l words per class); the 3^(2n) density of §5.1; (6) to (8) apart from 16, 18, 19.

Where I expect a break if one exists: entry 8 (the threshold n - 8 is tied to R <= p^8 and is not named), entry 9
(the (80,8) instance is the tightest named one), entry 2 (b^(2m) against p^(-D)).
