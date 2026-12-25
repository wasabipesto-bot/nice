# Brief for an independent audit of one theorem: at a prime base, a rectangle with two columns has at most 30·b^s prefixes (conjecture 4, e = 1, line `W3/C4-M*.md`, Theorem S2)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
the machine ivory. You are a new reader: you wrote none of the files named here and have no stake in their being
right. You work alone; no subagents. **Your report: `W3/C4-M11-AUDIT.md`; your files: `W3/c4m11-aud/`** (names
fixed). You edit nothing else.

## The claim

> **Theorem S2 (claimed).** Let b = p be prime and s ≥ 2, B = p^s, e = 1. Every (W\*) rectangle X × Y with two
> columns y < y′ in Y (δ = y′ − y, q = pB/gcd(3δ, pB), K = ⌊B/2⌋, N_x = (p − 1)B) satisfies
> |X| ≤ (π²/4)·(N_x/K + 2√2·γ_p·N_x/√q + 2√(N_x(9 + 6 ln(pB)))) ≤ 30·b^s,
> with γ_p = 1 + p^(−1/2) for p odd and γ₂ = 1 + √2. No hypothesis on fibres.

It was written by ONE author in ten minutes, on a lead of the director's, and read by ONE referee. The method (a
Fejér majorant and one Weyl differencing) is new in this line. Nobody has yet read it in one piece from the
definitions. That is your task. The theorem is a bound on rectangles with two columns at prime bases; it is not
conjecture 4, which stays open whatever you find.

## The chain, as the report gives it (verify the list itself; it may be incomplete or wrong)

- Definitions: `W3/C4-Q.md` §1 (the pinned definitions: n, B = b^s, U = b^(s+e), N = B·U, the window); (W\*), valid
  prefixes and the setting of the line in `W3/BRIEF-C4M.md` (lines 10 to 40); the lifts H_y in `W3/C4-M.md`.
- `W3/C4-M8.md`: Lemma 2C (two columns), which Step 1 cites. You may not need it: Step 1 should follow from the
  definition of the window directly.
- `W3/C4-M11.md` §2: Step 1 (the phase), Step 2 (the Fejér majorant), Step 3 (Lemma W2 with Lemma Q), Step 4
  (Lemma G), Theorem S2 and its three uniform cases; Corollary S2p.

Out of scope: Corollary MF-NF and Proposition U of the same report (they rest on earlier theorems of the line,
which have their own referee reports); everything at composite bases.

## What you do

1. **Step 1 from the definitions, by you, before you read the author's Step 1:** for a (W\*) rectangle at e = 1
   and two of its columns, what exactly is forced on every prefix x of X? State it as a statement about one
   explicit quadratic polynomial in x modulo one explicit modulus (which arc, open or closed, which length),
   with the range of the valid prefixes and its exact number. Then compare with the report's Step 1 and with
   Lemma 2C. Any difference in the polynomial, the modulus, the arc or the range is a finding.
2. **Every further step, line by line.** Verdict per statement: "proved as stated", "proved after the repair I
   give", or "not proved", with the exact line and the smallest counterexample you can find. A verdict "proved"
   means you followed every step yourself. Places to look hard: the Fejér identity and the range on which the
   lower bound holds against the arc of Step 1 (strict or not, K = ⌊B/2⌋ for B odd and even); the differencing
   identity and its index ranges; the bound for a geometric sum over an interval; Lemma Q for q′ = 1 and q′ = 2,
   the number of blocks, and the sum over residues; the reduced denominator q′_h = q/gcd(2h, q) (is 2ha/q really
   in lowest terms with that denominator?); Lemma G at p = 2; the assembly (Σ_h 1/√q′_h); **p = 3**, where 3 | 3δ
   changes q; the smallest sets (p = 2, s = 2: B = 4, K = 2); each number in the three uniform cases and the
   claims of monotonicity in p and s behind "≤ 30·b^s".
3. **Do not read the referee's report (`W3/C4-M11-REFEREE.md`) or its files before your own verdicts are
   written down.** Afterwards compare: say where you differ.
4. **Your own exact program, from the definitions and not from anyone's code:**
   - the theorem itself, directly: by brute force from the definition of the window, for every pair of columns
     at small prime sets of your choice (p = 2, 3, 5, 7 at s = 2, 3 and what you reach beyond), the largest set of
     valid prefixes sharing the window at both columns; against the bound in its first form (with q) and
     against 30·b^s; p = 3 and p = 2 separately;
   - Step 1 on every (x, pair of columns) at some sets, in exact integer arithmetic.
   Keep it small: at most two processes on the M4, each set a few minutes. The proof is the task; the program
   guards against a misread definition.
5. **Verdict on the theorem:** PROVED, PROVED AFTER REPAIR (give the repair), or NOT PROVED (the exact gap). The
   one sentence the public record may state, and what it must not state.

**A gap, a statement used outside its hypotheses, or a counterexample: report it first.**

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, and no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh; a call that blocks
  until a run ends is a wait). Python on ivory with `-I -B`.
- Computation runs on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only
  inside `~/claude/w3-c4m-aud2/`**, no services, every process at nice 19, at most TWO processes of yours. Copy
  nothing to the M4 except your own programs. Before every start read the busy count in a call of its own,
  `ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`, and do not start at five or
  more. Long jobs are detached with a marker file and a due time; record the PID of every process you start, at
  the start, children included; stop only PIDs you recorded; never `pkill`, never `pgrep -f`. One look at a run
  when it is due; if it is not finished when your reading is done, hand back with the marker and the due time.
- Clock times only from `date -u` in the same call. No AI model name in any file; "the M4" in files, never
  its login name or a home path. Nothing is pushed, posted or sent anywhere. Downloaded material is not run.
- An action the harness declines is not done by another route: say so in the hand-back.

## Hand back

One message, full sentences, under 400 words: the verdict on the theorem first; then the table of statements
with verdicts; gaps and repairs by number; your tests (what, exhaustive or not, ranges); where you differ from
the referee; a coverage statement (for each file named above: read whole, read in part with the sections, or
not read: I compare it with the session's log); your slips; what still runs.
