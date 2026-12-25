# Clerk note 133 (director, 2026-12-25): conjecture 4 at e = 1: two second-difference identities at every base; three prefixes confine the columns and three columns confine the prefixes; a bound of the wanted shape for rectangles with a tight cluster of prefixes; no general exponent below s + 4/3: entry C4.16

One further report of the author of C4.8 to C4.15, refereed once by the same referee. One entry, C4.16, above
C4.15, and one dated pointer inside C4.15. Sources (the authority; follow them where my lines differ, and tell
me where they do):

- `W3/C4-M13.md` (files `W3/c4m13/`), with its dated notes after the referee (section 5 of this note);
- the referee: `W3/C4-M13-REFEREE.md` (files `W3/c4m13-ref/`): its §1 (verdicts), §4 (its tests), §6 "What the
  record may state", and §5 (its three opinions, to be labelled as opinions);
- the plan entries of 2026-12-25 from 19:26 UTC on that name leg 13 (times measured from the sessions' logs).

## 1. `EXPERIMENTS.md`: new entry C4.16 (newest first, limits first)

- **Title, in substance:** Conjecture 4 at e = 1: second differences of the window give two identities at every
  base and every block length, with no hypothesis on fibres or primality; three prefixes confine their common
  columns and three columns confine the prefixes (Lemmas Y3, X3); a bound of the wanted shape,
  |X||Y| ≤ C·b^(s+1/3), for prime-base rectangles whose prefixes contain a tight cluster; no exponent below
  s + 4/3 in general (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a
  refutation of conjecture 4; not in Lean).
- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved: the best exponent proved for
  |X||Y| in general at prime bases is still s + 4/3 (Proposition U of C4.14). Corollary Y3\* covers only
  rectangles whose prefix set has 2⌈b^(1/3)⌉ + 1 prefixes within C₀·b^(1/3); Theorem S2 leaves an average gap of
  at least (b − 1)/30 between prefixes, so such a cluster is not forced. At composite bases the lemmas hold
  but give no bound on the size of a rectangle (Theorem S2 is proved at prime bases only). The director's
  sketch of a general bound b^(s+1/2) (and b^(s+7/15)) was NOT proved and stays [J]; the report says where it
  breaks and the referee agrees. Lemmas Y3 and X3 say nothing when their clusters overlap, and their counts
  exceed the trivial bound much earlier (section 5 for the exact wording after the referee). Refereed once,
  not audited. Not in Lean.
- **Where it comes from, in one sentence:** the director proposed second differences (the two identities in
  unreduced form, checked by hand) and a sketch of a trade-off; the author proved the identities in a
  stronger, reduced form, proved the two lemmas and two corollaries, and showed where the sketch fails.
- **The statements, each with the referee's verdict** (copy, do not paraphrase): Lemma 1; the weights;
  **Identity 1 and Identity 2 in full**; **Lemma Y3 and Lemma X3 in full** (Q, Λ, w; the exact count; the
  simpler second form; when they say nothing, in the corrected wording); **Corollary X3\*** and **Corollary
  Y3\* in full** with their constants (3500 at C₀ = 4); that the bound on |Y| in Corollary Y3\* holds at every
  base and that primality, s ≥ 2 and |Y| ≥ 2 enter only through Theorem S2; that every constant is absolute, so
  Corollary Y3\* is a statement of the form (MF) for its class also at the pinned parameters (s about b/10);
  that mixed differences of order two in both variables vanish identically (third differences add nothing).
- **[computed]** (section 5 for the referee's final numbers): the author's tests (`id13.c`, 15 sets, b = 2 to
  30, s = 1, 2, 3, 6: 0 failures of the four statements, the largest true/bound 0.25, the mutants fail; Lemma
  X3 not run by the author where B > 125); the referee's own programs from the pinned definition (its sets,
  Lemma X3 over every triple of columns at sets with B > 125, the two family checks by program: b = 21 with
  the bound 809 against 2 columns, b = 24 with the bound 328 against 82 prefixes); the leg-12 record triples
  make Lemma Y3 vacuous (their gaps are too large), said as such.
- **Where the sketch breaks**, in the report's three points and the referee's verdict on each (two sentences
  in all).
- **What is left at prime bases, s ≥ 2**, in the referee's exact form (its §5 (i)): |Y| > C·b^(1/3),
  |X| > C·b^(s+1/3)/|Y|, every triple of X has Lemma Y3's count at least |Y| and every triple of Y has Lemma
  X3's count at least |X|; the author's list (no tight cluster in X; no triple of Y with both gaps in
  [B^(1/3), 2B^(1/3)] with |X| above Corollary X3\*'s bound) is sufficient, not complete.
- **The referee's own two statements** (its §5 (ii); section 5 of this note says who has read them): the gap
  law and the bound |X| ≤ 140·b (the constant of section 5) for three columns in arithmetic progression with
  difference k, B/4 ≤ k² ≤ 4B, at every base and every s; consequence for that class only: |X||Y| ≤ 140·b^(s+1). Label exactly as section 5
  says; if the second reading is not in, they are "the referee's, read by no second reader".
- **Opinions, labelled** (the referee's §5, at most three sentences): dense Y does not reach (MF) by these
  lemmas (Lemma X3 never gives less than about 8(b − 1)); the hard region includes dense Y with |X| between
  b^(1/3) and 8b; leg 14 should aim at |X| ≤ C·b^(s+1/3)/|Y| for two-fibre rectangles by a two-dimensional
  exponential sum, or at the pure third difference in y for the number of runs of a pair.
- **What is open, exactly:** (MF) at prime bases outside the class of Corollary Y3\*; any bound below the
  trivial one at composite bases; and from C4.15: (NF′) (in doubt), the trade-off statement (an aim), the pair
  count; from C4.14: (MFp), (F0), composite bases and s = 1 at e = 1, the second family, (MC′), a bound uniform
  in t for columns in (B/t)ℤ.
- **Times** (measured): author 19:26:57–19:39:46 UTC (19 tool results) and its session for the dated notes
  (section 5); referee 19:44:00–19:50:01 UTC (14) and its last (section 5). The referee read the report whole
  and neither the director's lead nor the author's files. Slips in one clause each: the author's first run
  used the unreduced forms (outputs kept in `c4m13/unreduced/`, that source overwritten); the referee's, if
  its report names any.

## 2. Dated pointer (public entry)

- C4.15, where the trade-off statement |X| ≤ C·b^(s+1/3)/|Y| is named as the aim and where it says that no
  theorem about (MF) is proved: "[2026-12-25: for rectangles whose prefixes contain a tight cluster the bound
  b^(s+1/3) is proved, see C4.16; in general the exponent s + 4/3 stands]". One pointer; nothing else in C4.15
  changes.

## 3. The public copy

- COPY entries in the manner of C4.15's: `W3/C4-M13.md`, `W3/C4-M13-REFEREE.md`, the folders `W3/c4m13/`,
  `W3/c4m13-ref/` (my grep for login names, home paths, model names, the platform's name and the allocation
  id, the size and the binary check: section 5; run yours and tell me the counts). Not the briefs.
- `PUBLIC/README.md`, section of conjecture 4: label C4.5–C4.16; the e = 1 sentences made current in at most
  two sentences: second differences give identities and confinement lemmas at every base; for prime-base
  rectangles with a tight cluster of prefixes the bound of the wanted shape is proved; in general the
  exponent s + 4/3 stands and a bound trading prefixes against columns is still what is missing. The table
  stays 12 lines; the row of conjecture 4 changes only its label if it carries one.
- `OPEN.md`, the conjecture-4 item: the residue of section 1 in one sentence; the aim unchanged.
- `DEAD-ENDS.md`: one item if you judge it one: "a general bound b^(s+1/2) from one well-chosen triple on each
  side (Lemmas Y3, X3 with pigeonhole)": the triples need not exist (the report's §3). Our routes fail; do not
  write that the bound is false.
- `RESULTS.md`: only if its conjecture-4 lines name the latest entry or the state at e = 1; keep to the
  current-state rule.
- No sentence may suggest that conjecture 4 is settled, that (MF) is proved or refuted at any base, or that
  the cluster hypothesis of Corollary Y3\* holds in general.

## 4. The usual lines

JOURNAL (one line), LEDGER (the unit: written; refereed once; not audited; not in Lean), P's `README.md` state
lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-25l.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-25l/`. Stage only; I
read the staged diff and publish. The Lean package's public lines are those of round 131 (11 hypotheses) and
do not change; the package file count stays 1,810.

## 5. The last hand-backs (added by me when they are in)

- **The referee's final report** (`W3/C4-M13-REFEREE.md`, 310 lines; files `W3/c4m13-ref/`, 10; its sessions
  19:44:00–19:50:01 UTC, 14 tool results, and 20:23:39–20:25:02 UTC, 10): **no finding; every [P] statement
  proved** (its §1 table and §6). One wording correction, now in the author's notes: Lemmas Y3 and X3 say
  nothing "when" (not "exactly when") their clusters overlap (g₁ + g₂ ≥ hB/4, resp. h₁ + h₂ ≥ kB/4); the counts
  exceed the trivial bound already when 3Q ≥ bB (resp. 3Q′ > bB²); the lattice condition can still bind there
  (its b = 21 example: only δ ≡ 0, ±6 mod 49).
- **The referee's tests** (its §4, the table there is the authority; its own programs `id3.c`, `fam13.c`, exact,
  from the pinned definition): 20 sets, prime and composite bases, s = 1 to 8, seven of them with B > 125 (up
  to B = 625); 0 failures of every statement (Identities 1 and 2, Lemma Y3, Lemma X3 over EVERY triple of
  columns, up to 40,495,000 triples in a set, Corollary Y3\*'s bound on |Y| in 6,729 cases, Corollary X3\* in
  166,759 cases). Sharpness: Lemma Y3 largest true/bound 0.231 at (b, s) = (7, 1); **Lemma X3 0.500** at
  (12, 2), (6, 3), (21, 2), (24, 2), each time at columns 0, B/k, 2B/k (a progression through the column 0, a
  class inside one fibre); so the author's "at most 0.25" is true of the author's sets (B ≤ 125) only: say
  both. The two corollaries are far from sharp (at most 0.026 and 0.002). The family checks by program: b = 21,
  s = 2: the triple 442, 460, 505 has exactly the common columns 147, 294 (bound 809); b = 24, s = 2: the
  largest class with equal windows at 64, 192, 320 has 82 prefixes (bound 328). Mutants: Identity 1 with half
  the interval fails in every set, Identity 2 in 15 of 20; **the referee's own mutants of Lemmas Y3 and X3 (w
  halved) fail nowhere** and are reported by it as non-failing (the author's one-cluster mutants do fail in
  the author's runs): say so, in one clause.
- **The author's dated notes** (session 19:51:06–19:53:20 UTC, 16 tool results; `W3/C4-M13.md` now 231 lines;
  notes at ll. 32, 83, 96, 102, 154): "exactly when" → "when" (three places); its list of the rectangles left
  is sufficient, not complete (it agrees with the referee's exact residue); and its check of the referee's
  two statements (next item). The referee read the five notes afterwards: right.
- **The referee's two statements, and who has read them:** stated by the referee in its §5 (ii) from Lemma X3
  and Identity 1; checked by the leg's author as a second reader (note at l. 102), who proved a smaller
  constant; the referee then confirmed the author's constant; the director recomputed the constants. No
  third party has refereed them: record them as "[P], two readers (the referee and the author, in exchanged
  roles), not separately refereed".
  - *Gap law:* for three columns with common windows on X′, every difference d of two prefixes of X′ has
    d < w′ or d > Λ′ − w′ (both strict); nothing when Λ′ ≤ 2w′.
  - *Three columns in arithmetic progression:* y, y + k, y + 2k with B/4 ≤ k² ≤ 4B give
    |X′| ≤ 24·(16b/3 + 1) = 128b + 24 ≤ 140·b at every base b ≥ 2 and every s ≥ 1 (empty for B ≤ 3); so a
    rectangle whose Y contains such a progression has |X||Y| ≤ 140·b·|Y| ≤ 140·b^(s+1): exponent s + 1 for
    that class only, at every base (a first bound below the trivial one at composite bases, for a class:
    say exactly that and no more). Use 140·b; the referee's first constant 165·b is superseded. Lemma X3's
    bound is always above 8(b − 1) − 8/B, so Lemma X3 alone cannot reach (MF) when Y is dense.
  - The author's short run `ap13.c` (every column triple of this form at the 14 sets with B ≤ 169): 0
    failures, the largest true |X′| is 11 at (12, 2).
- **Opinions (the referee's §5, labelled):** as in section 1 of this note, with 140·b.
- **My lint after the last hand-backs:** `W3/C4-M13.md`, `W3/C4-M13-REFEREE.md`, `W3/c4m13/` (56 files with the
  subfolder), `W3/c4m13-ref/` (10 files): 0 hits, no file above 100 KB, no binary. Run yours and tell me the
  counts.
- Nothing of either agent runs on the M4 (their statements).
