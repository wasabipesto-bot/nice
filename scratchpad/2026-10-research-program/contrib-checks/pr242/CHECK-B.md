# Pull request 242 (`fine-density`), referee B

Method B: objects rebuilt from the recorded definitions (C4.47 `shift`, `digit`, `path`, `turn`, `fresh`, `legal`,
`used`, `spare`, `odds`/`charge`/`draw`; `offset`, `available` of `bin-signs`; C4.51 `rate`, `under`, `room`, `run`,
`density`, `mask`; C4.49 `roll`) in a program of my own (`B/b242.py`, exact fractions, standard library), both sides of
each named statement evaluated on small cases by full enumeration of all p^t proposal paths, mutants that must fail.
`B/FIRST.md` was written before the proofs were read. Lean not compiled by me; the three modules were read in full
as statements. Rule-5 scan of the three files: no hit (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: 0).

## Verdict

**PROVED AS STATED, at the level of statements (given a clean compile and that 236 stands).** No error, no
counterexample, no difference between a Lean statement and the notes' account found. Every named statement held on
every case I could reach; every mutant that can fail did fail where predicted. Two remarks qualify how it may be
used (neither is an error of the contribution):

1. **`Balanced` is supplied by the record, but only in the form of C4.36 §5.1's case split, not as a smallness
   estimate.** The record's D (§5) is max over the whole test family of |δ_{H,j}(S)|, and the family contains the
   length-one bin tests (§4 item 1, a = 1, H(S) = |S ∩ bin|/p, S with zero deleted). So |#spare_c/p − λ_j| ≤ D for
   every c is a definitional consequence of the record's D at the starting pair depth j, with u = λ_j = 1 − 2j/b
   (3/4 ≤ λ_j ≤ 1 is recorded in §5), and D ≤ 1/10 is the record's case "D < 1/10" (the other case is §5.1's middle
   bound). 20t ≤ 3p, t = 2h, is the explicit form of "for sufficiently large p". Formally, this derivation still
   needs the test family indexed in Lean (none of 234, 236, 242 does it); nothing beyond that is missing.
2. **The constant is exp(O(n)) and astronomically loose; the record does not need it below 1.** At n = 800
   (t = 1602) the relative error is below 1 only if D + t/p < 10^(−282.7) (so p > 10^285.9); at n = 1129,
   D + t/p < 10^(−398.6). No recorded estimate gives a bin discrepancy that small (§6.2 gives D = O(d/p) only at the
   initial depths d ≤ p^(2/5); later D is controlled only through the potential, typically of order
   (log p)/p^(1/4)). This is no gap: §5.1 and (4) state O(D + 1/p) with an n-dependent constant, and the third
   reading of C4.44 (`pr220/CHECK-C.md` (b)) allows exp(O(n)) and lists (3/2)^(2n) among the factors; here
   4((3/2)^t − 1)(D + t/p) ≤ 4t(3/2)^t (D + 1/p) = exp(O(n))(D + 1/p). The true worst case at the thresholds grows
   like e^(0.266 t), far below (3/2)^t = e^(0.405 t) (table in (c)).

## (a) Statement audit (against C4.36 §5, §5.1 and C4.51)

| Lean name | Statement (ordinary mathematics) | Recorded text it replaces |
|---|---|---|
| `Balanced d j t u D` | d legal through j; 3/4 ≤ u ≤ 1; D ≤ 1/10; 20t ≤ 3p; ∀c, \|#spare_c(j)/p − u\| ≤ D | §5: "a retained prefix at j … D = max_H \|δ_{H,j}(S)\|", case D < 1/10 of §5.1, λ_j ∈ [3/4, 1], "p sufficiently large" |
| `move` | Balanced passes to any path agreeing through j | (bookkeeping: freeze) |
| `error_nonneg` | 0 ≤ D | — |
| `used_mono` | q_c(j) ≤ q_c(j+i) | — |
| `quota` | available_c − q_c(a), natural subtraction | the nominal spare count m_c − k_c |
| `fraction` | ∀i ≤ t, ∀c, every path extending d: quota/p ≥ 1/2 and \|quota/p − u\| ≤ D + t/p | §5.1 "remaining bin size in p(λ_j ± D) + [−2n, 0]" |
| `half` | p ≤ 2·quota | §5.1 "every bin has at least (λ_j − D)p letters left" |
| `no_cap` | under d (j+i) for every i ≤ t, every extension | §5.1 "no cap can intervene in the h pairs" |
| `ample` | room d j t (C4.51's room) | C4.51 `normalized` hypothesis |
| `err`, `err_succ` | E_i(a) = 4((3/2)^i − 1)a; E_{i+1} = (3/2)E_i + 2a | — |
| `small` | D + t/p ≤ 1/4 | — |
| `scaled_rate` | on a fresh letter at j+i (i ≤ t): \|u·rate − 1\| ≤ 2(D + t/p) | §5.1 "each of the 2n factors equals p divided by a remaining bin size" |
| `telescope` | \|x−1\| ≤ E_i, \|y−1\| ≤ 2a, a ≤ 1/4 ⟹ \|xy−1\| ≤ E_{i+1} | — |
| `on_legal`, `off_legal`, `relative` | ∀i ≤ t: \|u^i L_i − I_i\| ≤ E_i(D + t/p)·I_i, L_i = ∏_{a<i} rate, I_i = [legal through j+i] | §5.1 "density … λ_j^(−2n)(1 + O(D + 1/p)) … on other words the density is zero" |
| `average`, `weighted` | averaging and payoff weighting preserve the two-sided bound | — |
| `partialWeight`, `advance` | partial product = 240's `likelihood`; after a turn it gains exactly the pair `density` | C4.51 `ordered` |
| `restrict` | I·f at the endpoint | "successful distinct words" |
| `progress`, `transfer` | f ≥ 0 real, M = roll(I·f): \|u^(2l)·Re run(f) − M\| ≤ E_{2l}(D + 2l/p)·M | the integrated density statement of §5.1 |
| `certain` | p ⊥ R: run(1) = 1 | C4.51 `normalized` |
| `unmask_aux`, `unmask` | run(mask at pair cut k+n, f) = run(f), n ≤ l, f complex | §5 "take the draws without killing unless the indicator is inserted", J ≡ 1 |
| `unrestricted` | C4.47 killed `draw` = `run` | "no cap can intervene" |

`run`, `rate`, `under`, `room`, `mask`, `density`, `at_stop`, `normalized`, `growth` are imported from `Lumen.Continue`
(`import Across`), `roll` from `Lumen.Adjacent`, `spare`, `fresh`, `legal`, `used`, `freeze`, `remaining` from
`Lumen.Law`; the only new definitions are `Balanced`, `quota`, `err`, `partialWeight`, `restrict`. Nothing is copied.
The theorem count is 23 (7 + 7 + 9), as the notes say. u is a free parameter: the record's target u = λ_j is the
application's choice, not part of `Balanced` (correct as the notes say "usually λ_j").

## (b) The bins

- `quota` with natural subtraction equals the directly counted spare set (my program counts the fresh letters of
  each bin by filtering, independently of `available − used`): C1 gives spares (14, 14, 15) = (15−1, 16−2, 16−1).
- **Bin of residue 0 (p − 1 letters):** C1, C5, C9 and R = 1 (C3) put new letters in bin 0; all statements hold, and
  the mutant "zero not deleted" (p letters in bin 0) gives run(1) = 13/15 in C1: `certain` fails, as it must. In C7
  (words in bin 1) that mutant has no effect, as expected.
- `used_mono`, `growth` (at most one use a letter): checked on every prefix of every path (counts below).
- `fraction`, `half`, `no_cap` hold on every prefix of every proposal path, legal or illegal (nominal counts include
  repeated letters and zero), in every balanced case; also on all 729 bin sequences at p = 40, t = 6 with
  u = 3/4, D = 1/10, 20t = 3p (all three at equality), including the notes' equality case: bin 1 starts at 14 uses,
  six more reach 20 = ⌊40/2⌋, and `under` (≤ ⌊p/2⌋) still holds. Odd p: C2 (p = 27), C6 (p = 17).
- `small` uses D ≤ 1/10 and 20t ≤ 3p (sum exactly 1/4); `move`: bookkeeping, sound.
- **Which thresholds each statement needs** (from the proofs, confirmed by mutants): the lower half of `fraction`
  uses all three (3/4 − 1/10 − 3/20 = 1/2 exactly); the upper half uses none; `half`, `no_cap`, `ample`,
  `scaled_rate`, `on_legal`, `relative`, `transfer`, `unmask`, `unrestricted`, `certain` inherit all three;
  `small` and `telescope` need D ≤ 1/10 and 20t ≤ 3p only. Mutant 20t ≤ 4p (p = 40, t = 8): the cap is crossed on 20
  bin-sequence prefixes (14 + 8 = 22 > 20). Mutant D ≤ 1/5 (p = 40, t = 6, a bin at 22 spares): cap crossed on 494
  prefixes; and `relative` itself fails from t = 9 (R = 1, p = 60: worst 53.07 > E = 52.42).

## (c) The pointwise ratio

y = u·p/quota with the count taken before the letter (`rate d (j+i)` reads `used d (j+i)`), and for the cube the
square is already in the history (C4.51 `ordered`). Square and cube in one bin: C1 (bin 0), C6b (bin 5), C7 (bin 1),
R = 1. Mutants: count after the letter gives run(1) = 7/6 (C1), 13/12 (C7); cube counted without the square gives
13/14 (C1), 25/26 (C7); both break `certain` and the identity with the killed draw. The transfer bound itself still
holds under these two mutants at t = 2 (it has room); they are caught by normalisation, not by the bound.

`err_succ` and E_i = 4((3/2)^i − 1)η: (3/2)E_i + 2η = 4(3/2)^(i+1)η − 6η + 2η = E_{i+1}, E_0 = 0. Sound.
`off_legal`: an illegal extension of a legal prefix contains a first illegal letter (zero or repeat), whose rate is
0; checked on every path, including the first new letter illegal and a cube illegal after a legal square
(C1: 30 first-zero, 44 first-repeat paths; L_i ≠ 0 off legal: 0 cases). `relative` at every i ≤ t, including
i = 2 inside t = 4 (C2). **Room** (max over legal prefixes of |u^i L_i − 1| / E_i):

| case | (p, R, t) | u, D | worst \|u^t L_t − 1\| | E_t | ratio (all i) |
|---|---|---|---|---|---|
| C1 | (16, 3, 2) | 11/12, 1/24 | 0.1819 | 0.8333 | 0.218 |
| C7 | (40, 3, 2) | 3/4, 1/10 | 0.3846 | 0.75 | 0.513 |
| C9 | (100, 1, 2) | 3/4, 1/100 | 0.0413 | 0.15 | 0.275 |
| C2 | (27, 4, 4) | 22/27, 1/27 | 0.6309 | 3.009 | 0.210 |
| B1 | (40, 3, 6), all equal | 3/4, 1/10 | 3.398 | 10.39 | 0.327 |
| B4 | (80, 1, 12) | 3/4, 1/10 | 21.02 | 128.7 | 0.163 |
| B4 | (400, 1, 60) | 3/4, 1/10 | 8.73e6 | 3.68e10 | 2.4e-4 |

Mutant constant 4 → 2 fails at C7 (actual digit process): at i = 1, |y − 1| = (3/4 − 26/40)/(26/40) = 2/13 >
2·(1/2)·(3/20) = 3/20; pointwise on 1690 prefixes; transfer fails for the constant payoff and for all 650 legal
single-endpoint events. Mutant (3/2)^t → 1 + t cannot fail for t ≤ 3 ((1+t) ≥ (3/2)^t there); it fails from t = 12
(R = 1, p = 80: 21.02 > 12), and through a point-mass payoff (P = L/p^t, M = 1/p^t) the transfer fails with it.

## (d) The transfer

`average` (two linear inequalities preserved by averaging), `weighted`, `advance` (a turn at pair k freezes the
first 2r + 2k letters, so earlier rates are unchanged and the two new factors are exactly `density x v k`), `progress`
(induction on the remaining pairs with the partial product outside), `transfer`: hypotheses k + l ≤ m,
Balanced (path x w) (2r + 2k) (2l) u D, f real ≥ 0. P(f) = Re run(↑f); M = roll(restrict x (2r+2k+2l) f) l k w, an
average over the p^(2l) proposals of I·f, not divided by anything; M = 0 is allowed; no coprimality. Checked by full
enumeration for the constant payoff, a weighted payoff 1 + Σ (i+1)z_i, every prescribed final square letter (one
event each), every prescribed final pair (double hits, rare), and payoffs of proposal mass zero (supported on
illegal endpoints: P = 0 exactly in every case; events with M = 0 never have P ≠ 0): no violation in any balanced
case. Non-coprime C10 (p = 16, R = 2, m − k = 2, proposals not injective): run(1) = 12/13, the transfer still holds,
consistent with `certain` needing p ⊥ R. `certain`: run(1) = 1 in every coprime case.

`unmask`: C4.51's `mask` (cap test `under` at 2r + 2(k+n)), any n ≤ l, any complex f; every leaf passes at every cut
(0 failures). `unrestricted`: C4.47's killed `draw` (rate p/(m_c − q) only while q < ⌊p/2⌋) equals `run`; checked leaf
by leaf (killed product = free product on every leaf). This is exactly §5.1's "no cap can intervene", with J ≡ 1, for
every payoff, under an explicit room condition in place of "p sufficiently large". Unbalanced start C8 (p = 16, bin 1
at 9 spares, D = 7/24): the cap is crossed on every path, the killed draw has mass 0 while run(1) = 1, and the mask at
the end cut removes everything: `no_cap`, `unrestricted`, `unmask` would be false there, so the hypothesis is needed.

## (e) Against the record

- **What it is.** §5.1's density sentence, both bounds, on legal endpoints, zero elsewhere: `relative` at i = 2n
  gives u^(2n) L_{2n} ∈ [1 − E, 1 + E], E = 4((3/2)^(2n) − 1)(D + t/p), with t the budget (t = 2(n+1) allowed).
  The integrated form is `transfer` at l = n. Reference law: the proposal average `roll` = two independent uniform
  ordinary words (the terminal words of the proposals at positions k, …, k+l−1 are w + R^m p^k X, X uniform in
  [0, p^l), so the l new digits of each word form a uniform word of the class mod R^l), restricted to legal
  endpoints by I: the record's "two independent ordinary words … on successful distinct words".
- **Payoff of the first n pairs inside a run of n + 1 pairs:** `transfer` is stated for the whole block; P_{n+1}(f ∘
  first n pairs) = P_n(f) needs C4.51 `separate` + `normalized` (room from `ample`, coprimality). Not stated here;
  available from 236. A one-line composition, not a gap in what is claimed.
- **Size:** at n = 800 the error is below 1 only for D + 1602/p < 10^(−282.7); at n = 1129, 10^(−398.6). The record
  has no bin discrepancy that small at the starting depth (see the verdict). Consistent with the third reading of
  C4.44: the constant is exp(O(n)) (here 4(3/2)^(2n+2)), it enters K ≥ C_n of §6.1 and so only the threshold on p.
- **Not given:** the size of M (ordinary and narrow tests of C4.50, the offset proportion (3), disjointness across
  the two words, avoidance of ≤ n letters: the product loss of 234); the last letter and (5) (conditional
  probability (pλ_j)^(−1)(1 + O(D + 1/p)) of the final letter, also for the cube in the square's bin); the double hit;
  §5.2; the Taylor step; the bound on T; the indexed derivation of `Balanced`.
- **Pull request 240:** `partialWeight d j i` is, symbol for symbol, `Lumen.Hits.likelihood d j t =
  ∏_{i<t} Continue.rate d (j+i) (d (j+i))` (compile report 29d). 242 does not import 240 (its own `progress` replaces
  240's `endpoint`). Together: 242's two-sided fine bound supersedes 240's coarse 3^t for any payoff, so 240's hit
  events can be carried by `transfer` with relative error E; what neither gives is M for those events (claimed in
  issue 243). The pair adds no density statement beyond 242 alone.

## (f) What is delivered of target B step (1), and what is left (order of a formalisation)

Delivered (given 236, 228, 232 standing and a clean compile): the density of the continued draw relative to the
proposal on legal endpoints with both bounds, under `Balanced`; no cap through the block; killed draw = continued
draw; masks droppable. Left, in order: (1) the indexed test family and the derivation of `Balanced` from the record's
D (definitional once indexed); (2) M for the events of (5): offset mass via C4.50 (`offset_mass`, `fibres`), test
values λ^(2n) + O(D), product loss via 234's `product_loss`; (3) the last letter and (5), the double hit; (4) §5.2;
(5) the Taylor step and the bound on T of C4.52.

## (g) The claim's rules (issue 241)

Actual spare counts with zero deleted: met. λ in [3/4, 1]: met (u free in that range). D ≤ 1/10: met. Explicit linear
room 20t ≤ 3p: met. No cap can intervene: met (`no_cap`, on every extension). Illegal extensions have zero
likelihood: met (`off_legal`). Error at most exponential in t times D + 1/p, multiplying the event mass: met, since
D + t/p ≤ t(D + 1/p) for t ≥ 1, so the error is ≤ 4t(3/2)^t(D + 1/p)·M; D + t/p is not literally "D + 1/p" but the
factor t is absorbed by the exponential. Exact-fraction checks on legal and illegal paths with repeated offsets: met
by `check.py` (with the limits in (i)). Missing interface: not applicable (the transfer did not fail).

## (h) My own programs (`B/b242.py`; outputs `B/small.jsonl`, `B/bins.jsonl`, `B/big.jsonl`)

Full enumeration of the recorded digit-word process (words in Z/b^m, proposals b^k R^(m−k) a, path letters read
from the words after each turn, rates from first principles, killed odds, proposal average): C1 (16, 3, t = 2,
history 3,1,2,4, roots 0: bin 0, shared bin); C5, C5b (nonzero frozen prefix, k = 1, two choices of high digits);
C3 (R = 1, p = 14); C6, C6b (R = 6, p = 17); C7, C7b (p = 40, u = 3/4, D = 1/10 at equality, low bin shared and
bins 0, 2); C9 (R = 1, p = 100); C10 (non-coprime); C8 (legal, not balanced); C2 (27, 4, t = 4, composite R).
Bin-sequence level (all sequences; nominal counts are determined by the sequence on every path, legal or not, and
L_i on legal paths too): B1 (40, 3, 6, all thresholds at equality), B2/B3 (threshold mutants), B4/B5 (R = 1,
20t = 3p, t up to 60). Results: zero violations of `fraction`, `half`, `no_cap`, `off_legal`, `relative`,
`transfer` (every payoff), `certain`, `unmask`, `unrestricted` in every balanced case. Mutants, each failing where
reachable: zero not deleted (C1: run(1) = 13/15); count after the letter (7/6, 13/12); cube without the square
(13/14, 25/26); u^t dropped (C7, C9: transfer fails for the constant, weighted and prescribed-letter payoffs);
constant 2 (C7); 1 + t (t ≥ 12); 20t ≤ 4p (cap); D ≤ 1/5 (cap; `relative` from t = 9). **Error multiplied by Q(f)
instead of M cannot fail:** Q(f) ≥ Q(I f) = M for f ≥ 0, so it is implied by `transfer`. The stronger misreading
with M replaced by Q(f) on both sides (dropping I) fails at once (payoffs on illegal endpoints: P = 0, Q(f) > 0).

## (i) The contributed `check.py` (read, not run)

It tests: for every bin sequence, the falling-factorial identity and the pointwise bound along fresh letters, with
2·min(spare left) ≥ p (this is the nominal count, so it also covers illegal paths' counts); and, for two rows, all
ordinary-word endpoints from roots 0 (`(x + R^l a) mod b^l`, the same set as the recorded proposals with m = l, k = 0),
classifying the first illegal letter, and the transfer for four payoffs. Limits: P is computed from the closed form
1/∏ spare, never from the recursive `run` or `rate` with natural subtraction; `bool(prod(factors)) == legal` is close
to tautological; the transfer check is the pointwise bound times f ≥ 0; no event of mass zero, no unbalanced start,
no mutant, no frozen prefix (k = 0 only), no R = 1, no check of `under` itself, no killed draw, no mask; the third row
checks bin sequences only. u = 1 − |history|/(pR) ties u to λ_j correctly. **Numbers:** row 1 (182, 30, 44)
reproduced exactly by my enumeration (C1); row 3: my B1 has the same spares (31, 26, 32), u = 3/4, D = 1/10, and
all 729 sequences pass; row 2 (188340, 39832, 303269 at (27, 4, 4)) reproduced exactly by my C2 (531441 paths;
no violation of any statement; run(1) = 1, killed draw = run, all three cuts unmasked; 108 final-square and 11664
final-pair events, 4182 of them of proposal mass zero, all with P = 0).

## (j) The record

May state (given a clean compile and that 236 stands): *C4.53-type entry: in Lean (`Lumen.Fine`, pull request 242),
for a legal starting history at pair depth j whose spare fraction in every bin modulo R (zero deleted) is within D of
u, with 3/4 ≤ u ≤ 1, D ≤ 1/10 and 20t ≤ 3p for a block of t = 2l letters (the hypothesis `Balanced`), no bin
reaches its cap through the block on any extension, the killed draw equals the continued draw of C4.51 and masks at
any pair cut may be dropped; on every path |u^i L_i − I_i| ≤ 4((3/2)^i − 1)(D + t/p)·I_i for i ≤ t; and for every
nonnegative payoff |u^t P(f) − Q(I f)| ≤ 4((3/2)^t − 1)(D + t/p)·Q(I f), Q the independent proposal average (two
ordinary words). With u = λ_j and D the record's discrepancy, `Balanced` is C4.36 §5.1's case D < 1/10 for p large;
the derivation from an indexed test family is not formalised. The constant is exp(O(n)).* Must not state: that the
record's bin discrepancy is derived or small, the size of M, (4), (5), the double hit, §5.2, the bound on T, (6),
the chain, conjecture 4.

## Not checked

The compile (Lean not compiled by me). After my verdicts were written I read `compile-2026-12-29e/REPORT.md`: all
three modules exit 0 with warnings as errors, 23 theorems on the three standard axioms, scan clean, and its printed
statements of `Balanced`, `progress`, `transfer`, `certain`, `unmask` agree with my reading in (a); no difference. The actual digit process at p = 40, t = 6 (4·10^9 paths): bin-sequence level
only. Hypothesis u ≥ 3/4 by a mutant. Any payoff other than those listed. The record's §6 use of (4) beyond the
consistency remark.

## Rule notes

The first busy-count call on the M4 also created my folder and copied the script in the same command; every start
was preceded by a busy count in a call of its own (counts 1, 1, 1). One syntax check on ivory (`ast.parse`, under
`timeout 20`, `nice -n 19`). No other slip known to me.
