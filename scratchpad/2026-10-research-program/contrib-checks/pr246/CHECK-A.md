# CHECK-A, pull request 246 (`contrib/lumen/avoidance-law/`, claim 245, namespace `Lumen.Avoid`)

Referee A; Lean not compiled by me; working copy containing `5a6c5913`. [P] proved here in writing, [R] read,
[C] computed by my programs (`pr246/A/`), [J] judgement, [N] not checked. `FIRST.md` precedes Lean proofs, check.py.

## Verdict

**PROVED AS STATED (as Lean statements read against the record), with the two qualifications below on what the
record may say.** No error, no false statement, no counterexample, no hypothesis that nothing satisfies.
Errors or gaps first:

1. **No error found** in any of the 31 statements or 12 definitions; every step of the assembly re-derived [P]; the
   identities `identify` and `proposal` hold exactly in every case I enumerated [C].
2. **Gap of linkage, not of mathematics [J].** `estimate_five` takes u and D as free parameters with `Balanced` and
   `WordTests` as hypotheses. With u = λ_{r+k} = 1 − 2(r+k)/b and D the record's D (max over ALL tests at the start
   of the block, C4.36 §5 line 360) both hypotheses are exactly instances of the record's definition of D (bins, and
   the two length-n word families of §4, for every class, absolute deviation from λ^n), so nothing beyond D ≤ 1/10 is
   assumed that (5) does not assume. But no Lean statement connects the record's indexed test family to the two
   predicates; the notes say so (l. 210-211).
3. **Size [C][J].** K_800 ≈ 1.7·10^486, K_1129 ≈ 2.9·10^684: the estimate has content (bound < 1/10) only for
   D + 1/p ≤ 10^(−488) (n = 800) or 10^(−686) (n = 1129); with `precise` 10^(−287) and 10^(−403). The thresholds of
   `precise` are set entirely by C4.54's coefficient 4((3/2)^T − 1)·T (10^285.9 at n = 800), not by the reference side.
   At fixed n this is the record's O(D + 1/p) with an exp(O(n)) constant; it says nothing unless D is that small.

## (a) Statement audit against (5) of C4.36 §5.1 (offset-words/NOTES.md l. 413-440) and C4.44 §3.2

Each named statement [R: the six files, line numbers as in the working copy] and its reading [P]:

- `alphabet d j` (PathEvent 17): values of the letters fresh at j = unused nonzero letters = the record's S.
  `mem_alphabet`, `same_alphabet` (24: equal alphabets for paths agreeing below j): correct.
- `read_digit` (34): digit i of `block w k l` is digit k+i of w, i < l. `fresh_pair` (41): fresh at j+1 iff fresh at j
  and not the letter at j. `read_pair` (52): letters 2r+2k+2i, +1 are digits k+i of the square, cube words (square
  first). `fresh_block` (58), `legal_block` (78): see (b). All correct as statements.
- `pick` (EventLaw 14): digit k+n of the selected word (cube iff `second`) equals z, and digits k..k+n−1 of BOTH words
  avoid F. Read from the actual endpoint digits (C4.47's `digit` of the shifted `ZMod (b^m)` words); later shifts
  never change lower digits (`old`, Choices 18). Frozen digits and the lower letters are not required to avoid F
  (irrelevant: the record's F is a tuple in S). The other last letter may lie in F. This is the record's event.
- `payoff`, `orient` (selected word first), `miss`, `reverse_meets` (EventLaw 18-31): correct. `probability` (RelativeHit 15): `(run x payoff (n+1) k w).re`, C4.51's `run` (FreeRun 13): the proposal tree of
  C4.47 (each letter uniform over the p letters of its bin, square then cube at each pair) weighted by
  `density` = rate(square)·rate(cube), rate = p/(available − used) on fresh letters, 0 otherwise (FreeLetter 16,
  FreePair 12). Under `Balanced` no bin empties (C4.54 `ample`, `certain`), so each letter is uniform among the
  fresh letters of its bin, the cube seeing the square's letter: the record's draw without killing, square first.
- **Is `probability` the probability of (5)?** Yes, for each slot: C4.51's continued draw from the frozen history;
  slot `second` of pair n (digit k+n) equals z; pairs 0..n−1 avoid F; last pair not required to; z ∈ S, z ∈ F,
  |F| ≤ n ("a further fixed set of at most n letters ... Here the set can include z"). [C] P = 1/s at R = 1.
- **u:** free real with 3/4 ≤ u ≤ 1 and the hypotheses. The record's λ_j = 1 − 2j/b with j = r + k pairs used
  (2r + 2k letters, zero not counted, as in `check.py` l. 23 and the notes l. 33-34) is admissible exactly when the
  record's D-bounds hold with λ_j. The zero deletion: bin 0 has p − 1 available letters (`available`, Offsets 12), so
  its fraction carries the extra 1/p inside D, as in the record ("the initial deletion of zero gives only an O(1/p)
  error", l. 356-357, the bin test being |S ∩ bin|/p). **The factor b·u** is the record's (bλ_j)^(−1) inverted:
  |b·u·P − 1| ≤ K(D + 1/p) is P = (bu)^(−1)(1 + O(D + 1/p)), nothing else (no further factor; b = pR is `(p:ℝ)*R`).
- The other named statements: (c) for `restricted` … `proposal`, (d) for `bin_card` … `reference`, (e) for the rest.
- C4.44 §3.2 (low-sampler/NOTES.md l. 278-292): "with early avoidance of any prescribed subset of that tuple
  containing the letter" is the same event (F ⊆ tuple, z ∈ F, |F| ≤ n); its D_j against targets u_j: for the plain
  word tests the target is λ_j^n as read there ("λ_j^{2n} + O(D_j + n²/p) by their tests"). [J] Whether every test
  of C4.44 with deadlines inside the block has target λ^n is C4.44's matter, not this PR's.

## (b) The identification

- `legal_block` [P]: given legality at the start, legality after i new pairs ⇔ every new letter is in S and the 2i new
  letters are pairwise distinct ⇔ both prefixes `good` (digits in S, no internal repeat) and not `meets`. The frozen
  prefix enters only through S (alphabet at 2r+2k) and the starting legality `hd`. `fresh_pair` at the cube step
  puts the square's letter of the same pair into the history: the cube is checked against it.
- The classes: `proposal` uses `start w.i k` modulo R^(n+1) (C4.53 `uniform_blocks`: the block of n+1 digits of a
  proposal endpoint is uniform on `words p R (n+1) 1 (start w.i k)`). Since a shift adds b^k·R^(m−k)·a, the class of
  w modulo R^m is preserved and the block's class modulo R^(n+1) is fixed by w's class and the frozen digits [P]:
  in the application the classes of §3.4 that the lower roots prescribe [R, offset-words l. 252-259].
- Position n of the block is digit k+n, the last of the n+1 drawn pairs (`last_digit`, Proposal 92).
- `identify` [P]: legal endpoint ∧ pick ⇔ `event` (LastLetter 17) on (selected block, other block). For
  `second = true` the pair is (cube block, square block); `event` asks the first word to end in z, both words good
  on n+1 digits, no common digit on n+1 digits (symmetric, hence `reverse_meets`), and both prefixes of length n to
  avoid F. Nothing is lost in the exchange: `event` is a property of the endpoint, symmetric except for which word
  carries z; the square-first ORDER is a property of the law, and it is carried by the density in `transfer`, which
  covers the entire last pair. "The cube sees the square's letter excluded" holds in the draw (rate at j+1) and in
  the event (¬meets at n+1 digits includes square-last ≠ cube-last). [C] pathwise check over the whole proposal tree
  (p^(2(n+1)) endpoints): 0 failures in every case, both slots, including gcd(p, R) > 1.
- `same_alphabet` is used in `restricted` on EVERY proposal endpoint v = turn w … (agreement below 2r+2k by
  `freeze`), legal or not; correct, since the restriction is applied inside the average.

## (c) The proposal mass

- `restricted`: restrict(payoff)(v) = 1[event(alphabet(w), orient(blocks of v))] for v agreeing with w below 2r+2k.
  `average_count`: the double average over the two word classes of that indicator = #pairs/p^(2(n+1)) (C4.50
  `ordinary`: each class has p^(n+1) words); for `second` via C4.56 `other_slot` (the swap bijection).
  `proposal`: roll(restrict payoff)(n+1) k w = refMass(orient(start w.1 k, start w.2 k)), through C4.53 `unroll`
  and `uniform_blocks` (`last_digit` inside `identify`); C4.49's `roll` is the plain proposal average. No
  conditioning on survival (no cap test anywhere; `restrict` is legality only), no division by the mass; zero mass
  is allowed (then `transfer` forces P = 0 and `reference` forces u^N ≤ δ, so the final bound is ≥ 1 [P]).
- H is C4.56's count with A, B the block classes, S the starting alphabet, the same F and z; for the cube slot
  (B, A). This M is exactly the M of C4.54's `transfer` (FineLaw 82: M = roll(restrict x (2r+2k+2l) f) l k w) at
  l = n+1, t = T, the same starting history and the same `Balanced` [R]. [C] Mroll = H/p^(2(n+1)) exactly in every
  enumerated case, both slots; the mutant with the classes NOT exchanged for the cube slot fails the identity
  (table below).

## (d) The reference side

- `bin_card`, `bin_limits` [P]: L = min, U = max spare count; `Bins` holds, U ≤ p; |L/p − u|, |U/p − u| ≤ D. Bin 0's
  lost letter 0 is inside D.
- `prefix_bound` [P]: q = H/(p|X||Y|); `full_hit` gives a·L ≤ H + c|X||Y| and H ≤ a·U with a = |X_good|·|Y_good|,
  so a₁a₂L/p − c/p ≤ q ≤ a₁a₂U/p (`divided`). Three D's: a₁ (narrow class X = W_n^R(residue(A, z))), a₂ (ordinary
  class Y = W_n(B)), and the bin (L or U): `prod_error` twice gives |a₁a₂ − u^{2n}| ≤ 2D, then |a₁a₂·L/p − u^{2n+1}|
  ≤ 3D (all factors in [0, 1]). Exponent N = n + n + 1 = 2n + 1. Correct.
- `scale_identity` [P]: p·R·H/p^(2n+2) = (R|X|/p^n)·H/(p|X|·p^n), using |Y| = p^n. `rounded`: C4.50 `counts` gives
  |R|X| − p^n| < R, so |V − 1| < R/p^n; V ≤ 2 from `width` (2R ≤ p^n by `Windows.enough`). `reference`:
  bM = Vq ≤ 2 and |bM − u^N| ≤ |V − 1|q + |q − u^N| ≤ R/p^n + 3D + c/p = δ [P].
- **`WordTests`** (CountLaw 18): for E ∈ {1, R} and EVERY C, |#good(W)/#W − u^n| ≤ D on W = words p R n E C (classes
  mod R^n and R^(n+1) in [0, b^n)). The record (§4 l. 297-300; §3.3 l. 234-236: H(S) = Pr(distinct, all in S); §5
  l. 355-360: D = max over all H of |H(S) − λ^{a_H}|) supplies exactly this: same D, absolute, every class. Only two
  classes per slot are used (stronger than needed, harmless). Empty W (0/0 = 0) excluded by `Windows.enough`.

## (e) Combination and sizes

- `combine` by hand [P]: from |u^T P − M| ≤ EM (transfer), multiply by b: |b u^T P − bM| ≤ E·bM ≤ KE; then
  u^N|buP − 1| = |b u^T P − u^N| ≤ |b u^T P − bM| + |bM − u^N| ≤ KE + δ. `with_rounding`: K = 2; `precise`:
  K = u^N + δ, giving E + (1 + E)δ/u^N. Both correct.
- `extra_width` [P]: t = 0: cross gives R^{n+1}p^n ≤ b^{n−l} ≤ p^nR^n, so R = 1 and Rp = p ≤ p^n; t ≥ 1: top gives
  R^{n+1} ≤ b^{n−t} ≤ b^{n−1} (also for t > n, where b^0 = 1), so R^{n+1}·pR ≤ p^nR^n, i.e. R²p ≤ p^n. The notes'
  sentence (l. 143-145) is right. `ref_le`: R/p^n ≤ 1/p, c(n, f) ≤ c(n, n) = 6n² + 2n + 1, 1/p + 3D + c/p ≤
  (4 + c)(D + 1/p). `density_le`: 2E ≤ 8((3/2)^T − 1)T(D + 1/p) from D + T/p ≤ T(D + 1/p). `estimate_five`:
  1/u^N ≤ (4/3)^N. K_n = [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^N exactly as `constant` and the notes.
- **Size table recomputed exactly** [C] (`A/sizes.py`, `A/sizes.out`), least a with bound < 1/10 at x = 10^(−a):

  | n | T | uniform (K_n·x) | `precise` (ex + (1 + ex)(4/3)^N·d·x) | log10 K_n | log10 4((3/2)^T − 1) | log10 (4/3)^N |
  |---:|---:|---:|---:|---:|---:|---:|
  | 800 | 1602 | 488 | 287 | 486.23 | 282.70 | 200.03 |
  | 1129 | 2260 | 686 | 403 | 684.46 | 398.57 | 282.24 |

  Notes' table (l. 203-206) reproduced. C4.54's coefficient ≈ 10^282.7 at n = 800 (recorded "about 10^282"); C4.56's
  p ≈ 4·10^206 is the δ-part here ((6n² + 2n + 1)(4/3)^N ≈ 10^206.6); pr220 CHECK-C (b), C5: constants exp(O(n)).
  K_n = exp(O(n)) [P], so the bound IS the record's O(D + 1/p) at fixed n. [J] Loose by C4.54's (3/2)^T (heuristically
  the true error is O(T(D + T/p))); at R = 1, exactly evaluated, the bound exceeds the true error 500 to 8000 times.

## (f) Hypotheses against the record, where (5) is used (C4.36 §5.1-§5.2, C4.44 §3.2)

- Legal frozen history: a retained prefix is legal [R]. 3/4 ≤ u ≤ 1: λ_j ∈ [3/4, 1] (l. 356). D ≤ 1/10: the
  record's own case split (l. 396-399; D ≥ 1/10 is taken by the coarse bound, C4.53). 20T ≤ 3p: "sufficiently large
  p" (p ≥ 10,680 at n = 800). `Balanced`, `WordTests`: the record's D with u = λ_j, see (d) and Verdict 2.
- `Windows`: C4.50 `fixed_windows` (n = 800, (8, 80), R ≤ p^8) and `growing_windows` at A = 9 ((10, 111),
  n = 1129, R ≤ p^9) [R, Estimates 104-117]; the record's range R ≤ p^7 (§4) is inside. Coprimality: §3.4 l. 256.
- z ∈ S ∩ F: §5.2 takes F = the whole tuple (contains z); C4.44 a subset containing the letter. For z ∉ F:
  P(F) = P(F ∪ {z}) [P: the continued draw never repeats a letter, rate 0 on used letters]; [C] case H3 = H2 exactly
  (P = 19/462 both). So z ∉ F costs one letter of |F| ≤ n (or use `with_rounding`, any |F|).
- |F| ≤ n: tuple length a_H ≤ n. k + n + 1 ≤ m: room in the word. n = 0: excluded by z ∈ F, |F| ≤ n; for
  `with_rounding` `Windows.enough` fails at n = 0 (2R ≤ 1), so nothing is claimed there.
- Equal final offsets: no assumption anywhere. The record's marginal step ("uniform sampling of two distinct letters
  without replacement", l. 431-433) is replaced by (i) the full-pair count (C4.56 `per_prefix`: `blocked` contains
  z, so a coinciding bin loses z) and (ii) the density of the ENTIRE last pair in `transfer` at t = T: as the
  referees of 244 said, the step moves into the last-pair density; here it is paid by (3/2)^T instead of (3/2)^(2n)
  in E and by 2n + 1 in c. [C] both kinds of last offsets occur in every R > 1 case I ran; at R = 1 always equal.
- Composite R (4, 6, 12) and R = 1 enumerated [C]; gcd(p, R) > 1 (G1, G2): the proposal shifts no longer sweep a bin,
  total mass and H are both 0 (the identity holds as 0 = 0; the theorem's coprimality is needed for `certain`).

## (g) Delivered and left (target B step (1))

Delivered, given a clean compile and C4.47, C4.49 to C4.51, C4.53, C4.54, C4.56 standing: (5) of C4.36 §5.1 AS
RECORDED for each slot (square or cube, square drawn first, equal offsets included, composite R), at fixed n with
the explicit constant K_n, under u = λ_{r+k} and the record's D ≤ 1/10 entered as `Balanced` + `WordTests`, under
`Windows` (from R ≤ p^8 or p^9 by C4.50), 20T ≤ 3p, coprime p, R. The double hit O(1/(bp)) is C4.53's coarse
4·9^(n+1)/b² ≤ 4·9^(n+1)/(bp) (b ≥ p) [P]. Left, in order: Lean link from the indexed test family to `Balanced` and
`WordTests` (definitional in the record, not formalised); §5.2 (claimed, issue 249) and the middle and last bounds of
(4); the Taylor step (λ_{i−1}^a − λ_i^a); the bound on T (C4.52); (6), §6.2, §7, the chain. Nothing on conjecture 4.

## (h) The claim's rules (issue 245)

1. Explicit bound for each slot, z available and in F, |F| ≤ n, 3/4 ≤ u ≤ 1, D ≤ 1/10: **met** (`estimate_five`).
2. Actual square-first continued draws at arbitrary frozen histories: **met** (C4.51 `run`, any legal x, w, k, m).
3. Equal offsets, composite R: **met** [C]. 4. Room, width, test, rounding hypotheses exposed: **met**.
5. Error exponential in n times D + 1/p, R/p^n explicit until absorbed: **met** (`with_rounding`, `precise`).
6. Identification and normalised estimates tested by rational enumeration: **met in part**: `check.py` compares two
   enumerations of the draw, not the draw with C4.56's word-class count (see (j)); the normalised bound is below one
   only in its last row. My enumeration tests both identities (below).
7. Failed bridge isolated: none failed. 8. Tuple loss, moving targets, Taylor kept separate: **met**.

## (i) My programs [C] (`A/own.py` from the Lean definitions; `A/out2.txt`, 18 cases × 2 slots; `A/closed_r1.py`)

`own.py` enumerates every shift sequence of C4.51's `run` (ZMod(b^m) words, `turn`, `rate`, `density`), C4.49's
`roll` of the restricted payoff, C4.56's `pairs` from `event` on the word classes, the pathwise `identify` over all
p^(2(n+1)) endpoints, D from the bins and both word families at u = λ, `Windows` by search, and every bound.
- Identities: Mroll = H/p^(2(n+1)) in all 36 runs; `identify` 0 failures; total mass 1 wherever room holds (5/6 and
  5/9 in two small-p cases without room, outside `Balanced`). Cases: R = 1 (p = 27, 31), R = 2, 4, 6, 12, n = 1, 2,
  k = 0, 1, 2, r = 0, 1, |F| = n and |F| > n, the other last letter in F, bin 0 without the letter 0 (always).
- Hypotheses all hold only at R = 1, n = 1 (p = 27, 31; at n = 1 `Windows` forces R = 1, and n = 2, 3 at R ≥ 2 need
  p ≥ 40 or 54, beyond direct enumeration). There: P = 1/22 and 1/30, |buP − 1| = 0.045, 0.033; with_rounding 10.5,
  5.66; precise 6.13, 4.14; K_1(D + 1/p) = 25.1, 21.9: true and vacuous; `transfer` and `reference` components hold.
- Bound below one: at R = 1 the draw is uniform sampling without replacement from S, so P = (s−f)_(2n)/(s)_(2n)/(s−2n)
  [P], checked against the enumeration (1/22, 19/462, 1/30 exactly). For p = 10^4 + 1 to 10^8 + 7, n = 1 and 3, u from
  1 − 4/p down to ≈ 3/4 (h = p/4 letters used): all hypotheses hold, estimate_five < 1 (0.0007 to 0.086) and the
  true error is 500 to 7800 times smaller (`closed_r1.out`). R ≥ 2 with a bound below one: not reached by me.
- Mutants: classes NOT exchanged for the cube slot: identity FAILS (5 cases: O1, O2, O5, check.py's (5, 4), (7, 4)).
  Last pair required to avoid F: P = 0, |buP − 1| = 1: FAILS wherever the bound is < 1. Doubling P: FAILS there.
  b in place of b·u: FAILS at u ≈ 3/4 (0.333 > 0.068 at p = 10^4 + 1, n = 1); cannot fail when u → 1.
  E with t = T − 2: FAILS at the transfer level in H1 (relative error 104281/175560 ≈ 0.594 > 5/9; `transfer_mut.out`);
  holds at p = 31, u = 1. Cannot fail on any reachable case (room ≥ 2 in components, ≥ 500 in the final bound):
  u^T for u^N (in `reference`: 0.121 ≤ δ = 0.48 at H1; in the denominator it only weakens), δ without R/p^n, 3D → 2D
  and c without 2n + 1 in `prefix_bound` (q-deviation 0.213 against 0.407 and 0.333 at H1), K_n without (4/3)^N
  (factor 2.37 at n = 1, 7.5 at n = 3, against room ≥ 500).

## (j) The contributed `check.py` (read, not run)

- What it tests: a grouped enumeration (`visit`: letters by residue modulo R^(n+1), F withdrawn from the choices but
  kept in the denominators, last pair with `same`) against a direct one (every sequence of ZMod shifts with
  wraparound, actual options, legality, digit readout), as histograms of hit paths by denominator; then, at the
  window rows, the asserts of `transfer`, `reference`, `with_rounding`, `precise`, `estimate_five`.
- Independence: the two enumerations are independent of each other and of the Lean route (no `run`, no `density`),
  but both are the contributor's model of the draw. **H is the number of legal hitting PROPOSAL paths, never C4.56's
  `pairs` from the word classes**: `proposal` (the step named missing by the 244 referees) is not tested by it; mine
  tests it exactly.
- Vacuous: the four n = 1 rows with R > 1 assert nothing but histogram equality (outside every hypothesis); at
  (27, 1, 1) and (61, 2, 3) the final bounds exceed one; only the last row has a bound below one (0.00554), with
  mutants doubling and (implicitly) dropping P only.
- Numbers reproduced by my own direct count, with its histories (k = 1, m = n + 3, roots b^m − 4b + 3, b^m − 8b + 4),
  both slots: (5, 12, 1) 0 and 0; (5, 4, 1) 4 and 7; (7, 4, 1) 40 and 19; (9, 2, 1) 48 and 48; (27, 1, 1) 7980 and 7980.
  **Not reproduced**: (61, 2, 3) (errors 0.10135, 0.10133) and (10000001, 2, 3) (6·10^(−7), bound < 0.00554): they need
  grouping, which I did not write. My R = 1 closed form gives the same kind of row (bound < 1, true error far below).

## (k) The record

May state (given the clean compile of `compile-2026-12-29g` and C4.47, C4.49 to C4.51, C4.53, C4.54, C4.56 standing):
"(5) of C4.36 §5.1 is proved in Lean for each slot (square or cube, square drawn first, equal final offsets and
composite R included) under the draw continued without killing from any legal frozen history: for coprime p, R,
z ∈ S ∩ F, |F| ≤ n, |b·u·P − 1| ≤ K_n(D + 1/p) with K_n = [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^(2n+1),
T = 2(n + 1), under the hypotheses `Balanced` (bins within D of u, 3/4 ≤ u ≤ 1, D ≤ 1/10, 20T ≤ 3p), `WordTests` (every
ordinary and narrow class of length n within D of u^n) and C4.50's `Windows`; with u = λ_{r+k} these two are the
record's D-bounds, entered as hypotheses; K_800 ≈ 10^486.2 (content only for D + 1/p < 10^(−488), 10^(−287) by
`precise`), K_1129 ≈ 10^684.5." Qualification: (5) is in Lean with `Balanced`/`WordTests` as hypotheses, not derived
from a Lean test family. Must not state: that `Balanced` or `WordTests` hold in the application (or that D is small
there), §5.2, (4), the bound on T, (6), the chain, anything on conjecture 4 (open).

## Compile report and Lean

Lean not compiled by me. Rule-5 scan of the six files: no hit (also no `decide`, `set_option`); 31 theorems.
`compile-2026-12-29g/REPORT.md` (present when I wrote this; read after my reading of the sources): all six exit 0, no
warnings; 27 theorems on the three standard axioms, `fresh_pair`, `width`, `extra_width` without choice,
`reverse_meets` on propext only. Its printed statements of every definition and of `legal_block`, `identify`,
`proposal`, `prefix_bound`, `scale_identity`, `reference`, `combine`, `with_rounding`, `precise`, `extra_width`,
`estimate_five` agree with my reading above line by line; no difference found.

## Not checked [N]

C4.47, C4.49 to C4.51, C4.53, C4.54, C4.56 themselves (taken as standing; their statements read where used); Lean
proofs as proofs (statements only, compile by others); R ≥ 2 cases with every hypothesis and a bound below one; the
check.py rows (61, 2, 3) and (10000001, 2, 3); whether D is small in the application (§6); C4.44's deadline targets.

## Rule notes (my own slips)

1. One `date -u` reading (12:02:06 UTC) while run 1 was pending (it had in fact already failed at parse).
2. Three sub-second Python runs on ivory (two file edits, one empty) without the `timeout 20`/`nice` wrapper.
3. One listing of my M4 folder before run 2's noted due time (a second look at that run).
4. I read the notes' outline (`How the parts fit`) before `FIRST.md`; the Lean proofs and `check.py` after it.
Nothing of mine runs on ivory or the M4 (M4 PID 47738 gone; ivory `ps` checked). No other file written.
