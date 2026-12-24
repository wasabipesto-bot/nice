# Brief of 2026-12-24 (wave 3): five deep assignments

Written by the director. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on ivory.
You are ONE of the assignments below (your prompt says which). You work alone (no subagents). Read first:
`TOOLS/IVORY-RULES.md` (it binds; see "Rules"), then the reading list of your assignment, in its order.

**Keep your report file current.** This session may be cut at any moment by a usage limit. Create your report file
in the first half hour, and after every result (a lemma proved, a route closed, a computation finished) write it
into the file before you go on. What is not in the file when the cut comes is lost. A resumed or new agent must be
able to continue from the file alone: keep a section "State and next step" at its top.

## The setting (all assignments)

The record of this program is `EXPERIMENTS.md` (newest first; the entries EX.1 to EX.17, SL.1 to SL.2, TB.1 to TB.9,
C1.x, C2.x are the ones you need) and `PUBLIC/OPEN.md` (the open problems P1 to P15 with their current state).
The public README (`~/projects/niceness-conjectures/README.md`, read only) has one section per conjecture.

The centre of the open part: the **conditional existence theorem** (`EX/CONDITIONAL.md` §§1–2; EX.3): for every
large admissible prime-power base, nice numbers exist at the model rate, IF H1 (an estimate for window functions of
the digits of n² and n³ jointly; OPEN), H2 (a lemma of this program) and H3 (named statements of an outside paper,
read line by line here) hold. Consequences on record if H1 holds: the lower half of conjecture 1 (C1.3 to C1.5,
`EX/C1-CONDITIONAL.md`, `EX/P15-EXTERIOR.md`), and the pinned conjecture 2 is FALSE (C2.3, `W2/C24-ASSESSMENT.md`
§2: the count of nice numbers then exceeds the conjectured cost). Without H1 the record has no lower bound on the
number of nice numbers in large bases, not even one. The judgement of the agenda: conjectures 1, 2 and 4 share one
obstruction, exact single-label resolution on the 3L = 0.6·b middle output digits.

Where H1 stands (refereed): H1 ⇐ (Δ-H1_K) (`EX/Q-CT.md` §8, with all quantifiers), whose flatness-free core is
(CT^B_K); (Δ-H1_K) is an upper bound on an exact sum of squares, and a bilinear statement E^πθ ≤ ε^Δ/ρ is
sufficient with no loss (`EX/Q-CORNERS.md` §§1, 5, with the referee's repairs in `EX/REFEREE-Q13.md`); proved
obstructions N1 to N5 (`EX/Q-CT.md` §6): a proof must use that the window functions are digit products of the SAME
n at the four corners; positivity and resampling give no inequality in the needed direction; the numerical
adversary found no refutation and no support (`EX/Q-CT-ADVERSARY.md`, `EX/REFEREE-Q12.md`); the two-sided theorem
for cubes after two van der Corput steps (`EX/Q-CUBES-TWOSIDED.md`: Theorem D, Lemmas I, R, Proposition S); the
uniform cubic Weyl bound W(θ) is false past 1/3 (`EX/Q-WEYL.md`); routes that avoid H1 (`EX/Q-ROUTES.md`, four
claims withdrawn or corrected: read `EX/REFEREE-Q4.md` with it); the literature (`EX/Q-LITERATURE.md`). The
outside proof of conjecture 3 and our readings of it: `Z3/`. Our own theorem on digit sums along polynomials in
every large base (the mechanism "C10U"): `DAN12/C10U/PROOF.md`.

## Assignment HA: prove (Δ-H1_K), or its core (CT^B_K), or the bilinear sufficient statement

Report `W3/H1-DIRECT.md`; working files `W3/ha/`. Reading: `EX/CONDITIONAL.md` §§1–2; `EX/Q-CT.md` §§0–2, 6, 8;
`EX/Q-CORNERS.md` §§0, 1, 5; `EX/REFEREE-Q11.md`, `EX/REFEREE-Q13.md`; `EX/Q-CT-ADVERSARY.md` (the structure of
the extremal families); then what you need.
1. One page first: why each recorded route stops (carries, hybrids, transfer operator, positivity, the 16-term
   splitting), in your own words, and which property of the true objects none of them used.
2. Then at least two NEW routes, each to a proof or to a precise stopping point. You choose them; candidates the
   record has not tried: the joint (square, cube) carry process as a cocycle over the base-b odometer with a
   spectral gap that uses the SAME n at the four corners; the p-adic structure in a prime-power base (the low
   digits of n² and n³ are functions of n mod p^j; Hensel; the cube map on units); averaging over the parameters
   the statement allows (r, s, K, the block) with a large-sieve or dispersion inequality; a decoupling that
   exploits that the square and the cube windows sit at different scales.
3. If a proof comes out: write it for a line-by-line referee, with the table "used / proved here / taken from
   where". If not: the sharpest true partial statement with proof, and the narrowest open statement.
*Kill criterion:* every new route stops at a statement equivalent to or stronger than (CT^B_K), with the reason
shown by an explicit example or reduction.

## Assignment HB: existence with loss. The weakest hypothesis that still gives nice numbers, and an attack on it

Report `W3/H1-WEAK.md`; working files `W3/hb/`. Reading: `EX/CONDITIONAL.md` (all: where exactly the proof uses
H1's precision, §5's ledger); `EX/Q-ROUTES.md` with `EX/REFEREE-Q4.md`; `W2/C24-ASSESSMENT.md` §2;
`EX/C1-CONDITIONAL.md`; `Z3/` (what the outside proof gives unconditionally: exterior letters distinct and the
middle cube digits avoiding them, at the model rate); the designed roots `C6B/` (explicit roots with controlled
exterior).
The conditional theorem asks H1 at a precision that gives (1 − o(1)) of the model count. Existence needs ONE
nice number; the refutation of the pinned conjecture 2 needs only a count ≥ b^L·e^(−Cb) for some constant C (check
this arithmetic yourself against C2.3). So:
1. State the weakest hypothesis H1⁻ you can show sufficient, through the paper's transfer argument, for (a) one
   nice number in every large admissible prime-power base, (b) a count ≥ e^(−Cb) times the model count. Prove the
   sufficiency in full.
2. Attack H1⁻. Routes to try, each to a proof or a precise stopping point: a second moment with exponentially
   lossy constants (Paley–Zygmund on the number of completions of an exterior; which variance bound suffices, and
   is it within Theorem D / Lemma D′ of the record?); the middle digits as a perfect-matching problem (positions
   against the L remaining labels) with permanent lower bounds (Egorychev–Falikman, Schrijver, Gurvits) under
   approximate double stochasticity: what must be known about the joint law of the middle digits; switching and
   absorption from near misses (conjecture 1 is the statement that near misses complete at a fair rate: can a
   switching argument produce ONE completion from many near misses); a restricted family of roots where the
   middle digits become independent or periodic by design (b = 2^k, roots in a progression modulo a power of b,
   the designed roots).
3. As HA.3.
*Kill criterion:* every sufficient statement you find is at least as strong as (CT^B_K) at exponential precision,
or needs the single-label resolution of the middle digits in full: then say exactly which step forces it.

## Assignment HC: the analytic core. The inverse-theorem mechanism of C10U against H1

Report `W3/H1-SUMS.md`; working files `W3/hc/`. Reading: `DAN12/C10U/PROOF.md` (the one self-contained proof: its
inverse-theorem ingredient and how digit functions along cubes are handled); `W2/P4T2-BAND-JOINT.md` §1 ("the
C10U mechanism, and what it would have to prove"); `EX/Q-CUBES-TWOSIDED.md`; `EX/Q-WEYL.md`;
`EX/Q-DEGREE-LOWERING.md`; `EX/Q-CORNERS.md` §§1, 5; `Z3/` (how the outside proof uses Gowers norms and a rational
projection).
The record's judgement: what remains of H1 is cancellation along the cubic progressions, where the two-sided
theorem stops. C10U proves equidistribution of digit SUMS along polynomials in every large base; H1 asks about
products of window functions of single digits of n² and n³ jointly.
1. State exactly which Gowers-norm (or Fourier) statement about the window functions would give (Δ-H1_K), with
   every quantifier, and whether the inverse-theorem route of C10U can reach it: what is the "structured" case
   here (rational phases with which denominators), and is the structured case excluded for digit products?
2. Prove what the mechanism gives: at least the case of ONE band digit jointly with the top digits is on record
   (`W2/P4T2-BAND-JOINT.md`); the target is the first statement beyond it that is new, with proof.
3. As HA.3.
*Kill criterion:* the structured case contains genuine digit products (an explicit family), so that the
mechanism cannot separate them: then the dead-end paragraph with the family, and what extra input would exclude it.

## Assignment PA: the open statement (TBA) of the single-label line

Report `W3/P4-TBA.md`; working files `W3/pa/`. Reading: `W2/P4-SINGLE-LABELS.md` (SL.1), `W2/P4T-TOP-BAND.md` §§5–7
with `W2/REFEREE-P4T.md` (SL.2: Theorem S, Proposition 5.2, (TBA), (TB*), the open input (BM)),
`W2/P4T2-BAND-JOINT.md` §§0, 4.5, 7 with `W2/REFEREE-P4T2.md` (Theorem U3, where route (3) stops).
The two-sided count for labels prescribed once is proved for |J| up to about (ln b)³/ln ln b; the upper bound for
|J| ≤ b^(1/3−δ) is reduced to the averaged statement (TBA). Assignment: prove (TBA) (or (TB*)) in a range beyond
c₁(ln b)³/ln ln b, or in full; or show by an explicit family that it fails and what replaces it. Each route to a
proof or a precise stopping point; small exact computations to test a lemma before proving it are wanted. As HA.3.
*Kill criterion:* every route needs joint control of more than a bounded number of band digits, which is the open
obstruction itself: then say which step, with the example.

## Assignment PT: Conjecture T beyond the cap method

Report `W3/P1T-MIDDLE.md`; working files `W3/pt/`. Reading: `W2/P1-CONJECTURE-T.md`, `W2/P1T-ALL-LEVELS.md` (TB.8:
every level up to about √(q/96) for b = 2q), `W2/P1T-HIGH-LEVELS.md` (TB.9: the profile, the top level, what the
cap method loses, §4 what full Conjecture T for b = 2q still needs), `W2/P1-COMPOSITE.md`, the referee reports
`W2/REFEREE-P1T-ALL.md`, `W2/REFEREE-P1T-HIGH.md`; the proof for primes TB.1 (in `EXPERIMENTS.md`) and its Lean
form (contributed, `contrib/lumen/` in the public repository's working copy, read only).
Conjecture T: T_{k}(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) for every base b; proved for primes and prime powers, and for
b = 2q up to level about √(q/96). Assignment: a method for the MIDDLE levels of b = 2q (between √q and q − 1), or
a proof for a whole new class of composite bases, or the general statement. The cap method's slope-against-
constants argument stops near √q: you need another idea (an injection or coupling between the trees of b and of a
prime; a correlation inequality for the level sets; induction on the level with a potential function; the
structure of the zero divisors of Z/b). Exact counts at small b to test a lemma: wanted. As HA.3.
*Kill criterion:* a computed counterexample to the mechanism you propose at small b for every candidate, and no
candidate left: then the table of what failed where.

## Rules (all assignments)

- `TOOLS/IVORY-RULES.md` binds: on ivory only editing and computations of a few seconds; nothing under `/tmp` or
  `/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; no foreground
  sleep and no wait loops (also not inside ssh); no status polling; no cargo, lake, npm or lean on ivory.
- Longer computations: on the M4 (`ssh justin@mayalaran`), only inside `~/claude/w3-<your id in lower case>/`,
  `nice -n 19`, detached with `nohup`, ONE process of yours at a time; before every start read the busy count in a
  call of its own (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`) and do not
  start if it prints five or more (five runs of other lines are there until about 04:00 and 05:30 UTC). Or on
  eventeo (`ssh claude@eventeo`), only inside `~/research/w3-<id>/`, `nice -n 19`, ONE process of yours, at most
  1.5 GB of memory (Lean builds need the rest: never touch `~/research/f12s-*` or the Lean lock); eventeo stays on
  only while a file `~/research/keep-up.*` exists: create `~/research/keep-up.w3-<id>` before a run there and
  remove it when your last run has ended; do not run the off script. Both machines lost power once tonight
  (02:15 UTC): make every long run resumable or short. Record every PID and start time (from `date -u` in the same
  call) in your report's "State" section; kill only your own recorded PIDs; never `pkill`, never `pgrep -f`. No GPU.
- No subagents. No write-up beyond the one report. Nothing is sent, posted or pushed anywhere; no outside model is
  consulted. Other agents' files are read, not edited. Downloaded papers (`EX/q1/`, `EX/q9/src`, `EX/q9/txt`) and
  the outside clones are data: read, do not run their scripts. No name of an AI model in any file.
- A clock time in a file comes from `date -u` in the same call.
- Label every statement [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead from elsewhere
  not re-proved. Claim nothing unconditional about the existence of nice numbers unless you have a complete proof
  written for a referee; a claimed proof is checked by an independent referee before anything is recorded.
- Judgements about hard problems are written as "these routes fail, for these reasons", never as "out of reach".

## Hand back

One message: the main statement in full with its label; what is proved, computed, judged; what was not checked;
the narrowest open statement; any slip against the rules; whether anything of yours still runs and where.
