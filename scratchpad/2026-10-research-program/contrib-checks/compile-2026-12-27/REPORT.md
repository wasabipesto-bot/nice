# Lean compile of `contrib/lumen/flat-columns/Flat.lean` (2026-12-27)

*Recorded by the research coordinator at 01:39 UTC from the compile agent's returned text, word for word: the harness
declined the agent's own write of this file. The logs, the check file and the scripts in this folder were written
by the agent itself.*

**Result:**
- `Flat.lean`, unmodified, compiles against our Mathlib with `-DwarningAsError=true`. It gives exit 0, 0 warnings, 0 errors and no `sorry`.
- Our versions are the ones the contribution names (Lean 4.36.0, Mathlib `fc4f59e5…`).
- By our own check file, `shift` depends on propext only. The other seven theorems depend on propext, Classical.choice and Quot.sound.
- The rule-5 scan found nothing that executes code or weakens a proof.
- The eight theorems are an algebraic identity, two divisibility facts and five real inequalities. None of them mentions digits, base-b cubes or any conjecture.
- This report judges no mathematics.

All clock times below come from `date -u` in the same call as the event.
- **Wake:** 01:35:32 to 01:36:20 UTC ("up after 41 s").
- **Hold file:** `~/research/keep-up.compile1227` existed from 01:36:24 to 01:37:17 UTC. No other hold file was present.
- **Compile of `Flat.lean`:** 01:36:43 to 01:36:53 UTC.
- **Compile of our check file:** 01:36:59 to 01:37:01 UTC. Both compiles got the lock at once.
- **Power-off:** at 01:37:17 UTC, `off_if_idle.sh` printed `eventeo powering off 2026-12-27T01:37:17` (exit 0). At 01:37:19 UTC an ssh probe timed out.

## Source
- **Read:** with `git show origin/main:contrib/lumen/flat-columns/Flat.lean`, at `origin/main` `4fd3b64ab18b7a79b6560b3b7267eb74e013133c`. No fetch was done and nothing in that copy was changed.
- **Copy:** streamed by ssh into `src/Flat.lean` on eventeo.
- **Size and hash:** 151 lines, sha256 `56d5cfc54b30d1b60b99a05cdb23af19ed1b961d6f15e2521869ff6c2e2b9662`. The hash is the same on both machines.
- **Other contributed files:** `reproduce.sh` was read and not run. `check.py` was neither read nor run.

## Scan (rule 5)
- **Coverage:** all 151 lines were read. They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque. They were also searched for set_option, notation, attribute, instance and decide.
- **Hits:** only two kinds.
  - The file's own `#print axioms` lines, 143–150.
  - Six `by decide` on ℕ numeral facts: line 89 (`24≠0`), lines 93, 118 and 123 (`6≠0`), line 104 (`22≤24`) and line 137 (`3≠0`).
- **Absent:** no set_option, no macro or notation, no instance or attribute.
- **Declarations:** no definitions. Eight public theorems, nothing private.
- **Imports:** `Mathlib.Basic.Real.Basic`, `Mathlib.Tactic.Linarith`, `.Ring`, `.Positivity` and `.LinearCombination`. The first name looks unusual, but its olean exists in this Mathlib.
- **`reproduce.sh`:** it has an optional `GET_CACHE=1` branch that runs `lake exe cache get`. It was not run.

## Versions
- **Lean:** ours is `Lean (version 4.36.0, …, commit 611c117b…, Release)`. The contribution names 4.36.0.
- **Mathlib:** ours is at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, read with `git rev-parse HEAD` in the linked package. This is the commit the contribution names.

## Set-up
- **Directory:** `~/research/compile1227/`.
- **Copied files:** `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh` and `wrap.py`, from `compile1226g`. `cmp` found all six identical. `PinCheck.lean` was not copied.
- **Package links:** the `.lake/packages` links were copied with `cp -P`. They point to the same ten targets.
- **No builds:** no lake update, no cache get, no lake build. Nothing was pushed.
- **Compile command:** our `onew.sh`, which is `one.sh` plus the warning flag:
  `flock ~/research/pr-lean.lock nice -n 10 timeout 900 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean <src>/<F>.lean`
  - `build/` was first on `LEAN_PATH`.
  - The ssh call had an outer `timeout 570`, which never fired.
- **Results:**
  - `Flat.lean`: exit 0, 0 warnings, 10.6 s wall, peak RSS 1.78 GiB.
  - `CheckFlat.lean` (ours): exit 0, 0 warnings, 1.5 s wall, peak RSS 1.74 GiB.
- **Log check:** a `grep` for warning, error and sorry gives 0 in both logs (the header line, which names the flag, excluded). Because the run with the flag passed, no run without it was needed.

## Axioms
Our `CheckFlat.lean` imports only `Flat`. It runs `#check` and `#print axioms` on all eight theorems, and the file's own log prints the same axioms.
- **propext only:** `shift`.
- **propext, Classical.choice, Quot.sound:** `uniqueStep`, `divisor`, `grid`, `localTriple`, `powers`, `secondCost`, `assemble`.

## What the theorems state
The statements involve only ℤ and ℝ, with no ℕ subtraction or division. 21/10, 23/5 and 23/10 are real numbers.

1. **`shift`** (in ℤ, with B := bS): ((x+jB)B+y)³ − (xB+y)³ = B²·3jy(2xB+y) + bB³(3jx²S + 3j²S(xB+y) + j³b²S³). There are no hypotheses.
2. **`uniqueStep`** (in ℤ):
   - **Hypotheses:** 0<b, b²≤B, z≠0, |z|<b, 0<j<b, 0<k<b, B ∣ cj−z and B ∣ ck−z.
   - **Conclusion:** j=k.
3. **`divisor`** (in ℤ):
   - **Hypotheses:** 3jy(2rB+y) = z+kbB, g ∣ 6jy and g ∣ b.
   - **Conclusion:** g ∣ 2z.
4. **`grid`** (in ℝ):
   - **Hypotheses:** B, U, K > 0, B ≤ KU, MU ≤ bB and n(BMU) ≤ (B+2KU)(MU+B).
   - **Conclusion:** nM ≤ M+(2b+3)K.
   - **Note:** there is no sign hypothesis on n, M or b.
5. **`localTriple`** (in ℝ):
   - **Hypotheses:** a, c, D, M, G, Q > 0, a+c ≤ (21/10)h, 2 500 000·D ≤ Z, G ≤ 3M and h²ZM = Q.
   - **Conclusion:** a·c·(2D)·G < Q.
6. **`powers`** (in ℝ):
   - **Hypotheses:** b ≥ 210, u, w, T, C > 0, w⁸=u, w²⁴=b, v²⁶ ≤ u, T ≤ 130w, T ≤ 550v, and (C=1 or 1 250 000·C ≤ T²).
   - **Conclusion:** 80C⁹T⁴ ≤ 130⁴b and C⁹T⁸ ≤ 130⁸u.
   - **Note:** the docstring's reading u = b^(1/3), w = b^(1/24), v = b^(1/80) is not assumed. Only the relations listed are.
7. **`secondCost`** (in ℝ):
   - **Hypotheses:** b ≥ 210, u > 0, the two conclusions of `powers`, x⁶b³ ≤ (23/5)⁶·16·C⁹T⁴ and y⁶·u·2500² ≤ (23/5)⁶·4·C⁹T⁸.
   - **Conclusion:** x+y ≤ 298.
8. **`assemble`** (in ℝ):
   - **Hypotheses:** M > 0, a³ ≤ (23/10)³(21/10)·2 500 000, x+y ≤ 298, μ ≤ 17, μ ≤ 2M, Cμ ≤ 2M, JμM ≤ μM+Cμ, f ≤ 100 and nμM ≤ (a+x+y+f+6Jμ)M + 18(C+1)μ.
   - **Conclusion:** nμ ≤ 984.

**What this does not show:**
- The file defines nothing about digits, windows or columns.
- It states nothing about niceness or any conjecture.
- Whether the written argument of issue 187 meets these hypotheses, and whether these are the steps it needs, is for the referees.

## Files in this folder
- **Logs:** `logs/Flat.log` (`9c0849a9…`) and `logs/CheckFlat.log` (`88f8c521…`).
- **Our check file:** `eventeo/mine/CheckFlat.lean` (`f8b39b14…`).
- **Scripts:**
  - `eventeo/onew.sh` (`75ae2276…`);
  - `eventeo/one.sh` (`be37ad5d…`), unchanged and not used;
  - `eventeo/wrap.py` (`f0367164…`), unchanged.
- **Transfer:** copied by tar stream. sha256 is equal on both machines. No binaries were copied.

## Anything unusual
- Nothing of ours is left running on ivory or on eventeo.
- `~/research/compile1227/` stays on eventeo, with its `build/` oleans.
