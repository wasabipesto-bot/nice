# Clerk note 124 (director, 2026-12-25): conjecture 4, rectangles with a carry at e = 0: entry C4.8

One line of four reports by one new author, each refereed once by the referee of C4.6 and C4.7: one entry.
Sources (the authority; follow them where my lines differ, and tell me where they do):

- `W3/C4-M.md` (files `W3/c4m/`), referee `W3/C4-M-REFEREE.md` (files `W3/c4m-ref/`);
- `W3/C4-M2.md` (`W3/c4m2/`; with the dated repair notes), referee `W3/C4-M2-REFEREE.md` (`W3/c4m2-ref/`);
- `W3/C4-M3.md` (`W3/c4m3/`), referee `W3/C4-M3-REFEREE.md` (`W3/c4m3-ref/`);
- `W3/C4-M4.md` (`W3/c4m4/`), referee `W3/C4-M4-REFEREE.md` (`W3/c4m4-ref/`);
- the plan entries of 2026-12-25 from 02:21 UTC on "C4M" (times of every leg and referee job, measured from
  the sessions' logs).

Two things are still moving and do NOT hold you up: the author adds one dated note to `W3/C4-M3.md` (the
rewording of Proposition R's closing remark, which the referee of the fourth report asks for), and the
referee appends the results of two finished runs to `W3/C4-M4-REFEREE.md`. I check both before publishing;
write the entry from the verdicts as they stand.

## 1. `EXPERIMENTS.md`: new entry C4.8 (newest first, in the form of C4.7: limits first)

- **Title, in substance:** Conjecture 4: at e = 0 the size bound holds for EVERY rectangle on which the window
  is a function of the suffix alone, with or without a carry, at every prime-power base (Theorem MP); at
  composite bases it holds outside the "very hard" triples (Corollary Z1′) and is otherwise reduced to one
  counting statement (VH) about a quadratic congruence; the loose end of C4.7 at pinned b = 26 is closed
  (ours; written; four reports by one author, each refereed once with the referee's own programs; NEITHER a
  proof NOR a refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions; the statement (Q) is untouched. Everything proved
  here is at e = 0. Composite bases: (VH) is open (the author's and the referee's [J]: plausible; exact
  counts to b = 2310 show no growth). e = 1: not covered; the author's diagnosis is that the block argument
  fails at its first step (Theorem S0 (a)), and the referee notes the count gives only b^(s+e) there. One
  author, one referee, no Lean. What the line is FOR (C4.5 to C4.7): a rectangle beating b^(s+e/3) would
  reopen the sampling route towards a conditional refutation; at e = 0 and prime-power bases that door is
  now closed for every rectangle on which the reduction applies.
- **The loose end of C4.7:** the pinned b = 26 rectangle 326 × 2, Y = {0, 338}, contains no carry (one cube
  class per column; (C\*) but not (C)): author and referee, each with its own program; Theorem T\* covers
  it and (J2)'s constant is not affected. The largest carry rectangle at pinned b = 26 is 26 × 3 (the author;
  the referee confirmed that it carries, not that it is the largest).
- **The statements, each with the referee's verdict and, where the referee gives one, its sentence** (copy
  the statements from the reports and the "record may state" sentences from the referee reports; do not
  paraphrase a theorem): from the first report Lemma 0 (the lift), Lemma LY, Corollary LY0 (with "≤"), Lemma
  AF, Theorem G0, Theorem S0, Lemma AB, Corollaries C0 and C0′, Proposition LT, Theorem S0+, and "(M0-cc)
  gives (M) at e = 0 with constant 17.1 + C"; from the second Lemma K, Theorem NB1 as repaired, Corollary
  NB1′, the statement on where hard triples occur (with h_b); from the third Proposition R, Lemmas R and W,
  Theorem KP with its three constants, **Theorem MP**; from the fourth Lemma Z, Theorem Z1, Corollary Z1′.
  Give Theorem MP and the open statement (VH) in full and in the referee's quantified form; the others may
  be one line each.
- **Defects found by the referee and repaired** (say each, with the counterexample): LY0's "=" for "≤"
  (b = 7, s = 1, prefixes 1, 2, 6); the false clause of NB1 for g < P (b^s = 256, prefixes 181, 228, 240,
  Y = {0, 169, 170, 171}; the true bound 2(P − 1) + g < 6D); h_b for h; the misattributed data lines. Also the
  referee's finding that blocks of three or more prefixes occur nowhere in its exhaustive ranges, which
  turned the first report's missing statement into the question the later reports answer; and the
  director's relaxation (any absolute bound C₀·D suffices), proved by the author as Proposition R and
  confirmed by the referee.
- **[computed]**, author and referee separately, with ranges and "exhaustive or not" as the reports state
  them; the mutation tests; what the referee did NOT cover (its four lists); the authors' cautions (Theorem
  MP was not tested on rectangles by the author; the referee did test it, at 35 prime-power sets).
- **Times** (from the plan): author 02:21–02:59 UTC, then three further legs of about 18, 7 and 7 minutes;
  referee 03:00–03:17, 03:40–03:47, 03:50–04:02 UTC and a fourth job of about 5 minutes. Say them; short
  referee jobs are part of the record. The director compared each referee report's "read whole" with the
  session's log: they agree.
- **C4.7** says of the 326 × 2 rectangle "Nobody checked whether …": that is no longer the current state.
  Rewrite that sentence to the current state with a pointer to C4.8, and C4.7's open statement (M) /
  (T′_carry) likewise (proved at e = 0 for prime-power bases, C4.8; otherwise open).

## 2. The public copy

- COPY entries, in the manner of C4.7's: the four reports, the four referee reports, and the eight file
  folders (about 1 MB in all; no file above 1 MB). Not the briefs (`W3/BRIEF-C4M*.md`; the `W3/BRIEF` guard
  holds). Lint every lifted file and folder (login names, absolute home paths, model names, the platform's
  name, the allocation id; "the M4" only). My own grep over the reports and folders found none. Compiled
  binaries, if any sit in the folders, are not published: check for files without a source extension.
- `PUBLIC/README.md`: row 4 and the section of conjecture 4, rewritten to the current state (conjecture 4
  stays the one open conjecture; the line now reaches C4.8; at e = 0 and prime-power bases the size bound is
  proved for every such rectangle; composite bases and e = 1 open). The table stays 12 lines. `OPEN.md`: the
  conjecture-4 item brought to the current state in the same way. `DAN12/README.md` row 4 if it carries the
  state.
- No sentence may suggest that conjecture 4 is settled, or that Theorem MP bears on its truth.

## 3. The usual lines

JOURNAL (one line), LEDGER (the unit: refereed once, written, not in Lean), P's `README.md` state lines, the
status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25c.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25c/`. Stage only; I
read the staged diff and publish.
