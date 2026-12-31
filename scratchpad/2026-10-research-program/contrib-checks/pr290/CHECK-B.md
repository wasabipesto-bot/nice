# Check B of pull request 290 (`contrib/lumen/finite-saving/`, claim 289): display (2) of C4.37 from C4.79

Referee B (from the foundations; own programs, exact arithmetic). Lean not compiled by me. `B/FIRST.md` was written
(23:54 UTC) before the contributed argument was read. The compile report is compared in §14.

## 1. Verdict

**PROVED AS STATED, given C4.79** (B: holding on every case computed; no error, no gap, no counterexample, no
hypothesis that nothing satisfies). `finite_saving`, `joint` and `equation_two` hold on every case computed with
exact integers and rationals (π enclosed by 333/106 < π < 355/113; real powers by integer roots and integer
powers of both sides). `equation_two` IS display (2) for the parameters of C4.37 §1, with the implied constant
made ONE and no threshold in b; it is stronger than the record in both respects and wider in the shift, and the
strengthening is believable because the room is enormous (G = b^(γi) ≥ b^100). What is tested is the
majorant of C4.79 against b^(−10γi) and every derived hypothesis, NOT the mass on an actual grid: no grid in the
range of either theorem can be enumerated (§11). First, as the assignments ask: no difference between
`equation_two` and display (2) goes against the record; all are stronger or wider (§3, Q7).

## 2. My own derivation (FIRST.md, before reading the argument) beside the Lean

With X = b^m, G = b^(γi), R = b^(i−m), D = ⌈XG⌉, M = ⌈XG³/4⌉, w = 1/(4M), `upper(M, 2D, R, w)` =
4D·[(32448 + 194688·d(M))/(w²R) + 6912(2D)^(5/3)/(wR²) + 61406100π²/(wR^(2/3))]. I derived, before reading:
D ≤ 2XG, XG³ ≤ 4M ≤ 4XG³, 48Dw ≤ 1 from G² ≥ 96, R ≥ X³G^k ⇐ 4c + kγ ≤ 1, and after multiplying each term by
3G^10 the numerators 87220224·X³G^18, 10616832·X⁴G^16, 94319769600·X²G^14 against R, R², R^(2/3); constant one once
G^10 ≥ 94319769600 (G ≥ 12.516); d(M) ≤ 1 + i·log₂b ≤ bi + 1 ≤ b³ ≤ G with i ≤ b; equation_two vacuous below
b = 500010, joint below b = 144. The Lean (FSGrid, FSRoots, FSTerms, FSFinite, FSBase, FSRecord, read in full) is
exactly this route: the same three numerators (the notes' table), the same bounds D ≤ 2XG and 4M ≤ 4XG³, π ≤ 4
(my π² ≤ 16), the same depth chain, and `reserve` (10^12 ≤ G^10) in place of my 94319769600 ≤ G^10, which is
why its threshold is G ≥ 16 (the least integer with 10^12 ≤ G^10: 15^10 < 10^12 ≤ 16^10) rather than 12.52.
The `Scale` lemmas, re-derived: `freq` D < XG + 1 ≤ 2XG (XG ≥ 1); `lower`; `count` M < XG³/4 + 1
≤ XG³ (XG³ ≥ 16³); `short` 48D ≤ 96XG ≤ G²·XG ≤ XG³ ≤ 4M (96 = 48·2, the 2 of D ≤ 2XG); `size` 8M ≤ 8XG³ ≤
X³G^36 (8G³ ≤ G⁴ ≤ G^36, X ≤ X³); `grid`: Mw = 1/4 by definition, Nw = N/(4M) ≥ R/(4M) ≥ 2 by `size`, R/N ≤ 1.
`sixth` (∛(2D))⁵ ≤ (∛(2D))⁶ = (2D)² needs ∛(2D) ≥ 1, i.e. 2D ≥ 1 (D ≥ 1 since XG ≥ 16); `root_large` by cubing;
`depth_cost` 32448 + 194688h ≤ 32448G + 194688G = 227136G (G ≥ 1, h ≤ G); `spare` a ≤ 10^12 ≤ G^10. All sound.
The coefficients: 87220224 = 8·227136·16·3 (4D ≤ 8XG, (4M)² ≤ 16X²G⁶); 10616832 = 8·6912·16·4·3 ((∛(2D))⁵ ≤
(4XG)², 4M ≤ 4XG³); 94319769600 = 8·61406100·16·4·3 (π² ≤ 16). Recomputed exactly (`b290.py`).

## 3. (a) Is `equation_two` display (2) for the parameters of §1? Yes (Lean as printed in Check290.log, l. 132–145)

| record (TRANSFER.md §1, §2) | Lean | verdict |
|---|---|---|
| m = ⌊ci⌋ | `splitIndex` = ⌊ci⌋₊ (natural floor) | same for c ≥ 0 (c > 0 assumed) |
| r = i − m, R_* = b^r | `level` = b^(i − m), natural subtraction | same: m ≤ i by `split_le` (c ≤ 1) |
| D = ⌈b^(m+γi)⌉ | `cutoff` = ⌈b^(m+γi)⌉₊, real power | same (argument > 0) |
| ⌈|I|·b^(m+3γi)⌉ intervals, |I| = 1/4 | `cells` = ⌈b^(m+3γi)/4⌉₊ | same |
| equal half-open intervals of length w | `width(cells)` = 1/(4·cells) = |I|/count | same (w ≍ b^(−m−3γi) made exact) |
| N real, N ≥ b^((1−c+6γ)d) | the same, d in the exponent | same |
| T ≤ i ≤ d ≤ b/10, T = ⌈100/γ⌉ | ⌈100/γ⌉₊ ≤ i ≤ d ≤ b/10 (natural division) | same: for natural d, d ≤ ⌊b/10⌋ ⟺ d ≤ b/10 |
| 0 ≤ ξ < 1 | any real ξ | wider |
| 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c) | 0 < c, 0 < γ, 100γ < min(c, 1 − 4c) | same (c < 1/4 implied) |
| ≪, constant depending on c, γ; b sufficiently large | constant 1; every b ≥ 2 | stronger |
| z_* ≥ 3b/4, Z | absent | not used by (2), which concerns the grid only |

Nothing the record assumes for (2) is missing from the Lean hypotheses, and nothing assumed in Lean lies outside
the record's range. **"Constant one, every b ≥ 2" is believable and holds on every case computed**: the room comes
from γi ≥ 100 (G ≥ b^100 ≥ 2^100) in `equation_two` and from γi ≥ 4 with i ≤ b in `joint`, which together force
b ≥ 144 and G ≥ b⁴ ≥ 144⁴ ≈ 4.3·10^8 (γ ≤ (1 − 4c)/36 ≤ 1/36 needs i ≥ 144); the binding constant is the third
term's 94319769600 against G^10. **For b < 500010 `equation_two` is vacuous** (γ < min(c, 1 − 4c)/100 ≤ 1/500, so
⌈100/γ⌉ ≥ 50001 > ⌊b/10⌋); b = 2 has an empty range in both theorems.

## 4. (b) The left side

`mass (cells) (level) N ξ (width (cells)) (frequencies (2·cutoff))`: by the printed `mass m R N ξ w S` (compile-
2026-12-30d, section 286) the first argument is the number of intervals (= cells), the second the R of the phase (= level
= R_*), then N, ξ, the width (= width(cells)), the set; `frequencies (2·cutoff)` = {0 < max(|u|, |v|) ≤ 2D}
(`mem_frequencies`), the inclusive cutoff 2D with D = `cutoff`. This is the left side of `twice_cutoff` at
(m, R, w, D) = (cells, level, width(cells), cutoff), which both referees of C4.79 identified with the left side of
(2) (checked there on 12 and 39 small grids); I did not re-evaluate it: this pull request changes only the parameters.

## 5. (e), (f), (g) From the base to the `Scale`, the logarithm, `equation_two` from `joint` (re-derived)

- `large_level`: 3m + 36γi ≤ i − m ⟺ 4m + 36γi ≤ i, from m ≤ ci and 4c + 36γ ≤ 1. Equality possible (ci
  integral and 36γ = 1 − 4c): computed at b = i = 144, c = 0, γ = 1/36 and b = i = 288, c = 1/8, γ = 1/72.
- `large_G`: b^(γi) ≥ b⁴ ≥ 16 and ≥ b³ from γi ≥ 4, b ≥ 2 (rpow monotone in the exponent for b ≥ 1). Sound.
- `cutoff_eq`, `cells_eq`: b^(m+γi) = b^m·b^(γi), b^(m+3γi) = b^m·(b^(γi))³ for b > 0: correct rpow identities, so
  `cutoff`, `cells` are exactly the ceilings of `Scale` with X = b^m, G = b^(γi).
- `sample_size`: i − m < (1 − c)i + 1 ≤ (1 − c)i + 6γi ≤ (1 − c + 6γ)d: the middle step needs 6γi ≥ 1 (from
  γi ≥ 4), the last d ≥ i and 1 − c + 6γ ≥ 0 (c ≤ 1). Then b^(i−m) ≤ b^((1−c+6γ)d) ≤ N (b ≥ 1). Sound.
- `cells_le`: b^(m+3γi)/4 ≤ b^(m+3γi) ≤ b^i, from m + 3γi ≤ (c + 3γ)i ≤ i, i.e. c + 3γ ≤ 1, which follows from
  36γ ≤ 1 − 4c and c, γ ≥ 0. `depth_bound`: M ≤ b^i ≤ 2^(bi) < 2^(bi+1) (b < 2^b), so d(M) ≤ bi + 1 ≤ b² + 1 ≤ 2b²
  ≤ b³ (i ≤ b, b ≥ 2), and b³ ≤ G. Sound; the record's asymptotic absorption of the logarithm is replaced by an
  exact inequality valid for every b ≥ 2 **given i ≤ b** (it is false without a bound of this kind: §8, M8).
- (g) `equation_two` → `joint`: 100γ < 1 − 4c gives 36γ ≤ 1 − 4c (γ > 0); ⌈100/γ⌉₊ ≤ i gives 100 ≤ γi (so ≥ 4);
  d ≤ ⌊b/10⌋ ≤ b. **Not used: c > 0, 100γ < c, and the factor 10 in b/10** (room, not a defect). joint itself
  needs c ≥ 0 only for the natural floor and c ≤ 1 for the natural subtraction.

## 6. (h) The exponents, beside the record's three (exponent of b divided by i, constants and logs aside)

| term | record §2.3 | Lean's bound (X = b^m ≤ b^(ci)) | difference |
|---|---|---|---|
| first | 4c − 1 + 7γ (+ log) | 4c − 1 + 8γ (log ≤ G) | one γ: the logarithm absorbed by G = b^(γi) |
| second | (17c − 6)/3 + 17γ/3 | 6c − 2 + 6γ | (c + γ)/3: from (∛(2D))⁵ ≤ (2D)² |
| third | (8c − 2)/3 + 4γ | (8c − 2)/3 + 4γ | none |

Lean never uses the exponents: it uses R ≥ X³G^36, i.e. 4c + 36γ ≤ 1, under which its three are at most −28γ,
−1/2 − 48γ and −20γ; the third is exactly −20γ at equality, which is why 36 is the coefficient (it leaves
10γi for the target and 10γi = G^10 ≥ 10^12 for the constants). Under the record's 100γ < 1 − 4c the record's
three are below −93γ, −7/12 − 136γ and −188γ/3 (each < −20γ, as the record says; both checked by hand).

## 7. (c), (d) `Scale`, `finite_saving`, the three terms: exact evaluation (`B/finite.out`)

ρ_k = (term k of `upper`)·3G^10, so the share holds iff ρ_k ≤ 1; the total holds iff the verified upper enclosures sum
to at most 3. Grid: G ∈ {16, 16 + 10^−12, 33/2, 17, 20, 24, 32, 64, 100, 1024}; X ∈ {1, 1 + 10^−12, 3/2, 2, 3, 10, 100,
1000}, plus XG and XG³/4 at and 10^−12 either side of three integers each, plus X = 4(2^⌊G⌋ − 1)/G³ (M = 2^G − 1,
depth = G) and that X + 10^−12; R = X³G^36·{1, 2, 10^6}, N = R. **246 cases within depth(M) ≤ G: every `Scale`
lemma (`freq`, `lower`, `count`, `short`, `size`, `grid`, `root_large`, `sixth`, `reserve`, `depth_cost`), every
share and the total hold; no failure.** Worst ratios: ρ1 ≤ 5.00·10^−16 (X ≈ 64.0, G = 16, M = 65535, depth 16);
ρ2 ≤ 4.56·10^−63 (X = 1 + 10^−12, G = 16, D = 17, M = 1025); **ρ3 ≤ 7.035·10^−3 (same point: the third term uses
under 0.71 % of its share; at X = 1, G = 16, D = 16, M = 1024: 6.614·10^−3)**. The Lean chain allows ρ3 up to
94319769600/16^10 ≈ 0.0858, a factor ≈ 12 above the exact value (D ≤ 2XG and π² ≤ 16 are the losses).

## 8. The record's parameters: `joint` and `equation_two` exactly (`B/record.out`)

Each case: every hypothesis of `joint` (and of `equation_two` where marked E), every derived condition (D ≤ 2XG,
XG³ ≤ 4M ≤ 4XG³, 48D ≤ 4M, 8M ≤ R, R ≥ X³G^36, G ≥ 16, depth ≤ G, M ≤ b^i, R ≤ b^((1−c+6γ)d)), the three shares
and the total, exact (real powers b^(p/q) through q-th integer roots and q-th powers of both sides; D and M exact).

| case | b, c, γ, i, d | notes | ρ3 (largest) | all hold |
|---|---|---|---|---|
| J144 | 144, 0, 1/36, 144, 144 | smallest `joint`; R = X³G^36 exactly; depth 85 | 3.4·10^−77 | yes |
| J145 | 145, 0, 1/36, 144, 145 | d > i | 2.6·10^−77 | yes |
| J288eq | 288, 1/8, 1/72, 288, 288 | 36γ = 1 − 4c, ci integral, R = X³G^36 | 3.1·10^−89 | yes |
| J300frac | 300, 1/8, 1/72, 289, 300 | ci = 36.125, γi = 289/72 | 4.0·10^−91 | yes |
| J340frac | 340, 1/7, 1/84, 340, 340 | 36γ = 1 − 4c, γi = 85/21 | 3.5·10^−97 | yes |
| J1000 | 1000, 1/5, 1/200, 1000, 1000 | γi = 5 | 7.3·10^−181 | yes |
| C8a, C8b | 256, 1/16, 1/48, 192/192, 198/204 | the contributed controls | ≤ 3.4·10^−87 | yes |
| C20a–c (E) | 2^20, 19/100, 1/1000, 100000 to 104850 | the contributed controls; γi = 2001/20 etc. | ≤ 1.3·10^−87891 | yes |
| E500010 (E) | 500010, 1/5, 100/50001, 50001, 50001 | **smallest `equation_two`**; γi = 100 | 2.8·10^−30009 | yes |
| E500019 (E) | 500019, same | d = ⌊b/10⌋ with b/10 non-integral | 2.5·10^−30009 | yes |
| E603000 (E) | 603000, 201/1000, 1/600, 60300, 60300 | γi = 201/2, ci = 12120.3 | 7.4·10^−37407 | yes |

ρ1 and ρ2 are smaller still in every case (at most 1.9·10^−156, at J144). Sizes reached: D and M up to 404,710 bits,
exact powers of about 10^7 bits (estimated from the exponents). The joint cases at b < 500010 fail the `equation_two` hypotheses (as they
must: §3). What this cannot reach: all (b, c, γ, i, d); only points.

## 9. Mutants (`B/mutants.out`, `B/exponent.out`; "fails" = the C4.79 majorant exceeds the target or a hypothesis
of `twice_cutoff` fails; the mass itself is never computed, so no mutant shows the mass above the target)

- **M1, G ≥ 16 lowered** (X over 6 values, G on a 1/8 grid, R = X³G^36): first share holds from G = 5/2, second
  from 2, third from 39/4, the total from 35/4, 48Dw ≤ 1 from 29/4, Nw ≥ 2 from 2; `reserve` from 127/8. Least real
  G of Lean's closed forms: 87220224 ≤ G^18 at 2.7615, 96 ≤ G² at 9.7980, 94319769600 ≤ G^10 at 12.5158,
  10^12 ≤ G^10 at 15.8489. So 16 is set by `reserve`; the finite statement holds through C4.79 down to G = 35/4 on the grid.
- **M2, X³G^36 ≤ R weakened to X³G^k ≤ R**: at G = 16 every share holds for k ≥ 34 (k = 35: ρ3 = 0.042; k = 34:
  0.267) and fails at **k = 33 (ρ3 = 1.69)**; k = 30 fails at G = 16 (ρ3 = 433) and holds from G = 177/4.
- **M3, depth(M) ≤ G dropped**: at X = 1, G = 16 the first share holds while depth ≤ 3.23·10^16 and the whole
  bound while depth ≤ 9.68·10^16. Exact failure: X = 2^k, G = 16, R = X³G^36 (every other hypothesis met): the
  first term alone exceeds G^−10 iff k ≥ 97,024,294,930,753,712 (integer test). The hypothesis is needed in kind,
  not in size (the room is ~10^15).
- **M4, M = ⌈XG²/4⌉**: 48Dw ≤ 1 fails (G = 16: D = 16, M = 64); holds from G = 49 on the grid. The majorant itself
  still holds (it is smaller). The failing condition is the hypothesis 48Dw ≤ 1 of `twice_cutoff`.
- **M5, D = ⌈XG²⌉**: 48Dw ≤ 1 fails up to G = 48 (holds from 49); the total still holds at G = 16 (ρ3 = 0.106).
- **M6, exponent 10 → E**: at G = 16, X = 1, E = 11 holds (ρ3 = 0.106; Lean's own chain would need G ≥ 16.5),
  **E = 18 fails** (ρ3 = 2.84·10^7; total fails); least integer G for E = 18: 85281. At G = 16 the first share holds
  for E ≤ 22, the second for E ≤ 61, the third for E ≤ 11, the total for E ≤ 12 (fails at 13 at every X). At the
  record's parameters: J144 holds at E = 18 (ρ3 = 3.9·10^−8) and fails at 19 (16.9); J288eq at E = 19 loses the third
  share (1.057) but keeps the total, fails at 20; E500010 holds up to **E = 62** and fails at 63 (ρ3 ≈ 10^196),
  matching −188γ/3 ≈ −62.7γ (§6). The first term stops last (at −28γ in the 36-equality case).
- **M7, 35γ ≤ 1 − 4c**: cannot fail in the record's form (room): γ ≤ 1/35 and γi ≥ 4 force i, b ≥ 140, so G ≥ 140⁴;
  computed at b = i = d = 140, c = 0, γ = 1/35 (R = X³G^35 exactly; ρ3 = 5.5·10^−71) and b = i = d = 350, c = 1/10,
  γ = 3/175 (ρ3 = 2.5·10^−133). (`large_level` as stated then fails, so the Lean proof would need G^35.)
- **M8, i ≤ b dropped in `depth_bound`**: b = 2, c = 1/5, γ = 1/250, i = d = 1000: depth(M) = 211 > G = 16, while
  the majorant still holds (ρ3 = 3.8·10^−14; R exceeds X³G^36 there). A true failure of the route: b = 2, γi = 4,
  ci = m, 4c + 36γ = 1, i = 4m + 144: the first term alone exceeds b^(−10γi) iff m ≥ 97,024,294,930,753,712
  (i ≈ 3.88·10^17). So some bound on i in terms of b is needed; i ≤ b is far more than enough.
- **M9, N ≥ b^((1−c+6γ)i)**: still enough (`sample_size` uses d only through i ≤ d); checked on four joint
  cases. Room.

Hypotheses stronger than needed (room): G ≥ 16 (≈ 8.75 suffices through C4.79), depth ≤ G (≈ 10^16 at G = 16),
36 (34 at G = 16; in `joint`, where G ≥ 144⁴, less still: by the chain, not computed), c > 0, 100γ < c, d ≤ b/10 (d ≤ b), i ≤ b (in `joint`).

## 10. Which statements of C4.72 to C4.79 it uses

Directly (grep of the six modules): of C4.79 (`DEBound`) `twice_cutoff` (once, in
`finite_saving`, with exactly its hypotheses: `Grid M R N (width M)` from `Scale.grid`, D natural, 48·D·width M ≤ 1
from `Scale.short`, any ξ) and the definitions `upper`, `depth`, `frequencies`; of C4.78 (`SEBound`, `SECombine`)
the definitions `mass`, `Grid`, `root` and the lemmas `root_cube`, `root_nonneg`, `root_pos`. Nothing of C4.72 to
C4.77 directly; through `twice_cutoff` it rests on `short_shell` of C4.78 and so on C4.72 to C4.77, and its left side
is built from their definitions (`Intervals.weight`, `start` of C4.77, `NearVertex.average` of C4.76, `KL.wave` of
C4.72). If C4.79 were withdrawn: the `Scale` lemmas except `grid`'s target, `reserve`, `sixth`, `root_large`, the
three term bounds as inequalities between reals, `cells_le`, `large_level`, `sample_size`, `record_scale` would
stand as arithmetic (`depth_bound` and `upper_le` only with `depth`, `upper` re-defined); `finite_saving`,
`joint`, `equation_two` fall.

## 11. (i) Size, content, what is tested

- Non-empty ranges: `joint` from b = 144 (b = i = d = 144, c = 0, γ = 1/36); `equation_two` from b = 500010
  (i = d = 50001, γ = 100/50001, c = 1/5: ⌈100/γ⌉ = 50001, 100γ = 10000/50001 < 1/5). Below these the theorems are
  vacuous; at b = 2 both are.
- Smallest sizes where they apply: `joint` at b = 144: R_* = 144^144 ≈ 10^310.8, N ≥ 144^168 ≈ 10^362.6,
  M = 144^12/4 ≈ 2.0·10^25 intervals, D = 144^4. `equation_two` at b = 500010: R_* = b^40001 ≈ 10^227965,
  N ≥ b^40600.8, M = b^10300/4, D = b^10100. b^(−10γi) is below 1 and the trivial bound is (4D + 1)² − 1, so the
  bound always has content; none at a size any computer reaches.
- Tested: the C4.79 majorant and every derived hypothesis at the points of §§7 to 9. Not tested: the mass itself
  (`twice_cutoff` relied on as recorded) and the ranges between the computed points.

## 12. The rules of claim 289, one by one: all met

Both ceilings at, and 10^−12 either side of, integers (Lean: exact `⌈·⌉₊`; mine §7); the smallest scales (X = 1,
G = 16, R = N = X³G^36; b = 144 and 500010 in the record range); X much larger than G (up to 4(2^G − 1)/G³, ≈ 6.7·10^299
at G = 1024); the largest interval count (M = 2^G − 1 with depth = G; M ≤ b^i in `cells_le`); equality in the scale
inequalities (R = X³G^36, 36γ = 1 − 4c with ci integral, depth = G); the full inclusive frequency range
(`frequencies (2·cutoff)`); width and sampling derived (`short`, `grid`, `sample_size`); all three terms kept with
their constants; fractional powers by positive root identities (`root_cube` in `sixth`, `root_large`; rpow identities
in `cutoff_eq`, `cells_eq`, `saving_eq`); independent exact tests (§§7 to 9). Stop conditions not triggered: the
hypotheses hold throughout the record's range, the logarithm is absorbed for every b ≥ 2 under i ≤ b, no term loses
the target exponent. No claim beyond (2) (the notes' "Limits").

## 13. The nine common questions

1. **Proved as stated?** Holding on every case computed (§§7 to 9), hypotheses in exact rationals, real powers
   compared through integer powers of both sides, π enclosed; no error, gap or counterexample. Given C4.79.
2. **The record's object?** Yes (§4): the phase R_*(ut² + vt³) with e(x) = exp(2πix), the shifted grid on
   I = [1/2, 3/4), the punctured closed max-norm square of radius 2D (both signs, both axes), the weights P_J as
   shares of the samples of I and the means over each J's own samples, as identified by both referees of C4.79.
   (The shell, vertex and condition-(3) clauses concern C4.75 to C4.78 and are inside `twice_cutoff`.)
3. **Hypotheses**: as printed in Check290.log l. 62–67, 117–145 and listed in the assignment (§3 above sets each
   beside the record). They hold together (§8); the record's §1 sentences ("Fix 0 < c < 1/4 and γ > 0 such that
   100γ < min(c, 1 − 4c)", "T ≤ d ≤ b/10", "N ≥ b^((1−c+6γ)d)", "T = ⌈100/γ⌉", "m = ⌊ci⌋ …") give every one.
4. **Constants**: re-derived (§2) and tested by mutants that must fail (§9); mutants that cannot fail are room.
5. **The rules of claim 289**: all met (§12).
6. **The contributed controls** (`check.py`, read, not run; it prints counts only): reproduced with my own code
   (`B/controls.out`): its 40 finite points (G ∈ {16, 33/2, 25, 64, 4096}, the ceiling points, M = 2^G − 1 at five G)
   all hold, worst ρ3 = 6.82·10^−3; its 23 depth tests hold; its five record examples are C8a, C8b, C20a–c of §8.
7. **Differences from the recorded text**: constant one in place of ≪ (explicit constant, stronger); every b ≥ 2
   in place of "b sufficiently large" (wider; vacuous below b = 500010); any real shift (wider); the logarithm
   absorbed by an exact inequality under i ≤ b (explicit constant); the exponents of the first and second terms
   worse than the record's by γ and (c + γ)/3 (narrower in the route, harmless: the target 10γ has room); the
   joint statement on 36γ ≤ 1 − 4c, γi ≥ 4, d ≤ b (wider). No error.
8. **What the record may state**: "Display (2) of C4.37 is proved in Lean with constant one: for every integer
   b ≥ 2, 0 < c, 0 < γ with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d) and any real shift, with
   m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉ and I cut into ⌈b^(m+3γi)/4⌉ equal half-open intervals, the mean square of
   (2) is at most b^(−10γi) (`equation_two`); more generally under 36γ ≤ 1 − 4c, γi ≥ 4, i ≤ d ≤ b (`joint`); given
   C4.79 and through it C4.72 to C4.78; the range is empty below b = 500010 (below b = 144 for `joint`)." It must
   not state: (4), (5), (1), the strip estimates or any threshold of the transfer; the transfer estimate; a bound
   with content at a reachable size, or that any mass was computed; anything on conjecture 4 beyond "open".
9. **Anything that should stop the recording**: nothing found. The scan of the six modules for the brief's rule-5
   words gave no hit (mine: grep; the compile report agrees); the files compute only; `reproduce.sh` offers
   `lake exe cache get` under `GET_CACHE=1` (not to be used here, as the assignment says).

## 14. The compile report (read after FIRST.md and my own derivation, before the record-range results)

`compile-2026-12-30e/REPORT.md`, section 290, and `logs/Check290.log`: the printed `Scale`, `level`, `cutoff`,
`cells`, `upper_le`, `finite_saving`, `depth_bound`, `joint`, `equation_two` are what I read in the sources; no
difference. It finds the same unused hypotheses. Six modules exit 0, warnings as errors, 42 theorems on the three
standard axioms. Lean not compiled by me.

## 15. Rule breaches of my own

One: I listed my M4 folder once at 00:01 UTC, a minute after the detached start and before it was due; I then handed
back with the PID and due time, and looked once more after the coordinator's notice. Three short runs (`finite`,
`mutants`, `controls`) ran in the foreground under `timeout 280`. Nothing of mine is left running on ivory or the M4.
