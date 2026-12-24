# F12S, round 11: blueprint for the field `c12_34` (base 8P + 1)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. **It is not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/` on ivory unless they begin with
`contrib/` or `PUSH24/` (the working copy `~/projects/niceness-conjectures`, read only).

## State and next step

(Current state only, written 2026-12-24 05:49 UTC. The dated entries made while the design was written are in
`F12S/design11-work/STATE-HISTORY.txt`.)

**The design is complete.** The text was read in full, 26 statements are frozen and compiled as
a sketch (all six files exit 0 after the last change), the final theorem and the assembly leg are derived from
them in Lean, the tests and the consumer check are done, the legs are laid out for seven builders, the builders'
brief is written (`F12S/BRIEF-LEG11.md`), and the `sorry`-carrying sketch files are removed from eventeo's shared
directory (`R11Defs` stays there, compiled). Nothing of the designer's runs on ivory or on eventeo. No builder has
started. **Next step (the director's):** issue `BRIEF-LEG11.md` to builders A to G with the leg table of Part 4;
builder A's first action is leg L0. Round 12 (`F12S/DESIGN-ROUND12.md`, another designer's) does not depend on
this round; its builders may import the DONE modules of Y1, Y2, M1 and M2, so those names must not change.

## The answer in short

- **The field.** `c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)`. Its text is
  `contrib/lumen/eight-bridge/PROOF.md` (EB, 4,051 words). It is the natural field after round 10: the same XII5
  layer (certificate, median weights, Gauss bound, smooth square weights), which round 10 has built, carries its
  §1 and the ends of its §2. **It is not a small round.** EB is a statement about PAIRS of digits and needs six
  things that no earlier round has: a certificate for a cube window against a square window of ANOTHER digit or of
  the middle of the word; the second middle segment (`X₇`); XII2 Lemma 5 with the valuation; a count modulo `2P`
  with a parity frequency and a perturbed weight; XII14 Lemma W; and the algebra of §2.3.
- **Size.** 26 frozen statements (12 of the layer, 14 of the field), 27 legs for builders A to G (L0, the shared
  definitions, and L1 to L26, one proving leg per frozen statement), then integration and audit. Estimated 14,300
  lines of Lean and **3.5 to 5 hours of wall time to the field with no hypothesis**, from the measured rate of round 10 (12,454 lines by seven builders in two hours, about 890
  lines per builder-hour) and the sizes of the round-10 modules that each leg ports or mirrors (Part 4).
- **The sketch** `F12S/sketch/round11/` (six files, module prefix `R11`) compiles on eventeo, every file with exit
  0 (Part 2.0). `c12_34_R11 : Field34` is proved there from two frozen statements, and `pair_final_skel` (the
  assembly leg F2) from seven others; the probe finds `Field34` Expr-equal to the type of the field
  `Remaining11.c12_34`.
- **Tests** (Part 3.1): every frozen statement was tested before freezing, by exact arithmetic where it carries an
  index convention and at the smallest primes where it speaks of real ends. Tightest margins: `.357 + 7.508·.019 =
  .499652 < .5` (O1, exact rationals); the size bounds of case I, `1,999,304 < 2,000,000` (O2); `Q = 8, |t| = 8`:
  `.49822 < .5` (E2); the middle error `.094376 < .095` (M3); the count of row (2, 2): main term over error bound
  `1.022 > 1` (C4).
- **The consumer check** (Part 3.2, 3.3) passes: for every consumer leg each number and structural fact has a
  frozen statement (or a compiled round-10 or package theorem) that supplies it, and the script
  `design11-work/consumer_check.py` recomputes all chains of constants from the frozen statements alone (141
  checks). It found **one defect, repaired before the final freeze**: C3 `arc_hit` gave the square coordinates
  `(c₁, ρ, σ)` only existentially, and the consumer C5 needs their values; they are now explicit definitions.
- **Four deviations from the text's route** (Part 2.3; none repairs a gap in the mathematics, all are the
  designer's own and are tested): the citation of XII14 Corollary 8 (b) is replaced by the text's own parity
  argument; Corollary 8 (a) is re-derived inside the round from Lemma W; the count row (3, 1) is dropped because
  the text's shortcut closes it; the middle certificate uses the half-width `T8 P` of the ends.
- **The weakest point** (Part 5): the count of row (2, 2). The route has 2.2 % of room at `P = 2·10⁶` (the text's
  own estimate: 1.75 %), and it rests on the new counting lemma C1 with the perturbed weight at exactly the
  constants `7/8` and `.849`. C1 is also the largest piece of new analysis. A builder who loses 2 % anywhere on
  that chain cannot close C4 by this route.

## Part 1. The text, step by step

EB was read in full twice (4,051 words), with `contrib/lumen/cofactor-eight/PROOF.md` (E8) and
`contrib/lumen/eight-24/PROOF.md` (T24) in full, XII8 §§0–3, XII14 §§0–4 and §6, XII2 Lemma 5. "Exists" is checked
by `grep` on the sources and by `#check` in `sketch/round11/R11Reuse.lean` (46 names, compiled).

| # | step of the text | what it needs | exists in Lean (module: name) | new in round 11 |
|---|---|---|---|---|
| 1 | EB, first paragraph: `u + v = L`; the forced ends are digits of `n²`, `n³`; "a square in either window cannot equal a cube in either window" | XII2 §0 [C12] | `F12S/Next/C0`: `c12_0_holds`, `sq_key`, `cu_key`, `word_inj`, `two_run_eq`; `Lumen/Windows`: `high`, `low`, `Window.disjoint`, `Window.inj` (one digit's own end only) | M2 `cross_windows`, parts 1, 2 (the squares of one end against the cubes of the OTHER end) |
| 2 | "By XII14 Corollary 8 (a) … `.5994P < l`, `B ≤ P + 1029`"; "endpoint exceptions `J(0)`, `J(m)`, `K(m)` are too small" | Corollary 8 (a) (in XII14: Theorem C of XII5 and Lemma W) | `R8S/R8SFinal`: `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`, `KGe_mono`, `JGe_mono` | E5 `wallW`, E6 `top_ends8` (decision D-2), F1 `pair_shape` |
| 3 | "`P` divides neither digit, by the square period" | XII5 Lemma 1 | `R10X0Prog`: `sq_prog`; `Window.inj` | inside O1; the conclusion `¬ P ∣ x` of E1 |
| 4 | `E = ⌈.5994P⌉`, `T = ⌊(E − 5)/2⌋`, `.29968P < T < .3P`, `b/T < 26.7` | — | — | `E8`, `T8` in `R11Defs`; the inequalities in each leg (exact, Part 3.3 S0) |
| 5 | §1: certificate E8 (1), (2); the median cost `.357`; the table `w_j`; "some `|U(jP)| ≥ .019`"; cases I, II | XII5 Lemmas 3 to 8 | `R10X1Cert`: `cert1`; `R10X2Median`: `median_mass`, `median_struct`; `R10X3Gauss`: `lemma8` | W1 `wtab_bound`; O1 `odd_class8` |
| 6 | §1.1: the two smooth weights, `c(u)`, the sums `1.17`, `1.282`, the parity factor `.854` | F §3.1, FB §3 | `R10X4Sq`: `sq_weight`, `sq_expand`; `R10X5bPar`: `sq_mass_par`; `R10O2CaseIa`: `o2_hL` (sum ≤ 1.14), `o2_c_cube`, `o2_unscaled`; `R10O3Sum`: `o3_hL` (sum ≤ 1.29); `R10O3Coef`: `o3_c_norm` | nothing (1.14 ≤ 1.17; with 1.29 in place of 1.282 case II still closes, Part 3.3 S3) |
| 7 | §1.2: case I (table `C(q, t)`, separation, `|s| < 100`, sine-squared weight) | — | the modules `R10O2CaseI*` as a model (they are for `m = 4P`) | O2 `odd_caseI8` |
| 8 | §1.3: case II; the digits `1`, `m − 1` (E8 §4.3) | — | `R10O3Ends`: `o3_ends` (any `m ≥ 8`, `E ≥ 9`); `R10O3*` as a model | O3 `odd_caseII8` |
| 9 | §2: (7) for the ends, error `.127`, "`r = 1` at `jP`" | XII5 Lemmas 3 to 8 | `cert1`, `median_mass`, `lemma8` (its fourth clause is `r = 1`) | E1 `end_ineq`; `Ineq7` in `R11Defs` |
| 10 | §2: (7) for `Z₇`, `Z₁` by XII8 Theorem 2: both segments, both orientations, the LONGER square window; error `.095` | XII8 Lemmas 1 to 4 | `R8S/R8SMiddle`: `mid_cube_digit`, `middle_runs`, `mid_floor`, `mid_pow_cube`; `R8S/R8SPair`: `pair_X_eq`, `pair_Fmid_quad` (segment `X₁` only; the square window of `a` only, length ≤ min(u, v)) | Y1 `cert_cross`, Y2 `gauss_gen`, M1 `mid7_digit`, M1b `mid_quad`, M2 `cross_windows` parts 3, 4, M3 `mid_ineq` |
| 11 | §2: (7) forces `QZ = 8Ph + t`; the three bullets; §2.2's exclusions of `|t| = 16` and `Q = 8` | elementary bounds of `D_T` | `R10E1Class`: `e1_near` (a model) | E2 `rel_of_ineq` |
| 12 | §2.1: odd end multipliers, by reflection | distinct cube digits in an end | `R10E2Odd`: `e2_cube_inj` (any `m`), `even_oddq` (the model, for `4P`) | E3 `end_Qodd` |
| 13 | §2.2: the end list | — | — | E4 `even_end_list`; `EndList`, `EndRel` |
| 14 | §2.3: the two identities, `γ = ±α`, parity; XII2 Lemma 5 "`v₂(n) = 1`"; alternative 2, "both `Q = 2`: XII14 Corollary 8 (b)" | Lemma 5 with the valuation; Corollary 8 (b) (in XII14: XII8 Corollary 4 and XII2 Theorem M2) | `R10Z1Lem5`: `xii2_lemma5` (the parity of `v₂(m)` only), `z1_two_adic`, `z1_fac` | Z2 `xii2_lemma5_val`; A1 `pair_alg` (decisions D-1, D-3); `MidRel` |
| 15 | §3: the count modulo `2P`, the perturbed weight, (8), (9) | T24 §1 | `R10X6LemR`: `lemmaR` (odd prime modulus, one triangle), its tools `x6_expand`, `x6_core`, `x6_l1`, `x6_conv` | C1m `tri_mass`, C1 `count2P`, C2 `overlap9` |
| 16 | §4: the windows, the coordinates `u_p`, `y_p`, "every hit is a digit collision" | T24 §2 | `R10E4Dig`: `e4_sqgen_hi`, `e4_sqgen_lo`, `e4_cube_eq`; `R10E4Count`: `e4_roots` | C3 `arc_hit`; `arcB`, `arcC`, `arcRho`, `arcSig` |
| 17 | §5: positivity for the rows (3, 1), (2, 6), (2, 2) | — | `R10E4Choice`, `R10E4Last` as a model | C4 `count_hit` (rows (2, 6) and (2, 2); decision D-3) |
| 18 | §5, last paragraph: the digits `4P ± 2` (E8 §§3.3, 3.4) | — | — | C5 `special_digits` |
| 19 | the assembly | — | — | F2 `pair_final`; F3 `c12_34_R11` (proved in the sketch) |

The contributor's own Lean file `contrib/lumen/eight-bridge/Pair.lean` (120 lines, Mathlib only, not part of our
package; read in full) proves four facts that three legs can use as models: `lift_pair` (the two identities of §2.3
from the cleared congruences and the size bounds: the first step of A1), `envelope` (`|4x − 1/2| ≤ 4x − 1/2 +
(1 − x)^8`: the majorant of C1m), `phase` and `hit` (the phase identity and the floor label of §4 for any step `q`:
the second half of C3, with the drift bound `|δ| < 8P²` where C3 has `|δ| ≤ 16P²`).

## Part 2. The statements

### 2.0 Files and compile results

All compiled on eventeo with `~/research/f12s-r6/compile.sh <Module>`, one at a time, after the last change of the
statements (05:32 UTC). A compile waits for the lock that the integration and audit rounds share (6 seconds to 4
minutes during the design). The six logs are in `F12S/design11-work/compile-logs/`.

| file (`F12S/sketch/round11/`) | lines | sha256 (first 16) | content | START–END (UTC, 2026-12-24) | exit | wall | peak |
|---|---:|---|---|---|---:|---:|---:|
| `R11Defs.lean` | 128 | `4063bf937b59cc97` | every non-theorem declaration; no `sorry` | 05:33:30–05:33:35 | 0 | 4.7 s | 6,518 MB |
| `R11Layer.lean` | 160 | `43ab18d236c9e25a` | 12 frozen statements (`sorry` bodies) | 05:35:53–05:35:58 | 0 | 5.1 s | 6,529 MB |
| `R11Eight.lean` | 150 | `28bf7806e8c6f30c` | 14 frozen statements; `odd_ends8` and `c12_34_R11 : Field34` PROVED from them | 05:36:53–05:36:58 | 0 | 4.7 s | 6,523 MB |
| `R11Skel.lean` | 131 | `91660cd7d933aaf0` | `pair_final_skel`, of the type of F2 (`rfl`), derived from E4, M3, E2, A1, M2, C4, C5 and the package's windows; 9 `sorry`s, each an elementary arithmetic sub-goal of leg F2 | 05:40:37–05:40:42 | 0 | 5.5 s | 6,552 MB |
| `R11Probe.lean` | 27 | `655bcc9f602ce0b8` | `Field34` against the field `Remaining11.c12_34`: term, `rfl`, Expr equality | 05:43:22–05:43:27 | 0 | 4.7 s | 6,825 MB |
| `R11Reuse.lean` | 93 | `e236c235f9d85a0d` | 46 `#check`s of reused names; `Ucube = Ugen (phase)`, `Fmid = Fcut … v`, `Window.disjoint` as `CrossWin` by `rfl`; the table sum `7508/1000` | 05:43:47–05:43:51 | 0 | 4.7 s | 6,557 MB |

The probe's log line: "Field34: body is Expr-equal to the type of the field Remaining11.c12_34". `#print axioms
F12S.R11.c12_34_R11` in the sketch gives `propext`, `sorryAx`, `Classical.choice`, `Quot.sound`, as a sketch
must. The first pass (five files, 04:34:02–04:34:49 UTC) and the pass after the tests (05:17 to 05:29 UTC, with
`R11Skel` at its first attempt) ended with exit 0 as well. `R11Layer` and `R11Eight` have 12 and 14 `sorry`
warnings (one per frozen statement), `R11Skel` two (its two declarations with arithmetic sub-goals), and no log
has an error.

**The sketch is not left on eventeo.** After the last compile (05:44 UTC) the designer removed the sources and
oleans of `R11Layer`, `R11Eight`, `R11Skel`, `R11Probe`, `R11Reuse` from `~/research/f12s-r6/` (they carry
`sorry`), and left `src/R11Defs.lean` (the same bytes as the sketch file) with `build/R11Defs.olean` (no `sorry`).
No builder creates a module with one of those five names. To compile the sketch again, copy the six files of
`F12S/sketch/round11/` to `src/` and compile them in the order of the table.

### 2.1 Shared definitions (`R11Defs`; no leg defines them again)

`Field34` (verbatim); `E8 P = cdiv (5994 * P) 10000`, `T8 P = (E8 P − 5)/2`, `Etop P = P + 1030`; `OddEnds8`,
`TopEnds8`; `Ugen m F T k₀ h` (the cube average of an arbitrary phase; `Ucube m x = Ugen m (phase m x)` by `rfl`);
`Fcut m a c u v cut` (the middle phase above a cut; `Fmid = Fcut … v` by `rfl`), `cut7 u v = max(2L, L + 2v)`;
`X1`, `X7`, `Z1`, `Z7`; `wtab` (EB's fifteen weights) and `Ineq7 P err Z` (EB (7) at `T = T8 P`); `EndList`,
`EndRel`, `MidRel`; `triW`, `triPer`, `triA` (the weights of the count); `arcB`, `arcC`, `arcRho`, `arcSig` (the
square coordinates of an end); `PairShape`. The window objects are the package's (`Lumen.Address`), the layer is
round 10's (`F12S.R10`), `CrossWin` and `cubeCoef` are round 8's (`F12S.R8.S`).

### 2.2 The statements and their owners

Layer (`R11Layer.lean`; none is specific to `c12_34` except by the modulus `2P` of the count):

| id | name | the text | in one line | builder |
|---|---|---|---|---|
| Y1 | `cert_cross` | XII5 Lemmas 3, 6; XII8 §3 (1) | round 10's `cert1` for the cube labels of ANY real phase `F`, under `CrossWin` | B |
| Y2 | `gauss_gen` | XII8 Lemma 4, Lemma 3 (c) | for `F = X·C(k, 2) + βk + γ`, `r = m/gcd(m, hX)`: `‖U‖ ≤ √r/T` if `T ≤ r`; `‖U‖ = D_T(hβ/m)` if `r = 1` | C |
| Z2 | `xii2_lemma5_val` | XII2 Lemma 5 | `4 ∣ m`, both digits even: `2·v₂(n) + 1 = v₂(m)` | A |
| W1 | `wtab_bound` | EB §1 | `2F(jP/b) ≤ w_j`, `j = 1, …, 15` | A |
| M1 | `mid7_digit` | XII8 Lemmas 1, 3 | the cube digits of the segment of `X₇` | D |
| M1b | `mid_quad` | XII8 Lemma 3 (b) to (d) | for even digits both segment phases are `X·C(k, 2) + (−X/m + 8c₁)k + γ`, `X = X₁`, `X₇` | D |
| M2 | `cross_windows` | EB first paragraph; XII8 Theorem 2's hypothesis | four `CrossWin` facts of a nice two-run word: each end's squares against the other end's cubes and against both segments | D |
| C1m | `tri_mass` | T24 §1; EB §3 "Proof of the improvement" | Fourier mass of the weight in `n` on each parity class ≤ `κ′·N·H/2`, `κ′ = 1` or `.849` | F |
| C1 | `count2P` | T24 §1 Lemma; EB §3 | the weighted count of `Q(n) ≡ c + ps (mod 2P)` is `κ(H²/N)·Σ B·C` up to `κ′√P·HSR`; `(κ, κ′) = (1, 1)` or `(7/8, .849)` | F |
| C2 | `overlap9` | EB (9) | the lower bound of `Σ_p B(p)·C(c + ps)` from the separation of `rs` modulo `P` | F |
| C3 | `arc_hit` | T24 §2; EB §4 | the square digits of `2ys` in the coordinates `(arcC, arcRho, arcSig)`; a residue in the arc is a digit collision | G |
| E5 | `wallW` | XII14 Lemma W, Corollary W | `q·x³ = mζ + τ`, `m = dP`, `6|τ|qd² ≤ m`: no end of `x` reaches `P + 4qd + 6` | B |

The field (`R11Eight.lean`):

| id | name | the text | in one line | builder |
|---|---|---|---|---|
| O1 | `odd_class8` | EB §1 to "either I or II" | an odd digit with an end `≥ E8 P` is in case I or II | C |
| O2 | `odd_caseI8` | EB §§1.1, 1.2 | case I is impossible | E |
| O3 | `odd_caseII8` | EB §§1.1, 1.3; E8 §4.3 | case II is impossible | C |
| — | `odd_ends8` | EB §1 | proved in the sketch from O1 to O3 | (F2's file) |
| E1 | `end_ineq` | EB §2 "For the ends …"; E8 §1 | an even digit `2y` with an end `≥ E8 P`: `P ∤ x` and (7) for `Z = y³`, error `.127` | B |
| E2 | `rel_of_ineq` | EB §2 after (7); §2.2's two exclusions | (7) and `P ∤ Z` force `QZ = 8Ph + t`, `Q ≤ 9`, `Q ≠ 8`, `gcd(h, Q) = 1`, `0 < |t| ≤ 17`, `|t| ≠ 16` for even `Q`; `Q ≤ 7` at error `.095` | A |
| E3 | `end_Qodd` | EB §2.1 | no end `≥ E8 P` with `Q` odd | F |
| E4 | `even_end_list` | EB §2.2 | an even digit with an end `≥ E8 P` has an `EndRel` | A |
| E6 | `top_ends8` | XII14 Corollary 8 (a) | every digit `1 ≤ x < m` has both ends `≤ P + 1029` | A |
| F1 | `pair_shape` | EB first paragraph; last line of §1; XII2 Lemma 5 | a nice two-run word has `PairShape` | A |
| M3 | `mid_ineq` | EB §2 "For `Z = Z₇, Z₁` …" | (7) for `Z₇` and for `Z₁`, error `.095`, when `P ∤ Z` | B |
| A1 | `pair_alg` | EB §2.3 | the four relations leave: `A`, `C` odd, both `Q ∈ {2, 4}`, one `Q = 4`, both slopes `1` or both `3`, `C ≡ ±A (mod P)` | D |
| C4 | `count_hit` | EB §§3 to 5 | a cube window of a digit with `Q = 4` and a long enough square window of a digit with `ys⁶ ≡ (v₀/2)²` share a digit | G |
| C5 | `special_digits` | EB §5 end; E8 §3.4 | the digits `4P ± 2` have both ends below `E8 P` | E |
| F2 | `pair_final` | EB §§2 to 5 | `PairShape` of a nice word is impossible | B |
| F3 | `c12_34_R11` | — | proved in the sketch from F1, F2 | B |

### 2.3 Where the round leaves the text's route (stated plainly; none repairs a gap in the mathematics)

- **D-1. No use of XII14 Corollary 8 (b).** EB §2.3, alternative 2, excludes "both `Q = 2`" by citing Corollary
  8 (b) (no nice word with both digits in the class 𝒦₈), which in XII14 rests on XII8 Corollary 4 (two
  double-precision computations) and on XII2 Theorem M2 (6,078 words). A1 excludes it by the parity argument that
  the text itself gives for alternative 1 in the last paragraph of §2.3: in `EndRel` the cofactor `h` is prime to
  `Q`, hence odd; then `σ = +1` gives `A ≡ C (mod 4P)`, so `a = c`, and `σ = −1` gives `C = 4P − A` and
  `C³ ≡ −β (mod 8P)` against `C³ ≡ 4P − β`. Test: `t_alg.py` part 2 (904 configurations at the odd primes below
  260; none has both `Q = 2`).
- **D-2. XII14 Corollary 8 (a) is re-derived, not cited.** In XII14 it rests on Theorem C of XII5 and Lemma W.
  Here E6 follows from the round's own statements: an odd digit has both ends below `E8 P` (O1 to O3); an even
  digit with an end `≥ E8 P` has an `EndRel` (E4), which is the hypothesis of Lemma W with `d = 8`, `q = Q ≤ 6`,
  `τ = 8t`, `6|τ|qd² ≤ 258,048 ≤ m`, so its ends are below `P + 4qd + 6 ≤ P + 198`. E5 is frozen 6 positions weaker
  than the text's `J ≤ P + 4qd − 1`, so that round 10's `e2_cube_inj` (distinct cube labels on `E − 6` consecutive
  positions) is enough. Test: the actual ends at two primes (the only digit with an end above `E8 P` has `P + 7`).
- **D-3. The count row (3, 1) is not built.** The text keeps it "as it works even without the second lift
  condition" but closes alternative 1 by the shortcut of §2.3's last paragraph; A1 uses the shortcut, so C4 has
  the rows (2, 6) and (2, 2) only, both with step `q = 2`. Test: `t_alg.py` part 2 (no configuration with both
  `Q = 6`).
- **D-4. The middle certificate uses the half-width `T8 P` of the ends** (the text: `.29968P < T₁ ≤ L/4`). A
  window of half-width `T8 P` fits every segment (`2·T8 − 1 ≤ E8 − 6 ≤ min(u, v) − 4`), the middle error stays
  below `.095` (`.094376`), and (7) then has the same `D_T` for ends and middle, so one statement E2 serves both
  and the text's exclusion of `Q = 8` (§2.2, by `D_T(1/P)`) holds in the middle too. `MidRel` therefore has an
  integer relation with `Q ≤ 7` where the text has a congruence modulo `P` after cancelling `8`.
- Two smaller points. E2 contains §2.2's exclusions of `|t| = 16` and `Q = 8` (they use only (7)), so E4 is pure
  arithmetic. In O3 the sum of the sine coefficients comes from round 10 as `1.29`, not the text's `1.282`; the
  chain still closes (`.30861 < .31217`).

## Part 3. Tests before freezing, and the consumer check

### 3.1 The tests

Scripts and their outputs are in `F12S/design11-work/` (copies of the eventeo runs in eventeo
`~/research/design11/`). "Exact" is integer or rational arithmetic.

| statement | test | instances | result, tightest margin | script |
|---|---|---|---|---|
| C3 `arc_hit` | the square formula with the explicit `(arcC, arcRho, arcSig)`; the hit implication, with edge residues | 17,089 addresses; 3,655 hits, 387 at `z ∈ {0, 1, N − 2, N − 1}` | all equal (exact) | `t_exact.py` A |
| M1 `mid7_digit`, M1b `mid_quad` | digits of `n³` in the segment of `X₇` (and of `X₁` as a control of the harness); the quadratic form with an integer `c₁` | 919 + 961 digits; 4,200 values | all equal (exact) | `t_exact.py` B |
| M2 `cross_windows` | the four address maps: every label is a digit of `n²`, `n³` in the stated run | 11,822 labels | all (exact) | `t_exact.py` C |
| E5 `wallW` | the wall points of Lemma W under the frozen hypotheses | 400 digits (largest `6|τ|qd²/m = .998`), 1,200 wall points | the first pair collides at 1,180, the second at the other 20 | `t_exact.py` D |
| C1m `tri_mass` | brute force | 676 cases | mass/bound ≤ 1.000000 (triangle), ≤ .979740 (perturbed); with `9H > 2P` the bound fails (1.113): the hypothesis is needed | `t_count.py` E |
| C1 `count2P` | brute-force counts | 466 at primes below 180; samples at 2003 to 5003 | error/bound ≤ .344 | `t_count.py` F |
| C2 `overlap9` | direct sums | 400, `P` = 2003 to 20011 | true/bound ≥ 1.0019 (sharp) | `t_count.py` G |
| Y2 `gauss_gen` | direct sums | 796 with `T ≤ r`, 422 with `r = 1` | ratio ≤ 1.0000; identity to `2·10⁻¹⁰` | `t_count.py` H |
| Y1 `cert_cross` | collision-free instances with random real phases; the sign of the minorant's kernel at missed digits | 299; 20,000 points | holds (smallest right side over left: 2.83); kernel ≤ `2.6·10⁻¹⁵` | `t_count.py` I, I2 |
| A1 `pair_alg` | exhaustive: the size bound over all rows; all solutions of the two identities; all configurations modulo `P` | 52 solution tuples; 904 configurations at primes below 260 | size `1,898,190 < 2,000,000` (5.1 %); no violation | `t_alg.py` |
| E2 `rel_of_ineq` | every class `Z = (8Ph + t)/Q`, `Q ≤ 15`, `|t| ≤ 60`, with the actual weights and `D_T` | 1,122 classes at each of `P` = 2,000,003, 2,000,029, 10,000,019 | no class outside the conclusion satisfies (7); largest sum outside: `.36865` against `.373` (error `.127`), `.37486` against `.405` (error `.095`) | `consumer_check.py` S4b |
| W1 `wtab_bound` | values at `P = 2·10⁶, 10⁷, 10⁹, 10¹²` and the limit `j/8` with the Lipschitz allowance | 15 weights | smallest margin `.000155` | `consumer_check.py` S9 |
| C5 `special_digits`, E3 `end_Qodd`, E4 `even_end_list`, E5/E6, `odd_ends8` | the ACTUAL ends `J(x)`, `K(x)` by the package's definitions `LowOK`, `HighOK` | 803 digits at `P = 2,000,003`, 779 at `P = 2,000,029`: the two special digits, all even digits with `Q ≤ 9`, `|t| ≤ 17`, odd digits with small relations, 600 random | no statement violated. Special digits: largest end 1,007,604 against `E8 = 1,198,818`. Odd `Q`: 987,776. The one digit with an end above `E8` (`x = m − 2`): `P + 7` against the wall `P + 70`. Odd digits: 8,046 | `t_ends.py ends` |
| C4 `count_hit` | common labels of the two windows, by the definitions, for EVERY admissible pair `(y, ys)` of the prime, both cube ends, both square ends, three pairs of lengths with the shortest square window that `hlen` allows | 1,392 pairs of windows: 96 at 2,000,003 (`v₀ = ±6`), 576 at 2,000,029 (`v₀ = ±2`), 720 at 2,000,083 (`v₀ = ±6`) | every pair has common labels; the fewest: 45,006 | `t_ends.py count2`, `count6` |
| Z2 `xii2_lemma5_val` | read against round 10's proof of Z1 | — | Z1's proof obtains `k + k = B` (`hkB`) from the hypotheses of Z2 alone and then discards it | `r10-work/src/R10Z1Lem5.lean` |
| O1 to O3, E1, M3, F1, F2 | their chains of constants; F2 also by a compiled derivation | — | Part 3.3; `R11Skel.lean` | `consumer_check.py` |

Degenerate and vacuous instances looked at: `count_hit` at a prime `≡ 2 (mod 3)` for `v₀ = ±2` (vacuous by its own
hypotheses: `ys⁶ ≡ 1` forces `ys² ≡ 1` there, the excluded special case; so 2,000,003 was run for `v₀ = ±6` only)
and at a prime where 3 is not a cube (2,000,029, `v₀ = ±6`: the run found no admissible pair); `tri_mass`
without `9H ≤ 2P` (false, so the hypothesis stays); `wallW` at the edge of its size condition; `arc_hit` at the
edge residues; `rel_of_ineq` with `P ∣ Z` excluded by hypothesis (the sum is then `7.5`, far above); `mid_quad`
needs only `u, v ≥ 1`; `E8`, `T8` at the left end `P = 2,000,000` (`(E − 6) − (2T − 1) = 0`: the window is exactly
full at some `P`, never over).

Controls that taught nothing and are not counted: a "`H` odd" control of `tri_mass` (the half-mass identity needs
only `H ≤ P`; `Even H` is harmless), an "`A + B` even" control of `count2P`, a planted-collision control of
`cert_cross` at small sizes.

### 3.2 The consumer check: what each consumer leg needs, and who supplies it

| consumer | needs | supplied by |
|---|---|---|
| O1 | the window of `x` at `E8 P` | package `high`, `low` (`8 ≤ E8 P`) |
| | `P ∤ x` | X0 `sq_prog` with `Window.inj` (period ≤ 8) |
| | `V(0)/2 ≤ Σ F|U||V| + 8/b³`; mass-one weights with `Σ F|V| ≤ 2b/T` on `2T − 1` addresses | X1 `cert1`; X2 `median_mass` |
| | `|U(h)| ≤ √r/T`, `r = m/gcd(h, m) ≥ P > T` (`gcd(x³, m) = 1`); at `h = jP`: `|U| ≤ r^{3/2}/(T² sin² πθ)`, `r ∣ 8`; `= D_T` at `r = 1` | X3 `lemma8`, clauses 2, 3, 4 |
| | `2F(jP/b) ≤ w_j`, `Σ w_j = 7.508` | W1; `decide` |
| O2 | all of O1's, and: `|V(h)| ≤ Σ_i |c(i − h/b)| D_T((h − i)s/m)`; `V(0)` from below | X4 `sq_weight`, X4b `sq_expand` |
| | the parity weight `(1 + 1/√2)/2`, with `|U(h)| ≤ √(m/2)/T` on even `h` (clause 2 of X3 with `r ≤ m/2`) | X5b `sq_mass_par` |
| | `Σ_u |c((m/b)(u − t))| ≤ 1.17`; `|c(u)| ≤ .18/|u|³` | `o2_hL` (1.14), `o2_c_cube` (round 10) |
| | `|V|` as a product of two normalised sums, for `|s|_m < 100` | X2b `median_struct` |
| O3 | as O2 with the sine weight: sum `≤ 1.29`, main terms `2/π`, `2/(3π)`, tails `.16/u²`; the digits `1`, `m − 1` | `o3_hL`, `o3_c_norm`, `o3_ends` (round 10) |
| E1 | as O1's first four rows; `r = P` for even `x` at `P ∤ h`, `r = 1` at `h = jP` | X1, X2, X3 clauses 2, 4, X0 |
| E2 | `2F(jP/b) ≤ w_j`; elementary bounds of `D_T` | W1 |
| E3 | distinct cube labels on `E − 6` consecutive positions of an end | `e2_cube_inj` (round 10) |
| E4 | (7) with `P ∤ x`; the relation; no odd `Q` | E1, E2, E3 |
| E6 | odd digits; the list; the wall; monotonicity | `odd_ends8`, E4, E5, `KGe_mono`, `JGe_mono` |
| F1 | `u + v = L` and the two ends; the endpoints `a = m`, `c = 0`, `c = m`; the top bound; both digits even; `v₂(n) = 1` | `c12_0_holds`; `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`; E6; `odd_ends8`; Z2 |
| M3 | squares of the longer end against the cubes of both segments | M2, parts 3, 4 |
| | the certificate for a foreign phase; the median weights on the longer end (`T₂ = (B − 3)/2 > .3999P`) | Y1; X2 with the package's `high`/`low` |
| | the phase is `X·C(k, 2) + (−X/m + 8c₁)k + γ`, `X = 8Z`: `r = P` at `P ∤ h` (bound `√P/T`), `r = 1` at `h = jP` (value `D_T(jZ/(8P))`, as `D_T` is even and 1-periodic) | M1b; Y2, both clauses |
| A1 | nothing of the layer: `EndRel` twice, `MidRel` twice | E4; M3 with E2 (compiled in `R11Skel.skel_mid`) |
| C4 | the count, the overlap, the coordinates and the hit | C1 (with C1m), C2, C3 |
| C5 | the explicit square coordinates of `ys = 2P ± 1` and the hit criterion | C3 (explicit since the repair below) |
| F2 | both `EndRel`s; both `MidRel`s; A1's conclusion; the four `CrossWin`s (two from M2, two from the package's `Window.disjoint`); C4; C5 | **compiled**: `R11Skel.pair_final_skel` |

**Defect found and repaired.** In the first freeze C3 `arc_hit` read `∃ c₁ ρ σ, …`. C5's direct sweep needs the
values (`σ = 1`, `ρ = 3` at the low end and `σ = 2P − 1`, `ρ = 0` at the high end for `ys = 2P ± 1`), and an
existential statement would have forced leg C5 to prove the square formula again and left its hit criterion tied
to unknown parameters. `arcB`, `arcC`, `arcRho`, `arcSig` were added to `R11Defs` and C3 now states its facts for
them. They are exactly the parameters the test `t_exact.py` A had used. No other existential statement hides a
value that a consumer needs (looked at: `mid_quad`'s `c₁`, `γ`; O1's, E2's, E4's relations; round 10's
`median_mass`, `sq_prog`, `e2_cube_inj`). No statement is one-sided against its use, and no factor is missing:
the parity factor is in X5b, `κ` and `κ′` are in C1, the factor `2` of `±j` is in `Ineq7`.

**What F2's compiled derivation leaves.** Nine `sorry`s in `R11Skel.lean`, all arithmetic with what is in scope:
`gcd(h, 4) = 1 ⇒ h` odd; `4y³ = 8Ph + t ⇒ 2y³ = 4Ph + t/2`; the special digit `y = 2P ± 1` from `y² ≡ 1`,
`y³ = 2Ph ± 1`, `h` odd, `y` odd, `y < 4P`; `P ∣ ys⁶ − (t/4)²` (four times, from the `EndRel`s and A1's slopes);
`P ∣ ys² − y²` (twice, from `C ≡ ±A`).

### 3.3 The chains of constants, recomputed (`design11-work/consumer_check.py`, 2.3 s on ivory, 141 checks)

The script assumes the frozen statements and the definitions, and no number of the text; each number of the text
is recomputed and compared. Analytic constants are in floating point at `P = 2,000,000` (every error term
decreases in `P`); integer conditions are exact and scanned over 60,241 values of `P`.

| chain | value | bound | margin |
|---|---|---|---|
| S0: `T − .29968P`; `26.7T − b`; `(E − 6) − (2T − 1)` | 37; 3,899; 0 | > 0; > 0; ≥ 0 | exact |
| S0: `L − (Etop − 1) − E8` (F1: the other run is long) | 171 | ≥ 0 | exact; grows as `.0006P` |
| S0: `T₂ − .3999P`; `5⌈L/2⌉ − 4P`; `5L − 8P` (`hlen`) | 198.2; 1; 1 | > 0; ≥ 0; ≥ 0 | exact |
| O1: median cost `2b√m/T² + 8/b³` | .356271 | .357 | .0007 |
| O1: `.357 + 7.508·.019` | .499652 | .5 | **.000348** |
| O1: `mθ` | 293.4 | 300 | 2.2 % |
| O2: sine-squared cost | .17790 | .179 | .0011 |
| O2: the six rows, `q²V₁³ + J³t²` | at most 1,999,304 | 2,000,000 | **.035 %** (exact) |
| O2: the six rows, `.179 + C·F + .000002` | at most .23785 | .245 | .007 |
| O3: `180³ + 35³·15²` | 15,478,875 | 16,000,000 | 3.3 % (exact) |
| O3: `V(0)` from below, by the text's estimate `2/π − .013` (the route's own bound is .62434) | .62362 | .623 | .0006 |
| O3: cost `+ .501|V(m)|` against `V(0)/2`, with round 10's 1.29 | .30861 | .31217 | .0036 |
| E1: end error `2b√P/T² + 8/b³` | .125961 | .127 | .001 |
| E2: `|t| ≥ 18` | .49667 | .5 | .0033 |
| E2: `|t| = 16`, `Q` even (worst `Q = 2`) | .48924 | .5 | .011 |
| E2: `Q = 8`, `|t| = 8` | .49822 | .5 | **.0018** |
| E2: `Q = 9` at error `.095` | .472 | .5 | .028 |
| M3: middle error `√P/T₁·2b/T₂ + 8/b³` | .094376 | .095 | **.0006** |
| A1: the two cleared differences | 135,432; 1,898,190 | 2,000,000 | 5.1 % (exact) |
| E6: `6|τ|qd²` | 258,048 | 16,000,000 | — |
| C4 row (2, 6): main term over error | 2.299 | 1 | large |
| C4 row (2, 2): main term over error (worst at the shortest cube run, `d = .5994`) | 1.02209 | 1 | **2.2 %** |
| C4 row (2, 2): room of the arc for `2R − 1` residues | 382 residues | ≥ 0 | grows as `.0002P` |
| C4: separations `54³ + 9·55³`; `3·700²` | 1,654,839; 1,470,000 | 2,000,000 | exact |
| C1m: the majorant `3/2 + C(16, 8)/4⁸` | 1.696381 | 1.698 = 2·.849 | .0016 |
| C5: steps `32√P + 58` against the target `.04P − 1` | 45,313 | 79,999 | large |
| W1: `w_j − 2F(jP/b)` | at least .000155 | > 0 | **.000155** |

The choice of `k₀`, `C₀` of EB §4 was also simulated (40 random instances, both rows, both ends): the smallest
`|d₀|` found is below the text's bound in every instance. The first run of the script failed this one check through
an error of the script itself (a constant not reduced modulo 4); corrected, it passes.

## Part 4. Legs, hand-over chain, milestones, kill criterion

Estimates: lines from the round-10 module each leg ports or mirrors (sizes by `wc` today), time at the measured
890 lines per builder-hour of round 10, more for new analysis (C1m, C1, C4) and for fine numerics (W1).

| leg | builder | file (`F12S/r11-work/src/`) | proves | imports (smallest) | can start | lines | time |
|---|---|---|---|---|---|---:|---:|
| L0 | A | `R11Defs` (the sketch file, verbatim; the same bytes are already in the shared `src/`: check the hash, compile it again) | — | `R10Defs`, `R8SDefs` | at once | 128 | 5 min |
| L1 | A | `R11Z2Val` | Z2 | `R11Defs`, `R10Z1Lem5` | after L0 | 110 | 15 min |
| L2 | A | `R11W1Tab` | W1 | `R11Defs` | after L0 | 300 | 40 min |
| L3 | B | `R11Y1Cert` | Y1 | `R11Defs`, `R10X1Ft` (`R10X1Cert` is the model: 300 + 364 lines) | after L0 | 350 | 40 min |
| L4 | C | `R11Y2Gauss` | Y2 | `R11Defs` (`R10X3Gauss`, 663 lines, is the model) | after L0 | 500 | 50 min |
| L5 | D | `R11M1Seg7` | M1 | `R11Defs`, `R8SMiddle` (360 lines, the model) | after L0 | 400 | 45 min |
| L6 | D | `R11M1Quad` | M1b | `R11Defs`, `R8SPair` | after L0 | 300 | 30 min |
| L7 | D | `R11M2Cross` | M2 | `R11Defs`, `F12S.Next.C0`, `R8SMiddle`, M1 | after L5 | 500 | 60 min |
| L8 | F | `R11C1Mass` | C1m | `R11Defs` | after L0 | 400 | 60 min |
| L9 | F | `R11C1Count` | C1 | `R11Defs`, `R10X6LemR` (499 lines; its tools `x6_*` are over `ZMod M`), C1m | after L8 | 650 | 90 min |
| L10 | F | `R11C2Over` | C2 | `R11Defs` (`R10E4Mass`, 290 lines, is the model) | after L0 | 400 | 45 min |
| L11 | G | `R11C3Arc` | C3 | `R11Defs`, `R10E4Dig` | after L0 | 400 | 45 min |
| L12 | B | `R11E5Wall` | E5 | `R11Defs`, `R10E2Odd` | after L0 | 400 | 50 min |
| L13 | C | `R11O1Class` | O1 | round 10's X0 to X3, W1 (`R10O1Class`, 681 lines, is the model) | after L0 | 700 | 60 min |
| L14 | E | `R11O2CaseI` with `R11O2a` … | O2 | X0 to X5b, `R10O2CaseIa`, W1 (the five modules `R10O2*`, 2,096 lines, are the model) | after L0 | 2,000 | 150 min |
| L15 | C | `R11O3CaseII` with `R11O3a` … | O3 | X0 to X5b, `R10O3Coef`, `R10O3Sum`, `R10O3Ends`, W1 (the eleven modules `R10O3*`, 2,227 lines: three reused, the rest the model) | after L0 | 1,100 | 90 min |
| L16 | B | `R11E1Ineq` | E1 | `R10X0Prog`, `R10X1Cert`, `R10X2Median`, `R10X3Gauss` | after L0 | 350 | 35 min |
| L17 | A | `R11E2Rel` | E2 | `R11Defs`, W1 | after L2 | 800 | 80 min |
| L18 | F | `R11E3Refl` | E3 | `R11Defs`, `R10E2Odd` (300 lines, the model) | after L0 | 350 | 35 min |
| L19 | A | `R11E4List` | E4 | E1, E2, E3 | after L17 | 200 | 20 min |
| L20 | A | `R11E6Top` | E6 | `odd_ends8` (O1 to O3), E4, E5, `R8SFinal` | after L19 | 120 | 15 min |
| L21 | B | `R11M3Mid` | M3 | Y1, Y2, M1b, M2, `R10X2Median` | after L3 | 500 | 50 min |
| L22 | D | `R11A1Alg` | A1 | `R11Defs` only | at once | 800 | 90 min |
| L23 | G | `R11C4Hit` with `R11C4a` … | C4 | C1, C2, C3 (`R10E4Choice`, `R10E4Last`, 731 lines, are the model) | after L11 | 1,100 | 120 min |
| L24 | E | `R11C5Spec` | C5 | C3 | after L14 | 700 | 80 min |
| L25 | A | `R11F1Shape` | F1 | `F12S.Next.C0`, `R8SFinal`, E6, `odd_ends8`, Z2 (`R10F3Final`, 201 lines, is the model) | after L20 | 250 | 25 min |
| L26 | B | `R11F2Final`, `R11CheckM3` | F2, `odd_ends8`, F3 `c12_34_R11` | everything (`sketch/round11/R11Skel.lean` is the proof up to nine arithmetic sub-goals) | after L21 | 450 | 50 min |
| L27 | G | integration: the structure without `c12_34` | — | all | after L26 and the integration of round 10 | — | 1 leg |
| L28 | auditor | rebuild from empty; statements against the frozen text | — | — | after L27 | — | 1.5 legs |

**27 legs before the integration (L0 and 26 proving legs), about 14,300 lines** (the sum of the column; check
files and notes not counted). Per builder: A 1,900 lines (L0, L1, L2, L17, L19, L20, L25), B 2,050 (L3,
L12, L16, L21, L26), C 2,300 (L4, L13, L15), D 2,000 (L5, L6, L7, L22), E 2,700 (L14, L24), F 1,800 (L8, L9, L10,
L18), G 1,500 (L11, L23) and the integration. No builder waits at the start: every first leg needs only `R11Defs`
and compiled round-10 modules. A leg whose imports are not DONE starts against their frozen types as explicit
hypotheses (the brief's rule 6); this matters for L21, L23, L24, L26. **Critical path:** L8 → L9 (F, 150 min) and
L11 → L23 (G, 165 min) meet when G discharges C1 and C2; then L26. **Wall estimate: 3.5 to 5 hours to M3**
(E's 2,700 lines at 890 lines per hour are 3 hours; the lock is shared, and one compile waited up to 4 minutes
during the design). The dependency on people or hardware: eventeo must stay up (it lost power once at 02:15 UTC);
nothing else.

**The hand-over chain** (each arrow is a frozen statement; nothing but digits, `P`, lengths and integer relations
crosses a leg):

- odd digits: O1 → (`q`, `A`, `τ` of case I) → O2; O1 → (`A`, `τ` of case II) → O3; O1, O2, O3 → `odd_ends8`.
- ends of an even digit: E1 → `Ineq7 P .127 (y³)` → E2 → (`Q`, `h`, `t`) → E3 (odd `Q`) and E4 → `EndRel` → E6
  (with E5) and A1.
- middle: M1, M1b, M2, Y1, Y2 → M3 → `Ineq7 P .095 Z` → E2 → `MidRel` → A1.
- pair: F1 → `PairShape` → F2; A1 → (both `Q`, both slopes, `C ≡ ±A`) → F2 → C4, or C5 for `y = 2P ± 1`.
- count: C1m → C1; C1, C2, C3 → C4; C3 → C5.

**Milestones and README wording.**
- **M1** (L1 to L12): the additions to the layer compiled without `sorry`. Progress; nothing in the README.
- **M2** (L13 to L24): `odd_ends8`, `top_ends8`, `even_end_list`, `mid_ineq`, `pair_alg`, `count_hit`,
  `special_digits` for every prime `P ≥ 2·10⁶`. Progress; nothing in the README.
- **M3** (L25 to L27): `c12_34_R11 : Field34` with no hypothesis, standard axioms, integrated. The README says
  "`c12_34` built, not audited" until L28. After the audit: "proved in Lean from its written proof (eight-bridge,
  with cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2
  Lemma 5)".
- **At every milestone** the package remains a Lean check of the assembly from its remaining hypotheses, not a
  Lean proof of conjecture 12.

**Kill criterion.** Stop the round and hand back to the director if any of these happens:
- C1 (`count2P`) or C4 (`count_hit`) is not compiled after 4 hours of its builder's work;
- C1 or C1m can be proved only with a constant worse than `7/8` or `.849`, or C4's row (2, 2) does not close in
  exact arithmetic: report the numbers, change nothing;
- a frozen statement is found false in a way that needs a change to the text's mathematics, not merely a missing
  side condition;
- the round passes 8 wall-hours without M2.

In any of these cases, integrate nothing.

## Part 5. Risks, and the weakest point

**The weakest point: the count of row (2, 2).** The statement C4 is true with a wide margin in fact (at the
shortest admissible windows of `P = 2,000,029` the two windows share at least 45,006 digits). The PROOF ROUTE
is narrow: main term over error bound is `1.022` at `P = 2·10⁶` with the frozen constants (the text's own
estimate is `.98733` against `.97029`, 1.75 %), and only because the perturbed weight lowers the threshold from
`1` to `.849/.875`. The chain is C1m (`.849`, with `.0016` of room inside its own majorant) → C1 (`7/8`, `.849`,
the factor `√P` exactly, no constant in front) → C2 (the two error terms with `3.14`) → C4 (the floors of `H`, `S`,
`R`, the room of 382 residues in the arc). C1 is finite Fourier analysis modulo the composite `2P` with one parity
class of frequencies, which no earlier round has done; round 10's `lemmaR` is for an odd prime and one triangle.
The tests of C1m and C1 show slack in the statements (mass `.980` of the bound, error `.34` of the bound) but a
formal proof must reach the stated constants. If it cannot, this route does not prove `c12_34` at `P = 2·10⁶`, and
that is the second kill criterion.

Other risks, in the order of their weight:

1. **The four deviations of Part 2.3 are the designer's.** They are short and tested (enumeration at small primes,
   exact sizes, real ends at two primes), but no second reader has seen them, and D-1 and D-2 replace citations
   that the text's author chose.
2. **Exact constants with almost no room:** `.499652 < .5`; the six sizes of case I below `2,000,000` by as little
   as 696; `.094376 < .095`; `V(0) > .623` by `.0006`; the weights by `.000155`. Each is a closed inequality that
   holds, but a builder who replaces a bound of the text by a rounder one will fail; the brief says so.
3. **Round 10 is imported before its build audit and its integration are finished.** The round-10 modules in the shared build directory are what
   `R11Reuse` checked (46 names). A correction or a rename in the integration of round 10 moves our imports; the
   integration leg L27 follows the same procedure as round 10's.
4. **O2 is one builder's 2,000-line port** and is on no other leg's path except F2's; E also has C5. If E falls
   behind, C5 (independent of O2) moves to G after L23.
5. **M2 needs the full-length windows.** Round 8's `middle_runs` is for the square window of `a` at a length
   `E ≤ min(u, v)`; M2 needs lengths `u` and `v`, the low window of `c`, and the second segment. The pattern is the
   same; the proof is new.
6. **A1 is a long case analysis** (two end rows, two middle fractions). The contributor's `lift_pair` gives the
   first step; the rest is a finite check that should be organised by the cube identity `X³ = 27d³·(3α)²·(3γ)`
   (so `(3α)²(3γ)` is a cube among twenty values), not by enumeration of all fractions.
7. **The lock** is shared with the integration round until about 07:00 UTC.
8. **The source texts are checked by AI readers only**, as the README says for this field ("contributed, written,
   checked twice").

## What the designer did not read

XII5 itself (its Lemmas 1 to 8 are used through round 10's statements); XII7 Lemma R; XII8 §§4 to 8; XII2 beyond
the statement of Lemma 5 and the head and assembly of PROOF2; the proof of XII14 Proposition E; E8's `Eight.lean`
and T24's `Class24.lean`; the contributor's `audit.py`, `tests.py`, `reproduce.sh`; the proof bodies of most
round-10 legs (headers and statements were read; `R10Z1Lem5` and `R10F3Final` in full); `F12S/BRIEF-INT11.md`;
`F12S/DESIGN-ROUND12.md` and `F12S/BRIEF-LEG12.md` (another designer's, written in parallel) beyond their lines
about round 11.

## Rule log

- **One slip.** A check of the end functions of `t_ends.py` against the package's definitions ran on ivory for
  120 seconds (one process, `nice -n 19`, `ionice -c3`, 1.5 GB cap) and was killed by its own `timeout`: more than
  the "few seconds" that ivory allows. Repeated at small sizes it took under two seconds and passed.
- The first compiles of `R11Layer` and `R11Eight` (04:34 UTC) were run with their START and END lines filtered
  out; both were compiled again with the lines kept.
- Nothing was written under `/tmp` or `/dev/shm`. No Lean, lake, cargo or npm ran on ivory. Every call had an
  explicit timeout under ten minutes; no sleep, no wait loop, no polling. On eventeo: one process at a time,
  `nice -n 19`, 1.5 GB cap for the scripts, compiles only through `compile.sh`; the longest script run took 4
  minutes. Only the designer's own files were written: `F12S/DESIGN-ROUND11.md`, `F12S/BRIEF-LEG11.md`,
  `F12S/sketch/round11/`, `F12S/design11-work/`, and on eventeo `~/research/design11/` and the `R11*` files in
  `~/research/f12s-r6/` (of those, `src/R11Defs.lean`, `build/R11Defs.olean` and the six `logs/R11*.log` remain).
  Nothing was pushed, posted or sent.
