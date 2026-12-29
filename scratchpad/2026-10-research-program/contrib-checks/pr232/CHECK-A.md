# Check A of pull request 232 (`contrib/lumen/adjacent-draws/`, claim 231), written 2026-12-29 00:24 UTC

Referee A. Read in full: `NOTES.md` (222 lines), the eleven Lean modules (825 lines), `check.py` and `reproduce.sh`
(read, not run). Recorded texts set beside them: O = `offset-words/NOTES.md` §2, §3.1 to §3.4, §4 to §7; C4.37 =
`paired-heads/NOTES.md` §1, §2.1, §2.2; C4.44 = `low-sampler/NOTES.md` §1, §3, §3.1, §3.2; EXPERIMENTS C4.44 to
C4.46; both checks of 228 and the 228 compile report (`compile-2026-12-28d/REPORT.md`), whose printed statements of
`drawn`, `draw`, `charge`, `odds`, `mass`, `factor`, `leftAt`, `fixed400`, `fixedA`, `probability`, `order` I used.
**Lean not compiled by me.** `A/FIRST.md` was written (00:14 UTC) before any file of `adjacent-draws/` was opened.

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded sentence it replaces, for the sentences listed in (i).
Three limits the record must carry (all disclosed by the notes as "outside this proof", none a defect):
**(e1)** the long side of `adjacent`/`deadlines` is the KILLED long draw stopped after n of its n + 1 pairs; it is
tied to ν_i only for the payoff 1 (`difference`, `loss`), and its deadline payoffs are clipped at q, not at i;
**(e2)** the passage to the draw continued without killing (Q) with the partial indicator J, listed as open by both
reports on 228, is NOT delivered: Q, its last-pair kernel and the step "drop just the last pair's survival
requirement" for a non-constant payoff are defined nowhere; only the f = 1 instance of that step is in Lean;
**(d1)** E_j is a sub-event of the record's {D_j ≥ 1/10} by a one-line written inclusion, and the conditions
λ_j ≥ 3/4, 20(n+1) ≤ p, the widths and the size condition hold in the recorded ranges by written arithmetic
(recomputed exactly below).

## (a) The statement audit (each re-derived from the source; the compile report prints the same, see end)

Notation of 228: rep_a(y) = R^a·(c·y^e mod p^a); `rootPath p R r m c y` = the 2(r+m) letters of the two words of the
integer y at depth r+m with inverse c (units first, square at even positions); `mass d n` = [first n letters
nonzero, pairwise new]·∏_c weight(available c, used c) (weight = p^k/(m)_k for k ≤ ⌊p/2⌋, 0 above; available = p−1
in bin 0, p elsewhere) = O §2's ∏F_c on that prefix; `draw x F l k w` = 228's killed recursion (𝔼_{a,b<p} of
charge·draw, charge = odds(square)·odds(cube on the history with the new square)); `drawn` = 228's 𝔼_{h<p^(j−1)}
M_j·draw_{m−k}. Long: depth i = r+m with m = k+n+1; short: depth q = r'+m' with m' = k'+n; j = r+k = r'+k'.

| Lean | hypotheses | conclusion, in words | recorded text it replaces |
|---|---|---|---|
| `paid p R r m k c y n F` (def) | — | M_j(y)·draw_n(F∘path) from pair k of the depth-(r+m) words of y, **n steps whatever m−k is** | the draw (2) from the lower root, stopped after n pairs, with survival through n (E[J·g] in killed form) |
| `prefix_law` | gcd(p,R)=1; r+k=r'+k'; k+n ≤ m; k'+n ≤ m'; R^(r+m)c ≡ 1 mod p^(r+m); R^(r'+m')c' ≡ 1 mod p^(r'+m'); F depends on the first 2(r+k+n) letters | paid(long, n) = paid(short, n), every integer y | — (general form) |
| `adjacent` | the same with m = k+n+1, m' = k'+n; F any ℂ-valued function of the 2q shared letters, unbounded | paid(long, n) = paid(short, n) per lower root | O §6 "(2) at (i,h) and (i−1,n) have the same lower depth j; their draw processes agree through the first n pairs … including the cap rule"; C4.44 §3.1 "for l′ = h its first n pairs agree in law with the draw for depth i−1 with l′ = n" |
| `deadlines` | as `adjacent`, any a₀, F any function of t ↦ S_min(t,q) | 𝔼_{h<p^(j−1)} paid(long, n, root a₀+ph) = **228's `drawn` at depth q** with `leftAt` | the same, with C4.44's deadline tests "evaluated on that path" |
| `both` | gcd(p,R)=1, k < m, any x, w | 𝔼_{a,b<p} mass after the pair = [allowed]·mass before | O §3.4 kill rule for one pair |
| `live_eq` | gcd, k+n ≤ m, every bin count + 2n ≤ ⌊p/2⌋ | killed mass after n pairs = M_j | O §5.1/§7 "no cap can intervene", "mass one" |
| `exit_mass` | gcd, k+n < m | live(n) − live(n+1) = mass through n pairs on histories failing `allowed` at the last pair | O §6 "drop just the last pair's survival requirement", f = 1 only |
| `difference` | (1)–(6) of `adjacent` | (short mass, n pairs) − (long mass, n+1 pairs) = live(n) − live(n+1) on the long words | O §7 "the difference" |
| `conditional` | (1)–(6), j = r+k, R^j b ≡ 1 mod p^j | 0 ≤ Z ≤ M_j (with inverse b at depth j); Z = 0 if every bin count at j + 2(n+1) ≤ ⌊p/2⌋ | O §7 "at worst minus one per unit of starting weight", "on D < 1/10 both … have mass one" |
| `loss` | (1)–(6), j, b, λ_j ≥ 3/4, 20(n+1) ≤ p, any a₀ | 0 ≤ projected(short) − projected(long) ≤ E_j | O §7 middle step |
| `observed_loss` | as `loss` | ν_q 1 − E_j − (e_q + e_i) ≤ ν_i 1, e = ‖gap(test ∅)‖ | O §7 with (2) applied to f = 1 twice |
| `depth_step`, `fixed_step`, `variable_step` | below, (d) | ∃ε ≥ 0, ε^(1000N) ≤ p^(−q), ν_(q+1) 1 ≥ ν_q 1 − E_(q−n) − 2ε | O §7's displayed inequality with p^O(1)e^(−p^(1/4)/10) replaced by E_j |

- **Parameters.** The record applies (2) at (i, h) with m_i = ⌊i/100⌋ (or ⌊i/(100(A+1))⌋), r = i − m_i,
  k = m_i − h, and at (i−1, n) with m_(i−1), r' = i−1−m_(i−1), k' = m_(i−1) − n: r+k = r'+k' = i−h = j, m = k+n+1,
  m' = k'+n. No relation between m and m' is assumed in Lean, so m' = m and m' = m − 1 (r = r'+1 or r = r') are both
  instances (re-derived). The widths in `fixed_step`/`variable_step` are ⌊q/100⌋, ⌊(q+1)/100⌋ (resp. /(100(A+1)))
  evaluated separately: exactly the record's two block lengths.
- **The lower root and M_j.** Both sides weight by mass of the first 2j letters of their own root path (long with c
  at depth i, short with c' at depth q). `same_low` (re-derived): rep_i(y) ≡ y^e ≡ rep_q(y) mod p^j and both ≡ 0
  mod R^j (R^j | R^i, R^q), so by CRT they agree mod b^j as integers, hence the first 2j digits agree
  (`root_agree`, carries included). `conditional` reads M_j and the counts on the depth-j path with ANY inverse b of
  R^j mod p^j; the inverses R^(n+1)c and R^n c' are such inverses, and every inverse gives the same depth-j word
  (rep_j depends on b mod p^j only). **Same object on both sides.** y is any natural; no j ≥ 1, primality or a₀
  condition in `adjacent`/`deadlines`/`conditional`.
- **Short side of `deadlines`** is literally 228's `drawn p R r' m' k' c' a₀ (F∘leftAt)` (depth q, k' kept pairs,
  m'−k' = n drawn pairs, roots h < p^(r'+k'−1) = p^(j−1)); `history (r+k+n) d t` = nonzero letters unused in the
  first 2·min(q, t) positions = `leftAt` at r'+m' = q. By 228's `identify_draw` + `fixed_gap`/`timed_gap` it is ν_q up
  to the projection gap. **Long side** is NOT 228's `drawn` at depth i (that draws m−k = n+1 pairs): it is the killed
  long draw stopped after n pairs, i.e. M_j·D_n g = M_j·E_Q[J·g] (the last identity is 228's written passage (d)).
  It is connected to ν_i in Lean only for g = 1: `difference` + `average` give projected(long) = 228's `drawn` at
  depth i with payoff 1, then `observed_loss`. For other payoffs no Lean statement connects it to ν_i.
- **Hypotheses in Lean the notes omit:** none that restricts a recorded range. `variable_step` needs n ≥ 1 and
  `depth_step` n ≤ M ≤ q, n+1 ≤ L ≤ q+1 (implied by the width conditions); the three inverses are stated.

## (b) The coupling (re-derived step by step from the sources and 228's printed lemmas)

`begin_at`: exposed(r, k, z mod b^r, ⌊z/b^r⌋ mod b^m) = z mod b^(r+k) for k ≤ m; so at the start both exposed
integers are rep mod b^j, equal by `same_low`; `fits` (R^(r+m) | u + b^r w) holds by 228's `start`. `permute`: by
228's `indicated` the image of a ↦ digit_k(w + b^k R^(m−k) a) over a < p is {d : R^(j+1) | P + b^j d} with P the
exposed integer; P and j are equal on both sides, so the two images coincide; `distinct` (injectivity, R^(m−k) a unit
mod p) gives a bijection e of Fin p with equal letters. `expose_next`: exposed grows by b^(r+k)·(new digit) (the
lower k digits of the shifted word are unchanged, `ho`); with `advance` this is `keep`. `couple`: induction on n; at
each step e is chosen for the square word and f for the cube word from the current Related data, then
`Fintype.expect_equiv e`, `expect_equiv f`: one permutation per coordinate, f obtained outside the binder of a, so
the product law of the two uniform proposals is preserved; both may depend on the shared history (they are chosen
inside the induction). `longer`: below 2(r+k) `freeze`, at 2(r+k) the square digit, at 2(r+k)+1 the cube digit.
Composite R: only gcd(p,R) = 1 is used (`indicated`, `distinct`). Different splits: only r+k = r'+k' is used.
`stopped` (re-derived): induction with 228's `pair_mass` (mass after a pair = mass before·charge): the unweighted
average of mass(2(r+k+n))·F equals mass(2r+2k)·draw_n F, for every n ≤ m−k, so also for an early stop; nothing is
divided by a survival probability. `prefix_law` then moves the weight inside, where the payoff
mass(d, 2q)·F(d) depends on the first 2q letters only (`mass_eq`), and applies `common`. **Sound.**

## (c) One pair (re-derived)

`odds_average`: on a legal history, 𝔼_{a<p} odds = Σ over the bin of [x spare ∧ used < ⌊p/2⌋]/#spare (228's
`full_bin` and `probability`) = 1 if used < ⌊p/2⌋ (then #spare = available − used ≥ p−1−(⌊p/2⌋−1) ≥ 1, `remaining`),
0 otherwise. `one_letter`: times the input mass; on an illegal history the mass is 0 on both sides. `last_slot`:
the cube is evaluated on the path containing the new square; `after_square`: its bin count is used + [bin(square) =
bin(cube)] (`same_bin`: the bin does not depend on a). A repeat (cube = square) is excluded through `fresh`/`spare`.
`both` = product of the two. Bin of zero: available p − 1, zero is never fresh. **`allowed` is 228's cap** (a
letter is accepted iff the count before it is < ⌊p/2⌋, i.e. the count after ≤ ⌊p/2⌋, C4.46's weight), applied to
square then cube with the square counted. **Sound.**

## (d) The mass step against O §7 (re-derived; constants recomputed in `A/constants.py`, output `A/constants.out`)

- `live_eq`: under slack n the pair is allowed (used + 2n ≤ ⌊p/2⌋ with n ≥ 1 gives used < ⌊p/2⌋ and used + 1 <
  ⌊p/2⌋) and after it every count has grown by at most 2, so slack n−1 holds (`slack_after`). **Why 2(n+1):** both
  letters of a pair may fall in one bin, and which bin depends on the carries. It cannot be n+1: at p = 7, R = 1,
  y = 2, j = 1, n = 0 the prefix (4, 1) has count 2 in the only bin, 2 + 1 ≤ 3 = ⌊p/2⌋ but 2 + 2 > 3; the cube is
  killed and Z = M_1 = 49/30 (computed exactly from the CRT words, `constants.out` 1b and `adjacent_check.out`).
- `difference`/`conditional`: Z = live(n) − live(n+1) ∈ [0, M_j] by `live_decr`, `live_le`, nonnegativity; Z = 0 by
  `live_eq` at n+1. This is "at worst minus one per unit of starting weight" and "both have mass one" exactly.
- `enough`, exactly: ¬bad gives λ_j − H_s < 1/10 for every bin, with λ_j ≥ 3/4: H_s > 13/20, i.e.
  20(available − used) > 13p, so 20·used ≤ 7p − 1; with 20n ≤ p (n here is n+1): 20(used + 2n) ≤ 9p − 1 and
  (9p − 1)/20 ≤ (p − 1)/2 ≤ ⌊p/2⌋ iff p ≥ 9, while n ≥ 1 forces p ≥ 20 (n = 0: used ≤ (7p−1)/20 ≤ ⌊p/2⌋ for all p).
  Brute force over p ≤ 3000, both availabilities, all n: no counterexample, least margin 1 (p = 21, used 7, n = 1).
  The bin of zero: H_0 = #spare/p (whole bin, `test_bin`), as O §4 item 1 ("each bin, sampled uniformly among its p
  letters"). Smallest p allowed: 20(n+1) ≤ p, so p ≥ 20 (p ≥ 23 prime); illegal prefixes have mass 0 (`loss` case).
- **{∃s: λ_j − H_s ≥ 1/10} ⊆ {D_j ≥ 1/10}:** O's D = max_H |H(S) − λ_j^(a_H)| over a collection containing item 1
  with a_H = 1, centre λ_j, statistic |S ∩ bin_s|/p, S the remaining nonzero set at j = `spare`; so D ≥ λ_j − H_s.
  True by definition; written, not Lean (notes say so). Also holds for C4.44 ("every single bin at every deadline,
  with its uniform one-letter law", u_j = λ_j) and C4.37 ("precisely O §4's bin … classes").
- **λ_j ≥ 3/4 in the range:** O and C4.37: s = ⌊⌊(b+3)/5⌋/2⌋, so 2j ≤ 2s ≤ (b+3)/5 and λ_j ≥ (4b−3)/(5b) ≥ 3/4 iff
  b ≥ 12; exact search b ≤ 2·10^5: λ_s < 3/4 only at b = 7. C4.44: s = b/10, λ_j ≥ 4/5. (O's own "3/4 ≤ λ_j up to
  the pinned depth" is thus correct.)
- **`observed_loss`** = `loss` + |ν − projected| ≤ e (`absolute`), both depths: re-derived (linear arithmetic).
  `depth_step`: ε = max(e_q, e_(q+1)); e_(q+1)^E ≤ p^(−(q+1)) ≤ p^(−q) for p ≥ 1. So ε ≤ p^(−q/(1000N)) =
  ε_(i−1): **the record's 2ε_(i−1), not a weaker term.** `exceptional` = 𝔼_{h<p^(j−1)} [bad]·mass of the depth-j
  path = ν_j{bad} (228's `complete`: mass of the full path = `paired`), same root law as ν.
- **`fixed_step` (N = 1)** against R1/O: n = 800; `fixed400` at l = 800 on (q − ⌊q/100⌋, ⌊q/100⌋, ⌊q/100⌋ − 800, c')
  and at l = 801 on the depth q+1 analogue with c (the printed signature of `fixed400` matches these arguments);
  q ≥ 160900 gives ⌊q/100⌋ ≥ 1609 ≥ 800, ⌊(q+1)/100⌋ ≥ 801. In the record: R ≤ p^7 ⊂ R² ≤ p^15; 100^2000 ≤ p³ means
  p ≥ 2.15443469003…·10^1333 (1334 digits), ln p ≥ 3070.1134573…; at that least p: 20·801 ≤ p and p^(2/5) ≥ 160900,
  so q ≥ i − 1 ≥ d = ⌈p^(2/5)⌉ meets q ≥ 160900. All hold for large p (O lets p → ∞).
- **`variable_step` (N = A+1)**: any n ≥ 1, widths M = ⌊q/(100N)⌋ ≥ 2n+7, L = ⌊(q+1)/(100N)⌋ ≥ 2n+9, R ≤ p^A.
  C4.37 at A = 9 (reading R2): n = 1129 (k₀ = 10, t₀ = 111, recomputed), widths ⌊a/1000⌋, least q = 2,266,999 (long
  depth 2,267,000 = C4.45's `rate4000` range); C4.37's d₀ ≥ 1000(A+1)(h+1) = 11,310,000 is above it, and at q = d₀ the
  widths hold for every A < 200 (n(A) = (A+1)t₀ + A + 10). C4.44 with R4 (growing A): at R4's threshold
  i ≥ 200(A+1)(h+4), q = i − 1: M ≥ 2h+7 ≥ 2n+7, L ≥ 2h+8 ≥ 2n+9 (checked A < 200). 20(n+1) ≤ p: ln(20(n(A)+1)) ≤
  4621(A+1) for A < 200, and 20(n+1) ≤ 10^(1333(A+1)) ≤ p under the size condition for A < 60; 4621 > 3070.114 so
  R4's condition implies 100^(2000N) ≤ p³. **Which theorem covers C4.37: `variable_step` at A = 9 (any A ≥ 7).**
- **What stays written** of O §7: the bound p^O(1)·exp(−p^(1/4)/10) on ν_j{D ≥ 1/10} (from §6.2), the inclusion above,
  the at most p^8 steps and their sum, the start ν_d 1 = 1 + O(d²/p) of O §2, the conditions above in the ranges.

## (e) Against O §5, §6 and the open passage of 228

- **`paid` with n steps is the record's E[J·g]** for g of the first q pairs, in killed form: M_j·D_n g, and D_n g =
  E_Q[J·g] pathwise (killed and unkilled step laws agree until the first cap violation; that identity is 228's open
  written passage (d), NOT proved here). `adjacent` therefore gives O §6's first two sentences and C4.44 §3.1's last
  sentence for the killed draws, exactly, and for Q with J once (d) is written.
- **Does anything give 228's `drawn` at depth i as `paid` of a payoff times [allowed]?** Only for the payoff 1:
  `exit_mass`/`actual_live` give live(n+1) = roll_n([allowed at the last pair]·mass), i.e. D_(n+1)1 = D_n[allowed].
  For a general payoff G of the full path, D_(n+1)G = D_n[K G] with K the killed last-pair kernel holds by 228's
  `draw` recursion, but no lemma states it here and K G ≠ [allowed]·E_unkilled G is nowhere stated.
- **The unkilled last-pair kernel is defined nowhere** in these files (`roll` is the unweighted proposal average,
  uniform on the p letters of each bin including used ones: neither Q nor the killed draw; `draw` is killed).
- **Delivered of the passage:** (1) the agreement through n pairs, killed, per root and averaged, any payoff of the
  shared letters, deadlines clipped at q; (2) for f = 1, the exact last-pair loss (O §7 in full, mass part of §6).
- **Still to be listed by target B:** define Q for l ≤ h (well defined: at least p−1−⌊p/2⌋−2l+1 ≥ 1 spare letters
  when p ≥ 4h+4); prove D_n g = E_Q[J g]; state the last pair under Q and the inequality "dropping the last pair's
  survival" D_(n+1)G ≤ D_n[E_Q,last G] for G ≥ 0 (used for V ≥ 0 in (6)); move deadline payoffs from q to i (S_+ at
  depth i vs S_− at q, the Z and Z′ of O §5 and C4.44 §3.2). Or restate (4) for the killed kernel instead of Q.

## (f) Issue 231's kill rules

Conditioned on the actual lower root: yes (any integer y; `adjacent`, `conditional`). Splits allowed to differ,
across a floor change: yes (only r+k = r'+k'). Offsets independent before weighting: yes (`roll` is a product
average; `couple` one permutation per coordinate). Arbitrary functions of the common path with its weight through
the shared pairs: yes (F unbounded, ℂ-valued, weight inside via `stopped`). Longer process stopped BEFORE testing
survival of its last pair: yes (n steps of n+1). Mass bounded by one per unit of starting weight, no loss under
explicit slack: yes (`conditional`). A case where last-pair survival breaks equality: notes' rows; my own program
below (the mutant differs on every root with loss, mean 11/16 at (5,4,2,1)).

## (g) My own exact program (`A/adjacent_check.py`, output `A/adjacent_check.out`; A's spot checks, not B's list)

From O §2/§3.2/§3.4 only (CRT words of y at depths i and q with the least inverse, the top h resp. n pairs refreshed
in their classes, O's weight), per lower root y ≡ a₀ mod p in [0, p^j): the long measure on the 2q shared letters
with weight on those 2q letters (= `paid` long via `stopped` and 228's `peel`) against the short measure; Z against
[0, M_j] and the slack 2(n+1). Eleven cases (R = 1, 3, 4, 6; a₀ = 2, 3, 4; m = m' and m = m'+1, m − m' up to 3;
n = 0, 1, 2): **equal on every root in all eleven; 0 ≤ Z ≤ M_j everywhere; Z = 0 on the slack root of (13,4,1,1).**
Mean Z reproduces the notes' rows 1–5, 7, 8 (11/16, 11/16, 121/160, 833/1200, 25/12, 0, 827/1200). Mutant "weight on
the full long path before comparing": differs on exactly the roots with loss. The step theorems are vacuous at
every reachable size (p ≥ 10^1333): their constants are recomputed in (d), not tested.

## (h) The contributed `check.py` (read, not run)

Per root y ≡ 2 mod p it enumerates both refreshed class pairs as integer shifts and asserts: the unweighted multiset
of long paths truncated by the last pair is p² times the short one (the `couple` statement before weighting, stronger
than the weighted equality); the weighted sum over each last pair is 0 or the full weight (`both`); 0 ≤ z ≤ a ≤
M_j; a = z = M_j under the 2(n+1) slack. It uses only a₀ = 2 and least inverses, does not read the Lean definitions,
and tests no threshold of `loss`/`enough` except the one row (23,6,1,0) with 20(n+1) ≤ p, where it asserts zero loss;
the slack test uses the max over bins present in the prefix (empty bins are dominated). Not vacuous for rows 1–5,
7, 8; the final assertion only requires one case of each kind. It tests no rate.

## (i) Level and wording

**The record may state** (clean compile, standard axioms, given that 228 stands): in Lean, for coprime p, R ≥ 1,
b = pR, any lower root (any integer y), any splits r+k = r'+k' = j with m = k+n+1, m' = k'+n (so both block-width
cases of the record), any inverses of R^i mod p^i and R^q mod p^q: the killed draw (2) at (i, n+1) stopped after its
first n pairs, weighted by M_j, equals the killed draw (2) at (i−1, n), as measures on the 2q shared letters (any
complex payoff), and averaged over the roots with deadline payoffs clipped at q it equals 228's `drawn` at depth
q (`adjacent`, `deadlines`): **O §6's sentence "(2) at (i,h) and (i−1,n) have the same lower depth j; their draw
processes agree through the first n pairs … including the cap rule" and C4.44 §3.1's last sentence, for the killed
draws.** Per root, 0 ≤ (short mass) − (long mass) ≤ M_j, = 0 when every bin count + 2(n+1) ≤ ⌊p/2⌋; and
ν_i 1 ≥ ν_(i−1) 1 − E_j − 2ε, ε ≤ p^(−(i−1)/(1000N)), E_j = ν_j{∃ bin: λ_j − H_s ≥ 1/10}, under λ_j ≥ 3/4 and
20(n+1) ≤ p, on N = 1 (R² ≤ p^15, widths ⌊a/100⌋, n = 800, i − 1 ≥ 160,900) and N = A+1 (R ≤ p^A, widths
⌊a/(100(A+1))⌋, any n ≥ 1, the two width conditions; covers C4.37 at A = 9 and any A, and C4.44 under R4), with p
prime ≥ 5, a₀ < p prime to p, 100^(2000N) ≤ p³: **O §7's mass step, with its exceptional term left as E_j.**
**Rests on writing:** E_j ≤ ν_j{D_j ≥ 1/10}; the conditions in the recorded ranges ((d), checked here); the bound
p^O(1)e^(−p^(1/4)/10) on ν_j{D ≥ 1/10}; the summation over at most p^8 steps and O §2's start; the reading of 228's
`draw` as the uniform-spare-letter draw (228 (c′)); the identity killed = unkilled with indicator (228 (d)).
**Must not state:** that the draw continued without killing, the last pair drawn without killing, or the step
"drop just the last pair's survival requirement" for exponential tests is in Lean; that O §6 as a whole, the drift
(4), the recurrence (6), §6.1–6.2, the bound on the exceptional mass, the mass conclusion ν_s 1 ≥ 1 − o(1), O's
theorem, C4.37's transfer, C4.44's (4), the chain C4.36 to C4.44, or conjecture 4 is proved or advanced.
**Target B, what is left of step (3), in order:** (1) Q and the pathwise identity with J (228 (d)); (2) the
last-pair kernel under Q and the drop-survival inequality for nonnegative payoffs; (3) moving deadline payoffs from
q to i (S_+ vs S_−); (4) the drift (4) (O §5, C4.44 §3.2); (5) (6) with §6.1–6.2 (Potential/Budget lemmas exist);
(6) the bound on E_j from (8); (7) the summation of §7 with the start of §2 and the inclusion of (d).

## Lean scan, compile report, what I re-derived, rule notes

Scan of the eleven files for the brief's rule-5 terms: **no hit.** Lean not compiled by me. The compile report
`contrib-checks/compile-2026-12-29a/REPORT.md` existed when these verdicts were written (it appeared during my
work; read after my (a)–(e) were formed): all eleven modules exit 0, standard axioms (`same_low` without
Classical.choice), and its printed statements of `roll`, `paid`, `allowed`, `slack`, `live`, `exceptional`,
`adjacent`, `prefix_law`, `deadlines`, `both`, `exit_mass`, `difference`, `conditional`, `live_eq`, `loss`,
`observed_loss`, `depth_step`, `fixed_step`, `variable_step` agree with my reading above in every hypothesis (it too
notes that `paid` takes n steps whatever m − k is, and that the short side of `deadlines` is literally `drawn`).
Its sha256 prefixes agree with mine for all eleven files. **Re-derived on paper:** (a)–(e) as written, every
tactic step of `stopped`, `couple`, `same_low`, `both`, `live_eq`, `enough`, `depth_step` at the level of the
mathematics. **Recomputed by program:** (d) constants (`constants.py`), (g). **Only read:** 228's lemmas used as
cited (`indicated`, `distinct`, `full_bin`, `probability`, `pair_mass`, `remaining`, `fixed400`, `fixedA`), whose
statements I took from the 228 compile report. **Rules:** one M4 run of mine stopped on a big-integer printing limit;
its error file was deleted unread beyond the last lines (shown with the home path replaced), the script fixed and
rerun; busy count 0 before each of three starts; all runs foreground, under a minute, nice 19, enumerations bounded
in-script. Nothing of mine runs on ivory or the M4. Nothing read under `contrib-checks/pr232/B/` or `CHECK-B.md`.
