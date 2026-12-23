# Notes of builder A, round 8 (newest leg first)

# Track N

## Leg N3 `R8NMaster` (M1 `master_SL`): DONE against explicit hypotheses (20:54 UTC); `NMExpansion` is OPEN

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8NMaster.lean` (imports `R8Defs`, `R8STest`) | 757 | fa1cf0c11cdebd85 | 0 | 15.2 s (20:53 UTC) | 6678 MB |
| `src/R8NCheckMaster.lean` | 5 | ef9224011b1c69dd | 0 | 5.3 s | 6534 MB |

The axioms of `master_SL_H`, `master_alias_H`, `master_of_expansion`, `alias_of_expansion` and `nm_avg` are the
three standard ones.

**Proved:**
- `master_SL_H hE hT1 hT3 hT4 …`: the frozen `master_SL` type from `{m x : ℕ}` on (checked by script).
  - `Adm m` is taken but not used.
- `master_alias_H hE hT1 hT3 hT4 …`: round 9's requested `master_alias` type, verbatim from
  `design9-work/R9ReqN.lean` (checked by script).
  - It covers `1 ≤ g`, a generic `a`, and no `Adm`.
  - No hypothesis needed adding.
- Pieces:
  - `nm_avg`: the Fejér average of a vanishing family bounds its constant term.
  - `nm_mode_bound` and `nm_mode_alias`: each averaged mode, by Lemma C for `(i, j) ≠ 0` and `fejK` at `(0, 0, s)`.
    `nm_mode_alias` is exact, in terms of `nmFq`, which is the request's `F` verbatim.
  - `master_of_expansion` and `alias_of_expansion`: the regrouping over `((i, j), s)`, with alias aggregation by T1
    for M1.
  - Small lemmas: `nm_exists_R`, `nm_tent_const`, `nm_tent_fejK`, `nm_fejK_le_one`, `nm_Fq_le_one`, `nm_rho_le_two`,
    `nm_T_facts`.

**Open hypotheses and who discharges them:**
- `hT1` (`alias_sum`), `hT3` (`Ycoef_hasSum`) and `hT4` (`xw_evenW`): builder B's `R8NTent`, exact sketch types.
- **`hE : NMExpansion` (NEW, nobody yet).** It is the expansion of SL (6) along the centred Fejér window, as a
  vanishing triple series `HasSum (nmTerm m g x³ R a c₁ c₂ cU (k₀ + v)) 0` for `|v| < T`, with
  `‖cU j‖ = |coef w h j|` and `cU 0 = w`. The exact type is `def NMExpansion` in the file.
  - `nmTerm ((i, j), s)` is `cU j · H(ξ)/g · H(i − ξ) · e(ξ(F(k) − c₁) + i(F(k)/m + c₂))`, with `ξ = jR/m + s/g` and
    `F` the cube phase.
  - Its proof route (checked on paper, conventions included):
    - the twisted periodisation `Σ_b e(γb)·P(y − gb)` is builder B's `lemmaF_i` at `a₀ = a/g`, `λ = −γ`;
    - `P(z)·e(ξ(z − 1/2))` on `[0, 1)` is `lemmaF_i` at `a₀ = a`, `λ = ξ`;
    - `U` is round 6's trapezoid series, shifted into the address arc, which changes only the phase of
      `cU`;
    - the product of the three series gives the triple series, with `c₁ = εx²/m`, `c₂ = εs/m − 1/2`;
    - the vanishing (6) comes from `Long` and the square/cube windows (Lemma B(b, d)), as `R8SVanish.vanish_sep`
      did for track S.
  - I estimate 2–4 h.

**For round 9:** `master_alias` exists as `master_alias_H` with exactly the requested type after the four
hypotheses. Once `R8NTent` and `NMExpansion` are proved it is `master_alias_H nm_expansion alias_sum …`.

**The frozen statement, tested before proving (20:35 UTC). I found no falsity, so no primed form is needed.**
- `∃ R` always exists, since `g = gcd(m, x²)` lies in the ideal `(x², m)` (Bézout; `nm_exists_R`).
- `g = 2` is impossible under `Adm m` (`m % 4 ≠ 2`, so `2 ∣ m ⇒ 4 ∣ m`, then `x` even gives `4 ∣ g`). With `g ≥ 3` at
  most one lift contributes in (6).
- `T = ((m+9)/10 − 5)/2 ≥ m/20 − 3 ≥ 1`, and the `2T − 1` Fejér points fit in the cube window `[2, ⌈m/10⌉ − 5]` of
  `Long`.
- The zero mode `(i, j, s) = 0` is `Û(0)·H(0)·H(0)/g = w·a²/g` (`coef w h 0 = w`, `Hs a 0 = a`).
- The `(0, 0, s)` modes carry `H(s/g)·H(−s/g) = H(s/g)²` (`sincR` is even) and the linear phase `s·β·k`. Their
  quadratic part is `s·(X/g)·C(k, 2) ∈ ℤ` because `g ∣ x² ∣ x³`. So the sum of the modulus of the averaged term is
  exactly `w·H(s/g)²/g·fejK T (sβ)` (the same finite set: `Icc (1−T) (T−1) = Ioo (−T) T`).
- Modes with `(i, j) ≠ 0` have quadratic coefficient `(i + jR)X/m + s·(X/g)`, whose reduced denominator is
  `rN (m/dN) R i j`: `gcd(X/d, m/d) = 1` for `d = gcd(m, X)`; this is `red_eq_rN` of `R8STest` at `q = 1`.
  Summing over `s` (T1, all terms non-negative) gives `x_j·Y_i·ρ_T(r)`.
- Summability: neither `tsum` is vacuous. `Σ_s H(s/g)² = g·Y_0` (T1 at `i = 0`), `fejK ≤ 1`; `Σ x_j·Y_i` is
  summable (T3, T4); `ρ_T(r) ≤ 1/√r + √r/T ≤ 2` since `r ≤ m` and `T ≥ m/20 − 3`.
- Vacuous instances (`lo > hi`, empty lists) do not arise: there is no window parameter in the statement, and the
  window comes from `Long`.

**Route (SL §2, with builder B's Lemma F (i), `lemmaF_i`, as the expansion tool):**
- The twisted periodisation `Σ_b e(γb)·P(y − gb)` is `lemmaF_i` at `a₀ = a/g`, `λ = −γ`.
- `P(z)·e(ξz)` on `[0, 1)` is `lemmaF_i` at `a₀ = a`, `λ = ξ`.
- `U` is round 6's trapezoid series.
- The product of the three series is (6) as a triple series over `((i, j), s)`, with coefficient
  `Û_j·H(ξ)/g·H(i − ξ)` and phase `ξ·A₀(k) + i·(y_k − 1/2)`, where `ξ = jR/m + s/g`.
- Then the Fejér average, `nm_avg`, and per-mode `lemmaC` give the frozen inequality.

## Audit repairs, round 8 phase 1 (D1–D4 plus the autoImplicit check): DONE 2026-12-23 20:26 UTC

I took over F's drafts on the director's word.
- **D1** `pkg/F12S/Remaining14.lean`: now `import F12S.Remaining13`, `import R8SM3` and `c12_55s :=
  F12S.R8.S.c12_55s_M3`; the docstring is updated.
- **D2** `src/R8SCheckAll.lean`: 60 `#print axioms` lines. The nonexistent names are removed. Added: the M3 chain
  (`c12_55s_M3`, `_of`, `t1_closed`, `t2_closed`, `stage_pass2_closed`, `stage_pass2_H`, `stage_extract_H`,
  `s3r_of_ledger`), `test_sep'`, `test_sep_full`, `s3est`, `s3est_row`, `test_extract'`, `lemmaF_ii`, `hFi_026`,
  `hFii_A`, `cross_runs`, `middle_runs`, `stage_cross_H`, `stage_pair_H`, `link55s`, and F's 32 row and table lines.
  - `build-all.sh`: `R8SM3H R8SM3 R8SCheckM3` are inserted before `R8SLink` (both lists); `R8SCheckAll:60`;
    `bash -n` OK.
  - `R8SCheckAll` itself cannot compile on eventeo: no `F12S.Remaining12/13/14` olean exists there (it needs the
    package build of rounds 6–8).
  - I compiled a scratch twin, `src/R8SCheckAllA.lean`: the same 58 lines without the two `Remaining14` theorems,
    importing `R8SM3`. Exit 0, 5.9 s, 6643 MB, 20:24 UTC.
  - Result: 26 lines are exactly the three standard axioms, the rest a subset (none, or `[propext]`). No error, no
    `sorry`.
- **D3** `MANIFEST-R8.txt`:
  - "PROVISIONAL" is replaced by "superseded by the FINAL section".
  - 8 of F's entries are marked `[STALE ENTRY: see FINAL]`.
  - The audit paragraph's item 1 adds `test_extract'` and Lemma F's `a₀ < 1/2`; the FINAL rule-5 line adds Lemma F.
- **D4** `README-R8-draft.md`:
  - It now names `c12_55s_M3` (no hypotheses) and describes it as `c12_55s_of_ledger` applied to the ledger and
    the stages.
  - The rule-5 list adds `test_extract'` and `a₀ < 1/2`.
  - The wording is "replaced by its numeric ledger (7 rows): built, not audited", 17 hypotheses, not a Lean proof,
    and no axiom claim.
- **autoImplicit:** I compiled with `lean -D autoImplicit=false -D relaxedAutoImplicit=false` into
  `~/research/f12s-r6/a-scratch/`, not `build/`, under the lock, 20:24–20:25 UTC. Each of `R8SDefs`, `R8SDefs2`,
  `R8SFinal`, `R8SM3H`, `R8SM3` and `R8SLink` exits 0 with 0 errors.

Output of `R8SCheckAllA`:
```
'F12S.R8.S.C55.ledger55_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.C55.rowErr_of_check' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.C55.rows55_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.C55.complete55' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.c12_55s_of_ledger' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.test_sep'' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.test_sep_full' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.s3est' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.s3est_row' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.test_extract'' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.lemmaF_ii' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.hFi_026' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.hFii_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.t1_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.t2_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.stage_extract_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.stage_pass2_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.stage_pass2_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.s3r_of_ledger' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.cross_runs' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.middle_runs' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.stage_cross_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.stage_pair_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.c12_55s_M3_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.c12_55s_M3' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.link55s' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.R8.S.C55.row55_0_a' does not depend on any axioms
'F12S.R8.S.C55.row55_0_z' does not depend on any axioms
'F12S.R8.S.C55.row55_0_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_1_a' does not depend on any axioms
'F12S.R8.S.C55.row55_1_z' does not depend on any axioms
'F12S.R8.S.C55.row55_1_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_2_a' does not depend on any axioms
'F12S.R8.S.C55.row55_2_z' does not depend on any axioms
'F12S.R8.S.C55.row55_2_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_3_a' does not depend on any axioms
'F12S.R8.S.C55.row55_3_z' does not depend on any axioms
'F12S.R8.S.C55.row55_3_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_4_a' does not depend on any axioms
'F12S.R8.S.C55.row55_4_z' does not depend on any axioms
'F12S.R8.S.C55.row55_4_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_5_a' does not depend on any axioms
'F12S.R8.S.C55.row55_5_z' does not depend on any axioms
'F12S.R8.S.C55.row55_5_e' depends on axioms: [propext]
'F12S.R8.S.C55.row55_6_a' does not depend on any axioms
'F12S.R8.S.C55.row55_6_z' does not depend on any axioms
'F12S.R8.S.C55.row55_6_e' depends on axioms: [propext]
'F12S.R8.S.C55.sq55_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_13_25_13_500_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_14_25_3_100_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_1_2_9_100_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_1_4_13_200_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_39_50_3_125_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_3_100_1_50_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_3_50_3_125_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_43_100_1_20_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_92_125_3_125_ok' does not depend on any axioms
'F12S.R8.S.C55.tab55_9_20_7_50_ok' does not depend on any axioms
```

## Leg M3 (`R8SM3H`, `R8SM3`): DONE, CLOSED (2026-12-23 20:18 UTC): `c12_55s_M3 : Field55s` with no hypothesis

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SM3H.lean` | 90 | 0336455a7cf68adc | 0 | 6.3 s | 6609 MB |
| `src/R8SCheckM3H.lean` | 7 | 8e49bd471b282c7d | 0 | 5.5 s | 6638 MB |
| `src/R8SM3.lean` (imports `R8SM3H`, `R8SCrossStage`) | 24 | 6a25d728f604251f | 0 | 5.7 s | 6586 MB |
| `src/R8SCheckM3.lean` | 4 | 3f071c21da1d1f90 | 0 | 5.8 s | 6640 MB |
| `src/R8SPass.lean` (recompiled, renames only) | 525 | 45763257219c6573 | 0 | 47.4 s | 6762 MB |

Axioms of `c12_55s_M3`, `c12_55s_M3_of`, `stage_pass2_closed` and `t2_closed`: `[propext, Classical.choice, Quot.sound]`.
`R8SCheckM3`: `{ R with c12_55s := c12_55s_M3 } : F12S.Remaining11` typechecks.

**Chain:** `c12_55s_of_ledger` (D) is applied to `C55.ledger55_holds` (F) with:
- `hS6 := stage_pass2_closed = stage_pass2_H t1_closed t2_closed`;
- `hS7 := stage_cross_H` (E, form of 20:15) with `hS6` and `hS3r := s3r_of_ledger`;
- `hS8 := stage_pair_H` (E, form of 20:14), same.

**Adapters (in `R8SM3H`):**
- `t1_closed : T1Stmt` = G's `test_sep_full`.
- `t2_closed : T2Stmt` = E's `test_extract'`. Its hypotheses are filled by: `hS3 := s3est`, `hFi := B's hFi_026`,
  `hFii := hFii_A`. `hFii_A` is B's `lemmaF_ii` at `a₀ = 26/1000`, `Q₁ = 80`; `fejAvg` and `cutL` unfold to E's sum.
- `s3r_of_ledger` gives E's `hS3r` from `Row55.OK` and G's `s3est_row`.
- `S7Type` and `S8Type` are D's `hS7` and `hS8` types (for `c12_55s_M3_of`). That form is now unused, because
  `R8SM3` closes them.
- E's `R8SPair` writes `cdiv` where the others write `E85`; `rfl` bridges it.

**Renames in my `R8SPass` (they clashed with D's `R8SFinal`):** `m_big` → `pass_m_big`, `E85_ge` → `pass_E85_ge`,
`E115_ge` → `pass_E115_ge`, `tail_le` → `pass_tail_le`.

**Import closure of `R8SM3`:**
- round 6: `R6Final`, `R6Trap`, `R6Zero`, `R6Base`, `R6Arith`, `R6Costs`, `R6Diag*` (4), `R6Enc`, `R6EncSound`,
  `R6Joint`, `R6LayerDefs`, `R6LedgerDefs`, `R6Line`, `R6Master`, `R6Row`, `R6Split` (19 files);
- no round-7 file;
- 54 R8 files;
- package modules `F12S.Defs`, `F12S.Endpoints`, `F12S.Next.C0`, `Windows`, `Arc`, `Address`, `Denominator`, `Tent`,
  `WeylTop.Basic`.

**FOR WHOEVER IS RESUMED:** nothing is pending. If a name of E, G or B changes, the line to edit is in `R8SM3H`
(`t1_closed`: `test_sep_full`; `t2_closed`: `test_extract'`, `s3est`, `hFi_026`; `hFii_A`: `lemmaF_ii`) or in
`R8SM3` (`stage_cross_H`, `stage_pair_H`).

## Leg S9 (`R8SPass`: S5 `stage_extract`, S6 `stage_pass2`): DONE (2026-12-23 20:09 UTC) against explicit T1, T2

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SPass.lean` (imports `R8STest`, `R8SDefs2`) | 525 | `0a4d7891247afbb086e2de2aa4a4efe3a89e799a473bbe612f0f9b64e684071d` | 0 | 29.4 s | 6768 MB |
| `src/R8SCheckPass.lean` | 4 | `6ad7f5cab64a1d8286eadaafa2596dd040ca97b246b2764311b7629779a22d79` | 0 | 5.6 s | 6530 MB |

Axioms of `stage_extract_H`, `stage_pass2_H`, `pass_core`: `[propext, Classical.choice, Quot.sound]`.
No change to the frozen S5/S6 statements (rule 3 only): `stage_extract_H hT2 …` and `stage_pass2_H hT1 hT2 …` have
exactly the frozen hypotheses and conclusions after these. Open hypotheses and who discharges them:
- `hT1 : T1Stmt` = announced `test_sep'` without `hS3` (same form as E's `hT1`): my `test_sep'` once leg S3 (C)
  discharges `hS3`.
- `hT2 : T2Stmt` = E's `test_extract'` (frozen T2 + `E85 m − 7 ≤ hi − lo`) without `hS3`: E's S8, then S3.
FOR THE ASSEMBLY: `stage_pass2 … := stage_pass2_H (fun … => test_sep' … (S3 …)) (fun … => test_extract' … (S3 …)) …`.

Proof of S6: S5 gives `QX = 7mA + τ`. `pass_core` (one row): round-6 `lemmaH` on `[lo + QT, hi − QT]`, `placement`,
lift `t(j) = ts + τj/m`, `F = phase m x` (`7 ∣ x` makes `x³·C(k,2) ∈ 7ℤ`), `gcd(x³, m) = 7` (`gcd_cube7`), then T1 and
the row's `RowErr`. Cases: `|τ| ≥ 98` row 4 (max term 0); `|τ| = 49`: `Q ≥ 4` row 3, `Q = 3` row 2, `Q = 2` parity,
`Q = 1` gives `7m ∣ x³ ∓ 49`, and an end at `E115` contradicts row 1. Plateau margins (`d₀ + 14/M55` vs `p − c`):
row 4 ≤ .0281 vs .38; row 3 ≤ .3647 vs .38; row 2 ≤ .4765 vs .494; row 1 ≤ .6865 vs .712; arcs .59 ≤ .595 − 35/m,
.804 ≤ .805 − 35/m. `T = ⌈fm⌉`.
Exported (names in no sketch): `T1Stmt T2Stmt m_big E85_ge E115_ge E85_le_E115 window_of_end row_of_tag g7_facts
relation_of_approx stage_extract_H gcd_cube7 half_max_le pass_core tail_le num_row4 num_49 pass2_main stage_pass2_H`.


- 19:43 UTC: S5 compiles as `stage_extract_H (hT2 : T2Stmt) …`. S6 in progress.
- 19:55 UTC (following builder E's S8 notes): `T2Stmt` is now E's announced `test_extract'` (frozen T2 plus
  `(E85 m : ℤ) − 7 ≤ hi − lo` right after the `Window` hypothesis), WITHOUT E's temporary `hS3`; this mirrors
  `hT1`, which E's stages and S6 take as `test_sep'` without `hS3` (`T1Stmt`). The windows of S5/S6
  (`window_of_end`) satisfy the added condition. S6 takes `hT1 : T1Stmt` and `hT2 : T2Stmt`, no `S3All`.

## Leg S7 (`R8STest`: T1): DONE (2026-12-23 19:30 UTC) — `test_sep'`, with `hS3` still open (rule 3)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8STest.lean` (imports `R8SVanish`, `R6Final`) | 951 | `a1007a7b5fd024b8ec9c33cd9e5b550b3baa4eb33097252b3df19268fdaacb90` | 0 | 42.8 s | 6755 MB |
| `src/R8SCheckTest.lean` | 6 | `06c67d734cb384fd16eb023583edb8db7405412529248f0318cb9b79ebe40077` | 0 | 5.0 s | 6529 MB |

Axioms of `test_sep'`: `[propext, Classical.choice, Quot.sound]`. Header = the frozen `test_sep` plus
`(hfM : 2 < f * M55) (hS3 : S3Est w h p c (7 * Qp ^ 2 / M55))` (checked by script). **Open hypothesis:** `hS3`
(leg S3, builder C): when `R8SRanks` proves `∀ w h p c a, <the conditions S3 needs> → S3Est w h p c a` (or the
instance at `a = 7·Qp²/M55`), `hS3` is dropped and the final type is the announced one (frozen + `hfM` only).
`S3Est` (defined in `R8STest`, name in no sketch): for every `Z > 0`, unit `R` mod `Z`, `1/Z ≤ a`: the mixed modes'
cost `Σ_{l,n ≠ 0} |Û(n)|·|P̂(l)|·min(1/√r(l,n), A·(l²+n²)^{1/4})` is summable and ≤ `2A(CU + 2(b0U·u1U + b1U·uU))
+ U·uU(w,h)·uU(p,c) + (V − U)·uU(w,h)·(b2 + 2·b0U)` (the last three terms of (1), with the series at their finite
upper values; `A, V, U` = `cA, cV, cU a` as in `Err`). S3's builder may prove it from the generic block estimates
plus `C ≤ CU`, `b₀ ≤ b0U`, `b₁ ≤ b1U`, `Σ ≤ uU` (the last is `u_le_uU` here).

Proof: `sep_core` (for a given `R` and line `(l₀, n₀)` off the axes: `vanish_prog`, the product of the series of
`U` and `1 − P` (`fourier_product1`), tent average, the line projection `line2_hasSum` ≥ `w − p`
(`proj_lower2`, XII15 Lemma E), and per mode Lemma C with the reduced denominator `red_eq_rN`); `exists_R_unit`
(an `R` with `R·x² ≡ g (mod m)` that is a unit mod `Z = m/gcd(m, q²X)`: the text's "R is odd since N is even",
for general `m` by shifting `R` by `N`); `small_line` (all small vectors on one line off the axes: `collinear`,
`axis_not_small`); `mode_split` (each off-line mode ≤ the base `√(M/7)/(fM−1)` part + axis parts `A²√|n|` + the
mixed part of `S3Est`); witnesses `u = uU w h`, `u₁ = u1U w h`, `v = uU p c`, `v₁ = u1U p c`, `C = CU`, `b₀ = b0U`,
`b₁ = b1U` (`u_le_uU`, `u1_le_u1U` give the true series below them).

Exported (names in no sketch): `cA cV cU S3Est xc_eq sum_xc_eq sum_sxc_eq u_le_uU u1_le_u1U Pt Pt_abs onemP_hasSum
Pt_summable fourier_product1 line2_hasSum trap_line_mean proj_lower2 exists_R_unit red_eq_rN axis_not_small
small_line sep_core axis1_tsum axis1_summable axis2_tsum axis2_summable sqrtT_mono cA_sq axis_cost clip_le_cA
xc_nonneg uU_nonneg u1U_nonneg yy_nonneg zc_nonneg CU_nonneg b0U_nonneg b1U_nonneg mode_split`.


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
