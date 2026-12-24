# NOTES-C55n: discharge of the field `c12_55n` (DESIGN-C55.md §5), role P55n

**Status (2026-12-20 04:05 UTC, `date -u`): `c12_55n_holds` PROVED with exactly the type of the field
`In55.c12_55n`.** No obstacle, no change of statement, no proposed change to a frozen definition.

## Arithmetic at the smallest m (exact integers)

- Needed by `nine`: 7000·H ≤ R with m = 9·R·H, i.e. 63,000·H² ≤ m.
- At H = 10,560: 9·7000·10,560² = 7,025,356,800,000 < 9,000,000,000,000. It holds for every H ≤ 11,952
  (⌊√(9·10¹²/63,000)⌋ = 11,952), as DESIGN-C55 §0 says.
- At m = 9·10¹², H = 10,560 (if it divided m): R = m/(9H) ≥ 94,696,969 ≥ 73,920,000 = 7000·H.
- In Lean (`size55`): R < 7000·H would give m = 9·R·H ≤ 9·7000·10,560² < 9·10¹².

## Files (written by P55n only)

| file | lines | sha256 |
|---|---|---|
| `Lumen/Hit.lean` (copied unmodified) | 266 | `1253ecde2d20970d9f84b09335fb680bd7dc729498013c693042d461dc66f14d` |
| `F12S/C55/C55n.lean` | 156 | `26d40da70bfc92d80c7d1ee5515e0bd57761f8a316610b132e4158229c2d8b5d` |
| `CheckC55n.lean` | 15 | `b48bedb4d93ea0346bd4f00f0b8febd3740ccc9f8be0bb7853df9cc68886d839` |

The hash check of `Hit.lean` matches three ways:
- the working copy `~/projects/niceness-conjectures/contrib/lumen/divisor-ranks/Hit.lean`;
- the prefix in DESIGN-C55.md §5 (`1253ecde…`);
- the file on eventeo after transfer.

`Hit.lean` imports only Mathlib, so no other contributed file was needed. Its compile printed the contributor's own
`#print axioms` lines: `hit`, `collision`, `nine` → `[propext, Classical.choice, Quot.sound]`.

`Lumen/SHA256SUMS` is an existing file and was NOT edited. Whoever owns it should add the `Hit.lean` line above.

## Build (eventeo `~/research/f12s-p55n/`)

- Made like `~/research/f12s-p56/`: lakefile, manifest, toolchain, `leanpath.txt`, `.lake` links.
- `build/` is a symlink tree (`cp -rs`) of `~/research/f12s-na/build`, plus our own oleans.
- `mk.sh Module …` compiles one file at a time under `flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean`.
  Logs are in `logs/`.

All compiles exited 0, in this order (UTC):

| file | time | note |
|---|---|---|
| `Hit` (`lean -o build/Hit.olean Lumen/Hit.lean`) | 04:03 | |
| `F12S.C55.Defs` | 04:03 | copied as it stood on ivory at 04:01, sha256 `bda7bc3b…`; one unused-variable warning, not mine |
| `F12S.C55.C55n` | 04:04 | no warnings |
| `CheckC55n` | 04:04 | |

**If role X changes `F12S/C55/Defs.lean`** (definitions `m6`, `Window20` or the field `c12_55n`), recompile
`C55n` and `CheckC55n` against the new file. The proof uses only:
- `m6`, which it unfolds to `ordCompl[3] (ordCompl[2] m)`;
- `Window20`;
- the field's type;
- `lab`, `Z_eq_lab`, `Rel`, `gN`, `ElevenT`.

At 04:05 UTC `NOTES-C55.md` did not exist yet (no "C55 skeleton compiled" line). The `Defs.lean` used is the split
file already in `F12S/C55/`, not a sketch copy.

### What `CheckC55n.lean` checks

- `example (N : In55) : In55 := { N with c12_55n := c12_55n_holds }`, so the type is the field's.
- It prints the axioms:
  - `c12_55n_holds`, `split55`, `classes_of55`, `odd_X55` → `[propext, Classical.choice, Quot.sound]`;
  - `size55`, `Zr_eq_lab` → `[propext, Quot.sound]`.
- There is no `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by` or `unsafe` in the files.

## Proof (DESIGN-C55 §5)

- **`split55`** (for 0 < m, 9 ∣ m):
  - m = 2^e·n₂ and n₂ = 3^f·m₆, by `Nat.ordProj_mul_ordCompl_eq_self` twice. `Nat.not_dvd_ordCompl` gives 2 ∤ n₂
    and 3 ∤ m₆, and 2 ∤ m₆ because m₆ ∣ n₂.
  - 9 ∣ n₂ (prime to 2^e), so 9 ∣ 3^f (prime to m₆): 3^f = 9t.
  - Then R = 2^e·t and m = 9·R·m₆.
  - If R > 1: e > 0 gives 2 ∣ R. If e = 0, then R = t ∣ 3^f, so t = 3^k with k ≥ 1, and 3 ∣ R.
- **`size55`**: the arithmetic above.
- **`classes_of55`**:
  - gcd(m, x²) = 9 gives 3 ∣ x; take y = x/3.
  - The five g = 9 triples of `ElevenT` are (1, 27), (1, 54), (2, 27), (2, 54) and (3, 27). With τ = ±|τ| and
    e = ±1, they are exactly the five disjuncts of `RankHit.classes`.
  - So every g = 9 class is covered, (9; 3; 27) included.
- **`odd_X55`**: 2 ∣ R gives 2 ∣ m. Then 2 ∣ x³ gives 2 ∣ x, so 2 ∣ gcd(m, x²) = 9, which is absurd.
- **`Zr_eq_lab`**: `RankHit.Z` and `HeavyNine.Z` have the same body, so the two are equal by `rfl` after unfolding.
  `Z_eq_lab` (C70 Bridge) then gives `lab`.
- **`c12_55n_holds`**:
  1. Bézout (`Nat.isCoprime_iff_coprime`) gives 6z = 1 + m₆·w.
  2. Then `nine` with H = m₆ and R as above. R > 1 because 7000·H ≤ R and H ≥ 7.
  3. Its l, l + 2R give the `Window20` pair.

## Remarks

- These hypotheses of the field are not used: 1 ≤ x < m. Coprimality of (Q, A) is not a hypothesis of the field,
  and the proof does not need it.
- The window m/20 is exactly `nine`'s conclusion (20·(l + 2R − a) < m), so nothing is lost.

## Rule log

- Every compile ran on eventeo under the shared lock at `nice -n 10`, one process at a time.
- On ivory: reading and writing only, apart from one `python3 -c` integer check of the threshold.
- Nothing was written under `/tmp`. `keep-up.*` was not touched.
- Nothing of P55n is running on eventeo or ivory.
