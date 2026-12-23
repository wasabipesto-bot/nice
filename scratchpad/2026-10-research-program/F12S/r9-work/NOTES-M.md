# Notes of builder M, round 9 (newest leg first)

## FOR THE FINAL FILE (leg L9)

- Import **`R9F_RoundLedger`** (in shared `build/`). Names in namespace **`F12S.R9`**, exactly as placeholders of `R9M3.lean`:
  `l9_rounds : List Round62`, `l9_rounds_ok : ∀ rd ∈ l9_rounds, rd.OK` (frozen `Round62.OK`, no change).
- Also exported (Ledger62 types, checked in `R9CheckL9`): `l9_rounds_first`, `l9_rounds_link`, `l9_rounds_nonempty`,
  `l9_rounds_final_dirs`. `R9M3`'s own `decide +kernel` versions also work: in `R9CheckL9` a `decide +kernel` of
  "last-round caps ≤ 24" plus five type checks compiled in 5.9 s total, 6.5 GB (the import is most of it).
- Last round (`l9_rd3`, D² = 36): dirs `(L, N, cap, rmax)` = (1,1,24,27) (1,2,16,18) (1,3,12,13) (1,4,8,9) (1,5,6,6)
  (1,6,4,4) (1,7,3,3) (1,8,2,2) (1,9,1,1) (1,10,0,1) (2,1,1,1): caps exactly TL's 24…1 and (2,1) = 1; one listed
  entry with cap 0 ((1,10), it needs only its exact range). A short literal list, cheap to decide.

## Leg L9 (`R9F_Round*`: `rounds_ok`): DONE (2026-12-23 22:30 UTC, `date -u`)

**No change to a frozen statement.** `Round62.OK`, `Ledger62` are used as in `R9Defs`. B3 `round_caps` NOT needed.

**Plan as built.**
- `gen/genRounds.py` (ours; R6Enc `coefU` copied from round 8's `gen55.py`): exact integer/rational mirror of the
  checker. Its rounds reproduce TL's table: μ = 4005.1, 8884.3, 9977.8, 10037.4 ppm (TL 4004, 8884, 9977, 10037),
  D² = 0 → 234 → 42 → 36, capped directions 18, 11, 10, 10; final caps = TL's. Run on eventeo (`~/research/f12s-r6/gen-m9/`), seconds.
- `R9F_Round` (Mathlib-free, imports `R8SCheck` only): encoding `l9_Rd`, shared data `l9_Base` (round 8's `Tab55`
  for (7/100, 29999/10⁶), `sq`, 32 columns `x_{kN}` checked against `coefU`, root certificates √M, M^(−1/4),
  (32³/4M²)^(1/6), literal upper values of C, (5), and the W6 factor), `l9_baseOK`, `l9_roundOK`. A direction test
  is `4S² < μ²r` (no root of r); `gcd(k, 0) = k` gives the √k sum. KU via layer I's `KU_le` and `KN` (`l9_KN_eq`, a
  `decide +kernel` of layer I's `KN`, in `R9F_RoundSoundB`, < 1 s).
- `R9F_RoundData` (generated, 224 KB), kernel files `R9F_RoundBase`, `R9F_RoundRun0…3` (Mathlib-free, run OUTSIDE
  the lock with `gen/run1.sh`, `nice -n 19`, one at a time, after `free -g` = 13 GB available):
  Run0 4.6 s / 731 MB (the measured piece), Base 12.9 s / 1205 MB, Run1 3.4 s / 652 MB, Run2 2.8 s, Run3 3.1 s
  (634 MB). 21:49–21:50 UTC. No detached stream was needed.
- Soundness `R9F_RoundSoundA/B/C`, `R9F_RoundSound` (`l9_roundOK_sound : l9_baseOK b = true → l9_roundOK b d =
  true → (l9_toRound d).OK`), `R9F_RoundLedger` (the list and the fields). Reused: round 8's `TabF`, `SqF`,
  `uU_le`, `u1U_le`, `blk_le`, `sup'_le_maxL`, `qle_sound`, `qlt_sound`, `inv_pi2_le`, `rootHiOK_sound`,
  `S.tent_cos_integral`-free; layer I's `KU_le`. Ported: none.

| file | lines | sha256 (16) | compile (through lock unless said) |
|---|---:|---|---|
| `src/R9F_Round.lean` | 163 | 4e9fca1f3fa20d00 | exit 0, 0.7 s, 480 MB |
| `src/R9F_RoundData.lean` (generated) | 62 | 3f3eaee52440866b | exit 0, 13.6 s, 853 MB |
| `src/R9F_RoundBase.lean`, `R9F_RoundRun0…3` | 9 each | dddb7f…, 03e46c…, abecaa…, 356ace…, cfb5fa… | outside lock, above |
| `src/R9F_RoundSoundA.lean` | 307 | b1c294cb030c0ae3 | exit 0, 13.5 s, 6.6 GB |
| `src/R9F_RoundSoundB.lean` | 144 | 9bd700c3ae8a3760 | exit 0, 8.7 s, 6.6 GB |
| `src/R9F_RoundSoundC.lean` | 208 | 0dd2ca7a8a0c59d3 | exit 0, 22.4 s, 6.6 GB |
| `src/R9F_RoundSound.lean` | 108 | 5af8f21109f2d032 | exit 0, 9.2 s, 6.6 GB |
| `src/R9F_RoundLedger.lean` | 54 | 6fd02831d415a779 | exit 0, 6.1 s, 6.5 GB |
| `src/R9CheckL9.lean` | 25 | 411169580fb88a32 | exit 0, 5.9 s, 6.5 GB (22:30 UTC) |
| `gen/genRounds.py`, `gen/run1.sh` | 161, 18 | 85b8fed1b23f7f23, 84f277a37a52952f | — |

Axioms of `l9_rounds_ok`, `l9_rounds_first`, `l9_rounds_link`, `l9_rounds_nonempty`, `l9_rounds_final_dirs`,
`l9_roundOK_sound`: `[propext, Classical.choice, Quot.sound]`. No `sorry`, no `native_decide`.
Exported helpers: all `l9_*` in the files above (no sketch names). Nothing of mine runs on eventeo.

Correction to my L7 hand-back: its table cell for the sha256 of `R9C5Tent.lean` was garbled; the right value is
the one below (`51ecdd46…0a2cb68d…` was a slip; full: `51ecdd46359b1a7d3cd19427c89245de4747ba1c03b76db87c6e090fcc44a050`).


## Leg L7 (`R9C5Tent`: C5 `tent_shift`): DONE (2026-12-23 21:36 UTC, `date -u`)

**No change to the frozen statement.** The header of `tent_shift` is the sketch's verbatim (compared by script,
whitespace-normalised), and `R9CheckL7` type-checks `@tent_shift` against the frozen type restated there.

**Tested before proving.**
- Side conditions of the text (TL §3 "Summation"): `a = 1/2 − 1/M`, shift `kL/m ≤ kL/M`, `|H'| ≤ 2πa²/3 < .53`,
  transforms `≤ 1/2`, area between the tents `1/M`. The Lean hypotheses (`10⁹ ≤ m`, any real `t`, naturals
  `k, L`) give all of them; no side condition is missing.
- Degenerate instances: `k = 0` or `L = 0` (no shift: `H_a(t)H_a(−t) ≤ H₁(t)² + 1/M`), `t = 0`, `t = kL`,
  `m = 10⁹` (smallest admissible). A floating-point scan (`kL ∈ {0,1,2,3,5,10,10²,10³,10⁶}`, `m ∈ {10⁹, 10⁹+7,
  10¹²}`, 6000 values of `t` each; on ivory, niced, < 2 s) gave (LHS − H₁H₁)/((1 + .53kL)/M) ≤ 0.234.
  Max |d/dz (sin z/z)²| ≈ 0.540 (so the true Lipschitz constant ≈ .42 < .53).

**Proof** (namespace `F12S.R9`, helpers `l7_*`), as the text:
- `l7_Hs_int`: `Hs a ξ = ∫₀^a 2(1 − v/a) cos(2πξv) dv` (from round 8's `F12S.R8.S.tent_cos_integral`, `R8SFcut`).
- `l7_lip`: `|Hs a ξ − Hs a η| ≤ (2πa²/3)|ξ − η|` (`|cos x − cos y| ≤ |x − y|`, `l7_cos_sub`).
- `l7_adiff`: `|Hs a ξ − Hs (1/2) ξ| ≤ 1/2 − a` for `0 < a ≤ 1/2` (split `[0, 1/2] = [0, a] ∪ [a, 1/2]`).
- `l7_Hs_le`, `l7_Hs_nonneg`: `0 ≤ Hs a ξ ≤ a`; `l7_H1`: `LayerI.H1 = Hs (1/2)`.
- Then each factor is `≤ H₁ + ε`, `ε = 1/M + (2π aTL²/3)·kL/m`, and the product is `≤ H₁H₁ + ε` (factors ≤ 1/2);
  `π < 3.15` gives `2π aTL²/3 ≤ .53`.

**Reused** (imported, not ported): `F12S.R8.S.tent_cos_integral` (`R8SFcut`), `LayerI.H1_nonneg` (`Base`),
Mathlib. **Ported:** nothing. Not needed: `R9C1Fej`, `R8NTent`, `R8NYw`, `R6Trap`, `R6Zero` (C5 is pointwise).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R9C5Tent.lean` (imports `R9Defs`, `R8SFcut`) | 244 | `51ecdd46359b1a7d3cd19427c89245de4747ba1c03b76db87c6e090fcc44a050` | 0 | 11.0 s (21:29:48) | 6,617 MB |
| `src/R9CheckL7.lean` | 19 | `cd568df90fa2cb68dd8339c7058dc5b8f2227b9abd9ea717536dacd170fe2f80` | 0 | 5.2 s (21:35:48) | 6,531 MB |

Axioms of `tent_shift`, `l7_lip`, `l7_adiff`: `[propext, Classical.choice, Quot.sound]`. No `sorry`,
`native_decide`, `axiom`. Two compiles of `R9C5Tent` (the first: four redundant `ring` lines, "no goals"), one
of the check. Two deprecation warnings (`if_neg`), harmless.

Exported helpers (no sketch names): `l7_Hs_int l7_Hs_nonneg l7_H1 l7_int_le l7_cos_sub l7_poly_lip l7_poly_tent
l7_poly_in l7_poly_out l7_Hs_le l7_lip l7_adiff`.

FOR THE ASSEMBLY: C5 has no hypothesis left; L11 (`phase_main`) can import `R9C5Tent` and drop C5 as hypothesis.
