# Check A of pull request 228 (`contrib/lumen/projected-draw/`, claim 227), written 2026-12-29 00:03 UTC

Referee A. Read: `NOTES.md` (221 lines), all twelve Lean modules (1,016 lines) in full, `check.py` (read, not run),
and the imported definitions they rest on (`bin-signs/`: `Offsets`, `Bridge`, `Timed`, `Weights`, `Deadlines`,
`Transfer`, `Letters`, `Mixture`; `line-energy/`: `Projection`, `Original`; `offset-words/Lifts`). Recorded texts
set beside them: O = `offset-words/NOTES.md` §2, §3.2 to §3.4, §5 to §7; C4.37 = `paired-heads/NOTES.md` §2.1;
C4.44 = `low-sampler/NOTES.md` §2, the notation before §3, §3, §3.1, §3.2; EXPERIMENTS C4.45, C4.46.
**Lean not compiled by me.** `FIRST.md` was written before any proof or Lean body was read.

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded text it replaces, on the sentences of O §3.4 listed
under (j). Two points the record must carry (neither a defect of the pull request, both disclosed in its notes as
"not covered"): **(d)** O's last sentence of §3.4 ("use this latter probability law [drawn to the end without
killing] with the survival indicator"), which O §5 to §7 and C4.44 §3.2 then use with a PARTIAL survival
indicator J, is not in Lean; the passage is a few written lines (below) and stays a listed step of target B;
**(c′)** that D_l is "the" record's draw (each letter uniform among the spare letters of the indicated bin) is
the composition of one-step Lean lemmas (`full_bin`, `distinct`, `probability`, `order`, `indicated`) by a
written induction, not a single Lean theorem. One observation: the order "square before cube" is immaterial
to the law of the killed draw (proved below, confirmed by a mutant that cannot fail).

## (a) The statement audit (each re-derived from the Lean source, set beside O)

Notation: b = pR; `rep p R i c e y` = R^i·(c·y^e mod p^i); `words p R r m c y` = the two quotients
⌊rep(e)/b^r⌋ in Z/b^m, e = 2, 3; `low` = the first r pairs of digits of rep mod b^r; `digits`/`path`: position 2q
is the square's digit q, 2q + 1 the cube's, units first, zeros kept; `paired p R ∅ x y` = `score` with U = {0}:
zero unless both strings are injective, avoid 0 and are disjoint; else ∏_c weight(available c, count c), weight
(p, m, k) = p^k/(m)_k for k ≤ ⌊p/2⌋ and 0 above, available = p − 1 on bin 0 and p elsewhere, bin = digit mod R.

- `observed p R r m c a₀ F` = (1/p^(i−1)) Σ_{t<p^(i−1)} M_i(path(y))·F(x, v), y = a₀ + p t, i = r + m. Against
  O §2's ν_i f: the same root law (y ≡ a₀ mod p, uniform mod p^i: the p^(i−1) integers a₀ + pt are one per
  class even when a₀ ≥ p), the same CRT words for ANY c with R^i c ≡ 1 mod p^i (rep depends on c mod p^i only),
  the same weight on all i pairs (equal to C4.46's audited `paired`), the same reading. F is any complex
  function of (first r pairs, the two m-digit words), i.e. of the whole digit path. **Same object.**
- `drawn p R r m k c a₀ F` = (1/p^(j−1)) Σ_{t<p^(j−1)} M_j(path(y))·D_{l}F, y = a₀ + pt, j = r + k, l = m − k,
  the path computed from the depth-i words of this integer y with c. `lower_root`/`prefix_mass`: M_j equals
  `paired` of the depth-j root with inverse R^(m−k)·c (`shorter`: R^j·R^l c ≡ 1 mod p^j) and empty upper part.
  Re-derived: rep_i(y) ≡ y^e mod p^j and ≡ 0 mod R^j, as is rep_j(y) < b^j; hence rep_i(y) mod b^j = rep_j(y)
  for every integer y (`truncate`). **ν_j is the weight of the root at depth j with inverse R^l c. Same object.**
- On what F may depend (O: "ν_j on an expression depending on the lower root"): in Lean on the digit path
  only. This is enough for every recorded use, and in fact loses nothing: for y prime to p the first j pairs
  determine y mod p^j (V₂ ≡ y², V₃ ≡ y³ mod p^j, y ≡ y³·(y²)^(−1)), so any function of the lower root is a
  function of the prefix. C4.44's "deadlines evaluated on that path, including any given earlier prefix" are
  functions of the digits (`leftAt` reads x and v). (Re-derived.)
- `gap` = observed − drawn. `identify_draw` (hypotheses: p, R ≠ 0; gcd(p, R) = 1; R^(r+m)c ≡ 1 mod p^(r+m);
  k ≤ m; 1 ≤ r + k; any a₀, any F): (1/p^(i−1)) Σ_t (1/p^(2l)) Σ_{a₂,a₃<p^l} M_i(x, v′)·F(x, v′) = drawn, with
  v′ = v + (b^k R^l a₂, b^k R^l a₃) in Z/b^m (`step`, `Draw` = Fin p^l × Fin p^l: two independent offsets),
  weight and payoff both on v′. This is the exact part of (2): "projected law = ν_j E_draw". The O(ε_i) part is
  `fixed_gap`/`timed_gap` + C4.46. No primality of p, no condition on a₀ (a₀ ≡ 0 mod p allowed), composite R
  allowed. k = 0 (l = m, j = r) and k = m (l = 0: D₀F = F and `drawn` = `observed`) are inside; the measure on
  paths depends on (j, l) only, not on the split r/k (both sides are functions of the full path), so the record's
  split at j = i − l is covered for every 0 ≤ l ≤ m. j ≥ 1 is needed for Fin p^(j−1) and holds in every recorded
  use (j ≥ d − h). Hypotheses present in Lean and not in the record: none for `identify_draw`; for the rates
  p prime ≥ 5, a₀ prime to p, a₀ < p, 0 ∉ U, all in the notes (the record has a₀ = 2, p large).
- `mass d n` = [first n letters nonzero, each new] · ∏_c weight(available c, used c) (zero-based path).
  `odds d n x` = 0 if x = 0 or x among the first n letters, else factor(available, used) with factor(m, k) =
  p/(m − k) if k < ⌊p/2⌋ and 0 otherwise. `next_mass`: mass(d, n+1) = mass(d, n)·odds(d, n, d_n) for every
  path and n (also when mass(d, n) = 0). Re-derived from weight(k+1) = weight(k)·factor(k) (`factor_eq`):
  p^(k+1)/(m)_(k+1) = p^k/(m)_k · p/(m − k) when k + 1 ≤ ⌊p/2⌋; 0 = · 0 otherwise. `complete`: the mass of the
  full path = `paired` on (x, high v). All as stated.

## (b) The redraw and the lower root (re-derived)

`step`/`redraw` add b^k R^(m−k)·a mod b^m to each word independently: the subgroup T = b^(m−l)R^l Z/b^m of O
§3.2, each element once as a < p^l (`period`; b^m/(b^k R^l) = p^l); identical to C4.45's `Lumen.Energy.redraw`
(the proof of `identify_draw` passes between them by `expect_product`). Elimination of the lift: if y ≡ x mod
p^j then rep_i(y) ≡ rep_i(x) mod p^j (both ≡ y^e) and mod R^i (both ≡ 0), so mod p^j R^i = b^r·(b^k R^l)
(`class_mod`); integer congruence, so carries are included; the low r digits agree and the quotients by b^r agree
mod b^k R^l, i.e. differ by an element of T in each coordinate separately (`coset`); the uniform average over
T × T is translation invariant (`forget`); the root index t < p^(i−1) splits as t₁ + p^(j−1)t₂ with y ≡ a₀ + pt₁
mod p^j (`drop_lifts`, needs j ≥ 1). Only gcd(p, R) = 1 is used: composite R is covered. Nothing is assumed about
the joint law of the two words before the redraw. Sound.

## (c) The draw, letter by letter (re-derived; the bodies read)

- Bin: `here`: digit k of w + b^k R^(m−k) a is (⌊w/b^k⌋ + R^(m−k) a) mod b (no carry into position k).
  For k < m it is ≡ digit_k(w) mod R (`same_bin`), and a ↦ it is injective on a < p (cancel R^(m−k), a unit mod
  p: `distinct`), so its image is the whole bin of p letters (`full_bin`, `size_bin`). `indicated`: that bin is
  exactly {d : R^(j+1) | P + b^j d}, P the exposed integer u + b^r(w mod b^k), under the invariant R^i | u + b^r w
  (`fits`, kept by `start`, `advance`). O's class condition v + b^j C ≡ 0 mod R^(j+l) reduces to this at the next
  letter (C is determined mod R^l by v/R^j + p^j C ≡ 0, p a unit mod R; `suffix` is the statement for the whole
  suffix). My program derives each bin the other way, from C and the letters already drawn, and agrees (h).
- Equal completions: `peel` writes a_e = a + pA, b^k R^(m−k)(a + pA) = b^k R^(m−k)a + b^(k+1)R^(m−k−1)A, so the
  level-k redraw is the average over (a, b) ∈ [0,p)² of the level-(k+1) redraw at `turn w k a b`; the two
  coordinates stay independent. `last`: l = 0 fixes both words. Sound.
- Weights: `remaining`: on a legal history the spare letters of bin c number available(c) − used(c).
  `probability`: odds/p = 1/#spare on a spare letter when used < ⌊p/2⌋, else 0. `order`: the cube's odds is
  evaluated on the history containing the new square (positions < 2r + 2k + 1 agree with `turn w k a 0`).
  `pair_mass` + `telescope`: redraw_k(M_i·f)(w) = M_(r+k)(w)·D_l f(w) for k + l = m, every w, by induction on l.
  No division by a survival probability anywhere (`draw` is a plain average of products of `charge`).
- **The cap, exactly.** C4.46's weight allows a bin count k ≤ ⌊p/2⌋ and is 0 above; `factor` allows a new letter
  iff the count before it is < ⌊p/2⌋, i.e. the count after is ≤ ⌊p/2⌋: the same rule, in the bin of zero
  (available p − 1) and at p = 5 (⌊p/2⌋ = 2: letters allowed at counts 0 and 1; factors 5/4, 5/3 in bin 0 and
  5/5, 5/4 elsewhere; m − k ≥ p − ⌊p/2⌋ > 0 so no division by zero). Sound.
- **(c′) Level.** That D_l F = Σ over letter paths of ∏ 1/#spare · [allowed] · F is the induction "a ↦ letter is
  a bijection onto the indicated bin at each step (`full_bin`), times `probability`, times `order`", written,
  not a Lean theorem. It is routine and my program checks it exactly at small sizes; the record should say
  "`identify_draw` with `draw` defined by `charge`; its reading as the uniform-spare-letter draw is by the
  one-step lemmas".
- **Order of exposure.** For one pair with bins c₂, c₃ and prior counts u₂, u₃, spare counts s₂, s₃: if c₂ ≠ c₃
  both orders give [u₂ < cap][u₃ < cap]/(s₂ s₃); if c₂ = c₃ both give [u + 1 < cap]/(s(s − 1)) on distinct
  letters. So the law of the killed draw does not depend on which letter of the pair is exposed first; what
  matters is that the second multiplier uses the history with the first letter (`order`). The mutant "cube
  first" therefore cannot fail (it did not, in 12 cases); "cube on the old history" fails (7 of 12).

## (d) The end of O §3.4, which is not in Lean

Let Q be the draw continued without killing: each letter uniform among the spare letters of its bin, defined
whenever every bin keeps a spare letter. Given a retained prefix (counts ≤ ⌊p/2⌋), along l ≤ h pairs every bin
keeps at least p − 1 − ⌊p/2⌋ − 2l + 1 ≥ 1 spare letters once p ≥ 4h + 4 (O's "initially at least p − 1 − ⌊p/2⌋
choices" is the count before the block; C4.44 says "at least p/3 throughout"). **Claim: D_l F = E_Q[1_survive F]
for every payoff F.** On a path that never meets a full bin the two step weights agree (1/#spare each); on a path
that does, D_l has a zero factor and 1_survive = 0. Pathwise equal, hence for every F; on an unretained prefix
M_j = 0 on both sides. So the two forms of (2) are equal and no payoff distinguishes them.
Which form is used afterwards: O §5 ("take the draws without killing unless the indicator is inserted", J =
survival through n pairs), §6 ("drop just the last pair's survival requirement"), §7 (mass of both draws on
D < 1/10), C4.44 §3.2 ("continuing even if the cap is crossed in this block"; J through n). These use Q with a
PARTIAL indicator J, i.e. E_Q[J·g], which is not D_l of any payoff without Q's uncapped last-pair kernel. Hence:
**the passage is a short written step, not a remark that can be dropped; target B must list it** (define Q, show
it is well defined for l ≤ h, prove the pathwise identity, and express E_Q[J·g] = D_n of the payoff
"E over the uncapped last pair of g").

## (e) The tests (re-derived from `TestsLaw`, `Deadlines`)

`leftAt x v j` = nonzero letters not among the first min(i, j) pairs: C4.44's S_j (S₀ omits zero), O's S at
j = i. `left_iff`/`memberships`: membership at a deadline ⇔ C4.46's `respects` on the lower part (offset 0) and the
upper part (offset r), for deadlines below r, inside the kept block, inside the redrawn block, or ≥ i (clipped).
`statistic` = Σ_α w_α·[every coordinate in S at its deadline]: H_i of C4.44 (support any Finset, any tuple
length, weights fixed before the root; O's H(S) with distinctness by zero weight on tuples with repeats).
`exponentialTest` = 1_{U⊆S_i}·e^(t(H − u)), t real (σ = ±1 absorbed), |u| ≤ 1 (O: 0 ≤ u ≤ 1; C4.44's centre
w∏λ ∈ [0, 1]). `set_score`/`exp_score` turn M_i·test into C4.46's `paired U`/`tilt`, so `fixed_gap`: gap(test U) =
`delta` and `timed_gap`: gap(exponentialTest) = `timed` when 0 ∉ U. With 0 ∈ U, test U ≡ 0 and gap = 0 trivially
(observed = drawn = 0); no recorded use needs it (O and C4.44 use U = ∅ and exponentials; tuples containing zero
are rejected by `respects` and by `leftAt` alike). At U = ∅, test = 1: `fixed400`/`fixedA` give |ν_i 1 − ν_j
E_draw[1_survive]| ≤ ε_i, the statement O §7 and C4.44 §3.1 ("to mass") use. Sound.

## (f) The rates against the record (recomputed: `A/constants.py`, `A/constants.out`)

| Lean | hypotheses | conclusion | record |
|---|---|---|---|
| `fixed400` | p prime ≥ 5, a₀ < p prime to p, gcd(p,R)=1, R² ≤ p^15, m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160900, 0∉U, 100^2000 ≤ p³ | ‖gap(test U)‖^1000 ≤ p^(−i) | O (2) with ε_i = p^(−i/1000), R1's range |
| `timed400` | the same, w ≥ 0, Σw ≤ 1, |u| ≤ 1, L ≥ 0, (L·100^i e^(2|t|))^2000 ≤ p^(3i) | (L‖gap‖)^1000 ≤ p^(−i) | O (2) for exp tests, L-fold |
| `fixedA` | R ≤ p^A, m = ⌊i/(100(A+1))⌋, l ≥ 1, 2l+7 ≤ m, 100^(2000(A+1)) ≤ p³ | ‖gap‖^(1000(A+1)) ≤ p^(−i) | C4.37 §2.1, C4.44 §3.1: e_i = p^(−i/(1000(A+1))) |
| `timedA` | as `fixedA`, with (L·100^i e^(2|t|))^(2000(A+1)) ≤ p^(3i) | (L‖gap‖)^(1000(A+1)) ≤ p^(−i) | the same, exp tests |

- Exponents: 1000N-th root gives exactly ε_i = p^(−i/(1000N)), N = 1 (O) and N = A + 1 (C4.37, C4.44): **the
  written inequality, not a weaker one**, under the extra explicit size conditions. R² ≤ p^15 ⇔ R ≤ p^(15/2)
  for integers (checked at p = 7: largest R = 2,178,889 = ⌊7^7.5⌋); O's p⁶ ≤ R ≤ p⁷ is inside.
- Size condition 100^2000 ≤ p³: least p has 1334 digits (2.15443469003…·10^1333); ln p ≥ (4000/3) ln 10 =
  3070.11345733·N (C4.46's "3070.12" is a sufficient rounding up). O and C4.37 let p → ∞; R4's ln p ≥
  4621(A+1) implies it. For the timed rows with L = 1 the condition is ln p ≥ (2000N/3)(ln 100 + 2|t|/i); at
  i ≥ d = ⌈p^(2/5)⌉ and |t| ≤ C p^(1/4) (O) or p^(.26) (C4.44), 2|t|/i ≤ 2C p^(−3/20) (resp. 2p^(−.14)), below
  10^(−189) at ln p = 3071 for C ≤ 10^10; so it holds in the recorded range for large p. That L = the number of
  signed tests also fits is pull request 230's question, not stated here (the notes say so).
- A = 9 (reading R2): `fixedA` at A = 9 is R ≤ p⁹, m = ⌊i/1000⌋, and 2l + 7 ≤ m; at l = h = 1130 this is
  i ≥ 2,267,000 (fails at 2,266,999), C4.45's `rate4000` range; for l ≤ 1130 and i ≥ 2,267,000 it contains it,
  and it admits smaller i for smaller l. Same exponent (N = 10). **Nothing is lost by the absence of a
  `rate4000` analogue.** C4.37's own threshold d₀ ≥ 1000(A+1)(h+1) = 11,310,000 (k₀ = 10, t₀ = 111, n = 1129,
  h = 1130, recomputed) is above it.
- Growing A (R4): R4's corrected threshold i ≥ 200(A+1)(h+4) gives ⌊i/(100(A+1))⌋ ≥ 2h + 8 ≥ 2h + 7 at (i, h)
  and at (i − 1, n) (checked for A = 0..59, and by hand: the quotient is an integer ≥ 2h + 8 at i, ≥ 2h + 7 > 2n + 7
  at i − 1); both dominated by i ≥ d₀ for large p.
- Depth cutoffs: i ≥ 160900 is met wherever the size condition is (p² ≥ 160900⁵ at the least p, i.e.
  p^(2/5) ≥ 160900). The record's uses of (2): O at (i, h) and (i − 1, n) for d < i ≤ s (i − 1 ≥ d, l = 801 and
  800 inside 1..801); C4.44 at i ≥ d₀; each depth uses its own block length, and the drawn side depends only on
  (j, l), so (2) at (i − 1, n) with block ⌊(i−1)/100⌋ is the same draw. Sound.

## (g) Issue 227's kill rules

Residual lift eliminated (`drop_lifts`, (b)); offsets independent given the lower words (`Draw`, `peel`); equal
multiplicity for every next letter in the indicated bin, carries and composite R included (`full_bin`, `peel`,
`indicated`); ratio p/(m_s − q_s) for an allowed new letter, 0 for a repeat, zero or the cap (`odds`, (c)); no
normalisation (`draw`); the composed formula tested on small instances with killed branches (`check.py` as read,
and my own program). All met.

## (h) My own exact program (`A/identity.py`, output `A/identity.out`; independent code, not B's full list)

Projected side from the CRT definition over every root and every pair of independent offsets; drawn side from
the depth-j roots with inverse R^l c reduced mod p^j (asserted equal to the least inverse of R^j), each bin derived
from the class C of O §3.4 and the letters drawn, uniform among spare letters, killed at a full bin. Compared as
measures on whole paths (every payoff). 12 cases (p, R, i, j, a₀): the six rows of the notes, (5,2,3,1,2),
(5,4,4,2,3), (5,6,3,1,3), (7,3,3,1,3), (5,1,2,1,2), (7,10,3,2,4) (R = 1, 2, 3, 4, 6, 10; a₀ = 2, 3, 4; l = 0, 1, 2;
j = 1 with k = 0): **equal as measures in all 12.** The six table rows reproduced exactly (observed 0, 75/256,
75/256, 13/48, 5243/6480, 49/40; drawn 0, 5/16, 7/48, 79/160, 1127/1200, 49/40; stops 1, 11, 84, 102, 289, 0;
partial 0, 0, 2, 3, 7, 0). Mutants (cases where the measure differs, of 12; zero-mass cases cannot differ):
renormalised by survival 6, cube on old history 7, cap +1 9, cap −1 9, used letter not deleted 8, bin zero with p
letters 9, lower root with inverse c 8, tied offsets a₂ = a₃ 1, cube exposed first 0 (cannot differ, (c)). The
tied mutant differs only once after averaging over roots: the lifts of the root move the words along the line of
O §3.2, which with the diagonal spans the offset group in most cases; per root it is a different object, and
Lean's `Draw` is a product (read). All four rate theorems are vacuous at every size a program reaches (p ≥
10^1333): untested by computation; their constants were recomputed in exact arithmetic above.

## (i) The contributed `check.py` (read, not run)

Per lower root it compares two exact dictionaries on whole paths: (1) both depth-i residue classes mod b^j R^l of
the root's CRT words, all pairs (independent offsets), weighted by the falling-factorial cutoff weight; (2) a
recursive draw from the depth-j representatives with the next bin found by the divisibility test, deleting used
letters and stopping at the cap. It asserts that every lift's words lie in the same classes (the `forget` step),
mass ≤ prefix weight, and that some row has a nonzero gap, kills and partial survival, and that the l = 0 row has
observed = drawn. Not vacuous for rows 2 to 5; rows 1 (all mass zero) and 6 (l = 0) test only the kill count and
the trivial case. It does not test the Lean definitions, uses only a₀ = 2, uses the least inverse at depth j (the
same CRT element as R^l c, so no convention can differ there), and tests no rate. Its kill rule (count of the bin
in the history ≥ ⌊p/2⌋) is C4.46's cap.

## (j) Level and wording

**The record may state** (given a clean compile, with standard axioms): for positive coprime p, R, b = pR, any
a₀, any c with R^i c ≡ 1 mod p^i, i = r + m, 0 ≤ k ≤ m, l = m − k, j = r + k ≥ 1, and any complex payoff F of the
whole digit path, the expectation of M_i·F after the two independent refreshes of the top l pairs within their
classes mod R^l (weight and payoff on the refreshed words) equals the expectation over the roots mod p^j (in the
class a₀ mod p, with inverse R^l c) of M_j times the killed, unnormalised draw D_l F (`identify_draw`): the exact
identification in O §3.4, sentences "the averaging leaves an expectation over precisely the roots at depth j…",
"no remaining p-adic lift…", "p equally likely next letters, each with equally many completions", "the weight
ratio … 1/(m_c − k_c)", "kill a path on exceeding the cap", "(2) does not assume a probability law". With
`fixed_gap`, `timed_gap` and C4.46: |ν_i f − ν_j E_draw[1_survive f]| ≤ p^(−i/(1000N)) for f = 1_{U⊆S} (0 ∉ U,
U = ∅ for mass) and f = 1_{U⊆S}·e^(t(H−u)) (H with deadlines, w ≥ 0, Σw ≤ 1, |u| ≤ 1), on the two ranges of the
table in (f): N = 1 (R² ≤ p^15, m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160,900) and N = A + 1 (R ≤ p^A, m = ⌊i/(100(A+1))⌋,
l ≥ 1, 2l + 7 ≤ m; A = 9 covers C4.37/R2), under p prime ≥ 5, a₀ < p prime to p and the explicit size
conditions 100^(2000N) ≤ p³ (ln p ≥ 3070.1135·N) resp. (L·100^i·e^(2|t|))^(2000N) ≤ p^(3i) for L-fold sums of
equally bounded tests. These conditions hold in the recorded ranges for all sufficiently large p (O, C4.37) and
under R4's ln p ≥ 4621(A+1) with i ≥ d₀ (C4.44); that they hold is written, not Lean.
**What remains written of O §3.4:** the passage (d) to the uncapped law Q with the survival indicator and its
partial-indicator form used by O §5 to §7 and C4.44 §3.2; the reading of D_l as the uniform-spare-letter process
(c′); the size conditions in the recorded ranges (and, for all tests at once, pull request 230).
**It must not state** that "equation (2) of C4.36 is proved in Lean" without these limits, nor read it as: the
draw to the end without killing; the comparison of the draws at adjacent depths ((i, h) against (i − 1, n), "agree
through the first n pairs"); the drift (4); the potential (6) and §6.1, §6.2; mass (§7); the summation over all
tests; C4.37's transfer; the chain C4.36 to C4.44; a pinned statement; conjecture 4 (decided by nothing here).
**Target B after this:** (1) the summation over the recorded family (pull request 230); (2) the passage (d)
(define Q, well defined for l ≤ h, the pathwise identity, the partial-indicator form); (3) the agreement of the
draws at (i, h) and (i − 1, n) through n pairs; (4) the drift (4); (5) (6) and §6.1–6.2; (6) mass, §7.

## Lean scan, compile report, what I re-derived, rule notes

Scan of the twelve files (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`): no hit. Lean not compiled by me.
`contrib-checks/compile-2026-12-28d/REPORT.md` did not exist when these verdicts were written: no comparison.
Re-derived on paper: every statement of (a) to (e) as written above. Recomputed exactly by program: (f), (h).
Only read (trusted to the compile): the tactic proofs, C4.45's `radix`, `translate`, `refresh_exact`, C4.46's
audited `paired`/`score` and rate theorems. Rules: my first M4 run stopped on a case with gcd(p, R) ≠ 1 (my
error); its traceback, holding a path of that machine, was overwritten by the rerun, never copied. Busy count 0
before each of four starts; all runs foreground, under five minutes, nice 19, bounded in-script (4·10^6 terms).
