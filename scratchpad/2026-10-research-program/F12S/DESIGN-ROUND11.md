# F12S, round 11: blueprint for the field `c12_34` (base 8P + 1)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. **It is not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

## State and next step

(Kept current; the newest entry is first. Clock times are from `date -u` in the call that wrote them.)

- 2026-12-24 05:29 UTC: **INTERFACE CHECK COMPILED.** New file `sketch/round11/R11Skel.lean` (sixth sketch file):
  `pair_final_skel`, of the type of F2 `pair_final` (`rfl`), derived from E4, M3, E2, A1, M2, C4, C5 and the
  package's windows; nine `sorry`s there are elementary arithmetic sub-goals of leg F2, not frozen statements.
  Compiled on eventeo at the first attempt: 05:25:24–05:25:30 UTC, exit 0, 5.6 s, 6,550 MB. `R11Layer` and
  `R11Eight` recompiled unchanged for the record (05:17:57–05:18:02, 5.0 s, 6,527 MB, 12 `sorry`; 05:29:01–05:29:05,
  4.7 s, 6,523 MB, 14 `sorry`). The 26 frozen statements are unchanged.
  NOT YET DONE: Parts 1–5 of this file, `BRIEF-LEG11.md`, the removal of my `sorry`-carrying sketch oleans from
  eventeo. **Next step:** write Parts 1–5 below, then the builders' brief.
- 2026-12-24 05:14 UTC: **ALL TESTS AND THE CONSUMER CHECK DONE; no statement changed; the 26 statements are
  frozen as compiled at 04:34.** New since the last entry: `design11-work/consumer_check.py` (ivory, 2.3 s, 141
  checks, all pass: every chain of constants of every consumer leg recomputed from the frozen statements; its
  first run failed on one check through an error of the script itself, a constant not reduced modulo 4, corrected);
  `design11-work/t_ends.py` (eventeo, exact integers, five runs of 0.4 to 4 minutes): the ACTUAL ends J(x), K(x) by
  the package's definitions at P = 2,000,003 and 2,000,029 for 803 and 779 digits (special digits: largest end
  1,007,604 < E8 = 1,198,818; odd multipliers: 987,776; the one digit with an end above E8 has end P + 7 against the
  wall P + 70), and `count_hit` on 1,392 pairs of windows at P = 2,000,003, 2,000,029, 2,000,083 (fewest common
  labels 45,006). Tightest margins: `.357 + 7.508·.019 = .499652 < .5`; case I sizes `1,999,304 < 2,000,000`;
  `Q = 8, |t| = 8`: `.49822 < .5`; middle error `.094376 < .095`; count row (2, 2): ratio `1.022 > 1`.
  NOT YET DONE: Parts 1–5 of this file, `BRIEF-LEG11.md`, the removal of the four `sorry`-carrying sketch oleans
  from eventeo. **Next step:** write Parts 1–5 below, then the builders' brief.
- 2026-12-24 04:46 UTC: **THREE TEST SCRIPTS RUN, ALL PASSED; no statement changed.** `design11-work/t_exact.py`
  (ivory, exact, under 1 s, seeds 11 and 2026): `arc_hit` (17,089 square addresses, 3,655 hit instances, 387 of them
  at edge residues), `mid7_digit` (919 digits), `mid_quad` (4,200 values), `cross_windows` address maps (11,822
  labels), `wallW` (1,200 wall points, largest `6|tau|qd^2/m` = .998). `t_count.py` (eventeo `~/research/design11/`,
  floating, 19 s): `tri_mass` (676 cases, largest mass/bound 1.000000 and .979740 perturbed; the hypothesis
  `9H <= 2P` is needed: 1.113 without), `count2P` (466 brute-force instances, largest error/bound .344),
  `overlap9` (400, smallest true/bound 1.0019), `gauss_gen` (1,218, largest ratio 1.0000), `cert_cross` (299 and the
  kernel sign on 20,000 points). `t_alg.py` (ivory, exact, .74 s): `pair_alg`: the size bound of EB 2.3 is
  1,898,190 < 2,000,000 (margin 5.1 %), 904 modular configurations at primes below 260, none violates the
  statement; no configuration with both Q = 2 or both Q = 6 (decisions D-1, D-3 hold on the enumeration).
  NOT YET DONE: the test of `rel_of_ineq` and of the constants (floating, with the consumer check script), the
  digit-set test of `count_hit` / `special_digits` at P = 2,000,003 (eventeo), the consumer check, Parts 1–5, the
  builders' brief. **Next step:** `design11-work/consumer_check.py` (all chains of constants from the frozen
  statements), then the P = 2,000,003 test on eventeo, then the design text.
- 2026-12-24 04:35 UTC: **SKETCH WRITTEN AND COMPILED (first pass), 26 frozen statements.** Files in
  `sketch/round11/`: `R11Defs.lean` (definitions only), `R11Layer.lean` (12 statements: `cert_cross`, `gauss_gen`,
  `xii2_lemma5_val`, `wtab_bound`, `mid7_digit`, `mid_quad`, `cross_windows`, `tri_mass`, `count2P`, `overlap9`,
  `arc_hit`, `wallW`), `R11Eight.lean` (14 statements: `odd_class8`, `odd_caseI8`, `odd_caseII8`, `end_ineq`,
  `rel_of_ineq`, `end_Qodd`, `even_end_list`, `top_ends8`, `pair_shape`, `mid_ineq`, `pair_alg`, `count_hit`,
  `special_digits`, `pair_final`; `odd_ends8` and the final `c12_34_R11 : Field34` are PROVED there from them),
  `R11Probe.lean` (term, `rfl` and Expr equality with the field `Remaining11.c12_34`: passed), `R11Reuse.lean`
  (46 `#check`s of the reused names, `Ucube = Ugen (phase)` and `Fmid = Fcut … v` by `rfl`, the table sum 7.508).
  All five compiled on eventeo through `compile.sh`, exit 0, 04:34:02–04:34:49 UTC, 5–6.4 s each, peak 6.5–6.8 GB.
  The same bytes are in eventeo `~/research/f12s-r6/src/` (my five `R11*` files only).
  NOT YET DONE: the tests before freezing (statements may still change), the consumer check, Parts 1–5, the
  builders' brief. **Next step:** tests in `design11-work/` (exact: `arc_hit`, `mid7_digit`/`mid_quad`,
  `cross_windows` address maps, `count2P`/`tri_mass`/`overlap9` by brute force, `pair_alg` by enumeration, `wallW`;
  floating: `rel_of_ineq`, the constants), then the consumer check script, then the design text.
- 2026-12-24 04:17 UTC: read also XII14 §§0–4 and §6 (Lemma W, Corollary W, Proposition E, Corollary 8), XII8 §§0–4 (Lemmas
  1–5, Theorem 2), XII2 Lemma 5 and the head and assembly of XII2/PROOF2 (Theorem M2), the Lean of round 8 track S
  (`R8SDefs`: `CrossWin`, `cubeCoef`, `Fmid`; `R8SMiddle`: `mid_cube_digit`, `middle_runs`), of round 10
  (`R10Layer`, `R10Four`, `R10Amend1`, the internals of `R10X1Cert`, `R10X3Gauss`, `R10Z1Lem5`) and the package's
  `Defs`, `Address`, `Windows`, `Labels`, `Next/C0`. **Plan fixed (27 frozen statements, about 30 legs):**
  layer additions (cross certificate, general Gauss lemma, the X₇ segment, cross windows, Lemma 5 with the
  valuation, the weight table, the counting lemma modulo 2P with the perturbed weight, the overlap bound, the arc
  hit), then odd digits (three statements), even ends (inequality (7), the generic relation, the reflection, the
  list, Lemma W), the middle inequality, the algebra of §2.3, the count for the rows (2, 6) and (2, 2), the two
  special digits, and the assembly. The citation of XII14 Corollary 8(b) is replaced by the text's own parity
  argument (decision D-1), Corollary 8(a) is re-derived from Lemma W and the round's end relation (decision D-2),
  and the count row (3, 1) is dropped because the text's own shortcut closes alternative 1 (decision D-3).
  **Next step:** write `sketch/round11/R11Defs.lean`, `R11Layer.lean`, `R11Eight.lean`, `R11Probe.lean`; compile
  on eventeo; then the tests (`design11-work/`), the consumer check, Parts 1–5 and the builders' brief.
- 2026-12-24 04:04 UTC: BOTH TEXTS READ IN FULL (eight-bridge = EB, cofactor-eight = E8), plus eight-24 (T24) §§1–3, which EB
  cites for its counting lemma and square coordinates. **First finding: the round is much larger than the
  director's 20 legs.** EB is a statement about PAIRS and cites, beyond the round-10 layer: (i) XII14 Corollary
  8(a) (every end ≤ P + 1029; in XII14 it rests on XII5 Theorem C and Lemma W); (ii) XII14 Corollary 8(b) (no nice
  word with both digits in 𝒦₈; it rests on XII8 Corollary 4, i.e. Theorem 3 with two double-precision
  computations, and on XII2 Theorem M2, 6,078 words); (iii) XII8 Theorem 2 (the middle certificate) for the two
  designated segments X₁, X₇ in BOTH orientations with the square window of the LONGER end; (iv) T24 §1 (a
  counting lemma modulo 2P with a parity frequency) and EB §3's perturbed weight; (v) XII2 Lemma 5 in its full
  form 2·v₂(n) = v₂(m) − 1 (round 10's Z1 has only "v₂(m) odd", useless at m = 8P); (vi) cross-end distinctness
  (a square digit of one end against a cube digit of the other), which `Next.c12_0_holds` does not give.
  Working plan for (i) and (ii), to be verified before freezing: (i) for m = 8P follows inside the round from the
  round's own end relation plus XII14 Lemma W (no Theorem C); (ii) is used by EB only in §2.3 alternative 2 when
  both ends have Q = 2, and there the text's own parity argument of alternative 1 (h, h′ odd; σ = +1 gives a = c,
  σ = −1 gives c = m − a and h′ even) closes the case without the citation: a DEVIATION FROM THE TEXT'S ROUTE,
  not a repair of a gap; to be tested by script and stated plainly.
  **Next step:** read XII14 §2 (Lemma W), XII8 §§1–4 (Theorem 2), the Lean of rounds 8 and 10 (what is general
  enough to reuse: `CrossWin`, `middle_runs`, `cert1`'s internals, `lemma8`, `lemmaR`), then Part 1's table.
- 2026-12-24 04:03 UTC: design file created. Read so far: the designers' brief, `TOOLS/IVORY-RULES.md`,
  `DESIGN-ROUND10.md` with Amendment 1, `BRIEF-LEG10.md`, `r10-work/AUDIT-R10.md` (both phases),
  `r10-work/MANIFEST-R10.txt`, the head of `conj12s/README.md`. **Next step:** the rest of the README, then the
  two texts (`eight-bridge/PROOF.md`, `cofactor-eight/PROOF.md`) in full, then the step table (Part 1).
  Nothing compiled yet; nothing of mine runs anywhere.
