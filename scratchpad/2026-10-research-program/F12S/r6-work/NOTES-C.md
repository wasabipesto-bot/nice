# Notes of builder C, round 6 (newest first)

## Differences from the sketch

- `R6LedgerDefs`: none in any declaration (22 blocks, each found verbatim, whitespace-normalised, in
  `sketch/round6/R6Ledger.lean`). Only the section comments `/-! … -/` of the sketch are not copied.

## `R6LedgerDefs`: DONE (2026-12-23 16:19:11 UTC, exit 0, 5.2 s, 6,524 MB)

`src/R6LedgerDefs.lean`, 178 lines, sha256 `f8e387bb2832a242c3af063649e143f9c84f736d7c70c74090ebb9bd6e0630f6`,
imports `R6LayerDefs` only. Contents: `I₀`, `Qmax`, `Row`, `Row.Z₀`, `Row.side`, `Row.consts`, `Row.Bd`, `Row.Cd`,
`Row.Ulo`, `Row.cap`, `Row.Hq`, `Row.chords`, `Row.classes`, `Row.costs`, `Row.budget`, `Row.lines`, `Row.elim`,
`Row.OK`, `Line4`, `Line4.OK`, `Leaf`, `Complete`. No theorem, no `sorry`.

## Leg 13 (`R6Diag`): IN PROGRESS (started 16:19 UTC)
