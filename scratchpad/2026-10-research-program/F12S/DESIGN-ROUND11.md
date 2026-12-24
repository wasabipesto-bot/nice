# F12S, round 11: blueprint for the field `c12_34` (base 8P + 1)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. **It is not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/` on ivory unless they begin with
`contrib/` or `PUSH24/` (the working copy `~/projects/niceness-conjectures`, read only).

## State and next step

(Current state only, written 2026-12-24 06:32 UTC. The dated entries made while the design was written are in
`F12S/design11-work/STATE-HISTORY.txt`.)

**The design is complete and amended once (Amendment 1, next section) after the independent reading audit
`F12S/r11-work/AUDIT-R11.md`, whose verdict was "build after these repairs".** The repairs are made in this file
and in `F12S/BRIEF-LEG11.md`: a new leg L15b for `odd_ends8`, DONE defined as the frozen statement verbatim, and
two first actions that test the weakest chain within 45 minutes. No frozen statement, no definition and no sketch
file changed, and nothing was recompiled. 26 statements are frozen; 28 legs (L0 to L26 and L15b) come before the
integration. `R11Defs` is compiled in eventeo's shared directory; the `sorry`-carrying sketch files are not there.
Nothing of the designer's runs on ivory or on eventeo. No builder has started. **Next step (the director's):**
issue `BRIEF-LEG11.md` with the assignment of Amendment 1, A.4 (seven builders A to G, or four builders 1 to 4).
Round 12 (`F12S/DESIGN-ROUND12.md`, another designer's) does not depend on this round; its builders may import
the DONE modules of Y1, Y2, M1 and M2, so those names must not change.

## Amendment 1 (2026-12-24, 06:32 UTC): leg table and brief repaired after the reading audit `r11-work/AUDIT-R11.md`

The independent auditor read the design, the sketch and the brief (phase 1, evidence `F12S/audit16-work/`); the
audit was read here in full. It found **no frozen statement false, stronger than its text or weaker than its
consumer**, wrote out each of the four route deviations of Part 2.3 as a proof, and recomputed every chain of Part
3.3 with its own script. It found three defects, all in the leg table and the builders' brief (D1 to D3), and
gave three notes (N1 to N3). All six are accepted and repaired. **No frozen statement, no definition and no
sketch file is changed** (the six sha256 values of `design11-work/sha-ivory.txt` stand) **and nothing was
recompiled**: the sketch never had the cycle, because in `R11Eight.lean` `odd_ends8` already stands after O1 to O3
and before E6. The cycle was in the leg that owned it. The rest of this file is rewritten where a repair touches
it, so every part below is the amended design.

### A.1 What changed, and where

| audit | defect | repair | changed places |
|---|---|---|---|
| D1 | `odd_ends8` sat in L26's file, L20 and L25 need it, L26 imports L25: a cycle | new leg L15b (`R11OddEnds`, builder C) | design: Answer in short, Parts 2.2, 3.2, 4; brief: "What it is", rule 3, leg notes |
| D2 | DONE was not "the frozen statement verbatim" | the auditor's definition | brief: rules 5, 6, 7 |
| D3 | the kill criterion tested the weakest chain last | two first actions of 45 minutes; limits at twice the estimate | design: Parts 4, 5; brief: rule 12, leg notes |
| N1 | EB's step `< .196` fails with round 10's 1.29 | O3 is proved as one chain | design: Parts 2.3, 3.3; brief: note L15 |
| N2 | the critical path left out the odd chain | with D1 | design: Part 4 |
| N3 | "171" is a minimum over `P` | said so | design: Part 3.3 |
| the director | a start with fewer than seven builders | A.3, A.4 | design: Answer in short, Part 4; brief: head |
| the designer | C2 moves from builder F to G | A.4 | design: Parts 2.2, 4, 5 |

- **D1.** Leg **L15b**: builder C, after L13, L14 and L15; file `R11OddEnds`; imports `R11O1Class`, `R11O2CaseI`,
  `R11O3CaseII`; content: `odd_ends8` with the statement and the proof of `sketch/round11/R11Eight.lean`, lines 38
  to 46, verbatim. L20 (E6) and L25 (F1) import `R11OddEnds`. L26 proves F2 and F3 only. So E6, F1 and then F2 wait
  for O1 to O3; until those are DONE, L20, L25 and L26 are written against the frozen types as hypotheses (brief
  rule 6) and discharged at the end. This is the auditor's repair as stated. I see no better one: an `OddEnds8 P`
  hypothesis on E6 and F1 would also break the cycle, but it changes two audited frozen statements for no gain.
- **D2.** The brief's rule 6 now carries the auditor's text: the frozen name and the frozen statement token for
  token, checked by an `example` in the leg's `R11Check<Leg>` file; exit 0; axioms within `propext`,
  `Classical.choice`, `Quot.sound`; no `sorry`, no forbidden word; the olean exists; the notes say DONE. A leg
  that proves only a primed statement is NOT DONE and hands back.
- **D3.** A.2 below, and Part 4's kill criterion.
- **Other auditor's remarks that need no change:** the nine arithmetic goals of `R11Skel` are all true (each
  checked); C3 holds for every odd `ys`; E5's `J` side has zero slack against `e2_cube_inj` but is exact.
- **One difference of wording with the director's summary of D3** (not with the audit). The summary asks
  `l23_row22` for "main term over error at least 1.022". The lemma is set as the closure itself, main term >
  error bound, as the auditor's repair has it. `1.022` is a floating-point value at the worst point; the text's
  own rational chain gives `.98733 > .97029` (a ratio of 1.0176), and a lemma that had to reach 1.022 in exact
  rationals could fail for no reason of the route.

### A.2 The two first actions (D3)

Both are closed inequalities with no import from another leg. They decide whether the weakest chain can close.

- **L8's first action, `l8_majorant`:** `3/2 + C(16, 8)/4⁸ < 1698/1000` in ℚ (the value is `1.696381`): the mean
  of the majorant of the perturbed weight in C1m; `.849` is half of `1.698`.
- **L23's first action, `l23_row22`:** for every `P ≥ 2,000,000` and every cube run `Ec ≥ E8 P`, with `N = 2P`,
  `d = min(5·Ec, 4P)/5` (so every run from `E8 P` to `Etop P` and beyond is covered), `J = V = 700` and ONE
  choice of `H`, `S`, `R` (the design's is `H = 4⌊(375P/10000)/4⌋`, `S = ⌊.7998P − d/2⌋`, `R = ⌊d/2 − .1501P⌋`; a
  builder who chooses others states them), both of:
  - (a) the arc holds the `2R − 1` residues: `N·(1 − span) − 8 − (2R − 1) ≥ 0`, with `span` as in
    `design11-work/consumer_check.py`, function `s7_count` (measured room: 382 residues at `P = 2·10⁶`);
  - (b) `(7/8)·(H²/N)·(S²R²/N − R·N²/(3.14²·V²) − S·N²/(3.14²·J²)) > (849/1000)·√P·H·S·R`: C1's main term with
    C2's lower bound exceeds C1's error bound (measured ratio `1.02209` at `Ec = E8 P`, `P = 2·10⁶`, and `1.616`
    at `P = 5·10⁶`; the auditor's script agrees).

  (a) is the designer's addition to the auditor's (b): (b) alone can be met by an `R` too large for the arc, so
  both are proved for the same `H`, `S`, `R`.
- **If either is not compiled within 45 minutes of its builder's start, that builder stops and hands back the
  numbers**, and the director decides about the round.

### A.3 Legs that can start first and alone

- **L0** needs nothing: `R11Defs` is compiled in the shared directory already; whoever starts first checks its
  hash and compiles it once more (5 minutes).
- **Thirteen legs depend on no other leg of the round** (only on `R11Defs`, rounds 8 and 10 and the package):
  L1 (Z2), L2 (W1), L3 (Y1), L4 (Y2), L5 (M1), L6 (M1b), L8 (C1m), L10 (C2), L11 (C3), L12 (E5), L16 (E1),
  L18 (E3), L22 (A1). The two first actions of A.2 depend on nothing either.
- **Four more need only L2 (W1):** L13 (O1), L14 (O2), L15 (O3), L17 (E2).
- **The rest:** L7 after L5; L9 after L8; L19 after L16, L17, L18; L15b after L13, L14, L15; L20 after L15b, L19,
  L12; L21 after L3, L4, L6, L7; L23 after L9, L10, L11; L24 after L11; L25 after L20, L15b, L1; L26 after L7,
  L17, L19, L21, L22, L23, L24, L25.
- **A director who starts with one or two builders** gives them, in this order: the two first actions; L8, then
  L9 (the weakest chain); L2 (it feeds four legs); then any independent leg. The longest chain of dependencies is
  L8 → L9 → L23 → L26: 320 minutes by the estimates if every leg waited for its imports.

### A.4 The assignment to seven and to four builders

One table, two columns. The minutes are the estimates of Part 4.

| leg | proves | min | seven | four |
|---|---|---:|:---:|:---:|
| L0 | `R11Defs` | 5 | A | 2 |
| L1 | Z2 | 15 | A | 2 |
| L2 | W1 | 40 | A | 1 |
| L3 | Y1 | 40 | B | 3 |
| L4 | Y2 | 50 | C | 3 |
| L5 | M1 | 45 | D | 3 |
| L6 | M1b | 30 | D | 3 |
| L7 | M2 | 60 | D | 3 |
| L8 | C1m | 60 | F | 4 |
| L9 | C1 | 90 | F | 4 |
| L10 | C2 | 45 | G | 4 |
| L11 | C3 | 45 | G | 4 |
| L12 | E5 | 50 | B | 2 |
| L13 | O1 | 60 | C | 1 |
| L14 | O2 | 150 | E | 1 |
| L15 | O3 | 90 | C | 1 |
| L15b | `odd_ends8` | 5 | C | 1 |
| L16 | E1 | 35 | B | 2 |
| L17 | E2 | 80 | A | 2 |
| L18 | E3 | 35 | F | 1 |
| L19 | E4 | 20 | A | 2 |
| L20 | E6 | 15 | A | 2 |
| L21 | M3 | 50 | B | 3 |
| L22 | A1 | 90 | D | 3 |
| L23 | C4 | 120 | G | 4 |
| L24 | C5 | 80 | E | 2 |
| L25 | F1 | 25 | A | 2 |
| L26 | F2, F3 | 50 | B | 2 |

**Seven builders, each in this order:**
- A: L0, L2, L1, L17, L19, L20, L25 (200 min, 1,908 lines)
- B: L3, L12, L16, L21, L26 (225 min, 2,050 lines)
- C: L13, L15, L15b, L4 (205 min, 2,310 lines)
- D: L5, L6, L7, L22 (225 min, 2,000 lines)
- E: L14, L24 (230 min, 2,700 lines)
- F: `l8_majorant`, L8, L9, L18 (185 min, 1,400 lines)
- G: `l23_row22`, L11, L10, L23 (210 min, 1,900 lines), then the integration L27

**Four builders, each in this order:**
- 1 (odd digits): L2, L18, L13, L15, L14, L15b (380 min, 4,460 lines)
- 2 (ends, special digits, shape, assembly): L0, L1, L16, L17, L12, L19, L24, L20, L25, L26 (375 min, 3,508 lines)
- 3 (middle and pair algebra): L5, L6, L7, L3, L4, L21, L22 (365 min, 3,350 lines)
- 4 (count): `l8_majorant`, `l23_row22`, L8, L9, L11, L10, L23 (360 min, 2,950 lines), then the integration L27

**What the schedule gives** (`design11-work/sched.py`, output `sched.out`; it assumes that every estimate holds
and that the lock costs nothing, so it compares assignments and is not a forecast):

| builders | the field with no hypothesis (M3), builders working against hypotheses (rule 6) | if every leg waited for its imports |
|---|---|---|
| seven | 235 min (3.9 h) | 350 min (5.8 h) |
| four | 395 min (6.6 h) | 470 min (7.8 h) |

- **Why these.** The total is 1,480 builder-minutes (24.7 hours), so seven builders cannot finish before 211
  minutes and four not before 370. Each chain of dependencies stays inside one builder where it can: the odd
  digits, the ends, the middle, the count.
- **One change to the seven-builder table of the first design:** C2 `overlap9` (L10) moves from F to G. C4 then
  waits for one foreign leg only (C1), F keeps the Fourier count (C1m, C1) with E3, and the loads are closer
  (F 185, G 210 minutes; before: 230 and 165). The schedule gains 5 minutes with rule 6 and 50 without.
- **Between four and seven builders:** split builder 1 first (O2 alone is 150 minutes), then builder 2.

## The answer in short

- **The field.** `c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)`. Its text is
  `contrib/lumen/eight-bridge/PROOF.md` (EB, 4,051 words). It is the natural field after round 10: the same XII5
  layer (certificate, median weights, Gauss bound, smooth square weights), which round 10 has built, carries its
  §1 and the ends of its §2. **It is not a small round.** EB is a statement about PAIRS of digits and needs six
  things that no earlier round has: a certificate for a cube window against a square window of ANOTHER digit or of
  the middle of the word; the second middle segment (`X₇`); XII2 Lemma 5 with the valuation; a count modulo `2P`
  with a parity frequency and a perturbed weight; XII14 Lemma W; and the algebra of §2.3.
- **Size.** 26 frozen statements (12 of the layer, 14 of the field) and 28 legs before the integration: L0 (the
  shared definitions), L1 to L26 (one proving leg per frozen statement) and L15b (`odd_ends8` from O1 to O3). Then
  integration and audit. Estimated 14,300 lines of Lean. **Wall time to the field with no hypothesis: about 4
  hours with seven builders (allow 4 to 5.5), about 6.6 hours with four (allow 6.5 to 9)**, by the schedule of
  Amendment 1 (A.4), from the measured rate of round 10 (12,454 lines by seven builders in two hours, about 890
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
- **Four deviations from the text's route** (Part 2.3; none repairs a gap in the mathematics; all are the
  designer's own, are tested, and were written out as proofs by the independent audit): the citation of XII14 Corollary 8 (b) is replaced by the text's own parity
  argument; Corollary 8 (a) is re-derived inside the round from Lemma W; the count row (3, 1) is dropped because
  the text's shortcut closes it; the middle certificate uses the half-width `T8 P` of the ends.
- **The weakest point** (Part 5): the count of row (2, 2). The route has 2.2 % of room at `P = 2·10⁶` (the text's
  own estimate: 1.75 %), and it rests on the new counting lemma C1 with the perturbed weight at exactly the
  constants `7/8` and `.849`. C1 is also the largest piece of new analysis. A builder who loses 2 % anywhere on
  that chain cannot close C4 by this route. The two closed inequalities that decide it are proved first, within
  45 minutes (Amendment 1, A.2).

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

The builder column is the seven-builder assignment; the four-builder one is in Amendment 1, A.4.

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
| C2 | `overlap9` | EB (9) | the lower bound of `Σ_p B(p)·C(c + ps)` from the separation of `rs` modulo `P` | G |
| C3 | `arc_hit` | T24 §2; EB §4 | the square digits of `2ys` in the coordinates `(arcC, arcRho, arcSig)`; a residue in the arc is a digit collision | G |
| E5 | `wallW` | XII14 Lemma W, Corollary W | `q·x³ = mζ + τ`, `m = dP`, `6|τ|qd² ≤ m`: no end of `x` reaches `P + 4qd + 6` | B |

The field (`R11Eight.lean`):

| id | name | the text | in one line | builder |
|---|---|---|---|---|
| O1 | `odd_class8` | EB §1 to "either I or II" | an odd digit with an end `≥ E8 P` is in case I or II | C |
| O2 | `odd_caseI8` | EB §§1.1, 1.2 | case I is impossible | E |
| O3 | `odd_caseII8` | EB §§1.1, 1.3; E8 §4.3 | case II is impossible | C |
| — | `odd_ends8` | EB §1 | proved in the sketch from O1 to O3; its own leg L15b, file `R11OddEnds` | C |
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
  chain still closes (`.30861 < .31217`). The text's intermediate step, cost `< .196`, does NOT hold with `1.29`
  (the cost is `.196142`), so the O3 leg proves the final inequality `cost + .501·|V(m)| + 10⁻⁶ < V(0)/2` as one
  chain and never the `.196` step (audit note N1).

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
| E6 | odd digits; the list; the wall; monotonicity | `odd_ends8` (leg L15b, module `R11OddEnds`), E4, E5, `KGe_mono`, `JGe_mono` |
| F1 | `u + v = L` and the two ends; the endpoints `a = m`, `c = 0`, `c = m`; the top bound; both digits even; `v₂(n) = 1` | `c12_0_holds`; `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`; E6; `odd_ends8` (leg L15b); Z2 |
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
| S0: `L − (Etop − 1) − E8` (F1: the other run is long) | 171 (the minimum over `P`, at `P = 2,000,001`; 172 at `P = 2,000,000`) | ≥ 0 | exact; grows as `.0006P` |
| S0: `T₂ − .3999P`; `5⌈L/2⌉ − 4P`; `5L − 8P` (`hlen`) | 198.2; 1; 1 | > 0; ≥ 0; ≥ 0 | exact |
| O1: median cost `2b√m/T² + 8/b³` | .356271 | .357 | .0007 |
| O1: `.357 + 7.508·.019` | .499652 | .5 | **.000348** |
| O1: `mθ` | 293.4 | 300 | 2.2 % |
| O2: sine-squared cost | .17790 | .179 | .0011 |
| O2: the six rows, `q²V₁³ + J³t²` | at most 1,999,304 | 2,000,000 | **.035 %** (exact) |
| O2: the six rows, `.179 + C·F + .000002` | at most .23785 | .245 | .007 |
| O3: `180³ + 35³·15²` | 15,478,875 | 16,000,000 | 3.3 % (exact) |
| O3: `V(0)` from below, by the text's estimate `2/π − .013` (the route's own bound is .62434) | .62362 | .623 | .0006 |
| O3: cost `+ .501|V(m)|` against `V(0)/2`, with round 10's 1.29 (the cost alone is `.196142`, above the text's `.196`) | .30861 | .31217 | .0036 |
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

| leg | builder (of seven) | file (`F12S/r11-work/src/`) | proves | imports (smallest) | can be DONE | lines | time |
|---|---|---|---|---|---|---:|---:|
| L0 | A | `R11Defs` (the sketch file, verbatim; the same bytes are already in the shared `src/`: check the hash, compile it again) | — | `R10Defs`, `R8SDefs` | at once | 128 | 5 min |
| L1 | A | `R11Z2Val` | Z2 | `R11Defs`, `R10Z1Lem5` | after L0 | 110 | 15 min |
| L2 | A | `R11W1Tab` | W1 | `R11Defs` | after L0 | 300 | 40 min |
| L3 | B | `R11Y1Cert` | Y1 | `R11Defs`, `R10X1Ft` (`R10X1Cert` is the model: 300 + 364 lines) | after L0 | 350 | 40 min |
| L4 | C | `R11Y2Gauss` | Y2 | `R11Defs` (`R10X3Gauss`, 663 lines, is the model) | after L0 | 500 | 50 min |
| L5 | D | `R11M1Seg7` | M1 | `R11Defs`, `R8SMiddle` (360 lines, the model) | after L0 | 400 | 45 min |
| L6 | D | `R11M1Quad` | M1b | `R11Defs`, `R8SPair` | after L0 | 300 | 30 min |
| L7 | D | `R11M2Cross` | M2 | `R11Defs`, `F12S.Next.C0`, `R8SMiddle`, M1 | after L5 | 500 | 60 min |
| L8 | F | `R11C1Mass` | C1m; first action `l8_majorant` | `R11Defs` | after L0 | 400 | 60 min |
| L9 | F | `R11C1Count` | C1 | `R11Defs`, `R10X6LemR` (499 lines; its tools `x6_*` are over `ZMod M`), C1m | after L8 | 650 | 90 min |
| L10 | G | `R11C2Over` | C2 | `R11Defs` (`R10E4Mass`, 290 lines, is the model) | after L0 | 400 | 45 min |
| L11 | G | `R11C3Arc` | C3 | `R11Defs`, `R10E4Dig` | after L0 | 400 | 45 min |
| L12 | B | `R11E5Wall` | E5 | `R11Defs`, `R10E2Odd` | after L0 | 400 | 50 min |
| L13 | C | `R11O1Class` | O1 | round 10's X0 to X3, W1 (`R10O1Class`, 681 lines, is the model) | after L2 | 700 | 60 min |
| L14 | E | `R11O2CaseI` with `R11O2a` … | O2 | X0 to X5b, `R10O2CaseIa`, W1 (the five modules `R10O2*`, 2,096 lines, are the model) | after L2 | 2,000 | 150 min |
| L15 | C | `R11O3CaseII` with `R11O3a` … | O3 | X0 to X5b, `R10O3Coef`, `R10O3Sum`, `R10O3Ends`, W1 (the eleven modules `R10O3*`, 2,227 lines: three reused, the rest the model) | after L2 | 1,100 | 90 min |
| L15b | C | `R11OddEnds` | `odd_ends8` (statement and proof of `sketch/round11/R11Eight.lean`, lines 38 to 46, verbatim) | `R11O1Class`, `R11O2CaseI`, `R11O3CaseII` | after L13, L14, L15 | 10 | 5 min |
| L16 | B | `R11E1Ineq` | E1 | `R10X0Prog`, `R10X1Cert`, `R10X2Median`, `R10X3Gauss` | after L0 | 350 | 35 min |
| L17 | A | `R11E2Rel` | E2 | `R11Defs`, W1 | after L2 | 800 | 80 min |
| L18 | F | `R11E3Refl` | E3 | `R11Defs`, `R10E2Odd` (300 lines, the model) | after L0 | 350 | 35 min |
| L19 | A | `R11E4List` | E4 | E1, E2, E3 | after L16, L17, L18 | 200 | 20 min |
| L20 | A | `R11E6Top` | E6 | `R11OddEnds` (L15b), E4, E5, `R8SFinal` | after L15b, L19, L12 | 120 | 15 min |
| L21 | B | `R11M3Mid` | M3 | Y1, Y2, M1b, M2, `R10X2Median` | after L3, L4, L6, L7 | 500 | 50 min |
| L22 | D | `R11A1Alg` | A1 | `R11Defs` only | at once | 800 | 90 min |
| L23 | G | `R11C4Hit` with `R11C4a` … | C4; first action `l23_row22` | C1, C2, C3 (`R10E4Choice`, `R10E4Last`, 731 lines, are the model) | after L9, L10, L11 | 1,100 | 120 min |
| L24 | E | `R11C5Spec` | C5 | C3 | after L11 | 700 | 80 min |
| L25 | A | `R11F1Shape` | F1 | `F12S.Next.C0`, `R8SFinal`, E6, `R11OddEnds` (L15b), Z2 (`R10F3Final`, 201 lines, is the model) | after L20, L15b, L1 | 250 | 25 min |
| L26 | B | `R11F2Final`, `R11CheckM3` | F2, F3 `c12_34_R11` | E2, E4, M2, M3, A1, C4, C5, F1 (`sketch/round11/R11Skel.lean` is the proof of F2 up to nine arithmetic sub-goals) | after L7, L17, L19, L21, L22, L23, L24, L25 | 450 | 50 min |
| L27 | G | integration: the structure without `c12_34` | — | all | after L26 and the integration of round 10 | — | 1 leg |
| L28 | auditor | rebuild from empty; statements against the frozen text | — | — | after L27 | — | 1.5 legs |

**28 legs before the integration (L0, 26 proving legs, L15b), about 14,300 lines** (the sum of the column; check
files and notes not counted). The builder column is the seven-builder assignment; Amendment 1 (A.4) has each
builder's order, the four-builder assignment and the schedule. Per builder of seven: A 1,900 lines (L0, L1, L2,
L17, L19, L20, L25), B 2,050 (L3, L12, L16, L21, L26), C 2,300 (L4, L13, L15, L15b), D 2,000 (L5, L6, L7, L22),
E 2,700 (L14, L24), F 1,400 (L8, L9, L18), G 1,900 (L10, L11, L23) and the integration. No builder waits at the
start: every first leg needs only `R11Defs` and compiled round-10 modules. A leg whose imports are not DONE
starts against their frozen types as explicit hypotheses (the brief's rule 6); this matters for L13 to L15 and
L17 (they need W1), and for L20, L21, L23, L24, L25 and L26.

**Critical paths.** (1) The count: L8 → L9 (F, 150 min) and L11, L10 → L23 (G, 210 min) meet when G discharges
C1. (2) The odd digits: L13 → L15 (C, 150 min) and L14 (E, 150 min) → L15b → L20 (E6) → L25 (F1); E6, F1 and then
F2 wait for O1 to O3. Both end in L26 (F2, F3).

**Wall estimate.** Seven builders: about 4 hours to M3 (235 minutes by the schedule of Amendment 1, A.4, if every
estimate holds); allow 4 to 5.5 hours for the shared lock (one compile waited 4 minutes during the design) and
for estimates that do not hold. Four builders: 395 minutes by the schedule; allow 6.5 to 9 hours. The dependency
on people or hardware: eventeo must stay up (it lost power once at 02:15 UTC); nothing else.

**The hand-over chain** (each arrow is a frozen statement; nothing but digits, `P`, lengths and integer relations
crosses a leg):

- odd digits: O1 → (`q`, `A`, `τ` of case I) → O2; O1 → (`A`, `τ` of case II) → O3; O1, O2, O3 → `odd_ends8`
  (leg L15b) → E6 and F1.
- ends of an even digit: E1 → `Ineq7 P .127 (y³)` → E2 → (`Q`, `h`, `t`) → E3 (odd `Q`) and E4 → `EndRel` → E6
  (with E5) and A1.
- middle: M1, M1b, M2, Y1, Y2 → M3 → `Ineq7 P .095 Z` → E2 → `MidRel` → A1.
- pair: F1 → `PairShape` → F2; A1 → (both `Q`, both slopes, `C ≡ ±A`) → F2 → C4, or C5 for `y = 2P ± 1`.
- count: C1m → C1; C1, C2, C3 → C4; C3 → C5.

**Milestones and README wording.**
- **M1** (L1 to L12): the additions to the layer compiled without `sorry`. Progress; nothing in the README.
- **M2** (L13 to L24 and L15b): `odd_ends8`, `top_ends8`, `even_end_list`, `mid_ineq`, `pair_alg`, `count_hit`,
  `special_digits` for every prime `P ≥ 2·10⁶`. Progress; nothing in the README.
- **M3** (L25 to L27): `c12_34_R11 : Field34` with no hypothesis, standard axioms, integrated. The README says
  "`c12_34` built, not audited" until L28. After the audit: "proved in Lean from its written proof (eight-bridge,
  with cofactor-eight §§1, 3.4, 4.3, eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2
  Lemma 5)".
- **At every milestone** the package remains a Lean check of the assembly from its remaining hypotheses, not a
  Lean proof of conjecture 12.

**First actions** (stated in full in Amendment 1, A.2). L8 begins with `l8_majorant`
(`3/2 + C(16, 8)/4⁸ < 1.698`). L23 begins with `l23_row22`: for row (2, 2) the arc holds its residues and the
main term exceeds the error bound, for every `P ≥ 2·10⁶` and every cube run `Ec ≥ E8 P`, in exact rationals.
Neither needs another leg.

**Kill criterion.** A builder stops and hands back, and the director decides about the round, if any of these
happens:
- `l8_majorant` or `l23_row22` is not compiled within 45 minutes of its builder's start;
- C1 (`count2P`) or C4 (`count_hit`) is not compiled after twice its estimate of its builder's work (C1: 3 hours;
  C4: 4 hours);
- C1 or C1m can be proved only with a constant worse than `7/8` or `.849`, or C4's row (2, 2) does not close in
  exact arithmetic: report the numbers, change nothing;
- a frozen statement is found false in a way that needs a change to the text's mathematics, not merely a missing
  side condition;
- the round passes 8 wall-hours with seven builders (13 with four) without M2.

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
that is a kill criterion. The two closed inequalities that decide the route (`l8_majorant`, `l23_row22`) are the
first actions of L8 and L23, with 45 minutes each (Part 4), so a failure shows at the start and not after C1 to
C3 are built.

Other risks, in the order of their weight:

1. **The four deviations of Part 2.3 are the designer's.** They are short and tested (enumeration at small primes,
   exact sizes, real ends at two primes), and the independent audit wrote each out as a proof
   (`r11-work/AUDIT-R11.md`, Task 1). D-1 and D-2 still replace citations that the text's author chose.
2. **Exact constants with almost no room:** `.499652 < .5`; the six sizes of case I below `2,000,000` by as little
   as 696; `.094376 < .095`; `V(0) > .623` by `.0006`; the weights by `.000155`. Each is a closed inequality that
   holds, but a builder who replaces a bound of the text by a rounder one will fail; the brief says so.
3. **Round 10 is imported before its build audit and its integration are finished.** The round-10 modules in the shared build directory are what
   `R11Reuse` checked (46 names). A correction or a rename in the integration of round 10 moves our imports; the
   integration leg L27 follows the same procedure as round 10's.
4. **O2 is one builder's 2,000-line port.** It is on the path of `odd_ends8` (L15b), hence of E6, F1 and F2; E
   also has C5. If E falls behind, C5 (independent of O2) moves to F after L18: F has the lightest load of seven.
5. **M2 needs the full-length windows.** Round 8's `middle_runs` is for the square window of `a` at a length
   `E ≤ min(u, v)`; M2 needs lengths `u` and `v`, the low window of `c`, and the second segment. The pattern is the
   same; the proof is new.
6. **A1 is a long case analysis** (two end rows, two middle fractions). The contributor's `lift_pair` gives the
   first step; the rest is a finite check that should be organised by the cube identity `X³ = 27d³·(3α)²·(3γ)`
   (so `(3α)²(3γ)` is a cube among twenty values), not by enumeration of all fractions.
7. **The lock** is shared with the other rounds and with an audit build of 942 modules that runs until about
   09:00 UTC (the director's figure of 06:20 UTC): a compile may wait several minutes.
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
- **A second slip, in Amendment 1.** The schedule script `design11-work/sched.py` (well under a second) was
  started on ivory in the same command that read the load, and the load was 4.07, above the 2.5 at which nothing
  may start. Its second run was made on eventeo. Amendment 1 compiled nothing and changed no sketch file.
- Nothing was written under `/tmp` or `/dev/shm`. No Lean, lake, cargo or npm ran on ivory. Every call had an
  explicit timeout under ten minutes; no sleep, no wait loop, no polling. On eventeo: one process at a time,
  `nice -n 19`, 1.5 GB cap for the scripts, compiles only through `compile.sh`; the longest script run took 4
  minutes. Only the designer's own files were written: `F12S/DESIGN-ROUND11.md`, `F12S/BRIEF-LEG11.md`,
  `F12S/sketch/round11/`, `F12S/design11-work/`, and on eventeo `~/research/design11/` and the `R11*` files in
  `~/research/f12s-r6/` (of those, `src/R11Defs.lean`, `build/R11Defs.olean` and the six `logs/R11*.log` remain).
  Nothing was pushed, posted or sent.
