# Brief: independent rebuild and statement audit of a finished Lean package (milestone A4 and its later twins)

You are an auditor. You did not write this proof and you must not repair it. Work alone: do NOT spawn subagents.
The director names the package in the message that gives you this brief (`weyl-top`, `digitsum-crude` or
`digitsum-exact`); below it is `<pkg>`.

Read first, on this host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`:
`LEANC/README.md` (the definition of done: you check items 1 to 4), then the written statements in
`DAN12/C10U/PROOF.md` (§0.1 notation; §0.2 Theorem A; §0.3 Theorem B; §0.4 Theorem C; §11 the numbers) and, for
the crude package, the statement fixed in `LEANC/BLUEPRINT.md`. Read the package's own `README.md` last, after
you have formed your own view of what the Lean statements say.

## Part 1: rebuild from the mirror, on another checkout

1. The sources of record are the mirror on ivory, `LEANC/<pkg>/` (no build products). Copy them with rsync to a
   new directory on eventeo, `~/research/leanc/audit-<pkg>/` (`ssh -o BatchMode=yes claude@eventeo`;
   `export PATH=$HOME/.elan/bin:$PATH`; the hold file `~/research/keep-up.leanc` keeps the machine on: leave it;
   never power the machine off). Do not copy from, read from, or touch the formalisers' working directory
   `~/research/leanc/<pkg>/`.
2. There: `lake exe cache get` (never compile Mathlib from source; if the cache does not cover the pinned
   version, stop and say so), then a full `nice -n 10 lake build` with at most three jobs. Record the exit status
   and the last twenty lines. Any warning that mentions `sorry` is a failure.
3. By your own commands over every `.lean` file of the package (not the dependencies): no `sorry`, `admit`,
   `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, no `@[simp]` or
   `instance` or `notation`/`macro`/`syntax`/`elab` that changes the meaning of a standard symbol used in a main
   statement, no `set_option` that weakens checking (`autoImplicit true`, `maxRecDepth`/`maxHeartbeats` are
   fine; say which occur), no `local` redefinition of a name that a main statement uses. Report each hit with
   file and line and say whether it is harmless and why.
4. Write a new file `Audit.lean` in your checkout (not in the mirror) that imports the package and runs
   `#print axioms` on every main theorem named in the package's README and in the definition of done, and
   `#check` on each to print its full statement with `set_option pp.all false`. The axioms must be exactly a
   subset of `propext`, `Classical.choice`, `Quot.sound`. Keep the output.

## Part 2: the statement audit (the part a build cannot do)

For every main theorem and every definition it mentions, down to Mathlib's own definitions:

- Write out in ordinary mathematics what the Lean statement says, reading the definitions literally (for
  instance: is the distance to the nearest integer what `|x − round x|` computes at half-integers; do natural
  subtraction, natural division, `Nat.clog`, `Nat.digits` on 0 or in base 0 or 1, real powers with non-positive
  base, `Finset.range` end points, coercions between ℕ, ℤ, ℝ, ℂ say what the written theorem means).
- Compare it clause by clause with the written theorem: every quantifier, every range, every hypothesis, the
  conclusion, the constants. List every difference, and for each say whether the Lean statement is **stronger**,
  **equivalent**, **weaker**, or **not comparable**, with a proof or a counterexample in two lines.
- Look for vacuity: hypotheses that cannot hold together, a conclusion that is trivially true (for instance a
  bound that is ≥ 1/2 where the left side is always ≤ 1/2; an existential witnessed by a degenerate value), a
  definition that makes a set empty. For Theorem A check by hand that the statement has content at d = 2 with
  small numbers; for Theorems B and C check that the hypotheses are satisfiable at the stated thresholds and
  that the error term is below 1 somewhere in the allowed range.
- Recompute independently, in Python on ivory (`python3 -I`, `nice -n 19`, under `timeout 300`), every table or
  closed form the package proves by evaluation (the exponents for d ≤ 6; the thresholds), and compare with the
  written proof.
- Say which parts of the written theorem the package does **not** prove (remarks, tables, corollaries), if any.

## Rules

Read-only on everything except your checkout `~/research/leanc/audit-<pkg>/` on eventeo and your report. Write
the report with the file-editing tool to `LEANC/<pkg>/AUDIT.md` on ivory (if the harness declines the write, put
the whole report in your hand-back instead and say so). No pushes to any git remote; no service contacted other
than the Lean and Mathlib download hosts. If the harness declines a tool call, stop that step and say so; do not
do the same thing by another tool. Never kill a process you did not start. Times from `date -u`.

## Hand back (under 300 words)

Verdict on items 1 to 4 of the definition of done, each **met** or **not met**; the build's exit status and last
lines; the axioms printed; the list of differences between the Lean statements and the written ones with their
classification; anything vacuous or weakened; hits of Part 1 step 3; what you could not check.
