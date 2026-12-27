# Lean compile of pull request 208, full-heads (2026-12-27)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged except for this note.*

**Result:**
- `Join.lean` and `Mass.lean` compile, unmodified, with `-DwarningAsError=true`: exit 0, 0 warnings, 0 errors, no `sorry`.
- `Join.lean` needs the module `Pinned`. We made it by hand as `extract.sh` describes, from our read-only copies of the pinned files. It also compiles with exit 0 and 0 warnings.
- Our check file `CheckG.lean` compiles with exit 0.
- Our versions are the ones named.
- All 14 public declarations (10 theorems, 4 definitions) depend only on a subset of propext, Classical.choice and Quot.sound.
- This report judges no mathematics.

All clock times below come from `date -u` in the same call.
- **Wake:** eventeo did not answer at 21:08:58 UTC. `wake-eventeo` ran once, from 21:09:08 to 21:10:04 UTC, and reported "up after 50 s".
- **Hold file:** `~/research/keep-up.compile1227g` existed from 21:10:07 to 21:11:18 UTC. No other hold file was present.
- **Compiles:** they ran from 21:10:42 to 21:11:07 UTC, with no measurable lock wait.
- **Power-off:** at 21:11:18 UTC, `off_if_idle.sh` printed "eventeo powering off" and exited 0.

## Source

- **Working copy:** `~/projects/niceness-conjectures`, branch main, at `1f81c118aa23784f922c95dafc6a61331b0b261e`, equal to `origin/main`.
  - `git status` showed no local changes, and nothing there was changed.
  - `git diff e56898f5 HEAD -- contrib/lumen/full-heads` is empty, so the folder is as merged.
- **Transfer:** the two Lean files went to `src/` on eventeo as a tar stream. sha256 is equal on both machines.
- **Not run:**
  - `extract.sh` and `reproduce.sh` were read but not run.
  - `check.py` was neither read nor run.
  - In `NOTES.md`, I read only lines 5–12, 340–400 and 445–480: the lines on versions, `extract.sh` and the Lean results.

| file | lines | sha256 |
|---|---|---|
| Join.lean | 93 | ff1d415608b1f468899bbcc9fcae011349198a401ad5db472c9575c998582ff6 |
| Mass.lean | 84 | d9d997600a7f453d79f4ca8033aa47b656d068ea9fa6fbc6d267fa19f29ab051 |
| extract.sh | 12 | e2cecaa7119d00402d5bee05551200791a249c4bd7db0c5e0d9b495c3ec32897 |
| reproduce.sh | 40 | 7b7b08fe898a175b7049878e8dafda9a4c18f3108ef9602d8f3987f850cc812a |

## The module `Pinned`

**What `extract.sh` does:**
- It changes into `F6FULL/conj6full-audit/upstream-2c578d2/NicenessConjectures/`, three levels above its own folder, that is, at the repository root.
- It prints four imports: `Mathlib.Data.Nat.Digits.Defs`, `Mathlib.Data.Nat.ModEq`, `Mathlib.Data.Finset.Range` and `Mathlib.Data.Finset.Filter`.
- Then it prints `Basic.lean` lines 15–26 and 58–85, and `Statements.lean` lines 67–95.
- Last, it prints the line `end Niceness`.

**Where its input comes from:**
- The script does not read `Statements.lean` alone. It also reads `Basic.lean`.
- Both come from the repository's vendored audit copy, not from `Z12/`.
- Our copies under the program directory, `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Basic.lean` and `Statements.lean`, are byte-identical to the files the script reads:
  - `Basic.lean`: sha256 `7070df0c900a894f986a8e8a717a0ffb32699a2820fca4ceb0e35b98c0cf513a`, 122 lines.
  - `Statements.lean`: sha256 `4cea6a1ad196012531dd6b1da1ecebf8c32a24a2228522c93d0a813f96b08646`, 270 lines.
  - The same two hashes hold for the repository's vendored copy and for the program's own `F6FULL/conj6full-audit/upstream-2c578d2/` copy.
- **What I used:** both line ranges were taken from the `Z12/src-df752ab` copies.

**What went in:**
- **Basic 15–26:** `namespace Niceness`, `len`, `dig` and `lowDigits`, with their doc comments.
- **Basic 58–85:** `rootLen`, `rootBound`, `lengthRoots`, `DigitSumOK` with its `Decidable` instance, `sieveRoots`, `I` and `A`.
- **Statements 67–95:** `commonTop`, `forcedDigits`, `joinWindow` and `JoinPasses`. The instance at lines 97–98 is not included.

**How it was made:**
- I ran the same `echo` and `sed -n` lines by hand on ivory.
- The output was streamed over ssh straight into `~/research/compile1227g/src/Pinned.lean` on eventeo. No copy exists on ivory.
- The file has 74 lines (4 + 12 + 28 + 29 + 1). Its sha256 is `fde975f2b84a3866b74faba8b02442e91f0394c5e54c92f7d868f0ae191eb436`, the same on both ends of the stream.

**A fact, not a judgement:**
- The `Niceness.*` constants that `Join.lean` uses are those of the module `Pinned`, not those of the upstream package `NicenessConjectures`.
- Their text is verbatim. They are elaborated with four narrow Mathlib imports instead of `import Mathlib`.

## Scan (rule 5)

**Coverage:**
- All 177 lines of the two files were read.
- They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance, private, decide and #print.

**Absent:** every term above except `decide`.

**Hit:** `decide` once, at Join line 26.
- It is the term `fun q => decide (q.1 = q.2)`, which restates `commonTop`'s predicate inside a `takeWhile_prefix` argument.
- It is not a tactic, and it is not native_decide.

**`Pinned` (same scan):**
- one `instance`, `Decidable (DigitSumOK …)` (Basic 74–75, verbatim);
- one `decide`, inside `commonTop` (verbatim);
- nothing else.

**Declarations:** there are no private ones. The definitions are `leftWord` and `low` (Join), and `cutoff` and `freq` (Mass).

**Imports:**
- `Join` imports `Pinned` and `Mathlib.Tactic.Ring`.
- `Mass` imports Mathlib only. One of its imports is `Mathlib.Basic.Real.Basic`, and that module exists at our revision (source and olean present).
- So the order is `Pinned` before `Join`. `Mass` is independent.

**`reproduce.sh`** (read, not run):
- It checks the Mathlib revision and the Lean version.
- It works in a `mktemp -d` folder and runs `extract.sh` into it.
- An optional `GET_CACHE=1` branch runs `lake exe cache get` for the imported Mathlib modules.
- It compiles Pinned, Join and Mass with warnings as errors.
- It writes an audit file that prints the axioms of ten theorems, then runs `check.py`. The ten theorems are:
  - from Join: `common_sub`, `dig_eq`, `forced_sub`, `family_cube`, `same_window` and `join_of_left`;
  - from Mass: `margins`, `growth`, `initial_margin` and `incidence`.

## Versions

- **Lean:** 4.36.0 is named. Ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117b…, Release)`.
- **Mathlib:** v4.36.0 at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is named. Ours is the same, read with a read-only `git rev-parse` in the linked package.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227g/` holds copies of seven files from `compile1227e/`: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`.
- `cmp` found all seven identical.
- The ten `.lake/packages` links were copied with `cp -P`. `readlink` gives the same targets.
- There was no `lake update`, no cache get, no `lake build`, and nothing was pushed.

**Command:**
- Each file went through `onew.sh`: `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- Each call ran in the foreground with an outer `timeout 590`, which never fired.
- The files ran one at a time: Pinned, Join, Mass, then our check file.

**Results** (every file: exit 0, 0 warnings):

| file | compile wall | peak RSS |
|---|---|---|
| Pinned (generated) | 9.1 s | 1.66 GiB |
| Join | 1.7 s | 1.70 GiB |
| Mass | 3.3 s | 1.80 GiB |
| CheckG (ours) | 1.5 s | 1.76 GiB |

**Log check:** `grep -i` for warning, error and sorry gives 0 in all four logs (header excluded).

## Axioms

These come from `logs/CheckG.log`. The check file imports Join and Mass. On all 14 public declarations it runs `#check` (`#print` for the four definitions) and `#print axioms`.
- **propext only:** `low`, `family_cube`.
- **propext, Classical.choice and Quot.sound:** the other twelve:
  - from Join: `leftWord`, `common_sub`, `dig_eq`, `forced_sub`, `same_window` and `join_of_left`;
  - from Mass: `cutoff`, `freq`, `margins`, `growth`, `initial_margin` and `incidence`.

## Statements

Variables are in ℕ unless marked ℝ. ℕ `/` is floor division. The namespace is `Lumen.Full`.

**Pinned definitions used** (verbatim pinned text):
- **dig:** dig(b,x,i) = ⌊x/b^i⌋ mod b.
- **lowDigits:** lowDigits(b,x,k) = [dig(b,x,0), …, dig(b,x,k−1)].
- **rootLen:** rootLen(b) = L = ⌊(b+3)/5⌋.
- **A_b:** the n < b^(⌊(b−2)/5⌋+1) with ℓ(n²)+ℓ(n³) = b and n²+n³ ≡ b(b−1)/2 (mod b−1).
- **commonTop(b,u,v,k):**
  - If u and v have equally many digits, it is the longest common prefix of their digit strings, most significant first, cut to k.
  - Otherwise it is the empty list.
- **forcedDigits(b,x,y):**
  - Let s = ⌊L/2⌋ and n = x·b^s + y.
  - The list is: the low s digits of n², then the low s digits of n³; then commonTop((xb^s)², (xb^s+b^s−1)², s); then commonTop((xb^s)³, (xb^s+b^s−1)³, s).
- **joinWindow(b,x,y):** the s digits of n³ at positions L to L+s−1.
- **JoinPasses(b,x,y)** holds when all three of these hold:
  - n ∈ A_b;
  - forcedDigits has no repeats;
  - no forced digit occurs in joinWindow.

**`leftWord`** (definition): the s leading digits of (xb^s)², then the s leading digits of (xb^s)³, most significant first.

**`low`** (definition): lowDigits(b,y²,s) followed by lowDigits(b,y³,s).

**`common_sub`:** for all b, u, v and s, commonTop(b,u,v,s) is a sublist of the s leading digits of u.

**`dig_eq`:** if a ≡ c (mod b^k) and i < k, then dig(b,a,i) = dig(b,c,i).

**`forced_sub`:**
- **Hypothesis:** ⌊rootLen(b)/2⌋ = s.
- **Conclusion:** forcedDigits(b,x,y) is a sublist of low(b,y,s) ++ leftWord(b,x,s).

**`family_cube`:**
- **Hypotheses:** b = PQ; P^(2s) divides x; Q^s divides y.
- **Conclusion:** (x·b^s + y)³ ≡ y³ (mod b^(3s)).

**`same_window`:**
- **Hypotheses:** b = PQ; rootLen(b) = 2s; P^(2s) divides x; Q^s divides y.
- **Conclusion:** joinWindow(b,x,y) = joinWindow(b,0,y).

**`join_of_left`:**
- **Hypotheses:**
  - b = PQ;
  - rootLen(b) = 2s;
  - P^(2s) divides x, and Q^s divides y;
  - x·b^s + y ∈ A_b;
  - the list low(b,y,s) ++ leftWord(b,x,s) has no repeats;
  - no entry of that list occurs in joinWindow(b,0,y).
- **Conclusion:** JoinPasses(b,x,y).

**`cutoff`** (definition, ℝ): cutoff(a) = (3/10)(1 + 1/a) + 1/100.

**`freq`** (definition, ℝ): freq(a) = 1 + a − 2a·cutoff(a).

**`margins`:**
- **Hypotheses:** a in ℝ, with 2/3 ≤ a ≤ 1.
- **Conclusion:** all of the following hold:
  - 1/2 < a·cutoff(a);
  - 1/2 < cutoff(a) < 1;
  - freq(a) = 2/5 + 19a/50;
  - 13/20 < freq(a);
  - freq(a)/a = 1 + 1/a − 2·cutoff(a).

**`growth`:**
- **Hypotheses:** a and w in ℝ; 2/3 ≤ a ≤ 1; cutoff(a) ≤ w.
- **Conclusion:** w·freq(a) − ((3/10)·freq(a) + (3/10)·freq(a)/a) > 13/2000.

**`initial_margin`:** a numerical inequality in ℝ: (19/50)·((199/200)² − (1/2)² + (199/200)³ − (1/2)³) − 2·(3/10) > 8/1000.

**`incidence`:**
- **Hypotheses:**
  - s is a finite set, and w, v map s to ℕ;
  - U, L and M are positive;
  - |s| ≤ D;
  - Σ w_i ≤ U;
  - v_i ≤ M for every i;
  - M·L ≤ Σ w_i·v_i.
- **Conclusion:** some i ∈ s has both L ≤ 2D·w_i and M·L ≤ 2U·v_i.

## Compared with the notes

- **Versions:** the notes name the same versions as ours.
- **Compile and axioms:** the notes say "Both files compiled with warnings as errors" and that "the ten axiom reports contain only subsets of `propext`, `Classical.choice` and `Quot.sound`".
  - Confirmed for those ten theorems.
  - The four definitions are also within that set.
- **What the files prove:**
  - The notes' Join list is prefix inclusion, digit agreement under congruence, the low and high sublist relation, the family cubic congruence, window equality, and the sufficient condition for `JoinPasses` given sieve membership. This matches `common_sub`, `dig_eq`, `forced_sub`, `family_cube`, `same_window` and `join_of_left`.
  - The notes' Mass list is the cutoff, frequency and margin inequalities and the integer incidence lemma. This matches `margins`, `growth`, `initial_margin` and `incidence`.
- **`extract.sh`:** the notes' description (Basic 15–26 and 58–85, Statements 67–95, verbatim, with imports and the closing of the namespace) matches the script.
- **Hypotheses the notes do not repeat in the sentences read:**
  - "Hence the window is W(y), independent of x" (§4) is `same_window`. That theorem also assumes rootLen(b) = 2s, that is, L even and s = L/2.
  - The thresholds w_K ≥ L₀/(2·2^b) and v_K ≥ ML₀/(2U) are `incidence` with D = 2^b and the number of keys at most D.
  - I do not judge whether the notes' setting meets these hypotheses.
- **Scope:** the notes say the geometric and Fourier estimates, the grid count, sieve membership on the band and the full application are written arguments. This is consistent with the Lean: `join_of_left` takes membership in A_b as a hypothesis.
- I found no discrepancy between the notes and the Lean statements.

## Files (`contrib-checks/compile-2026-12-27g/`)

- **Logs:** `logs/`, with Pinned, Join, Mass and CheckG. The Pinned log holds the file's sha256, not its text.
- **Our check file:** `eventeo/mine/CheckG.lean`, sha256 `9ff726ae956e21c2098c68a6711c3556ea2cb196869c79eda96d1a8dbe6b39df`.
- **Scripts:** `eventeo/onew.sh` and `eventeo/wrap.py`, unchanged copies. Their sha256 equals that of the copies in `compile1227g/` on eventeo.
- **`Pinned.lean`:** not here. It exists only on eventeo, in `~/research/compile1227g/src/`, which stays there.

## Unusual

- The script's input is the repository's vendored `F6FULL` copy of `Basic.lean` and `Statements.lean`, not `Statements.lean` alone. I used our byte-identical `Z12/src-df752ab` copies of both.
- The harness declined the write of this report, so it is returned as text.
- Nothing of ours is left running on ivory or on eventeo.
- eventeo was powered off by `off_if_idle.sh` at 21:11:18 UTC.
