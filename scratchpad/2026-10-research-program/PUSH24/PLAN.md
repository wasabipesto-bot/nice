# PUSH24: twenty-four hours of continuous work (2026-12-12 02:10 UTC to 2026-12-13 02:10 UTC)

**Authority (the user, 2026-12-12, verbatim in `DECIDED.md`):** "I think we can start by working nonstop for the
next 24 hours to soak up some of the spend, I'd like to know where you would spend that effort."

**Why now.** With a design-first relay and Lean as the arbiter, a proved-and-audited theorem costs hours, so
the program can afford to attack several lines at once and let the kernel reject what is wrong. What limits
the work is the director's orchestration, not agents.

## How it runs

- **Up to six agents at once:** at most two Lean builders on eventeo (hold file `~/research/keep-up.push24`),
  the rest designers, provers, checkers and explorers (reading, reasoning, exact probes in Python on ivory at
  `nice -n 19`, each run under `timeout 300`). Opus for provers, explorers, checkers and formalisers; Fable
  only for Lean formalisation designs (the user's permission of 2026-12-11); no subagent spawns subagents.
- **Every line has its own directory `PUSH24/<line>/`** with `SKETCH.md` (what is claimed, the kill criterion,
  written before the work), the agents' outputs, and `LOG.md`. A line that meets its kill criterion is closed
  with one paragraph for `PUBLIC/DEAD-ENDS.md`.
- **Nothing is claimed before it is checked:** a new theorem needs an independent paper check or a Lean proof
  with audit before it goes into `DAN12/FOR-DAN.md` or the public README. Lean packages follow
  `LEAN610/BRIEF-T.md` / `LEANC/BRIEF-C.md` / `LEANC/BRIEF-AUDIT.md`.
- **An hourly task** restarts what has stopped and starts the next item; at the end it writes the summary,
  publishes, powers eventeo off and disables itself.
- **Rails unchanged:** nothing pushed from eventeo; nothing submitted, posted or sent to anyone; no production
  system touched; the middle-out hold; M4 untouched while the base-32 count runs; no `pkill`; an action the
  harness declined is not done another way. The plan meter cannot be read from here: if the user says the
  allowance is running out, the push stops at the next hand-back.

## The lines, in the order of what I expect them to be worth

| line | what | why | first step | kill criterion |
|---|---|---|---|---|
| **E. The edge model as a theorem** | For almost every root n in I_b (b large, b mod 5 ≠ 1): any bounded number of digits of n² and n³ at middle positions are jointly equidistributed, independently of the low and leading digits; hence the moments of the number of distinct (or missing) digit values among the middle digits agree with the uniform model, and the count satisfies the occupancy law of large numbers and central limit theorem | It is the rigorous form of the model the search's odds rest on (C8.1 found it empirically: edges exact, middle uniform). The `conj6` design proved the j ≤ 4 case for one family and notes that the same proof gives every bounded j (`LEAN610/IDEAS.md`, blueprint 6, item 4) | a prover states and proves the general-j theorem and the moment corollary from the `conj6` design's §4; then an independent check; then Lean on top of `conj6` | the passage from "all but a proportion b^−14 of low parts" to "almost every root" fails, or the moments need j growing with b |
| **L. The ladder beyond conjecture 10** | In Lean: conjecture 10 for every even base with b mod 5 ≠ 1; Theorem J (exact balance among 2ʲ blocks of the alphabet) with the range of j the new inverse theorem allows; the digit sum of n² and n³ together | Each rung is the uniform model proved at a finer scale; j = k would be niceness itself. The `conj10` package uses b = 2ᵏ in three places only | a Fable design on top of `conj10` | the design shows the improved range of j is not provable: keep the written range and formalise that |
| **T. Lower thresholds for the digit-sum theorem** | The base threshold B₀(d) as low as the method allows (the exponent κ of condition (K), sharper exponents in Theorem A, W_low), proved on paper and re-discharged in Lean through the generic core | The theorem's reach (e^151 for squares, e^946 for cubes now); the core is generic, so a new parameter set costs a few legs | a Fable design with the changed steps proved on paper and a table of new thresholds | the gain is under a factor 1.5 in ln B₀ |
| **XII. Conjecture 12 for every base** | A proof that the only nice two-run root is 69, through the slow families (c³ ≡ −8, ±9, 2c³ ≡ −27 mod b − 1) | Would close a sixth conjecture; verified to base 100,000 only | an explorer derives explicit middle-digit formulas for the c³ ≡ −8 family and tests them exactly | two attempts without an explicit formula or with a counterexample to the plan |
| **III. Conjecture 3** | First attempt: read the statement and his Lean form, calibrate by counts at small bases, see what the prefix-and-equidistribution machinery of `conj6` gives | Untouched so far; the greedy tree of the written conjecture-6 proof has the right kind of density | a scoping explorer | the statement needs exponentially rare joint events on a number of digits growing with b, with no handle |
| **X. Below exhaustive, round 4** | Eight independent explorers, each with one lens (lattice methods for a prescribed interior block, p-adic and real constraints mixed, k-list algorithms on digit constraints, structure of n³ = n·n², algebraic families, sieving by partial digit sums, …), each obliged to end with an exact probe or a proof of failure against `PUBLIC/DEAD-ENDS.md` | The only thing that would change the search itself; three closed rounds say the odds are low | wave 2, four at a time, once the designs above are out | each explorer has its own; the round closes when all eight have reported |
| **VI. θ in conjecture 6** | θ = 0.640 by Bonferroni of order 6 on the joint equidistribution for j ≤ 6, in Lean | Cheap once line E's general-j statement exists | after line E | none (a formal corollary) |

## State (newest first)

- 2026-12-12 02:33 UTC: **line E: a proof on paper is back** (prover, 21 minutes; `PUSH24/E/PROOF.md`, `check.py` exit 0, probes; read by nobody else yet, so nothing is claimed). E1: for b ≥ 2^100 one exceptional set of low parts of proportion below b^−σ, independent of the positions, outside which every pattern on at most j middle positions occurs with relative error 2b^−ρ, for every low part and not only on average; j up to about b/(10⁴·log₂ b); no coprimality needed; some exclusion is unavoidable (b^(λ+1) | a makes a middle digit constant). E2: factorial moments of occupancy counts agree with the uniform model; a law of large numbers for the number of distinct digit values of n² and n³: (1 − 1/e)·b + O(t√b + log² b) outside a proportion 2/t² of the covered roots; the central limit theorem is reduced to a statement about the uniform model that is not proved. E3: uniform conditionally on the top block and the low part. Out of reach, as expected: events of probability about e^−b (the size condition misses by a factor of about 4,900). **Independent paper check commissioned** (`PUSH24/E/CHECK.md`); the Lean design follows the check (the prover's estimate: 1,500–2,000 lines on top of `conj6`). Running: L, T, III, X1, X2, the E check.

- 2026-12-12 02:32 UTC: the user confirmed the push ("proceed with the 24 hour research window now, those items seem appropriate"). **Line XII closed by its kill criterion** (explorer, 19 minutes; `PUSH24/XII/NOTES.md`, scripts T1–T10): no proof for every base. Proved and tested exactly: closed forms for every low digit of n², n³ and every leading digit of (a/m)², (a/m)³ (0 mismatches in 400 cases), and for digits away from the junctions (35,016 digits, 0 failures); for c = m − 2 with 4 | m the low digits of the square are ≡ 0 mod 4 (apart from the first) and those of the cube ≡ 2 or 3 mod 4, so they never coincide, and J(m − 2) is the first solution of (m/4) | (i − j)(i + j + 6): about 0.625·L when m/4 is prime (5,980 bases to 30,000, 0 failures). Observed, not proved: every slow digit above base 10⁴ satisfies q·x³ ≡ τ (mod m) with q ≤ 2 and small τ. The obstruction: bounding J for ordinary digits needs two digit values to fall within 1/m of each other (pair correlation at scale 1/m), which equidistribution does not see; an analytic bound looks feasible only above about 10⁸–10¹⁰, far past the verified 10⁵. Paragraph added to `PUBLIC/DEAD-ENDS.md`. Line X started: brief `PUSH24/X/BRIEF.md` (six lenses); explorers X1 (lattices) and X2 (the two ends together) running. Running now: E, L, T, III, X1, X2.

- 2026-12-12 02:30 UTC: the user answered the recommendations (verbatim in `DECIDED.md`): the program now runs as a weekly relay until an estimated 75 % of the allowance (`TOOLS/usage.py`: 42 % at 02:28 UTC); Fable is allowed for design and other insight tasks; formalise by default; no write-ups. So this push does not end at 02:10 UTC on Sunday by the clock: it is the first plan of the standing relay (`../2026-12-routine/ROUTINE.md` section B) and stops at the budget or at the end of its lines.

- 2026-12-12 02:10 UTC: opened. Wave 1 started: E (prover), L (design), T (design), XII (explorer), III
  (explorer). eventeo woken, hold file `keep-up.push24`.
