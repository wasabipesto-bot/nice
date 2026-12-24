# NOTES-C0: the field `c12_0` ([C12], C12.0) discharged

**Status (2026-12-20 03:52 UTC, `date -u`): DONE.** `F12S.Next.c12_0_holds` has exactly the type of the field
`In59.c12_0`. Lean checks this by `Expr` equality in `CheckC0.lean`, and the theorem also plugs into the field through
`type_of%`. There is no `sorry`. Axioms: `propext, Classical.choice, Quot.sound`. No change of statement was needed.

## Files

| file | lines | sha256 | compile on eventeo (`~/research/f12s-p0/`) |
|---|---|---|---|
| `F12S/Next/C0.lean` | 511 | `d240d9ea…` | exit 0, about 26 s |
| `CheckC0.lean` | 23 | `6ed47a64…` | exit 0 (it imports `F12S.Next.Fields`) |

- **Imports.** `C0.lean` imports only `F12S.PropV`, for the length lemmas. It does not import `Next.Defs`, because
  it needs no new definition.
- **Namespaces.** The helper lemmas are in `F12S.Next.C0`. Only `c12_0_holds` is in `F12S.Next`.
- **Build directory.** `~/research/f12s-p0/` is a copy of `f12s-c70a`, including its `build/`. `mk.sh <Module>`
  compiles one file under the shared lock. `Next/Defs.lean` and `Next/Fields.lean` were copied there unchanged so
  that `CheckC0.lean` could be compiled.

## Proof outline (lemma names in `F12S.Next.C0`)

Notation: `m = b − 1`, `L = u + v`, `B = b^L`, `V = b^v`, and `D = (a − c)V + c`.

- **`two_run_eq`:** `m·n = aB − D`, from `ofDigits` of the two replicates.
- **`lw_eq`:** `u + v = Lw b` follows from `PropV.nice_len` and the length bounds (`5L − 3 ≤ b ≤ 5L`). It does not
  need `b ≢ 1 (mod 5)`.
- **`low_end` (`LowOK b c v`).** Take `y = n² mod V` and `z = n³ mod V`, and use `m·n + c = V·(a·b^u − (a − c))`.
  The digits are told apart by `word_inj`, which says that nice implies the positions of `n²` and of `n³` are
  injective and the two digit sets are disjoint.
- **`floor_key`:** from `Q·N = P·W − E`, `|E| < W` and `Q ∤ P`, it follows that `N / W = P / Q`. This is the
  carry bound.
  - **`sq_key`:** uses `W = b^(2L−j)` and `|2aBD − D²| ≤ 3m²BV < b³BV ≤ W` (`sq_err`), for `j ≤ u − 3`.
  - **`cu_key`:** uses `W = b^(3L−j)` and `|E| ≤ 7m³B²V < b⁴B²V` (`cu_err`), for `j ≤ u − 4`.
  - **`Q ∤ P`:** `not_dvd_top` proves it for `0 < a < m`.
  - **Position checks:** `lead0_le` shows that each position `2L − j` (or `3L − j`) is a real digit of the power.
- **`high_end` (`HighOK b a u` for `u ≥ 8`).** When `u ≤ 7`, `KGe` holds by convention.
- **The case `a = m`.** `top_floor` and `floor_key0` show that `n²` has top digits `m, m`, so `n` is not nice
  (`not_nice_top`). Without this case the field would not be provable through `HighOK`: for `a = m` the
  "forced digits" are 0s in `fracDig`.

## Guards: all pass

The guard file is `~/research/f12s-p0/scratch/GuardC0.lean` on eventeo. It is not delivered; it ran in about 46 s
with exit 0.

- **69 in base 10.** `Nice 10 69`, `digits = [9, 6]`, `Lw 10 = 2`, `jEnd 10 9 ≥ 1` and `kEnd 10 6 ≥ 1`.
- **The field, through the twins `jEnd` and `kEnd`.** Checked on every two-run `n` in bases 3–12 with
  `u + v ≤ Lw b + 1`. The digits of each `n` were also checked to be the stated two runs.
- **The mechanism.** For bases 3–50 with `u + v = Lw b`: if the word has no repeated digit, then
  `v ≤ jEnd b c` and `u ≤ kEnd b a`.
  - Only base 10 has such words (2 of them), so this test is mostly vacuous.
- **The floor identities of `sq_key`, `cu_key` and `top_floor`.** Checked for every `a` and `c` in bases 3–12 with
  `u, v ≤ 7`. This is the real test of the high end.

Nothing is left running.
