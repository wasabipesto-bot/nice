# Clerk note 142 (director, 2026-12-26): two contributed results on the existence line (P13): the pure quadratic lemma for cubes in the full range, with a power saving, at every sufficiently large admissible base (pull request 176; it settles (O1) in writing); a twisted version with a small, undetermined fraction of free digit factors (pull request 178; a part of (O2), conditional on elementary tools of 176); and an explicit constant in the strip of the size bound at e = 1 (pull request 180; conjecture-4 line)

Two contributions of the contributor Lumen, merged at 13:15 UTC on 2026-12-26 (public repository `ab93406b`, now
`ee2a9408`). 176 was read three times (referee A follows the text; referee B from the foundations with its own code; a
third, adversarial reading asked for by me because the statement goes past what our own line reached); 178 twice;
one compile of the two Lean files. Findings are posted by me on both pull requests (times in the comments and the
plan). Sources (the authority; follow them where my lines differ, and tell me where they do):

- the contributions: `contrib/lumen/local-slopes/`, `contrib/lumen/twisted-slopes/` (`NOTES.md` each);
- the reports: `contrib-checks/pr176/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`; `contrib-checks/pr178/CHECK-A.md`,
  `CHECK-B.md`; each with its folders `A/`, `B/`, `C/`;
- the compile: `contrib-checks/compile-2026-12-26d/REPORT.md` (written by me from the compiling agent's returned text,
  and marked so);
- the assignments: `contrib-checks/ASSIGNMENTS-2026-12-26d.md`; the plan entries of 2026-12-26 from 13:2x UTC.

## 1. `EXPERIMENTS.md`: two new entries (newest first, limits first; I suggest EX.18 for 176 and EX.19 for 178; use the next free numbers if these are taken)

Each: "contributed by Lumen; pull request N; written; read three times here (178: twice); not in Lean (the Lean file
holds ring identities and small auxiliary lemmas whose bounds are hypotheses; compiled here unmodified, exit 0, no
warnings, the three standard axioms or a subset); asymptotic, nothing at any computable base".

- **176 (EX.18).** The statement in the referees' words (A's and B's agree), with the order of quantifiers that the
  proof gives (the third reading: lines 14 to 18 of the notes state it in the wrong order; intended and proved is
  ∃η ∃b₀ ∀b ∀S ∀c): for every fixed τ ∈ (0, 1] there are η(τ) > 0 and b₀(τ) such that for every admissible base
  b ≥ b₀(τ) (b mod 5 ≠ 1, b mod 4 ≠ 3; prime powers and composite bases, even and odd), every S ⊆ [0, L) with
  |S| ≥ τL (the endpoints allowed) and all units c_j modulo b: |E_(n∈A_b) e(Σ_(j∈S) c_j·d_(L+j)(n³)²/b)| ≤ N^(−η(τ)),
  N = b^L; the same on every class modulo b − 1 inside I_b. Hence pure Lemma Q at every fixed rate e^(−Kb) in the
  full range: **(O1) of P13 is settled in writing.**
  **Limits first:** η and b₀ are not evaluated; as written the proof needs b₀(τ) of the order of exp(5·10⁸/τ²) and
  more (A; the third reading's formula: ln b/(38.4 + 20·ln(C·ln 2b)) ≥ 2.5·A·10⁷/τ² with an absolute A that the text
  does not track), far above EX.6's 10^150: nothing at any computable base, and no data can test the saving. Pure
  only: nothing about arbitrary factors at other positions ((O2), Lemma Q with free factors, H1), nothing about
  existence of a nice number; no improvement of the cubic Weyl exponent of EX.11 (only Weyl's 1/4 is used). Not in
  Lean: `Slopes.lean` holds seven identities and lemmas; the digit-level expansion of §4 (lines 421 to 451), which
  the third reading names as the weakest-documented step, is covered by no Lean file (all three readers re-derived
  it). One line on how it passes half the band (A's and B's words: differences first, expansion after; after four
  differencing steps the phase is linear in the digits, at Fourier cost O(log b) per digit instead of √b; the carries
  are expanded exactly at cost b^(o(L)); the term 6rs′n of EX.10 is met by cutting the root interval into pieces and
  counting an exceptional set). The third reading's test "does the proof prove too much" on five inputs where the
  conclusion is false or not expected (non-units; linear phases or digits of n; the lowest and the top digits;
  |S| = o(L); a class modulo a power of b or a short interval): in each a named step fails (give the lines). Who
  re-derived what (from the three reports). Data: B's exhaustive averages over every S and every unit vector on A_b
  and on each class (take the final bases and numbers from `CHECK-B.md`; no resonance; the whole-band maximum is a
  few times |A_b|^(−1/2)), the lemma tests of A and B as their reports end. Slips of the text (the Lipschitz
  constant T^(3/20) where T^(1/10) holds; a spacing given loosely; terms dropped in (9) without comment; the class
  modulo d handled in passing; the quantifier order): none changes the result. The referees' breaches as they
  report them.
- **178 (EX.19).** The statement in the referees' words (take A's sentence; B's agrees; keep every quantifier: the
  positions 8k ≤ j < L, units at at least τL positions of [.01L, .99L], every real polynomial twist of degree at
  most 3, a bounded function of the lowest k = ⌊λL⌋ digits of n and of the top parts of n² and n³; bound N^(−η); with
  arbitrary bounded single-digit factors at at most ηL/2 further positions of n² and n³, bound N^(−η/3)).
  **Limits first:** conditional on seven elementary tools of 176 §§1 to 3 (list them from B's report), not on 176's
  theorem or its §4; one of them, the boundary estimate (2), is used at modulus NT⁸ where 176 states it for N and NT
  (both referees re-derived it there). No η, no threshold; the fraction of free positions is η/2 with η unknown and
  tiny: this is NOT (O2) in full, NOT Lemma Q with free factors at a positive proportion fixed in advance, NOT H1,
  and gives no existence. The estimate cannot be tested at any computable base (k = 0 there); A's run of exact
  averages failed on a bug of its own and was not repeated; B's averages and search as its report ends. Not in Lean
  (`Twist.lean`: three identities and one small inequality lemma). With the zero twist it gives (O1) for interior S
  again (B). Slips and breaches as reported.
- **What changes in our record** (one paragraph in EX.18): of "Open, exactly" in P13, (O1) is answered; (O2) stays,
  now with a first step (EX.19); H1 stays open; EX.3 (existence at odd prime powers conditional on H1) is unchanged;
  nothing here gives a nice number at any base.

## 2. Dated pointers (public entries; one line each, dated 2026-12-26)

- EX.6 (the pure lemma below half the band): the full range is now EX.18 (contributed, another method).
- EX.11 (where it says a cubic Weyl saving at the high levels would give (O1)): (O1) is reached without it (EX.18).
- EX.5 and EX.10 (the methods and where lowering the degree stops): one clause each on how EX.18 passes (the pure
  case only; the ℓ¹ obstruction for arbitrary factors stands, and EX.19 pays for at most ηL/2 of them).

## 3. The public copy

- `PUBLIC/publish.py`: remove from `EXCLUDE_PREFIXES` the FOUR lines of the two batches now complete: the comment line
  "fourth batch of 2026-12-26 …" with its entry line (`contrib-checks/pr176/`, `pr178/`, `compile-2026-12-26d/`,
  `ASSIGNMENTS-2026-12-26d.md`) and the comment line "fifth batch of 2026-12-26 …" with its entry line
  (`contrib-checks/pr180/`, `compile-2026-12-26e/`, `ASSIGNMENTS-2026-12-26e.md`). The line after them,
  `"PUSH24/V/scratch-v-snapshot", "PUSH24/V/BRIEF-LEG.md",`, must stay exactly as it is. Then parse the file and
  evaluate the tuple (it must still contain both PUSH24/V entries and none of the seven of the two batches); show
  me the lines around the place. Lint the batch folders your usual way (known hits: the M4 folder names); no file
  above 100 KB, no binary: check and tell me.
- `PUBLIC/OPEN.md` (a status document: **rewrite to the current state, no dated brackets that leave the earlier
  state standing next to them**):
  - 1(e): claimed: nothing; under check: nothing; pull requests 46 to 180 checked and recorded; every claim up to
    issue 179 delivered and closed. Keep the sentence on the Lean version for b = p^a as it is.
  - "Contributed results": three lines (176, 178, 180), each with its limit in the same line.
  - P13: the sub-item "Proved toward it" gets EX.18 (the full pure range, contributed) beside EX.6; the sub-item
    "Open, exactly" becomes: (O2) arbitrary factors at Θ(L) band positions, or at a positive proportion of all
    positions fixed in advance (a first step: at most ηL/2 free positions with an undetermined η, EX.19,
    contributed); H1 itself; explicit η and thresholds for EX.18 and EX.19; either of them in Lean. Remove my
    bracket of today there. Where P13's long paragraph says the pure case is proved only below half the band, make
    it current.
  - The high-value block: if it has an item on H1 or Lemma Q, make it current ((O1) done; the target is (O2) in
    full, then H1); if it has none, add one line under the existence item. Item 2 (i) and section 2(g): see section 6 of this note.
  - The header's time from `date -u`.
- `PUBLIC/README.md`: the table of the twelve does not change. Only if a section names the state of Lemma Q or
  (O1), make that sentence current.
- No sentence may suggest that a nice number exists at any new base, that H1 or (O2) is proved, that either
  result says something at a computable base, that a rate is known, or that the Lean files prove the theorems.

## 4. The usual lines

JOURNAL (one line), LEDGER (two units: contributed; written; read three times and twice; not in Lean), P's
`README.md` state lines, the status document's next revision (usage: read `TOOLS/usage.py` yourself in the same
call as the clock). Times only from `date -u` in the same call. Log: `RECORDER-SCRATCH/clerk-2026-12-26g.md`;
before-copies in `RECORDER-SCRATCH/before-2026-12-26g/`. Stage only; I read the staged diff and publish. The Lean
package's public lines are those of round 131 (11 hypotheses) and do not change; the package file count stays
1,810. Nothing of the Lean port (`Z12/N5-*`, `Z12/n5/`, `Z12/BRIEF-N5*`) is public or mentioned beyond the one
sentence already in 1(e).

## 5. Additions of 14:0x UTC (the last hand-backs; the reports are the authority)

- Findings are posted: 176 at 13:55 UTC (issuecomment-8094698917), 178 at 14:00 UTC (issuecomment-8094784161, edited
  at 14:00 UTC: the list of cited tools corrected to referee B's own seven: the root measure of each class modulo
  b − 1; the boundary estimate (2), used at modulus N·T⁸; the translation estimate and the interval van der Corput
  step (3); the Fejér smoothing facts; the digit Fourier estimate; the carries and their Fourier centres; the hit
  count (9) with the linear conclusion of (11). Not used: 176's theorem, its four-corner count, its §4).
- 176-A final: lemma tests 0 failures ((14) with actual carries on 10,080 cases, the four-corner step on 3,000, the
  root interval and sieve class at 239 bases; majorant constant at most 1.393; no mutants); exact averages at
  b ≤ 30, no resonance. 176-B final: exhaustive averages at the ten admissible bases 12 to 32 (18 admissible bases
  4 to 32 covered): whole band at most 4.4·|A_b|^(−1/2), worst noise-normalised score 1.43; its lemma tests with ten
  mutants did not start with the first run (a breach it reports) and ran afterwards: take the outcome from
  `CHECK-B.md`. The third reading: `CHECK-C.md` with `C/ids.py`.
- 178-A: lemma tests (eight), 0 failures; its run of exact averages crashed at b = 5 on its own bug (empty root
  set), no data. 178-B: the twist and free-factor search was cut after b = 24 (bases 8 to 24): from b = 17 on every
  twisted maximum within 0.8 to 1.3 times a random-phase control on the same set, free-factor maxima within 10 %
  of it; nothing resonates; k = 0 at every computable base, so the search cannot test (1); its lemma tests with
  three mutants: take the outcome from `CHECK-B.md`. B's remark: with the zero twist and no weight, (1) gives the
  pure lemma for interior S through 178 §§2 to 4 without 176 §4 (a second route to that part of (O1)).
- The plan entries of 13:59 UTC and later name the times.
- Added at 14:15 UTC (both reports final; the findings comments carry one added line each): 176-B's lemma tests: eleven
  tests A to K, 0 failures, case counts from 400 to 44,278, 35 bases for A and every base up to 128 for C; all ten
  mutants caught; the averages over classes outside the sieve were not run; the output prints line H twice (its
  slip). 178-B's lemma tests: seven families, about 1.37 million exact cases, 0 failures, all three mutants caught;
  one explicit size window of §4 fails at k = 50 and holds from k = 100 (a large-base threshold, not a gap); its
  test of the hit count (9) was weak (only 20 cases qualified). Take the exact numbers from the two `CHECK-B.md`.

## 6. Pull request 180 (`contrib/lumen/effective-strip`; claim 179; merged 13:59 UTC, public `86aa8dec`): one new entry on the conjecture-4 line (I suggest C4.27; the next free number)

Sources (the authority): `contrib/lumen/effective-strip/NOTES.md`; `contrib-checks/pr180/CHECK-A.md` (follows the
text; a 138-line exact ledger of the exponents, `A/out_ledger.txt`), `CHECK-B.md` (from the definitions, its own
tests; `B/FIRST.md` written before the proof was read); `contrib-checks/compile-2026-12-26e/REPORT.md` (written by
me from the compiling agent's returned text, marked so); `contrib-checks/ASSIGNMENTS-2026-12-26e.md`. Findings are
posted by me on the pull request (time in the plan).

- **The entry (limits first).** Contributed by Lumen; pull request 180; written; read twice here; not in Lean. The
  statement in the referees' words (A's "The record may state" paragraph; B's agrees): for every b ≥ 2 and
  1 ≤ s ≤ 7, every (W\*) rectangle X × Y at e = 1 (X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, no fibre hypothesis; B = b^s)
  has |X||Y| ≤ K·b^(1/3)·B with K = 2^(2^96035); for every b with u = b^(1/48000) ≥ 2^40 and τ(b) ≤ u (condition
  (A); in particular every b ≥ 2^(2^96032), and no b below 2^1,920,000) the bound holds with 1000 at 2 ≤ s ≤ 7 and
  as |X||Y| < b^(4/3 − 1/48000) at s = 1. No compactness step. With C4.23 and C4.25: one explicit constant
  max(1000, K) = K for every b ≥ 2 and s ≥ 1 at e = 1.
  **Limits first:** below the cutoff the proof uses the TRIVIAL count (|X||Y| ≤ (b − 1)B·B, ratio at most
  b^8 < K): at every base that can be computed, and at every base of the strip where (A) fails, the explicit bound
  says nothing beyond the trivial one. 1000 is NOT proved in the strip at those bases (in particular not for
  210 ≤ b < 2^1,920,000, s ≤ 7); there only C4.26's undetermined constant stands, now with the ceiling K. Nothing
  for the actual lists; nothing decides conjecture 4. Nothing of the theorem can be tested on data. Not in Lean:
  `Effective.lean` (compiled here unmodified, exit 0, no warnings, the three standard axioms) holds four
  elementary real-number lemmas (`coverMass`, `noCover`, `recover`, `roundBound`) in which every geometric input is
  a hypothesis and no variable is tied to a base, a rectangle or a window.
- Who re-derived what (from the two reports): A every step of §§0 to 4, the constants extracted from the cited
  notes (C4.26 §§1 to 3, C4.25 §§2, 3, C4.21 §1; the selector weight and the cited cube-root counts as cited, read
  on 174), the new union estimate, (13)/(14), the roundings flagged on 174 (each repaired), the ledger (every line
  holds; apart from exact equalities the smallest margin is 0.6 exponents of u); B "Removing (A)" (b ≥ 2^(2^96021)
  already suffices), the union estimate and the iteration of §3 (102,733 adversarial unions, 0 failures, four
  mutants caught), the interpolation estimate (14) at l = 1, 3 (26,794 coefficient checks, 0 failures, three
  mutants caught), the budget of §§3, 4, and of §2 the three-term bound, (3), the final divisibility count and
  Z ≤ 48; B only read (4) to (6), the cell argument behind (7) and the cited constants: say so. A's lemma tests:
  take the outcome from `CHECK-A.md` (State line and section (h)). Weak tests as B reports them (the two-column
  exact counts cannot tell the bound from its mutants; the "6 lines per cell" check only reached 2). Slips of the
  text (D ≤ u^2688 where the text rounds to u^2700; the union estimate's constants are 2^(2/3)·V′λ^(1/3) and
  2(J − 1); "17·96000 ≤ 2^32" is loose; the k/m bound in §2 is unexplained, as on 174; (10) is strict): none
  changes a statement. The contributor's kill rules of issue 179: met (B's list). Breaches as the referees report.
- **Dated pointers (one line each, 2026-12-26):** C4.26 (its undetermined K now has an explicit ceiling, C4.27; 1000
  in the strip only at bases with (A)); the junction sentence of C4.26 or wherever it stands (max(1000, K) with K
  explicit); C4.25 and C4.23 only if they name the strip as open.
- **`PUBLIC/OPEN.md`** (current state, no dated brackets): section 2(g): the paragraph that says (M), (MF), (F0) hold
  with C = 1000 except in the strip with an undetermined K becomes: in the strip b ≥ 210, 1 ≤ s ≤ 7 the constant is
  explicit but astronomically large (K = 2^(2^96035), C4.27), 1000 holds there at every base with (A), and below
  the cutoff only the trivial count is explicit; open: a constant of moderate size in the strip at the bases
  where (A) fails (all computable ones), and the bound in Lean. High-value item 2 "After the size bound": (i)
  becomes that open point, stated with its value honestly (it would change no status: the size bound does not
  decide conjecture 4); (ii) and (iii) as they are. "Contributed results": the third line. P16/P17 lines: if they
  mention the undetermined constant, make them current.
- **`PUBLIC/README.md`:** in the conjecture-4 section the sentence(s) of round 141 on the size bound: make current in
  ONE clause (the constant in the strip is now explicit, astronomically large). The table does not change;
  conjecture 4 stays open.
- LEDGER: one more unit (contributed; written; read twice; not in Lean). No sentence may suggest that 1000 holds
  throughout the strip, that the bound was tested, or that conjecture 4 moved.
- Added at 2026-12-26 14:23 UTC: findings on 180 posted at this time. Referee A's lemma run on the test machine was killed (exit
  137) before it printed anything; the cause is not established; it was not repeated: 0 cases, 0 of 7 mutants run.
  A's checks of the union estimate, the short count and (13)/(14) are by hand only; the exact tests of the union
  estimate and of (14) are referee B's. Say so in the entry.
