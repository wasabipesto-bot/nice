# PR 223, referee A: FIRST (written 12:39 UTC by `date -u`, before reading any proof or Lean body of `line-energy`)

Read so far: O (`offset-words/NOTES.md`) §2, §3 to §3.4; R1, R2, R4 (`CHECK-C.md` of PR 220); the claim table of
`line-energy/NOTES.md` (lines 1 to 97). Nothing of the proof guide or Lean bodies.

## The step of C4.36 to be formalised, from the record

O §3 header: depth d <= i <= s, m = floor(i/100), r = i - m, 1 <= l <= h = 801, (so m > h, k = m - l >= 1).
Root law: y uniform mod p^i conditional on y = 2 mod p. V_e = R^i (R^{-i} y^e mod p^i) in [0, b^i), the unique
integer = 0 mod R^i and = y^e mod p^i; W_e = floor(V_e / b^r) in [0, b^m). x = y mod p^r (the whole lower root,
in the class 2 mod p). T = b^{m-l} R^l Z mod b^m (p^l elements); Pi_l averages phi over T^2 (independent shift in each
coordinate). (1): for ALL complex G(x), phi(W) with |G|, |phi| <= 1: |E G(x)(phi - Pi_l phi)(W(y))| <= p^{-i/400}.
Quantifiers: for all large p, all R prime to p with R <= p^7 (R1: p^{15/2}; R2: p^9 with m = floor(i/1000), h = 1130,
exponent 1/4000; R4: R <= p^A, m = floor(i/(100(A+1))), l' <= h(A), exponent 1/(400(A+1)), i >= 200(A+1)(h+4)),
all i in [d, s], all l in [1, h], all G, phi.
O §3.1: TV of (a, W2, W3) (a = y mod p^m) from (uniform a = 2 mod p) x (uniform words)^2 is <= p^{-i/20}.

## What would refute a formal replacement

- A Lean `original` whose root law differs: residue a0 fixed but lift not uniform; root mod p^{i-1} instead of p^i;
  a0 = 2 not allowed (p = 2 or 3? a0 coprime). Need p >= 5 (record: p large, fine).
- G of a coarser variable than x = y mod p^r (e.g. of y mod p^m, or of the lower words only): then (1) is weaker.
- Words not the CRT representatives (e.g. y^e mod p^i without R^i, or c not tied to R^{-i}).
- Refresh: shift by b^k R^l j with j < p^l in each coordinate independently; a joint (j2 = j3) refresh or
  a refresh of the low l digits would be a different Pi_l.
- Ranges: rate400 with R^2 <= p^15 = R <= p^{15/2} (R1 range); l up to 801 = h; m = floor(i/100). The cutoff
  i >= 160900 versus the record's i >= d = ceil(p^{2/5}): fine for p beyond ~1.04e13, which is "large p" anyway;
  finding only if some record step uses (1) at a bounded depth.
- rateA: hypothesis m >= 2l + 7 must follow from R4's i >= 200(A+1)(h+4) and l <= h; check.
- Exponent: rate400 gives |C| <= p^{-i/400} (same as O); rate4000 p^{-i/4000} (same as R2); rateA p^{-i/(400(A+1))}
  (same as R4).
- §3.1's 1/20 exponent in full generality is NOT claimed; uses of §3.1 other than through (1) remain written.

## Small exact cases

p = 5, R = 1 or 2, r = m small: vacuous for rate theorems (cutoffs); only word_error / projection_bound
inequalities could be meaningful at small sizes, and 22/p^g and 89/p^k exceed 1 there (likely vacuous). I am A:
no computation is required of me beyond exact arithmetic of the constants.

## Where a formal statement of this shape is likely to fall short

1. Hypothesis like `R^i * c % p^i = 1` with c natural and r >= m: fine; but an extra hypothesis (e.g. c < p^i,
   R >= 1 only, R coprime) or a definition of x mod p^r with h' range p^{i-1}: check uniformity.
2. The cutoffs: the inequality i <= 2N(k-3) must hold at every i from the cutoff (floors!), with k = m - l.
3. `rateA`'s hypothesis m >= 2l+7 and A natural (R4's A may be real? A = O((log log p)^{1/10}) integer? check).
4. The orthogonality applied to a union of blocks (the obstruction) — whether Lean's statement fixes v.
