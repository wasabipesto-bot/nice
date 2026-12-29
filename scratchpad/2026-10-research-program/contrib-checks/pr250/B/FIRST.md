# FIRST (referee B, pull request 250), written from the record and the statement section only

Sources read before this: C4.36 §4 to §6 (offset-words NOTES lines 290-520), C4.44 §2 notation and §3.2 (low-sampler
NOTES lines 142-312), EXPERIMENTS C4.51, C4.52, C4.53, C4.57, and the statement part (lines 1-99) of the notes.

## The objects, as I take them from the record

- b = pR, p and R positive, coprime. Letters 0..b-1; the bin of a letter is its residue mod R (p letters each).
  Zero is never available (S_0 omits zero).
- Draw (C4.51, continued, square-first): from a frozen legal history (r lower pairs + k frozen pairs, depth
  j = r + k, S = unused nonzero letters at j), n+1 new pairs; in each pair the square letter then the cube letter;
  the offset (bin) of each letter is forced by the word's class modulo R^m and its lower digits; the letter is
  uniform among the unused nonzero letters of that bin; no cap kill. J = survival of the cap rule through the first
  n new pairs (depth i = j + n).
- Test (C4.44 §2): finite atoms (ordered tuples of letters), nonnegative weights of sum <= 1, a deadline d_q per
  coordinate. Present at depth l iff nonzero and absent from the first min(l, d_q) pairs. H_l = weight of atoms with
  every coordinate present. Step i -> i+1 in the notes' index = step (i-1) -> i of the record.
- Loss at the last pair = H_i - H_{i+1} (pathwise >= 0: a tuple lost cannot return).
- Active coordinates: d_q > i (= ">= the longer depth" of C4.44 §3.2, consistent after the index shift).
  A = number of active coordinates (a per-test count: deadlines are per coordinate, not per atom).

## What I expect, before reading the proof

Per atom alive at j, per active coordinate x_q, per slot s in {square, cube} of the last pair:
- lower event: the 2n letters of the first n new pairs avoid the WHOLE tuple and slot s is x_q. It implies alive at
  i (also for coordinates with deadline inside the block) and lost at i+1.
- upper event: the first n pairs avoid x_q and slot s is x_q. Lost at i+1 implies alive at i and some active letter
  hit at the last pair, and an active letter must have been absent until i.
- C4.57 (`estimate_five`, |F| <= n, z in S cap F) gives both events probability (bu)^(-1)(1 +- K_n(D+1/p)). Arity
  <= n is what lets F = whole tuple. Distinct letters inside an atom make the 2A events distinct and the square and
  cube cannot both be one letter, so only pairs (slot 1, q), (slot 2, q') with q != q' intersect: A(A-1) pairs,
  each <= 4*9^(n+1)/b^2 by C4.53. Bonferroni on the lower side, union bound on the upper side.
- Hence |E[H_i - H_{i+1}] - (2A/(bu)) H_j| <= 2A K_n (D+1/p) H_j/(bu) + 4 A(A-1) 9^(n+1) H_j / b^2, and with
  H_j <= 1 the claimed E (4A^2 in place of 4A(A-1): room). Leading term 2A H_j/(b u) = record's 2k' H_j/(b lambda_j)
  when u = lambda_j. Coordinates with deadline <= i are frozen across the step, so they need no freshness: an expired
  letter already used later in the history is simply not available, which only helps avoidance.
- Centred: Z = delta_{i+1} - delta_i, E[Z] = -E[loss] + (c_i - c_{i+1}); by C4.52 (`correction`) with a = A moving
  factors (weighted centre), c_i - c_{i+1} in [M c_j - B_0, M c_j], B_0 = 4wA(a-1)(n+1)/b^2. So
  E Z + M delta_j in [-E - B_0, E]. For the ordinary centre lambda_l^a all a factors move, so the identity needs
  A = a: every deadline > i (the C4.52 caveat). J: under Balanced no cap can intervene, so J = 1 a.s. and
  |E[JZ]| <= E + B_0 + M D. Uniform form: 2A/u <= 8n/3 <= 3n, 1/b <= D + 1/p, w <= 1, a <= n give
  C_n = 3n(K_n+1) + 4n^2(9^(n+1) + n + 1). At n = 800 I expect C_800 dominated by 4*800^2*9^801, about 10^770.7.

## What would refute it / where I expect weakness

- A counting deadlines >= i (not > i): a coordinate with d_q = i is frozen across the step; counting it overstates
  the loss by 2/(bu) per such coordinate. A case with such a coordinate and small D refutes the mutant.
- A repeated letter inside an atom (excluded by hypothesis), arity > n (F too big for C4.57).
- Ordinary centre with a deadline <= i: drift of order (a-A)/b with no compensating loss (refutes without the
  hypothesis, if a size can be reached where the bound has less than order-1/b room).
- Whether "J" in `uniform_drift` is the record's J (survival through n pairs) and whether `unmask` really removes it.
- Whether u, D in Balanced, WordTests and |delta_j| <= D are one and the same D (the record's D = max over all tests).
- Sizes: content only when K_n(D+1/p) < 1 and b > 9^(n+1): D + 1/p below about 10^(-486) at n = 800; the uniform
  coefficient about 10^770.7 is dominated by the double-hit term, which wastes a factor b.

## Exact cases I can reach

- R = 1 (one bin, spare count after t draws = |S| - t, path weight depends only on the tracked letters): exact DP
  for any p, so all hypotheses (Balanced, WordTests, Windows) can hold, n = 1, 2, 3, p up to 10^5 and beyond.
- R > 1: full enumeration of all paths for small p (outside 20T <= 3p, so the theorem claims nothing there; the
  sandwich and the exact loss identity are tested there). Windows with R > 1 first possible at n = 3 (l = 1, t = 2,
  R^3 <= p) with p >= 54 from Balanced: 8 letters of about 50 choices each, out of reach by full enumeration.
- Composite R (4, 6), equal final offsets, A = 0, already lost tuples, deadline strictly inside the block, both
  slots on different active letters: in the small full enumerations.
