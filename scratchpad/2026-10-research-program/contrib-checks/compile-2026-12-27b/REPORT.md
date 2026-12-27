# Lean compile of pull requests 190 (grid-repair) and 192 (one-digit), 2026-12-27

*Recorded by the research coordinator at 03:33 UTC on 2026-12-27 from the compile agent's returned text, word for
word below this note: the harness declined the agent's own write of this file. The logs, the check file and the
scripts in this folder were written by the agent.*

**Result:**
- All eleven contributed files compile, unmodified, with `-DwarningAsError=true`. Each gives exit 0, 0 warnings, 0 errors and no `sorry`.
  - **Order:** the five `lean-windows` files first; then `GridLine`, `GridSizes`, `GridPack`, `GridRepair`, `GridColumns`; then `One`.
- Our check file also compiles (exit 0).
- **Versions:** ours are the ones named: Lean 4.36.0 and Mathlib `fc4f59e5…`.
- **Axioms:** every public theorem of the six new files depends on exactly propext, Classical.choice and Quot.sound.
- **Scan:** the rule-5 scan found nothing that executes code or weakens a proof.
- This report judges no mathematics.

All clock times are from `date -u` in the same call.
- **Wake:** 03:28:55 to 03:29:51 UTC ("up after 50 s").
- **Hold file:** `~/research/keep-up.compile1227b` existed from 03:29:58 to 03:31:13 UTC. No other hold file existed.
- **Compiles:**
  - the ten-file chain ran 03:30:09 to 03:30:45 UTC;
  - `One` and our check file ran 03:30:54 to 03:30:58 UTC;
  - every compile got the lock at once.
- **Power-off:**
  - at 03:31:13 UTC `off_if_idle.sh` printed `eventeo powering off 2026-12-27T03:31:13` (exit 0);
  - at 03:31:15 UTC an ssh probe timed out.

## Source
- **Revision:** the public working copy, at `origin/main` `42bcc52b706ae6efc59ae056c97173f5d05d0605`. No fetch was made and nothing there was changed.
- **Transfer:** `git archive` of the three folders was streamed by tar to eventeo, and the eleven `.lean` files were placed in `src/`. No file was edited.
- **Not run:** `reproduce.sh` (both folders) was read, not run. `check.py` and `NOTES.md` were neither read nor run.
- **Hashes:** sha256 is equal between `git show` on ivory and `src/` on eventeo.

| file | lines | sha256 |
|---|---|---|
| GridLine.lean | 126 | 6b0f117ae965d7355287676b01776851b208cdff3d7be846a0653fbba2cc08b6 |
| GridSizes.lean | 119 | 5cbaee032d0faf58d507ac0075373f06fbbe8eea86085e941e6eeca2b023cf02 |
| GridPack.lean | 143 | 503c981dff4a08476eddf6a452dd7d418bd13e7fda1cbc3136db2f6748a22e44 |
| GridRepair.lean | 105 | 6836ee14b5a0788738df6a6a504199eb9c816ba7bb890049c49153d485ada38c |
| GridColumns.lean | 100 | 8fc641f65424a7edc85fad1a64c7d94b1130c38baca9132f8bbeda0ebaff09c1 |
| One.lean | 74 | 6390378945c076a1f903add7b036940551e6242997cfbdf5c1b16c4c597bc13a |

The five lean-windows files are identical to those in `compile-2026-12-26g/REPORT.md`:

| file | sha256 prefix |
|---|---|
| LumenEdges.lean | 9a0dbd16… |
| LumenPacking.lean | 7793dd72… |
| LumenRanks.lean | 8d3e7ae1… |
| LumenScales.lean | b620b60d… |
| LumenWindows.lean | 4ad14541… |

## Scan (rule 5), the six new files

**Coverage:**
- All 667 lines were read.
- They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance and decide.

**Hits, and nothing else:**
- The files' own `#print axioms` lines: GridLine 125, GridRepair 53 and 104, GridColumns 99, One 70–73.
- `by decide` on small ℕ numeral facts:
  - GridSizes, lines 17, 19, 33, 35, 39, 44, 46, 62 and 65;
  - GridPack, line 26 (`0<9`);
  - GridRepair, lines 62, 67 (`130^2 ≤ 625000`), 73 and 96;
  - One, lines 16, 43 and 50 (`2≠0`).

**Absent:** no set_option, macro, notation, syntax, instance or attribute.

**Imports:**
- Mathlib modules: `Data.Nat.GCD.Basic`, `Algebra.GCDMonoid.Finset`, `Basic.Real.Basic`, and `Tactic.Linarith`, `.Ring` and `.Positivity`.
- Contributed files only otherwise: LumenWindows, GridSizes, GridPack, GridLine, GridRepair.

**Declarations:**
- One definition: `Lumen.Grid.det e x y := x·e(y) − y·e(x)`.
- Public theorems:
  - in `Lumen.Grid`: gridLine, box, scales, curve, cube, progression, repair, fromT, twoDigits, columns;
  - in `Lumen.One`: smallT, dyadic, terminal, finish.
- Ten private theorems.

**`reproduce.sh` (both):** each has an optional `GET_CACHE=1` branch that runs `lake exe cache get`. Neither was run.

## Versions
- **Lean:** 4.36.0 named; ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117b…, Release)`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` named; ours is the same, read with a read-only `git rev-parse HEAD`.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227b/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py` from `compile1227/`. `cmp` found them identical.
- The `.lake/packages` links were copied with `cp -P`. All ten point to the same targets.
- No `lake update`, no cache get, no `lake build`, and nothing was pushed.

**Command:**
- The command is `flock ~/research/pr-lean.lock nice -n 10 timeout 900 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean <src>/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- Each call had an outer `timeout 120`, which never fired.
- The order was that of `reproduce.sh`.

**Results** (every file: exit 0, 0 warnings):

| file | wall | peak RSS |
|---|---|---|
| LumenEdges | 9.8 s | 1.76 GiB |
| LumenPacking | 3.1 s | 1.81 GiB |
| LumenRanks | 3.5 s | 1.80 GiB |
| LumenScales | 3.0 s | 1.79 GiB |
| LumenWindows | 2.3 s | 1.79 GiB |
| GridLine | 2.1 s | 1.79 GiB |
| GridSizes | 3.6 s | 1.81 GiB |
| GridPack | 3.5 s | 1.81 GiB |
| GridRepair | 2.6 s | 1.78 GiB |
| GridColumns | 2.4 s | 1.78 GiB |
| One | 2.5 s | 1.79 GiB |
| CheckGrid (ours) | 1.4 s | 1.77 GiB |

**Log check:** `grep` for warning, error and sorry gives 0 in every log (header line excluded). Because the runs with the flag passed, no run without it was needed.

## Axioms
Our `CheckGrid.lean` imports only `GridColumns` and `One`.
- **propext, Classical.choice, Quot.sound:** every one of the 14 public theorems:
  - Grid: gridLine, box, scales, curve, cube, progression, repair, fromT, twoDigits, columns;
  - One: smallT, dyadic, terminal, finish.
- The files' own `#print axioms` lines print the same.
- Private theorems cannot be named from outside their module. Their axioms are included in those of the public theorems that use them.

## `Lumen.Grid.columns`

**Variables:** all are natural numbers except E : ℕ → ℤ.

**Definition used:** `window b B x y = ⌊(xB+y)³/(bB²)⌋ mod B`, with floor division and remainder in ℕ. Here B = b².

**Hypotheses:**
1. b ≥ 130⁸.
2. Every x ∈ X has x < b³. There is no lower bound on x.
3. Every y ∈ Y has y₀ ≤ y < b².
4. window b b² x y = window b b² u y for all x, u ∈ X and y ∈ Y.
5. For every y ∈ Y, |3Δ(y−y₀) − b³E(y)| ≤ bK, in ℤ. The subtraction y−y₀ is in ℕ and is exact by hypothesis 3.
6. 0 < ΔG, where G = gcd(b³, gcd over y ∈ Y of 3(y−y₀)) and M = G/gcd(G,3). The division in M is exact.
7. ΔG < b³.
8. K > 0.
9. 625000·K·b³·M ≤ |X|².
10. |X|²⁴ ≤ 130²⁴b³⁷M¹².
11. |X|³ ≤ 17³b⁷.

**Conclusion:** (|X|·|Y|)³ ≤ 1000³·b⁷.

**Route:**
- The proof goes through `twoDigits` and `repair`.
- It uses S = {(y−y₀)/M}, Q = b³/M, A = 3Δ and e(i) = E(y₀+Mi).
- Hypotheses 6 and 7 give the point with nonzero error that `gridLine` needs.

## The four theorems of `One.lean`
All variables are real, except j : ℕ and f : ℕ → ℝ.

**`smallT`**
- **Hypotheses:** m > 0, b > 0, T > 0, m³ ≤ 500³b⁴ and mT² ≤ 4b².
- **Conclusion:** m²T ≤ 1000²b³.

**`dyadic`**
- **Hypotheses:** f(0) ≤ a, and f(i+1) ≤ f(i) + r + e/8ⁱ + c/2ⁱ for every i < j.
- **No sign hypotheses:** a, e, r and c may have any sign.
- **Conclusion:** f(j) + (8/7)e/8ʲ + 2c/2ʲ ≤ a + jr + (8/7)e + 2c.

**`terminal`**
- **Hypotheses:** m > 0, n ≥ 1, T > 0, b ≥ 1, T ≤ b, m²T ≤ 1000²b³, 10000³b⁴ < (mn)³, D ≥ 0 and Dn² ≤ 6400T².
- **Conclusion:** (Dn)³ ≤ 640³b⁵ and D³n² ≤ 640³b⁵.

**`finish`**
- **Hypotheses:** b, m, n > 0, Z³m = bT, m²T ≤ 1000²b³ and n ≤ n/5 + 40n/100 + 39Z. The divisions are real.
- **Conclusion:** (mn)³ ≤ 10000³b⁴.

None of the four mentions digits, windows, bases or a conjecture. The file says its analytic and counting inputs are stated in NOTES.md, and they are not formalised.

## What this does not show
- Whether the hypotheses of `columns` (especially 5 and 9–11) follow from the argument of issue 189 / C4.29, or can hold with both sets large.
- Anything direct about conjecture 4.
- Whether the inequalities of `One.lean` are the steps that the argument of issue 191 needs.

## Files in this folder
- **Logs:** `logs/`, twelve logs.
- **Our check file:** `eventeo/mine/CheckGrid.lean` (`22e90fd9…`).
- **Scripts:** `eventeo/onew.sh` (`75ae2276…`) and `eventeo/wrap.py` (`f0367164…`), both unchanged.
- **Transfer:** copied by tar stream. sha256 is equal on both machines. No binaries were copied.

## Anything unusual

**Version check:** one check, run from the home directory, failed with "no default toolchain configured".
- Under `set -e` it ended that set-up ssh call after the copies.
- Re-run inside `compile1227b`, it gave the versions above.
- It had no effect on the compiles.

**Temporary file:** a hash listing was written briefly into `contrib-checks/` on ivory. It was removed in the same call.

**Processes:** nothing of ours is left running on ivory or on eventeo, and eventeo is off.

**Kept on eventeo:** `~/research/compile1227b/`.
