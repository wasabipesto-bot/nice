# NOTES-NEXT: the next round (DESIGN-NEXT.md Part 1)

## N-A

**Next skeleton compiled — 2026-12-20 03:37 UTC (`date -u`).** From this moment `F12S/Next/Shapes59.lean` belongs to role N-B.

Leg 0 (eventeo `~/research/f12s-na/`, a copy of `~/research/f12s-c70a/` with its `build/`; log `logs-leg0.txt`):
- `F12S/sketch/Next.lean` split, statements unchanged: `F12S/Next/Defs.lean` (§1), `Fields.lean` (`In59`, `In63`,
  `Rows`), `Shapes59.lean` (`smooth23`, `exc57_closed`, `exc56_closed`), `Assembly59.lean` (`long_digit`,
  `long_digit_range`, `nine_three_empty`, `eleven_split`, `window_of_window12`, `class_digit_short`,
  `c12_59_holds`), `Assembly63.lean` (`c12_63_holds`); import chain Defs → Fields → Shapes59 → Assembly59 →
  Assembly63 → `F12S/Remaining2.lean` → `CheckNext.lean`.
- `F12S/Remaining2.lean`: flat 27-field `structure Remaining2` (lines 21–79 of `Remaining.lean` verbatim, then the
  In59/In63 fields verbatim), `Remaining2.rows`/`in59`/`in63`/`toRemaining` by bare projection plus
  `c12_59_holds`/`c12_63_holds`, `conj12_of_remaining2`.
- `build-next.sh` (NEXTDIR selects the directory). All seven modules exit 0; axioms still show `sorryAx`.

## N-B

**Leg B done — 2026-12-20 03:38 UTC (`date -u`).** `F12S/Next/Shapes59.lean` (176 lines), statements of `smooth23`,
`exc57_closed`, `exc56_closed` unchanged; no `sorry`. Compiled on eventeo in `~/research/f12s-nb/` (a copy of
`f12s-c70a/build` plus this package's `F12S/`) with `build-next.sh`: Defs, Fields, Shapes59 and Assembly59 exit 0
(one linter warning: `hA` unused in `exc57_closed`; it is part of the frozen statement). Axioms of the three main
lemmas: `propext`, `Classical.choice`, `Quot.sound` (`~/research/f12s-nb/AxNB.lean`).

- `smooth23`: strong induction on `n` via `Nat.minFac` (no `Nat.factorization` needed).
- Helpers `exp_gt` / `exp_le`: exponent ranges from `c·b^N ≤ B < c·b^i` and `c·b^i < B ≤ c·b^(N+1)`.
- One lemma per shape, forced range proved from the numerals; every one lands inside its row:
  `shape_3P` (C12.16 + C12.15E), `shape_4P` (C12.32), `shape_8P` (C12.34), `shape_pow2` (C12.37, `pow_range`),
  `shape_3pow2` (C12.41, i ≥ 23), `shape_7pow2` (C12.58, 22 ≤ i ≤ 40), `shape_9P` (C12.13),
  `shape_pow3` (C12.35, e ≥ 16), `shape_2pow3` (2·3^k not `Adm`), `shape_4pow3` (C12.38, k ≥ 14),
  `shape_9pow2` (C12.40, 21 ≤ i ≤ 39), `shape_smooth` (C12.46, i, k ≥ 3, m < 9·10¹² < 10¹⁶).
- `exc56_closed`: m = 9r; r prime ⇒ 9P; else `smooth23` on r ⇒ m = 2^i·3^(j+2), split i ∈ {0, 1, 2} / i ≥ 3 with
  j = 0 / j ≥ 1. No proposed statement change; no shape outside its row's range.

### Leg A: done; Leg C: done — 2026-12-20 03:39 UTC (`date -u`)

- `Assembly59.lean` (95 lines): `long_digit`, `long_digit_range`, `nine_three_empty`, `class_digit_short` proved,
  statements token-identical to the skeleton (checked by diff). Proof notes: `long_digit` uses only `c12_0` and
  ⌈(m+1)/5⌉ = u + v ⇒ max(u, v) ≥ ⌈m/10⌉ (omega), then the ∃-forms of `JGe`/`KGe` at the bar; `nine_three_empty`:
  9 ∣ x² ⇒ 3 ∣ x, m = 9k ⇒ τ = 81(y³ − kA), |τ| = 27 impossible; `class_digit_short`: `eleven_split`, then
  `exc57_closed` / `c12_57` + `not_long_of_window`, `Cond56` ⇒ `c12_56` + `window_of_window12`, else
  `exc56_closed`; (9;3;27) by `nine_three_empty`.
- `Assembly63.lean` (33 lines): the open step closed (Q ≥ 1 from `ElevenT` by simp + omega; `Int.gcd_comm`).
- With N-B's `Shapes59.lean` as on ivory at 03:38 UTC (sha256 `b03bd966…`, no `sorry`, statements identical to
  the skeleton): full chain Shapes59 → Assembly59 → Assembly63 → Remaining2 → CheckNext, all exit 0, no
  "declaration uses sorry" (log `logs-legC.txt`). `CheckNext.lean` prints for `c12_59_holds`, `c12_63_holds`,
  `conj12_of_remaining2`: `[propext, Classical.choice, Quot.sound]`.
- `Remaining2.lean`: 27 fields (15 kept, lines 21–79 of `Remaining.lean` verbatim, checked by diff; 12 new
  verbatim from the sketch); `rows`, `in59`, `in63`, `toRemaining` are bare projections, `c12_59`/`c12_63` of
  `toRemaining` are `c12_59_holds R.rows R.in59` and `c12_63_holds R.rows R.in59 R.in63`; `Remaining2` has no
  field `c12_59`/`c12_63`.
- Deviations: none in statements. `eleven_split` and `window_of_window12` live in `Assembly59.lean`; `rows` etc.
  are named `Remaining2.rows`/`in59`/`in63` in namespace `F12S`. No proposed change to a frozen statement.
