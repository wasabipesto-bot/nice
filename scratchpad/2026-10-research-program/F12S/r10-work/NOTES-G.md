# Builder G, round 10: notes (newest leg first)

## L15 final step — M3: `c12_32_R10 : Field32` with NO hypothesis — DONE (03:04 UTC)

- After the 02:15 reboot, I compared every `R10*.lean` on eventeo with ivory's `src/` by sha256: all equal, and every
  module has its `.olean`. Nothing was recompiled except my two files.
- `R10F3Final.lean` now imports E1 `R10E1Class`, E3 `R10E3Even`, E4 `R10E4Last`, O1 `R10O1Class`, O2 `R10O2CaseI` and
  O3 `R10O3CaseII`, and ends with the frozen F1 `even_ends`, F2 `odd_ends` and F4 `c12_32_R10`. It is 201 lines,
  sha256 `78eeaa90f272620a92d7d975f0de0e25204962064d97ef52a045cff4b0da186c` (same on ivory and eventeo). Compiled
  03:02:24–03:02:30 UTC, exit 0, 6.8 s, 6,613 MB, no `sorry`.
- `R10CheckM3.lean` is 31 lines, sha256 `69d6beb92923f8cf57dcb71d41565b02995b97ff5ff7bf95d2267e2b7410bd4d`. Compiled
  03:04:17–03:04:22, exit 0. The axioms of `c12_32_R10`, `even_ends`, `odd_ends` and `field32_of_ends` are
  `[propext, Classical.choice, Quot.sound]`. Two checks tie `Field32` to the package:
  - `Remaining11.c12_32`'s type is Expr-equal to `Field32`'s body;
  - an `example` proves by `rfl` that the field's type equals `Field32`.
- The manifest is `F12S/r10-work/MANIFEST-R10.txt`. It lists 36 R10 modules in dependency order, the check files,
  and the `set_option` lines.

## L15 — `R10F3Final` (F1, F2, F3; F4): STAGE 1 DONE, M3 PENDING (other legs)

- File `F12S/r10-work/src/R10F3Final.lean`, 181 lines, sha256 `a4dabc8c8a1ea5af2e43db0fe46b684eff0add6b5dee18998bbc3f590fc7cd41`.
  Imports `R10Z1Lem5`, `R10E2Odd`, `R8SFinal` (for `not_JGe_zero`, `not_KGe_top`, `not_JGe_top`, `KGe_mono`: audit N1).
- Compile 01:52:52–01:52:59 UTC, exit 0, 7.7 s, 6,587 MB, no `sorry`. Check `R10CheckF3.lean` 01:54:00–01:54:04, exit 0:
  axioms of `field32_of_ends`, `f1_even_ends_h`, `f2_odd_ends_h`, `c12_32_R10_h`: `[propext, Classical.choice, Quot.sound]`.
- **F3 `field32_of_ends`: DONE, no hypothesis beyond its frozen one.** Ends: J(0) ≤ 1, J(m) ≤ 2, K(m) ≤ 7 (R8SFinal),
  even `< Eeven`, odd `< Eodd`; two even digits in [1, m) by Z1 (v₂(4P) = 2); every other pair fails the length
  count by omega (P odd).
- **Stage 1 (rule 6):** `f1_even_ends_h` (hypotheses: frozen E1, E3, E4; E2 is `even_oddq`), `f2_odd_ends_h`
  (O1, O2, O3), `c12_32_R10_h : Field32` from all six. Who discharges: E1 A (L8, DONE 01:44), E3 C (L10), E4 F (L11),
  O1 D (L12, DONE 01:50), O2 E (L13), O3 B (L14).
- **Final step (M3), to do when E3, E4, O2, O3 are DONE:** add to `R10F3Final` the imports `R10E1Class`, `R10E3Even`,
  E4's module (name as in F's notes), `R10O1Class`, `R10O2CaseI`, `R10O3CaseII`, and
  `even_ends hP hP4 := f1_even_ends_h even_class even_evenq even_last hP hP4`,
  `odd_ends hP hP4 := f2_odd_ends_h odd_class odd_caseI odd_caseII hP hP4`,
  `c12_32_R10 : Field32 := field32_of_ends (fun _ hP hP4 => ⟨even_ends hP hP4, odd_ends hP hP4⟩)` (frozen names and
  types of the sketch). Then compile `R10CheckM3.lean` (written, not yet compiled: `#check`, `#print axioms`,
  `example (R : Remaining11) : Field32 := R.c12_32`, and Expr equality of `Field32`'s body with the field type).

## L7b — `R10X5bPar` (X5b `sq_mass_par`, Amendment 1): DONE

- File `F12S/r10-work/src/R10X5bPar.lean`, 121 lines, sha256 `d77e99eab87577dbcff8a47cd87174dfd5e535e1ba20999d1828d2afd1234e1f`.
  Imports `R10X4Sq` (builder E, DONE; compiled against its sha256 `12d0fb35abfac491…`). Uses E's `x5_gen` with
  `φ(h) = F(h/b)·x5b_g h`, `κ = (1 + 1/√2)/2`. Helpers: `x5b_g`, `x5b_g_nonneg`, `x5b_g_two`, `x5b_g_pair`,
  `x5b_g_par`, `x5b_F_par` (`Σ_k F(t + k)·γ(y + k) = (1 + 1/√2)/2` exactly).
- Compile: 01:44:07–01:44:13 UTC, exit 0, 6.2 s, 6,569 MB, no `sorry`. Check `R10CheckX5b.lean` 01:48:36–01:48:41,
  exit 0: axioms `[propext, Classical.choice, Quot.sound]`. Statement copied verbatim from `R10Amend1.lean`.

## L9 — `R10E2Odd` (E2 `even_oddq`): DONE

- File `F12S/r10-work/src/R10E2Odd.lean`, 300 lines, sha256 `290e454303842536c59e033146368a279cb1c48df8054684f4611b2be7aa77e9`.
  Imports `R10Defs` only. Helpers (`e2_` prefix): `e2_cube_inj` (cube–cube distinctness from `hend` via
  `HighOK`/`LowOK`, audit N2), `e2_A`, `e2_lab`, `e2_block`, `e2_shift`, `e2_diff`, `e2_tri`, `e2_cong1`, `e2_cong2`,
  `e2_num`, `e2_facts`.
- Compile: 01:37:17–01:37:29 UTC, exit 0, 11.8 s, peak 6,632 MB, no `sorry`. Check `R10CheckE2.lean`
  01:39:54–01:39:58, exit 0: axioms `[propext, Classical.choice, Quot.sound]`; type as frozen.
- Proof in exact integers: labels `= ⌊b·(A mod m³)/m³⌋`; F (4) and the left-end congruence are `linear_combination`
  identities (m = 4P, X = 8Y); the pair-failure contradiction needs only `V < K` and `12(V + K) < m³`
  (V = 8(e+16)m(m+1), K = 32m²(q(e+8) − 2) − 64m) at m ≥ 16·10⁶. Uses P odd (from prime) for the length count
  `P + 281 ≤ 2·Eeven P`. Statement frozen, unchanged.

## L7 — `R10Z1Lem5` (Z1 `xii2_lemma5`): DONE

- File `F12S/r10-work/src/R10Z1Lem5.lean`, 107 lines, sha256 `01f284732a269b402aae4052786b9b51a844c5fbcec2d1a6275a35335e6d2bc4`.
  Imports only `F12S.PropV` (for `nice_sum`). Helpers: `z1_two_adic`, `z1_fac`.
- Compile on eventeo (`~/research/f12s-r6`, `compile.sh`): 01:10:55–01:11:01 UTC, exit 0, 5.6 s, peak 6,544 MB.
  Warnings only (unused hypotheses of the frozen statement, a `<;>` lint).
- Check `R10CheckZ1.lean` (type against the frozen statement + axioms): 01:13:21–01:13:26, exit 0.
  Axioms: `[propext, Classical.choice, Quot.sound]`.
- **Is the frozen Z1 what the text proves?** Yes. I read XII2 §1 (Lemma 5 and its proof) and XII14 Corollary 4 in
  full. The text proves Lemma 5 from `4 ∣ m`, `a`, `c` even and `n` nice alone (the conclusion is even stronger:
  `e ≥ 3` and `2v₂(n) = e − 1`). The frozen statement only adds hypotheses (`16·10⁶ < m`, `a ≠ 0`, `c ≠ 0`,
  `a ≠ c`, `a, c < m + 1`, `1 ≤ u`); the Lean proof uses none of them except `1 ≤ v` (n ≠ 0; not even needed
  mathematically). No prime, no correction. The proof follows the text: digit sums mod `m` (`Nat.modEq_digits_sum`),
  `2S = m(m + 1)`, reduce mod `2^e`, compare 2-adic valuations of `2^(2k)·odd` and `2^(e−1)·odd`.
