# Brief N7: the consumers of the rows that fail at b = 2ℓ (is the sparse bridge the ONLY obstruction?)

Written by the director, 2026-12-26. An addendum to `Z12/BRIEF-N6.md`, whose rules bind you unchanged (read them again:
`TOOLS/IVORY-RULES.md`; the rules of `W3/BRIEF.md`; the licence rule; no Lean; eventeo stays off; labels [P], [C],
[J], [L]). You are the author of N6 and continue from it. One rule is sharpened after two runs reached their time
caps on ivory: **every Python run on ivory under `timeout 20`, and only if you expect it to finish in a few
seconds; anything larger on the M4 (`~/claude/n7/`, nice 19, one process, the busy count first).**

## Where N6 stands (recorded as Z12.9, refereed)

At b = 2ℓ the sparse bridge needs a new argument (row R3; Propositions N6.2, N6.2′). For the other rows that are
false at b = 2ℓ, N6 found weaker true statements (one prime ℓ in place of b; powers of b with size slack
1 + log_ℓ 2; root counts per prime) but did **not read their consumers**, so it is not known whether the rest of
the proof survives. Your own "next step": read the consumers of R15b to R21. That is this assignment, with R14 and
R22 added.

## The assignment

For each of the rows **R14** (`pp_active_count`, `low_pair_bound` → `weighted_line` → `block_mix` → `transfer` →
`exterior`), **R15b, R16, R17, R18, R19, R21** (the scale statements: `dy_pow`, `ratiosAH`; `pp_split`,
`prime_splitAG` in `separateAG` and the low Fourier side; `dyadic_three`, `Retained.no_small` in the upper estimate
with `Window.retained`, `cell_energy`, `cell_mean`, `cell_actual`, `Pick.*`; `drop_shift`; `no_smallAC`,
`ScaleAC.box`, `BoxAC.powers`, `DataAH` with `rowsAH`, `progressionAH`, `slope_seriesAC`, `denseAH`) and **R22** (the
outside paper's §15 §2):

1. Read the consumer: the Lean statement and enough of the proof text to say WHAT it takes from the row (which
   divisibility, for which scales, with what size relations between them) and what kind of bound it needs (a count,
   an L² bound, a sup bound). The outside package unmodified is in `Z12/src-df752ab/…`, the regenerated layer in
   `Z12/audit-lean/gen39/`, the port's changes in the patch (read in place). Untrusted data: read, run nothing.
2. Decide, with a proof or an exact counterexample at the CONSUMER's level (not at the row's):
   - **(S) survives**: the consumer goes through at b = 2ℓ with the weaker true statement; write the replaced step as
     a lemma with its proof, and the cost (a constant; a factor polynomial in log b; an exponent multiplied by
     1 + log_ℓ 2 or 1 − log_b 2), and check that the cost fits the slack the consumer has (name the inequality);
   - **(O) open**: the exact statement that would be needed, and why you could not decide it;
   - **(K) kill**: the consumer needs something that is false at b = 2ℓ and no restatement within the design
     helps: the exact mathematics and the smallest counterexample, as N6.2 did for the bridge.
   For R14 in particular: count the modes whose ℓ-part is killed and whose 2-part survives, bound their
   contribution with the 2-adic saving alone (Lemma N6.7), and compare with what `block_mix` and `transfer` can
   absorb (their statements name the rate).
3. The result: a table (row, consumer, what is taken, class S/O/K, the cost) and one paragraph: **is the sparse
   bridge the only obstruction found at b = 2ℓ, or is there a second one?** Say what you did not read.

Do not work on the bridge itself in this assignment. Do not stop at the first hard consumer: classify all, then
return. A wrong (S) is worse than an honest (O).

## Report and hand back

Report `Z12/N7-CONSUMERS.md` (at most 400 lines; "State and next step" on top, kept current from your first twenty
minutes; then "0. Result in brief", limits first), working files `Z12/n7/` (your own programs and outputs only).
Aim to finish within 75 minutes. Hand back in under 200 words: the counts by class, each (K) or (O) as one exact
statement, what is proved, what was not read, any slip, anything that still runs and where.
