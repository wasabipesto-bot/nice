# conj6w2: kernel-checked witnesses for conjecture 6 (constructive form) at k = 11, 14, 15

Line F6W2, 2026-12-15 (compiled 04:54–04:56 UTC). Package on eventeo: `~/research/leanc/conj6w2/`; this directory
is its mirror (sources only; sha256 of every file checked equal on both sides, `../work/eventeo.sha256`).

## What is proved

`Check.lean` states, verbatim, for k = 11, 14, 15:

```lean
theorem witness_k : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n
```

against the pinned `Niceness.I` and `Niceness.distinctLetters` (same pinned dependency as `F6W/conj6w`). Each is
proved in `src/F6W<k>.lean` as `F6W.witness_<k>` from `F6W.diverse<k>` by `certify … <;> decide +kernel`, exactly
as in `conj6w`.

**Credit.** The method (`expand`, `tally`, `certify`) and the bridge `atPin` are the outside contributor Lumen's
(`niceness-conjectures/contrib/lumen/c6-perturb`), imported verbatim as `src/Witness.lean` (sha256 `e43e17e3…`)
and `src/AtPin.lean` (`2cb3a1c1…`), copied from `F6W/conj6w/src/`, not edited.

**Roots.** Each root is a single hexadecimal literal `0x…` (the line of `C6T/witness_k<k>.txt`, lower-cased),
written by `../work/gen.py`, which re-reads the literal from the generated file and checks it equals the root.
A single literal parsed, elaborated and was kernel-checked without trouble; no split into parts was needed.

| k | b | theorem | root | hex digits | len n², n³ | D | 3b/4 | wall (s) | peak RSS (MiB) | `#print axioms` |
|---|---:|---|---|---:|---|---:|---:|---:|---:|---|
| 11 | 2048 | `F6W.witness_11` | `C6T/witness_k11.txt` | 1,126 | 819, 1229 | 1,580 | 1,536 | 9 | 6,609 | `[propext, Classical.choice, Quot.sound]` |
| 14 | 16384 | `F6W.witness_14` | `C6T/witness_k14.txt` | 11,469 | 6554, 9830 | 12,486 | 12,288 | 18 | 7,211 | same |
| 15 | 32768 | `F6W.witness_15` | `C6T/witness_k15.txt` | 24,576 | 13107, 19661 | 24,913 | 24,576 | 32 | 8,274 | same |
| — | — | `Check.lean` (three ascriptions) | | | | | | 8 | 6,545 | all three `[propext, Classical.choice, Quot.sound]` |

`F6W.diverse<k>` likewise each `[propext, Classical.choice, Quot.sound]`. Wall times are whole `lean` runs including
the imports; eventeo was at load ≈ 9 from other jobs. Peak RSS counts the mmapped Mathlib oleans (6.2 GB on disk;
`AtPin` alone peaks at 6,589 MiB), so the kernel check itself added about 0, 0.6 and 1.7 GB at k = 11, 14, 15.
The contributed files compiled in 9 s (`Witness`) and 8 s (`AtPin`), axioms unchanged. No log contains `error`,
`sorry` or a warning.

**Roots recomputed on ivory** (`../work/check_roots.py`, Python big integers; digits by bit slicing since b = 2^k,
cross-checked against plain divmod at k = 11): each root satisfies n < b^((b−2)/5+1), len(n²) + len(n³) = b, and has
the stated D with 4D ≥ 3b. The fuel values `j`, `k` given to `certify` are these lengths.

Keyword scan of `src/F6W1*.lean` and `Check.lean`: no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
`implemented_by`, `extern`, `opaque`, `#eval`, `run_cmd`, `ofReduceBool`.

## Building (eventeo)

`lakefile.toml`, `lake-manifest.json`, `lean-toolchain` are `conj6w`'s with the package name changed to `conj6w2`
(in the lakefile and the manifest's root `name` field; nothing else). `.lake/packages` is a directory of ten links
with the same targets as `~/research/leanc/conj6w/.lake/packages`. Never `lake update`, never cache downloads.

```
./build.sh Witness; ./build.sh AtPin; for m in F6W11 F6W14 F6W15 Check; do ./build.sh $m; done
```

**Deviation from the brief (memory cap).** `ulimit -v 12000000` was tried first and does not work for these modules:
with it `lean` could not create its threads, and with `-j1` any module importing `NicenessConjectures.Basic` failed
with "failed to read file …Mathlib/…olean" (the address-space cap counts the mmapped Mathlib oleans and Lean's
reservations). `build.sh` therefore caps real memory instead, with a systemd user scope
(`MemoryMax=12G`, `MemorySwapMax=0`), plus `nice -n 10` and `timeout 540`; logs in `logs/<m>.log` on eventeo.
