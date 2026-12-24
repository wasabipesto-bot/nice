# Clerk note for recorder round 108 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 107 is published (`5a86950`) and synced. Read the plan's "State" entries from 06:55 UTC on. The source reports
are the authority for every number and wording; where this note and a source differ, the source wins and you say
so in the hand-back. Nothing below is our mathematics: it is our AUDIT and our READING of an outside result. The
public status must not lag: rows 1 and 2 of the README still say "not yet audited here".

## Entries for `EXPERIMENTS.md` (newest first; keep the record's numbering)

1. **Z12.2 The outside Lean proof of conjecture 1, audited here: ACCEPTED (an audit of ours: our own compile of the
   unmodified published sources, the axioms, the statement against the pinned one, a second kernel; the same for
   the conjectures' author's corollaries, among them the refutation of conjecture 2 as posed).** Source:
   `Z12/AUDIT-LEAN.md` (its first line is the verdict; its "theorem in one sentence", "Threshold" and the seven
   reservations; §§0.1, 0.2, 1 to 12), evidence `Z12/audit-lean/`. Record, in the report's wording and with its
   labels (verified / read / observed / judgement): what was verified (498 compiles; sources unchanged; axioms on
   all 222 lines; `Niceness.conj1 ↔` the pinned text by `Iff.rfl`; the seven corollaries with their exact
   statements as printed; the second kernel: which roots, how many declarations, which checker; the replay counts);
   what was read (the outside scripts, read and not run; the threshold: the proof's own witness is at least
   2^120000); what was only observed (the author's and the submitter's logs); ALL seven reservations (short, but
   all: the threshold is not a number and in base 8 the inequality is false; "large" hides one unnamed B, the
   family b = 2^k with k ≥ 3 and 4 ∤ k only, existence only, no second nice number exhibited; `conj1` alone is the
   bare inequality and existence and `¬ conj2` are theorems of the author's two files, covered here by our compile
   and second kernel; machine-checked only; what was checked by one kernel only; Mathlib's compiled files taken as
   built; what was not run); and its "Not covered" list. Say plainly: this is not our result; the audit accepts
   the Lean, it does not add mathematics.
   In Z12.1 a dated "[Superseded …: audited, see Z12.2]" note where it says "not yet read or audited here".

2. **Z12.3 The outside proof read against our record: what it proves instead of our H1, and which of our items it
   settles, supersedes or leaves untouched (ours; READINGS by two agents, of Lean statements and of the author's
   texts; nothing compiled by them; not refereed; the kernel facts are Z12.2's).** Sources: `Z12/READING-MATH.md`
   (its "State" bullets "Question 2 in three lines" and "Other findings"; §§1 to 5; item 8 of §4 carries a dated
   director's note with the audit's correction: use the corrected state), `Z12/CONSEQUENCES.md` (§1; the table of
   §2.1; §2.2 "right about our routes and wrong about the problem's reach"; §3 what is not covered, as problems;
   §5 the search near bases 100 to 130; §6 not checked). Record, with the reports' labels ([R] read, [J] judgement,
   [L] lead): the route in a few lines; the answer to "does it prove H1": neither H1 nor (Δ-H1_K), no comparison of
   the true cubes with resampled ones, the statements it proves instead (as named in the reading); the two-sided
   bounds and who exports them; the threshold; then the table of §2.1 compressed to its three groups (settled or
   superseded on the family; untouched; judgements of ours that were right about our routes and wrong about the
   problem's reach: quote §2.2's plain sentence, as the record did for conjecture 3). §4 of the consequences
   report (candidates for a tighter conjecture 2) is our own agenda: ONE sentence that it exists, no list of
   candidates in the public entry. Nothing in this entry is called proved by us except what the reports mark [P].

## Status files (current state only; short table lines)

- **README:** row 1: "proved in Lean elsewhere (large b = 2ᵏ, 4 ∤ k); accepted by the conjectures' author; audited
  here (Z12.2)"; row 2: "disproved as posed, in Lean, elsewhere; accepted by the author; audited here (Z12.2)".
  Sections of conjectures 1 and 2: the first status bullet rewritten to the current state (who, when, where; what
  the Lean says, in the audit's one sentence; our audit's verdict and the two reservations a reader needs first:
  the threshold is not a number (at least 2^120000 in the proof), and no second nice number is exhibited); the
  bullets under "Our record before the outside proof" stay, each true as a statement of what WE have, with the
  effect from §2.1 in a few words where one applies ("superseded on the family", "untouched"). The top of the
  README: recount if it counts (open among the twelve: 4 only). Wherever a sentence says the audit is under way or
  pending: the current state.
- **`PUBLIC/OPEN.md`:** rewrite, to the current state, every item that §2.1 of the consequences report touches
  (P13, P15, P7, the items naming conjecture 1 or 2, P4's "ladder" sentence, P1's remark on upper bounds if it has
  one): what is settled elsewhere on the family, what stays open (from §3 of the consequences report: odd
  admissible prime powers; 4 | k; bases that are not prime powers; the rate; an explicit threshold; an explicit
  second nice number), each in the report's wording, without "being worked out" lines. Do NOT add: the rate
  result of the line N4 (claimed, at audit: it is not recorded), the odd-prime-power report (parked, unrefereed),
  the tail law at 2q (unrefereed).
- `PUBLIC/DEAD-ENDS.md`: one note that the line through H1 as the route to existence is superseded on the family
  (§2.2), if the file lists that line.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line per entry.

## `PUBLIC/publish.py`

- The prefix `Z12/` (whole) is replaced by exact exclusions so that ONLY these become public: `Z12/AUDIT-LEAN.md`,
  `Z12/audit-lean/` WITHOUT its folder `gen39/` (39 modules regenerated from an outside proof: third-party
  sources; the hash lists stay), `Z12/READING-MATH.md`, `Z12/CONSEQUENCES.md`. Everything else under `Z12/` stays
  out: the outside clone `src-df752ab/`, `BRIEF.md`, `BRIEF-N.md`, `r1/`, `r2/`, `n2/`, `N2-ODD-PRIME-POWERS.md`,
  `n4/`, `n4-lean/`, `N4-EXTERIOR.md`, `AUDIT-N4.md`, `audit-n4/`, and anything new. Write the exclusion so that a
  NEW file or folder under `Z12/` is excluded by default (an allow-list for `Z12/`, if the script's structure
  permits; say what you did). Check the staged tree: `find Z12 -type f` lists only files of the four allowed items,
  and nothing from `gen39/`.
- Generalise the prefix `F12S/conj12s-audit7` so that later audit folders of the package are caught too
  (`conj12s-audit8`, …) without touching the six older folders that are already public.
- Names and paths: the submitter is written "the user perfperfperf" (the platform's name stays out: lint); no AI
  model name; no login name of the M4; no absolute home path (the reports write `~/research/…`: check the staged
  copies and the logs under `Z12/audit-lean/eventeo-logs/`; transform as before). Large files: say the size of the
  staged `Z12/` and of its largest file before the dry run; if a single file is above 5 MB leave it out and say so.
- The package pin (`_PIN`, the prefix `F12S/conj12s/`) STAYS. Nothing of `W3/C4-*`, `W3/c4*`, `W3/TL-2Q`, `W3/tl2q`.

## Hand back

The log, the staged lint result, the dry-run result, the README counts (12 and 12), the package check
(`git status --short F12S/conj12s` empty, 239 files), the list of what `Z12/` holds in the staged tree, and for
each item whether it was recorded. Do not push.

## Ready

- Items 1 and 2: READY (the audit handed back at 06:58 UTC with its verdict; the director read the verdict, the
  reservations, §0.2 and the consequences table at 07:00 UTC and added the note in the reading at 07:02 UTC).
