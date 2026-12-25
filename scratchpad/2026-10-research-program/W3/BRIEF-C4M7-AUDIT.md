# Brief for an independent audit of one theorem: the size bound (M) at e = 0 at every base (conjecture 4, line `W3/C4-M*.md`)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
the machine ivory. You are a new reader: you wrote none of the files named here and have no stake in their being
right. You work alone; no subagents. **Your report: `W3/C4-M7-AUDIT.md`; your files: `W3/c4m7-aud/`** (names
fixed). You edit nothing else.

## The claim

> **Theorem (claimed).** For every base b ≥ 2 and every s ≥ 1, at e = 0 (pinned parameters or virtual ones),
> every (W\*) rectangle X × Y satisfies |X||Y| < 2|Y| + 93.4·b^s.

It is the end of a chain spread over seven reports by ONE author, each read by ONE referee, most of them written
and refereed in ten to fifteen minutes each. The last link (`W3/C4-M7.md`) was written in eleven minutes. Nobody
has yet read the whole chain in one piece, from the definitions to the theorem. That is your task. The theorem
is a bound on rectangles; it is not conjecture 4, which stays open whatever you find.

## The chain, as the reports give it (verify the list itself; it may be incomplete or wrong)

- Definitions: `W3/C4-Q.md` §1 (the pinned definitions: n, B = b^s, U = b^(s+e), N = B·U, T(x, y), the window);
  (W\*) and the setting of the line in `W3/BRIEF-C4M.md` (lines 10 to 40) and in `EXPERIMENTS.md`, entry C4.7.
- `W3/C4-M.md`: the lifts H_y, Lemma LY, Corollary LY0, Lemma AF.
- `W3/C4-M2.md`: the count kub (Lemma K), NB1, the quantities D, g, V, the "shapes" (h, α, β).
- `W3/C4-M3.md`: **Proposition R** (if every triple of valid prefixes has |Y(triple)| ≤ C₀·D with C₀ ≥ 6, then
  |X||Y| < 2|Y| + 2C₀·b^s).
- `W3/C4-M4.md`: Lemma Z, Theorem Z1, the open statement (VH).
- `W3/C4-M6.md` §3: Proposition RN (written for e = 1 class shapes).
- `W3/C4-M7.md`: Lemmas A, B, C, D, Theorem RP, **Corollary E0** (kub ≤ 46.7·D at e = 0, every base).

Each report carries dated notes with repairs: a statement holds in its repaired form only.

## What you do

1. **The dependency list, made by you:** every statement the theorem rests on, with its exact hypotheses, down
   to the definitions. For each use, check that the statement is used inside the hypotheses under which it
   was proved. Places to look hard: statements proved for e = 1 class shapes and used at e = 0; shapes with
   g ≥ P against g < P (which triples does Proposition R need, and is the other case really covered: where?);
   "valid", "hard" and "very hard" triples; pinned against virtual parameters; s = 1; b = 2, 3, 4, 6; h with
   common factors with 3 or b; |X| or |Y| equal to 1 or 2; the factor 2|Y| in the bound.
2. **Every proof on the list, step by step.** Verdict per statement: "proved as stated", "proved after the
   repair I give", or "not proved", with the exact line and the smallest counterexample you can find. A verdict
   "proved" means you followed every step yourself.
3. **Do not read the referee's reports (`W3/C4-M*-REFEREE.md`) before your own verdicts are written down.**
   Afterwards compare: say where you differ, and whether the referee's reports cover each link of your list.
4. **Your own exact program, from the definitions and not from anyone's code:**
   - the theorem itself, directly: every maximal (W\*) rectangle at e = 0 by brute force from the definition of
     the window (not through kub), at small parameter sets of your choice, composite bases included (6, 10, 12,
     30 at small s): the largest (|X||Y| − 2|Y|)/b^s;
   - the link between rectangles and the count: on every triple of prefixes at some sets, |Y(triple)| against
     kub of its shape, and kub against 46.7·D;
   - Lemma C and Lemma D of `W3/C4-M7.md` on every (shape, c) in a range, in exact arithmetic: the number of
     distinct run vertices (claimed at most 3), the points per vertex (claimed at most 6r + 4).
   Keep it small: at most two processes on the M4, each set a few minutes. The proofs are the task; the
   program guards against a misread definition.
5. **Verdict on the theorem:** PROVED, PROVED AFTER REPAIR (give the repair), or NOT PROVED (the exact gap). The
   one sentence the public record may state, and what it must not state.

**A gap, a statement used outside its hypotheses, or a counterexample: report it first.**

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: read it whole. ivory is for reading and writing only: no computation there, small ones
  included, and no compiler. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout. No sleep, no wait loop, no polling (also not inside ssh). Python on ivory
  with `-I -B`.
- Computation runs on the M4: `ssh justin@mayalaran` (10 cores, clock five hours behind UTC), **write only
  inside `~/claude/w3-c4m-aud/`**, no services, every process at nice 19, at most TWO processes of yours. Before
  every start read the busy count in a call of its own,
  `ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`, and do not start at five or
  more. Long jobs are detached with a marker file; record the PID of every process you start, at the start,
  children included; stop only PIDs you recorded; never `pkill`, never `pgrep -f`. One look at a run when it is
  due.
- Clock times only from `date -u` in the same call. No AI model name in any file; "the M4" in files, never
  its login name or a home path. Nothing is pushed, posted or sent anywhere. Downloaded material is not run.
- An action the harness declines is not done by another route: say so in the hand-back.

## Hand back

One message, full sentences, under 400 words: the verdict on the theorem first; then the table of statements
with verdicts; gaps and repairs by number; your tests (what, exhaustive or not, ranges); where you differ from
the referee; a coverage statement (for each of the seven reports: read whole, read in part with the sections, or
not read: I compare it with the session's log); your slips; what still runs.
