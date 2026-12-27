# Lean compile of pull request 204, offset-words (2026-12-27)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged except for this note.*

**Result:**
- All four files compile, unmodified, with `-DwarningAsError=true`. Each gives exit 0, with 0 warnings, 0 errors and no `sorry`.
- Our check file `CheckE.lean` also compiles with exit 0.
- Our versions are the ones named.
- All 11 public declarations (10 theorems and the definition `bank`) depend only on a subset of propext, Classical.choice and Quot.sound.
- This report judges no mathematics.

All clock times below come from `date -u` in the same call.

- **Wake:** not needed. eventeo answered at 17:14:10 UTC.
- **Hold file:** `~/research/keep-up.compile1227e` existed from 17:14:10 to 17:15:45 UTC. Another agent's hold file was present throughout.
- **Compiles:** they ran from 17:14:20 to 17:14:57 UTC, with no measurable lock wait.
- **Power-off:** at 17:15:45 UTC, `off_if_idle.sh` reported that eventeo stays up (exit 1) because another agent's hold file exists.

## Source

- **Working copy:** `~/projects/niceness-conjectures`, branch main, equal to `origin/main` at `e68c08ba3f5e3f7a57782f339afe8964cf7db54b`. `git status` showed no local changes, and nothing there was changed.
- **Transfer:** a tar stream to `src/` on eventeo. sha256 is equal on both machines.
- **Not run:** `reproduce.sh` was read but not run. `check.py` was neither read nor run. In `NOTES.md`, only the lines that name versions and Lean results were read.

| file | lines | sha256 |
|---|---|---|
| Lifts.lean | 61 | 52322804cee7a3d5aa82a39bcdb1e0c75dc224f4ca939dc3bd64f75ee3ed6a51 |
| Lines.lean | 66 | e0ef6d554d26dabb024640c4d05db482d3699ff2b4cc8ddde54af28f609c4772 |
| Potential.lean | 43 | a41275ad9bc33abe55d0c228d3efdaf143c63c73348e0ebf60cae37ebb6e7769 |
| Budget.lean | 58 | 36673d15839be19bb5f7db940d369b6f7e29c54643d2b16bc6e8bd5a955e1765 |

## Scan (rule 5)

**Coverage:**
- All 228 lines were read.
- They were searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance, decide and #print.

**Absent:** every term above except `decide`.

**Hits:** `decide` on `0 < 3` (Lifts, line 17) and on `0 < 2` (Lifts, line 18). The kernel checks both; neither is `native_decide`.

**Other notes:**
- The private theorems are `high` and `combine` (Lines) and `scalar` (Potential). The axiom reports of `lines` and `charge`, which use them, cover them.
- There is one definition, `bank` (Budget).

**Imports:**
- Lifts and Potential import only Mathlib modules.
- `Lines` imports `Lifts`, and `Budget` imports `Potential`. Nothing else is imported.
- The compile order Lifts, Lines, Potential, Budget follows these imports.

**`reproduce.sh`:**
- An optional `GET_CACHE=1` branch runs `lake exe cache get`.
- It uses `mktemp -d`, writes an audit file that prints the axioms of seven theorems, and runs `check.py`.
- The seven theorems are `lines`, `unique`, `offset`, `subgroup`, `charge`, `paired` and `delayed`.
- It was not run.

## Versions

- **Lean:** 4.36.0 is named. Ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117b…, Release)`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is named. Ours is the same, read with a read-only `git rev-parse`.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227e/` holds copies of seven files from `compile1227d/`: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`.
- `cmp` found them identical. `onew.sh` already carries `timeout 540`.
- The ten `.lake/packages` links were copied with `cp -P` and have the same targets.
- There was no `lake update`, no cache get and no `lake build`, and nothing was pushed.

**Command:**
- `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- Each call had an outer `timeout 590`, which never fired.

**Results** (every file: exit 0, 0 warnings):

| file | compile wall | peak RSS |
|---|---|---|
| Lifts | 9.6 s | 1.79 GiB |
| Lines | 1.8 s | 1.81 GiB |
| Potential | 3.1 s | 2.08 GiB |
| Budget | 2.2 s | 2.08 GiB |
| CheckE (ours) | 1.7 s | 2.07 GiB |

**Log check:** `grep` for warning, error and sorry gives 0 in all five logs (header excluded).

## Axioms

These come from `logs/CheckE.log`. The check file imports Lines and Budget, which brings in all four files. On all 11 public declarations it runs `#check` (`#print` for `bank`) and `#print axioms`.

- **propext only:** `subgroup`.
- **propext and Quot.sound:** `lines`.
- **propext, Classical.choice and Quot.sound:** the other nine: `unique`, `continuation`, `offset`, `charge`, `paired`, `bank`, `bank_pos`, `bank_step` and `delayed`.

## Statements

**Notation:**
- Variables are in ℕ unless marked ℝ.
- ℕ subtraction is truncated, and ℕ `/` is floor division.
- The namespace is `Lumen.Offset`.

**`unique`** (Lifts)
- **Hypotheses:**
  - p is prime and p > 3;
  - k ≥ 1;
  - p does not divide both u and v;
  - p ∤ a and p ∤ b;
  - p^k ∣ a(2u+3va) and p^k ∣ b(2u+3vb).
- **Conclusion:** a ≡ b (mod p^k).
- **In ordinary terms:** among the units mod p^k, the linear congruence 2u+3vX ≡ 0 has at most one solution.

**`subgroup`** (Lifts): for l ≤ m, (pR)^(m−l)·R^l = p^(m−l)·R^m.

**`continuation`** (Lifts)
- **Hypotheses:** R > 0; gcd(R,p) = 1; r ≤ n.
- **Conclusion:** w+(pR)^r·x ≡ w+(pR)^r·y (mod R^(n+1)) if and only if x ≡ y (mod R^(n−r+1)).

**`offset`** (Lifts): the case r = n of `continuation`, with the conclusion taken mod R.

**`lines`** (Lines)
- **Hypotheses:**
  - p > 0 and R > 0, and they are coprime;
  - m ≤ r;
  - c·R^(r+m) ≡ 1 (mod p^(r+m));
  - R^(r+m) divides each of s, t, S and T;
  - mod p^(r+m): s ≡ x², t ≡ x³, S ≡ (x+p^r z)² and T ≡ (x+p^r z)³.
- **Conclusion:** mod (pR)^m:
  - ⌊S/(pR)^r⌋ ≡ ⌊s/(pR)^r⌋ + R^m·c·2xz;
  - ⌊T/(pR)^r⌋ ≡ ⌊t/(pR)^r⌋ + R^m·c·3x²z.
- **In ordinary terms:** when x moves by p^r z, the square and cube lifts, with their lowest r base-pR digits dropped, shift by these linear terms.

**`charge`** (Potential)
- **Hypotheses:**
  - s is a finite index set with |s| ≤ e^L;
  - u_i are real;
  - q ≥ 0;
  - e^x ≤ V, where V = Σe^{u_i}.
- **Conclusion:** qxV ≤ q(L+1)V + (Σe^{(1+q)u_i} − V).

**`paired`** (Potential): for real 0 ≤ x ≤ y, e^x+e^{−x} ≤ e^y+e^{−y}. In ordinary terms, cosh is increasing on [0,∞).

**`bank`** (a definition): bank(B,h,i) = Σ_{k<i} B_k − Σ_{k<i+1−h} B_k.
- The lower bound i+1−h is truncated at 0.
- For i ≥ h−1, this is the sum of B over the h−1 indices just below i.

**`bank_pos`**: if h ≥ 1 and all B_k ≥ 0, then bank ≥ 0.

**`bank_step`**: if h ≤ i+1, then bank(i+1) = bank(i) + B_i − B_{i+1−h}.

**`delayed`** (Budget)
- **Hypotheses:**
  - 1 ≤ h ≤ d;
  - every B_k ≥ 0;
  - c ≥ 0 and M ≥ 0;
  - A_i + bank(B,h,i) + 1 ≤ M for every i ≤ d;
  - for every d ≤ i < N, A_{i+1} ≤ A_i − B_i + B_{i+1−h} + c(A_{i+1−h}+1).
- **Conclusion:** A_N ≤ M·e^{Nc}.
- **In ordinary terms:** a Grönwall-type bound with lag h, in which a charge paid at step i may be spent once, h−1 steps later.

## Compared with the notes

- **Versions:** the notes name the same versions as ours.
- **Compile and axioms:** the notes say the files compile with warnings as errors and give seven axiom reports, all subsets of propext, Classical.choice and Quot.sound.
  - Confirmed for those seven.
  - The other four public declarations are also within that set.
- **Scope:** the notes say the theorems "do not include the analytic estimates or the full implication to (Y0)". This is consistent with the Lean.
- I found no discrepancy between the notes and the Lean statements.

## Files (`contrib-checks/compile-2026-12-27e/`)

- **Logs:** `logs/`, 5 logs.
- **Our check file:** `eventeo/mine/CheckE.lean` (sha256 `ccc70571…`).
- **Scripts:** `eventeo/onew.sh` and `eventeo/wrap.py`, unchanged copies.
- `~/research/compile1227e/` stays on eventeo.

## Unusual

- The harness declined the write of this report, so it is returned as text.
- Nothing of ours is left running on ivory or on eventeo.
- eventeo is on, held by another agent's hold file.
