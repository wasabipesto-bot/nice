# NOTES-V (leg V: discharge the field `propV` of `Inputs`)

## Result

`F12S/PropV.lean` (161 lines) proves `F12S.propV_holds : ∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Niceness.Nice b n`,
exactly the field `propV` of `Inputs` (same text as `F12S/Inputs.lean` line 26). No change to the statement was
needed: no extra hypothesis (n = 0 is handled inside: its word is empty and b ≥ 2).

- Compiled on eventeo in `~/research/f12s-v/` (made like `~/research/f12s-design/`: same `.lake/packages` links,
  `leanpath.txt`, toolchain), `Defs.lean` copied from the source of record and compiled first (exit 0), then
  `PropV.lean` exit 0, 2026-12-20 03:02 UTC (`date -u`), plain `lean -o` under `flock ~/research/pr-lean.lock`.
- `CheckV.lean` (exit 0, 03:03 UTC, log `~/research/f12s-v/logs/checkv.log`): axioms of `F12S.propV_holds` =
  [propext, Classical.choice, Quot.sound]. Also an `#eval` cross-check: no n < 2000 is nice in bases 2, 3, 6, 7, 11;
  the only nice n < 2000 in base 10 is 69. `PropV.lean` itself checks `Nice 10 69` by `decide`.
- grep: no sorry/admit/axiom/native_decide/opaque/implemented_by/unsafe in `PropV.lean`.

## Proof as formalised (follows XII14 §5 / C12.23, no gap found)

- (i) 5 | m: `nice_len` (length of the word = b) plus the four length bounds 2ℓ−1 ≤ ℓ(n²) ≤ 2ℓ, 3ℓ−2 ≤ ℓ(n³) ≤ 3ℓ
  with ℓ = len n ≥ 1, then `omega`.
- (ii) m ≡ 2 (mod 4): word sum ·2 = b(b−1) (Perm.sum_eq + own `range_sum_two`), `Nat.modEq_digits_sum` with
  b % m = 1, reduce mod 2; n²+n³ = n·(n(n+1)) even, S = 8k²+10k+3 odd for m = 4k+2.

## Reuse

`len_sq_ge`, `len_sq_le`, `len_cu_ge`, `len_cu_le`, `nice_len` copied unchanged from `F12/conj12p/F12/Digits.lean`
(namespace `F12S.PropV` here; no import of that package). Mathlib: `Nat.modEq_digits_sum`, `Nat.lt_digits_length_iff`,
`Nat.digits_length_le_iff`, `Nat.even_mul_succ_self`.

## Declarations added

Namespace `F12S.PropV` (helpers + `propV_holds`) and the alias `F12S.propV_holds`. No existing file was edited.
Wiring the theorem into `Inputs` (e.g. a constructor taking 18 fields) is left to role X if wanted.

## Left / running

Nothing left for this leg. Nothing of mine is running on eventeo or ivory.
