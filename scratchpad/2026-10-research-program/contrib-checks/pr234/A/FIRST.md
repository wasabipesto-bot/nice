# PR 234, referee A: FIRST (written before reading the contribution's proofs; 2026-12-29 05:52 UTC by `date -u`)

Read so far: the assignment's summary of the claims, O = `offset-words/NOTES.md` §2, §3.4, §4, §5, §5.1, §6,
C4.37 §2.1 (`paired-heads`), C4.44 §3.1/§3.2 (`low-sampler`), readings R1, R2 on §4.

## The recorded steps, with quantifiers (O §4, §5.1; C4.37 §2.1)

Fixed p prime (large), R prime to p (R ≤ p^7 in O; ≤ p^(15/2) R1; ≤ p^9 R2 with A = 9), b = pR, word length n
(800; 1129 at A = 9; (A+1)t₀ + A + 10 growing). Digits units first, zero allowed, carries kept.

- S1 (counts). For every class a mod R^n: #{0 ≤ w < b^n : w ≡ a (R^n)} = p^n exactly; for every a mod R^(n+1):
  p^n/R + O(1) (in fact ⌊·⌋ or ⌈·⌉ of p^n/R, so |R·#W − p^n| < R; it may be 0 only if p^n < R).
- S2 (atom). For every class (ordinary or narrow), every position j < n, every value z ∈ [0, b): Pr_w(d_j(w) = z) =
  O(1/p) under the uniform law on the class, the constant absolute (depending on n only through fixed block sizes).
- S3 (repeat). For every class and every i < j < n: Pr(d_i = d_j) = O(1/p); summed over pairs, O(n²/p).
- S4 (offset). For a target C mod R^(n+1) and s < R: the first n letters w satisfy w ≡ C mod R^n, and the offset
  (digit n mod R) of the (n+1)-letter word is s iff w ≡ C − b^n s (mod R^(n+1)) (display (3)); the proportion of
  each s is R^(−1)(1 + O(R/p^n)). Given the offset, the prefix is uniform on that narrow class, and the last letter is
  uniform over the p letters of its bin, independently ("one independent narrow word").
- S5 (losses). Removing one letter from S changes H(S) by O(1/p) (atom bound × length). §5.1: for one narrow and one
  ordinary independent word, "requiring disjointness across them and avoidance of a further fixed set of at most n
  letters changes this by O(1/p)" — the probability of both internally distinct and in S, minus the same with
  cross-disjointness and avoidance, is O(n²/p) in absolute terms, NOT relative to the conditioned probability.

## What would refute or weaken a formal version

- A narrow class may be EMPTY when p^n < R (small n) — a test "count ≤ C·#W/p" is then vacuous or false; the
  recorded regime has p^n ≫ R, so harmless if Lean hypotheses force that, but the statement must not claim more.
- Atom bound at TOP positions of a narrow class: the class has p^n/R words but the top digits range over b values;
  the record needed the top-string domination with constant 3 and R ≤ p^8 (n = 800) or the three-tier rule
  n ≥ (A+1)³ + A. Any formal version with a fixed (k,t) must reproduce exactly the window inequalities; I expect
  (800, 80, 8) to need R ≤ p^(8) and to fail with t = 79 or at R = p^9.
- Representation slips: natural subtraction C − b^n·s truncating at 0 (the residue must be taken mod R^(n+1) first,
  or C + R^(n+1)·k − b^n s); the offset as digit n mod R versus the class index; most- versus least-significant
  digit order.
- A "Tests" predicate quantifying "every subset S of the event, #S·p ≤ C·#W" is equivalent to the event count
  bound (take S the event), so fine; but it bounds a COUNT against the whole class; probability = count/#W only
  when #W > 0.
- product_loss: the record's loss is absolute (on the product measure of the whole classes); dividing by
  #X′·#Y′ (conditioned) would be a different and false statement for small X′.

## Where I expect the formal statement to fall short

1. The density comparison (draws vs reference words, 3^(2n), λ^(−2n)) and the identification with the path process
   are not finite-count lemmas; these will be outside.
2. The windows: whether `fixed_windows` at (800, 8, 80) covers R ≤ p^8 (beyond the record's p^7 and R1's p^(15/2))
   with constants 1/4, and whether `growing_windows` matches k₀ = A+1, t₀ = (A+1)k₀ + A + 2, n = (A+1)t₀ + A + 10
   exactly (A = 9: 10, 111, 1129).
3. Whether the later uses (§5.1's "conditional probability at most 3/p" of the last letter, C4.37 §2.1's
   "top string ≤ 3/b^u") need the domination of a whole top string rather than atoms and pairs.
