# F12C: what a Lean proof of the lower threshold (C12.19, b − 1 ≥ 10^8,000,000) would cost

Assessor: one Opus agent, alone, 2026-12-15 (no proving, no builds; two sub-second ledger computations on ivory
under the IVORY-RULES wrapper, piped from stdin, no files written except this one). Texts: Lumen
`c12-density/PROOF.md`, `NOTES.md`, `Density.lean` ("NEW"); `c12-revisions/effective/PROOF.md` ("OLD");
`contrib-checks/pr12/CHECK-A.md`, `CHECK-B.md`; `F12B/BLUEPRINT-F12B.md` §0–§10 and Appendix A; `F12B/conj12b/AUDIT.md`;
`F12B/conj12b/F12B/Scale.lean` in full; the statements of every F12B module (grep), and the code of `BinData`,
`freq_lemma`, `force_relation`, `forcing`, `lift_fine`, `lifts_exist`; pinned `Basic.lean`.

## Answer

| question | answer |
|---|---|
| **Recommendation** | **Do T1, not T2 and not the intermediate.** Start with the design plus an exact ledger script. If the ledger closes at 10^8,000,000 with F12B's Frequency lemma (sharpened), run ≈ 8 legs. T2 is an optional extension later, at ≈ +7 legs. The intermediate is a detour: none of its edits survive into T1. It is worth one short leg only if T1 is deferred. |
| T1 cheaper than T2? | **Yes, about half.** Exact niceness removes all the approximate bookkeeping and keeps F12B's set representation (`Sf`, `nice_decomp`, `smooth_idem` with f² = f). It also lets the Frequency lemma keep F12B's Λ in its hypothesis (no log-free §3). |
| Where does NEW's gain come from? | From steps that **survive under exact niceness**. (a) The uniform ℓ^(101/100) linear estimate, which T1 **cannot** skip. (b) Smaller heights in the Frequency lemma (\|z\| ≤ 8A, so the multiplier is ~GA³). F12B has GA⁵ there, and it can be sharpened. (c) A constant T = 10¹⁰ instead of T = Λ⁴, possible only because of (a). (d) Two choices of H, which F12B already has. The m-scale spacing / log-free §3 matters only for T2: it costs ≈ 2 % of the ledger in T1. The excess, edits, J-subcollection, integer complement and period-truncation charges contribute **nothing** to the threshold. They are what a *deficit* needs. |
| Without (a)? | By my rough ledger, F12B's ℓ¹ estimate (64Λ²) plus a sharpened Frequency lemma and a retuned cut-off closes only from **≈ 10^(10⁷)**. The Λ² in the short-case norm forces H_short ≈ 10¹⁸, so the case split becomes ≈ 10^434 instead of 10^250. Keeping everything else and adding (a) gives ≈ 10^(6–7·10⁶). |
| F12B's own ledger alone (point 2) | The binding inequality is H⁴⁰¹ ≤ m in `long_case` (H = T⁴⁶³⁰, T = Λ⁴, so Λ^7,426,520 ≤ m), entered through `Big`. The clean dyadic form works from Λ ≥ 2²⁸: **b ≥ 10^(9·10⁷) + 1** (e ≥ 89,478,486). An exact fit of the dyadic lemma gives ≈ 10^(6.2·10⁷). The cost is ≈ 40 changed lines in `Defs` (`Big`), `Scale` (`dyadic_aux` base 31 → 28, `dyadic_pow`, `big_of_pow`, `T_large` 10³⁶ → 10³³, `Big.large`), three `10 ^ 36` literals in `Long` and the numeral in `Main`. That is one short leg plus a re-audit. |
| T1 size | ≈ 2,930 lines reused unchanged (12 modules). 7 modules changed, 2 new. **≈ 2,500–4,000 proved lines** written or rewritten. **≈ 8 legs + 2 contingency**, one design session with an exact ledger script, and a referee pass on the ledger. |
| T2 size | Everything in T1, plus the log-free Frequency lemma, the multiplicity representation, the approximate decomposition, the J-forcing and the integer-valued obstruction. **≈ 5,000–7,000 proved lines, ≈ 15 legs + 3 contingency.** From T1 it is ≈ +7 legs. |
| Riskiest step | **The uniform ℓ^(p*) linear estimate** (Young via Hölder with real exponents, the g-fold replication, Σ(1+\|j\|)^(−202/201) ≤ 403). It is new analysis with rpow, and nothing in F12B is shaped like it. It *is* testable on small m (both referees did so in floating point). Second: a ledger with ~4–15 % slack. Third: `Binary` rewritten for an ℓ^(p*) hypothesis. |
| Kernel and numerals | Same rules as F12B: a variable exponent, a `Big`-style predicate, the numeral only in `Scale` and `Main`. **Not determined:** whether the kernel *evaluates* 10^8,000,000 (26.6 Mbit) rather than refusing it as it refused 10^(10⁹). If it evaluates it, a careless tactic costs time and memory instead of failing fast. Probe it in S0 on eventeo. |
| Designer stronger than legs? | **No, for T1, with one caveat.** NEW plus two "PROVED AS STATED" reports fix the mathematics. The real choices are which ingredients to keep (list in §4) and a mixed ledger that nobody has checked. These choices are arithmetic (an exact script), not new mathematics. For T2 the choices are fixed by the text. The design work is the representation of multiplicities. |

## 1. Targets and statements

**T1** (same shape as `conj12_large`; a ≠ c kept to match the pinned conjecture, `core`-style internals without it):

```lean
theorem conj12_8M : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
    a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

**T2** (pinned `Niceness.distinctLetters b n = (word b 2 3 n).toFinset.card`. Natural numbers throughout, so no reals
in the statement. ⌈b/5⌉ is written `(b + 4) / 5`. The pinned `rootLen b = (b + 3) / 5` differs from it at b ≡ 1 (mod 5),
so it is **not** used. a = c is allowed. a ≠ 0 is implied by the digit list and kept only for readability):

```lean
theorem deficit_two_run : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    u + v = (b + 4) / 5 → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    10 ^ 700000 * Niceness.distinctLetters b n ≤ (10 ^ 700000 - 1) * b
```

T2 ⇒ T1 in ≈ 60 lines: `Nice` gives distinctLetters = b, and `tworun_len` with `NiceDig` gives u + v = (b + 4)/5. Both
numerals must enter by variable-exponent lemmas only. The proof should be generic in δ⁻¹ = D₀ with hypotheses
(D₀ ≥ 3·H²⁵, …) and instantiated at 10^700000 in `Main`.

## 2. NEW, section by section, against F12B

Key: **has** = F12B lemma usable as is; **weaker** = exists but must be replaced or sharpened; **lacks** = new.
The T1 / T2 columns say whether the step is needed.

| NEW step | F12B | T1 | T2 |
|---|---|---|---|
| Theorem: niceness forces l = ⌈b/5⌉ | **has** `tworun_len` + `NiceDig` (5L−3 ≤ b ≤ 5L) | yes | bridge only |
| §1 expansion, X, U, P(k), formula (1), tail ≤ 2^p b^(−p−2), floor protection | **has** `Junctions` (`split_hi_lo`, `Zlo_bound`, `Zhi_mod_sq`, `Zhi_mod_cube`, `J_const`, `dig_of_junctions`), `TwoRun` (`tworun_exp2/3`, `jz2_abs`, `jz3_abs`, `sq_dig`, `cube_dig`) | yes | yes |
| §1 omit the lowest p+1 positions of each interval | **has** `blk e (p+1) len ε`, `blk_interval`, `blk_cover` (≤ 18 / 40 lost) | yes | yes |
| §1 zero phases: digit 0 or m; "use (1) even there" | **has** D-2: `sLab_zero_phase`, `qLab_zero_phase` (zero phase ⇒ m \| X), `nice_extreme` (≤ 2) | yes | count δb+6 charged: **lacks** (small) |
| §1 padding to pL, excess, missing labels ≤ 3δb | not needed (NiceDig) | no | **lacks** |
| §1 linear block, lift λ, cube split mod q | **has** `linLab`, `sLab_linear`, `qLab_linear`, `gcd_step` | yes | yes |
| §1 period truncation charged to global excess | `linLab_card` (N ≤ period + 2) suffices | no | **lacks** |
| §2 e(hd/b) = e(hN/m)·w_h(N); envelope K(j) = 6/(1+\|j\|) uniform in h | **has** in an equivalent form: `linLab_expand` + `binc_env` give env(j) = 3/(2\|j\|−1) uniformly in h (D-4) | reuse as K | reuse |
| §2 geometric bound V(x) = 1/(g(1+\|x s/g\|_M)), g-fold replication | **weaker**: `sum_geom_full` bounds the ℓ¹ aggregate, not the pointwise V; `WeylTop.linear_sum_bound` gives the pointwise bound | **lacks** (ℓ^(r*) sum of V) | same |
| §2 Σ(1+\|j\|)^(−r*) ≤ 403 | **lacks** (rpow; an integral or dyadic comparison) | yes | yes |
| §2 Young via the three-factor Hölder; fold ℤ/b → ℤ/m | **lacks** (no discrete Young in this Mathlib as far as I know; Hölder is `Real.inner_le_Lp_mul_Lq`). The fold is partly in `linear_estimate` | yes | yes |
| §2 Linear lemma ‖Â‖_(ℓ^p*) ≤ C* = 2·10⁶ | **weaker**: `linear_estimate` ℓ¹ ≤ 64Λ²; must be **replaced** | **yes** (decisive) | yes |
| §2 Forcing: γ/50 ≤ C*·(max\|Ĵ\|)^(99/101) | **weaker**: `forcing`, `force_relation` (ℓ¹ × max) | Hölder form, J = C | J-subcollection: **lacks** |
| §3 binning, \|c_j\| ≤ min(1, 2/(1+\|j\|)), Σ\|c_j\| ≤ 20L₀ | **has** `bdig_expand`, `qsum_expand`, `binc_norm_le`, `sum_binc_le` (≤ 6Λ) | yes | yes |
| §3 (4) shift bound | **has** `shift_bound`, `bin_weyl` (generic in H, so J = m^(1/5) is an instance) | yes | yes |
| §3 class count (denominators < m^(1/5) ⇒ ≤ m^(2/5) classes), tail per class, log paid by m^(−1/10) | **different**: F12B Steps 2–3 (`bad_spacing_same`, `spaced_sum`, d < A²) pay the log in A (hypothesis 48Λb ≤ A\|E\|) | **keep F12B's** (costs ≈ 2 % of the ledger) | **lacks** (δ must not depend on b) |
| §3 at most one survivor | **has** `bad_spacing` (Step 3); NEW's `spacing` in `Density.lean` is the same integer fact | yes | yes |
| §3 lift z = p/r, r \| g·d_j | **has** `fq_lift`, `bad_den` (r = g·d₀, never reduced) | yes | yes |
| §3 heights (2): \|z\| ≤ 8A, r ≤ 16GA², 2\|p\| ≤ 256GA³, \|e₀\| ≤ 32GA³, size G, A ≤ m^(1/12) | **weaker** in p: `freq_lemma` gives \|j\| ≤ A³, \|p\| ≤ 2GA⁵ (**sharpen**: \|c_{j₀}\| ≥ 24Λ/A already forces \|j₀\| = O(A), so \|p\| ≤ 2GA³, a few dozen lines in Step 5). It is better in r ≤ GA², \|e₀\| ≤ GA³ and the size condition 4G²A⁷ ≤ m | sharpen | replace by log-free |
| §3 drift, e₀ ≠ 0, classes mod 2r; (3) | **has** `drift_bound`, `qY_class`, `sum_range_classes`, last clause of `freq_lemma`, `Lumen.Lift.align` | yes | yes |
| §4 hypotheses: integer-valued f, ‖f−f²‖₂ ≤ H^(−11), ‖f̂‖_(p*) ≤ H, error H^(−24)/10, ≤ 9 blocks, relations ≤ H⁵ | **weaker**: `BinData` has a 0/1 set `Sf`, an ℓ¹ `hW`, cut-off H^(−35), ≤ 16 blocks, relations ≤ H⁷, H⁴⁰¹ ≤ m | hW → ℓ^(p*), cut-off ≈ 24; set form kept | integer-valued f: **lacks** |
| §4 lifts (5), additivity 4H²²⁵ < b, uniqueness | **has** `lift_fine`, `lifts_exist`, `Rep.triple`, `Rep.unique` (exponents change) | constants | constants |
| §4 variance + Hölder ⇒ max\|f̂\| ≥ H^(−1.2) | **weaker** `big_mode` (ℓ¹: ≥ 1/(32H)) | rewrite (pointwise rpow) | rewrite |
| §4 coarse lift \|z_{h₀}\| ≥ H^(−4) | **has** `lift_coarse` (constants) | yes | yes |
| §4 ‖P‖∞, ‖P−f‖², ‖D‖², ‖P−P²‖ | **has** in ℓ¹ form: `smooth_idem`, `l2_of_coeffs`, `coef_mul_norm_sq_le`; with ℓ^(p*) the sums become pointwise rpow bounds | rewrite (f² = f kept) | + `defect_sum` |
| §4 chain identity, scalar contradiction (parameter H^(3/5), real) | **has** `chain_fourier`, `Lumen.Chain.chain`, `obstruction` (takes a real H) | yes | yes |
| §5 end coefficients, anchor of density ≥ 1/50, gcd(x³) \| gcd(x²)² | **has** `X2_top`…`X3_gap_lo2`, `end_hi`, `end_lo`, `anchor_gcd`, `long_end_gcd`, `gcd_cube_le` | yes | + excess in `anchor_gcd` |
| §5 f = 1 − l, mean in [1/20, 19/20], error (7) | **has** `nice_sum`, `nice_decomp` (a)–(c) (\|R\| ≤ 60 + short-case blocks) | (a) in ℓ^(p*) via Minkowski | **lacks** (multiplicities, (7)) |
| §5 ‖f−f²‖ via `defect` | not needed (f² = f) | no | **lacks** (`Density.lean` has `defect_sum`, `edit`) |
| §5.1 groups, (x b^L − x)³, gaps x³, −2x³, x³ | **has** `short_blocks_hi/lo`, `short_relation`, `short_case` | re-ledger (split at 10^~300 instead of T³⁷) | + errors |
| §5.2 `mixed_gcd`, 665U ≠ 0, `allFour`, D·X ≡ E, split by m \| D·X | **has** `long_gcd`, `long_ends`, `mixed_gcd`, `mixed_ne`, `long_common`, `form_relation`, `lg_inQS`, `long_case` (D-9) | re-ledger (every exponent changes) | + errors |
| Ledger: H = T²⁵⁶⁴, H³⁰⁰ = 10^7,692,000 ≤ m | F12B: H = T⁴⁶³⁰, H⁴⁰¹, T = Λ⁴ | **new ledger** | Lumen's as written |

### Rough ledger sensitivity (my model, floating point, indicative only; not exact, not a design)

I modelled the F12B chain at m = 10^M. The model uses F12B's forcing, `freq_lemma` (size 4G²A⁷, Λ in the hypothesis),
the long-case algebra and `Binary` with a tuned cut-off c = 24, coarse A = H², K = H⁷. The case split is S = 12·H_short^c.
The fixed point M is where the binary exponent × log₁₀H ≤ M.

| variant | closes from about |
|---|---|
| F12B as built, decimal case split (c = 35, \|p\| ≤ 2GA⁵, ℓ¹) | 10^(3.8·10⁷) |
| ℓ¹ (64Λ²), \|p\| ≤ 2GA³, c = 24 | 10^(1.0·10⁷) |
| ℓ¹, log-free §3, \|p\| ≤ 2GA³ | 10^(9.8·10⁶) |
| uniform ℓ^(p*) norm, F12B `freq_lemma` with Λ, \|p\| ≤ 2GA⁵ | 10^(9.1·10⁶) |
| **uniform ℓ^(p*), F12B `freq_lemma` with Λ, \|p\| ≤ 2GA³** | **10^(5.7–6.9·10⁶)** |
| uniform ℓ^(p*), log-free §3, \|p\| ≤ 2GA³ | 10^(5.6·10⁶) |

The two levers are the uniform norm and the multiplier height. Lumen's exact ledger closes at 10^7,692,000, which is
4 % below the stated threshold. My model is more optimistic than his, because F12B's size condition A⁷ is weaker
than his A¹². Treat the model only as evidence of *which* ingredient matters. The designer must redo the ledger
exactly.

## 3. Point 2: the intermediate from F12B's own ledger

The binding inequality is `BinData.hHm : H ^ 401 ≤ m` at H = T⁴⁶³⁰ in `long_case` (blueprint §6.4 step 6, §6.5).
Its exponent is T^1,856,630 ≤ T^(2·10⁶), and with T = Λ⁴ this means Λ^(8·10⁶) ≤ 2^(Λ−1) ≤ m. All other uses of
`Big` are smaller: `Big.T_large` needs only 400,000Λ³ ≤ T (Λ ≥ 4·10⁵), and the absorbed constants are ≤ 4·121².

- Exact fixed point: Λ ≥ 2.05·10⁸, i.e. m ≥ 10^(6.2·10⁷) (with the exponent 2·10⁶ kept: Λ ≥ 2.22·10⁸, 10^(6.7·10⁷)).
- The dyadic proof form (j+1)·8·10⁶ ≤ 2^j − 1 holds from j = 28. So `Big` becomes `2 ^ 28 ≤ LL (b-1) ∧ …` and
  `big_of_pow` needs 3e ≥ 2²⁸, i.e. **e ≥ 89,478,486: target b ≥ 10^(9·10⁷) + 1** (blueprint §0.1, §10.2 agree).
- Changes: `Defs.Big` (1 line); `Scale`: `dyadic_aux` (base 31 → 28), `dyadic_pow`, `big_of_pow` (10⁹ → 9·10⁷),
  `T_large` ((2²⁸)⁴ = 2¹¹² ≈ 5.2·10³³, so 10³⁶ → 10³³), `Big.large`; `Long`: three `(12 : ℕ) ≤ 10 ^ 36` literals and
  the `le_trans (by norm_num) hTl.1` absorptions (constants ≤ 10³³, so they should still pass); `Main`, `Check`: the numeral.
  That is ≈ 40 lines and **one leg of ≈ 20 minutes, plus a rebuild and a short re-audit**.
- Re-tuning the ledger further (a decimal case split instead of T³⁷, the cut-off, a sharpened `freq_lemma`) gets
  ≈ 10^(1–4·10⁷) by my model. But it touches `Freq`, `Binary`, `Short`, `Long` (half of T1's work) for a worse
  threshold. **Not worth it.**
- **On the way to T1 it is a detour.** T1 replaces `Big`, `T_large` and every exponent in `Short`/`Long`/`Binary`,
  so nothing of the intermediate survives. Its only value is a hedge: a public Lean threshold 11× lower in the
  exponent, today, for one leg. Do it only if T1 is not started this week or is killed.

## 4. Point 3: size and risk

**Reused unchanged (T1):** `Defs` (except `Big`), `LumenChain`, `LumenLift`, `Fourier`, `Bins`, `Linear` (its
`linLab_*` lemmas; `linear_estimate` becomes unused), `Shift`, `Tail`, `Drift`, `Junctions`, `TwoRun`, `Blocks`.
That is ≈ 2,930 lines.

**Changed (T1):**

| module | change | lines |
|---|---|---|
| `Scale` | decimal scale with Λ handled by a monotone lemma (T fixed ≈ 10¹⁰ cannot absorb an unbounded Λ: use T := max(10¹⁰, Λ) or a `Big'` with Λ^k·10^c ≤ m) | ≈ 200 |
| `Freq` | sharpen \|j\| ≤ O(A), \|p\| ≤ 2GA³ | ≈ 80 |
| `Binary` | hW in ℓ^(p*), cut-off ≈ 24, coarse lift, new exponents; `big_mode`, `smooth_idem`, `binary_obstruction` rewritten | ≈ 450 of 723 |
| `Decomp` | `block_relation` via the Hölder forcing; `nice_decomp` (a) by Minkowski in ℓ^(p*) over ≤ 6 + 10D families | ≈ 300 |
| `Short` | re-ledger | ≈ 250 |
| `Long` | re-ledger | ≈ 500 |
| `Main` | numeral | ≈ 20 |

**New (T1):**

| module | content | lines |
|---|---|---|
| `LinearP` | V pointwise, the r*-sums ≤ 403, Young via three-factor Hölder, the fold, ‖Â‖_(p*) ≤ C* | ≈ 800–1,200 |
| `HolderP` | rpow tools, Hölder (101/100, 101) forcing, Minkowski | ≈ 300–400 |

**T1 total ≈ 2,500–4,000 proved lines.** The legs:

| leg | scope |
|---|---|
| LINP-A | envelope and V |
| LINP-B | Young and the assembly |
| HOLDER | rpow tools, forcing, Minkowski |
| BINARY-P | `Binary` rewrite |
| FREQ+SCALE | sharpened `freq_lemma`, new scale |
| DECOMP-P | `Decomp` changes |
| SHORT | re-ledger |
| LONG | re-ledger |

That is **8 legs + 2 contingency** (LONG and LINP are the likely splits). With last night's parallelism this is
two rounds, plus one design session, a ledger referee and the audit.

**T2 adds:**
- the log-free Frequency lemma (≈ 700: the class count of rationals with denominator < m^(1/5), the per-class tail; `spacing` from `Density.lean`);
- a multiplicity representation (labels with repeats; `Sf` becomes an integer-valued function on `Fin b`; `hdec` with multiplicities): `Defs`/`Blocks`/`Binary` ≈ +500;
- the approximate decomposition (excess, padding, δb+6 zero phases, period truncation charged globally, error (7)): `Decomp` rewritten, ≈ 1,100;
- J-forcing ≈ 250; errors in `Short`/`Long` ≈ 300;
- the `distinctLetters` bridge ≈ 150; `Density.lean` verbatim (80).

**T2 total ≈ 5,000–7,000 proved lines, ≈ 15 legs + 3 contingency**, or ≈ +7 legs after T1.

**Three riskiest statements.**
- T1:
  1. the uniform linear lemma;
  2. `long_case` / `binary_obstruction` under a new ledger with little slack (an exponent error surfaces as an unprovable `have` late);
  3. `binary_obstruction` and `nice_decomp` (a) with real exponents (rpow casts throughout `Binary`).
- T2: the approximate `nice_decomp` (the multiplicity bookkeeping: the longest, and it has no instance to test); the log-free `freq_lemma`; the J-forcing.

**Not testable on small cases:**
- Everything with m ≥ H^~300 or G, A ≤ m^(1/12) as a hypothesis (`freq_lemma` at the new constants, `Binary`).
- The 13 statements with `NiceDig` (as in F12B).
- In T2, the statements with D > (1−δ)b as a hypothesis (at feasible b this is niceness).
- In T2, the per-block excess charges *are* testable on random words with repeats.
- Testable: the uniform linear lemma (in floating point on m ≤ 360, as both referees did), the Hölder forcing, the sharpened heights, every algebraic and ledger row.

**Kernel.**
- F12B never evaluated 10^(10⁹) because of three rules (blueprint §3 (i)–(iii), Appendix A.1):
  1. variable-exponent lemmas (`LL_large_gen e`, `big_of_pow e`, `two_le_of_pow e`);
  2. the `Big` predicate carried by every leg;
  3. the numeral confined to `Scale` and `Main`.
- Powers T^k with k ≤ 2·10⁶ were compared only through `pow_le_pow_right` with `norm_num` on exponents.
- The same works for 10^8,000,000 and 10^700,000. Also keep T = 10¹⁰ and H = T²⁵⁶⁴ as variables with hypotheses, never as literals (H³⁰⁰ is again 10^7,692,000).
- I could not determine whether this kernel evaluates 10^8,000,000 (exponent < 2²⁴, result 26.6 Mbit) or refuses it. In S0, run one probe on eventeo, e.g. `example : 1 ≤ 10 ^ 8000000 := Nat.one_le_pow _ _ (by norm_num)` under `timeout`. Either way the rules apply. If it evaluates, an accidental `decide`/`omega` becomes a memory hazard rather than a fast failure.

## 5. Point 4: does the designer need to be stronger than the legs?

These are the decisions the T1 design faces (F12B's designer made the same kind: D-1 to D-9):

1. **Which NEW ingredients to import.** The uniform §2 (required) and the ℓ^(p*) `Binary` (required with it). The log-free §3 (avoidable). Lumen's constants versus F12B's lemmas mixed.
2. **The scale.** NEW's T = 10¹⁰ is absolute, but F12B's `freq_lemma` and `big_mode` carry Λ, which is unbounded. The choice is T := max(10¹⁰, Λ^k) or a `Big'` with a monotone dyadic lemma, and where the case split sits.
3. **The ledger.** Re-derive every row of NEW §5 and blueprint §6.5 for the mix. The mix includes the A⁷ size condition, r = g·d₀, K, the cut-off c, coarse A = H², the sharpened \|p\|, the case split and the block counts. Check it exactly by script (as `blueprint_check.py` did). Lumen's own ledger has only 4 % slack, and nobody has checked a mixed one.
4. **Sharpening `freq_lemma` Step 5** (\|j₀\| ≤ A/(24Λ), hence \|p\| ≤ 2GA³). This is a one-paragraph argument, but new.
5. **Formalising ℓ^(p*).**
   - rpow with p* = 101/100 versus a workaround.
   - Young by Lumen's three-factor Hölder versus two applications of `Real.inner_le_Lp_mul_Lq`.
   - Σ(1+j)^(−r*) by an integral (`AntitoneOn.sum_le_integral`) or a dyadic sum.
6. **The envelope.** Reuse D-4's two-bin envelope 3/(2\|j\|−1) as K (it is uniform in h and lies in ℓ^(r*)) rather than Lumen's variation argument. I expect it to work; I did not check it.
7. **`nice_decomp` (a) in ℓ^(p*).** Minkowski over up to 6 + 10D families gives a factor (6+10D)·C*. That is fine since H ≥ D·10⁸, but it has to be stated.

**Verdict.** The written proof and the two reports fix the mathematics of every step. Both reports say PROVED AS STATED, with 99 and 82 exact comparisons and no gap. For T2 a careful designer following the F12B pattern can write the blueprint from the text. The only real design choice is the representation of multiplicities. For T1, choices 1–4 are real, but they are arithmetic, decidable by an exact ledger script, and of the kind F12B's designer made (and F12B's risk 1 recommended a referee pass on them). A designer at the level of last night's suffices, provided the brief requires the exact ledger before any leg and one referee pass on it.

## 6. Point 5: recommendation and kill criteria

**Order.** First T1: the design, an exact ledger script, a referee on the ledger, and the S0 kernel probe. Then the
legs (LINP-A/B and HOLDER first; riskiest first). Then the audit. After that, T2 only if the deficit statement itself is
wanted (it is stronger than conj12's range, and NEW is its only source). The intermediate only as a hedge if T1 is
deferred.

**Kill or stop for T1:**
1. **Design.** If the exact ledger with F12B's `freq_lemma` does not close at 10^8,000,000, either adopt NEW's log-free §3 (+2 legs) or pick the threshold the ledger gives. Decide before any leg. If it closes only above ≈ 10^(10⁷) even with the uniform norm, stop and reconsider: something in the mix is wrong.
2. **The uniform linear lemma.** If it is not closed after 2 legs + 1 contingency (≈ 2,000 lines), or a floating-point test on small m contradicts the Lean statement chosen, stop T1.
3. **Statements.** If a leg finds a T1 statement false or needing a hypothesis that the ledger cannot supply, return it to the designer, as F12B's rule 2 does. If this happens twice, stop.
4. **Budget.** Above 14 legs or 5,000 proved lines, pause and report.

## What I did not read or do

- I did not read the proofs inside the F12B modules (only the statements and `Scale.lean`), F12B Appendix C, `REFEREE.md`, `NOTES.md`, the snapshot, or `blueprint_check.py`.
- I did not read the referees' working files (`pr12/A/`, `B/`), Lumen's `audit.py`, `tests.py`, `reproduce.sh`, `Chain.lean`, `Lift.lean` (known through F12B's use), or the original `c12-effective/PROOF.md` (only its revision).
- No exact ledger was made. The sensitivity table is a floating-point model with my own simplifications (for example U = V, single-sided bounds), good to perhaps ±20 %.
- Not checked:
  - whether D-4's envelope lies in ℓ^(r*) with a constant fit for C*;
  - whether Mathlib v4.36.0 has a discrete Young inequality;
  - how the kernel treats 10^8,000,000.
