# Pull request 316 (`sample-shift`, claim 315): check B

Referee B (method B: from the definitions, own programs, mutants). Lean not compiled by me. Files in `pr316/B/`:
`FIRST.md` (written before the contributed argument was read), `shift.py` (own program: exact rationals for times,
floors, strips, displacements; every exponential has a rational argument and is evaluated at 70 digits),
`counts.py`, `run1.sh`, `run2.sh` and their outputs (`lemmas.out`, `suite.out`, `search_*.out`, `verify.out`,
`counts.out`). The contributed `check.py` and `reproduce.sh` were read, not run.

## Verdict

**PROVED AS STATED (method B: held on every case computed, exact arithmetic; no error, no gap found).** All twenty-one theorems hold on every case I
computed, and I found no step of the Lean sources, read as statements and followed line by line, that fails.
`compare` is a correct generic inequality; `translation` is a correct specialisation to the record's parameters,
with range b ≥ 500,010, i ≥ 50,001. The strip term and the end term are necessary: dropping either fails on exact
cases computed here. The Taylor term was never needed in any case computed: that is room, not a pass. Conjecture 4
is OPEN and nothing here decides it.

## The twenty-one theorems (verdict per theorem; B = held on every case computed, exact unless said)

| Theorem | Verdict | What I computed |
|---|---|---|
| `enumerate` | B | implicit in every window sum (Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ reindexed; membership asserted exactly) |
| `end_loss` | B, sharp | 144 exact (n, h), n = 0..8, h up to 3n + 3 (h > n, n = 0, n = 1 included): ±2 step gives 4·min(h, n); 720 random complex sequences with ‖f‖ ≤ 2: ≤ 4h |
| `end_avg` | B | every (case, h) of the suite, exact: max ratio 0.795 of 4h/#W |
| `advance` | B, room | exact grid t ∈ [0, 3/4], s ∈ (0, 1/4]: max move/(Rs) = 37/16 at (3/4, 1/4) (claim 4) |
| `taylor` | B, room | same grid: max remainder/(Rs²) = 7/2 at (3/4, 1/4) (claim 5) |
| `poly_move` | B | exact identity by periodicity; used in every `at_index` check (F evaluated at the wrapped point) |
| `cap_unit` | B | trivial; cap exercised (U = 3 at unrealized pairs, capped to 0; unit values elsewhere) |
| `stable`, `keep` | B | 93,348 (point, shift) pairs, 48,937 floor changes, none outside the closed 4ε strip |
| `control` | B | |original| ≤ 2 checked at every point met, inside and outside W |
| `pointwise`, `at_index` | B | every (j, h) of the suite: max ratio 0.615 of cost + 4·[risk] |
| `one_shift` | B | every h of the suite: max ratio 0.181 of `loss` |
| `average_linear` | B | exact identity: mean over h of the `linear` means equals the W-mean of U·A, agreement < 10^(−40) |
| `uncap` | B | both sides read U only on realized pairs; my U is defined only there in the `compare` check |
| `compare` | B | 106 exact cases × 12 (polynomial, multiplier) pairs: max ratio 0.091; worst U and worst character (the exact maximum over |U| ≤ 1 and over F in the ℓ¹ ball Σ|a| ≤ 2): max ratio 0.207; float searches 3249 cases: max ratio 0.456 (float; the largest recomputed exactly is 0.4314) |
| `small_cost`, `end_cost`, `control_loss`, `scale_bounds` | checked on paper | exact arithmetic below (§ constants) |
| `translation` | checked on paper | range b ≥ 500,010, i ≥ 50,001: cannot be enumerated |

Sizes reached: R up to 80 (integers; fractional R = 1/4 … 1 in the Taylor search), N up to 5000, #W up to 1250,
H up to 150, D up to 8, shifts ξ negative, fractional and above one. Exact cases: all times, floors, strip
memberships and displacements in rationals; exponentials at 70 digits (error per value < 10^(−65), per mean
< 10^(−50)); the float searches only located cases, and every case quoted below was recomputed exactly.
Polynomials: random coefficients normalised to Σ|a_k| = 2, so |F| ≤ 2 and the ℓ¹-Lipschitz constant
2π·Σ|a_k|·|k|∞ ≤ 4πD ≤ 8πD, both rigorous (checked, not assumed); the worst-case search uses F = 2e(k·z)
(|F| = 2, Lipschitz 4π|k|∞). What the computations test: the generic statements at small sizes. What they cannot
test: `translation` at its own sizes.

## Degenerate cases (all exact, all hold)

ξ < 0 (−3/7, −11), ξ ≥ 1 (5/3); the window starting exactly at t = 1/2; a point exactly on the strip boundary
(ε chosen so that dist = 4ε: counted, closed strip); integer coordinates (R = 4 and R = 8 at t = 1/2: the floor does
not change when moving up, the point is charged 4 though it need not be); h = 0 (cost 0, end term 0) and h = H − 1;
a window of one point (N = 4 and N = 5: loss ≥ 4, trivial); H = N/4 (largest allowed); wraps in both coordinates
(48,937 floor changes above). H longer than the window cannot occur under H/N ≤ 1/4 (#W > N/4 − 1 ≥ H − 1 gives
H ≤ #W); `end_loss` alone was tested with h > n. R·s = ε exactly is the default choice of ε in my runs. H = 0 is
excluded by `hH`, and needed: with H = 0 Lean's `meanShift` is 0, the loss is 4p, and R = 1 gives p = 0 with
S1 ≠ 0 (exact: R = 1, N = 400, ξ = 0, ε = 0, F = 2e(z₁): |S1 − S2| = 1.6944…, loss 0).

## Necessity of the three terms, and the mutants (exact recomputations in `verify.out`)

V below is the exact maximum of |S1 − S2| over every U with |U| ≤ 1 on the realized pairs (U set to the phase of
each pair's partial sum) and over F = 2e(k·z) with |k|∞ ≤ D (for fixed U, this is the maximum over the ℓ¹ ball
Σ|a_k| ≤ 2).

| Mutant | Case (exact) | Result |
|---|---|---|
| end term dropped | R = 1, N = 5000, ξ = −34/9, H = 2, D = 1, k = (1, 1) | V = 1.506·10^(−3) > cost + 4p = 2.0·10^(−5) (×74.9): **fails** |
| strip term dropped | R = 80, N = 5000, ξ = 15/4, H = 4, D = 1, k = (0, −1) | V = 0.1664 > 4H/#W + cost = 0.0192 (×8.65): **fails**; also R = 80, ξ = −11, H = 2: ×7.01 |
| Taylor term dropped | largest found: R = 3/4, N = 5000, ξ = 40/11, H = 150, D = 8, k = (8, −6) | V/(4H/#W + 4p) = 0.503; never above 0.51 in 3249 cases: **cannot be made to fail here, room** |
| multiplier reads one finer digit (⌊10Rt²⌋, ⌊10Rt³⌋), loss unchanged | R = 1, N = 5000, ξ = −41/3, H = 6, D = 4, k = (4, 4) | V/loss = 2.41 (×100: 3.06): **fails** |
| H = 0 (`hH` dropped) | see degenerate cases | loss 0, difference 1.69: **fails** |
| open strips | lemma level: no floor change at distance exactly 4ε is possible (moves ≤ 37/16·ε) | **cannot fail, room**; closed widths 2ε and 3/2·ε also never failed on 93,348 pairs, width ε fails 50 times |
| H/N above 1/4 | `advance` first fails at s ≈ 0.7666 (t = 3/4); `compare` cannot fail there (cost ≥ 40π/16 > 4 once D, R ≥ 1) | **room** |
| t up to 1 | `advance` holds to t ≈ 1.0274 at s = 1/4, `taylor` to t = 5/4 | **room** |
| `end_loss` with constant 2 | ±2 step, n = h = 1: difference 4 > 2 | **fails**; with values bounded by one the constant 2 holds (same statement scaled: room) |

The notes' own control (R = 5, t = 63/100, s = 1/100) is a single point, not an averaged failure; the strip
row above is the averaged one. Largest ratio to the full loss over all cases computed: 0.4314 (exact), over the
exact suite 0.207 (worst U) and 0.091 (random polynomials and multipliers).

## Hypotheses stronger than needed

4ε where 37/16·ε suffices (`advance`, the strip width); 5Rs² where 7/2·Rs² suffices (`taylor`); s ≤ 1/4 where
≈ 0.7666 suffices; t ≤ 3/4 where ≈ 1.027 suffices; ‖f‖ ≤ 2 at every integer in `end_loss` (only W ∪ (W + h)
is needed); 0 < #W in `one_shift`/`compare` (an empty window makes both sides 0); in `control_loss`, 8 ≤ R is used
only through N ≥ 8 and R ≥ 1, and ε ≤ 1/4 only for ε² ≤ ε. Constants with room: the averaged end loss is at most
2(H − 1)/#W, and averaging the Taylor cost over h gives about a third of 40πDR(H/N)². Needed: 0 < H, |F| ≤ 2, the
Lipschitz bound, |U| ≤ 1 at the realized pairs, R·H/N ≤ ε.

## The nine questions

**1. Proved as stated?** Held on every case computed (table above); the Lean statements, followed line by line,
contain no step I could break. No error, no gap.

**2. The record's object?** Grid t_j = (j + ξ)/N on the half-open [1/2, 3/4) (C4.76 `window`, membership checked
exactly at both ends); `digits R t` = (⌊Rt²⌋, ⌊Rt³⌋) as the source reads it (compile printout: see the last
section); `torus (curve R t)` = the fractional parts; `meanShift H (R/N) F t z` = H^(−1)Σ_{h<H} F(z + hβ(2t, 3t²)),
β = R/N: the record's A(t, z) with P′ = (2t, 3t²); e(x) = exp(2πix) through `character`; each mean divided by #W,
the strip share by the whole sample. The multiplier reads the ORIGINAL pair in both terms, as the record's target
E_t G(t)A(t, z(t)) does. Same object, with two differences that are wider, not narrower: |U| ≤ 1 is asked only at
realized pairs (the record's G is bounded everywhere), and any H > 0 with Hβ ≤ ε is allowed (the record fixes
H = ⌊b^(−γi)/β⌋, which satisfies it).

**3. Hypotheses.** `compare`: 0 < R, 0 < N, H/N ≤ 1/4, R·(H/N) ≤ ε, `Small (poly D a)` (|F| ≤ 2 everywhere),
`Regular D (poly D a)` (|F(z) − F(v)| ≤ 8πD·‖z − v‖₁), `bounded R N ξ U` (‖U(digits R t_j)‖ ≤ 1 for j ∈ W),
0 < #W, 0 < H. `translation`: b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10 (natural division),
b^((1−c+6γ)d) ≤ N, any ξ, 0 < H, H·(level/N) ≤ b^(−γi), `Small`, `Regular` at D = cutoff b i c γ, `bounded` at
R = level b i c. They hold together (every case of my suite meets those of `compare`). The record's choice meets
them for large b: H = ⌊b^(−γi)/β⌋ gives Hβ ≤ b^(−γi), and H ≥ 1 because β ≤ b^(−5γi) (§1); |G| ≤ 1 (§3 first
sentence); ‖F‖∞ ≤ 2 and ‖∇F‖∞ ≪ D (§3 second paragraph) for the record's convolution, whereas `Small` and
`Regular` with the constant 8πD are proved in Lean only for the finite construction of C4.85 (C4.88
`prepared_test`); the join is not made here.

**4. Constants, mutants.** See the two sections above and below.

**5. The rules of claim 315, one by one.** Negative shifts: met (ξ = −1, −1/7 in the controls; −3/7, −11 here).
Exact endpoints and strip hits: met (t = 1/2 in the window; 8 integer-coordinate hits). Wrap in either coordinate:
met (188 and 222 prefix changes). Zero and last shifts: met. Singleton and a shift longer than the sample in the
generic end estimate: met (n = 1, h = n + 4). Nonconstant complex prefix data: met (U = e((3x + 5y)/7)). Both
translated correlations compared directly with the predicted costs: met (per shift and averaged). Failure controls
for ignoring the ends and ignoring prefix changes: met only in a pointwise or sequence form (the ±2 step sequence;
the single point R = 5, t = 63/100, s = 1/100); the averaged failures are supplied here (below). Stop or narrow
conditions: the wrap costs nothing (`poly_move`); the multiplier reads only the R-level floors; no extra power of
H or D (the loss is linear in H and in D); no uniform cell masses; no extension hypothesis (the cap). Target O(b^(−γi)):
met. Assembly of (5) kept separate: met.

**6. The contributed controls** (read, not run; recomputed with `counts.py`): 56 cases, 188 and 222 prefix changes,
8 sample points with an integer coordinate, 32 cases with strips short of the sample: all four numbers reproduced
exactly. The 12 endpoint cases (sizes 1, 3, 8; h = 0, 1, n, n + 4) and the value 4·min(h, n): reproduced. The
R = 5 control: 5t² = 3969/2000 (floor 1), 5(t + s)² = 256/125 (floor 2), 40π·5·s² = 0.0628 < 2: reproduced, and the
point lies in the strip (distance 31/2000 ≤ 4Rs = 1/5). `check.py` uses doubles with tolerance 2·10^(−9) and a
multiplier of modulus one everywhere, so it never exercises the cap; mine does.

**7. Differences from the recorded text** (third paragraph of §3, sentence by sentence).
- "Put H = ⌊b^(−γi)/β⌋": Lean takes any H > 0 with H·R/N ≤ b^(−γi): **wider**.
- "Average the grid expression after translating j by h = 0, …, H − 1, with end loss O(H/N)": the same sample (the
  grid sum of G·F over W), the same shifts (j ↦ j + h, t ↦ t + h/N); end loss 4H/#W ≤ 32H/N ≤ 32ε (N ≥ 8):
  **explicit constant**.
- "The test G is unchanged except at a set of probability O(b^(−γi)), because the change in R_*P(t) has each
  coordinate bounded by 4b^(−γi) and §2.4 applies": `advance` (moves ≤ 4ε, true maximum 37/16·ε), `keep` (floors
  fixed off the closed strips), the event is exactly that of `coarse` (C4.82): same scale B = 1, width 4b^(−γi),
  closed, whole-sample denominator; each strip point charged 4 = |U|·|F| + |U|·|F|: **explicit constant** 36π².
- "At endpoints one can extend the digit tests by their definitions over the slightly larger interval": Lean
  replaces values of modulus above one by zero (`cap`) at the pairs met for t ≥ 3/4 only; no hypothesis outside
  the window: **wider** (the hypothesis is weaker than the record's "bounded by one").
- Taylor: remainders Rs² and Rs²(3t + s), ℓ¹ sum ≤ 5Rs², effect ≤ 8πD·5R(H/N)² = 40πDR(H/N)² ≤ 40πε² (D ≤ R); the
  record's O(D·b^(−2γi)/R_*) is the same quantity before D/R ≤ 1: **explicit constant**. The Lipschitz bound is
  applied to unwrapped points (`poly_move`): no wrap loss, as the record's "(mod 1)" says.
- "It remains to bound E_t G(t)A(t, z(t))": the Lean target is that expression (original pair in G, original t in
  A). F: any trigonometric polynomial with `Small` and `Regular` (hypotheses), not the record's convolution:
  **narrower** in that the record's F must still be shown to satisfy them (only the finite construction of C4.85
  does, C4.88).
None marked "error".

**8. What the record may state.** "For any trigonometric polynomial F of degree at most D with |F| ≤ 2 and the
assumed ℓ¹-Lipschitz bound 8πD, any real R, N > 0 and shift ξ, integers H ≥ 1 with H/N ≤ 1/4 and R·H/N ≤ ε, and any
complex U with |U| ≤ 1 at the floor pairs (⌊Rt_j²⌋, ⌊Rt_j³⌋) realized on the sample of [1/2, 3/4), the sample means
of U(d(t_j))·F(Z(t_j)) and of U(d(t_j))·A(t_j, Z(t_j)) differ by at most 4H/#W + 40πDR(H/N)² + 4p (p the sample
share with a coordinate of Z(t_j) within 4ε of ℤ, closed); under the hypotheses of `equation_two`, with R = b^(i−m),
D = ⌈b^(m+γi)⌉, ε = b^(−γi) and any H ≥ 1 with Hβ ≤ b^(−γi), by at most (32 + 40π + 36π²)·b^(−γi) (range b ≥ 500,010,
i ≥ 50,001); proved in Lean, given C4.76, C4.80, C4.81, C4.82, C4.85, C4.89 and C4.90; the polynomial bounds
hypotheses; the translation of the sample, its end loss and its Taylor error of the third paragraph of C4.37 §3, on
the sample." It must NOT state: that the record's convolution F satisfies the hypotheses; the smoothing error; a
bound for E G·A; (5), display (6), (1), any threshold; anything about conjecture 4.

**9. Anything that should stop the recording.** Nothing found. One line for the record keeper: the contributed
controls for "ignoring the ends" and "ignoring prefix changes" are not correlation examples; the averaged failures
are those of this report.

## Constants, range, the statements used

- 32: `end_cost` needs N ≥ 8: #W > N/4 − 1 ≥ N/8, so 4H/#W ≤ 32H/N; H/N ≤ ε from R ≥ 1 (R·H/N ≤ ε). 40π:
  `small_cost`, cost ≤ 40π(R·H/N)² ≤ 40πε² when D ≤ R, then ε² ≤ ε from ε ≤ 1/4. 36π² = 4·9π² from `coarse`.
  Sum 32 + 40π + 36π² = 512.969… (recomputed).
- `scale_bounds` from the fields of `Scale` (C4.80, `FSGrid.lean`, namespace `Lumen.Saving.Scale`): `count_pos`
  (M > 0, so M ≥ 1), `short` (48·D·width M ≤ 1 with `width M` = 1/(4M), so 12D ≤ M), `size` (8M ≤ R), `hg`
  (16 ≤ G): 8 ≤ R, D ≤ M/12 ≤ R/96 ≤ R, G⁻¹ ≤ 1/16 ≤ 1/4. Recomputed; each is weaker than what the fields give.
- The range: 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500, so i ≥ ⌈100/γ⌉ ≥ 50,001, and d ≤ ⌊b/10⌋ with d ≥ i
  forces b ≥ 500,010. Since γi ≥ 100, the bound at the smallest admissible point is at most
  512.97·500010^(−100) ≈ 10^(−567.2), below the trivial bound 4 everywhere on the range; no content at a reachable
  size. The generic statements (`compare` and the lemmas) hold at every size allowed by their hypotheses; `compare`
  is below the trivial bound 4 only when 4H/#W + 40πDR(H/N)² + 4p < 4.
- Statements used, by the Lean sources: C4.76 `window`, `sample` (definitions), `mem_window` (`at_index`),
  `window_card` (`end_cost`); C4.80 `level`, `cutoff`, `splitIndex` (definitions), `record_scale` and `sample_size`
  (`translation`; hypotheses b ≥ 2, 0 ≤ c ≤ 1, 36γ ≤ 1 − 4c, 4 ≤ γi, and for `sample_size` also γ ≥ 0, i ≤ d, the
  N bound, all derived from the record's), the structure `Scale` with `count_pos`, `short`, `size`, `hg`, `g_pos`,
  `r_pos`, `width`; C4.81 `poly`, `torus`, `curve`, `character`, `box` (definitions), `periodic` (`poly_move`),
  `poly_torus` (`pointwise`); C4.82 `closeTo`, `boundary`, `points`, `probability` (definitions), `coarse`
  (`translation`, under the record's hypotheses verbatim, with the same ξ); C4.85 `Small` (definition); C4.89
  `move`, `meanShift` (definitions), `mean_bound` (`compare`, with 0 < H); C4.90 `empirical`, `Regular`
  (definitions only). If C4.80 or `coarse` were withdrawn, `compare` and all the lemmas would stand and only
  `control_loss`'s use in `translation` and `translation` would fall (`control_loss` itself takes the strip bound as
  its hypothesis `hp`); if `mem_window`, `periodic`/`poly_torus` or `mean_bound` were withdrawn, `compare` would
  fall. No statement of pull request 314 is used (316 imports only `STRecord`).

## What `compare` and `translation` stand beside, and what they are not

They stand beside the third paragraph of C4.37 §3, from "Put H = …" to "Consequently it remains to bound
E_t G(t)A(t, z(t))": the translation of the sample by h = 0, …, H − 1, its end loss, the invariance of the digit
test off the coarse strips of §2.4 with its cost, the extension at the endpoints, and the Taylor step with its
effect on F. They are not: the smoothing step (first two paragraphs), the Cauchy–Schwarz, freezing and unfreezing
of the fourth paragraph, display (6), the bound for the translated average, (5), (1), the stable form or any
threshold; and they are about any polynomial with the two hypotheses, not about the record's convolution.

## The compile (`compile-2027-01-01/REPORT.md`, `logs/Check316.log`, looked at once after my verdicts)

All seven modules: exit 0, no warnings; 21 theorems and 10 definitions; the three standard axioms only. The
printouts of `digits`, `bounded`, `loss`, `compare` and `translation` are what I read from the sources and tested:
`digits R t` = (⌊(curve R t).1⌋, ⌊(curve R t).2⌋); `bounded` at the realized pairs of W only; `loss` = 4H/#W + (cost
+ 4·`Lumen.Strips.probability` R N ξ 1 (4ε)). The cited declarations are printed with the namespaces I gave
(`Lumen.Strips.coarse`, `Lumen.NearVertex.window_card`, `mem_window`, `Lumen.Translate.mean_bound`,
`Lumen.PolyTest.poly_torus`, `periodic`, `Lumen.Saving.sample_size`, `Lumen.Saving.Scale`). No difference from my
reading.

Rule breaches of my own: none. Nothing of mine runs on ivory or on the M4.


