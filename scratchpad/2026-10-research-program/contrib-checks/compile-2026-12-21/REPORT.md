# Lean compiles of pull requests 157, 155 and 158 (2026-12-21)

**Recorded by the director on 2026-12-21 18:19 UTC from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

The compiles ran on eventeo between 18:11:23 and 18:17:39 UTC (`date -u` in the same calls or in the logs). The
sources are byte-identical tar-stream copies from `~/projects/niceness-conjectures/contrib/lumen/` at `40490d0`;
on ivory and on eventeo the sha256 values match those in `contrib-sha256-ivory.txt` and `eventeo-setup.txt`. No
contributed file was edited and no contributed script was run. Checked first at 18:09 UTC: `f12s-int/build` and
`leanpath.txt` intact, `lean --version` prints 4.36.0 (611c117b), 15 GB of memory, 14 available.

**Result: all 21 contributed files compile with exit 0 and no warnings; every listed theorem uses only the axioms
propext, Classical.choice and Quot.sound, or a subset of them.**

## Set-up
- Directories `~/research/compile1221-{pr157,pr158,pr155}/`, made like `f12s-int` (copies of its lakefile,
  manifest, toolchain and leanpath, the same `.lake/packages` links).
- Command per file (`eventeo/one.sh`): `LEAN_PATH=<dir>/build:$(cat leanpath.txt) flock ~/research/pr-lean.lock
  nice -n 10 timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean`; `wrap.py` reports wall time,
  peak RSS (getrusage of the children) and the exit code. `-DwarningAsError` was not passed; no log contains a
  warning, so the contributor's warnings-fatal mode would give the same result. No `lake update`, no cache get,
  no `lake build`.
- Base for pull request 157: a copy of the contents of `f12s-audit9/build` (118 `.olean` files; "build-all.sh end
  2026-12-20T18:56:26Z status 0"; CheckAll 41 of 41). None of the 21 module names compiled here was in it
  (`f12s-audit10` does contain them, so it was not used). It includes `F12S/Remaining10.olean`.
- Package for pull request 158: `leanc/conj10/.lake/packages/niceness-conjectures` at 7eb2feab, unmodified;
  `Basic.lean` has `import Mathlib` at line 13 and sha eca15a04…, the hash the contributor's `reproduce.sh`
  checks. The three-module swap of `reproduce.sh` was not used.

## Pull request 157 (base `f12s-audit9/build`)
Order: the contributor's `mixed-list/reproduce.sh`, then `four-three/reproduce.sh`; the six shared modules were
compiled once (byte-identical to their copies at 46339e4).

| file | sha256 | exit | warnings | wall | peak RSS |
|---|---|---|---|---|---|
| MixedCheck | de761e24… | 0 | 0 | 35.7 s (cold) | 6.28 GiB |
| CubeRoots | ddef9f62… | 0 | 0 | 5.1 s | 6.42 GiB |
| MixedClasses | 2d8e74eb… | 0 | 0 | 6.3 s | 6.44 GiB |
| Rotation | 0d646c77… | 0 | 0 | 5.9 s | 6.45 GiB |
| SixPairs | 4ffe2a0a… | 0 | 0 | 5.3 s | 6.43 GiB |
| Gaps | 6884a7da… | 0 | 0 | 5.5 s | 6.43 GiB |
| OddGap | 3bc2d2c1… | 0 | 0 | 5.2 s | 6.42 GiB |
| Sweep | c6f1d4d3… | 0 | 0 | 4.4 s | 6.38 GiB |
| SweepTable | a8bea3ae… | 0 | 0 | 5.5 s | 6.40 GiB |
| MixedLedger | e13c0c57… | 0 | 0 | 127.7 s | 9.15 GiB |
| MixedRow | 20bc8ff8… | 0 | 0 | 4.7 s | 6.41 GiB |
| UpperRow | 6a63df09… | 0 | 0 | 5.9 s | 6.42 GiB |
| Audit137 | d0e5f457… | 0 | 0 | 4.6 s | 6.39 GiB |
| Boundary | 1223e58e… | 0 | 0 | 6.6 s | 6.44 GiB |
| ShortStep | ad466abd… | 0 | 0 | 6.7 s | 6.45 GiB |
| OddCert | 5aba2957… | 0 | 0 | 14.1 s | 6.56 GiB |
| BoundaryGaps | 5c64fb7d… | 0 | 0 | 5.9 s | 6.45 GiB |
| FourThree | 834ac403… | 0 | 0 | 5.5 s | 6.42 GiB |
| Audit139 | 3bf0a617… | 0 | 0 | 4.4 s | 6.38 GiB |
| Check157 (the agent's own), attempt 1 | f601000a… | 1 | – | 4.2 s | 6.41 GiB |
| Check157 (the agent's own), attempt 2 | a7370616… | 0 | 0 | 4.2 s | 6.42 GiB |

The RSS figures include about 6.4 GiB of memory-mapped compiled files. Attempt 1 of the agent's own check file
failed on a missing `import SweepTable` of its own (`Unknown constant Lumen.Mixed.table`), not on a contributed
file. All 591 `decide +kernel` checks of the contributor's `MixedLedger` pass the kernel at their own limits.

Axioms (verbatim):

    'Lumen.Mixed.c12_46r' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Mixed.c12_45r' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Mixed.c12_46' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Mixed.no_long' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Mixed.finite' depends on axioms: [propext, Quot.sound]
    'Lumen.Mixed.table' depends on axioms: [propext, Quot.sound]
    'Lumen.FourThree.c12_38' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.FourThree.no_long' depends on axioms: [propext, Classical.choice, Quot.sound]
    'F12S.audit137' depends on axioms: [propext, Classical.choice, Quot.sound]
    'F12S.audit139' depends on axioms: [propext, Classical.choice, Quot.sound]

The agent's `Check157` theorems `from_r10_46r`, `from_r10_45r`, `from_r10_38` and the other theorems whose axioms
the files print (reduce, collide, affine in both namespaces, bothEnds, upper, r1n, r1p, r3n, r3p, r5n, r5p,
repeats, cover) give the same three axioms.

`Check157` imports `F12S.Remaining10`, `Audit137`, `Audit139` and `SweepTable` together with no clash. For each
`R : Remaining10` it proves `type_of% R.c12_46r` from `(audit137 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68,
R.c12_69, R.c12_63i⟩).c12_46r`, and likewise for `c12_45r` and `c12_38`: the extracted field types agree with
`Remaining10` up to definitional equality.

Scan of all 19 files for sorry, admit, axiom (other than `#print axioms`), native_decide, opaque, implemented_by,
unsafe, extern, initialize, run_cmd, #eval, IO, elab, macro, syntax: no hits. `decide +kernel` appears 591 times
in MixedLedger and 108 times in SweepTable; `set_option` only in the three generated proof files.

## Pull request 158 (Mathlib plus the pinned package)

| file | sha256 | exit | warnings | wall | peak RSS |
|---|---|---|---|---|---|
| Tree.lean | f33f4396… | 0 | 0 | 5.4 s | 6.40 GiB |
| Check158 (the agent's own) | 2960f440… | 0 | 0 | 4.2 s | 6.34 GiB |

    'Lumen.Tail.prime_tree' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Tail.prime_nice' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Tail.level_one' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Tail.grouped' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Tail.inside' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Tail.square_digit' depends on axioms: [propext]

The two final examples (lines 248 and 254) elaborate without error and are closed by `prime_tree` and
`prime_nice`. Scan: no hits.

## Pull request 155 (only its four Mathlib imports)

| file | sha256 | exit | warnings | wall | peak RSS |
|---|---|---|---|---|---|
| ListWindow.lean | e1ec1510… | 0 | 0 | 2.0 s | 1.72 GiB |
| Check155 (the agent's own) | f216aa85… | 0 | 0 | 1.3 s | 1.68 GiB |

    'Lumen.ListWindow.cube' depends on axioms: [propext]
    'Lumen.ListWindow.block' / 'read' / 'step' / 'span' depend on axioms: [propext, Classical.choice, Quot.sound]

Scan: no hits.

## Files
Under `contrib-checks/compile-2026-12-21/`: `eventeo/` (wrap.py, one.sh, chain.sh, Check157/158/155.lean),
`logs/` (every log, chain.status, chain.out), `contrib-sha256-ivory.txt`, `eventeo-setup.txt`. At 18:17:46 UTC
eventeo showed no `lean` process and no chain of the agent's. Nothing was pushed.
