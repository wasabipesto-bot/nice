# F12S, round 5: what the finite method reaches, two reductions that need no new mathematics, and what still needs numerics

Written 2026-12-20, 15:27 to 16:29 UTC (`date -u`), by one designer, alone. It changes no file of `F12S/conj12s/`.

## The answer in short

1. **The finite method of `finite-square` discharges none of the eleven written hypotheses other than `c12_55f`.**
   Two reasons, both measured (Part 2): it tests ONE arithmetic progression of square labels, and every
   remaining written proof tests a whole address arc (a two-dimensional problem) or a pair of digits; and it
   loses a factor 1.57 in m against the sharp written version of its own statement, while the remaining
   ledgers whose failure point was recorded fail within a factor 1.07 to 1.6 below the threshold of their field,
   and the others have their tightest line at 93 to 99.5 % of its margin.
2. **`c12_55f` is not needed for conjecture 12** (Part 3, B0). Since C12.57 and C12.56 are Lean theorems for every
   m > 16,000,000, the level above 9·10¹² closes the class (4; 2; 16) without it. Compiled, no `sorry`:
   `conj12_of_remaining8 : Remaining8 → Niceness.conj12`, 25 fields (`Remaining7` minus `c12_55f`). This is a bypass,
   not a proof of the field; the contributor's claim on the field is untouched, and the field itself is open
   only at m = 4P, 8P, 2^i, 3·2^i (`c12_55f_of_shapes`, compiled).
3. **`c12_45` follows from i = 11 on, and 397 of the 591 bases of `c12_46`, from engines already in the package**
   (Part 3, B1): at m = 2^i·3^j ≥ 10⁹ with i ≥ 11, j ≥ 3 no digit has a long end, given `c12_62` and `c12_63i`.
   Compiled sketch with the fields' exact types, 14 arithmetic leaves left open, each checked in exact arithmetic.
   `c12_45` stays a hypothesis only for 3 ≤ i ≤ 10.
4. `c12_62` follows in Lean from `c12_64`, `c12_65b` and the proved `c12_65a` (compiled, `f62_of_units`), but that
   removal is cosmetic: the record of `c12_65b` above 10⁹ IS C12.62.
5. Every other field is more than eight legs away and needs a certified evaluator. Part 4 is its requirement
   list. No blueprint is forced for them.
6. No wrong or missing step was found in the written proofs read in full. One fact the records do not state:
   by exact computation at m = 9·2^i, i = 7, 8, 9, the digit m − 3 has both ends about m/9, so the row 9·2^i cannot be
   closed digit by digit.

**Sources read in full.** `contrib/lumen/finite-square/` (`PROOF.md`, `NOTES.md`, `check.py`, the eleven Lean files);
`square-address/` (four Lean files, `NOTES.md`); `fejer-all/Tent.lean`, `LemmaC.lean`; the `PROOF.md` of
`four-sixteenth`, `heavy-seven`, `nine-dyadic`, `smooth-interior`, `two-lifts`, `box-descent`; `divisor-ranks` §§5–6;
the package files `Defs`, `Units`, `Next/*`, `C55/*`, `Remaining3`, `4`, `7`, and the statements of `C43/Excl*`,
`C43/Engines`, `C57/Final`, `C70/Final`. **Read in part** (statement, outline, the sections on numerics):
`spaced-lifts`, `unit-list`, `phase-box`, `progression-grid`, `four-bridge`, `eight-bridge`, XII15 (outline),
XII16 §3, and the `EXPERIMENTS.md` entries C12.32 to C12.77. I did not re-derive any ledger.

**Files of this round** (all under `F12S/sketch/`; compiled on eventeo in `~/research/f12s-design5/`, under the
shared lock, against a copy of `~/research/f12s-audit7/build/`, 99 files):

| file | lines | sha256 | compile |
|---|---:|---|---|
| `Engines5.lean` | 106 | `f02a2dcc…` | exit 0; output `round5/Engines5.out` |
| `NoC55f.lean` | 382 | `d03ea86b…` | exit 0, no `sorry`, axioms `propext, Classical.choice, Quot.sound` |
| `SmoothBig.lean` | 180 | `90eaa6bf…` | exit 0, 14 `sorry` leaves (`sorryAx` in the three results) |

Scripts and outputs (run on eventeo, exact integer or rational arithmetic): `round5/method_room.py`,
`wall_probe.py`, `smooth_probe.py`, `smooth_leaves.py`, `ends_probe.py`, `first_collision.py`, with their `.out` files.

## Part 1. The method

### 1.1 The argument

Statement proved (`Lumen.FiniteSquare.small_square`): m ≥ 16,000,000, x a unit, x² ≡ d (mod m) with
1 ≤ |d| ≤ 10, t₀ = m‖x³/m‖ ≥ 20 ⟹ no long end. Five steps.

1. **A progression of labels** (`Block`). A long end gives a window of E − 4 square addresses whose labels differ
   from every cube label at E − 6 consecutive positions (`Lumen.Address.long`). Because x² ≡ d, the label at
   address a is (⌊c + a·d/m⌋ + a·d) mod b (`square_mod`), and on a half-window the floor is constant (`flat`,
   needs 2L|d| ≤ m/2). So the labels Y + d·i, |i| < L = ⌊m/40⌋ − 2, are all avoided by the cube labels at
   |k − z| < T = ⌊m/20⌋ − 3 (`block`).
2. **The test function** (`Kernel`, `Grid`). On the cyclic group ℤ/N, N = 2(m + 1)m³,
   G(V) = Σ_{|i|<L} Σ_{|j|<K} B_L(i)·B_K(j)·[N ∣ V − D·i − j], K = m³, D = 2Kd, B the tent weights.
   The cube phase is put on the grid, V(k) = `grid m x Y k`, so that a non-zero summand means "the cube label at
   k is (Y + d·i) mod b" (`hit`). Hence G(V(k)) = 0 on the whole cube window (`miss`).
   G is positive definite: G(V) = Σ_h W(h)·e(Vh/N) with W(h) ≥ 0 a product of two Fejér kernels (`fourier`,
   `W_nonneg`), and Σ_h W(h) = G(0) = 1 (`G_zero`, `full_mass`).
3. **The row m ∣ h** (`project`, `Physical`, `Pairing`, `Zero`). On these frequencies the quadratic phase is
   trivial, and their sum is EXACTLY G_P(V)/m with P = N/m, a non-negative function of the cube phase modulo 1
   (`project`). It is bounded below in physical space, with no cancellation assumed: each inner sum is at
   least 1 − 2‖u‖ − 1/m (`inner_dist`), the phase u advances by β = x³/m per step (`step`), and pairing
   positions h apart with ‖hβ‖ ∈ [2/5, 3/5] gives a mean ≥ 239/1000 (`opposite`, `choose_step`, `pair_average`).
   This is where t₀ ≥ 20 enters (`cube_distance`). After the tent average over k: **more than 59/10000**
   (`projected_mean`).
4. **The other frequencies** (`Tail`, `Cost`, `Upper`). For m ∤ h the quadratic coefficient h·x³/m has reduced
   denominator r_h = m/gcd(h, m) (x a unit), and Lemma C bounds the tent average by ρ_T(r_h) (`lemmaC`,
   `term_bound`). No kernel value is ever evaluated. Instead: translating G by P·d·j loses at most 61j/m
   (`translate`), which bounds the W-mass on {h : m‖dh/m‖ ≥ B} by 61/B (`tail`); and r_h·‖dh/m‖ ≥ 1
   (`denominator`). So frequencies that carry weight have large denominators. Summed at the squares from 18²
   on: **less than 59/10000** (`off_row`, `spectral_cost`).
5. **Comparison** (`Compare`). The tent average of G(V(k)) is 0; row minus rest is positive. Contradiction.

### 1.2 The four estimates that carry it

| estimate | Lean | constants wired in |
|---|---|---|
| exact projection onto the row, positivity | `project`, `W_nonneg`, `G_nn` | none (general N, L, K, A, any m ∣ N) |
| pairing lower bound on the row | `opposite`, `multiple`, `choose_step`, `pair_average`, `gap` | 16·10⁶, 20, 239/1000, 59/10000 |
| translation ⟹ spectral tail | `translate`, `TranslationBound`, `tail`, `total_extra` | 61 (= 41 + 2·10), 18, 61/17 |
| Lemma C at the reduced denominator | `lemmaC`, `reduce`, `denominator`, `price`, `off_row` | 5001/10⁶, 1/4000, 59/10000 |

### 1.3 Where the two margins come from

Both sides are compared with 59/10000 (`round5/method_room.out`, exact):

- **Upper side:** 5001/10⁶ + 61/(17·4000) = 100267/17,000,000; margin **33/17,000,000 = 1.94·10⁻⁶**.
  5001/10⁶ covers max(√m/T, 18/√m + 1/(4√T)) at m = 16·10⁶ (√m/T = 4000/799,996 is the larger: the regime
  r ≥ T); 61/(17·4000) is the tail sum Σ_j 61/(18 + j)² ≤ 61/17 (telescoped), divided by √m ≥ 4000.
- **Lower side:** (239/1000)·L/m, least at m = 16,000,039: 47799761/8000019500; margin **7.50·10⁻⁵**.
  239/1000 is (1 − 0.401)(2/5 − 1/m); 0.401 is h/T for h ≤ (2/5)·m/t₀ + 1 at t₀ = 20.

### 1.4 The room of the method

The same skeleton with (M, d_max, τ) free (L = ⌊m/ℓ⌋ − 2, ℓ = max(40, 4d_max); best first square j₀):
least M at which it closes (`method_room.out`, table 2):

| d_max \ τ | 9 | 16 | 20 | 21 | ≥ 40 |
|---|---:|---:|---:|---:|---:|
| 5 | 4.25·10⁸ | 2.10·10⁷ | 1.46·10⁷ | 1.37·10⁷ | 9.32·10⁶ |
| 10 | 4.46·10⁸ | 2.20·10⁷ | **1.53·10⁷** | 1.44·10⁷ | 9.78·10⁶ |
| 50 | 2.74·10¹⁰ | 1.35·10⁹ | 9.40·10⁸ | 8.83·10⁸ | 6.02·10⁸ |
| 1000 | 2.00·10¹⁴ | 9.87·10¹² | 6.85·10¹² | 6.44·10¹² | 4.39·10¹² |

- At the proved point (10, 20) the method closes from 1.53·10⁷: 4 % of room in m below 16·10⁶. The statement
  proved is at the limit of the method.
- τ ≥ 9 is structural (the pairing needs 1 − 8.02/τ > 0).
- At 10⁹ the skeleton reaches |d| ≤ 51; at 9·10¹², |d| ≤ 1050; at 10¹⁶, |d| ≤ 11,400 (table 3).
- **Loss against the sharp written proof of the same statement** (|d| ≤ 5, t₀ ≥ 21): the written ledger first
  fails near 8.72·10⁶ (C12.65 (a), referee A); the finite skeleton closes from 1.37·10⁷. Factor **1.57 in m**,
  1.25 in cost. This is the price of never evaluating a kernel.

### 1.5 What is general and what is special

**General, callable as they are:** `Kernel` (`G`, `W`, `fourier`, `project`), `Physical` without `translate`
(`inner_dist`, `inner_lead`, `G_lower`, `G_zero`, `B_total`), `Tail.box`, `Pairing.opposite`, `multiple`,
`Compare.opposite_row`, `exchange`, all of `Address`/`Labels`/`Windows`/`Arc` (any x, any g), `lemmaC` (any r, T),
`red`/`reduce`/`red_dvd`. **General in shape but with constants wired in** (a copy with parameters is a
half-leg): `TranslationBound`/`tail` (61), `extra`/`root_cost`/`total_extra` (18), `price`, `off_row`,
`choose_step`, `pair_average`, `gap`, `compare`.

**Special to small squares, three things:**

- (S1) *One progression.* `square_mod`, `flat`, `block` need an integer d ≡ x² (mod m) with 2L|d| ≤ m/2: the
  labels along consecutive addresses form an exact progression modulo b with a fixed floor. (`block` does not
  need x to be a unit.) For a general digit the labels along the window are a two-dimensional pattern: the
  lattice {(q, d) : d ≡ q·x² mod m} of address steps q and label steps d has, generically, no vector better
  than q ≈ √(m/10), |d| ≈ √(10m). A progression along it has L ≤ m/(40q) ≈ 0.08·√m terms, so the row carries
  at most 0.24·L/m ≈ 0.02/√m, against an error of at least √m/T = 20/√m.
- (S2) *One row.* `denominator` needs gcd(x, m) = 1: then the only frequencies without quadratic cancellation
  are the multiples of m. For a non-unit the row is h ≡ 0 (mod m/gcd(m, x³)); `project` still gives it exactly,
  as the test function of the cube phase modulo gcd(m, x³), but there the tent covers 1/gcd of the circle
  and `pair_average` (which needs "≥ 1 − 2‖u‖") has no analogue: for a class digit Q·x³ = g·m·A + τ the phase
  sits on Q points and drifts by τ/(Qm) per step, and the row's lower bound is 0. That is not a defect of the
  method: it is the reason the eleven classes exist.
- (S3) *A drift.* `cube_distance` needs t₀ ≥ 20. The digits x ≡ Z (mod m/H) (rational shifts, `c12_65b`) have
  further rows h ≡ 0 (mod m/H) with small denominators and full weight; there the problem is arithmetic
  modulo H (the certificate), not analytic.

### 1.6 Engine statements a prover can call today

All `#check`ed in `F12S/sketch/Engines5.lean` (exit 0); exact statements in `round5/Engines5.out` (373 lines).

| group | names (namespace `Lumen.FiniteSquare` unless given) |
|---|---|
| windows of a long end | `Lumen.Address.long`, `.high`, `.low`, `.square_high`, `.square_low`, `Window.period`, `Window.ten`, `square_period`, `cube_eq`, `square_eq`, `lemmaA`, `corollaryA`, `lift`, `Window.forbidden` |
| a progression of labels | `digit_mod`, `square_mod`, `flat`, `block` |
| the cyclic test | `G`, `W`, `W_nonneg`, `fourier`, `project`, `G_zero`, `G_nn`, `G_lower`, `inner_dist`, `inner_lead`, `B_total`, `translate`, `full_mass` |
| the row | `opposite`, `multiple`, `choose_step`, `pair_average`, `projected`, `projected_mean`, `gap` |
| the other frequencies | `TranslationBound`, `box`, `tail`, `extra`, `root_cost`, `total_extra`, `price`, `off_row`, `denominator`, `spectrum`, `spectral_cost`; `Lumen.Fejer.tent`, `tent_identity`, `rho`, `rho_le`, `lemmaC`; `Lumen.Projection.red`, `reduce`, `red_dvd`, `reduced_phase`; `WeylTop.linear_sum_bound`; `F12.sum_ee_full_period` |
| comparison and grid | `opposite_row`, `term_bound`, `exchange`, `compare`, `grid_eq`, `poly_eq`, `step`, `cube_distance`, `hit`, `miss`, `normalized`, `small_square` |
| class-conditional, every m > 16,000,000 | `F12S.C57.c12_57_holds`, `F12S.Next.C56.c12_56_holds`, `F12S.C70.c12_70_holds`, `F12S.C70.not_long_of_window`; from 1.02·10¹⁰: `F12S.C43.c12_43L0_holds` |
| wall exclusions, general in (g, Q, u, D, N₀) | `F12S.C43.excl_I`, `excl_H`, `excl_both`, `excl_IV_odd_gen`, `excl_IV_even_gen` |

The last group matters for Parts 2 and 3. Each lemma says: if Q·x³ = g·m·A ± g·u and m = g·D·N₀ with N₀ coprime
to 2u (or to u), N₀ ≥ 2(4u + 3)² (or 2(2u + 3)²) and N₀ plus a multiple of Q·D below 49m/500, then x has no long
end. They are stated for every (g, Q, u), not only for the classes.

## Part 2. The twelve fields

### 2.1 Three yardsticks (measured)

- **Loss of the finite method:** factor 1.57 in m in its most favourable case (§1.4).
- **Lean lines per word of written proof,** from the four contributed formalisations of today: XII15 §2
  1,543 words → 493 lines; §3 287 → 345; §4 385 → 354; `finite-square` 804 → 1,111. Overall 0.76 lines per
  word (range 0.3 to 1.4), so **about one leg (300 to 900 lines) per 800 words**. Leg estimates below are
  words of the field's own text plus the cited texts that are not in Lean, divided by 800. They do not include
  the evaluator of Part 4.
- **Room of each written ledger at the field's threshold** (from the referees' reports; "fails at" is where the
  recomputed ledger first fails with the same parameters):

| field | threshold | tightest line (cost/margin) | fails at | room in m |
|---|---|---|---|---:|
| `c12_55f` | 9·10¹² | 7,289 / 120,750 = 0.06 | not recorded | large |
| `c12_55s` | i ≥ 41 | 67,473 / 70,000 = 0.964 | — | small |
| `c12_45` | 10¹⁶ | 0.989 (units), 0.927 (g = 4 row) | — | small |
| `c12_39` | i ≥ 58 | 0.975 (.4876 against .5) | — | small |
| `c12_62` | 10⁹ | 0.984 | 6.25·10⁸ | 1.6 |
| `c12_63i` | 10⁹ | 0.903, 0.919 | 8.64·10⁸ | 1.16 |
| `c12_64` | 16·10⁶ | 0.975 | 13.69·10⁶ to 14.1·10⁶ | 1.13 to 1.17 |
| `c12_67` | 16·10⁶ | margin 8.5·10⁻⁴ | 12.4·10⁶ to 12.5·10⁶ | 1.28 |
| `c12_68` | 16·10⁶ | margin 15.6 ppm | 14.5·10⁶ | 1.10 |
| `c12_69` | 16·10⁶ | margin 2.7·10⁻³ | 14·10⁶ to 15·10⁶ | 1.07 to 1.14 |
| `c12_32` | P ≥ 4·10⁶ | 0.995 (.4974 against .5) | — | small |
| `c12_34` | P ≥ 2·10⁶ | 99³ + 6³·69² = 1,998,675 < P | P = 1,998,675 | 1.001 |

Only `c12_55f` has clear room for a method that loses a factor 1.57 (`c12_62` has 1.6 on paper, and its test is
two-dimensional). It is the field the contributor chose.

### 2.2 Findings about the list itself

**(a) `c12_55f` is not needed.** `F12S.C55.class_digit` uses it for the class (4; 2; 16). `c12_57_holds` gives two
equal cube labels in every window of 49m/500 for that class at every m > 16,000,000 outside m = 4P, 8P, 2^i,
3·2^i, and each of those bases is closed above 9·10¹² by a row that is already a field (`c12_32`, `c12_34`;
m₆ = 1 by the smooth rows). The same holds for the other leaves, so the level above 9·10¹² needs none of
`c12_55f`, `c12_43L0`, `c12_55n`. When C12.55 was recorded (pull request 76) C12.57 (pull request 80) did not
exist; the Lean level followed the record. Blueprint B0.

**(b) What is left of `c12_55f` itself** (`c12_55f_of_shapes`, compiled): only m = 4P, 8P, 2^i, 3·2^i. There the
class has at most six digits per base: x = m/2 ± 2 (the only ones at 2^i and 3·2^i), and at 4P, 8P the digits
2y with y a primitive cube root of ±1 modulo P. The contributor should know both facts.

**(c) `c12_62` follows from `c12_64`, `c12_65b` and `c12_65a_holds`** (`f62_of_units`, compiled; it is the argument
of `F12S.unit_not_long`). Dropping the field would be cosmetic: the written proof of C12.65 (b) for m ≥ 10⁹ is
"by C12.62". The honest normal form is the opposite one: keep `c12_62` and restrict `c12_65b` to m < 10⁹, the
range of its certificate. Either way no trust changes. I recommend neither now.

**(d) `c12_55s` is used only from i = 44:** `c12_58` gives the whole base for 22 ≤ i ≤ 43. At i ≥ 44 its tightest
row would have cost/margin ≈ 0.57 instead of 0.964 (costs scale like m^(−1/4) and m^(−1/2)).

**(e) The smooth rows.** With the classification from 10⁹ as hypotheses, a row m = 2^i·3^j needs a pair argument
only if some class digit really has a long end there. Whether one does is decided by the general wall lemmas
and by data (`round5/ends_rows.out`, `ends_a.out`, `ends_twelve.out`; exact ends from the package's definitions):

| row | long digits at small moduli (exact) | by engines in the package, m ≥ 10⁹ |
|---|---|---|
| 2^i·3^j, i ≥ 11, j ≥ 3 | the twelve digits ±3 + k·m/6 at (i, j) = (11,4), (12,3), (14,3), (15,3), (16,3): ends ≤ 2^i + 7 | **no long digit at all** (B1) |
| 2^i·3^j, 3 ≤ i ≤ 10 | no long digit at m = 3456, 5832, 6912; the twelve digits at (3,7), (5,6), (8,5): ends ≤ 519 | lemmas fail: N₀ = 2^i < 162 or < 1458 |
| 9·2^i | **x = m − 3**: J = m/9 − 2, K = m/9 + 3 (i = 7, 8, 9) | a pair argument is necessary |
| 3^e | x = 2m/3 ± 3: J = m/9 + 1 (e = 7, 8) | a pair argument is necessary |
| 2^e | none (e = 10 … 13) | left: x = 2 and the (4; 2; 16) digits m/2 ± 2 |
| 4·3^j | none (j = 5, 6, 7) | lemmas fail: N₀ = 4 |

### 2.3 The fields one by one

Statements: `F12S/conj12s/F12S/Remaining7.lean` at the line given (sha256 of the file `6689c9f2…`).

**`c12_55f`** (line 99; C12.55 §5.2 with C12.47). *Written:* a two-dimensional step at the bar 1/10 (zero mode
120,750 against cost 7,289, in millionths) forces the line ±(1, −1) and r ≤ 21, hence x = 2(hP + ε) with
m = 4RP, R ≤ 21 odd; for R = 3 or R ≥ 9 two cubes m/(2R) apart collide after a sweep of √m steps; R = 5 is
impossible; for R = 1, 7 a square–cube match from an interval table (16 and 9,408 residue triples) and the
same sweep. *Finite method:* the contributor's claim; not designed here. *Our route:* bypass B0, one leg.

**`c12_55s`** (line 104; C12.55 §5.3 with C12.49). *Written:* a statement about pairs. Extraction at the bar
.085 (XII15 Proposition 1 with other parameters), a second pass on progressions (Proposition 2) giving
x³ ≡ ±49 (mod 7m) and an end < .115m; then the partner's square against the long run's cube ("cross" rows);
if both digits have g = 7 then a + c = m and the first middle segment of n³ (XII8 Lemma 3) has coefficient
±245. Seven ledger rows. *Finite method:* no; (S1) fails, and the proof uses objects the package does not have
(digits of another run, a middle segment, bars below m/10). *New in Lean:* XII15 §§5–8 (Lemmas E, F, H,
Propositions 1, 2) for a cube from another digit; `divisor-ranks` §1; XII8 Lemmas 1, 3. *Numerics:* seven rows
of 4,096-term coefficient sums with block maxima. *Legs:* about 12, plus the evaluator.

**`c12_45`** (line 96; C12.45). *Written:* everything at the bar .0888 (just below 1/5 − 1/9): units by the
minorant and median split of XII5 Lemmas 2–9 (3.51·.128 + 45.1·.001 < 1/2); non-units by two passes of XII15
(three first-pass rows, nine rectangles); reflections (XII16 Corollary 5); a finite reduction to five triples;
square–cube matches for three of them (interval table, 6,564 cases, and a sweep); then both runs have g = 9,
a middle segment of n² (XII8 Lemma 2 (c)) aligns the signs and a digit sum modulo 32 or 243 finishes.
*Finite method:* no. *Our route:* B1 gives i ≥ 11 from `c12_62`, `c12_63i` and existing engines, 1 to 2 legs;
3 ≤ i ≤ 10 stays. *Legs for the rest as written:* about 13, plus the evaluator; or the lead L1 of §3.3.

**`c12_39`** (line 94; C12.39). *Written:* bar .0888; reflections at integer and half-integer centres; a table
of rational approximations (XII5 Lemmas 3–8; inequality (5) audited over pairs (q, |t|), q ≤ 143, |t| ≤ 700,
55 pairs kept); a count of square–cube matches for the non-cube ratios (quadratic sums over 2^i); an exact
interval test (1,296 cases); then both digits are odd multiples of 3, two interior cube segments force
A ≡ C (mod 512), and a digit sum contradicts. *Finite method:* no. *By engines:* no: m − 3 has long ends (§2.2 (e)),
so the pair argument, with a classification at a bar below m/10, cannot be avoided. *Legs:* about 12, plus the
evaluator.

**`c12_62`** (line 89; C12.62). *Written:* the two-lift test on the full cube window; four rounds of direction
caps; 354 phase cases with the linear phase kept; rational shifts by C12.60, XII15 Lemma T and a progression
for ±2. *Finite method:* no; (S1) fails for a general unit and the ledger has 1.6 of room. *In Lean today:*
derivable, §2.2 (c). *As written:* about 10 legs, plus the evaluator (354 cases).

**`c12_63i`** (line 91; C12.63 (i)). *Written:* the spaced-lift test; a short direction on the full window, a
narrow projection, progressions, two last rows at g = 4; 19,720 bridge combinations and a grid of 2,826 triples.
*Finite method:* no; (S2). *Another route:* see L3. *As written:* about 8 legs, plus the evaluator.

**`c12_64`** (line 43; C12.64). *Written:* the two-lift test with the best row weight under a spacing
constraint (an integer dynamic program), 865 phase cases. *Finite method:* no; ratio 0.975. *Legs:* about 7,
plus the evaluator (the largest per-case sums: k ≤ 24, |j| ≤ 80).

**`c12_67`** (line 60; C12.67, with the proof of C12.66 inside). *Written:* budget off the exceptional line,
cost of one alias, one large term per block, the line sum; 2,666 triples; a separate diagonal. *Finite method:*
no; this is the statement "the row's lower bound fails only near a rational A/Q", i.e. (S2) itself, at a
threshold with 1.28 of room. *Legs:* about 7, plus the evaluator.

**`c12_68`** (line 65; C12.68). *Written:* the margin of C12.66 recomputed with another origin bound, the
elimination F ∣ L³t² + g·n³Q², five groups, 43,456 inputs. *Legs:* about 5 after the layer of `c12_67`, plus the
evaluator (the largest ledger).

**`c12_69`** (line 71; C12.69). *Written:* 199 analytic rows and an exact certificate of 6,416 cases (integers,
interval bisection; kernel-sized). *Legs:* about 5 after the same layer, plus the evaluator for the 199 rows.
*Another route:* L3.

**`c12_32`** (line 33; C12.32 on C12.29). *Written:* a statement about pairs at 4P; XII5 Fourier masses with
closed forms (sin², sin weights; a parity split of the aliases), cases I and II, arcs. Its numbers are a few
dozen explicit inequalities in π and sines, the smallest numerical content of the twelve; its analytic layer
(XII5, 5,709 words; `cofactor-four`, 2,885) is the largest not in Lean. *Legs:* about 12.

**`c12_34`** (line 35; C12.34 on C12.30, `eight-24`). *Written:* pairs at 8P, both ends and both middle
segments, a perturbed triangular weight; binding inequality 99³ + 6³·69² < P. *Legs:* about 19.

### 2.4 Ranking

| rank | field | route | legs |
|---:|---|---|---|
| 1 | `c12_55f` | bypass by C12.57, C12.56 (Lean) and rows: B0, compiled without `sorry` | 1 + audit |
| 2 | `c12_45` | i ≥ 11 by the general wall lemmas: B1, compiled, 14 leaves; i ≤ 10 stays | 1–2 + audit |
| 3 | `c12_62` | follows from `c12_64`, `c12_65b` (cosmetic; not recommended) | < 1 |
| 4 | `c12_69` | written: layer + evaluator; or walls for the table (L3) | ≈ 5 + evaluator |
| 5 | `c12_64` | written: layer + evaluator | ≈ 7 + evaluator |
| 6 | `c12_67` | written: layer + evaluator | ≈ 7 + evaluator |
| 7 | `c12_68` | written: after `c12_67`; largest ledger | ≈ 5 + evaluator |
| 8 | `c12_63i` | written; or L3 | ≈ 8 + evaluator |
| 9 | `c12_55s` | written: pairs, cross tests, middle segment | ≈ 12 + evaluator |
| 10 | `c12_39` | written: pairs (necessary) | ≈ 12 + evaluator |
| 11 | `c12_32` | written: XII5 layer, few numbers | ≈ 12 |
| 12 | `c12_34` | written: XII5, XII8 layers | ≈ 19 |

Ranks 4 to 12 share layers (XII15 §§5–8 and the two-lift / spaced-lift tests for 4 to 8; XII5 and XII8 for 9
to 12), so the sum is less than the column suggests, but no single one is within eight legs.

### 2.5 Defects

None found in the mathematics read in full. I did not recompute any ledger. Two facts about the records, not
about the proofs: C12.55 §5.2 is superfluous since C12.57 (§2.2 (a)); and the sentence "this row admits
genuine long ends" of `nine-dyadic` is confirmed at the bar m/10 by the digit m − 3 (§2.2 (e)), which the
package's table `TabL` allows and no engine excludes.

## Part 3. Blueprints

### 3.0 No field yields to the finite method within eight legs

Reasons per field are in §2.3; the two that apply to all are (S1)/(S2) of §1.5 and the room column of §2.1.
The two blueprints below use no Fourier analysis at all. They are independent of each other.

### 3.1 B0: `conj12` without `c12_55f` (sketch `F12S/sketch/NoC55f.lean`, complete)

**Route.** For m ≥ 9·10¹², admissible, m₆ ≠ 1, and a long digit x in one of the eleven classes:

- one of the six classes of C12.57: if m is not an exception shape, `c12_57_holds` and `not_long_of_window`
  contradict the long end; the exception shapes are 3P, 4P, 8P (rows `c12_16` with `c12_15E`, `c12_32`,
  `c12_34`), 2^i and 3·2^i (m₆ = 1, excluded), 7·2^i (the pair hypothesis `c12_55s`, taken before);
- one of the four classes with g = 9: if m/9 is composite with a prime factor other than 2 and 3,
  `c12_56_holds`; otherwise m = 9P (row `c12_13`) or m is 2·3-smooth (m₆ = 1, excluded);
- (9; 3; 27) is empty (`nine_three_empty`).

No constant and no margin: only the existing lemmas of `F12S.Next` and `F12S.C55`.

**Statements (all proved in the sketch).**

| name | statement |
|---|---|
| `smooth_rows'` | `smooth_rows` with `c12_39`, `c12_45` explicit instead of `In55` |
| `class_digit'` | a long class digit at m ≥ 9·10¹², m₆ ≠ 1, not (g = 7 at 7·2^i) ⟹ `NoTwoRun (m + 1)`; from `Rows` only |
| `c12_55_holds'` | `Rows → In59 → F62 → F63i → F39 → F45 → F55s → ∀ m, 9 * 10 ^ 12 ≤ m → NoTwoRun (m + 1)`: the type of the field `c12_55` |
| `Remaining8` | the 25 fields of `Remaining7` other than `c12_55f`, verbatim (generated from `Remaining7.lean`) |
| `Remaining8.toRemaining3` | 22 projections, `c12_65a := c12_65a_holds`, `c12_55 := c12_55_holds' …` |
| `conj12_of_remaining8` | `Remaining8 → Niceness.conj12` |
| `remaining8_of_remaining7` | every field of `Remaining8` is a field of `Remaining7` (nothing added) |
| `c12_55f_of_shapes` | the field `c12_55f` from its restriction to 4P, 8P, 2^i, 3·2^i |
| `f62_of_units` | the type of `c12_62` from the fields `c12_64`, `c12_65b` |

**Files and owners** (one leg, one prover, then one auditor):

- `F12S/C55/Assembly2.lean` (new): `F39`, `F45`, `F55s`, `smooth_rows'`, `class_digit'`, `c12_55_holds'`; imports
  `F12S.C55.Assembly`, `F12S.Next.C56`, `F12S.C57.Final`.
- `F12S/Remaining8.lean` (new, generated like `int-tools/gen_remaining7.py`): the structure and the four
  theorems. `CheckAll.lean`, `build-all.sh`, the README generator: two lines each.

**Frozen:** every audited file; `Remaining7` and its theorem stay. `Remaining8` goes to `Remaining3` directly,
not through `Remaining7` (a field cannot be rebuilt from a bypass).

**What the README must then say.** 25 hypotheses; `c12_55f` is not proved, it is not used; C12.55 §5.2 (with
C12.47), C12.43 L₀/L′ and C12.55 §5.1 are no longer inputs of the main theorem (the last two stay proved).
The label of `c12_55_holds'`: C12.55's statement from C12.56 and C12.57 (Lean) and the rows.

**Audit focus.** (1) `Remaining8` is `Remaining7` minus exactly one field (`remaining8_of_remaining7`); (2) the
type of `c12_55_holds'` against the field `c12_55` of `Remaining3`; (3) no use of `In55`; (4) the wording
"not needed" against "proved".

**Kill criteria.** None technical: it compiles. The decision is editorial (whether to carry a 25-field theorem
beside the 26-field one while the contributor works on the field).

### 3.2 B1: the smooth rows from i = 11 (sketch `F12S/sketch/SmoothBig.lean`, 14 leaves open)

**Target.** `smooth_big : In59 → F62 → F63i → ∀ i j, 11 ≤ i → 3 ≤ j → 10 ^ 9 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)`,
and from it, with exactly the fields' types:

- `c12_45_holds'`: the field `c12_45` from its restriction to 3 ≤ i ≤ 10 (eight one-parameter families);
- `c12_46_holds'`: the field `c12_46` from its restriction to (i ≤ 10 or m < 10⁹): 194 of its 591 bases
  (`smooth_leaves.out`).

**Route.** Let m = 2^i·3^j ≥ 10⁹, i ≥ 11, j ≥ 3 (admissible). A nice two-run number gives a long digit x,
1 ≤ x < m (`long_digit`, `long_digit_range`). x is not a unit (`c12_62`). So x is in one of the eleven classes
(`c12_63i`):

| class | excluded by | with | needs |
|---|---|---|---|
| the six of C12.57 | `c12_57_holds` | m is none of 3P, 3·2^k, 4P, 8P, 2^k, 7·2^k (S2) | j ≥ 2 |
| (9; 1; 27) | `excl_H`, u = 3 | D = 3^(j−2), N₀ = 2^i | 162 ≤ 2^i: i ≥ 8 |
| (9; 1; 54) | `excl_IV_even_gen` / `excl_IV_odd_gen`, u = 6 | D = 3^(j−2), N₁ = 2^(i−2) | 450, 1458 ≤ 2^i: i ≥ 11 |
| (9; 2; 27) | empty: 2x³ = 9mA ± 27 with m even (S8) | — | i ≥ 1 |
| (9; 2; 54), A odd | `excl_IV_odd_gen`, u = 6, Q = 2 | D = 3^(j−2), N₁ = 2^(i−2) | 1458 ≤ 2^i: i ≥ 11 |
| (9; 3; 27) | empty (`nine_three_empty`) | — | 9 ∣ m |

No pair argument, no bar below m/10, no new engine. (The class (9; 1; 54) is in fact empty for even m; the wall
lemma is used because it is already there.)

**Constants and margins** (`round5/smooth_leaves.py`, exact integers, grid 8 or 11 ≤ i < 160, 3 ≤ j < 160):

| leaf | inequality | worst lhs / rhs | at |
|---|---|---:|---|
| `size162` | 2(2·3 + 3)² = 162 ≤ 2^i | 162/256 | i = 8 |
| `size1458` | 2(4·6 + 3)² = 1458 ≤ 4·2^(i−2) | 1458/2048 | i = 11 |
| `size450` | 2(2·6 + 3)² = 450 ≤ 4·2^(i−2) | 450/2048 | i = 11 |
| `winH` | 500(2^i + 21·3^(j−2) + 1) < 49m | 0.4724 | i = 8, j = 3 |
| `winIVo`, Q = 1 | 500(2^(i−2) + 150·3^(j−2) + 1) < 49m | 0.1777 | i = 11, j = 3 |
| `winIVo`, Q = 2 | 500(2^(i−2) + 300·3^(j−2) + 1) < 49m | 0.2607 | i = 11, j = 3 |
| `winIVe` | 500(2·2^(i−2) + 39·3^(j−2) + 1) < 49m | 0.2107 | i = 11, j = 3 |

With a = 2^i (or 2^(i−2)), c = 3^(j−2), m = 9ac (or 36ac), each difference 49m − lhs has the form
a(αc − β) − γc − 500 with αc > β and αa > γ at the corner, so it increases in a and in c: the corner is the worst case.
The threshold i ≥ 11 comes from 1458 ≤ 2^i alone (`size1458` fails at i = 10).

**Open lemmas** (14 declarations in 9 groups; exact statements in the sketch; all elementary):

| # | name | content | est. lines |
|---|---|---|---:|
| S1 | `adm_smooth` | m = 2^i·3^j, i ≥ 2 ⟹ `Adm m` | 15 |
| S2 | `not_exc57_smooth` | m = 2^i·3^j > 16·10⁶, j ≥ 2 ⟹ `¬ Exc57 g Q T m` (six shapes; a prime P ∣ m is 2 or 3) | 60 |
| S3 | `split9` | m = 9·3^(j−2)·2^i | 6 |
| S4 | `split94` | m = 9·3^(j−2)·(4·2^(i−2)) | 8 |
| S5 | `size162`, `size1458`, `size450` | the three sizes | 15 |
| S6 | `winH`, `winIVo`, `winIVe` | the four windows (monotone in 2^i, 3^(j−2)) | 60 |
| S7 | `cop23`, `odd3` | gcd(2^i, 3) = 1; 3^k odd | 8 |
| S8 | `cls_2_27` | 2x³ = 9mA + τ, 2 ∣ m, |τ| = 27 ⟹ False | 10 |
| S9 | `odd_of_gcd` | gcd(A, 2) = 1 ⟹ A % 2 = 1 | 6 |

Proved in the sketch: `tau27`, `tau54`, `cls_1_27`, `cls_1_54`, `cls_2_54` (the engine calls typecheck),
`smooth_big`, `c12_45_holds'`, `c12_46_holds'`. About 190 lines to write: one leg.

**Files and owners.** `F12S/Smooth/Leaves.lean` (S1–S9), `F12S/Smooth/Big.lean` (the rest of the sketch), one
prover each or one for both; then the integrator: `Remaining9`, in which `c12_45` and `c12_46` are replaced by
their restrictions (two new, weaker fields with new doc comments), and `remaining8_of_remaining9`.

**Frozen:** the statement of `smooth_big` and the two primed theorems; the engines; every audited file.

**Audit focus.** (1) the two restricted fields follow from the old ones in one line each (the hypotheses only
get weaker), and `Remaining8` follows from `Remaining9` by the two primed theorems; (2) the class table above against `ElevenT` and `eleven_split`: four g = 9 classes, none
forgotten; (3) u and the sign: τ = e·9·u with u = 3, 6; (4) the use of `Int.gcd A 2 = 1` only for (9; 2; 54).

**Kill criteria.** If a leaf is false, the script is wrong: report the leaf with numbers. If an engine call
needs a hypothesis in another form, state the form; the statements of the three results do not change.

**What it buys.** The written proof C12.45 is then needed for eight values of i instead of all i ≥ 3, and the
computation C12.46 for 194 bases instead of 591. It does not remove a field.

### 3.3 Not blueprints: three leads for the next design

- **L1, small N₀.** The twelve digits x = ±3 + k·m/6 at m = 2^i·3^j, 2 ≤ i ≤ 10, have x² ≡ 9 (mod m) and
  ends of at most 519 in the data (three moduli with i ≤ 10). Where the first repeat was located
  (`first_collision.out`, three other moduli) it is a cube–cube repeat 1 to 96 positions apart: walls, here
  with N₀ = 2^i below the size the lemmas ask (162, 1458). An engine for "many
  small walls" would finish `c12_45`, the part of `c12_46` above 10⁹, and the written part of `c12_38` (4·3^j).
  The finite method does not help here: for a class digit the row's lower bound is 0 (S2).
- **L2, the row 2^e.** At m = 2^e the long non-unit digits are among 2, m − 2, m/2 ± 2. `excl_IV_odd_gen`
  (D = 1, N₁ = m/16, u = 2, A odd; hypotheses checked by hand, not compiled) excludes m − 2; x = 2 collides at
  once (square address 2 and cube position 2 both have label 8); m/2 ± 2 are the (4; 2; 16) digits, i.e.
  `c12_55f` at the shape 2^i. So if the contributor proves `c12_55f`, the written part of `c12_37` follows from
  e = 44 on. That is a use for their field that the bypass does not take away.
- **L3, walls for the table of C12.68.** `wall_probe.py` tests the literal hypotheses of the five general
  lemmas for the 161 triples of the table that are neither classes nor residuals. Not covered and without a
  row, per 100 tested (m, triple, parity): 2.6 at m ≈ 16·10⁶, 0.91 at 10⁸, 0.34 at 10⁹, 0.18 at 10¹⁰
  (20,000 to 30,000 consecutive m at the first three, 6,000 at the last). What
  is left: m = 7P with Q even (no row among the fields; C12.33 is recorded), balanced m = 8pq below about
  10¹⁰, and heavy smooth shapes. A bypass of `c12_69` and `c12_63i` by walls would need those three families
  treated; at least 15 legs, not designed here.

## Part 4. What still needs certified numerics

Every field of ranks 4 to 10 needs it; `c12_32`, `c12_34` need a small version (item 2 only). `native_decide` is
excluded by the package's rules, so the evaluator is either a proved checker run by the kernel (`decide`, with
GMP-backed `Nat`) or a tactic that produces proof terms.

**Functions to enclose, all at rational arguments, outward rounding:**

1. π to 15 digits or more (the ledgers use Machin's formula with alternating partial sums).
2. |sin πq| above and below (reduction to [0, 1/2], Taylor of degree 17), and from it sinc(y) = sin(πy)/(πy),
   H(ξ) = a·sinc²(aξ) with a = 1/2 − 1/M, Y_l = (1 − sinc(2al))/(π²al²), the trapezoid coefficients
   |sin(πwj)·sin(πhj)|/(π²hj²), and D_T(z) = (sin(πTz)/(T·sin(πz)))².
3. Square, fourth, sixth and eighth roots of rationals, both directions.

**Sums and tails:** coefficient sums through 4,096 (some 8,192) terms with explicit tail bounds
(2/(π²h·4096), 4/(π²h·64), integrals of k^(−3), k^(−3/2)); block maxima over blocks of 16, 32, 64, 80; sums
weighted by √gcd(k, r); maxima over residues modulo r of sums of ≤ 8,192 products.

**Combinatorial parts:** an integer dynamic program (the row weight of `unit-list` §2); exact integer
certificates (`progression-grid` §5: 6,416 cases, 11,273 to 15,070 leaves; the interval tables of
`smooth-interior` §4.2, 6,564 cases, and `nine-dyadic` §5, 1,296): these are `decide`-sized and need no analysis.

**Rows, by field** (counts from the texts and the referees' reports; for the proofs read only in part the
row sizes are indicative):

| field | rows | size of one row |
|---|---|---|
| `c12_55s` | 7 | two 4,096-term sums, block maxima |
| `c12_45` | 3 + 9 rectangles | two 4,096-term sums |
| `c12_39` | pairs (q, \|t\|), q ≤ 143, \|t\| ≤ 700, stop at first failure | a sum over j < 2K ≤ 144 of f and sin |
| `c12_62` | 354 + 4 direction rounds + 8 | k ≤ 32, \|j\| ≤ R₀ ≤ 96 |
| `c12_64` | 865 + the dynamic program | k ≤ 24, \|j\| ≤ 80 |
| `c12_63i` | 19,720 + 2,826 | as `c12_62` |
| `c12_67` | 2,666 + 7 margins | line sums; maxima of 8,192 products |
| `c12_68` | 43,456 | as `c12_67` |
| `c12_69` | 199 | as `c12_67` |

**Precision:** the smallest margins are 1.6 % (relative, `c12_62`), 2.5 % (`c12_64`), 1.56·10⁻⁵ (absolute,
`c12_68`); sums have at most 10⁴ terms; a grid of 10⁻¹² per term suffices (the contributed scripts use 10⁻⁹ to
10⁻¹², the third recomputations 10⁻³⁰).

**Order of attack for a later design:** validate on `c12_55s` (7 rows) or `c12_62` (354 cases, of the order of
10⁷ kernel operations by my count: the question whether `decide` is enough is decided there); `c12_68` (43,456 inputs) is
the one that may force a proof-producing tactic. The analytic layers are separate work: the evaluator alone
discharges nothing.

## Rule log

- Lean compiled only on eventeo, in `~/research/f12s-design5/`, one file at a time under `flock ~/research/pr-lean.lock`,
  `nice -n 10`: `Engines5` (final) 16:28:10–16:28:15 UTC, `NoC55f` (final) 16:01:30–16:01:36 UTC, `SmoothBig` (final)
  16:21:23–16:21:28 UTC (times from `date -u` on eventeo in the same calls). No `lake` command was run.
- Scripts that compute ran on eventeo at `nice -n 15`, each call under ten minutes. On ivory: reading, writing,
  and a few file-editing snippets (among them the field list of `Remaining8` copied from `Remaining7.lean`).
- Nothing was written under `/tmp` or `/dev/shm` on ivory; `keep-up.*` was not touched; no `pkill`, no `pgrep -f`.
- No file of `F12S/conj12s/` was changed. Nothing was pushed. Left on eventeo: `~/research/f12s-design5/` (the copied
  build, 72 MB, the three sources, logs, scripts and outputs); nothing running.
