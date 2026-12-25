# Clerk note 131 (director, 2026-12-25; plan `PLAN-2026-12-23.md`): conjecture-12 Lean package, integration INT13 audited; the public package moves from 13 to 11 hypotheses; the pin MOVES

Round 130 is published (`20fba607`) and synced. Read the plan's "State" entries on INT13 of 2026-12-25 (the ones
that name `AUDIT-INT13.md`, up to the one after this note). The audit report is the authority for every number
and wording; where this note and the report differ, the report wins and you say so in the hand-back. One item,
recorded as F12S.19 (INT12) was recorded, in the same form and with the same care (clerk note 115 is the model).

## 1. Entry for `EXPERIMENTS.md` (newest first; the ID is a suggestion: F12S.23)

**Conjecture 12 in Lean, integration INT13: rounds 13, 14 and 15 integrated; `conj12_of_remaining20`, 11
hypotheses; audited (independent rebuild from empty, own statement comparison at the level of kernel terms,
second kernel on the WHOLE integrated tree): VERIFIED WITH RESERVATIONS. A Lean check of the ASSEMBLY from the
hypotheses; NOT a Lean proof of conjecture 12.**

Sources: `F12S/conj12s/AUDIT-INT13.md` (the authority: §0 the verdict, the reservations, what it rests on, not
covered; §1 to §10; **§11, the dated addition with the second kernel's result and the final verdict**),
`F12S/conj12s/NOTES-INT13.md` (the builder's notes, with today's dated corrections and its §12), evidence
`F12S/audit22-work/` (not published).

- **Limits first:** not a Lean proof of conjecture 12; the 11 hypotheses are assumed, not proved, in Lean; the
  result rests on the round audits, on Mathlib and the conjectures' author's package (trusted, not audited
  here), on the Lean kernel and on nanoda; the not-covered list of the report in full.
- The theorem `F12S.conj12_of_remaining20 : F12S.Remaining20 → Niceness.conj12`, the three standard axioms; the
  11 fields by name (`c12_1 c12_9 c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_35`), each
  Expr-identical to the field of its name in the earlier structures; the two new discharges
  (`c12_40 := F12S.R13.c12_40_R13`, `c12_41 := F12S.R14.c12_41_R15`, the latter `c12_41_of_halves c12_41a_R14
  c12_41b_R15`), `Field40` and `Field41` Expr-identical to the fields they fill.
- The builder's runs (three incremental runs on 2026-12-25, the second ending with status 1 on duplicate
  names, then the repair: from the package README's state paragraph and the notes) and the audit's run of
  record (1,510 of 1,510 modules from empty in its own folder, each exit 0, no sorry, the 23 axiom checks, the
  sources unchanged after the run; the times and the heaviest compile from the report).
- **The second kernel, verbatim:** "Checked 95755 declarations with no errors" (nanoda, one thread, exit 0,
  ended 17:10:10 UTC, wall 25,398.7 s, peak 4,101 MiB); it printed the final theorem, the structure and only
  the three axioms. The export: 1,026,616,574 bytes, 19,219,708 lines; **its sha256 was read after the run, not
  recorded before (the auditor's own statement): say so.** The count against INT12's 74,264: the closures of
  rounds 13 to 15; neither Lean's kernel nor the builder gives a count to compare.
- **The reservations that stand, in full (the report's 1 to 6):** the 18 round-14 files that differ from what
  the round's auditor checked (the 16 run files gained `namespace R14Runs6` … `end R14Runs6`, the 2 glue files
  `open R14Runs6`; nothing else differs at byte or term level; why: Lean's import rule rejected two rounds'
  theorems of equal name and different type); the wrong rebuild recipe in the builder's notes (2000M; 57 light
  modules above 2,000 MB; corrected today by dated notes); the 46 duplicate constant names merged by Lean's
  import rule (45 generated equation lemmas, one hand-written with Expr-identical types); what is carried from
  the round audits and not re-judged; the README remarks; `autoImplicit` not applied by the bare-`lean` build
  (the two new structure files elaborated with it off, the 415 round files not).
- **What happened after the audit's run, measured by me** (say it as such; it is not audited): the builder
  changed three documentation files (`README.md` through its generator, `NOTES-INT13.md`,
  `int-tools/gen_readme13.py`; its before-copies and diffs in `F12S/int13-doc-work/`, not published); I compared
  the tree with the auditor's pinned list `F12S/audit22-work/ivory-src.sha256`: 1,578 of 1,578 files identical
  (the three documentation files are not in that list); the only files of the tree modified since the audit's
  run began are `README.md`, `NOTES-INT13.md`, `int-tools/gen_readme13.py` and `AUDIT-INT13.md`; the README is
  byte-identical to its generator's output; I read every changed README sentence and changed one clause
  (reservation 5's summary now says that the corrections were made by the builder after the audit and read by
  the coordinator, not by the auditor; before-copies
  `RECORDER-SCRATCH/conj12s-README.md.before-2026-12-25-int13-res5` and
  `RECORDER-SCRATCH/gen_readme13.py.before-2026-12-25-int13-res5`). The driver `int-tools/build11.py` was not
  edited (the auditor's remark on a misplaced comment is recorded in the notes only). The auditor's last
  session was 38 seconds on an 850-byte log: a short job, said as such.
- **Superseded notes (dated, short):** in F12S.20, F12S.21, F12S.22 at the sentences that say the theorem is
  stand-alone or not integrated; in F12S.19 where "13 hypotheses" is given as the current state:
  "[2026-12-25: integrated and audited in INT13, 11 hypotheses: see F12S.23]".

**The wording from now on:** in Lean, audited and integrated: eight hypotheses proved (`c12_69`, `c12_55s`,
`c12_62`, `c12_32`, `c12_34`, `c12_39`, `c12_40`, `c12_41`) and one DERIVED (`c12_63i`, from `c12_67`, `c12_68`,
which remain hypotheses; never "proved"); the integrated, audited tree (INT13) needs 11 hypotheses and has
passed a second kernel as a whole. Every mention keeps "not a Lean proof of conjecture 12". **Nothing public
says that a further round is designed, built or under way** (current state only).

## 2. The pin

- Take a NEW snapshot: `RECORDER-SCRATCH/conj12s-int13/` = a copy of `F12S/conj12s/` as it is now (nobody changes
  it at present). Do not touch any file of the tree: the README already states the audited state.
- Check the snapshot: every row of `int-tools/MANIFEST-INT13.tsv` (1,510) matches the file's sha256; every row
  of `F12S/audit22-work/ivory-src.sha256` (1,578) matches; the file count and size; no `.olean`, no build
  folder, no compiled file. (Hashing 40 MB once is a clerk's check, not a computation; under the wrapper.)
- `PUBLIC/publish.py`: `_PIN` points to the new snapshot, with a comment line in the manner of round 115's
  (the excluded prefix `F12S/conj12s/` stays). The INT12 and INT11 snapshots stay on disk.
- Lint the package as staged: no absolute home path (build logs name folders on the build machine: the
  generator's rewriting must catch them: check `build-incr13a.log`, `build-incr13b.log`, `build-incr13c.log`,
  the evidence folders under `int-tools/`, `NOTES-INT13.md`, `AUDIT-INT13.md`), no login name, no AI model name
  (the contributed files' own attribution lines are the allowed exception, as before), not the platform's
  name, not the allocation id. Say the staged package's file count and size, the largest file, and the number
  of files new against the INT12 snapshot.
- Stay out (zero each in the staged tree; list it for these names): `F12S/audit22-work/`, every other
  `F12S/audit*-work/`, `F12S/int13-doc-work/`, the round work folders (`r13-work`, `r14-work`, `r15-work` or
  however they are named), the design documents and folders of rounds 13 to 15, every `BRIEF` file under
  `F12S/`, `F12S/sketch/`.
- **One public paragraph on the 18 changed round-14 files** (in the entry and in the README's "In Lean" lines,
  one sentence there): the round-14 files published inside the package differ from the files the round-14
  audit checked by the namespace lines only, and the integration audit compared them at byte and term level.

## 3. Status files (current state only; short table lines)

- `PUBLIC/README.md`: row 12 of the table ("in Lean only the assembly from 13 hypotheses" becomes 11; the line
  stays short); the section of conjecture 12 ("In Lean": `conj12_of_remaining20 : Remaining20 →
  Niceness.conj12`, INT13, F12S.23, the 11 names or a pointer to them, the second kernel on the whole tree;
  "Open": a Lean proof of the whole now means the 11 hypotheses; the clause "`c12_40` and `c12_41` … proved
  separately, not yet integrated" goes). The table stays 12 lines, the sections 12.
- `PUBLIC/OPEN.md`: the item on the remaining hypotheses (13 → 11, `Remaining18` → `Remaining20`, the list) and
  every item that counts hypotheses; `RESULTS.md`: the package's line; `DEAD-ENDS.md`: nothing expected.
- `JOURNAL.md`, `LEDGER.md` (the unit: integrated; audited once, verified with reservations; second kernel on
  the whole), P's `README.md` state lines, the status document's next revision.

## 4. The usual lines

Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-25j.md`; before-copies in
`RECORDER-SCRATCH/before-2026-12-25j/`. Stage only; I read the staged diff and publish. No sentence may say or
suggest that conjecture 12 is proved in Lean, or that the 11 hypotheses are proved in Lean.

## 5. Hand back

The log, the snapshot's checks (manifest rows matching, pinned-list rows matching, files, size), the staged
lint with counts, the dry-run result, the README counts (12 and 12), the staged package's file count and the
number new against INT12, the zero counts of the excluded names, where the report differed from this note,
and whether the item was recorded. Do not push.
