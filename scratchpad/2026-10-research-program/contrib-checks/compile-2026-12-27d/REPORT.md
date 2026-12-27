# Lean compile of pull request 202, linear-guard (2026-12-27)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged except for this note.*

**Result:**
- All five files compile, unmodified, with `-DwarningAsError=true`. Each gives exit 0, with 0 warnings, 0 errors and no `sorry`.
- Our check file `CheckD.lean` also compiles with exit 0.
- Our versions are the ones named.
- All 18 public theorems depend only on a subset of propext, Classical.choice and Quot.sound.
- This report judges no mathematics.

All clock times below come from `date -u` in the same call.

- **Wake:** not needed. eventeo answered at 15:54:09 UTC.
- **Hold file:** `~/research/keep-up.compile1227d` existed from 15:54:15 to 16:20:49 UTC. Another agent's hold file, `keep-up.n13legB3b`, was present throughout.
- **Compiles:**
  - They ran from 15:54:33 to 16:20:25 UTC.
  - Each file took about 2 s of compiling. The rest was lock wait: about 7 min each for Guard, Clearing and Components, about 4.5 min for Transfer, and none for Family or the check file.
- **Power-off:** at 16:20:50 UTC, `off_if_idle.sh` printed `eventeo stays up: keep-up file keep-up.n13legB3b;` (exit 1). eventeo is on, held by the other agent, whose `lean` was running.

## Source

- **Working copy:** `~/projects/niceness-conjectures`, branch main, equal to `origin/main` at `1fb6823ee044d8d2408061ae03475b83f5f5cbea`. `git status` showed no local changes, and nothing there was changed.
- **Transfer:** a tar stream to `src/` on eventeo. sha256 is equal on both machines.
- **Not run:** `reproduce.sh` was read, not run. `check.py` was neither read nor run. In `NOTES.md`, only the lines that name versions and Lean results were read.

| file | lines | sha256 |
|---|---|---|
| Guard.lean | 50 | 63134a56555c42e0ef0cb66b8aa756d9ef79f6ddf45ac79fac501af671fabe2a |
| Clearing.lean | 95 | 429c9250d4c0bc60a4fcb7da788897a83d0cff8efef66269723121ff2963afdf |
| Components.lean | 84 | 0cbfad0c5fa0e54e675a66e56c9994c6ebc764c5121f4396e9e15c7a51482468 |
| Transfer.lean | 63 | 5abb39d279e1ef8837d79c483ae7a3e5c1f53c6bb10dec30db4ccdc87da951d7 |
| Family.lean | 100 | ea7d6cb7501f4709a5dadb9727efe4ce43dc1ea80dba7300964d189851ed3800 |

## Scan (rule 5)

**Coverage:**
- All 392 lines were read.
- They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance, decide and #print.

**Absent:** every term above except `decide`.

**Hits:** `decide` on small numeral facts. These are checked by the kernel; none is `native_decide`.
- Guard, line 48: `40 ≠ 0`.
- Components:
  - line 17: `0 < 2` and `66*3 ≤ 200`;
  - line 19: `3 ≠ 0`;
  - line 20: `1000*(2*1152+10)^2 ≤ 2^66/4`;
  - line 24: `6*192+1 ≤ 2^192`, the base case of an induction;
  - line 40.
- Transfer, line 48: `10 ≤ 4*1152`.
- Family, lines 76 and 77: `4 ∣ 20` and `5 ∣ 20`.

**Other notes:**
- `cutoff` uses `by_contra!` and `choose`.
- Components has two private theorems, `linear_le` and `tau_mul`.

**Imports:**
- Mathlib modules.
- `Guard`, imported by Clearing and Transfer.
- `Clearing` and `Components`, imported by Family.
- Nothing else. The compile order follows these imports.

**`reproduce.sh`:**
- An optional `GET_CACHE=1` branch runs `lake exe cache get`.
- It also uses `mktemp -d` and runs `check.py`.
- Its audit prints the axioms of the same six theorems.
- It was not run.

## Versions

- **Lean:** 4.36.0 named. Ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117b…, Release)`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` named. Ours is the same, read with a read-only `git rev-parse`.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227d/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py` from `compile1227c/`. `cmp` found them identical.
- `onew.sh` was then changed in one place only, `timeout 900` to `timeout 540`, as the assignment orders.
- The ten `.lake/packages` links were copied with `cp -P` and have the same targets.
- There was no `lake update`, no cache get, no `lake build`, and nothing was pushed.

**Command:**
- `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- Each call had an outer `timeout 590`, which never fired.

**Results** (every file: exit 0, 0 warnings):

| file | compile wall | peak RSS |
|---|---|---|
| Guard | 2.1 s | 2.09 GiB |
| Clearing | 1.9 s | 2.09 GiB |
| Components | 1.9 s | 1.83 GiB |
| Transfer | 2.0 s | 2.09 GiB |
| Family | 1.9 s | 2.10 GiB |
| CheckD (ours) | 1.7 s | 2.07 GiB |

**Log check:** `grep` for warning, error and sorry gives 0 in all six logs (header excluded).

## Axioms

From `logs/CheckD.log`. The check file imports Family and Transfer, which brings in all five files. It runs `#check` and `#print axioms` on all 18 public theorems.

- **propext only:** `fortieth`.
- **propext and Quot.sound:** `start`.
- **propext, Classical.choice and Quot.sound:** all the others:
  - length, constant;
  - remaining, reduce, clear, spectrum, allCuts;
  - one, tv;
  - step, drift, weighted;
  - inputs, cutoff, multiples, progression.

## Statements

**Notation:**
- Variables are in ℕ unless marked otherwise.
- ℕ subtraction is truncated, and ℕ `/` is floor division.
- P_p = p^{v_p(b)} is the p-part of b.
- τ(n) is the number of divisors of n.

**Definitions** (namespace `Lumen.LinearGuard`):
- `guard η b = ⌊3η·⌊(b+3)/5⌋⌋`.
- `height C b = ⌊e^{Cb}⌋`.
- `Cleared b a H` holds when, for every 0 < q ≤ H and every integer r, there are j, t in ℕ and z in ℤ with:
  - j < t ≤ H;
  - gcd(j,t) = 1 and gcd(b,t) = 1;
  - r·b^a·t = (j + zt)·q.
- `loss i = 2^{4i+7}/2^{50(⌊i/6⌋−1)}` in ℝ, with the exponent subtraction in ℕ.
- `tailBound i = 1/2^{4i}`.
- `admissible b` means b mod 4 ≠ 3 and b mod 5 ≠ 1.
- `large K b` means K ≤ P_p for every prime p ∣ b.
- `grows F` means that for every K there is an N with `large K b` for all b ≥ N with F b.

**`allCuts`**
- **Hypotheses:**
  - C ≥ 0;
  - 0 < η ≤ 1/20;
  - b ≠ 0 and ηb ≥ 20;
  - w < ⌊guard/2⌋ + 1;
  - height^40 ≤ b^(guard−w);
  - for every prime p ∣ b, b ≤ P_p^40 or e^{4C/η} ≤ P_p.
- **Conclusion:** `Cleared b (guard−w) (height C b)`.
- **In ordinary terms:** at every cut w of the window, every r·b^a/q with 0 < q ≤ ⌊e^{Cb}⌋ is congruent mod 1 to a reduced j/t, where t ≤ ⌊e^{Cb}⌋ and t is coprime to b.

**`spectrum`**
- **Hypotheses:** `Cleared b a H`; 0 < q ≤ H; r in ℤ.
- **Conclusion:** r·b^a/q = j/t + z in ℝ, with j < t ≤ H, gcd(j,t) = 1 and gcd(b,t) = 1.

**`start`**
- **Hypotheses:** p is prime and p^e ≥ 2^200.
- **Conclusion:** 1000·2314² ≤ ⌊p^{⌈e/3⌉}/4⌋. Lean writes ⌈e/3⌉ as ⌊(e+2)/3⌋.
- **Note:** primality is used only for p > 0.

**`weighted`**
- **Hypotheses:**
  - s is a finite index set;
  - the weights w_n are ≥ 0 with Σw_n ≤ 2A;
  - the ρ_n are real sequences;
  - d ≥ 1152;
  - for every n with w_n > 0 and every 1152 ≤ i < d, |ρ_n(i+1) − ρ_n(i)| ≤ loss(i+1).
- **Conclusion:** |Σw_nρ_n(d) − Σw_nρ_n(1152)| ≤ 2A/1000, for every such d.

**`inputs`**
- **Hypotheses:** `grows F`; C ≥ 0; 0 < η ≤ 1/20.
- **Conclusion:** there is an N such that every b ≥ N with F b satisfies all of:
  - `large (2^200) b`;
  - `Cleared b (guard−w) (height C b)` for every w < ⌊guard/2⌋ + 1;
  - τ(b^r)^16 ≤ b^m for every m ≥ 192 and r ≤ 6m.

**`progression`**
- **Hypotheses:**
  - P is any property of bases;
  - `assembly`: for every family F of admissible bases with `grows F`, there is an N such that P b holds for all b ≥ N in F.
- **Conclusion:** there is an M > 0 such that P b holds for every positive multiple b of M.
- **Note:** the assembly is a hypothesis; it is not proved in these files.

**Supporting theorems:**
- Guard: `length`, `constant`, `fortieth`.
- Clearing: `remaining`, `reduce`, `clear`.
- Components: `one`, and `tv`, which is τ(b^r)^16 ≤ b^m when every P_p ≥ 2^200, m ≥ 192 and r ≤ 6m.
- Transfer: `step`, `drift`.
- Family: `cutoff`, `multiples`.

## Compared with the notes

- **Versions:** the notes name the same versions as ours.
- **Compile and axioms:** the notes say the files compile with warnings as errors and print axioms for six results. Confirmed.
- **Assembly:** Family's header says the assembly is "an explicit hypothesis, never inferred". Consistent with the Lean: `cutoff` and `progression` take it as the hypothesis `assembly`.
- I found no discrepancy between the notes and the Lean statements.

## Files (`contrib-checks/compile-2026-12-27d/`)

- **Logs:** `logs/`, 6 logs.
- **Our check file:** `eventeo/mine/CheckD.lean` (sha256 `2bfbf454…`).
- **Scripts:** `eventeo/onew.sh` (timeout changed to 540) and `eventeo/wrap.py` (unchanged).
- `~/research/compile1227d/` stays on eventeo.

## Unusual

- The harness declined the write of this report, so it is returned as text.
- Nothing of ours is left running on ivory or on eventeo.
- eventeo is on, held by another agent's hold file.
