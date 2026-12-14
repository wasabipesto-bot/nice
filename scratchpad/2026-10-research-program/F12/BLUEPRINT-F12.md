# BLUEPRINT-F12: conjecture 12 for prime b − 1, b ≥ 2²⁴, in Lean (package `conj12p`, library `F12`)

Written 2026-12-14 06:56–08:32 UTC by one designer, alone. The mathematics is `PUSH24/XII7/PROOF.md` §§1–3 ("XII7"),
`PUSH24/XII5/PROOF.md` §§1–4 ("XII5"), `PUSH24/XII2/PROOF.md` §0, Lemma N ("XII2") and `DAN12/C12/SKETCH.md`
("C12"), each read with its check. Checks behind this file: `F12/blueprint_check.py` (output
`F12/blueprint_check.out`, cited as [c X name], X the section letter) and the scratch Lake package
`eventeo:~/research/leanc/scratch-12/` (library `F12`; sources and logs copied to `F12/scratch-12-snapshot/`).
**Every Lean statement of this file compiles there** (Lean 4 v4.36.0, Mathlib v4.36.0; full build `logs/b07.log`,
exit 0, 82 `sorry` warnings; `logs/check-02.log`), **and every one was tested on exact integers or in floating
point before it went in** (0 failures in 29 groups of tests). Difficulty marks: ★ routine, ★★ needs care, ★★★ long
or risky. Designer's notes: `F12/BLUEPRINT-F12-NOTES.md`.

Notation: b the base, **m = b − 1**, n = [a]^u[c]^v the number whose `Nat.digits` are v copies of c followed by u
copies of a (so a is the leading digit), L = u + v, e(t) = exp(2πit) (`WeylTop.ee`), ‖t‖ the distance to ℤ
(`WeylTop.distInt`), dig(N, i) = ⌊N/bⁱ⌋ mod b (`Niceness.dig`), len(N) the number of digits (`Niceness.len`).

## 0. Verdict

**The bridge holds.** The written Theorem P (analytic part), restated in terms of his `Nat.digits` and `Nice`,
implies

```lean
theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

with **B = 2²⁴ = 16,777,216**. The proof of this statement from the lemmas of the other modules is already written
and compiles (`F12/Main.lean`, 76 lines; `#print axioms` shows `sorryAx` only through those lemmas), and so are the
compositions `core` (the analytic theorem from the certificate and the numerical lemmas), `core_hi`, `core_lo`.
So the interfaces between the modules are checked by Lean, not only by reading.

**No kill criterion is met.**

- *Nothing in the written proofs was found false when stated formally.* Every lemma of XII5 §§1–4 and XII7 §§1–3
  that the formal route uses was restated and tested (digit forms on 457,186 instances; the reduction to the two
  ends on 1,359,562 digits of real two-run numbers, including bases of the size of the theorem; the certificate
  step by step on 138 real collision-free windows; the constants in rational arithmetic). Seven observations, none
  a defect, are in §0.2.
- *The minorant step* needs no Poisson summation and no Fourier transform on ℝ: the periodised minorant is
  replaced by an explicit cosine polynomial with a two-line closed form (§5.1). About 350 lines, half a leg.
- *The Gauss-sum step* needs no complete Gauss sum and nothing from Mathlib's `gaussSum`: the Fejér-weighted
  incomplete sum is bounded by Cauchy–Schwarz and one orthogonality relation (§5.2). About 150 lines.

**Size: about 4,050 lines in ten modules** (statements now 858 lines; 89 statements, 82 with `sorry`, 7 proved),
**six proving legs** of 420–680 lines after the skeleton (which exists: the scratch package), two at a time: three
rounds, then the audit. First stand-alone deliverables: the certificate `cert` (XII7 Corollary P1 in Lean) and the
digit bridge.

### 0.1 Why B = 2²⁴ and not 14,287,923

The written threshold B_P = 14,287,922 is the exact solution of three transcendental conditions, the binding one
with margin 1.5·10⁻⁸ (XII7 CHECK §4.2). The design replaces every transcendental constant by a rational one
(§3) and spends the room between 14.29·10⁶ and 2²⁴ on that: at b = 2²⁴ the certificate constant is 0.6094 and the
two quantities it must exceed are 0.5728 (kernel at τ = ±8) and 0.5795 (half-samples); the design proves
0.606 > 0.6 and 0.606 > 0.77² = 0.5929. The smallest margins of the numerical estimates are 0.5 % (T·sin(8π/m) ≥ 1.25,
true 1.2566) and 0.6 % (4b√m/T² ≤ 0.393, true 0.39063) (§5.7). With
re-chosen rational constants B could be lowered to about 15.2·10⁶ (margins ≈ 0.01); to 14,287,923 only with the
written proof's exact constants, which would cost about one more leg (√2, a monotonicity proof for the sinc kernel,
interval arithmetic to 10⁻⁸). **Cost of the choice outside Lean:** the exact computation of XII7 §4 must be
extended from m < 14,287,922 to every prime m ≤ 2²⁴ − 2 (150,299 more primes; the existing run has 458,509).

### 0.2 Observations on the written proofs (no defect)

1. **XII5 Lemma 3 / XII7 (2) use Poisson summation for f(z) = sinc²(2z)/(1 − 4z²)**, which is not a Schwartz
   function (it is continuous, O(z⁻⁴), with compactly supported continuous transform, so the summation formula
   is valid; the text does not say why). The formal route does not need it (§5.1); the periodised function is
   also given in closed form there and its sign is re-proved without Poisson [c D].
2. **The low cube digits of the b-adic −x³/m³ are ⌊b{F(−i−1)/m}⌋ for every i ≥ 0** (XII2 Lemma N, by an exact
   periodicity argument). The formal bridge proves this for i ≥ 3 only, by the same approximation lemma as the
   other three cases; the control run confirms the written statement for i = 0, 1, 2 as well (0 mismatches in
   392,180) [c C].
3. **The leading zeros z₂, z₃ and the convention K ≥ 7** (C12, XII2 §0, XII5 Lemma 2) are not needed: the high
   windows start at the second square digit and the third cube digit after the point, which are digits of n², n³
   whatever z₂ ≤ 1, z₃ ≤ 2 are.
4. **XII5 Lemma 4 (median split) needs neither distinct values nor |I| = |J| = ⌈T/2⌉**: |I|, |J| ≥ T/2 suffices,
   and the mass bound follows from 2xy ≤ x² + y² instead of Cauchy–Schwarz (§5.4, §5.6).
5. **XII7 Lemma Z** is used only through "s ≡ 1 (mod m)"; the cube root t₀ is not needed (§5.8).
6. **XII7 Lemma X** (digits 1 and m − 1) reduces, at the high end, to two evaluations of the general digit
   formulas (`sqHi b 1 1 = cubeDig b 1 2 = 1`, `sqHi b (m−1) 4 = cubeDig b (m−1) 2 = 2`), and at the low end to
   n² ≡ n³ (mod b) for c ∈ {0, 1} and n² ≡ 4b + 4 (mod b²) for c = m − 1 (§4.6).
7. **The hypothesis a ≠ c is never used**: the formal proof covers repdigits of at least two digits as well (it
   is kept because the target statement has it).

## 1. The final statements (compiled)

```lean
-- Main (proved from the lemmas below)
theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
-- Endgame: the analytic theorem T, in its two instances (proved from `core`)
theorem core_hi {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ p k : ℕ, 1 ≤ p ∧ p < 2 * TT b ∧ 2 ≤ k ∧ k ≤ 2 * TT b ∧ sqHi b x p = cubeDig b x k
theorem core_lo {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ i i' : ℕ, 2 ≤ i ∧ i ≤ 2 * TT b ∧ 3 ≤ i' ∧ i' ≤ 2 * TT b + 1 ∧
      sqLo b x i = cubeDig b x (-(i' : ℤ) - 1)
-- Endgame: the core theorem (proved from `cert_kappa`, `dirichlet_big`, `half_ap_bound`, `endgame_arith`, …)
theorem core {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b)
    (A : ℤ) (l₀ : ℕ) (y : ℕ → ℕ) (k₀ : ℤ)
    (hy : ∀ p, 1 ≤ p → p < 2 * TT b → y p < b ∧
      (b : ℤ) ∣ (y p : ℤ) - (A + (((l₀ + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ))) :
    ∃ p k' k'', 1 ≤ p ∧ p < 2 * TT b ∧ k' < TT b ∧ k'' < TT b ∧ cubeDig b x (k₀ + k' - k'') = y p
-- Cert: XII7 Corollary P1 before division (`sorry`)
theorem cert {b x T : ℕ} (hb : 4 ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (hT : T ≤ b - 1)
    (I J : Finset ℕ) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j)) (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < T, ∀ k'' < T, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    (I.card * J.card * (T : ℝ) ^ 2) / (2 * b)
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ) * ((I.card : ℝ) + J.card) / 2
        + 2 * (((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)) * ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖
            * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
            * ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
        + 2 * ct b (2 * b - 2) * (I.card * J.card * (T : ℝ) ^ 2)
```

Definitions (`F12/Defs.lean`; nothing is defined in namespace `Niceness`):

```lean
def BB : ℕ := 16777216
def TT (b : ℕ) : ℕ := (b - 50) / 20
def sqHi (b x k : ℕ) : ℕ := b * ((x ^ 2 * (1 + k * (b - 1))) % (b - 1) ^ 2) / (b - 1) ^ 2
def sqLo (b x i : ℕ) : ℕ := b * ((x ^ 2 * (i * (b - 1) + (b - 2))) % (b - 1) ^ 2) / (b - 1) ^ 2
def cubeNum (m x : ℕ) (k : ℤ) : ℤ := (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * (k * (k - 1) / 2) + m * k + 1)
def cubeDig (b x : ℕ) (k : ℤ) : ℕ := b * (cubeNum (b - 1) x k % (((b - 1 : ℕ) : ℤ)) ^ 3).toNat / (b - 1) ^ 3
noncomputable def phase (m x : ℕ) (k : ℤ) : ℝ := (cubeNum m x k : ℝ) / (m : ℝ) ^ 3
noncomputable def ct (b h : ℕ) : ℝ :=
  (((2 * b : ℝ) - h) + Real.sin (Real.pi * h / b) / Real.sin (Real.pi / b)) / (4 * (b : ℝ) ^ 2)
noncomputable def Psi (b : ℕ) (θ : ℝ) : ℝ :=
  ct b 0 + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h * Real.cos (2 * Real.pi * h * θ)
```

## 2. How the formal proof is shaped (the representation decisions)

1. **Digits are natural-number formulas, phases are real numbers.** `sqHi b x k` is digit k + 1 after the point of
   (x/m)², `sqLo b x i` digit i of the b-adic x²/m², `cubeDig b x k` = ⌊b·{φ(k)}⌋ with the phase
   φ(k) = x³(m²·C(k, 2) + mk + 1)/m³ (XII2 Lemma N: k ≥ 0 is digit k + 1 after the point of (x/m)³, k = −i − 1
   is digit i of the b-adic −x³/m³). One function for both ends of the cube; the low end is negative k ∈ ℤ.
2. **One digit lemma for the four cases** (`dig_of_approx`, §4.1): if |Q·N − Z·b^{i+1}| < bⁱ and Q ∤ bZ then
   dig(N, i) = ⌊b·(Z mod Q)/Q⌋. High ends: Z = a²bᵏ, a³bᵏ. Low ends: Z = (m²n² − c²)/b^{i+1},
   (m³n³ + c³)/b^{i+1}. No b-adic numbers, no periodic expansions, no leading zeros.
3. **Niceness is used only as: len(n²) + len(n³) = b, and the word has no repeated letter** (`nice_len`,
   `nice_cross`, `nice_sq_inj`, `nice_cu_inj`). The length L of n is used only through b ≤ 5L, never as ⌈b/5⌉.
4. **The window half-length is T = ⌊(b − 50)/20⌋** (`TT`), the same for both ends: 20T + 50 ≤ b ≤ 20T + 69, so
   2T + 5 ≤ max(u, v) whenever b ≤ 5(u + v). Square window: positions p = T + i − j ∈ [1, 2T − 1] (i, j < T);
   cube window: k = k₀ + k′ − k″ (k′, k″ < T) with k₀ = T + 1 (high: k ∈ [2, 2T]) or k₀ = −T − 3 (low:
   k ∈ [−2T − 2, −4], positions 3 … 2T + 1). The Fejér weight of the written proof is the double sum over
   (k′, k″); no weight function is defined.
5. **All Fourier analysis is finite.** The minorant is the cosine polynomial `Psi b` with coefficients `ct b h`,
   0 ≤ h ≤ 2b − 2 = 2m; sums run over natural h ≥ 1 with a factor 2 (no negative frequencies, no sums over ℤ).
   Exponential sums are finite sums of `ee`; moduli are `‖·‖`; nothing is normalised (sums, not means), so no
   division by |I|, |J|, T² appears before the last step.
6. **The square digits enter through one abstract hypothesis**: y_p < b and y_p ≡ A + ((l₀ + p·s) mod m) (mod b),
   s = x² mod m. High end: A = −s, l₀ = q + s. Low end (y_p = `sqLo b x (p+1)`): A = s + 1, l₀ = s + m − 1 − q
   (x² = qm + s). `core` is stated for any such y and any k₀, and proves a common digit.
7. **Small residues are stated without centred residues**: "∃ τ, |τ| ≤ 7 ∧ m ∣ X − τ", "∀ r, |r| ≤ 250 → ¬ m ∣ hs − r".
8. **Numerical lemmas are stated for every b ≥ 2²⁴ with fixed rational constants** (0.393, 0.606, 0.6, 0.77) and
   proved by monotone chains from m ≥ 2²⁴ − 1 ≥ 4095², 3.1415 < π < 3.1416, sin x > x − x³/6, `Real.cos_bound`;
   no evaluation of a transcendental function, no `norm_num` extension, no interval tactic (§5.7; the four
   patterns compile in `F12/Probe2.lean`).

## 3. Constants: the written proofs against the design

| object | written (XII5, XII7) | here | why |
|---|---|---|---|
| threshold | m ≥ B_P = 14,287,922 | **b ≥ 2²⁴** (m ≥ 16,777,215) | §0.1 |
| end length | E = ⌈m/10⌉, T = ⌊(E − 5)/2⌋ ≥ (m/10 − 6)/2 | T = ⌊(b − 50)/20⌋, (b − 69)/20 ≤ T ≤ (b − 50)/20 | one formula, 2T + 5 ≤ b/10 |
| windows | squares 2T − 1 positions from z₂ + 1 or 2; cubes from z₃ + 1 or 0 | squares: digits 2 … 2T (both ends); cubes: digits 3 … 2T + 1 (both ends) | obs. 2, 3 |
| minorant | f = sinc²(2z)/(1 − 4z²), F = f̂, Poisson | `Psi b`, coefficients ((2b − h) + sin(πh/b)/sin(π/b))/(4b²) | §5.1 (D-2) |
| resonant coefficient | 2F(1 − 1/b) ≤ (1 + 2/b)/2 | exactly (b + 2)/(4b²), i.e. (1 + 2/b)/2 after scaling | §5.1 |
| top frequencies | ±2m: ≤ π²/(3b³); ±(2m + 1): ≤ π²/(24b³) | 2m: `ct b (2b−2)` ≤ 3/b⁴; 2m + 1: coefficient 0 | §5.1 |
| Gauss bound | \|U(h)\| ≤ √r/T through XII5 Lemma 7 (expansion, \|c_t\| = r^{−1/2}) | \|Σ_{k′,k″}\| ≤ T√m directly | §5.2 (D-3) |
| half-samples | \|I\| = \|J\| = ⌈T/2⌉, distinct a_i | \|I\|, \|J\| ≥ T/2 | §5.4 (D-4) |
| mass | Σ F\|V\| ≤ b/n₂ (Cauchy–Schwarz) | Σ_{h≥1} c_h\|P\|\|Q\| ≤ (\|I\| + \|J\|)/4 (2xy ≤ x² + y²) | §5.6 |
| κ | [1 − (√m/T)(4b/T − 1) − 3π²/(2b³)]/(1 + 2/b); 0.58200 at B_P | 0.606 (true value at 2²⁴: 0.60937) | §5.7 |
| ρ·mass | (√m/T)(4b/T − 1) | 4b√m/T² ≤ 0.393 (true 0.39063) | §5.7 |
| Lemma H | β = 1/√2: (√2/4)T + ½\|S₁\| + (√2/8)\|S₂\| | β = 7/10: (99/280)T + ½\|S₁\| + (5/28)\|S₂\| | §5.5 (D-5), no √2 |
| τ | \|τ\| ≤ 7 from D_t(8/m) < κ, Lemma D (a)–(c) | \|τ\| ≤ 7 from kernel² ≤ 0.6T² for every residue \|τ\| ≥ 8 | §5.7 |
| Λ | Λ*(m) = (m − 392)^{1/3}·t/m (12.13 at B_P) | residues of s and 2s: \|σ\| ≤ 250 or half-sample ≤ 0.77 | §5.7 |
| Lemma Z | \|σ\|³ + h³τ² < m ⇒ τ = t₀³, x ≡ t₀ | 250³ + 8·49 = 15,625,392 < m ⇒ s ≡ 1 | §5.8 |
| digits ±1 | Lemma X (four polynomial identities, K = 7) | two evaluations each of `sqHi`, `cubeDig`; n mod b, n mod b² | §4.6 |
| a = m | K(m) = 2: two leading digits of n² | leading digits of n² and of n³ are both m (u ≥ 2) | §4.6 |

## 4. The bridge, on paper, in full (D-1)

Throughout b ≥ 3, m = b − 1 ≥ 2, gcd(b, m) = 1. No primality in this section. The hypothesis of the theorem is
`Nat.digits b n = List.replicate v c ++ List.replicate u a` with u, v ≥ 1, a ≠ 0, a, c < b: the digit of n at
position i is c for i < v and a for v ≤ i < L := u + v; n has exactly L digits.

### 4.1 The digit of a number close to a rational multiple of a power of b (`dig_of_approx`)

**Lemma.** Let b ≥ 2, Q ≥ 1, N, i, Z ∈ ℕ with Q ∤ bZ and |Q·N − Z·b^{i+1}| < bⁱ. Then
dig(N, i) = ⌊b·(Z mod Q)/Q⌋.

*Proof.* Write bZ = Qg + r with 0 ≤ r < Q; r ≥ 1 because Q ∤ bZ. Then Q·g·bⁱ = Z·b^{i+1} − r·bⁱ. From
Z·b^{i+1} < QN + bⁱ: Q·g·bⁱ < QN + bⁱ − r·bⁱ ≤ QN, so g·bⁱ ≤ N. From QN < Z·b^{i+1} + bⁱ = Q·g·bⁱ + (r + 1)bⁱ
≤ Q(g + 1)bⁱ: N < (g + 1)bⁱ. Hence ⌊N/bⁱ⌋ = g = ⌊bZ/Q⌋. With Z = Qz + Z′, Z′ = Z mod Q:
⌊bZ/Q⌋ = bz + ⌊bZ′/Q⌋ and ⌊bZ′/Q⌋ < b, so g mod b = ⌊bZ′/Q⌋. ∎
[c A `dig_of_approx`: 332,393 instances; without "Q ∤ bZ" it fails in 7,171 of 15,357.]

### 4.2 The value of a two-run number (`tworun_val`, `tworun_bounds`, `tworun_mod`, `tworun_mod_sq`)

With R_s = (bˢ − 1)/m = 1 + b + … + b^{s−1}: n = c·R_v + a·b^v·R_u, so

  **m·n = a·b^L − D, D := (a − c)·b^v + c ∈ ℤ.** (4.1)

(i) |D| ≤ m·b^v: D = a·b^v − c(b^v − 1) with 0 ≤ a, c ≤ m, so −m·b^v ≤ −c(b^v − 1) ≤ D ≤ a·b^v ≤ m·b^v.
(ii) m·n + c = b^v·E with E := a·b^u − a + c ∈ ℕ (E = a(b^u − 1) + c ≥ 0).
(iii) b^{L−1} ≤ n < b^L (n has L digits); 0 ≤ m·n < m·b^L.
(iv) n ≡ c (mod b) for v ≥ 1; n ≡ c(b + 1) (mod b²) for v ≥ 2, and c(b + 1) < b².
[c A: 34,356 two-run numbers including a = c, c = 0, v = 0.]

### 4.3 Powers of b modulo m² and m³ (`pow_b_mod_sq`, `pow_b_mod_cube`, `inv_pow_sq`, `inv_pow_cube`)

b = 1 + m. By induction on k: bᵏ ≡ 1 + km (mod m²) and bᵏ ≡ 1 + km + C(k, 2)m² (mod m³) (multiply by 1 + m:
C(k, 2) + k = C(k + 1, 2)). Hence
(km − 1)·bᵏ ≡ (km − 1)(km + 1) ≡ −1 (mod m²), and
(m²·C(k + 1, 2) − km + 1)·bᵏ ≡ 1 + m²(C(k + 1, 2) + C(k, 2) − k²) = 1 (mod m³), since C(k + 1, 2) + C(k, 2) = k².
Note m²·C(k + 1, 2) − km + 1 = m²·C(−k, 2) + m·(−k) + 1 (C(−k, 2) = (−k)(−k − 1)/2). [c A: m < 60, k < 80.]

### 4.4 The four digit lemmas (`sq_hi`, `cu_hi`, `sq_lo`, `cu_lo`; C12 "the reduction"; XII2 Lemma N(i); XII5 Lemma 1)

**High square.** Let 1 ≤ a ≤ m − 1 and k + 4 ≤ u. Then **dig(n², 2L − 1 − k) = `sqHi b a k`.**
*Proof.* Apply 4.1 with Q = m², N = n², i = 2L − 1 − k, Z = a²bᵏ, so Z·b^{i+1} = a²b^{2L}. By (4.1)
Q·N − Z·b^{i+1} = (mn)² − (ab^L)² = −D·(mn + ab^L), and by 4.2 (i), (iii): |·| ≤ m·b^v·2m·b^L = 2m²·b^{L+v}. Now
bⁱ = b^{L+v}·b^{u−1−k} ≥ b^{L+v}·b³ and b³ = (m + 1)³ > 2m². So |QN − Z·b^{i+1}| < bⁱ. Q ∤ bZ = a²b^{k+1}: b is a
unit modulo m², so m² | a²b^{k+1} would give m² | a², m | a, impossible for 1 ≤ a ≤ m − 1. So
dig(n², i) = ⌊b·(a²bᵏ mod m²)/m²⌋, and a²bᵏ ≡ a²(1 + km) (mod m²) by 4.3. ∎

**High cube.** Let 1 ≤ a ≤ m − 1 and k + 5 ≤ u. Then **dig(n³, 3L − 1 − k) = `cubeDig b a k`.**
*Proof.* Q = m³, N = n³, i = 3L − 1 − k, Z = a³bᵏ, Z·b^{i+1} = a³b^{3L}.
Q·N − Z·b^{i+1} = (mn)³ − (ab^L)³ = −D·[(mn)² + (mn)(ab^L) + (ab^L)²], |·| ≤ m·b^v·3m²b^{2L} = 3m³·b^{2L+v}, and
bⁱ = b^{2L+v}·b^{u−1−k} ≥ b^{2L+v}·b⁴ with b⁴ = (m + 1)⁴ > 4m³ ≥ 3m³. m³ ∤ a³b^{k+1} as before. And
a³bᵏ ≡ a³(1 + km + C(k, 2)m²) = `cubeNum m a k` (mod m³). ∎

**Low square.** Let 1 ≤ c ≤ m − 1 and 2 ≤ i < v. Then **dig(n², i) = `sqLo b c i`.**
*Proof.* mn ≥ n ≥ c. By 4.2 (ii), m²n² − c² = (mn − c)(mn + c) = (mn − c)·b^v·E, so
Z := (mn − c)·b^{v−i−1}·E ∈ ℕ satisfies Z·b^{i+1} = m²n² − c². With Q = m², N = n²: Q·N − Z·b^{i+1} = c², and
0 ≤ c² < b² ≤ bⁱ. Q ∤ bZ: otherwise m² | b^{i+1}Z = m²n² − c², m² | c², m | c. So dig(n², i) = ⌊b·(Z mod m²)/m²⌋.
Finally Z·b^{i+1} ≡ −c² ≡ c²·((i + 1)m − 1)·b^{i+1} (mod m²) by 4.3, and b^{i+1} is a unit: Z ≡ c²((i + 1)m − 1)
= c²(i·m + (b − 2)) (mod m²). ∎

**Low cube.** Let 1 ≤ c ≤ m − 1 and 3 ≤ i < v. Then **dig(n³, i) = `cubeDig b c (−i − 1)`.**
*Proof.* m³n³ + c³ = (mn + c)·F with F := (mn)² − mn·c + c² ∈ ℕ, so Z := b^{v−i−1}·E·F satisfies
Z·b^{i+1} = m³n³ + c³; Z·b^{i+1} − Q·N = c³ < b³ ≤ bⁱ. m³ ∤ bZ: otherwise m³ | m³n³ + c³, m | c. And
Z·b^{i+1} ≡ c³ ≡ `cubeNum m c (−i−1)`·b^{i+1} (mod m³) by 4.3 (with k = i + 1), so Z ≡ `cubeNum m c (−i−1)`. ∎

[c C: 1,359,562 digits of real two-run numbers, every base 3…20 with every a ≥ 1, c (a = c included), runs up to
8 + 8; 3,000 random bases up to 3,000 with runs up to 40; 180 words at b = 2²⁴, 2²⁴ + 3, 16,777,260. 0 failures.
Control, the ranges are needed: outside them `sq_hi` fails in 332,170 of 741,068, `cu_hi` in 312,315 of 842,014,
`sq_lo` (i = 0, 1) in 156,623 of 279,774; `cu_lo` (i ≤ 2) in 0 of 392,180 (observation 2).]

**Which positions are digits.** By 4.2 (iii), b^{2L−2} ≤ n² < b^{2L} and b^{3L−3} ≤ n³ < b^{3L}:
2L − 1 ≤ len(n²) ≤ 2L, 3L − 2 ≤ len(n³) ≤ 3L (`len_sq_ge`, `len_sq_le`, `len_cu_ge`, `len_cu_le`). So position
2L − 1 − k is a digit of n² for k ≥ 1, position 3L − 1 − k a digit of n³ for k ≥ 2, and the low positions i < v are
digits. No leading-zero count is needed.

### 4.5 The digit forms (`sqHi_form`, `sqLo_form`, `sqHi_ap`, `sqLo_ap`; XII5 Lemma 1 (a), (b))

Let 1 ≤ x ≤ m − 1, x² = qm + s with 1 ≤ s ≤ m − 1 (so q ≤ m − 2).

**High.** x²(1 + km) ≡ s + m(q + ks) (mod m²), so x²(1 + km) mod m² = mN + s with N = (q + ks) mod m (it lies in
[0, m²)). b(mN + s) = m²N + m(N + s) + s, hence `sqHi b x k` = N + [N + s ≥ m] (if N + s ≥ m the remainder
m(N + s) + s lies in [m², 2m²); otherwise it is ≤ m(m − 1) + s < m²). With l := (q + (k + 1)s) mod m = (N + s) mod m:
if N + s ≥ m then sqHi + s = N + 1 + s = l + b; otherwise sqHi + s = l. So
**(`sqHi b x k` + s) mod b = (q + (k + 1)s) mod m**, i.e. sqHi b x p ≡ −s + ((q + s + p·s) mod m) (mod b).

**Low.** x²((i + 1)m − 1) ≡ m((i + 1)s − q) − s = mN + (m − s) (mod m²) with N = ((i + 1)s − q − 1) mod m, and
mN + (m − s) ∈ [0, m²). b(mN + m − s) = m²N + m(N + m − s) + (m − s), hence `sqLo b x i` = N + [N ≥ s] (if N ≥ s the
remainder is in [m², 2m²); if N ≤ s − 1 it is ≤ m(m − 1) + (m − s) < m²). With l := (i·s + (m − 1 − q)) mod m
= (N − s) mod m: if N ≥ s then sqLo = l + s + 1 ≤ m; otherwise sqLo = l + s + 1 − b. So
**`sqLo b x i` = ((i·s + (m − 1 − q)) mod m + s + 1) mod b**, i.e.
sqLo b x (p + 1) ≡ (s + 1) + ((s + m − 1 − q + p·s) mod m) (mod b). ∎
[c B: every b < 90, every x with x² mod m ≠ 0, every position up to 2m + 2: 457,186 instances; 60,000 random
instances at b = 2²⁴, 16,777,260 and random b up to 10¹², positions up to 10¹⁵.]

These are XII5 Lemma 1 (b) and (a) (A = −s, l_j = [q₂ + js]_m; A = s + 1, l_k = [ks − q₂ − 1]_m). The low form is
*defined* by `sqLo` for every i, but it is a digit of n² only for i ≥ 2 (4.4): the carry of XII5 Lemma 1 (a) at
position 1 never enters.

**The cube digit** (`cubeDig_eq_floor`, `phase_not_int`, `phase_eq`). `cubeDig b x k` = ⌊b·{φ(k)}⌋ with
φ(k) = `cubeNum m x k`/m³ (definition, `Int.fract_div_intCast_eq_div_intCast_mod`, `Nat.floor_div_eq_div`). If m is
prime and m ∤ x then b·φ(k) ∉ ℤ: m ∤ b, m ∤ x³, m ∤ m²C(k, 2) + mk + 1. And φ(k) = x³·k(k − 1)/(2m) + x³k/m² + x³/m³
as real numbers. [c B: 30,192 instances.]

### 4.6 The special digits

- **c ∈ {0, 1}, v ≥ 1** (`lo_unit`): n ≡ c (mod b), so n² ≡ c² = c = c³ ≡ n³ (mod b): the unit digits of n² and n³
  are equal.
- **c = m, v ≥ 2** (`lo_top`): n ≡ m(b + 1) = b² − 1 ≡ −1 (mod b²), n³ ≡ −1 (mod b²): digits 0 and 1 of n³ are both m.
- **c = m − 1, v ≥ 2, b ≥ 6** (`lo_top1`): n ≡ (b − 2)(b + 1) ≡ −(b + 2) (mod b²), n² ≡ (b + 2)² ≡ 4b + 4 (mod b²):
  digits 0 and 1 of n² are both 4.
- **a = m, u ≥ 2** (`hi_top`): n ≥ m·b^v·R_u = b^L − b^v ≥ b^L − b^{L−2}. So n² ≥ b^{2L} − 2b^{2L−2} ≥ b^{2L} − b^{2L−1}
  and n³ ≥ b^{3L} − 3b^{3L−2} ≥ b^{3L} − b^{3L−1} (b ≥ 3), while n² < b^{2L}, n³ < b^{3L}: dig(n², 2L − 1) = m =
  dig(n³, 3L − 1). These positions are digits because the digit there is not 0 (`lt_len_of_dig_ne_zero`).
- **a = 1** (`sqHi_one`, `cubeDig_one`, b ≥ 6): `sqHi b 1 1` = ⌊(m + 1)²/m²⌋ = 1 ((m + 1)² < 2m² for m ≥ 3);
  `cubeNum m 1 2` = (m + 1)² < m³ and `cubeDig b 1 2` = ⌊(m + 1)³/m³⌋ = 1 ((m + 1)³ < 2m³ for m ≥ 4).
- **a = m − 1** (`sqHi_top1`, `cubeDig_top1`, b ≥ 6): (m − 1)²(1 + 4m) = m²(4m − 7) + (2m + 1), and
  ⌊(m + 1)(2m + 1)/m²⌋ = 2 (3m + 1 < m² for m ≥ 4); (m − 1)³(m + 1)² = m³(m² − m − 2) + (2m² + m − 1), and
  ⌊(m + 1)(2m² + m − 1)/m³⌋ = ⌊(2m³ + 3m² − 1)/m³⌋ = 2 (m ≥ 4).
[c C: 137,883 instances, b = 2…39 and b = 2²⁴, 2²⁴ + 3, each statement from its stated lower bound on b, the
hypothesis on the digit list checked on the number (u = 0 or v = 0 included where the statement allows it).]

### 4.7 What niceness gives (`nice_len`, `nice_cross`, `nice_sq_inj`, `nice_cu_inj`, `nice_five`)

`Nice b n` unfolds to `(Nat.digits b (n^2) ++ Nat.digits b (n^3)).Perm (List.range b)`. Hence
len(n²) + len(n³) = b (`List.Perm.length_eq`, `List.length_range`), and the word has no repetition
(`List.Perm.nodup_iff`, `List.nodup_range`), so by `List.nodup_append`: the two digit lists are without repetition
and have no common element. For i < len(N): dig(N, i) = `(Nat.digits b N).getD i 0` (`Nat.getD_digits`) =
`(Nat.digits b N)[i]`, a member of the list. So for positions inside the lengths: a digit of n² is not a digit of
n³, two digits of n² at different positions differ, the same for n³. With n < b^L: b = len(n²) + len(n³) ≤ 5L.

### 4.8 T implies `conj12_prime` (this is `F12/Main.lean`, which compiles)

Let b ≥ 2²⁴, m prime, and suppose n = [a]^u[c]^v is nice. T := `TT b`, 20T + 50 ≤ b. b ≤ 5(u + v) (4.7), so
**the longer run has at least 2T + 5 digits** (10·max(u, v) ≥ b ≥ 20T + 50).

*Case u ≤ v (the low run is long: v ≥ 2T + 5).*
- c ≤ 1: the unit digits of n² and n³ are equal (4.6), against 4.7.
- c = m: digits 0 and 1 of n³ are equal. c = m − 1: digits 0 and 1 of n² are equal. Against 4.7.
- otherwise 2 ≤ c ≤ m − 2: `core_lo` gives 2 ≤ i ≤ 2T and 3 ≤ i′ ≤ 2T + 1 with `sqLo b c i` =
  `cubeDig b c (−i′−1)`. Since i, i′ < v, 4.4 gives dig(n², i) = dig(n³, i′), against 4.7.

*Case v ≤ u (the high run is long: u ≥ 2T + 5).*
- a = m: the leading digits of n² and n³ are equal (4.6).
- a = 1: dig(n², 2L − 2) = `sqHi b 1 1` = 1 = `cubeDig b 1 2` = dig(n³, 3L − 3) (4.4 with k = 1 ≤ u − 4 and
  k = 2 ≤ u − 5; 4.6); both positions are digits (4.4).
- a = m − 1: dig(n², 2L − 5) = `sqHi b (m−1) 4` = 2 = `cubeDig b (m−1) 2` = dig(n³, 3L − 3).
- otherwise 2 ≤ a ≤ m − 2 (a ≠ 0): `core_hi` gives 1 ≤ p < 2T and 2 ≤ k ≤ 2T with `sqHi b a p` = `cubeDig b a k`;
  p + 4 ≤ u and k + 5 ≤ u, so dig(n², 2L − 1 − p) = dig(n³, 3L − 1 − k), both positions digits. Against 4.7. ∎

**Edge cases, all inside the proof above.** c = 0: first bullet. a = b − 1 or c = b − 1 (excluded by the written
"1 ≤ x ≤ m − 1"): the bullets a = m, c = m. u = 1 or v = 1: only the longer run is used; the other run enters
through |D| ≤ m·b^v and n ≡ c only. Huge u or v: nothing depends on an upper bound. The lengths of n², n³: only
2L − 1 ≤ len(n²), 3L − 2 ≤ len(n³), len(n²) ≤ 2L, len(n³) ≤ 3L. Natural subtraction: `2*(u+v) - 1 - k`,
`3*(u+v) - 1 - k` are true subtractions for k + 4 ≤ u; `b - 2 - x^2/(b-1)` is one for x ≤ m − 1 (q ≤ m − 2);
`TT b` for b ≥ 50. Natural division: only in `TT` (bounded by `TT_bounds`) and in the digit definitions.
`a ≠ c` is not used (observation 7). [c C: brute force over every two-run number of the possible lengths in the
twelve bases b ≤ 40 with b − 1 prime: 72,835 numbers, none nice. c I: `core_hi`, `core_lo` at b = 16,777,260 (the
first base ≥ 2²⁴ with b − 1 prime) for 25 digits x, both ends: a common digit in the windows every time.]

## 5. The analytic core, on paper, with the risky choices decided

Throughout this section m = b − 1 is prime (except where said), 1 ≤ T ≤ m, x is a digit with m ∤ x, X = x³,
s = x² mod m (1 ≤ s ≤ m − 1), φ(k) = `phase m x k`.

### 5.1 The minorant: an explicit cosine polynomial instead of Poisson summation (D-2)

**Decision.** Mathlib has Poisson summation for Schwartz functions and for functions with decay conditions on
f and f̂ (`Real.tsum_eq_tsum_fourier_of_rpow_decay`, `SchwartzMap.tsum_eq_tsum_fourier`); using it for
f(z) = sinc²(2z)/(1 − 4z²) would need the Fourier transform of f in Mathlib's normalisation, its decay, continuity
at the removable singularities z = ±½, 0, and infinite sums: more than a leg, and fragile. **Not used.** The written
proof only ever uses the periodisation Ψ_y(φ) = Σ_ν f(b(φ − ν) − y − ½), which is a trigonometric polynomial of
degree < 2b. The design takes a trigonometric polynomial directly, with the three properties the proof needs
(non-negative coefficients; ≤ 0 outside the cell; value 1 at 0), all proved by finite telescoping.

**Definition.** For b ≥ 2 and 0 ≤ h ≤ 2b put, with y := π/b,

  c_h := ((2b − h) + sin(hy)/sin y)/(4b²)  (`ct b h`),  Ψ(θ) := c₀ + 2·Σ_{h=1}^{2b−2} c_h·cos(2πhθ)  (`Psi b θ`).

**Lemma 5.1.** (a) c_h ≥ 0 for 0 ≤ h ≤ 2b; c₀ = 1/(2b); c_{b−1} = (b + 2)/(4b²); c_{2b−2} = (1 − cos y)/(2b²) ≤ 3/b⁴;
c_{2b−1} = 0.
(b) (closed form) For every real θ, with x := 2πθ:
  **4b²·Ψ(θ)·(1 − cos x)·(cos x − cos y) = (1 − cos(2bx))·(1 − cos y).**
(c) If cos(2πθ) < cos(π/b) then Ψ(θ) ≤ 0. (d) Ψ(0) = 1.

*Proof.* Two telescoping identities, for every natural N and real x, y:

  (F) [N + 2·Σ_{h=1}^{N−1} (N − h)·cos(hx)]·(1 − cos x) = 1 − cos(Nx);
  (S) [2·Σ_{h=1}^{N−1} sin(hy)·cos(hx)]·(cos x − cos y) = sin((N − 1)y)·cos(Nx) − sin(Ny)·cos((N − 1)x) + sin y.

(F): by induction on N. The bracket grows by 1 + 2Σ_{h=1}^{N} cos(hx) =: Δ_N when N → N + 1, and
Δ_N·(1 − cos x) = cos(Nx) − cos((N + 1)x), again by induction: 2cos((N + 1)x)(1 − cos x)
= 2cos((N + 1)x) − cos((N + 2)x) − cos(Nx).
(S): put G_h := sin(hy)·cos((h + 1)x) − sin((h + 1)y)·cos(hx). By the product formulas,
2·sin(hy)·cos(hx)·(cos x − cos y) = sin(hy)cos((h + 1)x) + sin(hy)cos((h − 1)x) − sin((h + 1)y)cos(hx)
− sin((h − 1)y)cos(hx) = G_h − G_{h−1}. Summing over 1 ≤ h ≤ N − 1 gives G_{N−1} − G₀, and G₀ = −sin y.
(In Lean: induction on N with `Real.sin_add`, `Real.cos_add`, `Real.sin_sub`, `Real.cos_sub`, then `ring`.)

Now N = 2b and y = π/b: Ny = 2π, so sin(Ny) = 0, sin((N − 1)y) = −sin y, and (S) reads
[2Σ_{h=1}^{2b−1} sin(hy)cos(hx)]·(cos x − cos y) = sin y·(1 − cos(2bx)).  (S′)
Since c_{2b−1} = 0, 4b²·Ψ(θ) = [2b + 2Σ_{h=1}^{2b−1}(2b − h)cos(hx)] + (1/sin y)·[2Σ_{h=1}^{2b−1} sin(hy)cos(hx)].
Multiply by (1 − cos x)(cos x − cos y) and use (F), (S′):
(1 − cos 2bx)(cos x − cos y) + (1 − cos 2bx)(1 − cos x) = (1 − cos 2bx)(1 − cos y). This is (b).
(c): if cos x < cos y then 1 − cos x > 0 and cos x − cos y < 0, while the right side of (b) is ≥ 0; so Ψ(θ) ≤ 0.
(d): at x = 0 the first bracket is 2b + 2Σ_{h=1}^{2b−1}(2b − h) = 4b²; the second is 2Σ_{h=1}^{2b−1} sin(hy) = 0
((S′) at x = 0: [·]·(1 − cos y) = 0 and cos y < 1; or pair h with 2b − h).
(a): for integer t ≥ 0 and 0 ≤ α ≤ π, |sin(tα)| ≤ t·sin α (induction: |sin((t + 1)α)| ≤ |sin tα| + sin α). For h ≤ b:
sin(hy) ≥ 0. For b ≤ h ≤ 2b: sin(hy) = −sin((2b − h)y), so 4b²c_h = t − sin(ty)/sin y ≥ 0 with t = 2b − h. Values:
sin((b − 1)y) = sin y gives c_{b−1}; sin((2b − 2)y) = −sin(2y) = −2 sin y cos y gives c_{2b−2} = (2 − 2cos y)/(4b²), and
1 − cos y ≤ y²/2 = π²/(2b²) < 5/b² (`Real.one_sub_sq_div_two_le_cos`, π² < 10), so c_{2b−2} ≤ 2.5/b⁴. ∎
[c D: coefficients, (b) to 10⁻¹³ relative, (c), (d) for b ∈ {2, 3, 4, 5, 7, 12, 30, 61, 200}; (F), (S),
|sin tα| ≤ t sin α on 4,000 random instances.]

**From a digit to the sign** (`cos_lt_of_mem`, `cos_lt_of_digit_ne`, `cos_lt_of_not_dvd`).
(i) cos t < cos(π/b) for π/b < t < 2π − π/b (cos decreases on [0, π]; cos t = cos(2π − t)).
(ii) Let 0 ≤ y < b be an integer and φ real with b·φ ∉ ℤ and ⌊b·{φ}⌋ ≠ y. Then cos(2π(φ − (y + ½)/b)) < cos(π/b).
Indeed t := b·{φ} ∈ (0, b) is not an integer and ⌊t⌋ ≠ y, so t < y or t > y + 1; z := t − y − ½ satisfies
½ < |z| < b − ½; φ − (y + ½)/b ≡ z/b (mod 1), and 2π|z|/b ∈ (π/b, 2π − π/b): apply (i).
(iii) If d ∈ ℤ and b ∤ d then cos(2π·d/b) < cos(π/b): with r = d mod b ∈ [1, b − 1], 2πr/b ∈ [2π/b, 2π − 2π/b].
The hypothesis b·φ ∉ ℤ is needed (on the boundary of a cell there is equality: [c D] control, 434 cases); for the
cube phase it is `phase_not_int` (4.5).

**What it does to B: nothing.** (The polynomial is the exact discrete analogue of the written minorant: as b → ∞
with z = bθ fixed, Ψ(θ) → sinc²(2z)/(1 − 4z²). Its constant coefficient 1/(2b), its value 1 at 0 and its resonant
coefficient (b + 2)/(4b²) are exactly the quantities the written proof bounds, F(0)/b, Σ_n f(n) = 1 and
F(1 − 1/b)/b ≤ (1 + 2/b)/(4b); the frequencies ±(2m + 1) disappear.)

*Remark (the written minorant, re-proved without Poisson; not used).* With coefficients F(h/b)/b, |h| < 2b, the
same two identities give, for α = π/(2b), φ = πθ:
Σ_h (F(h/b)/b)e(hθ) = sin²(2bφ)·[sin²α/b + sin²φ·(sin 2α/π − 1/b)]/(4b·sin²φ·(sin²α − sin²φ)); the bracket is
decreasing in sin²φ and equals (cos α/b)(sin α/α − cos α) ≥ 0 at sin²φ = 1, so the sum is ≤ 0 for sin²φ > sin²α.
[c D: 1,500 instances.] So XII5's periodisation inequality is correct as stated.

### 5.2 The Gauss sum: a direct proof by squaring, no complete sum (D-3)

**Decision.** Mathlib has `gaussSum`, `gaussSum_sq`, `gaussSum_mul_gaussSum_eq_card` (the quadratic-character route
to |g| = √p); turning that into "the coefficients of e(aC(k, 2)/m) in the characters of ℤ/m have modulus m^{−1/2}" (XII5 Lemma 7) and then into
XII5 Lemma 8 (i) would be about 300 lines of `ZMod`/`AddChar` plumbing. **Not used.** The only statement needed is
the bound for the Fejér-weighted incomplete sum, and that has a 12-line proof.

**Lemma 5.2 (`gauss_fejer`).** Let m ≥ 1, T ≤ m, c ∈ ℤ with m ∤ c·d for every integer 0 < |d| < T, and β, γ ∈ ℝ,
k₀ ∈ ℤ. With g(u) := c·u(u − 1)/(2m) + βu + γ:

  |Σ_{k′<T} Σ_{k″<T} e(g(k₀ + k′ − k″))| ≤ T·√m.

*Proof.* Put R(k′) := Σ_{k″<T} e(g(k₀ + k′ − k″)), defined for every k′ ∈ ℕ. By Cauchy–Schwarz and T ≤ m,
|Σ_{k′<T} R(k′)|² ≤ T·Σ_{k′<T}|R(k′)|² ≤ T·Σ_{k′<m}|R(k′)|². Expand:
Σ_{k′<m}|R(k′)|² = Σ_{k₁,k₂<T} Σ_{k′<m} e(g(u₁) − g(u₂)), u_i = k₀ + k′ − k_i. With d := k₂ − k₁ = u₁ − u₂:
u₁(u₁ − 1) − u₂(u₂ − 1) = d·(u₁ + u₂ − 1) = d·(2k′ + 2k₀ − k₁ − k₂ − 1), so
g(u₁) − g(u₂) = (c·d/m)·k′ + [c·d·(2k₀ − k₁ − k₂ − 1)/(2m) + βd], an identity of real numbers (no integrality is
used). The bracket does not depend on k′, and Σ_{k′<m} e(c·d·k′/m) = m if m | c·d, 0 otherwise
(`sum_ee_full_period`: geometric sum with ratio ζ = e(cd/m), ζᵐ = 1). For k₁ ≠ k₂, 0 < |d| < T, so m ∤ c·d; the
diagonal k₁ = k₂ contributes m each. Hence Σ_{k′<m}|R(k′)|² = T·m and |Σ_{k′<T}R(k′)|² ≤ T²·m. ∎
[c E: 1,000 instances with m ∈ {1, …, 101} prime and composite, max ratio 1.0000 (the bound is attained);
without the hypothesis it fails in 42 of 260.]

**The cube phase** (`Us_gauss`, `Us_res`, `Us_le`). For h ∈ ℕ, h·φ(k) = hX·k(k − 1)/(2m) + (hX/m²)·k + hX/m³
(`phase_eq`). If m is prime, m ∤ x, m ∤ h and T ≤ m, the lemma applies with c = hX (m ∤ hX·d for 0 < |d| < m):
|U_s(h)| := |Σ_{k′,k″<T} e(h·φ(k₀ + k′ − k″))| ≤ T·√m. This is XII5 Lemma 8 (i) / XII7 §2 "non-resonant h".
**Theorem 1 at prime m only; `gauss_fejer` itself is stated for any modulus** (it covers XII7 Remark (b): m = G·M,
M prime, M ∤ hX, T ≤ M), which costs nothing. A certificate for G ≥ 2 is not designed (§10.2).

### 5.3 The resonant frequency and the Dirichlet kernel (XII7 §3.1; Lemma D)

**h = m** (`Us_res`): m·φ(k) = X·k(k − 1)/2 + X·k/m + X/m², and X·k(k − 1)/2 ∈ ℤ. So
e(m·φ(k₀ + k′ − k″)) = e(X/m² + Xk₀/m)·e(k′X/m)·conj(e(k″X/m)), and
**|U_s(m)| = |Σ_{k<T} e(kX/m)|²** exactly (any b ≥ 2, no primality). [c E, c G.]

**Kernel** (`norm_ee_sub_one`, `norm_sum_ee_range`): |e(t) − 1| = 2|sin πt|, and for sin πz ≠ 0,
|Σ_{k<T} e(kz)| = |e(Tz) − 1|/|e(z) − 1| = |sin(πTz)|/|sin(πz)| (`geom_sum_eq`). [c E.]
The evaluation at the resonant residues is §5.7 (`dirichlet_big`).

### 5.4 The median split (`median_split`; XII5 Lemma 4) (D-4)

**Lemma.** For T ∈ ℕ and a, b : ℕ → ℕ there are I, J ⊆ {0, …, T − 1} with 2|I| ≥ T, 2|J| ≥ T, and either
b_j ≤ a_i for all (i, j) ∈ I × J, or a_i < b_j for all (i, j) ∈ I × J.

*Proof.* Let θ be the least natural number with 2·#{j < T : b_j ≤ θ} ≥ T (it exists: θ = max b; `Nat.find`).
J⁻ := {j : b_j ≤ θ} has 2|J⁻| ≥ T. By minimality 2·#{j : b_j < θ} < T (if θ = 0 the set is empty and T ≥ 1, or
T = 0 and everything is trivial), so J⁺ := {j : b_j ≥ θ} has 2|J⁺| > T. Let I⁺ := {i : a_i ≥ θ}, I⁻ := {i : a_i < θ};
|I⁺| + |I⁻| = T. If 2|I⁺| ≥ T take (I⁺, J⁻): b_j ≤ θ ≤ a_i. Otherwise 2|I⁻| > T; take (I⁻, J⁺): a_i < θ ≤ b_j. ∎
[c F: 20,000 random instances with repeated values.]

**Use** (`ap_inj`, `ap_rect_ge`, `ap_rect_lt`). a_i := (l₀ + T·s + i·s) mod m, b_j := (j·s) mod m, for i, j < T. The
square position p = T + i − j ∈ [1, 2T − 1] has (l₀ + p·s) mod m = (a_i − b_j) mod m = a_i − b_j if b_j ≤ a_i, and
a_i − b_j + m if a_i < b_j. So on I × J: y_{T+i−j} ≡ A′ + a_i − b_j (mod b) with A′ = A or A + m. The a_i (i < T) are
distinct, and so are the b_j: m is prime, m ∤ s, T ≤ m. [c H, c G.]

### 5.5 The half-sample lemma (`majorant_unit`, `half_sample`; XII7 Lemma H) (D-5)

**Lemma.** Let w₀, …, w_{T−1} be complex numbers of modulus 1 and I ⊆ {0, …, T − 1}. Then
|Σ_{i∈I} w_i| ≤ (99/280)·T + ½·|Σ_{i<T} w_i| + (5/28)·|Σ_{i<T} w_i²|.

*Proof.* For |w| = 1 put r := Re w; Re(w²) = 2r² − 1. With β = 7/10:
M(w) := 99/280 + r/2 + (5/28)(2r² − 1) = (r + β)²/(4β) ≥ 0, and M(w) − r = (r − β)²/(4β) ≥ 0
((r ± β)²/(4β) = (5/14)r² ± r/2 + 7/40 and 99/280 − 5/28 = 49/280 = 7/40). Let Z = Σ_{i∈I} w_i and choose a unit u with
|Z| = Re(ū·Z) (`Complex.exists_norm_mul_eq_self` or u = Z/|Z|, any u if Z = 0). Then
|Z| = Σ_{i∈I} Re(ūw_i) ≤ Σ_{i∈I} M(ūw_i) ≤ Σ_{i<T} M(ūw_i) = (99/280)T + ½Re(ū·Σw_i) + (5/28)Re(ū²·Σw_i²). ∎
[c F: the majorant on 20,001 points of the circle; 4,000 samples with the best subsets of 48 directions, max ratio
1.0000.] (The written β = 1/√2 gives √2/4 = 0.35355 in place of 99/280 = 0.35357: the cost is 2·10⁻⁵.)

**The progression** (`distInt_ge`, `ap_sum`, `ap_sum_small`; XII7 Lemma S). Let l, s, h ∈ ℕ, a_i := (l + i·s) mod m.
a_i/b = a_i/m − a_i/(mb) and e(h·a_i/m) = e(h(l + i·s)/m), so
e(h·a_i/b) = e(hl/m + (hs/m)·i)·e(−h·a_i/(mb)), and |e(−t) − 1| ≤ 2πt with t = h·a_i/(mb) ≤ h/b:
|Σ_{i<T} e(h·a_i/b)| ≤ |Σ_{i<T} e(hl/m + (hs/m)i)| + 2πhT/b.
If no integer r with |r| ≤ R has m | hs − r then ‖hs/m‖ ≥ (R + 1)/m, and `WeylTop.linear_sum_bound`
(|Σ_{i<T} e(γ₀ + γ₁i)|·‖γ₁‖ ≤ ½) gives |Σ_{i<T} e(h·a_i/b)| ≤ m/(2(R + 1)) + 2πhT/b. [c F: 9,910 instances.]

### 5.6 The certificate (`mass`, `Vs_norm`, `psi_expand`, `cert`; XII5 Lemmas 5, 6; XII7 Theorem 1 (G = 1), Cor. P1)

**Data.** Finite sets I, J; α, β : ℕ → ℕ with α injective on I, β injective on J, values < b; A ∈ ℤ; digits
Y_{ij} < b with Y_{ij} ≡ A + α_i − β_j (mod b) on I × J; k₀ ∈ ℤ. **Hypothesis:** `cubeDig b x (k₀ + k′ − k″)` ≠ Y_{ij} for
all i ∈ I, j ∈ J, k′, k″ < T. Write n_I = |I|, n_J = |J|, and for h ≥ 1:
P_s(h) := Σ_{i∈I} e(−hα_i/b), Q_s(h) := Σ_{j∈J} e(−hβ_j/b), V_s(h) := Σ_{I×J} e(−hY_{ij}/b),
U_s(h) := Σ_{k′,k″<T} e(h·φ(k₀ + k′ − k″)).

**Theorem (`cert`).** n_I·n_J·T²/(2b) ≤ T·√m·(n_I + n_J)/2 + 2·((b + 2)/(4b²))·|Σ_I e(α_i/b)|·|Σ_J e(β_j/b)|·|Σ_{k<T} e(kX/m)|²
+ 2·c_{2b−2}·n_I·n_J·T².

*Proof.* (1) *Sign.* For each (i, j, k′, k″): the digit of φ := φ(k₀ + k′ − k″) is `cubeDig` (4.5), it is ≠ Y_{ij},
and bφ ∉ ℤ; by 5.1, Ψ(φ − (Y_{ij} + ½)/b) ≤ 0. Sum over the n_I·n_J·T² quadruples: the sum is ≤ 0.
(2) *Expansion* (`psi_expand`). cos(2πh(φ − (Y + ½)/b)) = Re[e(−h/(2b))·e(−hY/b)·e(hφ)], so the sum of (1) equals
c₀·n_I·n_J·T² + 2·Σ_{h=1}^{2m} c_h·Re[e(−h/(2b))·V_s(h)·U_s(h)]. Hence
c₀·n_I·n_J·T² ≤ 2·Σ_{h=1}^{2m} c_h·|V_s(h)|·|U_s(h)|.  (5.1)
(3) *Factorisation* (`Vs_norm`). e(−hY_{ij}/b) = e(−hA/b)·e(−hα_i/b)·conj(e(−hβ_j/b)) (Y − (A + α − β) ∈ bℤ), so
|V_s(h)| = |P_s(h)|·|Q_s(h)|.
(4) *Mass* (`mass`). Σ_{i,i′∈I} Ψ((α_i − α_{i′})/b) = c₀·n_I² + 2·Σ_{h=1}^{2m} c_h·|P_s(h)|². On the diagonal Ψ(0) = 1; off
the diagonal b ∤ α_i − α_{i′} (distinct values in [0, b)), so Ψ ≤ 0 by 5.1 (iii), (c). Hence
Σ_{h=1}^{2m} c_h·|P_s(h)|² ≤ (n_I − c₀n_I²)/2 ≤ n_I/2, the same for Q_s, and by 2xy ≤ x² + y² and c_h ≥ 0:
Σ_{h=1}^{2m} c_h·|P_s(h)|·|Q_s(h)| ≤ (n_I + n_J)/4.
(5) *The three kinds of frequency* in (5.1), 1 ≤ h ≤ 2m. For m ∤ h: |U_s(h)| ≤ T·√m (5.2); these terms total at most
2·T√m·(n_I + n_J)/4. For h = m = b − 1: |U_s(m)| = |Σ_{k<T} e(kX/m)|² (5.3), c_m = (b + 2)/(4b²), and
|P_s(m)| = |Σ_I e(α_i/b)| because −mα/b = α/b − α with α ∈ ℤ; the same for Q_s. For h = 2m = 2b − 2: |V_s| ≤ n_I·n_J,
|U_s| ≤ T². With c₀ = 1/(2b) this is the claim. ∎
[c G: on 138 real collision-free windows (prime m < 1000, both ends, T up to 14): the sum of (1) is negative
(largest −3.4·10⁻⁵), the expansion (2) agrees to 10⁻⁶, (5.1) holds (largest ratio 0.2434), max Gauss ratio 0.8546,
max mass ratio 0.9965, (3), (5) and the final inequality hold; `mass`, `Vs_norm` on 300 random data sets,
`psi_expand` on 150 (2 ≤ b ≤ 9).]

This is XII7 Corollary P1 with κ made explicit in the next step; the proof is XII7 §2 with the frequency sets
{0, ±m, ±2m} and {m ∤ h}, the mass bound XII5 Lemma 5, the sign XII5 "Periodisation".

### 5.7 The numerical lemmas at the threshold (every b ≥ 2²⁴; T = `TT b`)

Facts used: 20T + 50 ≤ b ≤ 20T + 69 (`TT_bounds`, proved), so (m − 68)/20 ≤ T ≤ (m − 49)/20 ≤ m/20;
m ≥ 16,777,215 ≥ 4095²; 3.1415 < π < 3.1416 (`Real.pi_gt_d4`, `Real.pi_lt_d4`); sin t > t − t³/6 for t > 0
(`Real.sin_gt_sub_cube`); |cos t − (1 − t²/2)| ≤ |t|⁴·5/96 for |t| ≤ 1 (`Real.cos_bound`).

**(N1) `rho_bound`: 4b√m ≤ 0.393·T².** Put r := √m ≥ 4095, b = r² + 1, T ≥ (r² − 68)/20 > 0. It suffices that
1600(r² + 1)r ≤ 0.393(r² − 68)². The difference is 0.393r⁴ − 1600r³ − 53.448r² − 1600r + 1817.2, a polynomial whose
value and derivatives of orders 1 to 4 at r = 4095 are all positive (6.4·10¹¹, 2.7·10¹⁰, 4.0·10⁷, 2.9·10⁴, 9.4), so it
is positive for r ≥ 4095 (`nlinarith` closes it from 0 ≤ (r − 4095)ʲ, j = 1…4; `Probe2.lean`). True value at b = 2²⁴:
4b√m/T² = 0.39063 (margin 0.6 %); it decreases like 1600/√m.

**(N2) `cert_kappa`: 0.606·n_I·n_J·T² ≤ |Σ_I e(α_i/b)|·|Σ_J e(β_j/b)|·|Σ_{k<T} e(kX/m)|²** when 2n_I ≥ T, 2n_J ≥ T.
Multiply `cert` by 2b: n_In_JT² ≤ b·√m·T(n_I + n_J) + (1 + 2/b)·R + 4b·c_{2b−2}·n_In_JT², R the right side above.
T(n_I + n_J) ≤ 4n_In_J (T ≤ 2n_J and T ≤ 2n_I), so by (N1) the first term is ≤ 0.393·T²·n_In_J; 4b·c_{2b−2} ≤ 12/b³.
So R ≥ n_In_JT²·(0.607 − 12/b³)/(1 + 2/b) ≥ 0.606·n_In_JT², because 0.001 ≥ 1.212/b + 12/b³ for b ≥ 2²⁴.

**(N3) `dirichlet_big`: if no integer τ with |τ| ≤ 7 has m | X − τ, then |Σ_{k<T} e(kX/m)|² ≤ 0.6·T².**
Let τ₀ := X − m·round(X/m): τ₀ ≡ X (mod m), |τ₀| ≤ m/2, so e(kX/m) = e(kτ₀/m), and by hypothesis |τ₀| ≥ 8. With
z = |τ₀|/m ∈ [8/m, ½]: the sum has modulus |sin(πTz)|/sin(πz) (5.3; the sign of τ₀ does not matter).
- |τ₀| ≥ 9: sin(πz) ≥ sin(9π/m) (sin increases on [0, π/2]) and
  T·sin(9π/m) ≥ T·(9π/m)·(1 − (9π/m)²/6) ≥ (9π/20)(1 − 68/m)(1 − 10⁻¹⁰) ≥ 1.4136 ≥ 1.3. So the modulus is ≤ T/1.3
  and its square ≤ T²/1.69 ≤ 0.6T².
- |τ₀| = 8: 0 ≤ 8πT/m ≤ 2π/5 ≤ π/2 (T ≤ m/20), so |sin(8πT/m)| ≤ sin(2π/5) = cos(π/10)
  ≤ 1 − (π/10)²/2 + 5(π/10)⁴/96 ≤ 0.9512 ≤ 0.96; T·sin(8π/m) ≥ (8π/20)(1 − 68/m)(1 − 10⁻¹⁰) ≥ 1.2565 ≥ 1.25. So the
  square is ≤ (0.96/1.25)²·T² = 0.589824·T² ≤ 0.6T².
True values at b = 2²⁴: 0.57279 (τ = ±8), 0.50035 (bound for |τ| ≥ 9). [c H: every residue 8 ≤ τ ≤ 3000, 3,000
random ones and the extremes, three bases: max 0.57279.] This replaces XII7 Lemma D and conditions (C1), (C2).
The τ = ±8 case is the only place where a cosine has to be bounded away from 1; it cannot be avoided, because
x ≡ ±2 (τ = ±8, s = 4) passes every other test of the endgame.

**(N4) `half_ap_bound`: if no integer |r| ≤ 250 has m | s − r or m | 2s − r, then for every I ⊆ {0, …, T − 1} with
2|I| ≥ T and every l: |Σ_{i∈I} e(((l + i·s) mod m)/b)| ≤ 0.77·|I|.** By 5.5 with w_i = e(a_i/b), w_i² = e(2a_i/b),
R = 250, h = 1, 2: the sum is ≤ (99/280)T + ½(m/502 + 2πT/b) + (5/28)(m/502 + 4πT/b)
= (99/280)T + (19/28)(m/502) + (6/7)(2πT/b). With T ≤ 2|I| and m/T ≤ 20m/(m − 68) ≤ 20.0001:
≤ |I|·[99/140 + (19/14)(m/(502T)) + (24/7)π/b] ≤ 0.76122·|I|. [c H: rational arithmetic; at full scale
(b = 16,777,260, s ∈ {251, 252, 1000, 123457, m − 251}) the best half-samples in 8 directions reach 0.6585.]
This replaces XII7 Corollary V and condition (C3).

**(N5) `endgame_arith`: 250³ + 8·7² = 15,625,392 < 16,777,215 ≤ m.**

[c H: (N1)–(N5) in exact rational arithmetic with 3.1415 < π < 3.1416 at b = 2²⁴, 2²⁴ + 1, 2²⁴ + 19, 2²⁵, 10⁸, 10¹²,
10³⁰, and the chain of (N1) for every r ≥ 4095.] **How each is proved in Lean:** by the chains above with `linarith`,
`nlinarith`, `gcongr` on rational bounds; (N1), the cosine bound of (N3), √m ≥ 4095 and the shape
"T·sin(9π/m) ≥ 1.3" are proved in `F12/Probe2.lean` (39 lines of proof in all, compiled) to fix the method.

### 5.8 The core theorem (`core`, proved in Lean from the lemmas; XII7 §3.6 steps 1–4)

Let b ≥ 2²⁴, m prime, 2 ≤ x ≤ m − 2, and y_p < b (1 ≤ p < 2T) with y_p ≡ A + ((l₀ + p·s) mod m) (mod b). **Claim:** some
cube digit `cubeDig b x (k₀ + k′ − k″)`, k′, k″ < T, equals some y_p.

*Proof.* Suppose not. Take a_i, b_j, I, J, A′ as in 5.4 and Y_{ij} := y_{T+i−j}; the hypothesis of `cert` holds, and
by (N2): 0.606·n_In_JT² ≤ S_I·S_J·D, S_I = |Σ_I e(a_i/b)| ≤ n_I, S_J ≤ n_J, D = |Σ_{k<T} e(kX/m)|² ≤ T²; n_In_JT² > 0.
1. If no |τ| ≤ 7 had m | X − τ, then D ≤ 0.6T² (N3) and 0.606·n_In_JT² ≤ 0.6·n_In_JT², absurd. So X ≡ τ (mod m), |τ| ≤ 7.
2. If no |r| ≤ 250 had m | s − r or m | 2s − r, then S_I ≤ 0.77n_I, S_J ≤ 0.77n_J (N4; a_i and b_j are progressions
   with step s) and 0.606·n_In_JT² ≤ 0.5929·n_In_JT², absurd. So h·s ≡ σ (mod m) for some h ∈ {1, 2}, |σ| ≤ 250.
3. (`endgame_arith`.) σ³ ≡ h³s³ ≡ h³X² ≡ h³τ² (mod m) (s ≡ x², X = x³), and |σ³ − h³τ²| ≤ 15,625,392 < m: σ³ = h³τ².
   τ ≠ 0 (m ∤ X). h = 1: τ² ∈ {1, 4, 9, 16, 25, 36, 49} is a cube only for τ² = 1, σ = 1. h = 2: 8τ² ∈ {8, 32, 72, 128,
   200, 288, 392} is a cube only for τ² = 1, σ = 2. So σ = h, m | h(s − 1), and m ∤ h: **s ≡ 1 (mod m)**.
4. (`sq_ne_one`.) x² ≡ 1 gives m | (x − 1)(x + 1), impossible for 2 ≤ x ≤ m − 2. ∎
[c H `endgame_arith`: every (σ, τ, h) at the first primes ≥ 2²⁴ − 1 and ≥ 2²⁵: 30,060 triples, the 8 that satisfy the
hypotheses have s ≡ 1.]

`core_hi`: y_p = `sqHi b x p`, A = −s, l₀ = q + s (4.5), k₀ = T + 1: k = T + 1 + k′ − k″ ∈ [2, 2T].
`core_lo`: y_p = `sqLo b x (p+1)`, A = s + 1, l₀ = s + (b − 2 − q), k₀ = −T − 3: the cube position is
i′ = T + 2 + k″ − k′ ∈ [3, 2T + 1], the square position i = p + 1 ∈ [2, 2T]. Both are proved in Lean.

## 6. The departures, in one list (each is proved in full above)

| | departure | replaces | where |
|---|---|---|---|
| D-1 | one approximation lemma for the four digit formulas; windows start at square digit 2 and cube digit 3; no z₂, z₃, no K ≥ 7 convention, no b-adic expansions; b ≤ 5L instead of L = ⌈b/5⌉ | C12 reduction, XII2 Lemma N(i), XII5 Lemma 1 (carry), Lemma 2 | §4.1–4.4, 4.8 |
| D-2 | the cosine polynomial `Psi` with a closed form by telescoping | XII5 Lemma 3 (f, F = f̂), Poisson summation (XII5 "Periodisation", Lemma 5; XII7 (2)) | §5.1 |
| D-3 | Gauss bound for the Fejér double sum by Cauchy–Schwarz and one orthogonality relation; any modulus | XII5 Lemmas 7, 8 (i) | §5.2 |
| D-4 | median split with \|I\|, \|J\| ≥ T/2 and no distinctness; mass by 2xy ≤ x² + y² | XII5 Lemmas 4, 5 | §5.4, 5.6 |
| D-5 | half-sample lemma with β = 7/10 | XII7 Lemma H (β = 1/√2) | §5.5 |
| D-6 | T = ⌊(b − 50)/20⌋; rational constants 0.393, 0.606, 0.6, 0.77, residue bound 250; B = 2²⁴ | XII7 §3.1 κ(m, T), §3.6 (C1)–(C3), Λ*, B_P | §3, 5.7 |
| D-7 | kernel² ≤ 0.6T² for all residues \|τ\| ≥ 8 by two explicit cases | XII7 Lemma D (a)–(c), monotonicity of D_t(8/m) | §5.7 (N3) |
| D-8 | "s ≡ 1" from σ³ = h³τ² by a finite check | XII7 Lemma Z (τ = t₀³, x ≡ t₀) | §5.8 |
| D-9 | x = 1, m − 1, m and c = 0 by evaluations of the general formulas and congruences mod b, b² | XII7 Lemma X, XII5 §0 (J(0), J(m), K(m)) | §4.6 |
| D-10 | sums instead of means; frequencies h ≥ 1 with a factor 2; small residues without centred residues | notation of XII5 §3, XII7 §1 | §2 |

## 7. Architecture

### 7.0 The package

`~/research/leanc/conj12p/` (make it from `scratch-12`: the sources of the snapshot, names unchanged except the
package name; drop `Probe0.lean` … `Probe4.lean`): `lakefile.toml` package `conj12p`, `defaultTargets = ["F12"]`,
requires mathlib `v4.36.0`, `niceness-conjectures` (git, rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`,
`subDir = "conjectures/lean"`), `WeylTop` (`path = "../weyl-top"`); `[[lean_lib]] name = "F12"`,
`leanOptions = {autoImplicit = false}`. `.lake/packages`: a real directory of absolute links, one per entry of
`conj5f/.lake/packages` (`readlink -f`); `lake-manifest.json` = `conj5f`'s with the path entries `knice`, `ladder`,
`conj10`, `digitsumCrude` removed and `"name": "conj12p"` (the scratch package's manifest is exactly this). Never
`lake update`, never `lake exe cache get`. Lake 5.0.0 has no option to limit jobs: build one module at a time in
dependency order (`build.sh` of the snapshot: `nice -n 10 timeout 1500 lake build F12.<Module>`; about 20 s per
module, nothing of Mathlib or the dependencies recompiled). `Check.lean` type-ascribes `conj12_prime` to the target
statement with the numeral and prints its axioms.

### 7.1 Modules (lines: now = statements in the scratch package; est. = after proofs)

| module | content (written proof) | statements (`sorry`) | now | est. |
|---|---|---|---|---|
| `Defs` | `TT`, `sqHi`, `sqLo`, `cubeNum`, `cubeDig`, `phase`, `ct`, `Psi` | — | 50 | 50 |
| `Digits` | approximation lemma, powers of b, two-run value, lengths, niceness (§4.1–4.3, 4.7) | 20 (19) | 117 | 480 |
| `Forms` | digit forms, cube phase (§4.5; XII5 Lemma 1) | 10 (10) | 64 | 380 |
| `Bridge` | four digit lemmas, special digits (§4.4, 4.6; C12, XII2 Lemma N, XII7 Lemma X) | 12 (12) | 80 | 720 |
| `Trig` | minorant polynomial (§5.1; XII5 Lemma 3) | 13 (13) | 77 | 380 |
| `Expsum` | kernels, full period, Gauss bound, cube phase sums (§5.2, 5.3; XII5 Lemmas 7, 8) | 7 (7) | 57 | 400 |
| `Split` | median split, half-sample, progression sums (§5.4, 5.5; XII5 Lemma 4, XII7 Lemmas H, S) | 6 (6) | 50 | 330 |
| `Cert` | mass, factorisation, expansion, certificate (§5.6; XII5 Lemmas 5, 6; XII7 Thm 1, Cor. P1) | 4 (4) | 61 | 480 |
| `Endgame` | numerical lemmas, arithmetic, `core`, `core_hi`, `core_lo` (§5.7, 5.8; XII7 §3.3–3.6) | 16 (11) | 226 | 760 |
| `Main` | `conj12_prime` (§4.8; XII7 §3.7) | 1 (0) | 76 | 76 |
| **total** | | **89 (82)** | **858** | **≈ 4,050** |

### 7.2 Dependency graph (imports)

`Defs` → `Digits` → `Forms` → `Bridge`; `Defs` → `Trig`; `Defs` → `Split`; `Forms` → `Expsum`;
{`Trig`, `Expsum`, `Split`} → `Cert` → `Endgame`; {`Bridge`, `Endgame`} → `Main`. Every statement compiles with
`sorry`, so **all legs are independent**: a leg proves the lemmas of its modules from the *statements* of the others.

### 7.3 Reuse, decided ingredient by ingredient

| ingredient | decision |
|---|---|
| e(t), ‖t‖ and their algebra | **reuse** `WeylTop.ee`, `WeylTop.distInt`, `norm_ee`, `ee_add`, `ee_mul_conj`, `ee_intCast`, `distInt_le` (`WeylTop/Basic.lean`; statements read and `#check`ed) |
| geometric sum, ‖Σ_{i<M} e(γ₀ + γ₁i)‖·‖γ₁‖ ≤ ½ | **reuse** `WeylTop.linear_sum_bound` (`WeylTop/VanDerCorput.lean`) in `ap_sum_small` |
| \|e(t) − 1\| = 2\|sin πt\| | **new** `norm_ee_sub_one` (WeylTop has only the inequality `four_distInt_le_norm_ee_sub_one`; `Conj7.Basic.normSq_ee_sub_one` is about that package's own `ee`, and `conj7` is not required) |
| van der Corput / Weyl differencing (`WeylTop.van_der_corput`, `norm_sq_sum_eq`, `WeylTop.Main`) | **not used**: the quadratic sum is bounded directly (§5.2) |
| digit counts (`KNice5.count_digits`, `ladder`'s `countP_digits_gen`, `Conj5`) | **not used**: conjecture 12 needs "no repeated letter", not counts; `knice`, `ladder`, `conj10`, `digitsumCrude`, `edge` are not required |
| position ↔ `Nat.digits` | **Mathlib** `Nat.getD_digits`, `List.getD_eq_getElem`, `List.getElem_mem`, `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff`, `Nat.length_digits` |
| two-run value | **Mathlib** `Nat.ofDigits_digits`, `Nat.ofDigits_append`, `Nat.ofDigits_cons` + induction on the run (there is no `Nat.ofDigits_replicate`) |
| permutation ⇒ no repetition | **Mathlib** `List.Perm.nodup_iff`, `List.nodup_range`, `List.nodup_append`, `List.Perm.length_eq`, `List.length_range` |
| Poisson summation | **not used** (Mathlib: `Real.tsum_eq_tsum_fourier_of_rpow_decay`, `SchwartzMap.tsum_eq_tsum_fourier`; §5.1) |
| complete Gauss sums | **not used** (Mathlib: `gaussSum_sq`, `gaussSum_mul_gaussSum_eq_card`; §5.2) |
| Cauchy–Schwarz | **Mathlib** `sq_sum_le_card_mul_sum_sq` ((Σf)² ≤ #s·Σf²), `norm_sum_le` |
| unit vector in the direction of a sum | **Mathlib** `Complex.exists_norm_eq_mul_self`, `Complex.exists_norm_mul_eq_self` |
| \|e(t) − 1\| ≤ 2π\|t\| | **Mathlib** `Real.norm_exp_I_mul_ofReal_sub_one_le` (‖exp(I·x) − 1‖ ≤ ‖x‖) |
| trigonometry | **Mathlib** `Real.sin_add`, `Real.cos_add`, `Real.sin_sub`, `Real.cos_sub`, `Real.cos_lt_cos_of_nonneg_of_le_pi`, `Real.cos_two_pi_sub`, `Real.sin_two_pi_sub`, `Real.sin_pi_sub`, `Real.sin_pos_of_pos_of_lt_pi`, `Real.one_sub_sq_div_two_le_cos`, `Real.sin_le_sin_of_le_of_le_pi_div_two`, `Real.sin_pi_div_two_sub` |
| numerical bounds | **Mathlib** `Real.pi_gt_d4`, `Real.pi_lt_d4`, `Real.sin_gt_sub_cube`, `Real.cos_bound`, `Real.le_sqrt`, `Real.sq_sqrt` |
| floor and fractional part | **Mathlib** `Int.fract_div_intCast_eq_div_intCast_mod`, `Nat.floor_div_eq_div`, `Int.fract_nonneg`, `Int.fract_lt_one` |
| small multiples of a prime | **Mathlib** `Int.eq_zero_of_abs_lt_dvd`, `Int.natCast_dvd_natCast`, `Nat.Prime.dvd_mul`, `Nat.prime_iff_prime_int`, `round_le`, `abs_sub_round` |

## 8. Every lemma, module by module (statements in Appendix C; marks; route)

### 8.1 `Digits` (§4.1–4.3, 4.7)
`dig_of_approx` ★★ (§4.1 verbatim in ℕ: `g := b*Z/Q`, `r := b*Z%Q ≥ 1`; `Nat.div_eq_of_lt_le` for N/bⁱ = g; then
`Nat.add_mul_div_left` for g % b); `pow_b_mod_sq`, `pow_b_mod_cube` ★ (induction on k, `Nat.ModEq`; or `Nat.ModEq`
from an explicit quotient); `inv_pow_sq` ★ (from `pow_b_mod_sq`), `inv_pow_cube` ★★ (in ℤ; `two_mul_choose_int` to
clear the division; (k+1)(k+2)/2), `two_mul_choose_int` ★ (`Int.even_mul_pred_self`, `Int.ediv_mul_cancel`);
`tworun_val` ★★ (`Nat.ofDigits_digits`, `Nat.ofDigits_append`; lemma `ofDigits_replicate : (b-1) * ofDigits b
(replicate v c) = c * (b^v - 1)` by induction; cast to ℤ), `tworun_bounds` ★ (`Nat.lt_base_pow_length_digits`,
`Nat.base_pow_length_digits_le`; the list has length u + v), `tworun_mod`, `tworun_mod_sq` ★ (`Nat.digits` head:
`Nat.digits_def'` twice, or from `tworun_val`); `len_sq_ge` … `len_cu_le` ★ (`Nat.digits_length_le_iff`,
`Nat.lt_digits_length_iff`, `Nat.pow_le_pow_left`); `lt_len_of_dig_ne_zero` ★ (contrapositive: N < bⁱ ⇒ N/bⁱ = 0);
`nice_len` ★, `nice_cross` ★★, `nice_sq_inj`, `nice_cu_inj` ★ (§4.7; unfold `Niceness.Nice`, `Pandigital`, `word`;
`List.Nodup.getElem_inj_iff` for the two inner statements); `nice_five` **proved**.

### 8.2 `Forms` (§4.5)
`sqHi_lt`, `sqLo_lt`, `cubeDig_lt` ★ (b·r/Q < b for r < Q: `Nat.div_lt_iff_lt_mul`, `Nat.mod_lt`);
`sqHi_form`, `sqLo_form` ★★ (§4.5: name m := b − 1 with `obtain ⟨m, rfl⟩ : ∃ m, b = m + 1`; compute the residue
mod m² as m·N + s resp. m·N + (m − s) with `Nat.mod_eq_of_lt`-style uniqueness (`Nat.div_mod_unique`); two cases
N + s ≥ m / N ≥ s; **riskiest of the module**: natural subtraction `b - 2 - q`, q ≤ m − 2 from x ≤ m − 1);
`sqHi_ap`, `sqLo_ap` ★ (restatements in ℤ: from `(y + s) % b = l` get `b ∣ y + s - l`; `Int.natCast_dvd_natCast`,
`Nat.sub_mod_eq_zero_of_mod_eq` or `Int.emod_emod_of_dvd`); `cubeDig_eq_floor` ★★ (casts: fract of an integer
over m³ is (num mod m³)/m³; floor of b·r/m³ is natural division), `phase_not_int` ★ (if b·num = z·m³ in ℤ then the
prime m divides b·x³·(m²C + mk + 1), and it divides none of the three), `phase_eq` ★ (`two_mul_choose_int` cast to
ℝ, `field_simp`, `ring`).

### 8.3 `Bridge` (§4.4, 4.6)
`sq_hi` ★★★, `cu_hi` ★★★ (§4.4: get (4.1) in ℤ from `tworun_val`; D := (a − c)·b^v + c; |D| ≤ m·b^v; the two
strict inequalities of `dig_of_approx` in ℤ by the factorisations −D·(mn + ab^L), −D·[…] and `nlinarith`/`calc`
with b^{L+v}·b³ ≤ bⁱ; then `Int`→`Nat` (`Int.toNat`, `zify`); the identification of `Z % Q` with the definition by
`pow_b_mod_sq`/`pow_b_mod_cube` (for the cube: cast `cubeNum` at k ≥ 0, `Nat.choose_two_right`); **riskiest lemmas
of the package for sheer length**; write one auxiliary lemma `tworun_D` with (4.1), (i), (ii), (iii) first);
`sq_lo` ★★, `cu_lo` ★★★ (§4.4: Z is an explicit product, so the hypotheses of `dig_of_approx` are equalities plus
c² < bⁱ, c³ < bⁱ; the congruence for `Z % Q` by `Nat.ModEq.cancel_right_of_coprime` with gcd(m², b^{i+1}) = 1; for
the cube work in ℤ with `inv_pow_cube` and `Int.emod_emod_of_dvd`); `lo_unit` ★, `lo_top` ★★, `lo_top1` ★★ (§4.6:
`tworun_mod`, `tworun_mod_sq`, `Nat.pow_mod`; dig(N, 0) = N % b, dig(N, 1) = N % b² / b by
`Nat.mod_mul_right_div_self`); `hi_top` ★★ (§4.6: `tworun_bounds` is not enough: use n ≥ b^L − b^v from
`tworun_val`; `Nat.div_eq_of_lt_le`); `sqHi_one`, `cubeDig_one`, `sqHi_top1`, `cubeDig_top1` ★★ (§4.6: write
b = m + 1, exhibit quotient and remainder of the polynomial division, `Nat.div_eq_of_lt_le`; for `cubeDig` first
`cubeNum` at k = 2 by `norm_num [cubeNum]`, then `Int.toNat` of a natural).

### 8.4 `Trig` (§5.1)
`fejer_tel` ★★ (induction on N; inner lemma Δ_N·(1 − cos x) = cos(Nx) − cos((N+1)x); `Finset.sum_Icc_succ_top`,
`Real.cos_add`, `ring`/`linear_combination`), `conj_tel` ★★ (induction on N with G_h; `Real.sin_add`, `Real.cos_add`
for (h ± 1)), `abs_sin_nat_mul_le` ★ (induction; `abs_add`, `abs_mul`, `Real.abs_cos_le_one`), `ct_nonneg` ★★
(two ranges of h; `Real.sin_two_pi_sub`-type reduction sin(hπ/b) = −sin((2b − h)π/b)), `ct_zero`, `ct_res` ★
(`Real.sin_pi_sub`), `ct_top` ★★ (sin(2π − 2y) = −2 sin y cos y; `Real.one_sub_sq_div_two_le_cos`; π² < 10),
`Psi_closed` ★★ ((F), (S′) and c_{2b−1} = 0 to extend the sum to `Icc 1 (2b−1)`; `Finset.mul_sum`,
`Finset.sum_add_distrib`; divide by sin(π/b) > 0), `Psi_zero` ★★ (from (F), (S′) at x = 0, or directly),
`Psi_nonpos` ★ (from `Psi_closed`: a product of a positive, a negative and `Psi` equals a nonnegative number),
`cos_lt_of_mem` ★ (`Real.cos_lt_cos_of_nonneg_of_le_pi`, `Real.cos_two_pi_sub`), `cos_lt_of_not_dvd` ★★
(d = b·q + r, `Real.cos_add_int_mul_two_pi`), `cos_lt_of_digit_ne` ★★ (§5.1 (ii); `Int.fract`, `Nat.floor` case
split t < y or y + 1 < t; periodicity).

### 8.5 `Expsum` (§5.2, 5.3)
`norm_ee_sub_one` ★ (`WeylTop.ee_eq` and `Complex.norm_exp_I_mul_ofReal_sub_one : ‖exp(I·x) − 1‖ = ‖2 sin(x/2)‖`), `norm_sum_ee_range` ★★ (`geom_sum_eq`, ee(kz) = ee(z)^k), `sum_ee_full_period` ★★ (ζ := ee(n/m);
ζ = 1 iff m | n (`ee` equals 1 exactly on integers: from `norm_ee_sub_one`, or `Complex.exp_eq_one_iff`); else
ζ^m = 1 and `geom_sum_eq`), `gauss_fejer` ★★★ (§5.2: `norm_sum_le`, `sq_sum_le_card_mul_sum_sq`,
`Finset.sum_le_sum_of_subset_of_nonneg` (range T ⊆ range m), `RCLike.mul_conj`/`Complex.sq_norm` to expand
‖R‖², `Finset.sum_comm`, `ee_mul_conj`, the real identity for g(u₁) − g(u₂), `sum_ee_full_period`; finish with
`Real.le_sqrt`/`sq_le_sq₀`; **riskiest of the module**), `Us_gauss` ★★ (`phase_eq` to match the shape of
`gauss_fejer`; m ∤ hX·d for 0 < |d| < T ≤ m by primality), `Us_res` ★★ (§5.3: the integer part X·k(k−1)/2 by
`two_mul_choose_int`; the double sum factors as S·conj S), `Us_le` ★ (`norm_sum_le`, `norm_ee`).

### 8.6 `Split` (§5.4, 5.5)
`median_split` ★★ (§5.4 with `Nat.find`; `Finset.filter`, `Finset.card_filter_add_card_filter_not`),
`majorant_unit` ★ (r := w.re, (w²).re = 2r² − 1 from ‖w‖ = 1; `nlinarith [sq_nonneg (r - 7/10), sq_nonneg (r + 7/10)]`),
`half_sample` ★★ (§5.5; `Complex.exists_norm_mul_eq_self`; `Complex.re_sum`; subset sum ≤ full sum of nonnegative
terms: `Finset.sum_le_sum_of_subset_of_nonneg`), `distInt_ge` ★★ (unfold `distInt`; z/m − round = (z − m·round)/m and
the integer z − m·round(z/m) has absolute value ≥ R + 1), `ap_sum` ★★ (§5.5; a_i = l + i·s − m·⌊·⌋ so
e(h·a_i/m) = e(h(l + is)/m); `Real.norm_exp_I_mul_ofReal_sub_one_le`; triangle inequality over i < T),
`ap_sum_small` ★ (`ap_sum`, `WeylTop.linear_sum_bound`, `distInt_ge`).

### 8.7 `Cert` (§5.6)
`mass` ★★ (§5.6 (4); expand ‖Σ_I e(−hα_i/b)‖² as a double sum of cosines; `Psi_zero`, `cos_lt_of_not_dvd`,
`Psi_nonpos`), `Vs_norm` ★★ (§5.6 (3); `ee_add`, `ee_intCast`, `Finset.sum_mul_sum`, `norm_mul`, conjugate),
`psi_expand` ★★★ (§5.6 (2): unfold `Psi`; cos(2πhθ) = Re(ee(hθ)); exchange the five sums; `Complex.re_sum`,
`Finset.mul_sum`; **riskiest of the module for bookkeeping**; define local abbreviations for U_s, V_s),
`cert` ★★★ (§5.6 (1), (5): `cubeDig_eq_floor`, `phase_not_int`, `cos_lt_of_digit_ne`, `Psi_nonpos`; split
`Icc 1 (2b−2)` at h = b − 1 and h = 2b − 2 (`Finset.add_sum_erase` twice, or filter by divisibility: for h in this
range, (b−1) ∣ h iff h = b − 1 or h = 2b − 2); `Us_gauss`, `Us_res`, `Us_le`, `mass`, `ct_nonneg`, `ct_zero`,
`ct_res`).

### 8.8 `Endgame` (§5.7, 5.8)
`TT_bounds` **proved**; `rho_bound` ★★ ((N1); r := √m, `Real.sq_sqrt`, `Real.le_sqrt`; the polynomial inequality is
in `Probe2.lean`), `cert_kappa` ★★ ((N2); from `cert`, `rho_bound`, `ct_top`; clear denominators once),
`dirichlet_big` ★★★ ((N3); τ₀ by `round`; `norm_sum_ee_range`; the cases |τ₀| = 8, |τ₀| ≥ 9; three numerical
patterns are in `Probe2.lean`; **riskiest of the module**), `half_ap_bound` ★★ ((N4); `half_sample` with
w i = ee(a_i/b), `ap_sum_small` twice, w² = ee(2a_i/b) by `ee_add`; b = (b − 1) + 1 in ℝ), `endgame_arith` ★★
(§5.8 step 3; bound σ first: 1 ≤ σ ≤ 7 from σ³ = h³τ² ≤ 392, then `interval_cases` on σ, τ (pattern compiled in
`Probe1.lean`); never `interval_cases` on the range ±250), `sq_ne_one`, `sq_mod_pos`, `res_facts` ★ (prime
divisibility; `Nat.Prime.dvd_mul`, `Nat.Prime.dvd_of_dvd_pow`, `Nat.mod_add_div`), `ap_inj` ★, `ap_rect_ge`,
`ap_rect_lt` ★★ (ℕ → ℤ: both sides are residues of the same integer; `Int.emod_emod_of_dvd`, `Int.emod_eq_of_lt`);
`norm_sum_ee_le`, `core`, `core_hi`, `core_lo` **proved**.

### 8.9 `Main`: `conj12_prime` **proved** (§4.8).

## 9. Milestones

- **S0 (skeleton; one runner, ≈ 15 min).** `~/research/leanc/conj12p/` from the snapshot as §7.0, a git repository,
  the integration-lock discipline of `knice`'s NOTES, `Check.lean`. Full build exit 0 (it is `logs/b07.log` of the
  scratch package). The skeleton needs no design work: the scratch package is the skeleton.
- **Legs (two at a time, each in its own clone `c12-<leg>`):**

| leg | modules / lemmas | est. proved lines | riskiest lemma | stands alone? |
|---|---|---|---|---|
| BRIDGE | `Bridge` (all 12) | 640 | `cu_hi` | with DIGITS: the reduction of a nice two-run number to digit formulas |
| CERT | `Cert` (all 4) | 420 | `psi_expand` | with TRIG, EXPSUM: **XII7 Corollary P1 in Lean** |
| DIGITS | `Digits` (19), `Forms` (10) | 680 | `sqLo_form` | yes (digit lemmas of general use) |
| ENDGAME | `Endgame` (11) | 530 | `dirichlet_big` | — |
| TRIG | `Trig` (13), `Split`: `median_split`, `majorant_unit`, `half_sample` | 470 | `Psi_closed` | yes (the minorant polynomial) |
| EXPSUM | `Expsum` (7), `Split`: `distInt_ge`, `ap_sum`, `ap_sum_small` | 480 | `gauss_fejer` | yes |

  Order, riskiest first: **round 1: BRIDGE, CERT; round 2: DIGITS, ENDGAME; round 3: TRIG, EXPSUM.** Six legs,
  about 3,200 proved lines (4,050 with statements and what is already proved); at the measured rate (300–900 lines
  per leg in 10–40 minutes) three rounds of under an hour each, plus one repair leg as contingency (a statement
  that needs a hypothesis added, §10.1 (1)), then the audit (axioms, `sorry`, the statement against his at the
  pinned commit) by an agent that did not write the proofs. **Estimate: 6 legs + 1 contingency, 3–4 hours of agent
  time; no human and no hardware dependency beyond eventeo.**
- **Fallback deliverables:** after round 1, nothing complete but the two riskiest groups are settled; after
  round 2, the bridge is complete in Lean (a nice two-run number has collision-free windows of the digit formulas)
  and `conj12_prime` depends only on `cert`'s ingredients; after round 3, everything.

## 10. Risks and open choices

### 10.1 Risks, most serious first

1. **A stated lemma is unprovable as stated in an untested corner** (the three false statements of the F5
   blueprint were of this kind). What was done against it: every statement was tested with exactly its hypotheses
   (including a = c, c = 0, v = 0 where allowed, T = 0, empty I, m = 1, 2, composite m where no primality is
   assumed), and the four compositions (`conj12_prime`, `core`, `core_hi`, `core_lo`) are proved in Lean from the
   statements, so no interface hypothesis is missing. What remains: the analytic statements (`cert`, `cert_kappa`,
   `dirichlet_big`, `half_ap_bound`) can be tested at full scale only through their ingredients and their true
   values, not by brute force over all data. Rule for legs: add the
   hypothesis to the statement, prove it at the use site (every use has b ≥ 2²⁴, m prime, 2 ≤ x ≤ m − 2), record it;
   never weaken a conclusion.
2. **`sq_hi`, `cu_hi`** (and `cu_lo`): long inequalities between powers in ℕ/ℤ, where `omega` does not apply.
   Mitigation: the proofs of §4.4 use only products of the four bounds |D| ≤ m·b^v, mn < m·b^L, a ≤ m, b^{L+v}·b³ ≤ bⁱ;
   state each as a `have` in ℤ and combine with `mul_le_mul`; do the exponent bookkeeping (i + 1 + k = 2L) once by
   `obtain ⟨j, rfl⟩ : ∃ j, u = k + 4 + j`.
3. **`psi_expand`, `cert`**: five nested finite sums with a real part. Mitigation: prove the pointwise identity
   first (one quadruple, one h), then `Finset.sum_comm` under binders; keep everything unnormalised (as stated).
4. **`dirichlet_big`**: the only lemma with real numerics on sin/cos at a non-trivial angle. Mitigation: the three
   numerical patterns it needs compile in `Probe2.lean`; margins are 8 % (|τ| ≥ 9) and 0.5 % (T·sin(8π/m) ≥ 1.25,
   true 1.2566): `Real.pi_gt_d4` gives 1.2565, and even π > 3.14 would give 1.2559.
5. **Margins of the constants** (all at b = 2²⁴, the worst case): `rho_bound` 0.39063 vs 0.393 (0.6 %);
   `cert_kappa` 0.607 − 10⁻⁷ vs 0.606; kernel 0.5898 ≤ 0.6 < 0.606; half-sample 0.7612 vs 0.77, 0.77² = 0.5929 < 0.606.
   All four constants live in `Endgame` (one leg owns them). They may be re-chosen as C_ρ, C_κ, C_D, C_P subject to
   (1 − C_ρ − 12/b³)/(1 + 2/b) ≥ C_κ, C_D < C_κ, C_P² < C_κ, against the true values 0.39063, 0.5728 (0.5898 by the
   route of (N3)) and 0.7612; `core` uses only the last two inequalities.
6. **Elaboration**: `interval_cases` on wide ranges, `norm_num` on 2²⁴-sized literals inside `nlinarith` goals
   (keep 16777215 ≤ m as a hypothesis and derive 4095 ≤ √m once), `decide` on anything involving `Nat.Prime`.
7. **The pinned statement.** `conj12_prime` is a new statement (his file has only `conj12`); the audit compares
   its hypotheses with `Niceness.conj12`'s one by one (they are the same eight, plus the base hypotheses, and the
   conclusion ¬ Nice is `conj12`'s conclusion for b ≠ 10).

### 10.2 Open choices (the director's)

- **B = 2²⁴** (designed) or lower: about 15.2·10⁶ with re-chosen rational constants (margins ≈ 0.01, no new lemma);
  14,287,923 only with exact constants (about one more leg; margin 1.5·10⁻⁸ in the binding condition). With
  B = 2²⁴ the exact computation of XII7 §4 has to be extended to the 150,299 primes 14,287,922 ≤ m ≤ 2²⁴ − 2 (the
  existing run covers 458,509 primes; same program, one third more work) for Theorem P to keep its range.
- **m = G·M.** `gauss_fejer` is stated for any modulus (free). `cert` is stated for prime m. A certificate in the
  form (i) of XII7 Theorem 1 for G ≥ 2 would add about 100 lines to `Cert` and nothing else; it is not designed,
  because nothing in Lean would use it (XII7 §5: the certificate does not close the classes for G ≥ 2).
- **`a ≠ c`** can be dropped from the statement at no cost (observation 7): the theorem then includes Dan's
  repdigit theorem for these bases. Kept, to match the target.
- **Dependency on `WeylTop`** (seven small lemmas and `linear_sum_bound`): inline them (≈ 80 lines) if the package
  should depend on Mathlib and his package only.
- **`cu_lo` for every i ≥ 0** (true, observation 2) is not needed and not designed.

### 10.3 What would change the architecture

- Lowering B to the written 14,287,923: `Endgame` only (exact κ, Λ*, a sinc monotonicity lemma, √2); the other
  modules are independent of B.
- Replacing the explicit polynomial by Mathlib's Poisson summation: `Trig` and `Cert`; not recommended.
- A theorem for composite m: a different endgame (classes, middle segments); `Digits`, `Forms`, `Bridge`, `Trig`,
  `Expsum` (general modulus), `Split` would be reusable as they are.

## Appendix A. Pitfalls met in the scratch package

1. A natural `k` passed to `cubeDig b x k` arrives as `((k : ℕ) : ℤ)`; a lemma stated with the literal `2 : ℤ` does
   not rewrite it. `cubeDig_one`, `cubeDig_top1` are stated with `((2 : ℕ) : ℤ)` (found by compiling `Main`).
2. After instantiating a lemma with `fun` arguments (as `core` does with `cert_kappa`), hypotheses contain
   β-redexes: `beta_reduce at h` before `nlinarith`; restate with `have h' : … := h` before `rw`.
3. `omega` proves the cast identities `((T + 1 + k' - k'' : ℕ) : ℤ) = (T : ℤ) + 1 + k' - k''` from the bounds in
   context, and all the index side conditions of `Main` (hypotheses `TT_bounds`, `nice_five`, the lengths).
4. Lake 5.0.0 has no `-j`: a bare `lake build` starts several Lean processes. Build module by module (`build.sh`).
5. `Real.sin_gt_sub_cube` in this Mathlib is `0 < x → x - x ^ 3 / 6 < Real.sin x` (no upper bound on x, constant 6).
6. Names that do **not** exist in this Mathlib (with what to use): `Nat.digits_len` (`Nat.length_digits`),
   `Nat.digits_length_le_iff_lt_base_pow` (`Nat.digits_length_le_iff`), `Nat.lt_digits_length_iff_base_pow_le`
   (`Nat.lt_digits_length_iff`), `Nat.digits_lt_base_pow_iff` (same two), `Nat.ofDigits_replicate` (induction with
   `Nat.ofDigits_cons`), `Nat.div_mod_eq_mod_mul_div` (`Nat.mod_mul_right_div_self`),
   `Real.cos_lt_one_sub_sq_div`, `Real.cos_sq_half`, `Real.sin_pi_div_five` (use `Real.cos_bound`;
   `Real.cos_pi_div_five` exists), `Finset.filter_card_add_filter_neg_card_eq_card`
   (`Finset.card_filter_add_card_filter_not`), `Finset.inner_mul_le_norm_mul_norm` (`sq_sum_le_card_mul_sum_sq`,
   `Finset.sum_mul_sq_le_sq_mul_sq`), `Nat.Prime.eq_one_of_self_dvd`, `Int.gcd_eq_one_iff_coprime`,
   `Real.tsum_eq_tsum_fourierIntegral_of_rpow_decay` (`Real.tsum_eq_tsum_fourier_of_rpow_decay`).
7. `if_pos`, `dif_pos`, `push_neg` are deprecated in this Lean (see `LEAN7/NOTES.md`); the skeleton does not use
   them.

## Appendix B. What compiles with proofs (build `logs/b07.log`, `logs/check-02.log`)

Proved (no `sorry` in the proof; they depend on `sorry` lemmas of the other modules, so `#print axioms` shows
`sorryAx`): `nice_five` (Digits); `TT_bounds`, `norm_sum_ee_le`, **`core`**, **`core_hi`**, **`core_lo`** (Endgame);
**`conj12_prime`** (Main; `Check.lean` type-ascribes it to the target statement with the numeral 16777216).
Proved outside the library, to fix methods (`Probe1.lean`, `Probe2.lean`): the finite check σ³ = τ², |τ| ≤ 7 ⇒ σ = 1;
cos(π/10) ≤ 0.96; 1600(r² + 1)r ≤ 0.393(r² − 68)² for r ≥ 4095; 4095 ≤ √m for m ≥ 16,777,215; T·sin(9π/m) ≥ 1.3.
Everything else is stated with `sorry`.

## Appendix C. Every definition and statement (extracted from `F12/scratch-12-snapshot/F12/*.lean` by `F12/extract_statements.py`; proofs omitted)

### C.1 `F12.Defs` (0 statements, 0 with `sorry`)

```lean
/-- the base threshold `B = 2^24` -/
def BB : ℕ := 16777216

/-- the half-length of the two windows: `20 T + 50 ≤ b ≤ 20 T + 69` -/
def TT (b : ℕ) : ℕ := (b - 50) / 20

/-- High square digit: digit `k + 1` after the point of `(x/m)²` (`m = b - 1`); it is the digit of
`n²` at position `2L - 1 - k` when `n` begins with `u ≥ k + 4` digits `x`. -/
def sqHi (b x k : ℕ) : ℕ := b * ((x ^ 2 * (1 + k * (b - 1))) % (b - 1) ^ 2) / (b - 1) ^ 2

/-- Low square digit: digit `i` of the `b`-adic number `x²/m²`; it is the digit of `n²` at position
`i ≥ 2` when `n` ends with more than `i` digits `x`. -/
def sqLo (b x i : ℕ) : ℕ := b * ((x ^ 2 * (i * (b - 1) + (b - 2))) % (b - 1) ^ 2) / (b - 1) ^ 2

/-- Numerator of the cube phase: `x³ (m² C(k,2) + m k + 1)`, `k ∈ ℤ` (`k (k-1)` is even, the
division is exact). -/
def cubeNum (m x : ℕ) (k : ℤ) : ℤ := (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * (k * (k - 1) / 2) + m * k + 1)

/-- Cube digit at position `k ∈ ℤ`: `⌊b {cubeNum / m³}⌋`.  High end: `k ≥ 0` is digit `k + 1` after
the point of `(x/m)³`.  Low end: `k = -i - 1` is digit `i` of the `b`-adic number `-x³/m³`. -/
def cubeDig (b x : ℕ) (k : ℤ) : ℕ :=
  b * (cubeNum (b - 1) x k % (((b - 1 : ℕ) : ℤ)) ^ 3).toNat / (b - 1) ^ 3

/-- the cube phase as a real number -/
noncomputable def phase (m x : ℕ) (k : ℤ) : ℝ := (cubeNum m x k : ℝ) / (m : ℝ) ^ 3

/-- Coefficient of the minorant polynomial at frequency `h ≥ 0`:
`((2b - h) + sin(πh/b)/sin(π/b)) / (4b²)`. -/
noncomputable def ct (b h : ℕ) : ℝ :=
  (((2 * b : ℝ) - h) + Real.sin (Real.pi * h / b) / Real.sin (Real.pi / b)) / (4 * (b : ℝ) ^ 2)

/-- The minorant polynomial `Ψ(θ) = c₀ + 2 Σ_{h=1}^{2b-2} c_h cos(2πhθ)`. -/
noncomputable def Psi (b : ℕ) (θ : ℝ) : ℝ :=
  ct b 0 + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h * Real.cos (2 * Real.pi * h * θ)
```

### C.2 `F12.Digits` (20 statements, 19 with `sorry`)

```lean
/-- **Digit by approximation.** If `|Q N - Z b^(i+1)| < b^i` and `Q ∤ b Z`, the digit of `N` at
position `i` is `⌊b (Z mod Q) / Q⌋`. -/
theorem dig_of_approx {b Q N i Z : ℕ} (hb : 2 ≤ b) (hQ : 0 < Q) (hZ : ¬ Q ∣ b * Z)
    (h1 : Q * N < Z * b ^ (i + 1) + b ^ i) (h2 : Z * b ^ (i + 1) < Q * N + b ^ i) :
    Niceness.dig b N i = b * (Z % Q) / Q

theorem pow_b_mod_sq (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m [MOD m ^ 2]

theorem pow_b_mod_cube (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m + k.choose 2 * m ^ 2 [MOD m ^ 3]

/-- `((k+1) m - 1) b^(k+1) ≡ -1 (mod m²)` -/
theorem inv_pow_sq (m k : ℕ) (hm : 1 ≤ m) :
    (k * m + (m - 1)) * (m + 1) ^ (k + 1) + 1 ≡ 0 [MOD m ^ 2]

/-- `(m² C(-k-1, 2) + m (-k-1) + 1) b^(k+1) ≡ 1 (mod m³)` -/
theorem inv_pow_cube (m k : ℕ) :
    ((m : ℤ) ^ 2 * ((-(k : ℤ) - 1) * (-(k : ℤ) - 1 - 1) / 2) + m * (-(k : ℤ) - 1) + 1)
      * ((m : ℤ) + 1) ^ (k + 1) ≡ 1 [ZMOD (m : ℤ) ^ 3]

/-- `k (k - 1) / 2` is exact in `ℤ`. -/
theorem two_mul_choose_int (k : ℤ) : 2 * (k * (k - 1) / 2) = k * (k - 1)

/-- `m n = a b^L - (a - c) b^v - c`, `L = u + v` -/
theorem tworun_val {b n u v a c : ℕ} (hb : 2 ≤ b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - ((a : ℤ) - c) * (b : ℤ) ^ v - c

theorem tworun_bounds {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    b ^ (u + v - 1) ≤ n ∧ n < b ^ (u + v)

/-- the lowest digit of a two-run number -/
theorem tworun_mod {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b = c

/-- the two lowest digits of a two-run number -/
theorem tworun_mod_sq {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b ^ 2 = c * (b + 1)

theorem len_sq_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    2 * L - 1 ≤ Niceness.len b (n ^ 2)

theorem len_sq_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 2) ≤ 2 * L

theorem len_cu_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    3 * L - 2 ≤ Niceness.len b (n ^ 3)

theorem len_cu_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 3) ≤ 3 * L

/-- a nonzero digit sits below the length -/
theorem lt_len_of_dig_ne_zero {b N i : ℕ} (hb : 2 ≤ b) (h : Niceness.dig b N i ≠ 0) :
    i < Niceness.len b N

theorem nice_len {b n : ℕ} (h : Niceness.Nice b n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b

/-- a digit of the square is not a digit of the cube -/
theorem nice_cross {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 3)) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 3) j

theorem nice_sq_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 2)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 2) j

theorem nice_cu_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 3)) (hj : j < Niceness.len b (n ^ 3)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 3) i ≠ Niceness.dig b (n ^ 3) j

/-- a nice number with `L` digits has `b ≤ 5 L` -/
theorem nice_five {b n L : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) (h2 : n < b ^ L) : b ≤ 5 * L
  -- proved in the scratch package (from the statements above)
```

### C.3 `F12.Forms` (10 statements, 10 with `sorry`)

```lean
theorem sqHi_lt {b x k : ℕ} (hb : 2 ≤ b) : sqHi b x k < b

theorem sqLo_lt {b x i : ℕ} (hb : 2 ≤ b) : sqLo b x i < b

theorem cubeDig_lt {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) : cubeDig b x k < b

/-- XII5 Lemma 1(b): with `x² = q m + s`, `(sqHi k + s) mod b = (q + (k+1) s) mod m`. -/
theorem sqHi_form {b x k : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (sqHi b x k + x ^ 2 % (b - 1)) % b
      = (x ^ 2 / (b - 1) + (k + 1) * (x ^ 2 % (b - 1))) % (b - 1)

/-- XII5 Lemma 1(a) (positions `i ≥ 2` are the ones used): with `x² = q m + s`,
`sqLo i = ((i s + (m - 1 - q)) mod m + s + 1) mod b`. -/
theorem sqLo_form {b x i : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    sqLo b x i
      = ((i * (x ^ 2 % (b - 1)) + (b - 2 - x ^ 2 / (b - 1))) % (b - 1) + x ^ 2 % (b - 1) + 1) % b

/-- the square digits in the form used by the certificate: `y ≡ A + (l₀ + p s) mod m (mod b)` -/
theorem sqHi_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqHi b x p : ℤ) - (-((x ^ 2 % (b - 1) : ℕ) : ℤ)
      + (((x ^ 2 / (b - 1) + x ^ 2 % (b - 1)) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ))

theorem sqLo_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqLo b x (p + 1) : ℤ) - ((((x ^ 2 % (b - 1) : ℕ) : ℤ) + 1)
      + (((x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1))) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ))

theorem cubeDig_eq_floor {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) :
    cubeDig b x k = ⌊(b : ℝ) * Int.fract (phase (b - 1) x k)⌋₊

/-- `b · phase` is never an integer (so a phase never sits on the boundary of a digit cell) -/
theorem phase_not_int {b x : ℕ} (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (k z : ℤ) :
    (b : ℝ) * phase (b - 1) x k ≠ z

/-- the phase is a real quadratic polynomial in `k` -/
theorem phase_eq (m x : ℕ) (hm : 0 < m) (k : ℤ) :
    phase m x k = (x : ℝ) ^ 3 * ((k : ℝ) * (k - 1) / 2) / m + (x : ℝ) ^ 3 / (m : ℝ) ^ 2 * k
      + (x : ℝ) ^ 3 / (m : ℝ) ^ 3
```

### C.4 `F12.Bridge` (12 statements, 12 with `sorry`)

```lean
/-- High square digits: position `2L - 1 - k` of `n²`, for `k + 4 ≤ u`. -/
theorem sq_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 4 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1 - k) = sqHi b a k

/-- High cube digits: position `3L - 1 - k` of `n³`, for `k + 5 ≤ u`. -/
theorem cu_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 5 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) (3 * (u + v) - 1 - k) = cubeDig b a k

/-- Low square digits: position `i` of `n²`, for `2 ≤ i < v`. -/
theorem sq_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 2 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) i = sqLo b c i

/-- Low cube digits: position `i` of `n³`, for `3 ≤ i < v`. -/
theorem cu_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 3 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) i = cubeDig b c (-(i : ℤ) - 1)

/-- `c ∈ {0, 1}`: the unit digits of `n²` and `n³` are equal. -/
theorem lo_unit {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c ≤ 1) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = Niceness.dig b (n ^ 3) 0

/-- `c = m`, `v ≥ 2`: the two lowest digits of `n³` are both `m`. -/
theorem lo_top {b n u v a : ℕ} (hb : 3 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 1) ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) 0 = b - 1 ∧ Niceness.dig b (n ^ 3) 1 = b - 1

/-- `c = m - 1`, `v ≥ 2`: the two lowest digits of `n²` are both `4`. -/
theorem lo_top1 {b n u v a : ℕ} (hb : 6 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 2) ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = 4 ∧ Niceness.dig b (n ^ 2) 1 = 4

/-- `a = m`, `u ≥ 2`: the leading digits of `n²` and of `n³` are both `m`. -/
theorem hi_top {b n u v c : ℕ} (hb : 3 ≤ b) (hu : 2 ≤ u) (hc : c < b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u (b - 1)) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1) = b - 1 ∧
      Niceness.dig b (n ^ 3) (3 * (u + v) - 1) = b - 1

theorem sqHi_one {b : ℕ} (hb : 6 ≤ b) : sqHi b 1 1 = 1

theorem cubeDig_one {b : ℕ} (hb : 6 ≤ b) : cubeDig b 1 ((2 : ℕ) : ℤ) = 1

theorem sqHi_top1 {b : ℕ} (hb : 6 ≤ b) : sqHi b (b - 2) 4 = 2

theorem cubeDig_top1 {b : ℕ} (hb : 6 ≤ b) : cubeDig b (b - 2) ((2 : ℕ) : ℤ) = 2
```

### C.5 `F12.Trig` (13 statements, 13 with `sorry`)

```lean
/-- Fejér telescoping: `(N + 2 Σ_{h=1}^{N-1} (N - h) cos(hx)) (1 - cos x) = 1 - cos(Nx)`. -/
theorem fejer_tel (N : ℕ) (x : ℝ) :
    ((N : ℝ) + 2 * ∑ h ∈ Icc 1 (N - 1), ((N : ℝ) - h) * cos (h * x)) * (1 - cos x)
      = 1 - cos (N * x)

/-- Conjugate telescoping:
`2 Σ_{h=1}^{N-1} sin(hy) cos(hx) (cos x - cos y) = sin((N-1)y) cos(Nx) - sin(Ny) cos((N-1)x) + sin y`. -/
theorem conj_tel (N : ℕ) (hN : 1 ≤ N) (x y : ℝ) :
    (2 * ∑ h ∈ Icc 1 (N - 1), sin (h * y) * cos (h * x)) * (cos x - cos y)
      = sin (((N : ℝ) - 1) * y) * cos (N * x) - sin (N * y) * cos (((N : ℝ) - 1) * x) + sin y

/-- `|sin(t α)| ≤ t sin α` for a natural `t` and `0 ≤ α ≤ π`. -/
theorem abs_sin_nat_mul_le (t : ℕ) {α : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ π) :
    |sin (t * α)| ≤ t * sin α

theorem ct_nonneg {b h : ℕ} (hb : 2 ≤ b) (hh : h ≤ 2 * b) : 0 ≤ ct b h

theorem ct_zero {b : ℕ} (hb : 2 ≤ b) : ct b 0 = 1 / (2 * (b : ℝ))

/-- the resonant coefficient is exactly `(b + 2)/(4b²)` -/
theorem ct_res {b : ℕ} (hb : 2 ≤ b) : ct b (b - 1) = ((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)

theorem ct_top {b : ℕ} (hb : 2 ≤ b) : ct b (2 * b - 2) ≤ 3 / (b : ℝ) ^ 4

theorem Psi_zero {b : ℕ} (hb : 2 ≤ b) : Psi b 0 = 1

/-- the closed form of `Ψ`, multiplied out -/
theorem Psi_closed {b : ℕ} (hb : 2 ≤ b) (θ : ℝ) :
    4 * (b : ℝ) ^ 2 * Psi b θ * (1 - cos (2 * π * θ)) * (cos (2 * π * θ) - cos (π / b))
      = (1 - cos (4 * π * b * θ)) * (1 - cos (π / b))

/-- **the minorant property** -/
theorem Psi_nonpos {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h : cos (2 * π * θ) < cos (π / b)) :
    Psi b θ ≤ 0

/-- `cos t < cos(π/b)` for `π/b < t < 2π - π/b` -/
theorem cos_lt_of_mem {b : ℕ} (hb : 2 ≤ b) {t : ℝ} (h1 : π / b < t) (h2 : t < 2 * π - π / b) :
    cos t < cos (π / b)

/-- an integer not divisible by `b` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {d : ℤ} (hd : ¬ (b : ℤ) ∣ d) :
    cos (2 * π * ((d : ℝ) / b)) < cos (π / b)

/-- a phase whose digit is not `y` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_digit_ne {b y : ℕ} {φ : ℝ} (hb : 2 ≤ b) (hy : y < b)
    (hint : ∀ z : ℤ, (b : ℝ) * φ ≠ z) (hne : ⌊(b : ℝ) * Int.fract φ⌋₊ ≠ y) :
    cos (2 * π * (φ - ((y : ℝ) + 1 / 2) / b)) < cos (π / b)
```

### C.6 `F12.Expsum` (7 statements, 7 with `sorry`)

```lean
/-- `|e(t) - 1| = 2 |sin πt|` -/
theorem norm_ee_sub_one (t : ℝ) : ‖ee t - 1‖ = 2 * |Real.sin (Real.pi * t)|

/-- the Dirichlet kernel in modulus -/
theorem norm_sum_ee_range (T : ℕ) (z : ℝ) (hz : Real.sin (Real.pi * z) ≠ 0) :
    ‖∑ k ∈ range T, ee (k * z)‖ = |Real.sin (Real.pi * T * z)| / |Real.sin (Real.pi * z)|

/-- orthogonality over a full period -/
theorem sum_ee_full_period {m : ℕ} (hm : 0 < m) (n : ℤ) :
    ∑ k ∈ range m, ee ((n : ℝ) * k / m) = if (m : ℤ) ∣ n then (m : ℂ) else 0

/-- **Gauss bound for the Fejér-weighted quadratic sum** (XII5 Lemma 8(i), in the form of
XII7 Theorem 1, Remark (b)): if `m ∤ c d` for `0 < |d| < T`, the double sum over
`u = k₀ + k' - k''` of `e(c u(u-1)/(2m) + βu + γ)` is at most `T √m` in modulus.  No primality:
for `m = G M`, `M` prime, `M ∤ c`, `T ≤ M` the hypothesis holds. -/
theorem gauss_fejer {m T : ℕ} (hm : 0 < m) (hT : T ≤ m) {c : ℤ}
    (hc : ∀ d : ℤ, 0 < |d| → |d| < T → ¬ (m : ℤ) ∣ c * d) (β γ : ℝ) (k₀ : ℤ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T,
        ee ((c : ℝ) * (((k₀ + k' - k'' : ℤ) : ℝ) * (((k₀ + k' - k'' : ℤ) : ℝ) - 1) / 2) / m
          + β * ((k₀ + k' - k'' : ℤ) : ℝ) + γ)‖ ≤ T * Real.sqrt m

/-- non-resonant frequencies of the cube phase -/
theorem Us_gauss {b x T : ℕ} (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (hT : T ≤ b - 1) (k₀ : ℤ)
    {h : ℕ} (hh : ¬ (b - 1) ∣ h) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))‖
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ)

/-- the resonant frequency `h = m`: the sum is a squared Dirichlet kernel at `x³/m` -/
theorem Us_res {b x T : ℕ} (hb : 2 ≤ b) (k₀ : ℤ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee (((b - 1 : ℕ) : ℝ) * phase (b - 1) x (k₀ + k' - k''))‖
      = ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2

/-- the trivial bound -/
theorem Us_le (m x T : ℕ) (k₀ : ℤ) (h : ℕ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase m x (k₀ + k' - k''))‖ ≤ (T : ℝ) ^ 2
```

### C.7 `F12.Split` (6 statements, 6 with `sorry`)

```lean
/-- **Median split** (XII5 Lemma 4, without distinctness and with `|I|, |J| ≥ T/2` only). -/
theorem median_split (T : ℕ) (a b : ℕ → ℕ) :
    ∃ I J : Finset ℕ, I ⊆ range T ∧ J ⊆ range T ∧ T ≤ 2 * I.card ∧ T ≤ 2 * J.card ∧
      ((∀ i ∈ I, ∀ j ∈ J, b j ≤ a i) ∨ (∀ i ∈ I, ∀ j ∈ J, a i < b j))

/-- the pointwise majorant behind the half-sample lemma, `β = 7/10` -/
theorem majorant_unit {w : ℂ} (hw : ‖w‖ = 1) :
    w.re ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re ∧
      0 ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re

/-- **Half-sample lemma** (XII7 Lemma H with `β = 7/10` in place of `1/√2`): a sub-sum of unit
vectors is controlled by the first two moments of the whole sample. -/
theorem half_sample (T : ℕ) (w : ℕ → ℂ) (hw : ∀ i, ‖w i‖ = 1) {I : Finset ℕ} (hI : I ⊆ range T) :
    ‖∑ i ∈ I, w i‖ ≤ 99 / 280 * T + 1 / 2 * ‖∑ i ∈ range T, w i‖
      + 5 / 28 * ‖∑ i ∈ range T, w i ^ 2‖

/-- if no integer within `R` of `z` is divisible by `m`, then `‖z/m‖ ≥ (R+1)/m` -/
theorem distInt_ge {m : ℕ} (hm : 0 < m) {z : ℤ} {R : ℕ}
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ z - r) :
    ((R : ℝ) + 1) / m ≤ distInt ((z : ℝ) / m)

/-- **XII7 Lemma S**: the progression `(l + i s) mod m`, read on the circle `ℝ/bℤ`, `b = m + 1`:
its `h`-th moment is a geometric sum up to `2πhT/b`. -/
theorem ap_sum {m T : ℕ} (hm : 2 ≤ m) (l s h : ℕ) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖
        + 2 * Real.pi * h * T / ((m : ℝ) + 1)

theorem ap_sum_small {m T : ℕ} (hm : 2 ≤ m) (l s h R : ℕ)
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ (h : ℤ) * s - r) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ (m : ℝ) / (2 * ((R : ℝ) + 1)) + 2 * Real.pi * h * T / ((m : ℝ) + 1)
```

### C.8 `F12.Cert` (4 statements, 4 with `sorry`)

```lean
/-- the mass lemma (XII5 Lemma 5): `Σ_{h=1}^{2b-2} c_h |Σ_{i∈I} e(-h α_i / b)|² ≤ |I|/2` -/
theorem mass {b : ℕ} (hb : 2 ≤ b) (I : Finset ℕ) (α : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b) :
    ∑ h ∈ Icc 1 (2 * b - 2), ct b h * ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ ^ 2
      ≤ (I.card : ℝ) / 2

/-- the rectangle sum factorises in modulus -/
theorem Vs_norm {b : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (α β : ℕ → ℕ) (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j)) (h : ℕ) :
    ‖∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))‖
      = ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ * ‖∑ j ∈ J, ee (-((h : ℝ) * (β j : ℝ) / b))‖

/-- expansion of the averaged minorant into frequencies -/
theorem psi_expand {b x T : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (Y : ℕ → ℕ → ℕ) (k₀ : ℤ) :
    ∑ i ∈ I, ∑ j ∈ J, ∑ k' ∈ range T, ∑ k'' ∈ range T,
        Psi b (phase (b - 1) x (k₀ + k' - k'') - ((Y i j : ℝ) + 1 / 2) / b)
      = ct b 0 * (I.card * J.card * (T : ℝ) ^ 2)
        + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h *
            (ee (-((h : ℝ) / (2 * b))) * (∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b)))
              * ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))).re

/-- **The certificate** (XII7 Corollary P1 before division). -/
theorem cert {b x T : ℕ} (hb : 4 ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (hT : T ≤ b - 1)
    (I J : Finset ℕ) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < T, ∀ k'' < T, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    (I.card * J.card * (T : ℝ) ^ 2) / (2 * b)
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ) * ((I.card : ℝ) + J.card) / 2
        + 2 * (((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)) * ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖
            * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
            * ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
        + 2 * ct b (2 * b - 2) * (I.card * J.card * (T : ℝ) ^ 2)
```

### C.9 `F12.Endgame` (16 statements, 11 with `sorry`)

```lean
theorem TT_bounds {b : ℕ} (hb : BB ≤ b) : 20 * TT b + 50 ≤ b ∧ b ≤ 20 * TT b + 69
  -- proved in the scratch package (from the statements above)

/-- (K3) the non-resonant mass: `4 b √m ≤ 0.393 T²` -/
theorem rho_bound {b : ℕ} (hb : BB ≤ b) :
    4 * (b : ℝ) * Real.sqrt ((b - 1 : ℕ) : ℝ) ≤ 393 / 1000 * (TT b : ℝ) ^ 2

/-- (K4) from the certificate to `κ₀ = 0.606` -/
theorem cert_kappa {b x : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (I J : Finset ℕ) (hI : TT b ≤ 2 * I.card) (hJ : TT b ≤ 2 * J.card) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < TT b, ∀ k'' < TT b, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    606 / 1000 * (I.card * J.card * (TT b : ℝ) ^ 2)
      ≤ ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖ * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
          * ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2

/-- (K5, K6) the Dirichlet kernel away from the seven smallest residues (XII7 Lemma D and
conditions (C1), (C2), with `|τ| ≤ 7`) -/
theorem dirichlet_big {b x : ℕ} (hb : BB ≤ b)
    (hX : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ) :
    ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ 6 / 10 * (TT b : ℝ) ^ 2

/-- (K7) a half-sample of the progression `(l + i s) mod m` on the circle `ℝ/bℤ` when neither `s`
nor `2s` has a residue of absolute value `≤ 250` (XII7 Corollary V, condition (C3)) -/
theorem half_ap_bound {b : ℕ} (hb : BB ≤ b) (l s : ℕ) {I : Finset ℕ} (hI : I ⊆ range (TT b))
    (hI2 : TT b ≤ 2 * I.card)
    (h1 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (s : ℤ) - r)
    (h2 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ 2 * (s : ℤ) - r) :
    ‖∑ i ∈ I, ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b)‖ ≤ 77 / 100 * I.card

/-- (K8, XII7 Lemma Z in the form used) two small residues force `s ≡ 1` -/
theorem endgame_arith {m : ℕ} (hm : m.Prime) (hm' : 16777215 ≤ m) {s : ℕ} {X τ σ : ℤ} {h : ℕ}
    (hh : h = 1 ∨ h = 2) (hsX : (m : ℤ) ∣ (s : ℤ) ^ 3 - X ^ 2) (hX : ¬ (m : ℤ) ∣ X)
    (hτ : |τ| ≤ 7) (hτ' : (m : ℤ) ∣ X - τ) (hσ : |σ| ≤ 250) (hσ' : (m : ℤ) ∣ (h : ℤ) * s - σ) :
    (m : ℤ) ∣ (s : ℤ) - 1

/-- a digit `2 ≤ x ≤ m - 2` does not have `x² ≡ 1 (mod m)`, `m` prime -/
theorem sq_ne_one {m x : ℕ} (hm : m.Prime) (hx2 : 2 ≤ x) (hxm : x + 2 ≤ m) :
    ¬ (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) - 1

theorem sq_mod_pos {m x : ℕ} (hm : m.Prime) (hx1 : 1 ≤ x) (hxm : x < m) : 0 < x ^ 2 % m

/-- `s = x² mod m` and `X = x³`: `s³ ≡ X²`, and `m ∤ X` -/
theorem res_facts {m x : ℕ} (hm : m.Prime) (hx : ¬ m ∣ x) :
    (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) ^ 3 - ((x : ℤ) ^ 3) ^ 2 ∧ ¬ (m : ℤ) ∣ (x : ℤ) ^ 3

/-- the progression is injective on a window of length `≤ m` -/
theorem ap_inj {m T s : ℕ} (hm : m.Prime) (hs : ¬ m ∣ s) (hT : T ≤ m) (l : ℕ) :
    ∀ i < T, ∀ i' < T, (l + i * s) % m = (l + i' * s) % m → i = i'

/-- the square position `T + i - j` on the rectangle, without wrap -/
theorem ap_rect_ge {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (0 + j * s) % m ≤ (l₀ + T * s + i * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ)

/-- the square position `T + i - j` on the rectangle, with wrap -/
theorem ap_rect_lt {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (l₀ + T * s + i * s) % m < (0 + j * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ)

theorem norm_sum_ee_le (I : Finset ℕ) (f : ℕ → ℝ) : ‖∑ i ∈ I, ee (f i)‖ ≤ (I.card : ℝ)
  -- proved in the scratch package (from the statements above)

/-- **The core theorem.** Square digits `y p`, `1 ≤ p < 2T`, in arithmetic progression modulo `m`
with step `x² mod m`, and the cube digits of `x` on any window `k₀ + k' - k''`, `k', k'' < T`,
have a common value. -/
theorem core {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b)
    (A : ℤ) (l₀ : ℕ) (y : ℕ → ℕ) (k₀ : ℤ)
    (hy : ∀ p, 1 ≤ p → p < 2 * TT b → y p < b ∧
      (b : ℤ) ∣ (y p : ℤ) - (A + (((l₀ + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ))) :
    ∃ p k' k'', 1 ≤ p ∧ p < 2 * TT b ∧ k' < TT b ∧ k'' < TT b ∧
      cubeDig b x (k₀ + k' - k'') = y p
  -- proved in the scratch package (from the statements above)

/-- high end: a square digit `k_s + 1 ∈ [2, 2T]` and a cube digit `k_c + 1 ∈ [3, 2T + 1]` after the
point coincide -/
theorem core_hi {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ p k : ℕ, 1 ≤ p ∧ p < 2 * TT b ∧ 2 ≤ k ∧ k ≤ 2 * TT b ∧ sqHi b x p = cubeDig b x k
  -- proved in the scratch package (from the statements above)

/-- low end: a square digit at position `i ∈ [2, 2T]` and a cube digit at position
`i' ∈ [3, 2T + 1]` coincide -/
theorem core_lo {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ i i' : ℕ, 2 ≤ i ∧ i ≤ 2 * TT b ∧ 3 ≤ i' ∧ i' ≤ 2 * TT b + 1 ∧
      sqLo b x i = cubeDig b x (-(i' : ℤ) - 1)
  -- proved in the scratch package (from the statements above)
```

### C.10 `F12.Main` (1 statements, 0 with `sorry`)

```lean
theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
  -- proved in the scratch package (from the statements above)
```

## Appendix D. Mathlib and WeylTop names used above

All of them were `#check`ed in the Mathlib of the scratch package (`F12/Probe0.lean`, `Probe1.lean`, `Probe3.lean`,
`Probe4.lean`; outputs with the full statements in `scratch-12-snapshot/logs/probe*.log`). The ones whose exact
shape matters:

```
Nat.getD_digits (n i : ℕ) {b : ℕ} (h : 2 ≤ b) : (b.digits n).getD i 0 = n / b ^ i % b
Nat.digits_length_le_iff {b k : ℕ} (hb : 1 < b) (n : ℕ) : (b.digits n).length ≤ k ↔ n < b ^ k
Nat.lt_digits_length_iff {b k : ℕ} (hb : 1 < b) (n : ℕ) : k < (b.digits n).length ↔ b ^ k ≤ n
Nat.ofDigits_append : Nat.ofDigits b (l1 ++ l2) = Nat.ofDigits b l1 + b ^ l1.length * Nat.ofDigits b l2
List.nodup_append : (l₁ ++ l₂).Nodup ↔ l₁.Nodup ∧ l₂.Nodup ∧ ∀ a ∈ l₁, ∀ b ∈ l₂, a ≠ b
List.Nodup.getElem_inj_iff : l.Nodup → (l[i] = l[j] ↔ i = j)
Nat.div_eq_of_lt_le : k * n ≤ m → m < (k + 1) * n → m / n = k
Nat.mod_mul_right_div_self (m n k : ℕ) : m % (n * k) / n = m / n % k
Nat.ModEq.cancel_right_of_coprime : m.gcd c = 1 → a * c ≡ b * c [MOD m] → a ≡ b [MOD m]
Int.fract_div_intCast_eq_div_intCast_mod : Int.fract ((m : k) / (n : k)) = ((m % n : ℤ) : k) / n      (m : ℤ, n : ℕ)
Nat.floor_div_eq_div (m n : ℕ) : ⌊(m : K) / n⌋₊ = m / n
Int.eq_zero_of_abs_lt_dvd : m ∣ x → |x| < m → x = 0
sq_sum_le_card_mul_sum_sq : (∑ i ∈ s, f i) ^ 2 ≤ #s * ∑ i ∈ s, f i ^ 2
Complex.exists_norm_mul_eq_self (z : ℂ) : ∃ c, ‖c‖ = 1 ∧ c * ‖z‖ = z
Complex.norm_exp_I_mul_ofReal_sub_one (x : ℝ) : ‖Complex.exp (Complex.I * x) - 1‖ = ‖2 * Real.sin (x / 2)‖
Real.norm_exp_I_mul_ofReal_sub_one_le : ‖Complex.exp (Complex.I * x) - 1‖ ≤ ‖x‖
Real.sin_gt_sub_cube : 0 < x → x - x ^ 3 / 6 < Real.sin x
Real.cos_bound : |x| ≤ 1 → |Real.cos x - (1 - x ^ 2 / 2)| ≤ |x| ^ 4 * (5 / 96)
Real.one_sub_sq_div_two_le_cos : 1 - x ^ 2 / 2 ≤ Real.cos x
Real.cos_lt_cos_of_nonneg_of_le_pi : 0 ≤ x → y ≤ π → x < y → Real.cos y < Real.cos x
Real.sin_le_sin_of_le_of_le_pi_div_two : -(π / 2) ≤ x → y ≤ π / 2 → x ≤ y → Real.sin x ≤ Real.sin y
Real.pi_gt_d4 : 3.1415 < π        Real.pi_lt_d4 : π < 3.1416
WeylTop.ee (x : ℝ) : ℂ := Complex.exp (2 * π * Complex.I * x)        WeylTop.distInt (x : ℝ) : ℝ := |x - round x|
WeylTop.ee_eq, norm_ee, ee_add, ee_mul_conj (ee x * conj (ee y) = ee (x - y)), ee_intCast, distInt_le
WeylTop.linear_sum_bound (γ₀ γ₁ : ℝ) (M : ℕ) : ‖∑ m ∈ range M, ee (γ₀ + γ₁ * m)‖ * distInt γ₁ ≤ 1 / 2
```
