# REFEREE: BLUEPRINT-F12C §3–§6, and the statements of `Scale`, `Freq`, `Binary`, `Decomp`, `Short`, `Long`, `Main`

Written 2026-12-15 at 03:59 UTC by an independent referee working alone. I followed the method in the brief:

- I wrote my expectations first (`F12C/referee/FIRST.md`). My first read of the blueprint ran to line 260, so I had already seen the §4 proof. I had not seen the proofs in §5–§6.
- I then went through §4–§6 line by line.
- For every "by lemma X of F12B", I opened `F12B/conj12b/F12B/<Module>.lean` and read the statement of X. Where the use is outside X's original range, I also read the proof.
- I recomputed every power inequality with my own exact-integer script, and tested the new steps on small exact blocks.
- The skeleton `F12C/conj12c/F12C/*.lean` is byte-identical to `scratch-12c-snapshot/F12C/*.lean`. The snapshot's last build log (`b03`) ends with exit 0.

## Verdict: no statement is WRONG, and the threshold 5,592,406 stands

**All 39 statements in scope (Scale 8, Freq 5, Binary 7, Decomp 1, Short 4, Long 10, Main 4) are SOUND AS STATED.** The two definitions `Large` and `BinP` are consistent with every use. No paper proof has a gap that a leg must fill with a new argument. Section (b) lists four small slips; none of them changes a statement.

**Threshold.** I recomputed every row of the ledger exactly at Λ = 2²⁴, 2²⁴+1, 24·10⁶ and 2²⁵:

- The largest exponent that is actually needed is **440,287** (`hadd` in the long case). The capacity is 670,000.
- The tight row is the short-case Θ row. Its ratio at Λ = 2²⁴ is **0.713596**. It holds from Λ = 16,220,534 (2^23.93) upwards, and is decreasing in Λ.
- The route the blueprint suggests for the leg (1024Λ²+3 ≤ 1025Λ², then a numeral) has ratio 0.720595, so it closes.

## (a) Verdict per statement

| module | statements | verdict |
|---|---|---|
| `Scale` | `pow_pred`, `dyadic_aux24`, `dyadic_pow24`, `large_of_pow`, `large_of_numeral`, `Large.pow_le`, `Large.absorb`, `Large.base_large` | all 8 SOUND AS STATED (proved; arithmetic re-checked) |
| `Freq` | `freq_bin`, `fq_lift_exact`, `fq_residue`, `freq_lf`, `force_lf` (proved) | all 5 SOUND AS STATED |
| `Binary` | `block_of_mode_p`, `lift_fine_p`, `lift_coarse_p`, `lifts_exist_p`, `smooth_idem_p`, `scalar_obstruction` (proved), `binary_obstruction_p` | all 7 SOUND AS STATED |
| `Decomp` | `block_relation_lf` | SOUND AS STATED |
| `Short` | `sh_rel_c`, `short_relation_c`, `sh_bin_c`, `short_case_c` | all 4 SOUND AS STATED |
| `Long` | `lg_w_large_c`, `long_gcd_c`, `lg_anchor_c`, `lg_force_c`, `long_ends_c`, `lg_mix_c`, `lg_ledger_c`, `long_common_c`, `lg_inQS_c`, `long_case_c` | all 10 SOUND AS STATED |
| `Main` | `core_c`, `conj12_ge`, `conj12_large'`, `conj12_above'` | all 4 SOUND AS STATED (proved) |

### What each delicate step needs, and the check that the F12B lemma delivers it

**`freq_bin`.** This is the text of `F12B.freq_lemma`, lines 415–648, with A replaced by A₁.

- The F12B hypothesis 48Λb ≤ A₁|E| follows from b ≤ A|E| and A₁ ≥ 48ΛA.
- Every size fact used there is derived from 4G²A₁⁷ ≤ m together with A₁ ≥ 49: these are h18, hA3m and hGA4, and A₁ ≥ 49 comes from hE exactly as in F12B.
- The conclusion as stated matches `hE2`, `hj₀A'` and the bad-bin witness d₀ ∈ [1, A₁²). The cast of ν is the same as in F12B's `hcast`.

**`freq_lf`, the claim d₁ < 16A².** This is the step I expected to be delicate (FIRST.md item 1), and it holds.

- `F12B.bin_weyl` (Freq.lean:43) has **no hypothesis on the bin index j or on ν**. Its only hypotheses are hN : N ≤ m, 1 ≤ A′, and ∀ d, 0 < |d| < A′² → m ∤ d·ν·X. It concludes |S| ≤ m/A′ + A′².
- The bin j₀ may lie anywhere with |j₀| ≤ A₁³; that does not matter here.
- The order hypothesis at A′ = 4A follows from the minimality of d₁ ≥ 16A², because m | dνX ⇔ m | |d|νX (negative d included).
- (T1) gives b ≤ 2A|S|. Then m + 1 ≤ m/2 + 32A³, so m < 64A³. But 64A³ < 4·48⁷A⁷ ≤ 4G²A₁⁷ ≤ m, a contradiction.
- Then r := g·d₁ ≤ G(16A² − 1). `F12B.bad_den` gives m | r·ν (this is `fq_lift_exact`, which has no size hypothesis), and `fq_nu_ne` gives p ≠ 0.

**`freq_lf`, numerator, residue and drift.**

- **Numerator.** The F12B lines 693–726 need 2A₁³ + 1 ≤ m³, which hbig gives. They yield ‖c‖·2|p|m ≤ r·b. With (T2′) b ≤ 2A·m·‖c‖ this gives 2|p|m ≤ 2Amr, so |p| ≤ A·r < 16GA³.
- **Residue.** `fq_residue` needs 2G·16GA³ < m, which follows from hbig.
- **Drift.** `F12B.drift_bound` (Drift.lean:80) needs only 1 ≤ r, r·ν = p·m, m | 2pX − e₀, e₀ ≠ 0 and 2|e₀| ≤ m. `fq_residue` supplies all of these. With (T1): |e₀| ≤ r·m·2A/b < 2Ar < 32GA³.

**`freq_lf`, the relation.** `F12B.fq_align` (Freq.lean:377) applied at (G, A) := (32GA³, 1) has these hypotheses:

- heG: |e₀| ≤ 32GA³ ✓
- hpG: |p| ≤ 2·32GA³ ✓ (since |p| ≤ 16GA³)
- hKbig: 5·K·32GA³ < m, which is literally the hypothesis 160KGA³ < m ✓

The rest is F12B lines 677–741 unchanged. Of `freq_lemma`'s Step 7, the only inputs are hcs1 (proved above) and the drift.

**`Binary`.** Every inequality is from the separate parameters; I did each one by hand and with the script.

- `hΘ` gives 32W ≤ Θ, K ≤ Θ and 1024W ≤ 32Θ. The last makes `hfine` also cover the coarse lift's A₁ = 48Λ·1024W.
- `lift_fine_p`: A = 32Θ, and hfine is exactly freq_lf's size condition. The relation size 160·K·G·(32Θ)³ < m follows from `hadd` with K ≤ Θ. The bound is p²|F| ≤ 32p²|E_i| ≤ 16K·r²·b.
- `lift_coarse_p`: A = 1024W, with the outputs 16G(1024W)² and 16G(1024W)³ as stated.
- `lifts_exist_p`, additivity: `ba_triple_bound` with P = 16G(32Θ)³ and R = 16G(32Θ)² gives **4PR³ = 2⁶³G⁴Θ⁹ exactly**.
  - `Rep.triple` needs `natAbs < (m+1).natAbs`. Because the bound is ≤ m < m + 1, the "≤" in `hadd` suffices, and there is no strictness problem. This was my FIRST.md item 5, and it is resolved.
- `lifts_exist_p`, uniqueness: `Rep.unique` needs |p_f r′ − p′ r_f| ≤ (32Θ + 1024W)·R_f·R_c ≤ 64Θ·2³⁸G²Θ²W² = 2⁴⁴G²Θ³W² < m + 1, which holds with a huge margin. It gives r_f ≤ |p_f|·r′. Since r′ ≤ 16G(1024W)² = **2²⁴GW²**, the lower bound of the statement follows (FIRST.md item 7: z h₀ is the fine lift, equal to the coarse one by uniqueness, as in F12B).
- `smooth_idem_p`:
  - Off S, Θ|a_h| < 1, so Θ·Σ_{h∉S}|a_h|² ≤ Σ|a_h| ≤ W.
  - P − P² = (f − P)(P + f − 1) (F12B line 531), and |P + f − 1| ≤ W + 2.
  - Together these give Θ·mean|P − P²|² ≤ (W+2)²W.
- `binary_obstruction_p` with `scalar_obstruction`, taking a = z h₀, p = L(P) = a_{h₀}, Rc = 2²⁴GW², Bm = 32W:
  - **1 ≤ Bm|p|** comes from `big_mode` (H := W). Its statement needs only 1 ≤ H, hmean and hW.
  - **hg** needs (64W)²(1+2W)²(W+2)²W ≤ Θ. The left side is ≤ 102,400·W⁷ ≤ 2⁷²W¹⁰.
  - **he** needs (12·Rc·Bm)²·16KW·(W+2)²W = 9·2⁶⁶G²KW⁸(W+2)², which is ≤ 9·2⁶⁸G²KW¹⁰ < Θ (strict, because 9 < 16). Here mean|Dq|² = Σ_S z_h²|a_h|² ≤ 16K·Σ|a_h| ≤ 16KW, from `l2_of_coeffs`.
  - `chain_fourier`, `l2_of_coeffs` and `coef_mul_norm_sq_le` are generic: their statements mention nothing of `BinData`.

**`Decomp`, `block_relation_lf`.**

- This is `F12B.block_relation` with `force_lf` in place of `force_relation`. Its hforce b·64Λ²b ≤ A·N₂N₃ is exactly force_lf's (m+1)·W ≤ A·NB·N, where W = 64Λ²(m+1) is the cast `linear_estimate` output used at line 202 of `F12B/Decomp.lean`.
- The internal step "m ∤ X3" (G ≥ m would give 4G²A₁⁷ > m) carries over.

**`Short`.**

- Density: b ≤ 11w (from b ≤ 10ℓ, b ≥ 660) gives b² ≤ 121·N₂N₃, so A = 7744Λ² exactly.
- hbig: 4·121²·(371712Λ³)⁷ ≈ 2^145.4·Λ²¹ ≤ Λ²⁸.
- Relation: q, |τ| ≤ 32·121·(7744Λ²)³ = ½·7744⁴Λ⁶, hence q ≤ K and 2|τ| ≤ K. The relations (q, τ), (q, −2τ), (q, τ) are all within K = 7744⁴Λ⁶. The gcd bound 242 comes from `sh_gcd_two`.
- W = 3 + 64Λ²·16 = 1024Λ² + 3. This is `nice_decomp` with q = 1 and LS = ∅.
- hRc: 2(6w+74)Λ³⁶ ≤ ¾m + ¼m, using w·16Λ³⁶ ≤ m and 592Λ³⁶ ≤ m.
- hmean and 2v < u are the scale-free `omega` steps of F12B (they need only b ≥ 660 and 15 ≤ 16Λ³⁶).
- hfine is Λ²⁶³ and hadd is Λ³²⁸.

**`Long`.** Every row of §6.3 holds exactly.

- `long_gcd_c`: `lg_gcd_num` with P = S = 16Λ³⁶. Its hypothesis 12 ≤ w comes from `lg_w_large_c` (w > Λ). The resulting bounds are g ≤ 32Λ³⁶ and gcd³ ≤ 1024Λ⁷².
- `lg_force_c`: 12S ≤ m gives b ≤ 2N₃S, and b ≤ 20N₂ gives b² ≤ 40S·N₂N₃. So A₂ = 64Λ²·40·16Λ³⁶ = 40960Λ³⁸ exactly.
- Ends:
  - hbig is Λ⁴²⁵.
  - q_i and |τ_i| are ≤ 32·1024·40960³Λ¹⁸⁶ ≈ 2⁶¹Λ¹⁸⁶ ≤ Λ¹⁸⁹.
  - q = q₁q₂ and |U|, |V| are ≤ Λ³⁷⁸.
- `lg_mix_c`: Λ⁷⁵⁶·35Λ³⁷⁸ = 35Λ¹¹³⁴, exactly.
- Middle forcing: hbig is Λ²⁵⁴⁸ (it uses `mid_blocks`, min u v ≤ card + 4). The outputs r₃ and |K₃| are ≤ Λ¹²⁵¹.
- `lg_ledger_c`: all five products are ≤ 9t³⁶³⁶, each an exact equality at the bounds. The statement is symmetric in the bounds on U and V, so the mirrored call of F12B (U and V swapped, with hypothesis U ≠ 0) is supplied.
- `lg_inQS_c`: 1024·9·Λ³⁷⁰⁸ < Λ³⁷⁰⁹.
- `long_case_c`:
  - The parameters are W = 3 + 64Λ²(6 + 90Λ³⁶³⁶) ≤ Λ³⁶³⁹, G = K = Λ³⁶³⁷ (G via |E| ≤ 576Λ³⁶³⁶ and `lg_gcd_le`), Θ = Λ⁴⁷³⁰⁴.
  - hΘ = 2⁷²Λ⁴⁷³⁰¹; hRc is 120Θ ≤ m; hfine is Λ³³⁸⁴¹³ (4·1536⁷ ≈ 2^76.1); hadd is 2⁶³Λ⁴⁴⁰²⁸⁴ ≤ Λ⁴⁴⁰²⁸⁷.
  - hmean is F12B's scale-free `omega` step.

**`Main`.**

- `core_c` splits by `Nat.lt_or_ge (b-1) (min u v * (16 * LL (b-1)^36))`. The two branches have exactly the hw types of `long_case_c` (<) and `short_case_c` (≤), so the split is exhaustive.
- `conj12_large'` is the term `conj12_ge 8000000 (by norm_num)`.
- Niceness enters only through F12B's `niceDig_of_nice` and `twoRun_of_digits` (audited). No F12C statement uses niceness except through `NiceDig` and `TwoRun` as F12B defines them.

### The threshold, from scratch

- `Large b` is defined as 2²⁴ ≤ Λ ∧ Λ^670000 ≤ m, with Λ = `LL (b-1)` = ⌊log₂ m⌋ + 1. Here is why it holds for e ≥ 5,592,406:
  - 10^e + 1 ≤ b gives m ≥ 10^e ≥ 8^e = 2^(3e), so Λ ≥ 3e + 1. Lean's `LL_large_gen` proves the weaker 3e ≤ Λ.
  - 3·5,592,406 = 16,777,218 ≥ 2²⁴, while 3·5,592,405 < 2²⁴. So 5,592,406 is the least exponent for which this route gives Λ ≥ 2²⁴.
  - `dyadic_pow24`: 25·670,000 = 16,750,000 < 2²⁴, and the induction step needs only 670,000 ≤ 2^j. So x^670000 ≤ 2^(x−1) ≤ m by `LL_spec`.
  - No large power is evaluated.
- **Scale facts the legs assume** (all from `Large`):
  - Λ ≥ 2²⁴.
  - Λ^k ≤ m for every k ≤ 670,000.
  - c·Λ^k ≤ Λ^(k+t) for c ≤ (2²⁴)^t.
  - b ≥ 10³⁶ (which gives b ≥ 8, b ≥ 660 and b ≥ 10⁶ where F12B's reused lemmas need them).
  - Every numeral the ledger absorbs fits: 2⁷² = (2²⁴)³; 2⁶³; 4·1536⁷·242² < 2⁹⁶; 32·1024·40960³ < 2⁷²; 32·35·40960³ < 2⁷².
- **Capacity.**
  - 670,000 from Λ ≥ 2²⁴ is correct; the limit of this lemma is 671,088.
  - The fall-back 950,000 at e = 8·10⁶ is also correct: Λ ≥ 24·10⁶, 25·950,000 ≤ 23,999,999, and 26·950,000 < 2²⁵. Note that it needs the lower bound x ≥ 24·10⁶, not only 2^j, in the base case j = 24.
- **Largest requirement.** Λ^440,287 (long `hadd`), against the statements of `Long` and `BinP` as written. The margins are 670,000/440,287 = 1.52 and 950,000/440,287 = 2.16, as the designer claims.
- **The tight row.** 2⁷²·242²·7744⁴Λ⁶·(1024Λ²+3)¹⁰ ≤ Λ³⁶:
  - The ratio at Λ = 2²⁴ is 0.713596.
  - The row first holds at Λ = 16,220,534, which is 3.3 % below 2²⁴.
  - So it holds on all of `Large`, but a constant 1.41× larger in `hΘ`'s short instance would break it at 2²⁴. Risk 5 of the blueprint is real; its repair (Θ_s = Λ³⁷) is the right one.

## (b) Slips a leg could trip over (none changes a statement)

1. **§6.3 item 2, "N₃ ≥ w − 6 ≥ b/(2S) (as b ≥ 192Λ³⁶)".** Literally, w − 6 ≥ b/(2S) needs m − 1 ≥ 12S, not b ≥ 12S. Corrected line: "from (N₃ + 6)·S ≥ w·S > m and 12S ≤ m: N₃·S > m/2 ≥ 6S, so b ≤ N₃S + 6S ≤ 2N₃S". This is exactly the route of `F12B.lg_force` lines 213–222 with T³⁷ → S; follow that text.
2. **§4 "|e₀| < 2A·r ≤ 32GA³".** Use r ≤ G·(16A² − 1), the actual output of the d₁ step, or simply keep ≤. The statement needs only |e₀| ≤ 32GA³, so either works. Do not try to prove r < 16GA² from the stated r ≤ 16GA²: it is the construction that gives it.
3. **§5 smoothing, "Σ_{h∉S}|a_h|² < W/Θ".** Use ≤: the sum can be empty. The final strict inequality of `binary_obstruction_p` comes from 9 < 16 in (ii), not from here.
4. **The fall-back of §3** ("change the two numerals of `Large` and the three of `Scale`"). `dyadic_pow24` would need its base case changed from 2^j ≥ 2²⁴ to x ≥ 24·10⁶, since (24+1)·950,000 > 2²⁴. So it is not only a change of numerals: `dyadic_aux24` must become a statement with j ≥ 25 plus a separate j = 24 case using x ≥ 24·10⁶. This matters only if the fall-back is used.

## (c) What I could not check, and why

- **No Lean was built by me** (brief). That the skeleton compiles rests on the designer's log `b03` (exit 0, `sorryAx` only where expected). The proved parts (`Scale`, `force_lf`, `scalar_obstruction`, `Main`) I read; I did not re-run them.
- **Untestable as wholes:**
  - `freq_bin`, `freq_lf`, the lifts and `binary_obstruction_p` at real size: their size hypotheses need m ≥ 4·96⁷.
  - The twelve statements with `NiceDig` hypotheses.
  - For these, the check is paper only: every F12B lemma they call was read, and its hypotheses were matched.
- **`freq_bin` as a copied text.** I checked that lines 415–648 of `F12B/Freq.lean` use A only in hE, hbig, the bad-bin threshold A² and the near/far split A³, all of which take A₁ consistently. I did not trace every `nlinarith` call there.
- **The small-block test (`ref_bins.py`)** is floating point (tolerance 1e-9) on m ≤ 11, where 64A³ ≤ m is false. So it tests the implications and the per-bin inequalities, not the size-dependent claim d₁ < 16A². That claim held anyway in all 958 instances of (★).

## (d) What I recomputed (scripts and outputs under `F12C/referee/`; runs on eventeo `~/research/f12c-referee/`, niced, one process at a time)

- **`ref_ledger.py` → `ref_ledger.out`** (2,393,376 exact checks, 0 failures; 42 s). It covers:
  - the §3 numerals and the fall-back;
  - every scale row of §6.2–6.4 as the Lean statements need it, at Λ ∈ {2²⁴, 2²⁴+1, 24·10⁶, 2²⁵}, with each row's exponent ≤ 670,000;
  - the exact ratio and the threshold Λ of the tight row, and the leg's 1025-route;
  - the `BinP` arithmetic for 3,000 random (W, G, K, Θ) with m = 2⁶³G⁴Θ⁹ at equality: 4PR³ = 2⁶³G⁴Θ⁹, R_c = 2²⁴GW², the uniqueness bound, 32W ≤ Θ, K ≤ Θ, 1024W ≤ 32Θ, the relation size, freq_lf's internal sizes, (i), and (ii) with its identity and strictness, including W = 2;
  - the tightening algebra of §4 in exact rationals (20,000 cases);
  - `fq_lift_exact` and `fq_residue` exhaustively for m ≤ 40, all X, h, |j| ≤ 3, and the first three admissible d.
- **`ref_bins.py` → `ref_bins.out`.** For 84 blocks (m = 5…11) and 672 frequencies it uses the F12B definitions:
  - It checks the `qsum_expand` identity.
  - In every one of the 958 bins satisfying (★), it checks (T1), (T2′), |c|·2|p|m ≤ rb, |p| ≤ Ar, the drift |S||e₀| ≤ rm, |e₀| < 2Ar, and `bin_weyl` at every A′ with A′² ≤ d₁.
  - 0 failures. The worst ratios were 0.40 (|p|/Ar), 0.20 (|e₀|/2Ar), 0.64, 0.65 and 0.86 (Weyl).
- **`designer_ledger_check.out`.** I re-ran the designer's `ledger_check.py` (§10.3 item 3). The output is identical to `F12C/ledger_check.out`: 15 groups, 244,353 checks, 0 failures.

All of §10.3 was done:

- Item 1: the five tightening steps, the minimality including negative d, 64A³ ≤ 4G²A₁⁷, |p| ≤ Ar, |e₀| < 2Ar, `fq_align` at (32GA³, 1) read at lines 377–380, and 2|θ| ≤ M with |j₀| ≤ A₁³.
- Item 2: `big_mode`, `chain_fourier`, `l2_of_coeffs` and `coef_mul_norm_sq_le` need nothing of `BinData`; 4PR³; (i) and (ii) by hand and in the script; 32W ≤ Θ and K ≤ Θ.
- Item 3: the re-run, the three densities, `nice_decomp`'s norm bound with q = 1 and q = D, and K bounding both q and |−2τ|.
- Item 4: `Large` and `Check.lean`.
