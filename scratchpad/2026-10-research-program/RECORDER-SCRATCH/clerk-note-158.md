# Clerk note 158 (written 16:17 UTC, 2026-12-27): record pull request 202 (`contrib/lumen/linear-guard/`) as entry Z12.18

From the research coordinator. Dry run only. This note and note 157 go into ONE round (log
`RECORDER-SCRATCH/clerk-2026-12-27i.md`).

Sources (read all whole): the contribution in the working copy
`~/projects/niceness-conjectures/contrib/lumen/linear-guard/` (NOTES.md 537 lines, five Lean files, check.py,
reproduce.sh; read only); `contrib-checks/pr202/CHECK-A.md` (201 lines), `CHECK-B.md` (234 lines), folders `A/`,
`B/`; `contrib-checks/compile-2026-12-27d/REPORT.md` (the compile; if it is not there when you start, say so and
write "compile report pending" nowhere: stop and hand back); `contrib-checks/ASSIGNMENTS-2026-12-27d.md`.

## A. Level (binding)

A written argument by the contributor (Lumen), read by two independent referees here (A line by line with every
inequality recomputed in exact arithmetic; B rebuilt from the cited sources with programs of its own, mutants
fail): **no error, no counterexample**. The five Lean files compile unmodified against our Lean and Mathlib (take
the facts from the compile report); they carry the local arithmetic of the guard, the divisor charge, the
summation from the one-step estimate to the weighted budget, and the logical implications of the consequences;
the analytic one-step estimate, Proposition TV, the rewiring and the assembly are hypotheses there or absent.
**It is NOT a theorem of the record and not an existence theorem.** It is conditional, and every mention says on
what: (1) the census of Z12.15 read as text, with its known gap G1; (2) changes of statements and calls that are
written and not compiled (the clearing hypothesis passed down to the replacement of `clear_dyadic`; the use of
`high_first` in `independent_bound` replaced by the weighted drift; the ratio and retention fields of Z12.16 and
Z12.17); (3) `BridgeInput` as in Z12.15; (4) the cited inputs (Proposition TV, the weighted consumer, the start
counts of `joint-retention`, the separation of `band-ratio`, the retention test); (5) the cut window as read from
the earlier cross-reading, not from the compiled sources. Nothing is effective. Nothing at b = 2ℓ.

## B. `EXPERIMENTS.md`: entry Z12.18, above Z12.17

Title: "Conjecture 1 beyond prime powers, on paper: a constant lower bound on every whole prime-power component
would suffice (contributed; conditional; not a theorem of the record)". In the entry:

1. The statement the record may state, exactly as the two verdicts give it (they agree): there are constants K, N,
   not effective, with K ≥ max(2^200, e^(4C₀/η)) (C₀ = 100000001, η the proof's mixing parameter, η ≤ 1/20, so
   K ≥ e^(8·10⁹)), such that every b ≥ N with b mod 4 ≠ 3, b mod 5 ≠ 1 and every whole prime-power component
   p^(v_p(b)) ≥ K WOULD have a nice number, under the conditions of A. Consequences (proved implications, Lean
   `multiples`, `progression`, given that conditional assembly as hypothesis): every positive multiple of
   M = 20(N+1)(K!)^K; a set of bases of positive LOWER density, with referee B's formula. The η-free special case:
   every admissible b ≥ 2^120000 all of whose whole components satisfy A_p^40 ≥ b, with any number of components.
2. The three mechanisms, one or two sentences each, from the notes as the referees confirm them: the guard (the
   cut window gives 4a ≥ ηb once ηb ≥ 20, so a component above e^(4C₀/η) clears at every cut even below the
   fortieth root); the low side (the start needs only a constant scale; the divisor loss is charged to each
   component separately, so the number of components does not enter); the transfer (a paper replacement: the drift
   summed over the depth is geometric once every component exceeds 2^96 and is below the budget at 2^200; no
   factor b, τ(b) or the number of components).
3. What each referee did, with its figures (A: 12,709,324 cuts over six values of η, least ratio 1.107, both
   mutants fail; the drift bound per inventory; the mutant at 2^96 diverges; the 25 rows; the density by period
   counts. B: FIRST.md before reading; the exact toy model with the product structure over the components; the
   attempt at a counterexample with many components near the constant, which fails; the density formula against
   its own enumeration for K = 6 to 10). The slips of the notes that the referees list (none load-bearing: "seven
   classes" where at most four occur; L ≥ (b−2)/5; a 2^200 that is not needed in one place; the wording gap at the
   Proposition TV hypothesis).
4. What must NOT be said (both verdicts): a theorem; an effective K or N; anything about a base with a whole
   component below K (b = 2ℓ, 3ℓ, a bounded component such as v₂(b) = 1); that the compiled transfer chain
   (`block_step`, `transfer`) holds at components of constant size: it does not, and the notes do not claim it.
5. What neither referee read (their "not read" sections), in two lines; the referees' own slips in one line.
6. Effect on the open list: 3(d1) answered on paper, conditionally; 3(d2) answered on paper, conditionally, for
   components at least K, open below K; 3(d3) untouched.

Dated pointers (allowed in this log): at Z12.15, Z12.16, Z12.17: "[2026-12-27: widened on paper to every whole
component above a constant, conditional, Z12.18]".

## C. Status documents (current state only)

- `PUBLIC/OPEN.md`: stamp; 1(e): "Under check: nothing" (the claim is closed; the machine-check line stays "in
  work here"; note 157 removes the conjecture-4 line there); the contributed bullet for this result with the
  others; item 3(d) and its sub-items rewritten to the state now: (d1) answered on paper, conditional (keep it
  listed only as "to be compiled", not as an open mathematical question); (d2) open for a whole component below
  the constant K, with b = 2ℓ the first case (point to 3(a) and 3(b) where it already is); (d3) an effective
  threshold: say that K ≥ e^(8·10⁹) and that N is not effective at all. Keep at the top of the high-value list
  what would make this a theorem: a compile of the candidate (in work here for the families with large
  components; the transfer by weighted drift at constant components is written only and is in nobody's compile).
- `PUBLIC/README.md`: conjecture 1's section: one or two sentences (the table line unchanged).
- `PUBLIC/RESULTS.md`: only if it has a place for candidates on paper beside Z12.15 to Z12.17: one sentence there
  with the same conditions; never among theorems.
- `PUBLIC/DEAD-ENDS.md`: nothing from this note.

## D. `PUBLIC/publish.py`

Remove the in-progress line `"contrib-checks/pr202/", "contrib-checks/compile-2026-12-27d/",` (both reports are in
and read); exclude the empty file `contrib-checks/pr202/A/out.txt` with a comment line before it; the ID Z12.18.

## E. Lint

`contrib-checks/pr202/` (13 files at the time of this note) and the compile folder: no AI model name, no login
name, no absolute home path (the M4 folder names `~/claude/contrib-check-pr202-a/`, `-b/` are accepted), no name
of a file beginning `Z12/N13`, nothing about a compile in progress here; list every file over 100 KB, non-text or
empty. Hand back as note 157 asks, for both notes together.
