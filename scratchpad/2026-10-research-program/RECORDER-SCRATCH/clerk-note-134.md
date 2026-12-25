# Clerk note 134 (director, 2026-12-25): conjecture 4 at e = 1, prime bases: the bound of the wanted shape for rectangles with a large prefix set (Theorem L), by an inverse form of Theorem S2; progression bounds; the exact profile of two-fibre rectangles at small sets: entry C4.17

One further report of the author of C4.8 to C4.16, refereed once by the same referee. One entry, C4.17, above
C4.16, and dated pointers inside C4.16 and C4.14. Sources (the authority; follow them where my lines differ,
and tell me where they do):

- `W3/C4-M14.md` (files `W3/c4m14/`), with its last rows and any dated notes after the referee (section 5);
- the referee: `W3/C4-M14-REFEREE.md` (files `W3/c4m14-ref/`): its verdict table, its tests, "What the record
  may state", and its opinions (to be labelled as opinions);
- the plan entries of 2026-12-25 from 20:33 UTC on that name leg 14 (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.17 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1, prime bases: every rectangle whose prefix set is large
  (|X| ≥ T₀, about 18·p^(3/4)·B^(3/4)) satisfies |X||Y| ≤ 82·b^(s+1/3), whatever the fibres (Theorem L, from an
  inverse form of Theorem S2 and Lemma X3); three prefixes in progression share at most 24 columns at every
  base; the exact profile of two-fibre rectangles at small sets (ours; written; one author, one referee
  with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved: Theorem L covers only
  |X| ≥ T₀, and T₀ is large: the statement has content only for long blocks (T₀ ≤ B needs
  s ≥ 3 + log_p(1.0·10⁵); section 5 for the referee's exact account of where it first has an instance), so
  **no enumerable set reaches it and it is tested nowhere on exhaustive data**; it rests on Theorem S2's
  second form (C4.14: refereed and audited), Lemma X3 (C4.16: refereed) and a pigeonhole. Below T₀ nothing
  new is proved: the best general exponent stays s + 4/3 (Proposition U). The residue structure of X behind
  the inverse form is not proved [J]. The profile is computed at small sets only (s = 2 up to the primes in
  section 5; s = 3, 4, 5 at very small p) and proves nothing about large parameters. Nothing at composite
  bases beyond Proposition A1 and Propositions A2, A3, which hold at every base. Refereed once, not audited.
  Not in Lean.
- **Where it comes from, in one sentence:** the director asked for the mirror of the referee's progression
  bound, for the profile, and for an inverse form of Theorem S2 with the target |Y| ≤ C·(B/|X|)·b^(1/3); the
  author proved the target in the range of large X.
- **The statements, each with the referee's verdict** (copy, do not paraphrase): **Proposition A1** in full
  (24; the piecewise constants; 720·b^s with Theorem S2 at prime bases, s ≥ 2; the director's 144 was right
  but loose); **Proposition A2** and **Proposition A3** in full with the classes they settle (350·b^(s+1/3)
  at A = 1; the column side only for |Y| ≤ C·b^(s−2/3)); **Proposition I** in full (the hypothesis
  |X| ≥ (π²/2)·A₀ with A₀ spelled out; the conclusion on v_p(δ); c_p and c₃); **Corollary I**; **Theorem L in
  full** (T₀ with both parts; |Y| ≤ 2 + 22·p^(1/3)·B/|X|; (60 + 22·p^(1/3))·b^s ≤ 82·b^(s+1/3); any fibres), the
  range remarks, and the pinned-parameter sentence in the referee's corrected form (section 5).
- **[computed]** (section 5 for the final numbers of both): the author's exact profile (`prof14.c`: every
  closed rectangle enumerated; m(r) = largest |X| with |Y| ≥ r and X meeting at least two fibres; m₁(r) the
  same over all X): the table, shortened to m(2), m(3), m(4), m(6), the largest m(r)·r/(B·b^(1/3)) and m₁(2)
  per set; what it shows (two-fibre rectangles tiny; the maximum of m(r)·r always reached by a pair of
  prefixes; one fibre allows larger X); the referee's own profile at its sets and whether it agrees row by
  row; the referee's test of Theorem S2's second form at every column pair; the tests of Propositions A1
  and A2 by both, with the mutants (the author: no failing mutant of the constant 24 is in reach, the true
  values are at most 1: say so).
- **What the profile suggests, labelled [J] and as the referee's opinion where it is one:** at these sizes
  the two-fibre problem is the pair count, not large X; "a two-fibre rectangle with |Y| ≥ 2 has
  |X| ≤ C·b^(1/3)" is not contradicted by anything at prime bases (the referee), and is not proved.
- **What is left at prime bases:** rectangles with C·b^(1/3) < |X| < T₀ that have no good triple on either
  side (C4.16's residue); the referee's opinions on the pair count in y and on lowering T₀ (two
  sentences).
- **What is open, exactly:** (MF) at prime bases for |X| < T₀; the residue structure in the inverse form;
  and the open list of C4.16 unchanged otherwise.
- **Times** (measured; section 5 for the last sessions): author 20:33:47–20:46:29 UTC (42 tool results);
  referee 20:50:02–20:56:45 UTC (15). The referee read the report and `W3/C4-M11.md` §2 whole and the audit
  in part. Slips in one clause each, from the reports.

## 2. Dated pointers (public entries)

- C4.16, its "What is open, exactly" line, at "(MF) at prime bases outside the class of Corollary Y3\*":
  "[2026-12-25: also proved for every rectangle with |X| ≥ T₀, see C4.17]".
- C4.14, at Theorem S2's second form or where the entry states what Theorem S2 is used for: "[2026-12-25:
  the second form is used in C4.17 for an inverse statement and Theorem L]". One pointer; if C4.14 does not
  state the second form, say so to me and add no pointer.

## 3. The public copy

- COPY entries in the manner of C4.16's: `W3/C4-M14.md`, `W3/C4-M14-REFEREE.md`, the folders `W3/c4m14/`,
  `W3/c4m14-ref/` (my lint: section 5; run yours and tell me the counts). Not the briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.17; the e = 1 sentences made current in at most
  two sentences: at prime bases the bound of the wanted shape is now proved for rectangles with a tight
  cluster of prefixes (C4.16) and for every rectangle with a large prefix set (C4.17; long blocks only);
  between, the exponent s + 4/3 stands. The table stays 12 lines.
- `OPEN.md`, the conjecture-4 item: the range left (|X| below T₀) in one clause.
- `DEAD-ENDS.md`: nothing, unless the reports name one.
- `RESULTS.md`: only if its conjecture-4 lines name the state at e = 1.
- No sentence may suggest that conjecture 4 is settled, that (MF) is proved or refuted at any base, that
  Theorem L was tested on data, or that two-fibre rectangles are proved small.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; not audited; not in Lean), P's `README.md` state
lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25m.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25m/`. Stage only; I
read the staged diff and publish. The Lean package's public lines are those of round 131 (11 hypotheses) and
do not change; the package file count stays 1,810.

## 5. The last hand-backs (added by me when they are in)

- **The referee's final report** (`W3/C4-M14-REFEREE.md`, 327 lines; files `W3/c4m14-ref/`, 11; its sessions
  20:50:02–20:56:45 UTC, 15 tool results, and 21:26:31–21:28:12 UTC, 8): **no finding**: no failing step, no
  counterexample, no disagreement with the author's profile. Every [P] statement proved (Propositions A1,
  A2, A3, Proposition I, Corollary I, Theorem L), the author's dated notes right. **The second form of
  Theorem S2** (with q = pB/gcd(3δ, pB) and the constants used here) is stated and proved in `W3/C4-M11.md` §2
  for every prime (2 and 3 included), every s ≥ 2 and every δ ≥ 1; the referee's report on leg 11 and the
  audit `W3/C4-M11-AUDIT.md` both covered it; the referee reread that section whole for this job.
- **Theorem L after the notes** (the author's notes at ll. 197 and 210 of `W3/C4-M14.md`, checked by the
  referee): in step (3) ⌈2w′⌉ = 1, so (n − 2)³ ≤ 12(p − 1)·c_p·L³ and the constant is 17.3 (reached at p = 3),
  giving |X||Y| ≤ 77.3·b^(s+1/3); the theorem as stated (22 and 82) stays valid: state the theorem as in the
  report and add the sharper constants as "by the dated note". T₀'s coefficient "about 18" is 27.3 at
  p = 3. **Where it has content** (the referee's range table; the author's exact condition:
  (π²/2)·A₀ ≤ min(p − 1, 30)·B and B ≥ (4/3)·c_p²·p³/min(p − 1, 30)⁴): the least s for which an instance can
  exist is 20, 13, 7, 6 at p = 2, 3, 5, 7; 4 at p = 11 to 17; 3 from p = 19 on (to 101, the table's end); the
  least s for T₀ ≤ B is 20, 16, 11, 9 at p = 2, 3, 5, 7; 8 at 11 to 17; 7 at 19 to 43; 6 at 47 to 101. **The
  pinned-parameter sentence, corrected:** the theorem covers every rectangle with |X| ≥ T₀ at the pinned
  parameters for pinned prime bases with e = 1 from b = 73 on (61, 67, 71 have e = 0); the first draft's
  "b ≥ 60" is superseded.
- **Not tested on exact data, to be said plainly:** no enumerable set reaches T₀. The referee built a
  one-fibre family at p = 2 (x ≡ x₀ mod 32, columns jB/4) and checked at s = 6 to 12 that its four windows are
  equal on all of X and |Y(X)| = 4; that family meets |X| ≥ T₀ only from s = 40, where Y(X) cannot be
  computed. So this is a check of the family, not of Theorem L.
- **The profile, final** (the author's `prof14.c`, exact; 15 sets; the report's §2 table is the authority):
  two-fibre m(2) at s = 2 for p = 7, 11, 13, 17, 19, 23, 29, 31, 37: 6, 5, 5, 5, 5, 7, 6, 12, 9; at (5, 3), (7, 3),
  (11, 3): 4, 5, 8; at (5, 4), (7, 4): 4, 6; at (5, 5): 6. One fibre allowed, m₁(2): 15, 18, 27, 12, 24, 33, 30,
  62, 70; 13, 35, 78; 26, 83; 100. The largest m(r)·r/(B·b^(1/3)) over all sets is 0.256 at (7, 2), reached by
  a pair of prefixes; in the six last sets at most 0.028. **The author's correction of its own first text:**
  "m(r) = 2 for r ≥ 6 in every set" is false; m(6) = 3 at (31, 2) and (37, 2) (at 31 the record triple of
  C4.15 with its 8 columns): record the corrected statement only, and the slip in the slips clause. m(2)
  against p at s = 2: m(2)/b^(1/3) between 1.9 and 3.8, no monotone trend; the data do not decide whether
  m(2) grows (the author's sentence, [C]; the referee: right).
- **Two programs:** the referee's own profile (an independent program) agrees with the author's at (7, 2),
  (11, 2), (13, 2), (17, 2), (5, 3), (7, 3), (5, 4): every m(r), m₁(r), the last r and the largest ratio; the
  other eight sets are the author's alone. One difference, unexplained: the author's count of closed
  rectangles is exactly one higher than the referee's at every common set (the referee's guess: the top
  node is counted); it does not touch m(r). Say it in one clause. The author's brute-force cross-check
  (all column subsets at (2, 3), (3, 2), (2, 4), (4, 2), (7, 1), (13, 1): same m(r), m₁(r) for every r; its mutant
  differs in 3 of 6) was accepted by the referee as reported, not rerun.
- **The referee's other tests:** Theorem S2's second form at every column pair of 11 prime sets: 0
  failures; the largest class/bound is 0.0202 at (7, 2) (the bound is at least 49 times the true classes at
  these sizes); no class reaches Proposition I's hypothesis; the mutant |X| ≤ N_x/(2√q) fails in 7 of 11
  sets. Proposition A1: 0 failures, the largest true value 1 against 24, no failing mutant in reach (both
  say so). Proposition A2: 0 failures, largest true/bound 0.0955, the mutant fails in 9 of 11 sets (the
  author's: 11 of 12).
- **Opinions of the referee (its §6, labelled):** a pair count in y of the form the director proposed is
  the right form but needs stationary phase, which the line's tools lack; it would give (MF) for
  |X| ≲ p^(1/3)·√B/(√p + √(ln B)) and leave the middle range up to T₀; larger-step triples improve T₀'s
  constant, not the exponent 3/4; "a two-fibre rectangle with |Y| ≥ 2 has |X| ≤ C·b^(1/3)" still looks right
  with C near 4 (m(2) = 12 at p = 31 is 3.8·b^(1/3), a single jump), nothing at prime bases contradicts it,
  and the next primes ≡ 1 (mod 3) are where it would first fail. None of this is proved.
- **Times, complete:** author 20:33:47–20:46:29 UTC (42 tool results) and 21:23:35–21:26:08 UTC (24); referee as
  above. Slips: the author's false "m(r) = 2" sentence (corrected), a shell-quoting slip on ivory that
  dropped two file names from §2 (restored) and made the shell try to run three output paths (refused;
  nothing ran), idle driver shells on the M4 beside its two programs; the referee's draft script with a
  wait loop, replaced before the start.
- **My lint after the last hand-backs:** `W3/C4-M14.md` (250 lines), `W3/C4-M14-REFEREE.md`, `W3/c4m14/` (57
  files), `W3/c4m14-ref/` (11 files): 0 hits, no file above 100 KB, no binary. Run yours and tell me the
  counts.
- Nothing of either agent runs on the M4 (their statements).
