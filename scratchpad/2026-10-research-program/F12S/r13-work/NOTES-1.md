# Round 13, builder 1: notes (legs M12, M3, M4, M5a, M5, A6a, A6)

Package `F12S/conj12s/`: a Lean check of the assembly of a written proof from named hypotheses, NOT a Lean proof
of conjecture 12. Newest leg first. Hold file on eventeo: `~/research/keep-up.f12s-r13-b1` (created 17:26 UTC).

## set_option lines

None.

## Slips

- 17:29 UTC: one in-place edit of my own source `R13M1Kernel.lean` on ivory by a `python3 -` heredoc (string
  replacements, under a second), without the wrapper of `TOOLS/IVORY-RULES.md` and without a load reading. Edits
  are made with the editor tool from then on.

## M4 `R13M4Mass`: DONE (17:34 UTC)

- `sub_mass`: frozen type, checked by the `example` of `R13CheckM4.lean`.
- `R13M4Mass.lean` 166 lines, imports `R13M1Kernel`, `R10X2Median`; exit 0, empty log, 14.3 s, 6,598 MB.
- `R13CheckM4.lean` 28 lines; exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13M4Mass` 90ec5f5eb4034744, `R13CheckM4` 32a3191d2633a60d.
- Route: `x2_mass`'s expansion of `|P|²` into pair kernels; M2 at `B = (m+1)/n`; `m4_close`: within `1/2` forces
  `|v| < n` and `k·v − Δ ∈ {−1, 0, 1}` (integer inequalities, `nlinarith`).

## M3 `R13M3Count`: DONE (17:32 UTC)

- `sub_count`: frozen type, checked by the `example` of `R13CheckM3.lean`.
- `R13M3Count.lean` 215 lines, imports `R13Defs`; exit 0, empty log, 6.8 s, 6,593 MB.
- `R13CheckM3.lean` 26 lines; exit 0, 4.3 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13M3Count` b99c03f7b2971723, `R13CheckM3` a28e86ccc93dc71f.
- Route: `m3_key` (reduction mod `m` keeps the congruence mod `k ∣ m`), `m3_pair` (one class `e` is one residue
  mod `q = k/g`, by `gcd(s/g, m/g) = 1`), `m3_class` (`card·q ≤ T − 1 + q` by `i ↦ i/q`); `g ≠ 1` kills `e = ±1`.

## M12 `R13M1Kernel`: DONE (17:29 UTC)

- `x1_I_le_one`, `sub_kernel`: frozen types, checked by the two `example`s of `R13CheckM12.lean`.
- `R13M1Kernel.lean` 120 lines, imports `R10X1Ft` only; compile exit 0, empty log, 6.0 s, 6,592 MB.
- `R13CheckM12.lean` 28 lines; exit 0, 4.4 s; axioms of both: `propext`, `Classical.choice`, `Quot.sound`.
- sha256 ivory = eventeo: `R13M1Kernel.lean` 355b3bec34435593…, `R13CheckM12.lean` 93fc50422d026982….
- Route: M1 by `integral_mono_on` against `∫₀² 2f = 1` (antiderivative); M2 by `x1_kernel_eq` at `θ = Δ/B`,
  `hasSum_le` against the indicator of the one `n₀` with `|B·n₀ − Δ| < 1/2` (if any), else `tsum_nonpos`.
