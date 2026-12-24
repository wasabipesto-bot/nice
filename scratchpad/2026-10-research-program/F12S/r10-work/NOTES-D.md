# NOTES-D (builder D, round 10), newest leg first

## L12 — `R10O1Class` (O1 `odd_class`, FB §2) — DONE (2026-12-24 01:50 UTC)

- `F12S/r10-work/src/R10O1Class.lean`: 681 lines, sha256 `d779803f6a25308e…` (same on eventeo).
  Imports `R10X3Gauss` (L4), `R10X1Cert` (L2, DONE), `R10X2Median` (L3, DONE).
- Compile: `./compile.sh R10O1Class`, 01:48:50–01:49:19 UTC, **exit 0**, 29.1 s, peak 6,711 MB. Warnings only
  (`push_neg` deprecation notices, one unused variable). `o1_tau` carries `set_option maxHeartbeats 800000 in`.
- Check: `R10CheckL12.lean` (4 lines, sha256 `de86865e35319688…`), exit 0, 4.6 s:
  `odd_class` and `odd_class_of` depend on axioms `[propext, Classical.choice, Quot.sound]`.
- Statement: `odd_class` textually identical to the sketch (diff: SAME). Not primed. No forbidden token.
- Structure: `odd_class_of (hX1 : o1_X1) (hX2 : o1_X2)` takes X1/X2's frozen types as hypotheses (rule 6);
  `odd_class` discharges them with `cert1` and `median_mass` (both DONE at 01:38 / 01:31).
- Constants (rule 9, text's chain, exact rationals): `b ≤ 26.7T` from `3P ≤ 20T + 1560` (omega);
  `2b√m/T² ≤ 1425.78·(√m/b) ≤ 1425.78/4000 = .356445`, `+ 8/b³ ≤ 10⁻⁶` → `< .357` (`o1_scalar`);
  `Σ_{j=1}^{7} 2W(jP/b) ≤ 3.5 + 7/b < 3.51` (`o1_Fsum`: sines cancel in pairs `j, 8−j` up to `2π/b`, `j = 4` by
  `sin(π/b) ≤ π/b`); `.357 + 3.51/25 < .5`. Then `|U(jP)| ≥ 1/25` for some `j ≤ 7`; X3 (ii) with `e₀ = 1`,
  `r ∈ {1,2,4}`: `sin πθ ≥ 2θ` gives `θT ≤ 8`, then `sin πθ ≥ 3.14θ`, `τ² ≤ 712.89·200/9.8596 < 121²`
  (`o1_tau`); `j = 4` → case II, else case I with `gcd(q, A)` divided out for prime `q` (`o1_reduce`).
- `P ∤ x` from `Window.g_bound` (square period); `|U(h)| ≤ √m/T` at `P ∤ h` from X3 (`r ≥ P > T`, `o1_U_le`);
  negative frequencies by `U(−h) = conj U(h)` (`o1_U_neg`).
- Nothing of mine running on eventeo.

## L4 — `R10X3Gauss` (X3 `lemma8`, XII5 Lemmas 7, 8) — DONE (2026-12-24 01:21 UTC)

- `F12S/r10-work/src/R10X3Gauss.lean`: 663 lines, sha256 `fc1f1dd41784a45d…` (same on eventeo
  `~/research/f12s-r6/src/`). Imports `R10Defs`, `LemmaC`.
- Compile: `./compile.sh R10X3Gauss`, 01:20:10–01:20:27 UTC, **exit 0**, 16.6 s, peak 6,641 MB. Warnings only
  (deprecations in the copied round-9 code, unused `hx1`/`hh1`/`hh2` of the frozen statement).
- Check: `R10CheckL4.lean` (3 lines, sha256 `1f23696405a86644…`), exit 0, 5.1 s:
  `'F12S.R10.lemma8' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Statement: textually identical to the sketch's `lemma8` (diff of the theorem header: SAME). Not primed.
- No `sorry`/`admit`/`axiom`/`native_decide`/… in the file.
- Route: conjuncts 1–2 from the package's `Lumen.Fejer.lemmaC` (`rho`) after `x3_U_tent` (`Ucube = tent`);
  `x3_rho_le` gives `rho ≤ B_T(r)`. Conjuncts 3–4 from round 9's `fej_alias` machinery copied with prefix `x3_`
  (Gauss coefficients `x3_c`, `x3_expand`, `x3_kernel`, `x3_classes`), the class bound changed to
  `1/|sin(π dφ)|` (`F12.norm_ee_sub_one`) so that the result is `r^{3/2}/(T² sin²πθ)` exactly; `x3_U_eq`
  writes `U(h) = e(γ)T⁻²Σ_t c_t e(φ_t k₀)|G(φ_t)|²`; `x3_DT` identifies `|G(z)|²/T²` with `DT T z` (r = 1).
- Helpers (all `x3_`): copies `x3_eps … x3_invert, x3_Ioo, x3_kernel, x3_class_img, x3_expand`; new `x3_class_le`,
  `x3_classes` (sin form), `x3_eX, x3_phase, x3_wR, x3_w, x3_U_tent, x3_U_eq, x3_U_le, x3_U_one, x3_DT,
  x3_sin_sq, x3_rpow, x3_rho_le`.
- Nothing of mine running on eventeo.
