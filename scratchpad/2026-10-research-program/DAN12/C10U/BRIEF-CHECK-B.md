# Brief: cold check of the unified proof, half B

You are a referee with a computer. Work alone: spawn no subagents. **You may read exactly one mathematical file:**
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10U/PROOF.md`. It claims to be
self-contained. **Do not open any other file under `DAN12/` or anywhere in the scratchpad** (no earlier proofs,
no notes, no sketches, no briefs other than this one, no check scripts, no outputs): the point of your reading is
whether the document stands on its own. A step that you cannot verify from the document plus the classical
facts listed in its appendix is a **gap**, even if you believe it is true.

You may write scratch programs and their outputs ONLY in
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10U/checkB/` (create it), with the
file-editing tool, never with shell redirection or heredocs. Do not write a report file: your final message is
the report. Python only (`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**,
exact integers or Fractions where a claim is exact). Touch no git repository, contact no website, never kill a
process. **If the harness declines a tool call, stop that step and say so in your report; do not do the same
thing by another tool.**

## What the document claims

Theorem A: an inverse theorem for the top coefficient of an exponential sum with a polynomial phase, with
explicit exponents, for every degree. Theorem B: a local limit theorem for the sum of the base-b digits of P(n),
n in an interval, P an integer polynomial of degree d ≥ 2, b any integer base above an explicit threshold.
Theorem C: the same for all 0 ≤ n < m in a fixed base, with explicit errors that tend to 0.

## What to do

**Your half: the probabilistic part and the assembly.** The exact inversion of the model; the lemma on sums of uniform digits (the local central limit bound with its explicit error, for every integer base in the range) and every estimate inside its proof; the edge average; the proof of Theorem B: the residue law, part (i), part (ii) with every number of its computation, part (iii) with the lower bound for the main term; the lemma on m₀(P); the proof of Theorem C including the chain of bounds for w ≥ b and the limit; the numbers stated (B₀(d), D, W_low). Read the comparison proposition's statement (you may take it as proved) and check that it is used with exactly its hypotheses. Then check the assembly: does Theorem C follow from Theorem B, and Theorem B from the lemmas, with every hypothesis discharged?

For every lemma in your half:
1. Read the statement, and before reading the proof decide whether you believe it and how you would prove it.
2. Read the proof line by line. Each inequality: is it stated in the form used; does it hold at the extreme
   points of its range (least base, least and greatest values of the parameters); is each rounded constant
   rounded in the safe direction (recompute it two digits further); is each derivative right, on exactly the
   range claimed.
3. Each use of an earlier lemma: are its hypotheses stated at the point of use, and do they hold there.
4. Each use of a classical fact: is it in the appendix, stated precisely, and is it actually classical.
5. Is anything referred to that is not in the document ("as before", "by the usual argument", an undefined
   symbol, a constant that appears from nowhere)?

Experiments of your own: the exact law U_N by convolution against the Gaussian form with the stated error at several (b, N); the edge-average inequality on random instances; the exact inversion identity at toy size; the constants of part (ii) recomputed two digits further; B₀(d) for d = 2, 3, 4 in high precision; the range conditions of Theorem C on a grid of extreme parameters; the lemma on m₀(P) exhaustively for small coefficients.

## Report (your final message, at most 450 words)

Verdict first: "no error and no gap found in my half", or the list. Then, in this order: **errors** (a false
statement or a step that fails), each with its line and whether and how it is repairable; **gaps** (true as far
as you can tell, but not proved in the document), each with its line and what is missing; **slips** (wrong
constants, unsafe roundings, mis-stated ranges, undefined symbols, typos that change meaning), each with the
repair; what you could not check. Do not pad and do not summarise the document.
