# conj12b: hand-over notes (package of line F12B)

Integration repository: `~/research/leanc/conj12b/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only). Library `F12B`, nineteen modules. Authority for every definition and statement:
`F12B/BLUEPRINT-F12B.md` (Appendix C lists every statement, module by module; §9 gives the marks and the route for
each lemma; §4–§6 the paper proofs; §7 the departures from the written proof; §10 the risks; Appendix A the
pitfalls). Skeleton S0: commit `0a3173c`, every module exit 0 (2026-12-14 23:11 UTC), 132 statements, 123 with
`sorry`, 9 proved in the skeleton besides the contributor's own (`LumenChain`, `LumenLift`: no `sorry`): among them
`conj12_large`, `conj12_above`, `core` in `Main` (derived from the other statements), `force_relation` in `Freq`,
`tworun_len` in `TwoRun`, `big_of_numeral` in `Scale`.

Target (`Check.lean` ascribes it verbatim):

```lean
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

## Layout and building

- `lakefile.toml`: package `conj12b`; requires mathlib `v4.36.0`, the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`), and two finished packages by path:
  `../weyl-top` (library `WeylTop`) and `../conj12p` (library `F12`). `.lake/packages` is a directory of absolute
  links into finished packages. **Never `lake update`, never `lake exe cache get`, never build or touch
  `../weyl-top` or `../conj12p`.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 1500 lake build F12B.<Module>`
  (about 26 s per module with `sorry`, more when the machine is busy).
- All modules in order, one Lean process at a time: `./build.sh <logname>` (in a clone, edit its `cd` line first).
  `Check.lean` ascribes the final theorem to its target statement and prints the axioms:
  `lake env lean Check.lean`.
- **The numeral `10 ^ (10 ^ 9)`** occurs in `Scale` and `Main` only; nothing may evaluate it (blueprint §3,
  Appendix A.1).

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj12b c12b-r && mkdir -p c12b-r/.lake && ln -s ../../conj12b/.lake/packages c12b-r/.lake/packages
```

Hand-in: `F12B/BRIEF-LEG.md`.

## Legs and their statements (this table and the blueprint's §9 are the authority, not the launch message)

| leg | statements (every one is a `sorry` of the skeleton) | status |
|---|---|---|
| FOURIER | all 19 of `Fourier`; all 5 of `Tail` | open |
| BINS | all 9 of `Bins`; both of `Shift` | open |
| LINEAR | all 6 of `Linear`; all 3 of `Drift` | open |
| FREQ | the 4 of `Freq`: `bdig_lt`, `qsum_expand`, `bin_weyl`, `freq_lemma` | open (starts after the referee's pass) |
| BINARY-A | in `Binary`: `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist` | open (starts after the referee's pass) |
| BINARY-B | in `Binary`: `chain_fourier`, `smooth_idem`, `binary_obstruction` | open (starts after the referee's pass) |
| DIGITS | all 8 of `Junctions`; in `TwoRun`: `tworun_exp2`, `tworun_exp3`, `jz2_abs`, `jz3_abs`, `sq_dig`, `cube_dig`, `sLab_zero_phase`, `qLab_zero_phase` | open |
| XVALS | in `TwoRun`: `X2_top`, `X2_bot`, `X3_top`, `X3_bot`, `X3_mid_lo`, `X3_mid_hi`, `X3_gap_hi1`, `X3_gap_hi2`, `X3_gap_lo1`, `X3_gap_lo2`, `X3_form`; in `Blocks`: `blk_const`, `blk_free`, `blk_interval`, `blk_disjoint`, `blk_cover`, `end_hi`, `end_lo`, `mid_blocks`, `short_blocks_hi`, `short_blocks_lo` | open |
| LINFORM | in `Blocks`: `sLab_linear`, `qLab_linear`, `gcd_step`, `nice_sum`, `nice_extreme` | open |
| DECOMP | all 4 of `Decomp` | open |
| SHORT | all 4 of `Short`; the 10 of `Scale` | open (starts after the referee's pass) |
| LONG | all 7 of `Long` | open (starts after the referee's pass) |

Shared modules: `Binary` (BINARY-A, BINARY-B), `TwoRun` (DIGITS, XVALS), `Blocks` (XVALS, LINFORM): each leg
touches only its own lemmas and puts its auxiliary lemmas immediately above the lemma they serve, so that the
hand-ins merge.

## For the director

(nothing yet)

## Corrections from the referee's pass on §5.5–§6

(none yet; the referee's report is `F12B/REFEREE.md` when it exists)

## Hand-over sections

(one per runner, newest last)
