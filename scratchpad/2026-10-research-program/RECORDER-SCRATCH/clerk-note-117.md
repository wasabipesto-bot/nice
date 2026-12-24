# Clerk note for recorder round 117 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 116 is published (`c43da207`) and synced. Read the plan's "State" entries on conjecture 4 from the one that
starts "new research leg started: conjecture 4" to the newest. The four reports and their four referee reports
are the authority for every statement, number and wording; where this note and a source differ, the source wins
and you say so in the hand-back. One item, with status changes. The package pin STAYS (1,319 files); **nothing
about round 13 in any file of this round.**

## Entry for `EXPERIMENTS.md` (newest first; the record's numbering; the ID is a suggestion)

**C4.5 Conjecture 4: separated families, on which the cube window depends on the suffix alone and the join test
is single-entry conditions plus one disjointness of digit sets; an implication from a sampling statement to
"conjecture 4 as pinned fails under the Orthogonal Vectors conjecture"; a trade-off that rules that sampling
statement out on every separated family UNDER TWO MODELLING ASSUMPTIONS; the exact largest all-pass rectangles
at b = 17 to 32 (ours; written; four reports by one author, each refereed once by one referee with its own
programs; NEITHER a proof NOR a refutation of conjecture 4; the statement (Q) stays open).**

Sources: `W3/C4-Q.md` + `W3/C4-Q-REFEREE.md` (with "Repairs confirmed"), `W3/C4-QS.md` + `W3/C4-QS-REFEREE.md`
(with "Repairs confirmed"), `W3/C4-QC.md` + `W3/C4-QC-REFEREE.md`, `W3/C4-QE.md` + `W3/C4-QE-REFEREE.md`; folders
`W3/c4q/`, `W3/c4qs/`, `W3/c4qc/`, `W3/c4qe/` and the four `-ref` folders. The last two reports carry a dated
director's note at the head of their State sections with the referee's points (they were not repaired by the
author). Limits FIRST in the entry: conjecture 4 is open in both directions; Proposition E is unproved and,
under the stated assumptions, does not hold on separated families; nothing here gives an algorithm or a lower
bound for the pinned statement; one author, one referee, no Lean. Record, in the sources' wording:

- **Report 1 (refereed, repaired, repairs confirmed):** Lemma S; the separated families with the family
  conditions WITH the factor 3 (the referee's defect 1); Theorem P and Corollary P′; Proposition F (the sizes
  count VALID entries; the bound e^(Θ(b ln b)) for b = 3Q is asymptotic; b alone fixes s, e, L); Proposition PP;
  the statement (Q_S), its equivalence with (Q) inside one separated family, and "(Q_S) gives a yes to (Q)".
  [C]: the table of largest all-pass rectangles (max min(|X|, |Y|) at b = 17, 18, 20, 22, 24, 25, 28, 29, 30,
  32; which are exhaustive, which lower bounds; the referee reproduced b = 17, 18, 20 with its own program);
  the agreement with the independent-window model up to 30; inside separated families at b = 30 to 38 the best
  is 2 × 1; the measured single-entry rates and the [J] extrapolation (large rectangles only from about
  b ≈ 3,000), labelled as judgement. The referee's reading of the record: C4.4 is NOT contradicted (§6.1
  untouched; §5.3 true as written; §8's sentence true as an implication; Proposition Q correct and
  inapplicable to separated families; one sentence of §6.2 needs "with the window left to chance").
- **Report 2 (refereed, repaired, repairs confirmed):** Proposition E stated in full as a HYPOTHESIS; **Theorem
  I** (Proposition E and the pinned `conj4` together contradict the Orthogonal Vectors conjecture; what the
  referee checked against the pinned Lean, in its list); E_det; "a sampler of success 2^(−o(b)) at b = O(d)
  suffices"; Proposition G; Lemma Z and Corollary GZ; Lemma R2 with its repaired hypothesis; where it stops:
  (C) and (E), and the referee's judgement that (C) at 2^(−o(b)) is implausible under the random-digit model.
- **Report 3 (refereed; director's note for the wording points):** the bookkeeping (s in [(b − 6)/10,
  (b + 3)/10]; the levels the top-down design does not cover; the conflict with Corollary GZ); Lemma A; Lemma L;
  Corollary L′ as a statement about the IDEALISED one-step law whose hypothesis the true digits never meet;
  [C] the walks and searches (not covered by the referee); the missing statement (K), "not yet precise
  enough to attack" (the referee).
- **Report 4 (refereed; director's note for defects 1 to 4):** Lemma T0 (with v_p(3), nonzero entries, valid
  ranges; false without v_p(3): the b = 30 example); Proposition T with its two consequences; the exact
  parameters (e ≤ 1; a prefix has exactly s + e digits, a suffix at most s); **the conditional verdict, with
  BOTH assumptions named and labelled [J]** ((A) in the referee's precise form, and |D(x₀)| ≥ 2s − O(1)):
  about 4s entries must be good, at most 2s + O(1) can be designed, one sampler has density 2^(−Θ(b)); what
  would evade it, as the report lists it; the restated (Q_S) as "a" sufficient statement, with the model's
  counts labelled [J].
- Who checked what, per report (the referee's tables and "not covered" lists); the leads of the director that
  were wrong (the first brief's premise that an equidistribution theorem would answer (Q) with no; the
  joint-design lead in five places, as the third report lists them), in two clauses.

In entry **C4.4**: one dated note "[Note 2026-12-24: see C4.5: on separated families the window is not left to
chance; Proposition Q is correct and does not apply there]" at the sentence on replication; nothing else of C4.4
changes (the referee: it is not contradicted).

## Status files (current state only; short table lines; no row change: conjecture 4 stays open)

- README, section of conjecture 4: the current state in the section's own form: the two open statements stay
  (WQ; (Q)); add what is now known: separated families exist for every base with two coprime factors and
  reduce the join test (C4.5); (Q) inside one family is the single-entry statement (Q_S), open (the model
  predicts large rectangles only from about b ≈ 3,000 [J]); the route to a conditional refutation: the
  implication is proved (Theorem I), its hypothesis is ruled out on separated families under two modelling
  assumptions [J]. Keep it to a few lines; say what you cut if the section grows past its neighbours.
- `PUBLIC/OPEN.md`, the item of conjecture 4: (Q) and (Q_S) as they now stand; (K) only as "not yet a precise
  statement"; what would evade the trade-off, in one clause.
- `PUBLIC/DEAD-ENDS.md`: two short items: (a) Proposition E on separated families (the trade-off; under the two
  assumptions; why more primes, prime powers and the zero-window option do not help); (b) designing the top
  digits of x² and x³ together digit by digit (works only for an idealised law; carries; Lemma A; worst case
  about 0.04·b against s ≈ b/10 [J]).
- `RESULTS.md`: unchanged unless it lists entries of conjecture 4; say what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## `PUBLIC/publish.py`

- LIFT: remove the guard prefixes `W3/C4-Q` and `W3/c4q` (the four reports, four referee reports and eight
  folders are then copied by the `W3/` rules). STAY OUT, by name: `W3/c4q/C4-Q.before-repairs.md`,
  `W3/c4qs/C4-QS.before-repairs.md` (superseded copies with the defects); `W3/BRIEF-C4Q.md`,
  `W3/BRIEF-C4Q-REF.md` stay out by the prefix `W3/BRIEF` (check: zero briefs staged).
- The folders hold compiled programs and a `__pycache__` (seven files without a text extension): binaries and
  caches are skipped: check and list what was skipped; a single file above 5 MB is left out and named.
- Names and paths as always: no M4 login, no absolute home path (run scripts and outputs under the eight
  folders: check), no AI model name, not the platform's name. Lint the staged tree for all four.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,319 files),
the list of new `W3/` items staged and what was left out by name, what you did in README and `RESULTS.md`, the
zero counts (briefs, before-repairs copies, round-13 names), and whether the item was recorded. Do not push.
