# BLUEPRINT-F12C: conjecture 12 for every base b ≥ 10^8,000,000 + 1, in Lean (package `conj12c`, library `F12C`)

Written 2026-12-15 02:50–03:50 UTC by one designer, alone. Model and parent: `F12B/BLUEPRINT-F12B.md` (cited as
"B §n") and the finished, audited package `F12B/conj12b` (library `F12B`). Source of the lower threshold: the
contribution `c12-density` of the contributor **Lumen** ("NEW"), read with the three reports
`contrib-checks/pr12/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`. Checks behind this file: `F12C/ledger_check.py`
(output `F12C/ledger_check.out`: 14 groups, 244,352 checks, 0 failures; cited as [c X name]) and the scratch Lake
package `eventeo:~/research/leanc/scratch-12c/` (copy: `F12C/scratch-12c-snapshot/`, logs `logs/b01`–`b03`).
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

**Size: about 2,300 proved lines in 8 new modules** (statements now: 585 lines; 39 statements, 14 proved in the
skeleton, 25 with `sorry`), of which about two thirds are adaptations of finished F12B proofs. **Four proving
legs + one contingency** (§9), two at a time: two rounds, then the audit. About 4,600 lines of F12B (15 of its 19
modules in full, parts of the other four) are reused by `import`, unchanged and already audited.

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
size hypotheses need m ≥ 4·96⁷), and the fifteen statements with `NiceDig` among their hypotheses. They are
type-checked, derived on paper below from tested statements, and three compositions are proved in Lean:
`force_lf` (from `F12B.forcing` and `freq_lf`), `core_c` and `conj12_ge` (from the two cases and the bridge),
besides all of `Scale`.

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
2|p|·m·b ≤ 2A·m·|c|·2|p|·m... precisely b·2|p|m ≤ 2Am·(|c|·2|p|m) ≤ 2Am·r·b, i.e. **|p| ≤ A·r ≤ 16GA³**.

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
  (ii) |e|² ≤ ‖D‖²‖P − P²‖² ≤ 16KW·(W + 2)²W/Θ, and (12·R_c·32W)²·16KW·(W + 2)²W ≤ 9·2⁶⁸·G²K·W¹⁰·(1 + 2/W)²/4
  < 2⁷²G²KW¹⁰ ≤ Θ for W ≥ 2. Both from `hΘ`. ∎

[c B: the identities 4PR³ = 2⁶³G⁴Θ⁹, R_c = 2²⁴GW², the uniqueness and alignment sizes, and (i), (ii) for 4,000
random (W, G, K) with Θ at its minimum, exact; the scalar step 20,000; smoothing and `big_mode` on b ≤ 60:
largest ratios 0.52 (‖P − f‖²·Θ/W), 0.011, 0.31.]

Against B §5.6–5.7: same proof; H³⁵ → Θ, 32H → 32W, H⁷ (relations) → K, A = H³⁶ → 32Θ, A = H³ → 1024W,
8H⁴⁰⁰ < b → 2⁶³G⁴Θ⁹ ≤ m, `obstruction` → `scalar_obstruction`. Against NEW §4: ℓ¹ in place of ℓ^(p*), f² = f
exactly, 16 blocks.
