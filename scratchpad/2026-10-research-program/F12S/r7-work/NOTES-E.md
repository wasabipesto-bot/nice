# NOTES-E (round 7, builder E), newest leg first

R7Defs: DONE 2026-12-23 17:47:38 UTC (compile 17:47:33–17:47:38, exit 0, 5.1 s, 6,523 MB), 199 lines, sha256
e940706335f07732c7dc69f21cfa59cf8316bf79a13c05a4c60a00cae4c55a18; `build/R7Defs.olean` exists. Contents: the
sketch verbatim + `Cover63'`, `Ledger63'` (rule 5, below).

## Rule-5 change (first): `Cover63'`, `Ledger63'`

The sketch's `Cover63` lacks the guard `1 ≤ e.1.cap D →` that round 6's `Ledger69'.lines_cover` has
(`r6-work/src/R6Final.lean` l. 22): three generated survivors with cap 0 are not of the form (1, −N). Added to
`R7Defs` (after the verbatim sketch text, which is untouched): `Cover63'` (same body, guard after `∀ D ∈ e.2,`)
and `Ledger63'` (`Ledger63` with `cover : Cover63' …`). Later statements use the primed names: D1 becomes
`field69big_of_ledger'`, D2 `c12_63i_of_ledger'`.

## Leg 1: DONE (2026-12-23 17:50 UTC)

- R7Defs DONE (see top).
- `R7Assembly.lean` (50 lines, sha256 f4d394c7…bd4d4): C `c12_63i_of` as frozen, imports only `R7Defs`; proof is
  `Lumen.Dyadic.from_table`'s argument restricted to m ≥ 10⁹. Compile 17:48:41–17:48:47 UTC, exit 0, 5.9 s,
  6,526 MB.
- `R7CheckAssembly.lean` (3 lines, sha256 c8ad8d48…800c): exit 0, 4.2 s, 6,494 MB; axioms of `c12_63i_of`:
  `propext, Classical.choice, Quot.sound`.
- Exported: nothing beyond the sketch names.
