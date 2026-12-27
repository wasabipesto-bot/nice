# Clerk note 159 (written 17:43 UTC, 2026-12-27): record pull request 204 (`contrib/lumen/offset-words/`) as entry C4.36

From the research coordinator. Dry run only; your log is `RECORDER-SCRATCH/clerk-2026-12-27j.md`.

Sources (read all whole): the contribution in the working copy
`~/projects/niceness-conjectures/contrib/lumen/offset-words/` (NOTES.md 684 lines, four Lean files, check.py,
reproduce.sh; read only); `contrib-checks/pr204/CHECK-A.md` (150 lines), `CHECK-B.md` (205 lines), folders `A/`,
`B/`; `contrib-checks/compile-2026-12-27e/REPORT.md` (recorded by the coordinator from the compile agent's
returned text); `contrib-checks/ASSIGNMENTS-2026-12-27e.md`; entry C4.35 and `W3/C4-AP.md` §1.1.

## A. Level (binding)

A written proof by the contributor (Lumen), read by two independent referees here (A line by line with the
exponents and constants recomputed; B rebuilt from Lemma D and the definitions, with an exact recursion of its own
checked against direct arithmetic and mutants that fail): **no failing step, no counterexample; gaps of statement
and constants filled, none changing the statement.** Not in Lean: the four Lean files compile unmodified here and
carry local lemmas only (congruences of the lifts, the potential inequality, the delayed summation). It is a
theorem ON PAPER, read twice; say exactly that, never "formalised", never "machine-checked". Limits to state with
it every time: the threshold on p is finite and NOT effective (astronomically large on the text's own constants,
which depend on the block length n = 800; referee B's estimate about exp(0.4·e^1800), referee A's at least
exp(e^229/5): give both as the referees' estimates, not as a threshold); the bound is below 1 at every size a
computer reaches, so no computation tests the theorem itself; referee B did not read every constant of the §4
narrow-class estimate (referee A re-derived §4) and neither referee read the Lean proofs beyond statements or the
cited notes TL.6. **Nothing here decides conjecture 4**: (Y0) is one half of a sufficient condition for all-pass
rectangles in one family, the other half (X) is open, and an all-pass rectangle contradicts nothing (C4.22).

## B. `EXPERIMENTS.md`: entry C4.36, above C4.35

Title: "Conjecture 4, the suffix half of the three-part construction: (Y0) for every sufficiently large prime p
with b = p·R, p⁶ ≤ R ≤ p⁷ (contributed; a written proof read twice; threshold not effective; (X) open; decides
nothing about conjecture 4)". In the entry:

1. The statement, in referee A's recordable wording (its verdict section): for every sufficiently large prime p and
   every integer R prime to p with p⁶ ≤ R ≤ p⁷, b = pR, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋: at least p^(s−1)/(2·9^s) classes
   η mod p^s, p ∤ η, have the s low base-b digits of y² and of y³ (y = R^s·η) 2s pairwise distinct nonzero digits.
   Hence (Y0) of `W3/C4-AP.md` §1.1 at infinitely many bases b = p·2^α·5^γ of the family TZ3 (P₁ = p < b^(1/6); the
   size exponents of both sides positive, coefficients s/30 and s/60).
2. The method in three or four sentences, as the referees confirm it: the tree of lifts (each lift of η fixes one
   new digit of each word inside an offset class fixed by what is below); weights by the reciprocal of the
   fraction still available; a projection under the actual conditioning; availability tracked on a polynomial
   family of short patterns, the next offset prescribed; an exponential potential with a delayed charge. The point
   both referees attacked first: no error of size O(1/p) is summed over the s levels (a level changes a test only
   when a new letter hits its tuple: drift O((D + 1/p)/b) per level, s ≤ b/10).
3. What each referee did, with its figures (A: every explicit inequality; the counts 7,825, 3,072, 9,529
   recomputed; its `check_a.py`. B: `FIRST.md` before reading; the recursion against direct arithmetic, 0
   mismatches; six mutants failing; exact trees at the true pinned depth for b ≤ 90 at 1.10 to 1.36 times the
   model count; weighted mass against projected mass within 2 %; paths to the pinned depth up to p = 1009; "these
   runs cannot test an asymptotic claim").
4. Gaps filled and observations: the threshold (as in A); bound (1) needs i ≥ 160,600; the dropped constant in
   §3.2; the weight at level 0; **R ≥ p⁶ is never used** (only R ≤ p⁷; say so as an observation of both referees,
   and keep the statement as the contributor wrote it); 9^s could be 4^s (not proved here: an observation).
5. The compile: four files unmodified, 11 public declarations on standard axioms, what `unique`, `lines`, `charge`,
   `delayed` state, in one sentence each.
6. What must NOT be said (both verdicts): anything on (X), an all-pass rectangle, (Q), statement (b), P = 3, an
   explicit base or threshold, conjecture 4, "formalised".
7. Slips of the referees in two lines (A: `FIRST.md` written after a read call had returned the notes; B: looks at
   detached runs before they were due, one edit on the first machine without the time limit, one run stopped by
   its recorded PID, one run still going at hand-back).

Dated pointers (allowed in this log): at C4.35's title and at its (Y0) bullet: "[2026-12-27: (Y0) proved on paper,
read twice, for large primes p with b = p·R, R ≤ p⁷, C4.36; (X) open]".

## C. Status documents (current state only)

- `PUBLIC/OPEN.md`: stamp; 1(e): "Claimed: nothing. Under check: nothing." with the one line in work here; the
  contributed bullet for this result with the others; item 1 (b): the construction in the three-part family now
  lacks ONLY (X) on paper ((Y0) is proved on paper at infinitely many of its bases, C4.36); item 9 ((X)) stays a
  high-value target and says that it is the one missing half, at bases b = p·2^α·5^γ compatible with C4.36, and
  that it decides nothing about conjecture 4; item 8 ((Y0) at P = 3): it is no longer needed for the construction;
  remove it from the high-value list (if you keep one clause about small fixed P, put it inside item 1 (b) as an
  open side question of low value) and renumber nothing else: check every reference to "item 8" and "item 9" in
  the status documents and the README after the change and say what you did.
- `PUBLIC/README.md`: conjecture 4's section: the sentence on C4.35 brought to the current state (one more clause).
- `PUBLIC/DEAD-ENDS.md`: the C4.35 item says "(Y0), proved only for b = 2P and b = 15": bring it to the current
  state (proved on paper also for large primes p with b = p·R, R ≤ p⁷, C4.36; the prefix count (X) is what no
  method reaches).
- `PUBLIC/RESULTS.md`: nothing (it has no place for this), unless its text names (Y0): then current state.

## D. `PUBLIC/publish.py`

Remove the in-progress line `"contrib-checks/pr204/", "contrib-checks/compile-2026-12-27e/",`; exclude
`contrib-checks/pr204/B/run2.out` with a comment line before it (it holds process listings of the second machine
with a login name: never public; say in the entry that this one output file is not published); the ID C4.36.

## E. Lint

`contrib-checks/pr204/` (the rest) and the compile folder: no AI model name, no login name, no absolute home path
(the M4 folder names `~/claude/contrib-check-pr204-a/`, `-b/` are accepted), no name of a file beginning `Z12/N13`,
no other agent's files or work named; every file over 100 KB, non-text or empty listed for me. Hand back: the diff
summary per status document, the entry's first twenty lines in your log, the lint counts, the file counts, what
you changed against this note and why.
