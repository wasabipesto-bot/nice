# Line E: the edge model as a theorem (PROOF)

Written 2026-12-12 02:24–02:40 UTC. Engine: `LEAN610/BLUEPRINT-6.md` §4, cited as D1, D2 (`es_chain`), D3
((F0)–(F8)), D4.1, D4.2, D4.5, D4.6 and used exactly as stated there. D4.4, D4.7, D4.8, D4.9 are **replaced by
stronger forms proved in full below** (Lemma P, Lemma C, Proposition X, Theorem E1). Checks: `check.py`
(output `check_out.txt`, all passed), probes `probe.py` / `probe_out.txt`, `probe_occ.py` / `probe_occ_out.txt`.

Notation: e(t) = exp(2πit); digit_t(N) = ⌊N/b^t⌋ mod b; a *position* is a pair p = (e, t), e ∈ {2, 3}, meaning
digit_t(n^e); θ denotes a real number with |θ| ≤ 1, different at each occurrence; (N)_q = N(N−1)⋯(N−q+1);
for y ∈ ℕ^q, y! = ∏ y_i! and |y| = Σ y_i.

---------------------------------------------------------------------------------------------------------

## 0. Results in one page

**Parameters.** Inputs: integers j ≥ 1 (number of positions), ρ ≥ 1 (accuracy), σ ≥ 0 (exceptional
proportion), h ≥ 0 (size of the top block). With ℓ = ⌊log₂ b⌋:

  d = 3j + ρ, δ = b^−d, κ = 26d + 1, W = 160j + 53ρ + σ + 5, λ = 4(W(ℓ + 1) + j + 4), G₀ = 2^(λ/2),
  L = ⌊(b + 3)/5⌋, m = L − 1 − h.

(Identity used: W = 4j + ρ + 2κ + σ + 3.) **Size hypothesis (S):** b ≥ 2^100 and b ≥ 64(W + h)·log₂ b.
Under (S), 3λ + κ ≤ m and 3m ≤ b − 1 (§1.3). A *low-block length* s is admissible if λ ≤ s and
2s + λ + κ ≤ m (s = λ always is). Put T = m − s, X = b^T.

**Decomposition of roots.** Every n with b^(L−1) ≤ n < b^L is uniquely n = H·b^m + x·b^s + a with
H = ⌊n/b^m⌋ (the top h + 1 digits of n), x < X (the free middle), a < b^s (the low block).

**Middle positions** 𝓜(s, m): (2, t) with s + λ ≤ t ≤ 2m − κ − 2, and (3, t) with s + λ ≤ t ≤ 3m − κ − 2.
Their number g satisfies b − g ∈ [2s + 2λ + 2κ + 5h + 4, 2s + 2λ + 2κ + 5h + 7] (for s = λ: all but
4λ + 2κ + 5h + O(1) = O((j + ρ + σ)·log b + h) of the b digit positions of n², n³).

**Theorem E1 (every low part outside one exceptional set).** Assume (S). There is a set E of residues
modulo b^λ with **#E < b^(λ−σ)**, depending only on (b, j, ρ, σ), such that

  for every admissible s, every integer H ≥ 0, every a < b^s with (a mod b^λ) ∉ E, every J ⊂ 𝓜(s, m) with
  1 ≤ #J ≤ j and every v : J → {0, …, b−1}:
  | #{x < X : digit_t((H·b^m + x·b^s + a)^e) = v(e, t) for all (e, t) ∈ J} − X·b^(−#J) | ≤ 2·X·b^(−#J−ρ).

Quantifier order: ∀ j, ρ, σ, h ∀ b with (S) ∃ E ∀ s ∀ H ∀ a ∉ E (mod b^λ) ∀ J ∀ v. E does not depend on s, H,
J, v, h; it depends on j (and ρ, σ) through λ and κ; the set built for j serves every j′ ≤ j. The relative
error is 2b^−ρ, and j may be as large as (S) allows: **j ≈ b/(10⁴·log₂ b)**.

**Covered roots.** R := {n ∈ I_b : n lies in a block [H b^m, (H+1) b^m) ⊂ I_b, and n mod b^λ ∉ E}.
Then #(I_b ∖ R) ≤ (b^−σ + 3·b^(−1/3−h))·#I_b, and for J, v as above
#{n ∈ R : pattern} = #R·b^(−#J)·(1 + 2θb^−ρ) (Corollary E1.1). Low parts in E are excluded because the proof
needs it; *some* exclusion is necessary (Remark E1.3: if b^(λ+1) | a the middle position (2, s+λ) is constant).
No condition b mod 5 ≠ 1 is used except that I_b is empty otherwise; no coprimality of a with b is needed.

**Theorem E2 (factorial moments).** For A ⊂ ℕ let N_A(n) = #{v < b : #{p ∈ 𝓜 : digit_p(n) = v} ∈ A}
(A = {0}: values missing from the middle; A = {r}: values occurring exactly r times). For q ≥ 1 put
K = ⌈e²q + ρ ln b⌉ and assume j ≥ 2K − 1. Then for every block (H, a ∉ E) — hence on average over R —

  | E_x[(N_A)_q] − E_model[(N_A)_q] | ≤ 8e^(2q)·b^(q−ρ),

the model being g independent uniform digits in {0, …, b−1}. Consequences (§6): with ρ = 2,
**the number of distinct values among all b digits of n², n³ is (1 − e^−1)·b + θ(t√b + 2(4λ + 2κ + 5h + 8))**
for all n ∈ R outside a proportion 2/t², with λ = O(log² b) here; every normalised moment of fixed order q₀ of
N_A over R equals the model's up to O_{q₀}(b^(q₀/2−ρ)); hence the CLT over I_b **if** the model's
occupancy CLT holds in moment form (not proved here).

**Theorem E3 (the middle given the edges).** For every event 𝓔 that depends only on the top block H and the
low block n mod b^s (e.g. any condition on the digits of n², n³ below position s, or on the top h+1 digits
of n), |P_{I_b}(pattern on J | 𝓔) − b^(−#J)| ≤ 2b^(−#J−ρ) + P_{I_b}(n ∉ R | 𝓔). The last term cannot be
dropped (an edge event concentrated on b^(λ+1) | a breaks it, Remark E1.3), and positions s ≤ t < s + λ are
not covered (position s itself is never uniform given a when b is even, Proposition E3.2). Leading digits of
n², n³: Corollary E3.3.

---------------------------------------------------------------------------------------------------------

## 1. Setting

### 1.1 I_b is an interval with four shapes

Let b ≥ 64, b mod 5 ≠ 1, L = ⌊(b+3)/5⌋, τ = (b + 3) mod 5 ∈ {0, 1, 2, 3} (so b = 5L − 3 + τ), P = b^(L−1).

**Lemma 1.1.** I_b = {n : ℓ(n²) + ℓ(n³) = b} is the set of integers n with αP ≤ n < βP, where
(α, β) = (1, b^(1/3)), (b^(1/3), b^(1/2)), (b^(1/2), b^(2/3)), (b^(2/3), b) for τ = 0, 1, 2, 3. On I_b,
ℓ(n²) and ℓ(n³) are constant.

*Proof.* If n has N digits, ℓ(n²) ∈ {2N−1, 2N}, ℓ(n³) ∈ {3N−2, 3N−1, 3N}, so the sum is in [5N−3, 5N]. As
5L − 3 ≤ b ≤ 5L, N ≥ L + 1 gives a sum ≥ 5L + 2 > b and N ≤ L − 1 a sum ≤ 5L − 5 < b; so N = L. Then
ℓ(n²) + ℓ(n³) = 5L − 3 + [n³ ≥ bP³] + [n² ≥ bP²] + [n³ ≥ b²P³], and the three conditions are
u ≥ b^(1/3), u ≥ b^(1/2), u ≥ b^(2/3) for u = n/P: nested. The sum is b iff exactly τ hold. ∎ (check §8)

**Lemma 1.2.** For b ≥ 2^100, #I_b ≥ (b^(1/3) − 1)P − 1, and the roots of I_b not contained in a full block
[Hb^m, (H+1)b^m) ⊂ I_b number < 2b^m ≤ 3b^(−1/3−h)·#I_b.

*Proof.* β − α ≥ b^(1/3) − 1 in all four cases (b^(1/2) − b^(1/3) ≥ b^(1/3) − 1 for b ≥ 64). An interval
meets at most two blocks that it does not contain. The ratio: check N7. ∎

### 1.2 Blocks

For H ≥ 0 the block of H is {H b^m + x b^s + a : x < X, a < b^s}; for fixed (H, a) the *fibre* is
{n₀ + x b^s : x < X}, n₀ := H b^m + a. As λ ≤ s ≤ m, **n₀ ≡ a (mod b^λ)**. Since n ≡ a (mod b^s), the digits
of n², n³ at positions < s are those of a² mod b^s, a³ mod b^s: functions of a.

### 1.3 Size facts under (S)

(a) 3λ + κ ≤ m. *Proof.* L ≥ (b − 1)/5, so it suffices that b ≥ 15λ + 5κ + 5h + 6. Now
15λ = 60W(ℓ+1) + 60j + 240, κ ≤ W, 60j + 246 ≤ 2W, so 15λ + 5κ + 5h + 6 ≤ 60W·log₂ b + 127W + 5h ≤
62W·log₂ b + 5h (log₂ b ≥ 100) ≤ 64(W + h)·log₂ b ≤ b. ∎ (check N2 at the threshold, 1296 cases)
(b) 3m ≤ 3L − 3 < b, so every middle position has t + 1 ≤ b (needed for (F6), (F8)).
(c) The count b − g: g = (2m − κ − 1 − s − λ) + (3m − κ − 1 − s − λ) = 5m − 2κ − 2 − 2s − 2λ and
5m = 5L − 5 − 5h ∈ [b − 5 − 5h, b − 2 − 5h]. (check N8)
(d) C := 2^80·δ^−26 = 2^80·b^(26d) ≤ b^κ and 2^68·δ^−22 ≤ b^κ (b ≥ 2^80). (check N3)

---------------------------------------------------------------------------------------------------------

## 2. Lemma P: D4.4 without coprimality and with any δ = b^−d

For a configuration (ι, pos), 𝐡 ∈ Freq, 𝐡 ≠ 0, let μ = lvl(𝐡) and 𝐀 = numE 2, 𝐁 = numE 3 as in D4.2.

**Definition.** Res⁺(𝐡, a) :⟺ there is an integer 1 ≤ Q ≤ b^κ with
  b^λ | Q·(𝐀 + 3a𝐁)  or  b^λ | Q·a·(2𝐀 + 3a𝐁).
It depends on a only modulo b^λ.

**Lemma P.** Let b ≥ 2^80, d ≥ 1, κ = 26d + 1, δ = b^−d, integers s ≥ 0, λ ≥ 1, T with s + λ + κ ≤ T,
X = b^T, n₀ ≥ 0 **any** integer. Let (ι, pos) have powers in {2, 3} and good positions:
s + λ ≤ t_i, t_i + κ + 2 ≤ 2(s + T) if e_i = 2, t_i + κ + 2 ≤ 3(s + T) if e_i = 3. If 𝐡 ∈ Freq, 𝐡 ≠ 0 and
¬Res⁺(𝐡, n₀), then |Σ_{x<X} e(phase(𝐡, n₀ + x b^s))| < δX.

*Proof.* Suppose |S| ≥ δX. By D4.1 the phase is γ₀ + γ₁x + γ₂x² + γ₃x³ with γ₃ = b^(3s)E₃,
γ₂ = b^(2s)(E₂ + 3n₀E₃), γ₁ = b^s(2n₀E₂ + 3n₀²E₃). Apply `es_chain` (D2) with M₃ = b^(3T−κ−1),
M₂ = b^(2T−κ−1) (both ≥ 1 integers as T ≥ κ + 1).
(i) γ₃M₃ = Σ_{e_i=3} h_i·b^(3s+3T−κ−2−t_i) ∈ ℤ because t_i + κ + 2 ≤ 3s + 3T; and C·M₃ ≤ b^κ·b^(3T−κ−1) < X³ (1.3(d)).
(ii) If Q₃γ₃ = z ∈ ℤ then Q₃²γ₂M₂ = Q₃²·Σ_{e_i=2} h_i·b^(2s+2T−κ−2−t_i) + 3n₀Q₃z·b^(2T−κ−1−s) ∈ ℤ, since
t_i + κ + 2 ≤ 2s + 2T for squares and 2T − κ − 1 − s ≥ T + λ − 1 ≥ 0; and C·M₂ < X² likewise.
So there is an integer 1 ≤ Q ≤ 2^68δ^−22 ≤ b^κ with Qγ₃, Qγ₂ ∈ ℤ, and Qγ₁ ∈ ℤ whenever some integer M₁ ≥ 1 has
γ₁M₁ ∈ ℤ and C·M₁ < X. By D4.2, b^μE₂ = 𝐀, b^μE₃ = 𝐁 and μ ≥ s + λ + 1.
*Case μ ≥ 2s + λ.* Qγ₂ = Q·b^(2s−μ)(𝐀 + 3n₀𝐁) ∈ ℤ, so b^(μ−2s) | Q(𝐀 + 3n₀𝐁), so b^λ | Q(𝐀 + 3n₀𝐁).
*Case μ < 2s + λ.* M₁ = b^(μ−s): γ₁M₁ = n₀(2𝐀 + 3n₀𝐁) ∈ ℤ and C·M₁ ≤ b^κ·b^(s+λ−1) < b^T (T ≥ s + λ + κ).
So Qγ₁ = Q·n₀(2𝐀 + 3n₀𝐁)/b^(μ−s) ∈ ℤ and, as μ − s ≥ λ + 1, b^λ | Q·n₀·(2𝐀 + 3n₀𝐁).
In both cases Res⁺(𝐡, n₀). ∎ (D4.4 divided by n₀ here, which needed gcd(n₀, b) = 1. check §1: both
implications on 14,748 + 4,176 hits with n₀ often divisible by b.)

---------------------------------------------------------------------------------------------------------

## 3. Counting resonant prefixes

**Lemma C.** Let b ≥ 2, λ ≥ 1, M = b^λ, Q ≥ 1, G ≥ 1, and integers 𝐀, 𝐁 with b ∤ 𝐀 or b ∤ 𝐁. Then
 (i) #{a < M : M | Q(𝐀 + 3a𝐁)} ≤ 3Q⌊b/2⌋^λ;
 (ii) #{a < M : gcd(a, M) ≤ G and M | Q·a·(2𝐀 + 3a𝐁)} ≤ 3Q⌊b/2⌋^λ·Σ_{g | M, g ≤ G} g.

*Proof.* (i) D4.6(a) with u = Q𝐀, v = 3Q𝐁: the count is ≤ gcd(Q𝐀, M) ≤ Q·gcd(𝐀, M) ≤ Q⌊b/2⌋^λ if b ∤ 𝐀, and
≤ gcd(3Q𝐁, M) ≤ 3Q⌊b/2⌋^λ if b ∤ 𝐁 (D4.6(b), (c)).
(ii) Fix g | M, g ≤ G, and count the a with gcd(a, M) = g. Write a = g·a₁, a₁ < M′ := M/g; then
gcd(a₁, M′) = 1. M | Q·g·a₁·f with f = 2𝐀 + 3g a₁𝐁 is M′ | Q·a₁·f, hence M′ | Q·f. By D4.6(a) with modulus M′,
u = 2Q𝐀, v = 3Qg𝐁, the number of a₁ < M′ is ≤ gcd(2Q𝐀, M′) ≤ gcd(2Q𝐀, M) ≤ 2Q⌊b/2⌋^λ if b ∤ 𝐀, and
≤ gcd(3Qg𝐁, M) ≤ 3Qg⌊b/2⌋^λ if b ∤ 𝐁 (gcd(N, M′) ≤ gcd(N, M) as M′ | M). Both are ≤ 3Qg⌊b/2⌋^λ; sum over g. ∎
(check §2: 3,018 cases, b up to 30 incl. b | 𝐀; the bound is attained.)

**Lemma R (divisors of b^∞).** Let Π_b = ∏_{p | b} (1 − p^(−1/2))^(−1) = Σ_{g | b^∞} g^(−1/2). Then
Π_b ≤ b^(log₂(2+√2)) < b^1.78, and for G ≥ 1, λ ≥ 1:
 Σ_{g | b^λ, g ≤ G} g ≤ G^(3/2)·Π_b,   #{a < b^λ : gcd(a, b^λ) > G} ≤ b^λ·G^(−1/2)·Π_b.

*Proof.* Each factor is ≤ (1 − 2^(−1/2))^(−1) = 2 + √2, and 2^ω(b) ≤ b, so
Π_b ≤ (2^ω(b))^(log₂(2+√2)) ≤ b^1.7716. For g ≤ G, g ≤ G^(3/2)g^(−1/2); sum over g | b^∞. An a with
gcd(a, b^λ) = g > G is a multiple of g: at most b^λ/g of them, and Σ_{g | b^λ, g > G} 1/g ≤
G^(−1/2)Σ_{g | b^∞} g^(−1/2). ∎ (check §3; the maximum of log Π_b / log b over b ≤ 3000 is 1.7716, at b = 2.)

**Proposition X (the exceptional set).** Assume (S). Let 𝒥 be the family of sets J ⊂ {2, 3} × {0, …, b−1}
with 1 ≤ #J ≤ j; for J ∈ 𝒥 (ι = J, pos = the inclusion) and a′ < b^λ let
resW⁺_J(a′) = Σ_{𝐡 ∈ Freq(J), 𝐡 ≠ 0, Res⁺(𝐡, a′)} Wt(𝐡). Put
 E_gcd = {a′ < b^λ : gcd(a′, b^λ) > G₀},  E_res = {a′ < b^λ : a′ ∉ E_gcd, Σ_{J∈𝒥} resW⁺_J(a′) > b^(−j−ρ)},
 E = E_gcd ∪ E_res.
Then #E < b^(λ−σ).

*Proof.* #𝒥 ≤ Σ_{i≤j} (2b)^i ≤ 2(2b)^j. Let J ∈ 𝒥, 𝐡 ∈ Freq(J), 𝐡 ≠ 0, Wt(𝐡) ≠ 0 (other 𝐡 contribute 0).
pos is injective, so b ∤ 𝐀 or b ∤ 𝐁 (D4.5). Summing Lemma C over 1 ≤ Q ≤ b^κ (Σ Q ≤ b^(2κ)) and using
Lemma R with G = G₀ and 1 ≤ G₀^(3/2)Π_b:
 #{a′ < b^λ, a′ ∉ E_gcd : Res⁺(𝐡, a′)} ≤ 3b^(2κ)⌊b/2⌋^λ(1 + G₀^(3/2)Π_b) ≤ 6·b^(2κ+2)·b^λ·2^(−λ)·2^(3λ/4).
With Σ_𝐡 Wt(𝐡) ≤ b^(2#J) ≤ b^(2j) (F8):
 Σ_{a′∉E_gcd} Σ_J resW⁺_J(a′) ≤ 2(2b)^j·b^(2j)·6b^(2κ+2)·b^λ·2^(−λ/4) = 12·2^j·b^(3j+2κ+2)·b^λ·2^(−λ/4).
By Markov, #E_res ≤ b^(j+ρ) times this. Since 2^(ℓ+1) > b, 2^(λ/4) = 2^(W(ℓ+1))·2^(j+4) > b^W·2^(j+4), and
W = 4j + ρ + 2κ + σ + 3, so #E_res < (12/16)·b^(λ−σ−1). By Lemma R, #E_gcd ≤ b^(λ+1.78)·2^(−λ/4) <
b^(λ+1.78−W) ≤ b^(λ−σ−1). Hence #E < 1.75·b^(λ−σ−1) < b^(λ−σ). ∎ (check N1: log₂ of the two bounds at
b = 2^100 … 2^100000, j up to 1000: margin ≥ 100 bits.)

---------------------------------------------------------------------------------------------------------

## 4. Theorem E1

**Theorem E1.** As stated in §0.

*Proof.* Fix s, H, a, J, v; n₀ = Hb^m + a, a′ = a mod b^λ = n₀ mod b^λ ∉ E. Take ι = J, pos = inclusion
(injective, powers in {2, 3}). With T = m − s: s + λ + κ ≤ T (admissibility), and for (e, t) ∈ J:
s + λ ≤ t, t + κ + 2 ≤ e·m = e(s + T); t + 1 ≤ b (1.3(b)). Sum (F7) (digits v(e,t)) over x < X:
 #{x : pattern} = Σ_{𝐡∈Freq} (∏ dcoef)·S(𝐡), S(𝐡) = Σ_{x<X} e(phase(𝐡, n₀ + x b^s)).
The term 𝐡 = 0 is X·b^(−#J) (F2). For 𝐡 ≠ 0, |∏ dcoef| ≤ Wt(𝐡) (F2); if Wt(𝐡) ≠ 0 and ¬Res⁺(𝐡, n₀) then
|S(𝐡)| < δX by Lemma P (with d = 3j + ρ); otherwise |S(𝐡)| ≤ X and 𝐡 is counted in resW⁺_J(a′)
(Res⁺(𝐡, n₀) ⟺ Res⁺(𝐡, a′)). As a′ ∉ E_gcd ∪ E_res, resW⁺_J(a′) ≤ b^(−j−ρ). So the difference is at most
 δX·Σ Wt + X·resW⁺_J(a′) ≤ X(b^(−3j−ρ+2#J) + b^(−j−ρ)) ≤ 2X·b^(−#J−ρ). ∎

**Corollary E1.1 (roots).** Let R be as in §0. Then #(I_b ∖ R) ≤ (b^−σ + 3b^(−1/3−h))#I_b, and for every
J ⊂ 𝓜(s, m), #J ≤ j, every v: #{n ∈ R : pattern} = #R·b^(−#J)(1 + 2θb^−ρ), and
|#{n ∈ I_b : pattern} − #I_b·b^(−#J)| ≤ #I_b·b^(−#J)·[2b^−ρ + 2b^(#J)(b^−σ + 3b^(−1/3−h))].

*Proof.* R is the disjoint union of the fibres (H, a) over full blocks H and a < b^s with a mod b^λ ∉ E;
each full block has exactly the fraction #E/b^λ < b^−σ of its elements outside R (b^λ | b^s). Add E1 over
fibres; Lemma 1.2 for the partial blocks. For I_b: the difference is at most that over R plus
#(I_b ∖ R)(1 + b^(−#J)). ∎

**Remark E1.2 (how large j may be).** (S) reads b ≥ 64(160j + 53ρ + σ + 5 + h)·log₂ b, so E1 holds for
every j ≤ (b/(64 log₂ b) − 53ρ − σ − 5 − h)/160, i.e. up to ≈ b/(10,240·log₂ b) positions jointly — with the
middle still all but O(j log b) positions. The engine allows this because the inverse theorem loses only a
power of δ, so κ and λ are linear in j.

**Remark E1.3 (an exceptional set is necessary; what is genuine and what is the method's).** If
b^r | a with r ≤ s, then b^r | n₀ and n² = n₀² + 2n₀x b^s + x² b^(2s) ≡ n₀² (mod b^(s+r)): the digits of n²
at positions s ≤ t < s + r are constant on the fibre. With r = λ + 1 the middle position (2, s + λ) is
constant, so E1 fails for every a ≡ 0 (mod b^(λ+1)): a proportion b^(−λ−1) of low parts is a genuine
exception (it lies in E_gcd). The rest of E_gcd (gcd(a, b^λ) > 2^(λ/2)) and E_res are exclusions of the
method: no claim is made that E1 fails there. (Probe: b = 6, a = 0 and a = 2·6³; b = 10, a = 5·10³ give
χ²/df from 2 to 1,440 on 5- and 6-position patterns, against ≈ 1 for generic a.)

**Remark E1.4 (what changed against `joint_count`).** j arbitrary instead of ≤ 4; values v per position;
no hypothesis gcd(n₀, b) = 1 (so all low parts, not only a ≡ −1 (mod b)); "every prefix outside E" with
#E < b^(λ−σ) instead of "some prefix"; relative error 2b^−ρ for any ρ.

---------------------------------------------------------------------------------------------------------

## 5. Theorem E2: factorial moments

Fix an admissible s, P := 𝓜(s, m), g := #P ≤ b. For n put Y_v(n) = #{p ∈ P : digit_p(n) = v} and, for
distinct values V = (v₁, …, v_q), Y_V = (Y_{v₁}, …, Y_{v_q}). "E_x" is the uniform average over a fibre
(H, a) with a mod b^λ ∉ E; "E_mod" is the model in which the g digits are independent and uniform.

**Lemma B (multivariate Bonferroni).** For Y, y ∈ ℕ^q and k ≥ 0 put
T_k(Y) = Σ_{κ ∈ ℕ^q, |κ| = k} ∏_i C(y_i + κ_i, y_i)·C(Y_i, y_i + κ_i) ≥ 0. Then for every K ≥ 1
 1[Y = y] = Σ_{k<K} (−1)^k T_k(Y) + θ·T_K(Y).

*Proof.* If some Y_i < y_i both sides vanish (each T_k contains C(Y_i, y_i + κ_i) = 0). Otherwise put
Z_i = Y_i − y_i ≥ 0, Z = Σ Z_i; then 1[Y = y] = ∏ C(Y_i, y_i)·1[Z = 0]. In one variable,
Σ_{k<K} (−1)^k C(Z, k) = 1[Z=0] + (−1)^(K−1)C(Z−1, K−1)·[Z ≥ 1] and C(Z−1, K−1) ≤ C(Z, K), so
1[Z = 0] = Σ_{k<K}(−1)^k C(Z, k) + θC(Z, K). Multiply by ∏C(Y_i, y_i) ≥ 0 and use Vandermonde,
C(Z, k) = Σ_{|κ|=k} ∏ C(Z_i, κ_i), and C(Y_i, y_i)C(Y_i − y_i, κ_i) = C(y_i + κ_i, y_i)C(Y_i, y_i + κ_i). ∎
(check §4: the full identity and the truncation bound on 22,764 pairs.)

**Lemma F (mixed factorial moments).** For distinct values V and m ∈ ℕ^q with M = |m| ≤ g:
E_mod ∏ C(Y_{v_i}, m_i) = (g)_M·b^(−M)/m! ≤ 1/m!. If M ≤ j, then E_x ∏ C(Y_{v_i}, m_i) =
E_mod ∏ C(Y_{v_i}, m_i)·(1 + 2θb^−ρ).

*Proof.* ∏ C(Y_{v_i}, m_i) is the number of tuples (J₁, …, J_q) of subsets of P with #J_i = m_i and
digit_p = v_i on J_i; as the v_i are distinct the J_i are disjoint, so there are g!/(m!(g−M)!) tuples, each
a pattern on M positions. Its probability is b^(−M) in the model and b^(−M)(1 + 2θb^−ρ) on the fibre (E1,
M ≤ j; M = 0 is trivial). (g)_M b^(−M) ≤ 1 as g ≤ b. ∎ (check §5: 164 exact cases.)

**Lemma M1.** For distinct V, y ∈ ℕ^q and K′ ≥ 1 with |y| + K′ ≤ j:
|P_x(Y_V = y) − P_mod(Y_V = y)| ≤ (2b^−ρ·e^q + 3q^(K′)/K′!)/y!.

*Proof.* Take E_x and E_mod of Lemma B (K = K′); the T_k with k ≤ K′ are sums of mixed moments of order
|y| + k ≤ j. By Lemma F, |E_xT_k − E_modT_k| ≤ 2b^−ρ·E_modT_k and E_xT_{K′} ≤ (1 + 2b^−ρ)E_modT_{K′}, so the
difference is ≤ 2b^−ρ Σ_{k<K′} E_modT_k + (2 + 2b^−ρ)E_modT_{K′}. By Lemma F,
E_modT_k ≤ Σ_{|κ|=k} ∏ C(y_i+κ_i, y_i)/(y_i+κ_i)! = (1/y!)Σ_{|κ|=k} 1/κ! = q^k/(k!·y!). ∎
(check §6: exact on Reed–Solomon codes, which are exactly k-wise uniform: 126 cases.)

**Lemma M2 (tails).** For distinct V and Y₀ ≤ j: P_mod(|Y_V| ≥ Y₀) ≤ q^(Y₀)/Y₀! and
P_x(|Y_V| ≥ Y₀) ≤ (1 + 2b^−ρ)q^(Y₀)/Y₀!.
*Proof.* 1[Z ≥ Y₀] ≤ C(Z, Y₀) = Σ_{|m|=Y₀} ∏ C(Y_{v_i}, m_i) (Vandermonde), Lemma F, Σ_{|m|=Y₀} 1/m! = q^(Y₀)/Y₀!. ∎

**Theorem E2 (= Proposition M).** For q ≥ 1, A ⊂ ℕ, K = ⌈e²q + ρ ln b⌉ and j ≥ 2K − 1:
|E_x[(N_A)_q] − E_mod[(N_A)_q]| ≤ 8e^(2q)·b^(q−ρ). The same holds for the average over R, and over I_b
with the additional term 2b^q(b^−σ + 3b^(−1/3−h)).

*Proof.* (N_A)_q = Σ_V 1[Y_V ∈ A^q] over the (b)_q ≤ b^q ordered q-tuples V of distinct values. For one V,
split {Y_V ∈ A^q} by |Y_V| < K or ≥ K. Lemma M1 with K′ = K (|y| + K ≤ 2K − 1 ≤ j) and Σ_{y∈ℕ^q} 1/y! = e^q
bound the first part by e^q(2b^−ρ e^q + 3q^K/K!); Lemma M2 with Y₀ = K bounds the second by 3q^K/K!. Since
K! ≥ (K/e)^K and K ≥ e²q, q^K/K! ≤ (eq/K)^K ≤ e^−K ≤ b^−ρ. Total per V ≤ (2e^(2q) + 3e^q + 3)b^−ρ ≤
8e^(2q)b^−ρ. R is a disjoint union of equal-size fibres; on I_b ∖ R, 0 ≤ (N_A)_q ≤ b^q. ∎ (check N4, N5.)

---------------------------------------------------------------------------------------------------------

## 6. Consequences of E2

### 6.1 Law of large numbers for the number of distinct values (proved)

Take ρ = 2, j = 2⌈2e² + 2 ln b⌉ (≥ 2K − 1 for q = 1, 2), any σ, h, and s = λ; then λ = O(log² b) and
b − g ≤ 4λ + 2κ + 5h + 7. Let μ = b(1 − 1/b)^g (the model mean of N₀), D_mid = b − N₀ (distinct values among
the middle digits), D_all = number of distinct values among all digits of n², n³.

**Corollary 6.1.** For t > 0, all n ∈ R outside a proportion 2/t² of R satisfy |N₀(n) − μ| ≤ t√b, and then
 |D_all(n) − (1 − e^−1)·b| ≤ t√b + 2(b − g) + 1.

*Proof.* On a fibre, E2 with q = 1, 2 gives E_xN₀ = μ + ε₁, |ε₁| ≤ 8e²/b, and E_x(N₀)₂ = μ₂ + ε₂, |ε₂| ≤ 8e⁴,
with μ₂ = b(b−1)(1 − 2/b)^g ≤ μ² ((1 − 2/b) ≤ (1 − 1/b)²). So E_x(N₀ − μ)² = E_x(N₀)₂ + E_xN₀ − 2μE_xN₀ + μ²
≤ μ + |ε₂| + |ε₁| + 2μ|ε₁| ≤ b + 8e⁴ + 16e² + 1 ≤ 2b, on every fibre, hence on R; Chebyshev. Then
D_mid ≤ D_all ≤ D_mid + (b − g), and |μ − e^−1 b| ≤ 1 + (b − g) because e^(−g/b − g/b²) ≤ (1 − 1/b)^g ≤ e^(−g/b)
and |e^(−g/b) − e^−1| ≤ (b − g)/b. ∎

So **almost every root has (1 − e^−1)b + O_P(√b) distinct digit values among the b digits of n², n³** (the
edge contributes O(log² b)), and the exceptional proportion is 2/t² + b^−σ + 3b^(−1/3−h). The same argument
gives N_{r} = b·e^−1/r! + O_P(√b) for each fixed r (model mean b·C(g, r)b^−r(1 − 1/b)^(g−r)).

### 6.2 All fixed-order moments; the CLT (transfer proved, model input not)

Let σ_A² be the model variance of N_A. For A = {0}, σ_A² = μ + μ₂ − μ² = b(e^−γ − (1 + γ)e^(−2γ)) + O(1),
γ = g/b, which is ≈ 0.0972·b at γ = 1 (the probe's model column agrees: b = 100, g = 88: 9.15).

**Corollary 6.2.** Fix q₀ ≥ 1 and A with σ_A² ≥ c·b (c > 0). Take ρ ≥ q₀/2 + 1 and j ≥ 2⌈e²q₀ + ρ ln b⌉.
Then for every i ≤ q₀ the i-th moment of Z = (N_A − μ_A)/σ_A over R differs from the model's by at most
8·(2e²)^i·B_i·c^(−i/2)·b^(i/2−ρ) (B_i the Bell number).

*Proof.* N^i = Σ_{k≤i} S(i, k)(N)_k (Stirling numbers of the second kind, Σ_k S(i,k) = B_i), so
|ΔE N^i| ≤ 8e^(2i)B_i b^(i−ρ) by E2 (for each k ≤ i, j is large enough); expand (N − μ)^i binomially with
0 ≤ μ ≤ b: |ΔE(N − μ)^i| ≤ 8e^(2i)B_i 2^i b^(i−ρ); divide by σ_A^i ≥ (cb)^(i/2). ∎

Hence: let ρ = ρ(b) → ∞ slowly (e.g. ⌈log log b⌉; (S) allows far more). Then every fixed-order moment of Z
over R(b) has the same limit as in the model, if the latter exists; R(b) covers all but a proportion → 0 of
I_b. **So if the model's Z (g ≈ b balls in b boxes) has moments converging to those of N(0, 1) — the
occupancy CLT in moment form — then Z over I_b converges in distribution to N(0, 1) with the occupancy
variance.** That model statement is not proved here.

### 6.3 How far the moments go, and what they cannot reach

- *Growth.* E2 at order q needs j ≈ 2(e²q + ρ ln b); with (S) this allows q up to ≈ b/(2.4·10⁵·log₂ b), with
  ρ bounded. Relative error per pattern is 2b^−ρ and cannot be made smaller than b^(−W/53) with
  W ≤ b/(64 log₂ b).
- *Exponentially rare events are out of reach.* Niceness (all b values among the b digits) has model
  probability b!/b^b ≈ √(2πb)·e^−b. To see an event of probability e^−b against an error b^−ρ one needs
  ρ ≥ b/ln b, hence W ≥ 53b/ln b, against W ≤ b/(64 log₂ b) from (S): impossible for every b (the two
  differ by the factor 53·64·log₂ e ≈ 4,900);
  equivalently, the Bonferroni expansion of P(N₀ = 0) would need order K ≈ b, i.e. j ≈ b ≫ b/log b. Moreover
  every such event involves the edge positions (O(log² b) of them in 6.1, with their own laws), which E1
  does not touch. Bounded moments, and even moments of order b/log b, give at best tail bounds for
  deviations of size εb (not attempted here: it needs a model moment bound).

---------------------------------------------------------------------------------------------------------

## 7. Theorem E3: the middle given the edges

**Theorem E3.** Let 𝓔 ⊂ I_b be an event depending only on (H, n mod b^s) (H the top block at level m) — for
instance a condition on digits of n², n³ at positions < s, on n mod b^s, or on the top h + 1 digits of n.
For J ⊂ 𝓜(s, m), #J ≤ j, and v:
 |P_{I_b}(pattern | 𝓔) − b^(−#J)| ≤ 2b^(−#J−ρ) + P_{I_b}(n ∉ R | 𝓔).

*Proof.* 𝓔 ∩ R is a union of fibres (H, a) with a mod b^λ ∉ E (an event depending on (H, n mod b^s)
contains a whole fibre or none of it); E1 on each; the rest has conditional probability P(n ∉ R | 𝓔). ∎

In words: the digits at the middle positions are uniform (any ≤ j of them, relative error 2b^−ρ)
**conditionally on the entire low block of n (hence on all digits of n², n³ below s) and on the top block of
n, for every value of these outside the exceptional fibres**; equivalently they are jointly independent of
these edge data up to that error. The term P(n ∉ R | 𝓔) is necessary: for s ≥ 2λ + 2 and 𝓔 = {b^(2λ+2) | n²} (an event on the digits of n²
below s; it forces b^(λ+1) | a, since v_p(a²) ≥ 2(λ+1)v_p(b) for every p), Remark E1.3 shows the middle
position (2, s + λ) is constant on 𝓔.

**Proposition E3.2 (the low edge is real: position s given a).** Let b be even, s ≥ 1, m ≥ s + 1. On every
fibre, digit_s(n²) = (⌊a²/b^s⌋ + 2a·x) mod b, so only values ≡ ⌊a²/b^s⌋ (mod 2) occur: digit (2, s) is never
uniform given a. *Proof.* n² ≡ a² + 2a x b^s (mod b^(s+1)) since b^(s+1) divides 2Hab^m, H²b^(2m), x²b^(2s) and
2Hx b^(m+s). ∎ (Probe: b = 6, 10: half the values never occur, the others twice as often; position s + 1 exactly uniform
when gcd(2a, b²) ≤ 2, not when gcd(2a, b²) = 4: b = 6, a = 98.) So conditioning on the low block, the
positions just above s are not uniform in general; E1 claims nothing below s + λ.

**Corollary E3.3 (leading digits of n², n³).** ℓ(n²) = ℓ₂, ℓ(n³) = ℓ₃ are constant on I_b (Lemma 1.1). For
K₂, K₃ ≥ 0 and top patterns W₂, W₃ let 𝓛 = {n ∈ I_b : ⌊n²/b^(ℓ₂−K₂)⌋ = W₂, ⌊n³/b^(ℓ₃−K₃)⌋ = W₃}, an interval of
integers. Apply E1 with a larger top block h′ ≥ h (m′ = L − 1 − h′). Then for J ⊂ 𝓜(s, m′), #J ≤ j:
 |#{n ∈ 𝓛 ∩ R′ : pattern} − #(𝓛 ∩ R′)·b^(−#J)| ≤ 2b^(−#J−ρ)#(𝓛 ∩ R′) + 4b^(m′),
and #(𝓛 ∖ R′) ≤ b^−σ#𝓛 + 2b^(m′). *Proof.* 𝓛 is an interval, so a union of full level-m′ blocks and at most
two partial ones; E1 on the full blocks, the partial ones trivially. ∎ Thus the middle is uniform given the
top K₂, K₃ digits of n², n³ and the low block, as soon as #𝓛 ≫ b^(m′+#J+ρ); each extra top digit of n in H′
costs 2 middle positions of n² and 3 of n³.

---------------------------------------------------------------------------------------------------------

## 8. What is NOT proved

1. **The model's CLT.** Corollary 6.2 transfers every fixed-order moment; that the model's normalised
   moments converge to Gaussian moments (occupancy problem, g ≈ b balls in b boxes) is not proved here, so
   the CLT for roots is conditional on it. The LLN (6.1) is fully proved.
2. **Positions s ≤ t < s + λ** (with s = λ: positions [λ, 2λ) of n², n³, λ = O((j + ρ + σ) log b)) and the
   top κ + 2h + O(1) positions are not covered. Position s is provably non-uniform given a for even b
   (E3.2); for the others nothing is claimed either way. The heuristic edge model's edges are a few digits;
   the theorem's are O(j log b).
3. **The leading-digit law itself** (Benford-type law of the top digits of n², n³ on I_b) and the **exact
   law of the low digits** are not derived; E3 only says the middle is independent of them.
4. **The exceptional set is not shown to be necessary beyond b^(λ+1) | a.** E_res and most of E_gcd are the
   method's; E is explicit as a definition but not computable in practice (it is defined through all
   frequency vectors of up to j positions).
5. **Exponentially rare events** (niceness, P(N₀ = 0), conjecture-type exact events): out of reach (§6.3).
6. **Small bases.** Everything is for b ≥ 2^100 with (S). The probes at b ≤ 10 are consistent but test the
   conclusions, not the proof.
7. **Not checked independently.** This file has not been read by a second prover; check.py tests the new
   lemmas (P algebra, C, R, B, F, M1, the error-free case of M) at toy sizes and the numerical inequalities;
   it does not test Lemma P's analytic step (es_chain), which is cited from D2.
8. No lower bound on #R beyond 1 − b^−σ − 3b^(−1/3−h) of #I_b, and nothing about roots outside I_b is needed
   or claimed (E1 itself holds for blocks of any integers).

## 9. For a formaliser (on top of `LEAN610/conj6`)

Generalise (statement changes only, proofs as now):
- `es_res` → `es_res_plus`: drop `hn₀ : Nat.Coprime n₀ b`; `Res` → `ResPlus` (the c = 2 branch keeps the factor
  a, D4.4's cancellation step disappears); replace `kap = 365` and `(b^14)⁻¹` by parameters d, κ = 26d + 1
  (`big_lt`, `big_le` re-proved for general d; `es_chain` already takes any δ).
- `joint_count`: drop `J.card ≤ 4`, take v : J → ℕ (`joint_expand` already takes a digit function), δ = b^−d,
  hypothesis `resW⁺ ≤ b^(−j−ρ)`; conclusion 2X·b^(−#J−ρ).
- `sum_resW_le`, `sum_Wt_le`, `numE_not_dvd`, `phase_poly`, `numE_spec`, `card_lin_cong_le`,
  `gcd_pow_le_of_not_dvd`, `int_gcd_mul_le`: unchanged.
New: `card_res_plus_le` (Lemma C(ii): the gcd split a = g·a₁, coprimality of a₁ with b^λ/g, `card_lin_cong_le`
at modulus b^λ/g); Lemma R (Euler product over `Nat.primeFactors b`, `Nat.divisors (b^λ)`, the bound
(2+√2)^ω ≤ b^1.78 — or simply ≤ 4^ω ≤ b²); `card_exceptional_le` (Proposition X: Markov over prefixes,
replacing `exists_prefix`); Lemma 1.1 (I_b as an interval, from `Bridge.len_eq`) and Lemma 1.2; for E2:
Lemma B (Vandermonde: `Nat.add_choose_eq`), Lemma F (counting disjoint tuples of subsets), M1, M2,
Proposition M, Corollary 6.1 (Chebyshev on a finite average). Estimated 1,500–2,000 new lines. The CLT
(6.2) cannot be formalised without the model's CLT.

## 10. Experiments (toy sizes; they test conclusions, not the proof)

- `probe_out.txt` (b ∈ {5, 6, 7, 10}, X up to 1.95·10⁶, 5- and 6-position patterns incl. adjacent positions
  and mixed n²/n³): low parts coprime to b give χ²/df between 0.83 and 1.02 on all 30 patterns (random assignment:
  1 ± 0.004–0.025; values below 1 occur for positions just above s where n² is nearly linear in x, i.e.
  more uniform than random); a = 240 at b = 10 (b | a) gives 0.61–1.04 except on the two patterns starting
  at position s + 2 (χ²/df 150 and 23: the low edge widened by gcd(a, b), the reason for the buffer of λ
  positions); low parts with b³ | a give χ²/df up to 1,440, also well inside; position s of n² for even b:
  half the values absent.
- `probe_occ_out.txt` (b ∈ {40, 62, 100, 152, 203}, 20,000 random roots of I_b each): the number of missing
  values among the middle digits (3 positions dropped at each end of each power) matches the occupancy model
  in mean (within 1–2 standard errors) and variance (within 1.5 %); over all b digits the mean is 0.05–0.11
  above the model (4–8 s.e.): the edges have their own laws, as the edge model says.
