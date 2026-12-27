# Brief C4AP-REF: referee of the report on all-pass rectangles (conjecture 4): you are asked to break it

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. One referee, alone. Your report:
`W3/C4-AP-REFEREE.md` (at most 200 lines); your files: `W3/c4ap-ref/`. You edit nothing else; in particular you do not
edit the author's report or files.

## What you referee

`W3/C4-AP.md` (298 lines; the author's brief was `W3/BRIEF-C4AP.md`, read it for the question and the kill criterion
(K1) to (K3)), evidence `W3/c4ap/`. It claims, in writing, marked [P]:

1. **Lemma FZ**: b^a ∣ x with 2a ≥ s+e+2 forces 0 into D(x); **Lemma 2P**: in two-part separated families a twin
   class meets the zero window in at most one suffix.
2. **Lemma TZ and Theorem TZ** (the three-part family TZ3, b = P₁P₂Q): every suffix of one twin class inside the
   zero window has the same E-list and the window 0^s, so (Q) and statement (b) reduce to (Y0) (one class mod P₁^s
   with 2s distinct nonzero labels) plus (X) (a count of prefixes with D(x) duplicate-free inside a prescribed set);
   both sides of the family have size e^(Θ(b ln b)). The author names Lemma TZ (d) ("no other forced 0 or repeat
   appears in D on TZ3") as the first thing to attack.
3. **Lemma G**: (Y0) for prime P₁ ≥ 4s (and the remark that TZ3 needs P₁ < b^(1/6), so that Lemma G does not serve
   it).
4. **Proposition SF**: every separated family has smaller side below 2.9·B^(1/3), sharp up to a factor b; the
   statement that an argument using only the window cannot go below B^(1/9); that the extremal columns of C4.13 are
   dead on valid lists; that no total-variation law can describe D(x) on the prefix progression.
5. Judgements and data, marked [J] and [C]: where the available counting methods stop short of (X) (guard width
   0.15L against L/2; prime powers; the progression; EX.18 to EX.21 govern the middle band, zero on TZ3); the model's
   thresholds (b ≈ 7.5·10³ for (Q), 4.9·10⁹ for (b)); the exhaustive data at b ≤ 30 and b ≤ 40.

Its verdict: (K1) not met, (K2) not met, (K3) met pending a repair round. Neither outcome decides conjecture 4.

## What is asked

A. **Before reading the proofs**, write `W3/c4ap-ref/FIRST.md`: from the pinned definitions
   (`Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean`, read only; `W3/C4-PROVE.md` §1;
   `W3/C4-Q.md` §3 for separated families) your own statement of what D(x), E(y), the window and `JoinPasses` are,
   and your own attempt (half a page) at Lemma FZ and at the question "can a suffix class have window 0^s and one
   common E-list". Then read the report.
B. **Each [P] statement**: re-derive it; say PROVED AS STATED, PROVED WITH GAPS FILLED (which), FALSE (a
   counterexample in exact integers), or NOT CHECKED (why). Lemma FZ and Lemma TZ (d) first. For Theorem TZ check
   the reduction in BOTH directions it is used: that (Y0) and (X) really give an all-pass rectangle on VALID lists in
   the pinned sense (ranges, residues mod b − 1, the band I, aliveness, every clause of `JoinPasses`), and that the
   stated sizes of the two sides are right.
C. **Your own program** (not the author's; do not run the author's scripts; you may read them afterwards): at the
   smallest TZ3 bases, build the rectangle of Theorem TZ explicitly, or as much of it as exists there, and test
   every pair with your own implementation of the pinned `JoinPasses`; test Lemma FZ exhaustively at small
   parameters including the boundary 2a = s+e+1 and 2a = s+e+2; test Proposition SF's bound on real separated
   families. A mutant of each tested statement must fail.
D. **The judgements**: for the claim that no method in the record reaches (X), read the place the author cites for
   the guard width (the readings `Z12/READING-MATH.md`, `Z12/N4-EXTERIOR.md`; the entries EX.18 to EX.21 in
   `EXPERIMENTS.md`) and say whether the three stops are real, and whether the author missed a method in the record
   that would serve (X) or (Y0) (for example the single-label counts SL.1 to SL.4, or the tail-law results). State
   (X) and (Y0) exactly as you would pose them to an outside mathematician: one paragraph each, self-contained.
E. **Wording you would allow in a public record** for each result, with its level, and what must not be said.
F. The author's slips on the machines (listed in its hand-back: runs that never ran, a run stopped by PID at 4.2 GB,
   scripts changed during runs, inline Python without the wrapper, missing outputs for the five largest (Y0)
   counts): say which of its [C] claims lose their evidence because of them.

## Rules

- Marks: [P] re-derived by you, [L] read, [C] computed by your program (file named; exhaustive or not), [J]
  judgement. Limits first. A section "What I did not read". Nothing here proves or refutes conjecture 4.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it first). No Lean, cargo, lake or npm on ivory; eventeo is not
  yours. Python on ivory only under `timeout 20` and only if it ends in a few seconds (this includes edits made with
  Python); anything longer on the M4 (`ssh justin@mayalaran`) inside `~/claude/c4ap-ref/` only (create it; nothing is
  written anywhere else on that machine, not even for a moment; do not read or touch `~/claude/c4ap/`), nice 19, at
  most six processes in all, after the busy count
  (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` in a call of its own; not at five or
  more). A memory cap on every run (`ulimit -v` or the script's own bound). A detached run is started once and
  looked at once, when it is due. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten
  minutes with an explicit timeout; no foreground sleep, no wait loops, no status polling. Never `pkill` or
  `pgrep -f`. An action the harness declines is not done by another route: say so in the hand-back (if it declines
  the write of your report, return the report as text).
- The public working copy `~/projects/niceness-conjectures` is read only. Contributed scripts and the outside
  package's files are read, not run.
- No model names, no absolute home paths and no login names in the report or in `W3/c4ap-ref/`. Clock times only from
  `date -u` in the same call. You start no agents.
- Hand back in at most 20 lines: the verdict per statement, the errors found (each with its counterexample or the
  failing line), the exact statements of (X) and (Y0), what you did not read, any slip.
