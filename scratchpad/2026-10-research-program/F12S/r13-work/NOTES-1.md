# Round 13, builder 1: notes (legs M12, M3, M4, M5a, M5, A6a, A6)

Package `F12S/conj12s/`: a Lean check of the assembly of a written proof from named hypotheses, NOT a Lean proof
of conjecture 12. Newest leg first. Hold file on eventeo: `~/research/keep-up.f12s-r13-b1` (created 17:26 UTC).

## set_option lines

None.

## Slips

- 17:29 UTC: one in-place edit of my own source `R13M1Kernel.lean` on ivory by a `python3 -` heredoc (string
  replacements, under a second), without the wrapper of `TOOLS/IVORY-RULES.md` and without a load reading. Edits
  are made with the editor tool from then on.

## End of my legs (17:50 UTC)

- All seven legs DONE; no statement found false, no primed statement. No `set_option` line in any of my files.
- The fourteen sources (seven modules, seven check files) have the same sha256 on ivory and in eventeo's `src/`.
- Grep of my fourteen files for `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
  `extern`, `unsafe`, `csimp`, `set_option`, `R13D`, `R13Final`, `R13Skel`, `R13DevT`: no hit; `R13Layer` appears
  only as the path of the frozen statements in the docstrings, never as an import. No module of mine declares
  anything in `F12S.R13D`.
- Nothing of mine runs on eventeo (the processes there at 17:49 were other builders' compiles); hold file
  `~/research/keep-up.f12s-r13-b1` removed.

## A6 `R13A6Odd`: DONE (17:49 UTC)

- `inv_odd`: frozen type, checked by the `example` of `R13CheckA6.lean`.
- `R13A6Odd.lean` 195 lines, imports `R13Defs`, `R13A6Theta`; exit 0, empty log, 32.4 s, 6,643 MB.
- `R13CheckA6.lean` 25 lines; exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13A6Odd` ce52386a08d88f94, `R13CheckA6` 0a88439f16c79fbc.
- Route: `a6_rdvd` (`r ∣ 9`, and `r = 1` for `d = 9`); `j = N·q` with `K/d = r·q`, `j·(m/K) = h`, so
  `1 ≤ j < 2K` and `Ngrid d j = N` (`gcd(Nq, rq) = q`); `cube_bounds` (third bound, `A = NZ`) and `theta13` give
  `γ(3.14·.04439·mθ)² ≤ r√r`; `|t| = mθ` with `t = NZ − m·round(NZ/m)`; `|t| ≥ 179` (`d = 1, 8`: `.0442`, `27`)
  and `|t| ≥ 50` (`d = 9`: `.0221`, `1`) contradict it by `nlinarith`. One failed compile first (a `rw` of
  `Kgrid d` in both places), fixed.

## A6a `R13A6Theta`: DONE (17:43 UTC) — for builder 2's A7: import `R13A6Theta`

- `theta13`: frozen type, checked by the `example` of `R13CheckA6a.lean`.
- `R13A6Theta.lean` 60 lines, imports `R12C5Odd` (for `c5_jordan`, `c5_sin314`); exit 0, empty log, 7.5 s,
  6,586 MB.
- `R13CheckA6a.lean` 24 lines; exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13A6Theta` e8bb3777297dcfe5, `R13CheckA6a` 9c7b73ca68356240.
- Route: round 12's `c5_theta` with `R ≤ 1024`, `γ ≥ .0221`, `M ≥ 9·2^21`. `hR0` is not used by the proof (a
  line `have _hR0' := hR0` keeps the linter quiet; the binder name is frozen).

## M5 `R13M5Cert`: DONE (17:40 UTC) — for builder 2's A4: import `R13M5Cert`

- `seg_cert13`: frozen type, checked by the `example` of `R13CheckM5.lean`.
- `R13M5Cert.lean` 220 lines, imports `R13M5Sub`, `R12C1Cert`; exit 0, empty log, 7.2 s, 6,602 MB.
- `R13CheckM5.lean` 31 lines; exit 0, 4.5 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13M5Cert` 8a1e14a5cf09993b, `R13CheckM5` 05b3f16f546540d5.
- Route: round 12's `seg_cert` proof with `sq_prog` + `median_struct` in place of `median_mass`; the fourth
  conclusion (`m5_sub`): the folded sum over `n ∣ h` is `Σ_{h} ψ(h/n) + ψ(−h/n)` with
  `ψ(z) = f(zn/b)|V(zn)|`, at most `Σ_{|z| ≤ 3m} ψ(z)`, which is M5a's sum by `|V| = |P|·|Q|`; `m5_gcd`:
  `gcd(x² mod m, m) = gN m x`.

## M5a `R13M5Sub`: DONE (17:37 UTC)

- `med_sub`: frozen type, checked by the `example` of `R13CheckM5a.lean`.
- `R13M5Sub.lean` 151 lines, imports `R13Defs`, `R13M3Count`, `R13M4Mass`; exit 0, empty log, 7.2 s, 6,594 MB.
- `R13CheckM5a.lean` 30 lines; exit 0, 4.5 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 (first 16) ivory = eventeo: `R13M5Sub` 0231fb62c0d1b303, `R13CheckM5a` cef3ee9654bb6d1b.
- Route: `|P||Q| ≤ (|P|² + |Q|²)/2`, `|Q|` by conjugation; M4 with `C` from M3 (`J` is M3's progression at
  `ℓ = a₀ = 0`); scalar `m5a_scalar` from `T ≤ 2n₂`.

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
