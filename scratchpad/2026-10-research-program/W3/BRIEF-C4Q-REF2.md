# Brief for a SECOND referee of `W3/C4-QC.md` and `W3/C4-QE.md` (conjecture 4, separated families: the proved statements of the third and fourth reports)

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You are an independent referee: you wrote none of these reports and have no stake in their being right. You
work alone; no subagents. **Your report: `W3/C4-QCE-REFEREE-2.md`; your files: `W3/c4qce-ref2/`** (names fixed).
Do not edit the authors' reports or files, the first referee's reports, or anything else of the record.

## Why a second reading

The line has four reports by one author. The first referee checked reports 1 and 2 at length, but spent about
three minutes on each of reports 3 and 4 (measured from the session's log). Their proved statements are on the
public record as "refereed once". This reading is the slow one: **take the time each proof needs; there is no
deadline.** A complete check of fewer statements is worth more than a quick pass over all of them; say exactly
what you did not reach.

## What is claimed with label [P] (check these, and only these)

- **`W3/C4-QC.md`:** the bookkeeping (s ∈ [(b − 6)/10, (b + 3)/10], fixed by b; d ≤ (b + 3)/5; in family G the
  top-down design leaves (2s + e)·log_b P + O(1) levels undesigned; the statement for the cube list, which the
  first referee says is asserted and not derived); **Lemma A** (over all children of a node the newly final entry
  takes at most ⌊W/b^p⌋ + 2 consecutive values); **Lemma L** (the idealised line count); **Corollary L′** (for the
  idealised one-step law only).
- **`W3/C4-QE.md`:** the exact parameters (s and e fixed by b; e ≤ 1; a prefix has exactly s + e digits, a suffix
  at most s); **Lemma T0** (every rectangle on which Lemma S holds for all pairs lies in some separated family),
  in the form WITH v_p(3), for nonzero entries inside the valid ranges; **Proposition T** (α + γ ≥ (s + 2e/3)·v −
  2t/3 at every prime p, v = v_p(b), t = v_p(3)) and its two consequences (Mx·My ≥ b^(s + 2e/3)·3^(−2/3);
  |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3) unless one side has at most one entry).

Each report carries a dated director's note at the head of its "State and next step" section with the first
referee's corrections: read the statements WITH those corrections. Definitions and the lemmas they rest on:
`W3/C4-Q.md` (§1 definitions; Lemma S; the separated families and the family conditions with the factor 3;
Theorem P; Proposition F) and `W3/C4-QS.md` (Proposition G, Lemma Z, Corollary GZ, Lemma R2), both refereed and
repaired; the record's definitions are in `EXPERIMENTS.md` entries C4.3, C4.4, C4.5 and row 4 of `DAN12/README.md`.

## What you do

1. **Form your own verdict first.** Do NOT open `W3/C4-QC-REFEREE.md`, `W3/C4-QE-REFEREE.md` or the folders
   `W3/c4qc-ref/`, `W3/c4qe-ref/` until you have written your verdict on every statement into your report. Then
   read them and add one section "Against the first referee": where you agree, where you differ, and who is right.
2. **Every statement, step by step.** For each: "proved as stated (with the director's note)", "proved after the
   repair I give", or "not proved", with the exact line where the proof fails and the smallest counterexample you
   can find. Check that each statement means what the record says it means: the quantifiers (which of b, s, e, L,
   P, Q, the node, the level are fixed and by whom), the rounding, and every O(1): name an explicit constant or
   say that none follows from the proof. Attend to: p = 3 (t = 1) and p = 2; v_p(b) = 1 and ≥ 2; e = 0 and e = 1;
   the smallest s; lists with one entry; zero entries; entries at the ends of the valid ranges; in Lemma A the
   carries at the boundary of the window W and children at the two ends of the digit range; in Proposition T the
   step from the valuation inequality to the product bounds (where does 3^(−2/3) come from; is the factor 4
   enough when Mx or My exceeds the range).
3. **Your own programs, written from the definitions and not from the author's or the first referee's code:**
   exhaustive tests of Lemma A, Lemma L, Lemma T0 and Proposition T at small parameters, chosen to hit the cases
   of item 2, and for each a mutation test (a deliberately wrong variant: the bound of Lemma A with + 1 instead
   of + 2; Proposition T without the −2t/3; T0 without v_p(3)) that must fail. Say what is exhaustive and over
   which ranges.
4. Not your task: the conditional verdict on Proposition E and its two [J] assumptions, the model counts, the
   statement (K), the walks and searches, proving anything new.

## Rules (binding)

Those of `W3/BRIEF-C4Q.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4qce-ref2/` and at
most TWO processes of yours there (read the busy count in a call of its own before every start and do not start
at five or more). In short: `TOOLS/IVORY-RULES.md` read in full; ivory for reading and writing only (a test that
takes more than a few seconds runs on the M4); nothing under `/tmp` or `/dev/shm`, drafts included (your default
scratch directory is under /tmp: do not use it); every tool call under ten minutes with an explicit timeout; no
sleep, wait loop or polling; long jobs detached with a marker; kill only PIDs you recorded, never `pkill` or
`pgrep -f`; clock times only from `date -u` in the same call, never typed; no AI model name in any file; "the
M4" in files, never its login or a home path; nothing pushed, posted or sent; Python on ivory with `-I`.

## Hand back

One message, full sentences, under 400 words: the verdict table first (statement, verdict, one line), then
defects by number with the repair or the counterexample, your tests (what, exhaustive or not, the mutation
tests), where you differ from the first referee, what you did not cover, your slips, what still runs and where.
