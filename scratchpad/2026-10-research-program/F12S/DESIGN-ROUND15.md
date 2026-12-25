# F12S, round 15: blueprint for the second half of the field `c12_41` (base 3·2^i + 1, i ≥ 58)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. It is NOT a Lean proof of conjecture 12, and no file of this round may say or suggest that it is.
Round 15 proves `c12_41b_R15 : Half41b` (TD §§5–8), the half that round 14 left.

Paths are relative to `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.
TD is `~/projects/niceness-conjectures/contrib/lumen/three-dyadic/PROOF.md`.

## State and next step

(Current state only. Written 2026-12-25 00:20 UTC.)

- **The design is complete; the hand-back follows this entry.** Frozen: the top (`c12_41b_R15 : Half41b` through the new
  `R15F9Half`; `c12_41_R15 : Field41` unchanged), 29 statements (21 restated from round 12, 8 new), of which 20
  are legs with one stub module each and 9 are proved by the designer over the stubs; 30 frozen files in
  `sketch/round15/`, 3 generated modules in `design15-work/runs/`; the final chain as data (33 modules). No part
  of TD §§5–8 is an open hypothesis.
- **Compiled** on eventeo (four recorded chains, last end 00:16:50 UTC on 2026-12-25): every frozen module
  `EXIT 0`; reference hashes in `design15-work/types15.txt`; hash list `design15-work/SHA256SUMS`.
- **Nothing of the designer runs.** The hold file `~/research/keep-up.f12s-design15` was removed at 00:20:27 UTC
  on 2026-12-25. What stays on eventeo: Part 9.1.
- **Next step (not the designer's):** the builders' brief for three builders (Part 7), or an audit of this
  design first. For the director: the attribution line in `R15Local.lean` (Part 9.1).

## Part 1. What the round is

Round 15 proves `c12_41b_R15 : Half41b` (no nice two-run number in base 3·2^i + 1 for i ≥ 58), the half that
round 14 left as the one placeholder of `c12_41_R15 : Field41`. The text is TD §§5–8; its nearest built relative
is round 12 (`c12_39`, base 9·2^i + 1, ND §§3–6): TD §5 is ND §3 with other constants, TD §6 is ND §4 with a
square step that can be three and a thinner arc, TD §7.1 is ND §5 without the factor three. **New against
round 12** are: the two thresholds E and E′ (TD preamble and §8, first sentence), TD §7.2 (the digits 3 and
m − 3 by explicit labels) and TD §8 (the equality of the run digits from four signed conditions modulo 2^i,
through the contributed `Local.lean`, in place of round 12's residues modulo 512 and digit sum).

Nothing of TD §§5–8 is left as an open hypothesis of the round: every step is frozen (Part 3.3), and the three
new parts are derived step by step in Part 5.

## Part 2. The frozen top

The top exists since round 14 and is unchanged: `sketch/round14/R15F9Field.lean` proves
`c12_41_R15 : Field41 := c12_41_of_halves c12_41a_R14 c12_41b_R15` (`Field41 = ∀ i, 23 ≤ i → NoTwoRun (3·2^i + 1)`,
`Half41b = ∀ i, 58 ≤ i → NoTwoRun (3·2^i + 1)`, both in `R14Defs`).

- **Checked that it still holds.** On 2026-12-24 at 23:56 UTC the unchanged round-14 files `R15F9Half` (the
  stub) and `R15F9Field` were recompiled through `compile.sh` over round 14's built modules, each with `EXIT 0`
  (the coordinator's order: their build was older than the modules they import). The frozen probe `R15Axioms`
  (compiled over them, `EXIT 0`) checks `Field41` and `Half41b` against their unfolded forms by `rfl` and prints
  the axioms: with round 14's stub of the half in place, the three standard axioms and the placeholder's.
- **The design changes `R15F9Half.lean`, and only at the final chain.** Round 14's file of that name is a stub
  (`import R14Defs`, one placeholder). Round 15's file `sketch/round15/R15F9Half.lean` has the same name,
  namespace and statement, the import `R15F8Half`, and the proof `F12S.R15.c12_41b_legs`. Builder 3 puts it in
  place in the final chain and recompiles `R15F9Field` (unchanged) over it. **The designer did not overwrite the
  shared `R15F9Half.olean`**: the new text was compiled under the test name `R15T9Half`, with a test top
  `R15T9Field` and a probe (`design15-work/tests/`), and the test builds are removed again (Part 9).
- `R15F8Half.lean` proves `c12_41b_legs : Half41b` from the leg statements (no placeholder of its own).

## Part 3. The text against the Lean that exists, and the frozen statements

### 3.1 The files

`sketch/round15/` (frozen; 30 files):

| file | kind | content |
|---|---|---|
| `R15Defs.lean` | definitions, frozen | `Tested41`, `rg41`, `w24`, `S7q`, `Adm41`, `Tab41`, `CubeTab41`, `NonCube41`, `E0c`, `wrow`, `lamc41`, `lstr41`, `Rcn41`, `Shape41`, `arcLen41`, `ArcOK41`; imports `R14Defs` |
| `R15Local.lean` | contributed, byte-identical copy | `contrib/lumen/three-dyadic/Local.lean` (`cmp`: identical): `short`, `middle`, `diagonal` |
| 20 stub modules | one per leg | one frozen statement each, its import list, a placeholder as proof (Part 6.1) |
| `R15F3Short.lean`, `R15F4Int.lean`, `R15F8Half.lean` | proved in the sketch | `f3_short`, `end_short41`; `interior41`; `cube_end41`, `no_end_12_41`, `cube3_end41`, `no_end3_41`, `c12_41b_legs` |
| `R15F9Half.lean` | the new top of the half | `c12_41b_R15 : Half41b := F12S.R15.c12_41b_legs` |
| `R15Check.lean`, `R15Dump.lean` | generated (`design15-work/mkcheck15.py`) | 29 `example`s with the verbatim types; 29 type hashes |
| `R15F9Field.lean` | round 14's top, byte-identical copy | `c12_41_R15 : Field41` |
| `R15Axioms.lean` | the final probe | the top's type against its unfolded form; `#print axioms` of the top and of the half |

`design15-work/runs/` (generated by `mkgen15.py`, proved by evaluation, compiled by the designer):
`R15N1bCore.lean`, `R15N1bTab.lean` (N1b `tab_complete41`), `R15V2T58.lean` (the 32 certificates).

**Imports (audit note N1 of round 14), checked for every stub:** each of the 20 stub modules has the line
`import R15Defs` (asserted by `mkstubs15.py` when it writes the file, and again by `grep` over the folder: 20 of
20), so `2 ^ i` in a stub and in its consumers is the same term; `R15Dump`'s hashes over the stubs are the
reference (`design15-work/types15.txt`, Part 8). **No stub header contains the keyword of the placeholder** (each stub file contains it
exactly once, as its proof: asserted by `mkstubs15.py`).

### 3.2 The text, step by step

| TD | step | Lean | status |
|---|---|---|---|
| §1 | positions, labels, the windows of an end | package `Lumen.Address.high`, `low`; round 12 `seg_high`, `seg_low`, `phase_Fq` | verbatim (general m) |
| §1 | the rows `x = y, 2y, 3y` | round 14 `end_rows41` (proved, i ≥ 23) | verbatim |
| §1 | an end is a tested phase | F1b `end_tested41` | restated (`R12F1Rows`) |
| §1 | the interior segments X₇, X₁ | S2 `seg_x7_41`, S1 `seg_x1_41` | restated (`R12S2Seg`, `R12S1Seg`) |
| §2 | integer test | round 14 `refl_int41` (proved, i ≥ 5, any `c₁`, `η = ±1`) | verbatim |
| §2 | half-integer test, d = 8 | R2 `refl_half41`, on the contributed `half` | restated (`R12R2Half`) |
| §3 | (3), the certificate of a segment | round 12 `seg_cert` | verbatim (general m) |
| §3 | (4), the three bounds and the expansion | round 12 `cube_bounds`, `quad_bounds` | verbatim |
| §5 | even r: `\|U\| < .0012` off the grid | C4 `even_small41` | restated (`R12C4Even`) |
| §5 | (3) split into grid and rest | C4b `grid_cert41` | restated (`R12C4bGrid`) |
| §5 | odd r: `qZ = mH + t`, `q ≤ 47`, `\|t\| ≤ 200` | C5 `odd_rel41` | restated (`R12C5Odd`) |
| §5 | (7) | N1a `w24_le`, C6 `seven41` | restated (`R12N1a*`, `R12C6Five`) |
| §5 | "Exact bounds": the necessary table | N1b `tab_complete41` (**proved**, generated) | restated (`R12N1b*`) |
| §5 | summary: a tested phase has a pair of the table | C7 `pairs41` | restated (`R12C7Pairs`) |
| §6.1 | rounding rule (8), `k₀`, the arc (9) | K5a `count_setup41` | restated, **new parameters** (Part 5.4) |
| §6.2 | (10) | round 12 `quad2` | verbatim |
| §6.3 | the count | round 12 `count2'` | verbatim |
| §6.3 | separation of the noncube ratios | K4 `sep_noncube41` | restated (`R12K4Sep`) |
| §6.3 | `M > .003` | K3 `mass41` | restated (`R12K3Mass`) |
| §6 | conclusion | K5 `count_end41` | restated (`R12K5End`) |
| §7.1 | 16 shapes | V1 `cube_shape41` | restated (`R12V1Shape`) |
| §7.1 | "Table": 32 certificates, period one | V2 `arc_all41`; `v2_T58p`, `v2_T58n` **proved** (generated) | restated (`R12V2*`) |
| §7.1 | "Hitting the interval" | V3 `arc_hit41` | restated (`R12V3Lem`, `R12V3Hit`) |
| §7.1 | conclusion | V4 `cube_end41` (**proved** in the sketch) | restated |
| §§5–7.1 | no end of length E for d = 1, 8 | F2 `no_end_12_41` (**proved** in the sketch) | restated |
| §7.2 | q = 1, \|t\| = 9: the digit is 3 or m − 3 | W0 `cube3_digits41` | **NEW** |
| §7.2 | x = 3 | W1 `three_end41` | **NEW** |
| §7.2 | x = m − 3 | W2 `mthree_end41` | **NEW** |
| §7.2 | conclusion | W3 `cube3_end41` (**proved** in the sketch) | **NEW** |
| §§5–7.2 | no end of length E′ for d = 3 | F2′ `no_end3_41` (**proved** in the sketch) | **NEW** |
| §8 | the relations modulo 2^i | `f3_short`, F3 `end_short41` (**proved** in the sketch) | **NEW** |
| §8 | the two interiors | F4 `interior41` (**proved** in the sketch) | restated route (`R12F4Int`), new conclusion |
| §8 | the residues modulo 128 and the lift | contributed `Lumen.ThreeDyadic.diagonal` (`R15Local`, compiled) | contributed, verbatim |
| preamble, §8 | the two thresholds; the half | `c12_41b_legs` (**proved** in the sketch) | **NEW** |

### 3.3 The statements: verbatim, restated, new

**Used verbatim, not restated (11 proved statements of earlier rounds and one contributed lemma):** round 12's
`phase_Fq`, `seg_high`, `seg_low` (`R12G1Seg`), `quad_bounds` (`R12G3Quad`), `cube_bounds` (`R12C0Cube`),
`seg_cert` (`R12C1Cert`), `count2'` (`R12K1Count`, the corrected K1), `quad2` (`R12K2Quad`), the contributed
`Lumen.NineDyadic.half` (`R12Half`); round 14's `end_rows41` (`R14N1Rows`), `refl_int41` (`R14R1Int`), `t41_ge`
(`R14A0T`); and round 14's top (`c12_41_of_halves`, `c12_41_R15`). Definitions used as they are: round 12's
`Seg`, `Fq`, `Ucub`, `Cq`, `kcnt`, `H0c`, `Scn`, `tri`, `triP`; round 14's `Field41`, `Half41b`, `E41`, `E41'`,
`T41`, `Row41`, `Zrow41`, `Kg14`, `Ng14`. Round 14's `len41` is not imported: the final proof has the inequality
as an `omega` step (as round 14's own final proof does).

**The 29 frozen statements of round 15** (`R15Check` has each with its verbatim type):

| # | statement | module | class | proved by |
|---|---|---|---|---|
| 1, 2 | `seg_x1_41`, `seg_x7_41` | `R15S1Seg`, `R15S2Seg` | restated | legs S1, S2 |
| 3 | `refl_half41` | `R15R2Half` | restated | leg R2 |
| 4–6 | `even_small41`, `grid_cert41`, `odd_rel41` | `R15C4Even`, `R15C4bGrid`, `R15C5Odd` | restated | legs C4, C4b, C5 |
| 7, 8 | `w24_le`, `seven41` | `R15N1aW`, `R15C6Seven` | restated | legs N1a, C6 |
| 9 | `pairs41` | `R15C7Pairs` | restated | leg C7 |
| 10–13 | `mass41`, `sep_noncube41`, `count_setup41`, `count_end41` | `R15K3Mass`, `R15K4Sep`, `R15K5aSetup`, `R15K5End` | restated (K5a with new parameters) | legs K3, K4, K5a, K5 |
| 14–16 | `cube_shape41`, `arc_all41`, `arc_hit41` | `R15V1Shape`, `R15V2Arc`, `R15V3Hit` | restated | legs V1, V2, V3 |
| 17–19 | `cube3_digits41`, `three_end41`, `mthree_end41` | `R15W0Digits`, `R15W1Three`, `R15W2MThree` | **new** | legs W0, W1, W2 |
| 20 | `end_tested41` | `R15F1Tested` | restated | leg F1b |
| 21 | `tab_complete41` | `R15N1bTab` | restated | **the designer (generated, compiled)** |
| 22, 23 | `f3_short`, `end_short41` | `R15F3Short` | **new** | **the designer (sketch)** |
| 24 | `interior41` | `R15F4Int` | restated route, new conclusion | **the designer (sketch)** |
| 25, 26 | `cube_end41`, `no_end_12_41` | `R15F8Half` | restated | **the designer (sketch)** |
| 27–29 | `cube3_end41`, `no_end3_41`, `c12_41b_legs` | `R15F8Half` | **new** | **the designer (sketch)** |

Counts: 21 restated, 8 new; 20 are legs (one stub each), 9 are proved by the designer over the stubs.

### 3.4 Where the round leaves the text's route (none repairs a gap in the mathematics)

- **D-1, the table by a rational sum.** TD's `bounds.py` uses enclosures of the sine; the Lean table is the
  rational `w24` (47 entries, each above `min(1, 2f(j/24) + 2/m₁)` by 10⁻⁹ to 1.002·10⁻⁶) with `S7q`; N1a
  carries the only sine. As in round 12. The lists are the text's (Part 4.3, T1).
- **D-2, κ = 0 in the certificates.** `ArcOK41` demands `κ16 = 0` (the text: "choose κ = 0"); the parameter is
  kept so that round 12's `R12V3Hit` adapts line by line.
- **D-3, the length `E₀` as a function.** `E0c d m` is `E′` for `d = 3` and `E` otherwise; K5a and K5 are stated
  at `E0c d m`, C7 and F1b at `E`. An end of length `E′` in the third row is a tested phase at `E` by
  monotonicity (`KGe_mono`), which gives the table; the count then uses the full length `E′` (TD §5, last
  paragraph, and §6, "Let E₀ = E′ for d = 3").
- **D-4, TD §7.2 in addresses of the package.** The text's square position `p` is the address `a = p − 1` (high)
  or `a = p + 1` (low) of `Lumen.Address`; the labels `9p − 15`, `9p + 15` are `9a − 6`, `9a + 6` (Part 5.2).
- **D-5, the two thresholds without the period.** Round 12's `two_run_data` bounded the third row's end by the
  square period; here the final proof needs no such step: an end shorter than `E` forces the other to reach
  `E′`, and nothing reaches `E′` (Part 5.1).
- **D-6, the mass by round 12's inequality.** K3 is frozen with the text's constant `.003`; its proof by the
  adapted `k3_mass_gen` gives `≥ .0038` (kernel bound `P²/(2ν)²` in place of `(P/(3.14ν))²`): weaker than the
  text's `.0039`, enough for `.003`.

### 3.5 Decisions taken while freezing

1. One stub module per leg, every stub with `import R15Defs`; the model module of an adapted leg is IN the
   stub's import list, so its general lemmas (`s1_form`, `k3_mass_gen`, `v1_mod2`, …) are at hand.
2. `Tested41` has the field `row` with `3 ∣ Z` for `d = 3` (needed for `3 ∣ t` in `Adm41`) and no `gx` field.
3. `mass41` is stated for `k ≥ 20` like round 12's `mass2` (its separation hypothesis cannot hold below
   `k = 24`; the scalar step holds from `k = 20`: Part 4.2, G).
4. W1 is stated for every `m ≥ 100` and `E ≥ 11`, W2 for `m = 3·2^i`, `i ≥ 58`, both as "no end" statements
   (`¬ KGe ∧ ¬ JGe`): their inner label identities are not frozen, so a builder may choose his own route.
5. The contributed `Local.lean` is copied byte-identically as `R15Local.lean`, as the director did with
   `R12Half.lean` and `R12Local.lean` in round 12. Its first line is the contributor's own attribution and
   names his tool; the designer did not write it and did not change it (say so to the director: Part 9).
6. The contributed `three-dyadic/Centres.lean` is not used (as in rounds 13 and 14): R2 rests on round 12's
   `R12R2Half` and the contributed nine-dyadic `half`, the integer test on round 14's proved `refl_int41`.
7. `R15Axioms` (the type and the axioms of the top) is a frozen file and the last module of the final chain;
   `R15F9Field` is in `sketch/round15/` as a byte-identical copy of round 14's file, so that the folder holds
   every source of the chain that is not a run file.

## Part 4. The consumer check and the tests before freezing

### 4.1 The consumer check

**By the machine.** The assembly is compiled over the stubs (eventeo, through `compile.sh`, all `EXIT 0`):
`R15F3Short` (5 s), `R15F4Int` (5 s), `R15F8Half` (6.6 s), the new top of the half as `R15T9Half` and the top of
the field over it as `R15T9Field`. So every statement that the assembly consumes has the shape its consumer
needs: F1b, C7, S1, S2, K5, V1, V2, V3, W0, W1, W2, round 14's `end_rows41`, the package's `c12_0_holds` with
round 8's endpoint lemmas, and the contributed `diagonal`. The output of the test probe
(`design15-work/tests/R15Probe.lean`, `logs/R15Probe.log`):
`c12_41_test` and `c12_41b_legs` depend on the three standard axioms and the placeholder's axiom (the stubs);
`tab_complete41`, `v2_T58p` and `diagonal` on `[propext, Classical.choice, Quot.sound]` only. `R15Check` (the 29
statements as `example`s with their verbatim types) and `R15Dump` (their 29 type hashes) compile over the stubs.

**By reading the model proofs** (the consumers that are themselves legs; each was compared line by line with the
built consumer of round 12 in `r12-work/src/`):

| consumer | suppliers | checked against | result |
|---|---|---|---|
| C7 `pairs41` | C5, C6, R2, round 14's `refl_int41`, N1b | `R12C7Pairs.c7_pairs` | same argument order; `Adm41` is `Adm` with 143 → 47, 700 → 200, 1152 → 96, 128 → 32, row 9 → 3; `refl_int41` takes `hsize` and `hroom` with `Dint14` (12, 3, 2): both hold with room (Part 4.2, B) |
| C4b, C5, C6 | C4 `even_small41`; `seg_cert`, `cube_bounds` | `R12C4bGrid`, `R12C5Odd`, `R12C6Five` | the grid is `m/Kg14 d` (K = 3, 24, 3), the sum runs over `1 … 2K − 1`; `.0012`, `2b/T < 47.7`, `8/b³` as in TD §5 |
| K5 `count_end41` | K5a, K3, K4, `count2'`, `quad2` | `R12K5End.count_end` | `count2'` is general in the step `s` (`IsCoprime s P`): `s = w·y²` is odd; `mass41` and `sep_noncube41` are stated at the same `s`, `P = 2^kcnt`, `R = Rcn41`; `hUV` has `quad2`'s form (`U = Zq²λ` is odd for d = 1, 3 and `2^4 ∥ U` with `H` odd for d = 8); positivity is `.003·H₀·S > P√P` (test proof `t1_pos`) |
| V2 `arc_all41` | `R15V2T58` (proved) | `R12V2Arc`, `R12V2Per` | the certificates are stated at `m = 3·2^58` for both sides (`side = 1`, `−1`); the period of `i` is ONE (Part 5.5) |
| F8 | all | compiled | above |

One correction came out of the compile: in `c12_41b_legs` three `omega` steps failed with an internal type
mismatch, because the context held `hu'`, `hv'` (implications whose conclusions contain an existential, on which
`omega` case-splits). The two length facts are now proved before `hu'` and `hv'` are introduced. **For the
builders:** an `omega` that fails with "Application type mismatch … `.choose`" has such a hypothesis in its
context; `clear` it or prove the arithmetic earlier.

### 4.2 The chains of constants (`design15-work/chain15.py`, exact rationals, `chain15.out`: ALL CHECKS PASSED)

Every scalar of TD §§5–6 in the form in which the frozen statements use it, at `m = 3·2^i`, `i = 58 … 70` and
`i = 200` (the worst case is `i = 58`). The least margins:

| group | check | least margin |
|---|---|---|
| A | `T ≥ .04199m`; `2b/T < 47.7` | ratio 1.0002; difference .081 |
| B | even `r`: `(1 + r²/4T²)² < .0012²·r` at `r = 700000` | ratio 1.008 |
| B | `mθ < 5 500 000`: `r³ < (5.5·10⁶·3.14·.04199)⁴·.0012²` | ratio 1.16 |
| B | integer test inside C4, at its largest sizes (`q ≤ 4d·700000`, `\|t\| ≤ 1.1·10⁷`): `71·d·\|t\|·q·D² ≤ 10m`; the room `m/(4dD) + 4qD + 6 ≤ E` | ratio 6.86; holds |
| C | odd `r`: `47·.009 + 47.7·.0012 + 8/b³ < .5` | .0198 |
| C | inversion at `r = 3`, `γ = .009` | ratio 1.45 |
| D | `1/(3.14·.04199) < 7.59`; the whole error `< .06` | .0055; .00276 |
| E | K5a: `δ⁺ − δ⁻ ≤ .9837`; `\|δ(0)\| < .983` (d = 3) | .00089; .0005 |
| E | K5a: drift `d\|t\|λH₀/m ≤ .00031` (d = 3); arc `N₀(1 − .9837) − 8 > 4lR`; cube room | 10⁻⁵; ratio 1.019; ratio 1.007 |
| G | K3: `R²S²/P − P²(R + S)/(2·3001)² ≥ .003·S²R`, `k = 20 … 70` | the left side is `≥ .00381·S²R` |
| H | K5: `(3H₀S)² > 10⁶P³` | ratio 2.28 |
| I | K4: `(q²ρ₀² + w³t²)·3000³ < P` | ratio 1668 |
| J | `E ≤ E′`, `E + E′ ≤ ⌈b/5⌉ + 1` | 0 (equality occurs: Part 5.1) |

The three thinnest (E, d = 3) are the reason why K5a is the leg to watch (Part 6.6); two of them and the two
scalar steps of K3 and K5 are **proved in Lean as tests** (4.4).

### 4.3 The tests of every frozen statement

All programs are the designer's own, exact (integers and rationals; decimals only for printing), in
`design15-work/` with their outputs; run on ivory as single niced processes, the one at `i = 58` on eventeo.

| statement(s) | test | instances | result |
|---|---|---|---|
| N1a `w24_le`, N1b `tab_complete41`, `Tab41` | `tab15.py` (T1): mirrors `Adm41`, `S7q`, `w24`; the table rebuilt from the definitions and compared with TD §5's lists; every rational verdict compared with a 50-digit evaluation of (7) | all `(d, q, t)` with `q ≤ 47`, `t ≤ 200` | **ALL EQUAL**: 10 + 5 + 3 pairs; the two verdicts never differ; least margin inside the table .0167 at d = 1, (1, 29), least outside .0402 at (1, 31) |
| C4, C4b, C5, C6, R1's two sizes | `chain15.py` groups A–D | i = 58 … 70, 200 | pass (4.2) |
| R2 `refl_half41` | `cnt15.py` T4: the reflection of TD §2 on real phases | 575 centres (scaled bases `3·2^i`, i = 14 … 20; odd `q` up to 47, odd `\|t\|` up to 199, under the size condition of the contributed `Half.lean`) | a repeat inside the window at every centre; control (centre shifted by one) 0 of 575 |
| K3 `mass41` | `cnt15.py` T7 at `P = 2^24`, two odd steps that satisfy the separation | 4 configurations | `M/(S²R) = .004000` each (claimed `≥ .003`); control with step 1: the bound fails (0.000000 at one centre), so the hypothesis is needed |
| K4 `sep_noncube41` | `cnt15.py` T8: least centred residue of `v₁·w·y² mod 2^k`, `\|v₁\| ≤ 3000` | 138 cases (every noncube pair, both signs of `t`, every root `y`, i = 58, 59, 61) | least residue 3.0·10¹¹ `> 3000` |
| K5a `count_setup41` | `k5a15.py` (T10) at i = 58: collisions found without the statement, then the statement's direction | 8 digit–side cases, 40 `k₀` each | **ALL PASS**: one constant per class in every case; all-match arcs of length .14 to .98 of `P` (needed `≥ .008`) |
| K5 `count_end41` | `chain15.py` G, H; consumer check | | pass |
| V1 `cube_shape41`, V2 `arc_all41` | `arc15.py`: the shapes enumerated from the cube pairs; certificates searched for every shape and side | 16 shapes, 32 cases; i = 14 … 57, 59, 60, 65, 658 for the period | 32 certificates, largest `k₀ = 5` (as the text says), least interval length .015625 `> .01`; one certificate per case serves every `i` |
| V3 `arc_hit41`, V4 | `hit15.py`: the text's walk `k = k₀ + 2λR + jλR`, `j ≤ 2√m/R`, with the designer's certificates; at each step a square address of the same end's window with the same label is looked for (the Lean label formulas) | i = 30, 36, 40 and **i = 58** (eventeo, 95 s) | 32 of 32 hits at each; at i = 58 the latest hit is at step 2 458 233 of the 3 632 373 steps of the walk (.677); far below the text's range (i = 20, 24) only 10 and 24 of 32 are hit |
| W0 `cube3_digits41` | `new15.py` W0: all digits with `9y³ ≡ ±9 (mod m)` | i = 3 … 13 | exactly 3 and `m − 3` |
| W1 `three_end41` | `new15.py` W1: the two label identities of Part 5.2 | m = 100 … 4000 and `3·2^i`, i = 6 … 70 | hold; the largest `m` where one fails is 81, so `m ≥ 100` is the honest hypothesis |
| W2 `mthree_end41` | `new15.py` W2: the construction of Part 5.2, both sides | i = 8 … 70 | works for every `i` |
| `diagonal`, F3, F4 | `new15.py` L: the two interior tests on the residues modulo 128 | 36 ordered pairs | only the 6 diagonal pairs pass (the text's statement); the Lean lemma is compiled |
| `c12_41b_legs` (lengths) | `new15.py` TT, `chain15.py` J | i = 58 … 70, 200 | `E ≤ E′`, `E + E′ ≤ L + 1` |

**Not tested by instances, and why.** S1, S2, F1b and the assembly have hypotheses that no number satisfies (a
nice two-run number, an end of length `E`); their content is the algebra of the model modules, which is general
in `m`: `R12S1Seg.s1_form` and `R12S2Seg.s2_form` are stated for every `m` and the digits `3A`, `3C` (the same
digits as here), `R12G1Seg.seg_high`, `seg_low` for every `m ≥ 2` and `E` (`E ≥ 8` on the high side). What the designer checked for them is the
fields: `X = dZ` (`y³`, `8y³`, `27y³ = 3·9y³`), `3 ∣ Z` exactly in the third row, `27 ∣ c₁` gives `d ∣ c₁`,
`lo + E − 7 ≤ hi` for both windows (`2 … E − 5` and `−E … −1`), and the compile of F4 and F3 over them.

### 4.4 Proved in Lean as tests (`design15-work/tests/R15T1.lean`, `EXIT 0`, 9.2 s, no `set_option`)

| test | content | for |
|---|---|---|
| `t1_mass` | `.003·S²R ≤ R²S²/P − P²(R + S)/36024004` for `P ≥ 2^20`, `S ∈ [.04P − 1, .04P]`, `R ∈ [.004P − 1, .004P]` | K3 (round 12's `k3_scalar` with the constants of TD §6.3) |
| `t1_pos` | `P√P < .003·H·S` for `P ≥ 2^55` | K5 (`k5_main` with `.003`) |
| `t1_k5a3` | third row, `i ≥ 58`: the drift `≤ .00031m`, the arc `40000R + 80000 < 163·2^i`, the cube room at `q = 3`, the square room | K5a, the four integer scalars with the smallest margins |
| `t1_sa3` | `(3 − .115·9)/2 + 9/m < .983` | K5a, the pair `(1, 3)` (main term `.9825`) |

A builder may copy them into his leg. The file is not part of the round; its build is removed from the shared
folder (Part 9).

## Part 5. The new parts, step by step; the generated modules and the kernel time

### 5.1 The two thresholds (TD preamble; §5, last paragraph; §8, first sentence)

The text: `E = ⌈.084m⌉`, `E′ = ⌈.116m⌉` (round 14: `E41`, `E41'`). §§5–7.1 show that no digit of a row prime
to three has an end of length `E`; §§5, 6, 7.2 that no digit of the third row has an end of length `E′`; §8
starts "By §§5–7 neither end reaches E′. Thus both runs reach E and both digits have the third form".

1. *The lengths.* The package gives `u + v = L`, `L = ⌈b/5⌉` (`F12S.Next.c12_0_holds`, first component, with
   `Lw (m + 1) = (m + 1 + 5 − 1)/5`). `1000E ≤ 84m + 999`, `1000E′ ≤ 116m + 999`, `5L ≥ m + 1`. With
   `m = 5a + r`: `E + E′ ≤ ⌊m/5 + 1.998⌋ ≤ a + 2 = L + 1`, and equality occurs (`chain15.py` J: margin 0).
   In Lean this is one `omega` over the three unfolded definitions (round 14's `len41` is the same fact).
2. *A run shorter than `E`.* If `v < E` then `u = L − v ≥ L − E + 1 ≥ E′` (`hlen1`); if `u < E` then `v ≥ E′`,
   and `E′ ≥ E` (`hlen2`).
3. *An end of length `E` of the high run* (`hu'`): the package gives `KGe b a u`, so `KGe b a E` (`KGe_mono`);
   `a ≠ m` (`not_KGe_top`), `1 ≤ a < m`; round 14's `end_rows41` puts `a` in a row; F2 `no_end_12_41` excludes
   the rows prime to three; so `a = 3A`, `A` odd, and by F2′ `no_end3_41` there is no high end of length `E′`.
   The low run the same (`hv'`, with `not_JGe_zero`, `not_JGe_top`).
4. *The three cases.* Both runs reach `E`: §8 (5.3). `u ≥ E`, `v < E`: `u ≥ E′` by step 2, against step 3.
   `u < E`: `v ≥ E′ ≥ E`, against step 3 for the low run.
5. *F2′ needs the table at the length `E` and the count at the length `E′`* (TD §5, last paragraph: "We next
   turn all entries into contradictions for ends at d = 1,8 reaching E and at d = 3 reaching E′. For d = 3 at
   length E we keep the entire table, including for the interiors"; §6: "Let E₀ = E′ for d = 3, E otherwise").
   An end of length `E′` is an end of length `E`
   (`E ≤ E′`, `e41_le`); F1b and C7 at `E` give `(q, |t|) ∈ Tab41 3 = [(1, 3), (1, 9), (3, 3)]`; for `(1, 3)`
   and `(3, 3)` K5 `count_end41` is applied with the hypothesis at `E0c 3 m = E′`; for `(1, 9)` W3 at `E`.

Frozen: `c12_41b_legs`, `no_end3_41`, `e41_le`, `m_big41`; all four **proved** in `R15F8Half` over the stubs.
The definition that carries the two lengths into the count is `E0c d m` (K5a, K5).

### 5.2 TD §7.2: the third row's rational cube, the digits `3` and `m − 3`

The labels of the package: the cube label at `k` is `digit m (phase m x k / m)`, where
`phase m x k / m ≡ x³(m²·C(k, 2) + mk + 1)/m³ (mod 1)` and `digit m u = ⌊(m + 1)·fract u⌋`; the square label at
the address `a` is `square m x ε a = digit m (x²(ε + ma)/m²)`. An end of length `E` gives a window
(`Lumen.Address.high`: `ε = 1`, addresses `1 … E − 4`, cube indices `2 … E − 5`; `low`: `ε = −1`, addresses
`3 … E − 2`, cube indices `−E … −1`) whose field `disjoint` says that no cube label of the window is a square
label of the window. **The text's square position `p` is the address `a = p − 1` on the high side and
`a = p + 1` on the low side.**

**W0 `cube3_digits41`** ("Thus 9y³ ≡ ±9 modulo m, so y ≡ ±1 modulo 2^i. The only digits are 3 and m − 3").
`Zrow41 3 y = 9y³`, `q = 1`, `t = ±9`: `9(y³ ∓ 1) = 3·2^i·H`, so `2^i ∣ 3(y³ ∓ 1)`, so `2^i ∣ y³ ∓ 1 =
(y ∓ 1)(y² ± y + 1)`; the second factor is odd (`y` odd), so `2^i ∣ y ∓ 1`. With `x = 3y < 3·2^i` and `y ≥ 1`:
`y = 1` or `y = 2^i − 1`, that is `x = 3` or `x = m − 3`. The cancellation of an odd factor against `2^i` is
round 12's `R12V1Shape.v1_mod2` (imported by the stub). **New, 10 minutes.**

**W1 `three_end41`** ("For x = 3 the low labels D(−2) = y₈ = 81 and high labels D(2) = y₄ = 27 give
collisions"). `x = 3`, `x² = 9`, `x³ = 27`.
- High: the cube label at `k = 2` is `⌊b·27(m² + 2m + 1)/m³⌋ = ⌊27(1 + 1/m)³⌋ = 27` for `m ≥ 82`; the square
  label at `a = 3` (`p = 4`) is `⌊b·9(1 + 3m)/m²⌋ = ⌊27 + 36/m + 9/m²⌋ = 27`. Both are inside the window when
  `E ≥ 8`.
- Low: the cube label at `k = −2` (`C(−2, 2) = 3`) is `⌊b·(81/m − 54/m² + 27/m³)⌋ = ⌊81 + 27/m − …⌋ = 81`; the
  square label at `a = 9` (`p = 8`) is `⌊b·(81/m − 9/m²)⌋ = ⌊81 + 72/m − 9/m²⌋ = 81`. Inside the window when
  `E ≥ 11` (`a = 9 ≤ E − 2`).
- Tested for `m = 100 … 4000` and `m = 3·2^i`, `i = 6 … 70`; the largest `m` at which one of the four values
  differs is 81. Hence the hypotheses `100 ≤ m`, `11 ≤ E`. **New, 25 minutes** (four evaluations of a floor of
  an explicit real, two applications of `Window.disjoint`).

**W2 `mthree_end41`** (the rest of §7.2). `x = m − 3`: `x² ≡ 9 − 6m (mod m²)`, `x³ ≡ −27 + 27m − 9m² (mod m³)`.
- *Cube labels.* `x³(m²C(k, 2) + mk + 1)/m³ ≡ P(k)/m + (27 − 27k)/m² − 27/m³ (mod 1)` with
  `P(k) = −9 + 27k − 27·C(k, 2)` (the text's display, divided by `m`).
- *Square labels.* `x²(ε + ma)/m² ≡ (9a − 6ε)/m + 9ε/m² (mod 1)`. High (`ε = 1`): the label is
  `⌊(9a − 6)(1 + 1/m) + 9b/m²⌋ = 9a − 6` for `1 ≤ a < m/9 − 1` (the text's `9p − 15`, "no carry"). Low
  (`ε = −1`): `⌊(9a + 6)(1 + 1/m) − 9b/m²⌋ = 9a + 6` for `1 ≤ a < m/9 − 1` (the text's `9p + 15`, "carry").
- *The choice of `h`.* `m = 3·2^i ≡ 3` or `6 (mod 9)`. High: `h ∈ {1, 2}` with `hm ≡ 3 (mod 9)` (the text's
  `−15`); low: `hm ≡ 6 (mod 9)` (the text's `+15`). `P(k) ≡ 0 (mod 9)` for every `k`.
- *The choice of `j`.* `W(j) = hm + P(±j)`, `4 ≤ j`. `W(4) ≥ m − 387 > m/2`; `W` decreases, each step by
  `|27 ∓ 27j| + 27` at most; `W(j) < m/4` once `13j² > 2m`. Let `j` be the first index with `W(j) ≤ m/2`
  (`Nat.find`): then `j² ≤ m` (else `W(j − 1) < 0`), the step is below `60√m < m/4`, so `m/4 ≤ W(j) ≤ m/2`.
- *The cube label at `k = ±j` is `W`.* The phase is `(W + err)/m` modulo one with
  `|err| = |(27 ∓ 27j)/m − 27/m²| < 100/√m`; `0 ≤ W + err < m`, and
  `b·(W + err)/m = W + err + (W + err)/m ∈ (W, W + 1)` since `(W + err)/m ∈ (.24, .51)` and `|err| < .01`.
- *The square address.* High: `a = (W + 6)/9`, an integer since `W ≡ 3 (mod 9)`, with
  `m/36 ≤ a ≤ m/18 + 1 ≤ E − 4`; its label is `9a − 6 = W`. Low: `a = (W − 6)/9`, `W ≡ 6 (mod 9)`,
  `3 ≤ a ≤ E − 2`; its label is `9a + 6 = W`. The cube index `±j` is inside the window (`j ≤ √m ≤ E − 5`).
- Tested: the construction (the first `j`, the two labels, the ranges) for every `i = 8 … 70`, both sides.
- **New, 60 minutes.** The leg has no model module for its logic (a least index, two floors of explicit reals
  with an error term); round 12's `R12V3Lem` has floors of the same kind (`v3_` lemmas on labels of `x = αm + e`)
  and may be read for the technique. Stated as "no end" (`¬ KGe ∧ ¬ JGe` at `E41`), so the builder is free in
  the route; the inner identities are not frozen.

**W3 `cube3_end41`** is **proved** in `R15F8Half` from W0, W1, W2 (`E ≥ 11` and `m ≥ 100` from `m ≥ 3·2^58`).

### 5.3 TD §8: the equality of the run digits

1. Both runs reach `E` and `a = 3A`, `c = 3C` with `A`, `C` odd, `0 < A, C < 2^i` (5.1; `3A < m`).
2. *"Apply §5 to both ends."* F3 `end_short41`: F1b makes the end a tested phase with `Z = 9y³`; C7 gives
   `qZ = mH + t` with `(q, |t|) ∈ Tab41 3`; `f3_short` reduces it modulo `2^i`: `q = 1`, `t = ±3`: `Z ≡ ±3`;
   `q = 1`, `t = ±9`: `Z ≡ ±9`; `q = 3`, `t = ±3`: `3Z = 3·2^i·H ± 3`, so `Z ≡ ±1`. This is the contributed
   predicate `Lumen.ThreeDyadic.short i Z` (`∃ t ∈ [1, −1, 3, −3, 9, −9], Z ≡ t (mod 2^i)`).
3. *"… and to both interiors of §1."* F4 `interior41`: S2 and S1 give the two interior segments as `Seg` with
   the phases `Fq m X c₁ (−1) c₀`, `X = 27A²(3C − 2A)` and `X = 27C²(3A − 2C)`, `27 ∣ c₁`. Each is a tested
   phase of the third row: `d = 3`, `Z = 9A²(3C − 2A) = middle A C` (odd, divisible by three: `f4_middle41`),
   `X = 3Z`, `3 ∣ c₁`, `η = −1`. C7 (its hypothesis on `d = 8` is void) and `f3_short` give
   `short i (middle A C)` and `short i (middle C A)`.
4. *"Reduce first modulo 128 … Subtracting gives 2^i | (C − A)·9(C² + CA + A²)."* This is the contributed
   `Lumen.ThreeDyadic.diagonal` (`7 ≤ i`, `0 < a, c < 2^i`, both odd, four `short` hypotheses, conclusion
   `a = c`), compiled as `R15Local` (2.5 s; three standard axioms). `A = C` contradicts `a ≠ c`.

Frozen: `f3_short`, `end_short41` (F3), `interior41` (F4), all **proved** over the stubs F1b, C7, S1, S2.
Nothing of §8 is left to a leg except through S1 and S2, which are round 12's segments (same digits `3A`, `3C`;
`R12S1Seg.s1_form` and `R12S2Seg.s2_form` hold for every `m`).

### 5.4 The count with the third row's parameters (TD §6.1; K5a, the leg with new logic)

Round 12's `count_setup` has the square step `y²` and the length `E`; its core `k5a_core` (`R12K5aSetup`) and
the lemmas `k5a_sq`, `k5a_delta0`, `k5a_room`, `k5a_match` (`R12K5aLem`) have the relation `x² = g·y²` and the
scalars `.69`, `.0071`, `.29`, `.08` written into them, and `R12K5aScal` proves the scalars row by row. TD §6.1
needs (in the third row `x² = 9y² = g·3y²`):

| | d = 1 | d = 8 | d = 3 | Lean |
|---|---|---|---|---|
| square step `s/g ≡ w·y²` | `y²` | `y²` | `3y²` | `wrow d` |
| length of the end | `E` | `E` | `E′` | `E0c d m` |
| cube stride `λ` | 3 | 3 | 1 | `lamc41 d` |
| square stride `l` | 3 | 6 | 1 | `lstr41 d` |
| `P = N₀/l`, `N₀ = m/g` | `2^i` | `2^(i−3)` | `2^i` | `2^(kcnt d i)` (round 12's `kcnt`) |
| `H₀`, `S`, `R` | | | | `H0c P = ⌊P/10000⌋`, `Scn P = ⌊.04P⌋` (round 12's), `Rcn41 P = ⌊.004P⌋` (round 12 had `.06P`) |

The statement keeps round 12's form (a window, the pair `(U, V)` in `quad2`'s form, and for every `(j, h)` inside
both triangles with the congruence and a positive `triP`: the cube index and the square address are inside the
window and the two labels are equal). **The builder generalises these lemmas to the step `w·y²` and the length
`E₀` and replaces the four scalars by TD's** (`δ⁺ − δ⁻ ≤ .9837`, `|δ(0)| < 1/2` or `.983`, the drift `.003` or
`.00031`, the cube room `c·m`); the scalars are in `chain15.py` group E, four of them proved as tests
(`R15T1`). The third row has the thinnest margins of the round (`.0005`, `10⁻⁵`). Tested as a whole statement
at `i = 58` (`k5a15.py`). **New logic, 40 minutes.**

### 5.5 The generated modules and the measured kernel time

One generator, `design15-work/mkgen15.py` (reads `arc15.json`), writes three modules into
`design15-work/runs/`; the designer compiled them on eventeo through `compile.sh` (chain A, 2026-12-24 23:56 to
23:57 UTC; PID file and end lines in `design15-work/logs/chainA.log*`):

| module | content | wall | peak memory | axioms |
|---|---|---|---|---|
| `R15N1bCore` (54 lines) | `n1b_mono41` (`S7q d q t` is nonincreasing in `t`), `n1b_case41` (model `R12N1bCore`) | 4.8 s | 6.6 GB | |
| `R15N1bTab` (592 lines) | 141 pair theorems, one per `(d, q)`: (7) fails at a first `t₀` and every admissible `t < t₀` is in the table (two `decide +kernel` each; `t₀ ≤ 35`); **N1b `tab_complete41`** | 10.7 s | 6.7 GB | three standard |
| `R15V2T58` (45 lines) | `v2_shapes41` (16 shapes), the two certificate lists, `v2_T58p`, `v2_T58n` (`decide +kernel`), `v2_P58p`, `v2_P58n`, `v2_shape_dec41` | 5.4 s | 6.6 GB | three standard |

**Measured kernel and compile time of all generated proof: 20.9 s.** No checker is compiled for this round (the
decisions are small enough for `decide +kernel`); nothing runs for minutes. Builder 3
copies the three files to the source of record, checks their hashes against `design15-work/SHA256SUMS`, and
recompiles them in the final chain. The memory peak is the library's import, not the proof.

**Period one in V2.** `arcLen41` depends on `m` through `α²m`, `α³m`, `α³m²`, `α²em` with `α = h|e|/q`,
`q ∣ 16`: doubling `m` adds integers to `b₀` and to `z`, and these integers are divisible by `2^(i−12)`, hence
by `8g`; so `r₀`, `fract z`, the divisibility `g ∣ δ` and `p₀ = (δ/g) mod 8` do not change:
`ArcOK41 (3·2^(i+1)) … ↔ ArcOK41 (3·2^i) …` for `i ≥ 58`. Round 12 needed the period six because its `α` had
the denominator `3q`. Checked with exact rationals at every `i` from 14 to 57 and at 59, 60, 65, 658.

## Part 6. The legs

### 6.1 The table (three builders; 20 legs: 16 adapted, 4 new with 135 minutes)

An **adapted** leg takes the audited module named as its model, replaces `9·2^i` by `3·2^i`, round 12's
definitions by those of `R14Defs` and `R15Defs`, and the constants by TD's; its mathematics and its logic are
the model's. Round 14 measured about one minute for such a leg; no minutes are given. A **new** leg has
mathematics or logic that no module has; its minutes are the designer's estimate. Every stub imports its model,
so the model's general lemmas are at hand; the proof replaces the placeholder, the statement is not touched.

| leg | statement | stub module | model (in the stub's imports) | what changes against the model | builder | class |
|---|---|---|---|---|---|---|
| R2 | `refl_half41` | `R15R2Half` | `R12R2Half` | `q ≤ 47`, `\|t\| ≤ 200`, `E41`; the contributed `half` (`R12Half`) is general in `m`, and the model's `D = 9` serves on the class `tz + H ≡ 0 (mod m/24)` (test T4) | 1 | adapted |
| C4 | `even_small41` | `R15C4Even` | `R12C4Even` | `.0012`, `r < 700000`, `mθ < 5.5·10⁶`, grid `m/Kg14 d`; round 14's `refl_int41`, `t41_ge` | 1 | adapted |
| C4b | `grid_cert41` | `R15C4bGrid` | `R12C4bGrid` | sum over `1 … 2K − 1`, `K = Kg14 d` | 1 | adapted |
| C5 | `odd_rel41` | `R15C5Odd` | `R12C5Odd` | `47·.009 + 47.7·.0012 + 8/b³ < .5`, `q ≤ 47`, `\|t\| ≤ 200` | 1 | adapted |
| N1a | `w24_le` | `R15N1aW` | `R12N1aCore`, `R12N1aSin` (entries as in `R12N1aTabA`) | `j/24`, `2/(3·2^58)`, 47 entries, each one `decide +kernel` on naturals | 1 | adapted |
| C6 | `seven41` | `R15C6Seven` | `R12C6Five` | (7): `.44`, `7.59`, `C(3) = .578`, `rg41`, `S7q` | 1 | adapted |
| C7 | `pairs41` | `R15C7Pairs` | `R12C7Pairs` | `Adm41` (96, 32, row 3), `Dint14`, `tab_complete41` | 1 | adapted |
| **W2** | `mthree_end41` | `R15W2MThree` | none (technique: `R12V3Lem`) | Part 5.2 | 1 | **new, 60 min** |
| K3 | `mass41` | `R15K3Mass` | `R12K3Mass` (`k3_mass_gen`, `k3_scalar`) | separation 3000 (201 → 3001, 161604 → 36024004), `.003`, `Rcn41`; scalar = test `t1_mass` | 2 | adapted |
| K4 | `sep_noncube41` | `R15K4Sep` | `R12K4Sep` | 3000, step `wrow d · y²`, the pairs of `NonCube41` | 2 | adapted |
| **K5a** | `count_setup41` | `R15K5aSetup` | `R12K5aSetup` (with `R12K5aLem`, `R12K5aScal`) | Part 5.4: the step `w·y²`, the length `E0c`, TD's scalars | 2 | **new logic, 40 min** |
| K5 | `count_end41` | `R15K5End` | `R12K5End` | `.003` (test `t1_pos`), `Rcn41`, step `wrow d · y²`, `E0c` | 2 | adapted |
| V3 | `arc_hit41` | `R15V3Hit` | `R12V3Hit`, `R12V3Lem` | `α = h\|e\|/q`, `l = 8`, `R = 512`, `κ = 0`, width `.084`; **the largest adaptation (1042 model lines, every derived constant changes)** | 2 | adapted |
| S1 | `seg_x1_41` | `R15S1Seg` | `R12S1Seg` (`s1_form`, general in `m`) | `m`, `E41` | 3 | adapted |
| S2 | `seg_x7_41` | `R15S2Seg` | `R12S2Seg` (`s2_form`) | `m`, `E41` | 3 | adapted |
| F1b | `end_tested41` | `R15F1Tested` | `R12F1Rows` (`end_tested`), `R12G1Seg` | `Tested41`, `Row41`, `Zrow41` (`9y³` in the third row) | 3 | adapted |
| V1 | `cube_shape41` | `R15V1Shape` | `R12V1Shape` | `CubeTab41`, `Shape41` (16 shapes, no factor three) | 3 | adapted |
| V2 | `arc_all41` | `R15V2Arc` | `R12V2Per`, `R12V2Arc`; certificates `R15V2T58` | period one: `i + 1` for `i + 6`, one residue class (Part 5.5) | 3 | adapted |
| **W0** | `cube3_digits41` | `R15W0Digits` | none (`v1_mod2` from `R12V1Shape`) | Part 5.2 | 3 | **new, 10 min** |
| **W1** | `three_end41` | `R15W1Three` | none | Part 5.2 | 3 | **new, 25 min** |

Totals: builder 1: 7 adapted legs and W2 (60 minutes); builder 2: 4 adapted legs and K5a (40 minutes);
builder 3: 5 adapted legs, W0 and W1 (35 minutes), the copies and the final chain. **16 adapted legs, 4 new
legs, 135 minutes of new work.**

**Copied, not proved (builder 3):** from `design15-work/runs/`: `R15N1bCore`, `R15N1bTab`, `R15V2T58` (hash
check, then the source of record); from `sketch/round15/`: `R15Defs`, `R15Local`, `R15F3Short`, `R15F4Int`,
`R15F8Half`, the new `R15F9Half`, `R15F9Field` (round 14's, unchanged), `R15Check`, `R15Dump`, `R15Axioms`.

### 6.2 Order, hand-over, and how a leg works before its suppliers are DONE

Every stub and every assembly module is compiled in the shared build folder, so a leg compiles at once against
the stubs of its suppliers; nobody waits. The suppliers matter only for the final chain: C4 → C4b → C5, C6;
N1a → C6; C5, C6, R2, N1b → C7; K3, K4, K5a → K5; `R15V2T58` → V2; S1, S2, C7 → F4; F1b, C7 → F3; all → F8.
A builder who finishes a leg compiles it through `compile.sh` (his proof replaces the stub's build) and marks it
DONE; nothing else changes for the others. Order inside a builder: the adapted legs first (they show within
minutes whether a restated statement fails), then the new leg; builder 3 copies the generated modules first.

### 6.3 Milestones

- M1: the 16 adapted legs DONE. Round 14: 19 legs in ten minutes; expected here within 20 minutes (the models
  of the 16 adapted legs have about 4 700 lines, V3's alone 1 042).
- M2: W0 and W1 (builder 3, about +45 minutes), K5a (builder 2, about +60), W2 (builder 1, about +80).
- M3: the final chain (33 modules, about 4 minutes of compile) and its checks (Part 8).

### 6.4 First actions and the kill criteria

- Builder 2's first action is K5a's scalar module for the third row (model `R12K5aScal.k5a_d9`): the margins
  there are the thinnest of the round; four of the scalars are proved in `tests/R15T1.lean`.
- An adapted leg not DONE 20 minutes after its start (V3 and V2: 45 minutes): stop, write down the exact
  obstacle (the line of the model that does not carry over, or the instance at which the statement fails), tell
  the coordinator. K5a: 90 minutes. W0: 20. W1: 50. W2: 120.
- **No statement is changed, primed or weakened by a builder.** A frozen statement found false stops its leg;
  the round then ends with that statement as a named hypothesis of `c12_41b_legs`, and the design is amended.
- The final chain stops at the first module that does not compile, at a hash of `R15Dump` that differs from
  `design15-work/types15.txt`, or at an axiom list that is not the three standard axioms.

### 6.5 Raised limits

The designer's files raise nothing. Present in the round: the contributed `R15Local` (`set_option maxRecDepth
10000`, `maxHeartbeats 10000000`, both the contributor's, unchanged; it compiles in 2.5 s). The model modules
carry `set_option maxHeartbeats … in` at nine places (`R12K5aScal` three, `R12K5aLem`, `R12K5aSetup` two,
`R12K5End`: 1 000 000; `R12K4Sep`: 400 000; `R12V3Hit`: 4 000 000); an adapted leg may keep the limit of its
model at the same theorem and reports it. Any other `set_option` is reported before it is used.

### 6.6 Risks, the weakest first

1. **K5a** (new logic, thin margins): the generalised core must carry `w = 3` through `k5a_sq`, `k5a_round`,
   `k5a_match`; a place where the model uses `x² = g·y²` beyond those lemmas would cost time. The third row's
   scalars leave `.0005` and `10⁻⁵`. The statement was tested at `i = 58` only as a whole.
2. **V3** (the largest adaptation): tested on the designer's 32 certificates at four exponents, not on every
   certificate that `ArcOK41` admits; its proof must hold for all of them (as round 12's did for `ArcOK`).
3. **W2** (new mathematics, the largest new leg): derived and tested for `i = 8 … 70`; the Lean work is two
   floors with an error term and a least index. The estimate has no measured model.
4. **N1a**: the entries of `w24` exceed the true values by at least `10⁻⁹`; the model's sine bound (Taylor to
   degree 17) is finer than that, but the 47 kernel decisions were not run by the designer.
5. **20 of the 29 statements are tested, not proved.** A restated statement can still fail at an instance the
   tests did not reach; the adapted legs first (6.2) find that early.
6. The estimates of the adapted legs rest on one measurement (round 14), whose models were smaller.

## Part 7. What the builders' brief must contain

1. What the package is: a Lean check of the assembly of a written proof from named hypotheses, **not a Lean
   proof of conjecture 12**; every file says so where it names the package.
2. The frozen files (`sketch/round15/`, 30 files; `design15-work/runs/`, 3 files) with their hashes
   (`design15-work/SHA256SUMS`); the rule that no statement, definition or import of a stub's statement changes.
   A leg may ADD imports of proved modules; it reports them.
3. The leg table of 6.1 with the builder of every leg, the model module of every adapted leg, Part 5 for the
   new legs, the tests of Part 4.4 that may be copied.
4. The stubs are compiled in `~/research/f12s-r6/build/`; a leg is compiled through `compile.sh`, one at a
   time; the header of a finished leg no longer says "placeholder"; no file contains the placeholder's keyword
   when its leg is DONE.
5. The kill criteria of 6.4 and the raised limits of 6.5.
6. The `omega` note of 4.1 (a hypothesis with an existential under an implication in the context).
7. The final chain of Part 8 (builder 3), its list, its checker and its six checks.
8. `R15F9Half` is replaced by the round's file of the same name in the final chain (the design changes it);
   `R15F9Field` is recompiled unchanged; no `R14*` file is touched. Modules of round 14 that import the top
   (`R14Probe`) are older than it afterwards and are not part of this round.
9. The first line of `R15Local.lean` is the contributor's attribution (Part 9, rule log); builders copy the file
   byte for byte.

## Part 8. The final chain as data

- **The list:** `design15-work/final-chain15.txt`, 33 module names, one per line, in dependency order:
  `R15Defs`, `R15Local`, `R15N1bCore`, `R15N1bTab`, `R15V2T58`, `R15S1Seg`, `R15S2Seg`, `R15R2Half`, `R15C4Even`,
  `R15C4bGrid`, `R15C5Odd`, `R15N1aW`, `R15C6Seven`, `R15C7Pairs`, `R15K3Mass`, `R15K4Sep`, `R15K5aSetup`,
  `R15K5End`, `R15V1Shape`, `R15V2Arc`, `R15V3Hit`, `R15W0Digits`, `R15W1Three`, `R15W2MThree`, `R15F1Tested`,
  `R15F3Short`, `R15F4Int`, `R15F8Half`, `R15F9Half`, `R15F9Field`, `R15Check`, `R15Dump`, `R15Axioms`.
- **Checked against the import lines** by `design15-work/chk_chain15.py final-chain15.txt <folders>` (every
  `import R15…` of a listed module stands earlier; every `R15` source of the folders is listed): OK for the
  frozen files. Builder 3 runs it again on the sources of record before the chain (a leg may have added an
  import).
- **The launcher:** `design15-work/skchain15.sh LOG Module…` (the designer's four chains ran with it): one
  detached script, each module through `compile.sh`, stop at the first failure, every PID in `LOG.pids`, the
  lines `DONE <Module> EXIT <n>` and `CHAIN_DONE` or `CHAIN_STOPPED <Module>` in `LOG`.
- **The generator of the check file:** `design15-work/mkcheck15.py` writes `R15Check.lean` (29 `example`s with
  the verbatim types) and `R15Dump.lean` (29 type hashes); both are frozen in `sketch/round15/` and need not be
  generated again.
- **The six checks after `CHAIN_DONE`:**
  1. the hashes of the copied files equal `design15-work/SHA256SUMS`;
  2. the placeholder's keyword occurs in the 33 sources exactly once: line 7 of `R15F9Field.lean`, a comment of
     round 14's unchanged file ("No … of its own");
  3. `R15Axioms`' log: `c12_41_R15` and `c12_41b_R15` depend on exactly `[propext, Classical.choice,
     Quot.sound]`;
  4. the 29 `TYPE` lines of `R15Dump`'s log equal `design15-work/types15.txt`;
  5. `R15Check` compiled (`EXIT 0`): every frozen name has its frozen type;
  6. `R15F9Field` was compiled after the new `R15F9Half` (its line in the chain log).
- Measured by the designer over the stubs: about 6 s per module, the three generated modules 20.9 s together;
  the chain of 33 modules takes about four minutes when the lock is free.

## Part 9. Rule log, slips, and what was not done

### 9.1 Rule log

- **Compiles.** Four recorded chains on eventeo, each one detached script (`skchain15.sh`), every module
  through `~/research/f12s-r6/compile.sh` under its lock, one at a time; logs and PID files copied to
  `design15-work/logs/`: A 23:56:06 to 23:57:14 UTC on 2026-12-24 (7 modules, `CHAIN_DONE`); B 23:57:51 to
  00:00:54 (23 modules, stopped at the designer's own `R15F8Half`, corrected: Part 4.1); C 00:05:40 to 00:06:19
  (7 modules, `CHAIN_DONE`); D 00:16:44 to 00:16:50 (`R15Axioms`). Every recorded PID has its `GONE` line
  (8, 24, 8, 2). No process was killed. No `lake` command, no library build.
- **The coordinator's order of 23:42 UTC** (the builds of `R14Skel`, `R15F9Field` and `R14Probe` were older
  than their imports after round 14's final chain): `R15F9Half` and `R15F9Field` were recompiled first in
  chain A from their unchanged round-14 sources (sha256 `ff4ecbf4…` and `aa0e8d39…`, equal to
  `sketch/round14/`), both `EXIT 0`, before anything of round 15 was compiled over them. `R14Skel` and
  `R14Probe` were not used and not recompiled.
- **Shared folders.** No `R14*` file was touched. Apart from that recompile, the designer wrote only new names:
  31 modules (source, build, log): `R15Defs`, `R15Local`, `R15N1bCore`, `R15N1bTab`, `R15V2T58`, the 20 stubs,
  `R15F3Short`, `R15F4Int`, `R15F8Half`, `R15Check`, `R15Dump`, `R15Axioms`. **The design changes `R15F9Half`**
  (Part 2); the designer did not overwrite it. The four test modules `R15T1`, `R15T9Half`, `R15T9Field`,
  `R15Probe` were compiled and then removed from the shared folders (source, build, log) at 00:17 UTC; their
  sources and logs are in `design15-work/tests/` and `logs/`. The audit's folder and builder 3's folder were
  neither read nor touched; no marker or log of another agent was looked at.
- **Tests on eventeo.** One: `hit15.py` at `i = 58`, a single niced process (PID 160076 in `hit58.pids`,
  23:57:51 to 23:59:26, ended by itself), beside one compile of chain B.
- **Hold file.** `~/research/keep-up.f12s-design15` existed from 23:55 UTC on 2026-12-24 until its removal at
  the end of the session (the time is in "State and next step").
- **ivory.** Reading and writing; the exact programs as single niced processes with a memory limit and a
  timeout; the load was read before runs and edits (every reading of the last hour below 0.3). Nothing under `/tmp` or `/dev/shm`.
  No compiler.
- **Audit notes of round 14.** N1: every one of the 20 stubs imports `R15Defs` (checked by the generator and by
  `grep`). The stub headers say "placeholder"; the keyword occurs in a stub exactly once, as its proof. The
  final chain is data (Part 8).
- **A model name in one file.** `sketch/round15/R15Local.lean` is the byte-identical copy of the contributed
  `Local.lean` (`cmp`), and its first line is the contributor's attribution, which names the tool he used.
  Round 12's `R12Local.lean` and `R12Half.lean` begin with the same line. No other file of the designer
  contains such a name (scanned). **For the director:** if that line must go, it is one comment line; the copy
  is then no longer byte-identical and the hash list changes.
- Nothing was pushed, posted or sent. No subagent.

### 9.2 Slips

1. **Three reads of a running chain's log** (chain B at 23:59:18 and 00:00:27, before its end at 00:00:54;
   chain C at 00:05:58, 18 seconds after its start). The rule is no status polling; the reads changed nothing.
2. A draft of Part 5 put a paraphrase of TD §5's last paragraph in quotation marks; it was replaced by the
   text's own words before this file was assembled. Three other details of the drafts (the place of
   `k5a_core`, the exponents of test T8, the proof scheme of the table module) were wrong from memory and were
   corrected against the files.
3. One "State" entry carried a clock time that was not read by `date -u` in the same call (00:10 written at
   00:09:09).
4. One listing of the shared build folder printed several thousand names.
5. The first version of `c12_41b_legs` did not compile (Part 4.1); found by the chain, corrected in one edit.

### 9.3 Not done

- **No part of TD §§5–8 is left as an open hypothesis**; but 20 of the 29 statements are tested, not proved:
  they are the legs.
- N1a's 47 kernel decisions were not run (the entry lemma is the leg's work); the measured kernel time covers
  N1b and the certificates only.
- V3 was tested on the designer's 32 certificates at `i = 30, 36, 40, 58`, not on every certificate that
  `ArcOK41` admits. K5a was tested as a whole statement at `i = 58` only, on random samples.
- S1, S2 and F1b were not tested by instances (Part 4.3). W1 and W2 were derived and tested exactly, not
  proved as tests.
- The assembly (`R15F3Short`, `R15F4Int`, `R15F8Half`) is checked by the kernel over the stubs; no second
  reader has read it, and the design has not been audited.
- No schedule model was run for the three builders; the totals of 6.1 are sums.
- `R14Skel` and `R14Probe` are older than their imports and were left so.
