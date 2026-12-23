# NOTES-J (builder J, round 9)

## L5 `R9D2Arcs` (D2 `unit_arcs`, C12.60) — IN PROGRESS (started 2026-12-23 ~20:45 UTC)

Frozen statement checked against `contrib/lumen/unit-arcs/NOTES.md` (Theorem and §§1–3): hypotheses match the
text one for one (h ≥ 2, m = hN ≥ 2048(h²+2)², 1 ≤ a < h, gcd(a,h)=1, Z = ±1, x = Z + aN, gcd(x,m)=1; x < m given).
Degenerate instances: h = 2 gives m ≥ 73,728 (so `bar m ≥ 8`, both windows of `Windows` apply, `Arc.long` needs
m > 440); N ≥ 2048·36/h > 2, so x = Z + aN ≥ N − 1 ≥ 1 (x = 0 impossible); a = 1, Z = −1: x = N − 1 fine. No
vacuous hypothesis found. No change to the statement so far.

Imports: only `Arc` (shared `build/Arc.olean`, which brings `Windows`, `Labels`, `Address`). Contributed
declarations USED from compiled modules: `Lumen.Address.lemmaA` (build/Address.olean), `Lumen.Address.Window`,
`Lumen.Address.high`, `Lumen.Address.low` (build/Windows.olean), `Lumen.Address.phase`, `Lumen.Address.shifted`
(Labels/Address). NOT compiled anywhere in build/: the contributed `Arcs.lean` (`Lumen.UnitArcs`): ported verbatim
into R9D2Arcs.lean as `l5_fits`, `l5_fits_iff`, `l5_shared`, `l5_orbit`, `l5_tri`, `l5_index`, `l5_cut`, `l5_loc`,
`l5_twice`, `l5_shift`, `l5_select`, `l5_phase`, `l5_period` (proofs unchanged up to names). R9Defs is not imported
(the statement needs only `F12S.Long`).

Plan (helpers `l5_*`): `l5_hit` (discrete sweep), `l5_collide` (Lemma A + window, integer form), `l5_T_eq` and
`l5_addr_eq` (the text's §1 identities, checked numerically first), `l5_sweep` (§3 (3) via `l5_period`),
`l5_kappa`, `l5_sizes`, `l5_c_even`, `l5_u`, `l5_final` (placement inequalities), `l5_core`, `unit_arcs`.
Compiled so far (20:53 UTC): port + `l5_ivt`, `l5_hit`, `l5_fract_div`, `l5_tri_real`, `l5_collide` (exit 0).
