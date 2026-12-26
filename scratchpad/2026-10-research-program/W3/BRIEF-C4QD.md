# Brief: an assessment and design for (Q_S), the counting statement behind (Q) (conjecture 4, the refuting side)

Written by the director, 2026-12-26 05:51 UTC. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`
on the machine ivory. You work alone; no subagents. **Your report: `W3/C4-QD.md`; your files: `W3/c4qd/`** (names fixed).
You edit nothing else. One leg: about an hour; a report of at most 300 lines; keep the report file current from the
first twenty minutes on.

## Why now

Conjecture 4 is the only one of the twelve still open. Its refuting side has one statement that would decide it
without any hardness assumption: **(Q)** (there are c > 0 and infinitely many bases b with valid lists X, Y of at least
2^(b^c) entries each such that every pair passes the pinned join test). On a separated family the join test becomes
single-entry conditions (`W3/C4-Q.md`: Lemma S, Theorem P, Corollary P′, Proposition F), and (Q) inside one family is
equivalent to **(Q_S)** (`W3/C4-Q.md` §4): two COUNTING statements, one for prefixes on a progression (the leading digits
of x² and x³ duplicate-free inside a digit set Z), one for suffixes on a progression (the bottom digits of y², y³
duplicate-free, the window, which there is the top part of y³, avoiding them, and all of it avoiding Z). The author
stopped there on 2026-12-24 ("I have no proof of either"; "I know of no result that prescribes a positive proportion
of the digits of polynomial values on progressions of this kind") and the model of its §5 predicts sides
2^(Θ(b log b)), positive from about b ≈ 3,000.

Since then the record has gained exactly the kind of theorem that was missing, for the bottom digits on ALL residues:
the tail law |T_d/M_d − 1| → 0 for every depth d ≤ ⌊b/2⌋ at every sufficiently large base of any factorisation
(`EXPERIMENTS.md` TL.6, contributed, checked twice; `~/projects/niceness-conjectures/contrib/lumen/all-tails/NOTES.md`),
at b = 2q with an explicit constant (TL.5), and our own TL.1 to TL.4 and the readings of the outside proof of
conjecture 3 (`Z3/`), whose section 3 is the prime-power tail law. These are statements at density e^(−Θ(b)), which
is the density (Q_S) needs. **The question of this leg: can (Q_S) be proved for infinitely many bases with these
methods, and if so by which chain of lemmas; if not, what exactly stops it.**

## Kill criterion (written before the leg)

The line continues only if this leg returns a chain of at most six named lemmas from statements in the record to
(Q_S) for infinitely many b, in which at most two are open, each open one with a named method and its exact
obstacle, and the first one stated completely for a prover. It closes (one paragraph for the record) if a forced
repetition or a counting obstruction makes (Q_S) false or empty on every separated family of Proposition F's kind, or
if more than two lemmas have no method. A proof of the suffix half or the prefix half alone is a result and is
recorded as such; so is a precise obstruction.

## What to do, in this order

0. **The logic, with exact citations** (ten minutes): the pinned statement of conjecture 4 (`W3/C4-REFUTE.md`,
   `W3/C4-PROVE.md`, C4.3, C4.4); why (Q) contradicts it (is it the output size alone? with which exponent and which
   range of M against b?); (Q_S) ⇒ (Q) (Corollary P′). If (Q) for infinitely many bases does NOT refute the pinned
   statement as it is pinned, say so first and say what would.
1. **(Q_S) written out with every definition explicit**: b = P·Q (Proposition F), L, s, e; Mx, My with their exact
   sizes and prime supports; the progressions F_x, F_y and the classes modulo b − 1; D(x) (the two `commonTop`
   lists), E(y), win(y), S(y), Z; the lists X_Z, Y_Z; the count of digits each list needs against the alphabet.
2. **The suffix half against the tail law.** Write y = My·η. (a) What does My | y force on the bottom digits of y² and
   y³ in base b (if Q^h | y, are the low digits of y² and y³ confined to multiples of a power of Q, and does that
   force repeats or shrink the alphabet; how does Proposition F's family avoid it, or does it not)? Compute it at
   small bases from the definition. (b) The count wanted is a tail-tree count restricted to a progression, to an
   alphabet (digits outside Z) and with s further digits (the top part of y³, an archimedean condition on η):
   which of the three restrictions do the proofs of TL.6 / TL.1 to TL.4 / `Z3/` survive, step by step (the transfer
   or permanent step, the exponential sums, the survival bound), and what is the smallest new lemma for each?
3. **The prefix half.** The leading digits of (Mx·j·B)² and (Mx·j·B)³ for j in an interval and one class modulo b − 1:
   which digits are designable by the leading digits of j and which are governed by Mx modulo powers of b (so again
   a digit statement about the P-part or Q-part); a count by equidistribution (Weyl sums for the pair (x², x³) at
   the scales that matter) or by an explicit construction (prescribe the leading digits of x so that both lists
   are duplicate-free inside Z: is a direct construction of 2^(b^c) such x on the progression possible, with no
   equidistribution at all?). (Q) needs only 2^(b^c) entries a side, far fewer than the model's 2^(Θ(b log b)):
   **use that slack**: fix most digits by construction and count only a few free ones.
4. **Numbers** (small; the M4): exact |X_Z| and |Y_Z| or their factors at the bases where `W3/C4-Q.md` §5 measured
   rates (its files `W3/c4q/`), split as the lemmas split them, to see which restriction is binding and whether a
   forced repetition shows. Do not repeat what §5 already has: read it first.
5. **The design**: the chain of lemmas with, per lemma: statement with every hypothesis; status (in the record with
   its entry / provable by a named method / open); the obstacle; what a counterexample would look like. Then the
   first lemma to prove, stated for a prover, with your sketch. Then the verdict against the kill criterion.

## What is open to you

`W3/C4-Q.md` and its referee report (`W3/C4-Q-REFEREE.md`: read its table of verdicts and repairs before you rely on a
statement); `W3/C4-QS.md`, `C4-QC.md`, `C4-QE.md` (the conditional route by Orthogonal Vectors: background only);
`EXPERIMENTS.md` entries C4.3 to C4.5, TL.1 to TL.6, TB.13, EX.3 and the files they name; `Z3/`; `PUBLIC/OPEN.md`
item 2(g). Labels: [P] proved here with the proof written, [L] cited with the exact place, [J] a judgement.
A model's prediction is [J] and stays [J].

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included (drafts go into `W3/c4qd/`). Every tool
  call under ten minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh; a call
  that blocks until a run ends is a wait), no passing of time with clock readings or idle commands. Python on ivory
  with `-I -B`, for file handling only.
- Computation on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only inside
  `~/claude/w3-c4qd/`**, no services, nice 19, at most TWO processes of yours. Before every start read the busy
  count in a call of its own, `ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`, and do
  not start at five or more. Long jobs detached with a marker file and a due time; record every PID at the start;
  stop only PIDs you recorded; never `pkill`, never `pgrep -f`. One look at a run when it is due.
- Clock times only from `date -u` in the same call. No AI model name in any file; "the M4" in files, never its
  login name or a home path. Nothing is pushed, posted or sent anywhere. Downloaded or contributed material is
  read, not run. An action the harness declines is not done by another route: say so in the hand-back.
- A new theorem is not claimed: what you prove is labelled [P] and goes to a referee afterwards.

## Hand back

One message, full sentences, under 400 words: the verdict against the kill criterion first; step 0 in two lines;
the chain of lemmas as a table (statement in a line, status, obstacle); what you proved [P] in this leg; what the
numbers show; the first lemma for a prover; your slips; what still runs.
