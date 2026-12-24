# Clerk note for recorder round 109 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 108 is published (`2c8c56c6`) and synced. Read the plan's "State" entries from 07:15 UTC on. The source
reports and their referee or audit reports are the authority for every number and wording; where this note and a
source differ, the source wins and you say so in the hand-back. An item is recorded only when the director's
starting message says READY for it.

## Entries for `EXPERIMENTS.md` (newest first; keep the record's numbering)

1. **Z12.4 The number of nice numbers in large bases b = 2^k (k ≥ 3, 4 ∤ k) is the model count M_b up to a factor
   1 + O(b^(−1/9)) (ours; a Lean proof ON TOP OF the outside package of Z12.2: the package's open hypothesis
   `Joint.ExteriorEstimate` proved, and fed into the package's own reductions; audited by an independent rebuild).**
   Sources: `Z12/AUDIT-N4.md` (the authority: its verdict line, scope, the statements in plain words, what is new
   against the package, the rebuild, the text search, the second kernel if its section is there, ALL its
   reservations), evidence `Z12/audit-n4/`; `Z12/N4-EXTERIOR.md` (the written text; §8 the Lean files; say that
   the written text itself has had no referee and that the Lean is what is claimed; its constant 2.2·10^11 against
   the Lean's); `Z12/n4-lean/MANIFEST.txt`. Record, in the audit's wording:
   - the exact statements `N4.exterior_estimate`, `N4.uniform_count`, `N4.conj1_and_ratio`, `N4.count_rate`,
     `N4.exterior_rate`, each in one plain sentence AND with its Lean name; `count_rate` as
     |#nice(b) − M_b| ≤ C·b^(−1/9)·M_b with C = 4000000000012, M_b = |A_b|·(b − 1)·b!/b^b, and the same for 4·P_ij; the
     ratio m(m − 1)·Q₀/Q₁ → 4 (the model's value: conjecture 1 asks for at least a quarter of the fair rate; say it
     in the README's words for conjecture 1);
   - what is NEW against the package and what is not (`actual_many`, `conj1` are not new; the package has the
     exterior estimate at relative error 1/5 and the count within 0.44 to 1.64 of M_b; its own note says the
     vanishing error is outside its claim);
   - every limitation, in the first lines: relative to the outside package as compiled and audited here (Z12.2);
     the family only; the threshold is not explicit (at least 2^120000; the bound is below 1 only from about
     b = 2.6·10^113); nothing numeric; `mainTerm`, `UniformCount`, `swaps`, `profileCount` are the package's
     definitions (only `conj1` and `niceList` are pinned by the conjectures' author); one machine and toolchain;
     the second kernel: exactly as the audit report says at the time you read it;
   - how the proof is made: the package's exterior chain with its fixed numeral replaced by a parameter that
     tends to 0 with the base; the proofs of named lemmas follow the package's corresponding lemmas (name the
     modules as the report does).
   **The proof files are NOT published in this round** (the director's decision, plan entry of 07:3x UTC): about
   a third of their long lines (351 of 1,072) repeat proof text of the outside package or of its regenerated
   layer, and the package states no licence. Say so in the entry in one plain sentence ("the eight proof files
   are not in this repository; their sha256 are in the manifest; held until the question of reusing the
   package's text is settled"). Published from `Z12/n4-lean/`: ONLY `MANIFEST.txt`, `compile.sh` and
   `N4/Check.lean` (the statements). Published besides: `Z12/AUDIT-N4.md`, `Z12/audit-n4/`,
   `Z12/N4-EXTERIOR.md`. NOT `Z12/n4/` unless you have checked that it holds no text of the package (say what
   you found). Check `Z12/audit-n4/` for copies of the eight proof files or of package sources: none may be
   staged.

2. **C4.3 Conjecture 4, the proving side: the join test as four conditions, the dense regime reduced to one open
   window query, and explicit families of valid lists with empty output (ours; written; refereed once with the
   referee's own transcription of the pinned definitions and its own counts; seven repairs made and confirmed;
   NOT a proof or a refutation of conjecture 4; not in Lean).** As item 3 of clerk note 107, with the FINAL
   verdicts of `W3/REFEREE-C4-PROVE.md` (§§9, 10): Lemma 1.1; Propositions 2.1, 2.2, Corollary 2.3 (operation
   counts in a word model, not statements on the pinned machine: the referee's list of what a pinned-model
   statement would still need); Propositions 3.1, 3.2, Corollary 3.3 (conditional on its two leads); Theorem K with
   the remark that it does not reduce all of conjecture 4 (the inputs with b^(k′/δ) < M < b²·4^b stay uncovered);
   Lemma W, its corollary, Theorem W′, Propositions W″, W‴; the added sentence of §4.2; the exact counts Q and Z:
   by two independent programs at every base 7 to 34, by the author's program only at 37, 38, 40; the exhibits.
   As [J], labelled so: the growth e^(0.051·b) of the window factor, the routes of §5.

3. **C4.4 Conjecture 4, the refuting side: no reduction from Orthogonal Vectors was found; the failing condition
   is the window clause; what is proved about any such reduction (ours; written; refereed once, seven defects
   repaired and confirmed; a NEGATIVE result about our routes; nothing here bears on the truth of conjecture 4;
   not in Lean).** Sources: `W3/C4-REFUTE.md` (as repaired 07:22 UTC), `W3/C4-REFUTE-REFEREE.md` (the verdict
   table §7, the confirmation §6, its own checks, not covered), files `W3/c4b/`, `W3/c4b-ref/`. Record in the
   referee's wording: Lemma B1, Corollary B2, Theorem B3 (digit control at the bottom: one of the two digits,
   never both), Lemma T1, Lemma W1, the smoothness bound (with b^h | x), Lemma R (a pointwise reduction needs an
   all-pass rectangle of 2^⌊d/2⌋ × 2^⌈d/2⌉ entries), Propositions Q, Q′ (replication reaches only a bounded
   dimension: the ranges 21.3 to 23.0 and 5.9 to 6.4 times δ/(2 − δ) with the measured rate as hypothesis), the
   residue route; [C]: Orthogonal Vectors in dimension 5 carried by clauses 1 and 2 by search at b = 57, 62, 82,
   102 (exactly the 243 orthogonal pairs of 1,024 pass clauses 1 and 2), of which 12, 13, 5, 0 pass the window
   (the entries from the author's search, every pair evaluated by the referee's own transcription); the rates on
   rectangles; then statement (Q) verbatim as the narrowest open statement of this side, and the paragraph
   "Where the two sides stop" ([J]).

## Status files (current state only; short table lines)

- **README:** row 4 unchanged in status ("open"); its section: current-state bullets: (a) open; (b) what is
  proved about the pinned statement on each side (C4.3, C4.4), one sentence each; (c) where each side stops (the
  window query WQ; statement (Q)); (d) a judgement of the director, labelled as a judgement: "The pinned
  statement asserts an algorithm. A refutation would be a lower bound for every program of the pinned machine;
  our routes give none. A conditional refutation through Orthogonal Vectors would have to work for every δ > 0;
  by C4.4 replication reaches only a bounded dimension, so it needs large rectangles on which every pair passes
  (statement (Q)), of which we found none. On the proving side every route we have loses a factor e^(Θ(b)) at the
  window digits. No further attack is running." Nothing calls conjecture 4 out of reach.
  Section of conjecture 1: one new bullet "Ours, on top of the outside proof (Z12.4)" with the statement, the
  ratio's limit and the two limitations a reader needs first (no explicit threshold; the proof files are not
  published here yet). The top of the README: one clause that the count is asymptotic to the model on that
  family (Z12.4, Lean on top of the outside package).
- **`PUBLIC/OPEN.md`:** P13: "the rate 1 − o(1)" is no longer open on the family (Z12.4); what stays open there
  as before. The items on conjecture 4 and on the listing face: the current state with C4.3, C4.4; (Q) and WQ as
  the two open statements. `RESULTS.md`: Z12.4 in its place, with its limitations, if that file lists results of
  this kind (say what you did).
- `PUBLIC/DEAD-ENDS.md`: the routes of C4.4 §8 ("these routes fail, for these reasons") and of C4.3 §5, short.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line per entry.

## `PUBLIC/publish.py`

- `Z12/` allow-list: ADD `Z12/AUDIT-N4.md`, `Z12/audit-n4/`, `Z12/N4-EXTERIOR.md`, `Z12/n4-lean/MANIFEST.txt`,
  `Z12/n4-lean/compile.sh`, `Z12/n4-lean/N4/Check.lean`. Nothing else of `Z12/n4-lean/`.
- `W3/`: LIFT `W3/C4-PROVE.md`, `W3/REFEREE-C4-PROVE.md`, `W3/c4a/`, `W3/c4a-ref/`, `W3/C4-REFUTE.md`,
  `W3/C4-REFUTE-REFEREE.md`, `W3/c4b/`, `W3/c4b-ref/`. STAY OUT: `W3/BRIEF-C4.md`, `W3/BRIEF-PE.md`, `W3/BRIEF.md`,
  `W3/TL-2Q*`, `W3/tl2q*`, `W3/H1-*`, `W3/ha`, `W3/hb`, `W3/hc`. Binaries, object files and caches are skipped
  (compiled `ref_count`, `__pycache__`): check the staged tree. `W3/c4b-ref/` may hold a copy of the author's
  search script: that is ours and may stay.
- Names and paths: the reports' State sections name the M4 as `user@host` and eventeo paths: no login name of the
  M4, no absolute home path in a staged copy (transform as before; lint the staged tree). No AI model name; the
  platform's name stays out.
- The package pin (`_PIN`, the prefix `F12S/conj12s/`) STAYS.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (239 files,
`git status --short F12S/conj12s` empty), the list of what is staged under `Z12/n4-lean/` and the new `W3/`
items, and for each item whether it was recorded. Do not push.

## Ready

- Items 2 and 3 (C4.3, C4.4): see the director's starting message.
- Item 1 (Z12.4): see the director's starting message (it waits for the audit's second-kernel section).
