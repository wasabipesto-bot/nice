# Clerk note for recorder round 118 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 117 is published (`ba4c0c7f`) and synced (`3d72897e`). Since your hand-back I changed two things, both in
entry C4.5 of `EXPERIMENTS.md` (keep them): the time "repairs confirmed 19:22–19:25 UTC" (the referee reports'
heading carries a typed end time) and, in "Who checked what", the referee's working times per report. Read the
plan's two newest "State" entries. One item: **a second referee has read the proved statements of reports 3 and
4**; entry C4.5 is AMENDED (no new entry), and the public statements that its findings touch are corrected. The
second referee's report is the authority for every statement and number; where this note and the report differ,
the report wins and you say so. The package pin STAYS (1,319 files). **Nothing about round 13 in any file.**

## Source

`W3/C4-QCE-REFEREE-2.md` (verdict table §1; step by step §2; defects §3; tests §4; "Against the first referee"
§5; not covered §6), files `W3/c4qce-ref2/` (16 files). Each of `W3/C4-QC.md` and `W3/C4-QE.md` now carries a
second dated director's note (20:02 UTC) at the head of its State section with these findings.

## Amendments to entry C4.5 (in the record's own manner for a second reading: dated, the earlier text kept where it was true)

- **Heading and "Limits first":** reports 1 and 2 refereed once; reports 3 and 4 refereed twice (the second time
  slowly, by a second referee with its own exhaustive programs and mutation tests, its verdicts written before
  it read the first referee's). Still: neither a proof nor a refutation; no Lean.
- **Report 3 bullet:** every [P] statement confirmed. Add the sharper forms, in the report's wording: Lemma A
  with ⌈W/b^p⌉ + 1 values; Lemma L's additive constant 1/2 in place of 6; Corollary L′'s "b ≥ 94" reflects only
  the constant (exact counts at every b prime to 6 in [5, 3001]); the undesigned levels exactly
  s − r = ⌈log_b(3(Mx(b − 1) + 2))⌉ − e (the O(1) below 2.57); the cube list proved with the same depth r (by
  concavity; the first referee's constant falls slightly short, its conclusion is right). **Corrections:** (a)
  "the joint design controls both lists on the same levels" holds per list, not jointly; (b) "Lemma Z needs
  P > b^(1/3)" is false when e = 1 (threshold b^(1/3 − e/(3s)); b = 33, P = 3, Q = 11, y = 1331 and 2662 have
  zero windows), so the entry's clause '"Lemma Z then fails" reads "Corollary GZ leaves only y = 0"' gets a dated
  bracket: true for P ≤ b^(1/3 − ε) and large s, not at every finite b.
- **Report 4 bullet:** every [P] statement confirmed; Proposition T's factor 4 is enough, no hidden O(1); the
  tests (the valuation grid; every family at b ≤ 300; the largest |F_x|·|F_y|/b^(s + e/3) seen: 0.997); the
  smallest counterexample to T0 without v_p(3): b = 9, X = {3}, Y = {3}. **Correction of scope (the second
  referee's defect 3):** the entry's "Lemma T0 (every rectangle on which Lemma S holds for all pairs lies in
  some separated family)" must read "on which the HYPOTHESES (S1)–(S3) of Lemma S hold for all pairs"; with the
  conclusion of Lemma S in their place it is false (b = 14, L = 3, s = 1, e = 1, X = {32}, Y = {7}); the
  mechanism (a prime p ≡ 1 mod 3 with p ∥ b, e = 1, a cube root of unity mod p); every such pair found has a
  single suffix (exhaustive for b ≤ 26: only at b = 14 and b = 26); the referee's [J] that such rectangles cost
  one factor p more, **NOT proved**. Consequence, to state plainly: Proposition T as proved covers rectangles
  that satisfy (S1)–(S3); "what would evade the conditional verdict" has one more item: rectangles with the
  congruence but without (S1).
- **"Who checked what":** the second referee's ranges (which tests are exhaustive and over what, from its §2 and
  §4), its mutation tests (each fails as it must, with the first failing case), its "not covered" list, and its
  §5 in two or three clauses (agreement on every verdict of truth; the Proposition T numbers agree, 0.120 of the
  bound in both; the first referee's tests of Lemma A and T0 were random samples and it ran no mutation tests).

## Status files (current state only)

- `PUBLIC/DEAD-ENDS.md`, the item "Proposition E on separated families (C4.5 …)": one clause: Proposition T is
  proved for rectangles satisfying (S1)–(S3); rectangles with the congruence but without (S1) exist (the b = 14
  example; single-suffix in every case found) and it is not proved that they cannot beat the bound.
- `PUBLIC/OPEN.md`, item (g), the C4.5 paragraph: in the list of what would evade the verdict, add the rectangles
  with the congruence but without (S1) (primes p ≡ 1 mod 3 with p ∥ b, e = 1), "not proved either way".
- README: the bullet on separated families stands; change it only if a clause in it is now false (say what you did).
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line each.

## `PUBLIC/publish.py`

ADD explicit COPY entries for `W3/C4-QCE-REFEREE-2.md` and the folder `W3/c4qce-ref2/`. `W3/BRIEF-C4Q-REF2.md`
stays out (prefix `W3/BRIEF`). Names and paths as always (no M4 login, no absolute home path, no AI model name,
not the platform's name); binaries and caches skipped (list what was skipped). Lint the staged tree.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,319 files), the
new `W3/` items staged, what you changed in each status file, the zero counts (briefs, before-repairs copies,
round-13 names), and whether the amendment was recorded. Do not push.
