# Clerk note for recorder round 110 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 109 is published (`146937c3`) and synced. Read the plan's "State" entries from 07:50 UTC on. The source
reports and their referee or audit reports are the authority for every number and wording; where this note and a
source differ, the source wins and you say so in the hand-back. An item is recorded only when the director's
starting message says READY for it.

## Entries for `EXPERIMENTS.md` (newest first; keep the record's numbering; the IDs are suggestions)

1. **TL.1 The tree at b = 2q: counts to b = 1006, a weak tail law without hypothesis for depths k = o(√b), and
   the reduction of the tail law to one unproved parity statement (PE) (ours; written proofs and exact counts;
   refereed once, twelve defects repaired and confirmed, one more repaired by the director; the tail law at
   b = 2q is NOT proved; not in Lean).** Sources: `W3/TL-2Q.md` (as repaired; its State list names the repaired
   places; §0 carries one dated director's note for the referee's N1), `W3/TL-2Q-REFEREE.md` (§§12, 13: the
   confirmation, the FINAL verdict table and its last paragraph "What the report proves, in one line"; its own
   recounts and what was not recounted), files `W3/tl2q/`, `W3/tl2q-ref/`. Record in the referee's wording:
   - [C] the data: which bases to which depth (the report's §1.2 as it stands: full trees at 10, 14, 22, 26;
     b = 34 to depth 8, 58 to depth 6; the depth-4 and depth-3 ranges; take every count of bases from the report
     and the referee, not from the director's messages), the observed constant: T_k/M_k flat in k from depth 2 to
     3 at (b − 4)/(b − 1) + O(1/b), with the measured deviation constants and their ranges; what the referee
     recounted with its own program and what it only re-derived from the author's count files;
   - [P] Lemma Z (the referee's lemma, checked line by line by the author and against all 195 exact counts):
     every pair of letters collides with probability below 6/b, hence 1 − 12k²/b ≤ T_k/M_k ≤ (1 − 2k²/b)^(−1)
     (the upper one where 2k² < b): the weak tail law T_k/M_k = 1 + O(k²/b) at b = 2q without any hypothesis, for
     k = o(√b). Say what it does not give (nothing near k ≈ b/5, not the constant, not (PE));
   - [P] the exact identities: Proposition A, Corollary A (the one-step identity), the parity identity
     η_{j,1}·m_j·T_j = Par_j, the twin recursion;
   - [P] Lemma F: why the outside paper's section-3 argument fails at 2q (frequencies with 2-power denominators
     survive), with the report's careful sentence: the proof fails, the conclusion is not contradicted;
   - [P given L] Theorem R, Corollary R with hypothesis (H), the step count, and the chain exactly as the
     referee confirmed it: tail law in form (a) ⇒ η = O(1/b + b^(−T/300)) on every pair ⇒ (PE) ⇒ weak tail law;
     [L] = the outside paper's total-variation estimate, taken as stated;
   - NOT proved, in plain words and early in the entry: (PE); the tail law at b = 2q beyond k = o(√b); the
     converse arrows; §4 of the report was not refereed; the conjecture of §2 is [J] with observed constants [C].
   A prover is at work on (PE): the entry does not mention work under way (current state only).

## Status files (current state only; short table lines)

- `PUBLIC/OPEN.md`: the item on bases that are not prime powers (problem N3 of `Z12/CONSEQUENCES.md` §3; where
  P13 or P15 list "bases that are not prime powers" as open): the current state: at b = 2q the weak tail law is
  proved for k = o(√b) (TL.1); the tail law to depth ≈ b/5 is reduced to (PE); (PE) is the open statement, quoted
  as the report states it. P1 (the product bound at 2q, TB.11, TB.12) stays as it is: say in one clause how TL.1
  relates (the product bound is an upper bound at every depth; TL.1 is two-sided, short range).
- README: no row changes. One clause in the section where the tree bound at b = 2q is described, if there is
  one; nothing at the top.
- `PUBLIC/DEAD-ENDS.md`: the outside paper's section-3 averaging does not carry over to b = 2q (Lemma F; §3.5:
  its z-average cannot prove (PE), [J]): one short item.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line.

## `PUBLIC/publish.py`

- LIFT exactly: `W3/TL-2Q.md`, `W3/TL-2Q-REFEREE.md`, `W3/tl2q/`, `W3/tl2q-ref/`. The prefixes `W3/TL-2Q` and
  `W3/tl2q` as they stand also hide another agent's unrefereed files, which MUST stay out: `W3/TL-2Q-PE.md` (if
  it exists), `W3/tl2q-pe/`, and `W3/BRIEF-PE.md`. Replace the two prefixes by exclusions that keep exactly those
  out (`W3/TL-2Q-PE`, `W3/tl2q-pe`), and check the staged tree: nothing with `-PE` or `-pe` in its name.
- Binaries and caches are skipped (compiled `tl`, `tlpe`, counters of the referee, `__pycache__`): check. Large
  count files: say the size of the staged `W3/tl2q/` and of its largest file before the dry run; a single file
  above 5 MB is left out and named.
- Names and paths as always (no M4 login, no absolute home path, no AI model name, not the platform's name).

## Further items

2. **The conjecture-12 Lean package: the integrated tree of rounds 6 to 10 is audited (integration audit INT11):
   VERIFIED WITH RESERVATIONS; the published package moves from round 102's copy to the audited tree.** Source:
   `F12S/conj12s/AUDIT-INT11.md` (the authority: its verdict line, the build of record, the statement checks, the
   second kernel exactly as its §5 says at the time you read it, ALL its reservations, its "not covered" list),
   evidence `F12S/conj12s-audit7/`. Record, in the report's wording:
   - what it is, first: a Lean check of the ASSEMBLY of the written proof of conjecture 12 from 15 named
     hypotheses; NOT a Lean proof of conjecture 12; the final theorem `F12S.conj12_of_remaining16 :
     F12S.Remaining16 → Niceness.conj12` (the structure is named `Remaining16` and has 15 fields: list them);
   - four hypotheses proved (`c12_69`, `c12_55s`, `c12_62`, `c12_32`) and one DERIVED (`c12_63i`, from `c12_67` and
     `c12_68`, which remain hypotheses; never "proved"), each audited before as a stand-alone theorem, and now
     checked in the integrated tree: the round definitions identical to the fields, every stage the previous one
     minus one field, the 796 round modules byte-identical to what their auditors audited;
   - the build of record (942 modules from empty, each exit 0; the axiom checks, with the lines that are not
     exactly the three standard axioms: all fewer, none other); the second kernel as §5 says;
   - every reservation (the stale generator name in the README line; "sixteen forms" where the file prints 18;
     the round-9 draft without a recorded hash; "11" for 10 modules in the notes; the second kernel's state;
     autoImplicit not switched off for the 796 round files) and the not-covered list (the truth of the 15
     hypotheses; the mathematics inside the round theorems against their written texts; the trusted base).
   From now on the package may be called "integrated and audited (INT11)", always with the sentence that it is
   not a Lean proof of conjecture 12. The three wording reservations are NOT repaired in this round (a change of
   a file of the audited tree would break the byte identity the audit rests on): they are named as open and go
   to the next integration leg.
   **The pin MOVES, it is not deleted.** The director took a snapshot of the audited tree at 08:57 UTC:
   `RECORDER-SCRATCH/conj12s-int11/` (1,135 files, 33 MB; identical to `F12S/conj12s/` at that time, in which only
   `AUDIT-INT11.md` had changed since the audit's build began). In `PUBLIC/publish.py` the block `_PIN` points to
   this snapshot instead of `conj12s-r102`; the excluded prefix `F12S/conj12s/` stays. Reason: round 11's
   integration (leg L27) will change `F12S/conj12s/` soon, and that tree will be "built, not audited" until its
   own audit; the public copy stays the audited one. Before staging: copy the current
   `F12S/conj12s/AUDIT-INT11.md` over the snapshot's copy (the auditor adds the second kernel's result after the
   snapshot) and check that NO other file of `F12S/conj12s/` differs from the snapshot (if one does, stop and
   tell the director). Check the staged package: the file count, no compiled file, no `.lake`, sizes (say the
   size and the largest file; a single file above 5 MB is named to the director before the dry run), the 59
   files under `Lumen/` unchanged with the contributor's own attribution line (that line is the contributor's
   and stays; it is the one allowed place of an AI model's name, as before), no other model name, no home path,
   no login name. The evidence folder `F12S/conj12s-audit7/` is published with the report: the prefix that hides
   audit folders 7 and later must let exactly this one through now (and still hide any later one).
   README: the conjecture-12 section and wherever the package is described: the current state (integrated and
   audited tree, 15 hypotheses, four proved and one derived, not a Lean proof); round 11 is NOT mentioned as
   done (its field `c12_34` is built and at audit: nothing of it in the public files). `PUBLIC/OPEN.md`,
   `RESULTS.md`: the package's line to the current state where they have one.

3. **Conjecture-12 Lean package, round 11: the hypothesis `c12_34` is proved in Lean from its written proof, as
   a stand-alone theorem, and audited (independent rebuild from empty, own statement comparison, second kernel):
   VERIFIED WITH RESERVATIONS. Not yet in the integrated tree. Not a Lean proof of conjecture 12.** Source:
   `F12S/r11-work/AUDIT-R11.md` (phase 1: the reading audit of the design; "Phase 2" from line 300: the
   authority for the verdict, the rebuild, axioms, statements, the judgement of every deviation, what it rests
   on, the second kernel "Checked 54282 declarations with no errors", the wording, the not-covered list, and its
   three reservations R1 to R3), evidence `F12S/audit16-work/`. Record as the entries of rounds 6 to 10 were
   recorded (same form, same care): the theorem `F12S.R11.c12_34_R11 : Field34`, no hypothesis, the three
   standard axioms; its type is the package's field `c12_34` itself; 64 modules (35 proof, 29 check), built by
   four builders on 2026-12-24 06:34 to 08:32 UTC; what it rests on from rounds 8 and 10 (audited) and on Mathlib
   and the conjectures' author's package (trusted, not audited here); the reservations in full; the deviations
   from the text's route in one sentence each as the audit judges them (none changes what is proved).
   **The wording from now on:** five hypotheses proved (`c12_69`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`) and one
   DERIVED (`c12_63i`, from `c12_67`, `c12_68`, which remain hypotheses; never "proved"), each audited as a
   stand-alone theorem. The integrated and audited tree (item 2) is the tree BEFORE round 11: it still has 15
   hypotheses and `c12_34` is one of them. Integrating round 11 would leave 14; that integration is not done,
   and nothing public says it is. Check that items 2 and 3 do not contradict each other in the README: one
   sentence for the audited tree (15 hypotheses), one for round 11 (stand-alone, audited, not yet integrated).
   `PUBLIC/publish.py`: `F12S/r11-work/AUDIT-R11.md` joins the five lifted audit reports by name (the folder
   stays excluded: sources and notes come with the integration); `F12S/DESIGN-ROUND11.md`, `F12S/BRIEF-LEG11.md`,
   `F12S/audit16-work/` stay out, as for the earlier rounds (say if an earlier round's evidence folder was
   published and this one should be for consistency; do what the earlier rounds did). The audit report names
   builders' notes and paths on eventeo: no absolute home path, no login name, no model name in the staged copy.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check, the list of new
`W3/` items staged, and for each item whether it was recorded. Do not push.
