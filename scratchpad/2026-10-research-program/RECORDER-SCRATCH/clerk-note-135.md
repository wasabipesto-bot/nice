# Clerk note 135 (director, 2026-12-25): conjecture 4 at e = 1: an elementary pair count (Lemma PC0, Corollary PC); the size bound for small prefix sets at every base (Theorem SX), for the middle range at prime bases (Theorem MR), and for every rectangle at prime bases for a range of block lengths, with constant 1000 (Theorem M): entry C4.18

One further report of the author of C4.8 to C4.17, refereed once by the same referee AND audited once by a new
independent reader (the second audit of this line; the first was Theorem S2's, C4.14). One entry, C4.18, above
C4.17, and dated pointers inside C4.17. Sources (the authority; follow them where my lines differ, and tell
me where they do):

- `W3/C4-M15.md` (252 lines with five dated notes at ll. 81, 86, 148, 180, 218; files `W3/c4m15/`);
- the referee: `W3/C4-M15-REFEREE.md` (files `W3/c4m15-ref/`): verdict table, tests, "What the record may
  state", what the theorem means inside the line, and its opinions (to be labelled as opinions);
- the auditor: `W3/C4-M15-AUDIT.md` (227 lines; files `W3/c4m15-aud/`): §0 verdict and the sentence the record
  may state, §2 the table of statements, §3 tests, §4 its table against the author's, §5 comparison;
- the plan entries of 2026-12-25 from 22:01 UTC on that name leg 15 (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.18 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1: two prefixes share few columns (an elementary count of
  integer points near a parabola, every base); from it the size bound |X||Y| ≤ K·b^(s+1/3) for small prefix
  sets at every base, for the middle range at prime bases, and, with Theorem L of C4.17, **for every
  rectangle at a prime base p when the block length s lies in an explicit interval depending on p, with
  constant 1000** (ours; written; one author, one referee with its own programs, one independent audit:
  PROVED AFTER REPAIR, statements and table unchanged; NEITHER a proof NOR a refutation of conjecture 4;
  not in Lean).
- **Limits first.** Conjecture 4 is open in both directions; nothing about it follows (the referee and the
  auditor both say so). The line's statement (MF) is NOT proved: the interval of s is bounded on both sides
  for p ≥ 19 (for p ≤ 17 the table ends where the scan ends, ln(pB) = 1400, and nothing is claimed beyond
  it), and the constant is 1000 (30 was aimed at earlier). Prime bases only for Theorems MR and M (Lemma
  PC0, Corollary PC and Theorem SX hold at every base). The covered block lengths start at s = 85 (p = 2)
  down to s = 20 (p = 97, 101): **no enumerable set is near them, so Theorem M is tested nowhere on exact
  data and rests on the proofs alone** (and on Theorem S2's second form, C4.14, refereed and audited, through
  Corollary I and Theorem L of C4.17, which the auditor reread line by line here). At the pinned parameters
  it covers a FINITE set of bases (the pinned prime bases with e = 1 and 193 ≤ b < 1783: 60 of the 108 with
  b ≤ 3000; not 23, 43, 53, 73, 83, 103, 113, 163, 173, and none from 1783 on): nothing asymptotic follows.
  Above the covered interval a window of |X| between the two ranges reopens (a factor of order √(ln(pB))),
  closed only with a loss of order (ln(pB))^(1/3) [J, not proved in detail]. Outside the table nothing new
  is proved: the general exponent stays s + 4/3 (Proposition U). The tests of Lemma PC0 and Corollary PC are
  exhaustive only over the pairs of prefixes at small sets. Not in Lean.
- **Where it comes from, in one sentence:** the referee of C4.17 held that a pair count in y needs
  stationary phase; the director sketched a count by second differences (the case k = 2 of the classical
  lemma on integer points close to a curve) and the dichotomy "a pair of prefixes at a good difference, or
  clusters"; the author proved both with explicit constants.
- **The statements, each with both verdicts** (copy from the report, do not paraphrase; say "proved as
  stated" or "proved after repair inside the proof" per statement as in the auditor's §2 table):
  **Lemma PC0** in full (f(y) = ay² + βy + γ, a > 0, δ > 0, D = 2δ/a, 16δ√D ≤ 1; the bound
  2 + 2^(2/3)·N·a^(1/3) + 8Nδ + (32Nδ + 1)(4.79√D + 6δD + 3.4)), with one sentence on the method (consecutive
  triples; triples not on a line are few; runs on a line are counted by slope; no exponential sum);
  **Corollary PC** in full (every base, every s, dB ≥ 171b; both forms of the bound) and **PC′**; **Theorem
  SX** in full (every base; B ≥ 171b, K ≥ 11; the seven caps; no primality, no fibre); **Theorem MR** in full
  (prime base, s ≥ 2; lo and hi); **Theorem M** in full with the table shortened to one line per group of
  primes as in the report's §5 and the pinned-base sentence.
- **The repairs, plainly** (the auditor's gaps 1 to 4 and the author's dated notes; section 5 for the
  referee's last word on them): one missing sentence in Lemma PC0 (blocks of one slope share no point),
  supplied by both readers and added; three constants rounded in the unsafe direction by at most 0.05 %
  (Theorem SX's first and fifth cap, Theorem MR's third entry of lo), repaired INSIDE the proofs by using
  the unrounded constants of Corollary PC (12^(1/3); 261.0636 rounded up to 261.07), after which every
  printed cap and entry is implied (the needed-against-printed list of the notes at ll. 148 and 180: copy
  it in one sentence each); the case |Y| ≤ 1 of Theorem MR added. No statement, cap, entry or table row
  changed. The auditor's own repair constant (613,370) was truncated the unsafe way by 0.003 %; the author
  used 613,420: say it in one clause, it is part of the record of who checked what.
- **[computed]** (section 5 for the referee's final numbers): the thresholds by three programs (the
  author's `thr15.c`; the auditor's `thr.c`, identical entry by entry for every p ≤ 101, with the printed
  and with the exact constants, upper-end margins about 10⁻⁴ in logarithm; the referee's: section 5); the
  author's test of Corollary PC (every pair of prefixes at 20 sets, 177.8 million pairs with dB ≥ 171b, 0
  failures, largest true/bound 0.063 at (24, 2); the shape with constants 1 fails at (30, 1), (61, 1); the
  mutant with the first term dropped fails nowhere: say so); the auditor's (13 sets, 12.0 million pairs,
  exhaustive there: 0 failures of PC, of PC′ at μ = 1 and of the window fact; largest 0.0569 at (3, 6));
  the auditor's test of Lemma PC0 with every intermediate claim (14,673 random cases in exact arithmetic,
  0 failures; the mutant without the slope term fails); the referee's: section 5.
- **What the bound means inside the line** (the referee's finding; cite the public entries it names, C4.5 to
  C4.7, never a brief): what the size bound with an absolute constant was wanted for, that the constant
  1000 costs O(1) digits there, and that a finite set of pinned bases gives no asymptotic consequence. Two
  or three sentences, no more than the referee's report says.
- **Opinions, labelled** (the referee's §5; two sentences): both ends of the interval of s are artefacts of
  the proof (below: the cubic term of Proposition A2 in the cluster branch; above: the logarithm in
  Theorem S2's error term); the next aim is Theorem S2 without the logarithm or the window directly.
- **What is open, exactly:** (MF) at prime bases outside the table (block lengths below the lower ends,
  among them every enumerable set; block lengths above the upper ends; pinned prime bases below 193 and
  from 1783 on); the window; everything at composite bases beyond Corollary PC and Theorem SX; the open
  list of C4.17 unchanged otherwise.
- **Times** (measured; section 5 for the last sessions): author 22:01:45–22:16:06 UTC (18 tool results) and
  22:38:58–22:41:25 UTC (17); referee 22:18:51–22:26:06 UTC (19) and section 5; auditor 22:26:28–22:37:48 UTC
  (39). The auditor wrote its verdicts before it opened the referee's report (22:36:52 against 22:36:59 in its
  log). Coverage statements of both readers in one sentence each, from their reports. Slips in one clause
  each, from the reports (the author: `thr15` run twice, a doubled factor caught, a first `bc` call that
  waited for input; the auditor: child PIDs of one ten-second run not recorded; the referee: section 5).

## 2. Dated pointers (public entries)

- C4.17, its "What is open, exactly" line, at "(MF) at prime bases for |X| < T₀": "[2026-12-25: for the block
  lengths of C4.18's table the size bound is proved for every |X| with constant 1000, see C4.18]".
- C4.17, at the referee's opinion that the pair count needs stationary phase: "[2026-12-25: an elementary
  pair count is proved in C4.18]". If the entry does not state that opinion, say so to me and add no
  pointer there.

## 3. The public copy

- COPY entries in the manner of C4.17's: `W3/C4-M15.md`, `W3/C4-M15-REFEREE.md`, `W3/C4-M15-AUDIT.md`, the folders
  `W3/c4m15/`, `W3/c4m15-ref/`, `W3/c4m15-aud/` (my lint: section 5; run yours and tell me the counts). Not the
  briefs. The auditor's report names the brief files `W3/BRIEF-C4M15-AUDIT.md` and `W3/BRIEF-C4M.md` and the rules
  file by name in its coverage section, and the referee's names briefs too: that is how C4.14's audit report
  was published; names only, no content; tell me if your lint objects.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.18; the e = 1 sentences made current in at most
  two sentences: at prime bases the size bound with an absolute constant (1000) is now proved for every
  rectangle when the block length lies in an explicit interval depending on the base (C4.18; at the
  program's parameters: the prime bases with e = 1 from 193 to 1753); outside it the exponent s + 4/3
  stands and the conjecture is open. The table stays 12 lines; conjecture 4's line stays "open".
- `OPEN.md`, the conjecture-4 item: what is left, in one clause (outside the table; composite bases).
- `DEAD-ENDS.md`: nothing, unless the reports name one.
- `RESULTS.md`: only if its conjecture-4 lines name the state at e = 1.
- No sentence may suggest that conjecture 4 is settled or nearer to settled, that (MF) is proved at any
  base, that Theorem M was tested on data, that it holds for all long blocks, or that it holds at
  composite bases.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; audited once; not in Lean), P's `README.md` state
lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25n.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25n/`. Stage only; I
read the staged diff and publish. The Lean package's public lines are those of round 131 (11 hypotheses) and
do not change; the package file count stays 1,810.

## 5. The last hand-backs (added by me when they are in)

- **The referee's final report** (`W3/C4-M15-REFEREE.md`, 342 lines; files `W3/c4m15-ref/`, 16; its sessions
  22:18:51–22:26:06 UTC, 19 tool results, and 22:53:28–22:57:07 UTC, 24): **no failing step, no failing test, no
  counterexample, no difference in the table.** Lemma PC0, Corollaries PC and PC′ proved; Theorems SX and MR
  proved after the author's repair inside the proofs, statements unchanged; Theorem M proved; its §6 gives
  the sentence the record may state (the same as the auditor's §0: copy one of them).
- **The three points between the two readers, settled by the referee:** (a) lo's third entry: the auditor
  is right, the referee had used 2593.9 instead of the printed 2594 (its slip, in its §7); (b) the form of
  the repair: the referee confirms every needed-against-printed value of the notes at ll. 148 and 180 by its
  own arithmetic (bc at 40 digits on the M4), so every printed cap and entry is implied; its own proposal
  (caps 36.02 and 354.8) is superseded and would have cost one block length at the upper end for p = 61, 83
  and 89; (c) the sentence added to Lemma PC0 (l. 81) is complete. The referee also notes, as I did, that the
  auditor's "261.06, 613,370" is rounded down from 613,387.9 and that the author's 261.07 and 613,420 are
  safe.
- **Three programs for the table:** the referee's `thr.c` with the printed constants equals the author's
  table entry by entry for every prime p ≤ 101 (2: 85 to the scan's end 2018; 3: 58 to 1273; 5: 43 to 868;
  7: 37 to 718; 11, 13, 17: 32, 30, 28 to 582, 544, 493, all "to the end of the scan"; then closed intervals
  19: 27…471; 23: 26…438; 29: 25…404; 31: 25…395; 37: 24…374; 41: 23…362; 43: 23…357; 47: 23…348; 53: 22…337;
  59: 22…327; 61: 22…325; 67: 22…317; 71: 21…312; 73: 21…310; 79: 21…304; 83: 21…301; 89: 21…296; 97: 20…290;
  101: 20…287); every covered set is one interval; pinned prime bases with e = 1 up to 3000: 108, covered
  60, all with 193 ≤ b < 1783 (the last is 1753). The auditor's `thr.c`: the same, with the printed and with
  the exact constants. For p ≤ 17 write "to the end of the scan (ln(pB) = 1400)", never "for all larger s".
- **The referee's tests** (its §3, its own programs on the M4): Lemma PC0 on 9,000 exact rational cases in
  three modes (random; structured; at the boundary 16δ√D = 1), with the intermediate claims of steps (2),
  (4), (5), (6) instrumented: 0 failures; largest count/bound 0.0277; blocks up to 259 points; the mutant
  without the block term fails 341 times; the mutant of step (5) ("8Nδ + 1" slopes) fails nowhere: **no
  failing mutant of step (5) is in reach** (say so). Corollary PC at every pair with dB ≥ 171b at eight
  sets ((7, 2), (13, 2), (5, 3), (2, 8), (30, 1), (61, 1), (7, 3), (24, 2)), 98.3 million pairs: 0 failures of
  the exact and the rounded form; largest count/bound 0.0866 (exact form) and 0.0632 (rounded form) at
  (24, 2); the half-shape mutant fails in every set. **Theorem SX at enumerable sets:** where B ≥ 171b is
  in reach, the range m ≤ M_SX lies below the trivial K·b^(1/3) (for example (5, 5): 302.3 against 1,710
  at K = 1000), so Theorem SX says nothing new there: say it plainly.
- **What the bound means inside the line** (the referee's §4; cite C4.5, C4.6, C4.7, C4.10, never the brief
  the referee quotes): the size bound with an absolute constant for rectangles that contain a carry was the
  statement left open in C4.7; in C4.5 the bound is the input of a trade-off which, under two modelling
  assumptions (both [J]), rules out the sampling statement on every separated family, a conditional verdict
  about one route to a conditional refutation, not about conjecture 4; at e = 0 the bound was settled at
  every base in C4.10. Theorem M gives the bound at the 60 pinned prime bases with e = 1 and
  193 ≤ b < 1783; the constant 1000 costs at most 1.32 digits there (log_b 1000 at b ≥ 193). **A finite set
  of bases carries no asymptotic consequence**: for every pinned prime base from 1783 on and for composite
  bases at e = 1 it says nothing; "none of the files claims anything about conjecture 4 from the bound
  alone, and neither do I" (the referee).
- **Opinions of the referee (its §5, labelled):** both ends of the interval are artefacts of the proof (the
  lower from the cubic term of Proposition A2 and the constant 262 of the pair count, where the data show a
  constant near 1; the upper from the √(ln(pB)) in Theorem S2's error term); at the pinned parameters the
  lower end is harmless from b = 193 on, so the one obstruction to the bound at every pinned prime base
  with e = 1 is the logarithm: aim at Theorem S2 without it, or at the window directly. Not proved.
- **My lint of everything to be copied** (`W3/C4-M15.md`, `W3/C4-M15-REFEREE.md`, `W3/C4-M15-AUDIT.md`,
  `W3/c4m15/` 30 files, `W3/c4m15-ref/` 16, `W3/c4m15-aud/` 11): 0 hits for model names, login names, home
  paths, the platform's name and the allocation ID; no file above 100 KB; no binary. The referee's and the
  auditor's reports name brief files and quote two sentences of `W3/BRIEF-C4M.md` (referee, §4): the brief
  itself is not copied; if your publish guard or your judgement objects to the quotation, tell me and do
  not edit the referee's report.
- **Usage for the status document:** all-models 46 %, Fable 41 % at 22:57 UTC (243.2 M units).
