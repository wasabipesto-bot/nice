# F12S, round 12: blueprint for the field `c12_39` (base 9·2^i + 1, i ≥ 58)

The package `F12S/conj12s/` is a Lean check of the assembly of conjecture 12 from its remaining hypotheses. **It is
not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

## State and next step

- **Started:** 2026-12-24 03:58 UTC (first `date -u` of the designer of round 12, working alone).
  **Last update of this section:** 05:41 UTC.
- **Field chosen: `c12_39`** (base 9·2^i + 1, i ≥ 58; text `contrib/lumen/nine-dyadic/PROOF.md`, "ND"). Reasons in
  Part 1.
- **Deliverable: Parts 1 to 7 of this file are written.** Part 1 the choice, Part 2 the text step by step, Part 3
  the frozen statements, Part 4 the consumer check, Part 5 the tests, Part 6 the legs, Part 7 the rule log and
  what was not read.
- **The sketch** `F12S/sketch/round12/` (the same bytes as `~/research/f12s-r6/src/R12*.lean` on eventeo, sha256
  compared) compiles file by file with exit 0: `R12Defs`, `R12Half`, `R12Local`, `R12Layer`, `R12Ends`,
  `R12Final`, `R12Probe`, `R12Skel`. **32 frozen statements with `sorry`**, 4 more proved in the sketch from them,
  among them the final theorem `c12_39_R12 : Field39`; `Field39` is Expr-equal to the type of the package field
  `Remaining11.c12_39` (probe).
- **Tests:** ten scripts and the probe's evaluations, all PASS (Part 5). Tightest margins: .000344 (the list of pairs, exact rationals), .0104167
  against .01 (interval certificates), .006 (the choice of k₀ in ND §4.1, d = 9, q = 5).
- **Consumer check:** one defect found and repaired before freezing (Part 4.1); five consumer legs assembled in
  Lean from the statements they consume (`R12Skel`); 60 lines of constants recomputed (`chain.py`), all pass.
- **Weakest point:** V3 `arc_hit` (Part 6.6).
- **The builders' brief** is `F12S/BRIEF-LEG12.md` (pattern of `BRIEF-LEG10.md`).
- **Next step:** none of the designer's; the director issues the legs of Part 6 or asks for changes.
- **Anything of mine running:** nothing (ivory, eventeo).

## Part 1. The choice among `c12_39`, `c12_40`, `c12_41`

All three texts were read in full before choosing (word counts by `wc -w`: nine-dyadic 3,586, nine-bridge 2,103,
three-dyadic 5,122).

| field | what its text needs beyond XII5 Lemmas 1–8 (round 10) | finite part | kernel, from the measured rates of round 10's §1.1 |
|---|---|---|---|
| `c12_39` (9·2^i, i ≥ 58) | reflections at integer and half-integer centres (§2); (3), (4) for a general linear term (§3); the list of pairs (q, \|t\|) from (5); a count over a power of two (§4); the interval sweep for the rational cubes (§5); the two interior segments X₇, X₁ of XII8 §0 with Lemma 3 (§§1, 6) | (5) on at most 3 × 143 values of q (scalar inequalities with sine enclosures); 1,296 interval cases, exact rationals | minutes: no certificate family; every case is a closed rational inequality |
| `c12_40` (9·2^i, 21 ≤ i ≤ 57) | XII5 Lemma 9 (subgroup masses, not in Lean), the nested-subgroup claim, three reflection centres (§3) | **5,435,148 end certificates** of 2,717,574 digits, and the proof that the candidate list is complete (cube roots modulo 2^i for about 1.3 million signed t at six exponents) | 5,435,148 × 13 ms = **19.6 h** at the one measured rate (round 6); the only calibration of such an estimate was 7 times too low (NB ledger), so 20 to 140 h. The witnesses would have to be found by a program of ours (contributed scripts are not run) and written as generated Lean of some hundred MB |
| `c12_41` (3·2^i, i ≥ 23) | everything `c12_39` needs, with other constants (its §§2, 3, 5–8 are nine-dyadic §§2–6 adapted, by its own words), AND the nested subgroups and three centres of nine-bridge (§4), AND §7.2 | 653,326 verified pairs for 23 ≤ i ≤ 57, a pair test at three exponents, 32 interval cases | 653,326 × 13 ms = 2.4 h (×7: 17 h), plus all of `c12_39`'s work: the longest of the three |

**Chosen: `c12_39`.**

1. **By the measured rates.** It is the only one of the three with no certificate family: its kernel work is minutes.
   `c12_40` is short in legs, but its kernel estimate (19.6 h) has the calibration that failed worst in this program
   (×7), and it needs a witness generator of ours for 5.4 million ends before a single leg can close. `c12_41`
   contains a smaller certificate family and all of `c12_39`'s analysis.
2. **By what rounds 10 and 11 leave in Lean.** Round 10's `cert1`, `median_mass`, `lemma8`, `sq_prog` give (3) and
   (4) of nine-dyadic for the two ends at once. Round 11 (`c12_34`, eight-bridge §2) needs the same two interior
   segments X₇, X₁ of XII8 §0 that nine-dyadic §§1, 6 use. `Half.lean` and `Local.lean` are contributed Lean for
   the half-integer reflection and for §6's last step, written for the same toolchain (Lean 4.36.0).
3. **By what it leaves.** The reflection tests, the general-phase bounds, the count over a power of two, the
   interval sweep and the interior tests are what three-dyadic §§2, 3, 5–8 use with other constants, and
   nine-bridge §§1–3 share the rows table, (1), (2) and the short reflection. `c12_40`'s certificates serve no
   other field.

**What the choice costs.** The round-10 design guessed "about 25 legs" for `c12_39` without counting §4 and §5 as
separate layers. After reading the text in full my count is larger (Part 6: 32 legs). It is the longest round so far.

## Part 2. The text, step by step, against the Lean that exists

Text: `contrib/lumen/nine-dyadic/PROOF.md` (ND), §§1–6, read in full, with every text it cites for a step it
uses: XII5 §§0–4 (Lemmas 1–8), XII8 §§0–2 (Lemmas 1, 3, 4), XII14 §2 (Lemma W, the model of ND §2), smooth-ends §5
(the model of ND §4), XII2 §0 [C12] (in Lean: `Next.c12_0_holds`). "Exists" was checked by grep in
`F12S/conj12s/` and `F12S/r*-work/src/` and by `#check` in the sketch (`R12Probe`).

| ND step | what it needs | exists in Lean (module: name) | new in round 12 (statement) |
|---|---|---|---|
| §1 [C12]: L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c) | — | `F12S.Next.C0`: `c12_0_holds` | — |
| §1 endpoints 0, m | bounded ends | `R8SFinal`: `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`, `KGe_mono`, `JGe_mono` | — |
| §1 square and cube labels of an end; distinctness | XII5 Lemmas 1, 2 | `Windows`: `Window.high`, `Window.low` (square–cube, square–square); `F12S.C70.Bridge`: `highOK_inj`, `lowOK_inj` (cube–cube); `Labels`: `cube_eq`, `square_eq`; `R10X0Prog`: `sq_prog` | G1 `seg_high`, G2 `seg_low` (one structure `Seg`: square–cube distinctness, the window of the square digit, cube–cube distinctness) |
| §1 l ≤ m/g + 4, g ≤ 11, the three rows | period of the square labels | `Windows`: `Window.period`, `Window.g_bound` | F1 `end_rows` |
| §1 the interior segments X₇, X₁ | XII8 §0, Lemma 1 (p = 3), Lemma 3 (a, b, d) | `R8SMiddle`: `mid_cube_digit`, `middle_runs` (X₁ only, with the high square of `a`); `R8SDefs`: `cubeCoef`, `Fmid` | S1 `seg_x1` (from round 8, plus cube–cube distinctness and the form (1)), S2 `seg_x7` (new: the top segment) |
| §1 (1): F(k) = X·C(k,2) + dWk + ηXk/m + const | — | `Labels`: `phase` (ends: W = 0, η = 1) | `Fq` (definition), G0 `phase_Fq` |
| §2 integer test | XII14 §2 adapted to (1) | no general form (`R10E2Odd` is F §2.1 at 4P only) | R1 `refl_int` |
| §2 half-integer test, d = 8 | `Half.lean` (contributed, compiled by the contributor on Lean 4.36.0) | not in the package | copy `R12Half` (byte-identical), R2 `refl_half` (centre, window lengths, sizes, bridge to `digit`) |
| §3 (3): certificate and mass | XII5 Lemmas 3–6 | `R10X1Cert`: `cert1` (END phase only); `R10X2Median`: `median_mass` | C1 `seg_cert` (the certificate for a general cube phase, folded to h ≥ 1) |
| §3 (4): three bounds of \|U\|, the expansion | XII5 Lemmas 7, 8; XII8 Lemma 4 (general linear term) | `R10X3Gauss`: `lemma8` (END phase only), `x3_expand` (Lemma 7, general) | G3 `quad_bounds` (general quadratic phase; also used by §4.2), C0 `cube_bounds` ((4) for the phase (1)) |
| §3 h/m = p/ℓ, e₀, r, N; r odd ⇔ h = jm/K | arithmetic of 9·2^i | — | inside C4, C5, C6 (definitions `Kgrid`, `egrid`, `rgrid`, `Ngrid`) |
| §3 even r: \|U\| < .0013 | (4), inversion, integer test | — | C4 `even_small`, C4b `grid_cert` ((3) split into the grid and the rest) |
| §3 odd r: one index with \|U\| ≥ .003, the relation qZ = mH + t | (3), (4) | — | C5 `odd_rel` |
| §3 (5) | (3), (4), Lemma 7's expansion, the Lipschitz bound of 2f | — | N1a `w72_le` (143 enclosures of 2f(j/72)), C6 `five` (with the rational table) |
| §3 "Exact bounds": the lists of 28, 19, 8 pairs | `audit.py` (rational enclosures) | — | N1b `tab_complete` (rational arithmetic only: `Adm`, `S5q`, `Tab`) |
| §3 summary | — | — | C7 `pairs` |
| §4.1 common interval, rounding rule (6) | — | `Address`: `lemmaA` (the rounding rule in address form); `R10E4Dig`, `R10E4Choice` (the model at 4P) | K5a `count_setup` |
| §4.2 quadratic bound (8) over a power of two | XII5 Lemma 8 for a general quadratic | — | K2 `quad2` (from G3) |
| §4.3 count | orthogonality | `R10X6LemR`: `lemmaR` (PRIME modulus only) | K1 `count2` (any modulus, the bound (8) as hypothesis) |
| §4.3 mass M > .05 | separation of v₁y² | `R10E4Mass` (model, prime modulus) | K3 `mass2`, K4 `sep_noncube` |
| §4 conclusion | — | — | K5 `count_end` |
| §5 shapes x = αm + e | cubing permutes units mod 2^k | — | V1 `cube_shape` |
| §5 table of 1,296 intervals, period 6 in i | `sweep.py` | — | `ArcOK` (definition), V2 `arc_all` |
| §5 hitting the interval | — | `Address`: `lemmaA` | V3 `arc_hit` |
| §5 conclusion | — | — | V4 `cube_end` |
| §6 residues modulo 512 | — | `Local.lean` (contributed): `obstruction` | copy `R12Local` (byte-identical) |
| §6 digit sum n²(n + 1) ≡ 0 (mod 512) | XII2 | `F12S.PropV`: `nice_sum` (as used in `R10Z1Lem5`) | F6 `digit_sum` |
| §6 assembly | — | — | F1b `end_tested`, F3 `end_row3`, F4 `interior`, F5 `two_run_data`; proved in the sketch: F2 `no_end_12`, F7 `c12_39_R12` |

## Part 3. The frozen statements

Sketch: `F12S/sketch/round12/` (namespace `F12S.R12`; sha256 of every file in
`F12S/design12-work/sha-ivory.txt`, equal to eventeo's `~/research/f12s-r6/src/R12*.lean`). A statement is frozen
as its Lean text there; the lines below only locate it. Owners A to G are the seven builders (Part 6).

| file | content | compile on eventeo |
|---|---|---|
| `R12Defs.lean` | definitions only, no theorem, no `sorry` | exit 0, 19.4 s, 6,575 MB |
| `R12Half.lean`, `R12Local.lean` | byte-identical copies of the contributed `Half.lean`, `Local.lean` (`cmp`); no `sorry`; standard axioms | exit 0 |
| `R12Layer.lean` | 17 statements with `sorry` (groups G, S, R, C, N) | exit 0, 4.9 s, 6,526 MB |
| `R12Ends.lean` | 9 statements with `sorry` (groups K, V); `cube_end` proved | exit 0, 4.8 s |
| `R12Final.lean` | 6 statements with `sorry` (group F); `tab_split`, `no_end_12`, `c12_39_R12` proved | exit 0, 4.8 s |
| `R12Probe.lean` | no statement: the Expr probe, `#print axioms`, 31 `#check`s, evaluations | exit 0, 8.2 s, 6,608 MB |
| `R12Skel.lean` | no frozen statement: the interface check of Part 4.3 | exit 0, 4.9 s |

**32 frozen statements** (17 + 9 + 6) and 4 proved in the sketch.

| group | name | what it says | text | owner |
|---|---|---|---|---|
| G | G0 `phase_Fq` | the end phase is (1) with X = x³, c₁ = 0, η = 1, constant x³/m² | ND (1) | A |
| G | G1 `seg_high`, G2 `seg_low` | an end is a `Seg` of its own phase (cube positions 2 … E − 5, or −E … −1) | ND §1, XII5 Lemmas 1, 2 | A |
| G | G3 `quad_bounds` | a Fejér average of e(ψ), ψ ≡ (A/r)·C(κ,2) + βκ + γ: bounds (i), (i′), (ii) and the expansion into r kernels | XII5 Lemmas 7, 8 | A |
| G | C0 `cube_bounds` | the same four bounds for the cube average of the phase (1) at a frequency h with hX/m = A/r | ND (4) | A |
| S | S1 `seg_x1` | the segment of X₁ = 27C²(3A − 2C) is a `Seg` of a phase (1) with η = −1, 27 ∣ c₁ | ND §1, XII8 §0, Lemma 3 | B |
| S | S2 `seg_x7` | the same for X₇ = 27A²(3C − 2A), the top segment | ND §1, XII8 §0, Lemma 3 | B |
| R | R1 `refl_int` | q even, H odd, t ≡ 2 (mod 4), two size conditions: a cube label repeats | ND §2 (integer centre) | C |
| R | R2 `refl_half` | end phase with d = 8, q odd ≤ 143, t odd, \|t\| ≤ 700: a cube label repeats | ND §2 (half-integer centre), `half` | C |
| C | C1 `seg_cert` | the certificate (3) for a `Seg`, folded to h ≥ 1, with weights in [0, 1] of total ≤ 2b/T | ND (3), XII5 Lemmas 3–6 | D |
| C | C4 `even_small` | off the grid h = j·m/K: \|U(h)\| < .0013 | ND §3 "Even r" | D |
| C | C4b `grid_cert` | for some centre: 1/2 ≤ Σ over the grid + .0013·(2b/T) + 8/b³ | ND §3 | D |
| C | C5 `odd_rel` | a relation qZ = mH + t, gcd(q, H) = 1, q ≤ 143, \|t\| ≤ 700 | ND §3 "Odd r" | D |
| N | N1a `w72_le` | min(1, 2f(j/72) + 2/(9·2^58)) ≤ `w72 j`, 1 ≤ j ≤ 143 | ND (5), weights | E |
| C | C6 `five` | a relation with t ≠ 0 gives .44 ≤ `S5q d q \|t\|` (rational) | ND (5) | E |
| N | N1b `tab_complete` | `Adm d q t` and .44 ≤ `S5q d q t` put (q, t) in `Tab d` | ND §3 "Exact bounds" | E |
| C | C7 `pairs` | a tested phase has a relation with (q, \|t\|) ∈ `Tab d` | ND §3, summary | D |
| K | K1 `count2` | the weighted count modulo any P is the main term up to Bq·S·R, given the bound Bq of the quadratic sums | ND §4.3 | F |
| K | K2 `quad2` | (8): the quadratic sum over 2^k is at most H₀√P (U odd, or V odd and 4 ≤ 2-part of U ≤ 1024) | ND §4.2 | F |
| K | K3 `mass2` | the mass is at least .05·S²R under the separation of v₁·s | ND §4.3 | F |
| K | K4 `sep_noncube` | the separation for s = y² when the ratio is not a rational cube | ND §4.3 | F |
| K | K5a `count_setup` | the data k₀, p₀, U, V, c, u₀, z₀ of an end and the match rule | ND §4.1, parities of §4.2 | C |
| K | K5 `count_end` | no end of length E has a pair of `NonCube d` | ND §4 | F |
| V | V1 `cube_shape` | \|t\| = q in a row prime to three: x = αm + e in one of the 108 shapes | ND §5 | B |
| V | V2 `arc_all` | every shape has a certificate `ArcOK` on both sides, for every i ≥ 58 | ND §5 "Table" | G |
| V | V3 `arc_hit` | a certificate on a side excludes an end of length E on that side | ND §5 "Hitting the interval" | G |
| F | F1 `end_rows` | an end of length E is in one of the three rows | ND §1 | A |
| F | F1b `end_tested` | such an end is a `Tested` object with the end phase | ND §1 | A |
| F | F3 `end_row3` | in the third row 3y³ mod 512 is in the list `ends` | ND §6 | E |
| F | F4 `interior` | Z₇, Z₁ modulo 512 are in the list `interiors` | ND §6 | B |
| F | F5 `two_run_data` | a nice two-run word has a = 3A, c = 3C, A, C odd, both lengths ≥ E | ND §1 | E |
| F | F6 `digit_sum` | 5L − m ∈ {1, …, 4}, n ≡ 3(Au + Cv), 512 ∣ n²(n + 1) | ND §6 | B |

Proved in the sketch: `tab_split`, V4 `cube_end` (from V1, V2, V3), F2 `no_end_12` (from F1b, C7, V4, K5),
F7 `c12_39_R12 : Field39` (from F5, F3, F4, F6 and the contributed `obstruction`). `#print axioms` of the last
three shows `sorryAx` with the three standard axioms, as it must in a sketch; `tab_split` shows the standard
axioms only.

**Decisions taken while freezing.**

1. **The sketch imports nothing of round 11.** Round 11's sketch (`F12S/sketch/round11/`, six files) was read in
   full at 05:25 UTC. It was still being edited after that (`R11Defs.lean` and `R11Layer.lean` changed at 05:31
   UTC; I re-read their declaration heads and the statements `cert_cross` and `gauss_gen` at 05:42 UTC), and its
   statements are `sorry` statements of a sketch, as mine are. So every round-12 statement stands on round 10 and
   the package, and round 12 does not depend on round 11. If round 11 is BUILT first, four of its statements
   shorten three legs, and the builder may use them:
   `F12S.R11.cert_cross` gives C1 (`Ugen` is `Ucub` by `rfl`); `mid7_digit` and `cross_windows` give the label
   formula and the square–cube distinctness of S2; `gauss_gen` gives one of the four bounds of G3 (√r/T for
   T ≤ r). Round 11's `mid_quad` is stated for even digits and does not apply to round 12's odd A, C.
2. **`Seg` carries the window of the square digit** (`win`), not only the distinctness of the square labels
   (Part 4.1).
3. **`NonCube 9` holds q = 5 only.** The text also removes q = 7 at d = 9; ND §6 does not use it, and the list
   `ends` contains the residues of q = 7.
4. **The numeric leg is split**: N1a compares 143 real numbers with a rational table at 10⁻⁶ (`w72`); N1b and C6
   are stated with the rational sum `S5q`, so the list is a decidable statement.
5. **`refl_half` is stated for the end phase only**, as in the text (d = 8 occurs only at ends); `pairs` carries
   the hypothesis `d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = X/m²`.
6. **`count2` is stated for any modulus** with the bound of the quadratic sums as a hypothesis; `quad2` supplies it
   over a power of two. Round 10's `lemmaR` (prime modulus) is the model, not an import.
7. **`ArcOK` is a decidable predicate on exact rationals**, the same arithmetic as `design12-work/arc.py`;
   `arc_all` is then 1,296 evaluations and one proof of the period six.
8. **No statement depends on the value of c₀, and c₁ enters only through d ∣ c₁.**

## Part 4. The consumer check

### 4.1 Result

**One defect was found and repaired before freezing; none is known now.** `Seg` first carried only the
distinctness of the square labels (`inj`). Its consumer C1 `seg_cert` needs round 10's `median_mass`, which takes
a `Window` of the square digit, not a bare injectivity. The field is now `win : ∃ lo' hi', Window m x E ε A lo'
hi'`; the suppliers G1, G2 (`Window.high`, `Window.low`) and S1, S2 (`Next.c12_0_holds` with `Window.high` for the
digit a = 3A) have it at no cost. All files were recompiled after the change.

No statement was found that is only existential where its consumer needs a value, only one-sided where both sides
are needed, or short of a factor. The existential statements and why each is enough:

- C1 `seg_cert` gives `∃ w` with the two properties C4b uses (w ∈ [0, 1], total ≤ 2b/T); C4b needs no formula for w.
- C4b `grid_cert` gives `∃ k₀`; C5 and C6 need a bound for one centre only, and C0, C4 hold for every centre.
- C5 `odd_rel` and C7 `pairs` give `∃ q H t` with the relation itself, which F3, F4, V1, K4, K5a take as hypotheses.
- K5a `count_setup` gives `∃` data with the match rule for ALL solutions in the two triangles; K5 needs one
  solution, K1 the exact shape of the congruence, K2 the parity of (U, V): all three are in the statement.
- V2 `arc_all` gives `∃` a certificate; V3 takes any certificate.
- S1, S2 give `∃ c₁ c₀` with 27 ∣ c₁; `Tested` needs 9 ∣ c₁ and no value.

### 4.2 Every consumer leg

| consumer | needs | supplied by |
|---|---|---|
| C0 | bounds for ψ(κ) = h·F(k₀ + κ)/m: this is (A/r)·C(κ,2) + βκ + γ modulo 1 with β = A·k₀/r + h·c₁/m + η·A/(r·m) | G3 (all four parts); m ∣ h·c₁·r makes the term h·c₁/m a shift of the kernel index j by an integer, and `DT` has period 1 |
| C4 | \|U(h)\| off the grid: bounds (i), (i′) for r > 600,000 with margin 5.8·10⁻⁶ (.44 %); (ii) for smaller r, then 2N′Z = mH + t′ with \|t′\| < 8,800,000 and the integer test | C0; R1 (its size condition at q = 2N′ < 4d·600,000: ratio .300 of the allowed size; t′ ≡ 2 (mod 4) and H odd from Z odd); `Tested.seg.cinj`, `len`, `lin` |
| C4b | the certificate for one centre, weights in [0, 1], total ≤ 2b/T, and `Fmin ≥ 0` | C1 (`Tested.seg`, `eps`, `x1`, `xm`; 2T + 5 ≤ E and a centre with lo ≤ k₀ − T + 1, k₀ + T − 1 ≤ hi from `len`); C4 for every off-grid h ≤ 2m − 1 |
| C5 | one grid index with \|U\| ≥ .003 (143·.003 + .0013·45.1 + 8/b³ < 1/2, margin .0124); from it θ = ‖NZ/m‖ small, N < 144, \|t′\| < 700 (margin 2.8 %) | C4b; C0 (ii) with A = N·Z, r ∈ {1, 3, 9}: gcd(A, r) = 1 from `row` (3 ∤ Z, or r = 1 for d = 9), m ∣ h·c₁·r from `lin` |
| C6 | per grid index: \|U\| ≤ [q ∣ N]·C(r)·min(1, (7.18qr/(Nt))²) up to a total error < .06 (margin .00137); 2f(h_j/b) ≤ min(1, 2f(j/K) + 2/m₀); C(3) = .578 ≥ 1/√3 (margin .00065) | C4b; C0 (first and fourth part); N1a at the index j·72/K |
| C7 | t ≠ 0, the ten conditions of `Adm`, the list | C5; R1 (q ≡ 2 mod 4), R2 (d = 8, q odd; needs the end phase: hypothesis `h8`); C6; N1b. Assembled in Lean: `pairs_skel` |
| K2 | (8) for a₀·Z(j)/P: lowest terms a₁/b₁, G = gcd(U, b₁), r = b₁/G; (i′) for r ≥ H₀, (i) and (ii) below, θ ≥ 1/max(2, G) | G3 with T = H₀ (all three bounds; `tri H₀ 0 j = H₀²·wT H₀ j`); 1.25²·1024·.0001 < 1 |
| K5 | the window, the parity, the match rule; the count; the mass; positivity (H₀/P)(S/P)·.05·√P > 1 (ratio 38.0 at P = 2^55, 107.4 at 2^58) | K5a; K2 into K1 (`Bq = H₀√P`); K4 into K3; `Window.disjoint`. Assembled in Lean: `count_end_skel` |
| V4 | a shape, a certificate on the side of the end, the hit | V1, V2, V3. Proved in the sketch |
| F1b | `Seg` of the end phase in the form (1); x³ = d·Z, Z odd, the row; `len` (holds with equality at a high end) | G0, G1, G2. Assembled in Lean: `end_tested_skel` |
| F2 | a tested end, its pair, the split of the list | F1b, C7, `tab_split`, V4, K5. Proved in the sketch |
| F3 | a pair of `Tab 9` with q ≠ 5 gives 3y³ ≡ ±t/q (mod 512): the ten residues of `ends` (recomputed) | F1b, C7, K5. Assembled in Lean: `end_row3_skel` |
| F4 | each interior segment as a `Tested` object with d = 9 (Z₇, Z₁ odd multiples of three, 9 ∣ c₁, at least E − 6 positions: needs min(u, v) ≥ E − 2); then the fourteen residues of `interiors` (recomputed) | S1, S2, C7. Assembled in Lean: `interior_skel` |
| F5 | L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c); no end of length E in rows 1, 2; an end in the third row is at most m/9 + 4; .0888m + m/9 + 4 < m/5 (margin .00009m) | `Next.c12_0_holds`, `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`, `KGe_mono`, `JGe_mono`, F1, F2, `Window.period` |
| F7 | the nine hypotheses of `obstruction` | F5, F3 twice, F4, F6, `R12Local`. Proved in the sketch |

### 4.3 Five consumer legs assembled in Lean (`R12Skel.lean`)

`end_tested_skel`, `pairs_skel`, `count_end_skel`, `end_row3_skel`, `interior_skel` have the types of F1b, C7, K5,
F3, F4 (checked by `rfl` in the file) and are derived from the frozen statements each leg consumes; the file
compiles with exit 0. Its 33 remaining `sorry` are sub-goals of those legs and not frozen statements: 32 are
integer arithmetic (2-parts, residues modulo 3, 4, 512, sizes at i ≥ 58), one is the real inequality "the main term
exceeds the error, so one term of the count is positive". Each is written out with a comment, so the builders of
C7, K5, F1b, F3, F4 start from a file that already type-checks.

The legs C0, C4, C4b, C5, C6, K2 are sums over frequencies; their interfaces were checked by reading (4.2) and
their constants by the script (4.4), not in Lean.

### 4.4 The chains of constants (`design12-work/chain.py`, output `chain.out`)

60 lines, **all pass**, at m₀ = 9·2^58, the least modulus of the field; each line says why it then holds for every
larger m. The script assumes only the definitions of `R12Defs` (mirrored in it) and the hypotheses and conclusions
of the frozen statements named in each line. Square roots and 3/4 powers are evaluated in double precision; every
such line has a margin far above the rounding error.

Tightest lines: d·\|t\|·λ·H₀/m ≤ .0071 at d = 1 (an equality up to the floor in H₀); (1 + 1/400)/√600000 < .0013
(margin .44 %); \|δ(0)\| < .69 at d = 9, q = 5, t = 3 (margin .006); the error of (5) < .06 (margin .00137);
m·θ < 4,400,000 (margin 2.5 %); \|t′\| < 700 (margin 2.8 %); 2b/T < 45.1 (margin .055); the sum
143·.003 + .0013·45.1 + 8/b³ < 1/2 (margin .0124); the mass .05 (the text's own bound gives .0574).

## Part 5. The tests before freezing

Scripts and outputs are in `F12S/design12-work/` (all written by me from the text and from the Lean definitions;
no contributed script was run). T9, T10 and the re-runs of T1b, T3–T7 ran on eventeo in `~/research/design12/`,
one process at a time at `nice -n 19` under 1.5 GB; T1, T2 and `chain.py` took seconds on ivory.

| test | statement | what was computed | result | tightest margin |
|---|---|---|---|---|
| T1 `tab5.py` | `Tab` (N1b, C6) | (5) in double precision for every admissible pair, q ≤ 143, t ≤ 700 | 28, 19, 8 pairs for d = 1, 8, 9, as the text; max q 32, max \|t\| 71 | outside the list: .44 − S ≥ **.000344** (d = 1, q = 5; d = 8, q = 40); inside: S − .44 ≥ .0057 |
| T1b `tab5q.py` | `Adm`, `S5q`, `w72` as frozen | the same in exact rationals with the table rounded up at 10⁻⁶ | `{Adm ∧ .44 ≤ S5q}` = `Tab d` for all q ≤ 143, t ≤ 700 | .000343 |
| probe `#eval` | the same in Lean | `Tab d` admissible and passing; the two tight outside pairs fail; counts (28, 19, 8, 26, 15, 2) | as the scripts | `S5q 1 5 1 = 131897089/300000000` |
| T2 `arc.py` | `ArcOK`, V2 | certificates for 108 shapes × 2 sides × 6 exponents, exact rationals | 1,296 of 1,296 certified; 2 use the shift; k₀ ≤ 12; period six confirmed at i + 6, i + 12, i + 600 | interval length **.0104167** against .01 |
| probe `#eval` | `arcLen` in Lean | 38 sample rows | each equal to the script's exact length | — |
| T3 `refl.py` | R1 `refl_int` | scaled instances i = 14 … 20, d = 1, 8, 9 (Z not assumed odd): is there a repeated cube label at the centre of the statement? | 1,484 centres, 0 without a repeat; control (centre + 1): 0 repeats | — |
| T4 `refl.py` | R2 `refl_half` | the same for the half-integer centre | 525 centres, 0 without a repeat; control: 0 repeats | — |
| T5 `cnt.py` | K1 `count2` | 120 random instances, moduli 16, 32, 64, 48, 45, 35, 81, 100 | 0 violations | lhs/rhs ≤ .245 |
| T6 `cnt.py` | K2 `quad2` | P = 2^24, H₀ = 10,000; U odd; V odd with e = 2, 4, 10 | \|sum\|/(H₀√P) ≤ .096 | controls outside the hypothesis violate: e = 1 gives 1.73, V even gives 2.44, so `2 ≤ e` and `Odd V` are needed |
| T7 `cnt.py` | K3 `mass2` | P = 2^20, 12 random separated odd s | Mm/(S²R) ≥ .0600 against .05 | control s = 1: 0 |
| T9 `hit.py` | V3, V4 (conclusion) | i = 58, the 216 cases (shape, side): walk the text's cube positions and look for a square address of the same window with the same label (exact integers, the Lean label formulas) | 216 of 216 cases have a match | the latest first match is at step 117,960 of the 174,762 allowed (67 %) |
| T10 `k5a.py` | K5a `count_setup` (shape) | i = 58, one digit per row ((q, t) = (1, 17), (4, 68), (5, 3)), both sides, 40 values of k₀ each: matches found without the statement; then the statement's direction | in each of 207 classes all matches satisfy U·C(j,2) + V·j − h·y² ≡ one constant (mod P) with the text's U, V, strides and P; every solution with coordinate in an arc is a match | the all-match arc is ≥ .196·P in the worst of the six (d = 9, high side, among 40 arbitrary k₀) against the needed 2R/P = .12; the text's choice of k₀ promises > .29 |

What the tests do not cover:

- T9 tests the conclusion of V3 at i = 58 only, and not the mechanism (that the match occurs where the
  certificate says).
- T10 uses arbitrary k₀; it shows that the frozen shape is right and that an arc of the needed length exists in
  these six instances, not that the text's rule for k₀ gives it for every digit.
- S1, S2, F1, F5, F6 and V1 have no numeric test; they were checked by reading against XII8 §0, Lemma 3 and ND
  §§1, 5, 6. S1 rests on round 8's `mid_cube_digit` and `middle_runs`, which are proved.

## Part 6. The legs

### 6.1 Measured rates used

Round 10 (the same toolchain, seven builders): about 25 legs, 36 modules, about 13,400 lines in about 1 h 55 min
of wall time, that is about 1,000 lines per builder-hour; one leg of a few hundred lines took 6 to 15 minutes,
the largest about 40. A Mathlib-importing compile is 5 to 25 s and 6.5 GB under one shared lock.

### 6.2 Table

Modules are flat, prefix `R12`, in `F12S/r12-work/src/`. Every leg imports `R12Defs`; "imports" lists the rest.
Lines and minutes are estimates from 6.1.

| leg | owner | statements | imports | lines | min |
|---|---|---|---|---|---|
| L0 | A | `R12Defs`, `R12Half`, `R12Local` copied verbatim and compiled | `R10Defs` | 0 | 5 |
| LG `R12G1Seg` | A | G0, G1, G2 | `Lumen.Windows`, `F12S.C70.Bridge` | 190 | 25 |
| `R12G3Quad` | A | G3 | `R10X3Gauss` (`x3_expand`, `x3_kernel`, `x3_classes`, `x3_c_norm`) | 850 | 80 |
| `R12C0Cube` | A | C0 | `R12G3Quad` | 250 | 30 |
| `R12F1Rows` | A | F1, F1b | `R12G1Seg`, `Lumen.Windows` (`Window.g_bound`) | 450 | 50 |
| `R12S1Seg` | B | S1 | `R8SMiddle`, `F12S.Next.C0` | 400 | 45 |
| `R12S2Seg` | B | S2 | `R8SMiddle` (model), `F12S.Next.C0`; round 11's `mid7_digit`, `cross_windows` if built | 750 | 80 |
| `R12V1Shape` | B | V1 | — | 500 | 55 |
| `R12F4Int` | B | F4 | `R12S1Seg`, `R12S2Seg`, C7, `R12Local` | 250 | 30 |
| `R12F6Sum` | B | F6 | `F12S.PropV`, `R10Z1Lem5` (model) | 300 | 40 |
| `R12R1Int` | C | R1 | — | 500 | 60 |
| `R12R2Half` | C | R2 | `R12Half` | 400 | 45 |
| `R12K5aSetup` (two modules allowed) | C | K5a | `Lumen.Address` (`lemmaA`), `Lumen.Windows`; `R10E4Dig`, `R10E4Choice` as models | 1,100 | 130 |
| `R12C1Cert` | D | C1 | `R10X1Cert`, `R10X2Median`; round 11's `cert_cross` if built | 500 | 60 |
| `R12C4Even` | D | C4 | C0, R1 | 500 | 60 |
| `R12C4bGrid` | D | C4b | C1, C4 | 250 | 30 |
| `R12C5Odd` | D | C5 | C4b, C0 | 400 | 45 |
| `R12C7Pairs` | D | C7 | C5, R1, R2, C6, N1b (`pairs_skel`) | 250 | 30 |
| `R12N1aSin` | E | N1a | `LayerSin` (`LayerI.abs_sin_le_sinU`) | 400 | 45 |
| `R12N1bTab` | E | N1b | — | 300 | 40 |
| `R12C6Five` | E | C6 | C4b, C0, N1a | 600 | 75 |
| `R12F3End` | E | F3 | F1b, C7, K5, `R12Local` (`end_row3_skel`) | 200 | 30 |
| `R12F5Two` | E | F5 | `F12S.Next.C0`, `R8SFinal`, F1, F2 | 500 | 60 |
| `R12K1Count` | F | K1 | `R10X6LemR` (model) | 500 | 60 |
| `R12K2Quad` | F | K2 | `R12G3Quad` | 500 | 65 |
| `R12K3Mass` | F | K3 | `R10E4Mass` (model) | 500 | 60 |
| `R12K4Sep` | F | K4 | — | 500 | 55 |
| `R12K5End` | F | K5 | K5a, K1, K2, K3, K4 (`count_end_skel`) | 300 | 40 |
| `R12V2Arc` (period: one module; tables: at most 108 cases per module) | G | V2 | — | 850 | 90 |
| `R12V3Hit` (two modules allowed) | G | V3 | `Lumen.Address` (`lemmaA`), `Lumen.Windows` | 1,000 | 120 |
| `R12CheckM3` | A | the four proofs of the sketch verbatim (`tab_split`, V4, F2, F7), the Expr probe, `#print axioms` | everything | 100 | 20 |
| integration | the director's choice | the field `c12_39` leaves `Remaining11`, by the procedure of `F12S/BRIEF-INT11.md` | — | — | — |

32 legs including L0, the check and the integration; about 14,100 lines (11,000 to 17,000). Load per builder:
A 1,840, B 2,200, C 2,000, D 1,900, E 2,000, F 2,300, G 1,850 lines.

**Time.** At round 10's rate the largest load is 2.3 hours of wall time. Round 10 had a model in the package for
most legs; K5a, V3, S2 and R1 have none. **Estimate: 3 to 5 hours of wall time with seven builders**, no human
step, one hardware dependency: the single compile lock on eventeo (about 500 compiles of 5 to 25 s; waits of
minutes if another round is built at the same time). Kernel time is unmeasured for V2 (1,296 evaluations of
`ArcOK` by `decide +kernel`; the compiled evaluator did 38 in under a second), N1b (about 430 rational sums) and
N1a (143 sine enclosures); the first module of each is timed before the others are written.

### 6.3 Hand-over chain

A middle leg starts against the frozen type of its input as an explicit hypothesis (rule 6 of the builders'
brief), so no chain blocks a builder. The order in which legs can be DONE: (The headers of the sketch files cite
"design §4.2" for the hand-over: that is the table of Part 4.2, who supplies what to whom.)

1. L0.
2. No input from this round: LG, G3, S1, S2, R1, R2, C1, N1a, N1b, K1, K3, K4, K5a, V1, V2, V3, F1 (with LG), F6.
3. G3 → C0, K2.
4. C0 + R1 → C4; C1 + C4 → C4b; C4b + C0 → C5; C4b + C0 + N1a → C6; C5 + R1 + R2 + C6 + N1b → C7.
5. K5a + K1 + K2 + K3 + K4 → K5; V1 + V2 + V3 → V4.
6. LG → F1b; F1b + C7 + V4 + K5 → F2; F1b + C7 + K5 → F3; S1 + S2 + C7 → F4; F1 + F2 → F5.
7. F3, F4, F5, F6 → F7 in `R12CheckM3`.

### 6.4 Milestones

- **M1, the layer:** L0, G0–G3, C0, C1, S1, S2, R1, R2 are DONE. It says: the tools of ND §§1–3 exist in Lean.
- **M2, the cases:** C7 `pairs`, K5 `count_end` and V4 `cube_end` are DONE without hypotheses. It says: ND §§3–5
  are proved for one tested phase and one end.
- **M3, the field:** `R12CheckM3` compiles; `c12_39_R12 : Field39` depends on `propext`, `Classical.choice`,
  `Quot.sound` only; the Expr probe against `Remaining11.c12_39` passes. It says: the field `c12_39` is proved
  from its written text, built and not yet audited. It does not say that conjecture 12 is proved in Lean: the
  other fields of `Remaining11` remain hypotheses.

### 6.5 Kill criterion

Stop the round and hand back if one of these happens:

- K5a or V3 is not compiled after 3 hours of its builder's work;
- a frozen statement needs a change to the text's mathematics, not merely a missing side condition;
- a table module of V2, N1a or N1b runs longer than 120 s after it was split once.

A statement found false as frozen is proved in corrected form under the same name with the suffix `'`, reported
first; that is a result and not a kill.

### 6.6 Risks, the weakest first

1. **V3 `arc_hit` is the weakest point of this design.** It turns one rational certificate into a match for
   every i ≥ 58. I froze `ArcOK` as an exact port of my own script for ND §5's table, and the script reproduces
   the text's counts; T9 confirms the conclusion in all 216 cases at i = 58. Nothing tests that the hypotheses of
   `ArcOK` are exactly what the proof of "Hitting the interval" consumes (the roles of the two bits, the shift,
   the residue p₀ modulo 48, the walk of ⌊2√m/R⌋ steps, of which the latest match in T9 used 67 %). If the proof
   needs one more condition, the repair is a primed V3 together with a changed `ArcOK`, and V2's 1,296 evaluations
   are redone. The builder of V3 writes the proof outline against `ArcOK` field by field before any Lean, and
   reports a mismatch at once.
2. **K5a `count_setup`** is the largest statement (ND §4.1 in one existential). T10 confirms its shape on six
   instances. The choice of k₀ with \|δ(0)\| < .69 has the smallest margin of the round after the lists (.006 at
   d = 9, q = 5, t = 3), and it is a case analysis over the pairs of `NonCube d`.
3. **S2 `seg_x7`** has no model for the top segment in round 8; round 11 freezes the same need (`mid7_digit`). If
   both rounds build it, the second one should import the first.
4. **Kernel cost** of V2, N1a, N1b is estimated, not measured. My own probe held the shared lock for nine minutes
   on a 1,296-row literal (Part 7); the builders' brief forbids a table module before a 108-case module was timed.
5. **The margin .000344** of the list: N1a must reach 10⁻⁶ in 143 values of 2f(j/72). `abs_sin_le_sinU` gives upper
   bounds of \|sin\|; 2f needs sin from above only (2f(z) = (2 − z + sin(πz)/π)/2 and sin(πz) ≥ 0 for z ≤ 1,
   ≤ 0 for 1 ≤ z ≤ 2, where an upper bound of sin is minus a lower bound of \|sin\|). The lower bound of \|sin\| for
   72 < j ≤ 143 is the one new ingredient (from the complementary angle); π is needed from below for j ≤ 72 and
   from above for j > 72.
6. **G3 `quad_bounds`** generalises round 10's `lemma8` from the end phase to any quadratic phase. Round 10's
   internals (`x3_expand`, `x3_kernel`, `x3_classes`, `x3_c_norm`) were written in that generality as far as I read
   them (statements, not proofs).

## Part 7. Rule log, and what was not read

**Slips against the rules.**

- **05:03 UTC, the shared lock.** My second compile of `R12Probe` carried a 1,296-row literal with the heartbeat
  limit off. Lean ran about nine minutes inside `~/research/pr-lean.lock`, and another agent's batch
  (`nice1-audit/batch.sh`) waited that long. I had wrapped `compile.sh` in an outer `timeout 560`, which ended the
  wrapper and left `lean` running; I killed my two recorded PIDs (28249, 28250) and confirmed they were gone. The
  probe now has 38 rows and compiles in 8 s. Lesson, written into the builders' brief: never wrap `compile.sh` in
  a shorter timeout, and time a small table module before writing a large one.
- **Model name in two files.** `R12Half.lean` and `R12Local.lean` are byte-identical copies of the contributed
  files, and their first line is the contributor's own attribution, which names a model, as the package's
  `Lumen/*.lean` files do. I kept the bytes and report it; whether that line stays in the package is the
  director's decision.
- eventeo's load was 2.94 when T9 started (the 2.5 threshold is ivory's rule; T9 was one process at nice 19 under
  1.5 GB).
- One ssh call failed at once because `/usr/bin/time` does not exist on eventeo; nothing ran.

**Not read.**

- The proofs (as opposed to the statements) of round 10's `R10X3Gauss`, `R10X1Cert`, `R10X2Median`, `R10X6LemR`,
  `R10E4*`; of round 8's `R8SMiddle`; of `LayerSin` beyond its head.
- XII5 beyond §4 (Lemma 9 on), XII8 beyond §2, XII14 beyond §2, XII2 beyond §0 and Lemma 5, smooth-ends beyond §5.
- nine-bridge and three-dyadic were read once in full for the choice and not again.
- Round 11's design file beyond its "State" section; its sketch was read in full, without checking its
  mathematics.
- The contributed scripts `audit.py` and `sweep.py` were read and not run.

**Clean-up.** Nothing of mine runs on ivory or eventeo. On eventeo I wrote only `~/research/f12s-r6/src/R12*.lean`
(eight files), their `build/R12*.olean`, and `~/research/design12/`. I changed no file of another agent.
