# Clerk note for recorder round 99 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries after round 98, from 18:50 UTC on). Source reports are the authority
for every number and wording. Record only the items whose line under "Ready" says READY. No status of the twelve
conjectures changes unless an item says so. Nothing below is in Lean unless an item says so.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **EX.15 The open comparison behind H1, narrowed: H1 follows from (Δ-H1_K), whose flatness-free core is
   (CT^B_K); proved obstructions (ours; written; refereed once with independent recomputation, repairs
   applied).** Sources: `EX/Q-CT.md` (as repaired, first line says so), `EX/REFEREE-Q11.md`, files `EX/q11/`,
   `EX/q11-ref/`. Record, in the repaired report's and the referee's wording: (CT_K) is NOT proved; Lemma P (the
   precision needed, e^(−4Kb)/(1024b⁴), under Lemma R's hypotheses; only J = I_b is used); Lemma U (H1 follows
   from its unimodular case, at the cost of constants); Lemma D′ (Theorem D and Lemma I for partial translates
   that resample one block of base digits: 𝓓♮ and 𝓓^B); Proposition S′ and the chain **(CT^B_K)(h_b) ⇒ (Δ-H1_K)
   ⇒ H1** (for every K″ ∈ (2.53, K), with H2 and H3), h_b = ⌈50Kb/(c* ln ln b)⌉ = o(b); the statement (Δ-H1_K)
   with all quantifiers: QUOTE it from the repaired report's §8; "(Δ-H1_K) is sufficient for H1; that it follows
   from H1 is not shown; narrowest in this chain is a judgement"; route (a): the exact splitting of 𝓑 − 𝓓 into a
   base-point part and a carry part from one bit, Lemma C2, the carry part not needed; routes (b), (c): where
   they stop (the [J] parts labelled as judgements); the obstructions N1 to N4 as lemmas ((CT) fails for
   non-product window functions, N2 with its bounds; for block products with one block of L consecutive window
   positions: a variant, not (CT_K) itself; for an arbitrary unimodular weight in place of the square digits);
   N5 exactly: (CT) with four independent corner functions implies an f_J-weighted single-copy bound on
   intervals of the O1/O2 type of `Q-CUBES.md` (NOT "contains O1/O2"); "(SB_dig) ⇒ (CT⁴_K)"; the sentence "a
   proof must use that the four corners carry the same function, or prove such a single-copy bound" as a
   JUDGEMENT. Computations: the author's `dext.c` (Lemma D′ exact at b = 3, 5, 7, L ≤ 7) and the referee's
   brute-force recomputation of both partial translates (20 cases). Use the referee's two sentences (his §8) for
   `PUBLIC/OPEN.md` P13. Nothing unconditional about existence follows: say so. Not checked by the referee: route
   (b)'s digit-sum paragraph, §4.3, the [J] parts, the author's programs, whether the f_J weight can be removed.
   `PUBLIC/DEAD-ENDS.md`: the report's dead-end paragraph (§6.6) with its nearest earlier item (the carry route:
   a measure bound on carries gives only 2b^(−m₀); hybrids; transfer operators). COPY list: `EX/Q-CT.md`,
   `EX/REFEREE-Q11.md`, `EX/q11`, `EX/q11-ref` (remove them from the exclusions; binaries skipped by the filter:
   check). NOT `EX/BRIEF-3.md`.

2. **TB.7 Conjecture T for b = 2q: the even levels 6 and 8 (ours; written proof plus exact LP-duality
   certificates; refereed once, the certificates independently re-computed; repairs applied).** Sources:
   `W2/P1T-EVEN.md` (as repaired, first line says so), `W2/REFEREE-P1T-EVEN.md`, files `W2/p1t-even/`,
   `W2/p1t-even-ref/`. Record, in the report's and the referee's wording: Theorem G (level 6 for every prime
   q ≥ 293, level 8 for every prime q ≥ 521; with the earlier levels the product bound
   T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for every k ≤ 9 and every prime q ≥ 521: take the exact statement from
   the report); the method in two sentences (Lemmas 1 to 3: the pairing at two depths and the grandparent flip;
   the four-cap LP certified by duality removes every residue class but 3s ≡ −1; that one class's negative bound
   is paid by the plain residues through the count lemma, Lemma 4, with payment thresholds 113 and 204); the
   referee's independent exact code (every threshold, all 168 + 352 pair polynomials, the affine dual checked as
   inequalities in q) and his own count T₇(38) = 6,787,529,486 equal to the author's; the counts at small q are
   tests of the lemmas, NOT of the theorem (which starts at q = 293); the referee's caveat that his
   re-implementation follows the same route and shares two definitions with the author's code (quote his last
   paragraph of §6). OPEN after this: level 5 at the primes 41 ≤ q ≤ 139 (a count for q = 41 to 67 is running on
   one program; say so, no numbers from it), levels 6 and 8 below their thresholds, every even level ≥ 10, every
   level ≥ 5 for b = 2q², every level of every other composite base that is not a prime power; Conjecture T
   stays open in general. Use the referee's sentences (his §7) for `PUBLIC/OPEN.md` P1 and the README sentence
   where the tree bound is described. Not checked by the referee: his §6 list. The report also describes the
   level-5 gap batch (its §§ on the batch and `W2/p1t-even/RUNNING.md`): that part is a description of a running
   computation, not a result: record nothing from it. COPY list: `W2/P1T-EVEN.md`, `W2/REFEREE-P1T-EVEN.md`,
   `W2/p1t-even`, `W2/p1t-even-ref` (remove them from the exclusions; compiled programs are skipped by the
   binary filter: check; if `W2/p1t-even/` holds partial outputs of the running batch, keep those out and say
   which files you kept out).

(Further items are appended by the director below when their referees and repairs are in.)

## Other files

- Exclusions still in force: everything of the Lean rounds 6, 7, 8; `EX/BRIEF-3.md`; `EX/Q-CT-ADVERSARY.md`,
  `EX/q12`, `EX/Q-CORNERS.md`, `EX/q13` (assignments still running: ADD the last two to the exclusions if they
  are not there); the P6 parts A/B run files and `W2/REFEREE-P6B-AB.md`, `W2/p6b-ref/ab`. Item 2 lifts the
  even-level files of Conjecture T.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: as usual; the Lean line as the plan's log has it at the time you
  write (no hypothesis discharged unless the log says an audit is in; the package remains a Lean check of the
  assembly from 20 hypotheses, not a Lean proof of conjecture 12).
- Hand back the usual log, the dry-run lint result and the README counts. Do not push.

## Ready

- Item 1 (EX.15, Q11): READY (all six repairs applied 19:00 UTC, none contested).
- Item 2 (TB.7, the even levels): READY (repairs R1 to R3 applied 19:10 UTC, none contested).
- The round is started by the director at 19:10 UTC with these two items. DONE: published `8eb268e`, synced `7f166b50` (19:17, 19:18 UTC).
