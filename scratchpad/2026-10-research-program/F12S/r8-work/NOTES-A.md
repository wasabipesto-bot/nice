# Notes of builder A, round 8 (newest leg first)

## Leg S7 (`R8STest`: T1 `test_sep`): IN PROGRESS (started 18:50 UTC)

**Proposed change (S7), T1 `test_sep` — false as frozen for small `f`:** the hypotheses allow any `f > 0` (with
`f·m − 1 ≤ T`, `1 ≤ T`), but `Err`'s second term is `√(M/7)·B/(f·M − 1)`, which is negative when `f·M < 1`; then `Err`
can be negative while `w − p > 0` (e.g. `w = .5`, `p = .43`, `f = 10⁻²⁰`, all other hypotheses satisfiable), so the
conclusion fails. The text needs `√m/(fm − 1)` decreasing and positive (`fM > 1`), which `Row55.OK` supplies as
`2 < f·9·10¹²`. Proved as `test_sep'` = frozen statement plus `(hfM : 2 < f * M55)` (decidable on the rows: it is a
conjunct of `Row55.OK`), and, by rule 3 until leg S3 is DONE, plus `(hS3 : S3Est w h p c (7 * Qp ^ 2 / M55))`
(the block and central estimates of divisor-ranks (1) for the mixed modes; definition in `R8STest`, see below).

## Leg S2 (`R8SVanish`): DONE (2026-12-23 18:45 UTC)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SVanish.lean` (imports `R8SDefs`, `R6Zero`, `Address`) | 91 | `d7d2db3602efe524b5a2b393b2efeffea4cab9d1144703d832c771e178afeed5` | 0 | 6.1 s | 6566 MB |
| `src/R8SCheckVanish.lean` | 6 | `87612f9f4bf10518c5695bf7d4acdc589c10deb87316b95fbd564be6f88476cf` | 0 | 4.5 s | 6510 MB |

Axioms of `vanish_sep`, `vanish_prog`: `[propext, Classical.choice, Quot.sound]`. S2 has no frozen statement in the
sketch; exported (names in no sketch): `trap_eq_one` (P = 1 on its plateau), `gM_real`, **`vanish_sep`** (for a
`CrossWin m x E ε A F lo hi`, `R·x² ≡ g (mod m)`, `w + h ≤ (E − 5)·g/m`, `k ∈ [lo, hi]`, `F k − εx²/m = t + g·j`,
`|t| + 2/(m+1) ≤ p − c`: `trap w h (R·j/M − (A + (E−5)/2)/M) · (1 − trap p c (shifted m x ε (F k) + t/2)) = 0`),
**`vanish_prog`** (the same along `k = k₀ + q·j`, `|j| < T`, in the form of T1's hypotheses `htd`, `hcong`, `hwin`,
with `d₀ + 2/(m+1) ≤ p − c`; T1's `hplat` `d₀ + 2g/M55 ≤ p − c` implies it since `m ≥ M55`).
Text: heavy-seven §2 "Then U(V(j))·(1−P(y(j))) = 0 … Corollary A … the same implication holds for this external
cube". `R` is taken with `R·x² ≡ g (mod m)` (`Lumen.Address.inverse`), equivalent to the text's `R·(s/g) ≡ 1 mod N`;
`y` is `shifted m x ε (F k) + t/2`, which differs from the text's `F/m + εs/m + t/2` by an integer (P periodic).

## Leg S0 (`R8SDefs`): DONE (2026-12-23 18:37 UTC)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SDefs.lean` (verbatim copy of `sketch/round8/R8SDefs.lean`) | 132 | `4c5ee6fdffc614e1ca9cae53af7442d970292829377964b7b3a7833fc9795cd6` | 0 | 5.2 s (18:36:22 UTC) | 6538 MB |
| `src/R8SCheckDefs.lean` (probe: `example (R : Remaining11) : Field55s := R.c12_55s`) | 11 | `c451cecf2478b79b03a6bfd40931eac79b02eb6c7b5e127bb2f44ec0b75bcf10` | 0 | 4.4 s | 6577 MB |

`build/R8SDefs.olean` exists. The probe compiles: `Field55s` is definitionally the package's field `c12_55s`.
Byte-identical to the sketch (`cp`); no theorem, no `sorry`.
