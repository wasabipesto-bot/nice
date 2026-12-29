# FIRST.md, referee B, pull request 256 (written 2026-12-29 18:30 UTC, before reading the contributed argument)

Sources: C4.36 §§3.4, 4, 5, 5.1, 5.2, 6 (`offset-words/NOTES.md`), C4.44 §3.2 (`low-sampler/NOTES.md`),
EXPERIMENTS C4.51 to C4.53. Read of the contribution so far: the statement in NOTES.md lines 1 to 103 only.

## Objects, from the record (index of the notes: step i -> i+1, j = i - n; the record writes i+1 for this i+1's depth)

- **Draw.** Frozen history: j pairs (r lower pairs of the root, k frozen pairs of the two words), 2j letters
  nonzero, distinct, at most floor(p/2) in each bin (residue mod R). The two words carry fixed classes mod R^m
  (§3.4); at each word position the class and the lower letters fix the offset of the next letter. Continued
  draw (C4.51): for each of the next n+1 pairs, the square letter uniform among the spare letters of its bin
  (nonzero, unused so far, frozen letters included), then the cube letter, which sees the new square letter;
  no kill at the cap; mass one when floor(p/2) + 2(n+1) + 1 <= p. Expectations are conditional on the frozen
  history (per lower root), not the weighted nu.
- **Mask J.** Survival (cap: at most floor(p/2) uses of each bin, counting the frozen letters) through the first
  n new pairs, i.e. up to depth i = j + n; no test on the last pair (record §5: "J for survival through n").
- **Test.** Atoms v with weight w_v >= 0, sum w <= 1, letters d_vq (q < a), deadlines t_q. H_l = total weight
  of atoms all of whose letters are nonzero and absent from the first min(l, t_q) pairs. Centres: ordinary
  lambda_l^a, weighted w * prod_q lambda_min(l, t_q), lambda_l = 1 - 2l/b. delta_l = H_l - centre_l.
  **Z = delta_(i+1)(S_+) - delta_i(S_-)**, S_- after n new pairs, S_+ after n+1. D bounds |delta_j| at the
  frozen depth (the record: max over the whole family, bins and word classes included).
- **What the record's tests satisfy.** Each letter at a given position has probability O(1/p): ordinary words
  exactly 1/p in the right bin (M = 1), narrow words at most 3/p from the top-string bound (M = 3), a bin
  M = 1. That is a bound on the total weight of atoms sharing one coordinate value: a per-coordinate-value mass
  bound, M = O(1).

## The three estimates I expect, with constants

1. **Pathwise.** H drops by the weight of atoms alive at i with a coordinate of deadline > i equal to the new
   square or cube letter X, Y: at most 2aM/p (per coordinate q, per new letter, the atoms with d_vq = y weigh
   at most M/p). The centre drops by between 0 and 2a/b (lambda^a - lambda'^a <= a(lambda - lambda') needs
   0 <= lambda' <= lambda <= 1, i.e. 2(i+1) <= b). So -2aM/p <= Z <= 2a/b and |Z| <= 2a max(M, 1/R)/p
   <= 2a(M+1)/p. The +1 is needed: M = 0 (all atoms zero-weight or letter-0) with the ordinary centre,
   arity 1, R = 1 gives |Z| = 2/p.
2. **Mean.** E|Z| <= E[loss] + centre drop <= sum_v w_v sum_q [Pr(X = d_vq) + Pr(Y = d_vq)] + 2a/b
   <= a * 2 * 2*9^(n+1)/b + 2a/b = (2 + 4*9^(n+1)) a / b, from C4.53's single hit (needs the frozen
   hypotheses, 3(floor(p/2)+2(n+1)) <= 2p, R <= p^n). No mass bound, no balance, no word test.
   With one slot (2*9^(n+1) a + 2a) it should fail only if C4.53's bound is nearly tight, which it is not at
   small cases: I expect that mutant cannot fail on cases I reach.
3. **Masked drift.** |E[JZ]| <= E|Z| (|J| <= 1) <= C/b <= 10C(D + 1/p)/b when D >= 1/10. For D < 1/10:
   needs (5) and the tuple loss (C4.57, pull request 250), under Balanced, WordTests, Windows, a <= n,
   distinct letters in each atom, ordinary-centred deadlines > i. A small exact case cannot satisfy
   WordTests/Windows/Balanced with D < 1/10 and a nonvacuous constant; I expect that branch to be checkable
   only as an inequality that holds trivially (G is about 10^770 at n = 800, and at n = 1, 2 still large
   against b).

Further: E[Z^2] <= max|Z| * E|Z| <= PC/(pb); |delta_i - delta_j| <= n P / p by telescoping the n steps
j -> i, each with 2(l+1) <= b. These are the absolute inputs of §6: "the exponent before the last pair differs
from sigma t delta_j by O(t/p)" (earlier_block), "|tZ| = O(t/p)" (pathwise), "t^2 E[Z^2] + (t^2/p) E|Z|"
(second moment and mean); the signed first-order term uses the third bound.

## Where a formal statement may fall short

- The mask: through n new pairs vs through n+1; whether "survival" includes the frozen history (trivially
  true here, frozen legal).
- The mass hypothesis per atom instead of per coordinate value (would make |Z| unbounded by P/p).
- Index of depth, mask and deadlines (record i = notes i+1).
- Expectation per lower root (conditional, mass one) vs the weighted nu; D for one test vs the family.
- The small-D branch: entirely on pull request 250's `uniform_drift` and C4.57's hypotheses; an ordinary-centred
  test with a deadline <= i would drift with no loss (C4.52 (iii)).
- Equal offsets: square and cube in the same bin at the last pair (cube must avoid the square's letter).
