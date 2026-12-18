# PR 74 (`two-pair`, issue 73): referee A (single referee; Lean only)

Written 2026-12-18, finished 05:38 UTC. Contribution read at the working copy `9315602`,
`contrib/lumen/two-pair/Wall.lean` sha256 `65f47402…a476d3` (253 lines), `NOTES.md`; `test.py`, `reproduce.sh` read,
not run or copied. Target: `PUSH24/XII16/PROOF.md` §§0, 1, 3 (as revised 2026-12-16).

## Verdict

**PROVED AS STATED (in Lean), and the Lean statements ARE the statements of XII16 Lemmas 1, 2, 3, Proposition 4 and
its two sufficient tests**, read through the dictionary of `NOTES.md`, which I verified line by line (below) and
tested exactly. In every case the Lean hypotheses are implied by the paper's (most are strictly weaker) and the Lean
conclusion implies the paper's. No difference in the wrong direction. Both wall types, both signs of τ, the non-strict
boundary ‖Ω − H/2‖ ≥ pε and negative positions are covered. Corollary 5, Proposition 6, Proposition 7 and the rest of
XII16 (§§4–8) are not claimed and not in the file: confirmed.

## Recordable statement

In Lean (Mathlib v4.36.0, `fc4f59e`; axioms ⊆ {propext, Classical.choice, Quot.sound}): for all integers with m > 0,
m = D·N, q·X = m·ζ + τ, τ(s − 1) + 2ζ = N·t, and the wall parity (s even, or s odd, qD odd and t even):
Lemma 1 (`pair`, `pair_raw`, `indices`) for every j ≡ s (mod 2); Lemma 2 (`miss`) for any integer drift, without
jε < 1; Lemma 3 (`left_difference`) as an exact integer identity before reduction mod 1, with the parity claims
(`even_halfTerm`); Proposition 4 (`criterion`) for all i, j ≥ 0 of the parity of s, without j₁ < j₂ and without
j₂ε < 1; the two tests (`even_far`: H even and ‖Ω‖ ≥ pε; `double_far`: ‖2Ω‖ ≥ 2pε). The digit is
⌊b·P/T⌋ mod b with Euclidean division, T = 2m³, and equals Z(k) of XII16 §1 for every integer k (`digit_eq` plus the
written step φ = (P mod T)/T). **In writing only:** the rational reading of the integer statements (the dictionary
below, one line each); Corollary 5, the "data form fails" analysis (a numerical fact; my test reproduces it),
Proposition 6, Proposition 7, §§4–8; the identification Z(k) ↔ cube digits ([X5.1], cited, outside the file).

## Statement audit (Lean beside paper)

Dictionary (checked by hand): phase P(k) = X(m²k(k−1) + 2mk + 2) = 2m²·F(k), so P/T = F/m and φ(k) = (P mod T)/T
(Euclidean mod, T > 0, valid at negative k). A = bP; A mod T ≡ b(P mod T) (mod T), so {u} = {bφ} = (A mod T)/T.
⌊A/T⌋ = ⌊b(P mod T)/T⌋ + b⌊P/T⌋ and the first term is in [0, b), so `digit` = Z (`digit_eq` proves the integer
half; Lean's `/`, `%` on ℤ are `Int.ediv`/`Int.emod`, which the proofs' use of `Int.ediv_mul_add_emod`,
`Int.emod_nonneg` confirms). drift δ = b·2mDτ, δ/T = bDτ/m² = σ_τ·ε. omegaNum W = m²npτqD² and W/T = npτqD²/(2m)
= npτqD/(2N) = Ω (uses m = DN). halfTerm = b·n(ζD(s − 1 − pqD) + t) − npτqD² = H exactly. `far T C R` (∀z, R ≤ |C + Tz|)
⟺ ‖C/T‖ ≥ R/T (non-strict, as in the paper); C = W − m³H gives C/T = Ω − H/2, R = p|δ| gives R/T = pε.

| XII16 | Lean | hypotheses | conclusion |
|---|---|---|---|
| walls I / H (§0) | `parity s q D t` with `hw : E(s) = N·t` | I: 2∣s; H: s odd, qD odd, 2∣t ⟺ 2N∣E(s) — same | — |
| Lemma 1 | `pair`, `pair_raw` (+ `indices`: k± exact) | paper's, minus j ≥ 1, τ ≠ 0, q ≥ 1, D > 0, X = x³ | P(k⁺) = P(k⁻) + 2mjDτ + Tv ⟺ φ(k⁺) ≡ φ(k⁻) + jDτ/m² (mod 1): same |
| Lemma 2 | `miss` (abstract a, a′) | a′ = a + v + T·b·c: follows from the paper's congruence ×2m²b; jε < 1 dropped | v ≥ 0: a mod T ≥ T − v ⟺ {u} ≥ 1 − jε; v ≤ 0: a mod T < −v ⟺ {u} < jε (strict for τ < 0): same |
| Lemma 3 | `left_difference`, `even_halfTerm` | paper's minus j₁ < j₂ | exact equality A(k₁) − A(k₂) = m³H − W + nδ: stronger than ≡ (mod 1); parity: (2∣n) or (s odd, 2∣p) ⊇ paper's two cases |
| Prop. 4 | `criterion` | 0 < m, i, j ≥ 0 (implied); j₂ε < 1 and j₁ < j₂ dropped | the same disjunction of digit equalities |
| test 1 | `even_far` + `even_halfTerm` | 2∣H, ‖Ω‖ ≥ pε | criterion's hypothesis |
| test 2 | `double_far` | ‖2Ω‖ ≥ 2pε, any H | criterion's hypothesis |

Dropping j₂ε < 1 is sound: `two_misses` uses only 0 ≤ A mod T < T and the two one-sided bounds of `miss`, which hold
for any drift; I re-derived the bound −pδ < C + Tz < pδ (δ ≥ 0; symmetric for δ ≤ 0) by hand. Vacuity: the
hypotheses of `criterion` hold together at 3,585 tested (wall, pair) instances (below), so the theorem is not vacuous.
Slip in NOTES (harmless): "nine printed axiom lists" — the file prints nine, my check adds `pair_raw` (ten), all
within the three standard axioms.

## Scan, compile, axioms

Scan of `Wall.lean` for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: **clean** (only the nine `#print axioms`
lines; `decide` on closed numerals, `set_option maxHeartbeats`). Compiled on eventeo in
`~/research/contrib-check-pr74-a/lean/` (links to the resolved packages as in `contrib-check-pr46-a`, Mathlib
`fc4f59e`), systemd user scope MemoryMax=7500M, MemorySwapMax=0, nice 15, `lean -DwarningAsError=true`:
`Wall.lean` **exit 0** (05:37:16–05:37:25 UTC, 14 GB available), my `A/AxCheck.lean` (`#check` of all ten statements,
`#print axioms`) **exit 0**. Axioms: `even_halfTerm`, `even_far`: [propext, Quot.sound]; `pair`, `pair_raw`, `miss`,
`left_difference`, `two_misses`, `criterion`, `double_far`, `digit_eq`: [propext, Classical.choice, Quot.sound].
Output `A/lean.out` (the wrapper script's own final status 1 is its last `[ … ] && exit` test, not a Lean failure).

## Independent test (`A/t74.py`, my code, exact Fractions/integers; `A/run1.out`, seed 7401, 29 s on eventeo)

0 failures in: the dictionary Lean `digit` = paper Z (17,784 cases, k from −12 to 11, m ≤ 39) and Z against actual
b-adic expansions of (x/m)³ (high digits) and −X/m³ (low digits) (7,410); Lemma 1 (113,310), Lemma 2 (7,305 misses),
Lemma 3 and the W/T = Ω, parity claims, `pair_raw`, `left_difference`, `far` ⟺ ‖Ω − H/2‖ ≥ pε at 56,655 walls (I/H ×
τ ± : 21,015 / 18,750 / 8,550 / 8,340), m up to 10¹²; Proposition 4 at 3,061 applying instances (852 with exactly one
pair colliding); test 1 (2,635) and test 2 (1,756) imply the criterion; the Lean statements in their own generality
(any integer X, q, D of either sign, i, j ≥ 0 unordered, 680 walls); `two_misses` exhaustively (T ≤ 10, B ∈ {1, 2, 5},
i, j ≤ 4, |δ| ≤ 7, 4.37 M cases, 10,218 configurations at the equality boundary). **XII16 §0 item 2** (m = 69, x = 7,
q = 2, τ = −4, D = 1, s = 6, ζ = 10, t = 0): (2, 4): ‖Ω − H/2‖ = 4/23 < pε = 280/1587 (short by 4/1587 = 3η/m),
criterion fails and neither pair collides; (2, 6): 32/69 ≥ 1120/4761, criterion holds, only the second pair collides.

## Not checked

Lemma W of XII-14 as a special case is not stated in Lean (immediate). No Lean check of non-vacuity (tested
numerically only). The contributed `test.py` not run (by rule). Rule breaches: none. Nothing of mine left running on
ivory or eventeo (a `lean … AxCheck` at nice 10 seen at 05:37:50 is another referee's; mine ran at nice 15 and exited).
