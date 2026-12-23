# NOTES-E0: certified numeric evaluator, pilot (role E0)

Source of record: this directory (`src/` Lean, `scripts/` Python). Compiled on eventeo in `~/research/f12s-e0/`
(packages linked as in `~/research/f12s-design5/`), one file at a time through `run.py` (flock, nice 10,
timeout 900, `ulimit -v 10000000`, `lean -j1`; wall, CPU and peak RSS from `getrusage`).

## Measurements so far

Sum `Σ_{j=1}^{N} |sin(π j/7)|·|sin(3π j/1024)| / (π²·(3/1024)·j²) ≤ c`, c about 1 % above the true value
(true: N=64 0.947136, 512 1.169974, 4096 1.193895, 8192 1.195576; c = 0.957, 1.182, 1.206, 1.208).
Grid D = 2^64, Nat only, π from `pi_gt_d20/pi_lt_d20`, sin by alternating Taylor partial sums with
10/11 terms (degree 19/21), per-term enclosure width ≤ 3·10⁻¹⁶. Measured 2026-12-23 15:29–15:33 UTC (date -u).
Times are whole-file wall (an empty file importing the defs costs 0.4 s).

| N | loop | proof | wall | peak RSS |
|---:|---|---|---:|---:|
| 64 | structural `sumS` | `decide +kernel` | 0.7 s | 474 MB |
| 64 | binary `sumB` | `decide +kernel` | 0.7 s | 474 MB |
| 512 | sumS / sumB | `decide +kernel` | 2.6 s / 2.6 s | 654 MB |
| 4096 | sumS / sumB | `decide +kernel` | 18.2 s / 18.8 s | 2.10 GB |
| 8192 | sumS / sumB | `decide +kernel` | 37.7 s / 37.5 s | 3.75 GB |
| 64 / 512 | sumS | `by decide` | 1.1 s / 6.2 s | |
| 64 / 512 | sumS | `by rfl` | 1.1 s / 6.0 s | |
| 64 / 512 | sumS | `Eq.refl true` (term) | 1.0 s / 6.3 s | |
| 8 | sumS | `simp [defs]` (literal simprocs) | ≈1.7 s over baseline (≈0.2 s/term) | 1.7 GB (NormNum import) |
| 4096, c = 1.193 (false) | sumB | `decide +kernel` | fails correctly ("is false"), 47 s | |

- Kernel cost ≈ 4.4 ms per term (two |sin| enclosures + one quotient), linear in N; memory ≈ 0.4 MB per term
  inside one declaration (the kernel caches; freed between declarations).
- `decide` / `rfl` / `Eq.refl` cost ≈ 2.3× `decide +kernel` (elaborator evaluates as well). Use `decide +kernel`.
- Structural recursion on a `Nat` (compiled via `brecOn`) and binary splitting cost the same.

