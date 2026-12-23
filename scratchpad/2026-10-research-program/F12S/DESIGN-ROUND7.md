# F12S, round 7: blueprint for removing `c12_63i` by derivation from `c12_67`, `c12_68` and the round-6 layer above 10⁹

Written 2026-12-23 by one designer, alone, from 17:12 UTC (first `date -u`) to about 17:50 UTC (the hand-back gives
the closing `date -u`). It changes no file of `F12S/conj12s/` or of the round-6 work. The package is a Lean check of
the assembly of conjecture 12 from hypotheses, **not a Lean proof of conjecture 12**; this round would derive one
more field from others, which stay hypotheses.

## The answer in short

1. **Target: `c12_63i`** (C12.63 (i), `spaced-lifts`, "SL"; m ≥ 10⁹), **derived** in Lean from the fields `c12_67`
   and `c12_68` (recorded for every m ≥ 16·10⁶, no upper bound, and not citing C12.63's conclusion) and from PG
   (C12.69) **extended above 10⁹ with the round-6 layer**: the 199 round-6 rows and 22 retests are valid for every
   m ≥ 16·10⁶ unchanged; PG §5 (the only place that needs m < 10⁹) is replaced above 10⁹ by **6 fixed-line retests
   at M = 10⁹**, and the three residual triples are excluded above 10⁹ by **5 rows at M = 10⁹**. Comparison in
   three lines: the derivation costs **≈ 10 legs and ≈ 12 min of kernel**, nearly all ports of built round-6 files;
   proving any of `c12_67`, `c12_68`, `c12_64`, or `c12_63i` through its own text needs a new analytic layer (tents
   and aliases, two-lift test or the SL tests) of ≥ 15 legs and ≥ 20 h of kernel (≥ 200 h for `c12_68`); what leaves
   the cone here is SL §§2–6 with its 2,826-pair calculation (a 3,199-word written proof).
2. **Statements: 8 for builders** (B0a, B0b, B1–B4, C, D1) plus D2 proved in the sketch. **Numeric cases: 5 rows,
   6 retests, 5 `Resid9` matches, one coverage check over 204 rows.** **Legs: ≈ 10.5** for four builders.
3. **Sketch compiles**: `F12S/sketch/round7/R7Defs.lean` (175 lines, 0 `sorry`), `R7Layer.lean` (98, 6 `sorry`),
   `R7Final.lean` (51, 2 `sorry`), `R7Probe.lean` (20, 0; the field types are verbatim), all exit 0 on eventeo
   against the built round-6 files (§2.0).
4. **Probes (ours, uncertified, eventeo)** say the numeric part holds: all 5 residual rows pass at 10⁹ in our
   generator's exact arithmetic (tightest: (4,4,1,6), 0.6 % on the far-direction test); the 6 retests pass in
   floating point (tightest (4,4,3,6), r = 1: margin .004 on .048). PG §5's certificate does **not** extend to
   λ → 0 (§1.4).
5. **No error found in a written proof.** One correction to round 6's design: its §4.2 sentence "the layer after M1
   is already reusable for `c12_67`, `c12_68`, `c12_63i`" is only partly true (§1.3).

## Part 1. The target

### 1.1 Criterion and the comparison

Criterion (from the assignment): reuse of round 6 per leg of new work, and the reduction of what rests on a written
argument. "Lines beyond round 6" = Lean lines of new mathematics not obtainable by porting a built round-6 file
(estimates from the texts and the built sizes: round-6 legs produced 200–1,100 lines in 6–15 minutes). Kernel time
from the measured rates: 0.38 ms per coefficient term (`R6CheckEnc`), one full row check 95 s type checking
(`R6XDM_all.log`, 17:27 UTC; builder D), ≈ 13 ms per §5 leaf (`NOTES-C.md`), one retest file ≤ 20 s (`R6Lines69.log`).

| field (19 after `c12_69`) | rests on | new Lean beyond round 6 | numeric cases | kernel (measured rates) | legs | verdict |
|---|---|---|---|---|---:|---|
| **`c12_63i` by derivation** | SL (written) → after: `c12_67`, `c12_68` (already in the cone) | ≈ 150 (assembly C, the `M`-parameter in B1) + ports of ≈ 2,800 built lines | 5 rows + 6 retests + 2 decidable ledger checks | ≈ 8 min rows + ≈ 2 min retests + < 1 min checks | **≈ 10.5** | **chosen** |
| `c12_63i` by its own proof (SL §§2–6) | SL | SL (6)–(7) master with tents and aliases (new), Prop. 1 projection with Λ (XII15 Lemma F), (4)/(5) off-line bounds, (10) translates, (13) | 5 + 5 rows, 19,720 integer checks, 2,826 pairs × up to 10 tests, §6 4 rows | ≈ 24–75 h (≈ 6 s per test for 2,500 directions at 40 µs per step, ≥ 3 tests per pair) | ≥ 20 | worse in every column |
| `c12_67` | phase-box + NB | SL (6)–(7) master, generic-weight port of D–G, alias layer §§2–4 (sharpened Lemma C (4), separation (5), sinc² bounds incl. log-concavity), §6 shear test: ≈ 2,500–3,500 | 7 NB rows + 2,666 line cases; `off` = max over units mod r of 8,192 terms: Σ r·8,192 ≈ 2·10⁹ terms | ≥ 20 h | ≥ 15–20 | second; shares its layer with `c12_68` |
| `c12_68` | box-descent + NB | `c12_67`'s layer + groups, zero-polynomial sieve | 43,456 inputs | ≥ 200 h (Anvil-sized) | ≥ 20 after `c12_67` | no |
| `c12_64` | unit-list + TL | TL test (two lifts), spacing DP ("best"), §6 alias sums | 865 + DP ≈ 4·10⁹ steps per pass | ≥ 45 h for the DP alone | ≥ 20 | no |
| `c12_62` | two-lifts (TL) | derivable from `c12_64`, `c12_65o`, `c12_65a` in < 1 leg | — | — | < 1 | record-circular (round 6 §1.5); not honest |
| `c12_55s` | divisor-ranks §5.3, heavy-seven | pairs, middle segments, other run's cube | 7 rows | 7 × 74 s at 12.6 GB (layer I) | ≈ 23 (round 6) | no |
| `c12_39`, `c12_32`, `c12_34` | XII5 / XII8 layers (pairs) | whole layers (not read this round) | few | — | ≥ 12, 12, 19 (round 5) | no |
| `c12_1`, `c12_9`, `c12_44` | exact runs | — | 10⁵–10⁷ bases | beyond the kernel | never (round 4) | no |
| `c12_15E`, `c12_16`, `c12_13` | written + large computations (1.4·10⁸ witnesses, bridges) | XII layers | ≥ 10⁸ | beyond | never in the kernel (round 4) | no |
| `c12_65o`, `c12_41`, `c12_35`, `c12_40` | certificates / runs | — | large | beyond | never (round 4) | no |

The derivation is the only candidate within a dozen legs; it removes a whole written proof and its calculation
from the cone and adds no hypothesis.

### 1.2 Why this is a removal and not a renaming

After round 7 the main theorem's support for m ≥ 10⁹ (non-units) is `c12_67`, `c12_68` (written, already
hypotheses for 16·10⁶ ≤ m < 10⁹, and stated and proved uniformly in m), plus Lean and a kernel-checked ledger. What
leaves: C12.63 (i)'s conclusion and SL §§2–6 (the short-direction test, the narrow projection, the box reduction,
the progressions, §6), with its 7,920 + 11,800 bridge checks and the 2,826-pair grid. **What does not leave:**
SL's formulas (6)–(7) (the vanishing test and the alias normalisation), which C12.66, C12.67, C12.68 cite as lemmas
(`contrib-checks/pr96/CHECK-A.md` l. 10, `pr98` l. 12, `pr100` l. 9); they stay inside the support of those two
fields, as now. **Record circularity: none found.** C12.67: "No upper bound on m", uses C12.66 (statement and
proof). C12.68: m ≥ 16·10⁶, uses NB. C12.66: SL §§1–2 at step one (the test, not the conclusion). None cites C12.63
(i)'s conclusion (EXPERIMENTS C12.66–C12.68 entries; the three PROOF.md files, read in full). Contrast `c12_62`,
whose recorded alternative (C12.65 (b) above 10⁹) IS "use C12.62".

### 1.3 Correction to round 6's §4.2 ("reusable for `c12_67`, `c12_68`, `c12_63i`")

The NB family (C12.66–C12.68) and SL §2 test with **real tents on the cell and sinc² alias weights**
(`y_i = Y_i = (1 − sinc 2ai)/(π²ai²)`, aliases ξ ∈ jR/m + ℤ/g), not with a cell trapezoid along a progression.
Round 6's `wt P (i,j) = |coef p c i|·|coef w h j|` fixes both factors as trapezoid coefficients, so `split'`,
`joint'`, `box_le'`, `out_le`, `line_le`, `far_line`, `line_tail` apply to those fields only after a port to abstract
even, non-negative, summable weights (their proofs use few properties of `coef`: grep counts 8–41 uses per file),
and a new master inequality (SL (6)–(7)) is needed. Only SL §5 (= PG's method) reuses round 6 as built. This is a
defect of a design sentence, not of a written proof.

### 1.4 PG above 10⁹: what holds and what does not

- **§§1–4 hold for every m ≥ 16·10⁶** (round 6 §1.4; checked in the built statements: `master`, `master_gen`,
  `row_sound'`, `fixed_line'` take `16000000 ≤ m` only). The 199 rows and the 22 retests are reused unchanged.
- **§5 does not extend.** Its leaves cover λ = 1/m ∈ [⌊MS/10⁹⌋, S]/(MS); its error bounds are in 1/M and its j ≤
  50,000. Our probe of the extra range [0, ⌊MS/10⁹⌋] (copy of builder C's `leafprobe.py`): h = 3 is trivial, h = 4
  does not terminate (as λ → 0 the drift z³Kλ vanishes for every admissible j). Not an error of PG (which claims
  only m < 10⁹); a reason for the design below.
- **Replacement above 10⁹:** the survivors left for §5 are (4,4,3,6), (4,8,3,6) at r ≤ 2 and (4,8,4,8) at r ≤ 2
  (round-6 retests kill r ≥ 3; (4,4,4,8) by parity). At M = 10⁹ the off-line extra √(e₊rL|j|/M) is 7.9× smaller:
  PG's own §4 parameters kill r = 2, and r = 1 (a true resonance line, where PG's first lower bound is negative) is
  killed by the projection bound w − (1 − p)⌈N(w + h)⌉/N with w + p > 1 (probe 3 in the notes).
- **Residual triples above 10⁹:** (3,1,6), (4,1,6), (9,4,3) need rows at M = 10⁹ (d = 3; 4, 8; 9, 27: five rows).
  None has an exact-equality line (L³t² = gN³Q² has no solution: N³ = 12L³, 9L³, L³ = 16N³), so elimination
  removes every box direction once μ > 0 (probe 1: all five pass, no survivors).

## Part 2. The statements

### 2.0 Files and compile results

Under `F12S/sketch/round7/`, compiled on eventeo in `~/research/f12s-design7/` (a `cp -a` of `~/research/f12s-r6/`
made under `flock ~/research/pr-lean.lock` at 17:21:48 UTC; `compile.sh` adapted to `cd` there), one file at a time
through `compile.sh` (lock, `nice -n 10`, `timeout 900`).

| file | lines | sha256 (first 16) | compile (UTC, inside the lock) | exit | wall | peak | `sorry` |
|---|---:|---|---|---:|---:|---:|---:|
| `R7Defs.lean` (imports `R6LedgerDefs`) | 175 | `b19a220c1e3c126d` | 17:38:52–17:38:57 | 0 | 5.0 s | 6,525 MB | 0 |
| `R7Layer.lean` (imports `R7Defs`) | 98 | `ae69f46ef0ebec86` | ≈17:40:09–17:40:13 | 0 | 4.6 s | 6,511 MB | 6 |
| `R7Final.lean` (imports `R7Layer`) | 51 | `54710d2c18fdd43f` | 17:41:21–17:41:25 | 0 | 4.2 s | 6,504 MB | 2 |
| `R7Probe.lean` (imports `F12S.Remaining11`, `R7Defs`) | 20 | `6a2a8b2f12ef4f4d` | 17:41:30–17:41:34 | 0 | 4.3 s | 6,579 MB | 0 |

`R7Probe` checks `Field63`, `Field67`, `Field68` against `R.c12_63i`, `R.c12_67`, `R.c12_68` by `example`. One
failed compile (R7Defs, 17:37: dot notation `r.OKM` cannot reach `F12S.R7.Row.OKM`; the sketch writes `Row.OKM M r s`).

### 2.1 Shared definitions (`R7Defs`, all non-theorem declarations; no leg defines them again)

`Field63`, `Field67`, `Field68` (verbatim field types), `Field69big`, `M9 = 10⁹`, `Row.Z₀M`, `Row.sideM`,
`Row.constsM`, `Row.chordsM`, `Row.costsM`, `Row.budgetM`, `Row.elimM`, `Row.OKM`, `Line4.OKM`, `LineFor`,
`Cover63`, `Resid9`, `Ledger63`. Each `…M` is the round-6 definition with `16000000` ↦ `M` in `Z₀`, `S`, `b₀`, the
elimination bound and the off-line extra; **`SideOK` stays at 16·10⁶** so that `master` / `master_gen` are used
unchanged (the window inequality at 16·10⁶ differs from the one at 10⁹ by < 10⁻⁶·g, and every probe row satisfies
it). `Row.classes` and `Row.lines` do not depend on M and are reused.

### 2.2 The statements (namespace `F12S.R7`)

| id | name | file | statement (short) | from | est. lines |
|---|---|---|---|---|---:|
| B0a | `okM_16` | R7Layer | `Row.OKM 16000000 r s ↔ r.OK s` (fidelity of the copies; `Nat.cast_ofNat`) | — | 20 |
| B0b | `line_okM_16` | R7Layer | `Line4.OKM 16000000 l ↔ l.OK` | — | 15 |
| B1 | `S_monoM` | R7Layer | round-6 `S_mono` with M | `R6Costs` l. 54 | 40 |
| B2 | `row_soundM` | R7Layer | round-6 `row_sound'` with `16000000 ≤ M`, `M ≤ m`, `Row.OKM M` | `R6Row` (329) | 330 |
| B3 | `fixed_lineM` | R7Layer | round-6 `fixed_line'` with M (keeps `hu`, `hN`, `hbS`) | `R6Line` (≈ 600) | 600 |
| B4 | `line_excludesM` | R7Layer | `Line4.OKM M l` + the hypotheses of B3 (minus those inside `OKM`) → `False` | round-6 leg 15's finite step | 150 |
| C | `c12_63i_of` | R7Final | `Field67 → Field68 → Field69big → Field63` | `Lumen.Dyadic.from_table` | 60 |
| D1 | `field69big_of_ledger` | R7Final | `Ledger63 rows lines rows9 lines9 → Field69big` | chain §2.4 | 150 |
| D2 | `c12_63i_of_ledger` | R7Final | C ∘ D1 (proved in the sketch) | — | 0 |

### 2.3 Hypotheses and degenerate cases (round-6 lessons 1 and the director's note)

For each statement, where each hypothesis comes from in the ledger, and the degenerate values tested on paper:
- B1: `0 < M` and `2 < f·M` from `SideOK` (2 < f·16·10⁶) and M = 10⁹; `0 < eLo`. M = 0, f ≤ 0, eLo = 0 excluded.
- B2: `16000000 ≤ M` (M9, `norm_num`); `M ≤ m` (`Field69big`'s `10 ^ 9 ≤ m`); `0 ≤ P.w, P.p`, `0 < P.h, P.c` inside
  `SideOK` (first conjunct of `Row.sideM`); `u ≠ 0` (field); `1 ≤ Q`, `1 < g` (InTable, field); `surv = []` makes the
  conclusion false, i.e. the statement says the hypotheses are contradictory, which is what a survivor-free row
  certifies (all five residual rows). `I₀`, `Qmax` fixed (32, 2048): nothing empty.
- B3/B4: `1 ≤ l.N` from `Cover63` (`1 ≤ N`); `l.b₀ < l.S`, `SideOK`, constants inside `Line4.OKM`; `u ≠ 0` from the
  field; `l.r ≥ 1` automatic (`rN ≥ 1`, Z > 0; `rN_pos` in `R6Split`), and `Cover63` quantifies only `1 ≤ ρ`.
  N = 0 (division by 0 in `lower2`) excluded; u = 0 excluded; negative w, p excluded by `SideOK`.
- C: `InTable`'s (6,12) clause has Q = 6 ≥ 1; `c12_67` gives 1 ≤ Q ≤ 64 and g ≤ |τ| ≤ 300g, hence 1 ≤ |u| ≤ 300.
- D1 with empty lists: `rows = []` makes `Complete` false ((3,3,1,9) is in `InTable`, outside the eleven and the
  residuals, divisible); `rows9 = []` makes `Resid9` false; `lines = lines9 = []` make `Cover63` false unless every
  survivor is the parity case. So no empty ledger is constructible, and the chain below is valid for every list
  contents (the theorem is true for all lists, not only for ours).

### 2.4 The assembly chain of D1 (each hand-over is a decidable field of `Ledger63`)

Input: m ≥ 10⁹, InTable (g, d, Q, t) with t = |u| > 0, and (g, Q, t) ∉ ElevenU.
1. **Stage 1 → 2 (rows):** if (g,Q,t) ∈ ResidU, `resid9` hands a row e ∈ rows9 with e.(g,d,Q,t) = (g,d,Q,t);
   otherwise A1 `step_dvd` gives gcd(g, Q·step) ∣ t and `complete` hands e ∈ rows. (InTable with the (6,12)
   clause: as in round 6, `Complete` covers it.)
2. **Stage 2 → 3 (survivor):** `rows9_ok` + B2 at M9, or `rows_ok` + `row_sound'` (m ≥ 16·10⁶), hand R with
   R x² ≡ g and D ∈ e.2 with ρ := rN(ZN m Q x, R, D) ≤ cap D. For the five residual rows e.2 = [] (stage 3 is
   vacuous: contradiction here).
3. **Stage 3 → 4 (line):** `cover` (over `rows ++ rows9`) hands N ≥ 1 with D = (1, −N) and, at this ρ (1 ≤ ρ by
   `rN_pos`), a retest l ∈ lines with `LineFor l e N ρ`, or l ∈ lines9 with the same, or (g,d,Q,t) = (4,4,4,8).
4. **Stage 4 → False:** l ∈ lines: `lines_ok` + B0b + B4 at M = 16·10⁶ (so round 7 does not depend on round 6's
   leg 15); l ∈ lines9: `lines9_ok` + B4 at M9; parity: A8 `no_4_4_4_8`.
The fields are those of round 6's `Ledger69'` (`rows_ok`, `complete`, `lines_ok`, `lines_cover`) with PG §5's leaves
replaced by `rows9_ok`, `resid9`, `lines9_ok`, and the coverage extended to `rows9` and `lines9`.

## Part 3. The numeric interface

### 3.1 What is reused, what is added

| ledger field | content | checker (Boolean) | soundness | kernel run | who |
|---|---|---|---|---|---|
| `rows_ok`, `complete`, `lines_ok` | round 6's 199 rows, `Complete`, 22 retests | round 6 (`check69`, `checkLine`) | round 6 | round 6 (M3) | reused; none |
| `rows9_ok` | 5 rows at 10⁹ | `check69M9`: port of `R6Check69` with `Z0N`, `S`-, `b₀`-certificates and the elimination bound at 10⁹ (side conditions at 16·10⁶) | port of `R6Check69SoundA–E` to `Row.OKM M9` | `R7Rows9`, 5 × ≤ 95 s | D |
| `lines9_ok` | 6 retests at 10⁹ | `checkLineM9`: port of `R6CheckLine` (`M` 10⁹ in S, b₀, cJ, cI) | port of `R6CheckLineSound` to `Line4.OKM M9` | `R7Lines9`, 6 × ≤ 20 s | C |
| `resid9` | 5 matches | `decide` (5 InTable quadruples × 5 rows) | — | < 1 s | D (in `R7Rows9`) |
| `cover` | survivors of 204 rows | `cover63B : List Row69 → List Line69 → List Line69 → Bool` on the encoded data, `ρ` up to `cap` | `cover63_of_B` | < 1 min (204 rows, ≤ 9 values of ρ, 28 lines) | C |

Port style: the checkers are copies with the literal `16000000` replaced by `1000000000` (Mathlib-free modules,
namespace `F12S.R7.C9`); the Lean-side theory (B1–B4) is generic in M. New coefficient tables: one per new (w,h) and
(p,c) pair (≈ 10), 4,096 terms × 0.38 ms ≈ 1.6 s each.

### 3.2 Generators (ours) and input

`gen/gen63.py`: rows at 10⁹ from our builder D's `gen69.py` (`M = 10⁹` for costs; side conditions at 16·10⁶),
input = the five quadruples and the parameters of the notes (probe 1). `gen/genlines9.py`: from builder B's
`genlines.py` with `M = 10⁹`, retests (4,4,3,6), (4,8,3,6), (4,8,4,8) at r = 1 (parameters (980, 6600, 100),
(975, 6500, 100), (975, 7000, 400)) and r = 2 (PG §4's AG parameters). Both run on eventeo in seconds. Nothing of
the contributor's is run.

### 3.3 Kernel and memory (measured rates only)

Rows: 5 × 95 s ≈ 8 min (`R6XDM_all`: 95.2 s type checking for one full row, builder D's file); tables ≈ 16 s;
retests 6 × ≤ 20 s ≈ 2 min; checks < 1 min. Peak memory per file as the round-6 data files (6.5–7.7 GB with the
Mathlib import of the soundness side; the Mathlib-free checker modules stay small). Split: one row per file.

## Part 4. The leg plan for four builders

### 4.1 Legs

| # | builder | files (`src/`, flat, prefix `R7`) | proves | imports | can start when | legs |
|---:|---|---|---|---|---|---:|
| 1 | A | `R7Defs` (copy of the sketch, first action), `R7Assembly` | C `c12_63i_of` | `R7Defs` | at once | 1 |
| 2 | B | `R7RowM` | B0a, B1, B2 | `R7Defs`, `R6Row` | after `R7Defs.olean` | 1 |
| 3 | C | `R7CheckLine9`, `R7CheckLine9Sound` | checker + soundness to `Line4.OKM M9` | `R6CheckLineSound`, `R7Defs` | after `R7Defs.olean` | 1 |
| 4 | D | `gen/gen63.py`, `R7Check69M9`, `R7Check69M9Sound` | row checker at 10⁹ + soundness to `Row.OKM M9` | round-6 `R6Check69Sound*` (must be DONE), `R7Defs` | after round-6 leg 10 is DONE | 1.5 |
| 5 | A | `R7LineM` | B0b, B3, B4 | `R6Line`, `R7Defs` | after leg 1 (`R6Line` is built) | 1.5 |
| 6 | C | `gen/genlines9.py`, `R7Lines9`, `R7Cover` | 6 retests; `cover63B` + soundness | 3 | after 3 | 1 |
| 7 | D | `R7Rows9_k` (k = 1…5), `R7Resid9` | 5 rows; `resid9` | 4 | after 4 | 0.5 |
| 8 | B | `R7Field69big` | D1 | 2, 5 (or B3/B4 as hypotheses, rule 3) | after 2 | 1 |
| 9 | B | `R7Ledger` | `Ledger63 rows69 lines69 rows9 lines9` and `field69big_holds` | 6, 7, 8 and round 6's M3 data | after 6–8 | 0.5 |
| 10 | B | integration (`F12S/Remaining13.lean`, `build-all.sh`, README generator) | `Remaining13` = `Remaining12` minus `c12_63i`; `conj12_of_remaining13`; `remaining12_of_remaining13` (c12_63i := `c12_63i_of_ledger R.c12_67 R.c12_68 ledger63_holds`) | all | after 9 and round 6's leg 16 | 1 |
| 11 | auditor | rebuild from empty | — | all | after 10 | 1.5 |

**≈ 11 legs** (A 4, B 3.5, C 2, D 2, audit 1.5 — counting 1 for the assembly). No builder waits at the start:
leg 1 needs nothing; legs 2, 3 need only `R7Defs` (minutes); leg 8 can start against B3/B4 as explicit hypotheses
(brief rule 3) and drop them when leg 5 is DONE; only leg 4 waits on round 6 (builder D's soundness files, being
compiled at 17:34 UTC). Critical path: 1 → 2 → 8 → 9 → 10 → 11 (≈ 6 legs), with 4 → 7 beside it.

### 4.2 Milestones

- **M1 (leg 1):** C proved. Not to be integrated: replacing `c12_63i` by `Field69big` would trade one written
  statement for another that has no written proof above 10⁹ for the residual triples. README says nothing.
- **M2 (legs 2, 5, 8):** D1 and D2 without `sorry`: `c12_63i` can be replaced by the numeric `Ledger63` (with
  `c12_67`, `c12_68` as fields). Progress, not a removal; README may say "`c12_63i` is derived from `c12_67`,
  `c12_68` and a numeric ledger", never "proved".
- **M3 (legs 3, 4, 6, 7, 9, 10 + round 6's M3):** `Ledger63` proved by the kernel; `Remaining13` has 18 fields;
  README: "`c12_63i` is DERIVED in Lean from `c12_67`, `c12_68`, which stay hypotheses". If round 6 stops at M2,
  round 7's M3 is unreachable; integrate then with `Ledger69'`'s fields as the hypothesis, said so.

### 4.3 Brief changes for round 7

The brief `BRIEF-LEG6.md` binds, with: prefix `R7`, notes `F12S/r7-work/NOTES-<role>.md`, shared directory a new
`~/research/f12s-r7/` (copy of `f12s-r6` at its M3, or of `f12s-design7`), shared definitions = `R7Defs` only.

## Part 5. Risks and defects

**Suspected errors in written proofs: none.** (No new written proof is formalised in this round; the three proofs
read for the derivation's soundness — NB, phase-box, box-descent — were read for their ranges and citations, not
re-derived.)

**Risks.**
1. (4,4,1,6) at 10⁹ passes the far-direction test by 0.6 % in our generator (μ = .001777 against ≈ .001766). The
   generator uses the checker's own integer operations, so the kernel should agree; if not, fall back to a box of
   I = 64 (a port of `row_soundM` with `I₀` as a parameter; ≈ 1 leg; class sums to 8,192) or to SL §6's treatment.
2. The 6 retests were probed in floating point only (tightest .004 on .048, ≈ 8 %).
3. Leg 4 depends on round 6's checker soundness files (`R6Check69SoundA–E`, in progress at 17:34 UTC); their port is
   the largest piece (≈ 1,300 lines) and assumed mechanical.
4. `okM_16` / `line_okM_16` are not `Iff.rfl` (cast of a numeral); small, but the auditor should see them proved.
5. M3 needs round 6's M3 (the 199 rows and 22 retests proved), since the ledger reuses them.
6. `Cover63` relies on our generator's caps equalling the round-6 rows' caps; it is decided by the kernel, so a
   mismatch shows as a failed check, not as a wrong theorem.

**Not derived from a measurement:** the port legs' durations (taken from round 6's 6–15 min per leg); the retest
kernel time (≤ 20 s from one log line of an earlier `R6Lines69`, the count of retests in it not recorded).

## Rule log

Lean only on eventeo in `~/research/f12s-design7/` through its `compile.sh`, 5 compiles (one exit 1, fixed),
17:37–17:41 UTC. Python probes on eventeo (`nice -n 10`, one process, ≤ 290 s each; one hit its `timeout` by
design of the experiment). On ivory: reading, writing, three small `python3 -I` text edits. Nothing under `/tmp` or
`/dev/shm` on ivory; `~/research/f12s-r6/` read only (and copied under the lock); `keep-up.*` untouched; no `pkill`,
no `pgrep -f`; no contributed script run; nothing pushed; writes only in `F12S/DESIGN-ROUND7.md`,
`F12S/sketch/round7/`, `F12S/design7-work/`, `~/research/f12s-design7/`.
