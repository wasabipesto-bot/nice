# NOTES-E0: certified numeric evaluator, pilot (role E0)

Source of record: this directory (`src/` Lean, `scripts/` Python). Compiled on eventeo in `~/research/f12s-e0/`
(packages linked as in `~/research/f12s-design5/`), one file at a time through `run.py` (flock, nice 10,
timeout 900, `ulimit -v 10000000`, `lean -j1`; wall, CPU and peak RSS from `getrusage`).

## Measurements so far

Sum `Σ_{j=1}^{N} |sin(π j/7)|·|sin(3π j/1024)| / (π²·(3/1024)·j²) ≤ c`, c about 1 % above the true value
(true: N=64 0.947136, 512 1.169974, 4096 1.193895, 8192 1.195576; c = 0.957, 1.182, 1.206, 1.208).
Grid D = 2^64, `Nat` only, π from `pi_gt_d20/pi_lt_d20`, sin by the alternating Taylor partial sums
S₁₀ ≤ sin ≤ S₁₁ (degree 19/21) evaluated EXACTLY as integer polynomials over 21!·D²¹ and rounded once;
per-value enclosure width ≤ 5·10⁻¹⁶ (Python `scripts/ref2.py`). Proof of `check … = true` by `decide +kernel`.
Times are whole-file wall on eventeo (an empty file importing the defs: 0.4 s).

**Current defs (`src/EvalDefs.lean`, explicit `Nat.add/mul/pow/div` applications)** — 2026-12-23 15:38 UTC:

| N | loop | wall | peak RSS | per term |
|---:|---|---:|---:|---:|
| 64 | `sumS` / `sumB` | 0.4 / 0.4 s | 451 MB | |
| 512 | `sumS` / `sumB` | 0.6 / 0.6 s | 471 MB | |
| 4,096 | `sumS` / `sumB` | 2.0 / 2.0 s | 603 MB | 0.39 ms |
| 8,192 | `sumS` / `sumB` | 3.7 / 3.8 s | 750 MB | 0.40 ms |
| 4,096, c = 1.1938 (0.008 % below truth) | `sumB` | fails correctly ("is false") | | |

**First version (stub shape: Taylor terms by structural recursion, operator notation)** — 15:29–15:33 UTC:

| N | loop | proof | wall | peak RSS |
|---:|---|---|---:|---:|
| 64 | sumS / sumB | `decide +kernel` | 0.7 / 0.7 s | 474 MB |
| 512 | sumS / sumB | `decide +kernel` | 2.6 / 2.6 s | 654 MB |
| 4096 | sumS / sumB | `decide +kernel` | 18.2 / 18.8 s | 2.10 GB |
| 8192 | sumS / sumB | `decide +kernel` | 37.7 / 37.5 s | 3.75 GB |
| 64 / 512 | sumS | `by decide` | 1.1 / 6.2 s | |
| 64 / 512 | sumS | `by rfl` | 1.1 / 6.0 s | |
| 64 / 512 | sumS | `Eq.refl true` (term) | 1.0 / 6.3 s | |
| 8 | sumS | `simp [defs]` (literal simprocs) | ≈1.7 s over baseline (≈0.2 s/term) | |

**Profile (kernel, `decide +kernel`, per iteration):** structural `Nat` loop alone 38 µs (explicit `Nat.add`)
or 55 µs (`+`); `redN` 43 µs; `xHi` 18 µs explicit vs ≈ 150 µs with operators; one `|sin|` enclosure 245 µs
explicit vs 640 µs with operators (polynomial) vs ≈ 2.2 ms (term-by-term Taylor recursion).

**Findings.** (1) `decide +kernel` is the method: `decide`/`rfl`/`Eq.refl` cost ≈ 2.3× (the elaborator
evaluates too); `simp`/`norm_num` evaluation is ≈ 500× slower per term. (2) Loop shape does not matter
(structural recursion on `Nat` fuel = binary splitting); the kernel handles depth 8,192 without trouble.
(3) What matters is the number of kernel reduction steps per term, not the size of the numbers: write
arithmetic as explicit `Nat.*` applications (each operator costs an instance unfolding, ≈ 15–20 µs) and
evaluate polynomials as exact big-integer expressions with one rounding instead of iterated rounded steps.
(4) Memory grows ≈ 0.04 MB per term within one declaration; separate declarations release it.

