# PR 236, referee A: FIRST (written 2026-12-29 05:52 UTC, before opening any file of `continued-draw/`)

Sources read so far: O §2, §3.4, §5, §5.1, §6 (`offset-words/NOTES.md`); low-sampler §3.1-§3.2; the Lean
definitions of C4.47/C4.49 (`PathMass`, `Killed`, `RadixDraw`, `Choices`, `Readout`, `Equation`, `Offsets`,
`Shared`, `Both`); the head of `pr232/CHECK-A.md`.

## The recorded steps (target B step (1)), my own statement

1. **The continued draw Q.** From a retained prefix at depth j (legal: distinct nonzero letters; counts
   k_c ≤ ⌊p/2⌋), for l pairs: at pair t the square letter is uniform among the unused nonzero letters of the bin
   fixed by the word's class (density p/(m_c − k_c) against a uniform proposal among the p letters of that bin),
   then the cube letter likewise with the square already removed (two equal bins: one fewer). No killing. Needs
   m_c − k_c ≥ 1 at every step; O §3.4 claims "each bin initially has at least p − 1 − ⌊p/2⌋ choices", so for
   2l ≤ p − 1 − ⌊p/2⌋ there is always a choice. (O itself counts only the cap at the start; along the block the
   count may rise to ⌊p/2⌋ + 2l.)
2. **Identity with the killed draw.** K_l f = Q_l(J_l f), where J_l = 1 iff every one of the 2l new letters is
   accepted by the cap (count before it < ⌊p/2⌋, i.e. after it ≤ ⌊p/2⌋), started from a prefix passing the cap.
   More generally Q_(n+l)(J_n g) = K_n(Q_l g) (cut). Must hold for every payoff, with the starting mass, without
   division by a survival probability.
3. **Drop the last pair's survival.** For Re f ≥ 0: Re K_(n+1) f = Re Q_(n+1)(J_(n+1) f) ≤ Re Q_(n+1)(J_n f), since
   J_(n+1) ≤ J_n pointwise and Q is a positive kernel (requires Q ≥ 0: densities ≥ 0, true with natural
   subtraction as long as nonnegative reals).
4. **Adjacent difference (O §6).** At a fixed lower root, (2) at (i, h) minus (2) at (i−1, n) ≤ E Q[J_n·(F − G)],
   G a function of the first n pairs; with F = e^{σtδ_{H,i}(S_+)}, G = e^{σtδ_{H,i−1}(S_−)} this is
   J·e^{σtδ_{H,i−1}(S_−)}(e^{σtZ} − 1). Here h = n + 1 (low-sampler: h = n + 1; O: l = h, generally h ≥ n + 1? O
   writes "S_+ after all h", so only the last pair is dropped when h = n + 1; if h > n + 1 then the step drops the
   survival of pairs n+1..h, which is still an upper bound for Re ≥ 0).
5. **Density bound (O §5.1).** First n pairs of Q have density ≤ 3^{2n} relative to two independent ordinary
   words: each factor p/(m_c − k_c) ≤ 3 when m_c − k_c ≥ p/3.

## Where a formal statement may fall short (to test)

- Q defined with natural subtraction and total division: where m_c − k_c = 0 the rate is p/0 = 0 and the law loses
  mass; normalisation needs an explicit spare condition along the whole block, also on branches over the cap. Is the
  hypothesis ⌊p/2⌋ + 2h + 1 ≤ p enough (bin 0 has p − 1 letters: count ≤ ⌊p/2⌋ + 2h − 1 before the last letter, so
  spare ≥ p − 1 − ⌊p/2⌋ − 2h + 1 ≥ 1 iff ⌊p/2⌋ + 2h ≤ p − 1)? Check the exact boundary.
- Cap convention: must be the same as `factor` (k < ⌊p/2⌋ before adding) and `allowed` (cube count + [equal bins]
  < ⌊p/2⌋). J_n as "test after n pairs" vs "passed at every time": equal only because counts are monotone; check.
- The left side of `across`: is L (C4.49's `paid` at the long depth with n+1 steps) tied to ν_i for a general F, or
  only for F = 1? `drawn` at depth i has m − k = n + 1 steps, so `paid(long, n+1)` averaged over roots IS `drawn`
  at depth i — check the exact unfolding and the root ranges (p^(r+k−1) both).
- The density bound 3^{2n} relative to the reference words: likely only a per-letter rate ≤ 3, not a statement
  about two independent ordinary words. Also the recorded ranges: n = 800, n = 1129 at A = 9, growing n, with
  p large; 3(⌊p/2⌋ + 2h) ≤ 2p requires roughly 6h ≤ p/2, fine for large p but not for every p.
- Whether `exponential` gives Z for both signs (σ = ±1 absorbed into s ∈ ℂ or ℝ?), and whether A must be a
  function of the shared letters (δ_{H,i−1}(S_−) depends on S_− after n pairs at depth i−1: is the target value
  λ_{i−1} a constant, fine; but the δ uses the short depth's test, whose centre is i−1: the centre move of issue
  237 is about H's centre at depth j vs i−1, not here).
