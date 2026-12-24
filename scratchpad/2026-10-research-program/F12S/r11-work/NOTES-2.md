# Notes of builder 2 (round 11, four builders): legs L0, L1, L16, L17, L12, L19, L24, L20, L25, L26

## State and next step

- L0 DONE 06:36 UTC. L1 DONE 06:43 UTC. Next: L16 (E1, `R11E1Ineq`).

## L1 (Z2 `xii2_lemma5_val`, `R11Z2Val`, 73 lines; check `R11CheckL1`): DONE

- Body is round 10's Z1 proof copied up to `hkB : k + k = B`; then `v₂(n) = k` by `z1_fac`. Imports only
  `R10Z1Lem5` (deviation from the leg table's "`R11Defs`, `R10Z1Lem5`": the statement needs nothing of R11Defs).
- Compile 06:39:40 UTC, exit 0, 5.7 s, 6,535 MB; check file compiled 06:43 exit 0 (olean, no error); axioms
  `'F12S.R11.xii2_lemma5_val' depends on axioms: [propext, Classical.choice, Quot.sound]`.


## L0 (`R11Defs`): DONE

- 06:34 UTC: hashes of `R11Defs.lean` checked equal on ivory (sketch) and eventeo
  (`~/research/f12s-r6/src/R11Defs.lean`) to `design11-work/sha-ivory.txt` (4063bf93…8792d). Copied to
  `r11-work/src/R11Defs.lean`. Compiled once more on eventeo: START 06:36:16, EXIT 0, wall 5.0 s, peak 6,517 MB.
