# Check A of pull request 240 (`contrib/lumen/final-hits/`, claim 239)

Referee A. Read in full: `NOTES.md` (150 lines), the five Lean modules (386 lines), `check.py` (105) and
`reproduce.sh` (55), read, not run; issue 239 (read only). Cited Lean sources read as statements: `FreeLetter`,
`FreePair`, `FreeRun` (C4.51), `Couple` (`roll`, `agree`, C4.49), `PathMass`, `Remaining`, `Readout`, `Choices`,
`RadixDraw` (C4.47), `Offsets` (`offset`, `available`), `Original` (`offsetStep`), `Classes`, `Completion`
(C4.50). Recorded texts: O = `offset-words/NOTES.md` §3.4, §4, §5, §5.1, §5.2; C4.44 = `low-sampler/NOTES.md`
§3.2; C4.52 entry of `EXPERIMENTS.md`; `pr234/CHECK-A.md`, `pr236/CHECK-A.md` (verdicts). **Lean not compiled by
me.** `A/FIRST.md` was written before any proof of `final-hits/` was opened. Own program: `A/hits_a.py` (exact
rationals, written from the Lean definitions), run on the M4; outputs `A/results-small.txt`, `A/results-big.txt`,
`A/results-pr.txt`, `A/results-blocks.txt`; threshold arithmetic `A/e_numbers.txt`.

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded sentence it is to replace (O §5.1 lines 386–393 and
442–444; the matching sentences of C4.44 §3.2). Every named statement was re-derived from the Lean sources and
the cited definitions, and checked exactly on small cases with my own program (h); per point (a)–(i): sound.
Limits the record must carry (none a defect of the files):
- **(L1)** The bounds are one-sided with the constant 9^(n+1) (the last pair's rates charged too: the single hit
  is 3 times the record's 6·9^n/b). They are not (5) and not the density with both bounds and relative error
  λ_j^(−2n)(1 + O(D + 1/p)); the union over the a positions of a test and the change of λ^a, which turn the
  single hit into (4)'s middle bound, are not in Lean.
- **(L2)** The hypotheses hold on the recorded ranges only for p beyond explicit thresholds (p ≥ 9611 at n = 800,
  p ≥ 13559 at n = 1129) and the bounds are below 1 only for b > 2·9^(n+1) (single) resp. b > 2·3^(n+1)
  (joint); all four cases of the notes' table have single bounds ≥ 1. The record's ranges (ln p ≥ 7.6·10⁷)
  meet both by far.
- **(L3)** `compare_blocks` with l = n is the record's "density bounded by 3^(2n) relative to two independent
  ordinary words" as a domination for nonnegative payoffs of the two blocks: this closes the gap (L1) of
  `pr236/CHECK-A.md`. The identification of `words p R l 1 A` with the record's class rests on the word model of
  C4.45–C4.47 (A = ⌊w̄/b^k⌋ of the current word), as before.

## (a) Statement audit

Scan of rule 5 over the five files: no hit (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: none). New definitions
only `likelihood`, `start`, `block`, `readBlock`, `hit`; everything else is imported, not copied: `run`, `rate`,
`under`, `density`, `retained`, `at_most_three` (C4.51), `roll`, `agree` (C4.49), `turn`, `shift`, `value`,
`path`, `digit`, `legal`, `used`, `freeze`, `turn_step` (C4.47), `words`, `residue`, `counts`, `ordinary`,
`mem_band`, `mem_shift`, `place`, `Narrow.digit` (C4.50), `radix`, `offsetStep` (C4.45/46). 24 public theorems
(7 + 6 + 4 + 4 + 3), as the notes say. Notation: b = pR, j = 2r + 2k, d = path x v (lower letters x, then square
digit of v.1 and cube digit of v.2 at each position, units first), ρ(d,n,z) = p/(m_c − q_c(d,n)) if z is nonzero
and not among d_0..d_(n−1), else 0 (m_c = p − [c = 0], natural subtraction, x/0 = 0), c = z mod R.

| Lean | ordinary mathematics (every hypothesis) | recorded text it replaces |
|---|---|---|
| `likelihood d j t` | L_t = ∏_(i<t) ρ(d, j+i, d_(j+i)) | the 3^(2n) density's integrand (O §5.1 l.386) |
| `positive_or_zero` | L ≥ 0 | – |
| `extend_legal` | legal d j, L_t(d) ≠ 0 ⇒ legal d (j+t) | – |
| `coarse` | legal d j, under d j (q_c ≤ ⌊p/2⌋ ∀c), 3(⌊p/2⌋+2l) ≤ 2p, t ≤ 2l ⇒ L_t ≤ 3^t | "density bounded by 3^(2n) … lower bound p/3" (O §5.1) |
| `agree_likelihood` | d, e agree below j+t ⇒ equal L_t | – |
| `pair_step` | j+t = 2r+2k, k < m: L_(t+2)(path x (turn w k a b)) = L_t(path x w)·density | – |
| `weighted_roll` | k+l ≤ m, j+t = 2r+2k: L_t·run(f) = roll(L_(t+2l)·f) | – |
| `endpoint` | k+l ≤ m, any f: Words → ℂ: run(f, l, k, w) = roll(L_(2l)(path x ·)·f, l, k, w) | likelihood-ratio form of O §3.4's draw |
| `unroll` | k+l ≤ m: roll f = E_(a,b<p^l) f(turn w k a b) | – |
| `start`, `block`, `readBlock` | A = ⌊w̄/b^k⌋ (w̄ the canonical representative), block = A mod b^l, readBlock = block of shift w k a | – |
| `actual` | k+l ≤ m: readBlock = (A + R^(m−k)·a) mod b^l | – |
| `inject` | gcd(p,R)=1, k+l ≤ m: a ↦ readBlock injective on [0,p^l) | – |
| `image_words` | same: image = W_l(A) = {v < b^l : v ≡ A mod R^l} | O §3.4 "two independently uniform words in these classes" |
| `uniform_blocks` | same, any f: roll f(block v.1, block v.2) = E_(W_l(A_1)) E_(W_l(A_2)) f | O §5.1 "two independent ordinary words" |
| `last_digit` | digit n of block w k (n+1) = digit w (k+n) | – |
| `exact_hit` | any n, C, letter z, predicate P: #{x ∈ W_(n+1)(C): P(x mod b^n), digit_n x = z} = #{u ∈ W_n^R(C − b^n z): P(u)} | the count behind "O(1/R)·3/p" (O §5.1) |
| `hit`, `hit_nonneg` | indicator of digit_n x = z; ≥ 0 | – |
| `hit_mean` | E_(W_(n+1)(C)) hit = N/p^(n+1), N = #W_n^R(C − b^n z) | – |
| `hit_bound` | R ≤ p^n: that mean ≤ 2/b | "prescribed last offset O(1/R)" × "3/p" (O §5.1), at the proposal |
| `total` | gcd = 1, k+l ≤ m, legal, under at j, 3(⌊p/2⌋+2l) ≤ 2p ⇒ run(1) = 1 | O §3.4 "draw to the end without killing" |
| `dominate` | k+l ≤ m, legal, under, hp; f ≥ 0 real: Re run(f) ≤ 3^(2l)·roll f | O §5.1 l.386 (with the last pair) |
| `compare_blocks` | + gcd = 1; f ≥ 0 on pairs of blocks: Re run ≤ 3^(2l)·E_(W_l(A_1))E_(W_l(A_2)) f | O §5.1 l.386–388, C4.44 §3.2 "density at most 3^(2n) against the reference words" |
| `product_bound` | + f, g ≥ 0, E f ≤ A, E g ≤ B: Re run(f(blk_1)g(blk_2)) ≤ 3^(2l)AB | – |
| `read_hit`, `unit_mean` | hit of the block = [digit v (k+n) = z]; E 1 ≤ 1 | – |
| `final_hits` | gcd = 1, k+n+1 ≤ m, legal and under at j, 3(⌊p/2⌋+2(n+1)) ≤ 2p, R ≤ p^n; any letters z, y; C = 9^(n+1), q = 2/b: run(1) = 1, Re Pr(X=z) ≤ Cq, Re Pr(Y=y) ≤ Cq, Re Pr(X=z, Y=y) ≤ Cq² | O §5.1 l.389–393 ("either last letter hits a specified value with probability O(1/b)") and l.442–444 (double hit O(1/(bp))); C4.44 §3.2 "a specified letter costs at most C_n/b", "double hit costs C_n/(bp)" |

`run` is C4.51's draw continued without killing: proposals a, b uniform on [0,p) at position k are the p letters
of the bin fixed by the current word (`same_bin`, `distinct`), weighted by ρ, square first, the cube's rate
evaluated on the path that already contains the new square (`density` with j and j+1; `ordered`), so each letter
is uniform among the unused nonzero letters of its bin, no killing. `roll` is C4.49's independent proposal average
(no weight). X = digit of v.1 at position k+n, Y = digit of v.2 at k+n, v the endpoint after h = n+1 pairs
started at position k: the square and cube letters drawn at the LAST pair of the block (path indices 2r+2k+2n and
+1). The event X = z is the record's "a slot hits z at the last pair" without the avoidance requirement of (5),
i.e. an upper bound for the hit events of (4)'s middle bound, (5)'s left side and §5.2's double hit.
Differences from the notes: none of substance. The issue's title says "OPEN B(3)", the notes "B(1)"; the
assignment's B(1) is right.

## (b) The likelihood

Re-derived. On the radix tree, the shift at position k changes only digits ≥ k of each word (`old`, `freeze`), so
every path entry below 2r+2k is the same at every later node and at the endpoint; ρ at index j+i depends only on
d_0..d_(j+i) (`rate_eq`), hence the factors collected along the way equal the factors computed on the endpoint
(`agree_likelihood`). `pair_step` appends the square's rate at 2r+2k and the cube's at 2r+2k+1 on the turned
path, which is C4.51's `density` (cube with the square removed). `weighted_roll` by induction on l carries the
accumulated factor in front; `endpoint` is the case t = 0. Hypotheses: only k+l ≤ m (for `turn_step`); no cap,
no room, no coprimality: true without them (my program: identity leafwise and for a random complex payoff in
every case, including the case with no room where run(1) = 0, see (h)). Rates: p over the spare count
m_c − q_c for an unused nonzero letter, 0 otherwise; `remaining` shows m_c − q_c = #spares on a legal history
(the zero letter is excluded from the bin of residue 0, which has p − 1 nonzero letters: `before`). **Residue 0,
exactly:** with q_c(j) ≤ ⌊p/2⌋ and at most 2l − 1 earlier letters inside the block (`growth`, n < j+2l),
#spares ≥ (p − 1) − ⌊p/2⌋ − (2l − 1) = p − ⌊p/2⌋ − 2l, and 3(p − ⌊p/2⌋ − 2l) ≥ p ⇔ 3(⌊p/2⌋ + 2l) ≤ 2p: the
hypothesis is exactly what bin 0 needs at the last letter (the −1 of bin 0 is absorbed by the 2l − 1); other bins
have one more spare. The bound is attained: in my case p = 21, R = 10 (bin 0 at the cap, both starting offsets
0) the largest rate on a positive branch is @@RATE21@@. `extend_legal`: a nonzero likelihood means every factor
is nonzero, so every new letter is fresh (nonzero, unused): legality propagates. "under" (q_c ≤ ⌊p/2⌋ for every
c, a count equal to ⌊p/2⌋ passes) is used at index j only; afterwards only `growth` (q_c(n) ≤ q_c(j) + (n − j)),
so the bound survives passing the cap inside the block (my cases with the cap crossed on positive branches).
Sound.

## (c) The uniform blocks

Re-derived. value(shift w k a) = (w̄ + b^k R^(m−k) a) mod b^m; dividing by b^k and reducing mod b^l: since
b^(k+l) | b^m the outer reduction drops out (`Nat.mod_mod_of_dvd`), and ⌊(w̄ + b^k X)/b^k⌋ = A + X, so
readBlock = (A + R^(m−k)a) mod b^l (`actual`), carries and wrapping included. R^l | R^(m−k) needs l ≤ m − k:
then readBlock ≡ A mod R^l. Equal blocks ⇒ R^(m−k)(a − a′) ≡ 0 mod p^l ⇒ a ≡ a′ (gcd(R,p) = 1), a, a′ < p^l
(`inject`); W_l(A) has p^l elements (`ordinary`), so the image is all of it (`image_words`); `unroll` merges the
l pairs of indices into a, b < p^l by radix (`turn_step`), so under the proposal the two blocks are independent
and uniform on W_l(A_1) × W_l(A_2) (`uniform_blocks`). The frozen prefix (digits below k) enters only through A
= ⌊w̄/b^k⌋ (higher digits of the CURRENT word, the frozen digits are below the block and unchanged) and the
history in `legal`/`under`; carries are inside the "mod b^l". R = 1 (class = everything), k = 0, l = m − k, l <
m − k, composite R (6, 10, 4, 9), wrapping: checked exactly (h). The block read without A (mutant) equals the
class only when A ≡ 0 mod R^l; the class modulo R^(l+1) never equals the image (sizes differ) when R > 1. Sound.

## (d) The exact count

Re-derived. For u < b^n, u + b^n z < b^(n+1), (u + b^n z) mod b^n = u and its digit n is z (`place`); u + b^n z ≡
C mod R^(n+1) ⇔ u ≡ C − b^n z mod R^(n+1) (`residue` = C + (R^(n+1) − (b^n z mod R^(n+1))), `mem_shift`, natural
arithmetic correct for every C, z); the inverse is v ↦ v mod b^n. So the top digit is fixed completely and N = #{u < b^n : u ≡ C − b^n z mod R^(n+1)}, P arbitrary. Against
C4.50: `fibres` counts an OFFSET s (the p letters s + Ri, i < p): p·#W_n^R(a_s); here one letter: #W_n^R(C − b^n z);
all p letters of offset s have the same class (b^n R i ≡ 0 mod R^(n+1)), so the two are consistent and "no
multiplicity p" is right. `counts` with D = R: NR < p^n + R and p^n <
(N+1)R (strict, both directions right). `hit_mean` = N/p^(n+1) (the class has p^(n+1) words). `hit_bound`:
N·b = NR·p ≤ (p^n + R − 1)p ≤ 2p^(n+1) − p when R ≤ p^n, so ≤ 2/b, strict in fact. The factor 2 is needed: the
mean is N/p^(n+1) > 1/b exactly when NR > p^n, which happens for some class whenever R > 1 (then R ∤ p^n; classes with the ceiling count);
e.g. p = 3, R = 2, n = 1: N = 2, mean 2/9 > 1/6; over my grid the largest mean is 1.78/b (p = 3, R = 8, n = 2) and
the limit (p^n + R − 1)/p^n·(1/b) approaches 2/b as R → p^n. n = 0: R ≤ p^0 forces R = 1 (then N = 1, mean
1/p = 1/b). Without the width condition `exact_hit`, `counts`, `hit_mean` remain true (no hypothesis), and the
mean is ≤ (p^n + R − 1)/(p^(n+1)R) ≤ 1/p, which can exceed 2/b: for R > 2p^n some class has N = 1, mean 1/p^(n+1) > 2/b (p = 5, R = 2, n = 0:
1/5 = 2/b exactly). Sound.

## (e) The final bounds

Hypotheses of `final_hits` (one line): gcd(p,R) = 1, p, R > 0 (NeZero); k + n + 1 ≤ m; the 2r + 2k path letters
below j legal (distinct, nonzero); q_c ≤ ⌊p/2⌋ for every residue c at j; 3(⌊p/2⌋ + 2(n+1)) ≤ 2p; R ≤ p^n; any
z, y (zero, used letters, z = y, equal offsets all allowed). `total` from C4.51's `retained` (⌊p/2⌋ + 2l + 1 ≤ p
follows from 3(⌊p/2⌋+2l) ≤ 2p, p > 0: ⌊p/2⌋ + 2l ≤ 2p/3 < p). Equal offsets and a start at the cap are allowed
(under has ≤); my cases include both, and z = y gives probability 0 for the joint (fresh). Proof: `product_bound`
with l = n+1 and (hit, 1), (1, hit), (hit, hit), `hit_bound` at each block class, so the constant is 9^(n+1)
(the rates of the last pair are charged too), single 2·9^(n+1)/b, joint 4·9^(n+1)/b².
**Ranges** (exact, `A/e_numbers.txt`). 3(⌊p/2⌋ + 2h) ≤ 2p holds for every p ≥ 9611 at n = 800 (smallest p 9609)
and every p ≥ 13559 at n = 1129 (A = 9); in general for p ≥ 12h + 3. R ≤ p^n follows from R² ≤ p^15 (n = 800)
and from R ≤ p^A with A ≤ n (C4.48's block length n = (A+1)t + A + 10 > A). The single bound is below 1 iff b >
2·9^(n+1): ln(2·9^801) = 1760.7, ln(2·9^1130) = 2483.6; the joint iff b > 2·3^(n+1) (log10 382.5 at n = 800).
On the record's ranges (C4.52: ln p ≥ 76,140,000 at n = 800; ln p ≥ 10⁴(A+1)²(n+46) on the growing range, e.g.
1.175·10⁹ at A = 9 against 2483.6) both bounds are far below 1; for p of moderate size they are vacuous (all
four cases of the notes' table: single bound 2, 1.76, 1.08 ≥ 1).
**Against the record.** Record single hit: 3^(2n)·(offset ≤ 2/R)·(3/p) = 6·9^n/b; Lean 18·9^n/b (factor 3,
the last pair's rates). Record double hit O(1/(bp)), constant ≈ 18·9^n (one offset, two 3/p); Lean 36·9^n/b²:
smaller iff b > 2p, i.e. R ≥ 3, and of order 1/b² ≤ 1/(bp) always; for §5.2 (double-hit error O((D+1/p)/b))
either suffices. Neither is (5): (5) is the two-sided asymptotic (bλ_j)^(−1)(1 + O(D + 1/p)) with early
avoidance; this is a one-sided bound with constant 9^h. It replaces O §5.1 lines 386–393 (the density 3^(2n),
the offset probability O(1/R), the conditional 3/p, the conclusion O(1/b) for either last letter: hence the
middle bound E|Z| ≤ C/b of (4) up to the union bound over the a positions and the deterministic change of λ^a,
which are not in Lean) and lines 442–444 (double hit), and the same sentences of C4.44 §3.2 ("density at most
3^(2n) … a specified letter costs at most C_n/b"; "a specified double hit costs C_n/(bp)"). It does not replace
O §5.1 lines 396–441 (the case D < 1/10, the density λ_j^(−2n)(1 + O(D+1/p)), the product of test values, the
disjointness and avoidance loss, (5)), §5.2, the last bound of (4), nor C4.44's (b λ_j)^(−1)(1 + O(C_n(D_j+1/p)))
and the deadline sandwich. Note: (4)'s middle bound in the record is for the case D ≥ 1/10 too (lines 396–397):
the Lean bound covers that use as well, since it has no discrepancy hypothesis. Sound.

## (f) Delivered and left

Delivered of target B step (1) (OPEN: the density of the first n pairs relative to two reference words with
BOTH bounds, its product with the offset mass and the product loss, the last letter and (5) with the double hit,
§5.2, the Taylor step, under λ_j ≥ 3/4 and deadlines beyond the step): (i) the UPPER half of the density, as a
domination by 9^l of the continued draw by the two independent ordinary words of C4.50 for every nonnegative
payoff of the two blocks (`compare_blocks`, l = n: the record's 3^(2n); l = n+1 with the last pair), which closes
the gap (L1) of `pr236/CHECK-A.md` (the join to 234's words); (ii) the coarse single and double hit at the last
pair. Left, in the order a formalisation must go: the lower half and relative error of the density,
λ_j^(−2n)(1 + O(D + 1/p)), on distinct words in S (needs the bin discrepancy D, i.e. the tests of 234 as
centred quantities, and the cap not intervening when D < 1/10); its product with the narrow offset mass of 234
(`offset_mass`, `fibres`) and `product_loss`; the conditional last letter (pλ_j)^(−1)(1 + O(D+1/p)), equal
offsets by sampling without replacement; (5); the union over the a positions and §5.2 with the deadline
sandwich of C4.44; then (4) (all three bounds), the bound on T of C4.52, the Taylor step, (6). Rests on: 236
(`run`, `retained`, `at_most_three`), 234 (`words`, `counts`, `ordinary`, `residue`, `mem_shift`, `place`), 232
(`roll`), 228 (`turn`, `freeze`, `path`), all standing (compiled, audited twice).

## (g) Issue 239's kill rules

Actual shifts with carries and a frozen prefix: met (`shift`, `value`, `actual`; A of the canonical
representative; frozen digits in the history). Arbitrary retained histories: met (any x, w with legal and under
at j). Sufficient room for p/3: met as the explicit 3(⌊p/2⌋ + 2h) ≤ 2p. Square first: met (`density`, `ordered`).
Equal offsets, composite R, continuation past the cap: met (no hypothesis excludes them; my cases). Rounding and
width exposed: met (`counts` both directions; R ≤ p^n named; n = 0 forces R = 1). Explicit constant at most
exponential in the block length: met, 9^(n+1) (with 2 and 4). Single and simultaneous hits against exact
enumeration with a nonzero freeze: met by `check.py` (cases 2–4 have k ≥ 1 and nonzero frozen digits) and by my
program; but see (i): the single bounds there are vacuous. Missing link isolated: not needed (no failure); the
notes name what is left. The relative-error estimate (5) is left separate, as the issue says.

## (h) Own programs

`A/hits_a.py` implements the Lean objects literally (word in [0, b^m), shift by b^k R^(m−k) a mod b^m, `path`,
`fresh`, `used`, `available`, ρ with natural subtraction and x/0 = 0, `density`, `run` as the recursion over
a, b < p with intermediate words, `roll`, L_t on the endpoint), exact rationals, one process, nice 19, on the M4.
**Exact counts** (12 triples (p,R,n): R ∈ {1,2,3,4,6,8,9}, n ∈ {0,1,2}, width met and failing; every class C mod
R^(n+1), every letter z): the bijection of `exact_hit` and both rounding inequalities hold everywhere; largest
mean ≤ 2/b in every triple; the 1/b mutant fails in every triple with R > 1 (e.g. p = 3, R = 2, n = 1: 2/9 > 1/6).
**Continued draw** (case: p, R, m, k, h; features): @@CASES@@
In every case: endpoints distinct (radix injective); `endpoint` leafwise (run weight = L_(2h)(endpoint)/p^(2h)) and
for a random complex payoff; the block image of each slot = the formula (A + R^(m−k)a) mod b^l = W_l(A), the pair
of blocks takes every pair of classes once; no zero letter and X ≠ Y in the final law. Mutants: the cube's rate
without the square's removal changes the final law in every case with both letters able to fall in one bin and
leaves it unchanged when the two bins differ throughout (width-fails, offsets 0 and 3), as it must; the zero
letter counted as a spare changes the final law in every case; the block without the frozen prefix fails exactly
when A ≢ 0 mod R^l; the class mod R^(l+1) fails whenever R > 1 (and when R = 1 it differs too, size b^0 vs …, see
results); hit_bound's 1/b fails at the proposal (above); C = 9^n fails only at n = 0 (R1-cap: Pr(X = z) = 1/4 >
2/9 and joint 1/12 > 4/81): for n ≥ 1 it cannot fail, since the true single hit is at most (2/R)(3/p) = 6/b <
2·9^n/b; the joint with 2C/b² in place of 4C/b² and the joint with one factor 1/b are weaker or equal in the
reachable cases: room factors are listed per case. Cases without the hypotheses (no-room-true: bin 0 of p = 5,
R = 2 exhausted, run(1) = 0, `endpoint` still exact; no-room: not under, largest rate 5 > 3; below-hp-p7:
largest rate 7/3) show the identities hold without hypotheses and that the rate bound needs them.

## (i) The contributed `check.py`

What it tests: (1) the block image of every shift equals the class mod R^l (genuine); (2) the per-letter counts
against the residue progression and |N·R − p^n| < R (genuine, both rounding directions not separately: only the
absolute form); (3) the final-pair law computed two ways, by its own code, not the Lean objects: endpoints
weighted by 1/∏ falling factorials of the bin sizes (this is the likelihood identity composed with uniform blocks,
using that the product of 1/spares along a legal path depends only on the bin counts), and a record-style draw
that recomputes each offset from the residue; equality of the two is a genuine test of `endpoint` +
`uniform_blocks` in its own encoding; (4) den·9^l ≥ p^(2l) on legal endpoints (genuine form of `coarse`).
Vacuous or weak: the single bounds 2C/b are ≥ 1 in every case where checked (2, 1.76, 1.08) and case 2 is skipped
(width fails), so they cannot fail; the joint bounds (0.44, 0.038, 0.014 against observed maxima far below) are
loose; `z != y` is automatic; no mutant is run. It does not evaluate Lean's ρ with natural subtraction and x/0 =
0, nor any case without room. Counts of positive ordered pairs: @@PAIRS@@

## (j) The record

Given a clean compile and given that 234 and 236 (and 228, 232) stand, the record may state: "Proved in Lean,
contributed (`Lumen.Hits`): for positive coprime p, R, b = pR, any lower root of r pairs, words of length m and
k + l ≤ m, the draw continued without killing (C4.51) through l pairs from position k equals C4.49's proposal
average weighted by the product of the 2l rates read on the endpoint path, for every complex payoff, with no cap
or room hypothesis (`endpoint`). If the 2r + 2k earlier letters are distinct and nonzero, at most ⌊p/2⌋ in each
residue class mod R, and 3(⌊p/2⌋ + 2l) ≤ 2p, it has total mass 1 and, for every nonnegative payoff of the two
l-digit blocks read at position k, is at most 9^l times the average over two independent uniform words of the
ordinary classes W_l(⌊w_i/b^k⌋) of C4.50 (`compare_blocks`; l = n is O §5.1's density bound 3^(2n), as a
domination). With l = h = n + 1 and R ≤ p^n, for any letters z, y the last square and cube letters X, Y of the
block satisfy Pr(X = z), Pr(Y = y) ≤ 2·9^(n+1)/b and Pr(X = z, Y = y) ≤ 4·9^(n+1)/b² (`final_hits`). The
hypotheses hold on the recorded ranges for p ≥ 12(n+1) + 3 (n = 800: p ≥ 9611); the bounds are below 1 once
b > 2·9^(n+1), which the recorded ranges (ln p ≥ 7.6·10⁷) meet. This replaces O §5.1 lines 386–393 (coarse single
hit) and 442–444 (double hit; 1/b² ≤ 1/(bp)), and the same two sentences of C4.44 §3.2."
It must not state: the density with BOTH bounds or with relative error λ_j^(−2n)(1 + O(D + 1/p)); (5); (4), any
of its three bounds as such (the union over the a positions and the change of λ^a are not in Lean); §5.2; a
bound on T (C4.52); the Taylor step; (6); the chain; conjecture 4 (decided by nothing here, as the notes say).

## Compile report, rules

Compile report `compile-2026-12-29d/REPORT.md` (recorded by the coordinator; read after my verdicts were written):
all five modules and the check file exit 0, no warning, 24 theorems on the three standard axioms; its five
sha256 equal mine of the working copy; its printed statements agree with my reading line by line (including
that `dominate` needs no coprimality and `exact_hit`, `hit_mean` need only R ≥ 1). No difference.
Rules: nothing computed on ivory beyond second-long `python3 -I -B` edits and the threshold arithmetic under
`timeout 20`, `nice -n 19`; nothing under `/tmp`; all computation on the M4 in my folder, one process at a time,
nice 19, the busy count read before each start (0 each time; once it shared a call with an `rm` of my own file
and was repeated alone before the start). My first detached run crashed at once on an empty maximum; its output
contained a traceback with a home path: it was read masked and deleted on the M4, not copied. One `date -u` was
read at 07:08 UTC while a run was pending, which the rules count as a clock reading while waiting.
@@RULES2@@
