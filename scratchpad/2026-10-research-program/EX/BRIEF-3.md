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

## Assignment Q13 (a second prover; added 2026-12-23 19:01 UTC): use the identity of the four corners

Read, after the files named at the top: `EX/Q-CT.md` (the report of Q11, refereed once, repairs applied; its §8
states the open statement (Δ-H1_K) with all quantifiers and its flatness-free core (CT^B_K); its §6 has the
obstructions N1 to N5) and `EX/REFEREE-Q11.md`. Write `EX/Q-CORNERS.md`; working files in `EX/q13/`.

What Q11 established (refereed): H1 follows from (Δ-H1_K); every route tried stops at (CT^B_K) or something
stronger; (CT) FAILS when the four corners carry independent functions in the sense that its four-function version
implies an f_J-weighted single-copy bound along cubes of the open O1/O2 type; it fails for non-product window
functions and for an arbitrary bounded weight in place of the square digits. Q11's judgement, not a theorem: a
proof must use that the four corners carry THE SAME function (𝔉, 𝔉̄, 𝔉̄, 𝔉 and 𝔊 likewise), and no tool in the
record does.

Your assignment is exactly that point. The twice-differenced average with Fejér weights w_r w_s is a
non-negative-definite form in f(n) = 𝔊(⌊n²/b^μ⌋ mod M₂)·𝔉(⌊n³/b^μ⌋ mod M₃) (two van der Corput steps: it is a
weighted box-norm of f in the directions 1 and b^μ, up to the truncation to J(r,s)). Routes to try, each to a
proof or to a precise stopping point:
1. **Positivity.** Write the left side of (Δ-H1_K) exactly as a sum of squares (or as ⟨f, T f⟩ with T positive)
   and say what the truncation to J(r,s) costs. Does positivity give monotonicity under the resampling of the
   block B (a conditional expectation in the base digits): is the resampled form dominated by, or does it
   dominate, the true one, up to the precision e^(−4Kb)/(1024b⁴)? One inequality direction may be all that
   (Δ-H1_K) needs (it asks for an upper bound of a non-negative quantity): find out which direction the chain
   really uses, and whether that direction is the easy one.
2. **Cauchy–Schwarz for the form.** With f = Pf + (f − Pf), P the resampling of block B, the form splits into
   16 terms; which of them are controlled by Theorem D / Lemma D′ (terms with at least one Pf corner?), and what
   remains (the form at f − Pf at all four corners?). Is the remaining term small for a reason that uses the flat
   block (the flat block makes Pf small in which norm)?
3. **What the obstructions allow.** N4 (arbitrary bounded square weight) and N5 (independent corners) must fail
   for your argument: for each step say which obstruction it escapes and why (same function at the corners;
   the weight being a digit product of the SAME n).
4. If a proof of (Δ-H1_K) or of (CT^B_K) comes out: write it in full for a line-by-line referee, with the table
   "used / proved here / taken from where". If not: the sharpest true statement with proof, and the exact point
   where positivity stops helping (a counterexample to the monotonicity you hoped for, computed exactly at
   b = 3 or 5 with a program of your own, is a good result).
*Kill criterion:* positivity gives no inequality in the needed direction (shown by an explicit small example) and
the 16-term splitting leaves a term that is (CT^B_K) again: then the dead-end paragraph, with the example.
The rules and the hand-back form of this brief apply (directories `~/claude/ex-q13/` on the M4, `~/research/ex-q13/`
and hold file `~/research/keep-up.ex-q13` on eventeo). Q12's files (`EX/Q-CT-ADVERSARY.md`, `EX/q12/`) may be read
when they exist: unrefereed hints.
