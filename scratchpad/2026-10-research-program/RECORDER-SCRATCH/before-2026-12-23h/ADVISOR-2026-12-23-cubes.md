# Consultation 2026-12-23: a two-sided strip lemma for the digits of n³ (prefix cubes)

*Written 2026-12-23 17:08 UTC by the liaison, alone. Labels: **[V]** verified by me (how stated); **[R]** read and agreed,
not checked line by line; **[A, untested]** the outside model's claim, not tested; **[J]** my judgement.*

- **Why.** H1 of `EX/CONDITIONAL.md` is the open input of the conditional existence theorem. For squares the first
  two-sided case is proved (`EX/Q-FOURFOLD.md` Corollary Q); for cubes every route stops (`EX/Q-CUBES.md`,
  `Q-DEGREE-LOWERING.md`, `Q-WEYL.md`, `Q-FOURFOLD.md` §5, `Q-LITERATURE.md` P5). Question: the cube analogue.
- **Sources read.** `EX/Q-ROUTES.md` (all), `EX/CONDITIONAL.md` (all), `EX/Q-FOURFOLD.md` (all), `EX/Q-CUBES.md` (all),
  `EX/Q-DEGREE-LOWERING.md` §§0–7, `EX/Q-WEYL.md` §§0–1, `EX/REFEREE-Q9.md` verdicts and §§1–2, `EX/REFEREE-Q7.md` §0,
  `EX/Q-SQUARES.md` verdict and §6, `EX/Q-LITERATURE.md` §§0–3. Not opened: REFEREE-Q2/Q4/Q6 beyond what the repaired
  reports quote; the papers in `EX/q1`, `EX/q9` (cited only as `Q-LITERATURE.md` / `Q-WEYL.md` record them).
  `ADVISOR/2026-12-23-exist.md` read; the prompt carries its one relevant finding (the four-linear-window resonance).
- **Lookup.** The brief's of 2026-12-12 03:06 UTC: $8/M in, $40/M out. Not repeated.
- **Model and effort.** The outside model (openai/gpt-6.3-astra), effort high, three turns.
- **Files.** Prompt `2026-12-23-cubes.prompt.txt` (3,449 words); replies `.reply2.txt`, `.reply3.txt`; answers
  `.astra63-{1,2,3}.txt` (sent back unchanged); raw JSON `.reply-1223-cubes-astra63-{1,2,3}.json` (local). Tests in
  `2026-12-23-cubes-tests/`: `t0_identities.py`, `t1_adversary.py` (+ `t1_run.sh`, `t1_run2.sh`), `t2_turn1.py`,
  `t3_blocks.py` (+ `t3_run.sh`), `t4_increments.py`, `t5_walsh.py` (+ `t5_run.sh`), each with its `.out`; call logs
  `turn{1,2,3}.log`.
- **Lint.** Run on the prompt, both replies and answers 1 and 2 before each send: empty every time.
- **Money (hard cap $3.00).** Worst case computed before each call (input × $8/M + max_tokens × $40/M, whole
  conversation re-sent): turn 1 ≤ $1.49, turn 2 ≤ $1.25 (running worst $2.16), turn 3 ≤ $1.22 (running worst $2.91).

| turn | sent (UTC) | max_tokens | effort | in | out (reasoning) | finish | cost |
|---|---|---|---|---|---|---|---|
| 1 | 16:34:34 | 36,000 | high | 5,687 | 21,230 (11,619) | stop | $0.906 |
| 2 | 16:48:13 | 28,000 | high | 16,631 | 16,768 (8,037) | stop | $0.782 |
| 3 | 16:57:20 | 25,000 | high | 26,348 | 20,995 (11,412) | stop | $0.944 |
| **total** | | | | | | | **$2.632** of $3.00 |

- **Month.** The 12-23 exist log closed at about $36.91 of $40; with this dialogue about **$39.54 of $40** (parallel
  dialogues, if any, not counted).
- **Machines.** ivory: four short checks (t0, t2, t4; each under a second to a few seconds) under
  `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, load ≤ 1.0 at each start. M4 (`~/claude/advisor-cubes/`):
  four batch scripts (t1, t1 controls, t3, t5), each one sequential process under `nice -n 19 timeout`; busy counts read
  before each launch: 3, 4, 3, 4. Nothing under /tmp written by me (the harness keeps its own task-output files there).

## The target I chose, and why (my reading of the chain, sent as part of the prompt)

**Lemma S3 (strip).** Prime b → ∞, L = ⌈b/5⌉, n uniform on an interval in [b^(L−1), b^L) (or a class mod b − 1): flat
factors (quadratic phases; in the chain's version F ≤ η_b) on ≥ cL cube middle positions inside a strip of length λL,
**arbitrary** factors on every other digit of n³ and every digit of n²; bound e^(−Kb).

Why this and not H1 or O1 [V for the identity, J for the reading]: CONDITIONAL's dense terms carry |I| ≥ τL flat factors
r, and |I| can be ≈ L, which no ℓ¹ method pays (O1 generalised). The exact **exploration identity**
∏(s_i + r_i) = Σ_(|I|<m) f_I + Σ_(|J|=m) [∏_(i<max J, i∉J) s_i][∏_J r_i][∏_(i>max J) v_i] (any order of the middle
positions, even adaptive; `t0_identities.out`, exact for n ≤ 8) trades this for **Lemma W3**: m = cL flats, light factors
on the explored window P minus J, arbitrary elsewhere. The case P = J (first m explored positions all flat) is S3 at a
strip of our choice, so S3 cannot be avoided in this scheme; it is the exact cube analogue of Corollary Q. Not yet
checked: that the projected terms (cases A/B of CONDITIONAL step 3) go through unchanged with g_J in place of f_I [J,
by reading; §17 (5) is used for bounded products as before].

## Turn 1: long windows close; a comparison model in which arbitrary middle factors cost nothing

**Answer.** Two van der Corput steps (r, u = s b^μ, μ = L − D, D ≍ (40K+40)b/ln b), Fejér-smoothed window expansion.
(a) Diagonal H₁ − H₂ − H₃ + H₄ = 0 parametrised as (i − e, i, j − e, j): phase −iY(n) + jY(n+u) + eZ(n), the moving
defect sits in Y(n+u) (5). (b) Large-sieve operator bound ‖M_e‖ ≤ b^(9D) for any bounded weight w(n) (10).
(c) **Proposition 1:** the low-conductor part P of the diagonal (e in a set ℰ of b^(O(D)) frequencies near rationals
with denominator ≤ b^(40D)) satisfies |P| ≤ b^(120D)·∏_(j∈S)F(φ_j)² with **arbitrary** other factors. (d)
**Proposition 2:** if the surviving cube window has ∏W ≤ b^((1/16−ε)L) (heavy count < (1/8 − ε)L), then |B − P| ≤
b^(−D+o(D)): off-diagonal by cubic Weyl; diagonal minor arcs by Young ((19): ℓ¹ only for two of four copies) against
N^(−0.15); large-conductor major arcs by expanding the Gauss factor and reusing (10) as an operator. (e) Conjecture (BC):
block-conditional ℓ² comparison of B and P with arbitrary block functions. (f) Prediction (39).

| claim | test | outcome |
|---|---|---|
| (5) diagonal phase | `t2_turn1.py`, exact integers, 3000 cases | **verified** (0 failures) |
| (8)–(10), (13): operator bound and Proposition 1 (incl. arc count (12)) | read | **verified by me** (by reading; I get b^(102D) for (12)) |
| Proposition 2 (16)–(32) | read step by step (Young, uniqueness of a/q, rectangles, Gauss-factor operator) | **verified by me as a sketch** (smoothing-boundary counts not redone) |
| (39) prediction: < 0.15 at b = 7, L = 6; > 0.3 refutes | `t2_turn1.py` (b = 7 L = 6; b = 5 L = 5–8; b = 11 L = 5) | **verified**: every value within ~10 % of the conditional random benchmark (b = 7: 0.054–0.061 vs 0.057). Weak test: the whole diagonal, not only P, vanishes for it |
| my direct S3 search (not the advisor's): strip flats, all other digits free, vs independent-digit control | `t1_adversary.py` on the M4 | no resonance: cube best ≤ control best (b = 7, 3 flats: 0.114 vs 0.128; b = 11, 2 flats: 0.134 vs 0.148; b = 5, 2 flats: 0.198 vs 0.207); the search stops at the control's overfitting floor |

## Turn 2: the whole diagonal is handled for arbitrary block products; the shift large sieve is dead

**Answer.** (a) **Local increment lemma (44):** for an interior block (H²b^(γL) ≤ T ≤ N/(Hb^(γL))), the three increments
(slow quadratic y, fast quadratic z, moving linear defect c) have bounded L² density at block resolution:
Σp_a² ≪ H^(−3); proof by (46)–(51). (b) Consequence (52): |D| ≪ (1 + log H)·sup|Â₁| for the **entire**
common-translation diagonal D, every other block arbitrary (no ℓ¹ cost): cut at carries, complete intervals, Parseval in
three independent increments. Here the moving cubic defect is the third increment that the four-linear-window enemy lacks.
(c) Successive Fourier pruning of the interior blocks + Proposition 2 on the pruned word gives **|D − P| ≤ b^(−D+o(D))
for arbitrary block products** (41). (d) The remaining gap is (60): |B − D| ≤ b^(−Ω(D)) (common translation vs actual
starts). (e) Lower bound (61)–(63): the frequency × shift operator has norm ≥ b^(3L/2+9D), so a large sieve over the free
shifts on an unrestricted ℓ² vector cannot give (60). (f) Prediction (65): zero-diagonal block test.

| claim | test | outcome |
|---|---|---|
| (52) from (44) | read | **verified by me** (by reading) |
| (46)–(48), sums (50)–(51) | read | **verified by me** (by reading; third term of (50) is H³T/N², harmless) |
| (44) at small size | `t4_increments.py`, b = 7, L = 6, collision statistic H³Σp² | **consistent**: 1.86, 1.11, 1.03 inside the range (uniform 1.004); 7.0 and 3.1 at the two ends outside it |
| pruning §4 (constants E_j, Proposition 2 on the pruned word) | skimmed | **untested lead**; the advisor asks for this check most |
| (61)–(63) | read | **verified by me** (support, orthogonal projection, Parseval) |
| (65) prediction: comparable to controls, ~0.1–0.2 | `t3_blocks.py` on the M4 | **verified**: b = 7, L = 6 (588 free phases): cube 0.1013, independent control 0.0991, permutation control 0.1014; b = 5, L = 8: cube 0.0490, permutation control 0.0490 |

## Turn 3: (60) reduced to cancellation on separated balanced tuples; (60) in a fixed base implies Rudin–Shapiro along cubes

**Answer.** (a) Telescoping over the lowest digit of a uniform translate (67)–(69): (60) ⇐ bounds for "does a block
product predict the missing start digit". (b) Moment identity (72) and converse (74): sup over product tests ≍
(balanced-tuple moment)^(1/2m) up to N_m^(1/2m) (O(1) for blocks at m = b^(2δL); e^(O(L log C/C)) for single digits
at m = Cb, affordable). (c) Rare-neighbour bound (79) by cubic Weyl and a **deletion lemma** (83) (cluster expansion with
the tree bound) removing every tuple with two rows sharing ≥ 5δL of blocks in a corner. (d) Unproved lemma **(SB)**:
cancellation of e(aΣε_iV_i/b) over separated balanced tuples, saving b^(−2mηD). (e) (88): the four words determine n
(the alternating sum is 6rSn + const), but such reconstructions are common-translation invariant, hence harmless.
(f) **Fixed-base implication:** a base-2 version of (60) (o(1), averaged shifts) implies Rudin–Shapiro along cubes
(via (52) on a central block, Rudin–Shapiro block flatness √2·2^(−h/2)). (g) Prediction (93): exact Walsh test.

| claim | test | outcome |
|---|---|---|
| (67) telescoping, (72) orthogonality, (74) | read | **verified by me** (by reading) |
| (79) via cubic Weyl; deletion lemma (83)–(84) | read once | **untested lead** (standard cluster-expansion shape; not checked line by line) |
| (88) | known identity I1 mod M | **verified** (`EX/Q-DEGREE-LOWERING.md` I1; g₀ constant in t5) |
| RS-along-cubes implication §7 | read once | **untested lead**; makes the route's missing lemma (60), in a fixed base, at least as strong as Rudin–Shapiro along cubes, which `Q-LITERATURE.md` records as listed open (survey snippet, [S]) |
| (93) prediction: max of control size, 0.007–0.016; > 0.04 refutes | `t5_walsh.py` on the M4 (exact 2^20 Walsh transform) | **verified** for linear tags: cube 0.0109 vs permuted-label controls 0.0090, 0.0092, 0.0099; nonlinear (adjacent-product) tags: cube 0.0106 vs 0.0090, 0.0093, 0.0100; fourth-moment roots equal to the controls (0.00257) in both |

## What to do with it

- **Lead 1 (worth a referee leg, then a prover): the long-window comparison and the diagonal theorem.** Proposition 1
  (P ≤ b^(120D)∏F² with arbitrary factors), Proposition 2 (long windows), and turn 2's (44) ⇒ (52) ⇒ (41) (whole diagonal
  within b^(−D) of P for arbitrary block products). If they hold, Lemma W3 holds for windows leaving < (1/8 − ε)L heavy
  positions, and the entire two-sided difficulty for cubes is the off-diagonal (60). Next step: one referee leg on
  `astra63-1` §§1–4 and `astra63-2` §§1–4 (the pruning bookkeeping and the smoothing-boundary counts are the unchecked
  parts). Kill: a failure of (44) inside its range (a computable collision excess growing with L at fixed H/T ratios), or a
  gap in the pruning that needs ℓ¹ on Θ(L) blocks.
- **Lead 2 (the new open lemma): (60), in the digit form via (SB) at moment order m = Cb.** It is flatness-free and
  is, in a fixed base, at least as strong as Rudin–Shapiro along cubes (turn 3 §7, unchecked). Record it as the exact
  remaining statement for S3 on this route, not as a target for a prover now. Kill (for the route): a family of digit
  products with |B − D| ≥ b^(−o(D)); none seen at b ≤ 11 (t3, t5).
- **Record:** the exploration identity (exact) and the resulting statement W3/S3 belong in `EX/Q-ROUTES.md` §0 as the
  form of H1 the chain needs; Lemma 5's sup-norm obstruction and stop 5 are now bypassed on the diagonal only.
- **Dead:** a large sieve over the differencing shifts with the word frequencies as an unrestricted ℓ² vector ((61)–(63),
  short by a power of N); my "pinning H₄" diagonal sketch as a proof (near-stationary quadratic arcs need the Gauss-factor
  operator); a fixed-base open-problem reduction of S3 itself (the advisor sees none; base grouping does not preserve the
  hypotheses).
