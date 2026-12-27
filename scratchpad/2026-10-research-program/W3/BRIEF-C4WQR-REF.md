# Brief: referee of C4WQR (`W3/C4-WQR.md`)

From the research coordinator. This brief is not public.

## The claim under check

`W3/C4-WQR.md` (247 lines, evidence `W3/c4wqr/`) was written by one author in thirteen minutes. It answers the brief
`W3/BRIEF-C4WQR.md` (read it: it has the background and the kill criterion). It says, on conjecture 4's proving side:

1. the queries that the proof of Theorem K (`W3/C4-PROVE.md` §3.4) really issues define a restricted statement WQ\*,
   in a per-query form and an amortised form, and the proof needs only the amortised form;
2. the gadgets of the contributed barrier (C4.24) do not embed (Lemma G: every gadget prefix and suffix is dead), a
   pointwise reduction from Orthogonal Vectors to the restricted query is a reduction to the pinned join itself
   (Lemma T), and a padding and counting obstacle holds for the amortised and large-array forms (Lemmas P, S);
3. **Proposition A: the amortised WQ\* is equivalent to the pinned bound on dense inputs (M ≥ b²·4^b)**, so Theorem K
   in the form its proof needs is a restatement, not a reduction;
4. a smaller kernel sits in between: SMK_≥, the pinned bound on range-free single-mask inputs with both sides at
   least (b·2^b)^(1−2δ) (Lemma N, Lemma B, Lemma U, Theorem K\*, Lemma T′), with the chain
   conjecture 4 ⇒ SMK_≥ ⇒ Theorem K's conclusion on every valid input ⇒ the pinned bound on dense inputs;
5. side facts by computation: no dense input exists at b < 1,048,752; for b ≥ 1,048,937 every nonempty alive one-key
   set is a class of a dense input.

If this stands, the public open list's first item is reworded (the window query is replaced by SMK_≥) and Theorem K
is recorded as circular in its amortised form. A report written this fast is to be broken, not confirmed: a
confirmed error is worth more than a confirmation. Nothing is recorded before your report is in.

## What is asked

Verdict per statement: CONFIRMED, CONFIRMED AFTER REPAIR (give the repair), NOT CONFIRMED (why), or WRONG. Errors first.

1. **WQ\* and the reading of Theorem K's proof** (§1): are the queries listed exactly those of the proof; does the
   proof use the per-query bounds only through one sum; is the padding claim right (what exactly is padded, is the
   padded input valid, do the padding suffixes only add queries)?
2. **Proposition A**, both directions, every cost term and exponent. In the direction from the dense bound: is every
   answer really tagged by its query within the cost, and is the constant uniform in the input? In the other
   direction: is anything used beyond what the amortised statement gives?
3. **Lemma G** from the gadget definitions (the contributed notes
   `~/projects/niceness-conjectures/contrib/lumen/query-barrier/NOTES.md`, read only; scripts there are read, not
   run), and by your own program at the smallest dimensions. **Lemmas T, P, S, T′**: derive each; for P and S every
   inequality with its constant; say exactly which reductions they cover and which they do not (pointwise only?).
4. **§4**: the definitions of SM, SMK and SMK_≥; Lemma N; Lemma B (range removal); Lemma U (unbalanced chunking);
   **Theorem K\***: the decomposition into class pairs, the number of pairs, the cost of the small pairs, the exponent
   arithmetic at the threshold (b·2^b)^(1−2δ), the case δ near 1/2. Rebuild the decomposition with your own program
   at small bases and compare with a brute-force join (the author did ten bases up to 20).
5. **Is SMK_≥ really smaller?** The author says it is not known whether the dense bound implies SMK_≥. Try to prove
   that implication (for example by padding a single-mask input to a dense one without changing its output by more
   than the bound allows), and try to prove that it fails. If the implication holds, the kernel is circular too:
   say so. Also: is SMK_≥ vacuous or trivial at any range of b (do single-mask inputs of that size exist; how large
   can a one-key alive class be)?
6. **The side facts** (the two thresholds near 1,048,752): recompute with your own program; say what "dense input"
   and "valid" mean in the computation and whether the scan's upper tail argument (b above 4·10⁶) is right.
7. **The wording you would allow in a public record**, in three sentences: what is proved, what is conditional on the
   Orthogonal Vectors conjecture, what is judgement.

Deliver `W3/C4-WQR-REFEREE.md` (at most 200 lines), evidence in `W3/c4wqr-ref/`. Do not edit `W3/C4-WQR.md` or
`W3/c4wqr/`; errors go into your report.

## Rules

- Marks [P] derived here, [L] read (name the place), [C] computed (name the file; exhaustive or not), [J] judgement.
  Limits first; "what I read, what I did not"; slips. Nothing here is a proof or a refutation of conjecture 4.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it first). No Lean, cargo, lake or npm on ivory; eventeo is off and is
  not woken. Python on ivory only under `timeout 20` and only if it ends in a few seconds (this includes edits made
  with Python); anything longer on the M4 (`ssh justin@mayalaran`) inside `~/claude` only, nice 19, at most six
  processes in all, after the busy count
  (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` in a call of its own; not at five or
  more). Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten minutes with an explicit
  timeout; no foreground sleep, no wait loops, no status polling. Never `pkill` or `pgrep -f`. An action the harness
  declines is not done by another route: say so in the hand-back.
- The public working copy `~/projects/niceness-conjectures` is read only: no git command that changes it, no fetch.
- No model names, no absolute home paths and no login names in the report (it may be published). Clock times only
  from `date -u` in the same call. You start no agents. Keep your report file current from early on.
- Hand back in at most 25 lines: errors first, the verdict per statement, your finding on item 5, the wording you
  would allow, what you did not read, any slip.
