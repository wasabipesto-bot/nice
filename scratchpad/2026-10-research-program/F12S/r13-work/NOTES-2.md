# Round 13, builder 2: notes (legs A3, A2, A1, A1bc, A4, A5, A7)

`F12S/conj12s/` is a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12. Sources of record: `F12S/r13-work/src/`; compiled on eventeo in `~/research/f12s-r6/` through
`compile.sh`. Hold file `~/research/keep-up.f12s-r13-b2` created 17:26 UTC.

## set_option lines

none

## A2 `cost13` — DONE (17:31 UTC)

- `R13A2Cost.lean` (139 lines; imports `R13Defs`), compile 7.7 s, exit 0, empty log. Check file `R13CheckA2.lean`
  (example with the frozen type copied from `R13Layer.lean`), 4.4 s, exit 0; axioms `propext`,
  `Classical.choice`, `Quot.sound`.
- Route: each atom bounded at the worst case m₀ = 9·2^21, T = .04439m ((m+1)/m, (m+1)/m/T, (m+1)/T, 8/(m+1)³);
  coefficients u_k − u_{k+1} ≥ 0; one exact rational evaluation per row by `norm_num` (`a2_num`).
- Exported for A4: `a2_uk_mono` (u decreasing on 9 … 18), `a2_uk_nonneg`, `a2_u9` … `a2_u18`.
- sha256 (first 16) ivory = eventeo: `R13A2Cost` adf102f0ed05c1e5, `R13CheckA2` 14267cecd058157f.

## A3 `nest_sum` — DONE (17:28 UTC)

- `R13A3Nest.lean` (92 lines; Mathlib imports only), compile 1.8 s, exit 0, empty log. Check file
  `R13CheckA3.lean`, 1.5 s, exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`.
- Route: pointwise bound `a3_point` by induction on L (sets need not be nested), then sum exchange.
- sha256 (first 16) ivory = eventeo: `R13A3Nest` 44cecceb942125d9, `R13CheckA3` 925f93359a1ceceb.
