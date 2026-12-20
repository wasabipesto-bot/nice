# Brief: design of the Lean skeleton for conjecture 12 (`F12S`)

You are a designer of a Lean 4 formalisation. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it).
First read and obey `TOOLS/IVORY-RULES.md`: nothing under `/tmp` or `/dev/shm` on ivory (your default scratch
directory is under /tmp: do not use it), no lake/cargo on ivory, every tool call under ten minutes. This job is
reading and writing only; if you want to compile a small file to test a definition, do it on eventeo
(`ssh claude@eventeo`, a new `~/research/f12s-design/` made like `~/research/contrib-check-pr104-a/lean/`: links
to the resolved packages, never `lake update`, never `lake exe cache get`; one process, `nice -n 15`; never
touch `~/research/keep-up.*`). No model name in any file. Never state a time without `date -u`.

## What exists

Conjecture 12 (the only nice root made of two constant runs of digits is 69 in base 10) is recorded as settled
in every base (`EXPERIMENTS.md` C12.72): an exact computation for b ≤ 16,000,000 (C12.44), a written proof for
b − 1 ≥ 10⁹ (C12.63), and for 16,000,000 < b − 1 < 10⁹ a chain assembled in §5 of
`~/projects/niceness-conjectures/contrib/lumen/three-residuals/NOTES.md` and read leaf by leaf in
`contrib-checks/pr104/CHECK-C.md` (read both first; then `contrib-checks/pr104/CHECK-A.md` §4 for the table
of ranges). Nothing of this assembly is in Lean. In Lean and audited: Dan Stoyell's statement `conj12` proved
for b ≥ 10^5,592,406 + 1 (`F12C/conj12c/`, with `AUDIT.md`; also `F12B/`, `F12/conj12p/`): these packages
import his statement byte-identically and show how "no nice two-run number in base b" is stated there.
Contributed Lean with the digit definitions: `contrib/lumen/two-pair/Wall.lean` (`Wall.digit`),
`contrib/lumen/three-residuals/Integral.lean`, `Small.lean`, `contrib/lumen/prime-residuals/Check.lean`
(square labels, the condition `forced`), `contrib/lumen/o8/O8.lean`. Our method for formalising in legs:
`LEANC/BRIEF-C.md`, `LEANC/BLUEPRINT.md`, `LEANC/BRIEF-AUDIT.md`, `F12C/BLUEPRINT-F12C.md`.

## What is wanted

A package `F12S/conj12s/` whose main theorem is **Dan's `conj12`, exactly as imported in `F12C`, derived from
explicit hypotheses**, each hypothesis being the precise statement of ONE recorded result, bundled as fields of
a structure (say `Inputs`), each field with a doc comment giving its record ID, its source file and its kind of
evidence (exact computation / written proof checked N times / Lean elsewhere). No `sorry`; the three standard
axioms only; no `native_decide`. The theorem's proof is the ASSEMBLY: the case analysis over bases (b ≤
16,000,000; m = b − 1 ≥ 10⁹; the gap: 5 | m or m ≡ 2 mod 4; the shapes 3P, 4P, 8P, 9P, 2^i; every other base
through units / non-units / the eleven classes / the three residual triples into the reduction C12.59), with
every range, joint and conversion of notation ((g; Q; |τ|) against (g, Q, t = |τ|/g); u = τ/g; gcd(Q, A) = 1;
d = gcd(m, x³)) checked by Lean instead of by a reader. That is its whole value: a hypothesis whose range does
not meet its neighbour, or a base that no leaf covers, must make the proof fail.

**Your job is the design, not the proof:** `F12S/DESIGN.md`, containing

1. **The definitions**, in Lean syntax: the statement of "no nice two-run number in base b" (reuse what `F12C`
   proves about; say exactly which declarations); the arithmetic predicates (unit digit; g, d; the cube
   relation Q·x³ = g·m·A + τ; the eleven classes; the three residual triples; the table of C12.68 if it is
   needed as an interface, or a justification for folding C12.67–C12.69 into one hypothesis); the base shapes;
   and the ends J(x), K(x) with "long end" (J or K ≥ ⌈m/10⌉). For J and K decide between (a) a faithful
   concrete definition from the square and cube digit sequences (`PUSH24/XII5/PROOF.md` Lemma 1,
   `PUSH24/XII16/PROOF.md` §1; reuse `Wall.digit` if it is the cube digit), and (b) an abstract predicate
   `Long : ℕ → ℕ → Prop` as a parameter of the whole development, with the concrete definition as a second
   stage. Say which you choose and why; if (b), say exactly what is lost (the hypotheses are then statements
   about an unspecified predicate) and write the concrete definition anyway as the second stage's target.
2. **Every hypothesis as a Lean statement** with its ID: C12.44 (and what "verified for b ≤ 16,000,000" must
   say for the bases below 10⁶: C12.1, C12.7, C12.9, C12.27); Proposition V (`PUSH24/XII14`); the five
   whole-base results with their exact recorded ranges (C12.16, C12.32, C12.34, C12.13, C12.37); C12.64 +
   C12.65 (no unit long end from 16,000,000); C12.66–C12.69 (non-unit long ends: the box, the table, the eleven
   or the three); C12.70 (the residual triples outside the shapes); C12.59 (the reduction, with its exact
   range and exception shapes as recorded); C12.63. Read each recorded statement in `EXPERIMENTS.md` and in the
   referees' "recordable statement" (`contrib-checks/prNN/CHECK-A.md`), not only in 104 §5. Where a recorded
   statement is itself an assembly of others (C12.59, C12.63), state it as ONE hypothesis at this level and
   list, in an appendix, the hypotheses it would split into at the next level (do not design that level).
3. **The proof plan of the assembly:** the case tree, which Mathlib facts it needs (primality case splits,
   divisibility arithmetic), where it could get stuck, and an estimate of its size in lines.
4. **The leg split** for writing it (two or three legs with disjoint files, each ending in a compiled file),
   and what the independent audit must check (above all: each hypothesis against its recorded statement, and
   the definitions against the papers).
5. **The inventory:** a table of the hypotheses with, for each, the size of its written source in words, its
   finite computations with their sizes, what of it already exists in Lean, and a first guess of what
   discharging it in Lean would take (legs, lines; whether a computation in it is beyond the kernel). This
   table is what the user will see when deciding how far to go: be sober; say "unknown" where it is.

If you find, while writing the hypotheses down, that two recorded statements do not fit together (a range
that stops short, a class list that differs, a hypothesis one result needs that the previous one does not
deliver), stop designing around it: that is the most valuable finding, report it first.

Hand back (under 300 words): where the design is; the choice for J and K and why; the number of hypotheses
and the estimated size of the assembly; any misfit between recorded statements; the leg split; what you were
unsure of.
