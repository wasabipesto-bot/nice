# Open items

Updated 2027-01-02 14:59 UTC. To work on an item of section 2 or 3, first open an issue titled `claim: <item>`
(for example `claim: 2(a)`). Before working on anything in section 1, ask in an issue. Read
[`DEAD-ENDS.md`](DEAD-ENDS.md) before starting, and [`CONTRIBUTING.md`](CONTRIBUTING.md) before sending a pull request.

## 1. Settled here, and the state of claims

- **(a) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 3,700,000 (`PUSH24/XII12/`, `PUSH24/XII13/`; written proofs checked
  three times; 3,700,000 ≤ m/3 < 10,819,336 by a computation verified by separate code); the bases
  below (333,334 ≤ m/3 < 3,700,000, all digits) are inside the exact run to 16,000,000, merged and verified on
  2026-12-16 (C12.44): closed for every prime.
- **(b) Conjecture 12, exact computations to 16,000,000** (C12.44, 2026-12-16: every base ≤ 16,000,000 merged and
  verified, none nice; with the recorded theorems every base with b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows
  are closed). The prime run 10⁶ < b − 1 < 6,880,923 on a second machine agrees with the cluster run base by base at all
  390,565 bases. A second program with no code in common (C12.81, `PUSH24/XII6/run2/`) re-ran a 1 % sample of 121,712
  bases and agrees at every one; it is not a second full run. Program: `PUSH24/XII6/bridge.c`.
- **(c) Conjecture 1: proved in Lean elsewhere, audited here.** The outside proof (the user perfperfperf, accepted by the conjectures'
  author on 2026-12-24) proves the pinned `conj1`; our audit accepts it (Z12.2: our own compile of the unmodified sources, the three
  standard axioms, the statement identical to the pinned one, a second kernel). The threshold is not a number (the proof's is at
  least 2^120000); no nice number is exhibited. Ours, untouched: the base-32 count (C1.1, 2026-12-16: R(32) = 1.0209 ± 0.0254;
  pooled last step no deficit at the level measured under the frozen model).
- **(d) Conjecture 12: settled on the record (2026-12-19)** (C12.72: the only nice two-run root in any base is 69 in
  base 10; a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for
  b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above
  16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one
  argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; in Lean: the lemmas named in the entries, every b ≥ 10^5,592,406 + 1, and
  the assembly from 11 named hypotheses (integrated and audited, F12S.23), which is not a Lean proof of conjecture 12 (item 2(u)); not in Lean as a whole;
  not read by a person).
- **(e) Claims and checks.** Claimed: issue 379 (for the positive start of C4.38 §2: the transfer of a tree of fixed depth to the continuous fraction of C4.106 at every fixed depth, by identifying the histories with the written digits of both powers and summing disjoint intervals). Under check: nothing. In work here: nothing. Existence at prime powers is
  recorded as a result: the outside existence proof generalised in Lean to every large admissible prime-power base (Z12.7,
  Z12.8; audited twice); why the same proof stops at bases that are not prime powers is recorded as Z12.9 to Z12.14; at b = 2ℓ (ℓ ≢ 3 mod 5) every large base has a nice number as a Lean theorem with two named hypotheses (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read the paper parts; no effective threshold (Z12.22), the hypotheses being Z12.21 (proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean) and Z12.11 (proved on paper, refereed twice, not in Lean); at large admissible bases all of whose whole prime-power components are at least b^(1/10), resp. at least a constant, theorems in Lean, audited twice (Z12.19, Z12.20). Pull requests
  46 to 378 are checked and recorded; every
  claim up to issue 377 was delivered and is closed, the generated Lean files of pull requests 138 and 140 among
  them (C12.86). Third readings done: the chain in the gap (`contrib-checks/pr104/CHECK-C.md`), at 10⁹
  (`contrib-checks/pr88/CHECK-C.md`), at 9·10¹² (`contrib-checks/pr76/CHECK-C.md`), the whole chain at 10¹⁴
  (`contrib-checks/pr72/CHECK-C.md`), and pull request 60's analytic inputs (C12.45).
- **(f) Conjecture 12, the layer above Theorem S** (`PUSH24/XII16/`, C12.43: no nice two-run number for every
  b − 1 ≥ 2·10¹⁷ that is not heavy-smooth; written, checked three times); the contributed proofs C12.47–C12.53 carry it
  down to 10¹⁴. Theorem S itself: `PUSH24/XII15/` (C12.42).
- **(g) Conjecture 4: a conditional route on paper (ours).** On a deeper suffix family a joint trial with random public
  data puts all s window positions of the pinned join in the allowed alphabet for one fixed pair at cost 2^(−o(b)) (Theorem
  D of `W3/C4-FW.md`); with it the reduction of C4.44 §9 applies to the pinned join, so conjecture 4 as pinned would
  contradict the randomized Orthogonal Vectors conjecture. Ours, written, read three times here and by no person;
  conditional on C4.43 and C4.44 and on the chain C4.36 to C4.44 behind them; asymptotic; not Proposition E. Conjecture 4
  stays open and is decided by nothing here (`EXPERIMENTS.md` C4.55; target A in section 2).

### Contributed results

- **Conjecture 12, an explicit threshold** (contributed by Lumen, pull request 4, checked twice here: `contrib-checks/pr4/`): no nice two-run number in any base with b − 1 ≥ 10^(10⁹), for every factorisation of
  b − 1 (`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). It reduces conjecture 12 to finitely many bases.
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
  the written construction of `PUSH24/V2/` with changed target state marginals, so that the interior condition is not
  needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Formalised here (2026-12-15; `F5C/conj5c/`, audited; C5.8).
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
  b − 1 ≥ 9·10¹² (C12.55; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the chain at 9·10¹² and the reduction C12.59 were read a third time as well (`contrib-checks/pr76/CHECK-C.md`, 2026-12-18 14:27 UTC: both hold as recorded; every leaf closes at 9·10¹² and no base or class falls through the reduction; tightest inequality, the unit diagonal at Q = 1, r = 5, at least 1.4 % in that reading's one-sided rigorous arithmetic, 1.6–1.7 % in the first two referees'); pieces in Lean, not the chain; not read by a human.) (`contrib/lumen/divisor-ranks/`).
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
  `contrib-checks/pr86/`): an independent route inside the range of C12.63 (`contrib/lumen/short-direction/`; C12.61).
- **Conjecture 12, unit digits from 10⁹** (contributed by Lumen, pull request 88, checked twice here: `contrib-checks/pr88/`;
  the ledger recomputed in exact arithmetic by one referee) (`contrib/lumen/two-lifts/`; C12.62).
- **Conjecture 12 from 10⁹** (contributed by Lumen, pull request 90, checked twice here: `contrib-checks/pr90/`): non-unit
  digits in the eleven classes from 10⁹ and the synthesis: no nice two-run number for every b − 1 ≥ 10⁹ (C12.63; contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading read the chain at 10⁹ as one argument and recomputed both ledgers a second time in exact arithmetic (`contrib-checks/pr88/CHECK-C.md`, 2026-12-18 19:43 UTC: holds as recorded, no gap; worst ratio of the unit ledger in [0.98001, 0.98406] over all 354 cases, of the non-unit ledger at most 0.91853); pieces in Lean, not the chain; not read by a human.)
  (`contrib/lumen/spaced-lifts/`).
- **Conjecture 12, unit digits from 16,000,000** (contributed by Lumen, pull requests 92 and 94, each part checked twice
  here: `contrib-checks/pr92/`, `contrib-checks/pr94/`): a necessary condition (C12.64) and the residual cases with an
  exact certificate (C12.65): for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a person; the chain in the gap 16,000,000 < b − 1 < 10⁹ was read a third time as one argument, `contrib-checks/pr104/CHECK-C.md`) (`contrib/lumen/unit-list/`, `contrib/lumen/unit-residuals/`).
- **Conjecture 12, the non-unit box from 16,000,000** (contributed by Lumen, pull request 96, checked twice here:
  `contrib-checks/pr96/`): a long non-unit digit is in branch (i) or (ii); a partial result that closes nothing by itself
  (`contrib/lumen/nonunit-box/`; C12.66).
- **Conjecture 12, the non-unit half from 16,000,000** (contributed by Lumen, pull requests 98, 100, 102, each checked
  twice here: `contrib-checks/pr98/`, `contrib-checks/pr100/`, `contrib-checks/pr102/`): the relation with Q ≤ 64,
  |τ|/g ≤ 300 (C12.67), the table of 175 triples (C12.68, partial), and below 10⁹ the eleven classes or three residual
  triples (C12.69) (`contrib/lumen/phase-box/`, `contrib/lumen/box-descent/`, `contrib/lumen/progression-grid/`).
- **The tail law at b = 2q through saturation** (contributed by Lumen, pull request 160, checked twice here: `contrib-checks/pr160/`):
  |T_d/M_d − 1| ≤ 14,000,000/b for every depth 1 ≤ d ≤ q when ln b ≥ 2760; asymptotic, nothing at any computable base
  (`contrib/lumen/dyadic-tail/`; `EXPERIMENTS.md` TL.5).
- **The tail law at every large base** (contributed by Lumen, pull request 162, checked twice here: `contrib-checks/pr162/`):
  for every base b ≥ b₀ of any factorisation and every depth d ≤ ⌊b/2⌋, |T_d/M_d − 1| ≤ 13·⌈ln b⌉²·τ(b)²·c(b)/b, with b₀ not
  computed (about exp(exp(10^1238))); asymptotic, nothing at any computable base (`contrib/lumen/all-tails/`; `EXPERIMENTS.md` TL.6).
- **Conjecture T at every level in every large base** (contributed by Lumen, pull requests 162 and 164, each checked twice
  here: `contrib-checks/pr162/`, `contrib-checks/pr164/`): the levels i ≥ ⌈ln b⌉ (162) and 1 ≤ i ≤ ⌈ln b⌉ (164) meet, so
  T_(i+1) ≤ (b − 2i)·T_i at every level for every b ≥ b₀ (not computed); asymptotic, nothing at any computable base
  (`contrib/lumen/early-loss/`; `EXPERIMENTS.md` TB.13, TL.6).
- **The size bound at e = 1 at every base for s ≥ 8** (contributed by Lumen, pull request 166, checked three times here:
  `contrib-checks/pr166/`): every (W\*) rectangle with at least two columns has |X||Y| ≤ 1000·(32/S)·F·b^(s+1/3) when
  b^s ≥ S¹²·b^(19/3), 1 ≤ S ≤ 32, F = (3/2)^max(0, ω(b) − 2); the constant grows with the number of prime factors; nothing for
  s < 8; tested on no data (`contrib/lumen/column-fibres/`; `EXPERIMENTS.md` C4.21).
- **The size bound at e = 1 for 2 ≤ b ≤ 209 and every block length** (contributed by Lumen, pull request 168, checked twice here:
  `contrib-checks/pr168/`): |X||Y| ≤ 1000·b^(s+1/3) for every (W\*) rectangle with at least two columns; a bound on rectangles,
  nothing about the actual lists (`contrib/lumen/short-windows/`; `EXPERIMENTS.md` C4.23).
- **WQ is hard even with the mask or the suffix fixed** (contributed by Lumen, pull request 170, checked twice here: `contrib-checks/pr170/`):
  under the Orthogonal Vectors conjecture the hypothesis of Theorem K fails at e = 1 even with the mask fixed to {1} or the
  suffix fixed; conditional, and the implication stays true (`contrib/lumen/query-barrier/`; `EXPERIMENTS.md` C4.24).
- **The size bound at e = 1 for b ≥ 210 and s ≥ 8, free of the number of prime factors** (contributed by Lumen, pull request
  172, checked twice here: `contrib-checks/pr172/`): constant 1000 for |Y| ≥ 2 with no further condition on B; tested on no data, nothing
  for s ≤ 7 (`contrib/lumen/uniform-columns/`; `EXPERIMENTS.md` C4.25).
- **The size bound at e = 1 for block lengths 1 to 7 at every base** (contributed by Lumen, pull request 174, checked three
  times here: `contrib-checks/pr174/`): for |Y| ≥ 2, an absolute constant K that the proof does not determine; non-effective. With 168 and
  172: every base and every block length, constant max(1000, K) (`contrib/lumen/short-periods/`; `EXPERIMENTS.md` C4.26).
- **The pure quadratic lemma for cubes in the full range** (contributed by Lumen, pull request 176, read three times here:
  `contrib-checks/pr176/`): a power saving N^(−η) for every S with |S| ≥ τL at every sufficiently large admissible base; (O1)
  of P13 settled in writing; η and the threshold not evaluated, nothing at any computable base (`contrib/lumen/local-slopes/`;
  `EXPERIMENTS.md` EX.18).
- **A twisted version with a few free digit factors** (contributed by Lumen, pull request 178, read twice here:
  `contrib-checks/pr178/`): free factors at at most ηL/2 positions, η undetermined and tiny; a part of (O2), not H1, nothing
  at any computable base (`contrib/lumen/twisted-slopes/`; `EXPERIMENTS.md` EX.19).
- **A fixed fraction of free cube digits with a joint test** (contributed by Lumen, pull request 182, read twice here:
  `contrib-checks/pr182/`): free cube digits at a fraction f < δ of the band [L + δL, 2L), an arbitrary joint test and an
  exterior weight; conditional on elementary tools of EX.18; a part of (O2), nothing at any computable base
  (`contrib/lumen/matched-digits/`; `EXPERIMENTS.md` EX.20).
- **The cube word ending at 2L is uniform in total variation** (contributed by Lumen, pull request 184, read twice here:
  `contrib-checks/pr184/`): jointly with a square word around L and the low digits of n, for any cube width a < 6/11 alone;
  H1's conclusion only when the flat positions lie in that word; nothing at any computable base (`contrib/lumen/dual-band/`;
  `EXPERIMENTS.md` EX.21).
- **An explicit constant in the strip of the size bound** (contributed by Lumen, pull request 180, read twice here:
  `contrib-checks/pr180/`): for |Y| ≥ 2, K = 2^(2^96035) for 1 ≤ s ≤ 7 at every base, 1000 only at bases with b^(1/48000) ≥ 2^40 and
  τ(b) ≤ b^(1/48000); below that only the trivial count is explicit (`contrib/lumen/effective-strip/`; `EXPERIMENTS.md` C4.27).
- **The size bound in Lean for the covered sizes** (contributed by Lumen, pull request 186, read twice here and compiled:
  `contrib-checks/pr186/`): |X|·|Y| ≤ 1000·b^(1/3)·B for every b and s when |X| ≤ 100H or |Y| ≥ 11H (H = b^(1/6)·√B), no
  condition on |Y|; not covered: |X| > 100H with |Y| < 11H, where at |Y| = 1 the bound is false (`contrib/lumen/lean-windows/`;
  `EXPERIMENTS.md` C4.28).
- **The size bound with constant 1000 from three digits on, and at two digits up to a threshold** (contributed by Lumen, pull
  request 188, checked twice here: `contrib-checks/pr188/`): for |Y| ≥ 2, |X|·|Y| ≤ 1000·b^(1/3)·B at b ≥ 210 for 3 ≤ s ≤ 7, and
  for s = 2 when b ≤ (1000/121)^40 ≈ 4.88·10^36, at every size; the contributed text claims every s ≥ 2, but one line of its §4
  fails at s = 2 above the threshold (that range: C4.30); a written proof with eight auxiliary lemmas in Lean
  (`contrib/lumen/flat-columns/`; `EXPERIMENTS.md` C4.29).
- **The size bound at two digits above the threshold** (contributed by Lumen, pull request 190, checked twice here and compiled:
  `contrib-checks/pr190/`): for |Y| ≥ 2, |X|·|Y| ≤ 1000·b^(1/3)·B at s = 2 for every b > (1000/121)^40, at every size; with C4.23,
  C4.25 and C4.29 the constant 1000 for every s ≥ 2 at every base; written, the last step in Lean from explicit hypotheses
  (`contrib/lumen/grid-repair/`; `EXPERIMENTS.md` C4.30).
- **A partial size bound at one digit** (contributed by Lumen, pull request 192, checked twice here: `contrib-checks/pr192/`): for
  |Y| ≥ 2 at s = 1, |X|·|Y| ≤ 10000·b^(4/3) for every b ≥ 210 under any one of several conditions, hence at every
  210 ≤ b < 2,162,160 (with C4.23 at every 2 ≤ b < 2,162,160); a stated open range remains above; written, with a finite exact
  computation and four auxiliary inequalities in Lean (`contrib/lumen/one-digit/`; `EXPERIMENTS.md` C4.31; its open range: C4.33).
- **The size bound at one digit at every base** (contributed by Lumen, pull request 194, checked twice here: `contrib-checks/pr194/`):
  for |Y| ≥ 2 at s = 1, |X|·|Y| ≤ 10000·b^(4/3) at every base; written, with a finite exact computation recomputed twice and
  nine local lemmas in Lean, the counting in writing (`contrib/lumen/common-shifts/`; `EXPERIMENTS.md` C4.33).
- **A bound on rectangles in which every suffix misses a window digit** (contributed by Lumen, pull request 196, checked twice
  here: `contrib-checks/pr196/`): |X|·|Y| ≤ b^(e+2)·B·τ(B)·(122·b⁵)^(1+⌈log₂ s⌉), so for every all-pass rectangle on valid
  lists; written, ten local lemmas in Lean; it says something only from b = 437 at pinned lengths and allows sides up to
  about B^(1/2) (`contrib/lumen/missing-digit/`; `EXPERIMENTS.md` C4.34).
- **A joint retention rule and a low side from one whole component** (contributed by Lumen, pull request 198, checked twice
  here: `contrib-checks/pr198/`): local lemmas in Lean and a written low start and transfer; they extend the candidate Z12.15 to
  two to nine prime-power components above b^(1/10), even bases included; with the rest of the proof a theorem in Lean, Z12.19
  (`contrib/lumen/joint-retention/`; `EXPERIMENTS.md` Z12.16).
- **A separation step for two scales of one base** (contributed by Lumen, pull request 200, checked twice here:
  `contrib-checks/pr200/`): a local lemma in Lean; it extends the candidate Z12.15 for b = p·q to q ≤ p³⁹;
  with the rest of the proof a theorem in Lean, Z12.20 (`contrib/lumen/band-ratio/`; `EXPERIMENTS.md` Z12.17).
- **Every whole prime-power component above a constant** (contributed by Lumen, pull request 202, checked twice here:
  `contrib-checks/pr202/`): a written argument with five Lean files of local arithmetic; it extends the candidate Z12.15 to
  every admissible b ≥ N all of whose whole prime-power components are at least a constant K (K, N not effective); with the
  rest of the proof a theorem in Lean, Z12.20 (the paper estimate K ≥ e^(8·10⁹) not compiled) (`contrib/lumen/linear-guard/`; `EXPERIMENTS.md` Z12.18).
- **(Y0) for large primes** (contributed by Lumen, pull request 204, checked twice here: `contrib-checks/pr204/`): for every
  sufficiently large prime p (threshold not effective) and R prime to p with p⁶ ≤ R ≤ p⁷ (on paper also for R ≤ p^(15/2) with the same block sizes and for R ≤ p⁹ with
  larger ones, each re-derived once from the start: readings R1 and R2, `contrib-checks/pr204-range/`), b = pR, many η give 2s pairwise
  distinct nonzero low digits of y², y³ (y = R^s·η): the suffix half of C4.35's construction at infinitely many bases; a
  written proof read twice, four Lean files of local lemmas (in Lean on an unbounded family of bases from thresholds beyond any computation: C4.71); nothing about (X) or conjecture 4 (`contrib/lumen/offset-words/`;
  `EXPERIMENTS.md` C4.36).
- **A count of prefixes for a shortened test** (contributed by Lumen, pull request 206, checked twice here:
  `contrib-checks/pr206/`): at bases b = p·2^α·5^γ with p a large prime, the multiples x of M_x whose first d = ⌊θs⌋ digits of
  each common head are repetition-free, nonzero and outside E₀ (θ < 4/9) have the random-model proportion; a written
  argument, its re-run of C4.36 at larger R re-derived once from the start at A = 9 (reading R2); nothing in Lean; not (X), nothing on
  conjecture 4 (`contrib/lumen/paired-heads/`; `EXPERIMENTS.md` C4.37).
- **Family G reduced to a suffix count** (contributed by Lumen, pull request 208, checked twice here: `contrib-checks/pr208/`):
  on family G the leading lists are counted for every alphabet of 7s digits (constants only), and single-mask all-pass
  rectangles at scale b^Ω(s) exist there if and only if the internal suffix count V is of that scale; a written argument,
  conditional on C4.37 (its section 5 at the level of reading R2), with the selection step compiled (C4.39); no lower bound
  on V at shift zero (`contrib/lumen/full-heads/`;
  `EXPERIMENTS.md` C4.38).
- **The selection step of C4.38 in Lean** (contributed by Lumen, pull request 210, checked twice here and compiled:
  `contrib-checks/pr210/`): from per-column counts to a rectangle every pair of which passes the pinned join
  (`Lumen.Selected.rectangle`); one step only, C4.38 itself stays written (`contrib/lumen/selected-masks/`; `EXPERIMENTS.md`
  C4.39).
- **Many suffixes whose low list misses most of its own window** (contributed by Lumen, pull request 212, checked twice here
  and compiled: `contrib-checks/pr212/`): on bases b = pQ with p a large prime, p⁸ ≤ Q ≤ p⁹, at least p^(s−1)/(20H₀)^s
  suffixes whose low list misses all but the top J = O(s/log p) positions of its own window; a written argument,
  conditional on C4.36 at R ≤ p⁹ (reading R2), six local lemmas in Lean, constants not effective; no bound on V
  (`contrib/lumen/own-window/`; `EXPERIMENTS.md` C4.40).
- **Statements (b) and (Q) on paper** (contributed by Lumen, pull request 214, checked twice here and compiled:
  `contrib-checks/pr214/`): for every κ < 1/8, at infinitely many bases, single-mask rectangles every pair of which passes
  the pinned join with both sides at least b^(κs), on a translated prefix progression (one shift h moves the window); four
  contributed written arguments (C4.36 on the wider range, C4.37's transfer estimate, C4.38, this one), each read twice here,
  the range extension a third time; in Lean only finite steps (`from_counts`) and twenty-two steps of C4.36's sections 2 to 7 and the count of §1 (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71) and thirty-one entries on C4.37 (C4.72 to C4.102), four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and seventeen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.123, the start at depth one and a tree of fixed depth among them), no effective threshold, no base
  in range computable, no person has read it; nothing about conjecture 4 (`contrib/lumen/cube-lifts/`; `EXPERIMENTS.md` C4.41).
- **A full disjointness matrix on the pinned join** (contributed by Lumen, pull request 216, checked twice here, one step
  read a third time, and compiled: `contrib-checks/pr216/`): on the translated progression, d = ⌊b/10⁷⌋ marker digits and
  injective maps from the subsets of [d] into both lists such that a pair passes exactly when the two sets are disjoint:
  the existence half of Proposition E, on paper, conditional on recorded entries as stated there (C4.36 on the wider range, C4.37 to C4.39, the estimates of C4.40's
  argument, the window formula of C4.41); finite steps in Lean
  (`realize`, `pair`); not Proposition E, nothing about conjecture 4 (`contrib/lumen/markers/`; `EXPERIMENTS.md` C4.42).
- **The prefix sampler of Proposition E** (contributed by Lumen, pull request 218, checked twice here and compiled:
  `contrib-checks/pr218/`): on family G (a separated family; P = 3 allowed), a background Z computed deterministically in
  polynomial time and, for every marker set and every subset A of it, a polynomial trial that returns a grid point x with
  D(x) free of repeats and A ⊆ D(x) ⊆ Z ∪ A with success 2^(−o(b)): (P1) to (P3) and PRE with fixed public data, for d
  from a non-effective d₀ on; a written argument, conditional on C4.37's transfer estimate and C4.38 §2; finite steps in
  Lean; no suffix sampler, not Proposition E (`contrib/lumen/prefix-sampler/`; `EXPERIMENTS.md` C4.43).
- **Both low words with random public data, and a restricted join** (contributed by Lumen, pull request 220, checked twice
  here, one step read a third time, and compiled: `contrib-checks/pr220/`): a suffix trial for both low words whose success
  2^(−o(b)) is averaged over random public data; with C4.43 on a translated progression, a joint trial for one fixed pair
  that controls o(b) window positions; for the join whose window test is restricted to those positions, a reduction from
  Orthogonal Vectors; at full window width the scheme costs exp(−Θ(b)); written, conditional, finite steps in Lean; not
  Proposition E, nothing about the pinned join or conjecture 4 in either direction (`contrib/lumen/low-sampler/`;
  `EXPERIMENTS.md` C4.44).
- **The projection estimate (1) of C4.36's section 3.2 in Lean** (contributed by Lumen, pull request 223, statements
  audited twice here and compiled: `contrib-checks/pr223/`): with C4.36's own objects, on three ranges (R ≤ p^(15/2) from
  depth 160,900; R ≤ p⁹ from depth 2,267,000; R ≤ p^A with m ≥ 2l + 7), with the exponents of C4.36, C4.37 at A = 9 and
  C4.44; also an unweighted word-error estimate per root class; proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/line-energy/`; `EXPERIMENTS.md` C4.45).
- **The passage through the cutoff weights of C4.36's section 3.3 in Lean** (contributed by Lumen, pull request 225,
  statements audited twice here and compiled: `contrib-checks/pr225/`): the cutoff weight divided by 100^i is an exact
  average of bounded products, so the estimate of C4.45 passes to the weighted fixed-set tests (U a set of nonzero digits)
  and to exponential tests with deadlines at cost 100^i (the written cost was 1024^i); proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/bin-signs/`; `EXPERIMENTS.md` C4.46).
- **The identification (2) of C4.36's section 3.4 in Lean, in its killed form** (contributed by Lumen, pull request 228,
  statements audited twice here and compiled: `contrib-checks/pr228/`): the projected law equals the weighted shorter root
  followed by the draw without replacement killed at the cap, exactly, for every payoff; with C4.46 the error ε_i for
  fixed-set and deadline tests on two ranges, under explicit size conditions on ln p; the passage to the draw continued
  without killing stays written; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing
  here (`contrib/lumen/projected-draw/`; `EXPERIMENTS.md` C4.47).
- **The error of (2) summed over the recorded families of tests and both signs in Lean** (contributed by Lumen, pull
  request 230, statements audited twice here and compiled: `contrib-checks/pr230/`): at one depth, for every assignment of
  tests to the recorded index set, above explicit and coarse thresholds on ln p (76,140,000 on the original range;
  10⁴·(A+1)²·(n+46) with a growing exponent); with C4.47, for (2) in its killed form; proved in Lean, contributed, compiled
  here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/signed-sums/`; `EXPERIMENTS.md` C4.48).
- **The killed draws at adjacent depths, and one depth step of the mass inequality, in Lean** (contributed by Lumen, pull
  request 232, statements audited twice here and compiled: `contrib-checks/pr232/`): the killed draws of C4.36's (2) at
  adjacent depths agree through the shared pairs, per lower root and for any splits, with deadline payoffs clipped at the
  shorter depth; and one depth step of the mass inequality of C4.36's section 7, with the exceptional term left as the
  single-bin lower-tail mass E_j (not the mass conclusion of section 7); proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/adjacent-draws/`; `EXPERIMENTS.md` C4.49).
- **The reference-law inputs of C4.36's sections 4 and 5.1 in Lean, as finite counts** (contributed by Lumen, pull
  request 234, statements audited twice here and compiled: `contrib-checks/pr234/`): the counts of the ordinary and narrow
  classes, the offset event and its proportion, the prefix uniform on the narrow class given the offset, the bounds 1/p and
  4/p on single letters and repeats at the recorded block lengths, and the loss 6n²/p from disjointness and avoidance; the
  top-string domination of section 4 is not in Lean; proved in Lean, contributed, compiled here unmodified; conjecture 4
  is decided by nothing here (`contrib/lumen/narrow-words/`; `EXPERIMENTS.md` C4.50).
- **The draw continued without killing, and the comparison of two adjacent depths per lower root, in Lean** (contributed
  by Lumen, pull request 236, statements audited twice here and compiled: `contrib-checks/pr236/`): the continued draw,
  its identity with the killed draw at every cut, dropping the last pair's survival for payoffs of nonnegative real part,
  and per lower root the bound of the long minus the short side by the signed integrand of C4.36's section 6; the root
  average and the density bound of section 5.1 stay written; proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/continued-draw/`; `EXPERIMENTS.md` C4.51).
- **The centre move across a depth step, and the recurrence (6) reduced to a signed term T, in Lean** (contributed by
  Lumen, pull request 238, statements audited twice here and compiled: `contrib-checks/pr238/`): the exact update of both
  test centres with a two-sided first-order estimate, the exact loss of the actual test across the step, the root average
  of the comparison of C4.51 for the exponential tests, and the recurrence (6) of C4.36 reduced to a signed term T
  (bounded for the indexed family in C4.65) plus two projection errors; proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/moving-centres/`; `EXPERIMENTS.md` C4.52).
- **Coarse bounds on the hits of the last pair in Lean** (contributed by Lumen, pull request 240, statements audited twice
  here and compiled: `contrib-checks/pr240/`): the continued draw as a rate-weighted proposal average, its domination by 9^l
  times two independent ordinary words, a single hit at most 2·9^(n+1)/b and a double hit at most 4·9^(n+1)/b²; one-sided
  bounds only; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/final-hits/`; `EXPERIMENTS.md` C4.53).
- **The density of the continued draw with both bounds in Lean, under a bin hypothesis** (contributed by Lumen, pull
  request 242, statements audited twice here and compiled: `contrib-checks/pr242/`): given a bound on the spare fraction of
  every bin (`Balanced`, a hypothesis), no cap can intervene and the draw is within a relative error 4((3/2)^t − 1)(D + t/p)
  of the proposal on legal endpoints; the constant is exp(O(n)); proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/fine-density/`; `EXPERIMENTS.md` C4.54).
- **A reference count on full words with one prescribed final letter, in Lean** (contributed by Lumen, pull request 244,
  statements audited twice here and compiled: `contrib-checks/pr244/`): the pairs of full reference words with one
  prescribed final letter and earlier avoidance counted exactly through the clean prefix pairs and their admissible
  completions, with two-sided bounds from a bin interval and C4.50's product loss; a reference count, not (5) and not the
  path event of the draw; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/legal-completions/`; `EXPERIMENTS.md` C4.56).
- **The estimate (5) of C4.36 §5.1 in Lean for either last slot, under hypotheses** (contributed by Lumen, pull request 246,
  statements audited twice here and compiled: `contrib-checks/pr246/`): under the continued square-first draw from any legal
  history, |b·u·P − 1| ≤ K_n(D + 1/p) for the hit of the chosen slot with earlier avoidance, under `Balanced`, `WordTests`
  and `Windows` as hypotheses that Lean does not derive, with K_n = exp(O(n)), about 10^486 at n = 800; with it the
  identification of the legal path event and of the proposal mass with the full-word count of C4.56; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/avoidance-law/`;
  `EXPERIMENTS.md` C4.57).
- **The finite part of Theorem D of C4.55 in Lean, under a bin hypothesis** (contributed by Lumen, pull request 248,
  statements audited twice here against our report and compiled: `contrib-checks/pr248/`): Lemma W, D1 and D2 (the window of
  the pinned join as a readout, both low words), the exact one-bin sweeps of D3 and D4, the parameter and size statements of
  D5, and the two counts under `Bins` (at least L^m suffix values, each with at least L^(3δ) of the exactly p^(3δ) shifts of
  a fibre passing); the per-value form of the trial statement is in Lean too (C4.59); proved in Lean, contributed, compiled
  here unmodified; C4.55 stays on paper, conditional, asymptotic, read here only, and conjecture 4 is decided by nothing
  here (`contrib/lumen/deep-window/`; `EXPERIMENTS.md` C4.58).
- **The per-value form of the trial statement of C4.58 in Lean, under the bin hypothesis** (contributed by Lumen, pull
  request 252, statements audited twice here against our report and compiled: `contrib-checks/pr252/`): under `Bins`, for
  every suffix value e below p^(3s−3δ) in the class of a whose lowest s − 3δ window digits at h₀ lie in A, exactly one u < b
  − 1 with the pass of C4.58 for every shift of the class; the converse for L > 0 and the count L^(s−3δ); proved in Lean,
  contributed, compiled here unmodified; C4.55 stays on paper, conditional, asymptotic, read here only, and conjecture 4 is
  decided by nothing here (`contrib/lumen/every-suffix/`; `EXPERIMENTS.md` C4.59).
- **The bin statement of C4.44 §5 written out in full, and D6 of C4.55 as one written statement** (contributed by Lumen,
  pull request 254, the sixteen theorems audited twice here and compiled, the written part read twice here:
  `contrib-checks/pr254/`): under a match the letters of T ∖ E form a uniform subset of the exterior, and on a good root
  whose single-bin tests are accurate to .001 every bin modulo Q holds between .03p and .056p of them except with
  probability at most 2Q·(199/200)^⌊p/1000⌋, with the counting core in Lean; in Lean also the grid inequality N ≥
  b^(0.7606·s) for Q ≥ p^23, an averaging inequality and the full pinned output equivalence; the joint bound of D6 as one
  written statement with explicit o(b) terms, conditional on the cited estimates of C4.43 and C4.44, asymptotic; the other
  three events of C4.44 §5 are written out in C4.69 (conditional on the sampler's estimate (3), not checked here); C4.55 stays on paper, conditional, asymptotic, read here only, and conjecture 4
  is decided by nothing here (`contrib/lumen/matched-bins/`; `EXPERIMENTS.md` C4.60).
- **The tuple loss of the last pair of C4.36 §5.2 and the drift of one test for small discrepancy, in Lean, under
  hypotheses** (contributed by Lumen, pull request 250, statements audited twice here and compiled:
  `contrib-checks/pr250/`): under the continued draw from any legal history, the expected loss of a test at the last pair is
  2A·H_j/(bu) up to 2A·K_n(D + 1/p)/(bu) + 4A²·9^(n+1)/b², with A the coordinates whose deadline lies beyond the step, and
  the masked drift of one test is at most C_n(D + 1/p)/b, under `Balanced`, `WordTests` and `Windows` as hypotheses that
  Lean does not derive, with C_800 about 10^771; proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/tuple-loss/`; `EXPERIMENTS.md` C4.61).
- **The three estimates of (4) of C4.36 for one test, in Lean** (contributed by Lumen, pull request 256, statements audited
  twice here and compiled: `contrib-checks/pr256/`): along the continued draw, |Z| ≤ 2a(M + 1)/p on every path under a mass
  bound per coordinate and letter, E|Z| ≤ (2 + 4·9^(n+1))a/b, and the masked drift at most G(D + 1/p)/b, for D ≥ 1/10 with
  nothing more and for D < 1/10 under `Balanced`, `WordTests` and `Windows` as hypotheses (C4.61); with the earlier-block
  bound and the second moment, the absolute inputs of the Taylor step; constants exp(O(n)); proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/absolute-drift/`; `EXPERIMENTS.md`
  C4.62).
- **The inputs of the three estimates of (4) derived in Lean from one indexed test family** (contributed by Lumen, pull
  request 258, statements audited twice here and compiled: `contrib-checks/pr258/`): bins at every deadline, the ordinary
  and narrow word classes and arbitrary extras in one family; with D_j its own largest deviation, `Balanced` and `WordTests`
  are derived for D_j ≤ D ≤ 1/10 and the three estimates of C4.62 hold for every slot with no hypothesis on a deviation; the
  word tests have the ordinary centre λ_j^n (not C4.44's w·∏λ); nothing bounds D_j; proved in Lean, contributed, compiled
  here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/indexed-tests/`; `EXPERIMENTS.md` C4.63).
- **The Taylor step for one signed slot at one lower root, in Lean** (contributed by Lumen, pull request 260, statements
  audited twice here and compiled: `contrib-checks/pr260/`): the masked first-order estimate with error (4n + 1)t²(P/p)E|Z|,
  and the contribution of one slot of C4.52 bounded by its mass times e^(±tδ_j) times K(1 + |t|D)/b, K about 10^775 at n =
  800; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/masked-taylor/`; `EXPERIMENTS.md` C4.64).
- **The bound on T and one step of (6), in Lean, for the indexed family** (contributed by Lumen, pull request 262,
  statements audited twice here and compiled: `contrib-checks/pr262/`): the signed term T of C4.52 bounded by (C/b)·ν_j[(1 +
  |t|D_j)V_j] with no multiplier for slots or signs, and one step of (6) on both projection schedules, at the schedule
  temperatures, from thresholds beyond any computation (log p ≥ 76,140,000 or more), with no hypothesis on T, on small
  discrepancy or on a projection error; these are not thresholds for (8), which needs log p of about 10^777; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/signed-average/`;
  `EXPERIMENTS.md` C4.65).
- **The charge inequality (7), the recurrence (8) and the delayed bound of C4.36 §§6.1 to 6.2, in Lean, for the indexed
  family** (contributed by Lumen, pull request 264, statements audited twice here and compiled: `contrib-checks/pr264/`):
  with the schedule parameter K between max(1, the coefficient of (6)) and log p/100, A_m ≤ ((n + 1)U + 1)·exp(m·c) at every
  depth up to s, given a starting bound U through depth d; from log p of about 10^777 at n = 800, beyond any computation;
  proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/delayed-budget/`; `EXPERIMENTS.md` C4.66).
- **The exceptional mass and the sum of the depth steps of C4.36 §7, in Lean, for the indexed family** (contributed by
  Lumen, pull request 266, statements audited twice here and compiled: `contrib-checks/pr266/`): the exceptional mass of
  C4.49 at most A_j/exp(p^(1/4)/10), and the mass at depth s at least the mass at depth d minus 1/(4p) given A_i ≤ p·N_*
  through depth d: a comparison of masses, with no lower bound on the starting mass; from log p of about 10^777 at n = 800,
  beyond any computation; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/exceptional-sum/`; `EXPERIMENTS.md` C4.67).
- **The starting potential through the first depth, in Lean, and two end statements** (contributed by Lumen, pull request
  268, statements audited twice here and compiled: `contrib-checks/pr268/`): A_i ≤ e²·N_* through depth d for the indexed
  family with extras of small deficit (`Compatible`), and with C4.66 and C4.67 the mass at depth s at least the mass at
  depth ⌈p^(2/5)⌉ minus 1/(4p) under arithmetic hypotheses only (vacant extras): a comparison of masses, with no lower bound
  on the starting mass (supplied at the root class 2 by C4.70), from log p of about 10^777 at n = 800, beyond any computation; without the deficit
  condition the starting bound fails (`obstruction`); proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/initial-potential/`; `EXPERIMENTS.md` C4.68).
- **The lower bound on the starting mass of C4.36 §2, and the mass bound of §7, in Lean, at the root class 2** (contributed
  by Lumen, pull request 270, statements audited twice here and compiled: `contrib-checks/pr270/`): at most (i − 1)(2i +
  3)/p of the roots fail by depth i, 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p through depth ⌈p^(2/5)⌉, and with C4.66 to C4.68 ν_s1 ≥
  5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, for the indexed family, from log p of about 10^777 at n = 800,
  beyond any computation; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/initial-mass/`; `EXPERIMENTS.md` C4.70).
- **A count of unit classes and (Y0) on an unbounded family of bases, in Lean** (contributed by Lumen, pull request 272,
  statements audited twice here and compiled: `contrib-checks/pr272/`): 5·p^(s−1) ≤ 8·4^s·|G_s| at every 1 ≤ s ≤ pR/8, and
  for every B a prime p > B and R = p^6 + 1 with a good η at the depth of (Y0) (P < b^(1/6)), from log p of about 10^777,
  beyond any computation; not Theorem TZ, (X), (b), (Q) or the transfer estimate; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/unit-count/`; `EXPERIMENTS.md` C4.71).
- **The first estimate of C4.37 §2.1 in Lean, with a sharp constant** (contributed by Lumen, pull request 274, statements
  audited twice here and compiled: `contrib-checks/pr274/`): |Σ e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ) when the differences are
  monotone in one strip [a + δ, a + 1 − δ], in the discrete form, the derivative form and on the shifted grid that §2.3
  uses; an estimate of C4.37 §2.1, not the transfer estimate; proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/first-derivative/`; `EXPERIMENTS.md` C4.72).
- **The second estimate of C4.37 §2.1 and the single-piece bound of its §2.3, in Lean** (contributed by Lumen, pull request
  276, statements audited twice here and compiled: `contrib-checks/pr276/`): |Σ e(f_j)| ≤ 4CM√μ + 9/√μ when μ ≤ |f″| ≤ Cμ,
  and |Σ| ≤ 13N/√(RB) on the shifted grid under three finite inequalities; estimates of C4.37 §2.1 and §2.3, not the
  transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/second-derivative/`; `EXPERIMENTS.md` C4.73).
- **The Fourier step of C4.37 §2.2 for one fixed v, in Lean** (contributed by Lumen, pull request 278, statements audited
  twice here and compiled: `contrib-checks/pr278/`): a Fejér count, at most (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|) phases within
  1/(2H) of an integer, and its quadratic and vertex forms with the explicit bound (π²/4)(n/H + 8M√(HL) + 36/√(HL)); a step
  of the count of C4.37 §2.2 for one v, not the count of a shell or the transfer estimate; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/fejer/`; `EXPERIMENTS.md` C4.74).
- **The count of resonant vertices of one shell of C4.37 §2.2, in Lean** (contributed by Lumen, pull request 280, statements
  audited twice here and compiled: `contrib-checks/pr280/`): for every integer K ≥ 1 and 0 < β ≤ 1, at most 525π²K^(5/3)
  pairs (u, v) of the shell with a vertex in [1/4, 1] and an integer within 2·min(β, K^(−1/3)) of βu²/(3v), at most
  105π²K^(2/3) for each v; given C4.74; the constants are about 460 times the largest count seen, so the bound has no
  content at a reachable size; the count of §2.2 for one shell, not the transfer estimate; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/vertex-shell/`; `EXPERIMENTS.md` C4.75).
- **The two near-vertex estimates of C4.37 §2.3 on one interval, in Lean** (contributed by Lumen, pull request 282,
  statements audited twice here and compiled: `contrib-checks/pr282/`): off the resonance condition (3) the cubic sum within
  2w of the vertex is at most 4/(πδ) when 24βKw² ≤ δ, and with or without (3) at most 1 + 28Na when 96βKw² ≤ 1 (RKa³ = 1);
  averaged over a window, 4D/(Rw) and 57a/w; estimates on one interval at one frequency under displayed finite hypotheses,
  not the sum over the intervals or over a shell, not the transfer estimate; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/near-vertex/`; `EXPERIMENTS.md` C4.76).
- **The weighted sum over the intervals of C4.37 §2.3 at one frequency, in Lean** (contributed by Lumen, pull request 284,
  statements audited twice here and compiled: `contrib-checks/pr284/`): with I = [1/2, 3/4) cut into m half-open pieces of
  length w, ΣP_i|S_i|² ≤ 2704/(w²RK) without a vertex in [1/4, 1], and otherwise ≤ (2704 + 16224·H_m)/(w²RK) + 36w·T² with T
  = 4D/(Rw) off (3) or T = 57a/w, these two given C4.76; one frequency under displayed finite hypotheses, the sums computed
  at least four orders of magnitude below the bounds; not the sum over a shell (that is C4.78), not the transfer
  estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/far-intervals/`; `EXPERIMENTS.md` C4.77).
- **The mean square of C4.37 §2.3 summed over one frequency shell, in Lean** (contributed by Lumen, pull request 286,
  statements audited twice here and compiled: `contrib-checks/pr286/`): for integers K, m ≥ 1 and R, N, w > 0 with mw = 1/4,
  Nw ≥ 2, R ≤ N and 24Kw ≤ 1, for any set of integer pairs with K ≤ max(|u|, |v|) < 2K and any shift, Σ_i P_i Σ_S |S_i|² ≤
  (32448 + 194688·H_m)K/(w²R) + 6912K^(8/3)/(wR²) + 61406100π²K/(wR^(2/3)); given C4.75 and C4.77; the sum over one shell
  under displayed finite hypotheses, no content at a reachable size (below the trivial 12K² only for R above about
  4.2·10^13); not the sum over the dyadic shells, not the transfer estimate; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/shell-energy/`; `EXPERIMENTS.md` C4.78).
- **The sum over the dyadic frequency shells of C4.37 §2.3, in Lean** (contributed by Lumen, pull request 288, statements
  audited twice here and compiled: `contrib-checks/pr288/`): under the same grid conditions and 24Lw ≤ 1, for any set of
  integer pairs with 0 < max(|u|, |v|) ≤ L the weighted mean square is at most 2L·[(32448 + 194688·H_m)/(w²R) +
  6912L^(5/3)/(wR²) + 61406100π²/(wR^(2/3))], with H_m ≤ 1 + ⌊log₂ m⌋; with L = 2D this bounds the left side of display (2)
  of C4.37 by a finite expression; given C4.78; under displayed finite hypotheses, no content at a reachable size; display
  (2) itself, its saving and the derivation of the hypotheses from the record's parameters are not part of it (they are
  C4.80); not the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by
  nothing here (`contrib/lumen/dyadic-energy/`; `EXPERIMENTS.md` C4.79).
- **Display (2) of C4.37 in Lean for the parameters of its §1, with the constant one** (contributed by Lumen, pull request
  290, statements audited twice here and compiled: `contrib-checks/pr290/`): for integers b ≥ 2, reals c, γ > 0 with 100γ <
  min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d) and any shift, with m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉
  and I cut into ⌈b^(m+3γi)/4⌉ equal half-open intervals, Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² ≤ b^(−10γi); given C4.79; under
  displayed finite hypotheses, which force i ≥ ⌈100/γ⌉ > 50,000 and b ≥ 10i, so no base in any computed range satisfies them
  and no bound has content at a reachable size; not display (4), not the transfer estimate; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/finite-saving/`; `EXPERIMENTS.md`
  C4.80).
- **Display (4) of C4.37 §2.4 in Lean for trigonometric polynomial tests** (contributed by Lumen, pull request 292,
  statements audited twice here and compiled: `contrib-checks/pr292/`): on any grid of C4.78 and for any shift, for complex
  trigonometric polynomials, one per interval, with frequencies in the closed box |k|∞ ≤ L and modulus at most one, the
  squared difference between the grid mean of the tests along the curve and Σ_J Pr(J)·(the constant coefficient) is at most
  the weighted mean square of (2) over 0 < |k|∞ ≤ L, with no factor for the number of intervals or of modes; with C4.80 at
  the parameters of §1 the difference is at most b^(−5γi), this last given C4.80; polynomial tests only; the mean of a test
  is defined by Riemann sums and proved equal to the constant coefficient, its equality with the normalised integral is in Lean for trigonometric polynomials (C4.98); not the strip estimates of §2.4 (those are C4.82), not the transfer estimate; proved in Lean, contributed, compiled
  here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/polynomial-tests/`; `EXPERIMENTS.md` C4.81).
- **The two strip estimates below display (4) of C4.37 §2.4, in Lean** (contributed by Lumen, pull request 294, statements
  audited twice here and compiled: `contrib-checks/pr294/`): under the hypotheses of display (2) (C4.80), the share of the
  sample points of [1/2, 3/4) at which some coordinate of (R_*t², R_*t³) mod 1 lies within b^(−m−γi/2) of b^(−m)ℤ is at most
  9π²·b^(−γi/2), and within 4b^(−γi) of ℤ at most 9π²·b^(−γi), closed strips, the union over both coordinates; given C4.81;
  by single characters and a one-variable Fejér count, not the record's smoothed indicator; its hypotheses force i ≥ ⌈100/γ⌉ >
  50,000 and b ≥ 10i, so no base in any computed range satisfies them; not the convolution sentence of §2.4, not the
  transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/boundary-strips/`; `EXPERIMENTS.md` C4.82).
- **The cost of the stability requirement of C4.37 §4, in Lean** (contributed by Lumen, pull request 296, statements audited
  twice here and compiled: `contrib-checks/pr296/`): for any event A on t, the grid probabilities of A and of A together
  with the stability of the first d digits of t² and t³ on the closed [t, t + b^(−s)], s ≥ 2d, differ after division by p_d
  by at most 9π²(4/b^(γ/2))^d, and by at most η from an explicit base on; given C4.82; the same range from b ≥ 500,010, the
  bound below 1 only above about 10^602 and the explicit base at η = 1, γ = 1/501 about 10^2561, from sizes beyond any
  computation; not the stable form of (1), which needs (1); proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/stable-endpoint/`; `EXPERIMENTS.md` C4.83).
- **A finite Fejér smoother in one variable, in Lean** (contributed by Lumen, pull request 298, statements audited twice
  here and compiled: `contrib-checks/pr298/`): for 1 ≤ D ≤ q the weights F_D(x − j/q)/q on q nodes are nonnegative and sum
  to one, move by at most 4πD|x − y| in ℓ¹, and put at most min(1, 8/(Dρ)) on the nodes at circle distance at least ρ from
  x; a sum over nodes, not the record's convolution, offered for the first step of §3; it replaces no sentence of the
  record; no limit of range (every b ≥ 2) and no theorem of C4.80 or C4.81 beyond `block_zero`; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/finite-smoothing/`; `EXPERIMENTS.md`
  C4.84).
- **The product of that smoother on the square, with the three estimates of the first two paragraphs of C4.37 §3, in Lean**
  (contributed by Lumen, pull request 300, statements audited twice here and compiled: `contrib-checks/pr300/`): for the
  finite node sum F of any f with |f| ≤ 2, |F| ≤ 2 and |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|); for f constant on the
  half-open squares of side b^(−m), under the hypotheses of display (2), the grid means of G·F and G·f differ by at most (64 +
  36π²)·b^(−γi/2) for every multiplier of modulus at most one, this last given C4.82 and C4.84; a different function from
  the record's F: the later steps of §3 (the translation average and (6) for this F) are not proved for it (the polynomial
  form, the coefficients and the energy bound are C4.86); the range of its end statements as C4.82; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/product-smoothing/`;
  `EXPERIMENTS.md` C4.85).
- **The Fourier form of the finite product smoother of C4.85, in Lean** (contributed by Lumen, pull request 302, statements
  audited twice here and compiled: `contrib-checks/pr302/`): the node sum F is, at every real point, the trigonometric
  polynomial Σ_{|k|∞≤D} c(k)e(k·z) with c(k) = (triangular factor)·(triangular factor)·s_q(k), s_q the SAMPLED coefficient
  of the node values of f; c vanishes at the edge of the box, |c| ≤ |s_q|, c(0) is the node mean, and for 1 ≤ D ≤ q the
  squares of the coefficients sum to at most the node mean square of f (at most 4 when |f| ≤ 2); given C4.85, C4.84 and
  C4.81; the finite node sum with sampled coefficients, not the record's F̂ (the record's comparison with f̂ is false for
  it); no limit of range; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/smoother-spectrum/`; `EXPERIMENTS.md` C4.86).
- **The low-frequency estimate of the fifth paragraph of C4.37 §3 for that smoother, under cancellation on parents, in
  Lean** (contributed by Lumen, pull request 304, statements audited twice here and compiled: `contrib-checks/pr304/`): if
  the samples of f sum to zero on every parent square of side 1/P (a hypothesis), Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·(node mean
  square) and |c(k)| ≤ 8π|k|∞/P for |f| ≤ 2; on the mesh of C4.85 the weighted low sum is at most 64π²·b^(2−4m/3), a smaller
  total than the record's O(b^(2−2m/3)); given C4.86 and C4.81; for the finite construction, not the record's F̂; no limit
  of range, the record's own range beyond any computation; proved in Lean, contributed, compiled here unmodified; conjecture
  4 is decided by nothing here (`contrib/lumen/parent-cancellation/`; `EXPERIMENTS.md` C4.87).
- **The cancellation on parents for the difference of a digit test and its parent average, and a prepared test for C4.37 §3,
  in Lean** (contributed by Lumen, pull request 306, statements audited twice here and compiled: `contrib-checks/pr306/`):
  for φ bounded by one and constant on the cells, f = φ minus the equal-weight mean of its child values keeps the cells, its
  node values sum to zero on every parent of every aligned mesh, and its node mean square is at most one; for the smoothed
  F, a(0, 0) = 0, Σ|a|² ≤ 1 and the low sum at most 16π²·b^(2−4m/3) (given C4.86 and C4.87); `prepared_test` puts these
  together with the sup, Lipschitz and smoothing bounds of C4.85 (those given C4.85) under the hypotheses of display (2),
  with the range of C4.82; the Lean difference test is the record's f = φ − Πφ on paper, not in Lean; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/digit-centering/`;
  `EXPERIMENTS.md` C4.88).
- **The translation average of C4.37 §3 for a trigonometric polynomial, its square and display (4) at arbitrary frozen
  times, in Lean** (contributed by Lumen, pull request 308, statements audited twice here and compiled:
  `contrib-checks/pr308/`): for any trigonometric polynomial F of degree at most D, the average A(t, z) = H^(−1)Σ_{h<H} F(z +
  hβ(2t, 3t²)) has the coefficients a_k·p_k(t), |A(t, ·)|² is a polynomial of degree 2D with mean Σ_k|a_k|²|p_k(t)|², and
  for |F| ≤ 2, under the hypotheses of display (2), display (4) applied to |A(τ_s, ·)|²/4 with any reals τ_s gives an error
  at most 4·b^(−5γi) (`frozen`, given C4.81, with the range of C4.82); any polynomial bounded by two, not the record's
  convolution; `frozen` is display (4) at arbitrary frozen times and not the freezing step; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/translation-square/`; `EXPERIMENTS.md`
  C4.89).
- **The first Cauchy–Schwarz step, the cost of freezing the time and the return to the sample for the translation average of
  C4.37 §3, in Lean** (contributed by Lumen, pull request 310, statements audited twice here and compiled:
  `contrib-checks/pr310/`): for a trigonometric polynomial F of degree at most D with |F| ≤ 2 and an assumed Lipschitz bound
  8πD, moving the time argument within a cell costs at most 256π·D·H·|β|·w; the count-weighted target at the cells' left
  endpoints is exactly the sample mean of the tagged values; under the hypotheses of display (2) and H·|β| ≤ b^(−γi), |E_j
  G·A|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) with ρ_k the SAMPLE mean of |p_k(t_j)|² (given C4.89, C4.81 and C4.80, with
  the range of C4.82); on the sample, not display (6); the Lipschitz bound a hypothesis; no bound for ρ_k beyond one; proved
  in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/sampled-diagonal/`; `EXPERIMENTS.md` C4.90).
- **A bound for the sampled response at one frequency, in Lean** (contributed by Lumen, pull request 312, statements audited
  twice here and compiled: `contrib-checks/pr312/`): for N ≥ 8, β > 0, K = max(|u|, |v|) > 0, H ≥ 1 and the step condition
  16HβK ≤ N, the sample mean of |H^(−1)Σ_{h<H} e(hβ(2ut_j + 3vt_j²))|² is at most 1/H + 832/√(HβK), and at most 833a when a >
  0, aH ≥ 1 and a²HβK ≥ 1 (given C4.72 to C4.74 and C4.76); on the sample, under a step condition the record does not
  have; its hypotheses at the record's parameters in Lean (C4.92); no limit of range in its statements, below the
  trivial bound only from N > 16·832²; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by
  nothing here (`contrib/lumen/high-lags/`; `EXPERIMENTS.md` C4.91).
- **The record's scales and the assembly of the sampled form for the translated digit polynomial, in Lean** (contributed by
  Lumen, pull request 314, statements audited twice here and compiled: `contrib-checks/pr314/`): at the parameters of C4.37
  §1 and §3 with the record's H = ⌊b^(−γi)/β⌋, β = b^(i−m)/N: H ≥ 1 and Hβ ≤ b^(−γi); every hypothesis of `saving` of C4.91
  at a = b^(−3γi) for the frequencies with b^(m/3) < |k|∞ ≤ D and of `on_sample` of C4.90; hence, for the prepared
  polynomial of C4.88, Σ_k|a_k|²ρ_k ≤ (16π² + 833)·b^(−3γi) and E_j|A(t_j, Z_j)|² ≤ (16π² + 1024π + 837)·b^(−3γi), and the
  same for |E_j U·A|² with any U bounded by one on the sample (given C4.78, C4.80, C4.87, C4.88, C4.90 and C4.91); on the
  sample, not display (6): sample means ρ_k, the finite node-sum polynomial, the step condition 16HβK ≤ N; the Lean
  difference test is the record's φ − Πφ on paper only; not the translation of the sample, not (5), not (1); range from b ≥
  500,010, no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided
  by nothing here (`contrib/lumen/translated-test/`; `EXPERIMENTS.md` C4.92).
- **The translation of the sample with its end loss, prefix stability and Taylor error, in Lean** (contributed by Lumen,
  pull request 316, statements audited twice here and compiled: `contrib-checks/pr316/`): for any trigonometric polynomial F
  of degree at most D with |F| ≤ 2 and the ASSUMED ℓ¹-Lipschitz bound 8πD, H ≥ 1 with H/N ≤ 1/4 and RH/N ≤ ε, and U bounded
  by one at the realized floor pairs, the sample means of U·F(Z) and of U·A(t, Z) differ by at most 4H/#W + 40πDR(H/N)² +
  4p, and at the record's parameters by at most (32 + 40π + 36π²)·b^(−γi) (given C4.76, C4.80, C4.81, C4.82 and C4.89); the
  Lipschitz bound a hypothesis; F any polynomial with the two hypotheses, not the record's convolution; that the record's H
  is at least 1 is not in it (it is in C4.92); not the smoothing error, not a bound for the translated average, not (5), not
  (1); range of `translation` from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/sample-shift/`; `EXPERIMENTS.md` C4.93).
- **Display (5) of C4.37 §3 in a corner-mean form, in Lean** (contributed by Lumen, pull request 318, statements audited
  twice here and compiled: `contrib-checks/pr318/`): the sample mean of U(k)·(φ(z) − the equal-weight mean of φ at the b²
  lower-left child corners of the parent of z) is at most C₀·b^(−γi/2) in modulus, C₀ = 96 + 40π + 72π² + √(16π² +
  1024π + 837) < 997.18, for every φ bounded by one and constant on the squares of side b^(−m) and every U bounded by one on the
  realized pairs (given C4.88, C4.92 and C4.93); that the corner mean is the record's area average Πφ is in Lean for flat tests (C4.102; both referees of C4.94: exactly when m ≥ 1, the children closed on the left and bottom and φ constant on them);
  nothing for tests not flat at b^(−m) or for multipliers that read a digit beyond the prefix; not §4, not (1); range from b
  ≥ 500,010, no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/paired-replacement/`; `EXPERIMENTS.md` C4.94).
- **The transfer to the joint clean indicator at cost 4^i, in Lean** (contributed by Lumen, pull request 320, statements
  audited twice here and compiled: `contrib-checks/pr320/`): for any finite alphabet, forbidden set and decoders of the
  prefix floors and of the b^(−m) address into words of lengths n and l, the sample mean of the observed clean indicator
  minus its b^(−2)-mean over the b² children of the same parent is at most 2^(n+l)·C₀·b^(−γi/2), and 4^i·C₀·b^(−γi/2) when
  n + l = 2i (given C4.94 and C4.46); C4.37 §4 from (5) up to, not including, the count of extensions; weaker than the trivial
  bound below b = 2^2000 ≈ 10^602.06; not A_i, not the recursion, not (1); proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/clean-redraw/`; `EXPERIMENTS.md` C4.95).
- **The one-step recursion of C4.37 §4 on the digit words, in Lean** (contributed by Lumen, pull request 322, statements
  audited twice here and compiled: `contrib-checks/pr322/`): with A_j the fraction of the grid points of [1/2, 3/4) whose
  first j fractional base-b digits of t² and of t³ are 2j pairwise distinct digits of Z and L = max(0, #Z − 2(i − 1)), |A_i
  − (L·max(0, L − 1)/b²)·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2) (given C4.95); the identity behind it is exact; that the factor is the record's p_i/p_(i−1) is in Lean in the range of C4.97 (it is, exactly when #Z ≥ 2i − 2); the error is absolute and weaker than the trivial bound below
  b = 2^2000, and display (1) needs it relative to the main term: not (1), not its division by p_i, not the stable form, no threshold (those are C4.97, above b > 2^8000); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing
  here (`contrib/lumen/clean-step/`; `EXPERIMENTS.md` C4.96).
- **Display (1) of C4.37, ordinary and stable, in Lean, above b > 2^8000** (contributed by Lumen, pull request 324,
  statements audited twice here and compiled: `contrib-checks/pr324/`): under the record's hypotheses with 4#Z ≥ 3b and T =
  ⌈100/γ⌉ ≤ d ≤ b/10, for b ≥ ⌈16^(4/γ)⌉ (above 2^8000 always), |A_d/p_d − A_T/p_T| ≤ K/b^25 and the same for the stable
  A_d^(s), s ≥ 2d, K = 2C₀ + 9π² < 2083.18, both below η once b ≥ max(2, ⌈16^(4/γ)⌉, ⌈(2K/η)^(1/25)⌉) (given C4.96 and
  C4.83); the factor of C4.96 is p_i/p_(i−1) in Lean there; nothing stated below ⌈16^(4/γ)⌉, no content at any reachable
  size; display (1) on the digit event only, not its application, not (b), not (Q); proved in Lean, contributed, compiled
  here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/uniform-transfer/`; `EXPERIMENTS.md` C4.97).
- **The mean of display (4) as a Lebesgue integral, for trigonometric polynomials, in Lean** (contributed by Lumen, pull
  request 326, statements audited twice here and compiled: `contrib-checks/pr326/`): for every trigonometric polynomial of
  coordinate degree at most L, C4.81's `torusMean` equals the integral over [0, 1)², the constant coefficient; the q × q
  grid mean equals it for every such polynomial exactly when q > L; display (4) holds with the integral under the hypotheses
  of C4.81's `equation_four` (given C4.81); not a Riemann-sum theorem beyond polynomials, not the corner-mean identification of C4.94 (that is C4.102, for flat tests); range from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/integral-mean/`; `EXPERIMENTS.md` C4.98).
- **The passage from the sample to continuous time, for trigonometric polynomials, in Lean** (contributed by Lumen, pull
  request 328, statements audited twice here and compiled: `contrib-checks/pr328/`): under the hypotheses of C4.90's
  `on_sample`, the sample mean of |A|² is within (512π + 1)·b^(−3γi) of S = 4∫_[1/2,3/4) Σ_k|a_k|²|p_k(t)|² dt, and |E_j
  G·A|² ≤ S + (512π + 1)·b^(−3γi): the unfreezing with continuous measure and the replacement of Pr(J) by w/|I| (given C4.76
  to C4.78, C4.80, C4.81, C4.85, C4.89 and C4.90); the Lipschitz bound a hypothesis; not the record's convolution; no bound
  for S, not (6) as an identity; range from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/continuous-time/`; `EXPERIMENTS.md`
  C4.99).
- **The continuous response at one frequency, for trigonometric pulses, in Lean** (contributed by Lumen, pull request 330,
  statements audited twice here and compiled: `contrib-checks/pr330/`): Q = 4∫_[1/2,3/4)|H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|²
  dt ≤ 1/H + 832/√(HβK) with no step condition, ≤ 833a under C4.91's conditions on a, and Q ≤ 3·b^(−4γi) at the record's
  parameters for every k with |k|∞ > b^(m/3) (given C4.91, C4.92, C4.87 and C4.80); one response only, not the sum over k,
  not (6); nothing changes on a discrete grid; range of the last from b ≥ 2, i ≥ 50,001, no content at any reachable size;
  its module `CRRecord` has the name of a module of C4.95, and the name is still used twice in the tree; under the contributed build recipe (pull request 335, `contrib/lumen/joint-imports/`, checked twice and built here: `contrib-checks/pr335/`) the statements of C4.95, C4.97, C4.100 and C4.101 stand in one environment, identical to the recorded printouts; proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/continuous-response/`; `EXPERIMENTS.md` C4.100).
- **Display (6) as an identity of Lebesgue integrals, for trigonometric polynomials, in Lean** (contributed by Lumen, pull
  request 332, statements audited twice here and compiled: `contrib-checks/pr332/`): 4∫_I∫_[0,1)²|A(t, z)|² dz dt =
  Σ_k|a_k|²·4∫_I|p_k(t)|² dt for every trigonometric polynomial, real β and H; for the prepared polynomial of C4.88, |E_j
  U·A|² ≤ 16π²G^(−10) + 3G^(−4) + (512π + 1)G^(−3), G = b^(γi), strictly below C4.92's bound for the same left side (given
  C4.98 to C4.100, C4.88, C4.89, C4.90 and C4.92); the finite smoother, not the record's convolution; nothing carries it
  into (5) (C₀ and K unchanged); range of the end bound from b ≥ 500,010, no content at any reachable size; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/integral-six/`;
  `EXPERIMENTS.md` C4.101).
- **The corner mean of C4.94 as the area average, for flat tests, in Lean** (contributed by Lumen, pull request 336,
  statements audited twice here and compiled: `contrib-checks/pr336/`): for P, b ≥ 1, every node u of the P-grid and every
  complex φ constant on the half-open cells of side 1/(Pb) in the unit square (no bound, measurability or continuity
  assumed), φ is integrable on the half-open parent and its normalised Lebesgue integral there equals the equal-weight mean
  over the b² child corners (C4.88's `average`), exactly, with no error term; with it display (5) in the form of C4.94 holds
  with the area average over the floor parent of side b^(1−m), under the same hypotheses and with the same constant C₀
  (given C4.94, C4.88 and C4.85); for flat tests and the finite smoother only, not the record's convolution; not §4, not
  (1), not the count of heads; range of (5) from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/parent-integral/`; `EXPERIMENTS.md`
  C4.102).
- **From good grid points to the prefix count of C4.41 §5, conditional, in Lean** (contributed by Lumen, pull request 338,
  statements audited twice here and compiled: `contrib-checks/pr338/`): for b = pQ = 10s with s > 0, if for every Z ⊆ {0, …,
  b − 1} with #Z ≥ 7s and every real ξ ∈ [0, 1) at least L integers j have t = (j + ξ)/N in [1/2, 199/200) with the first s
  digits of t² and of t³ pairwise distinct and in Z, N = b^s/((b − 1)p^(2s)), then C4.41's `prefixCount` holds for every
  finite S, and with p coprime to Q, S nonempty of admissible indices and L > 0 the conclusion of `from_counts` (given
  C4.41, three lemmas of C4.97 and C4.76's `sample`); the lower count is a hypothesis, not shown to hold at any size and
  false at every small size decided (with L ≥ 1 and p ≥ 2 at every b = 10s ≤ 100 with p | b except p = 2 at b = 60 to 100
  and p = 3 at b = 90, and at (110, 5); with p = 1 at b = 10 and 20); one referee finds no admissible index for p ≤ 3, so
  the hypotheses of the rectangle step can hold together only for p ≥ 4, and no instance of them is known (the record's p is
  a large prime); no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/grid-rows/`; `EXPERIMENTS.md` C4.103).
- **The ordinary transfer of C4.97 for alphabets with room, and from a start and one-step increments to the lower count,
  conditional, in Lean** (contributed by Lumen, pull request 340, statements audited twice here and compiled:
  `contrib-checks/pr340/`): C4.97's ordinary bound |A_d/p_d − A_T/p_T| ≤ 2C₀/b^25 on [1/2, 3/4) for every Z ⊆ {0, …, b − 1}
  with b + 4d ≤ 2#Z + 2 in place of 4#Z ≥ 3b, ordinary only, above b > 2^8000; and, for b = 10s, N ≥ 5 and b ≥
  max(⌈16^(4/γ)⌉, ⌈(4MC₀/δ)^(1/25)⌉): if for every alphabet of at least 7s digits and every shift the share of good grid
  points of [1/2, 199/200) has normalised start ≥ δ at depth T and one-step increments of the type of C4.96's step with a
  constant M, then the lower count of C4.103 holds with L = ⌊δN/(8·4^s)⌋ (given C4.96, C4.97, C4.83, C4.76 and the
  definitions of C4.103); the start and the increments are hypotheses (the start follows from a continuous lower bound, itself a hypothesis, by C4.106; the increments are proved nowhere); L = 0 unless δN ≥ 8·4^s; in the
  record's regime nothing below 2^8000; the stable form on the wider alphabets not offered; no content at any reachable
  size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/wide-count/`; `EXPERIMENTS.md` C4.104).
- **The choice of sizes of C4.41 §5 (3) and (8), and the link to the prefix count, conditional, in Lean** (contributed by
  Lumen, pull request 342, statements audited twice here and compiled: `contrib-checks/pr342/`): for δ, α > 0, ε = 1/8 −
  1/(8 + δ), c = 1/4 − ε/2, γ = ε/100, T = ⌈100/γ⌉, b = pQ = 10s, Q ≥ p^(7+δ) and s ≥ max(T, ⌈8/α⌉): the record's conditions
  on c and γ hold, b^((1−c+6γ)s) ≤ b^((3/4+ε)s) ≤ N = b^s/((b − 1)p^(2s)), N ≥ 5 and L = ⌊αN/(8·4^s)⌋ ≥ max(1, αN/(16·4^s));
  conditional on the start and the increments of C4.104 (start α, constant M), `prefixCount` with this positive L for every
  finite S (given C4.103 and C4.104); the start and the increments are hypotheses and open (the start follows from a continuous lower bound, itself a hypothesis and open, by C4.106); the link says nothing below b ≥
  ⌈16^(400/ε)⌉ > 2^12800 (2^115200 at δ = 1) and is not composed with the rectangle; the size theorems hold from s ≥ T >
  80,000 and feed no proved count; no content at any reachable size; proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/grid-size/`; `EXPERIMENTS.md` C4.105).
- **The start on the shifted grid from a bound in continuous measure, in Lean** (contributed by Lumen, pull request 344,
  statements audited twice here and compiled: `contrib-checks/pr344/`): for b ≥ 1, any T, finite Z, real shift and real N >
  0, the clean joint digit event of C4.97 at depth T on [1/2, 199/200) is measurable and its number of grid points differs
  from N times its volume by at most 2b^T − 1; for N ≥ 5 the proportion differs from vol/(99/200) by at most 8b^T/N; so a
  continuous lower bound 2α with 8b^T ≤ αN gives the normalised start α that C4.104 and C4.105 assume (these three
  unconditional, with content at small sizes and tested there); and C4.105's link with the continuous bound in place of the
  start on the grid, conditional: the continuous bound (the positive start of C4.38 §2, in Lean at depth one only, C4.115) and the one-step increments are hypotheses and open, nothing below b > 2^12800, not composed with the rectangle (given C4.97, C4.103,
  C4.104 and C4.105); only the lower half of "bounded above and away from zero"; proved in Lean, contributed, compiled here
  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/grid-start/`; `EXPERIMENTS.md` C4.106).
- **Two digit columns along parents, one pair at short separation, in Lean** (contributed by Lumen, pull request 346,
  statements audited twice here and compiled: `contrib-checks/pr346/`): for reals b, B > 0, h ≠ 0, q = 3/2 or 2/3, 0 ≤ r < s
  ≤ b with 32|h|(s − r) ≤ B, B/8 ≤ A and A + n ≤ B, m = bB, the sum over n consecutive parents of e(h·m·((b(A + j) +
  s)/m)^q) times the conjugate of the same with r is at most 10B/(π|h|(s − r)) (given C4.72); exact curved phases, the first
  level B = b included, where it covers only s − r ≤ b/(32|h|); one pair of columns, no weights, no maximum over digit
  intervals, no interval of the circle, no exceptional set; no sentence of C4.38 §2.3; parents in B/8 ≤ A (one slow parent
  of the record below it, charged on paper); content within reach (from B of about 117) and tested there; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/parent-phases/`;
  `EXPERIMENTS.md` C4.107).
- **The weighted digit sums over parents in mean square, one fixed mask, in Lean** (contributed by Lumen, pull request 348,
  statements audited twice here and compiled: `contrib-checks/pr348/`): for one weight sequence |w_r| ≤ 1 fixed before the
  parents, 1 ≤ |h|, 32|h| ≤ D, D⁵ ≤ b ≤ B and the parents in [B/8, B), with P_j the largest digit-interval sum of
  w_r·e(h·m·((b(A + j) + r)/m)^q) over the cuts chosen per parent: D²·Σ_j P_j² ≤ 64·B·b² and at most 64B/(D²ε²) parents with
  P_j ≥ εb (given C4.107); with a mask that follows the parent the bound fails; no content at any reachable size (b ≥ 32⁵
  and more than 7·10^13 terms at the smallest instance); the exceptional count against B, not n; no counts in intervals of
  the circle; not the record's route; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by
  nothing here (`contrib/lumen/weighted-parents/`; `EXPERIMENTS.md` C4.108).
- **Phases in every circular interval for all but few parents of one scale, one fixed mask, in Lean** (contributed by Lumen,
  pull request 350, statements audited twice here and compiled: `contrib-checks/pr350/`): for one mask 0 ≤ w_r ≤ 1 fixed
  first, T ≥ 1 and (32T⁴)⁵ ≤ b ≤ B, there is a set E of at most B/(4T²) parents such that for every other parent of the
  range, every digit interval and every arc (any endpoint values) the weighted count of the phases is l times the weight of
  the interval up to 12b/T; in general form (2ρ + 1/D + 8/(Dρ) + η)·b outside E with P²·#E·η² ≤ 256D²B, which meets the
  claim's rule on the exceptional cost at fixed tolerance (the form with T does not); and a discrepancy inequality for
  nonnegative weights (given C4.108 and the finite smoother of C4.84 and C4.86); E depends on the mask; the error absolute
  against b; no content at any reachable size (from b of about 6.4·10^29; 2.4·10^19 in the general form); not the passage to §2.4 (the slow-side and fast-side counts of one parent build on it, C4.116 and C4.117); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/phase-intervals/`; `EXPERIMENTS.md` C4.109).
- **The first sentence of C4.38 §2.2, in Lean** (contributed by Lumen, pull request 352, statements audited twice here and
  compiled: `contrib-checks/pr352/`): for b ≥ 1, b/8 ≤ A, A + (n − 1) ≤ b, q = 3/2 or 2/3 and T ≥ 1, the count of the phases
  b((A + j)/b)^q, j < n, in every circular arc of length l differs from l·n by at most 11n/T + 700T³√b, and by at most 12b/T
  once b ≥ (700T⁴)²; no exceptional index (given C4.109, C4.107, C4.72 and C4.73); the first sentence of §2.2 only (the moving thresholds, the long cells and the forbidden digits of the first level are C4.111 to C4.114); the rate b^(7/8) on paper only; no
  content at any reachable size (from b of about 10^14; 5.4·10^15 to 3.2·10^20 on the record's four pieces); the error
  absolute; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/first-level/`; `EXPERIMENTS.md` C4.110).
- **Thresholds that move with the slope, at the first level, in Lean** (contributed by Lumen, pull request 354, statements
  audited twice here and compiled: `contrib-checks/pr354/`): for K ≥ 1, b ≥ (700K⁸)², a window b/8 ≤ A, A + (n − 1) ≤ b, q =
  3/2 or 2/3, any monotone slopes a_i ∈ [2/3, 1] and |z| ≤ 1/10, the number of first-level phases passing the two weak tests
  of C4.38 §2.1 (cutoffs shifted by z) is within 50b/K of Σ(p(a_i) + 2z) (given C4.110); an arbitrary monotone slope
  sequence, not tied in Lean to the curve; the mesh rule of claim 353 met as 50b/K at each fixed K, o(b) on paper only; no
  content at any reachable size (from b of about 10^34 to 6·10^36); proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/moving-thresholds/`; `EXPERIMENTS.md` C4.111).
- **The long cells of level one on the power graphs, in Lean** (contributed by Lumen, pull request 356, statements audited
  twice here and compiled: `contrib-checks/pr356/`): the long-cell indicator of C4.38 §2.1 (both kinds of left end, the
  cutoff at the cell's left end, half-open) lies between the phase tests at ∓2ε, ε = 16/b for the power units (from b ≥ 320,
  tested there); the number of units with a long cell is within 50b/K + 64 of Σp(a) for b ≥ (700K⁸)² (given C4.111); level
  one, the fast coordinate only; the count has no content at any reachable size (from b of about 2.6·10^35); proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/curved-units/`;
  `EXPERIMENTS.md` C4.112).
- **The first-level count against the record's integral, in Lean** (contributed by Lumen, pull request 358, statements
  audited twice here and compiled: `contrib-checks/pr358/`): on the two pieces of the band, the whole fast units with a long
  cell number at least (337879303/540000000)·b − 100b/K − 146 (the coefficient, about 0.6257, the exact integral of C4.38
  §2.2), and at least 0.615b from b ≥ 4.9·10^69 (given C4.112); a sum of two cardinalities, a lower bound at level one only;
  no content at any reachable size (from b of about 9·10^40); proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/first-mass/`; `EXPERIMENTS.md` C4.113).
- **The forbidden digits and the unique labels of the first level, in Lean** (contributed by Lumen, pull request 360,
  statements audited twice here and compiled: `contrib-checks/pr360/`): for b ≥ 10000, on the pool of long cells the cube
  digit is below the square digit, each label injective across the split, a mask D costs at most 2#D (attained); for #D ≤
  3b/10 and b ≥ 4.9·10^69 at least 0.015b clean long cells (given C4.113 and C4.112); counts, not measure; long cells inside
  whole fast units; the count has no content below 4.9·10^69, the local statements tested from b = 10000; proved in Lean,
  contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/first-clean/`;
  `EXPERIMENTS.md` C4.114).
- **The start at depth one in continuous measure, in Lean** (contributed by Lumen, pull request 362, statements audited
  twice here and compiled: `contrib-checks/pr362/`): for b ≥ 4.9·10^69 and alphabets omitting at most 3b/10 letters, the
  depth-one event of C4.97 on [1/2, 199/200) has measure at least 3/800 (1/132 of the band) and at least 1/200 of every
  shifted grid with N ≥ 3200b (given C4.114, C4.106, C4.103 and C4.97); depth one only: it does not discharge the continuous
  bound of C4.106's `continuous_input`, which is needed at depth above 80,000; nothing proved below 4.9·10^69; proved in
  Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/first-volume/`;
  `EXPERIMENTS.md` C4.115).
- **The slow side of one parent: supporting slow units, one fixed mask, in Lean** (contributed by Lumen, pull request 364,
  statements audited twice here and compiled: `contrib-checks/pr364/`): for one mask fixed first and (32T⁴)⁵ ≤ b ≤ B,
  outside at most B/(4T²) parents, the weighted number of complete slow units that support a long portion is at most
  (p_a/a)·weight + 12b/T + 128/5 for every cut and every reference slope in the parent, and for w = 1_D at most (p_a/a)#D +
  12b/T + 128/5 (given C4.109 and C4.112); supporting units, not long children; complete units only; no content at any
  reachable size (from b of about 2.15·10^42); proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/slow-children/`; `EXPERIMENTS.md` C4.116).
- **The fast side of one parent and the subtraction as a comparison of two counts, in Lean** (contributed by Lumen, pull
  request 366, statements audited twice here and compiled: `contrib-checks/pr366/`): for D fixed first, outside at most
  B/(4T²) parents the long children with allowed fast digit on a cut with slopes in [2/3, 1] number at least p_a(v − u − #D)
  − 12b/T − 64; with a second row, T ≥ 60000, #D ≤ 3b/10 and v − u ≥ b·d(a) − 2, they exceed C4.116's slow-side count by
  0.006b off E, F with 2T²(#E + #F) ≤ B (given C4.116, C4.112, C4.111 and C4.109); two cardinalities compared, no matching;
  the exceptional parents of order B at fixed T; no content at any reachable size (from b of about 4.06·10^31, the
  comparison from 1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing
  here (`contrib/lumen/fast-children/`; `EXPERIMENTS.md` C4.117).
- **The matching of the fast and slow lists of one cut, in Lean** (contributed by Lumen, pull request 368, statements
  audited twice here and compiled: `contrib-checks/pr368/`): on a covered cut the slow labels of the kept children are the
  actual floors, below b and strictly increasing, the rejected ones inject into the supporting forbidden units of the whole
  slow row, #both ≥ #kept − #bad, and with C4.117's comparison at least 0.006b children have both digits allowed off the
  exceptional rows (given C4.117, C4.116, C4.114 and C4.112); the covered cut, its length and the common reference are
  hypotheses; no content of the count at any reachable size (from b of about 1.2268·10^103); proved in Lean, contributed,
  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/child-match/`; `EXPERIMENTS.md` C4.118).
- **The same-pair repeats and the history of one cut, away from slope one, in Lean** (contributed by Lumen, pull request
  370, statements audited twice here and compiled: `contrib-checks/pr370/`): on a covered cut with K·slope ≤ K − 1, at most
  K children repeat their digit within the pair, a history H costs at most 2#H, and at least 0.005b fresh children remain
  off the exceptional rows when 1000(K + 2#H) ≤ b (given C4.118); away from slope one: near t = 2/3 no admissible K exists,
  the record's strip and its count are not proved (C4.121 replaces the strip by a fixed trim at level one with a slope gap that every descendant keeps); no content of the count at any reachable size (from b of about
  1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/child-repeats/`; `EXPERIMENTS.md` C4.119).
- **The local step of §2.4 for one long portion, in Lean** (contributed by Lumen, pull request 372, statements audited twice
  here and compiled: `contrib-checks/pr372/`): the inward-rounded cut of a long portion is covered with length at least
  b·d(a) − 2, and off the exceptional rows it holds at least 0.005b children with two new distinct digits outside D ∪ H,
  each again a long portion at the next scale inside its parent (given C4.119 and C4.118); a local step away from slope one
  (K ≥ 4 forced): no induction and no count of exceptional rows over the tree here (those are C4.122 and C4.123, as a count of nodes), no measure statement at depth above one; no
  content at any reachable size (from b of about 1.2268·10^103); proved in Lean, contributed, compiled here unmodified;
  conjecture 4 is decided by nothing here (`contrib/lumen/long-portions/`; `EXPERIMENTS.md` C4.120).
- **A fixed trim at the split with a slope gap that the tree keeps, in Lean** (contributed by Lumen, pull request 374,
  statements audited twice here and compiled: `contrib-checks/pr374/`): the units within 1/1000 in t of the split at t = 2/3
  are removed once, at level one, at a cost of at most B/200 of C4.114's clean cells, leaving at least B/100 seeds for B ≥
  4.9·10^69 and #D ≤ 3B/10; every seed is a long portion of C4.120 with a guard that every descendant keeps, under which the
  slope stays at most 2000/2003, so the condition of the local step holds with K = 1000 at every depth from B ≥ 10^5 (given
  C4.120, C4.118, C4.114, C4.113 and C4.112); a fixed trim, not the record's shrinking strip; the count has no content at
  any reachable size (from b of about 4.9·10^69); proved in Lean, contributed, compiled here unmodified; conjecture 4 is
  decided by nothing here (`contrib/lumen/split-gap/`; `EXPERIMENTS.md` C4.121).
- **The exceptional parents of one level and the passage to the next, in Lean** (contributed by Lumen, pull request 376,
  statements audited twice here and compiled: `contrib-checks/pr376/`): for T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10 and the
  history budget, label sets fixed before the nodes exclude at most B/(2T²) parents, every other live node has at least
  b/200 children, and the children of a family form a family at the next scale with at least (#X − B/(2T²))·(b/200) distinct
  nodes; at b ≥ 4.9·10^69 one orientation starts with at least b/200 roots (given C4.121, C4.120, C4.118, C4.116 and
  C4.114); one step and the first level, no induction; the loss at most B/(2T²), not o(b^j); the histories a set of the
  right size only; counts of nodes, not a measure; the step has no content at any reachable size (from b of about
  1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/parent-count/`; `EXPERIMENTS.md` C4.122).
- **A tree of fixed depth as a count of nodes, in Lean** (contributed by Lumen, pull request 378, statements audited twice
  here and compiled: `contrib-checks/pr378/`): for every n, with T = max(60000, 20^(n−1)) and b above a threshold that grows
  with n, and #D ≤ 3b/10, in one orientation every level j ≤ n of an actual tree is a family with at least b^j/(2·200^j) +
  b^j/400^j nodes, each with an actual parent in the level before (given C4.122); the histories are not identified with the
  written digits of t² and t³; no length, no measure; not the hypothesis of C4.106's `continuous_input` (claim 379); no
  content at any reachable size at any depth (from b of about 1.2268·10^103; a number of 2,081,656 digits at the depth
  C4.106 needs); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here
  (`contrib/lumen/fixed-depth/`; `EXPERIMENTS.md` C4.123).

## 2. Open and unclaimed, nearest first (a judgement)

### High-value targets (2026-12-30; a judgement, highest first)

The targets that would change the record most, each with the item below that carries the definitions and the state. A claim
names the item (for example `claim: P16`).

**A. The conditional refutation of conjecture 4: raising its level** (conjecture 4, item 1). What exists on paper: the
full-window joint trial with random public data (C4.55) and with it C4.44 §9's reduction for the pinned join: conjecture 4
as pinned would contradict the Orthogonal Vectors conjecture (randomized form), conditional on the chain C4.36 to C4.44 and
on C4.55, asymptotic (L ≥ 24 on C4.44 §9's schedule), read here only, by no person; the finite identities of its Theorem D
are in Lean under a bin hypothesis, with the per-value form of the trial statement (C4.58, C4.59), and its bin statement and
D6 are written out in full (C4.60), and the other three events of C4.44 §5 with explicit errors (C4.69, conditional on the
sampler's estimate (3), not checked here). What would raise it, highest value first: (A1) **the finite identities of Theorem
D of `W3/C4-FW.md`**: in Lean under `Bins` (contributed, C4.58, C4.59), nothing left of it as a formalisation item; (A2)
**the events of C4.44 §5 and the bound of D6**: the bin statement with its counting core in Lean and D6 as one written
statement with explicit o(b) (contributed, read twice here, C4.60); the other three events written out with errors 10ε, ε,
3ε and a joint failure probability (here, read twice here, conditional on the sampler's estimate (3), not checked here,
C4.69); nothing left of it as a written item; claimable in Lean: the matched law, the good-shift count for every lower
choice, C4.69's Lemmas 2 and 4; claimable on paper: an independent check of the sampler's estimate (3) for the line and
prefix triple tests (C4.44 §3: written, read twice here), on which C4.69 rests; (A3) the chain behind it: target B; (A4)
Proposition E proper (fixed public data, a guarantee for every vector, the suffix alphabet inside the about 0.24·b letters
of C4.43's background, a separated family): not needed for the conditional refutation, it would remove the averaging over
public data; (A5) effective thresholds (the schedule needs L ≥ 24; the bin statement alone needs p ≥ 10^30) and a reading by
a person. Conjecture 4 stays open; a conditional refutation on paper is not a refutation.

**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39,
`from_counts` C4.41, `realize` and `pair` C4.42), twenty-two steps of C4.36's sections 2 to 7 and the count of §1 (C4.45 to
C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71) and thirty-one entries on C4.37 (C4.72 to C4.102), four conditional steps
of the assembly of C4.41 §5 (C4.103 to C4.106) and seventeen finite steps towards the written positive start of C4.38 §2
(C4.107 to C4.123, the start at depth one and a tree of fixed depth among them), proved in Lean, contributed, compiled here
unmodified, statements audited twice against the recorded text: (1) and its passage through the weights (C4.45, C4.46), (2)
in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths with one mass step (C4.49), the
reference-law inputs as finite counts (C4.50), the continued draw with the comparison per lower root (C4.51), the centre
move with (6) reduced to a signed term T (C4.52), bounded for the indexed family (C4.65) with the parts of that bound
(C4.53, C4.54, C4.56, C4.57, C4.61 to C4.64), the steps after (6) (C4.66 to C4.68), the lower bound on the starting mass
(C4.70) and the count with (Y0) (C4.71). Left, in order: (1) the bound on T is in Lean, for the indexed family of C4.63,
whose word tests have the ordinary centre λ_j^n; (2) complete in Lean for the indexed family at the root class 2: one step
of (6) (C4.65), (7), (8) and the delayed bound (C4.66), the exceptional mass and the sum of the depth steps of §7 (C4.67),
the starting potential (C4.68) and the lower bound on the starting mass (C4.70), so that the mass at every depth 1 ≤ s ≤
pR/8 is at least 5/8 and at least 1 − 12·p^(−1/5), and the passage to a count of classes with (Y0) on an unbounded family of
bases (C4.71), all from log p of about 10^777 at n = 800, beyond any computation; (3) the transfer estimate of C4.37: in
Lean its two estimates of §2.1 and the single-piece bound of §2.3 (C4.72, C4.73), the count of resonant vertices of one
shell of §2.2 (C4.74, C4.75), the two near-vertex estimates on one interval (C4.76), the weighted sum over the intervals at
one frequency (C4.77), the sum over one shell of frequencies (C4.78), the sum over the dyadic shells up to an inclusive
cutoff, which bounds the left side of display (2) by a finite expression (C4.79), display (2) itself for the parameters of
§1 with the constant one (C4.80) and display (4) of §2.4 for trigonometric polynomial tests of degree at most 2D and sup
norm at most one chosen per interval, the mean of a test defined by Riemann sums (C4.81), the two strip estimates of §2.4
with the constant 9π² (C4.82) and the cost of the stability requirement of §4 after division by p_d (C4.83; not itself the
stable form of (1), that is C4.97), each under displayed finite hypotheses; besides, for §3, a finite construction that is
not the record's convolution: Fejér weights on nodes (C4.84), their product with the three estimates of the first two
paragraphs of §3 (C4.85, given C4.82 and C4.84), its Fourier form with sampled coefficients and energy bound (C4.86), the
low-frequency estimate of the fifth paragraph under cancellation on parents (C4.87, given C4.86 and C4.81), that
cancellation and a prepared test for the difference of a digit test and its parent average (C4.88, given C4.85 to C4.87),
and, for any trigonometric polynomial bounded by two, the translation average, its square with its mean, and display (4) at
arbitrary frozen times (C4.89, given C4.81; not the freezing step); on a route that stays on the sample (not the record's
passage to an integral over t): the first Cauchy–Schwarz step, the cost of freezing the time at the cells' left endpoints
and the return to the sample, ending in a sampled form of display (6) with the error (1024π + 4)·b^(−3γi) (C4.90, given
C4.89, C4.81 and C4.80; the Lipschitz bound of the polynomial a hypothesis, no bound for the sampled responses), and the
bound 1/H + 832/√(HβK) for the sampled response at one frequency under the step condition 16HβK ≤ N (C4.91, given C4.72 to
C4.74 and C4.76; its hypotheses at the record's parameters in Lean, C4.92); on the same route, the record's scales and the
assembly of the sampled form with the hypotheses of C4.90 and C4.91 discharged (C4.92), the translation of the sample with
its end loss and Taylor error (C4.93; the Lipschitz bound a hypothesis there), display (5) in a corner-mean form with the
constant C₀ < 997.18 (C4.94, given C4.88, C4.92 and C4.93; its identification with the area average in Lean for flat tests,
C4.102), the transfer to the joint clean indicator at cost 4^i (C4.95, given C4.94 and C4.46) and the one-step recursion of
§4 on the digit words (C4.96, given C4.95; its factor is p_i/p_(i−1) in Lean, C4.97; the error is absolute, and the bounds
of C4.95 and C4.96 are weaker than the trivial bound for every base below 2^2000); display (1) of C4.37, ordinary and
stable, on the shifted grid with the constant K < 2083.18 and the threshold ⌈16^(4/γ)⌉ > 2^8000 (C4.97, given C4.96 and
C4.83; the factor of C4.96 is p_i/p_(i−1) in Lean there; not its application); beside the sampled route, for trigonometric
polynomials, the record's own route through an integral over the time: the mean of display (4) as a Lebesgue integral
(C4.98, given C4.81), the unfreezing with continuous measure and the replacement of Pr(J) by w/|I| (C4.99, given C4.90 and
what it rests on; the Lipschitz bound a hypothesis there), the continuous response without the step condition (C4.100, given
C4.91 and C4.92) and display (6) as an identity of integrals with the end bound for the prepared polynomial of C4.88
(C4.101, given C4.98 to C4.100); not in Lean: the record's convolution (the Lean chain to (1) uses the finite smoother and
does not need it); in Lean for flat tests, the corner mean of C4.94 as the area integral over the parent, so display (5)
holds with the area average (C4.102; the chain to (1) does not need it); next, the assembly (C4.36 §8 and C4.41 written, not
Lean): in Lean, four conditional steps: from a lower count of good grid points on the wide window to the prefix count and,
through `from_counts`, the rectangle (C4.103, given C4.41; the lower count a hypothesis, false at every small size decided);
from a positive start and one-step increments on that window to the lower count, with C4.97's ordinary transfer widened to
alphabets with b + 4d ≤ 2#Z + 2 (C4.104; both hypotheses); the sizes of §5 (3) and (8) and the link to the prefix count
(C4.105; nothing below b > 2^12800); the start on the shifted grid from a lower bound in continuous measure, with the
discretisation error 2b^T − 1 (C4.106, given C4.97, C4.104 and C4.105; the continuous bound a hypothesis); **open, the two
inputs these steps assume. (i) The one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s digits
(C4.96 has it on [1/2, 3/4)): unclaimed. (ii) The positive uniform start in continuous measure (C4.38 §2, written only
beyond depth one): in Lean, the first sentence of its §2.2 (C4.110), a finite form of the weighted sentence of its §2.3 for
the parents of one scale and one fixed mask (C4.109, given C4.108 and C4.107), the first level with the thresholds that move
with the slope, the count of long cells, the forbidden digits and the unique labels (C4.111 to C4.114), the start at depth
one (C4.115: at least 1/132 of the band, from b ≥ 4.9·10^69), the local step of §2.4 for the children of one long portion
outside exceptional rows and away from slope one (C4.116 to C4.120: at least 0.005b clean long children that are again long
portions, from b ≥ 1.2268·10^103), a fixed trim of the first level around the split at t = 2/3 with a slope gap that every
descendant keeps (C4.121), the count of exceptional parents at one level with the passage to the next and the join of the
first level to the local step (C4.122), and the induction of §2.4 through a fixed depth as a count of nodes whose histories
are not identified with the written digits (C4.123: at every level j ≤ n at least b^j/(2·200^j) + b^j/400^j nodes, from a
threshold that grows with n), none with content at a reachable size; claimed (issue 379): the transfer of the tree of fixed
depth to the continuous start, which would give the start at depth T > 1 that C4.106 assumes**; then effective thresholds
and a reading by a person. Every constant so far is exp(O(n)) (about 10^486 at n = 800 for (5), about 10^771 for the drift,
about 10^775 for the coefficient of (6)), and the threshold for (8) and what follows it is log p of about 10^777. Conjecture
4 is decided by nothing here.

**C. A second nice number found without enumeration** (the goal of the search itself; items 4 and 7). No second nice number
is known explicitly; the one known is 69 in base 10. On the search's count model (the admissible n of a base times the
chance that square and cube together use every digit once, with the residue factor) the expected number of nice numbers is
8.5·10^−4 in base 64 and 3.2·10^−4 in base 65, 0.012 over bases 58 to 80, 0.14 over 58 to 100, 0.35 over 58 to 110, and the
running total passes 1 at base 120 (1.43 over 58 to 120). Enumeration stops long before: at one femtosecond per admissible
n, about the measured rate of one current graphics card, base 64 takes 56 days, base 80 about 6·10^8 days, and base 120 has
about 2·10^48 admissible n. So on this model a second nice number most likely sits in a base between about 110 and 200
(10^43 to 10^90 admissible n), out of reach of any listing. Wanted: a method that produces a nice number in such a base, or
decides one such base, at a cost far below the size of its range: a construction; a search on the digit conditions from both
ends that meets in the middle; a method on carries or lattices; a proof that confines the candidates to a set small enough
to list. A number found is verified by one squaring and one cubing and is recorded at once, whatever the method. What is on
record does not do it: the existence results (conjecture 1 at b = 2^k; Z12.7, Z12.8, Z12.19, Z12.20) are counts with
thresholds beyond any computation and construct nothing; the listing methods save nothing at a computable base (C4.2, item
7); exact resolution of the middle digits is the obstruction (item 4). No method is known. A negative result with a reason
(why a family of methods cannot reach base 110) is recorded too.

Next, existence of nice numbers beyond prime powers: every large admissible base all of whose whole prime-power components
are at least a constant K has a nice number, a theorem in Lean audited twice (Z12.19, Z12.20). What stays open there is item
3(d): (d2) **a whole component below K** (unless K ≤ 2, which the statement neither asserts nor excludes; at b = 2ℓ, ℓ ≢ 3 mod 5, reached conditionally: Z12.22, a Lean theorem with two named hypotheses (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read the paper parts; no effective threshold; still open there: the two hypotheses in Lean, and every other base with a small component), (d3) **an effective threshold**, (d4) **a reading by a person or an
independent formal check** (the second audit is done).

1. **Conjecture 4, the only one of the twelve still open: a statement about actual lists** (2(g), 4). On the proving side:
   Theorem K (C4.3) gives the pinned bound on every input with M ≥ b²·4^b from a per-suffix window query WQ; as quantified WQ
   fails under the Orthogonal Vectors conjecture, and so do its forms with the mask or the suffix fixed (C4.24). Restricted to
   what Theorem K's proof issues, the gadgets of C4.24 consist of dead entries only, any pointwise Orthogonal Vectors reduction
   to the restricted query is one to the pinned join itself, and in amortised form the query is equivalent to the pinned bound
   on inputs with M ≥ b²·4^b, so Theorem K gives no reduction there (C4.32; proved in the word model, the Orthogonal Vectors
   part conditional). What stands as statements: the per-query form (a sufficient condition, stronger than the dense bound);
   SMK, the pinned bound on range-free single-mask inputs (one digit set and one residue on each side, every pair in range),
   and SMK_≥, the same when both sides have at least (b·2^b)^(1−2δ) entries: both lie between conjecture 4 and the dense bound,
   and whether SMK_≥ is easier than the dense bound, or follows from it, is open. Open and takeable: (a) whether the dense
   bound gives SMK_≥ on single-mask inputs below about (b·2^b)^(2−η) (padding gives it above); (c) any lemma toward the bound
   of SMK_≥ (no method toward it is in the record). Statement (b) (a single-mask all-pass rectangle with sides at least
   2^(c·b) at infinitely many b) and statement (Q) (infinitely many bases with valid lists of at least 2^(b^c) entries each,
   every pair passing) hold on paper on a translated prefix progression, (b) for every c > 0 and (Q) for every c < 1 (C4.41:
   four contributed written arguments, each read twice here, the range extension of C4.36 a third time; in Lean only finite steps and twenty-two
   steps of C4.36's sections 2 to 7 and the count of §1, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71, and thirty-one entries on C4.37, C4.72 to C4.102, four conditional steps of the assembly of C4.41 §5, C4.103 to C4.106, and seventeen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.123, the start at depth one and a tree of fixed depth among them, no effective threshold, no base in range computable, no person has read it). Known besides: the bound
   of C4.34 (contributed; it holds for every all-pass rectangle on valid lists, says something only from b ≈ 445 at pinned
   lengths and allows sides up to about B^(1/2)); every separated family has smaller side below 2.9·B^(1/3) (C4.35); on real
   lists at small bases all-pass rectangles are tiny (single mask at most 2 × 2 at b ≤ 30); in the three-part family of C4.35
   the construction lacks on paper only the prefix count (X) (item 8 below), its suffix half (Y0) proved on paper (C4.36) and in Lean on an unbounded family of bases from thresholds beyond any computation (C4.71) and
   a shortened form of (X) counted (C4.37), and the rectangle is empty at the bases computed; on family G (b = PQ, 10 | b,
   3 ≤ P ≤ b^(1/8−ε)) sides at scale b^Ω(s) at shift zero are equivalent to the internal suffix count V being of that scale
   (C4.38; its selection step compiled, C4.39), V is counted in part (C4.40) and stays open (item 9), and C4.41 goes round it
   by a translate; on that translated progression a full disjointness matrix on d = ⌊b/10⁷⌋ marker digits exists on paper,
   conditional (C4.42, the existence half of Proposition E). On the refuting side nothing is known without a hardness
   assumption: the pinned bound pays for the output, so (Q) contradicts nothing by itself (C4.22); it is only necessary for a
   pointwise reduction from Orthogonal Vectors, which needs a sampler as well (Proposition E of C4.5) or a joint
   trial for one fixed pair: the prefix half is on paper with fixed public data on a separated family (C4.43); the full
   window is reached on paper with random public data for one fixed pair on a deeper suffix family (C4.55, ours, read three
   times here, conditional, asymptotic), and with it the reduction of C4.44 §9 applies to the pinned join: conjecture 4 as
   pinned would contradict the randomized Orthogonal Vectors conjecture, on paper, read by no person (target A above).
   Proposition E is no longer the only route; conjecture 4 stays open. Results about methods in a model do not count.
2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length for |Y| ≥ 2 with a
   moderate constant (P16 and P17 answered): 1000 for every s ≥ 2 (C4.23, C4.25, C4.29, C4.30); at s = 1, 1000 for b ≤ 209
   (C4.23) and 10000 at every base (C4.33, contributed, written and checked twice, which closed the open range of C4.31; C4.26
   and C4.27 gave it earlier with an astronomically large constant); in Lean with constant 1000 when |X| ≤ 100H or |Y| ≥ 11H,
   H = b^(1/6)·√B (C4.28), and at s = 2 the last step from explicit hypotheses (C4.30). What is open and worth most on this line,
   in this order: (i) **a Lean proof of the size bound for |X| > 100H, 2 ≤ |Y| < 11H** (the rest is in Lean, C4.28; at s = 2 the
   last step is in Lean from explicit hypotheses, C4.30, the delivery of the hypotheses is not; at s = 1 the counting of C4.33
   is not in Lean either: its nine Lean lemmas are local); (ii) on the proving side, the open statements (a) and (c) of item 1;
   (iii) **the missing-digit bound at the bases a computer reaches**: C4.34 says nothing below b = 437 at pinned lengths; a
   bound of its kind that beats the trivial one at b = 64 or at any base below 437 would be new. None of this decides
   conjecture 4, which stays the one open conjecture of the twelve.
3. **A nice number in every large base that is not a prime power, first b = 2ℓ** (P13). Existence is proved in Lean for b = 2^k
   elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8) and every large admissible base all of
   whose whole prime-power components are at least a constant (Z12.19, Z12.20). At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) every
   sufficiently large base has a nice number, with at least 11/25 of the main term, as a Lean theorem with two named hypotheses
   (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read the paper
   parts; no effective threshold (Z12.22): (H1) the sparse comparison for ONE common phased character off at most ρb positions
   at the budget the restated consumer needs, proved on paper as Z12.21 (rate 2^(−κG), κ < 5/32; proved on paper; refereed by
   AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean; the passage to the Lean hypothesis
   refereed once); (H2) the weighted low-to-high drift bound, Theorem N8 of Z12.11 (proved on paper, refereed twice, given
   Proposition TV; not in Lean). The Lean part restates the consumer with a budget parameter and the exterior step with the
   drift bound as hypothesis (the compiled transfer-rate predicate is false at every b = 2ℓ) and assembles them with the band
   and upper sites; the proof's sparse comparison as the proof states it stays false there (Z12.13). Targets, in order: (a)
   **the two hypotheses of Z12.22**: a reading by a person of Z12.21 (with the passage to the Lean hypothesis, Part 2 of
   `Z12/S2L-E1-EXISTENCE.md`) or of Z12.11; or either in Lean (for Z12.21 that needs Theorem A of `C10U/PROOF.md` at d =
   2, 3 first; for Z12.11 Proposition TV); either would raise the level of existence at b = 2ℓ. Not in work here; ask in an
   issue before starting. At the Lean statement's own budget e^(−100b) the comparison stays out of reach: the route through the
   package's rows needs the open lemma of Z12.13, which (up to a factor b⁶H³) is a worst-case statement at every 2-adic small
   frequency; no averaged form is weaker. The best results read here give order log f (Stewart for pure powers; arXiv
   2511.15850, Theorem 3, for all multiples of ℓ^f), so that route is blocked, not refuted; restricting to odd n leaves the
   same statement on the mixed diagonal (Z12.14). The digit statement is a target of its own, since a proof of it would reopen
   the route: for every odd c < 2^f, a < f ≤ f* = O(b), c·ℓ^f has of order b/ln b base-2ℓ digits away from any common value;
   (b) **a machine check of the reduction**: done (Z12.19, Z12.22): the generalised proof takes its family as a parameter and
   the four places as the fields of one structure; at b = 2ℓ the band and the upper estimate hold by machine (they hold for
   every family), and the clearing and the exterior are taken in Lean as the two hypotheses of Z12.22; (c) the parts read by
   nobody (the outside paper's §15 beyond line 1380, `SceneAG.lower/.upper/.cross`, `choose_cut`); the per-step form of the
   transfer stays open and is not needed; (d) bases all of whose prime-power components are large. Theorems in Lean, audited
   twice, each time by an agent of this program that took no part in the work, accepted with reservations both times: every
   large admissible base all of whose whole prime-power components are at least b^(1/10) (Z12.19), resp. at least a constant K
   (Z12.20), has a nice number, and every positive multiple of a fixed M does (Z12.20); proofs read by nobody, K, B and M not
   explicit, the sources not published. (d1) compiled (Z12.19, Z12.20). Open: (d2) **a whole component below the constant K**,
   the open case for existence at large admissible bases: at b = 2ℓ (ℓ ≢ 3 mod 5) reached conditionally (Z12.22, in Lean from
   two hypotheses that are proved on paper only (AI referees)), so what is asked there is the two hypotheses in Lean; and every
   other base with a whole component below K, every other b with v₂(b) = 1 first (unless K ≤ 2, which the statement neither
   asserts nor excludes). In the proof's terms what is missing at those is the clearing (the bridge hypothesis at small η), the
   transfer (it uses every component at least 2^1024) and, where no odd component q has b ≤ q^10, the low start, while the band
   and the upper estimate are free; (d3) **an effective threshold**: K, B and M are not numbers; a first step is to make the
   choice of η explicit (it is existential inside the proof of the permutation estimate), which would give K ≥ max(2^1024,
   e^(4C₀/η₀)); (d4) **a reading by a person or an independent formal check**: the second independent audit is done (Z12.19,
   Z12.20, audited twice); a reading by a person and an independent formal check of the statements against a second
   formalisation remain; the statements and the audits are public, the sources are not; (e) **the next family** (not examined
   here): which steps of Z12.21, of Z12.11 and of the start lemma use that b is exactly 2ℓ? The second referee of Z12.11 found
   by mutants that its proof needs v₂(b) = 1 and a large odd prime factor at least 5 (it fails at b = 12, 16, 20 and at ℓ = 3);
   2ℓ with ℓ ≡ 3 mod 5 is excluded for a reason (b ≡ 1 mod 5).
4. **The middle digits** (P13: H1 and its open parts). (O1), the pure lemma in the full range, is settled in writing (EX.18,
   contributed); the target is (O2) in full (arbitrary factors at Θ(L) band positions), then H1. First steps toward (O2): at
   most ηL/2 free positions (EX.19); a fixed fraction f < δ of free cube digits in the band [L + δL, 2L) with an arbitrary joint
   test (EX.20); the cube word ending at 2L, of width a < 6/11, uniform in total variation (EX.21); all contributed. H1 is no longer needed for existence at prime powers
   (Z12.7, Z12.8); it still carries the sharp constant of P15, and exact single-label resolution on
   the middle digits is the obstruction behind conjecture 4 and every listing question (2(g)): its value is now the listing
   side and the sharp constants, not existence at prime powers.
5. **Conjecture 12 in Lean, complete** (2(x)): the 11 remaining hypotheses of `F12S/conj12s/`. Each one proved is recorded on
   its own.
6. **Explicit thresholds** where the record has none or an astronomical one: conjecture 1 (at least 2^120000) and conjecture 3
   on the family 2^k; the tail law for the primes 613 < b < 3·10²³ (P2); the digit-sum theorems (2(f)); the tail law and
   Conjecture T in every large base (TL.6, TB.13: about exp(exp(10^1238))) and the tail law at 2q (TL.5: e^2760).
7. **A measured saving at base 64** (2(g), 4): a listing method that does the base-64 join in fewer pair tests than the
   plain join, by measurement. The asymptotic methods on record save nothing at any computable base (C4.2).
8. **(X)** (item 1; (b) and (Q) hold on paper by another route, C4.41, so (X) matters for the construction of C4.35
   itself; stated exactly in `W3/C4-AP.md` §1.1; the one missing half of C4.35's construction, at bases
   b = p·2^α·5^γ compatible with C4.36): for b = P₁P₂Q (pairwise coprime, P₁ ≥ 3), count the multiples
   x of one modulus Mx in [U/b, U), in one class mod b − 1, whose list D(x) of common leading digits of the squares and
   cubes of the ends of [xB, xB + B) is duplicate-free inside a prescribed set of b − 1 − 2s digits; wanted: at least
   2^(b^c) of them (or 2^(cb) with one prescribed set) at infinitely many b. With (Y0), proved on paper at those bases
   (C4.36) and in Lean on that unbounded family of bases from thresholds beyond any computation (C4.71: its `y0` takes every R prime to p with R² ≤ p^15, which covers these bases), it gives all-pass rectangles (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself. Current state:
   the first d < 4s/9 digits of each head are counted on paper at infinitely many bases with large p (C4.37: the shortened
   test D_d has the random-model proportion); open: the remaining digits up to s in each head (in the random model a
   survivor passes them with probability about e^(−0.047b)), any fixed small p, a prescribed E₀.
9. **A lower bound for V on family G** (unclaimed; a target of its own below A and B: (b) and (Q) no longer depend on it,
   C4.41 goes round it by a translate; a partial count, C4.40; C4.38, its selection step compiled in C4.39): for b = PQ with 10 | b, gcd(P, Q) = 1, 3 ≤ P ≤ b^(1/8−ε), s = b/10,
   V is the number of η < P^s whose low list E(Q^s·η) (the low s digits of y² and of y³, y = Q^s·η) is repetition-free and
   misses its own window W(Q^s·η) (digits 2s to 3s − 1 of y³). V ≥ b^(κs) for some κ > 0 gives all-pass rectangles at scale
   b^Ω(s), conditional on C4.37; in the terms of item 1 (b), sides ≥ 2^(cb) would follow from V ≥ b·2^((c+0.77)b) at infinitely
   many such b, which needs P > 2^7.7 (by referee B's computation of the factors); the converse holds only at scale b^Ω(s).
   Counted in part (C4.40, contributed, conditional on C4.36 at R ≤ p⁹): at p⁸ ≤ Q ≤ p⁹ many suffixes whose low list misses all
   but the top J = O(s/log p) positions of its own window; not a bound on V. Not known: no base of the family is computable; at the 20 small splits that resemble the family V is positive and the
   window exclusion is within a few per cent of the independence prediction. It decides nothing about conjecture 4 itself.

### Problems posed to the contributor (2026-12-21)

Posed on 2026-12-21 from the research agenda (`AGENDA/AGENDA-2026-12-21.md` §3; order = priority), P8 and P9 the same day
from `C6B/`, P10 to P12 on 2026-12-22 from round 2 of the agenda (`AGENDA/ROUND2-2026-12-22.md`), P13 and P14 on 2026-12-23 from the
readings of the outside proof of conjecture 3 (`Z3/`), P15 the same day from `EX/`, P16 and P17 on 2026-12-26 from the
conjecture-4 line (C4.19). Claim one as `claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P15.

- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in
  writing); the exact product for every 2q, q ≥ 5 prime (in writing); Conjecture T for every sufficiently large base
  (contributed, in writing, not effective).** TB.1 (ours, in writing) and TB.2 (contributed, pull request 158): for prime b the bound T_k(b) ≤
  (b − 2)·∏_{i=1}^{k−1}(b − 2i) and #{n ∈ I b : n nice} ≤ (b − 2)·∏_{i=1}^{L−1}(b − 2i) are proved in Lean on the pinned
  definitions; for every prime power b = p^a, T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i) in writing. TB.3 (ours; written,
  refereed once): for every base T_1(b) = b − ∏_{p^a∥b}(p^⌊a/2⌋ + 1), and T_k(b) ≤ 2.55·T_1(b)·∏_{1≤i<k}(b − 2i) for every
  b ≥ 7 and 2 ≤ k ≤ L (1.871 from b = 400; 7 ≤ b ≤ 400 by exact rational computation), so #nice ≤ b^L·e^(−c·b + 1.55) for every
  b ≥ 7 (asymptotically on the family 2^k superseded by the outside #nice ≤ 1.64·M; at every finite base and off the family these
  remain the bounds, Z12.3). *Conjecture T in every sufficiently large base (TB.13 with TL.6; contributed by Lumen, pull requests 162 and 164,
  each checked twice here; in writing, not in Lean):* T_{i+1}(b) ≤ (b − 2i)·T_i(b) at every level for every b ≥ b₀, b₀ not
  computed (about exp(exp(10^1238))); nothing at any computable base. *Open:* **Conjecture T:** T_{i+1}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and every i ≥ 1 (hence the exact product with
  first factor T_1(b)), with an explicit threshold and at every base below it; verified with no counterexample at i = 1 for every b ≤ 1450, at i = 2 for every b ≤ 200, and deeper at
  the bases of TB.3's table. *Proved for two families (TB.4, TB.5; written, each
  proof checked once, not in Lean):* for b = 2q and b = 2q² (q ≥ 5 prime) Conjecture T holds at the levels i = 1, 2, 3 and 4, so
  T_k(b) ≤ T₁(b)·∏_{1≤i<k}(b − 2i) for k ≤ 5 there. Level 1 for 2q² uses one finite exact count for 5 ≤ q ≤ 23; level 3 for 2q is a
  written proof for q ≥ 79 (refereed once) with exact counts for 5 ≤ q ≤ 73, recounted independently to q ≤ 199; level 3 for 2q²
  is a proof for q ≥ 13 written by the referee and checked once by the author, with exact counts at q = 5, 7, 11. *All levels up to about √(q/96), and the sharper
  thresholds (TB.6, TB.7, TB.8; written, each refereed once, not in Lean):* in the TB.8 referee's words, "For b = 2q with q prime,
  Conjecture T is proved at every level i ≤ ≈ √(q/96): at odd i ≥ 3 for every prime q ≥ 36i² − 18i and at even i ≥ 6 for
  q ≥ 96i² + 16i (a written proof with closed-form constants, uniform in i; refereed once), so T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i)
  whenever 96(k − 1)² + 16(k − 1) ≤ q." Sharper at the levels they cover: odd 3 ≤ i ≤ 17 for every prime q ≥ 12i² − 10i + 1 (TB.6),
  levels 6 and 8 for q ≥ 293 and q ≥ 521 (TB.7), so the product bound holds for every k ≤ 9 and every prime q ≥ 521; level 5 also
  for 7 ≤ q ≤ 37 (exact counts), at q = 41 to 67 (exact counts by one program, TB.10) and, by a referee bound not itself refereed,
  for q ≥ 149. *The product bound at every depth for 2q (TB.11; written, refereed once with the referee's own rigorous computation,
  not in Lean):* "T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for every prime q ≥ 47 and every k ≥ 1": by hand for q ≥ 1000, and two
  computed parts (the inequality (4.1) evaluated rigorously by the referee for the 154 primes 47 ≤ q ≤ 997, least margin 0.0319683…
  at q = 61, k = 7; the record's exact count at level 3 under the depths 4 and 5 for 47 ≤ q ≤ 73); and for every prime 5 ≤ q ≤ 61 (TB.12;
  written, refereed once, not in Lean): Proposition H with the exact integers of depth 4 per prime, counted by three programs, so the product
  bound holds at every depth for every prime q ≥ 5 (an upper bound; the two-sided count at b = 2q is proved for d ≤ 0.085·b at
  large b only, TL.1 to TL.3). The per-level form is computed by TB.11's Theorem 2 on explicit ranges (every level
  1 ≤ i ≤ 39009 at q = 100003, for example). *Open:* level 5 at the primes 71 ≤ q ≤ 139; the gaps below the thresholds at each level; the levels between about √(q/96) and q − 1
  (outside Theorem 2's computed ranges), of
  which, in the TB.9 referee's words, "at the top level i = q − 1 every node with more than b − 2i children lies at the residue
  3s ≡ −1, and level q − 1 follows from one inequality on the residual class R_{q−1}, which holds in the counts but is not proved"
  (margins 1,136, 1,006,528 and 55,569,024 at q = 7, 11, 13; TB.9); every level ≥ 5 for b = 2q²; every level of every other composite
  base that is not a prime power below the (unknown) threshold of TB.13, where the counts are the only evidence. Conjecture T is verified by exact counts at i = 1, 2, 3 for
  every b ≤ 200 and at i = 1, 2 for every b ≤ 600. Also open: the
  prime-power bound in Lean.
- **(P2) The tail law: answered for every sufficiently large base (contributed, not effective); explicit for primes and for
  b = 2q with ln b ≥ 2760.** *Every large base (TL.6; contributed by Lumen, pull request 162, checked twice here; in writing):*
  |T_d/M_d − 1| ≤ 13·⌈ln b⌉²·τ(b)²·c(b)/b for every d ≤ ⌊b/2⌋ and every b ≥ b₀, b₀ not computed (about exp(exp(10^1238))).
  *b = 2q (TL.5; contributed, pull request 160, checked twice here; in writing):* |T_d/M_d − 1| ≤ 14,000,000/b for every
  1 ≤ d ≤ q when ln b ≥ 2760. Section 3 of the outside proof of conjecture 3
  (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; written, checked by our referee, not in Lean;
  `Z3/REFEREE-P2.md`), with a one-line extension of ours, gives T_k(b) = bᵏ·(b)₂ₖ/b²ᵏ·(1 + O(b^(−1/2))) uniformly in 1 ≤ k ≤ ⌊b/2⌋
  for every prime power b ≥ b₀. *For primes (Z3.6; the referee's sentences):* "Tail-nice residues (an r mod b^((b−1)/2) whose
  square and cube end in b − 1 distinct digits; these are not nice numbers) exist for every prime 5 ≤ b ≤ 613, by computation
  (110 witnesses, each checked by two independent programs). For every prime b ≥ 3·10²³ a written proof (refereed once, not in
  Lean), which makes every constant explicit along the architecture of Section 3 of the outside proof of conjecture 3, gives
  |T_k(b)/(b^k(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶ for all 1 ≤ k ≤ (b − 1)/2 and hence a tail-nice residue; the primes 613 < b < 3·10²³
  remain open." *Open:* those primes; explicit thresholds elsewhere (for prime powers that are not primes the outside constants give
  ln b₀ in the thousands; for other bases TL.6 gives none).
- **(P3) Both ends: answered asymptotically elsewhere** (read once here, not refereed): leading inventories in every base
  (paper §2), both ends and the whole exterior for prime powers (§§4, 8). Open: finite b, the first overlap layers at
  finite b. The problem as posed: the same for the leading digits (state the carry convention), and for k + k′ ≤ L the number of
  n ∈ I_b whose 2(k + k′) end letters are distinct: N_b·exp(b·G(2(k + k′)/b) + o(b)). Then the first overlap layers,
  k + k′ = L + o with o fixed, at finite b (the record has small overlaps only through `E3`, b ≥ 2^100).
- **(P4) Single labels: two-sided for up to b^(1/3−δ) labels prescribed once; (TBA) proved.** For a set J of labels and
  prescribed multiplicities, the number of roots in which each label of J occurs as prescribed, against the multinomial model.
  *State:* for labels prescribed once (SL.4; written, refereed once, repairs confirmed by the referee, not in Lean): for every
  δ ∈ (0, 1/3) and b ≥ b₅(δ) (effective) with b mod 5 ≠ 1, every J with |J| ≤ b^(1/3−δ) has
  |#E(J, 1_J)/(#I_b·P_b(1_J)) − 1| ≤ 7b^(−δ/2), and the averaged top-band statement (TBA) holds with C_A = 6 for b ≥ b_A(δ). It
  rests on the record's refereed lemmas (line E's, checked once; SL.1–SL.3's) and two audited Lean statements; no open
  hypothesis. The lower bound for prescribed multiplicities, #E(J, m) ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for M ≤ b^(1/3−δ), is SL.1's;
  for bounded multiplicities ≥ 2 the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b (SL.1). *Open:* the same two-sided count for
  b^(1/3−δ) < |J| ≤ b^(1/2−δ) (the narrowest open statement of `W3/P4-TBA.md` §6; the exponent 1/3 comes from three losses of the
  method, each with a named repair, none done); multiplicities ≥ 2 beyond SL.1 (the edge moment bound (BM)). Its use as a ladder to
  conjectures 1 and 2 is gone (they are settled elsewhere, Z12.3); nothing moves for conjecture 4. Files: `W2/P4-SINGLE-LABELS.md`, `W2/P4T-TOP-BAND.md`, `W2/P4T2-BAND-JOINT.md`, `W3/P4-TBA.md`.
- **(P5) Withdrawn.** It asked for a member of the family of `C6A/PROOF.md` §1 with D(n) ≥ (13/15 − o(1))·b and a
  matching upper bound. The table it rested on was a model's output and was wrong off the canonical member: no
  member attains 13/15. The corrected question (three-lane members: ideal packing 0.90, disjoint exterior families) is
  answered here for odd k (C6B.1, C6B.2, `C6B/`); Lean for it and the even exponents are P8 and P9.
- **(P6) No further congruence.** For every admissible b and every root class C of A_b (n ≡ r mod b − 1): an integer weighting
  w of the labels for which Σ_{digits of n², n³} w(d) is constant modulo some M on C is of the form α + β·d with (b − 1)β ≡ 0.
  *State: done from base 12 on* (BX.10, in the referee's sentence): "for every admissible base b ≥ 12 and every root class, the
  digit histogram of n², n³ carries no congruence beyond the digit sum mod b − 1." Evidence: exact computation for 12 ≤ b ≤ 100
  (BX.6); certificates verified by a second, independent program for 101 ≤ b ≤ 809 (BX.10), 810 ≤ b ≤ 3,201 (BX.9, with the
  written, refereed Proposition 5(a′) from 1,322) and 3,202 ≤ b ≤ 7,021 (BX.8); a written proof for b ≥ 7,022 (BX.7, refereed
  once, not in Lean); nothing of it in Lean. P6 fails on root classes for every admissible b < 12 with A_b ≠ ∅ (b = 2, 4, 8, 9,
  10: the classes have fewer than b members). Open around it: a Lean proof.
- **(P7) Conjecture 1, rigidity sharp** (conjecture 1 itself is proved elsewhere, Z12.2; this item is about rigidity, untouched). In Lean: C1.2 with the cutoffs L − 1 and 2L − 2 for every b ≥ 15 with 5 ∤ b
  (written by the referees of pull request 148, not formalised), and the list of bases where one more digit fails.
- **(P8) Designed roots in Lean.** Theorems A1 and A2 of `C6B/` (C6B.1, C6B.2: for odd k, explicit roots in base 2^k with
  D(n) ≥ 9b/10 − 311·b^(2/3), and with at least 4b/5 − 281·b^(2/3) distinct exterior digits) in Lean, on the existing
  packages `F6A/` and `F6X/` (the lane calculus of `C6A/` is there for the bound 3b/4). *Done:* the two theorems in Lean,
  with the pinned D(n) of `F6A/conj6a/Check.lean`.
- **(P9) Designed roots, even exponents.** The statements of C6B.1 and C6B.2 for even k. *Proved (C6B.4; written, refereed
  once):* for k ≡ 0 (mod 4) both are void (I_b = ∅); for k ≡ 2 (mod 4), 3 | p forces the block slopes of a non-drifting block
  to be congruent mod 3, so C6B's members (slopes (−1, 0, 1), (1, −4, 3)) do not exist in the skeleton u = 1 − Xˢ, and in
  three-lane full-reset members with gcd(m/3, p) = 1 and |e₀ − e₂| < 3sm the two outer thirds cannot both have slope ±1.
  *Open:* any positive construction for even k; for even k nothing positive is proved. A substitute member (slopes
  (−2, 1, 1)) has exact digit formulas at k = 14, 18, 22 (two programs) and 26 (one), D = 0.817466·b at k = 26 for the code's
  T-rule; a proof needs the parameter, extents, count and sweep lemmas listed in `W2/P9-EVEN.md` §5.
- **(P10) The remainder of W.1.** An exact per-word counter for two affine forms in 2^(O(k))·poly(log H) per block (exact counts
  of one prescribed word on Θ(b) upper-middle positions), or a reduction showing that it encodes the product sum of W.2
  (`WALL/THEOREM-1.md`, `WALL/THEOREM-3.md`).
- **(P11) Designed roots, the ceiling.** *Proved (C6B.3; the referee's sentence):* "On one slice of the two-breakpoint
  skeleton (C6B's three-lane members: q = 3, γ = 6, odd k, any block slopes and phases) a written proof, refereed once and not
  in Lean, gives D(n) ≤ 9b/10 + O((1 + |ℓ₀|)b/m + m²), so the ceiling 9/10 holds there whenever m → ∞, m²/b → 0 and ℓ₀/m → 0,
  and Theorem A2 is sharp to O(b^(2/3))." *Open:* the ceiling for the rest of the two-breakpoint family (other q, γ, j₀,
  larger or opposite-sign steps), and any cap below 1 for every reset geometry whose lanes have length ≤ p^(1/2−ε); the
  hull-and-density bookkeeping of that proof provably gives no cap below 1 at one other point of the family's model (outer
  lane steps 3s/2; Proposition 2 of `W2/P11-CEILING.md`), so the column shapes are needed. Known for macroscopic lanes: W.3.
- **(P12) The moment barrier, its open part.** *Proved (MB.2; written, exact-LP checked, refereed once), the referee's
  sentences:* "degree < 4 label-symmetric count statistics cannot push the pandigital mass below (b − 1)/(2b) or
  (b² − b + 2)/(2b²) (exact values, so at least 3/8 and tending to 1/2), at degree < 5 the exact value is (2b² − b + 2)/(b²(b + 2))
  (b even) or 2(b − 1)/(b(b + 1)) (b odd) for b ≥ 16 and b = 10, 12, 14, and at the corollary degree 2⌊(b − 1)/5⌋ the mass is at
  least e^(−0.7473b − 2 ln b − 2.89)." So M(b, 4) stays above a constant (MB.2, Theorem A). *Open:* "the true exponent at that
  degree, which lies between 0.312 and 0.747 by proof and about 0.19–0.22 at b = 30, 40 by floating-point LP (an extrapolation
  suggests about 0.33, not evidence of the constant), and the whole question with the real constraints (leading digits, digit
  sum, two words, block laws)"; Lean for MB.1 and MB.2 (`MB/`, `W2/P12-MOMENT.md`).
- **(P13) Existence of a nice number past conjecture 3: settled on 2^k and on every admissible prime power; open for every
  base that is not a prime power.** *Settled elsewhere (Z12.2, Z12.3):* a nice number in
  every large base b = 2^k (k ≥ 3, 4 ∤ k), at 0.44 to 1.64 of the model count, in Lean, audited here; and, ours on top of it
  (Z12.4; Lean, audited), #nice(b) = (1 + O(b^(−1/9)))·M_b on that family. *Settled here (Z12.7, Z12.8; Lean, audited twice, each time with a
  second kernel):* the outside proof generalised: every sufficiently large prime-power base b = P^a (any prime P) with
  b mod 4 ≠ 3, b mod 5 ≠ 1 has a nice number, and at least 11/25 of the main term many. In both the threshold is not a number (at least
  2^120000) and no nice number is exhibited (for 4 | k there is nothing to prove: I_b = ∅). The outside proof proves neither
  H1 nor (Δ-H1_K); H1 and the line below are untouched as statements and are no longer the route to existence at these prime
  powers. *Open:* (i) every admissible base that is not a prime power, first b = 2q
  (at b = 2ℓ, ℓ ≢ 3 mod 5, every large base has a nice number as a Lean theorem with two named hypotheses (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read the paper parts; no effective threshold, Z12.22; its hypotheses are the common-character form of the sparse comparison, Z12.13, proved on paper at the consumer's budget, Z12.21 (proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean), and the weighted transfer, Z12.11 (proved on paper, refereed twice, not in Lean) (the proof's own form is false there; the route through the package's rows is blocked by a worst-case digit statement, Z12.14); every other step is replaced on paper or needs nothing, Z12.9 to Z12.12; at large admissible bases all of whose whole
  prime-power components are at least a constant, existence is a theorem in Lean, audited twice, Z12.19, Z12.20 (a whole component below the constant stays open, except at b = 2ℓ, ℓ ≢ 3 mod 5, where Z12.22 reaches it in Lean from two hypotheses that are proved on paper only (AI referees)); first targets in
  high-value item 3; at b = 2q (q prime) the weak
  tail law holds at every depth 1 ≤ d ≤ q, saturation included, when ln b ≥ 2,760 (|T_d/M_d − 1| ≤ 14,000,000/b, TL.5,
  contributed; earlier ranges TL.2, TL.3; the exact one-step law of the tree: TL.4), and for every sufficiently large 2q by
  TL.6; existence at 2q is not touched by a tail law); (ii) an explicit threshold (the proof's is at least 2^120000; also for
  Z12.4's rate); (iii) the count at these prime powers (the analogue of Z12.4); an explicit second nice number (none can be
  written down in the range the proofs cover). What follows is our line as it stood. *Target:* a nice number in every large admissible prime-power
  base, at the model rate. *Checked (one prover, one independent referee; EX.3):* a conditional theorem: if H1 below
  holds, then for every sufficiently large admissible prime power b, #nice ≥ (1 − o(1))·(b − 1)·b!/b^b·|A_b|, the uniform
  model's count. It also uses the permutation phase lemma (two independent readers, EX.2) and written statements of the
  outside proof of conjecture 3 (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`): §17 (3), (5) and the proofs of (4), (6), read line by line
  here; §§8 and 10, and every estimate of §§2–7 on which they depend, read line by line here, one reader per item (EX.4, EX.9; one repair of substance in §10, R1, which the paper's own method supplies, the others expository); §§9, 11–16 and §17 beyond the quoted statements unread; none is in Lean for prime powers. The route
  was proposed by an outside model (AG.3). *Open:* **H1 (Lemma F′, product form):** there is b₀ such that for every admissible prime power b ≥ b₀ (b mod 5 ≠ 1, b mod 4 ≠ 3; L = ⌈b/5⌉): if φ_j (j over the digit positions of n² and n³) are functions [b] → ℂ with |φ_j| ≤ 1, and a set 𝒥 of cube positions L + i with .01L ≤ i < .99L has |𝒥| ≥ c*L and F(φ_j) ≤ η_b for j ∈ 𝒥, then |E_(n∈A_b) ∏_j φ_j(digit_j(n², n³))| ≤ e^(−Kb); here c* = 5·10⁻¹⁸, η_b = (log b)^(−1/4), F(φ) = sup_(β∈ℝ) |mean_(d<b) φ(d)e(βd)|, and any fixed K > 2.3322 suffices (EX.7, Proposition K; `EX/CONDITIONAL.md` states K > 1 + 2.2·ln 2 ≈ 2.53 and uses K = 3). Its
  quadratic special case and first statement is Lemma Q (EX.1): let τ > 0 and K > 0 be fixed; for every set S of at least
  τL middle indices in [.01L, .99L], units c_i mod b (i ∈ S) and digit factors of modulus ≤ 1 at all other positions,
  |E_(n∈A_b) ∏_(i∈S) e(c_i·d_(L+i)(n³)²/b)·∏ f_j(digit_j)| ≤ e^(−Kb) for b ≥ b₀(τ, K). H1 cannot be proved by the outside
  paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance. Methods (EX.5): ℓ¹ methods cannot reach H1 as stated (arbitrary bounded factors at the other positions, a positive proportion of flat positions): a single-digit function of flatness F has Fourier ℓ¹ mass ≥ 1/F, and quadratic phases have exactly √b; the pure case (all other factors equal to 1) is proved below half the band by an ℓ¹ method (EX.6) and in the full range,
  with a power saving, by differencing first (EX.18, contributed). The sup-norm method along squares is the one published method of the right kind; it breaks for cubes at a named step (after two
  van der Corput steps the cube window is longer than n, and the alternating sum over four shifted cubes is 6rs′n + const, not
  constant). Also open: second readers for §§2–8 and 10; effective thresholds. *Kill criteria:* a Fourier-flat product over the cube's middle digits whose
  root average is far above the model's at some base (H1 false); or a proof that every reduction to linear windows
  retains a Gowers cube of dimension ≥ 3. Files: `EX/`, `ADVISOR/2026-12-23-exist.md`.
  - *Proved toward it (EX.18; contributed; written, read three times; not in Lean):* pure Lemma Q for cubes in the full range:
    for every fixed τ ∈ (0, 1] there are η(τ) > 0 and b₀(τ) (neither evaluated) such that for every admissible b ≥ b₀, every
    S ⊆ [0, L) with |S| ≥ τL and all units c_j, the average over A_b (and over each class modulo b − 1) is at most N^(−η), so (O1)
    is settled in writing; asymptotic, nothing at any computable base. *(EX.19; contributed; written, read twice):* a twisted
    version with arbitrary single-digit factors at at most ηL/2 further positions, η undetermined. *(EX.20; contributed; written,
    read twice; conditional as EX.19):* a fixed fraction f < δ of free cube digits in the band [L + δL, 2L), with an arbitrary
    joint test of the free word and an exterior weight. *(EX.21; contributed; written, read twice):* total variation N^(−η) for
    the cube word at [2L − aL, 2L), a < 6/11, jointly with a square word around L and the low digits of n; H1's conclusion when
    the flat positions lie inside that word. *(EX.6; ours; written,
    refereed once):* pure Lemma Q for cubes, |E_(A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b)| ≤ e^(−Kb)
    for every S ⊆ [0, L) with 2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and all units c_i, for b ≥ b₀(ε, K); also with arbitrary
    factors at the lowest and top positions, trivial gaps and fewer than (Δ/2 − ε)L heavy band factors. b₀ is astronomically
    large (about 10^150 for K = 3, |S| ≤ L/4, from the written chain).
  - *Open, exactly:* (O2) is open. What is still missing after EX.19, EX.20 and EX.21: free factors on the digits of n²; free
    positions below δL, or more than a fraction δ of them in the band; a wide cube word that does not end at 2L; and factors at
    all other positions at once (H1 itself). Also: explicit η and thresholds for EX.18 to EX.21; any of them in Lean.
  - *Numerical adversary (EX.17, computed, refereed once), the referee's sentences:* "at bases 3 to 9 and D ≤ 2, no window digit family
    was found whose comparison error |avg(𝓑 − 𝓓)| fails to decrease as L grows at fixed (b, D); the worst families either sit on the
    bottom or top window digit and track the non-uniform digit marginals of cubes there (decaying like b^(−μ/3), checked exactly), or
    look like random functions at the sampling floor. No computable case is in the regime of (CT_K), so the data neither support nor
    refute it." H1 stays open and the line stays parked.
  - *The open statement behind H1, parked (EX.15, EX.16; written, each refereed once):* H1 follows from (Δ-H1_K), equivalently (MS_K)
    (up to immaterial losses), and from the bilinear statement E^π θ ≤ ε^Δ/ρ, which is sufficient with no loss. In the EX.16
    referee's words: "with the four corners carrying the same function the twice-differenced average is exactly a sum of squares
    (Schatten 4-norms of b^D × b^D digit rectangles of n), so the narrowest open statement (Δ-H1) is an upper bound on a mean square,
    and it follows from a bound of order e^(−4Kb) on the average best correlation of the digit function along n with rank-one test
    functions on those rectangles; positivity itself only gives the opposite (lower) bound. Every route to (Δ-H1), identical corners
    or not, proves a single-copy bound along cubes of the kind still open in `Q-CUBES.md` (O1/O2), so the identity of the corners can
    matter only for the precision, and the proved obstructions all reduce to digit functions that are identically 1 along the actual
    cubes." Three provers stop at this statement; the line is parked there, and its next step is a consultation of an outside model
    in January 2027. Nothing unconditional about existence follows.
  - *Narrowest open statement (EX.15, written, refereed once), the referee's sentences:* "H1 follows, through two van der Corput
    steps and a block version of the common-translate bound, from a statement (Δ-H1) about the twice-differenced average over n in
    I_b alone, for unimodular digit functions on the cube window [L − O(b/log b), 2L + O(b/log b)) with one flat block of o(b)
    positions, at precision e^(−4Kb)/(512 b⁴); its flatness-free core is that resampling o(b) consecutive digits of the base point
    does not change that average. Proved obstructions: the comparison fails for window functions that are not digit products, for
    indicators of a block of L consecutive digits, and for an arbitrary bounded weight in place of the square digits; its version
    with four independent corner functions, which is what the moment method gives, already implies a weighted single-copy bound
    along cubes of the kind still open in `Q-CUBES.md` (O1/O2)." (Δ-H1) is sufficient for H1; that it follows from H1 is not
    shown. Nothing unconditional about existence follows.
  - *The two-sided question for cubes (EX.14), the referee's sentences:* "after two van der Corput steps the average of the cube
    box over a common translate is bounded by the Fourier sup of one block of one corner, with every other factor arbitrary, so
    H1 follows from a comparison (CT) between the box and its common translate that involves no flatness; (CT) is open, and it
    is false for window functions that are not digit products. Proved on the way: products with at most about L/8 heavy
    factors in the cube window [L − O(b/log b), 2L + O(b/log b)) and one block of flat factors have average at most e^(−Kb),
    with arbitrary factors at all square positions and all other cube positions; this covers some terms of the conditional
    existence theorem but not most of them, so nothing unconditional about existence follows." (The non-product statement is
    proved by the author after the referee's pass, not re-checked.)
  - *Route 3 for cubes (EX.10; written, refereed once):* after two van der Corput steps the twisted box is a box norm on
    linear boxes, and what remains is a box-local Lemma Q against arbitrary rank-one twists (it implies Lemma Q's estimate
    there; the converse is not shown); the first lemma proposed for this route is false for windows longer than n.
  - *The model problem for squares (EX.8, EX.12; written, refereed once):* the quadratic lemma for squares is proved with free
    factors on one side (above position L + O(b/log b), or below 4L/3), and, in the referee's words for EX.12, "for large
    primes b, products of digit factors of n² over n in I_b or A_b are at most e^(−Kb) whenever (4K + o(1))b/ln b positions
    carrying quadratic phases e(c·d²/b) lie in [L + εL, 1.2L − O(Kb/ln b)), with arbitrary factors of modulus ≤ 1 at all
    other positions": a first two-sided case, from a base-explicit form of the Mauduit–Rivat double van der Corput bound on
    windows of length at most about L/5; nothing for cubes. Open: S in [1.2L, 2L − εL) with both sides free, and the four-fold
    window lemma on longer windows: for absolute C, c > 0 and ω(b) → ∞, the
    Fejér-weighted four-fold window average of a unimodular digit product F on ℤ/b^w over 1 ≤ r < b^ρ, 1 ≤ |s| < b^σ (slices
    r = 0, s = 0 excluded; σ ≤ L − 1, L − ρ − κ ≥ ω(b)·b/ln b) is at most b^C·max over cyclic intervals J of length b^κ of
    Σ_(h∈J)|F̂(h)|² + b^(−cL) (`EX/Q-SQUARES.md` §5; proved for ρ, σ, κ ≤ L/25, EX.12); that it gives the two-sided case is a
    judgement.
  - *Relative single-digit decoupling is false on A_b,* even for a flat factor (discrepancy ≥ b^(−1/2)/2; EX.6): a proof of
    H1 has to give absolute bounds.
  - *A small-base test (EX.13; computation, refereed in two passes), the referee's sentence:* "on all of A_29 and on samples of
    A_37, A_53, with one to three middle quadratic digit phases, the best products of single-digit factors found are the
    relation-(R) twists e(a·d/(b − 1)) plus the null overfit. They stay below H1's in-model ceiling ∏ F(φ_i), with a margin of at
    least 5 % at b = 29 and 2 % at b = 37, 53, and further families (a common real frequency, separate frequencies on square and
    cube, characters mod b; tried at b = 29, 37) gave nothing more. This is no evidence about H1 where it has content (c\*L flat
    positions, saving e^(−Kb), b → ∞), and the margin is a statement about the twist family only, not a bound on all products."
  - *Intermediate targets (EX.7; written, refereed once):* Route T, a bound at relative precision e^(−κL), κ > 0.0896, on the
    comparison error of the full middle product (a function of the middle histogram), and Lemma Q_D (Lemma Q with a mask
    1_E at each i ∈ S). Chain: H1 (K > 2.3322) + §17 ⇒ pointwise T ⇒ integrated T; integrated T + H2 + H3 ⇒ existence at the
    model rate; pointwise T ⇒ Q_full; Lemma Q_D (K > 2.055) ⇒ Q_full; Q_full ⇒ nothing shown; S(ε) + H2 + H3 ⇒ existence
    without H1.
- **(P14) Coverage on the conjecture-3 family up to the model optimum.** For large admissible prime powers, Pr(X ∩ Y,
  D(n) ≥ θb) ≥ e^(−0.85b) for θ as large as possible; the uniform model allows every θ < 0.9687 (0.9748 at rate 0.867). *The
  literal threshold θ > 0.9492 is met:* the outside companion's construction with its own constants gives every θ < 0.9492133,
  and re-chosen constants every θ < 0.9492494874 (0.9509494078 at rate 0.867), conditional on the outside paper and companion
  as read (Z3.5, T1): a gain of at most about 4·10⁻⁵, which meets the letter of the problem and not its intent. *Open (the
  intent):* coverage toward 0.9687 needs an open statement: EC(λ̄), the end comparison (the paper's §10 (2e), (3e)) for end
  windows of total length λ̄L, λ̄ ∈ (1/3, 1), which with injective ends gives 0.9520910 at λ̄ = 0.4 and 0.9550801 at 0.5 and
  saturates at 0.9555150 (Z3.5, T2); beyond that the ends must collide, and under SC(J), the sparse comparison with a
  non-product interior test, or EC for every λ̄ < 1, general-ends constructions should reach 0.968702 (a judgement; five
  pieces missing). *Kill criterion:* route (2), a mean-value argument that uses only the ℓ² norm of the four-corner
  coefficients, cannot pass windows of L/6 (proved); route (3), the occupancy large deviation in the projected core, stops
  unless SC(J) (both parts) is proved; the projection step is not the obstruction (proved); where the route stops is a
  judgement for centred memberships (`W2/P14-COVERAGE.md`).
- **(P15) The exterior with repeated labels (conjecture 1 beyond H1): superseded.** Conjecture 1 is proved unconditionally
  elsewhere, on exactly the family where it is posed, in Lean, audited here (Z12.2, Z12.3); our constant (676/625 + o(1))·M₁ for Q₁
  is sharper than the outside 0.41·m(m − 1)·M = 1.64·M₁ and stays conditional. *Proved (C1.4, C1.5; written, not
  in Lean), the second referee's sentences:* "Assuming the open estimate H1, a lemma H2 of this program, and statements of the
  outside paper on conjecture 3 (zeolite311/Nice3-proof @ 389b0ab, Sections 2–8 and 10, used within their stated scope, each
  read line by line once by this program, not machine-checked), the paper's own transfer argument, run with the counts of one
  or two prescribed doubled labels carried as a state, shows that exteriors with one or two repeated labels occur at the model
  rate up to a factor 1 + o(1), and with Theorem P15 this gives conjecture 1 for all sufficiently large b in
  {2^k : k ≥ 3, 4 ∤ k}, in the form Q₁ ≤ (676/625 + o(1))·M₁, with an ineffective threshold. This pattern argument has been
  checked by two referees at the depth of a step-by-step correspondence with the paper, and H1 is open, so conjecture 1 remains
  open" (written before the outside proof). *What remains:* for the sharper constant, H1 (P13). A Lean formalisation of the pattern argument (Theorem J^R and the §8 chain of
  `EX/P16-EXT.md`) would raise its standing beyond the two referees' readings; it would not change the dependence on H1.
  Files: `EX/P15-EXTERIOR.md`, `EX/P16-EXT.md` and their referee reports.
- **(P16) The size bound at e = 1 at bases with three or more distinct prime factors: answered** (contributed, C4.25 and C4.26):
  for |Y| ≥ 2 and s ≥ 8 with constant 1000, free of the number of prime factors (C4.25, b ≥ 210; C4.23 below); for s ≤ 7 with constant 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30) and 10000 at s = 1 (C4.33; 1000 at bases with condition (A) of
  C4.27, and 1000 in Lean when |X| ≤ 100H or |Y| ≥ 11H, C4.28) (conjecture 4, 2(g); definitions: `W3/C4-Q.md` §1, `W3/C4-M8.md`, `W3/C4-M16.md`).
- **(P17) The size bound at e = 1 for short blocks: answered** (contributed, C4.23 and C4.26): for |Y| ≥ 2, constant 1000 at every b ≤ 209
  and every block length (C4.23), so at every pinned base; beyond 209, 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30) and 10000 at s = 1 (C4.31, C4.33), and 1000 at bases with condition (A) of C4.27.
  What stays: Lean for the sizes C4.28 does not cover (high-value item 2).
- **(a) Conjecture 12: settled; left are Lean ((u), (x)–(x5)) and a reading by a person ((v)).**
- **(b) Conjecture 6, constructive form: done in Lean.** The pinned `Niceness.conj6constructive` is proved in Lean,
  unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`, audited; C6R.4). What a reader must know: the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, the same at head
  `2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of
  stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from
  the proof); for k ≥ 36 it is the explicit audited program (`F6R/`); C = 5191, exponent 3. It is checked by the Lean
  kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it
  counts as resolved there is his decision.
  With the existence form (`Niceness.conj6`), both pinned statements of conjecture 6 are proved in Lean. Worth
  doing, open and unclaimed: an explicit program for k < 36 (for example a proof that the greedy step of the `C6T/`
  design succeeds for every k, `C6T/NOTES.md` §4–§5); a human reading of the Lean proofs; Lean for the written
  existence constants θ < 0.7793 (contributed, `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`) or 0.95 in
  admissible prime powers (outside work).
- **(e) Conjecture 5.** The bases below 20: done in writing (contributed, C5.7, `contrib/lumen/c5-small/`). Open: Lean for
  2 ≤ b < 20 (Lean has every b ≥ 20, `F5C/conj5c/`, 2026-12-15; writing has every b ≥ 2: `PUSH24/V2/` from 216, the
  contributed `contrib/lumen/c5-interior/` from 20 and `contrib/lumen/c5-small/` from 2). The proof for b ≥ 2 is a
  different construction (a long repunit denominator), so its formalisation is a separate, larger job, not a change
  of `F5C/conj5c/`. Also open: an explicit k-nice number; any bound on K_b. The estimate `MinorArcBound` (`PUSH24/V/knice/KNice5/TheoremR.lean`) as an open
  question in itself.
- **(f) Digit-sum theorems and middle digits.** Lower base thresholds (below 2^28, 2^166, 2^848 for degrees 2, 3,
  4: `LEANC/digitsum-exact/`, `PUSH24/T/digitsum-low/`). Lean for the central limit theorem for the number of
  distinct digits (`PUSH24/CLT/`, written proof, checked twice). Its rate b^(−1/4) up to logarithms is proved (contributed, CLT.2). Open: the optimal rate, a local limit theorem, Lean
  for either central limit theorem.
- **(g) Conjecture 4 open; conjectures 1 and 2 settled elsewhere (Z12.2).** The judgement that conjectures 1, 2 and 4 stand behind one
  obstruction, exact single-label resolution on the middle digits (`AGENDA/AGENDA-2026-12-21.md` §§0–1, the map), was wrong for
  conjecture 1 and the literal conjecture 2 (they needed only a count at fixed relative accuracy, which was provable) and stands for
  conjecture 4 and every listing question (Z12.3). Conjecture 3 is proved in Lean elsewhere
  for b = 2ᵏ (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; audited here) and in writing for admissible prime powers. Read `DEAD-ENDS.md` §1 first. What is wanted are statements about actual roots or actual lists: results about
  methods in a model, and conditional ones, map the obstruction well enough already.
  - 1: proved elsewhere (Z12.2). C1.2 (rigidity) is untouched. The two rungs this item named (one pair-balanced root in every
    large base 2ᵏ; the ratio of two adjacent single-label counts) are settled elsewhere for large family bases: nice roots are
    pair-balanced, and 0.067·m(m − 1) ≤ Q₁/Q₀ ≤ 0.932·m(m − 1) (Z12.3, from the two-sided bounds). Rigidity in Lean: P7.
  - 2: disproved as posed elsewhere (`not_conj2`, Z12.2). Our assessment C2.1 is untouched except that R4's existence clause is met. Reopening condition R1 reads: an exact evaluation for about b simultaneous digit
    tests; C2.2 gives exact joint counts for a fixed number k of tests (δ ≤ 2^(−k)), and at base 64 nothing is saved
    from 7 tests on; W.1 gives them for up to √b tests in the upper positions, asymptotically (nothing at reachable bases). Dense lists with a shortened window: C4.2, asymptotic only (no saving at any computable base).
  - 3: proved in Lean elsewhere for b = 2ᵏ (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; audited here, `Z3/AUDIT-LEAN.md`) and in writing for every
    admissible prime power at the model rate; the exterior clause alone holds at the model rate, two-sided (paper §8 (1)).
    Left here: Lean for odd prime powers, for the constant 1 − o(1) and for the companion's two theorems; an explicit
    threshold; nice numbers themselves: settled elsewhere for the family and here for every large admissible prime power (Z12.7, Z12.8; P13).
  - 4: Hopcroft-hard for arbitrary lists; under the Orthogonal Vectors conjecture its relative with one fixed forbidden
    set has no M^(2−δ) algorithm (C4.1), so an algorithm must use the forced digits or the lists' structure. On dense lists
    with a shortened window an asymptotic M^(2−δ) algorithm exists (C4.2, δ = 1/16 and 1/40), with no saving at any
    computable base and far dearer than the present join at base 64. On the pinned statement (C4.3, C4.4; written, each refereed
    once; neither a proof nor a refutation): the join test is four conditions; a per-suffix window query WQ at cost
    |A|^(1−δ₀) + output would give the pinned bound on every input with M ≥ b²·4^b (the inputs with b^(k′/δ) < M < b²·4^b stay
    uncovered); no reduction from Orthogonal Vectors was found there, the window clause is where it fails, and replication reaches only
    a bounded dimension (one is on paper through C4.44 §9 at full window width: C4.55, ours, conditional, read here only;
    conjecture 4 stays open). *Open:* WQ in its per-query form (as quantified it fails under the Orthogonal Vectors
    conjecture, C4.24; restricted to what Theorem K's proof issues, in amortised form it is the pinned bound on dense inputs,
    C4.32) and SMK_≥ (C4.32, between conjecture 4 and the dense bound). *On paper* (C4.41, contributed; in Lean only finite steps and twenty-two
    steps of C4.36's sections 2 to 7 and the count of §1, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71, and thirty-one entries on C4.37, C4.72 to C4.102, four conditional steps of the assembly of C4.41 §5, C4.103 to C4.106, and seventeen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.123, the start at depth one and a tree of fixed depth among them), statement (Q) holds for every c < 1: there are infinitely many bases b with valid lists X, Y
    of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses` (`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`).
    (Q) contradicts nothing by itself (the pinned bound pays for the output); (Q_S) was assessed and its line closed
    as a route to the conjecture (C4.22).
    On separated families (C4.5; written, each report refereed once) the join test is single-entry conditions plus one
    disjointness, and (Q) inside one family is equivalent to (Q_S): many prefixes of one progression with D(x) duplicate-free
    inside a digit set Z, many suffixes with E(y) duplicate-free, the window avoiding E(y), and E(y) ∪ window avoiding Z; open
    (the model predicts large rectangles only from about b ≈ 3,000 [J]; the rectangles of C4.41 and the matrix of C4.42 are on
    one translated progression, x ≡ p^s·h mod p^(2s) with one shift h, which is not a separated family: there the window
    depends on the shift; on family G at scale b^Ω(s), (Q_S) is the lower bound for V, item 9). Proposition E plus the pinned statement contradict the
    Orthogonal Vectors conjecture (Theorem I); of its samplers, PRE is on paper with fixed public data on family G (C4.43,
    contributed, conditional); with random public data the full window is reached on paper for one fixed pair on a deeper
    suffix family (C4.55, ours, read three times here, conditional), and with it C4.44 §9's reduction applies to the pinned
    join, so Theorem I's conclusion is reached on paper without Proposition E (conjecture 4 stays open); Proposition E is ruled out on separated families under two modelling assumptions
    [J], which only explicit digits forced by the divisibility, window control outside separated families, a refutation of
    assumption (A), or rectangles containing a carry ((T′_carry), equivalently (M)) would evade (the last no longer: (M) holds at every pinned
    parameter, see below); every rectangle with the
    translated congruence and both sides at least 2 obeys the size bound (C4.6, C4.7), and at e = 0 every rectangle on which
    the window is a function of the suffix alone obeys it at every prime-power base (C4.8, Theorem MP). (M): for every b ≥ 7
    and an absolute C, ν(Y)·|Y| ≤ C·b^(s+e/3) for every set Y of suffixes with |Y| ≥ 2 whose maximising class contains a carry,
    ν(Y) being the largest number of valid x sharing one window tuple on Y. At e = 0, (M) holds at every base (C4.10: |X||Y| < 2|Y| + 93.4·b^s for every
    such rectangle; written, refereed once, the chain audited once). At e = 1, (M), the statement (MF) (an absolute C with |X||Y| ≤ C·b^(s+1/3) for every (W*) rectangle with
    |X|, |Y| ≥ 2, whatever the fibres of x ↦ x³ mod b) and with it (F0) hold at every base and every block length (C4.23,
    C4.25, C4.26, contributed; written, each checked twice or three times; not in Lean): C = 1000 at 2 ≤ b ≤ 209 and at
    b ≥ 210 with s ≥ 2 (C4.29, C4.30 for 2 ≤ s ≤ 7), hence at every pinned parameter; at b ≥ 210 with s = 1 it is 10000 at
    every base (C4.31, C4.33), 1000 holds there at every base with condition (A) of C4.27, and
    in Lean at every base when |X| ≤ 100H or |Y| ≥ 11H, H = b^(1/6)·√B (C4.28; no condition on |Y| there; at |Y| = 1 with
    |X| > 100H the bound fails). The earlier partial results are superseded as size bounds and stay as tools: inside one fibre at
    prime bases and for fibres of units at prime-power bases with s ≥ 2 (C4.9 to C4.11, Theorem CL′); two columns have at
    most 30·b^s prefixes at prime bases with s ≥ 2 (C4.14, C4.15); rectangles with a tight cluster of prefixes (C4.16) or a
    large prefix set (C4.17); above explicit thresholds at prime bases (C4.19) and at bases with at most two distinct prime
    factors (C4.20); every base for s ≥ 8 with a factor in the number of primes (C4.21, contributed). Open on this side: the
    bound in Lean for |X| > 100H, 2 ≤ |Y| < 11H; and, no longer needed for the size bound, (NF′): every
    triple of valid prefixes meeting two fibres has at most c·b^(1/3) common columns, c absolute (in doubt: 8 at p = 31,
    exhaustive, and at least 24 at p = 613, so c ≥ 2.83; neither proved nor refuted). None of this is a statement about the
    actual lists. A bound for the common columns of two prefixes at difference d, of the shape (d/b)^(1/3)·B^(1/3) + √(bB/d), is proved at every base
    (C4.18; its constants are 16 to 80 times the exact maxima at the tested small sets). Any constant in (MF) is at least 0.46027 (C4.13: an explicit family at b = 21 and further composite
    bases). Also open: a derivation of a second family on the columns (B/9)·{1, 3, 5, 7}, and a size-restricted form (MC′)
    of the statement that large rectangles meeting two fibres have all their columns in (B/t)ℤ with t bounded. The carry-resolution statement (K) of the prefix side is not yet a precise statement.
    (`W3/C4-Q.md`, `W3/C4-QE.md`, `W3/C4-QT.md`, `W3/C4-QW.md`, `W3/C4-QX.md`, `W3/C4-M3.md`, `W3/C4-M4.md`, `W3/C4-M5.md`, `W3/C4-M6.md`, `W3/C4-M7.md`, `W3/C4-M7-AUDIT.md`, `W3/C4-M8.md`, `W3/C4-M9.md`, `W3/C4-M10.md`, `W3/C4-M11.md`, `W3/C4-M12.md`, `W3/C4-M13.md`, `W3/C4-M14.md`, `W3/C4-M15.md`, `W3/C4-M16.md`, `W3/C4-M17.md`; contributed: `contrib/lumen/short-windows/`, `uniform-columns/`, `short-periods/`, `query-barrier/`, `effective-strip/`.)
- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); for
  admissible prime powers θ = 0.95 at e^(−0.867b)·|A_b| (outside work, written, existence only). Explicit roots on
  b = 2ᵏ: θ → 5/6 for the family of `C6A/PROOF.md` (its Theorem 7.1), and for odd k ≥ 21 at
  least 9b/10 − 311·b^(2/3) distinct digits (C6B.1; written, checked twice; not in Lean). Remaining:
  an explicit threshold for the contributed constants, any of them in Lean, constants above 0.6405 from an explicit
  base such as 2^100, and a written, human-readable account of the equidistribution argument that exists in Lean
  (`PUSH24/E/edge/`; θ above 0.64053 needs it when the prescribed part of the root is longer than the free part). The
  designed roots in Lean and for even k: P8, P9.
- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2) are
  covered in every large base b ≢ 1 (mod 5) asymptotically (C10.2), with explicit thresholds 2^192 / 2^256 / 2^2048
  conditional on C10.5's argument re-run (C10.6). The written cutoff is k = 125 (C10.5, exact for that argument; C10.3's
  §2 in Lean, C10.4). Open: the Lean theorem's own cutoff; a written cutoff below 125, which needs a new argument.
- **(j) Conjecture 12 in Lean, beyond C12.24.** Done here: every b ≥ 10^5,592,406 + 1 (`F12C/`, `EXPERIMENTS.md` C12.24).
  Open and unclaimed: (1) a Lean statement and proof of the contributed deficit theorem C12.19 (D ≤ (1 − 10^(−700,000))·b
  for b − 1 ≥ 10^8,000,000; `contrib/lumen/c12-density/`), which the Lean proof does not give; (2) a lower Lean
  threshold: by the auditor's observation the exact limit of this proof is about 10^5,050,445 (`F12C/conj12c/AUDIT.md`);
  anything below needs a new idea.
- **(n) Lean for Theorem U** (`PUSH24/XII14/`; it rests on Theorem C of `PUSH24/XII5/`).
- **(o) A numerical test of Theorem C of `PUSH24/XII5/` in its case r > 1**, which is vacuous in all data so far and has
  never been tested; Theorem U rests on it.
- **(p) An all-digit exact run of one base inside Theorem U's range** (m ≈ 5·10⁷ or above; about 10¹² steps); the
  readings tested the classes and samples only.
- **(q) A Lean formalisation of Theorem S** (`PUSH24/XII15/PROOF.md`, C12.42: the classification of long ends uniform in
  the factorisation of b − 1; written, checked twice).
- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/`. In Lean: Lemmas 1–3, Proposition 4 and its two tests,
  integer form (C12.52, contributed, statements audited by one referee). Open: the rational reading of the integer
  statements, Corollary 5, Propositions 6, 7, §§4–8.
- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs). In Lean today: every
  b ≥ 10^5,592,406 + 1 (C12.24), local lemmas, and the assembly `F12S/conj12s/` (`conj12_of_remaining20`: Dan's statement
  from 11 named hypotheses; integrated and audited, F12S.23, a second kernel on the whole tree; not a Lean proof of
  conjecture 12). What remains is to
  discharge the 11 hypotheses, items (x)–(x5). Unclaimed.
- **(v) A reading of the proof of conjecture 12 by a person.** Unclaimed.
- **(x) The 11 remaining hypotheses of `F12S/conj12s/` (`Remaining20`):** `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_64`,
  `c12_65o`, `c12_67`, `c12_68`, `c12_35`. Of the 20 of `Remaining11`, `c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`,
  `c12_39`, `c12_40`, `c12_41` are proved in the package and `c12_63i` derived (F12S.16, F12S.19, F12S.23). By the designers' grouping (an assessment,
  `F12S/DESIGN-ROUND5.md` §2.4, `F12S/DESIGN-ROUND4.md` Part 1): 10 written (in Round 5's ranking: C12.62, C12.69, C12.64,
  C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34) and 10 containing computations a kernel cannot replay
  (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35,
  C12.40; C12.40 and C12.41 have since been proved in Lean and integrated, F12S.23); what is trusted in place of those computations is listed in `F12S/DESIGN-ROUND4.md` Part 1. Five rows are
  derived in Lean from six of these hypotheses (C12.79, C12.80, C12.82, C12.83; F12S.12, F12S.14). Open to contributions.
- **(x1) Lean, layer F: the projection framework of XII15** (Lemmas A–H: exponential sums of the labels, Fejér/tent
  kernels, the address/arc tests) as Lean theorems with explicit constants. Unclaimed. (`F12S/DESIGN-ROUND4.md` Part 1, the
  designer's assessment: "several days of legs, and unknown".)
- **(x2) Lean, layer I: certified interval evaluation** of the sinc/π ledgers (hundreds to tens of thousands of rows).
  Unclaimed.
- **(x3) The written hypotheses** (10 in `Remaining11`; three of them remain hypotheses: `c12_64`, `c12_67`, `c12_68`) need (x1) and (x2) (`F12S/DESIGN-ROUND5.md` §2.4: each more than eight legs away;
  ranks 4 to 10 need a certified evaluator). Unclaimed.
- **(x4) Three leads of the round-5 design** (`F12S/DESIGN-ROUND5.md` §3.3; open, unclaimed): L1, an engine for many small
  walls (its targets `c12_45r`, `c12_46r` and `c12_38` are derived from six other hypotheses, C12.82, C12.83,
  F12S.14); L2, `c12_55f` at the shape 2^i (the field is not used by the package); L3, walls for the table of
  C12.68 (at least 15 legs).
- **(x5) A certified evaluator for the ledgers** (layer I): its requirement list is `F12S/DESIGN-ROUND5.md` Part 4 (π, sin,
  sinc and roots at rational arguments with outward rounding; sums of up to 8,192 terms with tails; block maxima; rows
  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). A feasibility study
  (F12S.13, `F12S/DESIGN-LAYER-I.md`) found it possible: a checker on natural numbers with soundness proved once, rows by
  `decide +kernel`, standard axioms; five real C12.62 rows proved (25–29 s, about 8.4 GB each); kernel time per ledger
  extrapolated; the evaluator alone discharges no hypothesis. No pilot is planned here; open to contributions.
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
  is 8–20× slower; a second program for 10⁶ < b ≤ 1.6·10⁷ (C12.81, `PUSH24/XII6/run2/`) agrees with the first run on a
  1 % sample of 121,712 bases. Remaining: the full range above 10⁵ by a second program; `PUSH24/XII6/bridge.c` alone
  covers the rest.
- **(c) Lean formalisations of written theorems that cite nothing.** First Theorem M2 (conjecture 12, the main slow
  family in every base; `PUSH24/XII2/PROOF2.md`).
- **(d) A replay of the Lean packages through an independent kernel**: done for the main theorem of every package cited
  in `RESULTS.md` (CMP.1: nanoda, three standard axioms; the full constructive form of conjecture 6 only through its
  reduction theorem). Wanted: `leanprover/comparator` itself against the pinned statement files.
- **(e) Re-verification of published witnesses and certificates by separate code.** Done here for every published
  conjecture 6 witness up to k = 27 and the three lower bounds (`REVERIFY/2026-12-15-conj6-witnesses.md`). Remaining:
  k = 29, 30 (C6A members, beyond the memory of that run), a second code path at k = 25–27, and the witnesses and
  certificates of the other conjectures. Conjectures 8 and 9 (`REVERIFY/2026-12-15-conj8-9-recount.md`): done, by
  separate code, conjecture 8 at bases 24 and 26 in full and at base 30 by a 1 % sample; conjecture 9's count in
  full (CUBE.3, 2026-12-18, all equal). Open: conjecture 8 at base 30 beyond 1 %.

## How to claim

Open an issue titled `claim: <item>`. Issues are read at least once a day. This file is updated here; propose
changes to it in an issue or in a pull request's description.
