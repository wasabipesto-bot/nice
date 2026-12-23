# Notes of builder C, round 6 (newest first)

## Leg 14, leaves half: DONE (2026-12-23 18:17 UTC) — `cover69 : Cover leaves69` in `src/R6Leaves69.lean`

- **Generator (ours):** `gen/genleaves.py` (port of the referee's `cert.c`: same case filter, same `ok`, same depth-first
  bisection), run on eventeo 17:30:38–17:35:53 UTC (`nice -n 10`, one process): **6,416 cases, 11,273 leaves** (as
  referee A), in 20 non-empty blocks of the 32 of `blocks69` (12 are empty: a = 0 or a not prime to h). Data files `src/R6Leaves69_D3`, `_D4`, `_D9` (one `def lv_<h>_<m2|p2>_<a> : List Leaf`
  per block) and `R6Leaves69_D` (`leaves69` = the 32 block lists concatenated in the order of `blocks69`). Compiled
  17:37–17:39 UTC: exit 0, 5.3 / 7.1 / 29.8 / 4.3 s, peaks 6.5 / 6.6 / 7.2 / 6.5 GB.
- **Proof files** `gen/splitproofs.py` (ours): `R6Leaves69_1` (h = 3, 4), `_2` (the empty h = 9 blocks), `_3` … `_14`
  (one non-empty h = 9 block each). Per block: `chk_<b> : lv_<b>.all Leaf.check = true`, `blk_<b> : lv_<b>.all
  (fun L => L.blk == b) = true`, `cov_<b> : coverChain (caseBlock …) lv_<b> = true`, each `decide +kernel`. Then
  `R6Leaves69.lean`: `filter_blk` (filter of a one-key list), `blocks69_eq`, and **`cover69 : Cover leaves69`** (what
  `Ledger69.cover` takes, with `leaves := leaves69`).
- A first layout (coverage on `leaves69.filter …` inside the kernel) peaked at 8.1–8.6 GB per file: replaced by the
  per-block form above. All compiled through `compile.sh` (files 6–14 and `R6Leaves69` by `gen/runleaves.sh`, one
  at a time, 18:04–18:17 UTC), every exit 0, no warning, no `sorry`: files 1–14 wall 27.0 / 66.8 / 24.2 / 23.7 / 24.9 /
  26.1 / 25.0 / 27.9 / 25.2 / 26.7 / 26.0 / 26.9 / 26.8 / 26.9 s (each includes ≈4.4 s import), peaks 6.9–7.6 GB
  (max 7,603 MB); `R6Leaves69` 15.2 s, 6,597 MB. **Total ≈ 7.8 min of compile for the leaves (≈ 6.7 min kernel),
  data files included.** `#print axioms cover69`: `[propext, Classical.choice, Quot.sound]` (no `Lean.ofReduceBool`,
  no `Lean.trustCompiler`). Lines/sha256 (first 16): `_D3` 326 `670efc70`, `_D4` 1,201 `5823980d`, `_D9` 9,825
  `78eeec16`, `_D` 42 `cefa0802`, `_1` 62 `f414585a`, `_2` 29 `86c96c19`, `_3`…`_14` 9 lines each, `R6Leaves69` 41
  `b2342665e026cacb`. Source of record: `src/` (identical to eventeo, checked by sha256), scripts in `gen/`.
- **For leg 15:** `import R6Leaves69`; `Ledger69 rows lines leaves69` takes `cover := cover69`.

## Leg 13, I2 `leaf_sound`: DONE (2026-12-23 17:29 UTC); frozen statement unchanged (textual compare: identical)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6DiagId.lean` (Mathlib only: `diag_ident`, `diag_err`, `fract_shift`) | 110 | `84e6b2687330d627ebdf8f4122f5d864017b5373bb5ca3a15a7ed00031ee2e04` | 0 | 16.6 s | 6,656 MB |
| `src/R6DiagArith.lean` (imports `R6Diag`: `okCert_spec`, `caseOK_spec`, `check_spec`, `case_N`, `case_g`, `case_Ycop`, `leaf_int`) | 355 | `3a04f1af54c343cb2190fc6ffa307f5550ce1cd4842be18bb2accc4a9d15bfcf` | 0 | 11.6 s | 6,719 MB |
| `src/R6DiagSound.lean` (imports `R6DiagArith`, `R6DiagId`: `fract_emod`, `fract_fract_add`, `two_oK`, `oK_nonneg`, `rho_bound`, `collide`, **`leaf_sound`**) | 335 | `c0ffbdf77da767c0c899d52ada0d7f57e2df70504a4d8712f81c0142a64393ab` | 0 | 41.8 s (17:27 UTC) | 6,974 MB |
| `src/R6CheckDiagSound.lean` | 9 | `492d751ac40a6de774403a3f190cfa71064286cb0265877e42a329178d5edf5c` | 0 | 4.3 s | 6,514 MB |

Axioms of `leaf_sound`, `leaf_int`, `case_g`, `diag_ident`, `diag_err`, `collide`: `[propext, Classical.choice,
Quot.sound]`. No `sorry`, no `set_option` except `linter.unusedVariables`. `Leaf.check` body NOT changed.
Route as planned in the leg-13 entry below: the filter forces gcd(m, x²) = 4 (`case_g`) and B′ ≡ B (mod h)
(`case_Ycop`); exact identities in ℝ checked by `field_simp; ring` after the cases z = ±2, ε = ±1 (`diag_ident`, also
tested in exact rationals at 200 random points first); `okCert` read through named pieces (`oV`, `oAp`, `oJh`, …,
`okCert_spec` by unfolding); the collision via `Lumen.Address.lift`, `transfer`, `lemmaA`, `Window.disjoint`
(`collide`). Exported names for others: `okCert_spec`, `check_spec`, `caseOK_spec`, `leaf_int`, `collide`.

## Leg 13 (`R6Diag`): PARTLY DONE (16:39 UTC) — I1, `Leaf.check`, `Cover` done; I2 `leaf_sound` NOT started in Lean

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R6Diag.lean` (imports `R6Arith`, `R6LedgerDefs`) | 384 | `92bc683505dafa1f1b3576c5c564e42e4dd32a1f28dd254b41a000db721bc011` | 0 | 36.1 s (16:35:45 UTC) | 6,662 MB |
| `src/R6CheckDiag.lean` | 9 | `157cacaaecddc70c90a7dd1e7665ee76f1c4b1c7d1c046a8ab7c3c0d96a0f597` | 0 | 4.3 s (16:39:08 UTC) | 6,518 MB |

Axioms of `diag_h`, `chainFrom_sound`, `coverChain_sound`, `cover_sound`, `mem_cases69`: `[propext, Classical.choice,
Quot.sound]`. No `sorry`. (Most of the 36 s is `interval_cases` in `odd_div288`.)

- **I1 `diag_h`: proved, frozen statement unchanged.** Needs no `Long` and no `d`: d ∣ 16 from g = 4
  (`d_dvd16`), e ∣ 16Q², hh ∣ r·e ∣ 32Q², Q·s·q = hh·A with q = y² ± y + 1 odd.
- **`Leaf.check`** (type `Leaf → Bool`, as the sketch): `caseOK h Nres a z B` (the case filter of the referee's
  `cert.c` `main`: h ∈ {3,4,9}, Nres < 4h³, 0 < a < h coprime, z = ±2, B < h, 4 ∣ hN, x₀ = z + a·Nres even,
  gcd(hN/4, Y₀, h) = 1, A = QE′/(4h) integral and prime to Q (Q = 4 at h = 4, else 3), h ∣ B·Y₀ + c₀) ∧ ε = ±1 ∧
  2 ≤ j ≤ 50000 ∧ lo ≤ hi ∧ `okCert` (the three inequalities of `cert.c` `ok`, cleared by 2MSh³, same reductions).
- **`Cover leaves`** := `leaves.all Leaf.check = true ∧ ∀ b ∈ blocks69, coverChain (caseBlock b…) (leaves.filter
  (·.blk == b)) = true`. Exported for leg 15: **`cover_sound`** (`Cover leaves → k ∈ cases69 → lo0 ≤ t ≤ sTop →
  ∃ L ∈ leaves, L.key = k ∧ L.check = true ∧ L.lo ≤ t ≤ L.hi`, t real) and **`mem_cases69`** (`caseOK h n a z B →
  ε = ±1 → (h,n,a,z,B,ε) ∈ cases69`). Other exported names: `cM cS qOf cx0 cc0 cpsi cE cY caseOK okCert Key Leaf.key
  Leaf.blk lo0 (= 268435 = ⌊MS/10⁹⌋) sTop (= 2²⁴) caseBlock cases69 blocks69 chainFrom coverChain chainFrom_sound
  chainFrom_sub coverChain_sound`.

**Leaf format for leg 14 (exactly):** `Leaf` literal `⟨h, Nres, a, z, ε, B, lo, hi, j⟩` (field order of the
structure). Order: blocks in the order of `blocks69` (h = 3, 4, 9; z = −2, 2; a = 0 … h−1); inside a block, cases by
`n` ascending, then `B` ascending, then ε = −1 before ε = 1 (= `caseBlock`); inside a case, leaves by `lo` ascending,
first `lo ≤ 268435`, each next `lo ≤` previous `hi`, last `hi ≥ 16777216` (cert.c's depth-first bisection gives
exactly this). Discharge: `Cover leaves69` as `⟨all, fun b hb => …⟩`; `List.all_append` splits the first conjunct
into chunks of ≤ 1,500 leaves (`decide +kernel` each); for the second, `simp only [blocks69, List.flatMap, …]` to the
32 blocks and one `theorem blk_h_z_a : coverChain (caseBlock h (z) a) (leaves69.filter (fun L => L.blk == (h, (z : ℤ),
a))) = true := by decide +kernel` per block. Our script `gen/leafprobe.py` (port of `cert.c`) writes leaves in this
format (`python3 -I leafprobe.py 9 2 1` = one block).

**Measured** (eventeo, through `compile.sh`, whole file incl. ≈4.4 s import): 711 leaves (first 100 cases per h)
`all Leaf.check` by `decide +kernel`: 13.5 s, 7,184 MB → **≈13 ms per leaf**, ≈0.9 MB per leaf; the largest block
(9, 2, 1): 486 cases, 797 leaves, `all check` + its `coverChain`: 26.9 s, 7,649 MB. So 15,000 leaves ≈ 3.3 min of
kernel in all; h = 9 blocks ≈ 25 s each. (Probe file deleted after measuring.)

**Left: I2 `leaf_sound`, frozen statement (I think it is TRUE as stated with this `Leaf.check`; no change proposed):**
```
theorem leaf_sound (L : Leaf) (hc : L.check = true) {m x : ℕ} (hm : 16000000 ≤ m) (hm9 : m ≤ 10 ^ 9)
    (hcase : m % (4 * L.h ^ 3 * L.h) = L.h * L.Nres ∧ (x : ℤ) = L.z + L.a * (m / L.h))
    (hlam : (L.lo : ℝ) / (16000000 * 2 ^ 24) ≤ 1 / (m : ℝ) ∧ 1 / (m : ℝ) ≤ (L.hi : ℝ) / (16000000 * 2 ^ 24)) :
    (L.ε = 1 → ¬ KGe (m + 1) x (bar m)) ∧ (L.ε = -1 → ¬ JGe (m + 1) x (bar m))
```
Plan (why it is true without extra hypotheses): with N = m/h (h ∣ m from hcase), N ≡ Nres (mod 4h³). The filters
force gN m x = 4 (no odd prime divides both, since x ≡ ±2 mod N and 3 ∣ x is excluded by gcd(hN/4, Y, h) = 1; 2-part:
h odd ⇒ 4 ∣ N ⇒ x ≡ 2 mod 4; h = 4 ⇒ N even (x₀ even) and Y odd ⇒ v₂(x) = 1) and gcd(Y, h) = 1, so the actual
B = 4(R − 1)/N (R from `Lumen.Address.inverse`; N ∣ 4(R−1) as in PG §5) is ≡ L.B mod h. Then: (i) the exact
identities (real, `field_simp`/`linear_combination` with z² = 4): phase − εx²/m = 4J + v/h² + σ; F/m + εx²/m =
V/h³ + δ; 4RJ/m = A′/h³ + δ − ε(4 + 2za/h + 4λ)λ − lλ (all three checked by hand, design Part 5); (ii) V, A′ ≡ the
check's residues mod h³, v equal, J ≡ Jh mod h (polynomial congruences in N); (iii) |δ − z³Kλ| ≤ (12j+12)/M,
|σ| ≤ (8j+18)/M, |z³Kλ − D| ≤ 8K(hi−lo)/(2MS); (iv) okCert ⇒ z′ ∈ (1/M, 1−1/M), z′ + l ∈ (0,1), {4RJ/m} ∈
(38/M, .4 − 38/M) ⇒ `Lumen.Address.Inside` for A = 1 (ε = 1, arc [1, E−4]/M′) resp. A = 3 (ε = −1); (v)
`Lumen.Address.transfer` + `lemmaA` give digit = square at an address of the window, against `Window.disjoint` from
`Lumen.Address.high`/`low` (k = εj ∈ [2, E−5] resp. [−E, −1] since j ≤ 50000 < E − 5). Estimate 400–600 lines,
1.5 legs.

**Rule log (leg 13):** compiles only through `~/research/f12s-r6/compile.sh`. One mistaken command of mine
(`cat > /dev/null; ssh …`, a typing slip) waited on its own stdin; the harness moved it to the background with its
output file under its own `/tmp` task directory (not written by me); I stopped it with the task tool; it had sent
nothing to eventeo. `leafprobe.py` ran on eventeo (`nice -n 10`, ≤ 2 s each).


## Differences from the sketch

- `R6LedgerDefs`: none in any declaration (22 blocks, each found verbatim, whitespace-normalised, in
  `sketch/round6/R6Ledger.lean`). Only the section comments `/-! … -/` of the sketch are not copied.

## `R6LedgerDefs`: DONE (2026-12-23 16:19:11 UTC, exit 0, 5.2 s, 6,524 MB)

`src/R6LedgerDefs.lean`, 178 lines, sha256 `f8e387bb2832a242c3af063649e143f9c84f736d7c70c74090ebb9bd6e0630f6`,
imports `R6LayerDefs` only. Contents: `I₀`, `Qmax`, `Row`, `Row.Z₀`, `Row.side`, `Row.consts`, `Row.Bd`, `Row.Cd`,
`Row.Ulo`, `Row.cap`, `Row.Hq`, `Row.chords`, `Row.classes`, `Row.costs`, `Row.budget`, `Row.lines`, `Row.elim`,
`Row.OK`, `Line4`, `Line4.OK`, `Leaf`, `Complete`. No theorem, no `sorry`.

