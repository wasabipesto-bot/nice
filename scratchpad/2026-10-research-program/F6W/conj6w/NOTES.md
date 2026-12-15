# conj6w: kernel-checked witnesses for conjecture 6 (constructive form) at k = 3, 5, 6, 7, 13

Line F6W, 2026-12-15 (compiled 02:53–02:55 UTC). Package on eventeo: `~/research/leanc/conj6w/`; this directory
is its mirror (sources only; sha256 of every file checked equal on both sides).

## What is proved

`Check.lean` states, verbatim, for k = 3, 5, 6, 7, 13:

```lean
theorem witness_k : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n
```

against the pinned `Niceness.I` and `Niceness.distinctLetters` (conjectures repository
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `Basic.lean` sha256 `eca15a04…`, the same as our reference copy).
Each is proved in `src/F6W<k>.lean` as `F6W.witness_<k>` from `F6W.diverse<k>`.

**Credit.** The method (fuel-limited digits `expand`, bit-mask `tally`, `certify`) and the bridge `atPin` to the
pinned definitions are the outside contributor Lumen's (`niceness-conjectures/contrib/lumen/c6-perturb`),
imported verbatim as `src/Witness.lean` (sha256 `e43e17e3…`) and `src/AtPin.lean` (`2cb3a1c1…`), not edited;
checked in `contrib-checks/pr11/CHECK.md`.

| k | b | theorem | root | len n², n³ | D | 3b/4 | wall time (s) | `#print axioms` |
|---|---:|---|---|---|---:|---:|---:|---|
| 3 | 8 | `F6W.witness_3` | 20 (smallest root with D ≥ 6, by search) | 3, 5 | 6 | 6 | 7 | `[propext, Classical.choice, Quot.sound]` |
| 5 | 32 | `F6W.witness_5` | 2162580180 (pinned `Checks.lean`, `diverse_32`) | 13, 19 | 26 | 24 | 6 | same |
| 6 | 64 | `F6W.witness_6` | `13 * ((64^13 - 1) / 63) + 19` (family E, P = 13, t = 19, `DAN12/C6C/winners.out`) = 62365220853135632028512 | 26, 38 | 49 | 48 | 7 | same |
| 7 | 128 | `F6W.witness_7` | `7 * ((128^26 - 1) / 127) - 100` (family E, P = 7, t = −100) = 337873032631849512079005643781170528671847995442053923 | 51, 77 | 97 | 96 | 7 | same |
| 13 | 8192 | `F6W.witness_13` | `425491602 * 8192^1636 + (8192^1636 - 1) / 8191 + 24794972` = n₁₃ of `C6M/PROOF.md` §1 (H·b^E + (b^E−1)/p + τ, E = 1636) | 3277, 4915 | 6152 | 6144 | 12 | same |
| — | — | `Check.lean` (five ascriptions) | | | | | 6 | all five `[propext, Classical.choice, Quot.sound]` |

Wall times are whole `lean` runs including about 6 s of imports (eventeo at load 6 from other jobs). The
contributed files compiled in 11 s (`Witness`) and 7 s (`AtPin`), with their own axioms unchanged.

**Roots recomputed on ivory** (`F6W/work/roots.py`, `F6W/work/lean_exprs.py`, Python big integers, plain
divmod digits): every root satisfies the pinned predicate literally: n < b^((b−2)/5+1), len(n²) + len(n³) = b,
4D ≥ 3b; each Lean numeral expression evaluates (with ℕ semantics: divisions exact, no truncating subtraction)
to the stated root, and the k = 13 one equals `c6m_lib.root(params(13))`. No k was left out.

Scan of `src/F6W*.lean` and `Check.lean`: no `sorry`, `native_decide`, `#eval`, `axiom`, `implemented_by`,
`extern`. The concrete checks are `decide +kernel` through `certify` only.

## Building (eventeo)

`lakefile.toml`, `lake-manifest.json`, `lean-toolchain` copied from `~/research/pr9-11-review/` with the name
changed to `conj6w`; `.lake/packages` is a directory of links to the same targets (`~/research/leanc/conj5f/.lake/packages/*`).
Never `lake update`, never cache downloads. Modules are compiled one at a time into `build/`:

```
./build.sh Witness; ./build.sh AtPin; for m in F6W3 F6W5 F6W6 F6W7 F6W13 Check; do ./build.sh $m; done
```

(`build.sh`: `lake env` + `LEAN_PATH` extended by `build/`, `nice -n 10`, `timeout 540`; logs in `logs/<m>.log`.)
