# F12S, round 12: blueprint for the field `c12_39` (base 9·2^i + 1, i ≥ 58)

The package `F12S/conj12s/` is a Lean check of the assembly of conjecture 12 from its remaining hypotheses. **It is
not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

## State and next step

- **Started:** 2026-12-24 03:58 UTC (first `date -u` of the designer of round 12, working alone).
- **Last update of this section:** 05:06 UTC.
- **Field chosen: `c12_39`** (base 9·2^i + 1, i ≥ 58; text `contrib/lumen/nine-dyadic/PROOF.md`). Reasons in Part 1.
- **Read in full:** the brief's reading list (7 files); the three candidate texts (nine-dyadic, nine-bridge,
  three-dyadic `PROOF.md`); nine-dyadic `NOTES.md`, `Half.lean`, `Local.lean`, `audit.py`, `sweep.py`; XII5 §§0–4
  (Lemmas 1–8); XII8 §§0–2 (Lemmas 1–4, Corollary 4′); XII14 §2 (Lemma W); smooth-ends §5; the Lean of
  `Lumen/Address.lean`, `Windows.lean`, `F12S/Defs.lean`, `C70/Bridge.lean` (the two injectivity lemmas),
  round 10's sketch and `R10X1Cert`, `R10X3Gauss`, `R10F3Final`, `R10Z1Lem5`, the headers of `R10E4*`, round 8's
  `R8SDefs`, `R8SMiddle` (statements), `R8SFinal` (statements).
- **Done (04:12 UTC):** the choice (Part 1); the reading of every text the proof rests on; the inventory of the Lean
  that exists (Part 2, step table).
- **Done (04:32 UTC):** two tests before freezing, both PASS (scripts and outputs in `F12S/design12-work/`):
  T1 `tab5.py` (my own implementation of ND (5); reproduces the text's lists: 28, 19, 8 pairs for d = 1, 8, 9,
  max q = 32, max |t| = 71; **tightest margin .000344** = .44 − S at d = 1, q = 5 and at d = 8, q = 40, so the
  numeric leg needs sine values to about 1e-6); T2 `arc.py` (my own exact-rational port of ND §5's interval
  certificate, which is the definition `ArcOK` of the sketch: 108 shapes, 1,296 cases all certified, 2 with the
  shift ±1/16, k₀ ≤ 12, **least interval length .0104167 against the required .01**, period 6 in i confirmed at
  i + 6, i + 12, i + 600). Round 11's sketch read at 04:22 UTC: only `R11Defs.lean` is published (its `Ugen`,
  `Fcut`, `cut7`, `triW`, `triPer` are the same objects as mine); my sketch does not import it (reasons in Part 3).
- **Done (05:06 UTC): the sketch compiles on eventeo** (`~/research/f12s-r6/src/R12*.lean`, the same bytes as
  `F12S/sketch/round12/`, sha256 compared): `R12Defs` (exit 0, 21.1 s, 6,572 MB), `R12Half` and `R12Local`
  (byte-identical copies of the contributed `Half.lean`, `Local.lean`; exit 0; standard axioms), `R12Layer` (exit 0,
  5.4 s), `R12Ends` (exit 0, 5.3 s), `R12Final` (exit 0, 5.3 s; **`c12_39_R12 : Field39` is proved there from the
  frozen statements**), `R12Probe` (no error; `Field39` is Expr-equal to the type of the field `c12_39`; 31
  existing declarations `#check`ed; 38 sample rows of the interval table and the lists evaluated in Lean, equal to
  the scripts). 36 frozen statements with `sorry`, 3 proved in the sketch (`tab_split`, `cube_end`, `no_end_12`)
  besides the final theorem.
- **Slip (05:03 UTC), reported in Part 7:** my first two compiles of `R12Probe` carried a 1,296-row literal; the
  second ran for nine minutes inside the shared lock (another agent's batch `nice1-audit/batch.sh` waited that
  long) until I killed my two recorded PIDs (28249, 28250). The probe now has 38 rows and compiles in seconds.
- **Next step:** tests T3–T9 (`design12-work/`: the two reflections on scaled instances, `quad2`, `count2`,
  `mass2`, the chain of constants = the consumer check script `chain.py`; T9 = actual square–cube collisions for
  the 216 shape/side cases at i = 58 on eventeo), then Parts 3–7 of this file and `BRIEF-LEG12.md`.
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
separate layers. After reading the text in full my count is larger (Part 4). It is the longest round so far.

## Part 2. The text, step by step, against the Lean that exists

Text: `contrib/lumen/nine-dyadic/PROOF.md` (ND), §§1–6, read in full, with every text it cites for a step it
uses: XII5 §§0–4 (Lemmas 1–8), XII8 §§0–2 (Lemmas 1, 3, 4), XII14 §2 (Lemma W, the model of ND §2), smooth-ends §5
(the model of ND §4), XII2 §0 [C12] (in Lean: `Next.c12_0_holds`). "Exists" was checked by grep in
`F12S/conj12s/` and `F12S/r*-work/src/` and by `#check` in the sketch (`R12Probe`).

| ND step | what it needs | exists in Lean (module: name) | new in round 12 (statement) |
|---|---|---|---|
| §1 [C12]: L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c) | — | `F12S.Next.C0`: `c12_0_holds` | — |
| §1 endpoints 0, m | bounded ends | `R8SFinal`: `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`, `KGe_mono`, `JGe_mono` | — |
| §1 square and cube labels of an end; distinctness | XII5 Lemmas 1, 2 | `Windows`: `Window.high`, `Window.low` (square–cube, square–square); `F12S.C70.Bridge`: `highOK_inj`, `lowOK_inj` (cube–cube); `Labels`: `cube_eq`, `square_eq`; `R10X0Prog`: `sq_prog` | G1 `seg_high`, G2 `seg_low` (the three kinds of distinctness in one structure `Seg`) |
| §1 l ≤ m/g + 4, g ≤ 11, the three rows | period of the square labels | `Windows`: `Window.period`, `Window.g_bound` | F1 `end_rows` |
| §1 the interior segments X₇, X₁ | XII8 §0, Lemma 1 (p = 3), Lemma 3 (a, b, d) | `R8SMiddle`: `mid_cube_digit`, `middle_runs` (X₁ only, with the high square of `a`); `R8SDefs`: `cubeCoef`, `Fmid` | S1 `seg_x1` (from round 8, plus cube–cube distinctness and the form (1)), S2 `seg_x7` (new: the top segment) |
| §1 (1): F(k) = X·C(k,2) + dWk + ηXk/m + const | — | `Labels`: `phase` (ends: W = 0, η = 1) | `Fq` (definition), G0 `phase_Fq` |
| §2 integer test | XII14 §2 adapted to (1) | no general form (`R10E2Odd` is F §2.1 at 4P only) | R1 `refl_int` |
| §2 half-integer test, d = 8 | `Half.lean` (contributed, compiled by the contributor on Lean 4.36.0) | not in the package | copy `R12Half` (byte-identical), R2 `refl_half` (centre, window lengths, sizes, bridge to `digit`) |
| §3 (3): certificate and mass | XII5 Lemmas 3–6 | `R10X1Cert`: `cert1` (END phase only); `R10X2Median`: `median_mass` | C1 `seg_cert` (the certificate for a general cube phase, folded to h ≥ 1) |
| §3 (4): three bounds of \|U\|, the expansion | XII5 Lemmas 7, 8; XII8 Lemma 4 (general linear term) | `R10X3Gauss`: `lemma8` (END phase only), `x3_expand` (Lemma 7, general) | G3 `quad_bounds` (general quadratic phase; also used by §4.2) |
| §3 h/m = p/ℓ, e₀, r, N; r odd ⇔ h = jm/K | arithmetic of 9·2^i | — | C2 `even_red`, C3 `odd_red` |
| §3 even r: \|U\| < .0013 | (4), inversion, integer test | — | C4 `even_small` |
| §3 odd r: one index with \|U\| ≥ .003, the relation qZ = mH + t | (3), (4) | — | C5 `odd_rel` |
| §3 (5) | (3), (4), Lemma 7's expansion, the Lipschitz bound of 2f | — | C6 `five` |
| §3 "Exact bounds": the lists of 28, 19, 8 pairs | `audit.py` (rational enclosures) | — | N1 `tab_complete` (sine enclosures on the grid j/72 and the rational table check) |
| §3 summary | — | — | C7 `pairs` |
| §4.1 common interval, rounding rule (6) | — | `Address`: `lemmaA` (the rounding rule in address form); `R10E4Dig`, `R10E4Choice` (the model at 4P) | inside K5 |
| §4.2 quadratic bound (8) over a power of two | XII5 Lemma 8 for a general quadratic | — | K2 `quad2` (from G3) |
| §4.3 count | orthogonality | `R10X6LemR`: `lemmaR` (PRIME modulus only) | K1 `count2` (any modulus, the bound (8) as hypothesis) |
| §4.3 mass M > .05 | separation of v₁y² | `R10E4Mass` (model, prime modulus) | K3 `mass2`, K4 `sep_noncube` |
| §4 conclusion | — | — | K5 `count_end` |
| §5 shapes x = αm + e | cubing permutes units mod 2^k | — | V1 `cube_shape` |
| §5 table of 1,296 intervals, period 6 in i | `sweep.py` | — | `ArcOK` (definition), V2 `arc_all` |
| §5 hitting the interval | — | `Address`: `lemmaA` | V3 `arc_hit` |
| §5 conclusion | — | — | V4 `cube_end` |
| §6 residues modulo 512 | — | `Local.lean` (contributed): `obstruction` | copy `R12Local` (byte-identical) |
| §6 digit sum n²(n + 1) ≡ 0 (mod 512) | XII2 | `F12S.PropV`: `nice_sum` (as used in `R10Z1Lem5`) | inside F5 |
| §6 assembly | — | — | F2 `no_end_12`, F3 `end_row3`, F4 `interior`, F5 `field39_of_parts`, F6 `c12_39_R12` |
