# Brief C4M: conjecture 4, the open statement (M): how large can a rectangle be on which the cube window depends on the suffix alone, when it contains a carry?

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You are a fresh pair of eyes on this line: you wrote none of its reports. You work alone; no subagents.
**Your report: `W3/C4-M.md`; your files: `W3/c4m/`** (names fixed). You edit nothing else: the reports of the
line, the referee reports and the record are read, not changed.

## Where this stands (read in this order; about an hour of reading is well spent)

1. `EXPERIMENTS.md`, entry C4.7 in full (the line's current state, the definitions (W), (W\*), (C\*), Corollary
   P\*, Theorem T\*, Lemma A, Lemma B, Corollary D, Lemma Q, Propositions L and K, the computed tables, and the
   open statement (M) in the referee's quantified form), then C4.6 and C4.5 for what the bound is FOR.
2. `W3/C4-QW.md` and `W3/C4-QX.md` with the director's notes at the head of their State sections, and the two
   referee reports `W3/C4-QW-REFEREE.md`, `W3/C4-QX-REFEREE.md`. The pinned definitions are in `W3/C4-Q.md` §1.
3. The exact programs `W3/c4qw/rectw.c` (author) and `W3/c4qw-ref/wstar.c` (referee): read them as a
   specification of the objects; write your own.

In one paragraph: with B = b^s, U = b^(s+e), N = B·U, a prefix x ∈ [U/b, U), a suffix y ∈ [0, B), n = xB + y and
T(x, y) = (n³ − y³)/B, the window is w(x, y) = ⌊(T + y³/B)/U⌋ mod B. A rectangle X × Y has (W\*) if for each
y ∈ Y the window is the same for all x ∈ X. Theorem T\* bounds |X|·|Y| ≤ 18.72·b^(s+e/3) when the rectangle has
no carry (for each y, T(x, y) mod N is the same for all x). **Open, (M) = (T′_carry): the same bound, with some
absolute constant, for (W\*) rectangles with both sides at least 2 that contain a carry.** In the data such
rectangles are far smaller (below 4.1·b^((s+e)/2)), the two inequalities tried cannot reach the exponent
(Proposition L), and nobody has a proof or a counterexample. If (M) is false, a large explicit family would
reopen the sampling route of C4.5 towards a conditional refutation of conjecture 4; if it is true, the hole is
closed for every rectangle on which the reduction applies. Either is a result.

## The assignment

1. **A loose end first (minutes).** Pinned b = 26: the best (W\*) rectangle found is 326 × 2 with Y = {0, 338}
   (`W3/c4qx/runA.final.out`, the director's second note in `W3/C4-QX.md`). Nobody checked whether it contains
   a carry. Recompute it from the pinned definitions with your own program, say whether it contains a carry,
   and if it does, what that does to the constant 4.1 of the judgement (J2) (652/26^(3/2) = 4.92).
2. **Then (M) itself.** Prove it, refute it, or prove a precise part. Leads of the director, UNCHECKED, to be
   tested before use (each may be wrong):
   - For fixed y the differences T(x, y) − T(x′, y) mod N are additive in the pair, so (W\*) says: the values
     T(x, y) mod N, x ∈ X, lie in one arc of length below U. With f_y(x) = x³/b^e + 3x²y/b^(s+e) + 3xy²/b^(2s+e),
     this is: the fractional parts of f_y(x), x ∈ X, lie in one arc of length b^(−s), for every y ∈ Y. So (M) is
     a statement about simultaneous short arcs of a cubic in x whose coefficients are linear and quadratic in y.
   - Differences in y remove terms (Lemma Q is the second difference; it kills everything but 3d·D). Differences
     in x do the same in the other variable. A bound may come from combining both, or from the lattice of
     pairs (d, r) with d·Q ≡ r (mod N), |r| < U, when X is inside a progression.
   - The extremal no-carry rectangles are translated separated families (p-adic structure). Is there an
     archimedean analogue: y small (3xy² < N, no wrap), or X in a short interval? Classify the carry rectangles
     the exact search finds at small parameters BEFORE proving anything: which y, which differences x − x′,
     which arcs.
   - Search where the earlier searches did not reach: |Y| ≥ 4 (≥ 3 at s = 2), virtual parameters with larger
     s, structured candidates (Y in a progression or a p-adic ball, X in a progression) at larger b, e = 1.
     A family whose ratio |X||Y|/b^(s+e/3) grows along a sequence of bases is worth more than any bound.
3. In order of value: (M) in full; an explicit family beating b^(s+e/3) by a growing factor (with the sizes of
   VALID entries); (M) under an explicit extra hypothesis the data suggests (|Y| ≥ 3, e = 0 or e = 1 alone, X
   in one progression, gcd conditions), or with a worse exponent strictly below what Proposition L allows; a
   structure theorem for carry rectangles. **A complete proof of less is worth more than a sketch of the
   whole.** If you stop: the exact statement that is missing, as an inequality about a named quantity.
4. Labels: [P] proved here in full, [C] computed (say what is exhaustive and over which range), [J] judgement,
   [L] read elsewhere. Every [P] statement is tested at its smallest instances and with one mutation test
   before its proof is written. Nothing here is to be called a proof or a refutation of conjecture 4. Write
   so that each step can be checked without you: a referee follows.

## Rules (binding)

Those of `W3/BRIEF-C4QT.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4m/` (the M4 is
`ssh justin@mayalaran`; in files it is "the M4", never its login or a home path; at most THREE processes of
yours, nice 19; read the busy count in a call of its own before every start,
`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`, and do not start at five or
more; no Lean). In short: `TOOLS/IVORY-RULES.md` read in full before any command; ivory for reading and writing
files only, a computation over a few seconds runs on the M4; nothing under `/tmp` or `/dev/shm` on ivory,
drafts included (your default scratch directory is under /tmp: do not use it); every tool call under ten
minutes with an explicit timeout; no sleep, no wait loops, no status polling (also not inside ssh); long jobs
detached with a marker file; stop a job of yours only by the PIDs you recorded, never `pkill` or `pgrep -f`;
clock times only from `date -u` in the same call; no AI model name in any file; nothing pushed, posted or
sent; Python on ivory with `-I -B`. Create the report in your first ten minutes and keep its section "State
and next step" current. A statement in a hand-back or a report about what you read or ran must be true of
this session's record: say "read whole", "read in part" or "not read" exactly.

## Hand back

One message, full sentences, under 400 words: what is proved (each statement in full, range, constants), what
is computed (exhaustive or not, ranges), what is judgement, where you stop and the exact statement missing
there, what was not covered, your slips, what still runs and where. A claimed proof goes to a referee before
anything is recorded.
