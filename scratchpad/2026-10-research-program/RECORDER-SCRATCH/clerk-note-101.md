# Clerk note for recorder round 101 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 100, from 19:44 UTC on). Source reports are the authority
for every number and wording. Record only the items whose line under "Ready" says READY. No status of the twelve
conjectures changes unless an item says so. Nothing below is in Lean unless an item says so.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **EX.17 A numerical adversary on the comparison (CT_K): no refutation and no evidence for it; two kinds of
   extremal family; the edge families and the digit marginals of cubes (ours; computed; refereed once with
   independent recomputation, seven repairs applied).** Sources: `EX/Q-CT-ADVERSARY.md` (as repaired, first line
   says so), `EX/REFEREE-Q12.md`, files `EX/q12/` (protocol `EX/q12/PROTOCOL.md`, fixed 18:26 UTC before the first
   runs at 18:31), `EX/q12-ref/`. Record, in the repaired report's and the referee's wording: the coverage (which
   (b, L, D) had full runs, which only edge scans); the main statement AS the referee allows it ("no refutation
   and no evidence"; nothing reachable is in the regime of (CT_K), which needs ln b ≥ 5.6·10⁵: say this in the
   first sentence); the worst values with their class: **most worst families (the 0.757 at b = 7, L = 4 among
   them) are indicators or disk-valued and lie OUTSIDE the unimodular class the chain to H1 needs (Lemma U); for
   that class the worst values are the unimodular adversary's (0.464 down to 0.077 at b = 3, 0.289 at b = 7)**;
   the edge families (exact digit deviations of n³ at b = 3: 3^(−(μ+2)/3), 2·3^(−(μ+4)/3), 0 for μ ≡ 1, 2, 0 mod 3,
   computed for μ ≤ 11 by the author and re-derived as exact rationals for μ ≤ 9 by the referee; the period-3
   pattern; the decay by about a factor b every three steps within a residue class of μ mod 3: computed, not
   proved); the generic families and the randomised null; what does not show up (characters, quadratic phases,
   the carry event). The five proved statements with the referee's repairs ((1), (3) were already in the record:
   cite Q11 Lemma C1 and the Q10 referee; (4) proved for the bottom position at b = 3, μ ≥ 1, its top-position
   sentence is [C, J]; (5) (CT_μ) ⇒ (CT_K) with L = ⌈b/5⌉, m clamped at 0, the true threshold C < (10⁴ − 4)c).
   **(CT_μ) is STRONGER than (CT_K): it is NOT the narrowest open statement; (Δ-H1_K) of EX.15/EX.16 stays the
   narrowest.** The protocol: the author's own refutation criterion is met by its letter twice in the L-clause
   (the period-3 plateaus) and once in the D-clause (windows above n³, impossible in the regime); the referee
   confirms the reading "criterion mis-calibrated, not a refutation"; at L = 12 the null is extrapolated (say
   so). Judgements, to be recorded AS judgements: "exactly two kinds", "c ≤ 1/3 is forced", "the edge part
   should follow from complete exponential sums of n³". Not checked by the referee: his list (the Adam and
   null-1 runs, the k = 2 scans, b = 9, the D = 2 cells, the fits, the carry bias, the ablations).
   `PUBLIC/OPEN.md` P13: add the referee's allowed sentences (his §4); H1 stays open and the line stays parked
   (next step an outside consultation in January: as round 100 has it). `PUBLIC/DEAD-ENDS.md`: one paragraph
   (unimodular searches cannot see positions where the corners' digits agree; at b = 3 with μ ≥ 1 the bottom
   position is always one), with its nearest earlier item. COPY list: `EX/Q-CT-ADVERSARY.md`,
   `EX/REFEREE-Q12.md`, `EX/q12`, `EX/q12-ref` (remove them from the exclusions; binaries skipped: check; the
   directory `EX/q12/` holds remote outputs in `m4/` and `ev/`: check that no file carries the M4 login name or
   an absolute home path: the lint must show it, and if it does, tell the director instead of editing data).
   NOT `EX/BRIEF-3.md`.

2. **TB.9 Conjecture T for b = 2q above the proved range: the profile of the levels, and a sufficient
   condition for the top level (ours; three small statements written and refereed once with independent
   recomputation; no new range of levels proved).** Sources: `W2/P1T-HIGH-LEVELS.md` (as repaired, first line
   says so), `W2/REFEREE-P1T-HIGH.md`, files `W2/p1t-high/`, `W2/p1t-high-ref/`. Record, in the repaired
   report's and the referee's wording: NO second range of levels is proved; the profile [C] (full trees at
   q = 5, 7, 11, 13 and levels 1 to 6 at q = 17, 19: at every level μ_i = b(1 − ρ_i) ≈ 2i + 1, within 0.07 for
   q ≥ 11 and i ≥ 3; the inequality is tightest at the bottom and loosest at the top; the referee recomputed
   three levels at q = 11: 8.991, 12.999, 16.998); Lemma 2.1 and Proposition 2.2 as stated; Corollary 2.3 WITH
   the referee's repair R1 (Σ_{R_{q−1}}(2 − ch) ≥ 0 is a SUFFICIENT condition for level q − 1, whose only
   negative terms are at the residue 3s ≡ −1; it is OPEN; computed margins 1136 and 1006528 at q = 7, 11, both
   reproduced by the referee's own program, and 55569024 at q = 13, the author's only); the two judgements AS
   judgements (R2: the i² of the thresholds looks intrinsic to the cap relaxation, from three LP thresholds
   49, 143, 285; R3: slope averaging, with [C] only for the carry-free proxy at q = 1009). TB.8 stays the
   sharpest proved statement; TB.9 adds no level. `PUBLIC/OPEN.md` P1: the referee's proposed sentence (his
   §3), merged into the one current statement of the 2q line (current state only): open are the levels between
   about √(q/96) and q − 1, with the top level reduced to a sufficient inequality that holds with a wide margin
   in the three computed cases. Not checked: the referee's list (q = 13; the author's programs read, not run).
   COPY list: `W2/P1T-HIGH-LEVELS.md`, `W2/REFEREE-P1T-HIGH.md`, `W2/p1t-high`, `W2/p1t-high-ref` (remove them
   from the exclusions; binaries skipped: check).

3. **SL.1 (suggested label; use the series name the files of record suggest) Single-label counts over ALL
   digit positions: a lower bound at the model rate for up to b^(1/3−δ) labels, and a two-sided bound for a
   logarithmic number of labels (ours; written; refereed once with independent recomputation, repairs applied,
   second pass on the repaired parts).** Sources: `W2/P4-SINGLE-LABELS.md` (as repaired, first line says so),
   `W2/REFEREE-P4.md` WITH its section "Second pass" (the second pass is the authority for U1 (a), U1 (b),
   Proposition A and (TB): record each exactly with the verdict it gets there, and what is "not confirmed" as
   unproved), files `W2/p4/`, `W2/p4-ref/`. Record, in the repaired report's and the referee's wording: the
   setting (n uniform on I_b, NOT A_b: say so; the model P_b(m)); **Theorem B and Corollary B1** (for b ≥ 2^100
   with b mod 5 ≠ 1 and the explicit size condition, #E ≥ (1 − Δ_B)·#I_b·P_b(m); M ≤ b^(1/3−δ) ⇒
   #E ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for b ≥ b₁(δ); every base, with b₁ depending on ω(b) for composite b and at
   least exp(exp(5/δ)) there): proved as stated, **conditional on line E's E1 and M1 (`PUSH24/E/PROOF.md` §5),
   each checked once: say so in the same sentence**; Theorem U (upper bound, with its additive 4b^(−1/3) term);
   Corollary U1 in its two parts with the second pass's verdicts; Proposition A (the middle-only statement is
   already line E's Lemma M1; the proved range of the repaired form); Lemmas LOW (bottom digits: at most 3/b
   per position for primes, attained: the referee found the maximum of b·π exactly 3 for primes up to 199;
   Z₃ ≤ 6^ω·b^(2/3)) and TOP (the leading digit equals a small label w with probability up to ≍ b^(−1/6)·w^(−1/2)
   for n² and the w^(−2/3) shape for n³ as the repaired report states them; sharp at b ≡ 3, 4 mod 5: the
   referee's exact values are 0.77 to 0.95 of the bound). What stops the exponent (the leading-digit bias costs
   about √|J|·b^(−1/6): a judgement where the report labels it so). Computations: exhaustive 17 ≤ b ≤ 30 (the
   referee's own exhaustive counts at b = 23, 25, 29 for three label sets are identical), samples at 32 to 40
   NOT checked by the referee; `params.py` as corrected (Δ_B = 0.0100 at q = M = 1, b = 2^100; the largest
   allowed log₂ q/log₂ b: 0.262 at 2^100 by the referee against the author's 0.258, 0.326 at 2^1000). (TB) as
   restated: an OPEN statement that nobody has checked; "the one open input" is a judgement. **Conjectures 1, 2
   and 4: nothing moves** (say it in the entry). `PUBLIC/OPEN.md` P4: replace the problem's text by its current
   state with the referee's allowed sentences (second pass, his item 6). `PUBLIC/DEAD-ENDS.md`: nothing unless
   the report has a dead-end paragraph. Not checked: the referee's list. COPY list: `W2/P4-SINGLE-LABELS.md`,
   `W2/REFEREE-P4.md`, `W2/p4`, `W2/p4-ref` (remove them from the exclusions; binaries skipped: check; remote
   outputs: no login name, no absolute home path: the lint must show it).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- Exclusions still in force: everything of the Lean rounds 6, 7, 8 (now also `F12S/audit13-work/`,
  `F12S/DESIGN-ROUND9.md`, `F12S/design9-work/`, `F12S/sketch/round9/`, `F12S/BRIEF-LEG9.md`, `F12S/r9-work/`, and the audit reports
  `F12S/r6-work/AUDIT-R6.md`, `F12S/r7-work/AUDIT-R7.md`, `F12S/r8-work/AUDIT-R8.md`: ADD what is missing to the
  exclusions); `EX/BRIEF-3.md`; `W2/P1T-HIGH-LEVELS.md`, `W2/p1t-high`; the running level-5 batch files in
  `W2/p1t-even/` as in round 99; the P6 parts A/B run files and `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab`
  (unless an item below lifts them).
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: as usual; round 100 published and synced at 19:43 and 19:44 UTC.
  **The Lean line, for the journal only (no README change, nothing published of it):** as the plan's log has it
  at the time you write. At the time of this note: round 8 reached its milestone M3 at 20:18 UTC
  (`c12_55s_M3 : Field55s` with no hypothesis, standard axioms; "`c12_55s` is replaced by its numeric ledger (7
  rows): built, not audited"; phase 1 of its audit: no path to a wrong theorem); rounds 6 and 7 wait for round
  6's last kernel files; no hypothesis is discharged in the package, which remains a Lean check of the assembly
  from 20 hypotheses, not a Lean proof of conjecture 12. Track N of round 8 and the design of round 9 were
  started at 20:22 UTC.
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (EX.17, Q12): READY (all seven repairs applied 20:25 UTC, none contested).
- Item 2 (TB.9, the high levels): READY (repairs R1 to R3 applied 20:32 UTC, none contested).
- Item 3 (SL.1, P4): READY (second pass in at 20:51 UTC: U1 (a) proved as stated (bound 1.507 at ε = 1/8); U1 (b) proved as
  stated, with its exact statement in the second pass (M̄₀ ≥ 2, ε ≤ 1/8, ε·log₃(M̄₀+1) ≤ 1/12, ε(1 + ln M̄₀!) ≤ 1/4, b ≥ b₂(ε, M̄₀),
  b mod 5 ≠ 1, M̄ ≤ M̄₀, M ≤ ε·log₃ b: ratio in [1 − 2ε, 1 + 5ε]); Proposition A proved in the range
  q ≲ (b/(2.2·10⁴ log₂ b))^(1/2); (TB) well posed, open, unchecked. **Caveat to record with U1 (b):** its repair was proposed by the
  referee, written out by the author and checked by the same referee: one referee, and the idea is his own. Both corollaries rest
  on line E's E1 and M1, each checked once. The report's first line carries a director's note about the leftover words "to be
  re-checked" in §0 and §9.)
- The round is started by the director at 20:51 UTC with these three items.
- DONE: published `15ed8ed` (20:59 UTC), synced `bf734bce` (21:00 UTC); checks clean (dirty 0, README 12/12, no PDF, no forbidden file, lifted files present).
