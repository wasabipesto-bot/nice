# F12S, round 8: blueprint for the field `c12_55s` (proof from its text, seven numeric rows), with a zero-kernel preparatory track for `c12_62`, `c12_67`, `c12_68`

Written 2026-12-23 by one designer, alone, from 18:04 UTC (first `date -u` of this assignment) to about 18:40 UTC
(closing `date -u` in the hand-back). It changes no file of the package or of rounds 6 and 7. The package stays a
Lean check of the assembly of conjecture 12, **not a Lean proof of conjecture 12**, while any hypothesis remains.

## The answer in short

1. **Target: `c12_55s`** (C12.55 re-proof §5.3 = divisor-ranks §5.3 with heavy-seven §§1–5 and divisor-ranks §1
   (1)). Of the 18 fields `Remaining13` will have, it is the only one whose kernel cost is measured **in minutes**:
   7 rows at about 74 s each (layer I measured one at 73.5 s), about **0.15 kernel hours**. It reuses round 6's
   progression layer (Lemma H, placement, trapezoids T1–T6, projection T5, `rank_three`, Lemma C, Corollary A).
   Analytic work: **≈ 20 legs** (new: the cross-run windows, XII8 Lemma 3's middle segment, the separate-square
   test with divisor-ranks (1) and the rank-four lemma, Lemma F for the extraction). It is a **proof from the text**,
   not a derivation.
2. **The three cheapest rows of the table:** `c12_55s` 0.15 h, ≈ 20 legs; `c12_62` 1–3 h (354 cases at 25 s
   measured, 8–12 s factored), ≈ 25–30 legs plus C12.60 (`unit-arcs`, not in Lean, not read); `c12_40` ≈ 20 h (5.4 M
   end certificates at 13 ms) plus the XII5 layer. Everything else is ≥ 26 h or beyond the kernel.
3. **Derivations: none found.** Excluded with evidence: whole-base rows 3·2^i, 9·2^i, 3^e (genuine long class digits:
   our probe finds no collision up to ⌈m/10⌉ for m − 3 at 9·2^21 and for a g = 3 class digit at 3·2^25; ternary-ends
   says so for 2m/3 ± 3 at 3^e), so "six fields + no long digit" (the method of `c12_37`, `c12_58`) cannot close them;
   `c12_62` from `c12_64` plus PG-type unit rows at 10⁹ fails for large shifts (probe: μ ≤ 0 from Q ≈ 64 at |Z| = 1,
   Q ≈ 32 at |Z| = 2); `c12_68` from PG rows fails for large Q (S grows like Q) and would need ≈ 42,000 rows; the
   M-parameter trick of round 7 has no second use.
4. **Statements:** track S, 9 (W1, W2, T1, T2, S5–S9) in `F12S/sketch/round8/R8S.lean` on the shared
   `R8SDefs.lean`; track N (optional), 14 in `R8Layer.lean`, `R8NB.lean` on `R8Defs.lean`. **Numeric cases:** 7 rows
   (track S); 7 NB rows (track N, estimated ≈ 35 min kernel, scaled from measured class-sum rates). **All sketch
   files compile** (exit 0, §2.0), `R8Probe` checks `Field55s` against `R.c12_55s`.
5. **Suspected errors in written proofs: none.** Corrections to our own designs: round 7's comparison row for
   `c12_67` (≥ 20 h) is now counted: 1.19·10⁹ `off` terms, ≈ 26–53 h at the measured 160–240 µs per bucketed
   term.

## Part 1. The table and the choice

### 1.1 Measured rates used (and only these)

| quantity | value | source |
|---|---|---|
| bucketed class-sum member (N4) | 160 µs (halved, packed) to 237 µs | `r6-work/NOTES-D.md`: 1.07·10⁵ members 17 s, 2.15·10⁵ members 51 s |
| one full round-6 row (all of N1–N7) | ≈ 32 s summed pieces; 95 s whole file | NOTES-D table; `R6XDM_all.log` |
| coefficient term (two sines) | 0.38 ms (`R6CheckEnc`), ≈ 1.2 ms in a real checker | NOTES-B round 6; coordinator |
| fixed-line retest | 18.5 s | `r7-work/NOTES-B.md` |
| §5 leaf (integer certificate) | 13 ms, 0.9 MB | NOTES-C round 6 |
| one `c12_55s` row (Mathlib-importing probe) | 73.5 s, 12.6 GB | `DESIGN-LAYER-I.md` §3.3 |
| one `c12_62` phase case | 25 s; 8–12 s factored | `DESIGN-LAYER-I.md` §4.1 |
| a Mathlib-importing file | 6.5 GB, 4–5 s | every compile of rounds 6–8 |

### 1.2 All 18 fields of `Remaining13`

"Read" = this round or round 7 read the written proof in full (F), in part (P), not at all (N).

| field | record, written proof (words) | read | layer needed | reuses (rounds 1–7) | numeric cases | kernel hours (measured rates) | legs | kind |
|---|---|---|---|---|---|---:|---:|---|
| **`c12_55s`** | C12.55 §5.3; divisor-ranks §5.3 (≈ 600) + §1 (≈ 1,200), heavy-seven §§1–5 (2,605) | F | separate-square test, rank four, Lemma F, XII8 Lemma 3, cross windows | round 6 T1–T6, B1–B3, `rank_three`, Lemma C, Corollary A, `Window` | **7 rows** | **0.15** | **≈ 20** | proof |
| `c12_62` | C12.62; two-lifts (2,518) + C12.60 unit-arcs + XII15 Lemma T | F (C12.60 N) | two-lift test (tents, aliases at g = 1), sharpened Lemma C (8), C12.60 | round 6 costs after a generic-weight port; track N here | 354 cases + 4 rounds + 8 progression bounds | 1–3 | ≈ 25–30 | proof |
| `c12_40` | C12.40; nine-bridge (2,103) | F | XII5 Lemmas 3–9 minorant, reflections (XII14 §2) | engines of C57/C43 (partly) | 2,717,574 digits, 5,435,148 end certificates | ≈ 20 (19.6 at 13 ms per end) | ≥ 15 | proof |
| `c12_67` | C12.67; phase-box (1,842) + NB (1,723) | F | SL (6)–(7) tents/aliases, generic-weight costs, alias layer (4)–(6), §6 shear test | round 6 D–G after the port; track N | 7 NB rows + 2,666 line cases; `off` 1.19·10⁹ terms | 26–53 (`off` alone) | ≥ 20 | proof |
| `c12_68` | C12.68; box-descent (1,799) + NB | F | as `c12_67` + groups, zero-polynomial sieve | as `c12_67` | 43,456 inputs; `off` ≈ 2.4× `c12_67`'s triples | ≥ 100 | ≥ 25 | proof |
| `c12_64` | C12.64; unit-list (2,532) + TL | F | TL, spacing DP | as `c12_62` | 865 rows + DP ≈ 4·10⁹ steps per pass | ≥ 180 (DP at 160 µs) | ≥ 25 | proof |
| `c12_39` | C12.39; nine-dyadic (3,586) | N | XII5, XII8 pairs | — | (q, t) pairs, q ≤ 143, \|t\| ≤ 700 (layer I) | ≤ 40 (layer I, indicative) | ≥ 12 | proof |
| `c12_41` | C12.41; three-dyadic (5,122) | P (headings, scripts) | XII5, XII8, certifier | — | certifier (two referees' programs) | not derived | ≥ 12 | proof |
| `c12_35` | C12.35; ternary-ends (2,666) + exhaustive e = 16–18 | F | XII5, XII8, reflections, Local.lean | — | all digits of 3^16…3^18 (`finite.cpp`) | ≫ 10³ | — | beyond |
| `c12_32` | C12.32; four-bridge (≈ 1,500) | N | XII5, prime modulus | — | — | not derived | ≥ 12 (round 5) | proof |
| `c12_34` | C12.34; eight-bridge (≈ 3,500) | N | XII5, XII8 | — | — | not derived | ≥ 19 (round 5) | proof |
| `c12_65o` | C12.65 (b) ordinary; unit-residuals (1,955) | F | certificate | — | 68,027,880 rows, 4.66·10⁹ shift bits | ≥ 10⁵ | — | beyond |
| `c12_15E` | C12.15 Thm E | N | — | — | 1.36·10⁸ witnesses | ≈ 4.9·10⁵ (13 ms each) | — | beyond |
| `c12_16` | C12.16 | N | XII13 | — | range A, bridge: millions of bases | ≫ 10³ | — | beyond |
| `c12_13` | C12.13 | N | XII10 | — | bridge run | ≫ 10³ | — | beyond |
| `c12_1`, `c12_9`, `c12_44` | exact runs | N | — | — | every digit of every base to 1.6·10⁷ | ≫ 10⁴ | — | beyond |

### 1.3 Derivations, looked for field by field

- **Whole-base rows by the six-field method** (`c12_37`, `c12_58` were derived so): a nice word forces a digit with
  an end ≥ ⌈m/10⌉; the six fields put it in the eleven classes; if no class digit has a long end, done. At 3·2^i,
  9·2^i and 3^e this fails: class digits with (probably) long ends exist (notes: probes at 9·2^21 and 3·2^25;
  ternary-ends §0 for 3^e). The written proofs then need pair arguments (XII8 middle segments, digit sums). For
  3·2^i the g = 3 class digits are also base-specific roots, so even a short end would need per-base certificates for
  an infinite family. Excluded for `c12_35`, `c12_39`, `c12_40`, `c12_41`.
- **Prime families** (`c12_13`, `c12_16`, `c12_32`, `c12_34`, `c12_15E`): class digits are cube roots mod P, not
  polynomial in P; no finite ledger. Excluded.
- **`c12_62` from `c12_64` + Lean**: `c12_64` reduces a long unit to x² ≡ ±N (Lean `c12_65a`), cube shifts with
  65 ≤ H (Lean `wide`), or the ordinary shifts H ≤ 100 / 64. The last needs C12.65 (b) above 10⁹, which the record
  proves by C12.62 (circular). A non-circular replacement by PG-type rows at 10⁹ (units: g = 1, Q = H/gcd(H, e),
  t = Q|Z|³) fails for large Q (probe). Excluded; the honest narrowing `c12_65o` to m < 10⁹ remains available
  (round 6 §1.5).
- **`c12_68` from `c12_67` + PG rows**: the progression test's S grows like Q; rows fail for Q near 64; and
  ≈ 42,000 inputs would each need a row (≈ 1,100 h). Excluded.
- **Round 7's M-parameter**: used up by `c12_63i`.

### 1.4 What would cut the dearer targets (with the factor)

- `c12_67`: `off` = max over units u mod r of 8,192 terms per triple. (a) sign symmetry u ↔ −u (j runs over both
  signs): × 1/2 → 26 h; (b) a box of 32 instead of 64 with NB's tail recomputed at 32: × 1/4 (margin unverified;
  smallest margin 850 ppm at (4,8),(1,1,4)); (c) exceptional-prime bucketing (only (i, j) with a prime q ∣ r dividing
  i + ju change the gcd from 1): × 2–50 by r (large for prime r, none for r = 210). (a)+(b) ≈ 6.6 h: admissible only
  if the 32-box margins hold, which needs a generator run of NB at I = 32 (not done).
- `c12_40`: 18.4 of its 19.6 h are the six exponents i = 21–26, where the extra alternative (6) admits 425,598
  digits per exponent instead of 5,290. A stronger reflection for i ≤ 26 (or the 3-centre second difference with D
  chosen for d = 9) would cut × 15 → ≈ 1.3 h; not derived here.
- `c12_68`: share `off` across the 43,456 inputs (it does not depend on (Q, t)): the per-input part is the line
  with groups; still ≥ 100 h unless the group charges are tabulated per (g, d, L, N, r) (× ≈ 6).

### 1.5 Choice

`c12_55s`: admissible with a factor ≈ 60 of room (0.15 h of a ≈ 10 h budget), the most reuse of round 6 per new leg
(its second-pass, cross and interior tests ARE round 6's progression test with a different cost bound), and it
removes a field whose support is a long written argument (heavy-seven §§1–5, divisor-ranks §§1, 5.3, XII8 Lemma 3,
XII15 Props 1–2). Track N is offered for idle builders: it has no field of its own and ≈ 35 min of estimated kernel
(NB's 7 rows), and it is the first stage of `c12_62`, `c12_67`, `c12_68`.

## Part 2. The statements

### 2.0 Files and compile results

Under `F12S/sketch/round8/`, compiled on eventeo in `~/research/f12s-design8/` (fresh `cp -a` of `~/research/f12s-r6/`
under the lock, 18:20:23–18:20:50 UTC; `compile.sh` adapted), one file at a time through `compile.sh`.

| file | track | lines | sha256 (16) | compile (UTC, inside the lock) | exit | wall | peak | `sorry` |
|---|---|---:|---|---|---:|---:|---:|---:|
| `R8SDefs.lean` (imports `R6LedgerDefs`, `Windows`) | S | 132 | `4c5ee6fdffc614e1` | 18:28:19–18:28:24 | 0 | 5.2 s | 6,538 MB | 0 |
| `R8S.lean` | S | 131 | `49a4f044e25b0dd6` | 18:29:42–18:29:47 | 0 | 4.7 s | 6,524 MB | 9 |
| `R8Probe.lean` (imports `F12S.Remaining11`) | S | 10 | `395296f37bb939b6` | 18:29:54–18:29:59 | 0 | 4.3 s | 6,576 MB | 0 |
| `R8Defs.lean` (imports `R6LedgerDefs`, `LemmaC`) | N | 165 | `977d96dd7328adbc` | 18:23:08–18:23:13 | 0 | 4.9 s | 6,533 MB | 0 |
| `R8Layer.lean` | N | 148 | `53c0d3a6fe73cb08` | 18:23:30–18:23:35 | 0 | 4.9 s | 6,522 MB | 12 |
| `R8NB.lean` | N | 41 | `6dc01ac8e2244332` | 18:23:50–18:23:55 | 0 | 4.3 s | 6,512 MB | 2 |

One failed compile (R8SDefs, 18:28:01: `open Niceness` missing).

### 2.1 Shared definition files (no leg defines their declarations again)

- `R8SDefs` (track S; builder A copies it first): `Field55s` (verbatim), `CrossWin`, `cubeCoef`, `Fmid`, `M55`, the
  finite upper values `xc uU u1U yy zc CU b0U b1U b2` and `Err` (copied from layer I's `Row55s.lean`, which matches
  `bounds.py` `cost`), `RowErr`, `Row55`, `Row55.OK`, `table55` (the §5.3 table), `lam55`, `Ledger55`.
- `R8Defs` (track N): `sincR`, `Hs`, `Ycoef`, `fejK`, `EvenW`, `wtG`, `axisExG`, `boxExG`, `outExG`, `lineExG`, `fPG`,
  `Branch1`, `INB`, `QNB`, `RowNB` and its predicates, `aNB`, `LedgerNB`.

### 2.2 Track S statements (`R8S.lean`, namespace `F12S.R8.S`)

| id | name | text | reuses | est. lines |
|---|---|---|---|---:|
| W1 | `cross_runs` | heavy-seven §1: high square of `a` vs low cubes of `c`, low square of `c` vs high cubes of `a` | `Next.C0` digit lemmas, `Window.high/low` proofs | 250 |
| W2 | `middle_runs` | heavy-seven §4, XII8 Lemma 3: the middle cube digits are `⌊b{Fmid k/m}⌋`; high square of `a` misses them | `C0` carry lemmas | 400 |
| T1 | `test_sep` | heavy-seven §2 + divisor-ranks §1 (1): vanishing (Corollary A with an external cube) and `w − p ≤ Err` | round 6 T1–T6, B3, `rank_three`, `det_dvd'`, Lemma C, T5 | 700 |
| T2 | `test_extract` | heavy-seven §3 extraction (XII15 Prop. 1, Lemma F (i), (ii)): `(w − p)·λ ≤ Err` | T1, round 6 T1 with w = h (the cutoff is a trapezoid) | 350 |
| S5 | `stage_extract` | relation `QX = 7mA + τ`, `Q ≤ 80`, `0 < \|τ\| ≤ 2800`, `49 ∣ τ` | T2, row 0 | 150 |
| S6 | `stage_pass2` | `7m ∣ x³ ∓ 49`; no end ≥ ⌈.115m⌉ | T1, round 6 `lemmaH`, `placement`, rows 1–4, parity | 300 |
| S7 | `stage_cross` | the other digit has g = 7 | T1, W1, `circuit` (port of heavy-seven `Seven.lean`), row 5 | 250 |
| S8 | `stage_pair` | both g = 7 impossible | T1, W2, row 6 | 250 |
| S9 | `c12_55s_of_ledger` | the field | W1, S5–S8, `Next.c12_0_holds`, `endpoints` | 150 |

### 2.3 Degenerate values tested before freezing (round-6 lessons, the director's note of 17:39)

Listed in each file's header. In short: `ε ∉ {±1}`, `q = 0`, `T = 0`, `E < 8`, `f ≤ 0`, negative trapezoid
parameters, `a = c`, `a ∈ {0, m}`, `c ∈ {0, m}` (the field allows `c = 0`; S9 must dispose of it by `F12S.endpoints`
and C12.0's end bounds before calling W1, which assumes `1 ≤ c < m`), an empty middle segment, `m ∣ X` in W2: each is
either excluded by a hypothesis or makes the conclusion vacuous. `Ledger55 []` is false (`complete` needs seven
rows). Track N: `a ≤ 0`, `a ≥ 1/2` (Poisson needs `2a < 1`), `g = 0`, `θ < 0` at `I = 0` (round 6's `joint` defect:
`hθ` included), negative or odd weights (`EvenW`).

**Statements most likely to need a primed version (say so first if found false):** T1 (the placement of the address
trapezoid in the arc and the role of `A`, `R` are stated through `harc` and `CrossWin` only; heavy-seven §2 also
uses `R·(s/g) ≡ 1 mod N`, which the builder derives from `Lumen.Address.inverse`), W1 (it may need `u + v = ⌈b/5⌉`
from C12.0 as a hypothesis), W2 (XII8 Lemma 3's conditions: k at least four above the preceding exponent, b ≥ 8).

### 2.4 The hand-over chain of `Ledger55` (each hand-over by a field)

1. Field input: a nice word with `7·2^i ≤ 10u`, `gN a = 7` (or the same for `v`, `c`). S9: `c ≠ 0, m` and
   `a ≠ m` by `endpoints` and C12.0; the a-run end reaches ⌈.085m⌉.
2. **row 0** (`complete` hands the row with tag 0 and the table's parameters; `rows_ok` its `OK`) + T2 → S5: the
   relation. 3. **rows 1–4** + T1 → S6: `7m ∣ x³ ∓ 49` and the a-run is < ⌈.115m⌉, so `v > m/5 − .115m − 1 > .085m`.
4. **row 5** + W1 + T1 → S7: `gN c = 7`. 5. S5, S6 for `c`; **row 6** + W2 + T1 → S8: `False`.
The empty instance fails at step 2 (`complete`). Checker of `rows_ok`: a Mathlib-free port of layer I's
`C55sProbe` (`check55`), soundness `rowErr_of_check` (layer I §3.3: 400–500 lines), kernel run `R8SRows` (7 ×
≈ 75 s); `complete`: `decide` on the 7 literals; all by builder F.

### 2.5 Track N (optional, for idle builders)

`R8Layer.lean`: T-group `alias_sum` (SL (7), Poisson for the tent), `Ycoef_bounds`, `Ycoef_hasSum`, `xw_evenW`,
`yw_evenW`; M1 `master_SL` (SL (6) averaged, Lemma C per mode); S1 `spacing_of_not_branch1`, S2 `loss_le`; G1–G4
generic-weight ports of round 6's `split'`, `box_le'`, `out_le`, `line_le` (the round-6 proofs copied with
`|coef …|` replaced by `x`, `y`; their only use of `coef` beyond `EvenW` is in `far_line`/`line_tail`, not ported).
`R8NB.lean`: N1 `nb_row_sound`, N2 `c12_66_of_ledger` (C12.66 from `LedgerNB`, 7 rows at box 64, prime powers to
8,192). Hand-over: `complete` (the seven (g, d) of A9) → `nb_row_sound` → a box direction with `r ≤ cap`. Checker:
port of builder D's `R6Check69` to tent weights and `I = 64` (class sums ≈ 13× a round-6 row: ≈ 220 s per row;
estimated ≈ 35 min for 7 rows, split into files of ≤ 6 GB). No README change: C12.66 is not a field.

## Part 3. The numeric interface (track S)

| ledger field | checker (Boolean) | soundness | kernel run | memory | who |
|---|---|---|---|---|---|
| `rows_ok` | `check55` (Mathlib-free; `sinU`, π, integer roots and fourth roots by certificate, `Finset` maxima as list maxima) | `rowErr_of_check : check55 r = true → r.OK` | 7 files × ≈ 75 s (layer I measured 73.5 s for 'interior') | ≤ 6 GB once Mathlib-free (12.6 GB measured with Mathlib) | F |
| `complete` | `decide` | — | < 1 s | small | F |

Generator: `gen/gen55.py` (ours; from `bounds.py`'s formulas re-implemented, never run): the 7 rows with root and
fourth-root certificates. Kernel total ≈ 9 min plus ≈ 2 min of shared tables (7 distinct (w, h), 7 (p, c) at 4,096
terms × 0.38 ms ≈ 1.6 s each).

## Part 4. Legs for six builders (A–F)

| leg | builder | file(s) | proves | imports | can start | legs |
|---|---|---|---|---|---|---:|
| S0 | A | `R8SDefs` (copy) | — | `R6LedgerDefs`, `Windows` | at once (first action) | 0.1 |
| S1 | A | `R8SCross` | W1 | `R8SDefs`, `Next/C0` | after S0 | 1.5 |
| S2 | B | `R8SVanish` | T1 part 1: the product vanishes on the progression | `R8SDefs`, `R6Zero`, `Address` | after S0 | 1 |
| S3 | C | `R8SRanks` | rank four, the block/central estimates of (1) (generic in the weights) | `R8SDefs`, `R6Costs`, `R6Split` | after S0 | 1.5 |
| S4 | D | `R8SFcut` | Lemma F (i), (ii) | `R8SDefs`, `R6Trap` | after S0 | 1.5 |
| S5 | E | `R8SMiddle` | W2 | `R8SDefs`, `Next/C0` | after S0 | 2 |
| S6 | F | `R8SCheck`, `R8SCheckSound`, `gen/gen55.py`, `R8SRows_k` | checker, soundness, 7 rows, `complete` | `R6Enc`, `R8SDefs` | after S0 | 3 |
| S7 | B | `R8STest` | T1 (from S2, S3, round 6 T5, Lemma C) | S2, S3 | after S2 (S3 as hypothesis, rule 3) | 1.5 |
| S8 | D | `R8SExtract` | T2 | S4, S7 | after S4 (T1 as hypothesis) | 1 |
| S9 | A | `R8SPass` | S5, S6 (`lemmaH`, `placement`, `circuit`, parity) | S7, S8 | after S1 (T1, T2 as hypotheses) | 2 |
| S10 | C | `R8SCrossStage` | S7 | S1, S7 | after S3 (T1 as hypothesis) | 1 |
| S11 | E | `R8SPair` | S8 | S5, S7 | after S5 (T1 as hypothesis) | 1 |
| S12 | B | `R8SFinal` | S9 | all | after S9–S11 | 1 |
| S13 | F | integration: `Remaining14` = `Remaining13` minus `c12_55s` (or `Remaining12` if round 7 is not integrated), `build-all.sh`, README generator | — | S6, S12 | after S12 and rounds 6, 7 integrated | 1 |
| S14 | auditor | rebuild from empty | — | all | after S13 | 1.5 |

**Track S ≈ 21 legs.** No builder waits at the start (S1–S6 need only `R8SDefs`); the middle legs start against
explicit hypotheses (brief rule 3) and drop them when the producing leg is DONE. Critical path S0 → S2 → S7 → S9 →
S12 → S13 → S14 (≈ 8.5 legs). Track N (≈ 10 legs: N1 T-group 1.5, N2 G ports 1.5, N3 `master_SL` 2, N4 S1/S2 1,
N5 NB checker and rows 2.5, N6 `nb_row_sound`/`c12_66_of_ledger` 1.5) goes to whichever builder is idle, never
ahead of a track-S leg.

**Milestones.** M1 (S7, S8): the separate-square test and the extraction proved: progress, nothing for the README.
M2 (S12): `c12_55s_of_ledger` without `sorry`: the field may be **replaced by its numeric ledger** (7 rows) in an
integration, and the README may say "`c12_55s` is replaced by its numeric ledger", never "proved". M3 (S6 + S12 +
S13): the ledger by the kernel, `c12_55s` removed; the README says "built, not audited" until S14, then "proved in
Lean from its written proof (divisor-ranks §5.3, heavy-seven §§1–5)"; the package remains a Lean check of the
assembly, not a Lean proof of conjecture 12.

**Kernel budget:** track S ≈ 0.2 h, track N ≈ 0.6 h (estimate), against ≈ 6 h still owed to round 6 (199 rows at
≤ 95 s ≈ 5.3 h, 15,000 leaves ≈ 3 min) and minutes for round 7.

## Part 5. Risks and defects

**Suspected errors in written proofs: none.** Checked in reading: heavy-seven's λ with 10 for π² is a valid lower
bound (larger π² lowers λ); §5.3's margins equal (w − p)·λ resp. w − p of its table (4765 = .2·.0238…, 44000,
40000, 70000, 30000); "16 ∣ m" at i ≥ 41 gives g ∈ {1, 4, 7}; `M = 9·10¹² ≤ 7·2^41`.

**Risks.** (1) T1 is stated at the level of heavy-seven §2 with the placement of U through `harc` only: the most
likely primed statement. (2) W2 formalises XII8 Lemma 3 (not in Lean, ≈ 400 lines, not read this round). (3) W1 may
need C12.0's `u + v = ⌈b/5⌉`. (4) The checker's soundness is unwritten (layer I §3.3, 2 legs), and its Mathlib-free
port is required for memory. (5) Track N's NB kernel estimate is scaled, not measured. (6) The probes of §1.3 are
advisory (`ends.py` skips the first window positions; "no collision found" is not a proof of a long end), so the
exclusion of the whole-base derivations rests on them and on ternary-ends' own statement.

**Not derived from a measurement:** the leg counts (round 6–7 legs took 6–15 min each); the NB row cost; the
`c12_40` and `c12_67` cuts.

## Rule log

Lean only on eventeo in `~/research/f12s-design8/` (fresh copy under the lock), through its `compile.sh`, 8
compiles 18:21–18:30 UTC (one exit 1, fixed). Python probes on eventeo in `~/research/f12s-design8-probe/` (`nice
-n 10`, one process, ≤ 290 s). On ivory: reading, writing, two text edits and one 1-second count with `python3 -I`.
Nothing under `/tmp` or `/dev/shm` on ivory; `f12s-r6` read and copied only; `keep-up.*` untouched; no `pkill`, no
`pgrep -f`; no contributed script run; nothing pushed; writes only in `F12S/DESIGN-ROUND8.md`, `F12S/sketch/round8/`,
`F12S/design8-work/` and my two eventeo directories.
