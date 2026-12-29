# Clerk note 173 (2026-12-29, after round 172): pull requests 246 and 248 checked; entries C4.57 and C4.58; targets A and B of the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr246/CHECK-A.md` (250 lines),
`CHECK-B.md` (237); `contrib-checks/pr248/CHECK-A.md` (239), `CHECK-B.md` (230);
`contrib-checks/compile-2026-12-29g/REPORT.md` (266 lines, one section per pull request; recorded by the coordinator
from the compile agent's returned text, marked under its title); `contrib-checks/ASSIGNMENTS-2026-12-29g.md`; the
contributions `contrib/lumen/avoidance-law/` and `contrib/lumen/deep-window/` in the public working copy (read only);
for C4.58 also our report `W3/C4-FW.md` (297 lines now: one dated note added at D5 today by the coordinator) and the
entry C4.55. The findings were posted on the two pull requests at 12:11 and 12:15 UTC on 2026-12-29. Where this note
and a report differ, follow the report and say so in your hand-back. Round 172 (C4.56) is published; the public
repository is at `14d7c9b2`; build on the files as they are now (`PUBLIC/OPEN.md` and `PUBLIC/publish.py` were
edited by the coordinator at 11:50 UTC: read them fresh).

**What is new in kind.** (1) The estimate (5) of C4.36 §5.1 is in Lean for each slot, under hypotheses that Lean does
not derive (`Balanced`, `WordTests`) and with a constant of about 10^486 at n = 800: the twelfth step of the chain in
Lean and the fourth part of the bound on T. (2) The finite part of OUR report's Theorem D (C4.55) is in Lean, under
the hypothesis `Bins`: item A1 of target A is delivered as stated, with one gap of form that both referees name.
Neither changes a statement of the record; C4.55 stays on paper, conditional, asymptotic, read here only; conjecture
4 is OPEN and nothing here bears on it.

**Under check after this round: nothing.** Issue 249 is a claim (the tuple loss of C4.36 §5.2 with deadlines inside
the block), acknowledged, open. **In work here:** nothing.

## Entry C4.57 (above C4.56): Conjecture 4, the estimate (5) of C4.36 §5.1 in Lean for either last slot under the continued draw, from the density of C4.54 and the full-word count of C4.56, under `Balanced`, `WordTests` and `Windows` as hypotheses. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 246 (`contrib/lumen/avoidance-law/`: NOTES.md, six Lean modules `PathEvent`, `EventLaw`,
  `ScaleCount`, `CountLaw`, `RelativeHit`, `Avoidance`, two scripts), merged `5a6c5913` on 2026-12-29, for claim 245;
  checks `contrib-checks/pr246/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29g/REPORT.md`. 31 public theorems, namespace `Lumen.Avoid`: 27 on the three
  standard axioms, `fresh_pair`, `width`, `extra_width` on two, `reverse_meets` on `propext` alone; no `sorry`. It
  builds on C4.47, C4.49, C4.50, C4.51, C4.53, C4.54 and C4.56 (definitions imported, not copied).
- **Statement** (from section (k) of both reports and the compile report): for positive coprime p, R, b = pR, any
  legal history of r lower pairs and k frozen pairs with k + n + 1 ≤ m, S its unused nonzero letters, z ∈ S ∩ F,
  |F| ≤ n, and P the probability under C4.51's continued square-first draw that the 2n letters of the first n new
  pairs avoid F and the chosen slot (square or cube) of the last pair is z:
  |b·u·P − 1| ≤ K_n·(D + 1/p), K_n = [8((3/2)^T − 1)·T + 4 + 6n² + 2n + 1]·(4/3)^(2n+1), T = 2(n + 1)
  (`estimate_five`), under the hypotheses `Balanced` of C4.54 at the start with budget T (legal history,
  3/4 ≤ u ≤ 1, D ≤ 1/10, 20T ≤ 3p, every bin within D of u), `WordTests` (every ordinary and narrow class of length
  n has its fraction of words with distinct digits in S within D of u^n, an absolute deviation) and C4.50's
  `Windows`; for any finite F containing z also (2E + δ)/u^N (`with_rounding`) and E + (1 + E)·δ/u^N (`precise`),
  N = 2n + 1, E = 4((3/2)^T − 1)(D + T/p), δ = R/p^n + 3D + (n² + 5n|F| + 2n + 1)/p. On the way: `identify`
  (legality of the endpoint with the hit and the avoidance is exactly C4.56's `event` with the selected word first)
  and `proposal` (the proposal mass on legal endpoints is exactly H/p^(2(n+1)), H the count of C4.56).
- **What it replaces**: (5) of C4.36 §5.1 for each slot, with u = λ_j and D the record's D (and the single-hit
  sentence of C4.44 §3.2, by referee B's reading); equal final offsets and composite R included; the record's
  marginal step at equal offsets is not needed because the density covers the whole last pair.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: no error and no gap found; proved as stated.
- **Points for the record**: (i) **the hypotheses**: `Balanced` and `WordTests` are hypotheses with u and D free;
  with u = λ_j and the record's D they are the record's own bounds, but no Lean statement derives them from an
  indexed test family, and nothing shows D small. `WordTests` is asked for every class, the proof uses two per slot;
  an empty class counts as fraction 0 in the Lean statement and `Windows` excludes empty narrow classes. (ii) **the
  size**: K_800 ≈ 10^486.2, K_1129 ≈ 10^684.5; the estimate has content (bound below 1/10) only for D + 1/p below
  10^(−488) (uniform) or 10^(−287) (`precise`) at n = 800, and 10^(−686), 10^(−403) at n = 1129: the notes' table,
  reproduced exactly by both referees; the `precise` threshold comes from the (3/2)^T coefficient of C4.54. This is
  the recorded O(D + 1/p) at fixed n with a constant exp(O(n)). (iii) **the identification** that both referees of
  244 named as missing is closed: both identities held in every enumerated case of both referees (exact fractions);
  the mutant with the classes not exchanged for the cube slot fails. (iv) z ∉ S breaks the bound; z ∉ F reduces to
  F ∪ {z} (A) and stays inside the bound numerically (B). (v) mutants of the constants (δ without R/p^n, 2D for 3D,
  the loss without 2n + 1, K_n without (4/3)^N) cannot fail on any reachable case: the bound is hundreds to
  thousands of times the true error. (vi) the contributed `check.py` compares two enumerations of the draw and never
  evaluates C4.56's count of word pairs: it does not test `proposal` (the claim's rule on testing the
  identification is met in part; the referees' own programs test it). (vii) not checked by either: Lean's `run`
  evaluated directly; composite R with every hypothesis holding beyond one case (R = 4, p = 67); gcd(p, R) > 1.
- **Must not state**: that `Balanced` or `WordTests` hold or are derived in the application, or that D is small
  anywhere; that the estimate has content at a reachable size; (4), the union over a tuple's positions, the double
  hit in the record's O(1/(bp)) form; §5.2 (the tuple loss, claim 249); the Taylor step; the bound on T; (6); §6.2;
  §7; the chain; conjecture 4.
- **Rule slips** (log line only): referee A one clock reading while a run was pending, three sub-second programs on
  this machine without the wrapper, one early look at a run; referee B one program stopped by its 20-second limit and
  rerun on the other machine, one clock reading while a run was pending, one run looked at twice; the compile
  agent's write of its report was declined by the harness and the report was recorded by the coordinator (266
  lines, 16 over the limit, text unchanged).

## Entry C4.58 (above C4.57): Conjecture 4, the finite part of Theorem D of C4.55 in Lean: the window of the pinned join as a readout (Lemma W, D1, D2), the exact one-bin sweeps of D3 and D4, the parameter and size statements of D5, and the two counts under a bin hypothesis. Contributed; compiled here; the statements audited twice against our report

- **Source**: pull request 248 (`contrib/lumen/deep-window/`: NOTES.md, seven Lean modules `DeepReadout`,
  `DeepSweep`, `DeepZones`, `DeepFit`, `DeepCount`, `DeepStages`, `DeepTrial`, two scripts), merged `9f2f0633` on
  2026-12-29, for claim 247 (item A1 of target A); checks `contrib-checks/pr248/CHECK-A.md`, `CHECK-B.md` (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-29g/REPORT.md`. 31 public theorems, namespace `Lumen.Deep`:
  28 on the three standard axioms, `factor`, `quotient`, `fit` on two; no `sorry`. The join definitions
  (`joinWindow`, `lowDigits`, `dig`, `rootLen`) come from the module `Pinned`, made here by hand as in the earlier
  compiles (74 lines; the compile report gives its hash); the audited text is `W3/C4-FW.md` with its dated notes and
  its three referee reports.
- **Statement** (from section (k) of both reports and the compile report): for b = pQ = 10s, gcd(p, 3Q) = 1,
  3δ ≤ s and Q^δ·p^(3δ) ≥ b·p^(2s), with k = s − δ, m = s − 3δ, M = p^(2s)·Q^(2δ): Lemma W and D1 (`window`,
  `locality`: for x ≡ h (mod M) the join window of x and Q^k·η is the low s digits of ⌊Q^m·ζ³/p^(2s)⌋,
  ζ = η + p^s·Q^δ·h; its low j digits depend only on ζ modulo p^(2s+j) and Q^max(0, j−m)); D2 (`low_power`: both
  low words, for every power d ≥ 2); the exact one-bin sweeps (`sweep`; D3 = `suffix_sweep` in zone L, D4 =
  `shift_sweep`, `shifts` in zone T, with arbitrary higher completions and the shift's Q^(2δ) coordinate fixed); D5
  (`fit`, `complete`; `parameters`: for an integer D ≥ 6 with p^D ≤ Q and s ≥ 16 the least split exists with
  δ ≤ ⌊(2s + 2D + 3)/(D + 3)⌋, 3δ < s, 2k ≥ s); and the counts: **assuming `Bins`** (every residue class modulo Q
  holds at least L letters of the alphabet A below b), for a unit seed y and a ≡ Q^δ·y (mod p^s), knowing only
  h₀ = h mod p^(s+m), there is a set of at least L^m suffix values e, each with one u < b − 1, such that for every
  h ≡ h₀ at least L^(3δ) of the exactly p^(3δ) shifts of the fibre of h (fixed modulo p^(s+m) and modulo Q^(2δ))
  pass the whole window into A, with both low words of the seed kept, for every prefix x in the class
  (`deep_trial`, `fiber_size`).
- **What it replaces**: nothing of the record word for word. It puts in Lean the finite identities that item A1 of
  target A asked for: Lemma W, D1, D2, D3, D4 and D5 of `W3/C4-FW.md` as repaired, each as the report states it or
  stronger (only gcd(p, 3Q) = 1, not p prime or p > 5; only the split inequality, δ need not be the least; no
  p^6 ≤ Q outside `parameters`), and counting statements that fit D3 and D4.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against our report.
  Both referees: no error and no missing hypothesis; proved as stated; one gap of form, point (i).
- **Points for the record**: (i) **the gap of form**: `deep_trial` states the existence of a set E of suffix values;
  E is built by choice, so nothing is stated for a zone-L-passing suffix value outside E, while the report's suffix
  trial draws among all passing children and D6 needs every such value. The per-value form follows from the stated
  lemmas (`complete`, `shift_count`, `bottom`, `window`, `low_power`) by the lines of the proof of `deep_trial`
  itself; it is NOT a stated theorem. The no-dead-end walk of zone L is `children` with `suffix_sweep`.
  (ii) **the order of the quantifiers** is the order D3, D4 and D6 need: e and u are fixed knowing only h₀; the good
  shifts may depend on the suffix and on the Q coordinate; the pass holds for every prefix in the class. (iii) **the
  count**: at least L^(3δ) of exactly p^(3δ), attained exactly as c^(3δ) when every bin holds c letters, which is
  the exact count of the first referee report on our report; .03^(3δ) at L = ⌈.03p⌉. The counts are counting
  statements: they model no random public draw. (iv) `passes` is the suffix-side part of the report's event (the
  window inside A, both low words): not the whole pinned test. rootLen(10s) = 2s, so the window is digits 2s to
  3s − 1 of the cube, as in `W3/c4a/pinned.py`. (v) **measured, exact, own programs**: `deep_trial` by full
  enumeration with b = 10s at (p, Q, s) = (2, 45, 9), (2, 65, 13), (2, 85, 17) (both referees) and (2, 95, 19) (A),
  whole fibres by direct cubing: exactly c^m and c^(3δ) with equal bins, more with unequal ones; fit, residue, unit
  condition and low words held; through the readout at (5, 2^21, 7, 2) and (7, 40353610, 7, 2) with one to three
  letters per bin; the notes' numbers reproduced (78,125 pairs, two extensions with 64 shifts each; least split 215
  at (7, 1000, 700), 214 without the b factor giving Y ≥ B; 55 + 645 positions); both stronger invariants the notes
  call false do fail; the mutants fail where they can (the fibre taken modulo p^(s+m−1) fails only as a fraction).
  (vi) **our report**: no step wrong, none in need of an unstated hypothesis; one wording slip in D5 (the existence
  of u < b − 1 credited to the split inequality: it comes from Q^k·p^(3s−3δ) being a unit modulo b − 1), entered
  in the report as a dated note by the coordinator; `parameters` gives 3δ < s and 2k ≥ s at every base with
  p^6 ≤ Q and s ≥ 16, not only eventually; for zone-T positions below δ the shift's Q coordinate has no effect (B).
  (vii) not checked by either: p = 1 in the sweeps; a complete case with 1 < L < p; complete cases beyond p = 2.
- **Must not state**: that `Bins` holds in the application; the seed concentration (Input S of the third referee
  report); the prefix trial (Input P); D6; any probability over the public draw; the schedule; C4.44 §9's
  reduction; that Theorem D or C4.55 is proved or is in Lean; that `deep_trial` covers every output of the report's
  suffix trial; anything on conjecture 4 beyond "open". C4.55 stays on paper, conditional, asymptotic, read here
  only, and no stronger word is used for it.
- **Rule slips** (log line only): referee A five foreground runs of several minutes on the other machine that
  should have been detached (one stopped at its limit), one program on this machine without the memory limit;
  referee B two sub-second programs on this machine without the wrapper, a first run's error output overwritten.

## Dated pointers (the log allows them), one sentence each, dated 2026-12-29

- At **C4.36**: (5) of its §5.1 is proved in Lean for each slot under `Balanced`, `WordTests` and `Windows` as
  hypotheses, with a constant of about 10^486 at n = 800 (C4.57).
- At **C4.44**: the single-hit estimate its §3.2 uses is in Lean in the same form (C4.57).
- At **C4.54**: its `transfer` at t = 2(n + 1) is the density step of C4.57.
- At **C4.56**: the identification of its `event` and its count H with the legal path event and the proposal mass
  on legal endpoints is proved in Lean (`identify`, `proposal`, C4.57).
- At **C4.55**: the finite part of its Theorem D (Lemma W, D1 to D5 and the two counts under a bin hypothesis) is
  proved in Lean (C4.58); the seed concentration, the prefix trial, D6 and the reduction are not; one wording slip
  in D5 is noted in the report; the statement and its level are unchanged.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md`: the stamp; 1(e): "Claimed:" stays issue 249 as written; "Under check:" nothing (the wording the
  file uses when nothing is under check); "In work here:" nothing; "Pull requests 46 to 248 are checked and
  recorded"; the claim sentence stays "up to issue 247"; the list of contributed results gets two bullets.
  **Target A, in place** (its length as now, at most one line more): item (A1) reads as delivered: the finite
  identities of Theorem D are in Lean under the bin hypothesis (C4.58); left of it, claimable: the per-value form
  of the trial statement (for every suffix value below p^(3s−3δ) with e ≡ a and zone-L digits in A, one u with the
  pass for every shift of the class), which follows from the stated lemmas and is not a stated theorem; (A2) to
  (A5) as they are. The first sentences of target A ("What exists on paper …") stay; add in a clause that the
  finite identities are in Lean. **Target B, in place** (at most fourteen lines): "twelve steps of C4.36's sections
  3 to 7 (C4.45 to C4.54, C4.56 and C4.57)", the twelfth (5) of §5.1 under `Balanced`, `WordTests` and `Windows`
  as hypotheses (C4.57); step (1): in Lean the coarse hits (C4.53), the density (C4.54), the reference count
  (C4.56) and (5) for each slot with the identification (C4.57); claimed §5.2, the tuple loss (issue 249); then:
  `Balanced` and the two word tests derived from an indexed test family, the Taylor step, the bound on T itself;
  "every constant so far is exp(O(n)) (about 10^486 at n = 800 for (5))". Every other sentence of the file that
  counts the steps: the same replacement.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts the steps of the chain or says what of C4.55
  is in Lean (one clause: its finite identities are in Lean, C4.58); row 4 of the 12-line table unchanged; 12/12
  after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: remove the exclusion line of `contrib-checks/pr246/`, `contrib-checks/pr248/` and
  `contrib-checks/compile-2026-12-29g/` (leave the comment line above it); the IDs C4.57 and C4.58. Nothing else.
  `W3/C4-FW.md` is already a COPY entry: its dated note goes out with this round.
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 249 claimed and open, nothing in work
  here), JOURNAL (one dated bullet under the head entry "2026-12-29: daily cycle 50"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words: "proved in Lean, contributed, compiled here unmodified; statements audited twice against the
  recorded text" (C4.57) and "... audited twice against our report" (C4.58). Every sentence on C4.57 names the
  hypotheses or says "under hypotheses"; none says that the bound on T, §5.2 or the chain is in Lean. Every
  sentence on C4.58 says "the finite part" or "the finite identities"; none says that Theorem D or C4.55 is in
  Lean. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here only".
- Before-copies in `RECORDER-SCRATCH/before-2026-12-29/` with the suffix `.r173`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
