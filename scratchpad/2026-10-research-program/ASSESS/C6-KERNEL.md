# C6-KERNEL: kernel check of the conjecture 6 witnesses at k = 17, 18, 19

Spike of 2026-12-15, 12:01 to 12:40 UTC. Lean 4.36.0 on eventeo, scratch package `~/research/leanc/scratch-6k/`
(packages linked from `conj6w2`). Sources, logs and runner scripts: `ASSESS/c6kernel/` (`C6K/*.lean`, `logs/`,
`eventeo/`). Roots: n₁₇ and n₁₉ from C6M (`c6m_lib.params`), n₁₈ from the contributed PR 6 row (block formula),
written as formulas in the Lean files; `c6kernel/gen.py` recomputes them and their exact D.

## Verdict

**The kernel checks k = 17, 18 and 19.** Each takes at most 12 s and 4.5 GB peak RSS (a 1.0 GB, 2.3 GB, 4.5 GB
process). The correctness lemma is proved. The three statements
`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` for k = 17, 18, 19 (and 13, 14, 15) are
theorems in `C6K/Final.lean`. They use only propext, Classical.choice and Quot.sound. The old guess that this needs
"unproven engineering" is wrong. The first design (divide and conquer, one kernel call per digit) failed at k = 17, as
the F6R probe did. The second design (word-parallel) passed. The kill criterion was not reached.

k = 21 and 22 do not fit in the present form: the extrapolated memory is about 21 GB and 49 GB. They need one more
engineering step (see the end), which was not tried.

## Measurements

One Lean process at a time, `nice -n 19`. Core-only modules ran with `ulimit -v` = available − 3 GB (11.0–12.0 GB) and
Lean options `-j1 -s 65536`. The modules that import Mathlib ran in a systemd scope with `MemoryMax` = available − 3 GB
(see "Rules"). RSS includes the process base: 0.46 GB for core Lean, about 6.5 GB of mapped Mathlib oleans.

| k | b | routine | wall time | peak RSS | result | axioms |
|---|---|---|---|---|---|---|
| 13 | 8,192 | 1: digits by D&C, record count by D&C | 5.0 s | 825 MiB | pass | propext |
| 14 | 16,384 | 1 | 9.6 s | 1,204 MiB | pass | propext |
| 15 | 32,768 | 1 | 19.3 s | 1,976 MiB | pass | propext |
| 17 | 131,072 | 1, default options | 51 s | 4,456 MiB | **fail**: `bad_alloc` at the address-space cap | — |
| 17 | 131,072 | 1, `-j1 -s 65536` | 25 s | 7,761 MiB | **fail**: kernel deep recursion | — |
| 13 | 8,192 | 2: word-parallel sort and count | 0.6 s | 489 MiB | pass | propext |
| 14 | 16,384 | 2 | 0.8 s | 524 MiB | pass | propext |
| 15 | 32,768 | 2 | 1.4 s | 590 MiB | pass | propext |
| 17 | 131,072 | 2 | 2.3 s | 1,197 MiB | **pass** | propext |
| 18 | 262,144 | 2 | 4.9 s | 2,270 MiB | **pass** | propext |
| 19 | 524,288 | 2 | 11.3 s | 4,475 MiB | **pass** | propext |
| 19 | 524,288 | 2, default options | 7–11 s | 1.9–3.9 GB | fail: GMP allocation at the cap (3 runs) | — |
| — | — | `Fields.lean` (all field lemmas) | 15.9 s | 6,644 MiB | compiles, no `sorry` | — |
| — | — | `Bridge.lean` (`ok2_sound`) | 9.8 s | 6,536 MiB | compiles, no `sorry` | propext, Classical.choice, Quot.sound |
| — | — | `Final.lean` (k = 13–19 statements) | 5.9 s | 6,508 MiB | compiles | propext, Classical.choice, Quot.sound |
| 17–19 | | `leanchecker C6K.D19 C6K.D18 C6K.D17` (replay) | 15.3 s | 7,073 MiB | exit 0 | — |
| 14 | 16,384 | reference: F6W2 package (`expand` + `tally`, with Mathlib) | 18 s | 7,211 MiB | pass | standard |
| 15 | 32,768 | reference: F6W2 package | 32 s | 8,274 MiB | pass | standard |

The table above is the clean sequential rebuild of 12:35 UTC (`logs/series2.txt`); the first series
(`logs/series.txt`) gave the same numbers within 0.2 s. With default options Lean reserves about 7.6 GB of address
space beyond its RSS, so under `ulimit -v` it dies with only 2–4 GB really in use. `-j1 -s 65536` cuts that reservation
to about 2.5 GB.

Where the memory goes. The kernel keeps every intermediate value and every instantiated function body until the
declaration is done. Routine 1 costs about 20 KB per digit (a body instantiation per call, measured: 0.75 GB for
32,768 digits at k = 15); it is linear in b but the constant is too large. Routine 2 makes no call per digit: it
does a fixed number of big-number operations per sorting stage, about 12 numbers of (k+1)·2^k bits each, over
k(k+1)/2 stages.

## The routine (design 2, `C6K/Core.lean`, `ok2`)

1. Write the digits of n² and then n³ as one number W = n² + n³·2^(k·l₂), whose 2^k fields of k bits are exactly
   the b digits (l₂ + l₃ = b). `spread` moves them to fields of k+1 bits (one guard bit each) in k word-parallel
   steps.
2. `sortB`: a bitonic sorting network on the 2^k fields. Each compare-exchange stage is about 12 operations
   (and, or, xor, shifts, one subtraction for the comparison, one multiplication to fill the swap mask) on the
   whole number.
3. `sorted2` checks y₀ ≤ y₁ ≤ … in one subtraction with guard bits. `changes2` counts the i with yᵢ ≠ yᵢ₋₁ by a
   second guarded subtraction, then sums the flags by taking the result mod 2^(k+1) − 1.
4. `ok2` also checks l₂ + l₃ = b, n < b^((b−2)/5+1), and b^(l−1) ≤ n^e < b^l for both powers.

The check gives D − 1 when the digit 0 occurs (n₁₇: 98,669; n₁₈: 197,698; n₁₉: 394,646), which is still above 3b/4.

## The correctness lemma

```lean
theorem C6K.ok2_sound (k l2 l3 n : ℕ) (hk : 1 ≤ k) (h : ok2 k l2 l3 n = true) :
    n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n
```

**Proved**, for all inputs, in 860 lines (`C6K/Fields.lean` 735, `C6K/Bridge.lean` 125). Only "is a lower bound" is
proved, not equality, and the sort does not need to be correct. The proof uses:
- the fields of `word2` are digits of n² or n³ (`word2_fields`, through `spread_fld`);
- each stage only swaps fields i and i + 2^j, so every output field is an input field (`stage_fld`, `sortB_fld`).
  The swap mask is uniform on each field because it is (flags ∧ bot)·(2^(k+1) − 1);
- if `sorted2` passes, `changes2` is at most the number of distinct field values (`changes2_le`).

## k = 21 and 22

Growth of the measured RSS above the base, k = 17 → 18 → 19: ×2.45, ×2.23. The model k(k+1)²·2^k gives ×2.3 per step.
Extrapolation: k = 21 about 21 GB and 60 s; k = 22 about 49 GB and 140 s. Both are above what eventeo has spare
(11–12 GB). Time is not the limit; memory is.

Untried remedy. The kernel cache is per declaration. Check one bitonic merge per declaration, with the word after
each merge given as a literal checkpoint. That divides the peak by about (k+1)/2 ≈ 11, to about 2 GB at k = 21 and
4.5 GB at k = 22. The cost is k checkpoints of 6–12 MB each, which may need a small elaborator to build the literals
from files. Exponents above 2²⁴ (`2 ^ (w·2^k)` at k ≥ 20) should become shifts: the kernel's fast `Nat.pow` probably
has a 2²⁴ exponent limit, but this was not checked. The roots for k = 21 and 22 exist (PR 6 rows). The correctness
lemma is unchanged. I estimate one leg of a few hours for this; nothing of it was measured.

## Rules

- On eventeo nothing touched `~/research/xii6prime/` or `keep-up.w51`, and only one Lean process of mine ran at a time.
  The Mathlib-importing compiles and the `leanchecker` replay were capped with systemd `MemoryMax`, not `ulimit -v`.
  The reason is that `ulimit -v` cannot hold the mapped Mathlib oleans; `conj6w2/build.sh` does the same.
  The core-only kernel checks all ran under `ulimit -v`.
- On ivory: three short `python3 -I` runs of `gen.py` (nice 19, 1.5 GB cap, 300 s). Load was read (0.04) only
  before the first of them.
- Nothing was written under /tmp or /dev/shm, no `native_decide`, no `sorry`, no new axioms. Nothing was pushed or sent.
