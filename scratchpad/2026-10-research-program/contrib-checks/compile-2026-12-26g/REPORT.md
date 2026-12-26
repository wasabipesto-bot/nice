# Lean compile of six contributed files: lean-windows, pull request 186 (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: all six files compile in the assigned order with exit 0, 0 warnings, 0 errors and no `sorry`, and so do our two
check files. Every public theorem of the six files uses only propext, Classical.choice and Quot.sound, except `Edge.flip`,
which uses no axiom. The pinned check `check` (the statement of the contributed `reproduce.sh`, with the four pinned
definitions copied by our own reading) typechecks as a direct application of `oddLength`, with the same three axioms. The
rule-5 scan found nothing that executes code or weakens a proof. The hits are the files' own `#print axioms` lines and six
`by decide` that prove small numeral facts. This report judges no mathematics.**

All times are from `date -u` in the same call.

- **Wake:** eventeo was off. The wake ran 21:22:57 to 21:23:45 UTC and reported "up after 42 s".
- **Hold file:** ours, `~/research/keep-up.compile1226g`, existed from 21:23:49 to 21:25:46 UTC. No other hold file was
  present.
- **Compiles:** the six files ran 21:24:17 to 21:24:55 UTC. The two check files ran 21:25:20 to 21:25:33 UTC.
- **Power-off:** at 21:25:47 UTC `off_if_idle.sh` printed `eventeo powering off 2026-12-26T21:25:47` (exit 0). At 21:26:16
  UTC an ssh probe timed out, so the machine was down.

## Source

- **Fetch:**
  - The public working copy's `origin/main` was at `972691be`, and the folder was absent from it, so we ran
    `git fetch origin` on ivory at 21:22:38 UTC.
  - This moved `origin/main` to `b285da116a947b460bd00ba8235eae091f62e24a`, the merge commit the assignment names. It also
    added the remote branch ref `origin/contrib/lumen/lean-windows`.
  - The working tree and local branches were not touched.
- **Copy:** `git archive origin/main contrib/lumen/lean-windows` was streamed by tar into `src/` on eventeo. No file was
  edited.
- **Not run:** `reproduce.sh` was read only. `NOTES.md` was not used.

## sha256 (ivory `git show origin/main:` = eventeo `src/`)

| file | sha256 |
|---|---|
| LumenEdges.lean | 9a0dbd16cda99d5fd0d0846e4ffd71fbef24e8de0a1ad356f891012d56ba7d67 |
| LumenPacking.lean | 7793dd72b062836119a6234e32d85e11e0d36aaf32d12a1ff206e9805f24d5f6 |
| LumenRanks.lean | 8d3e7ae180e70b44576b4d570eb422e5094e79ef9ce589e07939cf03ed98248b |
| LumenScales.lean | b620b60d461a7b38ebe36e16a3867a24c7375e48db7963c131b0d698b6c82f2c |
| LumenWindows.lean | 4ad14541c45630a9447b272d1b4c7ca6cbecc02b052c95c3a5228babcfd2e93b |
| LumenLists.lean | 3bacf7a71d480f96f5cd9d4935f6ed4ce697e54018727b93388250cd2ab388a1 |
| reproduce.sh (read only) | ebf10320c88a4f7231b4d58c2cd2f449a2f092f4b0122389aa12f27a1a58110e |
| CheckLumen.lean (ours; copy in `eventeo/mine/`) | 19699138f473e66f5131ab6f31eb22be9a5a9c0b2d9f38ceb9be290911879b43 |
| PinCheck.lean (ours; stays on eventeo, not under P) | 39104c147fe97d23c8b12594fd1054438f4fcf34600d545126512f33700b6f54 |
| Z12 `Basic.lean` (our copy src-df752ab) | 7070df0c900a894f986a8e8a717a0ffb32699a2820fca4ceb0e35b98c0cf513a |
| Z12 `Statements.lean` (our copy src-df752ab) | 4cea6a1ad196012531dd6b1da1ecebf8c32a24a2228522c93d0a813f96b08646 |
| logs/LumenEdges.log | 06ca79532ddc81499b74b041cb775c35c767f965bebc31bfff06250f88696873 |
| logs/LumenPacking.log | f083a9ac9cf886e559e7711eada2aea90a128a65dd05aa8c8c2923c8f2629260 |
| logs/LumenRanks.log | 9598d8112cf7655cadb2ef59f396af82683a538df2acc1315e160a7f1286a163 |
| logs/LumenScales.log | b5f572919a679c041c6816d8f217e9bc35b72a6571e211975f5d1fbd8a13827a |
| logs/LumenWindows.log | 48fd52ca21e9f8d56ac63e540fdcd0930c996b591b6cf4d0cc15631bbc3a2978 |
| logs/LumenLists.log | 9bc9c2ba3e2e3005808c31c289a105325c4cfa4c5f02e994f826d4007be7ba6f |
| logs/CheckLumen.log | 3ac7301986bb4740a2697ba2bb99ad250d128447a6a60dab7e7d8ebffffb965b |
| logs/PinCheck.log | 49a5fa66f446a14517991fb5320dc1fc03abf1986cbd7920939e58aec5a7a0a2 |
| one.sh / wrap.py (in `eventeo/`) | be37ad5d… / f0367164… (unchanged from 12-26e) |

- **Z12 copies:** the two hashes begin `7070df0c…` and `4cea6a1a…`. These are the pinned hashes in `Z12/AUDIT-N5B.md` §B,
  which gives only these prefixes.
- **Copied under P:** the logs, `CheckLumen.lean`, `one.sh` and `wrap.py`, by tar stream into
  `contrib-checks/compile-2026-12-26g/`. sha256 is equal on both machines.

## Set-up

- **Copied files:** `~/research/compile1226g/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`
  (v4.36.0), `leanpath.txt`, `one.sh` and `wrap.py` from `~/research/compile1226f/`. `cmp` found all six identical.
- **Package links:** the `.lake/packages` links were copied with `cp -P`. They point to the same ten targets as before
  (checked with `readlink`).
- **Mathlib:** at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, the commit `reproduce.sh` requires.
- **Compile command:**
  - Each file ran in its own tool call as `one.sh <dir> <F> [mine]`, that is `flock ~/research/pr-lean.lock nice -n 10
    timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean`, with `build/` first on `LEAN_PATH`.
  - The ssh call had an outer `timeout 570`, which never fired.
  - Every call got the lock at once.
- **No builds:** no `lake update`, no cache get, no `lake build`.
- **Warning flag:** `-DwarningAsError=true` (which `reproduce.sh` passes) was not passed. `grep -ci` for warning, error and
  sorry gives 0 in all eight logs, so the result would be the same.
- **Memory:** 15 GB total, 14 GB available.

| file | exit | warnings | wall | peak RSS |
|---|---|---|---|---|
| LumenEdges.lean | 0 | 0 | 10.3 s | 1.76 GiB |
| LumenPacking.lean | 0 | 0 | 3.2 s | 1.80 GiB |
| LumenRanks.lean | 0 | 0 | 3.5 s | 1.80 GiB |
| LumenScales.lean | 0 | 0 | 2.9 s | 1.79 GiB |
| LumenWindows.lean | 0 | 0 | 2.3 s | 1.79 GiB |
| LumenLists.lean | 0 | 0 | 2.4 s | 1.79 GiB |
| CheckLumen.lean (ours) | 0 | 0 | 1.5 s | 1.75 GiB |
| PinCheck.lean (ours) | 0 | 0 | 1.5 s | 1.76 GiB |

## Scan (rule 5 of BRIEF-CHECK)

- **Coverage:** all 690 lines were read (99 + 98 + 138 + 101 + 130 + 124). They were searched for #eval, run_cmd, IO,
  unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque, and also
  for set_option, decide, notation, attribute and instance.
- **No hits for:** #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide,
  sorry, admit, axiom, opaque, set_option, attribute, instance.
- **Hits:**
  - The files' own `#print axioms` lines: `LumenWindows` lines 128–129 and `LumenLists` lines 121–123.
  - Six `by decide`, each a kernel decision of a numeral fact:
    - `LumenRanks` line 94: `0 < 9` in ℕ;
    - `LumenScales` line 9: the exponent fact `3 ≠ 0`;
    - `LumenScales` line 20: `0 ≤ 1100` in ℤ;
    - `LumenScales` line 31: `0 ≤ 2` in ℤ;
    - `LumenScales` line 37 and `LumenWindows` line 122: `(2:ℕ) ≠ 0`.
  - `local notation "P" => Point q B A L C` at `LumenPacking` line 15. This is a local abbreviation: it adds no syntax
    category and runs no code.
- **Imports:** Mathlib tactic modules, `Finset.Sort` and `Nat.Find`, plus the contributed files themselves.
- **reproduce.sh:** it has an optional `GET_CACHE=1` branch that runs `lake exe cache get`. Nothing in the script was run.
- **Declarations:**
  - 8 definitions: `Edge`, `Edge.Same`, `Point`, `Point.edge`, `rank`, `window`, `Covered`, `block`.
  - 25 public theorems.
  - 8 private theorems: `determinant`, `oneSide`, `cubeRoot`, `sizes`, `split`, `diff`, `applyPack`, `reduce`.

## Axioms

Taken from `#print axioms` in `CheckLumen.log`. The files' own logs print the same axioms for the five named theorems.

- **propext, Classical.choice, Quot.sound:**
  - `Edge.trans`, `tilt`, `lock`, `betweenEdges`, `productBound`;
  - `Point.shortEdge`, `Point.exclude`;
  - `gap`, `rankMem`, `rankGap`, `pair`, `pack`;
  - `scales`, `curvature`, `smallSpan`;
  - `pointExists`, `countY`, **`windows`**, **`rectangle`**;
  - **`extended`**, `digits`, `equalWindow`, **`lists`**, **`oddLength`**.
- **No axioms:** `Edge.flip`.
- **Private theorems:** these cannot be named from another module. Their axioms are included in those of the public
  theorems that use them.
- **`PinAudit.check`:** propext, Classical.choice, Quot.sound.

## What the five named theorems state

As printed by `#check`, in namespace `Lumen.Windows`. All variables are natural numbers.

Three definitions they use:

- `window b B x y := (x·B + y)³ / (b·B²) % B`, with floor division and remainder in ℕ.
- `Covered R m n := m⁶ ≤ 100⁶·R ∨ 11⁶·R ≤ n⁶ ∨ m ≤ 9n`.
- `block b s x y := [⌊(x·bˢ + y)³ / b^(2s+1+i)⌋ mod b for i = 0, …, s−1]`.

**`windows`**

- **Hypotheses:**
  - 2 ≤ b ≤ B, where B is any natural number, not necessarily a power of b.
  - X and Y are Finsets with every x < b·B and every y < B. There is no lower bound on x.
  - |X|⁶ ≤ 10000³·b·B³.
  - window b B x y = window b B u y for all x, u ∈ X and y ∈ Y.
- **Conclusion:** (|X|·|Y|)³ ≤ 1000³·b·B³.

**`rectangle`**

- The same as `windows`, with B = bˢ for any s ≥ 0 and the range bˢ ≤ x < b·bˢ.
- The case s = 0 is proved separately. There B = 1 and Y ⊆ {0}.

**`extended`**

- The hypotheses of `rectangle`, except that the size hypothesis is replaced by `Covered (b·(bˢ)³) |X| |Y|`.
- The conclusion is the same.

**`lists`**

- **Hypotheses:**
  - X and Y are lists without duplicates, in the ranges of `rectangle`.
  - `Covered` holds on their lengths.
  - `block b s x y = block b s u y` for all x, u ∈ X and y ∈ Y. These are the s base-b digits of (x·bˢ+y)³ at positions
    2s+1 to 3s.
- **Conclusion:** the same bound, on the lengths.

**`oddLength`**

- **Set:** L = ⌊(b+3)/5⌋ and s = ⌊L/2⌋.
- **Hypotheses:**
  - L = 2s+1.
  - X and Y have no duplicates, with b^(L−s−1) ≤ x < b^(L−s) and y < bˢ.
  - `Covered (b·(bˢ)³) |X| |Y|`.
  - For all x, u ∈ X and y ∈ Y, the digit lists [⌊(x·bˢ+y)³ / b^(L+i)⌋ mod b for i < s] are equal.
- **Conclusion:** (|X|·|Y|)³ ≤ 1000³·b·(bˢ)³.
- **Subtractions:** L−s−1 and L−s are truncated subtractions in ℕ. Under L = 2s+1 they equal s and s+1, and the proof
  uses this.

## Our pinned check (`PinCheck.lean`, on eventeo only)

- **Contents:**
  - The four definitions, copied by our reading from `Z12/src-df752ab` into namespace `PinAudit`, without docstrings:
    - `rootLen`, `dig`: `Basic.lean` lines 59 and 23;
    - `joinWindow`: `Statements.lean` lines 86–89;
    - `JoinInput`: `Statements.lean` lines 106–110.
  - The theorem `check`, word for word as in `reproduce.sh` lines 37–42.
    - **Hypotheses:**
      - 2 ≤ b;
      - `rootLen b = 2·(rootLen b/2)+1`;
      - `JoinInput b X Y`;
      - `Covered (b·(b^(rootLen b/2))³) |X| |Y|`;
      - `joinWindow b x y = joinWindow b u y` for all x, u ∈ X and y ∈ Y.
    - **Conclusion:** (|X|·|Y|)³ ≤ 1000³·b·(b^(rootLen b/2))³.
    - **Proof:** the bare term `oddLength b hb X Y hL valid range hw`.
- **Log:** the statement as above, then `'PinAudit.check' depends on axioms: [propext, Classical.choice, Quot.sound]`, then
  exit 0.
- **What it shows:**
  - With the pinned definitions substituted, the hypotheses and conclusion of `oddLength` are `JoinInput`, the
    `joinWindow` equality and the stated bound, up to definitional unfolding. The kernel accepted this.
  - Its digit positions L+i for i < s are those of `joinWindow`, the s cube digits from position rootLen b.
  - Its ranges for X and Y are those of `JoinInput`.
- **What it does not show:**
  - It uses our copies of the definitions, not the author's compiled constants `Niceness.rootLen` and so on. That they
    are the same rests on our reading and on the two file hashes.
  - It covers only odd rootLen. L = ⌊(b+3)/5⌋ is odd exactly when b mod 10 ∈ {2, 3, 4, 5, 6}.
  - It says nothing on whether the hypotheses can hold with both lists large, or whether `Covered` or the window-equality
    hypothesis is vacuous or too strong. That is for the referees.
  - It says nothing on conjecture 4: no program, no listing, no cost.
  - It says nothing on whether the bound improves on trivial counting.

## Anything unusual

- **Fetch:** the `git fetch` above was needed because the local `origin/main` was older than the merge.
- **lakefile.toml:** the copied file names every require `f12sdesign`. This came unchanged from the earlier set-ups and
  does not affect the compile, because `LEAN_PATH` comes from `leanpath.txt`.
- **Processes:** none of ours are left on ivory or on eventeo, and eventeo is off.
- **Kept on eventeo:** `~/research/compile1226g/`, including `PinCheck.lean`.
- **Report:** the harness refused the write of this report. It was returned as text and not written another way.
