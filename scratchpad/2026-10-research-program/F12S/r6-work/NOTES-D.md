# Notes of builder D, round 6 (newest first)

## Leg 10 (`gen/gen69.py`, `R6Check69`): IN PROGRESS (started 2026-12-23 16:20 UTC)

### Design decision: the encoded row (Mathlib-free) and how it decodes to the frozen `Row`

The checker `R6Check69.lean` (namespace `F12S.R6.C69`, imports `R6Enc` only) works on its own `Nat`-only types:

- `Tab69` (one coefficient table, shared by the rows with the same `(w, h)` or `(p, c)`; 24 tables): `wn wd hn hd`,
  `xs` (4096 values `x_j ≥ D·|coef (wn/wd) (hn/hd) j|`, `D = 2^64`), `st` (32 strided lists `[x_{ks}]_{k=1..64}`),
  `bm`, `bms` (block maxima of `x_j`, `√j·x_j` over `[33+32b, 64+32b]`, b < 127), sums `sx sxq sx33 sbm sbms`.
  `tabOK sq69 t = true` (proved once per table by `decide +kernel`) re-derives every value from `Enc.coefU`.
- `Row69`: `g d Q t`, the parameters as exact fractions `wn/wd, hn/hd, pn/pd, cn/cd, fn/fd`, numerators over `D` of
  `S b₀ μ θ tailUb`, the certificates `iZ ≥ D/√Z₀`, `A1 ≥ D·Z₀^(−1/4)`, `V3 ≥ D·(32³/(4Z₀²))^(1/6)`, `lZ`
  (`log₂ Z₀ ≤ lZ/256`), `dirs : List Dir69` (one per primitive `(L, N)`, `N > 0`, canonical order = `primAll 32`:
  `B`, `ua` (`Ulo = ua/512`), `cP ≥ D·((L²+N²)/Z₀)^(1/4)`, `cap`), `Cpk` (the slopes `C`, packed 64 bits each),
  `H` (`H_q` over `D`, aligned with `pp69`), `surv : List (ℕ × ℤ)`.
- Shared data (`R6Data69`): `sq69` (`⌈√j·D⌉`, j ≤ 4096), `sq64`, `pp69` (prime powers `q ≤ 2048`, `5 ∤ q`, with
  `minFac q` and a log certificate of it), `cls69` (per prime power, its classes with ≥ 2 box directions, as runs of
  direction indices closed by 4095; of mirror classes `v`, `q−v` only one).
- **Decoding** (`R6Check69Sound`, to write): `decode r : Row` with `P = ⟨wn/wd, hn/hd, pn/pd, cn/cd, fn/fd⟩`,
  `S = r.S/D` etc., `dirs` = for each `Dir69` both `(L, N)` and `(L, −N)` with `(B/D, C/D, ua/512, cap)`,
  `H = zip pp69.q (H/D)`, `ub = [tailUb/D]`.
- **Literal format of a generated row** (example `R6Rows69_meas.lean`): `def row69_k : Row69 where g := … d := …
  … dirs := mkDirs (primAll 32) (unpack W 64 lit) …` — long lists are packed literals `unpack W n lit`
  (n ≤ 64) or `unpackL W [(n, lit), …]` (chunks of 64 fields of `W` bits): the kernel never shifts a long literal.
  Raw list literals (`nat_lit`) for the lists traversed many times (strides, `sq64`, `cls69`).

### Deviations from the design (so far)

1. `H_q` is raised to `max(H_q, θ)` by the generator (the joint bill `Σ (H_q − θ)₊ log₂ p` is unchanged): then a class
   with one direction needs no check (`C ≤ θ ≤ H_q`) and only classes with ≥ 2 directions are listed.
2. Survivors: every signed direction that fails the polynomial test is listed in `surv`, including `cap = 0`
   ones with `L³t² = g N³ Q²` exactly (the frozen `Row.elim` requires the polynomial ≠ 0 for an elimination);
   23 rows have survivors (referee A lists 7 rows "remaining" because he skips `cap = 0`).
3. Z₀ = ⌊M/e₊⌋ as in the design; all 199 rows pass with it (generator, exact arithmetic).

### Generator (`gen/gen69.py`, ran on eventeo `~/research/f12s-r6/gen-d/`, 2 min for 199 rows)

All 199 rows: side conditions true, μ > 0 (least μ 0.004853, row (3,3,2,3); referee A 0.004855), outside-box line
bound true (least margin 0.003536), slopes < 2^55, H_q < 2^58, max cap 1270. 9 distinct (w,h), 15 distinct (p,c).

### Measurements (row 31 = (4,4,3,6), choices line 32; kernel, `decide +kernel`, whole-file wall minus ≈0.4 s)

| piece | time | peak RSS | note |
|---|---:|---:|---|
| N1+N2 (`n12OK`) | < 0.1 s | | |
| directions canonical (`dirsEq`) | 0.6 s | 0.5 GB | |
| N3 chords | 1.4 s | 0.6 GB | |
| N4 classes, first version (2.15e5 members, packed members) | 51 s | 5.5 GB | too slow |
| N4, halved (mirror classes), packed | 17 s | 1.9 GB | |
| N5 budget | 3.8 s | 0.8 GB | |
| N6 lines | 8.2 s | 1.3 GB | being profiled |
| N7 elimination | 1.2 s | 0.6 GB | |
