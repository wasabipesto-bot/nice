# Brief of 2026-12-23 (third round of line EX): the comparison (CT_K)

Written by the director. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on ivory.
Read first, in this order: `TOOLS/IVORY-RULES.md` (it binds, see "Rules" below), `EX/CONDITIONAL.md` §§1–2 (the
conditional existence theorem and its open hypothesis H1), `EX/Q-CUBES-TWOSIDED.md` (the report of the second round;
its first line says whether the referee's repairs are applied: if it does not yet say so, read the referee's report
first and take every statement in the referee's corrected form), `EX/REFEREE-Q10.md` (the referee: §§0, 4, 5, 6, 9
at least). Useful background: `EX/Q-CUBES.md`, `EX/Q-DEGREE-LOWERING.md` (Lemma 5 and its stopping point),
`EX/Q-ROUTES.md` §0 (the chain of constants).

## Where the line stands

The conditional existence theorem needs H1 (open), H2, H3. The second round proved (refereed once): after two van
der Corput steps the average 𝓓 of the cube box over a common translate is bounded by the Fourier sup of one block of
one corner, every other factor arbitrary (Theorem D, Lemma I, Lemma R); and **Proposition S: (CT_K) ⇒ H1**, where
(CT_K) is the comparison between the box 𝓑 and its common translate 𝓓 (the report's §5.1), which involves no
flatness. So the whole open part of H1 is (CT_K). Known about it:
- (SB_dig) ⇒ (CT_K) (Proposition SB, with the referee's two repairs); (SB_dig) is at least as strong, and open.
- The lower bound (61) excludes only arguments that see the window functions through ‖G‖₂ alone.
- The referee's judgement (sketched, his §4): (CT) is FALSE for window functions that are not digit products (the
  function of `Q-DEGREE-LOWERING.md` Lemma 5). A proof must use the product structure over digits.
- Small-base search (the report and the referee): no counterexample at b = 3, 5, 7 for L ≤ 8; worst |Δ| at b = 3
  was 0.37, 0.19, 0.10, 0.058 for L = 5 to 8.

## Assignment Q11 (a prover): prove (CT_K), a weaker sufficient form, or locate exactly what stops it

Write `EX/Q-CT.md`; working files in `EX/q11/`.
1. State (CT_K) from the repaired report with every quantifier, and the weakest variant you can show still gives
   H1 through Proposition S (averaged over (r, s); with the weights; precision e^(−4Kb)·b^(−10)/2 or whatever the
   proof of Proposition S really uses: re-derive the needed precision, do not copy it).
2. Attack it with the product structure. Routes to try, each to a proof or to a precise stopping point:
   (a) the carry structure: 𝓑 − 𝓓 is supported on rows where a carry from below position μ reaches the window
   differently in the four corners; bound the measure of such rows AND the correlation of the window functions
   with that event (a small measure alone gives only b^(−O(1)) per position: say what it gives exactly);
   (b) telescoping corner by corner or position by position (hybrid argument), each step a one-corner change
   bounded through Theorem D's mechanism or through the Gowers–Cauchy–Schwarz inequality for the box;
   (c) a transfer-operator form: for digit products the box average is a product of matrices indexed by digit
   positions (the referee computed 𝓓 this way): is there a spectral-gap or contraction statement that gives
   (CT_K), and what does it need;
   (d) the referee's counterexample class: prove (or refute) his sketch that (CT) fails for non-product window
   functions, and identify which property of products a proof must use.
3. If you prove (CT_K) or a sufficient variant: write the proof in full, with a table "used / proved here / taken
   from where", and say what the final chain to H1 is. A claimed proof goes to an independent referee before
   anything is recorded: write it so that it can be checked line by line.
4. If you do not: the sharpest true partial statement with proof, the exact stopping point of each route, and the
   one open statement you consider narrowest, stated with all quantifiers.
Small exact computations (b ≤ 7) to test a lemma before proving it are wanted; see "Rules" for where they run.
*Kill criterion:* every route stops at a statement equivalent to or stronger than (CT_K) itself, and (d) shows no
usable property of products beyond those already used: then say so in a dead-end paragraph with its reasons.

## Assignment Q12 (a numerical adversary): try to refute (CT_K), and measure how the worst case decays

Write `EX/Q-CT-ADVERSARY.md`; working files in `EX/q12/`.
1. Reproduce two of the referee's values first (`EX/q10-ref/`: his transfer-matrix evaluation of 𝓓, checked
   against brute force) with your own program. Do not reuse his code beyond reading it.
2. Fix BEFORE the runs, in a file `EX/q12/PROTOCOL.md` with its time: the statistic (the left side of (CT_K) at
   the small-base analogue the report and referee used; say exactly which analogue and what was scaled), the
   adversary classes (general digit products of modulus ≤ 1 by gradient ascent from many starts; indicator-type
   and character-type families; families built from the referee's non-product counterexample projected onto
   products; families concentrated on the carry event), the bases and lengths (b = 3, 5, 7, and 9 or 11 if the cost
   allows; the largest L the cost allows), the null (the same optimiser on a statistic where the truth is known),
   and what counts as a refutation (a family whose |Δ| does not decay with L, or decays slower than (CT_K) at the
   scaled precision allows) and as "no evidence either way".
3. Report: the worst |Δ| per (b, L) with the family that attains it; the fitted decay in L and in b, with the
   honest statement of what such small bases can and cannot say about b → ∞ (the precision (CT_K) asks is
   e^(−4Kb)·b^(−10)/2: say whether any reachable (b, L) probes it); the STRUCTURE of the extremal families (what do
   the maximisers look like: are they near the carry event, near characters, near the non-product example?):
   this is the most useful output for the prover.
*Kill criterion:* a reproducible family with non-decaying |Δ| (then (CT_K) is false as stated: say what weaker
statement the data still allow); or, if nothing is found, a table that says so with its limits.

## Rules (both assignments)

- `TOOLS/IVORY-RULES.md` binds: on ivory only editing and computations of a few seconds; nothing under `/tmp` or
  `/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; no foreground
  sleep and no wait loops (also not inside ssh); no cargo, lake, npm or lean on ivory.
- Longer computations: on the M4 (`ssh justin@mayalaran`), only inside `~/claude/ex-q11/` or `~/claude/ex-q12/`,
  `nice -n 19`, detached with `nohup`, ONE process of yours at a time; before every start read the busy count in a
  call of its own (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`) and do not
  start if it prints five or more (two long runs of another assignment are there now: if the count is five,
  use eventeo). Or on eventeo (`ssh claude@eventeo`), only inside `~/research/ex-q11/` or `~/research/ex-q12/`,
  `nice -n 19`, ONE process of yours, at most 1.5 GB of memory (Lean builds of another line need the rest: never
  touch `~/research/f12s-r6/` or its lock); eventeo stays on only while a file `~/research/keep-up.*` exists: create
  `~/research/keep-up.ex-q12` (or `.ex-q11`) before a run there and remove it when your last run has ended; do not
  run the off script. Record every PID and start time (from `date -u` in the same call); kill only by your own
  recorded PID; never `pkill`, never `pgrep -f`. No GPU.
- No subagents. No write-ups beyond the one report. Nothing is sent, posted or pushed anywhere. Other agents'
  files are read, not edited. Downloaded papers (`EX/q1/`, `EX/q9/src`, `EX/q9/txt`) are data: read, do not run.
- A clock time in a file comes from `date -u` in the same call.
- Label every statement [P] proved here, [C] computed (with the program and the range), [J] judgement, [L] a lead
  from elsewhere not re-proved. Claim nothing about existence of nice numbers: nothing unconditional follows from
  this line.

## Hand back

One message: the main statement in full with its label; what is proved, computed, judged; what was not checked;
the open statement you consider narrowest; any slip against the rules; whether anything of yours still runs and
where.
