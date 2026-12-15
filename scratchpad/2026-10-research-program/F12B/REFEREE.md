# REFEREE — BLUEPRINT-F12B §3, §5.5–§5.7, §6 and the statements of `Scale`, `Tail`, `Drift`, `Freq`, `Binary`, `Decomp`, `Short`, `Long`

Independent referee, one reader, written 2026-12-14 23:39 UTC. Method as briefed: expectations written first
(`F12B/referee/FIRST.md`), then the proofs line by line, every power inequality recomputed by my own scripts
(`F12B/referee/*.py`, outputs `*.out`), every "by lemma X" checked against the Appendix C statement of X.
The Appendix C text was confirmed verbatim against `F12B/conj12b/F12B/*.lean` for the eight modules, and the mirror
equals `scratch-12b-snapshot`.

## Verdict: no statement is WRONG

**All 47 statements in scope (11 + 5 + 3 + 5 + 8 + 4 + 4 + 7) are SOUND AS STATED.** Two paper proofs have slips that a proving leg could trip
over. Neither changes a statement (see (b)).

## (a) Verdict per statement

| module | statements | verdict |
|---|---|---|
| `Scale` | `LL_spec`, `LL_mono`, `LL_cube`, `harm_le`, `LL_large_gen`, `dyadic_pow`, `big_of_pow`, `big_of_numeral`, `Big.T_large`, `Big.large`, `Big.pow_le` | all 11 SOUND AS STATED |
| `Tail` | `spaced_sum`, `bad_spacing_same`, `bad_spacing`, `bad_den`, `dvd_mul_gcd` | all 5 SOUND AS STATED |
| `Drift` | `sum_range_classes`, `qY_class`, `drift_bound` | all 3 SOUND AS STATED |
| `Freq` | `bdig_lt`, `qsum_expand`, `bin_weyl`, `freq_lemma`, `force_relation` (proved) | all 5 SOUND AS STATED |
| `Binary` | (structure `BinData`) `big_mode`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist`, `chain_fourier`, `smooth_idem`, `binary_obstruction` | all 8 theorems SOUND AS STATED |
| `Decomp` | `anchor_gcd`, `block_relation`, `nice_decomp`, `blk_sum_eq_qsum` | all 4 SOUND AS STATED |
| `Short` | `long_end_gcd`, `gcd_cube_le`, `short_relation`, `short_case` | all 4 SOUND AS STATED |
| `Long` | `mixed_gcd`, `mixed_ne`, `form_relation`, `long_gcd`, `long_ends`, `long_common`, `long_case` | all 7 SOUND AS STATED |

Notes from the line-by-line check (what each proof needs, and confirmation that each use site supplies it):

- **`bin_weyl`: I suspected it first, and it holds.** I expected a logarithm to be missing. It is not: `shift_bound` (H shifts,
  Cauchy–Schwarz extended to a full period, exact orthogonality) gives H|S| ≤ √(NmH) + H² with no log. The phase
  ν·qY(k)/m³ equals t·C(k,2)/m + k(νβ/m − νX/m²) + const **as real numbers** (t = νX), so `shift_bound` applies with
  H = A². It also has the same order hypothesis. Exhaustive test: every m ≤ 40, every t mod m², every ν·β mod m, every
  N ≤ m, every admissible A (and every admissible H ≤ ord for m ≤ 20). That is 21.8 M (m, t, B′, N) cases with 0 failures.
- **`freq_lemma`, Steps 0–7**, all recomputed:
  - Σ|c_j| ≤ 2Λ(m³) ≤ 6Λ comes from `sum_binc_le` and `LL_cube`.
  - Step 2: spacing m | g·d·(j−j′), D₁ = ⌊m/(GA²)⌋ ≥ 1 and 1/D₁ ≤ 2GA²/m. Each side is ≤ 1/A³ + 3Λ·2GA²/m, so the total is ≤ 2m/A + 12ΛGA⁴.
  - Step 3: |g d d′ (j−j′)| < 2GA⁷ ≤ m.
  - Step 4: (6Λ+2)m/A + 6ΛA² + 12ΛGA⁴ ≤ 24Λm/A, because 18GA⁵ ≤ 16m follows from 4G²A⁷ ≤ m.
  - Step 5: |p| ≤ GA²(A³+½)(m+1)/m ≤ 2GA⁵ (m ≥ 4).
  - Step 6: |e₀| ≤ rmA/(24Λb) ≤ GA³.
  - Step 7: KGA³ + 4KGA⁵ ≤ 5KGA⁵ < m, and |c₀| ≤ r b/(2|p| m), which gives 2p²|E| ≤ r²Kb.
  
  The conclusion bounds the whole ‖qsum‖ by the single bin j₀ legitimately, because |E| ≤ 2|c₀||S₀| (Step 4). I checked
  each inequality exactly at the boundary points m = 4G²A⁷, A = 48Λ + 1 (`check_ledger.out`).
- **`drift_bound`**: on each of the 2r classes the phase is linear with ratio e(−e₀/m), each class sum is ≤ m/(2|e₀|), and the
  case p = 0 is vacuous. Tested on 2,674 random cases (worst ratio 0.7071).
- **`Binary`**:
  - `lift_fine` (G = H, A = H³⁶): H³⁶/(32H³⁵) ≥ 48Λ follows from H ≥ 1536Λ. Also 4H²⁵⁴ ≤ m and 5H¹⁸⁸ < m. The outputs are r ≤ H⁷³ and
    |p| ≤ 2H¹⁸¹, and the factor 16 = 32/2.
  - `lift_coarse` (A = H³): H² ≥ 49152Λ, and 4H²³ ≤ m.
  - `lifts_exist`: the `Rep.triple` integer is ≤ 4·2H¹⁸¹·H²¹⁹ = 8H⁴⁰⁰ < b. The `Rep.unique` integer is ≤ 2H⁸⁹ + 2H¹⁸⁸ < b. h₀ ∈ S because
    32H ≤ H³⁵, and pairs use the representative (0, 1) of 0.
  - `smooth_idem`: (H+2)² ≤ H³ holds for H ≥ 4.
  - `Lumen.Chain.obstruction` hypotheses: (1+2H)²H⁶ ≤ H³¹, 16H²⁸ ≤ H³¹, H ≥ 100 and H ≥ 32. Each was checked against the
    verbatim Lean of `LumenChain.lean` / `LumenLift.lean` (`Rep` is r·h ≡ −p mod m+1, which is what `binFrequency` produces from
    r(h + j(m+1)) = pm).
- **`Decomp`/`Short`/`Long`**: every exponent of §6.5 matches my recomputation row by row (G₂ 74, A₂ 38, q_i 265, τ_i 189,
  q 530, U,V 454, G₃ 1363, r₃ 1554, K₃ 1477, B 2085, C 2010, D 4624, Z 4094, entries 4550, E 4551, H 4630,
  H⁴⁰¹ = T^1,856,630 ≤ T^(2·10⁶)). Every absorbed constant was checked with T ≥ (3·10⁹)⁴:
  - short forcing 48·64·121Λ³ ≤ T;
  - long forcing 2·11·48·64·2Λ³ ≤ T;
  - short W: 3 + 1024Λ² ≤ T;
  - long W ≤ T⁴⁶³⁰;
  - hRc: 12m/T² + 148T³⁵ ≤ m (short) and 120H³⁵ ≤ m (long);
  - `long_gcd` needs m ≥ 12T³⁷;
  - the longer cube end lies in QS because 121·T⁴⁶²⁴ < m;
  - hmean holds for b ≥ 120.
  
  The hypotheses each lemma receives are all available:
  - `block_relation` receives N₂·g ≤ 3m from `anchor_gcd`, N₃ ≤ len(n³) ≤ m, m ∤ X2 from `long_end_gcd`/`long_gcd`, and
    m ∤ X3 from gcd ≤ G < m.
  - `nice_decomp` receives m ∤ X3 on QS and m | D·X3 on LS with q = D ≥ 1.
  - `BinData` receives Q.card ≤ 3 or ≤ 10, and gcd ≤ 242 or ≤ T⁴⁵⁵¹ (via gcd(X3, m) | E).
  
  `allFour` was re-derived by hand: B·ac² ≡ C, D·a³ ≡ ZU, D·a²c ≡ qC², D·ac² ≡ BVC, D·c³ ≡ ZV. `mixed_gcd` holds because
  c²(3a−2c) | c⁶(27a³−8c³) and q³c⁶(27a³−8c³) ≡ V²(27U−8V) (mod m).
- **`Main`'s split**: `core` does `rcases Nat.lt_or_ge (b-1) (min u v * Tsc (b-1)^37)`. Its two branches are literally the
  `hw` hypotheses of `long_case` (b − 1 < w·T³⁷) and `short_case` (w·T³⁷ ≤ b − 1). The two cases cover everything, and each
  follows on paper from the statements above it.

## (b) Slips in the paper proofs (none changes a statement)

1. **§4.4, `linLab_card` (used by `anchor_gcd` and through it by every forcing).** The written proof is "three disjoint
   pairs (i, i + period) would otherwise exist". That fails for period P ∈ {1, 2}: with N = P + 3 there are only two disjoint
   pairs (e.g. P = 1, Z = {1, 2} meets (0,1), (1,2), (2,3)). **Corrected line:** by `linLab_period` the labels take at most
   P = m/gcd(s, m) values. The ≥ N − |Z| ≥ N − 2 indices outside Z have pairwise different labels, so N − 2 ≤ P. The statement
   is true (pigeonhole). This lemma is in `Linear`, outside my scope, but every forcing step depends on it.
2. **§5.5, Step 5: "0 < 2g|p| ≤ 4G²A⁵ < m".** The strict inequality needs A ≥ 2. A leg must first derive A > 48Λ from `hE`
   and ‖qsum‖ ≤ N ≤ m < m + 1 (the "Data" paragraph says this, but Step 5 does not cite it). Likewise "|p| ≤ 2GA⁵" uses
   m ≥ 4, which comes from `hbig`.
3. Minor, no effect on any leg:
   - §5.2 states Σ|binc| ≤ 2Λ(M) − 1, but `sum_binc_le` states ≤ 2·LL M, and §5.5 uses the latter (consistent).
   - §6.5 lists a size condition "T⁴⁶⁹⁹ (end blocks)" that occurs nowhere. The actual condition is 121·T⁴⁶²⁴ < m.
   - The bound 64 in `X3_form`/`form_relation` is generous: the largest absolute coefficient sum over all 1,024 junction
     subsets is 32.
4. Hint for a leg (not an error): in `nice_decomp`, define the removed linear positions as those with digit = label. Then
   the exceptions are exactly the positions with digit ≠ label, which forces digit = b − 1 and label = 0, so there is at most
   one. The ℓ¹ identity (a) of §6.2 then needs no separate zero-phase bookkeeping.

## (c) What I could not check, and why

- The 13 statements with `NiceDig` as a hypothesis (`anchor_gcd`, `block_relation`, `nice_decomp`, `long_end_gcd`,
  `short_relation`, `short_case`, `long_gcd`, `long_ends`, `long_common`, `long_case`): they have no small instance. They
  are checked on paper only, from the statements they use.
- `freq_lemma`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist`, `binary_obstruction`, `smooth_idem` in a
  non-trivial regime: their hypotheses need m ≥ 4·48⁷ or H ≥ 1536 with H⁴⁰¹ ≤ m. Their inequalities were checked exactly,
  and their ingredients (`bin_weyl`/`shift_bound`, `drift_bound`, `big_mode`, `chain_fourier`, the Tail lemmas) were tested on
  data.
- Statements outside my scope that these proofs use (`Fourier`, `Bins`, `Linear`, `Shift`, `Junctions`, `TwoRun`, `Blocks`)
  were taken as stated, except that `shift_bound` was tested (above) and `linear_estimate`'s constant was re-added on
  paper: 6Λ·7mΛ = 42Λ²m ≤ 64Λ²b.
- No Lean was built (as instructed). Lean provability (for example the real-analysis details of `shift_bound`, or the
  kernel behaviour of the numeral) is not assessed beyond the §3 rules.

## (d) What I recomputed (scripts and outputs under `F12B/referee/`)

- `FIRST.md`: my expectations before reading §5.5–§6. The main suspicion (`bin_weyl`) was refuted, as were those on the drift
  clause of `freq_lemma` and on the end-block constants.
- `check_small.py` → `check_small.out` (ivory, under 1 min, 0 failures):
  - `LL_spec` and `LL_cube` on 8,000 values (to 10⁴⁰); `LL_mono`.
  - `harm_le` exact for n ≤ 3000; `LL_large_gen` for e < 60.
  - `dyadic_pow`: the base cases (j = 31, 32) in integers, K·log₂(3·10⁹) = 2.52·10⁸ ≪ 3·10⁹, and the monotone region.
  - `spaced_sum`: 40,895 sets, exact.
  - The four divisibility lemmas: 26,733 instances.
  - `sum_range_classes`: 320 instances; `qY_class`: 20,000, exact.
  - `drift_bound`: 2,674 cases, worst 0.7071.
  - `mixed_ne`, `mixed_gcd`, `allFour` (40,000 random), `gcd_cube_le` (|x| ≤ 60, m < 200).
  - The `jz3` monomial table and `X3_form` over all 1,024 subsets (max 32).
- `check_weyl.py` → `check_weyl.out` (eventeo `~/research/f12b-referee/`, niced, 4 min): `bin_weyl` and `shift_bound`,
  exhaustive for m ≤ 40, 21,781,331 cases, 0 failures.
- `check_ledger.py` → `check_ledger.out` (ivory, 0 failures, 43 checks):
  - `freq_lemma` Steps 2–7 exact at 225 boundary points.
  - All `Binary` inequalities at H = 1536Λ.
  - The short-case and long-case inequalities.
  - The §6.5 ledger, row by row, as exact exponent arithmetic with T ≥ (3·10⁹)⁴.
- `check_binary_small.py` → `check_binary_small.out` (ivory, 0 failures):
  - `big_mode` exhaustive for b ≤ 14 (32,738 sets, worst 0.44).
  - `chain_fourier` on 300 synthetic additive systems (max error 5·10⁻¹³).
  - P − P² = (P − f)(1 − P − f).

Nothing of mine is running on ivory or eventeo (checked 23:39 UTC).
