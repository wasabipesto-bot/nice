# BLUEPRINT-F5 — designer's notes

2026-12-12 12:46–13:46 UTC, one designer, alone (no subagents). Times from `date -u`.

## What was done, in order

1. Read `LEAN610/BRIEF-BLUEPRINT.md`, `PUSH24/V2/PROOF.md` (all), `CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`,
   `NOTES.md`, the head and milestones of `PUSH24/V/BLUEPRINT-V.md`, `knice`'s `Classes`/`Feasible`/`Word` statements
   and NOTES pitfalls, his `Statements.lean` §5.
2. eventeo answered at once (12:47). Scratch package `~/research/leanc/scratch-f5/`: `.lake/packages` a real
   directory of absolute links (`readlink -f` of `knice/.lake/packages/*`), manifest = `knice`'s + a `knice` path
   entry, name `conj5`. Smoke build importing `KNice5.Feasible`, `KNice5.Word`: 18,314 jobs, nothing fetched, 58 s.
   `leanOptions = {autoImplicit = false}` added after a silent implicit (see Appendix A of the blueprint).
3. Modules written on ivory in `F5/scratch-f5-snapshot/Conj5/` and pushed by `rsync` to eventeo before each build
   (helper script in the session scratchpad; builds `nice -n 10`, one at a time, logs `scratch-f5/logs/b01…b21.log`).
   Builds b01–b21; the failures were API/elaboration only (coeff argument order, `DecidablePred` for a `match`,
   implicit `q`, `sorry` inside a statement), all fixed.
4. `F5/blueprintF5_check.py` written alongside: 66 checks, 246,808 instances, 0 failed, 141 s
   (`blueprintF5_check_out.txt`, exit 0).

## Findings while stating (for the director)

- Nothing in PROOF was found false or unproved.
- My own slips, caught by the statements or the checks before any leg sees them: (i) `macroSet` first included
  Y^{j(m+1)}Z^S, S ≠ ∅ (above the top site); fixed. (ii) `solve_round` first assumed 8ι(c₂+5) ≤ mρ, which the
  design's η does not give; restated as PROOF's 4ιc₂ ≤ mρ plus 40ι ≤ mρ (checked).
- The proof's least-trusted step (Lemma 7.4) becomes a finite identity plus a pigeonhole (proved in Lean); its
  hypotheses on the expectation are checked exhaustively at small composite b (`lift_average`).
- The group/run argument of Lemma 6.6 is not needed: summation by parts gives a local criterion (F5-D2). Checked on
  real integers (count_move 7,326 instances) and at all 3,955 moved sites of the formal root (b = 7, 8, 10).
- The strongest single check of the design: Lemma 7.2 with this package's definitions (`Fcnt`, `upF`, `sgnTop`,
  `succM`, the site set with zero macro sites and merged designed pairs), at b = 7 (p even, d = 2p), 8 (p prime),
  10 (3 | p, with random lifts), all q = b offsets, one switch, m = 8: P·(N′ − N) from the site calculus equals
  P·(V′F(x′/V′) − VF(x/V)) exactly.

## What I could not settle

- Whether the large compositions (`siteList_ok`, `count_affine`, `F_close`, `theoremC`) need extra side hypotheses
  (positivity, m ≥ 8, ns ≥ 1). The statements compile and their definitions were tested, but only a proof will tell;
  the blueprint gives the rule (add the hypothesis, prove it at the use site).
- `hh`, `wW`, `GG`, `TT` are plain `def`s; whether elaboration ever unfolds them is unknown until a leg proves
  something about them (switch to `irreducible_def` if so).
- Restoring b₀ = 216 (sharper IC proof, formal Lemma 8.1) was not designed.
