# Clerk note 140 (director, 2026-12-26): the dependency closure of the outside existence proof, measured in the compiled environment (leg N3): entry Z12.6; P13 and the high-value item 3 made current

One report of one agent (not the author of N2, not an auditor of the package), with its own Lean file compiled
against the audit's build on eventeo. It is a MEASUREMENT [computed, one program], not checked by a second
reader, and it proves nothing about odd bases. Sources (the authority; follow them where my lines differ, and
tell me where they do):

- `Z12/N3-CLOSURE.md` (145 lines), files `Z12/n3/` (`N3Closure.lean` ours; `n3-direct.tsv`, `n3-decls.tsv`, `consumers.txt`,
  `analyse.py`, `analyse.out`, the logs);
- the brief's kill criterion is quoted in the report's §0; the brief itself (`Z12/BRIEF-N3.md`) is not published;
- `Z12/N2-ODD-PRIME-POWERS.md` (entry Z12.5), whose list M1 to M6 and Tables A, B, D the report is measured against;
- the plan entries of 2026-12-26 that name N3 (06:30 and 06:45 UTC).

## 1. `EXPERIMENTS.md`: new entry Z12.6 (newest first, limits first; above Z12.5)

- **Title, in substance:** the outside existence proof's dependency closure, read off the compiled environment:
  the block argument with q⁶ ∣ b (D10) and the statements D7 to D9 are outside it; 74 declarations in it consume
  the family b = 2^k or the prime 2, every one of a kind for which Z12.5 has a written odd replacement; the
  existence statement for odd prime-power bases is still NOT proved (ours; a measurement by one agent with its
  own compiled Lean file; not checked by a second reader; nothing of the package modified or rebuilt).
- **Limits first** (from the report's §5 and §0): one agent, one program; the closure itself is exact, the
  classification of consumers is by a walk of proof terms that sees a hypothesis only by its type at a binder (a
  use through a structure field is seen only where the field is bound to a variable; a fact about 2 inside
  `decide` or `norm_num` with no binder is not seen); consumers were matched to Z12.5's tables by name and module,
  eleven of them only by module or count, not by re-reading each proof; three consumers are in the conjectures'
  author's corollary files, which Z12.5 did not read (their kinds, A10 and A14, are ones Z12.5's Lemmas 2.3 and
  2.4 replace); the estimate of a Lean port is an estimate; nothing is proved at any odd base.
- **Statements** (each with its numbers from the report): the closure sizes (`every_large_base` 7,666 of 17,462
  declarations in 466 modules, 40,502 source lines; `conjecture_one` 7,696; `finite_bounds` 210 in 11 modules; equal
  to the audit's counts where the audit has them); the 74 consumers in 1,873 source lines, 71 listed in Z12.5's
  tables, 3 not listed (named); D7, D8, D9, D10 out of every closure (the report names the declarations); the
  only sub-digit scales consumed are the q³ ∣ b of the low initialisation (Z12.5's Lemma 2.7 replaces them);
  the port estimate (216 statements restated, of which 153 only pass a hypothesis on; 11 statements about
  divisibility by powers of 2; 74 proofs touched; about 2,100 proof lines and 300 signature lines, about 6 % of the
  closure) labelled as an estimate; the first three leaves in port order.
- **Correction to Z12.5** (state it plainly, with its consequence): the trio `hist_swap`, `inventory_sum`,
  `inventory_weight` (row A12, which Z12.5 marked "not needed") IS in the closure, and `finite_bounds` takes `Even b`;
  per the report this needs a restatement, not a new argument.
- **What it changes:** of Z12.5's list, M2 is settled (D7 to D10 are not needed) and the missing odd replacement
  for D10 is no longer an obstacle; M1, M3, M4, M5 stand (M6 was settled by Z12.5's referee: check Z12.5's own
  text for its state and follow it). The route named in Z12.5 §4.2 (2), the generalisation in Lean, is now the
  next step, and is in work here (design; nothing of it is recorded).
- **Slips** (one clause): one failed compile (39 s under the lock); the first run counted assumed-estimate
  quantifiers as consumers, corrected in a second run, both outputs kept.
- Times from the report's state lines (06:30 to 06:42:40 UTC, eventeo off after).

## 2. Dated pointers (public entries)

- Z12.5: at M2 and at the sentence on D10 ("has no odd replacement" / "needs a new argument"): "[2026-12-26: D7 to
  D10 are outside the closure of the existence theorem, Z12.6]"; at row A12 or where it says the swap labels are
  not needed: "[2026-12-26: the three declarations are in the closure and need a restatement, Z12.6]". At most
  three pointers.
- Z12.3 or `CONSEQUENCES`-quoting entries only if they state that D10 blocks odd prime powers: one pointer.

## 3. The public copy

- COPY entries: `Z12/N3-CLOSURE.md` and `Z12/n3/` in the manner of Z12.5's files. My lint of both: 0 hits for model
  names, login names, home paths, the platform's name and the allocation ID; no binary; two files above 100 KB
  (`n3-direct.tsv` 648 KB, `n3-decls.tsv` 650 KB: tables of declaration NAMES and flags, no source text; under the
  1 MB rule). Run yours and tell me the counts. Not the brief. Check that no file of `Z12/n3/` contains source
  text of the outside package beyond declaration names and single quoted statements; tell me if one does and
  leave it out.
- `PUBLIC/OPEN.md` (as it stands; keep my block and its dated correction in item 1):
  - 1(e), the "In work here" sentence: "In work here since 2026-12-26: existence at odd admissible prime powers
    (P13): the design of a Lean version of the outside existence proof for b = p^a; recorded so far: the
    measurement Z12.6".
  - Block item 3: "Nearest: the odd admissible prime powers (the lemmas M1 to M5 and an odd replacement for the
    argument D10)" becomes: the argument D10 is not used by the existence theorem (Z12.6); what is missing is
    M1, M3, M4, M5 of Z12.5, which a Lean version for b = p^a would settle at once; in work here; then b = 2q.
  - P13: the clause "missing: M1 to M5 of … §4.2 and the argument D10 with q⁶ | b, which has no odd replacement"
    made current the same way (M2 settled by Z12.6; D10 not needed; the A12 correction in one clause).
  - The header's time from `date -u`.
- `PUBLIC/README.md`: only if a sentence names D10 or the state of odd prime powers; the table does not change.
- `DEAD-ENDS.md`, `RESULTS.md`: nothing (no result).
- No sentence may suggest that a nice number is proved to exist at any odd base, that the port exists or
  compiles, that Z12.6 was checked by a second reader, or that the estimate is a measurement of work done. The
  outside package's licence is not discussed in public files.

## 4. The usual lines

JOURNAL (one line), LEDGER (one unit: computed, one program; not refereed), P's `README.md` state lines, the
status document's next revision (usage for it: all-models about 53 %, Fable 45 % at 06:43 UTC, 267.0 M units).
Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-26e.md`; before-copies in
`RECORDER-SCRATCH/before-2026-12-26e/`. Stage only; I read the staged diff and publish. Every tool call with an
explicit timeout; nothing under `/tmp`. The Lean package's public lines are those of round 131 (11 hypotheses)
and do not change; the package file count stays 1,810. **Do not touch** `Z12/BRIEF-N5.md`, `Z12/N5-PORT-DESIGN.md`
or `Z12/n5/` (a design leg is working there; nothing of it is recorded or published in this round; add
`"Z12/N5", "Z12/n5/", "Z12/BRIEF"` to the guard prefixes of `PUBLIC/publish.py` if `Z12/` files could otherwise be
picked up; say what you found).
