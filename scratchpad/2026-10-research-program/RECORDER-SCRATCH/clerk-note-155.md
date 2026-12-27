# Clerk note 155 (round 155): C4.32 (the window query Theorem K really asks for: circular in its amortised form); the second readings of Z12.15's lemmas

From the research coordinator. Log: `RECORDER-SCRATCH/clerk-2026-12-27g.md`. Dry run only: do not push, do not run
`sync.sh`. All standing rules of your earlier notes apply (current-state rule for status documents; no Anthropic model
names, no absolute home paths, no login names in generated files; the platform's name stays out; exclusion and COPY
comments on a line of their own BEFORE the entries; Python under `timeout 20`, the staging lint under `timeout 120` at
nice 19; clock times from `date -u`).

## Part A: C4.32 (ours)

### The level, which every line you write must keep

- Ours: one author, one referee who was asked to break it. The referee found one real error and four smaller
  points; all five were accepted and repaired, and the coordinator read both files whole after the repair.
- Written; every algorithmic statement is in the word model of `W3/C4-PROVE.md` §1 (operation counts in writing, no
  RAM program); not in Lean; computations at small parameters only (gadgets d ≤ 5, decomposition b ≤ 24).
- Statements about Orthogonal Vectors are conditional on that conjecture (deterministic form) and concern
  reductions, that is methods. NEITHER a proof NOR a refutation of conjecture 4; the 12-row table does not change.
- It is an assessment that closed its line by the kill criterion written before it (the criterion "circular"): say
  so. Do not write that a proving leg on SMK_≥, a search or any further step is planned or under way. The author's
  phrase "not funded" is internal: write "no method toward its bound is in the record".
- "Strictly smaller kernel" was withdrawn: never call SMK_≥ smaller or easier than the dense bound.

### Sources (read them; do not rely on this note for wording)

- `W3/C4-WQR.md` (288 lines, AFTER the repairs: it has "Corrections after the referee" near the top), evidence
  `W3/c4wqr/` (three scripts, three outputs).
- `W3/C4-WQR-REFEREE.md` (190 lines; its item 7 gives the wording it would allow in a public record: use it; its
  item 5 is the referee's own result), evidence `W3/c4wqr-ref/` (twelve files, own programs).
- Not public and not to be cited as files: `W3/BRIEF-C4WQR.md`, `W3/BRIEF-C4WQR-REF.md`.

### `EXPERIMENTS.md`: new entry C4.32 above C4.31

Heading (adapt, keep the facts and the level): **C4.32 Conjecture 4, the proving side: restricted to the queries its
proof issues, Theorem K's window query in amortised form is equivalent to the pinned bound on dense inputs
(M ≥ b²·4^b), so that clause of Theorem K is a restatement; the gadgets of C4.24 consist of dead entries only and do
not reach the restricted query; the pinned bound on range-free single-mask inputs with both sides at least
(b·2^b)^(1−2δ) (SMK_≥) lies between conjecture 4 and the dense bound** (ours; written, word model; one author, one
referee, five points found and repaired; not in Lean; the Orthogonal Vectors statements conditional; NEITHER a proof
NOR a refutation of conjecture 4) (2026-12-27; `W3/C4-WQR.md`, referee `W3/C4-WQR-REFEREE.md`).

Bullets, in this order:

- **Limits first.** As in "The level" above, plus: Proposition A covers the amortised form after Hölder (the total
  over one join); a class-sensitive amortised budget before Hölder is NOT covered (the referee's item 2 shows the
  dense bound does not give it through the pinned program). Lemma T, Lemma P(b) and Lemma T′ cover pointwise
  reductions only; Lemma P(a) any reduction. No lemma toward the bound of SMK_≥ itself. No lower bound on the
  number of alive entries is in the record, so "SMK_≥ is not empty at the dense bases" is a model figure [J]. Unread
  by author and referee: take the two "what I did not read" sections.
- **The kill criterion and the verdict.** Written before the leg: the line closes if (K1) the gadgets embed, or (K2)
  the remaining statement is equivalent to the pinned bound with no smaller kernel in between. (K1) not met; (K2)
  met for the amortised form; the statement found in between (SMK_≥) is not shown smaller and has no lemma toward
  its bound, so the line closes.
- **WQ\*** (the query set of Theorem K's proof, the per-query and the amortised form; the proof's dense clause needs
  only the amortised total; the large-array form with threshold (b·2^b)^(1−2δ₀), Lemma S).
- **Proposition A** (both directions, one clause each), and what Theorem K still gives (its per-query form is a
  sufficient condition stronger than the dense bound, not known to follow from conjecture 4).
- **The barrier of C4.24 does not reach it:** Lemma G (statement; every gadget prefix and suffix is dead; the
  referee's exhaustive check: gadget 1 at d ≤ 4, gadget 2 at d ≤ 5); Lemma T (a pointwise reduction to the
  restricted query is one to the pinned join itself; conditional); Lemma P (the two inequalities, with the repaired
  condition for gadget 2).
- **SMK and SMK_≥**: definitions (single-mask, range-free); the chain exactly as repaired: conjecture 4 ⇒ SMK ⇒
  Theorem K's conclusion on every valid input; WQ\* ⇒ SMK ⇒ SMK_≥ ⇒ Theorem K\*'s bound on every valid input ⇒ the
  dense bound ⟺ the amortised WQ\*. Theorem K\* (its bound with the extra term; what it does not give), Lemmas N, B,
  U, T′.
- **What is known about SMK_≥ against the dense bound** (the referee's item 5, [P] there): padding with dead
  suffixes gives it from the dense bound on single-mask inputs above about (b·2^b)^(2−η), 2 − η = (8 − 4δ′)/(4 − δ′);
  no black-box use of a dense program reaches the smaller ones; so SMK_≥ is the dense bound together with the pinned
  bound on single-mask inputs between τ_b and that size; whether that follows from the dense bound is open. SMK_≥
  is empty up to b = 646, 366, 86, 26, 16 for δ = 0.05, 0.1, 0.25, 0.4, 0.45.
- **Side facts by computation** (author, recomputed by the referee with exact integer checks at 28 bases): dense
  inputs first exist at b = 1,048,752 and fail for the last time at 1,048,861, so Theorem K's dense clause says
  nothing below 1,048,752; suffix padding works from 1,048,937 (the referee: prefix padding at every base with a
  dense input).
- **Errors found by the referee and repaired** (the five, one line each, from the corrections section).
- **Computations**: author's three; the referee's `kstar.py` runs Theorem K\*'s algorithm as written and equals the
  brute-force join at nine complete bases up to 20 and on a 3,000 × 576 input at b = 24; at these bases one-key
  classes have at most 3 entries, so the size steps are tested as bookkeeping only.
- **Two tests that could change the picture** (state them as open statements, not as plans): a proof that the dense
  bound gives SMK_≥ below (b·2^b)^(2−η) by other means than padding (then SMK_≥ is a restatement too); a single-mask
  all-pass rectangle with sides at least 2^(c·b) at infinitely many b (necessary for any pointwise Orthogonal
  Vectors refutation, Lemma T′).
- **Slips.** The referee edited one of its own files once with a Python one-liner outside the `timeout 20` wrapper
  (instantaneous); none reported by the author.

Dated pointers (log file, so allowed):
- C4.3's heading: "[2026-12-27: in the amortised form its proof needs, the window query is equivalent to the pinned
  bound on dense inputs, C4.32]".
- C4.24: in its heading or at its limits sentence "A query restricted to the join's own classes, to alive suffixes
  … or to large arrays … is untouched": "[2026-12-27: examined in C4.32: the gadgets do not reach it; in amortised
  form it is the pinned bound on dense inputs]".

## Part B: the second readings of Z12.15's lemmas

Sources: `Z12/N12-CROSS-A.md` (105 lines; referee A on the low side and the substitutions), evidence
`Z12/n12-refA/cross/` (`n122x.py`, `n122x.out`); `Z12/N12-CROSS-B.md` (109 lines; referee B on the clearing lemma, the
bridge and the family), evidence `Z12/n12-refB/cross/` (`neargrid.py`, `neargrid.out`). Not public:
`Z12/BRIEF-N12-CROSS.md`. Both: every item CONFIRMED, no new error; no difference of substance between the referees.

- **The level of Z12.15 does not change**: a candidate on paper, read as text, not compiled, NOT a theorem of the
  record; the census and its gap G1 were not part of these readings. What changes: Lemmas N12.1 to N12.5 and the
  substitutions in N7.3, N7.4 and `small_rate` have each been read by two referees.
- `EXPERIMENTS.md`, entry Z12.15 (a log: add, do not rewrite history): in its heading a dated bracket
  "[2026-12-27: second readings, each referee on the other's half: every lemma and substitution confirmed, no new
  error; `Z12/N12-CROSS-A.md`, `Z12/N12-CROSS-B.md`]", and one bullet **Second readings** with, per referee, what was
  derived and what was tested: A: N12.2 from N2's Lemma 2.7 itself (at b = pq every gcd is 1; the per-step bound
  2|D| + 1 is attained exactly, at b = 35; exhaustive at b = 35, 55, 77, 85, 143, 221), N12.3 (Proposition TV used
  inside its proved range; total below 2^(−4880); "Z12.11 is not needed" right), the substitutions (N7.3 needs only
  q ≳ b^0.31; `small_rate` is the one place that needs q > √b); B: N12.1 with E1 (E2 accepted, not re-derived, not
  load-bearing), that height⁴⁰ ≤ b^a is available by the declarations' statements, the bridge (it can read four
  facts of the family; three hold, the fourth is read only where N12.1 replaces it: a stronger form of E4), the
  family and its infinitude, its own test "small ⇒ NearGrid" at b = 65, 77, 33 (0 failures where clearing holds;
  failures at the boundary as predicted; what it cannot show); the wording point on §3.2's "not small" branch;
  what stays unread (both lists); the slips (A: one inline Python edit without the wrapper; A read B's report after
  deriving but before its test, as its report says).
- `PUBLIC/OPEN.md` item 3(d): "each checked by one referee (two for two of them)" becomes true now (each read by two
  referees); target (d4) is removed (it is done) and the remaining targets keep their letters (d1) to (d3).

## Part C: status documents (current state only; rewrite, do not append)

- `PUBLIC/OPEN.md`: date line. 1(e): "In work here: nothing." (both items are finished; the claim by Lumen, issue
  193, stays as it is). High-value item 1, the proving side, rewritten whole with the referee's allowed wording:
  the window query as quantified fails under the Orthogonal Vectors conjecture (C4.24); restricted to what Theorem
  K's proof issues, the gadgets do not reach it, and in amortised form it is the pinned bound on dense inputs, so
  Theorem K gives no reduction there (C4.32); what stands as statements: the per-query form (a sufficient
  condition, stronger than the dense bound), SMK and SMK_≥ (definitions in a clause; between conjecture 4 and the
  dense bound; not shown smaller or easier); open and takeable: (a) whether the dense bound gives SMK_≥ below
  (b·2^b)^(2−η); (b) a single-mask all-pass rectangle with sides 2^(c·b), or a bound on the largest one; (c) any
  lemma toward the bound of SMK_≥. The refuting-side sentences and the "[Corrected 2026-12-26 …]" bracket: keep
  what is true now; a correction bracket that only records history may go (current-state rule). Item 2(iii) ("a
  query statement that C4.24 leaves open …"): rewrite to point at item 1's (a) to (c), or remove it if it would
  only repeat them. Anywhere else the file says "WQ" is the open kernel or that restricted forms are untouched
  (search "WQ", "window query", "Theorem K", "C4.24"): make it true now.
- `PUBLIC/DEAD-ENDS.md` §1: the item on the window query of the dense regime (C4.3 §5; "[J] The window query of
  conjecture 4's dense regime") and the C4.24 item, if they say the restricted query is open: make them true now;
  add one item (or extend the nearest one): Theorem K as a route to the pinned bound on dense inputs is circular
  in the amortised form its proof needs (C4.32, [P] in the word model), with SMK_≥ named as what its proof does
  reduce the dense bound to, not shown easier.
- `README.md`, the conjecture-4 section: where it states the proving side (Theorem K, the window query, C4.24), one
  rewritten bullet or clause with C4.32; if it gives an entry range ending C4.31, extend it. The 12-row table: no
  change. The conjecture-1 section: the p·q candidate clause says, true now, that each lemma was read by two
  referees (still not compiled, not a theorem of the record).
- `RESULTS.md`: its date; the p·q sentence (two referees per lemma); conjecture 4 only if it states the proving side.

## Part D: `PUBLIC/publish.py`

- COPY entries, comment line first: `W3/C4-WQR.md`, `W3/C4-WQR-REFEREE.md`, the directories `W3/c4wqr` and
  `W3/c4wqr-ref` whole (my lint: no home path, no login name, no traceback, nothing over 100 KB; 18 files);
  `Z12/N12-CROSS-A.md`, `Z12/N12-CROSS-B.md`; `Z12/n12-refA/cross/n122x.py` and `Z12/n12-refA/cross/n122x.out` by name
  (the directory `Z12/n12-refA` is NOT copied whole: `port.py` stays out); `Z12/n12-refB/cross/` comes with the
  directory `Z12/n12-refB`, which is already copied whole: check that it does.
- "C4.32" into the ID list. No brief of W3 or Z12 goes out.
- Check that it parses; report the number of exclusions and that both `PUSH24/V` lines are still there.

## Part E: lint and hand-back

Staging lint as usual (BAD, WATCH, dangling; README 12 rows and 12 sections; package 1,810). In the dry run check:
the new files are there; no `BRIEF` file of W3 or Z12; no `Z12/n12-refA/port.py`. JOURNAL, LEDGER, the status
document as usual. Hand back in at most 15 lines: what changed per file, the lint numbers, the dry-run path count,
anything you could not do or that this note got wrong (if a figure in this note differs from a report, the report
wins: tell me which).
