# PR 244, referee B: FIRST (written 2026-12-29 07:28 UTC, before reading the Lean proofs, the proof section of NOTES.md, or check.py)

Read so far: C4.36 `offset-words/NOTES.md` §2, §3.4, §4, §5, §5.1, §5.2; C4.50 `narrow-words/NOTES.md` (whole);
C4.44 `low-sampler/NOTES.md` §3.2; `legal-completions/NOTES.md` lines 1-68 (statement only).

## What (5) needs on the reference side (my reading of C4.36 §5.1)

Setting: depth j, remaining set S, two ordinary target classes A, B mod R^h, h = n+1 (fixed by the lower root),
reference law = two independent uniform words in W_{n+1}(A), W_{n+1}(B) (each p^(n+1) words), digits units first,
position n = the last letter. Specified slot (say the first) and value z in S. The record's event: the slot's last
letter is z AND the first n pairs avoid a fixed set F (|F| <= n, F may contain z; §5.2 takes F = the whole tuple,
which contains z). The record argues in two stages:
1. prefix stage: prescribe the offset s = z mod R. The first prefix then lies in the narrow class
   X = {x < b^n : x + b^n s == A mod R^(n+1)} (= W_R(a_s) of C4.50; depends on z only through z mod R),
   the second in Y = W_n(B mod R^n) (p^n words). Needed count:
   G = #{(x,y) in X x Y : x, y internally distinct, all 2n letters in S, no letter shared, neither hits F}.
   Record: G/(|X||Y|) = (test product) - O(1/p) = lambda^(2n) + O(D) - O(1/p) (the O(1/p) carries n-dependence).
2. last letter: drawn from the bin of offset s among REMAINING letters; z must still be available (ensured by
   z in F, so neither prefix uses z). Its probability 1/(#S cap bin_s - used) = (p lambda)^(-1)(1+O(D+1/p)).
   For the cube slot with equal offsets: marginal argument "two distinct letters without replacement".
Product with density lambda^(-2n) and offset mass R^(-1): (b lambda)^(-1)(1+O(D+1/p)) = (5).

## The contribution's alternative (from its statement only) and whether it is the same event

It counts FULL word pairs: H = #{(u,v) in W_{n+1}(A) x W_{n+1}(B): top digit of u is z, all 2n+2 letters distinct
and in S, low n digits of u and v avoid F}. By the completion structure (C4.50 `completion`, `fibres`):
u = x + b^n z with x in X (top digit exactly z, not just its offset), v = y + b^n d with d == c(y) mod R, c(y) the
unique offset prescribed by y and B. So I expect EXACTLY
   H = sum over (x,y) in G of N(x,y),  N(x,y) = #{d in S : d < b, d == c(y) mod R, d not in x, y, d != z}.
This is a reference-side event that (5) can use only through the FULL-PATH density: a draw path of 2n+2 letters
has probability prod 1/(remaining), its density against the full reference words is prod p/(remaining) over all
2n+2 letters, and summing density x p^(-2n-2) over the H paths gives (5) directly. In that reading the last-pair
factors are symmetric in the order of the two last letters (same bin: 1/(m(m-1)) either way; different bins:
1/(m1 m2)), so the contributor's remark that the separate cube-letter marginal step disappears is plausible,
but it moves the last-pair density (and the event "the draw survives the last pair") into the identification,
which the statement leaves open. It is NOT the record's two-stage event literally: the record never counts the
other last letter. Question to settle: is the draw event "slot hits z and prefixes avoid F" equal to the
full-path event with the other last letter merely legal? In the draw (no kill, D < 1/10, bins nonempty) the other
last letter is always legal, so yes, modulo the density identification.

## Bounds I expect (my derivation, to be checked against `sandwich`/`full_hit`)

- Bins: L <= #{d in S, d < b, d == s mod R} <= U for every s < R. Blocked letters for d: at most n + n + 1 = 2n+1.
  So G (L - 2n - 1) <= H <= G U, i.e. G L <= H + G(2n+1).
- a = |X'| |Y'| (X', Y' the internally distinct words in S). product_loss with the narrow word first (c = 4) and
  the ordinary second (d = 1): a - G <= (1 n^2 + 5 n |F|) |X||Y| / p.
- Hence a L <= H + (n^2 + 5n|F|)(L/p)|X||Y| + (2n+1) G <= H + (n^2 + 5n|F| + 2n + 1)|X||Y| using L <= p, G <= |X||Y|.
  Upper: H <= G U <= a U.
- L <= p is AUTOMATIC (each residue class below b has exactly p members), and U >= L is forced (R >= 1).
  Coprimality enters only through the uniqueness of c(y) (and Windows/narrow_tests).
- Scale: relative to H ~ lambda^(2n+1) p |X||Y| the loss is K lambda^(-2n-1)/p, K = n^2 + 5n|F| + 2n + 1.
  At n = 800, |F| <= 800, lambda = 3/4: K = 3,841,601 and (4/3)^1601 ~ 10^200, so content needs p >~ 4 x 10^206
  and relative error 1/10 needs p >~ 4 x 10^207 (to be computed exactly). This is O(1/p) with an exp(O(n))
  constant: consistent with the record's convention (constants depend on n = 800) and with the exp(O(n)) reading.
- Normalisation: |Y| = p^n exactly; |X| = p^n/R + theta, |theta| < 1 (C4.50 `counts` with D = R); so
  |X||Y| = |W_{n+1}(A)||W_{n+1}(B)|/b up to p^n.

## What would refute, and where I expect weakness

Refute: a case with Windows and Bins true and full_hit false; H not equal to the sum over G of N(x,y).
Weak points to probe: whether `hits F` is on the prefix only; whether the second last digit may lie in F
(allowed: §5.2's tuple loss needs only the prefixes to avoid F) or equal z (must be excluded: distinctness);
whether the second word's completion bin is the one its prefix prescribes (not B mod R); whether z in S cap F is
truly needed (z notin F: z could appear in a prefix, then the distinctness kills it but the blocked count is
still <= 2n+1 -- so maybe not needed for the count, only for the record's event); the completion constraint
mod R^(n+1) (not R^n); Windows at prefix length n with M = R^(n+1); the scale of the loss (|X||Y|, not H).
Small exact cases: n = 0, 1, 2; R = 1, prime, composite; p small; S with/without 0; |F| > n; a = 0; L < U.
