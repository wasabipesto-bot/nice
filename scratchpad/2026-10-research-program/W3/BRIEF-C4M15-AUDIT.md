# Brief for an independent audit of one chain: an elementary pair count and, from it, the size bound with constant 1000 at prime bases for a range of block lengths (conjecture 4, e = 1, line `W3/C4-M*.md`, Lemma PC0 to Theorem M)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
the machine ivory. You are a new reader: you wrote none of the files named here and have no stake in their being
right. You work alone; no subagents. **Your report: `W3/C4-M15-AUDIT.md`; your files: `W3/c4m15-aud/`** (names
fixed). You edit nothing else.

## The claim

> **Theorem M (claimed).** Let p be prime, e = 1, B = p^s, K = 1000. For every s in an explicit interval
> depending on p (a table for p ≤ 101: from s = 85 at p = 2, 43 at p = 5, 32 at p = 11, 27 at p = 19, 20 at
> p = 97 and 101; bounded above for p ≥ 19), every (W\*) rectangle X × Y satisfies |X||Y| ≤ 1000·p^(s+1/3),
> whatever the fibres. At the pinned parameters it covers the prime bases with e = 1 and 193 ≤ b < 1783.

It was written by ONE author in fifteen minutes, on a sketch of the director's, and is being read by ONE referee.
It assembles five statements of three reports. Nobody has yet read the chain in one piece from the
definitions. That is your task. The theorem is a bound on the size of rectangles at prime bases for some
block lengths; it is not conjecture 4, which stays open whatever you find, and it is not the line's statement
(MF) (the range of s is two-sided and the constant is 1000).

## The chain, as the reports give it (verify the list itself; it may be incomplete or wrong)

- Definitions: `W3/C4-Q.md` §1 (the pinned definitions: n, B = b^s, U = b^(s+e), N = B·U, the window); (W\*), valid
  prefixes and the setting of the line in `W3/BRIEF-C4M.md` (lines 10 to 40).
- `W3/C4-M13.md` §1, §2: Lemma 1 (what "same window" gives), the divided-difference weights, Identities 1 and 2,
  Lemma Y3 and Lemma X3 (second forms).
- `W3/C4-M14.md` §1: Proposition A2 (from Lemma Y3). §3: Proposition I, Corollary I, Theorem L with the dated
  note (constant 17.3), which rest on **Theorem S2's second form** (`W3/C4-M11.md` §2).
- `W3/C4-M15.md`: Lemma PC0 (integer points near a parabola), Corollary PC, Corollary PC′, Theorem SX, Theorem
  MR, the window, Theorem M and its table (computed by the author's `W3/c4m15/thr15.c`).

**Theorem S2 has its own audit (`W3/C4-M11-AUDIT.md`: read its verdict and what it covered; you need not redo
it).** Everything else in the chain is in scope: Lemma 1, the weights, Lemma Y3 and X3 as far as they are
used, Proposition A2, Proposition I, Corollary I, Theorem L, and all of `W3/C4-M15.md`.

## What you do

1. **Lemma PC0 from scratch, by you, before you read the author's proof:** try for a quarter of an hour to
   prove a bound of the same shape for #{y in N consecutive integers : ‖ay² + βy + γ‖ < δ} by second
   differences (three solutions y₁ < y₂ < y₃ and integers n_i nearest to f(y_i): the combination with the
   weights is an integer within 2(y₃ − y₁)δ of a·(y₂ − y₁)(y₃ − y₂)(y₃ − y₁)). Then read the author's seven steps
   line by line against your own attempt.
2. **Every step of the chain, line by line.** Verdict per statement: "proved as stated", "proved after the
   repair I give", or "not proved", with the exact line and the smallest counterexample you can find. A
   verdict "proved" means you followed every step yourself. Places to look hard:
   - Lemma PC0: the sign of the integer M_i; triples of span above 1/(4δ); that a run of flat triples is one
     line and that the count n − 2 = #non-flat + Σ(ℓ − 2) is right; the block-length step (it uses a
     non-consecutive triple: first, middle, last); the slope count and exactly where 16δ√D ≤ 1 enters; the
     count of points on the lines of one slope (the ranges of t, the two intervals, "a line carrying a block
     needs an interval longer than q", the sum over lines); whether block points can be missed or counted
     on the wrong line.
   - Corollary PC: that a common column gives ‖G(y)/B‖ < 1/B with the quadratic coefficient 3d/(bB²), from
     the definition of the window, by you; the hypothesis dB ≥ 171b; the rounded constants. Corollary PC′.
   - Theorem SX: U and L; all seven caps recomputed by you, with the direction of every rounding (one
     rounding in the wrong direction is known to the director: the first cap's 36; find it and any other,
     and say whether the statement must change); the cluster argument; the use of Proposition A2 and its
     hypotheses.
   - Theorem MR: the use of Corollary I (its hypothesis, the modulus p^μ, the case of a bound below 1), of
     PC′, and every entry of lo and hi.
   - Theorem L with its dated note, and Proposition I, Corollary I: line by line (short).
   - Theorem M: do the three ranges of m cover every rectangle at a covered (p, s)? What about n = 1 or 2,
     m ≤ 11, hi < T₀, the conditions B ≥ 171p and K³ ≥ 10376·c_p, p = 2 and p = 3?
3. **Do not read the referee's report (`W3/C4-M15-REFEREE.md`) or its files, nor the author's programs,
   before your own verdicts are written down.** Afterwards compare: say where you differ.
4. **Your own programs, from the statements as YOU verified them:**
   - the thresholds: for each prime p ≤ 101 the set of s at which the three ranges cover everything with
     K = 1000 (in logarithms, with care for rounding), and the pinned prime bases with e = 1 up to 3000
     that are covered (take the pinned definition from `W3/C4-Q.md` §1 and say what you took); compare with
     the author's table entry by entry;
   - Lemma PC0 in exact rational arithmetic on random and adversarial quadratics (many collinear solutions;
     near 16δ√D = 1; large Nδ), counting solutions against the bound;
   - Corollary PC from the definition of the window at a few small sets (every pair of prefixes).
   Keep it small: at most two processes on the M4, each a few minutes. The proof is the task; the programs
   guard against a misread definition and a wrong table.
5. **Verdict on the theorem:** PROVED, PROVED AFTER REPAIR (give the repair and the corrected table), or NOT
   PROVED (the exact gap). The one sentence the public record may state, and what it must not state.

**A gap, a statement used outside its hypotheses, or a counterexample: report it first.**

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, and no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh; a call that blocks
  until a run ends is a wait). Python on ivory with `-I -B`.
- Computation runs on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only
  inside `~/claude/w3-c4m-aud3/`**, no services, every process at nice 19, at most TWO processes of yours. Copy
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
with verdicts; gaps and repairs by number; your tests (what, exhaustive or not, ranges); your table against
the author's; where you differ from the referee; a coverage statement (for each file named above: read whole,
read in part with the sections, or not read: I compare it with the session's log); your slips; what still
runs.
