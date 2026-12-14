# XII-12 notes (working log; times UTC from `date -u`)

## Costs measured before the full run (eventeo, load ≈ 8 on 6 cores, nice 10)

| job | sample | time | extrapolation |
|---|---|---|---|
| `wit` (witness generator) | M ∈ [10⁶, 1.1·10⁶): 7,216 primes, 14,476 digits | < 1 s | — |
| `wit` | M ∈ [6·10⁸, 6.01·10⁸): 49,623 primes, 99,444 digits, 198,888 ends; 7 candidates per end on average, max 28,427 | 0.35 s | ≈ 4 min for all of [101, 6.544·10⁸) |
| `wver` (independent verifier) | same block | 7.2 s (36 µs per end) | ≈ 80 min CPU for the whole range; ≈ 45–60 min wall on two processes |
| certificate of the outside plan | (not run) | liaison's estimate 10–20 core-hours for ≈ 3·10⁷ roots | ≈ 15–30× the witnesses, and needs the chirp lemma |

Decision (16:28): witnesses for every prime below the analytic threshold (M_c = M_an); total well inside ten hours,
so the run was started to the end at 16:28:30 UTC, two workers (`run.sh 0`, `run.sh 1`), PIDs 454769 and 454770
recorded in `~/research/xii12/PIDS`; `progress` shows the state; `merge.py` certifies completeness.

## Analytic threshold

`anal.py`: M_an = 654,387,561 (g(1 − E₀) = 1.0000111 there; 0.999972 one below). E₀ = 0.00111 (J₀ = 500, Z₀ = 650).
The outside answer's constants (J₀ = 270, E = 0.0043, U-window I = {2..U−6}) would give ≈ 6.6·10⁸ as well; the
gain from my constants is ≈ 1 %, irrelevant once witnesses are this cheap.

## Small M

Exact ends (`ends.c` and bridge.c's `J_exact`/`K_exact`, identical on 1,314 digits) for every prime 5 ≤ M < 5,077:
27 digit-ends ≥ U, the largest at M = 619 (x' = 477, K = 244, U = 242). The witness generator fails at 43 digit-ends,
all with M ≤ 5,059; 10 of them are genuine long ends, 33 are window artefacts (the collision that ends them involves a
cube–cube pair, or positions 0–2 excluded from the windows). Hence M_E = 631.

## Kill test K1 (mid range), 16:24

`ends M < kill_mid.txt`: 330 primes in [3.7·10⁵, 5·10⁶], 223 with a nonempty class, 1,276 digit-ends: none ≥ U;
largest end 0.11137·m (M = 4,338,331, x' = 1,317,690, J). (`kill_mid.out` on eventeo, copied here.)
