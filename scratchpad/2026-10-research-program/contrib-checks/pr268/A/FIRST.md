# PR 268, referee A: what I expect before reading the proofs (written 2026-12-30, 06:04 UTC by `date -u`)

## The statements, in my own words (from the notes' Result and audit sections and the record)

b = pR, gcd(p, R) = 1. For 1 <= i <= s: nu_i f = sum over 0 <= k < p^(i-1) of W_i(path(y)) f(path(y)), y = a0 + pk,
path = the low i digit pairs of R^i(v_i y^e mod p^i), e = 2, 3, square first; W_i = Law.mass through 2i letters
(zero on a zero letter, a repeat, a bin over floor(p/2); else prod_c p^k_c/(p - [c=0])_k_c). Unnormalised.
Family of C4.63 (bins at deadlines 0..s, weighted centre; ordinary/narrow word classes, ordinary centre lambda_j^n,
repeats at weight zero, denominator not renormalised; b^40 extras). N_* = 2(R(s+1) + R^n + R^(n+1) + b^40).
V_i(t) = sum over slots z and signs of exp(sigma t dev_(z,i)); t_i = p^(1/4)(1 + K/b)^(s-i); A_i = nu_i V_i(t_i).

(I) `initial`/`for_tail`: for all p, R > 0 coprime, n >= 1, Narrow.Windows p R n l r for some l, r, log p >= 160,
n + 1 <= d <= s, d <= 2p^(2/5), 0 <= K <= log p/100, coeff n M <= K, Data extra (s-1) n s M, Compatible extra n M,
any v, any a0: for every 1 <= i <= d, A_i <= e^2 N_* <= p N_*.

(II) `fixed`/`growing`: d0 = ceil(exp(2 log p/5)); p prime, R > 0 coprime, a0 unit < p, R^i v_i = 1 mod p^i for all
i, d0 <= s, 8s <= pR, 100 coeff(n,4) <= log p, and (R^2 <= p^15, n = 800) or (R <= p^a, n = (a+1)((a+1)^2+a+2)+a+10):
nu_s 1 >= nu_(d0) 1 - 1/(4p).

(III) `obstruction`: one empty arity-zero extra with ordinary centre is Ready for every M, has dev = -1 on every
path, and makes A_i > p N_* under stated conditions.

## What would refute them

- (I): one path at some i <= d with |t_i dev_(z,i)| large enough, or a path weight above ~e^1, so that the average
  exceeds e^2 N_*; e.g. an ordinary-centred extra whose total weight w is far below its centre (the obstruction
  shows Compatible is needed); a word test whose standing deviation (repeat deficit, C4.63 (i)) times t_i is not
  small; the zero letter at depth zero (bins: deadline-0 centre lambda_0 vs. actual) mis-charged.
- (II): a hypothesis of a 266 statement not supplied (Data, K range, `Ready`, extras, the starting bound A_i <= pN_*
  on 1 <= i <= d with d = d0 rather than some other d), or a nu that depends on the extras chosen so that "choose
  vacant extras" changes the object; d0 outside the range 266 needs (e^(2X/5) <= d <= s, d >= 2000HL?).
- Hypotheses that cannot hold together: K = coeff n 4 needs log p >= 100 C ~ 10^777; with s >= d0 ~ p^(2/5) and
  8s <= pR; Short: d0 <= 2 p^(2/5) (true: ceil). Expect satisfiable only at astronomical p.

## Small exact cases

Depth-zero deviation of the bins (zero letter only), the word-test deficit (fraction of words with a repeat at the
original denominator) against n^2/p and 4n^2/p (narrow), the step bound |dev_(z,i+1) - dev_(z,i)| <= 2j(M+1)/p,
the weight bound W_i <= exp(8 d^2/p) on enumerated paths; exact rationals at p = 11..31, R = 1, 2, n = 1..3.

## Where I expect weakness

1. Uniformity: the deviation bound must hold on EVERY retained path at every i <= d, including the word tests'
   standing deficit (n^2 c/p) and extras; t_i up to e^K p^(1/4) with K <= log p/100 gives t_i <= p^(0.26); need
   t_i * (2dK/p) <= 1 with d ~ p^(2/5): p^(0.26 + 0.4 - 1) * K -- fine for large p, check exactly.
2. The weight: (1 - (2d+1)/p)^(-2d) ~ exp(4d^2/p) = exp(O(p^(-1/5))): fine; the record's 3^(2d) is not.
3. The bridge: whether 266 asks A_i <= pN_* for 1 <= i <= d at the same d as the end statement (d0), and whether
   the extras, M, K of the bridge are allowed to differ from those of the mass statement (nu does not depend on
   tests: check in Lean that nu_j 1 is defined without the family).
4. coeff n M <= K <= log p / 100: the end statement's hypothesis 100 coeff(n,4) <= log p is the whole content of
   the threshold; check that the 266 thresholds (10000 H L <= log p, K >= max(1, C)) follow.
