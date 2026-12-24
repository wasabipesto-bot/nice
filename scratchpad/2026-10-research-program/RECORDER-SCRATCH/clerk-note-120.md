# Clerk note for recorder round 120 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 119 is published (`bd48262d`) and synced (`d5596ac0`). Read the plan's "State" entries from the one that
starts "C4QW: the author is back" to the newest. One item: **a new entry for the two reports `W3/C4-QW.md` and
`W3/C4-QX.md`, both refereed**, with the corrections to C4.6, C4.5 and the status files. The reports and the
referee's reports are the authority; where this note and a source differ, the source wins and you say so. Each
report carries a dated director's note at the head of its State section with the referee's wording points. The
package pin STAYS (1,319 files). **Nothing about rounds 13, 14 or 15 in any file** (since your last round
`PUBLIC/publish.py` has four more guard prefixes of mine for round 14: keep them). The line on conjecture 4
has stopped: no leg is in progress, so the rewrite rule of round 119 for the folder name `w3-c4qw` is no longer
needed once `W3/C4-QW.md` is published: remove it and check the referee report's last line reads as its source.

## Entry for `EXPERIMENTS.md` (newest first; the record's numbering; the ID is a suggestion)

**C4.7 Conjecture 4: every rectangle on which the window is a function of the suffix alone carries the reduction
of Theorem P (Corollary P\*); the size bound holds for every rectangle with the translated congruence (C\*)
(Theorem T\*, both sides at least 2); what stays open is the bound for rectangles that contain a carry
((T′_carry), equivalent to the statement (M)); no family beating b^(s + e/3) in an exact search at small
parameters; the two inequalities tried for the carry case cannot reach the exponent (ours; written; two reports
by one author, each refereed once, slowly, by the referee of C4.6 with its own programs; NEITHER a proof NOR a
refutation of conjecture 4; not in Lean).**

Sources: `W3/C4-QW.md` (files `W3/c4qw/`), `W3/C4-QW-REFEREE.md` (files `W3/c4qw-ref/`), `W3/C4-QX.md` (files
`W3/c4qx/`), `W3/C4-QX-REFEREE.md` (files `W3/c4qx-ref/`). Limits FIRST: conjecture 4 open in both directions;
(Q) untouched; (T′_carry) NOT proved (the author's [J] (J2) that carry rectangles obey C·b^((s+e)/2) is a
judgement from data); the searches are exhaustive only at small parameters (pinned b ≤ 24, 25 for one row, and
the virtual sets named in the report; nothing at pinned s ≥ 3); the conditional verdict of C4.5 is not extended
by any [P] statement; one author, one referee, no Lean. Record, in the sources' wording (use the referee's "the
record may state" sentences where they exist):

- **From `W3/C4-QW.md`:** the conditions (W), (W\*), (C\*) and (C) ⇒ (C\*) ⇒ (W\*) with the window formula;
  **Corollary P\***; **Theorem T\*** with its hypotheses (both sides ≥ 2; every b ≥ 7 and every virtual
  (b, s, e)), its constants (18.72; 4·3^(2/3) when e = 0), the proof idea in one clause (translation to
  differences; Theorems C and R never use the ranges), and the referee's wording defect ("T\* contains T′" only
  for both sides ≥ 2; |Y| ≥ 2 cannot be dropped: X × {0} at b = 13824); **Lemma A** (a carry is a nonzero
  residue of size strictly below U, sharp); **Lemma B**; **Corollary D** (the factor m; needs |Y| ≥ 2);
  **(T′_W\*) ⟺ (T′_carry)** with the constant max(C, 18.72). [computed], the author's: the exact search and its
  ranges, the largest ratios (1.80 at virtual b = 5; 1.14 at pinned b = 7; otherwise at most 1.00; not growing),
  the maxima being translated separated families, carry rectangles below 4.1·b^((s+e)/2), m up to 50 and when it
  is large. [computed], the referee's: its ranges, the translated classes of kind (R-L) (up to 11,988 at b = 63,
  largest ratio 0.47), m up to 81, Corollary P\* on the (W\*)-not-(W) rectangles, every mutant. Not covered (its
  list).
- **From `W3/C4-QX.md`:** **Lemma Q** in full (the exact second difference, and the bound 2U(y₃ − y₁) in a
  (W\*) rectangle); **Proposition L** as the referee qualifies it (the two inequalities, AS PER-PAIR SIZE BOUNDS
  with absolute constants, give b^(13s/9 + 2e/3) at best and cannot go below b^(19s/15 + 2e/3), so in that use
  they cannot give (T′_carry); it does not rule out using the first through the sets it bounds); Proposition K
  (trivial, one clause); [computed]: the first inequality within 1.23 of its bound in the data and unproved; the
  second FALSE with constant 1 (virtual b = 120, s = 1, e = 0: the suffix pair 50, 70 shared by all 119
  prefixes; confirmed by the referee from the definition, ratio 1.743); the pinned b = 25 rows of the earlier
  search (best (W\*) rectangle 67 × 2, ratio 0.073; best (W) 24 × 5, 0.066); the referee's tests of Lemma Q (15
  parameter sets, 12.1 million triples, two mutants). **The open statement (M)** in the referee's quantified
  form, equivalent to (T′_carry) given Theorem T\*; what is missing, in the author's words.
- **The pinned b = 26 rows** (the author's run ended after its hand-back; the director's copy
  `W3/c4qx/runA.final.out` and the second director's note in `W3/C4-QX.md`): quote the two rows; both below
  b^(s + e/3); say that nobody checked whether the 326 × 2 rectangle contains a carry, and that if it does the
  constant 4.1 of the judgement (J2) is exceeded there (4.92). So wherever the entry or a status file would say
  "carry rectangles stay below 4.1·b^((s+e)/2)", say "in the rows up to b = 25" and add the b = 26 row.
- **Who checked what; not covered; slips** in one clause each. **The director's leads:** of the four given for
  the carry case, the second is false as stated and the first two cannot reach the exponent as size bounds; the
  director's decision: the line stops here.

In entry **C4.6**: at its sentences that name (T′_W) as the open statement, one dated bracket: "[2026-12-24,
C4.7: proved for the translated congruence (Theorem T\*); the reduction holds under the weaker condition (W\*);
open: rectangles containing a carry, (T′_carry)]". In entry **C4.5**: the two brackets of round 119 end "what
remains open is rectangles with equal windows without the congruence": add "(see C4.7)". Nothing else changes.

## Status files (current state only; short lines)

- `PUBLIC/DEAD-ENDS.md`, the item "Proposition E on separated families": its last clause becomes the current
  state: the bound holds for every rectangle with the translated congruence (C4.7) and is open only for
  rectangles containing a carry (no such rectangle near the bound in an exact search at small parameters). Add
  one short item: "two per-pair inequalities for the carry case" (points close to a parabola; its dual): as size
  bounds they stop at b^(19s/15 + 2e/3); the dual is false with constant 1; `W3/C4-QX.md`.
- `PUBLIC/OPEN.md`, item (g), the paragraph of C4.5/C4.6: what would evade the verdict now reads: … rectangles
  containing a carry ((T′_carry), equivalently (M), open). State (M) in one line in the referee's form.
- README, section of conjecture 4, the bullet on separated families: its last sentence becomes: the size bound
  holds for every rectangle with the translated cube congruence (C4.6, C4.7); open for rectangles containing a
  carry. No row change.
- `RESULTS.md`: unchanged unless it lists conjecture-4 entries; say what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## `PUBLIC/publish.py`

ADD explicit COPY entries for `W3/C4-QW.md`, `W3/C4-QW-REFEREE.md`, `W3/c4qw/`, `W3/c4qw-ref/`, `W3/C4-QX.md`,
`W3/C4-QX-REFEREE.md`, `W3/c4qx/`, `W3/c4qx-ref/`. REMOVE the rewrite rule for " (`w3-c4qw`)". STAY OUT:
`W3/BRIEF-C4QW.md`, `W3/BRIEF-C4QW-REF.md`, `W3/BRIEF-C4QX.md` (prefix `W3/BRIEF`). Compiled programs (the
referee and the author compiled C programs: check for binaries without a text extension), caches and any file
above 5 MB are skipped: list what was skipped. Names and paths as always (no M4 login, no absolute home path, no
AI model name, not the platform's name). Lint the staged tree.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,319 files),
the new `W3/` items staged and what was skipped by name, what you changed in each status file, the zero counts
(briefs, before-repairs copies, names of rounds 13 to 15), and whether the item was recorded. Do not push.
