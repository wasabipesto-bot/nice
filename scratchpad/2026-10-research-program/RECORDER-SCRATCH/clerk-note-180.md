# Clerk note 180 (2026-12-30, after round 179): the second audit of Z12.19 and Z12.20 is in (level "audited twice", three corrections of wording); pull requests 286 and 288 checked (entries C4.78, C4.79); of step (3) of target B the sum over one frequency shell and over the dyadic shells up to a cutoff are in Lean

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. This round has two parts that do not depend on each other: **Part I** (no new entry: a
second audit) and **Part II** (two new entries). Sources (read them whole before writing): for Part I
`Z12/AUDIT-FAM2.md` (302 lines) and the entries Z12.19, Z12.20, Z12.7, Z12.8 (the last two for the form the log used
when their second audit came in); for Part II `contrib-checks/pr286/CHECK-A.md` (213 lines), `CHECK-B.md` (249);
`contrib-checks/pr288/CHECK-A.md` (168), `CHECK-B.md` (198);
`contrib-checks/compile-2026-12-30d/REPORT.md` (166 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2026-12-30d.md`; the contributions
`contrib/lumen/shell-energy/`, `contrib/lumen/dyadic-energy/` in the public working copy (read only); the entries
C4.37, C4.41, C4.75, C4.77; `contrib/lumen/paired-heads/TRANSFER.md` §§1 to 2.3 (C4.37's text, display (2)). The
findings are posted on the two pull requests (2026-12-30). Where this note and a report differ, follow the report
and say so in your hand-back. Round 179 (C4.74 to C4.77) is published; the public repository is at `24ce9ed5`;
`PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the coordinator at 20:17 UTC on 2026-12-30: read them fresh.

**What is new in kind.** (1) **Z12.19 and Z12.20 are audited twice.** A second agent that took no part in the work
or in the first audit rebuilt all 522 modules from empty in one pass, ran a second kernel on one export of all the
roots, and compared the statements; verdict as the first: accepted with reservations; every result of the first
audit reproduced; no difference of substance; one finding on wording (G1) and two fine points, corrected in place
in this round. Nothing about the theorems changes: proofs read by nobody; K, B and M are not numbers. (2) **Step
(3) of target B, the transfer estimate of C4.37, advances by two pieces**, analytic statements with no nice-number
predicate in them: C4.78, the mean square of §2.3 summed over ONE shell of frequencies (the one-frequency bounds of
C4.77 summed, the exceptional frequencies counted by C4.75), and C4.79, the sum over the dyadic shells up to an
inclusive cutoff, which with the cutoff 2D bounds the LEFT side of display (2) of C4.37 by a finite expression.
**Limits that must stand beside every sentence on them:** (a) each statement holds under displayed finite
hypotheses (`Grid`, 24Kw ≤ 1 resp. 24Lw ≤ 1); deriving those from the record's parameters for large b is written
in the notes and in the reports and is NOT in Lean; (b) **display (2) itself is NOT in Lean**: its right side, the
saving in the base, needs that derivation, the substitution of the parameters and the exponent arithmetic, all
written, none in Lean; the finite part of it is claimed (issue 289); (1) and (5) of C4.37 and every threshold are NOT in Lean; (c) C4.78 is "given C4.75 and
C4.77" and C4.79 is "given C4.78" wherever a dependence is stated; (d) no bound has content at a reachable size
(the bound of C4.78 is below the trivial 12K² only for R above about 4.2·10^13; the computed masses sit about
eight orders of magnitude below the bounds); (e) the transfer estimate is NOT in Lean, nor Theorem TZ, (X), (b),
(Q). Conjecture 4 is OPEN and nothing here bears on it.

**After this round.** Claimed: issue 289 (the saving that display (2) of C4.37 requires, from the finite bound of
C4.79 at rounded partition and frequency scales, under explicit finite inequalities, in Lean; acknowledged by the
coordinator at 20:38 UTC on 2026-12-30; open). Under check: nothing. In work here: nothing.

## Part I. The second audit of Z12.19 and Z12.20 (no new entry: a change of level, with corrections of wording)

- **Source**: `Z12/AUDIT-FAM2.md` (302 lines; one label of its last section reworded by the coordinator, said so
  under its title; do not edit it), evidence `Z12/audit-fam2/` (45 files). The auditor took no part in the work or
  in the first audit and did not open the first audit's check files, scripts or outputs. Read the report whole
  before you write.
- **Verdict** (its first line): ACCEPTED WITH RESERVATIONS for commit `984c6ba` (tree `ecea8c00`): the 23 target
  theorems compile from that commit built afresh in ONE pass on Mathlib alone with Lean 4.36.0 (522 modules, 0
  failures, no `sorry`); axioms the three standard ones; `every_large_base_const` and `nice_multiples` print
  exactly as claimed; the plain types are closed over unchanged statement-file definitions and `mainTerm` only;
  `Nice 10 69` and `¬ Nice 10 68` compile by `decide`; the `_of_sites` closures assume no prime power; the
  `assembly` of `cutoff`/`progression` is discharged by proved helpers; second kernel (nanoda) on one export of all
  28 roots: "Checked 61106 declarations with no errors"; 15 added `set_option` lines, limits only; K, B and M are
  not numbers. Every result of the first audit reproduced; no difference of substance.
- **Level words from now on, for Z12.19 and Z12.20, everywhere**: "a theorem in Lean, audited twice, each time by
  an agent of this program that took no part in the work (the second took no part in the first audit either),
  accepted with reservations both times; proofs read by nobody; K, B and M not numbers". In short places: "audited
  twice". Never: proved beyond a machine check, read by a person, an explicit threshold, a base in reach.
- **`EXPERIMENTS.md`** (a log: dated pointers allowed), entries Z12.20 and Z12.19, in the form the log used for
  Z12.7 and Z12.8 when their second audit came in (look there first): the level words of each header in place
  ("audited once …" becomes "audited twice …"), and at the end of each entry's body ONE dated bullet
  "2026-12-30, second audit" with: the report and evidence paths; the build (all 522 modules from empty in one
  pass, where the first audit built 513 and then the nine of the increment on top); the second kernel (one export
  of 28 roots, 61,106 declarations, against 60,951 and 60,904 of the first audit's two exports: a larger union, a
  finding about neither audit); the three checks the first audit did not make (order and completeness of the
  build list: 522 distinct lines, 796 project import edges, 0 violations; every added `set_option` with its scope
  and the declaration it governs; `Nice 10 69` and `¬ Nice 10 68` by `decide`); its own membership examples (54,
  none of the first audit's numbers; the infinite family 20^k in FWide, F16 and F40); the eight differences of its
  section "Against the first audit", in one sentence each; what it did not cover (its section "Not covered by this
  audit", word for word in substance: proofs not read, Mathlib not rebuilt, `leanchecker --fresh` not run, B ≥
  2^120000 not traced, no explicit infinite F3 family, type closures compared at source level).
- **Corrections of wording that the audit asks for (its section G and difference 2), each made in place where the
  sentence stands, with a dated pointer in the log entry**:
  1. **Finding G1.** Z12.20 states "every multiple of M is ≡ 0 mod 20", "M = 20·(N+1)·(K!)^K" and "no witness can
     be read off". These are true of the proofs (read by both auditors), NOT contained in the printed statements.
     Mark them so in Z12.20 ("read from the proofs, not part of the statements"), and wherever a public file
     repeats one of them (search `PUBLIC/OPEN.md`, `PUBLIC/README.md`, `PUBLIC/RESULTS.md`).
  2. **The fine point on b = 2ℓ.** "A whole component below K" is the exact complement for the unknown K; b = 2ℓ
     (and every b with v₂(b) = 1) falls there only if K > 2, and the statement neither asserts nor excludes K ≤ 2.
     Z12.20 says "unless K ≤ 2"; `PUBLIC/OPEN.md` (its item 3(d2), in both places it stands: the target text and
     the numbered item) and `PUBLIC/RESULTS.md` ("b = 2ℓ and every b with v₂(b) = 1 included") do not: add the
     clause in place ("unless K ≤ 2, which the statement neither asserts nor excludes").
  3. **"14 more of ours" is 13.** The first audit's record itemises the 27 definitions added at its first commit
     as 6 + 3 + 14 + 5; there are 13 "more of ours"; the total 27 is right. If Z12.19 or Z12.20 repeats the 14,
     correct it with a dated pointer; `Z12/AUDIT-FAM.md` itself is not edited.
- **`PUBLIC/OPEN.md`** (read it fresh: the coordinator edited it at 20:17 UTC on 2026-12-30): the stamp; 1(e): the
  sentence "In work here: a second independent audit of the Lean theorems of Z12.19 and Z12.20 (…)" goes; in its
  place "In work here: nothing." (Part II of this note decides the rest of 1(e).) Every "audited once" that refers
  to Z12.19 or Z12.20 becomes "audited twice" (the lines that begin "Z12.8; audited twice); why the same proof
  stops …", "are at least a constant K has a nice number, a theorem in Lean audited once (Z12.19, Z12.20)" and
  "… existence is a theorem in Lean, audited once, Z12.19, Z12.20"; search for others). Item 3(d4) ("a reading by
  a person or an …"): if it names a second audit as something still to do, make it true in place: the second
  audit is done; a reading by a person and an independent formal check of the statements against a second
  formalisation remain. Correction 2 above. Nothing else of section 3.
- **`PUBLIC/README.md`**: the conjecture-1 section, where Z12.19 and Z12.20 are described: "audited once" becomes
  "audited twice" (clauses only); row 1 of the 12-line table only if it states the audit count; 12/12 after.
- **`PUBLIC/RESULTS.md`** (the one write-up; current state only), the bullet "Beyond prime powers": "audited once
  by an AI agent that took no part in the work (a fresh build of 513 modules …): accepted with reservations"
  becomes: audited twice, each time by an AI agent that took no part in the work (the first: a fresh build of 513
  modules and then the nine of the increment, nanoda "Checked 60951 declarations with no errors" and 60904; the
  second, which took no part in the first: all 522 modules built afresh in one pass, nanoda "Checked 61106
  declarations with no errors" on one export of all the roots); accepted with reservations both times. Correction
  2. The link `[Z12/AUDIT-FAM2.md](Z12/AUDIT-FAM2.md)` after the first audit's link. Nothing else.
- **`PUBLIC/publish.py`**: after the line with `("Z12/AUDIT-FAM.md", "Z12/AUDIT-FAM.md"), ("Z12/audit-fam",
  "Z12/audit-fam"),` a comment line of its own, `# Z12.19, Z12.20 (the second audit's report and its evidence
  folder; one list of names is left out for its size)`, and then on the next line `("Z12/AUDIT-FAM2.md",
  "Z12/AUDIT-FAM2.md"), ("Z12/audit-fam2", "Z12/audit-fam2"),`; in the tuple of excluded paths, a comment line of
  its own (`# the second audit's list of declaration names (925 KB; the report does not cite it)`) and then
  `"Z12/audit-fam2/eventeo-logs/projnames.tsv",`. Check with the dry run that the 44 other files of the folder and
  the report arrive and that this one does not.
- **Must not state**: that the proofs were read; that the audits rebuilt Mathlib; a number for K, B or M; that
  b = 2ℓ is excluded outright (see correction 2); that conjecture 1 is proved for all bases (it is proved
  elsewhere for the conjecture's own family; these theorems are ours, beyond it, for the bases they name).

## Part II. Pull requests 286 and 288 (two new entries, C4.79 above C4.78 above C4.77)

## Entry C4.78 (above C4.77): Conjecture 4, the mean square of C4.37 §2.3 summed over one frequency shell in Lean: for integers K, m ≥ 1 and R, N, w > 0 with mw = 1/4, Nw ≥ 2, R ≤ N and 24Kw ≤ 1, for any set S of integer pairs with K ≤ max(|u|, |v|) < 2K and any shift, Σ_i P_i Σ_S |S_i(u, v)|² ≤ (32448 + 194688·H_m)·K/(w²R) + 6912·K^(8/3)/(wR²) + 61406100·π²·K/(wR^(2/3)). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 286 (`contrib/lumen/shell-energy/`: NOTES.md, four Lean modules `SEShell`, `SECombine`,
  `SEFactors`, `SEBound`, two scripts), merged `07cf9d3e` on 2026-12-30, for claim 285 (target B step (3)); checks
  `contrib-checks/pr286/CHECK-A.md` (213 lines), `CHECK-B.md` (249) (files `A/`, `B/`);
  compile `contrib-checks/compile-2026-12-30d/REPORT.md`. 32 public theorems, namespace `Lumen.ShellEnergy`, all on
  the three standard axioms; no `sorry`. It imports `FIMode` of C4.77 and `VSCount` of C4.75 (imported, not
  copied; same hashes as compiled before).
- **Statement** (the compile report's section on 286, "In ordinary mathematics"; R is the record's R_*, β = R/N,
  H_m = Σ_{n=1}^{m} 1/n; Lean's D here is the real cube root of K and Q that of R, NOT the record's cutoff D):
  `height`, `band`, `exceptional`, `mass`, `Grid`, `Data`, `rate`, `clipped`, `shell_cast`, `exception_iff`,
  `exceptional_card`, `band_card`, `split_bound`, `three_counts`, `shell_mass`, `data_of_short`, `short_shell`,
  `clipped_bound`, as printed there, with every hypothesis as printed.
- **What it replaces**: in C4.37 §2.3, the sum of the one-frequency bounds over ONE shell of frequencies, with the
  count of §2.2 for the exceptional ones: the three terms of the record for one shell, every constant explicit,
  for any subset of the shell and for the shell cut at an inclusive height.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, given C4.75 (`shell_bound`) and C4.77 (`mode_off`, `mode_cubic`) (A, by
  reading and re-derivation; B, holding on every case computed); no error, no gap, no counterexample, no
  hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the set**:
  `band K` is the shell closed below and open above, all signs, the axes and v = 0 included; `shell_cast` equals
  C4.77's `Shell`; `band_card` 12K² − 4K exactly and 12K² used; `clipped` empty for L < K, a partial shell for
  K ≤ L < 2K − 1, the whole band from L = 2K − 1 on. (ii) **the hinge, `exception_iff`**: `exceptional D β` is
  the conjunction (a vertex in the closed [1/4, 1]) and (the closed resonance condition with radius
  2·min(β, 1/D)), whose negation is the premise of C4.77's `mode_off`, and it equals C4.75's `Resonant` with that
  statement's R set to D; v = 0 is not exceptional (Lean's total division makes the resonance clause true there,
  the vertex clause false) and goes to `mode_off`; the same signed quotient βu²/(3v) in all three; both vertex
  endpoints closed, ≤ in (3), both sides of β = K^(−1/3). **No frequency of the shell falls between the
  definitions**: A's exact enumeration (2,370,984 pair evaluations, K ≤ 40, ten values of β: 0 uncovered, 0
  counted twice, 0 where `Resonant` and `exceptional` differ; 1,250 equalities at the radius, 8,556 vertex
  endpoints, 14,832 pairs with v = 0) and B's independent coding of the three sets (1,157 cases: every K
  from 1 to 60 at 19 values of β and K = 125, 216, 343, 512; 38,077,016 band pairs, 5,435,672 of them exceptional,
  0 between the definitions; 79,358 pairs with v = 0, 46,010 with the vertex at exactly 1/4 or 1, 9,734 ties at
  the radius; β below K^(−1/3) in 690 cases, equal in 10, above in 457). (iii)
  **`split_bound`, `three_counts`**: the two finite sums exchanged with P_i unchanged; B = C4.77's `baseCost`; the
  two T² terms those of `mode_off` and of `mode_cubic` with a = 1/(QD); the counts 12K², 12K², 525π²D⁵. (iv) **the
  constants**, each exact: 32448 = 12·2704, 194688 = 12·16224, 6912 = 12·36·16 with K²D² = K·D⁵, 61406100 =
  525·36·57² with D⁵/(QD)² = K/Q², and RK·(1/(QD))³ = 1. (v) **`data_of_short`**: from `Grid` and 24Kw ≤ 1 alone
  every hypothesis of C4.75's `shell_bound` and of C4.77's `Scales`, `mode_off` and `mode_cubic` (A lists them one
  by one with the line that gives each); it uses the redundancy that the second report on C4.77 noted. (vi) **the
  record's parameters** (in writing, not in Lean): R_* ≤ N and 24Kw ≤ 1 for every K ≤ 2D hold for large b, with
  the sentences of the record each report names. (vii) **size**: the bound is below the trivial 12K² only for R
  above about 4.2·10^13 (at the best w), and for larger R at larger K: **no content at a reachable size**; the
  computed masses sit about eight orders of magnitude below the bound (A: largest ratio 9.6·10^−9 on 54 cases at
  60 digits; B: 404 sets on 37 grids with K ≤ 8 at 60 digits, empty and clipped sets among them, mass ≤
  `split_bound` ≤ `three_counts` = K·rate every time, largest ratios 2.0·10^−8 to K·rate and 1.1·10^−6 to
  `split_bound`). (viii) **mutants** of the exceptional set that leave frequencies uncovered or
  miscounted (the vertex interval open, (3) strict, the radius δ in place of 2δ, the vertex sign flipped, which
  also miscounts); 24Kw ≤ 1 or R ≤ N dropped breaks `Data`, `Scales` and β ≤ 1; lowered coefficients, weights by
  each piece's own count and a lowered 12K² cannot fail the final bound at any size reached and are reported as
  room: from B's report (its table). (ix) **against the recorded text** (neither an error): explicit constants, H_m in place of 1 +
  log(1/w); wider (any integer K ≥ 1, any subset, any real shift); the off term is charged to every
  non-exceptional frequency and not only to those with a vertex (the same order). (x) **the contributed
  controls** reproduced number by number by both (48,000 pairs, 420, 240, 8, 3; 4,800 modes, 455,704, 200, 40).
  (xi) **all rules of claim 285 met** (both). (xii) **dependence**: from C4.77 `mode_off`, `mode_cubic` and
  definitions; from C4.75 `Resonant`, `shell_bound`, `box_size`; C4.72 to C4.74 and C4.76 only through these;
  without C4.75 the three-term bound falls and `split_bound` stands; without C4.77 `split_bound` and all after it
  fall. (xiii) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: the sum over the dyadic scales as part of THIS entry (that is C4.79); (1), (2), (5); that
  the parameter conditions are in Lean; that the bound has content at a reachable size; the transfer estimate; a
  threshold; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them (B: a 1-second sleep in the call
  that started its M4 run, short runs on ivory; its two large outputs stay on the M4 with excerpts here).
- **One word**: line 134 of B's report uses the word "refuted" of a lowered count of the band (a mutant), not of
  conjecture 4. The report stays as written; do not carry that word into the log or into any public file.

## Entry C4.79 (above C4.78): Conjecture 4, the sum over the dyadic frequency shells of C4.37 §2.3 in Lean: under the same grid conditions and 24Lw ≤ 1, for any set of integer pairs with 0 < max(|u|, |v|) ≤ L, the weighted mean square is at most 2L·[(32448 + 194688·H_m)/(w²R) + 6912·L^(5/3)/(wR²) + 61406100·π²/(wR^(2/3))], and H_m ≤ 1 + ⌊log₂ m⌋; with L = 2D this bounds the left side of display (2) by a finite expression. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 288 (`contrib/lumen/dyadic-energy/`: NOTES.md, three Lean modules `DEPartition`,
  `DESum`, `DEBound`, two scripts), merged `5534db8b` on 2026-12-30, for claim 287 (target B step (3)); checks
  `contrib-checks/pr288/CHECK-A.md` (168 lines), `CHECK-B.md` (198) (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-30d/REPORT.md`. 27 public theorems, namespace `Lumen.DyadicEnergy`, all on the
  three standard axioms; no `sorry`. It imports `SEBound` of C4.78 (imported, not copied).
- **Statement** (the compile report's section on 288, "In ordinary mathematics"; d(0) = 0, d(n) = 1 + ⌊log₂ n⌋):
  `depth`, `frequencies`, `piece`, `upper`, `position`, `piece_full`, `cover`, `disjoint`, `partition`,
  `mass_clipped`, `piece_bound`, `band_sum`, `band_sum_le`, `dyadic_sum`, `subset_sum`, `full_sum`,
  `harmonic_log`, `log_bound`, `twice_cutoff`, as printed there, with every hypothesis as printed.
- **What it replaces**: in C4.37 §2.3 the words "sum geometrically" over the dyadic K up to the cutoff, and the
  comparison of the harmonic factor with a logarithm; with L = 2D the quantity bounded is the left side of
  display (2). **The right side of (2), the saving in the base, is NOT given.**
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, given C4.78 (`short_shell`) (A, by reading and re-derivation; B, holding on every
  case computed); no error, no gap, no counterexample.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the
  partition**: `frequencies L` is the closed max-norm square of radius L without the origin, all signs and both
  axes; a pair of height h lies in exactly one band 2^j, j = ⌊log₂ h⌋ < d(L); coverage and disjointness for any
  subset; the piece of the full set is the band cut at the inclusive height L; no band at L = 0; at L = 2^k the
  top band holds only height L (8L pairs); enumerated against the punctured square by both (A: L up to 40 and
  around 64 and 128; B: every L up to 300). (ii) **`piece_bound`**: each band is charged at its own K = 2^j ≤ L,
  so 24Kw ≤ 1 follows from 24Lw ≤ 1; `short_shell` of C4.78 with exactly its hypotheses; the monotonicity of the
  rate costs a constant in the middle term only (A: at most about 5.35, about 10.7 with 2L); **the last shell is
  charged at its own scale, never at 2L**. (iii) **`band_sum`, `band_sum_le`**: Σ_{j<d(L)} 2^j = 2^(d(L)) − 1 ≤
  2L − 1 for L ≥ 1, equality exactly at the powers of two; 0 at L = 0; **no factor that counts the scales**.
  (iv) **`harmonic_log`**: H_(2^j − 1) ≤ j by blocks, H_m ≤ d(m), equality only at m = 0 and 1; the order of the
  record's 1 + log(1/w). (v) **`twice_cutoff` against display (2)** (both): the same set of frequencies
  (max-norm, the cutoff 2D inclusive, the origin excluded), the same weights and means, the same phase, no extra
  normalising factor; Lean's D is the record's D; the shift any real (wider than the record's); A evaluated (2)
  directly from the record's definitions on 12 small shifted grids and found it equal to the sum over the clipped
  shells; B computed the left side of (2) directly on 39 shifted grids at 70 digits (26 with unequal
  weights) and found it equal to the sum of the shell sums within 1.5·10^−66. (vi) **what of (2) is not given**, four
  steps written in the record and not in Lean (A): the derivation of `Grid` and 48Dw ≤ 1 from the record's
  parameters; the substitution of those parameters into `upper`; the exponent arithmetic (A recomputed the three
  exponents, each below −20γ); the absorption of d(m) and of the constants into the margin. (vii) **orders**: with
  L = 2D the bound has the record's three orders "with K replaced by 2D", log(1/w) replaced by d(m); only
  constants are lost. (viii) **size**: the bound is below the trivial one only for R_* above about 10^14: no
  content at a reachable size; the computed masses sit about eight orders of magnitude below the bounds (B: take the largest
  ratios from its section on the end statements). (ix) **mutants** and
  where each fails, from B's report. (x) **against the recorded text** (neither an error): the top shell clipped
  at the cutoff (exact, where the record bounds a larger set); explicit constants in place of "sum geometrically",
  log(1/w), Nw ≫ 1; the shift range wider; narrower in that the right side of (2) is not given; notation only:
  Lean's m is the number of intervals, and the D inside the rate is a cube root, not the record's D. (xi) **the
  contributed controls** reproduced exactly by both (30 cutoffs, 1,058,024 frequency occurrences, 39 grids, 26
  with unequal weights, 117 selections, 2,540,432 sample-mode pairs). (xii) **all rules of claim 287 met** (both).
  (xiii) **dependence**: of C4.78 only `short_shell` in substance (and definitions and small lemmas); nothing of
  C4.72 to C4.77 except through it; without C4.78 the partition, the geometric sum and the harmonic bound stand
  and `piece_bound`, `dyadic_sum`, `subset_sum`, `full_sum`, `log_bound`, `twice_cutoff` fall. (xiv) not checked
  by either: the Lean proofs beyond their statements.
- **Must not state**: display (2) itself or its saving (the finite part is claimed, issue 289); the derivation of the hypotheses from the record's
  parameters; the exponent arithmetic or any threshold in the base; (1), (5); the transfer estimate; that the
  bound has content at a reachable size; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Dated pointers for Part II (the log allows them), one sentence each, dated 2026-12-30

- At **C4.77**: its `mode_off` and `mode_cubic` are summed over one shell of frequencies in C4.78, whose
  `data_of_short` uses the redundancy among the scale conditions that the second report on C4.77 noted.
- At **C4.75**: its `shell_bound` counts the exceptional frequencies of C4.78 (with its R set to the cube root of
  K), through the equivalence `exception_iff`.
- At **C4.37**: of its §2.3 the sum over one shell of frequencies (C4.78) and over the dyadic shells up to an
  inclusive cutoff (C4.79) are in Lean, so that the left side of its display (2) is bounded by a finite expression
  under displayed finite hypotheses; the right side of (2) (the derivation of the hypotheses from the record's
  parameters, the substitution and the exponent arithmetic; its finite part is claimed, issue 289), (1), (5) and
  the thresholds are not in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2 and the estimates of
  its §2.3 up to the sum over the dyadic shells are in Lean (C4.72 to C4.79); the estimate itself is not.

## Other public files for Part II (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at 20:17 UTC on 2026-12-30: read it fresh): the stamp; **1(e)**
  begins "Claimed: issue 289 (the saving that display (2) of C4.37 requires, from the finite bound of C4.79 at
  rounded partition and frequency scales, under explicit finite inequalities, in Lean; part of step (3) of target
  B). Under check: nothing. In work here: nothing." (the sentence "Under check, merged and
  not yet refereed or recorded: … `contrib-checks/ASSIGNMENTS-2026-12-30d.md`." goes; the audit sentence goes, by
  Part I); "Pull requests 46 to 288 are checked and recorded"; "every claim up to issue 287 was delivered and is
  closed" stays. The list of contributed results gets two bullets in the form of the last ones (C4.78:
  `contrib/lumen/shell-energy/`; C4.79: `contrib/lumen/dyadic-energy/`), each with its dependence ("given C4.75
  and C4.77"; "given C4.78"), "no content at a reachable size" and "conjecture 4 is decided by nothing here"; in
  the C4.77 bullet the words "(delivered in pull request 286, under check)" become "(that is C4.78)".
  **Target B, in place** (its length as now, at most three lines more): "six entries on C4.37 §2 (C4.72 to C4.77)"
  becomes "eight entries on C4.37 §2 (C4.72 to C4.79)" in every place the count stands (target B, item 1 of the
  numbered list, the two long sentences on (Q), and wherever else you find it; the twenty-two steps of C4.36 are
  unchanged). "Left, in order", step (3), in place of the present text from "and the weighted sum over the
  intervals at one frequency (C4.77), each under displayed finite hypotheses;" to "and its thresholds;": … the
  weighted sum over the intervals at one frequency (C4.77), the sum over one shell of frequencies (C4.78) and the
  sum over the dyadic shells up to an inclusive cutoff, which bounds the left side of display (2) by a finite
  expression (C4.79), each under displayed finite hypotheses; claimed: the saving that (2) requires, from that
  finite bound at rounded scales under explicit finite inequalities (issue 289); open: the passage from the
  record's real parameters to such inequalities (written in the notes and the reports, not in Lean), (1) and (5)
  of C4.37 and its thresholds (word the open parts from the "must not
  state" lists and from point (vi) of C4.79, no more). The rest of target B (the assembly, the constants,
  "Conjecture 4 is decided by nothing here") stays. Search for every other sentence that says the sum over a shell
  or over the dyadic scales is open, claimed or under check, and make it true in place.
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count or list what is in Lean of C4.37:
  "six entries on C4.37 §2, C4.72 to C4.77" becomes "eight entries on C4.37 §2, C4.72 to C4.79", and the
  parenthesis "(its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of
  §2.3 at one frequency, under displayed finite hypotheses)" becomes "(its two estimates of §2.1, the count of
  resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and
  over the dyadic shells up to a cutoff, under displayed finite hypotheses)"; clauses only; "Last update" by
  `date -u`; row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line `"contrib-checks/pr286/",
  "contrib-checks/pr288/",` (keep the comment line); the IDs C4.78, C4.79; the two changes of Part I (the COPY
  entries after line 129 and the one excluded file, each with its comment on a line of its own BEFORE the
  entries). Nothing else. (`contrib-checks/compile-2026-12-30d/` is not excluded by anything: it goes out with
  this publish, and so does the assignments file's folder as before.)
- LEDGER (`| DAN12 |` row: last clause true: issue 289 claimed and open, nothing under check, nothing in work
  here; of step
  (3) of target B the resonance count and the estimates of §2.3 up to the sum over the dyadic shells in Lean, the
  right side of (2) not; Z12.19 and Z12.20 audited twice), JOURNAL (one dated bullet under the head entry
  "2026-12-30: daily cycle 51", both parts in it), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; nothing on the source rule of the outside package beyond what
  the published first audit already says.
- Level words for the two entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on C4.78 and C4.79 calls them steps of C4.37 §2.3 (the sum over one
  shell; the sum over the dyadic shells up to a cutoff) under displayed finite hypotheses and does not say that
  display (2) or its saving, the derivation of the hypotheses from the record's parameters, the transfer estimate,
  (1) or (5) is in Lean, or that a bound has content at a reachable size. C4.78 is "given C4.75 and C4.77" and
  C4.79 "given C4.78" wherever a dependence is stated. No sentence says that the chain, Theorem TZ, (X), (b), (Q)
  or the transfer is in Lean. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here
  only".
- Lean's letters are not the record's: in C4.78 Lean's D is the cube root of K and Q that of R (R itself is the
  record's R_*); in C4.79 the cutoff D of `twice_cutoff` IS the record's D, the D inside the rate is a cube root,
  and m is the number of intervals. Say so once in each entry.
- Level words for Z12.19 and Z12.20 as Part I gives them; never "proved beyond a machine check", "read by a
  person", "an explicit threshold".
- Before-copies in `RECORDER-SCRATCH/before-2026-12-30/` with the suffix `.r180`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 25 lines): what you wrote where, part by part; every place where you followed a report
  against this note; the dry run's list of changed and added paths (with the count of files that arrive under
  `Z12/audit-fam2/` and the fact that `eventeo-logs/projnames.tsv` does not); lint results.
