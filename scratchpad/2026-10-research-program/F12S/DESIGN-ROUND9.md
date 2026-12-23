# F12S, round 9: blueprint for the field `c12_62` (two-lifts, units, m ≥ 10⁹), proof from its text with layer I's phase ledger

Written 2026-12-23 by one designer, alone, from 20:24 UTC (first `date -u` of this assignment) to about 20:45 UTC
(closing `date -u` in the hand-back). Nothing in the package or in any builder's file is changed. The package stays
a Lean check of the assembly of conjecture 12, **not a Lean proof of conjecture 12**, while any hypothesis remains.

## The answer in short

1. **Target: `c12_62`.** Its kernel cost, at the rates measured in rounds 6–8, is **0.8 to 2.5 kernel hours**. That
   is 354 phase cases (layer I measured 21–24 s each with Mathlib, 7–11 s with the shared sums factored out),
   four direction rounds and eight progression tests (minutes). As Mathlib-free streams outside the lock, that is
   **15 to 50 wall-minutes**. Analytic work: **≈ 26 legs**. The numeric half of TL §3 already exists and is proved:
   layer I's `Case62`, `check62`, `case62_of_check` (`sketch/layerI/Row62.lean`, compiled, sorry-free). Of track N,
   round 9 uses group T as built and asks N3 for one exported intermediate (`design9-work/FOR-TRACK-N.md`). C12.60
   (unit-arcs) is read in full: it is purely analytic, with no numerics, and comes with contributed Lean pieces.
2. **Against the alternatives (measured rates only):**

   | field | kernel hours | status |
   |---|---|---|
   | `c12_62` | 0.8–2.5 | chosen |
   | `c12_40` | ≈ 20 (5.4 M end certificates at 13 ms) | admissible in a night as Mathlib-free leaves, but needs the whole XII5 minorant layer, not designed; the ×15 cut is not derived |
   | `c12_67` | 53–79 (`off` alone: 1.19·10⁹ terms at 160–240 µs) | inadmissible |

   For `c12_67`, cut (b) (32-box) gives 13–20 h but is new mathematics. **My round-8 cut (a) ("u ↔ −u symmetry,
   ×1/2") is wrong** (§1.3).
3. **After `c12_62`, `c12_67`** would still cost its own alias layer (separation, H-weight bounds, §6 shear test,
   NB line: ≈ 15–20 legs) plus ≥ 53 kernel hours. It is not in reach without a refereed cut.
4. **Statements:** 18 builder statements (17 in `R9Layer`, 1 in `R9Final`) on the shared `R9Defs`. **Numeric
   cases:** 354 + 4 rounds + 8 tests. **Sketch: four files compile** (exit 0; `R9Probe` checks `Field62` against
   `R.c12_62` and `aTL = LayerI.C62.aR`).
5. **Tests that changed a statement before freezing:** 8 (§2.3). Two were false as first written (`zero9` at
   `n = 0` and at `L = 4`). One link field was missing (`final_dirs`). One arc condition was aligned with track N.
   The round semantics were corrected after a numeric probe. All are fixed in the sketch.

## Part 1. The choice

### 1.1 Measured rates

| quantity | value | source |
|---|---|---|
| `Case62` row, Mathlib-importing | 25.1–28.5 s wall, kernel 21–24 s, 8.3–8.6 GB | `DESIGN-LAYER-I.md` §3.2 |
| phase sum alone | 7.15 s (L = 1, 4,257 terms), 11.1 s (L = 2, 6,369 terms) | same, `KSqrt.lean` |
| shared `u`, `D₁` | 3.07 s, 15.4 s (once if factored) | same |
| bucketed class-sum member | 160–237 µs | `r6-work/NOTES-D.md` |
| leaf | 13 ms, 0.9 MB | round 6 |
| Mathlib-free streams outside the lock | ≈ 3 kernel-hours per wall-hour, files < 2.5 GB | the director, today |

### 1.2 Kernel and legs

- **`c12_62`:** 354 cases (Σ φ(r) over TL's caps 24, 16, 12, 8, 6, 4, 3, 2, 1 at L = 1 and (2, 1, 1); TL's table
  gives the same counts).
  - Factored: 354 × 7.2 s + 19 s ≈ 43 min. Unfactored: 354 × 23 s ≈ 2.3 h.
  - Rounds: 4 × (2 × 4,096 coefficient terms + ≈ 620 directions × 128 terms + the exact r-ranges) ≈ 4 × 1 min.
  - Progression tests: 8 × ≈ 20 s.
  - **Total 0.8–2.5 h.** Legs ≈ 26 (Part 4).
- **`c12_40`:** 2,717,574 digits, 5,435,148 ends × 13 ms ≈ 19.6 h (18.4 h of it at i = 21–26). Plus XII5 Lemmas 3–9
  (minorant, nested subgroups) and the reflections of §3: ≥ 15 legs, not designed.
- **`c12_67`:** `off` = Σ φ(r) × 8,192 = 144,945 × 8,192 = 1,187,389,440 terms (counted from referee A's
  `off16M.out`), at 160–240 µs, gives 53–79 h. Plus the 7 NB rows (track N) and 2,666 line cases.

### 1.3 Correction to round 8 (cut (a) for `c12_67`)

Round 8 §1.4 claimed a factor 1/2 from "u ↔ −u (j runs over both signs)". This is false. The summand is
`2x_j(Y/i²)[√(|Lj − Ni|·gcd(r, i + ju)/Z₀) − s]₊`. Under `(j, u) ↦ (−j, −u)` the gcd is kept, but `|Lj − Ni|`
becomes `|Lj + Ni|`. The only symmetry, `(i, j) ↦ (−i, −j)`, is already used by phase-box (`i > 0`, "both signs of
`i` are covered by conjugation"). Cut (b) (box 32, ×1/4) remains possible, but it changes NB's tail and every one
of the 2,666 margins, so it is new mathematics. No `CUT.md` is written, because no chosen field depends on a cut.

### 1.4 What `c12_67` costs after `c12_62`

Shared once by `c12_62` and `c12_67`:
- track N (T group, ports, `master_SL` / `master_alias`, NB);
- `fej_alias` (TL (8) = phase-box (4));
- the tent-shift and H bounds.

`c12_67`'s own work:
- the alias blocks and separation (phase-box §§2–4, `Pair.lean`);
- the pointwise H bounds (log-concavity of sinc, `E(z)`);
- the off-line `off` with unit residues;
- the §6 shear test: ≈ 15–20 legs;
- **≥ 53 kernel hours**, or 13–20 with a refereed 32-box cut.

### 1.5 Read

- **In full:**
  - unit-arcs `NOTES.md` (C12.60; there is no PROOF.md), and the statement list of `Arcs.lean`;
  - two-lifts `PROOF.md` (TL, again);
  - XII15 Lemma T (§9.3);
  - layer I §§1.1, 3.1–3.3, 4.1–4.2 and `Row62.lean` (header, definitions, `row62`, `Case62`, `case62_of_check`), `C62Check.lean`;
  - `BRIEF-LEG8.md` (addendum), `r8-work/AUDIT-R8.md` (verdicts and deviations), `NOTES-F.md` and `NOTES-G.md` "Track N", `R8NMaster.lean` (header).
- **In part:** EXPERIMENTS C12.60 and C12.62.
- **Not:** the bodies of `Arcs.lean`'s proofs; `Alias.lean` (its names only, from TL); NOTES-A, NOTES-D, NOTES-E of round 8.

My context is long. Every figure above was re-read from the files in this session, not taken from memory.

## Part 2. The statements

### 2.0 Files and compile results

Under `F12S/sketch/round9/`. Compiled on eventeo from `~/research/f12s-design9/` with `LEAN_PATH` pointing
read-only at `~/research/f12s-r6/build` and `~/research/f12s-layeri/build` (same Mathlib path list), through the lock
at `nice -n 19`, `timeout 120`.

| file | lines | sha256 (16) | last compile (UTC, inside lock) | exit | wall | peak | `sorry` |
|---|---:|---|---|---:|---:|---:|---:|
| `R9Defs.lean` (imports `R8Defs`, `R8SDefs`, `Row62`) | 178 | `1f2105c42ff0726c` | 20:36:39–20:36:46 | 0 | 6.2 s | 6,552 MB | 0 |
| `R9Layer.lean` | 188 | `ff8007b78c0b200b` | 20:36:46–20:36:53 | 0 | 7.0 s | 6,538 MB | 17 |
| `R9Final.lean` | 23 | `899e12f253ec5f46` | 20:36:53–20:36:58 | 0 | 5.3 s | 6,526 MB | 1 |
| `R9Probe.lean` (imports `F12S.Remaining11`) | 14 | `a81cf2e6897fe2be` | 20:37:09–20:37:14 | 0 | 5.5 s | 6,592 MB | 0 |
| `design9-work/R9ReqN.lean` (the type requested of N3) | — | — | 20:36:19–20:36:25 | 0 | 5.7 s | 6,516 MB | 1 |

Three compiles exited non-zero and were fixed:
- no toolchain file in my directory (copied `lean-toolchain`);
- a missing `open F12S.R8`;
- a comment that swallowed a `:`.

### 2.1 Shared definitions (`R9Defs`; no leg defines them again)

- `Field62`, `aTL`, `fejQ`, `Tw`, `SmallOn`, `Small4`.
- TL §2's constants and cost terms: `w2`, `h2`, `YTL`, `Y0TL`, `b05U`, `b15U`, `C2`, `W5`, `W6`.
- Round data: `Dir62`, `Round62`, `line7`, `Round62.OK`, `capOf`, `nextD2`.
- TL §4: `Prog62`, `Prog62.OK`.
- The ledger: `Ledger62`.
- From track S (`R8SDefs`): `xc`, `uU`, `u1U`. From layer I (`Row62`, namespace `LayerI.C62`): `Case62`, `lhs62`,
  `uU`, `D1U`, `KU`, `wR`, `aR`, and `LayerI.H1`.

The cost definitions were **checked numerically against TL's own table** (probe `design9-work/` → eventeo
`probe/tl2.py`, floating point):

| quantity | probe (ppm) | TL (ppm) |
|---|---:|---:|
| origin | 11,667 | 11,666 |
| C | 885 | 886 |
| (5) | 6,776 | 6,777 |
| μ, round 1 | 4,006 | 4,004 |
| μ, round 2 (D² = 234) | 8,884 | 8,884 |
| μ, round 3 (D² = 42) | 9,978 | 9,977 |
| μ, round 4 (D² = 36) | 10,037 | 10,037 |

### 2.2 The statements (namespace `F12S.R9`)

| id | name | text | from (rounds 1–8) | est. lines |
|---|---|---|---|---:|
| A1 | `masterTL` | TL (1)–(2), averaged, alias level | track N `master_alias` (requested) at `g = 1` | 60 (or 600 without N3) |
| A2 | `master_agg` | TL (3) + Lemma C, origin paid in full | A1, N1 `alias_sum`, `lemmaC` | 150 |
| B1 | `series_U2` | TL §5 sums and block envelopes | round 6 T2/T6, N1 `Ycoef_bounds` | 250 |
| B2 | `split_TL` | TL §2: C, (5), (6), the line | round 6 `rank_three`, `collinear`, `prim_dir`; N2 helpers | 600 |
| B3 | `round_caps` | TL §2 caps, §5 "Directions" | N1 | 300 |
| B4 | `short_line` | TL §2 all rounds | B2, B3, A2 | 150 |
| C1 | `fej_alias` | TL (8) | Lemma C's proof (package) | 250 |
| C2 | `elim9` | TL (9) | — | 30 |
| C3 | `zero9` | TL "Zero in (9)" | — | 80 |
| C4 | `recover` | TL `recover` | — | 30 |
| C5 | `tent_shift` | TL "Summation", H vs H₁ | — | 200 |
| C6 | `phase_main` | TL §3 whole, against `lhs62` | A1, C1–C5, C7, B1-style tails | 900 |
| C7 | `u0_coprime` | TL §3 `u₀` | — | 40 |
| D1 | `lemmaT` | XII15 Lemma T | `Lumen.Address` windows | 120 |
| D2 | `unit_arcs` | C12.60 §§1–3 | contributed `Arcs.lean` (`fits_iff`, `shared`, `orbit`, `select`, `period`), `Lumen.Address.lemmaA` | 600 |
| D3 | `two_shift` | TL §4 (`Z = ±2`, `H ≤ 8`) | round 6 `lemmaH`, `placement`, `vanish`-type, T5 | 500 |
| D4 | `small4_not_long` | TL §4 whole | D1–D3 | 100 |
| E1 | `c12_62_of_ledger` | the field | all | 120 |

### 2.3 Tests before freezing: each statement, its written side conditions against its Lean hypotheses

"(changed)" marks a test that changed the statement. "(probe)" marks a test run on eventeo.

| statement | written side conditions (text) | Lean hypotheses | degenerate / vacuous instances tested |
|---|---|---|---|
| A1 | m ≥ M = 10⁹; gcd(x, m) = 1; an end ≥ E; U inside the arc of Lemma B(d), length ≥ .1 − 5/m; w + h = .099999; a = 1/2 − 1/M; no tent crosses an endpoint | `hm`, `hco`, `hL`, `harc : w + h < 1/10 − 5/16·10⁶` **(changed: was 5/m; aligned with track N; both TL trapezoids satisfy it)**, `0 < h ≤ w`, `ha2 : 1/(m+1) ≤ 1/2 − a` (the tent inside `[1/b, 1 − 1/b]`), `0 < a` | `a ≥ 1/2` excluded by `ha2`; `w = h` (a tent) allowed: round 6 T1 covers `0 < h ≤ w`; the origin's constant term `w·Hs a 0² = w a²` checked; `g = 1` gives aliases `ξ ∈ jR/m + ℤ` and two lifts at most, each term vanishing |
| A2 | Σ_i Y_i = 1, the origin's other aliases total `w(Y₀ − a²)` | as A1 at `a = aTL` | `m ≥ 10⁹` gives `ha2` at `aTL` (equality at `m + 1 = 10⁹` not reachable) |
| B1 | sums to 4096, tails 2/(π²h·4096), 4/(π²h·64); K by Σ j^{−3/2} to 64 + 1/4; blocks through t₀ = 4080, envelopes beyond | none (closed statement) | **(probe)**: the finite parts and tails reproduce TL's C and (5) to ±1 ppm; the block at b = 127 (4081…4112) is below the envelope at 4080 |
| B2 | R a unit; T ≥ m/20 − 3 (√m/(m/20 − 3) decreasing); the line contains all small vectors; D² ≥ r·max(L, N) for (6); rank three at diameter 32 | `hR`, `hT`, `hsm`, `hD` (with `D2 = 0` meaning (5) only), `1 ≤ L`, `n ≠ 0`, `gcd = 1` | `D2 = 0` → `W5` only (round 1); the axes are not small (`r ≥ m/|index|`), so `SmallOn` never forces an axis; an empty set of small vectors → the line is free (TL: "the diagonal") and the statement holds for any primitive line |
| B3 | caps from (7) with gcd(k,r) ≤ k, "decrease the integer cap until the first possible r", tails k > 128, far directions L or N > 32 | `rd.OK`, `1 ≤ L`, `1 ≤ N`, coprime, `1 ≤ r`, `hμ` | **(changed: round semantics)** a √k-only cap would be larger than TL's at some directions, and the 354 cases would not cover it; `Round62.OK` now carries `(cap, rmax]` with exact `√gcd(k, r)`. Unlisted direction → cap 0, rmax 0: then `2·line7 < μ` must hold (a strong claim, not vacuous); `rmax < cap` → empty exact range, the √k bound from `cap + 1`; far directions → `hμ` contradicts the far bound |
| B4 | rounds in order, D² from the previous round's caps | `hok`, `hne`, `hfirst`, `hlink` | `rounds = []` excluded; `dirs = []` in a round → `nextD2 = 0` → next round uses (5) only (sound); all caps 0 → conclusion false: the ledger then certifies that no unit is long |
| C1 | d ≥ 1, `PX` coprime to d, η by parity, δ > 0, any centre, any T | `1 ≤ T`, `1 ≤ d`, `gcd(A, d) = 1`, `hδ` | `d = 1`, `A = 0`: the Fejér kernel, bound 1/(4T²δ²) (sin πδ ≥ 2δ) ✓; `T = 1`: left side 1 ≤ d^{3/2} ✓ |
| C2 | m ∣ r(lx² + n); t ≡ yX | as text | algebra re-derived: r y²(Lx² + n)(L²x⁴ − Lx²n + n²) |
| C3 | L, N coprime, a zero, P ≠ 0 (so y ≠ 0); the list has L ≤ 2 | `1 ≤ L`, **`L ≤ 2` (changed: false for L = 4, n = −1, y = 8, t = 1: 64 − 64 = 0)**, **`n ≠ 0` (changed: false for L = 1, n = 0, t = 0)**, `y ≠ 0` (else t = 0, n free) | `y = 0`: excluded; `t = 0`: then n³y² = 0, excluded by `n ≠ 0`, `y ≠ 0` |
| C4 | x a unit | `hco` | `y = 0` or `r = 0`: lcm = 0, conclusion `m ∣ 0` true |
| C5 | a = 1/2 − 1/M, shift kL/m ≤ kL/M, `|H'| ≤ 2πa²/3 < .53`, transforms ≤ 1/2, area difference 1/M | `1 ≤ 10⁹ ≤ m`, `t` real, `k`, `L` naturals | `k = 0`: H_a·H_a ≤ H₁H₁ + 1/M (via `H_a ≤ 1/2`) ✓; large kL: the right side grows |
| C6 | the §2 line; §3 trapezoid; §4 excludes H ≤ 24 (c = 1), H ≤ 8 (c = 2); exceptions charged at full cost; R₀; k ≤ 32 | `hS : ¬ Small4`, `hsm`, `hLN` | `r = 1` → `u₀ = 0`; `L + nR ≡ 0 mod m` → `r = 1`; `(2, 1)` has no zero (C3 with L = 2 forces L = 1) |
| C7 | (l + nR)/m = u₀/r in lowest terms | `1 ≤ m` | `L + nR = 0`: gcd = m, r = 1, u₀ = 0 ✓ |
| D1 | m ≥ 9 (ends ≤ 7) and ⌈m/10⌉ > 7 | `71 ≤ m` | `m − 1` at `m = 71`: bar = 8 ✓ |
| D2 | h ≥ 2, m = hN ≥ 2048(h² + 2)², 1 ≤ a < h, gcd(a, h) = 1, Z = ±1, x = Z + aN, gcd(x, m) = 1 (N > 2 follows) | all as hypotheses | `Z = −1`, `a = 1`: x = N − 1 ≥ 1 ✓; `x < m` given; the reduction a/h → lowest terms is the caller's (D4) |
| D3 | x a unit, Z = ±2, H ≤ 8, Q ∣ H, t = 8Q, the eight tests (two parameter sets), p − c₀ > plateau, `fM > 2` | `hok`, `hall`, `hco`, `hZ`, `hH`; `Prog62.OK` carries `2 < f·M`, positivity, plateau (round-8 lesson) | `H = 1`: x = ±2 itself, Q = 1 ✓; Q = 0 excluded in `OK` |
| D4 | H = 1 → Lemma T; 2 ≤ H ≤ 24 → C12.60 (2048·578² = 684,204,032 < 10⁹); Z = ±2 → D3 | as D3 | x = Z (H = 1) handled by D1 (`x ∈ {1, m − 1}`) |
| E1 | the chain §2.4 | `Ledger62` | `rounds = []`, `cases = []` with a positive cap, `progs = []`: each makes the ledger false; a missing direction-to-`hLN` link: **(changed: `final_dirs` added)** |
| shared | — | — | **(changed: `Tw` moved from `R9Layer` into `R9Defs`)**, used by A1, A2, C6 |

### 2.4 The hand-over chain (`R9Final` header; every hand-over is a decidable field)

1. Long unit x. If `Small4` → D4 (`progs_ok`, `progs_all`) → contradiction.
2. Otherwise B4 (`rounds_ok`, `first`, `link`, `nonempty`) hands R and the line `(L, n)` with `SmallOn` and
   `r ≤ capOf last (L, |n|)`. So the cap is ≥ 1 and the direction is listed.
3. `final_dirs` hands `hLN`.
4. C7 hands `u₀ < r`, coprime.
5. `cover` hands `(L, |n|, r, u₀) ∈ cases`, and `cases_ok` hands `Case62` (layer I): `lhs62 < w·a²`.
6. C6 hands `w·a² ≤ lhs62`. Contradiction.

**Who checks each field.**

| field(s) | checker | soundness | kernel | builder |
|---|---|---|---|---|
| `rounds_ok` | `checkRound62` | to `Round62.OK` | ≈ 4 min | F |
| `cases_ok` | `check62` (layer I), ported Mathlib-free with factored shared sums | layer I `row62` / `case62_of_check`, proved | 354 rows, 0.7–2.3 h | F |
| `progs_ok` | `checkProg62` | to `Prog62.OK` | ≈ 3 min | D |
| `first`, `link`, `nonempty`, `cover`, `final_dirs`, `progs_all` | `decide` on the generated lists | — | < 1 min | E |

## Part 3. The numeric interface

- **Generators (ours):** `gen/gen62.py`.
  - Rounds: TL §2 / §5 re-implemented from the text, with `μ`, caps and `rmax` per direction. The cap rule is
    "first r from the top that (7) cannot exclude, with exact √gcd". Upper values by the same integer operations as
    the checker.
  - Cases: the 354 `(L, N, r, u₀)`, from the last round's caps.
  - `gen/genprog62.py`: TL §4's table.
  - The contributor's `check.py` is read, never run.
- **Checkers:** layer I's `check62` and its helpers are copied into round 9's files as a Mathlib-free module
  `R9F_C62` (the Nat part of `LayerSin`, `Base`, `C62Check`). Its link to the proved `Row62` is one file that
  imports both (no kernel evaluation in it).
  - Shared `uN`, `D1N`, `KN`: proved equal to literals once (layer I's "factored" variant).
  - Then each case file runs one `decide +kernel` (`check62 L N r u = true`), Mathlib-free and outside the lock, in
    at most three niced streams of < 2.5 GB, after the soundness compiles.
  - `checkRound62` and `checkProg62` are new Nat checkers on the same model, with root certificates for √, x^{1/4},
    x^{1/6}, √gcd(k, r).
- **Kernel:** 0.8–2.5 h in all, 15–50 wall-minutes in three streams.

## Part 4. Legs for six builders (A–F)

Helper names in a leg file carry the leg's prefix (`l1_`, `l2_`, …). Files are flat, `R9<letter><n>…`.

| leg | builder | file(s) | proves | imports | can start | legs |
|---|---|---|---|---|---|---:|
| L0 | A | `R9Defs` (verbatim copy; first action), layer-I copies `LayerSin`, `Base`, `C62Check`, `Row62` (unchanged, compiled into the round's build) | — | — | at once | 0.3 |
| L1 | A | `R9A1Master` | A1, A2 | `R9Defs`, N1, N3 (`master_alias` if delivered; else port it) | after L0 (N3 as hypothesis, rule 3) | 1–2.5 |
| L2 | B | `R9B2Split` | B1, B2 | `R9Defs`, round 6 `R6Split`, N2 | after L0 | 2 |
| L3 | C | `R9C1Fej` | C1 | `R9Defs`, `LemmaC` | after L0 | 1.5 |
| L4 | D | `R9C2Alg` | C2, C3, C4, C7, D1 | `R9Defs`, `Windows` | after L0 | 1.5 |
| L5 | E | `R9D2Arcs` | D2 (C12.60) | `R9Defs`, `Address`, `Windows` | after L0 | 2.5 |
| L6 | F | `R9F_C62`, `R9F_C62Link`, `gen/gen62.py` (cases), `R9F_Case_*` | the 354 cases; `cases_ok`, `cover` | layer I copies | after L0 | 2.5 |
| L7 | C | `R9C5Tent` | C5 | `R9Defs` | after L3 | 1 |
| L8 | B | `R9B4Line` | B3, B4 | L2, L1 (A2 as hypothesis) | after L2 | 1.5 |
| L9 | F | `R9F_Round`, `R9F_RoundSound`, rounds data | `rounds_ok` | `R8SDefs`-type encoders | after L6 | 2 |
| L10 | D | `R9D3Shift`, `R9D3Check`, tests | D3, `progs_ok` | round 6 `R6Zero`, `R6Trap`, `R9Defs` | after L4 | 2.5 |
| L11 | A | `R9C6Phase` | C6 | L1, C1–C5, C7 (as hypotheses until DONE) | after L1 | 3 |
| L12 | E | `R9D4Small`, `R9E1Final`, `R9E1Ledger` | D4, E1, the decide fields | all | after L5 (others as hypotheses) | 1.5 |
| L13 | B | integration: the structure without `c12_62`; README generator | — | all | after L12 and rounds 6–8 integrated | 1 |
| L14 | auditor | rebuild from empty | — | — | after L13 | 1.5 |

**≈ 26 legs.** No builder waits at the start: L1–L6 need only `R9Defs`. Critical path: L0 → L1 → L11 → L12 → L13 →
L14 (≈ 10 legs). The largest single statement is C6 (≈ 900 lines). Its builder may split it into helpers, and must
keep the frozen type.

**Milestones and README wording.**
- **M1** (L1, L2, L8): `short_line` proved. Progress; the README says nothing.
- **M2** (L12 without `sorry`): `c12_62` is **replaced by its numeric ledger**.
- **M3** (L6, L9, L10 run + L12 + L13): the field is removed. The README says "built, not audited" until L14, then
  "proved in Lean from its written proof (two-lifts with C12.60 unit-arcs and XII15 Lemma T)". The package remains a
  Lean check of the assembly, not a Lean proof of conjecture 12.
- **Follow-on, < 1 leg:** C12.65 (b)'s recorded proof above 10⁹ is C12.62, so with `c12_62` in Lean, `c12_65o` can
  be narrowed honestly to m < 10⁹ by assembly.

## Part 5. Risks

1. **A1 depends on N3's `master_alias`** (`design9-work/FOR-TRACK-N.md`, type compiled). If it is refused, leg L1
   re-proves the expansion at g = 1 (+1.5 legs).
2. **C6 is the whole of TL §3 against layer I's `lhs62`.** Layer I §1.1 names what it leaves to analysis: the
   tails, the H/H₁ replacement (C5), and the k > 32, |j| > R₀ tail. A mismatch between TL's per-alias charge (10)
   and `qR`'s encoding would surface here as a primed statement.
3. **The cost of the Mathlib-free port of `check62` is not measured.** Only the Mathlib build was measured; the
   memory figure (< 2.5 GB) is an expectation.
4. **The round checker's cost is estimated, not measured.**
5. **Probes are floating point.** The rounds reproduce TL's table, but the caps and `rmax` are not yet regenerated
   exactly.
6. **D2 (C12.60) is ≈ 600 lines of new Lean** from a written argument (selection lemma, sweep) with contributed
   local pieces. It has no numerics, but it is the least reused part.

## Rule log

- **Lean:** only on eventeo, from `~/research/f12s-design9/`, through my wrapper (pattern of
  `f12s-r6/compile.sh`, the lock, `nice -n 19`, `timeout 120`), `LEAN_PATH` read-only on `f12s-r6/build` and
  `f12s-layeri/build`. 14 compiles between 20:29 and 20:37 UTC; 3 exited non-zero and were fixed.
- **Python probe:** one, `probe/tl2.py`, in my directory, `nice -n 19`, under 2 s.
- **ivory:** reading, writing, small `python3 -I` text edits. Nothing under `/tmp` or `/dev/shm`.
- **Not touched:** no builder file, no process, no `keep-up.*`; no `pkill`, no `pgrep -f`; nothing pushed.
- **Written only:** `F12S/DESIGN-ROUND9.md`, `F12S/sketch/round9/`, `F12S/design9-work/`,
  `~/research/f12s-design9/`.
