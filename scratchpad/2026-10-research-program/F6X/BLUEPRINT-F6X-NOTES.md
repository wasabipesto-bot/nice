# BLUEPRINT-F6X notes (designer's log; newest state first)

## Where I am

- 2026-12-15 03:24 UTC: **kill tests done** (`F6X/f6x_check.py` -> `F6X/f6x_check.out`). Route chosen: **A** =
  conj6a unchanged + two new digit families on F6A's own rows (`T00`: third 0, rows = 0 mod 4, phase strictly
  between `bT1hi` and `bS0lo`; `T23`: third 2, rows = 3 mod 4, phase strictly between `bS1hi + p` and
  `lowT1 1 + p`) + exact per-k evaluation by the kernel. Exact sizes: 0.75508 b (29), 0.78140 (30), 0.79255 (31),
  0.75604 (33), 0.78132 (34), 0.79501 (35): all six above 3b/4. No new digit theory (F6A's `dig_T0`, `dig_T2`
  hold on every row of `rowsC`). Next: scratch package on eventeo (`~/research/leanc/scratch-6x/`), statements,
  kernel feasibility of the per-k evaluation, then the blueprint.
- Nothing of mine is running anywhere.

## Log

- 03:11 UTC start. Read C6A/PROOF.md, F6A blueprint + conj6a sources, F6R assessment.
- 03:20 UTC kill-test script written; reproduces L(29) = 409,549,527 = 0.762845 b exactly (the written lane
  bound, 523 extent pairs) and the F6A numbers 0.75062 (35), 0.73450 (34), 0.70279 (33).
  `Side k`, `Big k`, `HeadOK k` of F6A hold at all six exponents.
