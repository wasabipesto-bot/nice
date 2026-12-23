# NOTES-F (round 7, builder F), newest leg first

## Legs 4 and 7 (rows at M = 10⁹; reassigned from builder D by the director, 2026-12-23 ≈ 17:58 UTC)

**Decision (leg 4): generalise, do not copy.** D's checker `R6Check69` (namespace `F12S.R6.C69`) has one global
`M = 16000000`, used in exactly four places: `sideOK` (PG (3), `SideOK`), `Z0N` (`Z₀ = ⌊M/e₊⌋`), the N2 part of
`n12OK` (`M/e₋ ≤ (S(fM − 1))²`, `1 ≤ 16b₀²(fM − 1)`) and `elimOne` (`e₊·cap·|poly| < M`). Everything else (`n4OK`,
`n5OK` — it sees `Z₀` only through the certificates `iZ`, `A1`, `V3`, `lZ` that `certOK` ties to `Z₀` —, `n6OK`,
`tabOK`, `tabsMatch`, `dirsEq`, `chordsAux`, `decode`) does not depend on M and is IMPORTED unchanged. The R7 files
(namespace `F12S.R7.C9`) define only the M-dependent pieces with a parameter `Mc : ℕ` (`Z0M Mc`, `n12OKM Mc`,
`n3OKM Mc`, `elimOneM Mc`, `n7OKM Mc`, `check69M Mc`), and the soundness is proved for every `Mc ≥ 16·10⁶` to
`Row.OKM Mc (decode pp r) r.surv`, instantiated at `M9` for the kernel runs. One checker, any instance.
**Where 16·10⁶ stays:** `sideOK` (D's, reused: `SideOK` stays at 16·10⁶ by design §2.1; this also gives
`2 < f·16·10⁶`, hence `fMc − 1 > 0`). **Where it becomes `Mc`:** `Z₀`, N2 (`S`, `b₀`), the root/log certificates of
`Z₀` (through `Z₀`), and the elimination bound — the same split as in B2.

## Leg 8 (`R7Field69big`: D1): DONE with B4 as an explicit hypothesis (compiled 2026-12-23 17:55:59–17:56:04 UTC, check 17:56:49 UTC)

**Statement form (first):** D1 is for builder E's guarded ledger `Ledger63'` (rule-5 change of `NOTES-E.md`;
`Cover63'` is in `R7Defs`). Because `build/R7LineM.olean` did not exist at 17:54:01 UTC (`date -u` on eventeo)
and E's notes did not say leg 5 DONE, the theorem is `field69big_of_ledger'_B4 : Ledger63' rows lines rows9 lines9
→ (hB4 : <the sketch's type of line_excludesM, verbatim, as a ∀>) → Field69big`. The final name
`field69big_of_ledger'` is NOT yet defined. **One line removes the hypothesis**, once `R7LineM` is DONE (add
`import R7LineM`):

    theorem field69big_of_ledger' {rows lines rows9 lines9} (h : Ledger63' rows lines rows9 lines9) : Field69big :=
      field69big_of_ledger'_B4 h (fun M hM l hok => line_excludesM M hM l hok)

(if E proves B4 under a primed name with added hypotheses, those must be derivable inside `stage34F`, which has
`u ≠ 0`, `1 ≤ l.N`, `l.b₀ < l.S` via `Line4.OKM`, and `1 ≤ l.r`). D2 `c12_63i_of_ledger'` (needs E's `R7Assembly`
C and the above) is not written: `R7Final.lean` waits for both.

B0b: private copy `line_okM_16F` (`simp only [Line4.OKM, Line4.OK, Nat.cast_ofNat]`), so stage 4 for `l ∈ lines`
uses `lines_ok` + B0b + B4 at `M = 16·10⁶`, not round 6's leg 15, as the design says. When E's `line_okM_16` is
built, the copy may be replaced by it (same statement).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7Field69big.lean` (imports `R7RowM`, `R6Arith`) | 116 | `3302e188426922851eb223b5c642c572326adf60349b9c0256d68ecf8e8bbd18` | 0 | 4.7 s | 6,553 MB |
| `src/R7CheckField69big.lean` | 5 | `4b246069c23e7cd684a2cb9cb5e9960ef308f02e71339d8de6274fbec75889f0` | 0 | 4.3 s | 6,521 MB |

Axioms of `line_okM_16F`, `stage34F`, `field69big_of_ledger'_B4`: `[propext, Classical.choice, Quot.sound]`.

Proof (design §2.4): `InTable` gives `rowTbl g d = some (s, bs)` and `1 ≤ Q` (the (6,12) clause has Q = 6); if
`(g,Q,t) ∈ ResidU`: `resid9` + `row_soundM M9`; else `complete` (divisibility by A1 `step_dvd`) + round 6's
`row_sound'` at `m ≥ 16·10⁶`. Then `stage34F`: `1 ≤ ρ` by `rN_pos`, so `1 ≤ cap D`, `cover` gives `D = (1, −N)`
and a retest of `lines` (B0b copy + `hB4` at 16·10⁶), of `lines9` (`hB4` at `M9`) or parity (A8 `no_4_4_4_8`).

Exported (names in no sketch): `line_okM_16F`, `stage34F`, `field69big_of_ledger'_B4`.
`set_option linter.unusedVariables false` (binder names in `hB4` kept as in the sketch).

## Leg 2 (`R7RowM`: B0a, B1, B2): DONE (compiled 2026-12-23 17:49:21–17:49:54 UTC, check 17:50:45 UTC)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7RowM.lean` (imports `R7Defs`, `R6Row`) | 255 | `5a7dcfdf59a98dae08b8d514633c30d508b5c520b93977ebfaf4a03f72de7b82` | 0 | 32.8 s | 6,642 MB |
| `src/R7CheckRowM.lean` | 5 | `58777b535085b5f470cec4ed6b8955895ec851ecf015c2889d3684a49ecc3cce` | 0 | 4.3 s | 6,521 MB |

Axioms of `okM_16`, `S_monoM`, `row_soundM`: `[propext, Classical.choice, Quot.sound]`. No `sorry`. Statements are
the sketch's (`R7Layer.lean`) verbatim; no rule-5 change.

- B0a `okM_16`: only `Row.constsM` differs from `Row.consts` up to unfolding (`((16000000 : ℕ) : ℝ)` vs the real
  literal): `simp only [Row.constsM, Row.consts, Nat.cast_ofNat]`, the rest `Iff.rfl`.
- B1 `S_monoM`: the round-6 proof with `16000000` ↦ `(M : ℝ)`; `0 < f` from `2 < f·M`, `0 < M`.
- B2 `row_soundM`: the round-6 `row_sound'` body. Where the constant 16000000 occurred: `master` (kept, with
  `16·10⁶ ≤ m` from `hM`, `hm`), `r1 : 2 < f·16·10⁶` (kept: from `SideOK`; `2 < f·M` derived from it for
  `S_monoM`), `hT2` (kept: needs only `m ≥ 16·10⁶`), `Row.Z₀` ↦ `Row.Z₀M M` (`Z₀ ≤ Z` from `M ≤ m`), `S_mono` ↦
  `S_monoM`, `Row.chords/costs/budget` ↦ `…M`, the elimination bound `< M` (closes by `omega` with `M ≤ m`).

Exported: nothing new (no helper declarations).
