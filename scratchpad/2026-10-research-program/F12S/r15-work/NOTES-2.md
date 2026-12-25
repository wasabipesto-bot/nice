# Round 15, builder 2: notes

Package `conj12s`: a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12. Legs of builder 2: the K5a scalars (first action), K3, K4, K5, V3, K5a.

State at 01:17:20 UTC (date -u): **all six legs DONE; no statement stopped, primed, weakened or found false.**
Hold file `~/research/keep-up.f12s-r15-b2` created 00:51:02 UTC, removed 01:17:18 UTC (date -u on eventeo).
No background process was launched (no PID file); every compile ran in the foreground through `compile.sh`.
Nothing of mine runs on eventeo or ivory.

## For the final chain (builder 3): four helper modules, insert before their leg

| helper | imports | insert before |
|---|---|---|
| `R15K5aScal` | `R15Defs` | `R15K5aSetup` (also before `R15K5aLem`) |
| `R15K5aLem` | `R12K5aSetup`, `R15K5aScal`, `R15Defs` | `R15K5aSetup` |
| `R15V3Lem` | `R12V3Hit`, `R15Defs` | `R15V3Hit` |

Order: `… R15K4Sep R15K5aScal R15K5aLem R15K5aSetup R15K5End … R15V2Arc R15V3Lem R15V3Hit …`.

## Legs, newest first (lines by `wc -l`, compile times from `compile.sh`, sha256 equal on ivory and eventeo `src/`)

Every leg file: the frozen statement block identical to the stub (`diff` of the theorem through `:= by`), the
namespace and `open` lines and the stub's import lines kept, no placeholder keyword, no `admit`, `axiom`,
`native_decide`, `opaque`, `implemented_by`, `extern`, `unsafe` (grep), no "sorry" warning in any compile log.

- **K5a `count_setup41` DONE** — `src/R15K5aSetup.lean`, 359 lines, EXIT 0, wall 29.9 s (01:16:17 to 01:16:46 UTC),
  sha256 a429a495d8599d3e63ff024c2e66d5c53a57445c4eb05057db41b50edaf8c7d2. Started 01:09 UTC (kill limit 90 min
  not approached). One earlier compile 01:15:38, EXIT 1 (dot notation on an anonymous `Odd 3`), fixed.
  Route: `k5a41_core` = the model's `k5a_core` with the square step `Y` (`x² = g·Y`, `Y = w·y²`, given to the
  statement as `sY = (Y : ℤ)`), the length `E` generic (`E0c d m`), and the scalars as parameters `c`, `A`, `v`
  with `A + 2v ≤ .9837` and `N₀·.0163 − 8 > 4lR`. The third row: `g = 3`, `c = 1`, `λ = l = 1`, `N₀ = P = 2^i`,
  `Y = 3y²` (odd, so `N₀ ∤ Y`), `Z = 9y³`, `q ∈ {1, 3}` odd.
- **Helper `R15K5aLem`** — `src/R15K5aLem.lean`, 243 lines, EXIT 0, wall 10.9 s (01:12:13 to 01:12:24 UTC), sha256
  6f56255c3bb8e283c6ef0e887d94e1c3c9361ae30ce6ae092e1d7921ca307763. `k5a41_sq`, `k5a41_match` (model with
  `y²` → `Y`), `k5a41_delta0` (`.08`, `.69` → `c`, `A`), `k5a41_room` (`.7042` → `.9837`).
- **Helper `R15K5aScal`** (first action) — `src/R15K5aScal.lean`, 240 lines, EXIT 0, wall 19.0 s (01:10:47 to
  01:11:06 UTC), sha256 6b84964f938e69422ad39bf726ab60f4995cf002caa9063baed9d2dec027c0e6. The d = 3 part was
  compiled first at 00:54:46 (EXIT 0, 7.7 s). Six inequalities per row with exact rationals, no slack given away:
  d = 3: (1, 3) main term 393/400 = .9825 plus 9/m < 1/2000 against A = .983; drift 9H₀/m ≤ 31/100000;
  A + 2v = .98362 ≤ .9837; `N₀·.0163 − 8 > 4R`; cube room `E′ − 7 − 6H₀ ≥ .115m`; square room. d = 1, 8:
  c = .08, A = .5, v = .003.
- **V3 `arc_hit41` DONE** — `src/R15V3Hit.lean`, 464 lines, EXIT 0, wall 35.8 s (01:08:04 to 01:08:39 UTC), sha256
  f910537d996a11a124b65ea7f63cb10b83a77161dc1e3e11f4710c5700d82426. Started about 01:00 UTC. The proof uses
  only the three fields of `ArcOK41` (`κ16 = 0`, `k₀ < 512`, the class and the length), so it holds for every
  certificate the predicate accepts.
- **Helper `R15V3Lem`** — `src/R15V3Lem.lean`, 355 lines, EXIT 0, wall 13.7 s (01:04:11 to 01:04:25 UTC), sha256
  d25a3f5ea728b00e4beb5d8a284a1ad1dfe6cdd591bbacf6f7fa84bcf36d9e3f. `m = 768T = qn`, `n = 3qρT`, `q²ρ = 256`,
  `R = 512`, `l = 8`, width `.084`; `32 ∣ D` via `32 ∣ T`; `m ∣ 8(s − g)` via `q ∣ 8|e|`; `8j₂ + 14 ≤ E`.
- **K5 `count_end41` DONE** — `src/R15K5End.lean`, 177 lines, sha256
  b9e681e4bb582c9d4f1c70fbe7f636f90cbd3ca67ee8f3392190cd5688746997; EXIT 0, wall 11.1 s, first over the K5a stub
  (00:59:39 to 00:59:50 UTC), again over the proved K5a (01:16:55 to 01:17:06 UTC).
- **K4 `sep_noncube41` DONE** — `src/R15K4Sep.lean`, 160 lines, EXIT 0, wall 7.7 s (00:58:15 to 00:58:23 UTC), sha256
  24c295a77a1fbb44183f838df82b70722ada4c4d974fa80fb6a1948cf01a609d. One earlier compile 00:57:42, EXIT 1, fixed.
  Equation `(qρ₀)²ν³ = w³t²v₁³`; third row: valuation of 3 is 4 vs 5 for (1, 3) and 6 vs 5 for (3, 3).
- **K3 `mass41` DONE** — `src/R15K3Mass.lean`, 220 lines, EXIT 0, wall 9.5 s (00:55:59 to 00:56:09 UTC), sha256
  901342c7dc00a1753849cc767bca66ff172b3335613c90eebb04a35a860b1472. `k3_mass_gen` restated as `k341_mass_gen`
  with 3000/3001 and 36024004 = 6002² (audit N3); the scalar is the designer's `t1_mass`.

## set_option list (every line of my files)

| file | line | option | value | at | reason |
|---|---|---|---|---|---|
| `R15K4Sep.lean` | 105 | `maxHeartbeats` | 400000 | `sep_noncube41` | the model's (`R12K4Sep.sep_noncube`) |
| `R15K5End.lean` | 58 | `maxHeartbeats` | 1000000 | `count_end41` | the model's (`R12K5End.count_end`) |
| `R15V3Hit.lean` | 21 | `maxHeartbeats` | 4000000 | `arc_hit41` | the model's (`R12V3Hit.arc_hit`) |
| `R15K5aLem.lean` | 160 | `maxHeartbeats` | 1000000 | `k5a41_match` | the model's at `R12K5aLem.k5a_match` |
| `R15K5aSetup.lean` | 24 | `maxHeartbeats` | 1000000 | `k5a41_core` | the model's at `R12K5aSetup.k5a_core` |
| `R15K5aSetup.lean` | 246 | `maxHeartbeats` | 1000000 | `count_setup41` | the model's at `R12K5aSetup.count_setup` |

## Added imports

- `R15K5aSetup`: `R15K5aScal` (the scalars), `R15K5aLem` (the generalised lemmas).
- `R15V3Hit`: `R15V3Lem` (the adapted lemmas).

## Slips

1. 00:58:5x UTC: one Python assembly run (about a second) was started in the same command as the load reading,
   which read 3.51 (above 2.5). In the same command, backquotes inside a double-quoted shell string were run by
   bash as commands (all "command not found"); the doc comment of `R15K5End.lean` came out garbled and was
   repaired by hand before its compile.
2. At 01:12:42 UTC a `python3` call named a script that does not exist (nothing ran).
3. The three `maxHeartbeats` lines of K5a (a leg with new logic, not an adapted leg) are the model's limits at the
   corresponding theorems, but were not announced in these notes before use; they are listed above.
4. One listing of the `F12S/` folder printed the names of the audit folders (names only; nothing inside them was
   read).
