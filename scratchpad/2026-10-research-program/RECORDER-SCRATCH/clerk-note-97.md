# Clerk note for recorder round 97 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 96, from 17:59 UTC on). Source reports are the authority
for every number and wording. Each report below was refereed once today and repaired by its author afterwards (its
first line says so). Nothing below is in Lean unless an item says so. No status of the twelve conjectures changes
unless an item says so.

**Record only the items whose line in the list "Ready" at the end of this file says READY.**

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **C1.5 Conjecture 1 on its family reduced to the open estimate H1 and statements of the outside paper: the
   exterior estimate EXT′ proved by the paper's transfer argument with a state (ours; written; refereed once with
   independent recomputation, repairs applied).** Sources: `EX/P16-EXT.md`, `EX/REFEREE-P16.md`, files `EX/p16/`,
   `EX/p16-ref/`. Record, in the repaired report's and the referee's wording: Theorem E (the model count for
   exteriors with one or two prescribed doubled labels; EXT-a⁺ and EXT′ with constant 1) and Theorem P16 exactly
   as the referee states it "as it stands", with the standing of EACH hypothesis (H1 open; H2 checked once; H3⁺
   and H3^int′ statements of the paper, read line by line by one reader each, used within their stated scope;
   nothing new assumed) and the constant 676/625; what is proved outright (Proposition S, Lemmas T, F, Θ) and
   what is a step-by-step correspondence to the paper's proof checked once (Theorem J^R, the §8 chain);
   **conjecture 1 is NOT proved: H1 is open**: first sentence of the entry and of every public sentence; the
   referee's finding on the hypothesis as first written (H3^int was not the paper as written: 8 displays in
   scope, (5) generic, 8 test-specific and replaced, and the paper's line 182 false as written, with his
   counterexample, the paper's own results unaffected: record this finding in the entry in his words and NOWHERE
   as a criticism addressed to the paper's author: it is a note in our record); the negative results (route (c)
   as narrowed by the referee; route (b)'s figure a heuristic); the recomputations (his numbers); not checked
   (his list). Use the referee's two sentences for the README's conjecture-1 section (replace the sentence that
   C1.4 wrote about EXT′ by the current state) and for `PUBLIC/OPEN.md` P15 (now: conjecture 1 on the family
   follows from H1, H2 and the paper's statements; what remains is H1, which is P13; say what an independent
   second reading or a Lean formalisation of the pattern argument would add). In C1.4's entry add a dated update
   line (EXT′ is no longer open under the paper's statements), old sentence kept and marked superseded. The
   "shared obstruction" sentence of the README stays. No status changes: conjecture 1 stays OPEN.

2. **BX.8 No further congruence for every admissible base from 3,202 to 7,021, by certificates verified with a
   second program (ours; computation + the written proof of BX.7; the certificates checked by the referee's own
   verifier).** Sources: `W2/REFEREE-P6B-CERT.md` (the authority for this entry), files `W2/p6b-ref/cert/`; the
   report `W2/P6-TEMPLATES.md` §7a; the certificates `W2/p6b/cert_3202_7021.txt`, `cert_retry_3202_7021.txt`,
   `cert_3202_7021_SUMMARY.txt`, `cert_sha256.txt`. Record, in the referee's wording: what a certificate is and
   why the checks suffice (his sufficiency paragraph: Proposition 5(a) for K ≥ 640, all images in M, a rank-5 span
   of index 3 equals M, Implication*; his added checks: completeness of the classes derived by himself, K on each
   line, images in M, at least two members, no duplicates); the counts (2,292 bases; 17,691 classes expected,
   present, verified; 0 failures, missing or extra; the 724 classes of the declared second pass; wall time; the
   tamper test); the sha256 of the two files; his sentence "for the record". With BX.6 and BX.7 the state of
   item P6 is: verified for every admissible 12 ≤ b ≤ 100; proved for b ≥ 7,022; certified for 3,202 ≤ b ≤ 7,021;
   OPEN for the admissible bases 101 ≤ b ≤ 3,201 (1,860 bases, 11,597 classes), where two computations are
   running on our machine (record NO outcome and no estimate for them). `PUBLIC/OPEN.md` P6: the current state in
   those four clauses. Add a dated update line inside BX.7 (the range above 3,202 is no longer open).
   Publication of the evidence: remove from the exclusions `W2/REFEREE-P6B-CERT.md`, `W2/p6b-ref/cert`, and the
   four certificate files named above (18 MB and 1.4 MB: if the size filter skips the large one, say so in your
   hand-back and name the sha256 in the entry so that the file can be asked for); KEEP excluded everything of the
   running work: `W2/p6b/parta`, `W2/p6b/partb`, `W2/p6b/detmod`, `W2/p6b/runA`, `W2/p6b/runB`,
   `W2/p6b/RUNNING`, `W2/p6b/cert_810`, `W2/p6b/cert_101`, `W2/p6b/ref_failing` (list the folder and exclude
   what belongs to parts A and B by name). The report `W2/P6-TEMPLATES.md` itself now has sections §7b and §7c
   on the running parts, marked "unverified by a second program": they go out as marked, with no entry.

3. **(the next label of the EX series, after EX.13; the referee calls it EX.Q10) The two-sided question for cubes:
   what is proved, and the open comparison (CT) (ours, from an outside model's lead; written; refereed once with
   independent recomputation, repairs applied).** Sources: `EX/Q-CUBES-TWOSIDED.md` (as repaired),
   `EX/REFEREE-Q10.md`, files `EX/q10/`, `EX/q10-ref/`, the lead `ADVISOR/2026-12-23-cubes.md` (already
   published as a lead in round 95). Record, in the repaired report's and the referee's wording: the exploration
   identity and Proposition W (H1 ⇒ W3 ⇒ S3 on A_b; W3 can replace H1 in step 3 of the conditional theorem as
   written; whether K > 2.3322 carries over to W3 was NOT checked); Lemma R and Theorem D (after two van der Corput
   steps the average of the cube box over a common translate is bounded by the Fourier sup of one block of one
   corner, every other factor arbitrary: quote the bound as the referee states it under "As they stand"); Lemma I
   with its constants; Proposition S ((CT_K) ⇒ H1 with that K); Theorem L AS RESTATED after the referee (with
   D = ⌈(4K+1)b/ln b⌉: the first version failed for small ε: say so in one clause), and its coverage (dense terms
   with |I| ≲ 0.105L and leaves with few unexplored positions; NOT the bulk |I| ≈ L/2; two-sided only outside the
   window); (SB_dig) ⇒ (CT_K) with the two repairs, (SB_dig) being at least as strong as (CT_K); the lower bound
   (61) and what it excludes (only arguments that see the window functions through ‖G‖₂ alone); the Rudin–Shapiro
   block version; OPEN: (CT_K) and (SB_dig); the referee's added judgement that (CT) is false for window functions
   that are not digit products, so a proof must use the product structure (record it as the report records it: a
   judgement with a sketch, or a proof by the author not re-checked); the numerical search for a counterexample to
   (CT_K) at b = 3, 5, 7 (the referee's worst values, decaying with L like sampling noise: not refuted, not
   evidence of truth at large b); the correction: the report's correction of the lead's (46) was wrong and is
   withdrawn ((46) holds). Use the referee's two sentences (his §10) for `PUBLIC/OPEN.md` P13. Nothing
   unconditional about existence follows: say so. Not checked by the referee: the report's §5.4, the papers,
   Theorem D's Steps 2 and 4 numerically. COPY list: `EX/Q-CUBES-TWOSIDED.md`, `EX/REFEREE-Q10.md`, `EX/q10`,
   `EX/q10-ref` (remove them from the exclusions; compiled programs are skipped by the binary filter: check).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- `PUBLIC/publish.py` COPY list: `EX/P16-EXT.md`, `EX/REFEREE-P16.md`, `EX/p16`, `EX/p16-ref` (remove them from the
  exclusions; compiled programs are skipped by the binary filter: check). NEVER `EX/q1/`, `EX/q9/src`,
  `EX/q9/txt`, no BRIEF file, nothing of `F12S/r6-work/`, `F12S/r7-work/`, `F12S/e0-work/`, `F12S/design6-work/`,
  `F12S/design7-work/`, `F12S/DESIGN-ROUND6.md`, `F12S/DESIGN-ROUND7.md`, `F12S/BRIEF-LEG6.md`,
  `F12S/BRIEF-LEG7.md`, `F12S/DESIGN-ROUND8.md`, `F12S/design8-work/` (ADD both to EXCLUDE_PREFIXES),
  `F12S/sketch/` (unless an item below says a Lean round is audited), nothing of
  assignments still running or unrefereed (item 3 lifts the exclusion of `EX/q10`, `EX/Q-CUBES-TWOSIDED.md`,
  `EX/q10-ref`, `EX/REFEREE-Q10.md`; still excluded, unless an item below says otherwise: `W2/p6b/cert_`, `W2/p6b/parta`,
  `W2/p6b/RUNNING`, and `EX/BRIEF-3.md`, `EX/Q-CT.md`, `EX/q11`, `EX/Q-CT-ADVERSARY.md`, `EX/q12` (the third round of line EX, running), `W2/p6b-ref/ab`, `W2/REFEREE-P6B-AB.md`, `W2/P1T-LEVEL5.md`, `W2/p1t/level5`; item 2
  below lifts the exclusion of `W2/p6b-ref/cert` and `W2/REFEREE-P6B-CERT.md`).
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal, outside the results: round 96 published and synced at 17:59 UTC;
  the Lean lines of rounds 6 and 7 as the plan's log has them at the time you write (no hypothesis discharged;
  the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12).
- The Claude doc: one status update in the usual place.

## Hand back

The usual log, whether the dry run of `python3 PUBLIC/publish.py` (no push) passes its lint, and the README counts.
Do not push: the director publishes and syncs.

## Ready

- Item 1 (C1.5, P16): READY (repairs R1 to R7 applied 18:00 UTC, none contested; the author added one line to the
  referee's list of in-scope displays, the collision part of line 182: take the hypothesis list from the repaired
  report and say that this one addition is the author's, after the referee's pass).
- Item 2 (BX.8, the certificates of 3,202 to 7,021): READY.
- Item 3 (the two-sided question for cubes, Q10): READY (all eight repairs applied 18:23 UTC, none contested). Take
  the restated Theorem L from the repaired report (§4). The author turned the referee's remark on non-product
  window functions into a proof (§5.1), marked "proved by the author after the referee's pass, not re-checked":
  record it with exactly that standing. Do NOT copy `EX/q10/Q-CUBES-TWOSIDED.pre-repair.md` (a superseded draft
  with two statements known to be wrong): exclude it by name.
