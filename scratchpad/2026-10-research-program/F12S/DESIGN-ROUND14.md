# F12S, rounds 14 and 15: blueprint for the field `c12_41` (base 3·2^i + 1, i ≥ 23)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. It is NOT a Lean proof of conjecture 12, and no file of these rounds may say or suggest that it is.
A round removes one hypothesis by proving it in Lean from its written text. The package tree is the INT12 tree
(13 hypotheses, `Remaining18`); round 13 (`c12_40`) is built and audited with reservations but not yet
integrated or recorded. Nothing in this design is public.

Paths are relative to `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory.
TD is `~/projects/niceness-conjectures/contrib/lumen/three-dyadic/PROOF.md` (657 lines, 5,122 words).

## State and next step

(Current state only; rewritten at every step. Written 2026-12-24 21:33 UTC.)

- **Started.** The order is read; the folders `sketch/round14/` and `design14-work/` exist and are empty.
- **Now:** reading TD in full, then round 13's built modules (`r13-work/src/`) and its audit, to decide the
  split of the field into two rounds.
- **eventeo:** nothing of this design runs there; no hold file of this design exists yet. No Lean compile and no
  kernel run of this design before the marker `~/research/f12s-r13-audit/cmp/FULL_DONE` exists.
- **Next step:** Part 1 (the split and its reasons), then the frozen top of both rounds.
