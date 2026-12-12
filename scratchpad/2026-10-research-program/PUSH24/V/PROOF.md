# Conjecture 5 through the digit-count vector of (n², n³) in a fixed base: what is proved, and the exact gap

Written 2026-12-12, 04:54–04:58 UTC, by one prover working alone; revised 05:00 UTC (Proposition G (b) holds
for r ≥ 2, not r ≥ 1; the heuristic sentence of §0.3 marked as such) and re-read by its author 05:05–05:09 UTC
against `check_out.txt` (no further change to the mathematics). **Not read by anyone else.** Machine checks:
`check.py` (`nice -n 19 timeout 300 python3 -I check.py > check_out.txt`), cited as [§x]; they are numerical or
exact tests at small parameters and are evidence only, never a premise. The probe (exact enumeration in bases
3–12) is `probe.py`, `probe2.py`, `probe_out/`, summarised in `NOTES.md`.

**Verdict.** `conj5` is **not** proved. The route through a local limit theorem for the whole count vector stops
at one estimate, the hypothesis (MIN) of §0.4, which the tools of this program cannot give (Proposition G, §0.5).
What is proved:

- **Theorem F**: the closed form of `KFeasible` and the lattice conditions.
- **Theorem V** (unconditional): `conj5` with "every digit exactly k times" replaced by "j prescribed digits exactly
  k times and the whole count vector within a Euclidean distance Δ(b) of (k, …, k), Δ(b) independent of k", for
  every base b ≥ 2^5562 and every feasible k ≥ b⁴.
- **Theorem R** (conditional): for b ≥ 2^5564, a k-nice number exists for every feasible k ≥ b⁴ for which (MIN)
  holds; the b − 1 major arcs contribute coherently exactly when k is feasible.

## 0. Statements

### 0.1 Notation

- e(x) := exp(2πix); ‖x‖ := distance from the real x to the nearest integer. For v ∈ ℝ^m, ‖v‖₂ is the Euclidean
  norm (the index 2 is always written, to keep it apart from ‖x‖).
- b ≥ 2 an integer (the base); digit_i(N) := ⌊N/bⁱ⌋ mod b; ℓ(N) := the number of base-b digits of N ≥ 1
  (b^{ℓ−1} ≤ N < b^ℓ); s_b(N) := the digit sum. **ℒ := ⌊log₂ b⌋.**
- For a root n ≥ 1: word(n) := the digits of n² followed by those of n³; N_c(n) := the number of occurrences of
  the digit c in word(n) (c = 0, …, b − 1); N(n) := (N_c(n))_c ∈ ℤ^b; **1** := (1, …, 1) ∈ ℤ^b.
  `KNice b k n` ⟺ N(n) = k·**1**.
- `KFeasible b k` ⟺ ∃ n: ℓ(n²) + ℓ(n³) = kb and n² + n³ ≡ k·b(b − 1)/2 (mod b − 1). Put
  **t_k := k·b(b − 1)/2 mod (b − 1)** (b(b − 1)/2 is an integer).
- Mult_N(y) := N!/(Π_c y_c!)·b^{−N} for y ∈ ℕ^b with Σ_c y_c = N (the law of the count vector of N independent
  uniform digits).
- "clog_b x" is the least integer s ≥ 0 with b^s ≥ x.
- File names: **P** := `scratchpad/2026-10-research-program/`. Lean statements are cited as `Namespace.name`
  with their file; the packages are `P/LEANC/digitsum-crude` (namespace `DigitSum`, "the core"),
  `P/LEAN610/conj10` (`Conj10`), `P/PUSH24/L/ladder` (`Ladder`; audited 2026-12-12, `AUDIT.md`: every claimed
  theorem proved, standard axioms only).

### 0.2 Theorem F (feasibility and the lattice)

(a) For every b ≥ 2 and every n ≥ 1: Σ_c N_c(n) = ℓ(n²) + ℓ(n³) and Σ_c c·N_c(n) ≡ n² + n³ (mod b − 1). Hence
`KNice b k n` implies that n itself witnesses `KFeasible b k`.

(b) For every b ≥ 2 and n ≥ 1 with L := ℓ(n) digits, ℓ(n²) + ℓ(n³) ∈ {5L − 3, 5L − 2, 5L − 1, 5L}; so the total
length is never ≡ 1 (mod 5).

(c) Let b ≥ 4096 and k ≥ 1 with kb ≥ 7. Then

  `KFeasible b k`  ⟺  kb ≢ 1 (mod 5)  and not (b ≡ 3 (mod 4) and k odd).

More precisely, if kb ≢ 1 (mod 5) the roots with ℓ(n²) + ℓ(n³) = kb are a set 𝒞 of M ≥ 2b^{L−1} consecutive
integers (L := ⌈kb/5⌉ ≥ 2), and t_k is a value of r ↦ r² + r³ on ℤ/(b − 1) unless b ≡ 3 (mod 4) and k is odd.

### 0.3 Theorem V (bounded defect, with j exact digits)

Let b ≥ 2, R₀ ≥ 1, j ≥ 0 be integers with

  **G^447 ≤ b,  G := ℒ + 5 + R₀ + 15⌈√j⌉.**                                              (L¹)

(This forces ℒ ≥ 5364; it holds for every b ≥ 2^{L*}, where L* is the least integer with
(L* + 5 + R₀ + 15⌈√j⌉)^447 ≤ 2^{L*}: L* = 5562 for (R₀, j) = (1, 0), 5564 for (1, 1) and (12, 0), 5566 for (12, 1),
5575 for (100, 0), 5582 for (1, 100) [§P]; Lemma 4.1.) Let J ⊂ {0, …, b − 1} be any set of j digits. Then for
every integer **k ≥ b⁴** with `KFeasible b k` there is a root n with

1. ℓ(n²) + ℓ(n³) = kb and n² + n³ ≡ k·b(b − 1)/2 (mod b − 1) (n satisfies both necessary conditions);
2. N_c(n) = k for every c ∈ J;
3. Σ_{c∉J} (N_c(n) − k)² < Δ²,  **Δ := 46(b − 1)/R₀.**

So in every base b ≥ 2^5562 and for every feasible k ≥ b⁴ some root has its digit-count vector within Euclidean
distance 46(b − 1) of (k, …, k); the admissible R₀ grows like b^{1/447} (R₀ = 4976 at b = 2^6000, 5.4·10⁶ at
b = 2^10000 [§P]), so Δ/b → 0. For comparison (heuristics, not used): for a typical root ‖N(n) − k·**1**‖₂ is of
order √(kb) → ∞, and the proportion of roots within distance Δ of the centre is of order k^{−(b−1)/2}·Δ^{b−1}.
Neither b₀ nor K(b) = b⁴ is optimised; both are explicit.

### 0.4 Theorem R (the reduction of conj5 to one estimate)

Let b satisfy (L¹) with R₀ = 12, j = 0 (every b ≥ 2^5564), k ≥ b⁴ with `KFeasible b k`, 𝒞 the class of Theorem F (c),
A := {n ∈ 𝒞 : n² + n³ ≡ t_k (mod b − 1)}, and for θ ∈ ℝ^{b−1} let θ̃ := (θ, 0) ∈ ℝ^b and

  χ(θ) := Σ_{n∈A} e(θ̃·N(n)).

Let P_J := (J·c/(b − 1))_{c<b−1} ∈ ℝ^{b−1} (J = 0, …, b − 2), and the **minor set**

  𝔪 := {θ ∈ [−1/2, 1/2)^{b−1} : ‖θ − P_J − m‖₂ > 1/4 for all J and all m ∈ ℤ^{b−1}}.

Then, with P₀ := (kb − 4D)!·k^{4D}/((k!)^b·b^{kb−4D}) ≥ (kb)^{−(b−1)} (D as in §4),

  #{n ∈ A : N(n) = k·**1**}  ≥  (b − 1)·|A|·P₀/4 − ∫_𝔪 |χ(θ)| dθ.

In particular: **(MIN)** ∫_𝔪 |χ(θ)| dθ < (b − 1)·|A|·P₀/4 implies that a k-nice number exists; and
sup_{θ∈𝔪} |χ(θ)| < |A|·(kb)^{−(b−1)}/4 implies (MIN). If (MIN) holds for every feasible k ≥ K ≥ b⁴, the inner
statement of `conj5` holds for this base with this K.

(θ ∈ 𝔪 means: the digit function c ↦ e(θ̃_c) is at ℓ²-distance > 1/4, in its phases, from each of the b − 1
functions c ↦ e(Jc/(b − 1)), which are the ones forced by the congruence of Theorem F (a).)

### 0.5 Proposition G (why the L¹ method cannot give (MIN))

The comparison used for Theorems V and R (§2) needs, for the digit function f, a function g on {0, …, b − 1} with
|φ_f(t)| ≤ g(a) on the a-th cell and Σ_a g(a) ≤ G, **G^447 ≤ b**. But:

(a) for every f with |f| = 1 and every such g: Σ_a g(a) ≥ Σ_{a<b} |φ_f(a/b)| ≥ 1/max_{a<b} |φ_f(a/b)|, and
Σ_{a<b} |φ_f(a/b)|² = 1;

(b) for b = 2^r and f(c) = (−1)^{s₂(c)} (so that Π f(digits of N) is the Thue–Morse sequence of N):
max_a |φ_f(a/b)| ≤ (4/(3√3))^{⌊r/2⌋}, hence Σ_a g(a) ≥ 1.299^{⌊r/2⌋} ≥ b^{0.188}/1.3, and G^447 ≤ b fails for every r ≥ 2;

(c) (measured, not proved) for random phases θ the ratio Σ_a |φ_f(a/b)|/√b is 0.886 ± 0.01 for b from 256 to
4096 [§G].

So every θ outside a set of small measure has G ≈ √b, where the method needs b^{1/447}. A different idea is
needed for (MIN); see NOTES.md for what a proof of the local limit theorem would imply.

### 0.6 What is cited

From the audited Lean packages, with the hypotheses re-read for a fixed base (§2, Appendix B): the expansion of
digit products (`Ladder.pdig_expansion`, `pdigE_expansion`), the comparison `Ladder.compareL`, the arcs
`Ladder.arcsJ` (through `Conj10.transfer10`, `Conj10.invTwo`, `Ladder.transfer_top3`, `WeylTop.invTop`), the
stabilisation index `DigitSum.stabIndex_log`, the level algebra `Ladder.sigma_le_arcs`, `Ladder.hsmall_real`, the
envelope of the uniform local factor `DigitSum.norm_phi_le_env`, `sum_env_le`, and its bounds
`norm_phi_le_inv`, `norm_phi_le_near`. Classical facts: Appendix A. Everything else is proved here.

---

## 1. Length classes; proof of Theorem F

**Lemma 1.1 (classes).** Let b ≥ 2, L ≥ 1 and x₀ := b^{L−1} < x₁ := b^{L−2/3} < x₂ := b^{L−1/2} < x₃ := b^{L−1/3} <
x₄ := b^L. For i = 0, 1, 2, 3 let 𝒞_i(L) := {n ∈ ℤ : x_i ≤ n < x_{i+1}} and
(w₂, w₃) := (2L − 1, 3L − 2), (2L − 1, 3L − 1), (2L, 3L − 1), (2L, 3L) respectively. Then:

(a) every n ∈ 𝒞_i(L) has ℓ(n²) = w₂ and ℓ(n³) = w₃, so ℓ(n²) + ℓ(n³) = 5L − 3 + i;

(b) if b ≥ 4096 and L ≥ 2, then 𝒞_i(L) = {N₁, N₁ + 1, …, N₁ + M − 1} with **M ≥ 2x_i ≥ 2b^{L−1}**, **N₁ ≤ M**, and

  b^{w₂} ≤ b²M²,   b^{w₃} ≤ b²M³.                                                              (1.1)

*Proof.* (a) n ≥ x₁ ⟺ n³ ≥ b^{3L−2}; n ≥ x₂ ⟺ n² ≥ b^{2L−1}; n ≥ x₃ ⟺ n³ ≥ b^{3L−1}. For b^{L−1} ≤ n < b^L we have
b^{2L−2} ≤ n² < b^{2L} and b^{3L−3} ≤ n³ < b^{3L}; so ℓ(n²) = 2L − 1 if n < x₂ and 2L otherwise; ℓ(n³) = 3L − 2 if
n < x₁, 3L − 1 if x₁ ≤ n < x₃, 3L if n ≥ x₃. (b) N₁ = ⌈x_i⌉, N₁ + M = ⌈x_{i+1}⌉. The ratio x_{i+1}/x_i is b^{1/3} or
b^{1/6}, at least 4 for b ≥ 4096. So M ≥ x_{i+1} − x_i − 1 ≥ 3x_i − 1 ≥ 2x_i (x_i ≥ b^{L−1} ≥ 1), and
N₁ ≤ x_i + 1 ≤ 2x_i ≤ M. For (1.1): w₂ ≤ 2L and b²M² ≥ 4b^{2L}. And b²M³ ≥ 8b²x_i³ = 8b^{3L−1}, 8b^{3L}, 8b^{3L+1/2},
8b^{3L+1} for i = 0, 1, 2, 3, each ≥ b^{w₃}. ∎

**Proof of Theorem F.** (a) The word has ℓ(n²) + ℓ(n³) letters; Σ_c c·N_c(n) = s_b(n²) + s_b(n³), and
s_b(N) ≡ N (mod b − 1) because b ≡ 1. For N(n) = k·**1** the two right sides are kb and k·b(b − 1)/2.

(b) Every n ≥ 1 with L digits lies in exactly one 𝒞_i(L); Lemma 1.1 (a). 5L − 3 + i with 0 ≤ i ≤ 3 is never
≡ 1 (mod 5).

(c) "⟹": a witness n gives kb ≢ 1 (mod 5) by (b) and r²(r + 1) ≡ t_k (mod b − 1) with r = n. If b ≡ 3 (mod 4) and
k is odd, then b − 1 is even, t_k ≡ k·((b − 1)/2)·b ≡ (b − 1)/2 (mod b − 1) (b odd, b ≡ 1 mod b − 1) and
(b − 1)/2 is odd; but r²(r + 1) is even and reduction modulo the even number b − 1 keeps parity: impossible.

"⟸": kb ≢ 1 (mod 5) and kb ≥ 7 give unique L ≥ 2 and i ∈ {0, 1, 2, 3} with kb = 5L − 3 + i; put 𝒞 := 𝒞_i(L). By
Lemma 1.1, 𝒞 consists of M ≥ 2b^{L−1} ≥ b − 1 consecutive integers, all with total length kb, so it contains every
residue modulo b − 1; it remains to find r with r²(r + 1) ≡ t_k (mod b − 1). If b is even, b(b − 1)/2 = (b/2)(b − 1)
≡ 0, so t_k = 0 and r = 0 works. If b is odd, t_k ≡ k(b − 1)/2; for k even t_k = 0, r = 0. For k odd and
b ≡ 1 (mod 4): b − 1 = 2^a·m with a ≥ 2, m odd, t_k = 2^{a−1}m. Choose r ≡ −1 + 2^{a−1} (mod 2^a), r ≡ 0 (mod m)
(Chinese remainder theorem). r is odd, r + 1 ≡ 2^{a−1} (mod 2^a), so r²(r + 1) ≡ 2^{a−1} ≡ 2^{a−1}m (mod 2^a) (an odd
multiple of 2^{a−1}), and r²(r + 1) ≡ 0 ≡ 2^{a−1}m (mod m). ∎ [§F: (a)–(c) against brute force.]

## 2. The comparison for an arbitrary digit function, re-read in a fixed base

Throughout §§2–8: b ≥ 4096, a class 𝒞 = 𝒞_i(L) = {N₁ + t′ : t′ < M} with L ≥ 2, lengths (w₂, w₃), w := w₂ + w₃, an
integer D ≥ 1 with 2D ≤ w₂ (note w₂ ≤ w₃), the **edge positions** E_w := [0, D) ∪ [w − D, w), and for an integer t

  A_t := {n ∈ 𝒞 : n² + n³ ≡ t (mod b − 1)}.

For f : {0, …, b − 1} → ℂ with |f| ≤ 1 put

  φ_f(x) := (1/b)Σ_{a<b} f(a)e(−ax),  μ_f := φ_f(0),  φ := φ_1  (Lean: `Ladder.lf`, `lmean`, `DigitSum.phi`),
  χ_t(f) := Σ_{n∈A_t} Π_{i<w₂} f(digit_i n²)·Π_{i<w₃} f(digit_i n³),
  χ_t^mod(f) := Σ_{n∈A_t} μ_f^{w−4D}·Π_{i∈E_{w₂}} f(digit_i n²)·Π_{i∈E_{w₃}} f(digit_i n³),
  F̂_w(h) := Π_{i<w} φ_f(bⁱh/b^w),   F̂^m_w(h) := the same product with μ_f·φ in place of φ_f at D ≤ i < w − D,
  Δ_f(h₂, h₃) := F̂_{w₂}(h₂)F̂_{w₃}(h₃) − F̂^m_{w₂}(h₂)F̂^m_{w₃}(h₃),
  Z_j(h₂, h₃) := (1/M)Σ_{t′<M} e( j(n² + n³)/(b − 1) + h₂n²/b^{w₂} + h₃n³/b^{w₃} ),  n = N₁ + t′

(`Ladder.FL`, `FLM`, `DeltaL`, `Conj10.Z10`). If f(c) = e(θ_c), then Π_{i<w₂} f(digit_i n²)Π_{i<w₃} f(digit_i n³) =
e(θ·N(n)) (all digits of both powers are counted: Lemma 1.1 (a)), and the edge products are e(θ·N^E(n)), where
N^E(n) ∈ ℕ^b counts the digits of n² at the positions E_{w₂} and of n³ at E_{w₃}; Σ_c N^E_c(n) = 4D.

**Lemma 2.1 (expansions; `Ladder.pdig_expansion`, `Ladder.pdigE_expansion`, `ExpandL.lean`).** For b ≥ 2,
0 ≤ N < b^w, 2D ≤ w and any f:

  Π_{i<w} f(digit_i N) = Σ_{h<b^w} F̂_w(h)e(hN/b^w),   μ_f^{w−2D}·Π_{i∈E_w} f(digit_i N) = Σ_{h<b^w} F̂^m_w(h)e(hN/b^w).

(These two Lean statements have exactly these hypotheses; they do not mention `Setup`.) [§X tests both.]

**Lemma 2.2.** χ_t(f) − χ_t^mod(f) = (M/(b − 1))·Σ_{j<b−1} e(−jt/(b − 1))·Σ_{h₂<b^{w₂}} Σ_{h₃<b^{w₃}} Δ_f(h)Z_j(h).

*Proof.* For n ∈ 𝒞, n² < b^{w₂} and n³ < b^{w₃} (Lemma 1.1 (a)). Multiply the two expansions of Lemma 2.1 for
N = n², w = w₂ and N = n³, w = w₃; μ_f^{w₂−2D}μ_f^{w₃−2D} = μ_f^{w−4D}. So the summand of χ_t(f) minus that of
χ_t^mod(f) is Σ_h Δ_f(h)e(h₂n²/b^{w₂} + h₃n³/b^{w₃}). The indicator of n² + n³ ≡ t (mod b − 1) is
(b − 1)^{−1}Σ_{j<b−1} e(j(n² + n³ − t)/(b − 1)). Sum over t′ < M and exchange the finite sums. ∎

(This is `Ladder.chi_subL` with the residue t in place of 0 and the exponent w − 4D in place of b − 4D. The Lean
proof uses the field `hw : w₂ + w₃ = b` of `Conj10.Setup` in one line only, to rewrite the exponent
(`ExpandL.lean:96`); here the exponent is kept as w − 4D.)

**The quoted comparison.** Define for integers T ≥ 1

  Q₂(T) := 2^257·b·T^84,  V₂(T) := 2^710·b²·T^232,  Q₃(T) := 2^31·b·T^10,  V₃(T) := 2^74·b²·T^26,
  σ(T) := clog_b(2Q₂(T)²) + clog_b(2V₂(T) + 1) + clog_b(2Q₃(T)²) + clog_b(2V₃(T) + 1)

(`DigitSum.QT b 257 84 1`, `VT b 709 232 2`, `QT b 31 10 1`, `VT b 73 26 2`, `Ladder.psA`).

**Lemma 2.3 (arcs; `Ladder.arcsJ`, `Transfer3.lean`).** Let b ≥ 2, M ≥ 1, N₁ ≤ M + 1 and (1.1). For all integers
T ≥ 1, j ≥ 0 and all (h₂, h₃): if |Z_j(h)| ≥ 1/T, then for e = 2, 3 there is a rational r_e with denominator
≤ Q_e(T) and |h_e/b^{w_e} − r_e| ≤ V_e(T)/b^{w_e}.

*Re-reading.* `arcsJ` is stated for `S : Conj10.Setup b w₂ w₃ N₁ M`, a structure with the fields
`hw : w₂ + w₃ = b`, `hw2 : b ≤ 3w₂`, `hw3 : b ≤ 3w₃`, `hM : 1 ≤ M`, `hN : N₁ ≤ M + 1`, `r2`, `r3` (the powers are
< b^{w₂}, b^{w₃}), `s2 : b^{w₂} ≤ b²M²`, `s3 : b^{w₃} ≤ b²M³`. Its proof is
`⟨(transfer10 invTwo hb S hT hZ).1, transfer_top3 hb S hT hZ⟩`. In the proof of `Conj10.transfer10`
(`Transfer.lean:85–159`) S occurs only as `S.hM`, `S.hN`, `S.s3`, `S.s2`; in the proof of `Ladder.transfer_top3`
(`Transfer3.lean:20–55`) only as `S.hM`, `S.s3`; `Conj10.Z10_eq_weyl`, `Conj10.invTwo` and `WeylTop.invTop` do
not take a `Setup`. So both proofs prove the statement above from M ≥ 1, N₁ ≤ M + 1 and (1.1), whatever w₂ + w₃ is.
(This is a reading of the Lean source, not a compilation: see NOTES.md, "attack first".) ∎

**Theorem 2.4 (`Ladder.compareL`, `CompareL.lean:428`).** Let b ≥ 20 and suppose the conclusion of Lemma 2.3
holds. Let D, K₁, K₂ ≥ 0 and T₀ ≥ 1 be integers, (T_j)_{j≥0} a strictly increasing sequence of integers with
T_0 = T₀, G ≥ 1 and E_small real numbers, with

- (H1) 2D ≤ w₂ and 2D ≤ w₃;
- (H2) Q₂(T₀), Q₃(T₀) ≤ b^{K₁} and V₂(T₀), V₃(T₀) ≤ b^{K₂};
- (H3) K₂ + 2 ≤ D;
- (H4) every integer δ ≤ b^{K₁} that divides some power of b divides b^D (`DigitSum.StabIndex b K₁ D`);
- (H5) clog_b(2Q_e(T₀)²) ≤ D and clog_b(2V_e(T₀) + 1) ≤ D for e = 2, 3;
- (H6) Σ_{j<J} 8G^{σ(T_{j+1})}/T_j ≤ E_small for every J ≥ 0.

Let f, g, ρ satisfy (`Ladder.Loc b f g G ρ`):

- (L1) |f(a)| ≤ 1; 0 ≤ g(a) ≤ 1 for a < b; Σ_{a<b} g(a) ≤ G;
- (L2) for a < b, t real and z an integer with a/b ≤ t − z < (a + 1)/b: |φ_f(t)| ≤ g(a) and |μ_f·φ(t)| ≤ g(a);
- (L3) ρ ≥ 0, and for every real t with ‖t‖ ≥ 1/(b + 1) − 1/b³: |φ_f(t)| ≤ ρ and |μ_f·φ(t)| ≤ ρ.

Then for every j:

  |Σ_{h₂<b^{w₂}} Σ_{h₃<b^{w₃}} Δ_f(h)Z_j(h)| ≤ E_small + E_big,
  E_big := 4G^{σ(T₀)}·(η_{w₂} + η_{w₃}),   η_w := 3π(w − 2D)·b^{K₂}/b^D + 2ρ^{⌊(w−2D)/(K₁+2)⌋}.

(`compareL` takes `Arcs`, `Loc`, `HypL` and no `Setup`; (H1)–(H6) are the fields of `HypL`, `E_big` is `EbigL`,
η is `etaL`. The statement is for all w₂, w₃.)

**Corollary 2.5.** Under the hypotheses of Lemma 2.3 and Theorem 2.4, for every integer t:

  |χ_t(f) − χ_t^mod(f)| ≤ M·(E_small + E_big).

*Proof.* Lemma 2.2, |e(−jt/(b − 1))| = 1, and Theorem 2.4 for each of the b − 1 values of j. ∎

**Three more quoted lemmas.**

- **(Q1) `DigitSum.stabIndex_log`** (`Smooth.lean:236`): for b ≥ 2 and every K, (H4) holds with K₁ = K and
  D = K·(ℒ + 1).
- **(Q2) `Ladder.sigma_le_arcs`** (`ParamsJ.lean:265`): let b ≥ 2^1227, r ≥ 0, and Γ, X ≥ 1 integers with
  Γ^{446(r+1)} ≤ b^r. Then Γ^{σ(X^{r+1})} ≤ Γ^14·X^r.
- **(Q3) `Ladder.hsmall_real`** (`ParamsJ.lean:284`): for reals B > 0, Γ ≥ 0 and integers σ, r, j ≥ 0: if
  Γ^σ ≤ Γ^14·(B·2^{j+1})^r then 8Γ^σ/(B·2^j)^{r+1} ≤ (2^{r+3}Γ^14/B)·2^{−j}.

## 3. The local facts for a digit function close to 1 in ℓ²

Let b ≥ 8 and f : {0, …, b − 1} → ℂ with |f(a)| = 1. Put

  p(a) := f(a) − 1,   **S(f) := (Σ_{a<b} |p(a)|²)^{1/2}**,   ε(x) := (1/b)Σ_{a<b} p(a)e(−ax) = φ_f(x) − φ(x).

**Lemma 3.1.** (a) |ε(x)| ≤ S(f)/√b for every real x. (b) With ε*(a) := sup{|ε(x)| : a/b ≤ x ≤ (a + 1)/b}:

  Σ_{a<b} ε*(a) ≤ (1 + 2π)·S(f).

*Proof.* (a) |ε(x)| ≤ (1/b)Σ|p(a)| ≤ (1/b)·√b·S (Cauchy–Schwarz). (b) Let I_a := [a/b, (a + 1)/b]. For x, y ∈ I_a,
|ε(x)| ≤ |ε(y)| + ∫_{I_a} |ε′|. Averaging over y ∈ I_a (length 1/b): |ε(x)| ≤ b∫_{I_a}|ε| + ∫_{I_a}|ε′|. Summing over
a < b: Σ_a ε*(a) ≤ b∫₀¹|ε| + ∫₀¹|ε′| ≤ b(∫₀¹|ε|²)^{1/2} + (∫₀¹|ε′|²)^{1/2} (Cauchy–Schwarz on [0, 1]). The functions
e(−ax), a < b, are orthonormal on [0, 1], so ∫₀¹|ε|² = S²/b², and ε′(x) = (1/b)Σ_a (−2πia)p(a)e(−ax) gives
∫₀¹|ε′|² = b^{−2}Σ_a (2πa)²|p(a)|² ≤ (2π)²S². ∎ [§L tests (a), (b) on random f.]

**Lemma 3.2 (the uniform factor away from the integers).** For b ≥ 8 and ‖x‖ ≥ 1/(b + 1) − 1/b³: |φ(x)| ≤ 6/7.

*Proof.* Put d := ‖x‖. d ≥ 2/(3b), because 1/(b + 1) − 1/b³ − 2/(3b) = (b³ − 2b² − 3b − 3)/(3b³(b + 1)) ≥ 0 for b ≥ 4.
If d ≥ 1/b: |φ(x)| ≤ 1/(2bd) ≤ 1/2 (`DigitSum.norm_phi_le_inv`). If d ≤ 1/b: |φ(x)| ≤ 1 − (b − 1)³d²/(2b)
(`DigitSum.norm_phi_le_near`) ≤ 1 − (2/9)((b − 1)/b)³ ≤ 1 − 1/7, the last step being 14(b − 1)³ ≥ 9b³, true for
b ≥ 8. (This is BLUEPRINT-L §4 J1 (iv) with m = 1.) ∎ [§L]

**Lemma 3.3 (`Loc` for f).** Let b ≥ 8, |f| = 1, S(f) ≤ (3/70)√b, and G ≥ ln b + 4 + (1 + 2π)S(f). Then (L1)–(L3)
of Theorem 2.4 hold with this G, with ρ := 9/10 and

  g(a) := min(1, env(a) + ε*(a)),   env(a) := 1 if min(a, b − a) ≤ 1, and 1/(2(min(a, b − a) − 1)) otherwise

(`DigitSum.env b 0 a`).

*Proof.* (L1): 0 ≤ g ≤ 1; Σ_a env(a) ≤ ln b + 4 (`DigitSum.sum_env_le` with c = 0), so Σ g ≤ ln b + 4 + (1 + 2π)S
by Lemma 3.1 (b). (L2): let a/b ≤ t − z < (a + 1)/b. φ_f and φ have period 1, so |φ_f(t)| = |φ_f(t − z)| ≤
|φ(t − z)| + |ε(t − z)| ≤ env(a) + ε*(a) (`DigitSum.norm_phi_le_env` with c = 0 gives |φ(t)| ≤ env(a)), and
|φ_f| ≤ 1; so |φ_f(t)| ≤ g(a). |μ_f φ(t)| ≤ |φ(t)| ≤ min(1, env(a)) ≤ g(a) since |μ_f| ≤ 1. (L3): by Lemmas 3.2
and 3.1 (a), |φ_f(t)| ≤ 6/7 + S/√b ≤ 6/7 + 3/70 = 9/10 and |μ_f φ(t)| ≤ 6/7. ∎

**Lemma 3.4 (the digit functions of Theorems V and R).** Let J ⊂ {0, …, b − 1}, |J| = j, c* ∉ J,
I := {0, …, b − 1} ∖ (J ∪ {c*}), ρ₀ := R₀/(46√(b − 1)), and θ ∈ ℝ^b with θ_{c*} = 0, |θ_c| ≤ ρ₀ for c ∈ I, θ_c
arbitrary for c ∈ J. For f(c) := e(θ_c):

  (1 + 2π)·S(f) ≤ 15√j + R₀.

The same bound with j = 0 holds if instead θ_{c*} = 0 and Σ_{c≠c*} θ_c² ≤ (R₀/46)².

*Proof.* |e(x) − 1| = 2|sin πx| ≤ min(2, 2π|x|). So S² ≤ 4j + 4π²Σ_{c∈I}θ_c² ≤ 4j + 4π²ρ₀²(b − 1) and
S ≤ 2√j + 2πR₀/46. (1 + 2π)·2 = 14.57 ≤ 15 and (1 + 2π)·2π/46 = 45.77/46 ≤ 1. ∎

## 4. The parameters in a fixed base

Standing assumptions of §§4–8: integers b, R₀ ≥ 1, j ≥ 0 with (L¹): G^447 ≤ b, G := ℒ + 5 + R₀ + 15⌈√j⌉; an
integer k ≥ b⁴ with kb ≢ 1 (mod 5); 𝒞 = 𝒞_i(L) the class with w = w₂ + w₃ = kb (Theorem F (c); kb/5 ≤ L). Define

  **Y₀ := the least integer with b^{Y₀} ≥ b⁴·(kb)^{b−1}**,  λ := log_b(kb) ≥ 5,
  τ := 447·Y₀,  T_j := (b^{Y₀}·2^j)^447 (j ≥ 0),  T₀ = b^τ,
  K₁ := 84τ + 2 = 37548·Y₀ + 2,  K₂ := 232τ + 3 = 103704·Y₀ + 3,  **D := K₁·(ℒ + 1)**,  N′ := kb − 4D.

**Lemma 4.1 (sizes).** (a) ℒ ≥ 5364, b ≥ 2^5364, G ≥ 5370, 2^451·G^14 ≤ b, and ℒ + 1 ≤ 1.443·ln b.
(b) 4 + (b − 1)λ ≤ Y₀ ≤ 5 + (b − 1)λ ≤ bλ, and kb ≤ b^{Y₀}.
(c) D ≤ 54184·b·ln(kb), and D ≥ 37548·Y₀ ≥ b − 1.
(d) With Δ := 46(b − 1)/R₀: 4(4D + Δ)² ≤ 1.8801·10¹¹·b²·ln²(kb) ≤ k.
(e) w₂ ≥ 2D + (K₁ + 2)·(4253·Y₀·ln b + 1); in particular 2D ≤ w₂ ≤ w₃.
(f) D − K₂ ≥ 449·Y₀ + 4.
(g) If (ℒ + c)^447 ≤ 2^ℒ for some integers ℒ ≥ 645, c ≥ 0, then (ℒ′ + c)^447 ≤ 2^{ℒ′} for every ℒ′ ≥ ℒ. So (L¹)
holds for every b ≥ 2^{L*} (L* as in §0.3).

*Proof.* (a) G ≥ 6 gives b ≥ 6^447 > 2^1155, so ℒ ≥ 1155, G ≥ 1161 > 2^10, b ≥ 2^4470, ℒ ≥ 4470, G ≥ 4476 > 2^12,
b ≥ 2^5364, ℒ ≥ 5364, G ≥ 5370. 2^451 ≤ 3^433 ≤ G^433, so 2^451G^14 ≤ G^447 ≤ b. ln b ≥ 5364·ln 2 > 3718, and
ℒ + 1 ≤ log₂ b + 1 = 1.442696·ln b + 1 ≤ 1.443·ln b because 0.000304·3718 > 1.
(b) b^{Y₀} ≥ b⁴(kb)^{b−1} = b^{4+(b−1)λ} and b^{Y₀−1} < b^{4+(b−1)λ}; 5 ≤ λ. kb ≤ (kb)^{b−1}.
(c) D ≤ 37549·Y₀·(ℒ + 1) ≤ 37549·bλ·1.443·ln b = 54183.3·b·ln(kb) (λ·ln b = ln(kb)). Y₀ ≥ 4 + 5(b − 1).
(d) 4D + Δ ≤ 216736·b·ln(kb) + 46b ≤ 216800·b·ln(kb) (ln(kb) ≥ 1), and 4·216800² < 1.8801·10¹¹. The function
x ↦ x/ln²x increases for x ≥ e², so with x = kb ≥ b⁵: k/ln²(kb) ≥ b⁴/(25 ln²b), and b⁴/(25 ln²b) ≥ 1.8801·10¹¹·b²
because b² ≥ 4.71·10¹²·ln²b for b ≥ 2^5364.
(e) K₁ + 2 ≤ 37549·Y₀, so the right side is ≤ 2D + 37549·Y₀·(4253·Y₀·ln b + 1) ≤ 108368·b·ln(kb) + 1.6·10⁸·Y₀²·ln b,
and Y₀²·ln b ≤ b²λ²·ln b = b²·ln²(kb)/ln b ≤ b²·ln²(kb)/3718. So the right side is ≤ 43035·b²·ln²(kb) + 108368·b·ln(kb)
≤ 43036·b²·ln²(kb). And w₂ ≥ 2L − 1 ≥ 2kb/5 − 1 ≥ kb/3. By (d), kb/3 ≥ 6.2·10¹⁰·b³·ln²(kb).
(f) D − K₂ ≥ 5365·37548·Y₀ − 103704·Y₀ − 3 ≥ 2·10⁸·Y₀ − 3.
(g) (ℒ + 1 + c)^447/(ℒ + c)^447 = (1 + 1/(ℒ + c))^447 ≤ e^{447/645} < 2; induct. ∎ [§P evaluates (a)–(g).]

**Lemma 4.2 (the hypotheses of Theorem 2.4).** With these parameters, G as in (L¹) and
**E_small := 2^450·G^14·b^{−Y₀}**, (H1)–(H6) hold.

*Proof.* (H1): Lemma 4.1 (e). (H2): Q₂(T₀) = 2^257·b·b^{84τ} ≤ b^{84τ+2} and Q₃(T₀) = 2^31·b^{1+10τ} ≤ b^{K₁}, as 2^257 ≤ b;
V₂(T₀) = 2^710·b^{2+232τ} ≤ b^{232τ+3} and V₃(T₀) = 2^74·b^{2+26τ} ≤ b^{K₂}, as 2^710 ≤ b. (H3): Lemma 4.1 (f). (H4): (Q1).
(H5): 2Q_e(T₀)² ≤ 2b^{2K₁} ≤ b^{2K₁+1} and 2K₁ + 1 ≤ D (ℒ + 1 ≥ 3); 2V_e(T₀) + 1 ≤ 3b^{K₂} ≤ b^{K₂+1} and K₂ + 1 ≤ D.
The sequence T_j is strictly increasing with T_0 = b^{447Y₀} = T₀. (H6): (Q2) with r = 446, Γ = G (G^{446·447} ≤ b^446
by (L¹)), X = b^{Y₀}·2^{j+1}: G^{σ(T_{j+1})} ≤ G^14·(b^{Y₀}2^{j+1})^446. Then (Q3) with B = b^{Y₀}:
8G^{σ(T_{j+1})}/T_j ≤ 2^449·G^14·b^{−Y₀}·2^{−j}, and Σ_j 2^{−j} ≤ 2. ∎

**Proposition 4.3 (the comparison in a fixed base).** Under the standing assumptions, let f : {0, …, b − 1} → ℂ,
|f| = 1, with (1 + 2π)·S(f) ≤ R₀ + 15⌈√j⌉. Then for every integer t:

  **|χ_t(f) − χ_t^mod(f)| ≤ M·b^{1−Y₀}.**

*Proof.* Lemma 1.1 (b) gives the hypotheses of Lemma 2.3. ln b + 4 + (1 + 2π)S ≤ ℒ + 5 + R₀ + 15⌈√j⌉ = G
(ln b ≤ log₂ b < ℒ + 1), and S ≤ G ≤ b^{1/447} ≤ (3/70)√b; so Lemma 3.3 gives (L1)–(L3) with ρ = 9/10. Lemma 4.2
gives (H1)–(H6). By Corollary 2.5 it remains to show E_small + E_big ≤ b^{1−Y₀}.

E_small = 2^450G^14b^{−Y₀} ≤ b^{1−Y₀}/2 (Lemma 4.1 (a)).

η_w for w ∈ {w₂, w₃}: first term: w − 2D ≤ kb ≤ b^{Y₀} and 3π ≤ b, so 3π(w − 2D)b^{K₂−D} ≤ b^{1+Y₀−(D−K₂)} ≤
b^{−448Y₀−3} (Lemma 4.1 (f)) ≤ b^{−447Y₀−2}/2. Second term: ν := ⌊(w − 2D)/(K₁ + 2)⌋ ≥ 4253·Y₀·ln b by Lemma 4.1 (e)
(w ≥ w₂), and ln(10/9) > 0.10536, so (9/10)^ν ≤ exp(−448.09·Y₀·ln b) ≤ b^{−448Y₀}; 2·b^{−448Y₀} ≤ b^{−447Y₀−2}/2 because
b^{Y₀−2} ≥ 4. So η_w ≤ b^{−447Y₀−2}.

G^{σ(T₀)} ≤ G^14·b^{446Y₀} by (Q2) with X = b^{Y₀}. Hence E_big ≤ 4G^14b^{446Y₀}·2b^{−447Y₀−2} = 8G^14b^{−Y₀−2} ≤ b^{−Y₀}/2
(16G^14 ≤ b²). Together E_small + E_big ≤ b^{1−Y₀}. ∎

## 5. The multinomial near its centre, without Stirling

Let b ≥ 2, k ≥ 1, D ≥ 0 with N′ := kb − 4D ≥ 0, and

  **P₀ := N′!·k^{4D} / ((k!)^b·b^{N′}).**

For an integer i ≤ k put τ_k(i) := k!/((k − i)!·k^i).

**Lemma 5.1.** (a) 1 − i²/k ≤ τ_k(i) ≤ 1 for every integer i ≤ k with |i| ≤ k (and 0 < τ_k(i) ≤ 1 for every i ≤ k).
(b) For y ∈ ℕ^b with Σ_c y_c = N′, writing y_c = k − i_c: Mult_{N′}(y) = P₀·Π_c τ_k(i_c) ≤ P₀; and if Σ_c i_c² ≤ k,
then Mult_{N′}(y) ≥ P₀·(1 − Σ_c i_c²/k).
(c) If 4D ≥ b − 1 then P₀ ≥ (kb)^{−(b−1)}.

*Proof.* (a) For 0 ≤ i ≤ k: τ_k(i) = Π_{u<i}(1 − u/k) ∈ [1 − i(i − 1)/(2k), 1], by Π(1 − x_u) ≥ 1 − Σx_u for
x_u ∈ [0, 1]. For i = −m < 0: τ_k(i) = k!·k^m/(k + m)! = Π_{u=1}^m (1 + u/k)^{−1} ∈ [Π(1 − u/k), 1] ⊂
[1 − m(m + 1)/(2k), 1] (m ≤ k). In both cases the lower bound is ≥ 1 − i²/k. (b) Σ_c i_c = kb − N′ = 4D, so
Π_c 1/(k − i_c)! = Π_c τ_k(i_c)k^{i_c}/k! = k^{4D}(k!)^{−b}Π_c τ_k(i_c). The lower bound is (a) and
Π(1 − x_c) ≥ 1 − Σx_c for x_c = i_c²/k ∈ [0, 1] (each |i_c| ≤ √k ≤ k). (c) The numbers Mult_{N′}(y) sum to 1 over
the C(N′ + b − 1, b − 1) ≤ (N′ + b − 1)^{b−1} ≤ (kb)^{b−1} vectors y, and each is ≤ P₀ by (b). ∎ [§M: exact rationals.]

## 6. The kernel

Let 0 < ρ₀ < 1/2. On ℝ define c(θ) := cos(πθ/ρ₀) and s(θ) := (π/ρ₀)·sin(πθ/ρ₀) for |θ| ≤ ρ₀/2, both 0 for
|θ| > ρ₀/2, and

  g(x) := ∫ c(θ)e(xθ)dθ  (x real),   κ₁(x) := g(x)².

**Lemma 6.1 (one variable).** (a) g is real and even, and 2πi·x·g(x) = ∫ s(θ)e(xθ)dθ for every real x.
(b) κ₁ ≥ 0 is even, and with the convolutions K := c ∗ c, K₁ := (2πi)^{−1}·s ∗ c, K₂ := −(4π²)^{−1}·s ∗ s (bounded,
supported in [−ρ₀, ρ₀]):

  κ₁(x) = ∫K(θ)e(xθ)dθ,  x·κ₁(x) = ∫K₁(θ)e(xθ)dθ,  x²·κ₁(x) = ∫K₂(θ)e(xθ)dθ,
  ∫|K| ≤ (2ρ₀/π)²,  ∫|K₁| ≤ 2ρ₀/π²,  ∫|K₂| ≤ 1/π².

(c) Σ_{x∈ℤ} κ₁(x) = ρ₀/2,  Σ_{x∈ℤ} x²κ₁(x) = 1/(8ρ₀),  Σ_{x∈ℤ} x·κ₁(x) = 0 (all absolutely convergent).

*Proof.* (a) c is even and real, so g(x) = ∫c(θ)cos(2πxθ)dθ. Integrating by parts on [−ρ₀/2, ρ₀/2], where c
vanishes at both ends and c′ = −s: 2πix·g(x) = ∫c(θ)·(d/dθ)e(xθ)dθ = −∫c′(θ)e(xθ)dθ = ∫s(θ)e(xθ)dθ.
(b) For bounded compactly supported u, v: (∫u(θ)e(xθ)dθ)(∫v(θ)e(xθ)dθ) = ∫(u ∗ v)(θ)e(xθ)dθ (Fubini), and
∫|u ∗ v| ≤ ∫|u|·∫|v|. Apply this to g·g, (x g)·g and (x g)·(x g), using (a). ∫|c| = 2ρ₀/π and ∫|s| = 2.
(c) ρ₀/2 < 1/2, so for integer x, g(x) and 2πix·g(x) are the Fourier coefficients (with the sign of x reversed)
of the functions c and s on the circle [−1/2, 1/2). Parseval: Σ_x g(x)² = ∫c² = ρ₀/2 and
Σ_x 4π²x²g(x)² = ∫s² = (π/ρ₀)²·ρ₀/2. The third sum converges absolutely (|x| ≤ (1 + x²)/2) and vanishes because κ₁
is even. ∎ [§K: numerical quadrature and summation; also the closed form g(x) = (2ρ₀/π)cos(πρ₀x)/(1 − 4ρ₀²x²).]

Now let I be a finite index set with q := |I| ≥ 1, and for v ∈ ℝ^I:

  κ(v) := Π_{c∈I} κ₁(v_c),  Q(v) := Σ_{c∈I} v_c² + (Σ_{c∈I} v_c)²,  **Δ_I² := q/ρ₀²**,  **Ψ(v) := (Δ_I² − Q(v))·κ(v).**

**Lemma 6.2 (several variables).** (a) Ψ(v) > 0 implies Q(v) < Δ_I².
(b) There is a bounded function Ψ̂ on ℝ^I, supported in [−ρ₀, ρ₀]^I, with Ψ(v) = ∫Ψ̂(θ)e(θ·v)dθ for every v ∈ ℝ^I and

  ∫|Ψ̂| ≤ (2ρ₀/π)^{2q}·q(q + 5)/(4ρ₀²).

(c) Σ_{v∈ℤ^I} Ψ(v) = **Σ₀ := (q/(2ρ₀²))·(ρ₀/2)^q** (absolutely convergent), and Σ_{v∈ℤ^I} max(0, −Ψ(v)) ≤ Σ₀.

*Proof.* (a) κ ≥ 0. (b) Q(v) = 2Σ_c v_c² + Σ_{c≠c′} v_cv_{c′}, so

  Ψ(v) = Δ_I²Π_cκ₁(v_c) − 2Σ_c v_c²κ₁(v_c)Π_{c′≠c}κ₁(v_{c′}) − Σ_{c≠c′} (v_cκ₁(v_c))(v_{c′}κ₁(v_{c′}))Π_{c″≠c,c′}κ₁(v_{c″}),

and by Lemma 6.1 (b) each product is the transform of a product of functions K, K₁, K₂ of the single coordinates.
Hence ∫|Ψ̂| ≤ Δ_I²(2ρ₀/π)^{2q} + 2q·π^{−2}·(2ρ₀/π)^{2(q−1)} + q(q − 1)·(2ρ₀/π²)²·(2ρ₀/π)^{2(q−2)}
= (2ρ₀/π)^{2q}·[q/ρ₀² + q/(2ρ₀²) + q(q − 1)/(4ρ₀²)]. (c) By Lemma 6.1 (c) and Fubini for absolutely convergent sums:
Σ_v κ(v) = (ρ₀/2)^q; Σ_v v_c²κ(v) = (8ρ₀)^{−1}(ρ₀/2)^{q−1} = (4ρ₀²)^{−1}(ρ₀/2)^q; Σ_v v_cv_{c′}κ(v) = 0 for c ≠ c′. So
Σ_v Q(v)κ(v) = (2q/(4ρ₀²))(ρ₀/2)^q = Σ₀ and Σ_vΨ(v) = (q/ρ₀²)(ρ₀/2)^q − Σ₀ = Σ₀. Finally max(0, −Ψ) ≤ Q·κ. ∎ [§K, q = 1, 2, 3.]

## 7. Proof of Theorem V

Standing assumptions of §4; in addition `KFeasible b k`, so by Theorem F (c) t := t_k is a value of r² + r³ modulo
b − 1. J is the given set of j digits; note j ≤ G²/225 < b − 1, fix c* ∉ J, I := {0, …, b − 1} ∖ (J ∪ {c*}),
q := |I| = b − 1 − j ≥ 1, ρ₀ := R₀/(46√(b − 1)) < 1/2, and Ψ, Σ₀, Δ_I of §6 for this I and ρ₀. For u ∈ ℤ^b put

  Ψ_J(u) := Π_{c∈J} 1[u_c = 0] · Ψ((u_c)_{c∈I}).

**Step 1 (what a positive value means).** Let u ∈ ℤ^b with Σ_c u_c = 0 and Ψ_J(u) > 0. Then u_c = 0 on J, so
u_{c*} = −Σ_{c∈I} u_c and Q((u_c)_{c∈I}) = Σ_{c∈I} u_c² + u_{c*}² = Σ_{c∉J} u_c²; by Lemma 6.2 (a), Σ_{c∉J} u_c² < Δ_I² =
(b − 1 − j)·46²(b − 1)/R₀² ≤ Δ². For u = N(n) − k·**1** with n ∈ A_t ⊂ 𝒞 (Σ_c u_c = kb − kb = 0) this is 2. and 3. of the
theorem, and 1. holds for every n ∈ A_t. So it suffices to prove

  **Σ_{n∈A_t} Ψ_J(N(n) − k·1) > 0.**                                                             (7.1)

**Step 2 (the Fourier side).** Let Θ := {θ ∈ ℝ^b : θ_{c*} = 0, θ_c ∈ [−1/2, 1/2) for c ∈ J, |θ_c| ≤ ρ₀ for c ∈ I}, with
the Lebesgue measure dθ on the coordinates c ≠ c*, and W(θ) := Ψ̂((θ_c)_{c∈I}). For every u ∈ ℤ^b:
Ψ_J(u) = ∫_Θ W(θ)e(θ·u)dθ (Lemma 6.2 (b) in the coordinates I; ∫_{−1/2}^{1/2} e(xθ)dθ = 1[x = 0] for integers x in the
coordinates J). With f_θ(c) := e(θ_c), e(θ·N(n)) is the summand of χ_t(f_θ) (§2), hence

  Σ_{n∈A_t} Ψ_J(N(n) − k·**1**) = ∫_Θ W(θ)·e(−kΣ_cθ_c)·χ_t(f_θ) dθ.                                          (7.2)

The same computation for the model: μ_{f_θ}^{N′} = ((1/b)Σ_a e(θ_a))^{N′} = Σ_{y∈ℕ^b, Σy=N′} Mult_{N′}(y)e(θ·y) (multinomial
theorem; N′ = w − 4D), so χ_t^mod(f_θ) = Σ_{n∈A_t} Σ_y Mult_{N′}(y)e(θ·(y + N^E(n))) and

  ∫_Θ W(θ)·e(−kΣ_cθ_c)·χ_t^mod(f_θ) dθ = Σ_{n∈A_t} m(n),   m(n) := Σ_y Mult_{N′}(y)·Ψ_J(y + N^E(n) − k·**1**).        (7.3)

**Step 3 (the error).** For θ ∈ Θ, Lemma 3.4 gives (1 + 2π)S(f_θ) ≤ 15√j + R₀, so Proposition 4.3 applies:
|χ_t(f_θ) − χ_t^mod(f_θ)| ≤ M·b^{1−Y₀}. The measure of the J-coordinates of Θ is 1, so by (7.2), (7.3), Lemma 6.2 (b):

  |Σ_{n∈A_t} Ψ_J(N(n) − k·**1**) − Σ_{n∈A_t} m(n)| ≤ M·b^{1−Y₀}·(2ρ₀/π)^{2q}·q(q + 5)/(4ρ₀²).                        (7.4)

**Step 4 (the main term).** Fix n ∈ A_t, e := N^E(n) ∈ ℕ^b (Σ_c e_c = 4D, so ‖e‖₂ ≤ 4D). For y in the sum (7.3) put
u := y + e − k·**1**; Σ_c u_c = 0, y_c = k − i_c with i_c := e_c − u_c, and by Lemma 5.1 (b) Mult_{N′}(y) = P₀·ϑ(u) with
0 < ϑ(u) ≤ 1. The map y ↦ u is injective and its image contains every u ∈ ℤ^b with Σu = 0, u_c = 0 on J and
Σ_{c∉J} u_c² < Δ_I² (then y_c = k − e_c + u_c ≥ k − 4D − Δ ≥ 0, Lemma 4.1 (d)). For those u,
Σ_c i_c² ≤ (‖e‖₂ + ‖u‖₂)² ≤ (4D + Δ)² ≤ k/4, so ϑ(u) ≥ 3/4 (Lemma 5.1 (b)). The u with u_J = 0, Σu = 0 correspond
bijectively to v = (u_c)_{c∈I} ∈ ℤ^I, and Ψ_J(u) = Ψ(v). Split Ψ = Ψ⁺ − Ψ⁻ (positive and negative parts); Ψ⁺ is
supported where ϑ ≥ 3/4, and ϑ ≤ 1 everywhere, so with Lemma 6.2 (c)

  m(n) ≥ P₀·[(3/4)Σ_vΨ⁺(v) − Σ_vΨ⁻(v)] = P₀·[(3/4)Σ₀ − (1/4)Σ_vΨ⁻(v)] ≥ P₀·Σ₀/2.

A_t contains every n ∈ 𝒞 in one residue class r₀ modulo b − 1 (r₀² + r₀³ ≡ t), so |A_t| ≥ ⌊M/(b − 1)⌋ ≥ M/(2b)
(M ≥ 2b^{L−1} ≥ 2b). With Lemma 5.1 (c) (4D ≥ b − 1 by Lemma 4.1 (c)):

  Σ_{n∈A_t} m(n) ≥ (M/(2b))·(kb)^{−(b−1)}·(q/(4ρ₀²))·(ρ₀/2)^q.                                               (7.5)

**Step 5 (conclusion).** (7.1) follows from (7.4) and (7.5) if

  (kb)^{−(b−1)}·(ρ₀/2)^q/(8b) > b^{1−Y₀}·(4ρ₀²/π²)^q·(q + 5)/4,  i.e.  b^{Y₀} > 2b²(q + 5)·(8ρ₀/π²)^q·(kb)^{b−1}.

Now 8ρ₀/π² < 1, q + 5 ≤ b + 4 ≤ 2b, and b^{Y₀} ≥ b⁴(kb)^{b−1} > 4b³(kb)^{b−1} by the definition of Y₀. ∎

## 8. Proof of Theorem R

Standing assumptions of §4 with R₀ = 12, j = 0, and `KFeasible b k`; t := t_k, A := A_t, d := b − 1,
χ(θ) = χ_t(f_{θ̃}) for θ ∈ ℝ^d (θ̃ = (θ, 0)), **1′** := (1, …, 1) ∈ ℝ^d, F(θ) := χ(θ)·e(−kθ·**1′**).

**Step 1 (inversion).** T := #{n ∈ A : N(n) = k·**1**} = ∫_{[−1/2,1/2)^d} F(θ)dθ. Indeed F(θ) = Σ_{n∈A} e(Σ_{c<d} θ_c(N_c(n) − k)),
the integral of each term is 1 if N_c(n) = k for all c < d and 0 otherwise, and then N_{b−1}(n) = kb − dk = k too.

**Step 2 (the symmetry; coherence of the b − 1 major arcs).** F is ℤ^d-periodic, and **F(θ + P_J) = F(θ) for every
integer J.** Proof: (P_J, 0) differs from J·ω, ω := (c/(b − 1))_{c<b}, by the integer vector (0, …, 0, J), so
χ(θ + P_J) = Σ_{n∈A} e(θ̃·N(n))·e(J·Σ_c c·N_c(n)/(b − 1)) = e(Jt/(b − 1))·χ(θ) by Theorem F (a) (Σ_c cN_c(n) ≡ n² + n³ ≡ t).
And e(−k(θ + P_J)·**1′**) = e(−kθ·**1′**)·e(−kJ(b − 2)/2), since Σ_{c<b−1} c/(b − 1) = (b − 2)/2. Write
t = kb(b − 1)/2 + m(b − 1) with an integer m; the product of the two phases is e(J[kb/2 + m − k(b − 2)/2]) = e(J(k + m)) = 1.
(If instead A were defined with a residue t ≢ t_k, the same computation gives the phase e(J(t − t_k)/(b − 1)), and
the sum of the b − 1 major arcs below would vanish: the arcs are coherent exactly for the feasible residue.)
[§S tests the symmetry exactly on small classes; `probe2.py` at 10⁷ roots.]

**Step 3 (the major arcs are disjoint).** For an integer i ≢ 0 (mod d): Σ_{c<d} ‖ic/d‖² ≥ d/64. Proof: with
γ := gcd(i, d) and d′ := d/γ ≥ 2 the numbers ic/d mod 1 (c < d) are the fractions c′/d′ (c′ < d′), each taken γ
times. For d′ ≥ 4 at least d′/4 of the c′ lie in [d′/4, 3d′/4], where ‖c′/d′‖ ≥ 1/4: sum ≥ d′/64. For d′ = 2 the
sum is 1/4 ≥ 2/64, for d′ = 3 it is 2/9 ≥ 3/64. Multiply by γ. ∎ [§S] Hence for J ≢ J′ (mod d) and m ∈ ℤ^d,
‖P_J − P_{J′} − m‖₂ ≥ (d/64)^{1/2} > 1/2, so the b − 1 balls B_J := {θ : ‖θ − P_J‖₂ ≤ 1/4} have pairwise disjoint images
in ℝ^d/ℤ^d, each ball is mapped injectively (diameter 1/2 < 1), and the complement of the images is 𝔪. By Steps
1, 2 and periodicity:

  T = (b − 1)·∫_{‖θ‖₂≤1/4} F(θ)dθ + ∫_𝔪 F(θ)dθ.                                                     (8.1)

**Step 4 (the major arc at 0).** For ‖θ‖₂ ≤ 1/4, Lemma 3.4 (second form: 1/4 ≤ 12/46) gives (1 + 2π)S(f_{θ̃}) ≤ 12 = R₀,
so by Proposition 4.3 |χ(θ) − χ^mod(θ)| ≤ M·b^{1−Y₀}, χ^mod(θ) := χ_t^mod(f_{θ̃}); the ball has volume ≤ 1. As in (7.3),
χ^mod(θ)e(−kθ·**1′**) = Σ_{n∈A} Σ_y Mult_{N′}(y)e(Σ_{c<d} θ_c(y_c + N^E_c(n) − k)), so

  ∫_{[−1/2,1/2)^d} χ^mod(θ)e(−kθ·**1′**)dθ = Σ_{n∈A} Mult_{N′}(k·**1** − N^E(n)) ≥ |A|·P₀·(1 − (4D)²/k) ≥ (3/4)|A|P₀

(the vector y = k·**1** − N^E(n) is the only one with y_c + N^E_c(n) = k for c < d; Lemma 5.1 (b) with i = N^E(n),
Σ i_c² ≤ (4D)² ≤ k/4). On the cube minus the ball the integrand is at most |A|·|μ_θ|^{N′}, μ_θ := (1/b)(1 + Σ_{c<d} e(θ_c)).
For complex z_a of modulus 1, |Σ_{a<b} z_a|² = b² − Σ_{a<a′}|z_a − z_{a′}|² ≤ b² − Σ_{c<d}|e(θ_c) − 1|² = b² − 4Σ_c sin²(πθ_c) ≤
b² − 16‖θ‖₂² for θ ∈ [−1/2, 1/2]^d (|sin πx| ≥ 2|x| for |x| ≤ 1/2). So |μ_θ|^{N′} ≤ exp(−8N′‖θ‖₂²/b²) ≤ exp(−N′/(2b²)) for
‖θ‖₂ ≥ 1/4, and N′ ≥ kb/2, k ≥ 4b²·ln(kb) + 6b (Lemma 4.1 (d)) give exp(−N′/(2b²)) ≤ exp(−k/(4b)) ≤ (kb)^{−b}/4 ≤ P₀/4.
Finally M·b^{1−Y₀} ≤ 2b|A|·b^{1−Y₀} ≤ 2|A|·b^{−2}(kb)^{−(b−1)} ≤ |A|P₀/4. Hence

  Re ∫_{‖θ‖₂≤1/4} F(θ)dθ ≥ |A|P₀·(3/4 − 1/4 − 1/4) = |A|P₀/4.

**Step 5.** T is real; by (8.1), T ≥ (b − 1)|A|P₀/4 − ∫_𝔪|χ(θ)|dθ. The measure of 𝔪 is ≤ 1 and P₀ ≥ (kb)^{−(b−1)}, which
gives the last two sentences of the theorem. ∎

## 9. Proof of Proposition G

(a) (L2) at t = a/b, z = 0 gives |φ_f(a/b)| ≤ g(a). φ_f(a/b) = (1/b)Σ_c f(c)e(−ac/b) is the discrete Fourier transform
of f, so Σ_{a<b}|φ_f(a/b)|² = (1/b)Σ_c|f(c)|² = 1, and 1 = Σ|φ_f(a/b)|² ≤ max_a|φ_f(a/b)|·Σ_a|φ_f(a/b)|.

(b) Every c < 2^r is Σ_{i<r} c_i2^i with bits c_i, and (−1)^{s₂(c)}e(−ac/b) = Π_i (−e(−a2^i/b))^{c_i}; so
φ_f(a/b) = Π_{i<r} (1 − e(−a2^i/b))/2 and |φ_f(a/b)| = Π_{i<r} |sin(πa2^i/b)|. For every real y,
|sin y·sin 2y| = 2 sin²y·|cos y| ≤ max_{0≤u≤1} 2(1 − u²)u = 4/(3√3). Pair the factors i = 2l, 2l + 1 (y = πa2^{2l}/b):
|φ_f(a/b)| ≤ (4/(3√3))^{⌊r/2⌋}. 3√3/4 > 1.299, and 1.299^{⌊r/2⌋} ≥ 1.299^{(r−1)/2} = b^{log₂(1.299)/2}/1.299^{1/2} ≥ b^{0.188}/1.14.
If G^447 ≤ b held we would have 2^{r/447} = b^{1/447} ≥ G ≥ 1.299^{⌊r/2⌋} ≥ 2^{0.377⌊r/2⌋}, i.e. r ≥ 168·⌊r/2⌋, false
for r ≥ 2. ∎ [§G]

## 10. Numbers

- b₀: (L¹) holds for b ≥ 2^5562 (R₀ = 1, j = 0), 2^5564 (R₀ = 12, j = 0, Theorem R; or R₀ = 1, j = 1), 2^5566 (12, 1) [§P].
- Δ = 46(b − 1)/R₀; the largest admissible R₀ at j = 0 is ⌊b^{1/447}⌋ − ℒ − 5 (4976 at b = 2^6000).
- K(b) = b⁴ (far from optimal: the proof needs k ≥ 1.9·10¹¹·b²·ln²(kb)).
- Edge size D = (37548·Y₀ + 2)(ℒ + 1) with Y₀ = 4 + ⌈(b − 1)·log_b(kb)⌉: about 5.4·10⁴·b·ln(kb) digits at each end of
  each power are kept exactly; the comparison error is M·b^{1−Y₀} ≤ M·b^{−3}(kb)^{−(b−1)}.
- The constants 84, 232, 257, 710, 10, 26, 31, 74 are those of `Conj10.invTwo` and `WeylTop.invTop 3`; 447 = 446 + 1,
  446 = (2·84 + 232) + (2·10 + 26).

## Appendix A. Classical facts used

Chinese remainder theorem; s_b(N) ≡ N (mod b − 1); orthogonality of characters on ℤ/q and on the circle; the
multinomial theorem; Cauchy–Schwarz; Fubini for bounded compactly supported functions and for absolutely
convergent sums; integration by parts; Parseval's identity for square-integrable functions on the circle;
Π(1 − x_u) ≥ 1 − Σx_u for x_u ∈ [0, 1]; |sin πx| ≥ 2|x| for |x| ≤ 1/2; |e(x) − 1| = 2|sin πx|; the number of
compositions of N′ into b parts is C(N′ + b − 1, b − 1) ≤ (N′ + b − 1)^{b−1}; |Σ z_a|² = bΣ|z_a|² − Σ_{a<a′}|z_a − z_{a′}|².

## Appendix B. What is cited from the program, and how each hypothesis was re-read for a fixed base

| used in | Lean statement (file) | hypotheses it has | what was re-read |
|---|---|---|---|
| Lemma 2.1 | `Ladder.pdig_expansion`, `pdigE_expansion` (`ExpandL.lean:42, 56`) | b ≥ 2, N < b^w, 2D ≤ w | nothing: no `Setup` |
| Lemma 2.2 | `Ladder.chi_subL` (`ExpandL.lean`) | `Setup` | re-proved here in 5 lines for the residue t and the exponent w − 4D; `hw` was used for the exponent only |
| Lemma 2.3 | `Ladder.arcsJ` (`Transfer3.lean:57`), `Conj10.transfer10` (`Transfer.lean:85`), `Ladder.transfer_top3` | `Setup` | **source reading**: only `hM`, `hN`, `s2`, `s3` are used; not compiled in this leg |
| Theorem 2.4 | `Ladder.compareL` (`CompareL.lean:428`) | `Arcs`, `Loc`, `HypL` | nothing: stated for all w₂, w₃ |
| (Q1) | `DigitSum.stabIndex_log` (`Smooth.lean:236`) | b ≥ 2 | nothing |
| (Q2), (Q3) | `Ladder.sigma_le_arcs`, `hsmall_real` (`ParamsJ.lean:265, 284`) | 2^1227 ≤ b, Γ^{446(r+1)} ≤ b^r, X ≥ 1, Γ ≥ 1 | nothing: Γ, X are arbitrary naturals (the ladder's `GJ b m`, `b^(m+4)·2^j` are replaced by G, b^{Y₀}·2^j) |
| Lemma 3.2, 3.3 | `DigitSum.norm_phi_le_inv`, `norm_phi_le_near`, `norm_phi_le_env`, `sum_env_le` (`Phi.lean`, `Envelope.lean`) | b ≥ 2 (resp. b > 0) | nothing |

The ladder's own instantiation (`hypJ`, `etaL_leJ`, `eaddJ`) assumes b ≤ 3w₂, 3w₃ and w₂ + w₃ = b and is **not**
used; §4 replaces it.
