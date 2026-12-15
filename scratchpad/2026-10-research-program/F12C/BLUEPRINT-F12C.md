# BLUEPRINT-F12C: conjecture 12 for every base b ≥ 10^8,000,000 + 1, in Lean (package `conj12c`, library `F12C`)

Written 2026-12-15 02:50–03:40 UTC by one designer, alone. Model and parent: `F12B/BLUEPRINT-F12B.md` (cited as
"B §n") and the finished, audited package `F12B/conj12b` (library `F12B`). Source of the lower threshold: the
contribution `c12-density` of the contributor **Lumen** ("NEW"), read with the three reports
`contrib-checks/pr12/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`. Checks behind this file: `F12C/ledger_check.py`
(output `F12C/ledger_check.out`: 15 groups, 244,353 checks, 0 failures; cited as [c X name]) and the scratch Lake
package `eventeo:~/research/leanc/scratch-12c/` (copy: `F12C/scratch-12c-snapshot/`, logs `logs/b01`–`b03`,
`p01`–`p04`).
**Every Lean statement of this file compiles there** (Lean 4 v4.36.0, Mathlib v4.36.0; every module exit 0), and
every statement that has a small case was tested on exact data. Marks: ★ routine, ★★ needs care, ★★★ long or risky.

Notation as in B: m = b − 1, n = [a]^u[c]^v, L = u + v, w = min(u, v), **Λ = `LL m` = ⌊log₂ m⌋ + 1**. There is
no other scale: F12B's T = Λ⁴ is not used.

## 0. Verdict

**The target T1 stands at the threshold asked for, 10^8,000,000 + 1 ≤ b, and the same Lean proof gives every
exponent e ≥ 5,592,406.** No kill criterion is met.

```lean
theorem conj12_large' : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

**The route is not the one the assessment recommended, and it is shorter.** The uniform ℓ^(101/100) linear
estimate (Young, Hölder with real exponents: the riskiest step in `ASSESSMENT.md`) **is not needed for this
threshold**. Two changes to F12B suffice; neither contains new analysis, and both are modifications of finished
Lean proofs:

1. **A Frequency lemma with log-free outputs** (`freq_lf`, §4). F12B's proof is run with an auxiliary
   A₁ ≥ 48·Λ·A in the *size condition* only; a tightening step (the least order of the surviving bin, the Weyl
   bound at that order, the coefficient bound) then gives r ≤ 16GA², |p| ≤ 16GA³, |e₀| ≤ 32GA³ from the hypothesis
   b ≤ A·|E(h)|, with no Λ in A. These are NEW's heights (2) (with better constants), proved with F12B's lemmas.
2. **A binary obstruction with separate parameters** (`BinP`, `binary_obstruction_p`, §5): the ℓ¹ bound W, the
   gcd bound G, the relation height K and the cut-off Θ are four numbers instead of H, H, H⁷, H³⁵. The proof of
   `F12B/Binary.lean` goes through with **Θ ≥ 2⁷²·G²·K·W¹⁰** and the size condition **2⁶³·G⁴·Θ⁹ ≤ m**.

Everything else of F12B is reused as it is, **including its ℓ¹ linear estimate `linear_estimate` (64Λ²) and the
whole exact-niceness bookkeeping (`nice_decomp`)**. With one scale Λ and the case split at w·16·Λ³⁶ ≤ m, the
ledger (§6.4) needs

  **Λ^440,287 ≤ m**, and Λ^670,000 ≤ m holds for every m ≥ 10^e with e ≥ 5,592,406 (Λ ≥ 3e ≥ 2²⁴; §3).

[c L: every row in exact integers, at six values of Λ from 2²⁴ up.] At the target (e = 8,000,000, Λ ≥ 24,000,000)
the same dyadic lemma would give Λ^950,000 ≤ m: **the margin in the exponent is a factor 2.16 at the target, 1.52
at 5,592,406.**

**Why the assessment's model said "10^(10⁷) without the uniform norm".** It kept F12B's single H for the norm,
the gcd bound and the relation height (K = H⁷), and the cut-off exponent 24–35. In the short case this forces
the cut-off, hence the case split S, to be ≈ H³⁵ with H ≥ K^(1/7); the long-case ledger is ≈ S⁹⁷, and the final
condition ≈ (S⁹⁷)^(4+9c). With separate parameters the short-case cut-off is Θ ≈ 2⁷²·242²·K·W¹⁰ ≈ Λ³⁶ and the
long-case one is W^13.0 instead of H³⁵. A floating-point model with the exact constants [c R routes] gives,
self-consistently in Λ(m):

| route | linear estimate | Frequency lemma | closes from about |
|---|---|---|---|
| A0 | F12B ℓ¹ (64Λ²) | F12B `freq_lemma` as it is | 10^7,170,000 (too tight to design on) |
| **A (this design)** | F12B ℓ¹ (64Λ²) | log-free outputs | **10^3,100,000** (as designed, rounded to powers of Λ: 10^3,181,000 at Λ = 2²⁴) |
| B | uniform ℓ^(101/100) (Young) | log-free outputs | 10^1,600,000 |

Route B is the optional extension (Appendix B: its statement in a form without real exponents, what Mathlib has,
the small-data test); it would cost the two analysis legs the assessment feared and buy a factor 2 in the
exponent. **It is not part of this design.**

**Size: about 2,000 proved lines (≈ 2,550 lines in all) in 8 new modules** (statements now: 569 lines; 39
statements, 14 proved in the skeleton, 25 with `sorry`), most of them adaptations of finished F12B proofs.
**Four proving legs + one contingency** (§9), two at a time: two rounds, then the audit. About 4,700 lines of
F12B (12 of its 19 modules in full, the reusable lemmas of the other seven; §8.2) are reused by `import`,
unchanged and already audited.

### 0.1 The three kill tests

1. **The numeral** (eventeo, `Probe.lean`, `Probe2.lean`; §3, Appendix A.1). The statement type-checks; the
   hypothesis becomes `Large b` through variable-exponent lemmas (`large_of_pow e`, applied at 8000000) with
   nothing evaluated; **`large_of_numeral` and `large_of_pow` are fully proved** (three standard axioms). Unlike
   `10 ^ (10 ^ 9)`, the kernel *does* evaluate `10 ^ 8000000` when a tactic forces it (exponent < 2²⁴): `omega`
   with the numeral in context succeeds after about a minute; `decide` and `Nat.le_sub_one_of_lt` on the literal
   fail with "maximum recursion depth". The F12B rules are kept: PASSED.
2. **The ledger** (`ledger_check.py`, groups A, L, B). Closes at 10^8,000,000 with margin 2.16 in the exponent;
   closes from 10^5,592,406 as designed. PASSED. The contributor's own ledger was re-derived on the way [c R]:
   declared H³⁰⁰ = 10^7,692,000; largest inequality actually used A¹² = H^290.4 = 10^7,445,856 (referee C's
   finding, confirmed); additivity 4H²²⁵ = 10^5,769,000.6. **Route A does not contain the inequality
   A ≤ m^(1/12) at all**: its Frequency lemma has F12B's size condition 4G²A₁⁷ ≤ m, and its binding inequality
   is the additivity of the lifts, 2⁶³G⁴Θ⁹ ≤ m.
3. **The uniform linear lemma.** Not used, so nothing is built on it. It was still tested on small data for the
   record [c Y: 10,701 checks; domination by the envelope convolution never fails, largest ℓ^1.01 norm 6.1
   against a provable constant 240,131], and Mathlib was searched (Appendix B.3): Hölder and Minkowski for finite
   sums with real exponents exist; **a discrete Young convolution inequality does not** and would be proved by
   hand.

### 0.2 What was tested, and what cannot be

Tested [output `ledger_check.out`]: the dyadic lemma and an exact small-scale twin; every row of the ledger in
exact integers; the cubic algebra of the long case (`allFour`, `mixed_gcd`; 4,000); the size identities and the
two final inequalities of the binary obstruction (28,000 random parameter sets, exact); the scalar step (20,000);
the smoothing statement and `big_mode` on alphabets b ≤ 60 (4,011 checks, floating point); **the new step of the
Frequency lemma on exact small data**: for 315 quadratic blocks with m ≤ 12, all m³ bins computed, the per-bin
inequalities (coefficient, drift, Weyl bound at the true order) on 9,765 bins and, in the 289 blocks where one
bin carries half of the sum, the three conclusions |p| ≤ A·r, |e₀| ≤ 2A·r, d₁ < 16A² (largest ratios 0.53, 0.23);
the algebra of the tightening in exact rationals (109,468).

**Not testable** (as in B §0.3): `freq_bin`, `freq_lf`, the lifts and `binary_obstruction_p` as wholes (their
size hypotheses need m ≥ 4·96⁷), and the twelve statements with `NiceDig` among their hypotheses. They are
type-checked, derived on paper below from tested statements, and three compositions are proved in Lean:
`force_lf` (from `F12B.forcing` and `freq_lf`), `core_c` and `conj12_ge` (from the two cases and the bridge),
besides all of `Scale` and `scalar_obstruction`. Two interface probes for the new half of `freq_lf` also compile
with proofs (`Probe3.lean`, first attempt): `F12B.fq_align` used at (G, A) := (32GA³, 1), and `F12B.bin_weyl` at
A′ = 4A from the minimality of the order d₁ ≥ 16A². **Not attempted in Lean:** `lift_fine_p`, `lift_coarse_p`
from `freq_lf` (their arithmetic is in group B of the script), and any `BinP` record.

### 0.3 By-products, not claimed

- **b ≥ 10^5,592,406 + 1** is what `conj12_ge` states (it is the theorem the legs prove; T1 is its instance).
  It rests on the same single-reader ledger as T1, with margin 1.52 instead of 2.16.
- With `Large` restated at Λ ≥ 11,200,000 and the exponents re-rounded (Θ_s = Λ³⁸), the same argument closes
  from about 10^3,733,334; the limit of route A is about 10^3,100,000. Neither is designed here.

## 1. The final statements (compiled; `F12C/Main.lean` is proved)

```lean
-- Main (proved from the statements below and the bridge of F12B.Main)
theorem conj12_ge (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
theorem conj12_large' : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n :=
  conj12_ge 8000000 (by norm_num)
theorem conj12_above' : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
    a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
theorem core_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False
-- the scale (proved)
def Large (b : ℕ) : Prop := 2 ^ 24 ≤ LL (b - 1) ∧ LL (b - 1) ^ 670000 ≤ b - 1
theorem large_of_pow (e : ℕ) (he : 5592406 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Large b
-- the two new analytic statements (`sorry`)
theorem freq_lf {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A A₁ : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hA₁ : 48 * LL m * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : ((m : ℝ) + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, 1 ≤ r ∧ r ≤ 16 * G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * A ^ 3 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ 32 * G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        160 * K * G * A ^ 3 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1)
theorem binary_obstruction_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) : False
```

`BinP` (in full in Appendix C): the fields of F12B's `BinData` with `hW : Σ‖fsum‖ ≤ W·b`, `hG : gcd ≤ G`,
`hrel : q, |τ| ≤ K`, `hRc : 2·|R|·Θ ≤ b`, and, in place of `1536Λ ≤ H`, `H^401 ≤ m`:
`hW2 : 2 ≤ W`, `hG1 : 1 ≤ G`, `hK1 : 1 ≤ K`, **`hΘ : 2^72 * G^2 * K * W^10 ≤ Θ`**,
`hfine : 4 * G^2 * (48 * LL m * (32 * Θ))^7 ≤ m`, **`hadd : 2^63 * G^4 * Θ^9 ≤ m`**.

Nothing is defined in the namespaces `Niceness`, `F12`, `F12B`, `Lumen`. The new namespace is `F12C`; every
module opens `F12B`. New names never shadow F12B names (suffixes `_lf` "log-free", `_p` "parametric", `_c`).

## 2. The representation decisions

Those of B §2, all eight, unchanged (two propositions `TwoRun`, `NiceDig`; positions and labels natural numbers;
explicit exponential sums on signed residues; `Sf` a set; lifts as integer pairs, never reduced; the chain rule
verbatim; junctions not enumerated). What changes:

1. **One scale, Λ itself.** Every constant of §6 is a numeral times a power of Λ with an explicit exponent
   ≤ 440,287. The size of the base enters through `Large b` only, by `Large.pow_le` (Λ^k ≤ m for k ≤ 670,000)
   and `Large.absorb` (c·Λ^k ≤ Λ^(k+t) for c ≤ (2²⁴)^t). Nothing is evaluated: powers of Λ have a variable base.
2. **The binary obstruction takes four numbers** (W, G, K, Θ) and three inequalities between them and m; the two
   cases instantiate them differently (§6.2, §6.4). There is no H.
3. **The Frequency lemma takes two numbers** A (what the hypothesis gives: b ≤ A·|E(h)|) and A₁ ≥ 48·Λ·A (what
   the size condition pays). Its consumers choose A₁ := 48·Λ·A.

## 3. The scale and the numeral (`F12C.Scale`, proved)

**`Large b` := 2²⁴ ≤ Λ ∧ Λ^670000 ≤ m.**

**Lemma 3.1 (`dyadic_pow24`).** For x ≥ 2²⁴: x^670000 ≤ 2^(x−1). *Proof.* B Lemma 3.3 with 31 → 24 and
8·10⁶ → 670,000: j = ⌊log₂ x⌋ ≥ 24, x < 2^(j+1), (j+1)·670000 < 2ʲ ≤ x (`dyadic_aux24`: 25·670,000 = 16,750,000
< 16,777,216, then induction). ∎ [c A: j ≤ 200; the exact twin with K = 3 for x ≤ 3000.] 670,000 is the largest
round capacity this base gives (the limit is 671,088).

**Lemma 3.2 (`large_of_pow`).** If e ≥ 5,592,406 and 10^e + 1 ≤ b then `Large b`. *Proof.* m ≥ 10^e
(`pow_pred`, variable e), Λ ≥ 3e ≥ 2²⁴ (`F12B.LL_large_gen`; 3·5,592,406 = 16,777,218), then 3.1 and 2^(Λ−1) ≤ m
(`F12B.LL_spec`). ∎ `large_of_numeral` is `large_of_pow 8000000 (by norm_num) hb`.

**The numeral: the rules of B §3 (i)–(iii) are kept**, for a different reason (Appendix A.1): this numeral can
be evaluated, slowly. (i) every fact about a power of ten is proved for a variable exponent; (ii) no module other
than `Scale` and `Main` mentions the numeral: the legs receive `hB : Large b`; (iii) in `Main` the hypothesis is
only passed on, and `conj12_large'` is the term `conj12_ge 8000000 (by norm_num)`.

**Fall-back if a leg needs more room:** at e = 8,000,000 the hypothesis gives Λ ≥ 24,000,000, for which the same
lemma holds with capacity 950,000 (25·950,000 ≤ 23,999,999) [c A numeral]: change the two numerals of `Large`
and the three of `Scale`; `conj12_ge` then starts at e = 8,000,000.

## 4. The Frequency lemma with log-free outputs (`F12C.Freq`; D-10)

Data as in B §5.5: m ≥ 2, b = m + 1, M = m³; a quadratic block (X, U, α, β; N ≤ m positions from k₁);
g = gcd(X, m) ≤ G; h ≠ 0, 2|h| ≤ b; E = E(h) = `qsum`; c_j = `binc M 0 (j + h/b)`, S_j the bin sums,
ν_j = h + j·b.

**Theorem (`freq_lf`).** Let A ≥ 1 with **b ≤ A·|E|**, and A₁ ≥ 48·Λ·A with **4G²A₁⁷ ≤ m**. Then there are
integers j, r, p, e₀ with r·ν_j = p·m, 1 ≤ r ≤ 16GA², p ≠ 0, |p| ≤ 16GA³, e₀ ≠ 0, |e₀| ≤ 32GA³,
2pX ≡ e₀ (mod m); and for every relation q·X ≡ τ (mod m) with 1 ≤ q ≤ K, 0 < |τ| ≤ K and 160·K·G·A³ < m:
2p²·|E| ≤ r²·K·b.

*Proof.* **Steps 0–4 (`freq_bin`) are B §5.5 Steps 0–4 with A₁ in the place of A**, word for word: the
hypothesis there is 48·Λ·b ≤ A₁·|E|, which holds (A₁·|E| ≥ 48Λ·A·|E| ≥ 48Λ·b), and the size condition is the
same. They give a bin j₀ ∈ `sres M` with |j₀| ≤ A₁³, a number 1 ≤ d₀ < A₁² with m | d₀·ν·X (ν = ν_{j₀}), and

  (★) |E| ≤ 2·|c|·|S|, c = c_{j₀}, S = S_{j₀}.

(In `F12B/Freq.lean` this is the text of lines 415–648 of the proof of `freq_lemma`, ending at `hE2`; the lemmas
it calls, `qsum_expand`, `bin_weyl`, `fq_spaced_int`, `fq_gap`, `fq_near`, `fq_coef_inv`, `fq_norm_S`,
`sum_binc_le`, `binc_norm_le_one`, are public and are used as they are.)

*The tightening (new).* |c| ≤ 1 and |S| ≤ N ≤ m. From (★) and b ≤ A·|E|:

  (T1) b ≤ 2A·|S|;  (T2′) b ≤ 2A·m·|c|.

*The denominator.* Let d₁ ≥ 1 be the least d with m | d·ν·X (it exists: d₀; `Nat.find`). **Claim: d₁ < 16A².**
If not, m ∤ d·ν·X for every 0 < |d| < (4A)², and `F12B.bin_weyl` with A′ = 4A gives |S| ≤ m/(4A) + 16A²; with
(T1), b ≤ m/2 + 32A³, so m < 64A³. But 64A³ ≤ 4G²A₁⁷ ≤ m. So **r := g·d₁ ≤ 16GA²**, and m | r·ν
(`F12B.bad_den`): r·ν = p·m, p ≠ 0 because ν ≠ 0 (`F12B.fq_nu_ne`). (`fq_lift_exact`.)

*The numerator.* As in B Step 7: θ := j₀ + h/b = ν/b, 2|θ| ≤ 2A₁³ + 1 ≤ M, so |c|·2|θ| ≤ 1
(`binc_norm_le`, `distInt_small`), and r·|ν| = |p|·m: **|c|·2|p|·m ≤ r·b**. With (T2′):
b·2|p|·m ≤ 2A·m·(|c|·2|p|·m) ≤ 2A·m·r·b, i.e. **|p| ≤ A·r ≤ 16GA³**.

*The residue.* 2G·|p| ≤ 32G²A³ < m, so m ∤ 2pX (else m | g·2p, `dvd_mul_gcd`) and the signed residue e₀ of 2pX
has 0 < 2|e₀| ≤ m (`fq_residue`: the last 45 lines of `F12B.fq_lift`). `F12B.drift_bound`: |S|·|e₀| ≤ r·m. With
(T1): b·|e₀| ≤ 2A·|S|·|e₀| ≤ 2A·r·m, so **|e₀| < 2A·r ≤ 32GA³**.

*The relation.* If q·X ≡ τ with 1 ≤ q ≤ K, 0 < |τ| ≤ K: `F12B.fq_align` **applied with its G := 32GA³ and its
A := 1** (its hypotheses read |e₀| ≤ 32GA³, |p| ≤ 64GA³, 5·K·32GA³ < m) gives q·e₀ = 2p·τ, hence
2|p| ≤ K·|e₀|. The rest is the last 60 lines of the proof of `F12B.freq_lemma`, unchanged:
|E| ≤ 2|c||S|, |c|·2|p|m ≤ r·b, |S|·2|p| ≤ K·|S|·|e₀| ≤ K·r·m, so 2p²·|E|·m ≤ r²·K·b·m. ∎

[c F: (a) |c_j|·2|p|·m ≤ r·b, (b) the drift, (c) the Weyl bound at the true order, on 9,765 bins of 315 blocks,
m ≤ 12; the three conclusions in the 289 blocks with (★); the implications (T1)–(T2′) ⇒ |p| ≤ Ar,
"|S| ≤ m/(4A) + 16A² and (T1) ⇒ m < 64A³", (T1) and drift ⇒ |e₀| < 2Ar, the fit into `fq_align`, and
64A³ ≤ m, 32G²A³ < m from the size condition, in exact rationals: 109,468.]

**Corollary (`force_lf`, proved in Lean).** A family of N_B labels with Σ_h |E_B(h)| ≤ W_B that avoids the
labels of the block, with b·W_B ≤ A·N_B·N: there are q, τ with 1 ≤ q ≤ 32GA³, 0 < |τ| ≤ 32GA³, q·X ≡ τ.
(`F12B.forcing` gives a mode with N_B·N ≤ W_B·|E(h)|; q = 2|p|, τ = ±e₀.)

Against B §5.5: the hypothesis loses the factor 48Λ, the outputs are r ≤ 16GA², |p| ≤ 16GA³, q ≤ 32GA³,
|τ| ≤ 32GA³ instead of GA², 2GA⁵, 4GA⁵, GA³ *with A containing 48Λ·(norm)*. Against NEW §3: same heights up to
constants (NEW: 16GA², |z| ≤ 8A, 256GA³, 32GA³); the size condition is 4G²(48ΛA)⁷ ≤ m instead of
G, A ≤ m^(1/12); no class count, no reduced fractions.

## 5. The binary obstruction with separate parameters (`F12C.Binary`; D-11)

`BinP m W G K Θ Sf R Q …` as in §1. Write F = `fsum b Sf`, a_h = conj F(h)/b, so Σ_{h ∈ sres b} |a_h| ≤ W.
The steps and the F12B lemma each is adapted from:

- `F12B.big_mode` **as it is**, with H := W: some h₀ ≠ 0 has b ≤ 32W·|F(h₀)|.
- `block_of_mode_p` (from `block_of_mode`): if b ≤ Θ·|F(h)| then |R| ≤ b/(2Θ) ≤ |F(h)|/2 and one of ≤ 16 blocks
  has |F(h)| ≤ 32·|E_i(h)|.
- `lift_fine_p`: `freq_lf` with G, **A = 32Θ**, A₁ = 48Λ·32Θ (`hfine`), K (160·K·G·(32Θ)³ < m follows from
  `hadd`, since K ≤ Θ): r ≤ R_f := 16G(32Θ)², |p| ≤ 16G(32Θ)³ = 32Θ·R_f, `Rep m h p r`
  (`Lumen.Lift.binFrequency`), and p²·|F(h)| ≤ 32p²|E_i| ≤ 16·K·r²·b.
- `lift_coarse_p`: b ≤ 32W|F| ≤ 1024W·|E_i| (and b ≤ Θ|F| because 32W ≤ Θ): `freq_lf` with **A = 1024W**,
  A₁ = 48Λ·1024W (its size condition follows from `hfine`, 1024W ≤ 32Θ): r′ ≤ R_c := 16G(1024W)² = 2²⁴GW², p′ ≠ 0.
- `lifts_exist_p` (from `lifts_exist`): S = {h ∈ sres b : b ≤ Θ|F(h)|} ∋ 0, h₀; z(0) = 0, z(h) = p_h/r_h.
  Additivity by `Rep.triple`: the integer is bounded by 4·P·R_f³ with P = 32Θ·R_f, and
  **4·32Θ·R_f⁴ = 2⁶³·G⁴·Θ⁹ ≤ m < b** (`hadd`). The coarse lift equals z(h₀) by `Rep.unique`
  (|p′r − pr′| ≤ (1024W + 32Θ)·R_f·R_c ≤ 2⁶³G⁴Θ⁹), so **|z(h₀)| ≥ 1/R_c = 1/(2²⁴GW²)**; and
  z(h)²·|a_h| ≤ 16K on S.
- `smooth_idem_p` (from `smooth_idem`): P := Σ_{h∈S} a_h χ_h. |P(d)| ≤ W; ‖P − f‖² = Σ_{h∉S}|a_h|² < W/Θ
  (each |a_h| < 1/Θ; `l2_of_coeffs`); P − P² = (P − f)(1 − P − f), |1 − P − f| ≤ W + 2:
  **Θ·‖P − P²‖² ≤ (W + 2)²·W.**
- `F12B.chain_fourier` **as it is**: z_{h₀}·g = 6e, g = 3L(P²) − 2L(P³), e = L(D(P − P²)), D = Σ_S z_h a_h χ_h,
  L = `coef b h₀`; ‖D‖² = Σ_S z_h²|a_h|² ≤ 16K·W.
- `scalar_obstruction` (new, proved in Lean; it replaces `Lumen.Chain.obstruction`, whose exponents 7, 2, 3, 10
  are tied to one H): if a·g = 6e, 1 ≤ R_c|a|, 1 ≤ B|p|, 2B|p − g| ≤ 1 and 12R_cB|e| < 1 then `False`
  (|g| ≥ |p| − |p − g| ≥ 1/(2B), so 6|e| = |a||g| ≥ 1/(2R_cB)).
- `binary_obstruction_p`: a = z(h₀), p = L(P) = a_{h₀}, B = 32W.
  (i) |p − g|² = |L((1 − 2P)(P − P²))|² ≤ (1 + 2W)²(W + 2)²W/Θ, and (64W)²(1 + 2W)²(W + 2)²W ≤ Θ.
  (ii) |e|² ≤ ‖D‖²‖P − P²‖² ≤ 16KW·(W + 2)²W/Θ, and (12·R_c·32W)²·16KW·(W + 2)²W = 9·2⁶⁶·G²K·W⁸(W + 2)²
  ≤ 9·2⁶⁸·G²KW¹⁰ < 2⁷²G²KW¹⁰ ≤ Θ for W ≥ 2. Both from `hΘ`. ∎

[c B: the identities 4PR³ = 2⁶³G⁴Θ⁹, R_c = 2²⁴GW², the uniqueness and alignment sizes, and (i), (ii) for 4,000
random (W, G, K) with Θ at its minimum, exact; the scalar step 20,000; smoothing and `big_mode` on b ≤ 60:
largest ratios 0.52 (‖P − f‖²·Θ/W), 0.011, 0.31.]

Against B §5.6–5.7: same proof; H³⁵ → Θ, 32H → 32W, H⁷ (relations) → K, A = H³⁶ → 32Θ, A = H³ → 1024W,
8H⁴⁰⁰ < b → 2⁶³G⁴Θ⁹ ≤ m, `obstruction` → `scalar_obstruction`. Against NEW §4: ℓ¹ in place of ℓ^(p*), f² = f
exactly, 16 blocks.

## 6. The assembly (`F12C.Decomp`, `Short`, `Long`; D-12)

Now `Large b`, `TwoRun`, `NiceDig`; Λ ≥ 2²⁴, Λ^k ≤ m for k ≤ 670,000. B §4 (the digit side) and B §6.1–6.2
(period of a square block, `anchor_gcd`, `long_end_gcd`, **`nice_decomp`**, `blk_sum_eq_qsum`) are used as they
are: none of them mentions the scale.

### 6.1 Forcing on blocks (`block_relation_lf`)

B §6.1 with `force_lf` in place of `force_relation`: a square block ε₂ with m ∤ X2(ε₂) (N₂ digits, all linear
labels, ℓ¹ norm ≤ 64Λ²·b by `linear_estimate`) and a cube block ε₃ with gcd(X3, m) ≤ G (N₃ ≤ m digits, all
`qLab`), with A₁ ≥ 48ΛA, 4G²A₁⁷ ≤ m and **b·64Λ²·b ≤ A·N₂·N₃**, give
**q·X3(ε₃) ≡ τ (mod m), 1 ≤ q ≤ 32GA³, 0 < |τ| ≤ 32GA³.** The Lean proof is that of `F12B.block_relation`
(78 lines) with one call changed.

### 6.2 The short case, w·16Λ³⁶ ≤ m (`sh_rel_c`, `short_relation_c`, `sh_bin_c`, `short_case_c`)

As B §6.3, v ≤ u (mirror otherwise); 2v < u.

- *Relation.* End square block and end cube block, both of length ≥ b/10 − 6 ≥ b/11: 121·N₂N₃ ≥ b², so
  **A = 121·64·Λ² = 7744Λ²**, A₁ = 48Λ·A, G = 121 (4·121²·A₁⁷ ≤ Λ²⁸ ≤ m). Hence q·a³ ≡ τ with
  q, |τ| ≤ 32·121·(7744Λ²)³ = ½·7744⁴·Λ⁶: stated as **q ≤ 7744⁴Λ⁶, 2|τ| ≤ 7744⁴Λ⁶**.
- *Blocks.* QS = {3v, L + 2v, 2L + v}, X = a³, −2a³, a³, gcd ≤ 242; relations (q, τ), (q, −2τ), (q, τ):
  **K = 7744⁴Λ⁶, G = 242.** LS = ∅, q = 1 in `nice_decomp`: **W = 3 + 64Λ²·16 = 1024Λ² + 3.**
- *Cut-off.* **Θ = Λ³⁶**: 2⁷²·242²·7744⁴Λ⁶·(1024Λ² + 3)¹⁰ ≤ Λ³⁶ for Λ ≥ 2²⁴ [c L: lhs/rhs = 0.714 at Λ = 2²⁴;
  the left side is ≈ 1.27·10⁷²·Λ²⁶]. **This is the tightest row of the design** (risk 5).
- *`BinP`.* |R| ≤ 6v + 74 and v·16Λ³⁶ ≤ m, 592Λ³⁶ ≤ m: 2|R|Θ ≤ b. Mean as in B §6.3. `hadd`: 2⁶³·242⁴·Λ³²⁴
  ≤ Λ³²⁸ ≤ m; `hfine`: 4·1536⁷·242²·Λ^(7+252) ≤ Λ²⁶³ ≤ m. `binary_obstruction_p`. ∎

### 6.3 The long case, m < w·16Λ³⁶ (`long_gcd_c` … `long_case_c`)

As B §6.4 with S := 16Λ³⁶; every row is a statement of `F12C/Long.lean`.

1. `long_gcd_c`: gcd(a², m), gcd(c², m) ≤ 2S = 32Λ³⁶ (`F12B.lg_gcd_num` with P = S), so m ∤ a², m ∤ c², and
   **gcd(a³, m), gcd(c³, m) ≤ 1024Λ⁷² =: G₂.**
2. `lg_force_c`, `long_ends_c`: anchor N₂ ≥ b/20 (`lg_anchor_c`), cube block N₃ ≥ w − 6 ≥ b/(2S) (as
   b ≥ 192Λ³⁶): 40S·N₂N₃ ≥ b², so **A₂ = 64Λ²·40·S = 40960Λ³⁸**, A₁ = 48Λ·A₂. With G₂:
   q_i, |τ_i| ≤ 32·G₂·A₂³ = 32·1024·40960³·Λ¹⁸⁶ ≤ **Λ¹⁸⁹**. q := q₁q₂, U := q₂τ₁, V := q₁τ₂:
   **q·a³ ≡ U, q·c³ ≡ V, q, |U|, |V| ≤ Λ³⁷⁸**, U, V ≠ 0.
3. `F12B.mixed_gcd`, `mixed_ne`, `lg_mix_c`: gcd(X₁, m) | V²(27U − 8V), not both zero with the mirror;
   **G₃ = 35Λ¹¹³⁴.**
4. `lg_force_c` on `blk3 v` (or the mirror) with G₃, A₂: r₃, |K₃| ≤ 32·35·40960³·Λ¹²⁴⁸ ≤ **Λ¹²⁵¹**.
   `Lumen.Lift.allFour`, `lg_ledger_c`, `F12B.lg_sign`: B = 3qr₃, C = qK₃ + 2r₃V (both ≤ 3Λ¹⁶²⁹), D = B²V,
   Z = 3r₃BV: **1 ≤ D ≤ 9Λ³⁶³⁶, D·(a³, a²c, ac², c³) ≡ remainders of absolute value ≤ 9Λ³⁶³⁶**
   (`long_common_c`).
5. `F12B.form_relation`: D·X3(k) ≡ E, |E| ≤ 576Λ³⁶³⁶ ≤ Λ³⁶³⁷.
6. `long_case_c`: QS, LS by m ∤ / | D·X3(ε), q := D in `nice_decomp`. **W = 3 + 64Λ²(6 + 10D) ≤ Λ³⁶³⁹,
   G = K = Λ³⁶³⁷, Θ = Λ⁴⁷³⁰⁴** (2⁷²·Λ^(2·3637+3637+10·3639) = 2⁷²Λ⁴⁷³⁰¹; 2⁷² = (2²⁴)³). The longer cube end
   is in QS (`lg_inQS_c`: G₂·D < m). |R| ≤ 60, 120Θ ≤ b. `hfine`: 4·1536⁷·Λ^(7+7274+331128) ≤ Λ^338,413;
   **`hadd`: 2⁶³·Λ^(4·3637+9·47304) = 2⁶³·Λ^440,284 ≤ Λ^440,287 ≤ m.** `binary_obstruction_p`. ∎

### 6.4 The ledger (exponents of Λ; [c L], exact, at Λ = 2²⁴, 2²⁴ + 1, 24·10⁶, 2²⁵, 10⁹, 2⁴⁰)

| quantity | S | G₂ | A₂ | q_i, τ_i | q, U, V | G₃ | r₃, K₃ | B, C | D, entries | E, G, K | W | Θ | `hfine` | **`hadd`** |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| numeral | 16 | 1024 | 40960 | 1 | 1 | 35 | 1 | 3 | 9 | 1 | 1 | 1 | 1 | 1 |
| exponent of Λ | 36 | 72 | 38 | 189 | 378 | 1134 | 1251 | 1629 | 3636 | 3637 | 3639 | 47,304 | 338,413 | **440,287** |
| F12B (exponent of Λ = 4 × its T-exponent) | 148 | 296 | 152 | 1060 | 2120, 1816 | 5452 | 6216 | 8340 | 18,496 | 18,204 | 18,520 | 648,200 | — | 7,426,520 |

Short case: A = 7744Λ², K = 7744⁴Λ⁶, G = 242, W = 1024Λ² + 3, Θ = Λ³⁶, sizes Λ²⁸, Λ²⁶³, Λ³²⁸. Other size
conditions: Λ⁴²⁵ (end forcings), Λ²⁵⁴⁸ (middle forcing), Λ³⁷⁰⁹ (end blocks in QS). Numerals are absorbed by
`Large.absorb`: each is at most (2²⁴)^t for the t used (2⁷² = (2²⁴)³ exactly; 2⁶³ ≤ (2²⁴)³;
32·1024·40960³ = 2.3·10¹⁸ ≤ (2²⁴)³; 4·1536⁷ = 8.1·10²² ≤ (2²⁴)⁴).

## 7. The departures from F12B (each is proved in full above)

| | departure | replaces | where |
|---|---|---|---|
| D-10 | Frequency lemma with hypothesis b ≤ A·\|E\|, auxiliary A₁ ≥ 48ΛA in the size condition, outputs 16GA², 16GA³, 32GA³ (least order d₁, Weyl bound at 4A, \|p\| ≤ A·r) | B §5.5 (hypothesis 48Λb ≤ A\|E\|, outputs GA², 2GA⁵, GA³); NEW §3 (class count, m^(1/12)) | §4 |
| D-11 | binary obstruction with four parameters W, G, K, Θ; Θ ≥ 2⁷²G²KW¹⁰, 2⁶³G⁴Θ⁹ ≤ m; own scalar step | B §5.6–5.7 (`BinData`: H, H⁷, H³⁵, H⁴⁰¹; `Lumen.Chain.obstruction`) | §5 |
| D-12 | one scale Λ, `Large b` := 2²⁴ ≤ Λ ∧ Λ^670000 ≤ m; case split at w·16Λ³⁶ ≤ m; the ledger | B §3 (T = Λ⁴, `Big`), B §6.3–6.5 (T³⁷, H = T, H = T⁴⁶³⁰) | §3, §6 |

**Not taken from NEW** (none is needed for T1): the uniform ℓ^(p*) linear lemma and the Hölder forcing (§2 of
NEW; Appendix B here), the log-free class count (§3), integer-valued f, excess, padding, truncation, the
J-subcollection (§1, §4, §5: the deficit statement). **Taken from NEW:** the shape of the heights (2), the idea
that the case split needs only the short-case cut-off, and its threshold as the target.

## 8. Architecture

### 8.0 The package

`~/research/leanc/conj12c/` (make it from `scratch-12c`: the sources of the snapshot, names unchanged; drop
`Probe*.lean` and their `lean_lib` entries): `lakefile.toml` package `conj12c`, `defaultTargets = ["F12C"]`,
requires mathlib `v4.36.0`, `niceness-conjectures` (git, rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`,
`subDir = "conjectures/lean"`), `WeylTop` (`path = "../weyl-top"`), `conj12p` (`path = "../conj12p"`),
**`conj12b` (`path = "../conj12b"`)**; `[[lean_lib]] name = "F12C"`, `leanOptions = {autoImplicit = false}`.
`.lake/packages`: a real directory of links, one per entry of `conj12b/.lake/packages` (same targets);
`lake-manifest.json` = `conj12b`'s with the path entry `conj12b` inserted after `niceness-conjectures` and
`"name": "conj12c"` (the scratch manifest is exactly this). Never `lake update`, never `lake exe cache get`.
Lake **replays** the finished `conj12b` (checked: no file of `conj12b`, `conj12p`, `weyl-top` changes). Build one
module at a time (`build.sh`; 50–75 s per module with `sorry`, the machine loaded). `Check.lean` ascribes
`conj12_large'` to the target statement and prints axioms. Every module starts with `import F12B.Main` (through
`F12C.Defs`), not `import F12B`.

### 8.1 Modules of `F12C` (lines: now = statements; est. = after proofs)

| module | content | statements (`sorry`) | now | est. |
|---|---|---|---|---|
| `Defs` | `Large`, `BinP` | — | 44 | 44 |
| `Scale` | §3: `pow_pred`, `dyadic_aux24`, `dyadic_pow24`, `large_of_pow`, `large_of_numeral`, `Large.pow_le`, `Large.absorb`, `Large.base_large` | 8 (0) | 73 | 73 |
| `Freq` | §4: `freq_bin`, `fq_lift_exact`, `fq_residue`, `freq_lf`, `force_lf` (proved) | 5 (4) | 120 | 640 |
| `Binary` | §5: `block_of_mode_p`, `lift_fine_p`, `lift_coarse_p`, `lifts_exist_p`, `smooth_idem_p`, `scalar_obstruction` (proved), `binary_obstruction_p` | 7 (6) | 93 | 650 |
| `Decomp` | §6.1: `block_relation_lf` | 1 (1) | 31 | 110 |
| `Short` | §6.2: `sh_rel_c`, `short_relation_c`, `sh_bin_c`, `short_case_c` | 4 (4) | 66 | 340 |
| `Long` | §6.3: `lg_w_large_c`, `long_gcd_c`, `lg_anchor_c`, `lg_force_c`, `long_ends_c`, `lg_mix_c`, `lg_ledger_c`, `long_common_c`, `lg_inQS_c`, `long_case_c` | 10 (10) | 96 | 640 |
| `Main` | `core_c`, `conj12_ge`, `conj12_large'`, `conj12_above'` | 4 (0) | 46 | 46 |
| **total** | | **39 (25) + 14** | **569** | **≈ 2,550** |

Imports: `Defs` → {`Scale`, `Freq`}; `Freq` → {`Binary`, `Decomp`}; {`Scale`, `Binary`, `Decomp`} → {`Short`,
`Long`} → `Main`. Every statement compiles with `sorry`, so **all legs are independent**.

### 8.2 F12B, module by module

| F12B module (lines) | decision | detail |
|---|---|---|
| `Defs` (156) | **reused** | every definition; `Tsc`, `Big` are no longer used (superseded by `F12C.Large`) |
| `LumenChain` (103) | **reused** | `chain` (through `chain_fourier`); `obstruction` no longer used (superseded by `scalar_obstruction`) |
| `LumenLift` (84) | **reused** | `Rep`, `binFrequency`, `Rep.unique`, `Rep.triple`, `align`, `allFour` |
| `Scale` (147) | **partly** | reused: `LL_spec`, `LL_mono`, `LL_cube`, `harm_le`, `LL_large_gen`; superseded by `F12C.Scale`: `dyadic_aux`, `dyadic_pow`, `big_of_pow`, `big_of_numeral`, `Big.*` |
| `Fourier` (322) | **reused** | all (`forcing`, `cross_count`, `l2_of_coeffs`, `coef_*`, `chi_mul`, `sres_*`) |
| `Bins` (306) | **reused** | all |
| `Linear` (527) | **reused** | all, **including `linear_estimate`** (the assessment had it superseded) |
| `Shift` (137), `Tail` (124), `Drift` (153) | **reused** | all |
| `Freq` (811) | **partly** | reused: `bdig_lt`, `qsum_expand`, `bin_weyl`, `fq_spaced_int`, `fq_nu_ne`, `fq_gap`, `fq_near`, `fq_coef_inv`, `fq_norm_S`, `fq_align` (with G := 32GA³, A := 1); superseded by `F12C.Freq`: `fq_lift` (→ `fq_lift_exact`, `fq_residue`), `freq_lemma` (→ `freq_bin`, `freq_lf`; its proof text is the source), `force_relation` (→ `force_lf`) |
| `Binary` (723) | **partly** | reused: `big_mode`, `chain_fourier`, `ba_*`, `bb_*`; superseded by `F12C.Binary`: `BinData`, `block_of_mode`, `lift_fine`, `lift_coarse`, `lifts_exist`, `smooth_idem`, `binary_obstruction` (proof texts are the source) |
| `Junctions` (255), `TwoRun` (336), `Blocks` (429) | **reused** | all |
| `Decomp` (876) | **reused but one** | all (`anchor_gcd`, `nice_decomp`, `blk_sum_eq_qsum`, `dc_*`); superseded: `block_relation` (→ `block_relation_lf`) |
| `Short` (370) | **partly** | reused: `sh_len`, `sh_mem`, `sh_gcd_neg`, `sh_not_dvd`, `sh_gcd_two`, `gcd_cube_le`, `sh_end_gcd`, `long_end_gcd`; superseded: `sh_rel`, `short_relation`, `sh_bin`, `short_case` |
| `Long` (717) | **partly** | reused: `mixed_gcd`, `mixed_ne`, `form_relation`, `lg_absorb`, `lg_zabsorb`, `lg_gcd_num`, `lg_not_dvd`, `lg_gcd_cube`, `lg_abs_mul`, `lg_gcd_le`, `lg_sign`; superseded: `lg_w_large`, `long_gcd`, `lg_anchor`, `lg_force`, `long_ends`, `lg_mix`, `lg_ledger`, `long_common`, `lg_inQS`, `long_case` |
| `Main` (54) | **partly** | reused: `twoRun_of_digits`, `niceDig_of_nice`, `two_le_of_pow`; superseded: `core`, `conj12_large`, `conj12_above` |

`Big` and `Tsc` occur in F12B's `Defs`, `Scale`, `Short`, `Long`, `Main` only (checked by `grep`): every other
module is scale-free. Nothing of F12B is modified; `conj12_large` (10^(10⁹)) remains a theorem of `conj12b` and
becomes a corollary of `conj12_ge`.

## 9. Every lemma, with marks and routes, and the legs

- **`Scale`**: proved (73 lines).
- **`Freq`**: `freq_bin` ★★ (copy lines 415–648 of `F12B/Freq.lean` with A → A₁; keep the `set` of c and S, then
  restate the conclusion: the leg may change the exact form of the conclusion, which only `freq_lf` uses);
  `fq_lift_exact` ★ (`bad_den`, `fq_nu_ne`; lines 286–298 of `fq_lift`); `fq_residue` ★ (lines 329–374 of
  `fq_lift`, with the bound 2·G·P < m); **`freq_lf` ★★★** (§4: `Nat.find` for d₁; `bin_weyl` at A′ = 4A by
  contradiction; `drift_bound`; `fq_align` at (32GA³, 1); the last 60 lines of `freq_lemma`); `force_lf` proved.
- **`Binary`**: `block_of_mode_p` ★★, `lift_fine_p`, `lift_coarse_p` ★★ (instantiate `freq_lf`; no powers of H
  any more, plain `nlinarith`/`gcongr` on products), `lifts_exist_p` ★★★ (the proof of `lifts_exist`, 150
  lines, with P = 16G(32Θ)³, R = 16G(32Θ)²; `ba_triple_bound`, `ba_natAbs_lt` as they are),
  `smooth_idem_p` ★★★ (the proof of `smooth_idem`, 90 lines, without the exponent arithmetic),
  `scalar_obstruction` proved, **`binary_obstruction_p` ★★★** (the proof of `binary_obstruction`, 160 lines;
  the two inequalities (i), (ii) of §5 as two `have`s over ℕ from `D.hΘ`, then cast).
- **`Decomp`**: `block_relation_lf` ★★ (copy with `force_lf`).
- **`Short`**: `sh_rel_c` ★★ (density b² ≤ 121·N₂N₃, sizes by `Large.absorb`), `short_relation_c` ★,
  `sh_bin_c` ★★★ (the `BinP` record: one `have` per field; the Θ row is `2^72 * 242^2 * (7744^4 * Λ^6) *
  (1024 * Λ^2 + 3)^10 ≤ Λ^36`: prove (1024Λ² + 3) ≤ 1025Λ², then a numeral inequality
  2⁷²·242²·7744⁴·1025¹⁰ ≤ (2²⁴)¹⁰ by `norm_num` and `Large.absorb`), `short_case_c` ★★.
- **`Long`**: the ten statements, each the F12B proof with the row of §6.4; `lg_mix_c`, `lg_ledger_c` ★★ over ℤ
  with t ≥ 2²⁴ (`lg_zabsorb`); `long_case_c` ★★★ (the `BinP` record with powers of Λ; `Large.pow_le` with
  `norm_num` on exponents; never unfold Λ^k).

| round | leg | statements | est. proved lines | riskiest | source to adapt |
|---|---|---|---|---|---|
| 1 | FREQ | `Freq`: `freq_bin`, `fq_lift_exact`, `fq_residue`, `freq_lf` | 520 | `freq_lf` | `F12B/Freq.lean` 269–741 |
| 1 | BINARY | `Binary`: the six with `sorry` | 560 | `binary_obstruction_p` | `F12B/Binary.lean` 84–723 |
| 2 | SHORT | `Decomp`: `block_relation_lf`; `Short`: the four | 350 | `sh_bin_c` | `F12B/Decomp.lean` 132–209, `F12B/Short.lean` 114–370 |
| 2 | LONG | `Long`: the ten | 550 | `long_case_c` | `F12B/Long.lean` 81–717 |

**Estimate: 4 legs ≈ 2,000 proved lines, plus 1 contingency leg** (BINARY split into lifts / obstruction, or a
statement of an untestable group needing a hypothesis). All four are independent; two at a time gives two
rounds. At the measured rate of last night (14–35 min per leg, here mostly adaptation of finished text) this is
about an hour and a half of legs, then the audit (axioms, `sorry`, the statement against his at the pinned
commit, the numeral in `Scale` and `Main` only, `conj12b` untouched). No human and no hardware dependency beyond
eventeo.

## 10. Risks, kill criteria, and what a referee should re-derive

### 10.1 Risks, most serious first

1. **D-10, D-11, D-12 have one reader, and the ledger is new.** The written proofs (PROOF of `c12-effective`,
   NEW) were read by several referees; the tightening of §4, the parametric inequalities of §5 and the ledger of
   §6 were derived by this designer alone in one session. What was done: every ingredient is a proved F12B lemma
   or a tested statement; the tightening was tested on exact small data; the ledger is exact; `force_lf` is
   proved from `freq_lf`. What protects T1: the margin 2.16 (capacity 950,000 against 440,287) absorbs, for
   example, W¹² in place of W¹⁰ in `hΘ` (+15 %) and Θ¹¹ in place of Θ⁹ in `hadd` (+22 %) together.
   **Suggested: one referee pass on §4–§6 before round 1** (list in 10.3).
2. **`freq_lf`** cannot be tested as a whole, and its proof joins a copied half to a new half. Mitigation: the
   copied half is finished Lean text; the new half is five short steps, each tested.
3. **Twelve statements have `NiceDig` among their hypotheses** and no instance to test. Rule for legs as before:
   add the missing hypothesis, prove it at the use site, record it; never weaken a conclusion.
4. **The numeral is evaluable.** A careless `omega`/`simp`/`norm_num` with `10 ^ 8000000` in the context costs a
   minute and megabytes of `.olean` instead of failing (Appendix A.1). Mitigation: `Large`; the numeral occurs in
   `Scale` (`large_of_numeral`), `Main` and `Check` only, and those are proved.
5. **The Θ row of the short case is tight at Λ = 2²⁴** (ratio 0.714). If a leg finds a constant of §5 slightly
   larger, the repair is Θ_s = Λ³⁷ and the split at 16Λ³⁷: every exponent of §6.4 moves and `hadd` becomes
   Λ^451,903 (still below 670,000; each unit of the short-case exponent costs 11,616 [c L sensitivity]). The designer should make that change, not the leg.
6. **Exponent bookkeeping in `Long`** (Λ^47304 and the like): as B risk 6; state each row as `x ≤ Λ ^ k`,
   combine with `pow_add`, `pow_mul`, `Nat.pow_le_pow_right`, `Large.absorb`.

### 10.2 Kill criteria for the legs

1. `freq_lf` or `binary_obstruction_p` found false as stated, or needing a hypothesis the ledger cannot supply
   within capacity 950,000 at e = 8,000,000: return to the designer; if it happens twice, stop.
2. After any correction the largest exponent exceeds 670,000: `conj12_ge` loses its range below 8,000,000 (use
   the fall-back of §3); if it exceeds 950,000, T1 fails on route A: stop and decide between route B and a
   higher threshold.
3. Budget: above 7 legs or 3,500 proved lines, pause and report.

### 10.3 What a referee should re-derive before the legs start

1. **§4, the tightening.** (T1), (T2′) from (★); the claim d₁ < 16A² (that `F12B.bin_weyl`'s hypothesis, for all
   d with 0 < |d| < (4A)², follows from the minimality of d₁ including negative d; that 64A³ ≤ 4G²A₁⁷);
   |p| ≤ A·r from |c|·2|p|·m ≤ r·b; |e₀| < 2A·r; the use of `F12B.fq_align` with (G, A) := (32GA³, 1), reading
   its hypotheses in `F12B/Freq.lean` lines 377–380; that 2|θ| ≤ M still holds with |j₀| ≤ A₁³.
2. **§5.** That `F12B.big_mode`, `chain_fourier`, `l2_of_coeffs`, `coef_mul_norm_sq_le` need nothing of
   `BinData`; the bound 4·P·R³ of `ba_triple_bound` with P = 32Θ·R_f; the two final inequalities from `hΘ`
   (the script's group B does them for random parameters; a referee should do them by hand once); that
   32W ≤ Θ and K ≤ Θ are consequences of `hΘ`.
3. **§6.** Rerun `ledger_check.py` and read its rows against §6.2–6.4; the three densities (121·N₂N₃ ≥ b²;
   40S·N₂N₃ ≥ b²; N₃ ≥ w − 6 for the middle block, which is what `F12B.short_blocks_*`/`mid_blocks` give);
   that `nice_decomp` is called with q = 1 (short) and q = D (long) and its norm bound is
   (3 + 64Λ²(6 + 10q))·b; that K must bound both q and |τ| of the relation (q, −2τ).
4. **§3.** Nothing to re-derive: `Scale` is proved; read `Large` and `Check.lean`.

### 10.4 Open choices (the director's)

- **Which theorem is announced**: T1 (asked for) or `conj12_ge` at 5,592,406 (what the package proves). The
  second has the smaller margin (risk 1).
- **Route B** (Appendix B) afterwards, for a threshold near 10^1,600,000: two more analysis legs; none of route
  A is lost (`BinP` would get a dual-form norm hypothesis; `freq_lf` is unchanged).
- **T2** (the deficit statement): unchanged from the assessment; `freq_lf` serves it, `BinP` does not (it needs
  integer-valued f).

## Appendix A. Pitfalls met in the scratch package

1. **`10 ^ 8000000`.** `Nat.le_sub_one_of_lt hb` with the literal in `hb`: "maximum recursion depth has been
   reached" (the elaborator does not evaluate `Nat.pow` above exponent 256, "exponentiation.threshold", and
   unfolds instead). `decide` on a statement with the literal: the same. `omega` with the literal in the
   context: succeeds, the file takes 88 s instead of 16 s. `Nat.one_le_pow _ _ _`, `Nat.pow_le_pow_right` on
   literal exponents, `positivity`, `rw [pow_mul]`: fine (with a linter warning). What works everywhere: lemmas
   for a variable exponent (`pow_pred e`, `large_of_pow e`, `F12B.two_le_of_pow e`, `F12B.LL_large_gen e`),
   applied at `8000000`; `conj12_large'` as the term `conj12_ge 8000000 (by norm_num)`.
2. `lake build` of a module that imports `F12B.Main` replays the warnings of `conj12b` (300 lines per module in
   the log): grep for `error` and `F12C/`.
3. A memory limit with `ulimit -v` makes `lake` abort at start ("failed to create thread"); use `timeout` only.
4. Statements with `LL (b - 1) ^ 3636` give the linter line "exponent … exceeds the threshold 256"; it is a
   warning about evaluation, harmless (the base is a variable).
5. B Appendix A items 2–6 apply unchanged (casts of `m + 1`, `unfold qsum`, deprecated tactics, `ι : Type`).

## Appendix B. Route B, the uniform linear lemma (not part of the design)

B.1 **Statement without real exponents in the interface** (dual form). For a family E = `esum b N (linLab …)`
with N·gcd(s, m) ≤ 3m: for every y : ℤ → ℝ with y ≥ 0,
(Σ_{h ∈ sres b} |E(h)|·y(h))^101 ≤ (C·b)^101 · Σ_h y(h)^101. This is ‖Ê‖_(ℓ^(101/100)) ≤ C. It is linear in E
(sums over families need no Minkowski), gives the forcing with y = |E₃|·1_{h≠0}
(N₂^101·N₃^100 ≤ C^101·b^102·max^99), the big mode with y = |F|·1_{h≠0} and the tail with y = |F|·1_{h∉S}; only
Σ_{h∈S}|a_h| ≤ W^1.01·Θ^0.01 needs a 100-th root (`Real.rpow_inv_natCast_pow`), inside one proof.

B.2 **Proof.** |E(h)| ≤ Σ_{j ∈ sres m} env(j)·|G_{h+j}| with F12B's envelope env(0) = 3, env(j) = 3/(2|j| − 1)
(`linLab_expand`, `binc_env`) and the geometric sums G_l. With κ = env^(1/201), ω = (|G|/m)^(1/201), η = √y, the
three-factor Hölder inequality in integer form, **(Σ x²⁰⁰yz)²⁰² ≤ (Σ x²⁰²)²⁰⁰(Σ y²⁰²)(Σ z²⁰²)** with
x = κ(j)ω(h + j), y = κ(j)η(h), z = ω(h + j)η(h), gives the claim with C²⁰² = 𝒦²⁰¹𝒱²⁰¹,
𝒦 = Σ_j env(j)^(202/201) ≤ 1222, 𝒱 = Σ_l (|G_l|/m)^(202/201) + (fold) ≤ 209 (g-fold replication, g^(1−r*) ≤ 1):
C ≤ 240,131 (NEW: 2·10⁶). The p-series bound Σ_{j≥1} j^(−202/201) ≤ 202 is elementary: with ρ_j = j^(−1/201),
ρ_j²⁰² ≤ 201(ρ_{j−1} − ρ_j) by Bernoulli, then telescoping. [c Y: domination, the two sums, the telescoping
inequality, Young and the integer Hölder inequality on random data: 10,701 checks, 0 failures; largest norm of a
block 6.1.]

B.3 **Mathlib v4.36.0** (searched in `Mathlib/Analysis/MeanInequalities*.lean`): present
`Real.inner_le_Lp_mul_Lq_of_nonneg` (Hölder, finite sums, real conjugate exponents), `Real.Lp_add_le`
(Minkowski), `Real.geom_mean_le_arith_mean3_weighted`, `Real.pow_arith_mean_le_arith_mean_pow`,
`Real.rpow_inv_natCast_pow`, `Real.pow_rpow_inv_natCast`. **Absent: a discrete Young convolution inequality**
(the only "Young" there is ab ≤ a^p/p + b^q/q); the three-factor Hölder inequality above would be proved from
the weighted AM–GM. Estimate: two legs (≈ 1,100 lines), as the assessment said. Gain: the ledger's exponent
falls from 440,287 to about 215,000 (threshold near 10^1,600,000).

## Appendix C. Every definition and statement of the scratch package (extracted from `F12C/scratch-12c-snapshot/F12C/*.lean`; proofs omitted)

### C.1 `F12C.Defs` (0 statements, 0 with `sorry`)

```lean
/-- **the only form in which the size of the base enters the proof**: `Λ ≥ 2^24` and `Λ^670000 ≤ m`.
The numeral `10^8000000` occurs in `F12C.Scale` (`large_of_numeral`) and in `F12C.Main` only. -/
def Large (b : ℕ) : Prop := 2 ^ 24 ≤ LL (b - 1) ∧ LL (b - 1) ^ 670000 ≤ b - 1

/-- the data of the binary obstruction with **separate parameters**: `W` bounds the ℓ¹ norm of the
transform of `Sf`, `G` the gcds of the blocks, `K` the heights of their relations, `Θ` is the cut-off.
(F12B's `BinData` is the case `W = G = H`, `K = H^7`, `Θ = H^35`, with `H^401 ≤ m` in place of
`hfine`, `hadd`.) -/
structure BinP (m W G K Θ : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hW2 : 2 ≤ W
  hG1 : 1 ≤ G
  hK1 : 1 ≤ K
  hΘ : 2 ^ 72 * G ^ 2 * K * W ^ 10 ≤ Θ
  hfine : 4 * G ^ 2 * (48 * LL m * (32 * Θ)) ^ 7 ≤ m
  hadd : 2 ^ 63 * G ^ 4 * Θ ^ 9 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (W : ℝ) * (m + 1)
  hRc : 2 * R.card * Θ ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ G
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ K ∧ τ ≠ 0 ∧ |τ| ≤ K ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h
```

### C.2 `F12C.Scale` (8 statements, 0 with `sorry`)

```lean
/-- variable exponent: the numeral is never unfolded -/
theorem pow_pred (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 10 ^ e ≤ b - 1
  -- proved (2 lines)

/-- `(j + 1)·670000 < 2^j` for `j ≥ 24` -/
theorem dyadic_aux24 (j : ℕ) (hj : 24 ≤ j) : (j + 1) * 670000 < 2 ^ j
  -- proved (6 lines)

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 2^24`, `K = 670000` -/
theorem dyadic_pow24 {x : ℕ} (hx : 2 ^ 24 ≤ x) : x ^ 670000 ≤ 2 ^ (x - 1)
  -- proved (9 lines)

/-- **the scale**, for a variable exponent `e ≥ 5592406` (`3e ≥ 2^24`) -/
theorem large_of_pow (e : ℕ) (he : 5592406 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Large b
  -- proved (7 lines)

/-- **the numeral enters here**, by instantiation only -/
theorem large_of_numeral {b : ℕ} (hb : 10 ^ 8000000 + 1 ≤ b) : Large b
  -- proved (1 lines)

/-- powers of the scale up to `670000` are below `m` -/
theorem Large.pow_le {b : ℕ} (h : Large b) {k : ℕ} (hk : k ≤ 670000) : LL (b - 1) ^ k ≤ b - 1
  -- proved (2 lines)

/-- a numerical factor below `(2^24)^t` is absorbed by `t` powers of the scale -/
theorem Large.absorb {b : ℕ} (h : Large b) {c t : ℕ} (hc : c ≤ (2 ^ 24) ^ t) (k : ℕ) :
    c * LL (b - 1) ^ k ≤ LL (b - 1) ^ (k + t)
  -- proved (4 lines)

theorem Large.base_large {b : ℕ} (h : Large b) : 10 ^ 36 ≤ b
  -- proved (4 lines)
```

### C.3 `F12C.Freq` (5 statements, 4 with `sorry`)

```lean
/-- Steps 0–4 of BLUEPRINT-F12B §5.5: one bin of small order carries at least half of the sum. -/
theorem freq_bin {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A₁ : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A₁ * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j : ℤ, j ∈ sres (m ^ 3) ∧ |j| ≤ (A₁ : ℤ) ^ 3 ∧
      (∃ d : ℕ, 1 ≤ d ∧ d < A₁ ^ 2 ∧ (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X) ∧
      ‖qsum (m + 1) X U α β k₁ N h‖
        ≤ 2 * (‖binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))‖
            * ‖∑ i ∈ range N,
                ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖)
  -- sorry

/-- the lift of a bad bin with its denominator exposed: `r = gcd(X, m)·d` -/
theorem fq_lift_exact {m : ℕ} (hm : 2 ≤ m) {X h j : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    {d : ℕ} (hd1 : 1 ≤ d) (hdv : (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X) :
    ∃ p : ℤ, p ≠ 0 ∧ ((Int.gcd X m * d : ℕ) : ℤ) * (h + j * ((m : ℤ) + 1)) = p * m
  -- sorry

/-- the signed residue of `2 p X` is not zero when `2·G·|p| < m` -/
theorem fq_residue {m : ℕ} (hm : 2 ≤ m) {X p : ℤ} {G P : ℕ} (hG : Int.gcd X m ≤ G) (hp0 : p ≠ 0)
    (hp : |p| ≤ P) (hsmall : 2 * G * P < m) :
    ∃ e₀ : ℤ, e₀ ≠ 0 ∧ 2 * |e₀| ≤ m ∧ (m : ℤ) ∣ 2 * p * X - e₀
  -- sorry

/-- **Frequency lemma with log-free outputs.**  Hypothesis `b ≤ A·|E(h)|`; the logarithm is only in
`A₁ ≥ 48·Λ·A` of the size condition.  Outputs `r ≤ 16GA²`, `|p| ≤ 16GA³`, `|e₀| ≤ 32GA³`. -/
theorem freq_lf {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A A₁ : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hA₁ : 48 * LL m * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : ((m : ℝ) + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, 1 ≤ r ∧ r ≤ 16 * G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * A ^ 3 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ 32 * G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        160 * K * G * A ^ 3 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1)
  -- sorry

/-- **Forcing a relation**, log-free: proved from `F12B.forcing` and `freq_lf`. -/
theorem force_lf {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A A₁ : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hA₁ : 48 * LL m * A ≤ A₁)
    (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m) (hpos : 0 < NB * N)
    (hforce : ((m : ℝ) + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * G * A ^ 3 ∧ τ ≠ 0 ∧ |τ| ≤ 32 * G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ
  -- proved (57 lines)
```

### C.4 `F12C.Binary` (7 statements, 6 with `sorry`)

```lean
/-- a mode above the cut-off is carried by one block -/
theorem block_of_mode_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖
  -- sorry

/-- the fine lift: `freq_lf` with `A = 32Θ` -/
theorem lift_fine_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (32 * Θ) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (32 * Θ) ^ 3 ∧
      Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (r : ℝ) ^ 2 * (m + 1)
  -- sorry

/-- the coarse lift: `freq_lf` with `A = 1024W` -/
theorem lift_coarse_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (1024 * W) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (1024 * W) ^ 3 ∧
      Lumen.Lift.Rep m h p r
  -- sorry

/-- the lifts of all significant modes, with exact additivity and a lower bound at `h₀` -/
theorem lifts_exist_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2 * |((z h₀ : ℚ) : ℝ)|
  -- sorry

/-- the smoothed indicator: bounded by `W`, and idempotent up to `(W+2)²·W/Θ` in mean square -/
theorem smooth_idem_p {b : ℕ} (hb : 0 < b) (W Θ : ℕ) (hW2 : 2 ≤ W) (hΘ : 1 ≤ Θ) (Sf : Finset ℕ)
    (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (W : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (Θ : ℝ) * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ W) ∧
      (Θ : ℝ) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ ((W : ℝ) + 2) ^ 2 * W
  -- sorry

/-- the scalar contradiction of the chain rule, with two real parameters (proved) -/
theorem scalar_obstruction {a g p e : ℂ} {Rc Bm : ℝ} (hRc : 0 < Rc) (hBm : 0 < Bm)
    (identity : a * g = 6 * e) (ha : 1 ≤ Rc * ‖a‖) (hp : 1 ≤ Bm * ‖p‖)
    (hg : 2 * Bm * ‖p - g‖ ≤ 1) (he : 12 * Rc * Bm * ‖e‖ < 1) : False
  -- proved (17 lines)

/-- **the binary obstruction** with separate parameters -/
theorem binary_obstruction_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) : False
  -- sorry
```

### C.5 `F12C.Decomp` (1 statements, 1 with `sorry`)

```lean
/-- a square block without zero phase forces a relation on a cube block of small gcd
(the proof of `F12B.block_relation` with `force_lf` in place of `force_relation`) -/
theorem block_relation_lf {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A A₁ : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hA₁ : 48 * LL (b - 1) * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * G * A ^ 3 ∧ τ ≠ 0 ∧ |τ| ≤ 32 * G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ
  -- sorry
```

### C.6 `F12C.Short` (4 statements, 4 with `sorry`)

```lean
theorem sh_rel_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x ℓ ε₂ ε₃ : ℕ)
    (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : Int.gcd (X2 u v a c ε₂) ((b - 1 : ℕ) : ℤ) ≤ 11)
    (hX3 : X3 u v a c ε₃ = (x : ℤ) ^ 3) (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hℓ : b ≤ 10 * ℓ)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ
  -- sorry

/-- the relation of the longer digit (it does not use the hypothesis on `w`) -/
theorem short_relation_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ)
  -- sorry

theorem sh_bin_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x w ℓ e₁ e₂ e₃ ε₂ : ℕ)
    (hw : w * (16 * LL (b - 1) ^ 36) ≤ b - 1) (hℓ : b ≤ 10 * ℓ)
    (he₁ : e₁ ∈ jvals (je3 u v)) (he₂ : e₂ ∈ jvals (je3 u v)) (he₃ : e₃ ∈ jvals (je3 u v))
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) (hε₂ : ε₂ ∈ jvals (je2 u v))
    (hX₁ : X3 u v a c e₁ = (x : ℤ) ^ 3) (hX₂ : X3 u v a c e₂ = -(2 * (x : ℤ) ^ 3))
    (hX₃ : X3 u v a c e₃ = (x : ℤ) ^ 3)
    (hcov : 3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₁).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₂).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6 * w + 14)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hrel : ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ) : False
  -- sorry

/-- **the short case** -/
theorem short_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * (16 * LL (b - 1) ^ 36) ≤ b - 1) : False
  -- sorry
```

### C.7 `F12C.Long` (10 statements, 10 with `sorry`)

```lean
theorem lg_w_large_c {b u v : ℕ} (hB : Large b)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    LL (b - 1) < min u v ∧ 2 ^ 24 ≤ LL (b - 1)
  -- sorry

theorem long_gcd_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2
  -- sorry

theorem lg_anchor_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ ε₂ ∈ jvals (je2 u v), ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ ∧
      b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
  -- sorry

/-- forcing on a cube block of length at least `w - 6`, with `A = 40960·Λ^38` -/
theorem lg_force_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36))
    (ε₂ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (h20 : b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card)
    (ε₃ : ℕ) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (h3 : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6)
    (G : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G)
    (hbig : 4 * G ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7 ≤ b - 1) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧ τ ≠ 0 ∧
      |τ| ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ
  -- sorry

theorem long_ends_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ LL (b - 1) ^ 378 ∧ U ≠ 0 ∧ |U| ≤ LL (b - 1) ^ 378 ∧
      V ≠ 0 ∧ |V| ≤ LL (b - 1) ^ 378 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V
  -- sorry

theorem lg_mix_c {t U V : ℤ} (ht : 2 ^ 24 ≤ t) (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) :
    |V ^ 2 * (27 * U - 8 * V)| ≤ 35 * t ^ 1134
  -- sorry

theorem lg_ledger_c {t q r K U V : ℤ} (ht : 2 ^ 24 ≤ t) (hq1 : 1 ≤ q) (hq : q ≤ t ^ 378)
    (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) (hV0 : V ≠ 0) (hr1 : 1 ≤ r)
    (hr : r ≤ t ^ 1251) (hK : |K| ≤ t ^ 1251) :
    (3 * q * r) ^ 2 * V ≠ 0 ∧ |(3 * q * r) ^ 2 * V| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * U| ≤ 9 * t ^ 3636 ∧ |q * (q * K + 2 * r * V) ^ 2| ≤ 9 * t ^ 3636 ∧
    |3 * q * r * V * (q * K + 2 * r * V)| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * V| ≤ 9 * t ^ 3636
  -- sorry

theorem long_common_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₀| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₁| ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₂| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₃| ≤ 9 * LL (b - 1) ^ 3636 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃
  -- sorry

theorem lg_inQS_c {b : ℕ} (hB : Large b) {D x : ℤ} (hD1 : 1 ≤ D)
    (hD : D ≤ 9 * (LL (b - 1) : ℤ) ^ 3636)
    (hg : Int.gcd x ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72) :
    ¬ ((b - 1 : ℕ) : ℤ) ∣ D * x
  -- sorry

/-- **the long case** -/
theorem long_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) : False
  -- sorry
```

### C.8 `F12C.Main` (4 statements, 0 with `sorry`)

```lean
/-- **Theorem T′**: no number with the value and the length of a two-run number has `b` pairwise
different digits in its square and cube together, for a base that is `Large`. -/
theorem core_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False
  -- proved (3 lines)

/-- conjecture 12 for every base `b ≥ 10^e + 1`, for **every exponent `e ≥ 5592406`** -/
theorem conj12_ge (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
  -- proved (4 lines)

/-- **Conjecture 12 for every base `b ≥ 10^8000000 + 1`** (the target T1). -/
theorem conj12_large' : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
  -- proved (1 lines)

/-- the same in the literal shape of `Niceness.conj12`, with the extra hypothesis on `b` -/
theorem conj12_above' : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
  -- proved (2 lines)
```
