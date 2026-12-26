# Brief for an independent audit of one chain: the two-column bound at every base (Theorem S2″), one class modulo M at bases with at most two prime factors (Corollary I″) and, from them, the size bound with constant 1000 at such bases for every block length above an explicit threshold (Theorem M″) (conjecture 4, e = 1, `W3/C4-M17.md`)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
the machine ivory. You are a new reader: you wrote none of the files named here and have no stake in their being
right. You work alone; no subagents. **Your report: `W3/C4-M17-AUDIT.md`; your files: `W3/c4m17-aud/`** (names
fixed). You edit nothing else.

## The claim

> **Theorem M″ (claimed).** Let b ≥ 2 have at most two distinct prime factors, b ≤ 10⁸, e = 1, s ≥ 2 and
> B = b^s ≥ 36.95^14·b^(19/3) (36.95^14 ≤ 8.9·10²¹). Then every (W\*) rectangle X × Y with |Y| ≥ 2 satisfies
> |X||Y| ≤ 1000·b^(s+1/3). In particular this holds at the pinned parameters for every base b ≥ 168 with e = 1
> and at most two distinct prime factors.

It was written by ONE author in about forty minutes, on a sketch of the director's (a graph lemma included),
and a referee is reading it beside you. The same statement at PRIME bases (Theorem M′ of `W3/C4-M16.md`) was
refereed and audited yesterday and stands. What is new is every place where the base is composite. It is a
bound on the size of rectangles; it is not conjecture 4, which stays open whatever you find.

## The chain, as the reports give it (verify the list itself; it may be incomplete or wrong)

- Definitions: `W3/C4-Q.md` §1 (the pinned definitions: n, B = b^s, the window, L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋,
  e = L − 2s); (W\*) and valid prefixes in `W3/BRIEF-C4M.md` (lines 10 to 40).
- **New in this leg, to be audited in full:** `W3/C4-M17.md`, every section: Theorem S2″; Corollary I″ with the
  graph lemma; Theorems L″ and MR″; Theorem M″; the pinned bases; the statements about three prime factors.
- **The prime-base chain it adapts** (audited: `W3/C4-M15-AUDIT.md`, PROVED AFTER REPAIR; `W3/C4-M16-AUDIT.md`,
  PROVED): `W3/C4-M16.md` (Theorem S2′, Proposition I′, Corollary I′, Theorems L′, MR′, M′), `W3/C4-M15.md` with
  its dated notes (Lemma PC0, Corollaries PC and PC′, Theorems SX and MR), `W3/C4-M14.md` §3 (Proposition I,
  Corollary I, Theorem L, Lemma X3 as used), `W3/C4-M13.md` (Lemma 1), `W3/C4-M11.md` §2 (Lemma G). Those proofs
  were audited AT PRIME BASES. **Your main task is the transfer: for every one of them that this leg uses at
  a composite base, reread the proof and find every use of the prime base** (a valuation of B, "p ∤", a
  field or a unit argument, a count of residues, a prime-power modulus, a bound such as |X| ≤ 30B): base-free
  as written, base-free after the change the leg gives (is the change proved?), or not.

## What you do

1. **Before you read the author's proofs, by you:** (i) the two-column bound at a general base: for
   f(x) = α₂x² + α₁x with α₂ = 3δ/(bB), derive from the definition of the window that ‖f(x) − θ₀‖ < 1/B on X,
   reduce α₂ = a₀/q in lowest terms and write q exactly in terms of δ, b, B (try b = 6, s = 2, δ = 32 and
   δ = 18), and prove Σ_{h≤H} √gcd(h, q) ≤ H·Π_{p | q}(1 + p^(−1/2)); (ii) the combinatorial step: if gcd(3δ, bB) ≥ G
   for every difference δ of two elements of a set Y ⊂ [0, B) and b has exactly two prime factors, what
   modulus M can you prove all of Y to be constant modulo, and how large; what happens with three prime
   factors. A quarter of an hour; then read the author's sections line by line against your attempt.
2. **Every step of the new chain, line by line.** Verdict per statement: "proved as stated", "proved after
   the repair I give", or "not proved", with the exact line and the smallest counterexample you can find.
   Places to look hard:
   - §1: is gcd(3δ, bB) = θ_b·gcd_b(δ) for every 0 < δ < B at a composite base ("no cap ever binds")? Which q
     does each later statement use, and which does each test use?
   - Corollary I″: the graph lemma and its use; least valuations at or above the exponent of p in bB; the
     modulus M (a divisor of B? of bB? of a power of b?) and its lower bound; c″_b ≤ 1657; the threshold.
   - Theorems L″ and MR″: what the lattice counts and the parabola lemma need of the modulus M and of b.
   - Theorem M″: each inequality recomputed by you; that the ranges of |X| cover every rectangle with
     |Y| ≥ 2; where b ≤ 10⁸ enters and what is proved in the top range at a composite base; b = 4, 6, 8, 9, 12;
     |X| small; |Y| = 2.
   - The pinned bases: the inequality at the pinned s for EVERY b ≥ 168 with e = 1 and at most two prime
     factors (b ≤ 10⁸ included in the sentence?), and the list up to 3000.
   - Three prime factors: the proof of the weaker statement; the example at (30, 2).
3. **Do not read the referee's report (`W3/C4-M17-REFEREE.md`) or its files, nor the author's programs, before
   your own verdicts are written down.** Afterwards compare, if the report exists: say where you differ.
4. **Your own programs, from the statements as YOU verified them:** S2″ against exact counts from the
   definition of the window at every pair of columns of a few small composite sets (b = 6, 10, 12, 15 and a
   prime power), with the exact q; closed rectangles at one or two sets with two prime factors against
   Corollary I″ where its hypothesis holds (say plainly if it never does in reach); a scan of the exact
   conditions of Theorem M″ at the pinned parameters for composite b ≤ 3000 with at most two prime factors,
   compared with the author's table. Keep it small: at most two processes on the M4, each a few minutes.
   The proof is the task.
5. **Verdict on the theorem:** PROVED, PROVED AFTER REPAIR (give the repair and the corrected statement), or
   NOT PROVED (the exact gap). The one sentence the public record may state, and what it must not state.

**A gap, a statement used outside its hypotheses, or a counterexample: report it first.**

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, and no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh; a call that blocks
  until a run ends is a wait), and no passing of time with clock readings or idle commands: if a run is not
  due, write, or hand back with the marker and the due time. Python on ivory with `-I -B`, for file handling
  only.
- Computation runs on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only
  inside `~/claude/w3-c4m-aud5/`**, no services, every process at nice 19, at most TWO processes of yours. Seven
  other readers share the machine today. Copy nothing to the M4 except your own programs. Before every start
  read the busy count in a call of its own,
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
