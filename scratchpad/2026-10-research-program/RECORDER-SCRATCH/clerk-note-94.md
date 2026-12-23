# Clerk note for recorder round 94 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 93, from 15:51 UTC on). Source reports are the authority
for every number and wording. Each report below was refereed once today and repaired by its author afterwards (its
first line says so). Nothing below is in Lean. No status of the twelve conjectures changes.

**Record only the items of this note whose line in the list "Ready" at the end of this file says READY.** The
director adds items to that list as referees and repairs come in; an item not listed there waits for round 95.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **EX.10 Lowering the degree for cubes: the route stops, and why (ours; written; refereed once, repairs
   applied).** Sources: `EX/Q-DEGREE-LOWERING.md`, `EX/REFEREE-Q6.md`, files `EX/q6/`, `EX/q6-ref/`. Record, in the
   report's and the referee's wording: what "route 3" of EX.5 was; that for cubes it stops and at which step; the
   box-norm reformulation (one direction only: say which); Lemma 4 with the repaired bound (≤ 3b^(−(µ−3v)) as the
   repaired report states it); Lemma 5, which REFUTES the first lemma proposed in `EX/Q-LITERATURE.md` §6 for long
   windows (add a pointer at EX.5's entry: do not rewrite EX.5); the computation (the structured excess over the
   noise model is real, of the size the sources give (take the figure and whose it is from them), its cause NOT
   tested: say so). Judgements stay labelled as judgements.
2. **EX.11 The cubic Weyl sum with prime-power modulus at the top level (ours; written; refereed once, repairs
   applied).** Sources: `EX/Q-WEYL.md`, `EX/REFEREE-Q9.md`, files `EX/q9/` (ONLY its scripts and outputs: NEVER
   `EX/q9/src` or `EX/q9/txt`, which hold downloaded papers), `EX/q9-ref/`. Record: what the literature gives (nothing
   past exponent 1/4 at q ≈ N²; the readings' depth as the report's §1 states it; "uniform in q" is the author's
   gloss); Theorem B and Theorem C as they now stand (copy the statements from the report); Corollary C′: the
   statement W(θ) AS WRITTEN in `EX/Q-CUBES.md` §6 (uniform over every class mod b − 1 and every level), and its A_b
   form, are FALSE for θ > 1/3, while the level-weighted form that the implication to Lemma Q needs, W(θ) restricted
   to high levels, and W′ are untouched (so: no consequence for the lemma either way; add a pointer at EX.6's entry
   where O1 is quoted, do not rewrite EX.6); Proposition D with the referee's sharpening; the referee's Corollary D′
   (no positional corollary goes beyond C1's |S| < L/2, whatever the shape of S: proved by the referee, written into
   the report with credit; one reader); the binding level x* = (max S + 1)/L (the first version's "the top level
   always binds" was wrong as worded); what route S would need (a judgement). Not checked by the referee: the
   author's two programs not re-run; three literature sources; whether (2e) is proved at λ = 1/3.
3. **(the next label of the series in which the ceiling 0.90 of the two-breakpoint reset skeleton and item P11 were
   recorded) The ceiling 9/10 as a theorem on one slice (ours; written; refereed once, repairs applied).** Sources:
   `W2/P11-CEILING.md`, `W2/REFEREE-P11.md`, files `W2/p11/`, `W2/p11-ref/`. Record: the slice exactly (q = 3,
   γ = 6, j₀ = 1, t = 0, minimal e₀, odd k, any ℓ₀ and phases); Theorem 1 with its explicit error term as the
   repaired report states it, under its two conditions; Corollary 1 (limsup D/b ≤ 9/10 on the slice when m → ∞,
   m²/b → 0, ℓ₀/m → 0) and the line for Theorem A2 (sharp to 556·b^(2/3) + O(b^(1/3))); which small-k cases rest on
   computed conditions ([P + V]); Proposition 2 (where the method stops: (a) as stated, (b) for adjacent arcs; the
   class of bounds it rules out, in the referee's words; its use beyond q = 3 leans on the record's lane calculus,
   which is checked by computation, not proved); the referee's remark that the computation cannot test 9/10 at the
   reachable k (the bound is 1.2 to 1.8·b there); NOT proved: the rest of the family, and any cap below 1 for
   general short-lane reset geometries. Use the referee's public sentences (his report's last section) for the
   README and OPEN wording.

4. **EX.12 The four-fold window lemma for squares on short windows, and a first two-sided case of the model lemma
   (ours; written; refereed once, repairs applied).** Sources: `EX/Q-FOURFOLD.md`, `EX/REFEREE-Q7.md`, files
   `EX/q7/`, `EX/q7-ref/`. Record: Theorem W exactly as the repaired report states it, described as a
   restricted-range VARIANT of the open lemma quoted in EX.8 (stronger in F and in n; windows of about L/5;
   explicit error; the open lemma's own form only for ρ, σ, κ ≤ L/25 and b ≥ an absolute b₁), NOT as a proof of
   that open lemma; Corollary Q exactly (prime b; n over an interval J with b^L/|J| ≤ 2b^(2/3) or a class mod b − 1
   inside it; arbitrary factors bounded by 1 of the digit of n² at every position outside S; the strip; the count
   (4K + o(1))b/ln b; b₀), as the first two-sided case IN OUR RECORD; the referee's judgement, in his words, that
   Theorem W is the published double van der Corput method along squares made explicit in the base and not new in
   substance; the tests (steps only, worst ratio 0.97, no failure; the theorem as a whole is vacuous at every
   computable size); what was not checked; NOTHING about cubes beyond the report's repaired paragraph, labelled as
   a judgement. Use the referee's two sentences (his §7) for README and OPEN wording. EX.8's entry gets a pointer
   (its open lemma is now proved on a restricted range; the full range stays open): do not rewrite EX.8.
5. **(the next label of the series in which C6B.1, C6B.2 and item P9 were recorded) Designed roots for even
   exponents: where the odd construction fails, and a verified substitute (ours; written; refereed once, repairs
   applied).** Sources: `W2/P9-EVEN.md`, `W2/REFEREE-P9.md`, files `W2/p9/`, `W2/p9-ref/`. Record: I_b = ∅ when
   4 | k (proved); Theorem N as repaired (state its hypotheses; which members are excluded: the odd-k members in the
   block-reset skeleton, the outer-slope ±1 case only for three-lane full-reset members; (e) as proved or as
   restricted by the author's repair); Lemma P; the substitute member: digits verified at k = 14, 18, 22 by the
   referee and the author and at k = 26 by the author only, k = 30 a formula-set value; D/b per k under the rule
   the repaired report fixes (the text and the code disagreed before the repair: say which rule the numbers are
   for); **for even k nothing positive is proved**: say so in those words. The report's section "Correction to the
   record": add a dated correction note to `AGENDA/LINE-A-STEP1.md` at the place it names (old sentence kept and
   marked, corrected sentence with today's date and the two sources); do not rewrite the file otherwise. Judgements
   stay labelled.

6. **EX.13 A numerical test of H1 at small bases against a structured adversary (ours; computation; the first
   version refereed once, then RERUN under a rule fixed in advance; the rerun itself has had no referee).** Sources:
   `EX/Q-ADVERSARY.md` (its first line and its section on the rerun), `EX/REFEREE-Q5.md`,
   `EX/q5/DECISION-RULE-2.md`, files `EX/q5/` (raw outputs `run2-29.out`, `run2-3753.out`), `EX/q5-ref/`. Record:
   the first version's verdict was WITHDRAWN after the referee found a structured adversary that beat its table
   (the factor e(a·d/(b − 1)): 0.2961 against 0.1862 at |S| = 1 and 0.0834 against 0.0355 at |S| = 2, b = 29); the
   rerun's statistic (the best value found divided by the product Φ of H1's F over the flat positions) and its
   table per base and |S| (copy it from the report); the verdict in the report's words: a null result, the best
   value stays below Φ in every cell tested (b = 29, 37, 53); H1 makes NO numerical claim at these bases, so this
   is a sanity check, not evidence of the size a proof would need; the maximisers are the relation-(R) twists with
   one common frequency (pointer to EX.6, where (R) is recorded); the control and its limit at |S| = 1; what was
   not run. Say plainly: the rerun was not re-checked by a referee; the referee's own adversary values were
   reproduced by the author.

7. **(the next label of the series in which item P6, "no further congruence", and its earlier items were recorded;
   the report's §6 names them) No further congruence: exact verification to base 100 and the digit-sum part for
   every base (ours; written and computed; refereed once with independent recomputation, repairs applied).**
   Sources: `W2/P6-CONGRUENCE.md`, `W2/REFEREE-P6.md`, files `W2/p6/`, `W2/p6-ref/`. Record: the exact statement
   P6(b, C) on root classes (the record had not defined "class"; the referee: the reading is faithful and stronger
   than the item's wording); the reduction P6(b, C) ⇔ Λ_C = Λ_triv (Lemmas 1 to 3, proved); VERIFIED for every
   admissible 12 ≤ b ≤ 100 and every root class (54 bases, 191 classes; recomputed by the referee with his own
   code, 191 of 191; 158 of 158 stored certificates at 33 to 100 re-checked), with the finer classes and split
   histograms at the bases named, and the FAILURE for every admissible b < 12 (b = 2 included) because the classes
   have too few members; Theorem D (for every admissible b ≥ 12 and every root class the digit sum carries no
   congruence beyond mod b − 1; thresholds of the construction per residue of b mod 5; computation below, the
   author's 7,658 classes with the referee's independent sample of 479), hence P6 ⇔ Λ_0 ⊆ Λ_C; OPEN: the balanced
   part for every large base, as the two well-posed sub-statements TC′ and S8 of the referee with his proved
   implication (quote them from the repaired report); the proved obstructions of §5 (labels as there: [P], [V],
   [J]). Not checked by the referee: the author's own programs, the degree-9 template run, the §5.2 ranks, the
   full 7,658-class computation beyond his sample. `PUBLIC/OPEN.md` P6: verified range, Theorem D, and TC′ + S8 as
   what remains (an assignment on them is starting: record no outcome); `PUBLIC/README.md`: one sentence where P6
   or the congruence obstruction is described, if anywhere; `PUBLIC/DEAD-ENDS.md`: the proved obstructions of §5.
   COPY list: `W2/P6-CONGRUENCE.md`, `W2/REFEREE-P6.md`, `W2/p6`, `W2/p6-ref` (certificate files may be large:
   keep what the size filter keeps and say what was skipped).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- `PUBLIC/README.md`: conjecture 6's section (or wherever the reset skeleton's ceiling is described) gets the
  slice theorem in one sentence, from the referee's public sentences; the existence clause gets nothing new unless
  an item below says so. Table: 12 rows; sections: 12; current state only.
- `PUBLIC/OPEN.md`: P11: what is now proved (the slice) and what is open (the rest of the family; a cap below 1 in
  general), with Proposition 2 as the place where this method stops. P13: under the sub-statements for cubes, the
  corrected standing of W(θ) (EX.11) and of route 3 (EX.10), each in one or two sentences.
- `PUBLIC/DEAD-ENDS.md`: route 3 for cubes (EX.10) with its exact stopping step and its nearest earlier item; the
  uniform form of W(θ) past 1/3 (EX.11) as a refuted statement, with what survives; the method's limit of P11
  (Proposition 2), labelled as the report labels it.
- With item 4: `PUBLIC/README.md`'s existence clause and `PUBLIC/OPEN.md` P13 get the referee's two sentences on
  squares (a first two-sided case; nothing for cubes). With item 5: `PUBLIC/OPEN.md` P9 gets what is proved (the
  exclusions) and what is open (any positive construction for even k), and `PUBLIC/DEAD-ENDS.md` the reasons the odd
  construction fails. COPY list with item 4: `EX/Q-FOURFOLD.md`, `EX/REFEREE-Q7.md`, `EX/q7`, `EX/q7-ref`; with item
  5: `W2/P9-EVEN.md`, `W2/REFEREE-P9.md`, `W2/p9`, `W2/p9-ref`.
- With item 6: COPY list `EX/Q-ADVERSARY.md`, `EX/REFEREE-Q5.md`, `EX/q5`, `EX/q5-ref` (large raw outputs or
  factor dumps: keep what the report cites, let the size and binary filters do their work, and say in your log what
  was skipped); `PUBLIC/OPEN.md` P13 gets one sentence (a small-base test found no violation; it is no evidence at
  the bases H1 speaks about).
- `PUBLIC/publish.py` COPY list: `EX/Q-DEGREE-LOWERING.md`, `EX/REFEREE-Q6.md`, `EX/q6`, `EX/q6-ref`,
  `EX/Q-WEYL.md`, `EX/REFEREE-Q9.md`, `EX/q9-ref`, and of `EX/q9` ONLY the files that are ours (scripts and
  outputs at its top level): `EX/q9/src` and `EX/q9/txt` must be in EXCLUDE_PREFIXES before `EX/q9` is copied at
  all; verify with the dry run that no file under them, and no PDF, is in the output. `W2/P11-CEILING.md`,
  `W2/REFEREE-P11.md`, `W2/p11`, `W2/p11-ref`. Compiled programs are skipped by the binary filter: check (`EX/q9`
  has a C program). NEVER `EX/q1/`, no BRIEF file, and nothing of `F12S/r6-work/`, `F12S/e0-work/`,
  `F12S/design6-work/`, `F12S/DESIGN-ROUND6.md`, `F12S/BRIEF-LEG6.md` (check that `F12S/r6-work/` and the brief are in
  EXCLUDE_PREFIXES: `F12S` is copied as a whole). Nothing of assignments still running or unrefereed.
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal, outside the results: round 93 published at 16:05 UTC; the Lean line
  for conjecture 12 (round 6, target: the hypothesis `c12_69`): the design (`F12S/DESIGN-ROUND6.md`: 40 analytic
  statements, 199 ledger rows, 22 retests, a certificate of 6,416 cases; about 23.5 legs), the pilot of the
  certified evaluator finished (sound core, not audited), legs 1 to 4 built without `sorry` by 16:15 UTC, one
  frozen statement found false as stated and corrected under a primed name (D4), four builders from 16:18 UTC; no
  hypothesis discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of
  conjecture 12.
- The Claude doc: one status update in the usual place.

## Hand back

The usual log, whether the dry run of `python3 PUBLIC/publish.py` (no push) passes its lint, and the README counts.
Do not push: the director publishes and syncs.

## Ready

- Item 1 (EX.10): READY.
- Item 2 (EX.11): READY.
- Item 3 (P11): READY.
- Item 4 (EX.12): READY.
- Item 5 (P9): READY (repairs applied 16:25 UTC; (e) of Theorem N was RESTRICTED, not proved, in the uncovered
  case R ≤ |λ| < 2R: record it as restricted). Marked READY at 16:26 UTC, after the round had started.
- Item 6 (EX.13): READY.
- Item 7 (P6): READY (repairs applied; marked READY at 16:28 UTC, after the round had started).
