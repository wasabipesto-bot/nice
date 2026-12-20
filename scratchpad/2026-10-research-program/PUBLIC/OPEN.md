# Open items

Updated 2026-12-20 21:36 UTC. To work on an item of section 2 or 3, first open an issue titled `claim: <item>`
(for example `claim: 2(a)`). Before working on anything in section 1, ask in an issue. Read
[`DEAD-ENDS.md`](DEAD-ENDS.md) before starting, and [`CONTRIBUTING.md`](CONTRIBUTING.md) before sending a pull request.

## 1. In progress here (claimed)

- **(a) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 3,700,000 (`PUSH24/XII12/`, `PUSH24/XII13/`; written proofs checked
  three times; 3,700,000 ≤ m/3 < 10,819,336 by a computation verified by separate code); the bases
  below (333,334 ≤ m/3 < 3,700,000, all digits) are inside the exact run to 16,000,000, merged and verified on
  2026-12-16 (C12.44): closed for every prime.
- **(b) Conjecture 12, exact computations: done to 16,000,000** (2026-12-16, C12.44: every base ≤ 16,000,000 merged and
  verified, none nice; with the recorded theorems every base with b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows
  are closed). The prime run 10⁶ < b − 1 < 6,880,923 on a second machine is now a cross-machine check only. [Done 2026-12-17: merged and verified, and identical base by base to the cluster run at all 390,565 bases.] [2026-12-20 21:36 UTC: a second full run 1,000,001–16,000,000 with an independent program is prepared, not run (C12.81, `PUSH24/XII6/run2/`); whether it runs is with the user.] Program:
  `PUSH24/XII6/bridge.c`.
- **(c) Conjecture 1.** The base-32 count: done 2026-12-16 (C1.1: R(32) = 1.0209 ± 0.0254; pooled last step no deficit at
  the level measured under the frozen model). The conjecture itself (large b = 2ᵏ) stays open.
- **(d) Conjecture 12: done 2026-12-19 (C12.72: settled; the only nice two-run root in any base is 69 in base 10;
  a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person).** Issues 99, 103 and 105 delivered and closed (C12.68–C12.71); items 2(d) and 2(t) leave this section
  as done. [2026-12-20: issue 107 (item 2(a), (O8)) delivered, C12.73; the second run of C12.16's range A is done
  (addendum under C12.16).] [Delivered 2026-12-20: issue 115, C10.4.] [Delivered 2026-12-20: issue 121, C10.7; issues 125, 127, 129, C12.74–C12.77 (with 123).] **Claimed: a direct Lean exclusion for the
  class (4; 2; 16), aimed at the hypothesis `c12_55f` (issue 131, the contributor Lumen, acknowledged).** [2026-12-20: a note was posted
  for the contributor at 16:31 UTC: the field is bypassed in the package (F12S.11); what is left of it is m = 4P, 8P, 2^i,
  3·2^i; at 2^i a proof would still give the written part of C12.37 from e = 44 (lead L2).] [2026-12-20 19:08 UTC: claims 131, 133 and 135
  delivered (pull requests 132, 134, 136; C12.78–C12.80): 132 proves the class (4; 2; 16) only at moduli where m/2 has an
  odd divisor 7 ≤ t ≤ 3000, which none of the four shapes has, so `c12_55f` stays bypassed, not proved; 134 and 136 derive
  `c12_37` and `c12_58` in Lean from six other hypotheses, which remain (F12S.12).] **Claimed: a common Lean reduction for
  C12.45 and C12.46 on the mixed powers 2^i·3^j (issue 137, the contributor Lumen, acknowledged 17:42 UTC with a note that
  `smooth_big` already covers i ≥ 11 at m ≥ 10⁹ (F12S.11), so what is open there is 3 ≤ i ≤ 10 at m ≥ 10⁹ and the bases of
  C12.46 below 10⁹).** The assembly of the chain is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.3): `conj12_of_remaining : Remaining → Niceness.conj12` derives Dan's statement, imported unchanged, from 17 recorded results taken as hypotheses, with Proposition V and C12.70 proved there; this is not a Lean proof of conjecture 12, and seven of the 17 hypotheses (the runs C12.1, C12.9, C12.44, and C12.15's Theorem E, C12.16, C12.13, the certificate of C12.65) contain computations that the designer judges beyond Lean's kernel, with parts of C12.37 and C12.59 too [superseded 2026-12-20 05:08 UTC: the assembly now has 27 hypotheses and eleven statements proved in Lean (F12S.4–F12S.8)].
  [Earlier text of this item, superseded 2026-12-19: (d) Conjecture 12, the three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3) for 16,000,000 < b − 1 < 10⁹ (item 2(d)): claimed (issue 103, the contributor Lumen, acknowledged). Also Lumen's and still open: issue 99 (partly delivered, C12.68). [Delivered 2026-12-19: issues 95 and 97, C12.67; issue 101, C12.69.] [Delivered 2026-12-19: issue 91 (a finite list of unit directions near the 16M boundary), C12.64; issue 93, C12.65.] [Earlier claims here, delivered 2026-12-18: issue 63 (the class (4; 2; 16)), C12.47; issue 75 (weighted divisor ranks and a lower Corollary 12 cutoff), C12.54, C12.55; issue 83 (unit exceptions at the exact-run boundary and wider diagonal denominators), C12.60; issues 85, 87, 89, C12.61–C12.63.]]
- **(e) Under check here:** nothing at the moment. The chain in the gap was read a third time as one argument (`contrib-checks/pr104/CHECK-C.md`, 2026-12-19: it holds
  as stated). The third reading of the chain at 10⁹ is done: holds as recorded
  (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18). The third reading at
  9·10¹² is done (`contrib-checks/pr76/CHECK-C.md`). The third reading of the whole chain at 10¹⁴ (C12.53 (S3)) is done:
  no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC). The third reading of pull request 60's analytic inputs is done (C12.45,
  checked three times). Pull requests 46 to 114 are checked and recorded (C12.35 to C12.73, C3.1, C10.2, C10.3). Issues 39, 41, 43, 45, 47,
  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 101, 103, 105, 107, 109, 111, 113, 115, 117, 119, 121, 123, 125, 127, 129, 131, 133 and 135 were delivered and are closed.
- **(f) Conjecture 12, the layer above Theorem S: done as far as Corollary 12** (`PUSH24/XII16/`, C12.43: no nice
  two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth; written, checked three times). Nothing further is in
  progress on it here. Theorem S itself: `PUSH24/XII15/` (C12.42). [2026-12-18: carried down to 10¹⁴ by contributed
  proofs, C12.47–C12.53.]

### Contributed results

- **Conjecture 12, an explicit threshold** (contributed by Lumen, pull request 4, checked twice here: `contrib-checks/pr4/`): no nice two-run number in any base with b − 1 ≥ 10^(10⁹), for every factorisation of
  b − 1 (`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). Conjecture 12 is thereby reduced to finitely many bases;
  it stays open.
- **Conjecture 12, a positive deficit in every large base** (contributed by Lumen, pull request 2, checked twice here:
  `contrib-checks/pr2/`): some δ > 0 and B (not computed) with at most (1 − δ)·b distinct digit values for every
  two-run word of length ⌈b/5⌉ in every base b ≥ B (`contrib/lumen/c12-continuity/`; `EXPERIMENTS.md` C12.18).
- **Conjecture 6, constructive form, six witnesses** (contributed by Lumen, pull request 6, verified here:
  `contrib-checks/pr6/`): explicit roots at k = 18, 21, 22, 23, 25, 26 (`contrib/lumen/c6-witnesses/`; `EXPERIMENTS.md`
  C6W.1).
- **Conjecture 6, constructive form, two more witnesses** (contributed by Lumen, pull request 11, verified here by exact
  integers): explicit roots at k = 9 (two roots, D = 388 ≥ 384) and k = 10 (D = 769 ≥ 768) (`contrib/lumen/c6-perturb/`;
  `EXPERIMENTS.md` C6W.2). Its Lean files were checked here (`contrib-checks/pr11/`): compiled against the pinned
  package, standard axioms only.
- **Conjecture 12, a lower threshold with an explicit deficit** (contributed by Lumen, pull request 12, checked three
  times here: `contrib-checks/pr12/`): D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000; so no nice
  two-run number there (`contrib/lumen/c12-density/`; `EXPERIMENTS.md` C12.19).
- **Beyond conjecture 12, bounded runs** (contributed by Lumen, pull request 14, checked three times here: `contrib-checks/pr14/`):
  for each k, roots of length ⌈b/5⌉ covered up to an ε fraction by k constant runs have D ≤ (1 − δ)·b for b ≥ B
  (not computed); so a nice number has more than k runs in every large base (`contrib/lumen/bounded-runs/`;
  `EXPERIMENTS.md` C12.20).
- **Beyond conjecture 12, run growth** (contributed by Lumen, pull request 16, checked three times here: `contrib-checks/pr16/`):
  a nice number with k maximal constant runs has b − 1 < 10^(10^(30(k+1)³)) (`contrib/lumen/run-growth/`;
  `EXPERIMENTS.md` C12.21).
- **Conjecture 5, every base b ≥ 20** (contributed by Lumen, pull request 18, checked twice here: `contrib-checks/pr18/`):
  the written construction of `PUSH24/V2/` with changed target state marginals, so that the interior condition is no
  longer needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Formalised here since 2026-12-15 (`F5C/conj5c/`, audited; C5.8).
- **Bounded runs, explicit constants** (contributed by Lumen, pull request 22, checked twice here: `contrib-checks/pr22/`):
  ε = δ = 1/Z and B = Z + 1 in C12.20, and the run-growth constant 30 lowered to 9/4 (`contrib/lumen/run-deficit/`;
  `EXPERIMENTS.md` C12.25).
- **Conjecture 6, existence form, larger constants for all large bases** (contributed by Lumen, pull requests 28 and 30, each
  checked twice here: `contrib-checks/pr28/`, `pr30/`): every θ < 0.6707 (with a greedy lemma for distinct low prefixes),
  then every θ < 1 − 3/(5e) = 0.7793, for all sufficiently large b (thresholds not evaluated, very large); pull request 30
  also gives a partial result towards conjecture 3 (neither clause in full) (`contrib/lumen/long-prefix/`,
  `contrib/lumen/middle-alphabet/`; `EXPERIMENTS.md` C6E.1, C6E.2).
- **Conjecture 12, the lowest threshold** (contributed by Lumen, pull request 24, checked three times here:
  `contrib-checks/pr24/`): D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000; so no nice
  two-run number there (`contrib/lumen/c12-bridge/`; `EXPERIMENTS.md` C12.26).
- **Conjecture 5, every base b ≥ 2** (contributed by Lumen, pull request 20, checked three times here relative to the cited
  statements of `PUSH24/V2/`, each re-read at b = 2 and 3: `contrib-checks/pr20/`): for every b ≥ 2 and every large feasible
  k a k-nice number exists (`contrib/lumen/c5-small/`; `EXPERIMENTS.md` C5.7).
- **The distinct-digit central limit theorem, rate b^(−1/4) up to logarithms** (contributed by Lumen, pull request 26,
  checked twice here: `contrib-checks/pr26/`): 100·(ln b)^(3/4)·b^(−1/4) for every b ≥ 2^100 with b mod 5 ≠ 1
  (`contrib/lumen/clt-rate/`; `EXPERIMENTS.md` CLT.2).
- **Revised texts of the two contributed conjecture 12 proofs** (pull request 9, `contrib/lumen/c12-revisions/`):
  reviewed here (`contrib-checks/pr9/REVIEW.md`), faithful incorporations of the reports, nothing of the mathematics
  changed; a formaliser should use the revised texts.
- **Conjecture 12, b − 1 = 7·prime** (contributed by Lumen, pull request 32, checked twice here: `contrib-checks/pr32/`):
  no nice two-run number for every prime P ≥ 3,603,600 (`contrib/lumen/cofactor-seven/`; `EXPERIMENTS.md` C12.28).
- **Conjecture 12, b − 1 = 4·prime** (contributed by Lumen, pull request 34, checked twice here: `contrib-checks/pr34/`):
  (O4), and no nice two-run number, for every prime P ≥ 36,000,000 (`contrib/lumen/cofactor-four/`; C12.29).
- **Conjecture 12, b − 1 = 8·prime** (contributed by Lumen, pull request 36, checked twice here: `contrib-checks/pr36/`):
  (O8), and no nice two-run number, for every prime P ≥ 200,000,000, unconditionally (`contrib/lumen/cofactor-eight/`;
  C12.30).
- **Conjecture 12, the class τ = ±24 of b − 1 = 8·prime** (contributed by Lumen, pull request 38, checked twice here:
  `contrib-checks/pr38/`): ends below min(13m/100, m/12 + 12·P^(3/4)) for P ≥ 400,000; an end bound for one class,
  not part of (O8) (`contrib/lumen/eight-24/`; C12.31).
- **Conjecture 12, b − 1 = 4·prime down to 4,000,000** (contributed by Lumen, pull request 40, checked twice here:
  `contrib-checks/pr40/`): (O4), and no nice two-run number, for every prime P ≥ 4,000,000 (`contrib/lumen/four-bridge/`;
  C12.32).
- **Conjecture 12, b − 1 = 7·prime down to 7P ≥ 16,000,000** (contributed by Lumen, pull request 42, checked twice here:
  `contrib-checks/pr42/`): no nice two-run number for every prime P ≥ 2,285,741 (`contrib/lumen/seven-bridge/`; C12.33).
- **Conjecture 12, b − 1 = 8·prime down to 2,000,000** (contributed by Lumen, pull request 44, checked twice here:
  `contrib-checks/pr44/`): no nice two-run number for every prime P ≥ 2,000,000, pairs only (`contrib/lumen/eight-bridge/`;
  C12.34).
- **Conjecture 12, b − 1 = 3^e** (contributed by Lumen, pull request 48, checked three times here: `contrib-checks/pr48/`,
  with the computation for e = 16, 17, 18 re-run here): no nice two-run number for every e ≥ 16
  (`contrib/lumen/ternary-ends/`; C12.35).
- **Conjecture 12, b − 1 = 4·3^j** (contributed by Lumen, pull request 50, checked three times here: `contrib-checks/pr50/`):
  no nice two-run number for every j ≥ 29 (`contrib/lumen/mixed-ends/`; C12.36).
- **Conjecture 12, b − 1 = 2^e** (contributed by Lumen, pull request 46, checked three times here: `contrib-checks/pr46/`,
  with the computation for 24 ≤ e ≤ 29 re-run here): every end below (b − 1)/10, so no nice two-run number, for every
  e ≥ 24 (`contrib/lumen/smooth-ends/`; C12.37).
- **Conjecture 12, b − 1 = 4·3^j from j = 14** (contributed by Lumen, pull request 52, checked twice here:
  `contrib-checks/pr52/`, with j = 14 … 18 re-run here): no nice two-run number for every j ≥ 14
  (`contrib/lumen/mixed-bridge/`; C12.38).
- **Conjecture 12, b − 1 = 9·2^i** (contributed by Lumen, pull requests 54 and 56, checked here: `contrib-checks/pr54/`
  twice plus a third check of its §5, `contrib-checks/pr56/` twice with the computation re-run at all 37 exponents): no
  nice two-run number for every i ≥ 21 (`contrib/lumen/nine-dyadic/` for i ≥ 58, C12.39; `contrib/lumen/nine-bridge/` for
  21 ≤ i ≤ 57, C12.40).
- **Conjecture 12, b − 1 = 3·2^i** (contributed by Lumen, pull request 58, checked twice here: `contrib-checks/pr58/`, with
  the computation for 23 ≤ i ≤ 57 re-run here): no nice two-run number for every i ≥ 23 (`contrib/lumen/three-dyadic/`;
  C12.41).
- **Conjecture 12, the family b − 1 = 2^i·3^j** (contributed by Lumen, pull requests 60 and 62, `contrib-checks/pr60/` three
  times, `contrib-checks/pr62/` twice with the computation re-run): no nice two-run number for i, j ≥ 3 above 1.6·10⁷
  (`contrib/lumen/smooth-interior/`, C12.45; `contrib/lumen/smooth-bridge/`, C12.46).
- **Conjecture 12, the class (4; 2; 16)** (contributed by Lumen, pull request 64, checked twice here: `contrib-checks/pr64/`):
  ends < m/16 + 100√m from b − 1 ≥ 10¹⁶ (`contrib/lumen/four-sixteenth/`; C12.47).
- **Conjecture 12, g = 9 at heavy-smooth m** (contributed by Lumen, pull request 66, checked twice here:
  `contrib-checks/pr66/`): no end ≥ ⌈m/10⌉ for 7 ≤ m₆ ≤ 31,886 from 10¹⁶; local step in Lean (`contrib/lumen/heavy-nine/`;
  C12.48).
- **Conjecture 12, b − 1 = 7·2^i** (contributed by Lumen, pull request 68, checked twice here: `contrib-checks/pr68/`): no
  run ≥ m/10 of a digit with gcd(x², m) = 7 in a nice two-run number from 2·10¹⁷ (`contrib/lumen/heavy-seven/`; C12.49).
- **Conjecture 12, unit digits from 10¹⁶** (contributed by Lumen, pull request 70, checked twice here:
  `contrib-checks/pr70/`): and Corollary 12 from 10¹⁶ for m₆ > 10,560 (`contrib/lumen/unit-cutoff/`; C12.50).
- **Conjecture 12, unit digits and the eleven classes from 10¹⁴** (contributed by Lumen, pull request 72, checked twice
  here: `contrib-checks/pr72/`): and Corollary 12 from 10¹⁴ for m₆ > 10,560 (`contrib/lumen/joint-cutoff/`; C12.51).
- **Conjecture 12 from 10¹⁴** (contributed by Lumen, pull requests 68, 70, 72; the logic of each synthesis checked by two
  referees here): no nice two-run number for every b − 1 ≥ 10¹⁴ (C12.53; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.)
- **The walls of XII16 in Lean** (contributed by Lumen, pull request 74; statements audited by one referee here:
  `contrib-checks/pr74/`): Lemmas 1–3, Proposition 4 and its two tests (`contrib/lumen/two-pair/`; C12.52).
- **Conjecture 12 from 9·10¹²** (contributed by Lumen, pull request 76, checked twice here: `contrib-checks/pr76/`):
  unit digits and the eleven classes from 9·10¹² (C12.54) and the synthesis: no nice two-run number for every
  b − 1 ≥ 9·10¹² (C12.55; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.) (`contrib/lumen/divisor-ranks/`).
- **Conjecture 12, g = 9, class-conditional** (contributed by Lumen, pull request 78, checked twice here:
  `contrib-checks/pr78/`): two equal cube labels in every window of m/12 for a digit assumed in a g = 9 class, m > 1.6·10⁷
  (`contrib/lumen/nine-translates/`; C12.56); it classifies no digit and by itself closes no base.
- **Conjecture 12, g = 3, 4, 7, 8, class-conditional** (contributed by Lumen, pull request 80, checked twice here:
  `contrib-checks/pr80/`): the same in every window of 49m/500 outside an exception table (`contrib/lumen/six-classes/`;
  C12.57); it classifies no digit and by itself closes no base.
- **Conjecture 12, b − 1 = 7·2^i, 22 ≤ i ≤ 43** (contributed by Lumen, pull request 82, checked twice here with the
  computation re-run: `contrib-checks/pr82/`): no nice two-run number; the row is closed for every i
  (`contrib/lumen/seven-dyadic/`; C12.58).
- **Conjecture 12, units ±1 + a·m/h** (contributed by Lumen, pull request 84, checked twice here: `contrib-checks/pr84/`):
  no long end from m ≥ 2048(h² + 2)² (`contrib/lumen/unit-arcs/`; C12.60).
- **Conjecture 12, the classification from 4·10¹⁰** (contributed by Lumen, pull request 86, checked twice here:
  `contrib-checks/pr86/`): an independent route, superseded in range (`contrib/lumen/short-direction/`; C12.61).
- **Conjecture 12, unit digits from 10⁹** (contributed by Lumen, pull request 88, checked twice here: `contrib-checks/pr88/`;
  the ledger recomputed in exact arithmetic by one referee) (`contrib/lumen/two-lifts/`; C12.62).
- **Conjecture 12 from 10⁹** (contributed by Lumen, pull request 90, checked twice here: `contrib-checks/pr90/`): non-unit
  digits in the eleven classes from 10⁹ and the synthesis: no nice two-run number for every b − 1 ≥ 10⁹ (C12.63; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.)
  (`contrib/lumen/spaced-lifts/`).
- **Conjecture 12, unit digits from 16,000,000** (contributed by Lumen, pull requests 92 and 94, each part checked twice
  here: `contrib-checks/pr92/`, `contrib-checks/pr94/`): a necessary condition (C12.64) and the residual cases with an
  exact certificate (C12.65): for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in) (`contrib/lumen/unit-list/`, `contrib/lumen/unit-residuals/`).
- **Conjecture 12, the non-unit box from 16,000,000** (contributed by Lumen, pull request 96, checked twice here:
  `contrib-checks/pr96/`): a long non-unit digit is in branch (i) or (ii); a partial result that closes nothing by itself
  (`contrib/lumen/nonunit-box/`; C12.66).
- **Conjecture 12, the non-unit half from 16,000,000** (contributed by Lumen, pull requests 98, 100, 102, each checked
  twice here: `contrib-checks/pr98/`, `contrib-checks/pr100/`, `contrib-checks/pr102/`): the relation with Q ≤ 64,
  |τ|/g ≤ 300 (C12.67), the table of 175 triples (C12.68, partial), and below 10⁹ the eleven classes or three residual
  triples (C12.69) (`contrib/lumen/phase-box/`, `contrib/lumen/box-descent/`, `contrib/lumen/progression-grid/`).

## 2. Open and unclaimed, nearest first (a judgement)

- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.** [Done 2026-12-20: C12.73, (O8) for every prime P ≥ P₀(8) with C12.30; contributed, checked twice, the computation verified in full by a referee's own program.] No nice two-run number for every prime P ≥ 2,000,000
  (contributed: C12.30 from 2·10⁸ with (O8), C12.34 from 2·10⁶, pairs only); the primes P < 2,000,000 are inside the
  exact run to 16,000,000, merged on 2026-12-16 (C12.44): b − 1 = 8P is closed for every prime. Open: the
  individual-digit bound (O8) of `PUSH24/XII14/PROOF.md` §6 for P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸, no longer needed for
  conjecture 12. The end bound for the class τ = ±24 is done (contributed, C12.31); pointers for the
  method: `PUSH24/XII10/PROOF.md` §10, `PUSH24/XII9/PROOF.md` §9, `contrib/lumen/cofactor-eight/`.
- **(b) Conjecture 6, constructive form: done in Lean.** The pinned `Niceness.conj6constructive` is proved in Lean,
  unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`, audited; C6R.4). What a reader must know: the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head
  `2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of
  stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from
  the proof); for k ≥ 36 it is the explicit audited program (`F6R/`); C = 5191, exponent 3. It is checked by the Lean
  kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it
  counts as resolved there is his decision.
  With the existence form (`Niceness.conj6`), both pinned statements of conjecture 6 are proved in Lean. Still worth
  doing, open and unclaimed: an explicit program for k < 36 (for example a proof that the greedy step of the `C6T/`
  design succeeds for every k, `C6T/NOTES.md` §4–§5); a human reading of the Lean proofs; Lean for the written
  existence constants θ < 0.7793 (contributed, `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`).
- **(c) Conjecture 12, b − 1 = 2^i·3^j.** The only other shape with long ends among the bases up to 10⁶ (24 bases;
  `EXPERIMENTS.md` C12.14). Five rows settled (contributed, checked here): 2^e for every e (C12.37 for e ≥ 24,
  `contrib/lumen/smooth-ends/`; e ≤ 19 by the verification to 10⁶; 20 ≤ e ≤ 23 by all-digit exhaustive runs, e = 20–22
  referee B, e = 23 the same program run by the coordinator, `contrib-checks/pr46/RUN-E23-ALL.md`); 3^e for e ≥ 16
  (C12.35, `contrib/lumen/ternary-ends/`; e ≤ 15 inside the exact run to 16,000,000 [done 2026-12-16: C12.44], e ≤ 12 already covered by the
  verification to 10⁶); 4·3^j for j ≥ 14 (C12.38, `contrib/lumen/mixed-bridge/`; j ≤ 13 inside the exact run [done 2026-12-16: C12.44]); 9·2^i for
  i ≥ 21 (C12.39, C12.40, `contrib/lumen/nine-dyadic/`, `contrib/lumen/nine-bridge/`; i ≤ 20 inside the exact run [done 2026-12-16: C12.44]);
  3·2^i for i ≥ 23 (C12.41, `contrib/lumen/three-dyadic/`; i ≤ 22 inside the exact run [done 2026-12-16: C12.44]). Claimed: a uniform treatment of
  2^i·3^j [delivered 2026-12-18]. All five rows are closed for every exponent since 2026-12-16 (C12.44 for the exponents in the
  run). **Since 2026-12-18 the whole family 2^i·3^j is settled** (C12.45 for i, j ≥ 3 from 10¹⁶, C12.46 for the 591
  bases between 1.6·10⁷ and 10¹⁶, the rows, the exact run, and Proposition V for 2·3^j; contributed, each part checked at
  least twice; nothing in Lean). Open: the heavy-smooth members above 2·10¹⁷ whose cofactor prime to 6 is greater than 1: m of the forms (α′) 2^e·H′,
  (β′) 3^f·W, (γ′) 2^e·3^f·H of C12.43 (Corollary 12, Proposition L′) with m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) between 2 and
  10,560; and smooth bases in general below 2·10¹⁷. [superseded 2026-12-18: C12.53, which closes these cells from 10¹⁴ with
  C12.47 ((4; 2; 16)), C12.48 (g = 9) and C12.49 (7·2^i)]
- **(d) Conjecture 12, the finite range.** [Correction 2026-12-20: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).] [Done 2026-12-19: C12.72, conjecture 12 settled; section 1(d).] A lower threshold: done in this form (contributed, C12.26: b − 1 ≥ 10^72,000, in
  writing), and since 2026-12-16 from 2·10¹⁷ outside the heavy-smooth family (C12.43, written, checked three times), and every base ≤ 16,000,000 by computation (C12.44; b mod 5 ≠ 1, the others by Proposition V). **Since 2026-12-18 from 10¹⁴** (C12.53: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading of the whole chain at 10¹⁴ as one argument found no gap (`contrib-checks/pr72/CHECK-C.md`, 2026-12-18 06:14 UTC: every leaf of the case tree has exactly one closing statement, each input used inside its range; tightest inequality, the diagonal exclusion at Q = 1, r = 5 at 10¹⁴, holds by at least 1.8 % in exact arithmetic); pieces in Lean (the local lemmas of the contributions and C12.52), not the chain; not read by a human.)
  [superseded 2026-12-18: C12.55, C12.59, next sentences] **The remaining problem is the range 16,000,000 < b − 1 < 10¹⁴.** Exact computation cannot cover it: the cost grows
  about like b^1.6 per base and there are about 10¹⁴ bases; a lower cutoff by proof is the route (item (t), claimed:
  issue 75). Also wanted: Lean for the chain; a human reading.
  **Since 2026-12-18 (later) from 9·10¹²** (C12.55: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were then read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.) **The one remaining problem** (C12.59, a
  conditional reduction derived by both referees of pull request 80): the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹². If it holds, there is no nice two-run number in that range (for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in that base); it is proved from 9·10¹² (C12.54), and the
  exact run below 16,000,000 found no nice number but does not verify it there. Exact computation cannot cover the range;
  a lower cutoff by proof is the route (item (t); claimed: issue 83). Also wanted: Lean for the chain; a human reading.
  [superseded 2026-12-18: C12.63, next sentences.] **Since 2026-12-18 (evening) from 10⁹** (C12.63: contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading then read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.)
  **The one remaining problem** (C12.59, unchanged, now of interest for 16,000,000 < m < 10⁹): the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 10⁹; if it
  holds, there is no nice two-run number in that range. It is proved from 10⁹ (C12.62, C12.63 (i)). The exact run (C12.44) listed, in every base 10⁶ < b ≤ 1.6·10⁷ with b mod 5 ≠ 1, the digits with an end ≥ ⌈L/2⌉ (L = ⌈b/5⌉; ⌈L/2⌉ ≥ ⌈m/10⌉) that its search found, all in five of the eleven classes or their additions for m ≡ 2 (mod 4), with completeness outside its candidate digits re-checked by a different program at 355 bases; whether the classification over 16,000,000 < b − 1 < 10⁹ could be covered by computation is an open question.
  A lower cutoff by proof is a route (item (t); claimed: issue 91). Also wanted: Lean for the chain; a human reading.
  [2026-12-19: the unit half is done: for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in).] **What is open now:** Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by Lumen, issue 97). [superseded 2026-12-19: C12.67–C12.69]
  [2026-12-19, later] With C12.66–C12.69: for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at 16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59. **What is open now:** Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual families of digits, (g, Q, t) = (3, 1, 6), (4, 1, 6), (9, 4, 3) (in (g; Q; |τ|) form (3; 1; 18), (4; 1; 24), (9; 4; 27)): either they are shown to have no long end in that range, or the reduction C12.59 is extended to them (claimed by Lumen, issue 103). Evidence, not proof: the referees' exact computations found no long end at those triples in the range (5,982 digits at 1,831 moduli). [superseded 2026-12-19: C12.70–C12.72, conjecture 12 settled]
  **[2026-12-19] Done:** **Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above 16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests 60–106) on top of this program's XII-series. Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P (range A for 5,333,334 ≤ P ≤ 10,819,335; the bridge and a second computation for 10,819,336 ≤ P < 44,184,955), run once by this program and until 2026-12-19 checked on samples only, were run a second time in full that day by an independent program: identical at every base for range A, identical totals and digit-list hash for the others (`PUSH24/XII13/rangeA2/REPORT.md`, `PUSH24/XII13/bridge2/REPORT.md`); the thresholds of its Theorems A1, A3 and B, recorded from floating-point computation, were recomputed that day in rigorous interval arithmetic: each is exactly the least integer at which its inequality holds, and no class list or decision changes (`PUSH24/XII13/thresholds2/REPORT.md`; not checked there: that each inequality stays true for every larger M, spot points only); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those) [superseded 2026-12-20: Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since 2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)].
  Referees' planning estimates (not results): a direct exact computation over what remains is not within reach as it
  stands (`contrib-checks/pr96/CHECK-A.md`, `CHECK-B.md`). [The older list follows, superseded 2026-12-18:
  C12.53.] Open: the
  gap 16,000,000 < b − 1 < 2·10¹⁷ (outside the settled families and rows;
  10^5,592,406 in Lean), and the heavy-smooth family above 2·10¹⁷ (since 2026-12-18 only its members with a cofactor prime
  to 6 greater than 1, item (c)); Lean at the 10^72,000 threshold; a Lean statement of
  the deficit;
  and the bases in that range by families. For b − 1 without a large prime factor: five rows are settled by
  contributed proofs (item (c)); smooth bases in general remain open; what the per-base cover check lacks: `EXPERIMENTS.md` C12.14, `DEAD-ENDS.md` §3, `PUSH24/XII11/NOTES.md` (claimed and released by Lumen on
  2026-12-14, issues 1, 3, 10).
- **(e) Conjecture 5.** The bases below 20: done in writing (contributed, C5.7, `contrib/lumen/c5-small/`). Open: Lean for
  2 ≤ b < 20 (Lean has every b ≥ 20 since 2026-12-15, `F5C/conj5c/`; writing has every b ≥ 2: `PUSH24/V2/` from 216, the
  contributed `contrib/lumen/c5-interior/` from 20 and `contrib/lumen/c5-small/` from 2). The proof for b ≥ 2 is a
  different construction (a long repunit denominator), so its formalisation is a separate, larger job, not a change
  of `F5C/conj5c/`. Also open: an explicit k-nice number; any bound on K_b. The estimate `MinorArcBound` (`PUSH24/V/knice/KNice5/TheoremR.lean`) as an open
  question in itself.
- **(f) Digit-sum theorems and middle digits.** Lower base thresholds (below 2^28, 2^166, 2^848 for degrees 2, 3,
  4: `LEANC/digitsum-exact/`, `PUSH24/T/digitsum-low/`). Lean for the central limit theorem for the number of
  distinct digits (`PUSH24/CLT/`, written proof, checked twice). Its rate: b^(−1/4) up to logarithms, done (contributed, CLT.2). Open: the optimal rate, a local limit theorem, Lean
  for either central limit theorem.
- **(g) Conjectures 1–4.** Open. [2026-12-20, conjecture 3: C3.1 gives the separation requirement alone, at more than the requested count, for prime powers b ≥ b₀ (ineffective), b mod 5 ≠ 1; exterior distinctness jointly with separation stays open, and a model estimate (not a proof) says the fixed-M route cannot reach it.] Read `DEAD-ENDS.md` §1 first. Conjecture 3: a contributed partial result (C6E.2, pull
  request 30) gives neither clause in full; both clauses remain open, and the result's threshold is not evaluated.
  - 1: open; the calibration counts show no penalty, and a few percent is not excluded. Not yet tried: an
    arithmetic identity tying the two missing labels to n (statistics cannot do it).
  - 2: open; no method below exhaustive search (four rounds closed, and the Subset Sum method of BX.5). Not yet tried: a decision or counting method
    that never lists pairs; using the structure of the lists (see 4).
  - 3: open, assessed as out of reach of the tools here (`PUSH24/III/NOTES.md`). Not yet tried: a count at small
    bases as calibration. The interval-like variant looks provable by the method of conjecture 10.
  - 4: mis-accounted as stated, and Hopcroft-hard for arbitrary lists. Not yet tried: a join that walks both
    prefix-closed digit trees and prunes on the interior block over a subtree (a p-adic or mixed bound).
- **(h) Conjecture 6, existence form.** Larger θ asymptotically: done (contributed, C6E.1, C6E.2: every θ < 0.7793 for all
  sufficiently large b). Remaining: an explicit threshold for those constants, any of them in Lean, and constants above
  0.6405 from an explicit base such as 2^100. A written, human-readable account of the equidistribution argument that
  exists in Lean (`PUSH24/E/edge/`). θ above 0.64053 needs that argument when the prescribed part of the root is
  longer than the free part.
- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2).
  Anything below k = 36369. [2026-12-20: the written cutoff is now k = 353 (C10.3; exact for that argument); intervals and every large base b ≢ 1 (mod 5), asymptotically (C10.2, no threshold). Claimed: a Lean proof of C10.3's §2 (issue 115, Lumen). Open: below k = 353; an explicit threshold for C10.2.] [2026-12-20 05:34 UTC: C10.3's §2 in Lean (C10.4); the written cutoff is
  now k = 125 (C10.5, exact for that argument); explicit thresholds for C10.2 from 2^192 / 2^256 / 2^2048, conditional on C10.5's
  argument re-run (C10.6). Still open: the Lean theorem's own cutoff; a written cutoff below 125 needs a new argument.]
- **(j) Conjecture 12 in Lean, beyond C12.24.** Done here: every b ≥ 10^5,592,406 + 1 (`F12C/`, `EXPERIMENTS.md` C12.24).
  Open and unclaimed: (1) a Lean statement and proof of the contributed deficit theorem C12.19 (D ≤ (1 − 10^(−700,000))·b
  for b − 1 ≥ 10^8,000,000; `contrib/lumen/c12-density/`), which the Lean proof does not give; (2) a lower Lean
  threshold: by the auditor's observation the exact limit of this proof is about 10^5,050,445 (`F12C/conj12c/AUDIT.md`);
  anything below needs a new idea.
- **(k) Explicit constants for the bounded-runs theorem**: done (contributed, C12.25: ε = δ = 1/Z, B = Z + 1). Remaining:
  practical sizes (the bound is still astronomically large) and Lean. The original item: (C12.20, `contrib/lumen/bounded-runs/`): ε, δ and B as
  functions of k.
- **(l) A smaller constant in the run-growth bound**: done (contributed, C12.25: 9/4 in place of 30). Remaining: practical
  sizes and Lean. The original item: (C12.21, `contrib/lumen/run-growth/`): the referees found slack in
  the constant 30: about 20(k+1)³ suffices (two readings), and a third finds about 11(k+1)³ at k = 1, tending to
  2(k+1)³ (`contrib-checks/pr16/`).
- **(m) Conjecture 12, the cofactors d = 4, 7, 8 below their thresholds.** (O4), (O7), (O8) of `PUSH24/XII14/PROOF.md` §6
  are done for P ≥ 4,000,000 (d = 4), 7P ≥ 16,000,000 (d = 7) and P ≥ 200,000,000 (d = 8) (contributed, checked twice:
  C12.32, C12.33, C12.30); for d = 8 the pairs are settled from P ≥ 2,000,000 (C12.34). The ranges below them
  (d = 4: 250,000 ≤ P < 4,000,000; d = 7: 142,857 < P < 2,285,715; d = 8: 125,000 ≤ P < 2,000,000) are inside the exact
  run to 16,000,000, merged and verified on 2026-12-16 (C12.44): d = 4, 7, 8 are closed for every prime, and so are
  d = 1, 3, 9. Open: (O8) itself below 2·10⁸ (item (a), not needed for conjecture 12); Lean for any of them; d ≥ 11
  below P₀(d).
- **(n) Lean for Theorem U** (`PUSH24/XII14/`; it rests on Theorem C of `PUSH24/XII5/`).
- **(o) A numerical test of Theorem C of `PUSH24/XII5/` in its case r > 1**, which is vacuous in all data so far and has
  never been tested; Theorem U rests on it.
- **(p) An all-digit exact run of one base inside Theorem U's range** (m ≈ 5·10⁷ or above; about 10¹² steps); the
  readings tested the classes and samples only.
- **(q) A Lean formalisation of Theorem S** (`PUSH24/XII15/PROOF.md`, C12.42: the classification of long ends uniform in
  the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d))
  [delivered 2026-12-18: C12.45, C12.46].
- **(r) Conjecture 12, the heavy-smooth forms with a small extra factor** above 2·10¹⁷: m = 2^e·H′ (H′ odd ≤ 2,177),
  3^f·W (3 ∤ W ≤ 10,560), 2^e·3^f·H (gcd(H, 6) = 1, H ≤ 2,688) with H′, W, H not 1 (the pure 2^i·3^j family is claimed,
  section 1(d)); `PUSH24/XII16/PROOF.md`, Theorem L and Proposition L′. [done 2026-12-18, XII16 O1 from 10¹⁶ (2·10¹⁷ for
  7·2^i) and within C12.53 from 10¹⁴: g = 9 by C12.48, 7·2^i by C12.49, (4; 2; 16) by C12.47; contributed, each checked
  twice]
- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/` (they are elementary: Lemmas 1–3, Proposition 4). [done
  2026-12-18 for Lemmas 1–3, Proposition 4 and its two tests, integer form: C12.52, contributed, Lean, statements audited by
  one referee. Still in writing: the rational reading of the integer statements, Corollary 5, Propositions 6, 7, §§4–8.]
- **(t) Sharper thresholds for Corollary 12:** [Done 2026-12-19 for conjecture 12: C12.72.] the 2·10¹⁷ comes only from the unit-digit half of Theorem S; the walls
  need only 10¹⁰ (Theorem L₀ from 1.02·10¹⁰). [2026-12-18: the lower cutoff is now 10¹⁴ (C12.50 from 10¹⁶, C12.51 from
  10¹⁴; C12.53). Further: weighted divisor ranks and a lower cutoff, claimed (issue 75, section 1(d)) [delivered
  2026-12-18: C12.54 and C12.55, cutoff 9·10¹²]. Further: unit exceptions at the exact-run boundary and wider diagonal
  denominators, claimed (issue 83, section 1(d)) [delivered 2026-12-18: C12.60–C12.63, cutoff 10⁹]. Further: a finite
  list of unit directions near the 16M boundary, claimed (issue 91, section 1(d)) [delivered 2026-12-19: C12.64, C12.65:
  no long unit digit from 16,000,000].] [2026-12-19: non-unit digits from 16,000,000 to 10⁹ reduced to the eleven classes and
  three residual triples (C12.67–C12.69); the residual triples claimed (issue 103, section 1(d)).]

- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs; today only every b ≥
  10^5,592,406 + 1 and local lemmas are in Lean). Unclaimed. [2026-12-20: the assembly is in Lean (F12S.2, F12S.3; not a Lean
  proof of conjecture 12). What remains is to discharge its 17 hypotheses, item (x).]
- **(v) A reading of the proof of conjecture 12 by a person.** Unclaimed.
- **(w) Third recomputations of the ledgers of C12.64, C12.66 and C12.67** (each recomputed by one referee only).
  Unclaimed. [Done 2026-12-20: all three hold (`contrib-checks/pr92/RECOMP.md`, `pr96/RECOMP.md`, `pr98/RECOMP.md`).]
- **(x) Discharge in Lean the 17 remaining hypotheses of `F12S/conj12s/` (`Remaining`).** [Superseded 2026-12-20 05:08 UTC: the package is now at `Remaining6` with 27 hypotheses and eleven statements proved (F12S.4–F12S.7); the open items for Lean are (x1)–(x3) below.] Unclaimed. The designer's
  first guesses (`F12S/DESIGN.md` §5; † = contains computations judged beyond Lean's kernel, dischargeable only by a
  verified checker with a certificate, or not at all): `c12_1` † (10⁵ bases); `c12_9` † (720,000 bases); `c12_44` † (a
  cluster run); `c12_15E` † (136,035,453 witnesses; analytic part unknown, several legs); `c12_16` † (range A, bridge, X,
  X₂; written part ≥ 10 legs); `c12_13` † (written part ≥ 10 legs); `c12_32` (Fourier-analytic, 5–15 legs); `c12_34`
  (as `c12_32`); `c12_37` (written part unknown; the computed part e = 24–29 beyond the kernel); `c12_64` (a
  transcendental ledger, 5–10 legs); `c12_65a` (written, 2–4 legs); `c12_65b` † (68,027,880-row certificate); `c12_67`
  (≥ 5 legs, transcendental ledger); `c12_68` (may fit the kernel only with a checker); `c12_69` (certificate maybe
  kernel-sized; margins transcendental); `c12_59` (computed rows beyond the kernel; the logic 1–2 legs); `c12_63` (many legs;
  10⁹ … 10^5,592,406 is the obstacle).
- **(x1) Lean, layer F: the projection framework of XII15** (Lemmas A–H: exponential sums of the labels, Fejér/tent
  kernels, the address/arc tests) as Lean theorems with explicit constants. Unclaimed. (`F12S/DESIGN-ROUND4.md` Part 1, the
  designer's assessment: "several days of legs, and unknown".)
- **(x2) Lean, layer I: certified interval evaluation** of the sinc/π ledgers (hundreds to tens of thousands of rows).
  Unclaimed.
- **(x3) Then the 13 written hypotheses that need (x1) and (x2):** C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i),
  C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34. Unclaimed. [2026-12-20 15:26 UTC: C12.65 (a) is discharged (C12.77, F12S.9);
  the package now has 26 hypotheses, 12 written ones here; C12.55b is aimed at by claim 131; for (x1), XII15 §§2–4's lemmas
  are in Lean (C12.74–C12.76).] The other 14 hypotheses (C12.65 (b), C12.1, C12.9,
  C12.44, C12.15 Theorem E, C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46) contain computations a
  kernel cannot replay; what is trusted instead is listed in `F12S/DESIGN-ROUND4.md` Part 1 and `EXPERIMENTS.md` F12S.8. [2026-12-20 17:35 UTC: the package now has 25 hypotheses (F12S.11): 11 written, in the ranking of `F12S/DESIGN-ROUND5.md` §2.4: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64,
  C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; and 14 computations. C12.55b is bypassed, not proved.] [2026-12-20 19:08 UTC: the package now has 23 hypotheses (F12S.12): the same 11 written, and 12 others; `c12_37` and `c12_58` are derived from six of the remaining hypotheses (C12.64, C12.65 (b), C12.67, C12.68, C12.69, C12.63 (i)), which remain hypotheses.]
- **(x4) Three leads of the round-5 design** (`F12S/DESIGN-ROUND5.md` §3.3; open, unclaimed): L1, an engine for many small
  walls (would finish `c12_45r`, the part of `c12_46r` above 10⁹ and the written part of `c12_38`); L2, `c12_55f` at the
  shape 2^i (would give the written part of C12.37 from e = 44); L3, walls for the table of C12.68 (at least 15 legs). [2026-12-20 19:08 UTC:
  `c12_37` is now derived from six other hypotheses (F12S.12).]
- **(x5) A certified evaluator for the ledgers** (layer I): its requirement list is `F12S/DESIGN-ROUND5.md` Part 4 (π, sin,
  sinc and roots at rational arguments with outward rounding; sums of up to 8,192 terms with tails; block maxima; rows
  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). Unclaimed. [2026-12-20 19:08 UTC: a feasibility
  study is in (F12S.13, `F12S/DESIGN-LAYER-I.md`): a checker on natural numbers with soundness proved once, rows by
  `decide +kernel`, standard axioms; five real C12.62 rows proved (25–29 s, about 8.4 GB each); a C12.55s row not proved;
  kernel time per ledger extrapolated; the evaluator alone discharges no hypothesis. Whether to build on it is with the user.]
- **(y) A third reading of C12.73's written reduction, and a rigorous (interval) proof of its §2.1 sums.** Unclaimed.

## 3. Wanted because it is independent

A contributor who did not write the work adds most here.

- **(a) Third readings of the written proofs.** Checked three times: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,
  `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`. Checked twice: `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),
  `PUSH24/XII5/`, `PUSH24/XII7/`, `PUSH24/XII14/`, `PUSH24/CLT/`. Contributed, checked here: `contrib/lumen/c12-density/`,
  `contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/`, `contrib/lumen/c12-bridge/`, `contrib/lumen/c5-small/` three times; `contrib/lumen/c12-effective/` twice (its
  §3.1–§3.2 and their use in §4 three times), `contrib/lumen/c12-continuity/`, `contrib/lumen/c5-interior/`, `contrib/lumen/run-deficit/`,
  `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`, `contrib/lumen/clt-rate/` twice. Three referee reports: the conjecture 5 written proof, `PUSH24/V2/`.
- **(b) A second, independent implementation of the conjecture 12 exact search above b = 10⁵.** Partly done: an
  independent program (`REVERIFY/c12-second/`, `REVERIFY/2026-12-15-c12-second-implementation.md`) agrees on 5,309
  bases (every base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random bases), but
  is 8–20× slower. Remaining: the full range above 10⁵ by a second program; `PUSH24/XII6/bridge.c` alone covers the rest.
- **(c) Lean formalisations of written theorems that cite nothing.** First Theorem M2 (conjecture 12, the main slow
  family in every base; `PUSH24/XII2/PROOF2.md`).
- **(d) A replay of the Lean packages through an independent kernel**, and a statement comparator against the
  pinned statement files.
- **(e) Re-verification of published witnesses and certificates by separate code.** Done here for every published
  conjecture 6 witness up to k = 27 and the three lower bounds (`REVERIFY/2026-12-15-conj6-witnesses.md`). Remaining:
  k = 29, 30 (C6A members, beyond the memory of that run), a second code path at k = 25–27, and the witnesses and
  certificates of the other conjectures. Conjectures 8 and 9 (`REVERIFY/2026-12-15-conj8-9-recount.md`): done, by
  separate code, conjecture 8 at bases 24 and 26 in full and at base 30 by a 1 % sample; conjecture 9's lower bound
  and candidate tiling in full and its upper bound by random samples (3.2 % of the candidates); since 2026-12-18 conjecture 9's count is recounted
  in full by separate code (CUBE.3, all equal). Open: conjecture 8 at base 30 beyond 1 %.

## How to claim

Open an issue titled `claim: <item>`. Issues are read at least once a day. This file is updated here; propose
changes to it in an issue or in a pull request's description. Last update: 2026-12-15.
