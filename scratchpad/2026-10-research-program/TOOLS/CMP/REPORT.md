# A second kernel for our Lean proofs: replay with lean4export and nanoda (2026-12-21)

**Recorded by the director on 2026-12-21 06:37 UTC from the replay agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement. Times are from `date -u` on eventeo;
the work ran 05:24–06:36 UTC. Helper scripts: `TOOLS/CMP/` (`export.sh`, `check.sh`, `measure.py`,
`ndjson_summary.py`, `lp.sh`, `run-*.sh`, `xcheck-exporter.sh`, `judge/`). Outputs and logs: eventeo,
`~/research/cmp/out` (3.4 GB).

## Result

The independent checker accepted every theorem that was replayed, and each run listed exactly the axioms
`propext`, `Classical.choice`, `Quot.sound`. Each export holds the theorem's whole dependency closure, Mathlib
included.

| package | theorem | nanoda time | peak memory |
|---|---|---|---|
| `F12S/conj12s` | `F12S.conj12_of_remaining10` (`Remaining10 → conj12`; 23 fields: a derivation from hypotheses, not a proof of conjecture 12) | 79 s | 291 MiB |
| `LEANC/weyl-top` | Theorem A | 14 s | 186 MiB |
| `LEANC/digitsum-crude` | the crude-constants theorem | 29 s | 326 MiB |
| `LEANC/digitsum-exact` | the two corollaries of `Headline.lean` | 45 s | 416 MiB |
| `LEANC/digitsum-exact` | all of the package | 42 s | 527 MiB |
| `LEAN610` | `conj10` | 26 s | not recorded |
| `LEAN610` | `conj6` (existence) | 25 s | not recorded |
| `F5` | `conj5` | 24 s | not recorded |
| `F5B` | conjecture 5, lower threshold | 27 s | not recorded |
| `LEAN7` | `conj7` | 14 s | not recorded |
| `F12` | `conj12p` | 19 s | 218–242 MiB (range for the three) |
| `F12B` | `conj12b` | 22 s | as above |
| `F12C` | `conj12c` | 23 s | as above |

**Not replayed:** the full `Conj6Full.conj6constructive`. Its compiled files are 52.6 GB (the literal roots for
k = 21 … 27) and cannot be exported and loaded in 15 GiB. Its reduction theorem `conj6constructive_of_small29`
(the reduction to k = 3 … 28, which includes the general argument for k ≥ 29) was replayed instead and accepted.

**Differs from our records:** nothing.

## Tools

| tool | commit | build |
|---|---|---|
| leanprover/lean4export | `cd26dd8cde59abdaac66874e05bbfd4131d8452b` (2026-12-19; format 3.1.0) | `lake +leanprover/lean4:v4.36.0 build` in a new clone under the lock. Source read first: 1,069 lines of Lean, no processes, no network |
| ammkrn/nanoda_lib | `7aa17cf6d5aca6a298db935f5a317076db2d1e25` (0.4.33) | `cargo build --release --locked -j 2` at nice 19, rustc 1.100. Source read first: 8,807 lines of Rust, no `build.rs`, no processes or network |
| leanprover/comparator | `865edc14486c3388e9225daa971da8e157488c3e` | cloned and read, not built |

Both READMEs say the projects were merged into Lean core at v4.35.

**nanoda settings:** 2 threads; permitted axioms exactly the three (any other axiom is a hard error); the Nat and
String kernel extensions on; it prints the axioms it admitted.

**Export method:** restricted exports (`lean4export MOD -- CONST`), which write the constant and its transitive
closure. Each took 15–52 s; peak memory about 6.5 GiB, mostly the memory-mapped Mathlib files.

| export | size | declarations |
|---|---|---|
| f12s | 228 MB | 32,433 |
| weyltop | 160 MB | 28,453 |
| crude | 296 MB | 44,990 |
| headline | 415 MB | 57,062 |
| exact | 417 MB | 57,162 |
| conj10 | 279 MB | 44,253 |
| conj6 | 278 MB | 43,928 |
| conj6p (the reduction theorem) | 146 MB | 18,637 |
| conj5 | 195 MB | 26,496 |
| f5b | 195 MB | 26,494 |
| conj7 | 161 MB | 28,871 |
| conj12p | 193 MB | 31,622 |
| conj12b | 203 MB | 31,961 |
| conj12c | 203 MB | 31,982 |

Before exporting, the `.lean` sources on eventeo were compared by sha256 with the mirrors on ivory: identical,
apart from 5 extra `logs/*.lean` files in conj6's mirror.

## The statements

- `dan-all` is an export of `Niceness.conj5/6/6constructive/7/10/12` from `NicenessConjectures.Statements`
  (rev 7eb2feab, clean). `ndjson_summary.py` hashes every declaration structurally and compares the shared ones.
- Package `F12S`: 1,158 of 1,158 shared declarations identical. The other conjecture packages: 13,912–16,657
  shared declarations each, 0 differences.
- The main theorems' types are `Niceness.conjN`, or the target statements in the packages' `Check.lean`.
- **The digit-sum headline:** the statement nanoda printed matches the written one in
  `digitsum-exact/README.md`: `cen = w(b−1)/2`; `sig2 = w(b²−1)/12`; `RP` counts the residues x < b − 1 with
  P(x) ≡ s; `U` = #{f : Fin w → Fin b with sum s}/b^w; the hypothesis is b ≥ B0(d) as a real number. The value
  of B0 was not re-derived.

## `decide +kernel`

The 56 such proofs of the conjecture 12 package reduce to `of_decide_eq_true (Eq.refl true)`, so they need no
axiom; nanoda's own reducer evaluates them in about 2.5 s (`Lumen.Seven.all_valid`, 44 proofs: 2.2 s on one
thread, against 0.2 s for its definitions alone; `Lumen.Dyadic.ledger`, 12 proofs: 0.3 s).

**Negative control:** one literal of a `decide +kernel` certificate was changed (`Lumen/Six.lean`, 2224507 →
2224509). nanoda rejected it (a `def_eq` assertion, exit 101).

## Comparator

- **The repository `leanprover/comparator` was not built.** It needs `landrun`, which was not among the three
  approved tools and is not installed, and it runs `lake build` on the solution, which risks building Mathlib.
  Root is not required (Landlock is enabled on the 6.12 kernel); it recommends a `systemd-run` wrapper.
- **Instead the toolchain's own `lake comparator` was run on exports only**, so nothing was built: with
  `--challenge-from-export` and `--solution-from-export`, in the throwaway project `~/research/cmp/judge`,
  sandboxed by bwrap 0.12 (which works unprivileged). The challenge is `judge/Challenge.lean`: the nine
  statements of the conjecture packages with `sorry`. The exports also had to carry the kernel's built-in
  constants (`judge/extra-targets.txt`); without them it failed with "Const not found 'String.mk'". All nine
  were accepted, 60–114 s each.
- The agent's own note: `lake comparator` was not one of the three tools named in its brief; it builds nothing
  and ran under the lock; if it is considered out of scope, that part is to be disregarded and the nanoda
  results stand on their own.

**Exporter cross-check:** the bundled `leanexport` and the built lean4export, both run on `f12s-audit9`, give
byte-identical output, and both are byte-identical to the export made from `f12s-int`.

## Notes

- Another job (the integration round INT10) deleted `~/research/f12s-int/build` at 06:05 and began rebuilding
  it. The export of the conjecture 12 package was made at 05:28, before that, and is byte-identical to an export
  from `f12s-audit9`.
- The agent's own slip: one export was launched twice by mistake and both runs ended at once.
- Nothing was left running on eventeo or ivory.
