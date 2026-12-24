# Brief for the referee of `W3/C4-Q.md` (conjecture 4, all-pass rectangles and separated families)

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You are an independent referee: you did not write the report and you have no stake in its being right.
You work alone; no subagents. **Your report: `W3/C4-Q-REFEREE.md`; your files: `W3/c4q-ref/`** (names fixed). Do
not edit the author's report or files, or anything else of the record.

## What is claimed

`W3/C4-Q.md` (files `W3/c4q/`) claims, with label [P]: Lemma S; the statement on separated families; Theorem P;
Proposition F (explicit families for every b = P·Q with gcd(P, Q) = 1, with the stated sizes; both of size
e^(Θ(b ln b)) for b = 3Q); Proposition PP (prime-power bases have no separated family with live entries); the
equivalence of (Q) inside one separated family with the single-entry statement (Q_S), and "(Q_S) implies a yes
to (Q)". With label [C]: the largest all-pass rectangles at b = 17 to 32 (exhaustive for complete lists; at
b = 32 partly lower bounds), the agreement with the independent-window model, the data inside separated families,
the measured single-entry rates at b = 57 to 300. It also says that three places of the refereed record no
longer hold as written (C4.4 §6.1, §5.3, §8 of `W3/C4-REFUTE.md`; Proposition Q's rate hypothesis). The
definitions (valid list, the four conditions of `JoinPasses`, the window, `commonTop`, D, E) are the record's:
`EXPERIMENTS.md` entries C4.3 and C4.4, `W3/C4-PROVE.md`, `W3/C4-REFUTE.md`, row 4 of `DAN12/README.md`.

## What you do

1. **Definitions first.** Compare the report's §1 with the record's definitions, symbol by symbol. A proof about
   a slightly different `JoinPasses` proves nothing about (Q): say exactly where they differ, if they do.
2. **Every [P] statement, step by step.** For each: "proved as stated", "proved after the repair I give", or
   "not proved", with the exact line where it fails and the smallest counterexample you can find. Attend to: the
   valuation inequalities prime by prime in the separated families (try primes with P | b to the first power
   and to higher powers, b = 2Q, b = 3Q, b squarefree with three primes); whether the sizes in Proposition F are
   sizes of VALID entries or only of residues; whether "live" in Proposition PP and in the equivalence means the
   same thing; the direction of each implication in the equivalence; the claim e^(Θ(b ln b)) with its hidden
   parameters (s, e, L as functions of b: who fixes them?).
3. **Your own program, written from the record's definitions and not from the author's code:** (a) the largest
   all-pass rectangle at the three smallest bases of the author's table, compared with the table; (b) Theorem P
   tested by enumeration inside at least one separated family at two bases: every pair, `JoinPasses` by the
   pinned definition against the reduced condition; (c) two mutation tests (a deliberately wrong variant of the
   reduced condition, a family that violates one valuation inequality) that must fail. Say what is exhaustive.
4. **The three statements about the record.** For each: is the record's sentence false as written, true but
   inapplicable to separated families, or untouched? Quote the sentence.
5. Not your task: proving (Q_S), judging the [J] extrapolation beyond saying whether it is labelled honestly.

## Rules (binding)

Those of `W3/BRIEF-C4Q.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4q-ref/` and at
most TWO processes of yours there (the author may be running up to three; read the busy count in a call of its
own before every start and do not start at five or more). In short: `TOOLS/IVORY-RULES.md` read in full; ivory
for reading and writing only; nothing under `/tmp` or `/dev/shm`, drafts included; every tool call under ten
minutes with an explicit timeout; no sleep, wait loop or polling; long jobs detached with a marker; kill only
PIDs you recorded, never `pkill` or `pgrep -f`; clock times only from `date -u`; no AI model name in any file;
"the M4" in files, never its login or a home path; nothing pushed, posted or sent; Python on ivory with `-I`.

## Hand back

One message, full sentences, under 400 words: the verdict table first (statement, verdict, one line), then
defects by number with the repair or the counterexample, your enumerations (what, exhaustive or not, agreement),
the three statements about the record, what you did not cover, your slips, what still runs and where.
