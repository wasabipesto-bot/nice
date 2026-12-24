# NOTES-C (builder C, round 10), newest leg first

## L10 — `R10E3Even`: E3 `even_evenq` — DONE (2026-12-24 01:55 UTC)

- `F12S/r10-work/src/R10E3Even.lean`, 974 lines, sha256 `e6602d2884a5f596a726d3ba32416de36191f5c3b8bea643f02c7d998a1c3331`
  (same on eventeo). Imports `R10X2Median` (X2), `R10X3Gauss` (X3), `R10X1Cert` (X1). `./compile.sh R10E3Even`:
  EXIT 0, 40.1 s, 6.9 GB (two "tactic never executed" lint warnings only). No forbidden token.
- `R10CheckE3.lean` (sha256 `ad904309…`): EXIT 0, 4.6 s. `even_evenq` and `even_evenq_of` depend on axioms:
  [propext, Classical.choice, Quot.sound].
- Statement verbatim as frozen (no prime). `even_evenq_of` takes X1's frozen type as hypothesis `e3_X1`;
  `even_evenq` discharges it with `cert1` (L2 DONE 01:38). No hypothesis left.
- Route (F §2.2 with FB §1): at P ∤ h, r = P exactly (`e3_nondiv`: r | m/d), |U| ≤ √P/T, cost ≤ .0641;
  at ±jP: `e3_D_tiny` (q ∤ j: D_T ≤ 1e-9), `e3_D_mult` (j = lq: D_T ≤ 6.5/(lt)²), `e3_D_two` (|t| = 2, j = q:
  D_T ≤ .84 via sin(.251π) ≤ .7094), `e3_W2/4/6` (2W ≤ .92/.51/.11); `e3_numeric`: Σ ≤ .431;
  .0641 + .431 + 1e-6 < 1/2. Case q = 2, t = ±2 gives the conclusion (a odd from gcd, x/2 even by parity).
- Nothing of mine is running on eventeo.

## L3 — `R10X2Median`: X2 `median_mass` and X2b `median_struct` (Amendment 1) — DONE (2026-12-24 01:31 UTC)

- `F12S/r10-work/src/R10X2Median.lean`, 740 lines, sha256 `7d9a64f3c40a598773b50957734c979911373dd89136e69c5ac4881ee649ec41`
  (same on eventeo). Imports `R10Defs`, `R10X0Prog` (X0 DONE, used for `median_mass`), Mathlib trig bounds.
  `./compile.sh R10X2Median`: EXIT 0, 17.3 s, 6.7 GB. No `sorry`/forbidden token.
- `R10CheckX2.lean` (sha256 `3c212a30…`): EXIT 0, 4.7 s. `median_mass` and `median_struct` depend on axioms:
  [propext, Classical.choice, Quot.sound].
- Both statements verbatim as frozen (no prime). `median_mass` is derived from `median_struct` + `sq_prog`.
- Route: Lemma 5's Poisson identity is proved from the partition of unity F(t−2)+F(t−1)+F(t)+F(t+1) = 1 on [0,1)
  (`x2_pu`) and a geometric sum (`x2_geom`, `x2_K`): Σ_{h∈[−2b,2b)} F(h/b)e(−hΔ/b) = b·[Δ = 0] for |Δ| < b;
  `x2_mass`: Σ_h F|Σ_I e(−hα_i/b)|² = |I|·b. Cauchy–Schwarz replaced by |P||Q| ≤ (|P|²+|Q|²)/2.
  Median split with exact threshold sets (`x2_split2`, discrete IVT `x2_ivt` on counts, using that the a_i and b_j
  are distinct). Reusable for O2: `x2_V_eq` (V(h) = n₂⁻²·e(−h(A₀+δm)/b)·P(h)·conj Q̃(h) on the image support),
  `x2_core` (all four conclusions for any I, J, δ with the label relation), `x2_lab`, `x2_inj`.
- Nothing of mine is running on eventeo.
