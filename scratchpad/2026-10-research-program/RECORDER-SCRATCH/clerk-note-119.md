# Clerk note for recorder round 119 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 118 is published (`6942e8bc`) and synced (`0e7dda64`). Read the plan's "State" entries from the one that
starts "round 118 published and synced; a new leg on the hole the second referee found: C4QT" to the newest. One
item: **a new entry for the report `W3/C4-QT.md`, refereed**, with the corrections it brings to C4.5 and to the
status files. The report and the referee's report are the authority for every statement, number and wording;
where this note and a source differ, the source wins and you say so. The package pin STAYS (1,319 files).
**Nothing about round 13 in any file. Nothing about the leg C4QW (`W3/C4-QW.md`, `W3/c4qw/`, in progress, not
refereed): it is not named in any published file, and its files are not copied.**

## Entry for `EXPERIMENTS.md` (newest first; the record's numbering; the ID is a suggestion)

**C4.6 Conjecture 4: the pairs and rectangles with the cube congruence (C), classified prime by prime (Theorems
C and R); the size bound of Proposition T holds for EVERY congruence rectangle with a nonzero suffix, with an
explicit constant (Theorem T′): the hole of C4.5's second reading is closed for the congruence; a new kind of
rectangle outside every separated family, from b = 35, on which the reduction of Theorem P also holds
(Corollary P″); open: the same bound for rectangles with equal windows WITHOUT the congruence (ours; written;
one author, refereed once, slowly, by the second referee of C4.5 with its own programs; NEITHER a proof NOR a
refutation of conjecture 4; not in Lean).**

Sources: `W3/C4-QT.md` (files `W3/c4qt/`), `W3/C4-QT-REFEREE.md` (files `W3/c4qt-ref/`; verdict table first; its
§4 gives "the five sentences the record may state": use them, verbatim where you can). Limits FIRST: conjecture
4 is open in both directions; the statement (Q) is untouched; the bound is NOT proved for rectangles on which
only the windows agree (the author's (T′_W); its Part 2 shows by an explicit family that two-sided rectangles
do not force the congruence); the conditional verdict of C4.5 on Proposition E is NOT extended here to the new
kind of rectangle unless a source says so in a [P] statement (if the report discusses it, quote it with its
label); one author, one referee, no Lean. Record, in the sources' wording:

- **Theorem C** in full (at each prime p | b, (C) holds exactly when (S1)–(S3) hold at p, with the factor 3 at
  p = 3, or the condition (L)_p holds, never both; (L)_p with all its clauses; so at p = 2, p = 3, p ≡ 2 mod 3
  and whenever e = 0, (C) is exactly (S1)–(S3)); the referee's remark that the clause 3·v_p(x) < v_p(b) only
  serves exclusivity.
- **Theorem R** in full (separated or (R-L) at each prime; the valuations; at most two unit classes per side;
  (prefix classes + 1)·(suffix classes) ≤ 4, proved and reached).
- **Theorem T′** in full with its hypotheses (b ≥ 7; X nonempty, valid prefixes; Y containing a nonzero
  suffix), the constant 4·3^(2/3)·κ < 18.72 with κ = 27/(7·13·19)^(1/3), the constant 4·3^(2/3) when no pair
  satisfies (L)_p; why Y = {0} is excluded, with the REFEREE's smallest counterexample (b = 13824, ratio 24.0;
  Proposition T's constant exceeded at b = 1372), not the report's b = 2¹⁸ if they differ: say which is which.
- **Corollary P″**, with the referee's remark that its proof uses only equal windows and so holds on every
  rectangle with (W).
- **Part 2:** Lemma W0, W1, W2 (the explicit family X_W × {0, 1}), W3, each in one line; the open statement
  (T′_W) as the author states it, with the exact missing step; the author's [J] that it holds, labelled.
- **[computed]:** the author's (Theorem C against the definition on every pair for b ≤ 26; Theorem R on local
  maximal rectangles; the largest rectangles for every b ≤ 300 THROUGH Theorem C, with the largest ratio and
  the first base and count of bases with rectangles outside every separated family and their largest ratio;
  Part 2's ranges) and the referee's own (its tests list: pinned bases and b = 35 by definition alone, the
  virtual bases, one prime at a time to a = 5, the largest rectangles at b = 35, one-entry sides, the two
  confirmation runs with their results, every mutation test with its first failing case).
- **Who checked what; not covered** (the referee's list); both agents' slips in one clause.

In entry **C4.5**: at the two places that name "rectangles with the congruence of Lemma S but without (S1)" as
something that would evade the verdict or as "NOT proved", one dated bracket each: "[2026-12-24, C4.6: such
rectangles are classified and obey the same size bound (Theorem T′, refereed); what remains open is rectangles
with equal windows without the congruence]". Nothing else of C4.5 changes.

## Status files (current state only; short lines)

- `PUBLIC/DEAD-ENDS.md`, the item "Proposition E on separated families": its last clause (the congruence
  rectangles without (S1), "not proved that they cannot beat the bound") is replaced by the current state:
  every congruence rectangle obeys the bound (C4.6); not proved for rectangles with equal windows only.
- `PUBLIC/OPEN.md`, item (g), the C4.5 paragraph: in the list of what would evade the verdict, the item on the
  congruence without (S1) goes; in its place: rectangles with equal windows without the congruence ((T′_W),
  open; an explicit two-sided family of that kind exists). Add the citation of C4.6.
- README, section of conjecture 4, the bullet on separated families: add at most one clause: the size bound
  holds for every rectangle with the cube congruence (C4.6); open for equal windows without it. No row change.
- `RESULTS.md`: unchanged unless it lists conjecture-4 entries; say what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## `PUBLIC/publish.py`

ADD explicit COPY entries for `W3/C4-QT.md`, `W3/C4-QT-REFEREE.md`, `W3/c4qt/`, `W3/c4qt-ref/`. STAY OUT:
`W3/BRIEF-C4QT.md`, `W3/BRIEF-C4QT-REF.md`, `W3/BRIEF-C4QW.md` (prefix `W3/BRIEF`); `W3/C4-QW.md` and
`W3/c4qw/` (not listed; check: zero staged). Compiled programs, caches and any file above 5 MB are skipped: list
what was skipped. Names and paths as always (no M4 login, no absolute home path, no AI model name, not the
platform's name). Lint the staged tree.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,319 files),
the new `W3/` items staged and what was skipped by name, what you changed in each status file, the zero counts
(briefs, before-repairs copies, round-13 names, `C4-QW`/`c4qw` names), and whether the item was recorded. Do
not push.
