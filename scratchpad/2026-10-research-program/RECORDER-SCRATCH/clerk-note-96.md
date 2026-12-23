# Clerk note for recorder round 96 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 95, from 17:19 UTC on). Source reports are the authority
for every number and wording. Each report below was refereed once today and repaired by its author afterwards (its
first line says so). Nothing below is in Lean unless an item says so. No status of the twelve conjectures changes
unless an item says so.

**Record only the items whose line in the list "Ready" at the end of this file says READY.**

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **(the next label of the series C1.x) Conjecture 1 from the conditional existence theorem: the unused alphabet's
   bias proved, one estimate left (ours; written; refereed once with independent recounts, repairs applied).**
   Sources: `EX/P15-EXTERIOR.md`, `EX/REFEREE-P15.md`, files `EX/p15/`, `EX/p15-ref/`. Record, in the repaired
   report's and the referee's wording: Theorem P15 exactly as the referee states it "as it stands" (b → ∞ through
   {2^k : k ≥ 3, 4 ∤ k}; H1 with its threshold, H2, H3⁺ = H3 plus the paper's §4 (1)–(2) and §10 (1), (1t) as
   written, and the open estimate EXT′ with the condition on C₁, C₂ in the repaired form; conclusion the inequality
   of conjecture 1; threshold ineffective); what is NEW against C1.3: H4 is PROVED from the paper's §4 (2) (C1.3's
   judgement that the paper gives too little there is withdrawn: add a dated correction line inside C1.3's entry,
   old sentence kept and marked superseded), Q₀ ~ M₀, the bound (4/25 + o(1))·M₁ for the distinct-exterior
   level-one roots, EXT-b proved; EXT-a and EXT-c replaced by the one-sided aggregated EXT′; EXT-a⁺ as repaired and
   that with the repaired constant the case of no doubled label is proved; the reading depth (one line-by-line
   reader per step of §4 and of §10 (1), (1t); a written outside proof, not machine-checked); the recounts (the
   referee's own program at b = 8 to 28 and 32: every count equal; the sign identity on 100,750 cases); the small
   bases: only b = 32 lies in the family, and what the table is and is not evidence for; NOT checked (the referee's
   list). CONDITIONAL on H1 (open), and EXT′ is open: conjecture 1 stays OPEN, no status change. Use the referee's
   two sentences (his §8) for the README's conjecture-1 section (replace the C1.3 bullet's last sentence about H4
   and EXT by the current state) and for `PUBLIC/OPEN.md` P15 (restated: what is proved, and the open estimate
   EXT′ quoted exactly as repaired; say that an assignment on EXT′ is running, with no outcome).

2. **(the next label of the series that recorded the tail law, the entry behind item P2 of `PUBLIC/OPEN.md`) The
   tail law made effective for primes: witnesses to 613 and an explicit theorem from 3·10²³ (ours; written;
   refereed once with independent exact recomputation, repairs applied).** Sources: `TL/EFFECTIVE.md`,
   `TL/REFEREE-TL.md`, files `TL/e/`, `TL/e-ref/`. Record, in the repaired report's and the referee's wording:
   what a tail-nice residue is and that it is NOT a nice number (first sentence of the entry); [V] one witness for
   every prime 5 ≤ b ≤ 613 (110 witnesses; each checked by two independent programs; the search cost as a fit by
   eye and the feasibility limit as a judgement); the Theorem exactly as the referee states it "as it stands"
   (every prime b ≥ e⁵⁴, hence b ≥ 3·10²³; every 1 ≤ k ≤ (b − 1)/2; relative error ≤ 10⁻⁶), its architecture (the
   outside paper's Section 3 with every constant explicit; credited to the paper; the paper has no explicit
   threshold), the finite part by the referee's exact-integer bound and the tail (his numbers), the centring exact
   for primes (the referee's proof); OPEN: the primes 613 < b < 3·10²³, and the method's limit near ln b ≈ 52 as a
   judgement with both figures and whose each is; not checked by the referee (his list). Use the referee's two
   sentences for `PUBLIC/OPEN.md` P2 (replace "Open: an explicit b₀ …" by the current state for PRIMES; prime
   powers that are not primes keep the old sentence: check what the report says about them and say so) and one
   clause in the README where the tail law is mentioned, if anywhere. No status of the twelve conjectures changes.

3. **BX.7 No further congruence: a theorem for every admissible base from 7,022 (ours; written; refereed once
   with independent exact recomputation, repairs applied).** Sources: `W2/P6-TEMPLATES.md`, `W2/REFEREE-P6B.md`,
   files `W2/p6b/`, `W2/p6b-ref/`. Record, in the repaired report's and the referee's wording: Theorem P6*
   exactly as the referee states it "as it stands" (b mod 5 ≠ 1, b mod 4 ≠ 3, b ≥ 7,022; every root class C;
   Λ_C = Λ_triv, which is BX.6's P6(b, C)); the ingredients in one sentence each (Proposition 1: the invariants of
   every template and why four labels never get a pivot; TC*: three template families on Sidon supports; the slot
   lemma with the thresholds; S8* with the determinant of absolute value 3 and why index 3 is exactly the image of
   Λ_triv); the referee's recomputation (his numbers); that TC*/S8* REPLACE the first referee's open pair TC′/S8
   faithfully and that TC′ itself stays unproved; what stays OPEN: the admissible bases 101 ≤ b ≤ 7,021 (4,152
   bases, 29,288 classes), a finite computation; the report's method 2 for 810 to 3,201 FAILS at 522 or more of
   its 1,435 bases as the referee found (say so; no cost estimate for that range is to be quoted as sound); a
   computation for 3,202 to 7,021 is running: record NO outcome for it unless a later line of this note says its
   certificates were verified by a second program. Use the referee's two sentences for `PUBLIC/OPEN.md` P6 and for
   the README where P6 or BX.6 is mentioned, if anywhere. Not in Lean. No status of the twelve conjectures changes.
   COPY list: `W2/P6-TEMPLATES.md`, `W2/REFEREE-P6B.md`, `W2/p6b`, `W2/p6b-ref` (a certificate file of the running
   computation may be large: keep what the size filter keeps and say what was skipped).

4. **(the next label after TB.4) Conjecture T at level 3 for the bases 2q (ours; written; refereed once with an
   independent recount, repairs applied).** Sources: `W2/P1T-LEVEL3.md`, `W2/REFEREE-P1T3.md`, files
   `W2/p1t/level3/`, `W2/p1t3-ref/`. Record, in the repaired report's and the referee's wording: Theorem E (every
   prime q ≥ 79) and the level-3 statement for every prime q ≥ 5 (exact counts for 5 ≤ q ≤ 73, recounted
   independently to q = 199), hence T_k(2q) ≤ T₁(2q)·∏(2q − 2i) for k ≤ 5; the method in two sentences (the
   depth-2 parents are flipped; sibling families bounded as a whole; which class is tight); the corrected
   judgements (levels ≥ 5; the counts as functions of q: only what was tested); for b = 2p²: ONLY what the line
   "Item 4" in the list "Ready" says (a proof by the referee, checked by the author, exists or not). Use the
   referee's two sentences for `PUBLIC/OPEN.md` P1, adjusted to that line, and extend the README sentence of TB.4
   by one clause. Conjecture T stays open in general. No status of the twelve conjectures changes. COPY list:
   `W2/P1T-LEVEL3.md`, `W2/REFEREE-P1T3.md`, `W2/p1t3-ref`, and `W2/REFEREE-P1T3-R4.md` if the Ready line names it
   (`W2/p1t/level3` comes with `W2/p1t`; compiled programs are skipped by the binary filter: check).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- `PUBLIC/publish.py` COPY list: with item 2, `TL/EFFECTIVE.md`, `TL/REFEREE-TL.md`, `TL/e`, `TL/e-ref` (never
  `TL/BRIEF.md`; the compiled search program is skipped by the binary filter: check); with item 1,
  `EX/P15-EXTERIOR.md`, `EX/REFEREE-P15.md`, `EX/p15`, `EX/p15-ref` (compiled
  programs are skipped by the binary filter: check; large count outputs: keep what the size filter keeps and say
  what was skipped). NEVER `EX/q1/`, `EX/q9/src`, `EX/q9/txt`, no BRIEF file, nothing of `F12S/r6-work/`,
  `F12S/e0-work/`, `F12S/design6-work/`, `F12S/design7-work/`, `F12S/DESIGN-ROUND6.md`, `F12S/DESIGN-ROUND7.md`,
  `F12S/BRIEF-LEG6.md`, `F12S/BRIEF-LEG7.md`, `F12S/r7-work/` (ADD this prefix to EXCLUDE_PREFIXES: round 7 of
  the Lean line started at 17:5x UTC), `F12S/sketch/` (unless an item below says a Lean round is audited), nothing of assignments
  still running or unrefereed (`EX/q10`, `EX/Q-CUBES-TWOSIDED.md`, `EX/p16`, `EX/P16-EXT.md`,
  `EX/p16-ref`, `EX/REFEREE-P16.md`, and, until item 4 is READY, `W2/p1t/level3`, `W2/P1T-LEVEL3.md`,
  `W2/REFEREE-P1T3.md`, `W2/REFEREE-P1T3-R4.md`, `W2/p1t3-ref`, and, until item 3 is READY, `W2/p6b`,
  `W2/p6b-ref`, `W2/P6-TEMPLATES.md`, `W2/REFEREE-P6B.md`). The author of the published `W2/P1-CONJECTURE-T.md` was told to leave
  that file as it is and to write the level-3 assignment into `W2/P1T-LEVEL3.md`: if you find an unrefereed
  section inside `W2/P1-CONJECTURE-T.md` all the same, tell me in your hand-back before the dry run.
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal, outside the results: round 95 published at 17:18 UTC and synced at
  17:19 UTC; the Lean line of round 6 as the plan's log has it at the time you write (no hypothesis discharged; the
  package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12).
- The Claude doc: one status update in the usual place.

## Hand back

The usual log, whether the dry run of `python3 PUBLIC/publish.py` (no push) passes its lint, and the README counts.
Do not push: the director publishes and syncs.

## Ready

- Item 1 (P15): READY (repairs R1 to R8 applied 17:25 UTC, none contested; with R2 the statements §8 (3), (6) are
  no longer part of H3⁺: take the hypothesis list from the repaired report).
- Item 2 (TL): READY (repairs R1 to R3 applied 17:36 UTC, none contested).
- Item 3 (BX.7, P6B): READY for the THEOREM (repairs applied 17:39 UTC, none contested). The computation for
  3,202 to 7,021: NOT YET VERIFIED by a second program: record no outcome for it (the report's §7a is marked
  unverified; say only that a computation for that range has been run and awaits an independent check), unless a
  later line here says otherwise. The certificate files `W2/p6b/cert_*.txt` are about 19 MB: leave them OUT of
  the public copy in this round (add them to the exclusions; they are published with their verification).
- Item 4 (level 3 of Conjecture T): READY (repairs R1, R2, R4, R5, R6 applied 17:48 UTC, none contested; the
  referee's report has no R3). For b = 2p²: the referee wrote a proof of level 3 for every prime p ≥ 13 (his
  report §8a), and the AUTHOR checked it line by line with his own class table and exact counts
  (`W2/REFEREE-P1T3-R4.md`: proved as stated; b = 50, 98, 242 by exact count, 338 also counted): record it as
  "written by the referee, checked once by the author, not in Lean", so level 3 holds for b = 2p² for every prime
  p ≥ 5 as well; copy `W2/REFEREE-P1T3-R4.md`. With TB.4 (levels 1, 2, 4 for 2q and 2q²): say exactly which
  product bound follows for 2q² (take it from the repaired report's §7; if it does not state one, state none).
