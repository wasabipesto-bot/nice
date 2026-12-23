# Clerk note for recorder round 100 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 99, from 19:19 UTC on). Source reports are the authority
for every number and wording. Record only the items whose line under "Ready" says READY. No status of the twelve
conjectures changes unless an item says so. Nothing below is in Lean unless an item says so.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **EX.16 The open statement behind H1 as an exact sum of squares, and as a bilinear statement sufficient for
   H1; the identity of the four corners gives no inequality in the needed direction (ours; written; refereed
   once with independent recomputation, repairs applied).** Sources: `EX/Q-CORNERS.md` (as repaired, first line
   says so), `EX/REFEREE-Q13.md`, files `EX/q13/`, `EX/q13-ref/`. Record, in the repaired report's and the
   referee's wording: (Δ-H1_K) is NOT proved, nothing unconditional about existence follows; Theorem 1 and
   Corollaries 1, 2 (the weighted average of 𝓑 is real and equals SOS1 and SOS2; the truncation to J(r,s) costs
   nothing; avg 𝓑 ≥ −1/(S−1), so (Δ-H1_K) is an upper bound on a sum of squares); the restatement (MS_K) with
   the referee's repair (an ADDITIVE loss b^(−D), not a factor); the sandwich and what the referee confirmed:
   **the bilinear statement E^πθ ≤ ε^Δ/ρ is sufficient for H1 with no loss; E^πθ ≤ (2ε^Δ)^(1/2) is only
   necessary** (quote both with their constants from the report); 𝓓 = E_V 𝓑(f_V), the constant block shift,
   Lemma D″ (constant ≈ 908 ≤ 925) and (CT^(B,sh)_K)(h_b) ⇒ (Δ-H1_K); Proposition 2 EXACTLY as the referee
   words it (its instance lies outside the class of (Δ-H1_K): it refutes the monotonicity "true fibre ≤ fibre
   average" for positive forms with an arbitrary weight, it does not contradict (Δ-H1_K)); Lemma T as repaired
   (the remaining term is the same form for a wider class, not an instance of (Δ-H1_K)); N1 to N4 are all f ≡ 1
   on J; the two implications about single-copy bounds. Computations: the author's identities at b = 3 and 5,
   the referee's own recomputation at (3,5,1), (3,6,1), (5,5,1), the exact examples at b = 3 (L = 5 verified in
   exact rationals by the referee; L = 6 as the repaired report states their status). The author's judgement,
   to be recorded AS a judgement: what remains is cancellation along the cubic progressions, the Weyl-sum
   problem where Theorem L stops; nothing narrower than (Δ-H1_K) was found. Use the referee's two sentences
   (his §5) for `PUBLIC/OPEN.md` P13. `PUBLIC/DEAD-ENDS.md`: one paragraph (positivity and resampling: convexity
   only; the 16-term splitting returns the problem), with its nearest earlier item (EX.15's dead ends). Not
   checked by the referee: his list. COPY list: `EX/Q-CORNERS.md`, `EX/REFEREE-Q13.md`, `EX/q13`, `EX/q13-ref`
   (remove them from the exclusions). NOT `EX/BRIEF-3.md`.

2. **(no new label: a dated update of EX.15) The judgement about the four corners is corrected.** Source:
   `EX/REFEREE-Q13.md`, verdict 7 (c). EX.15 recorded, as a judgement, "a proof must use that the four corners
   carry the same function, or prove such a single-copy bound". The referee of Q13 shows that this is vacuous as
   worded: every proof of (Δ-H1_K) proves an unweighted single-copy bound anyway (Lemma P). Add a dated update
   line inside EX.15 (keep the old sentence, marked superseded) with the referee's corrected sentence, quoted
   from his report; replace the sentence wherever round 99 put it (`PUBLIC/OPEN.md` P13, `PUBLIC/DEAD-ENDS.md`,
   README if there) by the corrected one: current state only in the status documents.

3. **TB.8 Conjecture T for b = 2q at every level up to about √(q/96), uniformly in the level (ours; written;
   refereed once with independent exact tests; no repair needed, four notes applied).** Sources:
   `W2/P1T-ALL-LEVELS.md` (first line says the notes are applied), `W2/REFEREE-P1T-ALL.md`, files `W2/p1t-all/`,
   `W2/p1t-all-ref/`. Record, in the report's and the referee's wording: Theorem H (b = 2q, q prime: level i
   holds, i.e. T_{i+1}(2q) ≤ (2q − 2i)·T_i(2q), for every odd i ≥ 3 and every prime q ≥ 36i² − 18i, and for
   every even i ≥ 6 and every prime q ≥ 96i² + 16i; levels 1 to 4 for every prime q ≥ 5 from the earlier
   entries); Corollary H′ (the product bound T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for every k with
   96(k − 1)² + 16(k − 1) ≤ q, and for every k ≤ 5 at every prime q ≥ 5; the two examples q = 10⁴: k ≤ 11,
   q = 10⁶: k ≤ 102); the new parts in two sentences (the diagonal balance and the closed family bound σq + κ;
   the zero-pattern lemmas, proved for every i; the class 3s ≡ −1 paid through Lemma 4, whose proof is uniform
   in even i); the thresholds are about 3 to 12 times the computed ones of TB.6 and TB.7, which stay the
   sharper statements at the levels they cover (say so: TB.8 does not replace them); the referee's independent
   exact tests (levels the author did not test; about 6,200 and 4,900 LPs; σ-enumeration to i = 80): tests, not
   proof. OPEN after this, in the referee's wording: the levels between about √(q/96) and q − 1 (the tree has
   q − 1 levels; the method is "slope q against constants of order i²" and stops near i ≈ √q: the last clause is
   a judgement), level 5 at 41 ≤ q ≤ 139, the gaps below the thresholds at each level, b = 2q² at levels ≥ 5,
   every other composite base that is not a prime power; Conjecture T stays open in general. The author's
   computed levels 10 and 12 (q ≥ 813, q ≥ 1169) are COMPUTED ONLY and not refereed: record them so or leave
   them out. Use the referee's sentences for `PUBLIC/OPEN.md` P1 (one current statement for the 2q line:
   merge with round 99's sentence, current state only) and for the README sentence where the tree bound is
   described. Not checked: the referee's list. COPY list: `W2/P1T-ALL-LEVELS.md`, `W2/REFEREE-P1T-ALL.md`,
   `W2/p1t-all`, `W2/p1t-all-ref` (remove them from the exclusions; binaries skipped: check).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- Exclusions still in force: everything of the Lean rounds 6, 7, 8; `EX/BRIEF-3.md`; `EX/Q-CT-ADVERSARY.md`,
  `EX/q12` (still running); `W2/P4-SINGLE-LABELS.md`, `W2/p4` (still running: ADD them to the exclusions; item 3 lifts the all-levels files);
  the running level-5 batch files in `W2/p1t-even/` as in round 99; the P6 parts A/B run files and
  `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab` (unless an item below lifts them).
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: as usual; round 99 published and synced at 19:17 and 19:18 UTC; the
  Lean line as the plan's log has it at the time you write (no hypothesis discharged unless the log says an
  audit is in; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of
  conjecture 12).
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (EX.16, Q13): READY (all five repairs applied 19:29 UTC, none contested).
- Item 2 (the update of EX.15): READY with item 1.
- Item 3 (TB.8, all levels): READY (notes N1 to N4 applied 19:37 UTC, none contested).
- The round is started by the director at 19:37 UTC with these three items. DONE: published `02ad17e`, synced `5cbf101f` (19:43, 19:44 UTC).
