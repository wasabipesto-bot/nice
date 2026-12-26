# Brief for an independent audit of one chain: the two-column bound without a logarithm (Theorem S2′) and, from it, the size bound with constant 1000 at a prime base for every block length above an explicit threshold (Theorem M′), with every pinned prime base from 193 on (conjecture 4, e = 1, `W3/C4-M16.md`)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
the machine ivory. You are a new reader: you wrote none of the files named here and have no stake in their being
right. You work alone; no subagents. **Your report: `W3/C4-M16-AUDIT.md`; your files: `W3/c4m16-aud/`** (names
fixed). You edit nothing else.

## The claim

> **Theorem M′ (claimed).** Let p be prime, e = 1, s ≥ 2, B = p^s ≥ 53.27^14·p^(19/3) (53.27^14 ≤ 1.49·10²⁴). Then
> every (W\*) rectangle X × Y with |Y| ≥ 2 satisfies |X||Y| ≤ 1000·p^(s+1/3), whatever the fibres. In
> particular this holds at the pinned parameters for every prime base p ≥ 193 with e = 1.

It was written by ONE author in nine minutes, on a sketch of the director's, and a referee is reading it
beside you. If it stands it is the first statement of this line that holds at infinitely many pinned bases
at e = 1. It is a bound on the size of rectangles at prime bases; it is not conjecture 4, which stays open
whatever you find.

## The chain, as the reports give it (verify the list itself; it may be incomplete or wrong)

- Definitions: `W3/C4-Q.md` §1 (the pinned definitions: n, B = b^s, the window, L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋,
  e = L − 2s); (W\*) and valid prefixes in `W3/BRIEF-C4M.md` (lines 10 to 40).
- **New in this leg, to be audited in full:** `W3/C4-M16.md` §1 (Theorem S2′, four steps; it uses from
  `W3/C4-M11.md` §2 only the starting fact of its Step 1, the Fejér inequality of its Step 2 and Lemma G), §3
  (Proposition I′, Corollary I′, Theorem L′, Theorem MR′: earlier proofs with new constants), §4 (Theorem M′:
  the inequalities (U1) to (U4)), §5 (the pinned bases).
- **Earlier statements it rests on, already audited** (`W3/C4-M15-AUDIT.md`: verdict PROVED AFTER REPAIR; read
  its §0 and its table in §2): Lemma 1, Lemma Y3, Lemma X3 as used, Proposition A2, Proposition I, Corollary
  I, Theorem L, Lemma PC0, Corollaries PC and PC′, Theorem SX, Theorem MR. You need not redo those proofs;
  but you MUST check that each of them, where it is reused here with new constants (Proposition I, Corollary
  I, Theorem L in `W3/C4-M14.md` §3; Theorem MR in `W3/C4-M15.md` §4 with its dated notes), uses Theorem S2
  only through what is replaced (the threshold and c_p): reread those four proofs for every other place
  where A₀, c_p, a logarithm, or a bound such as |X| ≤ 30B enters.

## What you do

1. **Theorem S2′ from scratch, by you, before you read the author's proof:** for f(x) = α₂x² + α₁x with
   α₂ = a₀/q rational and α₁ real, bound #{x in N consecutive integers : ‖f(x) − θ₀‖ < 1/B} by a Fejér
   majorant in the value and a smooth (trapezoid) majorant in x, evaluating each weighted sum
   Σ_x w(x)e(h·f(x)) through residues modulo the reduced denominator of hα₂ and complete Gauss sums. A
   quarter of an hour; then read the author's four steps line by line against your attempt. Derive the
   starting fact (‖f(x) − θ₀‖ < 1/B on X, with α₂ = 3δ/(pB), α₁ = 3δσ/(pB²)) from the definition of the window
   yourself, and prove Lemma G (Σ_{h≤H} √gcd(h, q) ≤ γ_p·H for a prime power q; the form used at p = 2)
   yourself.
2. **Every step of the new chain, line by line.** Verdict per statement: "proved as stated", "proved after
   the repair I give", or "not proved", with the exact line and the smallest counterexample you can find.
   Places to look hard:
   - Theorem S2′: the weight (w = 1 on the whole interval of valid prefixes? W?) and its transform; small
     cases (K = ⌊B/2⌋ ≥ 2; p = 2, s = 2; p = 3, where 3δ shares a factor with pB and q = 3^(s−v)); q′ = 1 and
     q′ = 2 in the Gauss sum; the grid count and the sum over j; the case p = 2 of the sum over h; the
     partial summation; q ≤ pB; every rounding and its direction.
   - Proposition I′: the algebra for p ≠ 3 and p = 3; the values c′_p. Corollary I′ and Theorem L′: what the
     old proofs need (|Y| ≥ 2? |X| ≥ 10? ⌈2w′⌉ = 1?) and whether it still holds with the new threshold.
     Theorem MR′: lo′ and hi′, the unrounded constants, the cluster condition K³ ≥ 10368·c′_p or 10376·c′_p.
   - Theorem M′: each inequality of (U1) to (U4) recomputed by you; that they give lo′ ≤ M_SX and hi′ ≥ T₀′;
     that the three ranges of |X| cover every rectangle with |Y| ≥ 2; the hypotheses of Theorem SX (B ≥ 171p,
     K ≥ 11) and of the others at B ≥ B\*(p); p = 2 and p = 3; |X| ≤ 11; |Y| = 2; why |Y| ≤ 1 is excluded.
   - §5: the pinned s against the threshold for EVERY prime p ≥ 193 with e = 1 (the inequality, its
     monotonicity, the value at 193), and the bases below 193.
3. **Do not read the referee's report (`W3/C4-M16-REFEREE.md`) or its files, nor the author's programs,
   before your own verdicts are written down.** Afterwards compare, if the report exists: say where you
   differ.
4. **Your own programs, from the statements as YOU verified them:** Theorem S2′ against exact counts from
   the definition of the window at every pair of columns of a few small prime sets (include p = 2 and
   p = 3); the identity for one weighted sum against direct summation in exact or high-precision arithmetic
   at a few cases (q′ = 1, 2 included); a scan of the exact conditions of Theorems SX, MR′, L′ for p ≤ 101
   and at the pinned parameters for prime b ≤ 3000, compared with the author's table and with the proved
   threshold. Keep it small: at most two processes on the M4, each a few minutes. The proof is the task.
5. **Verdict on the theorem:** PROVED, PROVED AFTER REPAIR (give the repair and the corrected statement), or
   NOT PROVED (the exact gap). The one sentence the public record may state, and what it must not state.

**A gap, a statement used outside its hypotheses, or a counterexample: report it first.**

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, and no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh; a call that blocks
  until a run ends is a wait). Python on ivory with `-I -B`, for file handling only.
- Computation runs on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only
  inside `~/claude/w3-c4m-aud4/`**, no services, every process at nice 19, at most TWO processes of yours. Copy
  nothing to the M4 except your own programs. Before every start read the busy count in a call of its own,
  `ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`, and do not start at five or
  more. Long jobs are detached with a marker file and a due time; record the PID of every process you start, at
  the start, children included; stop only PIDs you recorded; never `pkill`, never `pgrep -f`. One look at a run
  when it is due; if it is not finished when your reading is done, hand back with the marker and the due time.
  `bc` only with its input from a file or the command line.
- Clock times only from `date -u` in the same call. No AI model name in any file; "the M4" in files, never
  its login name or a home path. Nothing is pushed, posted or sent anywhere. Downloaded material is not run.
- An action the harness declines is not done by another route: say so in the hand-back.

## Hand back

One message, full sentences, under 400 words: the verdict on the theorem first; then the table of statements
with verdicts; gaps and repairs by number; your tests (what, exhaustive or not, ranges); your table against
the author's; where you differ from the referee (if its report exists when you finish); a coverage statement
(for each file named above: read whole, read in part with the sections, or not read: I compare it with the
session's log); your slips; what still runs.
