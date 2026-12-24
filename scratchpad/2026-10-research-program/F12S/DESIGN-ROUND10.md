# F12S, round 10: blueprint for the field `c12_32` (base 4P + 1), with the XII5 window layer built once

Written 2026-12-24 by one designer, alone, from 00:47 UTC (first `date -u`) to about 01:10 UTC (the hand-back gives
the closing `date -u`). Nothing in the package, in any round's sources or in any builder's or auditor's file is
changed. The package is a Lean check of the assembly of conjecture 12 from its remaining hypotheses. **It is not a
Lean proof of conjecture 12**, and no milestone of this round may be described as one.

## The answer in short

1. **Target: `c12_32`**: no nice two-run number in base 4P + 1 for every prime P ≥ 4,000,000.
   - Text: `contrib/lumen/four-bridge/PROOF.md` (FB) on `contrib/lumen/cofactor-four/PROOF.md` (F). Both rest on XII5
     Lemmas 1–8, XII7 §6 Lemma R and XII2 Lemma 5 (through XII14 Corollary 4).
   - It is a **proof from its text with no numeric family**. FB's constants are scalar inequalities checked by
     `norm_num`, so the kernel time is seconds per file.
   - **≈ 24 legs, 7 builders (A–G), an estimated 2.5–4 hours wall**, scaled from round 8 track S (21 legs, 7
     builders, 1 h 43 min) and round 9 (26 legs, 7 builders, about 3 h from brief to M3).
2. **Why this field and not the others.** Every field with large reuse of rounds 6–9 is blocked by kernel cost or
   by new mathematics:
   - **`c12_64`**: TL's test exists from round 9, but §2's dynamic program must be verified at ≥ 7·10⁸ table steps
     even after deduplication. At the measured 160–240 µs per step that is ≥ 3·10⁴ kernel hours. A cheaper
     certificate would be new mathematics.
   - **`c12_67`**: `off` alone is 1.19·10⁹ terms, ≥ 53 kernel hours at the measured rate. Track N's NB ledger,
     estimated at 35 min, took more than 4 h, so expect more.
   - **`c12_68`**: ≥ 100 h.
   - **`c12_65oS`**: 68 M certificate rows. PR 144 covers only 79 % of its keys.

   `c12_32` reuses less, but it builds a layer that six of the remaining fields share (§1.3).
3. **What exists and is reused:**
   - the package's `Lumen.Address` (`digit`, `square`, `phase`, `Window` = XII5 Lemmas 1–2 in signed-address form;
     `Window.high`/`low` from `KGe`/`JGe`);
   - Lemma C's and round 9's `fej_alias` proofs (XII5 Lemmas 7–8 are the same Gauss-sum argument);
   - round 6's Fourier and trapezoid tools;
   - `Next.c12_0_holds` ([C12]) and `F12S.endpoints`.

   New: XII5 Lemmas 3–6 (the minorant certificate), F's square weights and residue separation, Lemma R, XII2
   Lemma 5.
4. **Frozen statements:** 19 statements for builders (X0–X6, Z1 in `R10Layer`; E1–E4, O1–O3, F1–F3 in
   `R10Four`), plus F4 `c12_32_R10`, which is proved in the sketch from F1–F3.
   - **All four sketch files compile** (exit 0, 00:57–00:59 UTC). `R10Probe` checks `Field32` against
     `R.c12_32`.
   - **Tested before freezing** (§2.3):
     - X0 on 360,000 exact instances: 0 failures;
     - X6 on 400 small primes: worst ratio .458 of the bound;
     - F3's length count on 200,000 values of P: least slack 11;
     - FB's scalar inequalities at P = 4,000,037 and larger: all hold, tightest .3556 < .357.
5. **Weakest point.** X1 (XII5 Lemma 3's minorant: the transform of `sinc²(2z)/(1 − 4z²)` and its Poisson
   periodisation) and E4 (F §§2.3–2.4: the last even class, through Lemma R) are the two long legs on the critical
   path. Z1 (XII2 Lemma 5) has not been read by me in full.

## Part 1. The 16 fields after round 9, and the choice

### 1.1 Measured rates (the only basis for kernel estimates)

| quantity | value | source |
|---|---|---|
| bucketed class-sum member | 160–237 µs | `r6-work/NOTES-D.md` |
| §5 leaf / end certificate (integer test) | 13 ms, 0.9 MB | round 6, `NOTES-C.md` |
| round 9 phase case | 53 min for 354 files in a stream | the director (my estimate was 0.8–2.5 h) |
| NB ledger (track N) | more than 4 h | the director (my estimate was 35 min: ×7 too low) |
| one Mathlib-importing compile | 6.5 GB, 4–5 s before the first line | every compile of rounds 6–10 |
| one leg | 6–15 min for statements up to a few hundred lines; 2.5 h for 2,316 lines (C6) | rounds 6–9 notes; the director |
| a round | 21 legs in 1 h 43 min (round 8 S); 26 legs in about 3 h (round 9), 7 builders each | the director |

### 1.2 The table

"Read" means read in full by me (F), in part (P), or not (N).

| field | states (one line) | written text | Lean machinery needed | what EXISTS | distance (legs; kernel) and reason |
|---|---|---|---|---|---|
| `c12_1` | b ≤ 10⁵, b % 5 ≠ 1: only (10, 69) | exact runs (N) | a run over every digit of 10⁵ bases | — | never in this window: ≫ 10⁴ kernel h |
| `c12_9` | 10⁵ < b ≤ 10⁶: none | exact run (N) | same | — | never |
| `c12_44` | 10⁶ < b ≤ 1.6·10⁷: none | cluster run (N) | same | — | never |
| `c12_15E` | 3P, class 𝒦₃: ends < 0.13·3P | XII12 + 1.36·10⁸ witnesses (N) | witness checker | the leaf model | 1.36·10⁸ × 13 ms ≈ 4.9·10⁵ h: never |
| `c12_16` | 3P (P ≥ 3.7·10⁶) under (H) | XII13 + range A, bridges (N) | XII5-type layer + millions of bases | — | computation: never |
| `c12_13` | 9P (P ≥ 10⁶) | XII10 + bridge run (N) | as above | — | computation: never |
| **`c12_32`** | 4P (P ≥ 4·10⁶) | FB (F) + F (F) + XII5 §§0–4 (F) + XII7 Lemma R (F) + XII14 Cor. 4 (F) + XII2 Lemma 5 (N, statement only) | the XII5 window layer, square weights, Lemma R | windows, labels, endpoints, [C12], Gauss-sum lemmas | **≈ 24 legs, kernel seconds: chosen** |
| `c12_34` | 8P (P ≥ 2·10⁶) | eight-bridge (4,051 w) + cofactor-eight (3,443 w) (N) | the same layer + pairs | after round 10: the layer | ≈ 20 legs after round 10 (estimate from word counts; not read) |
| `c12_64` | unit long end ⇒ the unit list | unit-list (F) | TL test, §2's spacing DP, §6 phase cases | round 9's `masterTL`, `split_TL`, rounds, layer I's case checker | DP verification ≥ 7·10⁸ steps (deduplicated over the 128 suffixes and 86 heights, one table for all passes) → ≥ 3·10⁴ h at 160 µs; blocked without a new certificate (new mathematics, would need a referee) |
| `c12_65oS` | ordinary rational shifts, m < 10⁹ | unit-residuals §§2–3 (F) | the interval certificate | PR 144's key covering (79 % of keys) | 68 M rows, 4.66·10⁹ bits: ≥ 10⁵ h; blocked |
| `c12_67` | long non-unit ⇒ Q ≤ 64, \|τ\|/g ≤ 300 | phase-box (F) + NB | NB (track N: `c12_66_of_ledger''`, ledger ≈ 05:00), aliases, blocks, §6 | track N's NB, `master_alias`, `fej_alias`, `tent_shift` | ≈ 20 legs; `off` 1.19·10⁹ terms ≥ 53 kernel h (likely more): inadmissible. Round 9's correction stands: no ×1/2 symmetry |
| `c12_68` | ⇒ the 175-triple table | box-descent (F) | as `c12_67` + groups, sieve | same | ≥ 100 kernel h; ≥ 25 legs |
| `c12_41` | 3·2^i, i ≥ 23 | three-dyadic (P, 5,122 w) | XII5 layer + its own finite bridge | after round 10: the layer | ≈ 25 legs after round 10; finite part not measured |
| `c12_35` | 3^e, e ≥ 16 | ternary-ends (F) | XII5 layer, reflections, middle segments (round 8's `middle_runs`); e = 16–18 by exhaustion | the layer after round 10; round 8's W2 | e ≥ 19: ≈ 20 legs after round 10; e = 16–18 exhaustive: never |
| `c12_40` | 9·2^i, 21 ≤ i ≤ 57 | nine-bridge (F) | XII5 §§1–3 + 2,717,574 digit certificates (5.4 M ends) | after round 10: §§1–3's layer; the leaf model | ≈ 12 legs after round 10 + ≈ 20 kernel h (13 ms per end), ≈ 7 wall h in Mathlib-free streams: **the natural round 11** |
| `c12_39` | 9·2^i, i ≥ 58 | nine-dyadic (F) | XII5 layer, reflections, smooth-ends §5 count, 1,296-case sweep, middle segments | the layer after round 10; round 8's W2; `Half.lean`, `Local.lean` (contributed) | ≈ 25 legs after round 10; kernel minutes |

### 1.3 Why build the XII5 layer now

XII5 §§1–4 (windows, minorant, median mass, certificate, Gauss sums) are the first step of the proofs of
`c12_32`, `c12_34`, `c12_39`, `c12_40` (§§1–3), `c12_41` and `c12_35` (e ≥ 19). No piece of Lemmas 3–8 is in Lean
today (grep: the package names XII5 only for Lemma 1's digit forms in `C70/Bridge.lean`). `c12_32` has the shortest
text on that layer: F is 2,885 words and FB 1,484, with no finite computation. So it is "one field done to the end"
that also leaves the layer for `c12_40` (round 11: about 12 legs and one night of Mathlib-free kernel) and
`c12_34`.

### 1.4 Track N and `c12_66`

Track N's finished groundwork (`master_SL`, `master_alias`, `c12_66_of_ledger''`, NB's checker) shortens the
analytic part of `c12_67` and `c12_68` by about a third. It does nothing for their binding constraint, the kernel
(`off`: 1.19·10⁹ terms). Neither is a short round.

## Part 2. The statements

### 2.0 Files and compile results

All files are under `F12S/sketch/round10/`. They were compiled on eventeo from `~/research/f12s-design10/` with
`LEAN_PATH` read-only on `~/research/f12s-r6/build` (and layer I's build, unused here). The lock was taken at
`nice -n 19`, one call per compile, with the call timeout set to 450 s.

| file | lines | sha256 (16) | compile (UTC, inside the lock) | exit | wall | peak | `sorry` |
|---|---:|---|---|---:|---:|---:|---:|
| `R10Defs.lean` (imports `Windows`, `R6Base`) | 66 | `5cf5432d3aef0b09` | 00:57:00–00:57:05 | 0 | 4.8 s | 6,521 MB | 0 |
| `R10Layer.lean` | 105 | `5b7eb34f1c223dba` | 00:57:51–00:57:56 | 0 | 5.4 s | 6,526 MB | 8 |
| `R10Four.lean` | 92 | `2d0904471e771c67` | 00:58:41–00:58:46 | 0 | 5.3 s | 6,523 MB | 10 (F4 proved from them) |
| `R10Probe.lean` (imports `F12S.Remaining11`) | 10 | `791609ddbd2efd74` | 00:59:41–00:59:46 | 0 | 4.7 s | 6,584 MB | 0 |

Four compiles in all, none failed.

### 2.1 Shared definitions (`R10Defs`; no leg defines them again)

`Field32`, `Eeven`, `Eodd`, `EvenEnds`, `OddEnds`, `Fmin`, `wT`, `DT`, `eX`, `Ucube`, `Vsq`, `cSin2`, `cSin`. Every
window object comes from the package (`Lumen.Address.Window`, `square`, `phase`, `digit`). No helper is shared
between legs except through the frozen statements; helpers carry their leg's prefix.

### 2.2 The statements and their owners

| id | name | text | builder (leg) | est. lines |
|---|---|---|---|---:|
| X0 | `sq_prog` | XII5 Lemma 1 (address form) | A (L1) | 120 |
| X1 | `cert1` | XII5 Lemmas 3, 6; F (1) | B (L2) | 700 |
| X2 | `median_mass` | XII5 Lemmas 4, 5 | C (L3) | 400 |
| X3 | `lemma8` | XII5 Lemmas 7, 8 | D (L4) | 300 |
| X4 | `sq_weight` | F (7), FB (1) | E (L5) | 350 |
| X5 | `sq_mass` | F §3.1, FB §3 | E (L5) | 250 |
| X6 | `lemmaR` | XII7 §6 Lemma R | F (L6) | 350 |
| Z1 | `xii2_lemma5` | XII2 Lemma 5 | G (L7) | 250 |
| E1 | `even_class` | F §2 to (3), FB §1 | A (L8) | 400 |
| E2 | `even_oddq` | F §2.1 | G (L9) | 250 |
| E3 | `even_evenq` | F §2.2, FB §1 | C (L10) | 250 |
| E4 | `even_last` | F §§2.3–2.4, FB §1 | F (L11) | 900 |
| O1 | `odd_class` | FB §2 | D (L12) | 350 |
| O2 | `odd_caseI` | FB §§3, 4 (+ F §3.2 median subcase) | E (L13) | 600 |
| O3 | `odd_caseII` | FB §§3, 5, F §3.3 (digits 1, m − 1) | B (L14) | 600 |
| F1–F3 | `even_ends`, `odd_ends`, `field32_of_ends` | F's introduction | G (L15) | 200 |

### 2.3 Tests before freezing: the text's side conditions against the Lean hypotheses

"(probe)" marks a test run on eventeo (`design10-work/probe10.py` exact, `fb_numbers.py` floating point, run on eventeo at 00:51 and 01:00 UTC).

| statement | text's side conditions | Lean hypotheses | degenerate / vacuous instances; what could be false and how it was tested |
|---|---|---|---|
| X0 | XII5 Lemma 1 (a), (b); carry exception at k = 1 when b ∣ x² | `2 ≤ m`, `1 ≤ x < m`, `ε = ±1`; for ALL addresses | Could be false at the carry exception. It is not: the package's `square` is the digit of a real number, not of `n²`. **(probe)**: 360,000 exact instances (m ≤ 400, both signs, a ∈ [−30, 30]) with `A₀ = −s, ℓ = q₂ + s` (high) and `A₀ = s + 1, ℓ = −s − q₂ − 1` (low): 0 failures. `s = 0` (m ∣ x²) is included |
| X1 | every square label misses every cube label (only square–cube distinctness is used); b ≥ 2; weights ≥ 0 with V(0) ≤ 1 | `Window` (disjointness), `1 ≤ T`, the cube interval inside `[lo, hi]` (`hlo`, `hhi`), addresses in `[A, A + E − 5]`, `v ≥ 0`, mass ≤ 1 | **Vacuous window (round 8's T2 defect):** `hlo`, `hhi` with `T ≥ 1` force `lo ≤ hi`. `S = ∅` or `v ≡ 0`: 0 ≤ RHS, true. Mass > 1 is excluded (the edge bound uses \|V\| ≤ 1). `E < 5`: then `hS` forces `S = ∅` |
| X2 | 2T − 1 consecutive square positions with distinct labels (window injectivity); n₂ = ⌈T/2⌉ | `Window` (inj), `1 ≤ T`, the 2T − 1 addresses inside `[A, A + E − 5]`, `ε = ±1` | `T = 1`: n₂ = 1, mass ≤ b ≤ 2b/T, true. The b_j distinctness follows from the a_i (XII5 §3), no extra hypothesis |
| X3 | 1 ≤ h ≤ 2m − 1; T ≥ 1; θ > 0 for (ii) | `1 ≤ h ≤ 2m − 1`, `1 ≤ T`, `0 < θ` in the (ii) conjunct; `r = 1` conjunct | `h = m`: ℓ = 1, r = 1, `U = D_T(hX/m²)` (U is then a pure linear phase). `θ = 0` is excluded from (ii) |
| X4 | the periodic extension of `f(t)e(ht/b)` from [0, 1] is continuous (f(0) = f(1) = 0) with summable coefficients; the weights on 2T − 1 consecutive addresses | `hprog` (X0's form), `1 ≤ T`, `ε = ±1`, `f ∈ {sin², sin}` | Derivation re-done on paper: `e(−hy/b) = e(−hA₀/b)e(−hℓ_a/b)`, `−hℓ/b = −hℓ/m + (h/b)(ℓ/m)`, coefficient at `i` = `c(i − h/b)`, the progression gives `D_T((h − i)s/m)`; true for every `h ∈ ℤ` |
| X5 | Σ_k F(t + k) = 1; Σ_l D_T(ls/m) = m/T needs gcd(s, m) = 1 and T ≤ m (only κ = 0 is a multiple of m) | `Nat.Coprime s m`, `1 ≤ T ≤ m`, the uniform bound `L` with summability | **Added while drafting:** `T ≤ m` (for `T > m` the orthogonality sum exceeds m/T); in the use T < .26P < m |
| X6 | M odd prime, M ∤ α, M ∤ s, 1 ≤ T_i ≤ M | all as hypotheses | **(probe)**: 400 random instances with M ≤ 23, exact counts: worst \|count − main\| / bound = .458. `C(t, 2)` is written `t(t − 1)/2` (exact in ℤ) |
| Z1 | 4 ∣ m, a and c even, n nice | `4 ∣ m`, both nonzero, `16·10⁶ < m`, the two-run digit list, `Nice` | **Weakened on purpose:** `c ≠ 0` and `16·10⁶ < m` are added. The text may not need them, but our use has them (c = 0 is excluded by `endpoints` and C12.0). Not tested numerically; the proof was not read in full (risk 3) |
| E1 | an end ≥ ⌈P/2 + 140⌉ of an even digit; P/4 < T < .251P; the median cost < .065 | `P.Prime`, `4·10⁶ ≤ P`, `x` even in [1, 4P), the end | **(probe)**: at P = 4,000,037, T/P = .25002, median 2b√P/T² = .0640 < .065; `.065 + 7·.05 < .5`. P ∣ x (x = 2P): the end is ≤ 5 by the square period, so the hypothesis is vacuous, consistent |
| E2 | q odd, \|t\| ≤ 12, the two pairs fit in E − 6 positions | as E1 + the relation | q = 1, t = ±12 is the extreme case: "8\|t\|(q(e+8) − 2λ)/P < 1/2" holds (`8·12·(7·10)/P` ≈ .0017) |
| E3 | (2.2) margins `.065 + (2.55/4)²(.92+.51/4+.11/9) + 10⁻⁶ < .5`, `.065 + .51·.84 + 10⁻⁶ < .5` | as E1 + the relation, q even | **(probe)**: .4957 and .4934 |
| E4 | `Y = Pa + ε`, a odd, h even; Lemma R with M = P; `(H/P)(S/P)M√P > 1 + 8/√P` | as stated | The special case `s′ ≡ 1 (mod P)` (h = P + ε) is inside E4. FB's numbers (two arcs .29P − 9, .79P − 9; `60³ + 40³ < P`; `.0249·min(.0499, .2489·.13)·2000 > 1 + 8/2000`) are checked by `norm_num` in the leg |
| O1 | T/P ∈ (.1499, .15), b/T < 26.7; median < .357; Σ 2W(jP/b) < 3.51; \|τ\| ≤ 121 | as stated | **(probe)**: at P = 4,000,037: median .3556 < .357 (**the tightest margin of the round, 0.4 %**), Σ 2W = 3.5000, τ bound 120.25 |
| O2 | (3) < .179 (sin²), Case I `.179 + .708·max(3.01·.025, .84·.086) + 10⁻⁶ < .245` | as stated | **(probe)**: .1781 and .2323 < .245 |
| O3 | (3) < .196 (sin), \|τ\| ≤ 15 then cube; `.623/2 > .196 + .501·.227 + 10⁻⁶`; digits 1, m − 1 | as stated | **(probe)**: .1951 and .3097 < .3115. x = 1 and x = m − 1 have τ = ±1: handled by F §3.3's direct collisions |
| F3 | (P/2 + 140) + (3P/10 − 150) < ⌈(4P + 1)/5⌉; Cor. 4; c = 0 and m by endpoints | `∀ P` prime ≥ 4·10⁶: `EvenEnds P ∧ OddEnds P` | **(probe)**: the length count over 200,000 consecutive P from 4·10⁶: least slack 11, no violation. P = 4·10⁶ itself is not prime, so m > 16·10⁶ (the `endpoints` hypothesis) |

### 2.4 The hand-over chain (each arrow a frozen statement; nothing but `x`, `P` and relations crosses a leg)

```
F4 c12_32_R10 ⇐ F3 field32_of_ends ⇐ (F1 even_ends, F2 odd_ends) for every prime P ≥ 4·10⁶
F3 also uses Z1, Next.c12_0_holds, F12S.endpoints
F1 ⇐ E1 → (E2 | E3 → E4)
F2 ⇐ O1 → (O2 | O3)
E1, O1 use X0–X3, Window.high/low;  E4 uses X0, X6;  O2, O3 use X0–X5
```

There is no numeric ledger. Every constant is a closed inequality checked by `norm_num` inside the leg that uses it,
which needs only π bounds from Mathlib.

## Part 3. The numeric interface

None as a family. Each leg proves its scalar inequalities in place with `norm_num` and Mathlib's
π bounds (`Real.pi_gt_d20`, `Real.pi_lt_d20`, as round 6). Examples: `.854·1.17·26.7²/4000 + 8/b³ < .179`; the sums `Σ 2W(jP/b)` for j ≤ 7 at
general P are bounded by the Lipschitz argument of the text, not evaluated. **Kernel time: seconds per file.
Peak memory: 6.5–7 GB per Mathlib-importing compile** (all files of this round import Mathlib through the
package). No Mathlib-free family is needed, so nothing runs outside the lock.

## Part 4. Legs, milestones, kill criterion

| leg | builder | file | proves | imports | can start | legs |
|---|---|---|---|---|---|---:|
| L0 | A | `R10Defs` (verbatim copy, first action) | — | — | at once | 0.1 |
| L1 | A | `R10X0Prog` | X0 | `R10Defs`, `Labels` | after L0 | 0.5 |
| L2 | B | `R10X1Cert` | X1 | `R10Defs`, Mathlib Fourier/Poisson | after L0 | 2.5 |
| L3 | C | `R10X2Median` | X2 | `R10Defs`, X0 (as hypothesis until L1 is DONE) | after L0 | 1.5 |
| L4 | D | `R10X3Gauss` | X3 | `R10Defs` (the proofs of `lemmaC`, `fej_alias` as models) | after L0 | 1 |
| L5 | E | `R10X4Sq` | X4, X5 | `R10Defs` | after L0 | 2 |
| L6 | F | `R10X6LemR` | X6 | `R10Defs` | after L0 | 1.5 |
| L7 | G | `R10Z1Lem5` | Z1 | `R10Defs`, `Next/C0` | after L0 | 1 |
| L8 | A | `R10E1Class` | E1 | L1–L4 (as hypotheses until DONE) | after L1 | 1.5 |
| L9 | G | `R10E2Odd` | E2 | `R10Defs`, windows | after L7 | 1 |
| L10 | C | `R10E3Even` | E3 | X1–X3 | after L3 | 1 |
| L11 | F | `R10E4Last` | E4 | X0, X6 | after L6 | 2.5 |
| L12 | D | `R10O1Class` | O1 | X0–X3 | after L4 | 1.5 |
| L13 | E | `R10O2CaseI` | O2 | X0–X5 | after L5 | 1.5 |
| L14 | B | `R10O3CaseII` | O3 | X0–X5 | after L2 | 2 |
| L15 | G | `R10F3Final` | F1–F3, then F4 compiles | all | after L9 (others as hypotheses) | 1 |
| L16 | A or G | integration (the structure without `c12_32`) | — | all | after L15 and the INT11 integration | 1 |
| L17 | auditor | rebuild from empty | — | — | after L16 | 1.5 |

**≈ 24 legs, 7 builders.** No builder waits at the start: L1–L7 need only `R10Defs`. Critical path: L0 → L2 (X1) →
L14 (O3) → L15 → L16 → L17, about 8 legs. With the measured rates (1 h 43 min for 21 legs, about 3 h for 26 legs,
7 builders each) the wall estimate is **2.5–4 h**. The lock is the shared resource: each builder compiles in batches
through the director's driver, under two minutes per file.

**Milestones and README wording.**
- **M1** (L1–L7): the XII5 layer, Lemma R and XII2 Lemma 5 compiled without `sorry`. Progress; nothing in the
  README.
- **M2** (L8–L14): `EvenEnds P` and `OddEnds P` for every prime P ≥ 4·10⁶. Progress; nothing in the README.
- **M3** (L15, L16): `c12_32_R10 : Field32` with no hypothesis, integrated. The README says "`c12_32` built, not
  audited" until L17. After the audit it says "proved in Lean from its written proof (four-bridge on cofactor-four,
  with XII5 Lemmas 1–8, XII7 Lemma R, XII2 Lemma 5)".
- **At every milestone** the package remains a Lean check of the assembly from its remaining hypotheses, not a Lean
  proof of conjecture 12.

**Kill criterion.** Stop the round and hand back to the director if any of these happens:
- X1 or E4 is not compiled after 3 hours of one builder's work;
- a frozen statement is found false in a way that needs a change to the text's mathematics, not merely a missing
  side condition;
- the round passes 6 wall-hours without M2.

In any of these cases, integrate nothing.

## Part 5. Risks

1. **X1** needs the Fourier transform of `sinc²(2z)/(1 − 4z²)` and a Poisson periodisation with a compactly
   supported transform. Mathlib has `Real.tsum_eq_tsum_fourierIntegral` with decay hypotheses. The transform itself
   is an elementary but long computation (XII5 Lemma 3 (ii)).
2. **E4** combines F §2.3's rounding arithmetic with Lemma R and the special class `h = P ± 1`. It is the longest
   text step: 900 lines estimated, and C6 in round 9 came out 2.6× its estimate.
3. **Z1:** I have read only the statement of XII2 Lemma 5. Its hypotheses are weakened (c ≠ 0, m > 16·10⁶) to what
   our use supplies.
4. **O1's median margin is 0.4 % at the least P** (.3556 against .357). `norm_num` must get the scalar exactly. The
   leg must use the text's chain (`2b√m/T² ≤ 2·26.7²/4000`) with exact rationals.
5. **The calibration of my estimates.** Kernel estimates were 7× too low for NB. Analytic leg estimates were close
   (the expansion took 23 min against 2–4 h estimated). This round has no kernel family, so only the leg estimates
   matter.

## Rule log

- **Lean:** compiled only on eventeo from `~/research/f12s-design10/` through my wrapper (the lock, `nice -n 19`,
  inner `timeout 120`, call timeout 450 s, one compile per call). Four compiles between 00:57 and 00:59 UTC.
- **Probes:** two Python probes in my eventeo directories at `nice -n 19`, each under 2 min.
- **ivory:** reading and writing only. Nothing under `/tmp`.
- **Not touched:** no other process, no builder or auditor file, no package file. No subagents.

## Amendment 1 (2026-12-24, 01:15–01:22 UTC): three statements added after the reading audit `r10-work/AUDIT-R10.md`

The auditor found no frozen statement false or stronger than its text. Three were WEAKER than their consumers
need (D1–D3). Nothing frozen is changed. Three statements are ADDED in `F12S/sketch/round10/R10Amend1.lean`
(72 lines, sha256 `30e8edb199e3977f`). It compiled at the first attempt: one call, 01:18:59–01:19:04 UTC inside the lock,
exit 0, 4.9 s, 6,527 MB, 3 `sorry` (one per statement).

### A.1 What is added, why, owners

| new | gap it fills | consumer | owner | old statement |
|---|---|---|---|---|
| **X5b `sq_mass_par`** | D1: FB §3 (2)'s parity saving. With `Even m` (b odd), weighting even `h` by 1/√2 costs `((1 + 1/√2)/2)·L·m/T` instead of `L·m/T`. The proof is X5's plus `Σ_{k even} F(t+k) = Σ_{k odd} F(t+k) = 1/2` (from `F(a) + F(2 − a) = 1/2`) | O2, O3 (both (3) bounds) | **G** (lightest load: L7, L9, L15) | X5 is no longer used by any consumer. Leg E may drop it; if it is already proved it stays as a lemma outside the final theorem's closure |
| **X2b `median_struct`** | D2: the median weights made explicit. `I` and `J` are threshold sets of `aᵢ = [ℓ + (a₀+i)s]ₘ` and `bⱼ = [js]ₘ` (top or bottom `n₂`), `v` is the law of `a₀ + i − j`, `\|V(h)\| = \|P(h)\|·\|Q(h)\|`, and the mass bound holds | O2's subcase `\|s\|ₘ < 100` (geometric sums on at most six runs) | **C** (owner of X2) | X2 stays: E1, E3, O1, O3 use only existence and mass. X2 is a corollary of X2b |
| **X4b `sq_expand`** | D3: the expansion as an identity, `e(hA₀/b)·V(h) = Σᵢ c(i − h/b)·Σ_κ w_T(κ)·e((i−h)(ℓ + (a₀+κ)s)/m)` (`HasSum`) | O2: `V(0) > .49` (sin²). O3: `V(0) > .623` (sin). Both are LOWER bounds | **E** (owner of X4) | X4 stays: the upper bounds `\|V(jP)\|`, `\|V(m)\|`. It is a corollary of X4b |

**D3 also hits O2**, which the audit did not say: case I's `V(0) ≥ (1 − D_T(s/m))/2 > .49` is a lower bound too.
X4b supplies it: at h = 0 the sin² coefficients are `c(0) = 1/2`, `c(±1) = −1/4`, and the rest vanish.

### A.2 Tests before freezing (`design10-work/probe_amend.py`, eventeo, 01:15:33–01:15:59 UTC, floating point)

- **Parity identity:** `|Σ_{k even} F(t+k) − 1/2|` ≤ 1.1·10⁻¹⁶, and the same for odd k, on 4,000 values of t.
- **X5b** on six small instances (m = 20, 36, 64; sin² and sin; true |c|; L computed on a grid; |i| ≤ 3000): LHS
  3.73, 4.67, 6.41, 4.33, 5.43, 7.30 against the bounds 3.80, 4.79, 6.55, 4.45, 5.66, 7.78. All hold. The plain X5
  bound is 17 % larger.
- **X4b** at m = 30, both signs ε, sin² and sin, h ∈ {0, 1, 5, 30, 31, −7}: the identity agrees with direct
  evaluation to 1.6·10⁻⁶ (sin²) and 1.7·10⁻³ (sin; truncation at |i − h| ≤ 60, coefficients ~ u⁻²). The sign
  convention `e(+hA₀/b)` is confirmed.
- **The consumers' totals, recomputed from the frozen and amended statements only** (X3 for |U| ≤ γ(h)·√m/T at
  P ∤ h, since r ≤ m/2 for even h; X5b; X4/X4b; the text's scalar constants .708, 3.01, .84, .025, .086, .501, .227,
  each proved inside its leg):

| quantity | value | needed |
|---|---|---|
| case I, (3) | .854·1.17·26.7²/4000 = .17798 | — |
| case I, total (q = 1) | .17798 + .708·3.01·.025 = **.23126** | < .245 (`V(0)/2`, from X4b) |
| case I, total (q ≥ 3) | **.22913** | < .245 |
| case II, (3) | .19502 | — |
| case II, total | .19502 + .501·.227 = **.30875** | < .3115 (`V(0)/2`, from X4b) |
| without the parity factor (the frozen X5 alone) | .26180 and .34221 | **fail** (as the audit found) |

My own `fb_numbers.py` had silently assumed the factor .854. That was the defect behind D1. The frozen statements
now supply it.

### A.3 The other consumers, checked once more for numbers that no frozen statement supplies

- **O1:** median cost from X2's mass and X3's `√r/T`; Σ 2W ≤ 3.51 and the inversion θ are in-leg scalars. Covered.
- **O2:** (3) from X5b; `V(0)` from X4b; `|V(jP)|` from X4 plus the leg's separation arithmetic and `|c(u)| ≤ .17/|u|³`;
  the median subcase from X2b. **L = 1.17** (FB §3.2's dilated sum) belongs to O2's leg, not to a frozen statement.
- **O3:** the same, with **L = 1.282** in O3's leg. Cube–cube distinctness at x = m − 1 comes from `hend` (N2).
- **E3:** `D_T(lt/(2P)) ≤ (2.55/(l|t|))²` from X3's `r = 1` conjunct plus an in-leg sine bound. Covered.
- **E4:** Lemma R (X6); `M > .13` needs `Σ_r D_S(r s′/P) = P/S`, the same orthogonality as inside X5. That stays in
  E4's leg (state it there with the prefix `e4_`).
- **E1:** as O1.

No other cross-leg number is missing.

### A.4 N1, N2 in one line each

- **N1 (F3):** `c = 0` and `a = m` cannot be closed by `endpoints` alone. Use `not_JGe_zero`, `not_KGe_top`,
  `not_JGe_top` from `r8-work/src/R8SFinal.lean` (import them; do not copy), as the text uses `J(0) = 0`,
  `K(m) = 2`. Z1's extra `c ≠ 0` is then harmless.
- **N2 (E2, O3):** `Window` carries no cube–cube distinctness. Take it from `hend` (`HighOK`/`LowOK` Nodup through
  `fracDig_eq_lab`, `dig_low_eq_lab`, `cube_eq`). No statement changes.

### A.5 Legs after the amendment

| builder | added | removed | change in the leg count |
|---|---|---|---|
| C | X2b (L3b) | — | +0.5 |
| E | X4b (in L5) | X5 | ±0 |
| G | X5b (L7b) | — | +1 |

Total ≈ 25 legs. The critical path is unchanged: X5b (G) and X4b (E) must be DONE before O2 and O3 close.
Until then those legs start against the new types as explicit hypotheses (brief rule 6).
