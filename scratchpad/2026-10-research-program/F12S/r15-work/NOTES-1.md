# Round 15, builder 1: notes

Part of the Lean package `conj12s`: a Lean check of the assembly of a written proof from named hypotheses,
not a Lean proof of conjecture 12. Hold file on eventeo: `~/research/keep-up.f12s-r15-b1` (created 00:51 UTC).
No background processes launched (compiles are foreground ssh calls through `compile.sh`; no PID file).

## R2 `R15R2Half`: DONE

`src/R15R2Half.lean`, 66 lines (wc -l), compile 8.1 s wall (EXIT 0, 00:51:56 to 00:52:04 UTC), sha256
`8f11ca53b9589022…` equal on ivory and eventeo. No set_option, no added import. Model `R12R2Half.refl_half` with
`m = 24·2^j`, `L ↦ 3L`; round 12's `r2_size`, `r2_centre`, `r2_label` reused. (Written 00:52:10 UTC.)
