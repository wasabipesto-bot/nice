# Clerk note 145 (director, 2026-12-26, written 20:41 UTC): the Lean existence proof now covers EVERY admissible prime-power base (powers of 3 and of 5 included); second independent audit ACCEPTED WITH RESERVATIONS (ours; sources not published)

The work that item 1(e) of `PUBLIC/OPEN.md` names as "in work here" (the powers of 3 and of 5) is finished and
independently audited. Sources (the authority; follow them where my lines differ, and tell me where):

- `Z12/AUDIT-N5B.md` (213 lines; the second audit, by an agent that took no part in the port or in the first audit)
  and its evidence `Z12/audit-n5b/` (our scripts and check files, logs, name lists, hashes; 35 files, 292 KB);
- `Z12/AUDIT-N5.md` and the entry Z12.7 (the first audit and what it recorded);
- the plan entries of 2026-12-26 from 17:51 UTC.
- NOT sources for public text: `Z12/N5-PORT-LOG.md`, `Z12/N5-PORT-DESIGN.md`, `Z12/BRIEF-N5*.md`, `Z12/n5/` (they stay
  out of the public repository; you may read them to understand, and take from them only what the audit confirms).

## 1. `EXPERIMENTS.md`: one new entry at the top (I suggest Z12.8), limits first

- **Heading:** existence of a nice number, and at least 11/25 of the main term many, in every sufficiently large
  prime-power base b = P^a (any prime P, a ≥ 1) with b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8: Z12.7 without its exclusion of
  the primes 3 and 5 (ours; a Lean proof: the outside package of Z12.2 generalised in place; audited independently
  here a second time: a fresh build on Mathlib alone, the axioms, the statements against the pinned definitions and
  against the first audit's record, a second kernel; the modified sources are not published).
- **Limits first** (the audit's reservations 1 to 5, in its words where possible): (1) the threshold is not a number;
  the proof's B is at least 2^120000, the same witness as in Z12.7 (legs 15 to 17 did not change it): nothing at any
  base one can compute with. (2) Prime powers only: every base that is not a prime power is outside (10, 12, 14, 18,
  20, …), and so is every b ≡ 3 (mod 4) or ≡ 1 (mod 5) and b < 8. Within the two residue conditions no prime power
  ≥ 8 is left out; proved in Lean by the audit: 3^a is in the family exactly when a ≡ 2 (mod 4), 5^a exactly when
  a ≥ 2. Whether a prime power outside the two residue conditions can have a nice number is not a question of the
  audit: the theorem says nothing there. (3) Existence only: no n constructed or bounded, no explicit value of the
  main term at any base. (4) Inherited: `eventual_bounds` and `Joint.finite_bounds` unfold through the changed
  `Joint.fractions`, as in Z12.7; one `set_option exponentiation.threshold 512` remains, a limit only. (5) Checked
  by machine only: the 384 lines the three legs add were not read as proofs; Mathlib's compiled files taken as built;
  `leanchecker --fresh` not run. The modified sources are not published here: they are identified by the commit
  `4b7358e74c02eb6d06b12800fa6f22d7ef7c9dba` (tree `8c27e8edaacf1130f2b9fe9db382b3bde7634f20`) of a local repository
  and by the normalised sha256 of the patch against the audited sources of Z12.2,
  `5145890c7f0ed5f8f3b13fa3b338a859f6133db0f736f0077bc2deee1a339d32` (115 files, 2,411 lines added, 1,094 removed; the
  three legs alone: 52 files, 384 added, 207 removed). Give NO reason for not publishing them, and do not discuss
  any licence.
- **The statements** (check B): `Niceness.Audit.Corollaries.every_large_base_primePow : ∃ B, ∀ b ∈ primePowFamily, B ≤ b
  → ∃ n, Nice b n` and `Niceness.Audit.Corollaries.many_nice_primePow : ∃ B, ∀ b ∈ primePowFamily, B ≤ b → 11 *
  Audit.mainTerm b ≤ 25 * ↑(niceList b).length`, with `primePowFamily` = `{b | ∃ P a, Nat.Prime P ∧ 1 ≤ a ∧ b = P ^ a ∧
  b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`; the audit's sentence ("There is a threshold B such that every base b ≥ B that is a
  prime power P^a (any prime P, a ≥ 1) with b ≢ 3 (mod 4) and b ≢ 1 (mod 5) has a nice number …"). Z12.7's two
  theorems and the old five print word for word as accepted in Z12.7 and are now corollaries.
- **What was checked** ([verified] by the audit): the fresh build (498 modules, 0 failures, 0 "declaration uses
  'sorry'", 19 linter warnings, 54 minutes, every module compiled there); axioms [propext, Classical.choice,
  Quot.sound]; the closure of the two statements' TYPES: only unchanged definitions of the pinned statement files,
  `mainTerm`, and `primePowFamily` (new); the pinned files' hashes equal those of Z12.2; membership examples without
  `native_decide` (8, 9, 13, 25, 32, 125, 169, 729 in; 7, 11, 12, 16, 27, 81, 243 out); since the commit of Z12.7: 1
  definition added (`primePowFamily`), 18 changed by the family name only (none in the type closure of a new or
  Z12.7 theorem), no `set_option`, axiom, `sorry` or `native_decide` added, 6 theorems added, none removed; cumulative
  against the outside sources 29 definitions changed, 6 added, 0 removed; the second kernel (nanoda): "Checked 60093
  declarations with no errors", permitted axioms exactly the three; the builders' patch equals the audit's own diff
  after normalisation. The audit corrects a count of the first audit: its heading "family replaced (16)" lists 15
  names and "other generalisations (10)" lists 11 (29 either way): correct that in Z12.7 with a dated bracket.
- **Whose work.** As Z12.7: the method and nearly all the text are the outside author's (the user perfperfperf);
  ours: the generalisation, by AI agents of this program, three further legs on 2026-12-26, on the lemmas of our
  note N2 (Z12.5) for the prime 5 (the fourth band) and the prime 3 (the branch p = 3), by the builders' account; the
  audit checks the theorems, not a mapping to N2.
- **What changes in our record.** Z12.7's reservation on the powers of 3 and 5 is removed by this entry (dated
  pointer in Z12.7). EX.3 (existence at prime powers conditional on H1) is superseded for every admissible prime
  power: it no longer covers any base that this entry does not (dated pointer in EX.3; correct Z12.7's sentence that
  EX.3 "remains the only statement in the record covering powers of 3 and of 5" with a dated bracket). Z12.4's count
  remains for 2^k only. No status of any of the twelve conjectures changes.

## 2. `PUBLIC/OPEN.md`: rewrite so that the whole document is true now

- 1(e): "In work here: nothing." The sentence on existence at prime powers: every large admissible prime-power base
  (Z12.7, Z12.8; audited twice).
- High-value item 3: (i) is done; the item is now "a nice number in every large base that is not a prime power, first
  b = 2q" (new mathematics: no proof and no recorded route; keep what the list says about TL.5 and the block
  structure). Renumber nothing; rewrite the item's text.
- High-value item 4: H1 "is no longer needed for existence at prime powers" (drop "with P ∉ {3, 5}" and the clause
  that it still carries EX.3 at the powers of 3 and 5); keep the sharp constant of P15 and the listing side.
- P13 head and its "Open" clause: (i) the powers of 3 and 5 is removed; what stays is every admissible base that is
  not a prime power. 2(a) or any other line that names the P ∉ {3, 5} restriction: bring it up to date.

## 3. `PUBLIC/README.md` and `PUBLIC/RESULTS.md`

- README: the sentence in the introduction and the bullet "Beyond the conjecture's family, ours (Z12.7 …)" now read
  "every sufficiently large prime-power base with b mod 4 ≠ 3 and b mod 5 ≠ 1" (Z12.7, Z12.8), with the same limits
  in the same short form (threshold not a number, existence only, sources not published, machine-checked only). No
  row of the table changes.
- RESULTS.md: row 5 and section 5 of "Part 2: further results" rewritten to the full statement; state date and time
  from `date -u`.

## 4. `PUBLIC/publish.py`

After the Z12.7 COPY lines add, with a comment on a line of its own BEFORE the entries ("# Z12.8 (the second audit and
its evidence: names, hashes, logs, our own check files; not BRIEF-N5*, not N5-PORT-*, not n5/)"):
`("Z12/AUDIT-N5B.md", "Z12/AUDIT-N5B.md"), ("Z12/audit-n5b", "Z12/audit-n5b"),`. Check the file parses and the exclusion
tuple still holds both `PUSH24/V` entries.

## 5. Lint and hand-back

Dry run only; do not push. In the dry-run copy: `Z12/AUDIT-N5B.md` and `Z12/audit-n5b/` present (35 files); no
`BRIEF*` under Z12, no `N5-PORT`, no `Z12/n5/`; no AI model name, login name or absolute home path in the new files;
nothing over 100 KB among them; README 12 rows and 12 sections; package 1,810. JOURNAL, LEDGER, the plan's state log
and the status document as usual; in the JOURNAL (not public) note the builders' breach recorded in the plan entry
of 19:24 UTC. Your log: `RECORDER-SCRATCH/clerk-2026-12-26j.md`. Hand back in under 150 words: what you wrote where,
where you departed from this note and why, the lint counts, anything declined.
