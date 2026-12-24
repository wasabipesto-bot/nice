# NOTES-C56: discharge of the field `c12_56` (DESIGN-NEXT.md Part 2, item 1), role P56

**Status (2026-12-20 03:39 UTC, `date -u`): `c12_56_holds` PROVED with exactly the type of the field
`In59.c12_56`.** No obstacle, no change of statement, no proposed change to a frozen definition.

## Files (written by P56 only)

| file | lines | sha256 |
|---|---|---|
| `Lumen/Large.lean` (copied unmodified) | 190 | `1d9fdcf716d7a2650a297ca90b67be0d0a3268d4256073b8655bc28bd3f06cfc` |
| `Lumen/Combine.lean` (copied unmodified) | 47 | `6e63989f5bc1c01fc5a12ea8fa07816e93b49ce73f54a119439a4e1810943043` |
| `F12S/Next/C56.lean` | 161 | `e784b9ec4a9f5a6847ad5b8df98cfc54191c9a29aac1a763e16efea58fe8924c` |
| `CheckC56.lean` | 13 | `25837c521aa54de2322ffb90098c9eaf6a0798b0b20f1cb606792667a8179952` |

Hash check of the copies: identical to the working copy
`~/projects/niceness-conjectures/contrib/lumen/nine-translates/{Large,Combine}.lean`, to the prefixes in
DESIGN-NEXT.md Part 2 item 1 (`1d9fdcf7…`, `6e63989f…`), and to the files on eventeo after transfer. The package's
`Lumen/Translate.lean` is byte-identical to the working copy (`670c8902…`). `Lumen/SHA256SUMS` is an existing
file and was NOT edited: whoever owns it should add the two lines above.

## Build (eventeo `~/research/f12s-p56/`)

Made like `~/research/f12s-c70a/` (lakefile, manifest, toolchain, leanpath, `.lake` links); `build/` holds symlinks
to the compiled package in `~/research/f12s-c70a/build` (one search root, since Lean resolves the `F12S` prefix
in the first root that has it) plus our own oleans. `mk.sh Module …` compiles one file at a time under
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`. Logs in `logs/`.

All exit 0, in order: `Large` (03:36), `Combine` (03:36), `F12S.Next.Defs` and `F12S.Next.Fields` (the files of
role N-A, copied as they stand at 03:39, `e6863228…`, `8561392b…`), `F12S.Next.C56` (no warnings),
`CheckC56` (03:39 UTC). Before the split existed, C56 was first compiled against a scratch copy of §1 of
`sketch/Next.lean` (identical definitions); then recompiled against the real `Defs.lean`.

`CheckC56.lean` checks `example (I : In59) : In59 := { I with c12_56 := c12_56_holds }` (so the type is the
field's) and prints: `c12_56_holds`, `split56`, `classes_of56`, `odd_X` depend on
`[propext, Classical.choice, Quot.sound]`. No `sorry`, `axiom`, `native_decide`, `opaque`, `unsafe` in the files.

## Proof (as the blueprint, `sketch/C56.lean`)

- `split56` (the written divisor split of nine-translates/NOTES.md): U = m/9 ≥ 1 777 778;
  `Nat.exists_eq_pow_mul_and_not_dvd` twice gives U = 2^a·3^b·H with 2, 3 ∤ H.
  - 2^a·3^b ≥ 2: D = 2^a·3^b. The prime p ∤ 6 of `Cond56` divides H (coprime to D), and p ≠ 5 (5 ∤ m), so
    H ≥ p ≥ 7. Certificate: 2 ∣ D or 3 ∣ D (a or b positive), `Coprime H D`.
  - 2^a·3^b = 1: D = minFac U, H = U/D. H ≠ 1 because U is not prime; minFac U ≤ minFac H ≤ H, so
    U = D·H ≤ H² and H ≥ 1334 (1333² = 1 776 889 < U): the second certificate is vacuous. `Coprime 6 H` since H ∣ U.
- `classes_of56`: gcd(m, x²) = 9 ⇒ 3 ∣ x, y = x/3; |T| ∈ {27, 54} ⇒ T = 27e or 54e, e = ±1; the four (Q, |T|) of
  `NineCls` are the first four disjuncts of `HeavyNine.classes`.
- `odd_X`: 2 ∣ D ⇒ 2 ∣ m; 2 ∣ x³ ⇒ 2 ∣ x ⇒ 2 ∣ gcd(m, x²) = 9, absurd.
- `c12_56_holds`: Bézout (`Nat.isCoprime_iff_coprime`) for 6z = 1 + Hw and Hu = 1 + Dv, then
  `nine_translates`, then `Z_eq_lab` (C70 Bridge).

## Remarks

- The hypotheses 1 ≤ x < m of the field are not used (the collision theorem needs none).
- The field concludes `Window12` (the m/12 window), and that is what is proved. The step from the window to the
  ends is not part of this field: it is `window_of_window12` + `not_long_of_window` in the assembly (role N-A/N-B).
- Nothing of P56 is running on eventeo or ivory.
