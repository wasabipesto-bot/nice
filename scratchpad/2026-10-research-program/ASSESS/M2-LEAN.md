# M2-LEAN: what a Lean proof of Theorem M2 (conjecture 12, the g = 4 family) would cost

Assessor: one Opus agent, alone, 2026-12-15 (no proving, no builds, no eventeo; reading and `grep` on ivory only).
I did not wait for the second reading of PROOF2 now in progress, and did not open `readB-M2/`.
Read: `PUSH24/XII2/PROOF2.md` (all), `PROOF.md` (all: Theorem M, on which M2 rests), `CHECK.md` lines 1–25,
`CHECK2.md` lines 1–100. Lean: the statement lists (grep) of `F12B/conj12b/F12B/{Defs, Junctions, TwoRun, Blocks,
Decomp}.lean` and `F12/conj12p/F12/{Defs, Bridge, Digits, Expsum, Cert, Main}.lean`; `TwoRun.lean` 55–150
(`sq_dig`, `cube_dig`); `Defs` of both; `F12/Main.lean` 15–30; `Expsum.lean` 99–172 (`gauss_fejer`, `Us_gauss`);
`Bridge.lean` headers of `sq_hi`, `cu_hi`.

## Answer

| question | answer |
|---|---|
| **Recommendation** | **Defer; third of the three.** If it is done, target **M2 for b ≥ B₀** with B₀ = 1,600,001 (P ≥ 200,000, Lemma B as written) or 8,000,001 (P ≥ 10⁶: Lemma B's margin is 2.38 there, against 1.012 at 200,000). Do not formalise "every base". Its value in Lean is lower than the other two: M2 closes one family of conjecture 12, but no range of bases, because the classification lemma (every long end comes from a named family) is unproved. |
| The theorem | In every base b with 4 \| m = b − 1, M = m/4, no nice two-run number [a]^u[c]^v has both digits a ≠ c in F(m) = {x = 2r : 0 < r < 2M, r³ ≡ t (mod 2M), t ∈ {±1, ±2}}. |
| "Cites nothing"? | **Not so.** PROOF2 builds on `PROOF.md`'s Theorem M and its Lemmas 5, N, P, S, C, E, W, Q, 7, 8 (all proved in writing and checked once), and on two finite inputs. **[C12]**: the computation that b ≤ 100,000 has only the root 69. **`cert.py`** (Lemma B′): 8,252 primes 12,500 ≤ P < 200,000. Theorem M also uses [C12]'s reduction to the two ends; in Lean that comes from niceness directly. |
| Rests on a computation over bases? | **Yes, twice.** (1) [C12] through b = 100,000. **Not kernel-feasible** (my estimate, not measured): ≈ 25,000 bases × family digits × up to ~M/2 positions of distinctness test, 10⁹–10¹⁰ steps. (2) `cert.py`: ≈ 8,252 primes × (2 ω × 2 t × slopes × 3 boxes), up to 128 points each with a modular inverse and a cyclic-gap test, ~10⁸ steps. **Probably not kernel-feasible at reasonable cost** (not measured). An external certificate in sorted form would make the check linear, but it is still ~10⁸ Nat operations. Both are avoided by B₀ ≥ 1,600,001. |
| Reuse | **Digit side, substantial (≈ 800–1,200 lines saved).** From F12: the end digits of single-digit runs (`sqHi`, `sqLo`, `cubeDig`, `sq_hi`, `cu_hi`, `sq_lo`, `cu_lo`; `cubeDig` *is* Lemma N(i)), the power congruences (`pow_b_mod_cube`, `inv_pow_cube`), `tworun_*`, `len_*`, `nice_*` (the [C12] reduction in Lean form), and `gauss_fejer` (a Fejér-weighted quadratic Gauss bound, any modulus, under a non-divisibility hypothesis). From F12B: `TwoRun`, `NiceDig`, the junction formula `dig_of_junctions`, `sq_dig`/`sLab` (the square digit at a position ≥ 3 above the last junction as a label: this is Lemma Sq(i)), `X2_top`/`X2_bot` (the segment constants), `blk_*`. |
| New | Lemma 5 and Corollary 1 (2-adic); Lemma N(ii)–(iii) (normal form mod m and the phase ψ); the walls P, S, C, E, W (five-row table) and Q; Lemmas 7, 8; Theorem M's case analysis over 𝓔; the core-case Corollary (exactly three digits); Lemma T and Corollary T; Lemma Sq(ii)–(iii) and the collision criterion; **the Eisenstein ideal Λ and Cov2, Cov3**; Ω; R0 and the box floors; R6 (with the circular case) and R7; **Lemma B**; Lemma R and assembly. |
| Legs and lines | **≈ 7,000–9,000 lines, ≈ 13–16 legs + 2–3 contingency.** Like F12B, which had 6,630 lines in 12 legs. |
| Riskiest three | (1) **Lemma B**: tents, Fourier aliasing, Gauss sum mod P with the mod-2 factor, layer-cake lower bound; 1.2 % margin at P = 200,000. (2) **Λ, Cov2 and Cov3**: the covering radius of an Eisenstein ideal, the rank-2 image argument, g \| P for odd α + β − γ, and the count in an eroded box by Voronoi tiles. (3) **R6's circular case** (C, D, t = 1) together with the Lemma W wall table, which the author names as the place where an error would hide. |
| Biggest obstacle | Lemma B with Cov2's counting part: two-dimensional geometry of numbers over ℤ[ω], plus a Fourier argument, both absent from our packages and (unverified) from Mathlib in this form. |

## 1. What M2 is made of (dependency, by size)

Theorem M (`PROOF.md`): Lemma 5 → Corollary 1 (t = ±1); Lemma N (cube digit normal form at both ends);
Lemmas P, S, C, E, W (reflection walls: each run ≤ σ/2 + √M + 4D + 1); Lemma Q (square factors); Lemmas 7, 8;
the case analysis that leaves M ∈ 𝓔; the core Corollary (M = 2P: three admissible digits).
PROOF2: Lemma T + Corollary T (𝓔 → M = 2P); Sq + collision criterion; Λ, Cov2, Cov3; Ω (the ω–ω pair);
R0, box floors, R6, R7, B, B′, R (the R1 pairs); assembly.

| block | lines (estimate) | reuse |
|---|---|---|
| bridge to `Niceness.Nice`, TwoRun, lengths, u + v ≥ b/5, forced digits at both ends | 300 | F12 `Digits`, `Bridge`; F12B `TwoRun` |
| Lemma 5, Corollary 1 | 150 | — |
| Lemma N (i) from `cubeDig`; (ii), (iii) | 300 | F12 `cubeDig`, `inv_pow_cube` |
| P, S, C, E, W (+ wall table), Q | 1,000 | — |
| Lemmas 7, 8 | 300 | — (cube roots in (ℤ/2M)^×; `Polynomial` root count mod P) |
| Theorem M case analysis; core Corollary | 700 | — (√M handled by `Nat.sqrt` bounds) |
| Lemma T, Corollary T | 550 | — |
| Sq (ii), (iii), collision criterion | 400 | F12B `sq_dig`, `sLab`, `X2_*` |
| Λ, Cov2 (existence and count), Cov3 | 900–1,200 | — |
| Ω (six ℤ[ω] identities, intercept case split mod 4) | 500 | — |
| R0, box floors | 550 | F12 `sqHi`, `sqLo`, `cubeDig` |
| R6, R7 | 650 | — |
| Lemma B | 800–1,000 | F12 `gauss_fejer` (if the tent is taken discrete: decision 5) |
| Lemma R, main | 300 | — |
| **total** | **≈ 7,400–8,800** | |

## 2. Computation

The written M2 is "every base" only through [C12] (b ≤ 100,000) and `cert.py` (100,001 < b < 1,600,001, the box
statement only). In Lean, neither is worth doing by kernel evaluation (§ Answer). **With B₀ = 1,600,001** the proof
is computation-free, but Lemma B runs at a 1.2 % margin there, so a Lean-side loss of constants raises B₀.
**With B₀ = 8,000,001** (P ≥ 10⁶) the margin is 2.38× (`CHECK2.md`). The checker's table puts 7.72× at P = 10⁷.
The theorem then says nothing about 100,001 < b < B₀ for this family. The written proof covers that range with the
certificate, and a Lean statement should say so in its docstring.

## 3. Decisions for the designer (a stronger model), and whether the text fixes them

| # | decision | fixed by the written proof? |
|---|---|---|
| 1 | target and threshold B₀ (1,600,001 or 8,000,001 or larger); the statement's form (as `conj12_prime`: digit list, `¬ Niceness.Nice`, plus `4 ∣ b − 1` and both digits in F(m)) | no |
| 2 | whether to check `cert.py` in the kernel (probe the cost on eventeo first) or drop it | no |
| 3 | one digit interface: F12's end formulas (ℤ-indexed `cubeDig`) or F12B's junction labels for the middle segments; how Lemma Sq's ε-bound (\|ε\| ≤ 12b⁻⁴) is carried (integers, as F5 did, or reals) | math yes, interface no |
| 4 | ℤ[ω]: Mathlib (unverified whether an Eisenstein-integer type exists at the pin) or by hand on ℤ × ℤ with the norm x² − xy + y²; Λ = πℤ[ω] by the PID property (as written) or by an explicit short vector (pigeonhole: N(π) = P) | math yes (PID route), route no |
| 5 | Lemma B: continuous Fourier series of tents (as written) or discrete tents on ℤ/M, whose coefficients are ≥ 0 with Σ = 1, so no infinite series; whether `gauss_fejer` replaces the per-μ Gauss sum | no (written is continuous) |
| 6 | Cov2's counting part (area of an eroded box over covolume, via Voronoi tiles) as a discrete count, which is what Lemma B's layer-cake needs | no |
| 7 | the [C12] reduction (u + v = L, v ≤ J(c), u ≤ K(a)) as definitions J, K or used directly from niceness | no |
| 8 | Theorem M in full generality (all of 𝓔) or only the branch M2 uses. M2 needs all of Theorem M's case analysis anyway, so little is saved | yes (needs all) |
| 9 | Lemma W's five-row wall table: one lemma per row or a uniform statement | math yes |

## 4. The three riskiest statements, with reasons

1. **Lemma B (box bound, inequality (10)).** Several pieces have to be built at once: the aliasing of a product of
   two tents through μ ≡ n₂V_int⁻¹ + n₃, the CRT factorisation into a mod-2 factor and a mod-P quadratic Gauss sum
   of modulus √P, the degenerate frequencies μ ∈ {0, P} with parity classes, and the layer-cake integral over level
   sets. F12's `Us_gauss` handles only *prime* m. The modulus here is 2P, so `gauss_fejer` (any modulus) or a CRT
   step is needed. The constant is tight unless B₀ is raised.
2. **Λ, Cov2, Cov3.** The covering radius √(P/3) of an index-P ideal, the bound |[X]| ≤ (2/√3)|X|, the image of a
   real-linear map being the whole plane ker ℓ (rank 2 because A/B ∉ ℚ), g | M and g | P(α + β − γ), and the count
   in an eroded box. Each is short on paper and long in Lean, and no package of ours does geometry of numbers.
3. **R6, circular case (C, D, t = 1), and Lemma W's table.** The circular case works on ℝ/ℤ with a hole near
   Z₂ = 0 and the inequality 0.80203 + 0.2439 > 1. The wall table has parity conditions that `PROOF.md` §7 itself
   names as where an error would hide; the check found 50 % failures with step D instead of 2D.

## Not read

`PROOF2-v1.md`, `NOTES*.md`, `PROOF3.md`, `PROOF4.md`, `ROADMAP4.md`, `KILLTEST*.md`, `CHECK3.md`, `CHECK4.md`,
`CHECK.md` beyond its verdict, `CHECK2.md` beyond line 100, all scripts (`cert.py`, `check2.py`, …), `readB-M2/`
(in progress), `DAN12/C12`. The F12/F12B blueprints, and the proofs of the Lean lemmas named above (statements
only). The kernel-feasibility figures in §2 are order-of-magnitude estimates from the written descriptions, not
measurements.
