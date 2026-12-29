# Check A of pull request 242 (`contrib/lumen/fine-density/`, namespace `Lumen.Fine`)

Referee A: the notes and the three Lean modules read line by line, each statement set beside the recorded text,
every constant and inequality re-derived by hand, and exact programs of my own written from the Lean definitions
(files in `pr242/A/`). Lean not compiled by me. `FIRST.md` was written before the proofs were read.

## Verdict

**PROVED AS STATED (as Lean statements, given a clean compile), with one scope remark and no error found.**
Every named statement says what the notes say; I re-derived each proof step and found none that fails. My exact
programs found no counterexample on any balanced case, and every mutant that can fail did fail. Scope remark:
`transfer` compares the continued draw with **the proposal average `roll` restricted to legal endpoints**, not with
the record's reference law (two independent uniform words of the ordinary classes, one narrow after an offset is
prescribed). The step from one to the other (C4.47/C4.49 under gcd(p, R) = 1, and `uniform_blocks` of the
unrecorded pull request 240) and the estimate of M from the tests are not in this contribution; the notes say the
second plainly and imply the first.

**Errors or gaps:** none in the statements or proofs. **Differences from the record:** (1) `Balanced` is the
record's case hypothesis D < 1/10 of C4.36 §5.1 / C4.44 §3.2 restricted to the bin tests (see (a)); nothing derives
it, and the notes say so. (2) The error is 4((3/2)^t − 1)(D + t/p) where the record has O(D + 1/p) with an
n-dependent constant: consistent under the third reading of C4.44 (exp(O(n))), but about 10^282 at the record's
block length (see (e)).

## (a) Statement audit

All cited objects are **imported, not copied**: the modules open `Lumen.Continue`, `Lumen.Law`, `Lumen.Adjacent` and
define only `Balanced`, `quota`, `err`, `partialWeight`, `restrict`. `rate`, `run`, `under`, `room`, `mask`,
`survives` (C4.51), `fresh`, `legal`, `used`, `spare`, `remaining`, `draw` (C4.47), `roll`, `next_count` (C4.49) are
used as defined there (sources read): ρ = `rate d n x` = p/(m_c ∸ used(d,n,c)) if x ≠ 0 is unused before n, else 0
(x/0 = 0); m_c = `available` = p − 1 for c = 0, p otherwise; `under d n` = ∀c, used(d,n,c) ≤ ⌊p/2⌋.

| Lean name | Statement | Recorded text it replaces |
|---|---|---|
| `Balanced d j t u D` | legal d j; 3/4 ≤ u ≤ 1; D ≤ 1/10; 20t ≤ 3p; ∀c \|#spare(d,j,c)/p − u\| ≤ D | O §5/§5.1: D = max over all tests at depth j (bin tests H_c = #(S∩bin c)/p, target λ_j); case "D < 1/10"; "3/4 ≤ λ_j ≤ 1" |
| `move`, `error_nonneg`, `used_mono` | Balanced passes to paths agreeing through j; D ≥ 0; used grows | bookkeeping |
| `quota` (def) | q_c(a) = m_c ∸ used(d,a,c); = #spare on legal histories | "remaining bin size" |
| `fraction`, `half` | i ≤ t, every path: q_c(j+i)/p ≥ 1/2, \|q_c(j+i)/p − u\| ≤ D + t/p; p ≤ 2q | O §5.1 "p(λ_j ± D) + [−2n, 0]"; C4.44 "bounded below by 1/2" |
| `no_cap` | i ≤ t: under d (j+i), every path | O §5.1 "no cap can intervene in the h pairs" |
| `ample` | room d j t | O §3.4 "draw to the end without killing" |
| `err`, `err_succ`, `small` | E_i(a) = 4((3/2)^i − 1)a; E_(i+1) = (3/2)E_i + 2a; D + t/p ≤ 1/4 | — |
| `scaled_rate` | i ≤ t, d_(j+i) fresh: \|u ρ_(j+i) − 1\| ≤ 2(D + t/p) | "each factor equals p divided by a remaining bin size" |
| `telescope` | \|x−1\| ≤ E_i, \|y−1\| ≤ 2a, a ≤ 1/4 ⇒ \|xy−1\| ≤ E_(i+1) | C4.44 "telescope the product of reciprocals" |
| `on_legal`, `off_legal`, `relative` | i ≤ t: \|u^i L_i − I_i\| ≤ E_i(D + t/p)·I_i, L_i = ∏_(a<i) ρ(d,j+a,d_(j+a)), I_i = 1[legal d (j+i)] (L_i = 0 off legal) | O §5.1 density λ_j^(−2n)(1 + O(D+1/p)) on successful words, zero elsewhere (both bounds) |
| `average`, `weighted` | pointwise relative bound ⇒ same for uniform averages; times y ≥ 0 | — |
| `partialWeight` (def), `advance` | L_i (= `Lumen.Hits.likelihood`); L_(i+2)(turn) = L_i·density(turn, k) when j+i = 2r+2k | — |
| `restrict` (def), `progress` | f·1[legal (path x v) a]; inductive form with i letters drawn, i + 2l = t | — |
| `transfer` | k+l ≤ m, Balanced(path x w, 2r+2k, 2l, u, D), f ≥ 0 real: \|u^(2l) Re run_l(f) − M\| ≤ E_(2l)(D + 2l/p)·M, M = roll_l(restrict_(2r+2k+2l) f) | O §5.1 "multiplying by the density" (expectation form) |
| `certain` | gcd(p,R) = 1, Balanced: run_l(1) = 1 | O §3.4 "this latter probability law" |
| `unmask_aux`, `unmask` | n ≤ l: run_l(mask_(k+n) f) = run_l(f), every complex f | O §5.2 "with J = 1 in this case" |
| `unrestricted` | draw_l(f) = run_l(f) (C4.47's killed draw), every complex f | passage from killed to continued draw |

**Is `Balanced` the record's hypothesis?** Yes, as the record's case split, with remarks. The record's D at depth
j = i − h is the maximum of |δ_(H,j)(S)| over **all** tests, the length-one bin tests among them (O §4 item 1, target
λ_j^1); so D < 1/10 gives, for every c, |#(S∩bin c)/p − λ_j| < 1/10, which is `bins` with u = λ_j = 1 − 2(r+k)/b and
S the unused nonzero letters. If the record's bin test counts zero in S, `bins` holds with D + 1/p (O §5: "the
initial deletion of zero gives only an O(1/p) error"): harmless. `lo`/`hi`: O §5 "3/4 ≤ λ_j ≤ 1 up to the pinned
depth" (C4.44: λ_j ≥ .8). `budget` makes "for sufficiently large p" explicit, h ≤ 3p/40: p ≥ 10680 at n = 800
(t = 1602), p ≥ 15067 at n = 1129 (t = 2260); C4.44's growing n meets it for large p. The record does **not** bound
D: D is what the recurrence (6) controls, and D < 1/10 is a case split of §5.1, not an estimate. In Lean u is free
(nothing ties it to λ_j; nothing needs to). The start need not pass the cap: `no_cap` at i = 0 gives it.

## (b) The bins (re-derived)

`used_mono` and C4.51's `growth` give used(j) ≤ used(j+i) ≤ used(j) + t on **every** path. With natural
subtraction (if used(j+i) > m_c then q = 0 and m_c − used(j) < t): q_c(j+i) ≤ #spare_c(j) ≤ q_c(j+i) + t, #spare =
m_c − used(j) by `remaining`. Hence |q/p − u| ≤ D + t/p with no threshold, and q/p ≥ u − D − t/p ≥ 3/4 − 1/10 −
3/20 = 1/2, equality exactly when all three thresholds are equalities (only the sum u − D − t/p ≥ 1/2 is used).
**Bin 0** (m_0 = p − 1): p ≤ 2(m_0 − used) gives 2·used ≤ p − 2, strictly inside the cap. **`no_cap`**: 2·used ≤
2m_c − p ≤ p, so used ≤ ⌊p/2⌋, odd p included. Equality is reachable: the notes' p = 40 case takes bin 1 from 14 to
20 = p/2 uses; `under` (≤) passes, and C4.47's `odds` (14, …, 19 < 20 before each letter) passes too; my scan of
all 729 sequences finds no cap failure. **`ample`**: t ≤ 3p/20 ≤ p/2 ≤ m_c − used(j). **`small`**: 1/10 + 3/20.
**Thresholds needed:** upper half of `fraction`: none; lower half, `half`, `no_cap`, `scaled_rate` and through them
`on_legal`, `relative`, `transfer`, `unmask`, `unrestricted`: all three (through their sum); `ample`, `certain`: also
20t ≤ 3p again; `small`: D ≤ 1/10 and 20t ≤ 3p; `hi` (u ≤ 1) is used by no proof I read. **Mutants fail as they
must:** 20t ≤ 4p in `no_cap` (p = 40, R = 1, spare 26, t = 8: `half` fails twice, the cap once); D ≤ 1/5 (p = 40,
spare 22, t = 6: the cap fails three times).

## (c) The pointwise ratio (re-derived)

**`scaled_rate`**: on a fresh letter ρ = p/q with q counted strictly before j+i, so the cube's count includes the
square when both share a bin (C4.51's `ordered`). u ρ = u/a, a = q/p ≥ 1/2, |u/a − 1| = |u − a|/a ≤ 2η; |y| ≤ 1 + 2η
≤ 3/2. **`telescope`**: |xy − 1| ≤ |x−1||y| + |y−1| ≤ (3/2)E_i + 2η, and 4((3/2)^i − 1)η(3/2) + 2η = 6(3/2)^iη − 4η
= E_(i+1) (checked). **`off_legal`**: the first non-fresh index a is ≥ j (legal start), its factor is 0, and a − j < i;
this covers the zero letter, a repeat, illegality at the first new letter (a = j) and a cube repeating a legal
square (a = j+1). **`relative`** holds for every i ≤ t with η = D + t/p (budget t, not i), so i = 2n inside
t = 2(n+1). **Room**: exact worst |u^i L_i − 1|/E_i over all bin sequences and prefixes (`bins.out`): 0.218
(16,3,t=2), 0.210 (27,4,4), 0.327 (40,3,6, thresholds at equality), 0.290 (41,3,6), 0.327 (40,6,6), 0.308 (2000,1,300),
0.513 ((40,3,2), both letters in the bin of spare 26; `A.out`, A5): room about 2 at short t, about 3 at long t.
**Mutants**: constant 4 → 2 **fails** at A5 (0.513 > 1/2; constant, weighted and point-mass payoffs alike);
(3/2)^i → 1 + i **fails** first at p = 80, t = 12, R = 1, u = 3/4, D = 1/10 (pointwise; equal to `transfer` for the
point mass at that endpoint, the shifts being injective under gcd(p, R) = 1).

## (d) The transfer (re-derived)

**`advance`**: `freeze` keeps every letter below 2r+2k under a turn at k, so the first i rates are unchanged
(`rate_eq`); the two new factors are C4.51's `density` at k. **`progress`**: induction on l, `average` twice,
`Balanced` moved to each child by `move`; at the base `weighted` is `relative` at i = t times f(w) ≥ 0, and
restrict_(j+t) is I_t·f. **`transfer`** = `progress` at i = 0. Hypotheses exactly: k + l ≤ m; `Balanced` at letter
2r+2k with budget 2l; f real ≥ 0. No coprimality, no division by M; M = 0 allowed (then Re run(f) = 0 is forced).
P(f) = Re run(↑f), which is real here. M = roll(restrict f) is unnormalised (average over all p^(2l) proposals), and
`restrict` tests legality of the **whole** path through 2r+2k+2l. **`certain`** = C4.51's `normalized` with `ample`.
**`unmask`**: the mask is C4.51's `mask x (k+n)` (`under` at letter 2r+2(k+n) of the endpoint), 0 ≤ n ≤ l; `no_cap`
at i = 2n makes every endpoint survive, any complex payoff. **`unrestricted`**: the killed draw is C4.47's `draw`
(charge from `odds`, killing at used ≥ ⌊p/2⌋ before a letter); C4.51's `at_stop` needs `survives x w k` (`no_cap` at
i = 0), then `unmask` at n = l. **Against C4.36 §5.1** ("every bin has at least (λ_j − D)p letters left, so for
sufficiently large p no cap can intervene"): with 0.65p left and at most 2h more uses, the cap holds when 2h ≤ 0.15p,
i.e. 20t ≤ 3p. This is exactly the record's passage (J = 1, killed = continued), p-condition made explicit.

## (e) Against the record

**What it gives.** The record's density for the first n pairs, "λ_j^(−2n)(1 + O(D + 1/p)) relative to two
independent ordinary words, on successful distinct words in S, zero elsewhere" (BOTH bounds), is `relative` at
i = 2n, **pointwise**, with u = λ_j, I = legality (distinct, nonzero, unused) and explicit relative error
4((3/2)^(2n) − 1)(D + t/p). For expectations, `transfer` with l = n (budget 2n follows at once from 2n + 2) covers
any payoff of the word after n pairs, including "the last offset is c and the first n pairs avoid F" (the next
digit's offset is a function of that word, since shifts carry). **The reference law**: the measure is `roll`, the
average over shifts; it is the record's "two independent ordinary words" only through C4.47/C4.49 (gcd(p, R) = 1)
and 240's `uniform_blocks` (unrecorded). Nothing here states that identification.

**The error at the record's block lengths.** log10 4((3/2)^1600 − 1) = 282.35, log10 4((3/2)^1602 − 1) = 282.70: at
n = 800 the error is below 1 only if D + 1602/p < 10^(−282.7) (n = 1129: 10^(−398.6)). The record has no bin
discrepancy that small from any explicit estimate (its D is what the potential (6) controls, at best of order
p^(−1/4) up to logarithms, so a nontrivial lower bound needs p beyond roughly 10^1130). As an asymptotic statement in p
at fixed n it is consistent with C4.36's O(·) and with the third reading of C4.44 (`pr220/CHECK-C.md` C4:
|c| ≤ (15/4)n(3/2)^(2n−1)(D_j + (2n+1)/p), larger than 4(3/2)^(2n)(D + t/p) for n ≥ 2); C4.44 itself allows
exp(O(n²)).

**Not given:** the size of M (C4.50's ordinary and narrow tests, the offset mass, the product loss, cross repeats,
avoidance); the last letter's conditional (pλ_j)^(−1)(1 + O(D + 1/p)) as a statement (it follows from `relative` at
the last letter but is not stated); (5), the double hit, §5.2, the Taylor step, the bound on T, (6); the derivation
of `Balanced`.

**Pull request 240.** Same product: compile report 2026-12-29d prints `Hits.likelihood` = ∏_(i<t) rate d (j+i)
(d (j+i)), which is `partialWeight`. 240's `endpoint` (run f = roll(L·f)) with 242's `relative` gives `transfer` in
one line; 242's own induction does it without 240. Together they give more: 240's `uniform_blocks` turns M into the
uniform average over the two ordinary classes (the record's reference law) and `exact_hit` gives the offset count,
while 242's relative bound supersedes 240's coarse 9^h where `Balanced` holds. Neither estimates M from the tests.

## (f) Delivered and left of target B step (1)

**Delivered, given `Balanced`:** no cap intervenes (every pair-cut mask drops; killed draw = continued draw); the
pointwise density with both bounds and relative error 4((3/2)^i − 1)(D + t/p); the transfer to expectations against
the proposal mass M; normalisation (coprime). **Left, in order:** (1) identify `roll` with the reference words (240's
`uniform_blocks`, under check; C4.50 `fibres` for the narrow word after a prescribed offset); (2) state the tests at
depth j in the path language and derive `Balanced` from max|δ_H| < 1/10 (short for the bin tests, but the definitions
must be joined); (3) estimate M = Q(I·f) for the events of (5): λ^(2n) + O(D) from narrow and ordinary test values,
with C4.50's `product_loss`; (4) the last letter and (5), the double hit; (5) §5.2; (6) the Taylor step and the bound
on T of C4.52. Rests on C4.51 (236: `rate`, `run`, `normalized`, `growth`, `at_stop`, `mask`), C4.47 (228: `path`,
`freeze`, `legal`, `used`, `remaining`, `draw`), C4.49 (232: `roll`, `next_count`) standing.

## (g) The claim's rules (issue 241, as summarised in the assignment; I did not open the issue)

1. Actual spare counts, zero deleted: **met** (`fresh` excludes 0; m_0 = p − 1). 2. λ ∈ [3/4, 1]: **met** (u free in
that range). 3. D ≤ 1/10: **met**. 4. Explicit linear room condition: **met** (20t ≤ 3p). 5. No cap can intervene:
**met** (`no_cap`, `unmask`, `unrestricted`); illegal extensions have zero likelihood: **met** (`off_legal`).
6. Error at most exponential in t times D + 1/p, multiplying the event mass: **met in substance**: D + t/p ≤
t(D + 1/p), so the coefficient is ≤ 4t((3/2)^t − 1)(D + 1/p), still exp(O(t))(D + 1/p), and it multiplies M;
literally the theorem has D + t/p. 7. Exact-fraction checks on legal and illegal paths with repeated offsets:
**partly met** (see (i)). 8. Missing interface if the transfer fails: **not applicable**; "Remaining" lists what is open.

## (h) My programs (exact rationals; `A/chk.py`, `A/bins.py`; outputs `A.out`, `B.out`, `bins.out`)

`chk.py` rebuilds `path`, `shift`, `turn`, `fresh`, `legal`, `used`, `rate`, `odds`, `under`, `run`, `draw`, `roll`
from the Lean sources and enumerates every proposal leaf, checking: `relative` at every prefix (legal and illegal);
`fraction`/`half`/`no_cap` on every path; `certain`; `unmask` at every cut; `unrestricted` (leaf weights of the killed
draw equal run's); `transfer` for the constant, a positive weight, one prescribed final square letter, the point mass
at the worst legal leaf, and two payoffs of mass zero after restriction (final square letter 0; a repeat).

| case | outcome |
|---|---|
| A: (16,3,t=2), lower (3,1,2,4), roots (0,0); square and cube both in bin 0 | legal/zero/repeat **182/30/44** as in the notes; all hold; ratio 0.218 |
| A2: same letters, (2,4) a **nonzero frozen pair** (k = 1) | all hold |
| A3: **R = 1**, p = 20 | all hold |
| A4: p = 16, **R = 6 (gcd 2)**, m = 2 (non-injective shifts) | run(1) = 4/5; `transfer` holds without coprimality, as claimed |
| A5: p = 40, u = 3/4, D = 1/10, both letters in the bin of spare 26 | all hold; ratio 0.513 |
| B: (27,4,t=4), lower 1..20, roots (0,0), 531441 leaves | **188340/39832/303269** as in the notes; all hold; ratio 0.210 (point mass), 0.081 (constant) |
| A6: legal start **not balanced** (bin 0 at 8 = p/2 uses) | bound fails (ratio 2.16); draw(1) = 0 ≠ run(1) = 1; `unmask` fails: the hypothesis is needed |

`bins.py` covers bin sequences (on legal paths they determine L): the notes' three rows, odd p = 41, R = 1, R = 6 at
p = 40; no failures. **Mutants:** u^t dropped **fails** (A5); 4 → 2 **fails** (A5); (3/2)^t → 1 + t **fails**
(p = 80, t = 12); 20t ≤ 4p and D ≤ 1/5 **fail** (b). Error times Q(f) instead of M **cannot fail**: f ≥ 0 gives
Q(f) ≥ Q(I·f) = M, a weaker bound. Zero letter available (m_0 = p), count after the letter, cube without the square's
removal: each **breaks normalisation** (run(1) = 13/15, 7/6, 13/14 in A; 13/12, 25/26 in A5), which `certain`
excludes, but **the inequality survives them** on every reachable case: each moves the bin fraction by ±1/p (η by
about ±1/p) and the constant has room ≥ 2; pointwise the count-after mutant fails only with D ≤ 1/5.

## (i) The contributed `check.py` (read, not run)

`setup` enumerates bin sequences of legal paths with its own spare counts and checks |u^i L_i − 1| ≤ E_i, 2·min q ≥ p,
and a falling-factorial identity (an algebraic identity, not a test). `check` enumerates all shift pairs from roots
(0,0), classifies the first illegal letter, and tests `transfer` for four payoffs plus normalisation. **Vacuous or
missing:** in row 1 both letters lie in bin 0 on every leaf (l = 1, root 0: digit ≡ 0 mod R), so L is constant on
legal leaves and the four payoffs test one number; illegal paths are tested only through its own factor list, not
the nat-subtraction rate; no mutant or negative control beyond "some zero and some repeat occur"; row 3 is bin
sequences only. **Not circular:** u = 1 − |history|/b is the record's λ_j, D is computed from the spare counts.
**Numbers:** 182/30/44 reproduced (A); 188340/39832/303269 reproduced (B); the 729 sequences reproduced (none fails;
bin 1 reaches 20 = p/2 exactly).

## (j) The record

**May state** (given the clean compile and C4.47, C4.49, C4.51 standing): In Lean (`Lumen.Fine`, pull request 242),
for a legal start at letter 2r+2k whose spare fraction #spare_c/p (zero deleted) is within D of u for **every** bin c
modulo R, with 3/4 ≤ u ≤ 1, D ≤ 1/10 and 20t ≤ 3p, t = 2l (the hypothesis `Balanced`, not derived): the cap of
C4.51 cannot intervene through the l pairs (the continued draw equals C4.47's killed draw, every pair-cut mask can be
dropped); the product L_i of the first i free rates satisfies |u^i L_i − I_i| ≤ 4((3/2)^i − 1)(D + t/p)·I_i for every
i ≤ t, I_i the legality indicator; and for every nonnegative payoff f of the endpoint,
|u^t P(f) − M| ≤ 4((3/2)^t − 1)(D + t/p)·M, P the continued draw of C4.51 and M = Q(I·f) the unnormalised proposal
average (`roll`) restricted to legal endpoints, without coprimality and without division by M; under
gcd(p, R) = 1, P is normalised. With u = λ_j this is the density sentence of C4.36 §5.1 / C4.44 §3.2 for the first
n pairs, both bounds, relative to the proposal average, in the case D < 1/10, with an explicit exp(O(n)) constant.

**Must not state:** that `Balanced` (the record's bin discrepancy) is derived, or that the record has D small enough
to make the coefficient (about 10^282 at n = 800) below 1; that M is identified with the record's two-ordinary-word
reference law (needs 240 or C4.47/C4.49 joined), or the size of M; (4), (5), the double hit, §5.2, the Taylor step,
the bound on T, (6), the chain, conjecture 4.

## The compile report

Read after my verdicts were written (`contrib-checks/compile-2026-12-29e/REPORT.md`): all three modules and
`Check242` exit 0, no warnings, no `sorry`, all 23 theorems on the three standard axioms. Its elaborated forms of
`Balanced`, `quota`, `err`, `partialWeight`, `restrict`, `rate`, `room`, `available`, `used`, `fresh` and of every
theorem in (a) agree with my reading hypothesis by hypothesis (`off_legal` needs only `start`; mine agrees). My
rule-5 scan of the three files is also clean (`push Not`, Ratios line 70, elaborated there). The compile condition
of (j) is met.

## Not checked; rule slips

Not checked: Lean compilation; elaborated forms except through the compile report; the issue text; `transfer` at
budget equality 20t = 3p by full enumeration (p = 40, t = 6: 40^6 leaves), where the thresholds at equality are
checked pointwise on bin sequences only (u = 3/4, D = 1/10 by full enumeration at t = 2). Rule slips: none known; all
computation on the M4 in my folder, nice 19, one process at a time, busy count read first; case B ran detached with
a marker and was looked at once (it had finished).
