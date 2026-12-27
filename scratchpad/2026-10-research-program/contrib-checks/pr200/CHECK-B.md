# Pull request 200 (`contrib/lumen/band-ratio/`), referee B

**Verdict: PROVED AS STATED** for the separation (`Lumen.Band.band_separate` and the general `separate`): I re-derived
it from the definitions and tested it on exact signed data with three mutants that fail as they must. **§1, which
scales occur: CONFIRMED as a reading** of the regenerated layer, the port's patch and the closure table, with no
other producer found. It remains a reading of text that I did not compile, and the wiring of the second comparison
through `cube_fitAG` and `quadAG` is not written in Lean (the notes say so). **§3, the counterexample to the single
comparison: CONFIRMED** in exact arithmetic. **§4, the effect on Z12.15: CONFIRMED for the two-prime range.** The only
use of q < p⁹ is Lemma N12.5 (row 18); every size remark derived from p > b^(1/10) is still served under p⁴⁰ ≥ b. In
the joint version with #198 I checked only the arithmetic margins; #198's own steps are not checked here.
No error, no gap in the claimed statements, and no unsupported link beyond the readings the notes themselves name.

Lean not compiled by me. Times from `date -u`: started 11:48 UTC, report written 11:53 UTC.

## The statement that may be recorded

For every integer b ≥ 2 and naturals g ≥ 1, w, s, l, u, let R = b^g, U = b^u, W = b^w. Assume
b^s·b^l ∣ (R⁴²W)² and set V = (R⁴²W)²/(b^s·b^l). For all integers Q > 0, C, r, j with R⁴²W = UQ, R⁷³⁰ ∣ Q,
0 < C < R⁷⁰⁰, |r| ≤ R, |j| ≤ R, rU + jV ≠ 0 and (V ≤ UR¹⁰ or r ≠ 0): R⁴²W ∤ C(rU + jV).

- **Level:** written and in Lean (compile by the separate agent).
- **Producer reading:** this is the band scale of the `bandAI` bands reaching `possible_blockAH`. That is a reading
  of the outside package's text, confirmed here (§A), and not compiled.
- **Application:** on paper, it extends the candidate Z12.15 to b = pq with p < q primes, q ≤ p³⁹, pq ≡ 1 (mod 4),
  pq ≢ 1 (mod 5), b ≥ 2^120000. It stays conditional on the census, its gap G1, and the unwritten Lean wiring.
- **It must not state:** an existence theorem; a compiled consumer; anything below p⁴⁰ ≥ b; the joint version with
  #198 beyond "conditional on #198's checks".
- **Open-list item:** it answers OPEN 3(d2) at the level of a candidate on paper. Conjecture 4 is untouched.

## A. §1, which scales occur [L, read; declarations named]

What I confirm from declarations I read (the regenerated layer `Z12/audit-lean/gen39/`, the port's patch, and the
closure table `Z12/n3/n3-direct.tsv`):
- **Callers of `separateAG`.** `separateAG` is called only by `quadAG`. `quadAG` is called by `cube_fitAG` and
  `square_fitAG`, and by nothing else in the regenerated layer, the outside package or the patch (text search).
- **`square_fitAG`** passes the scale U with j-coefficient 0 and the comparison "V ≤ U·R¹⁰" (left disjunct).
- **Callers of `cube_fitAG`:**
  - `SceneAG.paired`: V = U, left disjunct.
  - `SceneAG.far`: R·V < U, so V ≤ U·R¹⁰, left disjunct; not in the closure in any case.
  - `SceneAG.upper`: U = V·d, so V ≤ U·R¹⁰.
  - `SceneAG.cross` and `SceneAG.lower`: these pass a hypothesis "ratioAG R U V".
- **Who supplies `ratioAG`.** `SceneAG.cross` and `SceneAG.lower` are called only from `possible_blockAH`, with
  a := `ratiosAH s.base we b.band` and V = `scaleAH b.band` = (R⁴²W)²/(start·width). The V is identified through
  `betaAH`, which for degree 3 is `cubeAG (R^42) W x (scaleAH b.band) b.offset`.
- **Consequence.** Every V that reaches `separateAG` either satisfies V ≤ U·R¹⁰ (so V ≤ U·R²⁸, short case) or is a
  band scale.
- **Where the bands come from.** `possible_blockAH` is called only in `rowsAH`, on l = `blocksAH (I.erase k) d …`,
  whose blocks are copies of the bands d j. d is a hypothesis of `denseAH` ← `centered_denseAH` ←
  `dense_productAH`, supplied in AuxSelection by `pairAI`. `pairAI` is two families of `bandAI`, with start
  "b^(placeAI …)" and width "b^(lenAI …)" for M = b^m (my earlier reading as N7's referee, re-read now). Here
  M = Y·N = R⁴²·W by `yb`, `nw`, `wv`, so b^m = R⁴²W. The BandAB field `fits` ("start*width ∣ P^2") is the fits
  condition of the notes.
- **R, U, W.** `baseAI` gives R = b^g, W = b^(L−43g), Q = b^q, U = b^(L−g−q). So U, W are powers of the same b.
- **`targetBandAH`** is used only by `targetBand_okAH`. Neither name occurs in the closure table, whereas
  `ratiosAH`, `possible_blockAH`, `rowsAH`, `bandAI`, `pairAI`, `SceneAG.cross`/`.lower` all do. So it is off the path.
- **The port.** The patch changes `ratiosAH` and its call only in hypotheses (a prime p₀ with W = p₀^k) and adds no
  caller.
- **No producer the notes miss**, except the four branches passing V ≤ U·R¹⁰. Those need the second comparison only
  trivially: a restated `cube_fitAG`/`quadAG` must take the extra disjunction, supplied as V ≤ UR¹⁰ ≤ UR²⁸ there.
  The notes describe this wiring in words; it is not in Lean.

What remains a reading:
- the bodies of `denseAH`/`dense_productAH` between the call and `pairAI` (I read the calls and arguments, as in
  N7's referee report);
- the port's versions of the AG/AH chain at a base that is not a prime power (they do not exist; Z12.15 restates
  them);
- nothing is compiled.

## B. §2, the separation [P, re-derived; T1–T2 computed]

**Short case**, V ≤ U·R²⁸:
- |rU + jV| ≤ R·U + R·U·R²⁸ ≤ 2R²⁹U ≤ R³⁰U, using R ≥ 2.
- So 0 < |C(rU + jV)| < R⁷⁰⁰·R³⁰U = U·R⁷³⁰ ≤ UQ, using R⁷³⁰ ∣ Q and Q > 0.
- A nonzero integer below UQ in absolute value is not a multiple of UQ = R⁴²W.
- The guard is not used here: r = 0 is allowed, and equality V = UR²⁸ is included.

**Long case**, V > UR²⁸ and UR²⁸ ∣ V:
- V > UR²⁸ ≥ UR¹⁰ excludes the guard's first disjunct, so r ≠ 0.
- V = UR²⁸d. Then UQ ∣ C·U·(r + jR²⁸d) gives Q ∣ C(r − t) with t = −jR²⁸d, hence R⁷³⁰ ∣ C(r − t).
- Since (r − t) ∣ (r²⁷ − t²⁷), also R⁷³⁰ ∣ C(r²⁷ − t²⁷).
- R⁷⁵⁶ ∣ t²⁷ and 756 ≥ 730, so R⁷³⁰ ∣ C·r²⁷.
- But 0 < C·|r|²⁷ ≤ C·R²⁷ < R⁷²⁷ < R⁷³⁰. Contradiction.
- The hypothesis rU + jV ≠ 0 is not needed in this case (C·r²⁷ ≠ 0).

**Signs and branches.** Absolute values are taken throughout. j = 0 (the zero coefficient) falls in either case
unchanged. r = 0 is possible only in the short case, by the guard. **Correct.**

**Exponent window [P].**
- The long case needs some m with k·m ≥ 730 and 700 + m ≤ 730, i.e. k ≥ 25.
- The short case needs 700 + k + 2 ≤ 730, i.e. k ≤ 28.
- So k ∈ {25, …, 28} works; the choice k = 28, m = 27 is valid.

**Against the consumer.** The conclusion has exactly the form of `separateAG`'s (`quadAG` uses it unchanged). The
guard is weaker than `separateAG`'s second disjunct "U·R¹⁰ ∣ V ∧ r ≠ 0", which implies it. The caps 0 < C < R⁷⁰⁰ and
|r|, |j| ≤ R are unchanged.

**Lean statements read** (Separate, Band, Slack):
- `lift`, `large`, `short` and `separate` state exactly the steps above.
- `scale_power`: V = b^((42g + w)·2 − (s + l)) under fits.
- `compare_at` and `both` give both comparisons for powers of b.
- `band_separate` composes them with g ≥ 1 (so R ≥ 2).
- Scan of the brief's rule 5 over the three files: no hit.

**Tests** [C, `B/sep.py` → `B/sep.out`, exact integers, under 3 s on ivory]:
- **T1.** `separate` at R ∈ {2, 3, 4, 6, 10, 12, 35}, U ∈ {1, R³, 7R, R⁴²}, Q ∈ R⁷³⁰·{1, 5, R²}:
  - V at 0, 1, UR¹⁰ (±1), UR²⁸ (±1), UR²⁹, UR²⁸·d, up to UR⁸⁰⁰;
  - r, j ∈ {±R, ±(R−1), ±1, 0}; C ∈ {1, R⁶⁹⁹, R⁷⁰⁰ − 1, (R−1)R⁶⁹⁹, random}; plus long-case data with C near the cap;
  - 234,324 tuples meet every hypothesis; 0 have the divisibility.
- **T2 mutants, each refuted by data that the real hypotheses exclude:**
  - (a) Guard removed: the notes' example (r = 0, V = R⁷³⁰) is refuted.
  - (b) Cap raised to R⁷⁰²: C = R⁷⁰¹, U = 1, V = R²⁸ − 1, r = j = R gives rU + jV = R²⁹, so R⁷³⁰ ∣ C·R²⁹. Refuted at
    R = 2, 3, 6, 10. So the cap 700 has no slack against the short case.
  - (c) Second comparison at 24: p = 2 and the prime q = 8,388,617 ∈ [2²³, 2^(70/3)), R = 2q, C = q⁷³⁰, r = 2²⁴,
    j = 1, V = R²⁴d with 2⁷⁰⁶ ∣ 1 + q²⁴d. Divisibility holds; the real k = 28 hypotheses fail (V > R²⁸, R²⁸ ∤ V).
    So the second comparison cannot be weakened to 24.
- **T4.** Both comparisons for 3080 power-band cases (b ∈ {2, 3, 6, 10, 35}): no failure.

## C. §3, the single comparison fails [P, C]

**Construction re-derived.**
- R = (pq)^g, U = 1, Q = R⁷³⁰, W = R⁶⁸⁸, so R⁴²W = UQ.
- C = q^(730g) < R⁷⁰⁰, since q³⁰ < p⁷⁰⁰ (q < 2p¹⁰).
- r = p^(10g) ≤ R, j = 1.
- d ≡ −q^(−10g) mod p^(720g), with q ∤ d and d > R¹⁸.
- V = R¹⁰d. Then rU + jV = p^(10g)(1 + q^(10g)d) ≡ 0 mod p^(730g), and C supplies q^(730g); so R⁷³⁰ ∣ C(rU + jV).
- Single-comparison hypotheses: UR¹⁰ ∣ V and r ≠ 0 hold. Excluded by the second comparison: V > R²⁸ and R²⁸ ∤ V
  (q ∤ d).

**Computed [T3].**
- p = 5, q = 9,765,629 (prime by deterministic Miller–Rabin; 5¹⁰ ≤ q < 2·5¹⁰; pq ≡ 1 mod 4; pq ≡ 0 mod 5;
  p⁴⁰ ≥ pq), at g = 1 and g = 2: the single-comparison hypotheses hold, the divisibility holds, the two-comparison
  hypotheses fail.
- The family member p = 13, q = 13¹⁰ + 4 = 137,858,491,853 (prime, both ≡ 13 mod 20, pq ≡ 1 mod 4, pq ≡ 4 mod 5):
  the same.

**The infinite family.** Both primes ≡ 13 (mod 20) with p¹⁰ ≤ q < 2p¹⁰ give pq ≡ 9 (mod 20) and q < p³⁹. Existence
for all large p is the prime number theorem in progressions [L, standard]. **Correct.** As the notes say, these V do
not arise from `bandAI`. The example concerns the abstract interface only.

## D. §4, the effect on Z12.15 [P on each threshold; the lemmas read, L]

Where Z12.15 (`Z12/N12-LARGE-COMPONENTS.md`) uses q < p⁹, i.e. p > b^(1/10):

1. **N12.5 (row 18): the only real use.** Its valuation argument needs every component > b^(1/10). It is replaced
   by `band_separate`, which needs no component condition.
2. **N12.1 (rows 24, 5):** needs p⁴⁰ ≥ b. With height⁴⁰ ≤ b^a: height^40 ≤ b^a < b^(a+1) ≤ p^(40(a+1)), so
   p^(a+1) > height. q ≤ p³⁹ ⇔ p⁴⁰ ≥ b.
3. **N12.3 (rows 15, 16):** needs c = min component ≥ 2^200 (and prime factors ≥ 5). Now p ≥ b^(1/40) ≥ 2³⁰⁰⁰.
   Its per-step bound 2^(105 − 4.33i) uses only c ≥ 2^200.
4. **N12.2 / `inventory_start` (row 14):** needs ⌊p/4⌋ ≥ 2000·startCost(1152), about 5.3·10⁹ < 2³³. Holds with
   p ≥ 2³⁰⁰⁰. (Z12.15 wrote "10^10 ≤ b^(1/10)/4"; with b^(1/40) the margin is still enormous.)
5. **R17 (row 19):** uses q > √b, true for any p < q. **N12.4 (rows 20, 21):** no component condition ("every
   b ≥ 6").
6. **The family congruences:** unchanged.
7. **Line 329 of Z12.15** ("2^120000 consistent with p > b^(1/10)"): becomes p ≥ 2³⁰⁰⁰. Nothing uses more.

So the two-prime extension to q ≤ p³⁹ is served row by row. It still rests on everything Z12.15 rests on (the
census by text, G1) plus the unwritten wiring of §A.

**Joint version with #198** (margins only; #198 itself not checked by me):
- **TV:** at most 40 components (each ≥ b^(1/40)) and e_i ≤ s, so τ(b^r) ≤ (r·s + 1)⁴⁰ ≤ (7sm)⁴⁰, using r ≤ 6m.
  Then 7sm ≤ 2³·2^⌊s/4⌋·2^m, using s ≤ 2^⌊s/4⌋ (`log_bound`, s ≥ 120000). And
  2^(40(3 + ⌊s/4⌋ + m)) ≤ 2^(sm/16) ≤ b^(m/16) by `tv_slack` (16·40(3 + s/4 + m) ≤ sm).
- **Per step:** 16^i·128 ≤ b^(m/3000), since 3000(4i + 7) ≤ sm for i ≤ 6m + 5, m ≥ 192, s ≥ 120000.
  - (m − 1)/160 ≥ 11/10 + m/3000 ⇔ 2840m ≥ 531000 ⇔ m ≥ 187.
  - m/32 ≥ 11/10 + m/3000 ⇔ 32(3300 + m) ≤ 3000m.
  - These are `step_slack`'s three clauses. Hence a per-step error ≤ b^(−11/10).
- **Sum:** over ≤ g ≤ b/8 steps the sum is ≤ b^(−1/10). With weights summing to ≤ 2a it is ≤ 2b^(−1/10)·a < 0.035a.
  **Correct as arithmetic.**
- **Not checked:** the survival constant 7·b^(−(m−1)/80) with components at 2 and 3 (#198 §4); #198 §3's start
  scale b^(1/120).

## E. The script and the kill rules

- `check.py` and `reproduce.sh` were read, not run. Every check that matters to the proof is recomputed in
  `B/sep.py` with my own code.
- The N6 C9 three-prime controls at p = 2 were not redone.
- **Issue 199's kill rules (read only):**
  - caps, nonzero conditions and the r = 0 branch are kept explicit: yes (§B);
  - the extra comparison follows at the actual producers: yes in Lean for the power formula, and by reading for the
    identification of the producers (§A);
  - the exact nondivisibility is returned: yes;
  - compared against the arbitrary-ratio failures: yes (§C);
  - no whole-proof conclusion: yes.
  None is triggered.

## Not checked

- Lean compile (separate agent).
- The bodies of `denseAH`/`dense_productAH` beyond their calls.
- #198's steps used in the joint version.
- The census G1.
- `Z12/N12-REFEREE-*.md` beyond what the notes cite.

## Slips of my own

None known.
- One Python run on ivory under `timeout 20` with nice/ionice/ulimit (2 s; load 1.46 before it).
- Nothing under /tmp; the M4 not used.
- The public working copy only read, plus one `gh issue view`.
- Referee A's files not read.
- Nothing of mine is running.
