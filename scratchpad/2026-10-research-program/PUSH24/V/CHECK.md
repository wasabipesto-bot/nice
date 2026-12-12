# Independent check 2 of `PUSH24/V/PROOF.md` (Theorems F, V, R)

One checker, alone, 2026-12-12 05:12:55 – 05:38 UTC (`date -u`). Read PROOF.md cold, then SKETCH/NOTES,
the Lean sources it cites, and re-derived every step. Files: `check2/` (Lean scratch file, build log,
my scripts and their outputs). Nothing outside `check2/`, this file and one line of `PUSH24/PLAN.md` was
written; on eventeo only the new clone `~/research/leanc/ld-vcheck` was touched (no push, no `lake update`).

## Verdicts

| | verdict |
|---|---|
| **Theorem F** | **sound** (and true under weaker hypotheses than stated; see below) |
| **Theorem V** | **sound** (no error found; the one unverified step, Lemma 2.3, now compiles in Lean) |
| **Theorem R** | **sound** (as a conditional reduction; main term correct up to the stated factor 1/4) |

No ERROR was found. Two GAPs of the text are closed by this check (Lemma 2.3 and Lemma 2.2 / Corollary 2.5,
now compiled); no open GAP remains in the chain for F, V, R. Three SLIPs, none affecting a theorem.

## The theorems as I would sign them

Notation as in PROOF.md §0.1: N_c(n) = occurrences of c in the base-b digits of n² followed by n³;
ℒ = ⌊log₂ b⌋; t_k = k·b(b − 1)/2 mod (b − 1); `KFeasible`, `KNice` as in `Statements.lean` §5.

**Theorem F.** (a) For b ≥ 2, n ≥ 1: Σ_c N_c(n) = ℓ(n²) + ℓ(n³) and Σ_c c·N_c(n) ≡ n² + n³ (mod b − 1).
(b) ℓ(n²) + ℓ(n³) ∈ {5L − 3, …, 5L} for n with L digits. (c) For b ≥ 4096 and k ≥ 1:
`KFeasible b k` ⟺ kb ≢ 1 (mod 5) and not (b ≡ 3 (mod 4) and k odd); the roots of total length kb are
one interval 𝒞 of M ≥ 2b^{L−1} consecutive integers.
*Strengthening (mine, same proof):* (c) holds for every b ≥ 64 (the proof only needs M ≥ b − 1, and
M ≥ b^{L−1}(b^{1/6} − 1) − 1 ≥ b − 1 once b^{1/6} ≥ 2, L ≥ 2); with the exhaustive check below it holds for
every b ≥ 6 and k ≥ 1, and for b ∈ {2, …, 5} it fails exactly at (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1)
(the class is empty or has fewer than b − 1 roots; for larger k in these bases M ≥ b − 1 holds by the same
bound, so the list is complete). 4096 is not needed.

**Theorem V.** Let b, R₀ ≥ 1, j ≥ 0 be integers with G^447 ≤ b, G := ℒ + 5 + R₀ + 15⌈√j⌉ (true for
b ≥ 2^{L*}, L* = 5562 for (R₀, j) = (1, 0), reproduced exactly). Let J be any j-set of digits. For every
k ≥ b⁴ with `KFeasible b k` there is n ≥ 1 with ℓ(n²) + ℓ(n³) = kb, n² + n³ ≡ k·b(b − 1)/2 (mod b − 1),
N_c(n) = k for c ∈ J, and Σ_{c∉J} (N_c(n) − k)² < (46(b − 1)/R₀)². — Signed as stated.

**Theorem R.** Under (L¹) with R₀ = 12, j = 0 (every b ≥ 2^5564), k ≥ b⁴ feasible, A the roots of total
length kb with n² + n³ ≡ t_k, χ, 𝔪, P₀ as in §0.4:
#{n ∈ A : N(n) = k·1} ≥ (b − 1)|A|P₀/4 − ∫_𝔪 |χ(θ)| dθ. — Signed as stated. The main term is the right
one: the model count is (b − 1)·|A|·Mult_{N′}(k·1 − N^E) ≈ (b − 1)|A|P₀ (conditioning on the residue
multiplies the point probability by b − 1, and the b − 1 major arcs are coherent copies), and Theorem R keeps
1/4 of it (3/4 from the edge factor, minus 1/4 + 1/4 for the cube-minus-ball tail and the comparison).

## Lemma 2.3 (and 2.2, 2.5): the Lean compilation — settled, holds

Clone `~/research/leanc/ld-vcheck` of `ladder` at 563008a (same HEAD as the integration repo), packages
symlinked as instructed, Lean 4.36.0. Scratch file `Ladder/VCheck.lean` (copy: `check2/VCheck.lean`),
`nice -n 10 lake build Ladder.VCheck`: **build completed, exit 0, no `sorry`**; `#print axioms` gives
`[propext, Classical.choice, Quot.sound]` for every theorem (log: `check2/build3.log`). Compiled:

- `SetupW b w₂ w₃ N₁ M` := `Setup` **without** `hw : w₂ + w₃ = b`, `hw2`, `hw3`, `r2`, `r3`
  (fields hM, hN, s2, s3 only).
- `transfer10W`, `transfer_top3W`: the proofs of `Conj10.transfer10` and `Ladder.transfer_top3` copied
  verbatim with `S : SetupW`; they compile unchanged. So the source reading of PROOF.md is right: only
  `hM`, `hN`, `s2`, `s3` are used.
- `arcsW (hb : 2 ≤ b) (S : SetupW …) : Arcs … (QT b 257 84 1) (VT b 709 232 2) (QT b 31 10 1) (VT b 73 26 2)`
  = **Lemma 2.3 for every w₂, w₃**.
- `chi_subR`: **Lemma 2.2** for a residue r (`CongR`: (b − 1) ∣ n² + n³ − r) and the model exponent
  w₂ + w₃ − 4D, from `hM`, `r2`, `r3`, 2D ≤ w₂, 2D ≤ w₃ only (with the phase e(−jr/(b − 1)) in front of each
  character, exactly as in PROOF.md).
- `chi_compareR`: **Corollary 2.5** (‖χ_r − χ_r^mod‖ ≤ M(E_small + E_big)) from `Arcs`, `Loc`, `HypL`.
- `fixed_base_comparison`: the composite with the explicit hypothesis `w₂ + w₃ = k * b`.

Consequence: the only uncompiled link between the audited packages and §§4–8 is closed. Theorem 2.4
(`compareL`) needs no change (it takes no `Setup`; confirmed by reading its statement and by using it as is).

## Hypothesis-by-hypothesis use of the packages (fixed base, kb digits)

| use | Lean hypotheses | discharged by | ok |
|---|---|---|---|
| Lemma 2.1 `pdig_expansion`, `pdigE_expansion` | 2 ≤ b, N < b^w, 2D ≤ w | Lemma 1.1 (a); Lemma 4.1 (e) | yes |
| Lemma 2.3 `arcsW` | 2 ≤ b, M ≥ 1, N₁ ≤ M + 1, b^{w₂} ≤ b²M², b^{w₃} ≤ b²M³ | Lemma 1.1 (b) (re-derived for i = 0…3) | yes |
| `compareL` `HypL` | 20 ≤ b; 2D ≤ w₂, w₃; T₀ ≥ 1; Q_e(T₀) ≤ b^{K₁}; V_e(T₀) ≤ b^{K₂}; K₂ + 2 ≤ D; `StabIndex b K₁ D`; four `clog` ≤ D; T strictly monotone, T 0 = T₀; the `hsmall` sum ≤ E_small for all J | Lemma 4.1, 4.2 (each re-derived; `VT b C f 2 T = 2^{C+1}T^f b²` read from the source, so V₂ = 2^710…, V₃ = 2^74…) | yes |
| `Loc` | ‖f‖ ≤ 1; 0 ≤ g ≤ 1; Σg ≤ G; 1 ≤ G; cell bounds for `lf` and `lmean·phi` at every t, z; ρ ≥ 0 and the far bound for distInt t ≥ 1/(b+1) − 1/b³ | Lemma 3.3 with `env b 0 a` = `gam (min a (b−a))` (checked), `norm_phi_le_env` (c = 0), `sum_env_le`, Lemma 3.1, 3.2 | yes |
| `stabIndex_log` | 2 ≤ b; gives StabIndex b K (K·(Nat.log 2 b + 1)) | D = K₁(ℒ + 1) | yes |
| `sigma_le_arcs` | 2 ≤ b, 2^1227 ≤ b, Gn^{446(r+1)} ≤ b^r, X ≥ 1, Gn ≥ 1 (naturals) | r = 446, Gn = G (an integer), X = b^{Y₀}2^{j+1}, T_{j+1} = X^447 | yes |
| `hsmall_real` | B > 0, Γ ≥ 0, Γ^σ ≤ Γ^14(B·2^{j+1})^r | B = b^{Y₀}, from `sigma_le_arcs` | yes |
| `norm_phi_le_inv`, `norm_phi_le_near` | 0 < b, distInt t > 0; 2 ≤ b, distInt t ≤ 1/b | Lemma 3.2 case split | yes |

Nothing in any of these depends on b against the number of digits or on the size of the interval of n
beyond s2, s3, hN, which hold in every class 𝒞_i(L), L ≥ 2, b ≥ 4096.

## Findings

**ERROR:** none.

**GAP (closed here):**
- G1, PROOF.md §2 Lemma 2.3 and Appendix B: "source reading, not compiled". Closed: `arcsW` compiles
  without `hw`, `hw2`, `hw3`.
- G2, §2 Lemma 2.2 / Corollary 2.5: re-proved "in 5 lines" for a residue t and exponent w − 4D, not in Lean
  (the Lean `chi_subL` / `chi_compareL` need `Setup` incl. `hw`). Closed: `chi_subR`, `chi_compareR` compile.

**GAP (none open).** Re-derived line by line, with no missing step found: Lemma 1.1 (all four classes,
(1.1)); Theorem F (a)–(c) incl. the CRT step; Lemmas 3.1 (a), (b) (the Plancherel–Pólya step: average over
the cell, Cauchy–Schwarz, orthonormality, ∫|ε′|² ≤ (2π)²S² since a < b), 3.2 (the polynomial
b³ − 2b² − 3b − 3 and 14(b − 1)³ ≥ 9b³ at b ≥ 8), 3.3, 3.4 (14.57 ≤ 15, 45.77/46 ≤ 1); Lemma 4.1 (a)–(g)
for **all** k ≥ b⁴, not only powers of b (each inequality is monotone in λ = log_b(kb) or proved for
general λ in the text: D ≤ 54183.3·b·ln(kb), 4·216800² = 1.88009·10¹¹ < 1.8801·10¹¹, x/ln²x increasing,
(e) exponential in λ against polynomial, (f) ≥ 2·10⁸Y₀ − 3); Lemma 4.2 (H1)–(H6); Proposition 4.3
(0.10536·4253 = 448.1; 16G¹⁴ ≤ b²); Lemma 5.1 (the identity Mult = P₀Πτ_k, both signs of i, (c) via
C(N′ + b − 1, b − 1) ≤ (kb)^{b−1} using 4D ≥ b − 1); Lemma 6.1 (∫|c| = 2ρ₀/π, ∫|s| = 2, c′ = −s, the three
convolution bounds, Parseval; s is discontinuous at ±ρ₀/2 but bounded, which is all Parseval and Fubini
need); Lemma 6.2 (the bracket q/ρ₀² + q/(2ρ₀²) + q(q − 1)/(4ρ₀²) = q(q + 5)/(4ρ₀²); Σ_vΨ = Σ₀;
Σ_vΨ⁻ ≤ Σ_vQκ = Σ₀); §7 Steps 1–5 (the sign bookkeeping (3/4)(Σ₀ + ΣΨ⁻) − ΣΨ⁻ ≥ Σ₀/2 is right because Ψ⁺ is
supported where every y is attained and ϑ ≥ 3/4, and Ψ⁻ is charged at ϑ ≤ 1 over all v; the final inequality
reduces to b^{Y₀} > 2b²(q + 5)(8ρ₀/π²)^q(kb)^{b−1}, true since 4b³ < b⁴); §8 Steps 1–5 (phase
e(J(k + m)) = 1; |Σz_a|² identity including the pair with z_{b−1} = 1; k/(4b) ≥ b ln(kb) + ln 4).
The envelope bound asked about, **Σ_a g(a) ≤ ln b + 4 + (1 + 2π)S**, is proved (Lemma 3.1 (b) +
`sum_env_le`) and holds in every numerical test.

**SLIP:**
- S1, §0.5 (b) says Σg ≥ b^{0.188}/1.3, §9 proves b^{0.188}/1.14. Both true (1.14 is the sharper); harmless.
- S2, §0.2 (c), §1: the hypothesis b ≥ 4096 is used only for M ≥ 2x_i; Theorem F (c) needs only M ≥ b − 1
  and holds for b ≥ 64 by the same argument, for b ≥ 6 with a finite check (above). Not wrong, just weaker
  than true.
- S3, NOTES.md §2 "the probe finds the two forms equal except at w ≤ 8" refers to bases 3–12; in base 2 the
  forms also differ at w = 10 (k = 5: no root has total length 10). Outside the probe's range; no effect.

## Experiments (exact unless said; one thread, `nice -n 19 timeout 300 python3 -I`)

- **Author's `check.py` rerun** (05:21 UTC): 1437 checks, 0 failed, 29.1 s; output identical to
  `check_out.txt` except the timing stamps (`check2/check_out_rerun.txt`). Reproduced.
- **Theorem F vs the Lean definition** (`f_check.py`, interval of roots located from the thresholds
  ⌈b^{m/2}⌉, ⌈b^{m/3}⌉ and verified by digit lengths, residues scanned over ≤ b − 1 roots): all 11,960 pairs
  b = 2…300, k = 1…40 and all 4,497 pairs b ≤ 1500, k ≤ 3: closed form = `KFeasible` except the five pairs
  (2, 2), (2, 4), (2, 5), (4, 2), (5, 1), all kb ≤ 10 (`f_out*.txt`).
- **Lattice, identity, k-nice data, Theorem V shape** (`e_check.py`, every root of each class enumerated,
  bases 3–8, 61 non-empty classes of up to 2.1·10⁶ roots; `e_out.txt`): Σ_c cN_c ≡ n² + n³ and Σ N_c = w held
  for all sampled vectors (0 failures); the lattice spanned by differences of attained vectors within one
  residue has index exactly b − 1 in {Σ = 0} in every class with ≥ 50 roots (b = 3: 2, …, b = 8: 7), larger
  only in classes of 4–30 roots. k-nice counts and smallest roots reproduce NOTES.md for every entry I
  enumerated (e.g. b = 3, k = 24: 41347; b = 4, k = 13: 2604 (smallest 1049585); b = 5, k = 9: 458;
  b = 6, k = 7: 357; b = 7, k = 4: 3 (32891); b = 8, k = 4: 7 (310807)). Shape of Theorem V (J = {c}
  exact, residue t_k): for every feasible class with k ≥ 8 (b = 3), k ≥ 3 (b = 4), k ≥ 4 (b = 5, 6), k ≥ 2
  (b = 7), k = 4 (b = 8), for every single c some root has N_c = k and all other digits exactly k (defect 0);
  at the smaller feasible k the minimum defect is 2–22 and for some c no root has N_c = k at all.
- **Lemma 3.1 / envelope** (`l_check.py`, b = 16, 64, 256, 1024, 4096; 11 digit functions each: random small
  phases at S ≈ 0.5, 2, 10, random full phases, one digit flipped, linear phases a/(2b) and 3a/b, alternating,
  chirp, Thue–Morse; cell sup sampled at R = 8 and R = 32 points, the two agree to 3 digits): (a) holds in all
  55 cases; Σ_aε*(a)/S ≤ 1.340 (bound 7.283); |φ_f| ≤ g(a) on every cell (max excess ≤ 2·10⁻¹⁵, rounding);
  Σ_a g(a) ≤ ln b + 4 + (1 + 2π)S in all 55 cases (e.g. b = 4096, S = 0.5: 11.82 ≤ 15.96; random full
  phases: 91.6 ≤ 678). 0 failures. (A first version added a global derivative slack that grows like
  π√b·S/R and swamped the quantity; dropped, see the file header.)
- **Kernel** (`k_check.py`): closed form of g agrees with quadrature to 2·10⁻¹³; Σg² = ρ₀/2 and
  Σx²g² = 1/(8ρ₀) to 5–8 digits at ρ₀ = 0.05, 0.2, 0.45.
- **Theorem R Steps 2, 3** (`s_check.py`): F(θ + P_J) = e(J(t − t_k)/(b − 1))F(θ) to 8·10⁻¹³ on six classes
  (b = 4…9), every residue, every J; Σ_c‖ic/d‖² ≥ d/64 for all 2 ≤ d ≤ 300, 0 < i < d (exact rationals).
- **Constants** (`p_check.py`, exact integers): L* = 5562, 5564, 5564, 5566, 5575, 5582 for the six (R₀, j)
  of §0.3, monotone from there; max R₀ = 4976 at b = 2^6000 and 5,415,645 at b = 2^10000 (PROOF.md says
  5.4·10⁶). 447 = 446 + 1 and 446 = 2·84 + 232 + 2·10 + 26 checked against `sigma_le_arcs`.

## What I did not check

- The audited Lean packages themselves (`compareL`, `sigma_le_arcs`, `invTwo`, `invTop`, `stabIndex_log`,
  the envelope lemmas): used as compiled; I re-read their statements, not their proofs.
- Lemmas 4.1–4.2, Prop. 4.3, §§5–8 are checked on paper and by the author's numbers at b = 2^{L*}…; not
  formalised. Theorem V's conclusion cannot be tested at any computable base (b ≥ 2^5562); the toy experiments
  test its shape only.
- Proposition G (b), (c) beyond the arithmetic noted in S1; NOTES.md §§4, 6 (literature, dead ends).
- Whether (MIN) holds (the open part of conj5); nothing here bears on it.
