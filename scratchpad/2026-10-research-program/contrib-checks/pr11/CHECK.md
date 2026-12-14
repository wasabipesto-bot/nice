# PR 11 (Lumen, `c6-perturb`): check of the Lean witnesses for conjecture 6 (constructive form)

Reviewer, 2026-12-14, 23:03–23:08 UTC. I worked alone. Nothing of the contribution was run: `check.py`, `lean_check.py` and `search.cpp` were read only, not executed.

- **Lean:** compiled on eventeo under `~/research/pr9-11-review/`.
- **Counts:** recomputed on ivory with my own script `counts.py` (output in `counts.out`, about 1 s).
- **Copies:** the Lean files and the compile logs are in `lean/`.

## Verdict

As compiled against the full pinned package, the files establish both statements:

- **k = 9:** `∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n`
- **k = 10:** `∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n`

These are my two corollaries `review_k9` and `review_k10`. Both compile with exit 0 on `[propext, Classical.choice, Quot.sound]`.

Also established: `n11 ∈ Niceness.I 2048 ∧ Niceness.distinctLetters 2048 n11 = 1500`, which is a lower bound at k = 11, not a witness.

My own exact counts agree with every reported value:

| k | D | 3b/4 |
|---|---:|---:|
| 11 | 1,500 | 1,536 |
| 14 | 11,260 | 12,288 |
| 15 | 22,208 | 24,576 |

## Files and their content

The files were read in full (sha256 `Witness.lean` `e43e17e3…`, `AtPin.lean` `2cb3a1c1…`; the copies on eventeo match). A keyword scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry` and `admit` found nothing; the one hit was the word "elaborates" in a comment. The only proof automation on concrete numbers is `decide +kernel`.

### `Witness.lean`

It imports four narrow Mathlib modules and does **not** import the pinned package. Everything in it is a local definition or lemma in `Lumen.Small`:

- **`expand b t n`:** fuel-limited base-b digits.
- **`expand_eq`** (proved): `2 ≤ b → n < b^t → expand b t n = Nat.digits b n`.
- **`tally`:** a bit-mask counter.
- **`tally_correct`** (proved): if the bits of m are exactly s, then `tally xs m s.card = (s ∪ xs.toFinset).card`.
- **`diverse b n D`:** a *local copy* of the pinned predicate, written out:
  `n ∈ (Finset.range (b ^ ((b-2)/5+1))).filter (fun x => (Nat.digits b (x^2)).length + (Nat.digits b (x^3)).length = b) ∧ (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card = D ∧ 3*b ≤ 4*D`.
- **`certify`** (proved): reduces `diverse` to `expand`/`tally` facts.
- **The concrete theorems:**
  - `witness9 : diverse 512 n9 388`
  - `witness10 : diverse 1024 n10 769`
  - `second_witness9 : diverse 512 second9 388`
  - `lower11`: the digit-set card of `n11` is 1500, the lengths sum to 2048, and `n11 < 2048^410`.

  All are by `certify` plus `decide +kernel`.
- **The roots:** `n9`, `n10`, `second9` and `n11` are written with ℕ subtraction and division. My `counts.py` evaluates them with Lean's ℕ semantics: no subtraction truncates, and every division is exact. They equal the NOTES formulas and `check.py` rows 7, 1, 0 and 2 respectively.

### `AtPin.lean`: the bridge

It imports `NicenessConjectures.Basic`, the pinned file itself, and `Witness`.

- **`atPin`** (proved): `diverse b n d → n ∈ Niceness.I b ∧ 3*b ≤ 4*Niceness.distinctLetters b n`.
  - The first conjunct is `w.1`. It is accepted by definitional unfolding: `I b = lengthRoots b 2 3`, `rootBound b 2 3 = (b-2)/(2+3)+1` and `len b x = (Nat.digits b x).length`.
  - The second conjunct uses `show distinctLetters b n = d from w.2.1`, by unfolding of `distinctLetters` and `word b 2 3 n`.
- **The output theorems**, all stated with the pinned `Niceness.I` and `Niceness.distinctLetters`:
  - `output512 : n9 ∈ I 512 ∧ 3*512 ≤ 4*distinctLetters 512 n9`
  - `output1024 : n10 ∈ I 1024 ∧ 3*1024 ≤ 4*distinctLetters 1024 n10`
  - `extra512 : second9 ∈ I 512 ∧ 3*512 ≤ 4*distinctLetters 512 second9`
  - `partial2048 : n11 ∈ I 2048 ∧ distinctLetters 2048 n11 = 1500`

**So the local copy is bridged to the pinned definitions by a proved theorem, and the bridge is `AtPin.lean`.**

There is one discrepancy with NOTES, in our favour. NOTES says the contributor's replay compiled the bridge against `Basic.lean` with its Mathlib umbrella replaced by six narrower imports. Here it was compiled against the actual pinned package build.

## Compilation (eventeo)

**Setup.**
- **Directory:** `~/research/pr9-11-review/`.
- **Packages:** every entry of `.lake/packages` is a symbolic link to the corresponding entry of `~/research/leanc/conj5f/.lake/packages/`.
- **Lake files:** a lakefile requiring mathlib `v4.36.0` and `niceness-conjectures` at `7eb2feab…` (subDir `conjectures/lean`), as `conj6a` does; `lake-manifest.json` copied from `conj6a`.
- **Pinned package checks:**
  - the clone is at HEAD `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` and clean;
  - `Basic.lean` sha256 is `eca15a04…`, the same as our reference copy;
  - `lake env` puts exactly that package's build on `LEAN_PATH`.
- **Toolchain:** Lean 4.36.0 (commit `611c117b`).
- **Restrictions observed:** no `lake update`, no cache download, one process at a time, `nice -n 10`, `timeout`.

| step | command (in the scratch directory) | start (UTC) | exit | wall time |
|---|---|---|---|---|
| 1 | `lake env lean -o build/Witness.olean -i build/Witness.ilean src/Witness.lean` | 23:04:49 | 0 | 11 s |
| 2 | `src/AtPin.lean` (unmodified), with `build/` appended to `LEAN_PATH` | 23:05:06 | 0 | 7 s |
| 3 | `src/AtPinR.lean` (my copy: AtPin + extra `#print axioms` + three corollaries) | 23:05:13 | 0 | 8 s |

**Axioms**, all exactly `[propext, Classical.choice, Quot.sound]`. There is no `sorryAx` and no `Lean.ofReduceBool`, so no native evaluation was used:

- `witness9`, `witness10`, `second_witness9`, `lower11`;
- `output512`, `output1024`, `extra512`, `partial2048`;
- `atPin`, `certify`, `expand_eq`, `tally_correct`;
- my `review_k9`, `review_k10`, `review_k11_count`.

**My corollaries** (in `lean/AtPinR.lean`, outside the contributor's namespace):

```lean
theorem review_k9 :
    ∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n := by
  rw [show (2:ℕ)^9 = 512 by norm_num]
  exact ⟨Lumen.Small.n9, Lumen.Small.output512⟩

theorem review_k10 :
    ∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n := by
  rw [show (2:ℕ)^10 = 1024 by norm_num]
  exact ⟨Lumen.Small.n10, Lumen.Small.output1024⟩

theorem review_k11_count :
    ∃ n ∈ Niceness.I (2^11), Niceness.distinctLetters (2^11) n = 1500 := by
  rw [show (2:ℕ)^11 = 2048 by norm_num]
  exact ⟨Lumen.Small.n11, Lumen.Small.partial2048⟩
```

**Scope.**
- These are the individual output predicates of `Niceness.conj6constructive` at b = 512 and 1024. The contribution proves no RAM program and no cost bound, and NOTES says so.
- `partial2048` proves an exact count for one root. That is a lower bound on the best D at k = 11, short of 1536, and says nothing about whether k = 11 is possible.

## Recounts (my own code, `counts.py`)

**Method.**
- Roots are rebuilt from the `check.py` rows: n = (A·b^{L−1} + R)/d + d²·Σ tᵢbⁱ with L = ⌊(b+3)/5⌋. Every seed division is exact.
- Digits of n² and n³ in base 2^k are taken as k-bit slices of the binary expansion. This is a different route from the contribution's repeated divmod, and it was self-tested against divmod on 200 random cases.
- Membership in I_b is checked directly: 0 ≤ n < b^((b−2)/5+1) and len(n²) + len(n³) = b.

| k | root (row of `check.py`) | len n² | len n³ | in I_b | D (mine) | D (claimed) | 3b/4 | D − 3b/4 | D/b |
|---:|---|---:|---:|---|---:|---:|---:|---:|---:|
| 9 | row 7 = Lean `n9` | 205 | 307 | yes | 388 | 388 | 384 | +4 | 0.7578 |
| 9 | row 0 = Lean `second9` | 205 | 307 | yes | 388 | 388 | 384 | +4 | 0.7578 |
| 10 | row 1 = Lean `n10` | 410 | 614 | yes | 769 | 769 | 768 | +1 | 0.7510 |
| 11 | row 2 = Lean `n11` | 819 | 1229 | yes | **1500** | 1500 | 1536 | −36 | 0.7324 |
| 14 | row 3 (d = 16383) | 6554 | 9830 | yes | **11260** | 11260 | 12288 | −1028 | 0.6873 |
| 15 | row 4 (d = 167) | 13107 | 19661 | yes | **22208** | 22208 | 24576 | −2368 | 0.6777 |

All agree with the contribution, and all three of k = 11, 14, 15 are below 3b/4.
