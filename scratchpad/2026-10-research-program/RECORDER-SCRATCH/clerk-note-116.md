# Clerk note for recorder round 116 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 115 is published (`17cdc59a`) and synced. Read the plan's two newest "State" entries that concern the
user's two questions. One small round. The package pin STAYS (INT12 snapshot, 1,319 files); **nothing about round
13 in any file of this round** (it is under audit; current state only).

## The user's decisions (given in the conversation, 2026-12-24, shortly before 18:23 UTC)

1. **The eight proof files of the rate theorem (Z12.4) are published in the public repository, with their
   existing attribution headers.** `Z12/n4-lean/N4/ExteriorLimit.lean`, `ExteriorRate.lean`, `Final.lean`,
   `HighRate.lean`, `Main.lean`, `OfStrips.lean`, `Rate.lean`, `ReadyRate.lean` (with `Check.lean`, already
   public, the folder is then complete: nine files).
2. **The history of the fork's branch is left alone** (no rewrite, no force-push). Nothing public says anything
   about this; it goes into `DECIDED.md` and the journal only.

## What to do

- `PUBLIC/publish.py`, the allow-list of `Z12/`: add the eight files (or the folder `Z12/n4-lean/N4/` as a whole
  if it holds exactly the nine `.lean` files: list it and say); remove the comment "the eight proof files are NOT
  published (held)". Nothing else of `Z12/` changes: `audit-lean/gen39/`, the outside clone `Z12/src-*`, the
  briefs and the census outputs of `Z12/n2/` stay out as before.
- **Do not edit any of the nine files** (their sha256 are in the published manifest and in the audit). Check and
  report: each of the nine equals its sha256 in `Z12/n4-lean/MANIFEST.txt` (my own check before this note: nine
  of nine), and the staged copies are byte-identical to the sources. Lint the staged files for an absolute home
  path, a login name, an AI model name and the platform's name (my grep found none). If the lint finds
  something, do NOT change the file: stop and say what and where.
- **Records, current state only.** `EXPERIMENTS.md`, entry Z12.4: the sentences that say the eight proof files
  are not in the repository or are held (near "The eight proof files are not in this repository" and "one of
  the held proof files") get a dated "[Superseded …: the proof files are published since recorder round 116, by
  the user's decision of 2026-12-24]" note in the record's usual form; do not rewrite the entry otherwise. One
  factual sentence stays or is added there, in the entry's own measured numbers: about a third of the long
  lines of the proof files (351 of 1,072) repeat text of the outside proof of conjecture 1 (the package of the
  user perfperfperf, which states no licence of its own; it is hosted in the conjectures' author's repository,
  which is under the MIT licence), and the files' headers name what is restated. The status files (README,
  `PUBLIC/OPEN.md`, `RESULTS.md`, `PUBLIC/DEAD-ENDS.md`): wherever a sentence says the proofs of Z12.4 are
  held, not published, or awaiting a decision, rewrite it to the current state (the proof files are in the
  repository under `Z12/n4-lean/N4/`); grep the whole staged tree for "held", "not in this repository",
  "not published" in the neighbourhood of N4, Z12.4 or "rate" and list every hit with what you did. No new
  claim, no row change, nothing at the top of the README.
- `DECIDED.md`: both decisions with the date; if `DECISIONS.md` lists the two questions as open, mark them
  answered in that file's own form. `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line.

## Hand back

The log, the manifest check (nine of nine or not), the staged lint, the dry-run result, the README counts (12
and 12), the package check (1,319 files), the list of files newly staged (expected: exactly the eight), every
sentence you changed with its file, and the zero counts for `gen39`, PDFs and round-13 names in the staged
tree. Do not push.
