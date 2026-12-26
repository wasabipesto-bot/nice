# Clerk note 137 (director, 2026-12-26): conjecture 4 at e = 1, composite bases: the two-column bound at every base (Theorem S2″); one class modulo M at bases with at most two prime factors (Corollary I″); the size bound with constant 1000 there for long blocks (Theorem M″), every pinned base from 172 to 10⁸ with e = 1 and at most two prime factors: entry C4.20

One further report of the author of C4.8 to C4.19, refereed once by the same referee AND audited once by a new
independent reader (not the auditors of C4.18 or C4.19). One entry, C4.20, above C4.19, and dated pointers inside
C4.19 and C4.13. Sources (the authority; follow them where my lines differ, and tell me where they do):

- `W3/C4-M17.md` (with the author's dated notes of 2026-12-26, added after the referee and the audit; files
  `W3/c4m17/`);
- the referee: `W3/C4-M17-REFEREE.md` (files `W3/c4m17-ref/`): verdicts, tests, what the theorem means inside the
  line, §7a the corrections by line, the sentence the record may state, slips;
- the auditor: `W3/C4-M17-AUDIT.md` (files `W3/c4m17-aud/`): verdict PROVED AFTER REPAIR, the gaps A1 to A4, the
  corrected sentence, its tests, its comparison with the referee;
- the plan entries of 2026-12-26 that name leg 17 (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.20 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1, composite bases: the two-column bound at every base (Theorem
  S2″); at bases with at most two distinct prime factors a large prefix set forces all columns into one class
  modulo a large M (Corollary I″, by a lemma on two complete multipartite graphs), and **for 4 ≤ b ≤ 10⁸ with at
  most two distinct prime factors and every block length s with b^s ≥ 8.9·10²¹·b^(19/3), every rectangle with at
  least two columns satisfies |X||Y| ≤ 1000·b^(s+1/3) (Theorem M″); in particular at every pinned base
  172 ≤ b ≤ 10⁸ with e = 1 and at most two distinct prime factors** (ours; written; one author, one referee with
  its own programs, one independent audit: PROVED AFTER REPAIR, the repairs inside the text, the theorem
  unchanged; NEITHER a proof NOR a refutation of conjecture 4; not in Lean).
- **Limits first** (each in a clause): e = 1 only; at most two distinct prime factors; b ≤ 10⁸ (above it only a
  constant K_b that grows with b is proved; it passes 1000 near b ≈ 1.86·10⁸; the restriction comes from the
  method's top range, it is not a statement about rectangles); only block lengths above the threshold, which is
  far above every enumerable set, so Theorem M″ is tested on no data; b = 2 and b = 3 are primes and belong to
  C4.19 (the summaries of the report had dropped "b ≥ 4" and so included b = 2, where nothing is proved for
  s = 80 to 84: the audit's gap A2, repaired by a dated note); **three or more distinct prime factors: NOT
  covered, and one class modulo one large M is not forced there** (combinatorially, and in real closed rectangles
  at (30, 2): columns 4, 548, 629, with small prefix sets; only a weaker statement is proved: a subset of
  |Y|^(1/ω) columns in one class, too weak for the chain); up to 3000, of the pinned bases with e = 1: 756 composite
  with at most two prime factors, 700 covered by proof (exactly those from 172 on), 705 by a scan of the exact
  conditions, 51 not covered (all ≤ 152); 626 with three or more prime factors not covered; Corollary I″ has no
  instance in reach of any test (its hypothesis never holds at enumerable sets): its core (a pair attaining
  both least valuations) is what was tested.
- **Statements** (from the report with its dated notes; give each with its hypotheses): Theorem S2″ with the
  TRUE q = bB/gcd(3δ, bB) and the constants γ\*_b, C_b″, 6.169·b; Proposition I″ (with "≥"); the graph lemma;
  Corollary I″ (M divides a power of b and is less than B; it need not divide B; c″_b ≤ 1657); Corollary PC″,
  Theorems L″ (27.1·b^(1/3)) and MR″; Theorem M″ with its threshold 36.95¹⁴ ≤ 8.9·10²¹; the pinned list; the
  statements about three prime factors.
- **The repairs** (one sentence each; all inside the text, no theorem changed): the identity
  gcd(3δ, bB) = θ_b·gcd_b(δ) of the first version is false at every base with two or more prime factors (b = 6,
  s = 2, δ = 16: true q = 9, printed 4.5; found by the director's reading, confirmed by the referee and the
  auditor; a cap binds at up to 9.7 % of the column pairs tested); only "≤" holds, it was used only in the safe
  direction, the author's test used the true q; the range b ≥ 4 restored in the summaries; the pinned clause
  carries b ≤ 10⁸ and starts at 172 (168 has three prime factors); Theorem L″'s "≥ 14" is 13.9, enough; the
  list of bases with three prime factors corrected; the remark on b ≤ 10⁸ relabelled as a remark on the method.
- **Tests, three hands** (counts from the reports; say exhaustive or not): the author: S2″ at 563,553 column
  pairs of 21 sets, largest ratio 0.0181, and the core of the graph lemma on 29.0 million closed rectangles of
  13 sets; the referee: S2″ at 1,312,696 column pairs (17 runs, the true q and the printed q), the core of
  Corollary I″ at 3,360,713 closed column sets of seven sets in both readings, the (30, 2) example from the
  definition, the scan and the pinned list equal to the author's; the auditor: S2″ at every column pair of 16
  sets with both q (worst ratio 0.01807 at (21, 2)), the core on about 2.8 million closed rectangles of six
  sets, the scan to 3000 equal to the author's. 0 failures everywhere. Mutants: per the reports (none of the
  main-term constants is in reach; say so).
- **What it means inside the line** (the referee's section, in its words where possible): the size bound (M)
  with constant 1000 now holds at every pinned base from 172 to 10⁸ with e = 1 and at most two prime factors,
  beside the primes from 193 (C4.19); missing: three or more prime factors, the bases below 172, composite
  bases above 10⁸; nothing about conjecture 4 follows; the conditional verdict of C4.5 stays conditional.
- **Slips, one clause each:** the author (two early looks at a run; draft constants rounded the unsafe way,
  corrected by its own bc check before the report); the referee (one early look; clock readings while waiting,
  six in all); the auditor (its own attempt written into the report only afterwards; one rerun; one corrected
  estimate); the director's brief quoted the claim with b ≥ 2.
- Times: from the plan entries (author 01:20 to 02:00 UTC with one interim; referee and auditor from 02:07 UTC;
  the audit's verdicts written at 02:12:26 UTC, before it opened the referee's report at 02:17:07 UTC).

## 2. Dated pointers (public entries)

- C4.19, at "What is left" / "composite bases" (limits or the open list of the entry): "[2026-12-26: composite
  bases with at most two distinct prime factors up to 10⁸ are covered for long blocks in C4.20; three or more
  prime factors stay open]". At most two pointers.
- C4.13 (the explicit family at b = 21 and further composite bases), if it says that no size bound is known at
  composite bases: one pointer to C4.20. Otherwise none.

## 3. The public copy

- COPY entries in the manner of C4.19's: `W3/C4-M17.md`, `W3/C4-M17-REFEREE.md`, `W3/C4-M17-AUDIT.md`, the folders
  `W3/c4m17/`, `W3/c4m17-ref/`, `W3/c4m17-aud/` (my lint of all six before the author's notes: 0 hits for model
  names, login names, home paths, the platform's name and the allocation ID; no file above 100 KB; no binary;
  run yours after the notes and tell me the counts). Not the briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.20; the e = 1 sentences made current in at most
  two sentences (prime bases from C4.19; now also bases with at most two distinct prime factors up to 10⁸ for
  long blocks, at the program's parameters every such base from 172 on; three or more prime factors, short
  blocks and the conjecture itself open). The table stays 12 lines; conjecture 4's line stays "open".
- `PUBLIC/OPEN.md` (I edited it at 02:14 UTC today: read it as it stands and keep my block "High-value targets"
  and the items P16 and P17): (i) in the block, item 2: replace its last sentence ("Composite bases with at
  most two prime factors are under check here; nothing of that is recorded.") by the recorded state: the bound
  stands at prime bases (C4.19) and at bases with at most two distinct prime factors up to 10⁸ (C4.20), for
  long blocks; (ii) item 2(g), 4: "What is left" made current (three or more prime factors; block lengths
  below the thresholds; composite bases above 10⁸; the 51 pinned composite bases up to 152 with at most two
  prime factors and the nine pinned primes below 193); (iii) P16: add after "(C4.19)" that the same holds at
  bases with at most two distinct prime factors up to 10⁸ (C4.20), and that at three prime factors one class
  is not forced in real closed rectangles at (30, 2) (C4.20); (iv) P17: add the composite counterpart in one
  clause (the 51 pinned composite bases up to 152 with at most two prime factors; b above 10⁸). The header's
  time from `date -u`.
- `DEAD-ENDS.md`: one line if the reports support it: at three or more prime factors the passage from pairwise
  large common factors to one class fails (the example); otherwise nothing.
- `RESULTS.md`: only if its conjecture-4 lines name the state at e = 1.
- No sentence may suggest that conjecture 4 is settled or nearer to settled, that (MF) or (M) is proved at
  every base, for every s, above 10⁸ or at three prime factors, that Theorem M″ was tested on data, or that the
  conditional verdict of C4.5 has become unconditional. The name of the result is never shortened to "(M) at
  composite bases".

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; audited once; not in Lean), P's `README.md` state
lines, the status document's next revision (usage for it: all-models 48 %, Fable 43 % at 02:19 UTC,
256.5 M units). Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-26b.md`;
before-copies in `RECORDER-SCRATCH/before-2026-12-26b/`. Stage only; I read the staged diff and publish. The Lean
package's public lines are those of round 131 (11 hypotheses) and do not change; the package file count
stays 1,810. **Do not touch** `contrib-checks/pr160/`, `pr162/`, `pr164/`, `compile-2026-12-26/` or the
assignments file of today: six referees are working there, and `PUBLIC/publish.py` excludes them (leave that
line of its exclusion list as it is). Three pull requests (160, 162, 164) are under check: record nothing of
them in this round.
