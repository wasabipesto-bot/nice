# Clerk note for recorder round 107 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 106 is published (`cbcc309`) and synced. Read the plan's "State" entries from 06:10 UTC on. The source
reports and their referee reports are the authority for every number and wording; where this note and a source
differ, the source wins and you say so in the hand-back. Nothing below is in Lean. No status of the twelve
conjectures changes (conjecture 4 stays open). An item is recorded only when its line under "Ready" says READY.

## Entries for `EXPERIMENTS.md` (newest first; the IDs are suggestions, keep the record's numbering)

1. **SL.4 Single labels prescribed once: the count is within 7·b^(−δ/2) of the model for up to b^(1/3−δ) labels, and
   the open averaged statement (TBA) holds with the constant 6 (ours; a written proof; refereed once, two defects
   in the size conditions found by the referee and repaired, the repaired places read again by the referee; not
   in Lean).** Sources: `W3/P4-TBA.md` (the author's text; its State bullet of 06:21 UTC lists the repaired places),
   `W3/REFEREE-P4-TBA.md` (the verdict table, the two defects with the counterexample to Theorem U4 as first
   written, the computed thresholds, what was not covered, and its last section "Confirmation of the repairs"),
   files `W3/pa/`, `W3/pa-ref/`. Record, in the referee's wording: Corollary U4 (proved as stated); Theorem U4
   (under (S₄) (i)–(viii)); Theorem TBA (for b ≥ b₆(δ); "(TBA) of P4T §5.1 holds with C_A = 6" for b ≥ b_A(δ));
   Proposition 5.1 (the bound for b ≥ b₅(δ); its weighted form is [J], not proved). Say what it rests on: the
   record's own lemmas taken with their referees' verdicts (list them from the referee's part 2), two Lean
   statements (`invTop`, `linear_sum_bound`) read in source, line E's Proposition X read but not re-derived. Say
   what the computations are and are not: exact chains of exponents and constants; toy-size tests of two
   mechanisms that "support only the shape" (the lemmas are empty below X = 2^226 and b = 2^100); no numerical
   test of either theorem. The thresholds are effective, not numbers: give the referee's computed sizes
   ((S₄) from log₂ b = 24.07/δ; §5.3 from log₂ b = 1090, 2110, 7657, 30813 at δ = 0.3, 0.2, 0.1, 0.05) as its [C].
   `PUBLIC/OPEN.md` (P4): current state only: what SL.4 adds to SL.1–SL.3 (the upper side for labels prescribed
   once up to b^(1/3−δ) labels; (TBA) no longer open) and what stays open (read §6 and §8 of the author's text:
   its own list). Where SL.3 or the README call (TBA) open: the current state, with a dated "[Superseded …]" note
   in the older entry as you did for TB.6 to TB.8.

2. **TB.12 The product bound of Conjecture T for b = 2q at every depth for every prime 5 ≤ q ≤ 61, hence, with
   TB.11, for EVERY prime q ≥ 5 (ours; a written proof plus five exact integers per prime; refereed once, the
   integers recounted by the referee's own program; not in Lean).** Sources: `W3/P1T-SMALL-PRIMES.md` (Theorem 3,
   Corollary 4, Lemma D, Proposition H, the table of §2.3; §3 Lemmas V, W, W4; §4 the full tree of b = 26),
   `W3/REFEREE-P1T-SMALL-PRIMES.md` (the verdict table; its own programs and what they share with the author's:
   nothing; the 144 integers; the ratios; what Theorem 3 rests on; §4's check; not covered), files `W3/pt2/`,
   `W3/pt2-ref/`. Record in the referee's wording: T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for 5 ≤ q ≤ 61 and every
   1 ≤ k ≤ q; the largest ratio of the bound to T_1·P_k per prime (0.871 to 0.920 at the nine primes 13 to 43); what
   it rests on (written: Lemma D, Proposition H, and P1T Lemma 2, Lemma 3′, Theorem C from the record; computed:
   the depth-4 integers, by three programs of two authors, and the exact evaluation, done twice; nothing in Lean).
   **The level-by-level inequality T_(i+1) ≤ (b − 2i)·T_i is NOT part of this entry**, except at b = 26, where the
   full exact tree is counted (T_1 … T_13; say from how many programs each of them comes, in the referee's
   words). Lemmas V, W, W4: recorded as proved and refereed, with the sentence that Theorem 3 does not use them,
   and what they give (the pure accounting closes at eight of the nine primes and fails at q = 13).
   `PUBLIC/OPEN.md` (P1): current state only: the product bound for b = 2q holds for every prime q ≥ 5 at every
   depth (TB.11 for q ≥ 47, TB.12 for 5 ≤ q ≤ 61); remove "the product bound at q = 13 … 43 for depths 6 to q" from
   the open list; the per-level items stay open as they are (level 5 at 71 ≤ q ≤ 139, the gaps below the
   thresholds, the levels outside Theorem 2's ranges, 2q², other composite bases). A dated "[Superseded …]" note
   in TB.11 where it lists the nine primes as open. The README sentence on the tree bound: one short clause.

3. **C4.3 Conjecture 4, partial results on the pinned statement: the join test as four conditions, the dense
   regime reduced to one open window query, and explicit families of valid lists with empty output (ours;
   written; refereed once with the referee's own transcription of the pinned definitions and its own counts;
   repairs applied; NOT a proof or a refutation of conjecture 4; not in Lean).** Sources: `W3/C4-PROVE.md`,
   `W3/REFEREE-C4-PROVE.md`, files `W3/c4a/`, `W3/c4a-ref/`. Record: Lemma 1.1; Propositions 2.1, 2.2, Corollary 2.3
   (as repaired; operation counts in a word model, not statements on the pinned machine: the referee's list of
   what a pinned-model statement would still need); Propositions 3.1, 3.2, Corollary 3.3 (conditional on its two
   leads); Theorem K with the referee's remark (it does not reduce all of conjecture 4: inputs with
   b^(k′/δ) < M < b²·4^b stay uncovered); Lemma W, its corollary, Theorem W′, Propositions W″, W‴; the exact counts
   Q and Z (which bases are counted by two programs, which by one); the exhibits. As [J], labelled so: the growth
   e^(0.051b) of the window factor, the failure of the tree join for large b, the routes of §5. The README's
   section of conjecture 4: one current-state bullet (open; what is proved about the pinned statement; the open
   object: the window query; nothing said about a refutation: the other side's report is not in). No row of the
   table changes. `PUBLIC/OPEN.md`: where conjecture 4 or the listing face is described, the current state.

## Other files

- **Exclusions in `PUBLIC/publish.py` to lift, each only with its item:** item 1: `W3/P4-TBA`, `W3/REFEREE-P4-TBA`,
  `W3/pa` (this prefix must not catch anything else: check); item 2: `W3/P1T-SMALL-PRIMES`,
  `W3/REFEREE-P1T-SMALL-PRIMES`, `W3/pt2`; item 3: `W3/C4-PROVE`, `W3/REFEREE-C4-PROVE`, `W3/c4a` (NOT `W3/c4b`,
  NOT `W3/C4-REFUTE`, NOT `W3/BRIEF-C4`: they stay excluded, and so does the new `W3/TL-2Q`, `W3/tl2q`).
  Binaries, object files and caches are skipped (`W3/pt2-ref/rref`, `__pycache__`, any compiled `count_small`,
  `ref_count`): check the staged tree for them.
- **Names and paths:** `W3/C4-PROVE.md` and others name the M4's login in their State sections (the form
  `user@host`): the published copies must not contain the login name or an absolute home path; transform as you
  did before (the folder is written `~/claude/<name>/`) and run the lint on the staged tree. No AI model name in
  any generated or published file. The platform's name stays out.
- The package pin (`_PIN`, the prefix `F12S/conj12s/`) STAYS in this round (the integration audit's verdict is not
  in). `Z12/` stays excluded whole.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line per item. Status tables stay concise (12 rows, 12 sections).
- Hand back: the log, the staged lint result, the dry-run result, the README counts (12 and 12), the package
  check (`git status --short F12S/conj12s` empty, 239 files), and for each item whether it was recorded. Do not
  push.

## Ready

- Item 1 (SL.4): see the director's message that starts this round.
- Item 2 (TB.12): see the director's message that starts this round.
- Item 3 (C4.3): see the director's message that starts this round.
