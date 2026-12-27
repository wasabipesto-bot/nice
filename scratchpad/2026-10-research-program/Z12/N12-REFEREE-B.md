# Referee B on N12 (`Z12/N12-LARGE-COMPONENTS.md`): the low side and the divisibility rows

Marks [P] proved here by me, [L] read (declaration or record named), [C] computed (file named), [J] judgement.
Files `Z12/n12-refB/` (`n122.py` → `n122.out`, `surv.py` → `surv.out`). I am the author of N6 and N7. I did not
read `Z12/N12-REFEREE-A.md` or `Z12/n12-refA/`. No source text of the outside package is reproduced.

## State

- 03:11 UTC (date -u): brief and N12 read whole; N2 Lemma 2.7 (its own text, my earlier reading), N8 §3, the TL.2
  record of Proposition TV, my N7 and the N7 referee's §B, §D re-read.
- 03:12 UTC: `n122.py` under `timeout 20` (about a second). 03:14 UTC: `surv.py` under `timeout 20` (about a second).
- 03:15 UTC (date -u): report written. Nothing of mine runs (ps read). The M4 and eventeo were not used.

## Verdicts (errors first)

1. **N12.2 (low start): CONFIRMED AFTER REPAIR.** One arithmetic slip, harmless for the conclusion (§1).
2. **N12.3 (low transfer, per step): CONFIRMED** [P, given Proposition TV]; TV is used inside its proved range;
   "Z12.11 is not needed" is right for the exterior path (§2). The claim on the uniform lemma: CONFIRMED.
3. **N7.2 verbatim, N7.3/N7.4 with q: CONFIRMED.** Every use of ℓ = b/2 in my proofs reduces to "log_q b ≤ 2",
   i.e. q ≥ √b, which holds (§3). **N12.4: CONFIRMED** (holds for every b ≥ 6; stronger than N7.1). **N12.5:
   CONFIRMED**; p > b^(1/10) is exactly what its proof needs and suffices; it is not shown necessary (§4).
4. Computations (§5): no violation; they cannot reach the lemmas' real sizes.

**Errors found:** one, in N12.2's induction (below). No error that touches a conclusion.

## 1. Lemma N12.2 against N2's recursion

N2 Lemma 2.7 [L, `Z12/N2-ODD-PRIME-POWERS.md` §2.6]: f_k counts n < b^k with n mod b irregular or W_k(n) not good;
f_(k+1) ≤ b·f_k + b^k·(bad z per good x), where for x < b^k good with regular x₀, writing n = x + b^k z, the new digits
are d_k(n²) ≡ c₂ + 2x₀z, d_k(n³) ≡ c₃ + 3x₀²z (mod b), and W_(k+1) fails iff one of them lies in D (the 2k entries
plus F, |D| ≤ 2k + m) or they are equal. The count of z hitting one value is 0 or gcd(μ, b) (N2's F1). This is the
general-b part of N2's proof; N6.3 states it correctly; N12.2 uses it correctly.
- Irregular x₀ (≡ 0, 1, 2·3⁻¹ mod p or mod q): ≤ 3q + 3p values. [P]
- Regular x₀: x₀² ≢ x₀³ (b ∤ x₀²(x₀ − 1)); CRT fibres ≤ 2·2 = 4 (squares) and ≤ 3·3 = 9 (cubes): f₁ ≤ 3(p+q) + 13m. [P]
- Step: gcd(2x₀, b) = gcd(3x₀², b) = gcd(x₀(3x₀ − 2), b) = 1 (b odd, 3 ∤ b, x₀ regular): ≤ 2|D| + 1 ≤ 4k + 2m + 1. [P]
- Induction: b·f_k ≤ b^k·[3(p+q) + 13m + Σ_(i<k)(4i + 1 + 2m)] = b^k·[3(p+q) + 2k² − k − 1 + (2k + 11)m]. [P]

**Error.** N12.2 bounds the bracket by 3(p+q) + 2·startCost(k, m), startCost = 2k² + k + (2k + 3)m. The m-coefficient
2k + 11 exceeds 2(2k + 3) = 4k + 6 for k = 1, 2 (13m > 10m, 15m > 14m). So the displayed inequality is not
proved for k ≤ 2 and m ≥ 3 (k = 1) or m ≥ 2 (k = 2) beyond the k-slack. **Repair:** use 3·startCost (13 ≤ 15,
15 ≤ 21, and 2k + 11 ≤ 3(2k + 3) always; 2k² − k − 1 ≤ 3(2k² + k)). The conclusion survives: with Λ = ⌊p/4⌋,
Λ(3(p+q) + 3S) ≤ (p/4)·6q + (3p/4)S ≤ 1.5b + 0.75bS ≤ 2bS for S ≥ 3, so Λ·failures ≤ 2·b^k·startCost as stated. [P]
[C, `n122.out`] b = 35, 65, 77, 91, 247 (some outside F₃: the lemma does not need the family), k = 1, 2, m ∈ {0, 3, 6,
10} with F chosen greedily to maximise the first-digit failures: both the claimed and the repaired bound hold in all
40 cases (the irregular slack covers the slip at these sizes); maximal regular fibres 4 and 9 are attained at b = 247.
The consumer change (Λ for 2^(s/3), `mean_start` constant 6, `inventory_start` needs 1000(2T+10)² ≤ Λ, ≈ 5.4·10⁹ ≤
b^(1/10)/4) is a constant [L, port log legs 8 and 16; P for the arithmetic].

## 2. Lemma N12.3, derived

Setting as N8 §3 [L, refereed]: root n = x + Pz, P = b^r, B = b^m, m = ⌊i/6⌋, r = i − m ∈ [5m, 5m + 5]; W = C(x) +
(2a, 3a²)z mod B. Take L = (b^(m−1)ℤ/B)², φ̃ = E[φ | W mod L] (uniform W), f = φ − φ̃, |f| ≤ 4.
- (c′) supp f̂ ⊆ complement of ann(L) = (bℤ/B)². For p there, some prime r ∣ b has min_i v_r(p_i) < e_r := v_r(b), so
  v_r(Q_p) = m·e_r − min v_r(p_i) ≥ (m − 1)e_r + 1 =: β₀. [P]
- (d′) The character e(p·W/B) is constant in z iff Q_p ∣ u′·2a + v′·3a² ((u′, v′) = p/gcd, primitive mod Q_p), which
  needs r^β ∣ a(2u′ + 3v′a), β = v_r(Q_p), with u′, v′ not both ≡ 0 mod r. For r ≥ 5: Pr_a ≤ 2r^(−⌈β/2⌉) ≤
  2(r^(e_r))^(−(m−1)/2) ≤ 2c^(−(m−1)/2). So E_unif Ψ ≤ 16·2c^(−(m−1)/2) (Σ|f̂|² ≤ 16). [P] [C, `surv.out`: the
  bound 2r^(−⌈β/2⌉) holds, and is attained at odd β, for r = 5, 7, 11, 13, β ≤ 3 (r⁹ ≤ 6·10⁶), every primitive (u, v).]
- TV [L, TL.2 record: b ≥ 3, 5m ≤ r ≤ 5m + 5, hypothesis τ(P) ≤ b^(m/16), no prime-power hypothesis]: at b = pq,
  τ(b^r) = (r + 1)² ≤ b^(m/16) for m ≥ 192 and b ≥ 2^120000. Inside its proved range. [P for the check]
- (e′) φ̃ averages the top digit pair over all b² pairs; Σ_(top) weight μ_v(top) = (size μ_v)₂ and size μ_v = size μ
  − 2(i − 1) does not depend on v, so with `mass_add` the φ̃ part is exactly ρ_(i−1)(μ). This is N8.2 (e) with
  n = 1 and no class. [P, given N8's identities as refereed]
- Hence |ρ_i − ρ_(i−1)| ≤ 4^i·4^i·4(6c^(−(m−1)/4) + 16b^(−m/32)) ≤ E(i) (p_i ≥ 4^(−i) from size μ − 2i ≥ b/2). Sizes:
  2^(4i+5)·2^(−50(i/6−2)) = 2^(105 − 4.33i); Σ_(i≥1153) < 2^(−4880) < 2^(−4800). [P]
- Use: weighted with `expose_high` (w ≥ 0, Σw = high ≤ 2a by `HighLaw`) this gives h₁ with 2^(−4800)·2a ≤ 0.035a. No
  start estimate at depths 974–1152 and no κ-comparison is used, so Theorem N8/Z12.11 is indeed not needed. [P, L]
- Why it fails at b = 2ℓ and not here: N8 had to keep classes mod 2^n because c = 2 there; here c ≥ 2^200. [P]
- The uniform lemma's falsity at pq: the mode (0, q^(k+1)w), w ∤ p, gives N/B = p^(−⌈(k+1)/2⌉) (the N7-referee
  wave with p for 2); X = b^(k/2) > 2p^(⌈(k+1)/2⌉) for k ≥ 3 since b > p². Off the path once N12.3 replaces it. [P]
Limit: `block_step`'s per-step b^(−3) is NOT given (E(1153) ≈ 2^(−4880) ≫ b^(−3)); it is not needed (N8 §1).

## 3. N7.2, N7.3, N7.4 with q: every use of ℓ = b/2

I went through N7 §2.3, §2.5 and the N7 referee's §C, §D line by line.
- N7.2: no prime at all (powers of b; U = b^(L−g−q) from `baseAI`). Verbatim. [P]
- N7.3: the only base-dependent step is log_ℓ(3R⁴) = 4g·log_ℓ b + log_ℓ 3 ≤ 8g + 1, which used log_ℓ b = 1 + log_ℓ 2
  ≤ 2. With q: log_q b = 1 + log_q p < 2 because q > √b. v_q(G) ≥ 15g needs v_q(R) = g: true (v_q(b) = 1). Total
  ≤ 10g − 1 < 15g. q ≥ √b suffices (even q ≥ b^(1/2.75) would). [P]
- N7.4: τ(R²¹⁰) = (210g + 1)² because b has two primes (as at 2ℓ); the gcd bound gcd(6q^g k, N) ≤ 6q^g·gcd(k, N) and
  Σ gcd(k, N) ≤ K·τ(N) are base-free. Discarded fraction ≤ 2/q^g + 6(210g+1)²/R¹¹⁰; excluded d ≤ R⁻⁵ + 1/q^g. The
  N7 referee's C ≤ 7 carries over (it used ℓ^g ≤ R only). [P]
- `small_rate`: 7/q^g ≤ 7y² needs q^g ≥ R^(1/2) = b^(g/2), i.e. q ≥ √b. This is the one place where the size of
  the cofactor matters: at 2ℓ it was 2^g ≤ R^(1/2); at pq it is p^g ≤ R^(1/2) ⟺ p ≤ √b. Holds (p < q). [P]
- No other use of ℓ > b/3 or of the cofactor 2 found in N7.3/N7.4 or their consumers as read in N7. [J on the
  completeness of my own re-reading]

## 4. Lemmas N12.4 and N12.5, derived

**N12.4 [P].** S := {r ∣ b : v_r(3cj) ≥ 42g·e_r}; Π_S r^(42g e_r) ≤ 3c|j| < 3R²² gives Π_S r^(e_r) < 3^(1/(42g))·b^(22/42)
≤ b^0.53, so D := Π_(r∉S) r^(e_r) ≥ b^0.47 > 1. For r ∉ S and a ≠ 0, v_r(Aa) ≥ 42g e_r > v_r(3cj), so v_r(a′) =
v_r(3cj); a = 0 gives a′ = 3cj ≠ 0. If W = b^x ∣ a′m, then D^x divides the S^c-part of a′m, which is ≤ 3c|j|·m <
3R²²·4L⁴ ≤ 12L^(4.06); but D^x ≥ W^0.47 ≥ L^7.5. Contradiction. ∎ Needs ScaleAC's c ≤ R¹⁷, J ≤ R⁵ (as N7.1); holds for
every b ≥ 6, b = 2ℓ included. CONFIRMED.

**N12.5 [P].** In the branch V = U·R¹⁰d, Q ∣ C·X with X = r + jR¹⁰d is to be refuted. For r′^e ∥ b with r′^(10e) > b:
v_(r′)(r) ≤ g·log_(r′) b < 10ge ≤ v_(r′)(jR¹⁰d) (r ≠ 0), so v_(r′)(X) = v_(r′)(r) for EVERY r′ ∣ b, and the b-part of X
equals that of r, ≤ |r| ≤ b^g. R⁷³⁰ ∣ Q ∣ CX then forces the b-part of C ≥ b^(730g)/b^g > b^(700g) = R⁷⁰⁰ > C.
Contradiction. ∎ The size branch is `tinyAG` (base-free). CONFIRMED.
**The threshold.** The proof uses r′^(10e) > b for each component: at b = pq this is p¹⁰ > b ⟺ q < p⁹, F₃'s
condition. It suffices. It is where this argument stops, not a proven boundary: at q ≥ p¹⁰ v_p(r) may reach 10g,
and the one-prime fallback (q alone) needs 701·log_q b < 730, i.e. q > b^0.96, impossible for b = pq with large p. A
counterexample to `separateAG` itself at q ≥ p¹⁰ was not attempted (exponents in the hundreds). [P, J]
R16, R20, R22 need no more than this lemma [L, N7 and its referee: `quadAG` takes `separateAG`'s conclusion].

## 5. What the computations can and cannot show

- `n122`: N12.2's bound at k ≤ 2, b ≤ 247; cannot show the slip (masked by the irregular-class slack at small b),
  nor anything about the consumer's sizes.
- `surv`: the survival bound of N12.3 (d′) per prime; cannot test TV or the sizes (m ≥ 192, b ≥ 2^120000).
- N12.4, N12.5: exponents (R⁴², R⁷³⁰, L¹⁶) put every non-vacuous instance out of reach; not computed.

## 6. What stays unread

- The consumers of N7.3/N7.4 beyond what N7 and its referee read (`SceneAG`, `moment`, `combine`, `Retained.factor`).
- Proposition TV's proof (used as recorded, read twice by others).
- N8.2's identity (e) beyond N8 and its referee (I re-derived only the n = 1, no-class case).
- The family, the bridge (N12.1), the census of compiled steps and G1: Referee A's part, not mine.

## Slips

None. Two Python runs on ivory under `timeout 20` with nice/ionice/ulimit, about a second each; nothing under /tmp;
no Lean; the report under review not edited.
