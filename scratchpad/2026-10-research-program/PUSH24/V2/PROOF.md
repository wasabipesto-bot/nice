# PUSH24/V2 — k-nice numbers by an explicit construction: a written proof of conjecture 5

*Correction 2026-12-15 05:43 UTC, from the third reading of pull request 20 (`contrib-checks/pr20/CHECK-C.md`): in the proof of
Lemma 1.2, "(w > ℓ(A_r) by (S2))" holds strictly only at b = 2; for b ≥ 3, (S2) gives ℓ(A_r) ≤ w. The formula is unaffected
(the term w − ℓ(A_r) may be 0). The Lean package `F5/conj5/` states the lemma (`count_formula`, `Sites.lean`) with the
natural-number subtraction w − len A and uses only len U ≤ pos + w, i.e. the correct non-strict form.*

Written 2026-12-12 08:36–09:05 UTC by one prover, alone (plan: `SKETCH.md`, 07:55 UTC). **Status: a complete written argument for statement (A)
(`conj5` as stated, b₀ = 216), not yet read by anyone else and not formalised.** Every lemma is proved below; the
exact tests in `check.py` (output `check_out.txt`) were used to look for errors and are never used as a step. No
k-nice number produced by the construction has been computed (its smallest instance is far beyond exact
arithmetic; §10). Nothing here should be claimed outside this directory before an independent check. (This paragraph and the
account of checks in §10 describe the first version; for the state after the three referee checks see the section
"Status" at the end.)

The idea of the construction (a root R + C + H·B^{m+1} with two repunit blocks, periodic gaps, switches by
monomial collisions, lifts for composite b − 1) is due to an outside model (`P/ADVISOR/2026-12-12-conj5min.*`). The
proof below is my own derivation; where it departs from the lead this is said in §10.

## 0. Statements and conventions

Throughout, b ≥ 2 is the base, ℓ(x) the number of base-b digits of x ≥ 1, and for n ≥ 1

  N(n) ∈ ℤ^b,  N_c(n) := number of occurrences of the digit c in the digits of n² followed by the digits of n³.

**1** is the all-ones vector, e_0, …, e_{b−1} the unit vectors. `KNice b k n` ⟺ N(n) = k·**1**. `KFeasible b k` ⟺ some n has
ℓ(n²) + ℓ(n³) = kb and n² + n³ ≡ k·b(b − 1)/2 (mod b − 1). Always p := b − 1.

**Interior condition IC(b)** (b ≥ 20): the finitely many explicit rational numbers of Definition 5.2 (the entries of
the vectors A_*, A_1, …, A_p) are all ≥ 1/(2(p − 1)).

> **Theorem C.** Let b ≥ 20 satisfy IC(b). Then there is K(b) such that for every k ≥ K(b) with `KFeasible b k`
> there is an n with N(n) = k·**1**.
>
> **Proposition IC.** IC(b) holds for every b ≥ 216, and for every b = p + 1 with p ≥ 19 prime.
>
> **Theorem A.** `conj5` holds with b₀ = 216: for every b ≥ 216 there is K(b) such that every k ≥ K(b) with
> `KFeasible b k` has a k-nice number.
>
> **Theorem B.** The same for every b = p + 1 with p ≥ 19 prime (b = 20, 24, 30, 32, 38, 42, …).

Theorems A and B are Theorem C plus Proposition IC. (By exact computation — `check.py` T8, not part of the proof —
IC(b) fails for b ∈ {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70} and holds for every
other b in [20, 400]; so Theorem C also covers every b ≥ 71, computer-assisted for 71 ≤ b ≤ 215.)

Feasibility enters only through two elementary facts (they are parts (a), (b) of Theorem F of `P/PUSH24/V/PROOF.md`,
proved in Lean in `P/PUSH24/V/knice`):

**Lemma 0.1.** (a) For every n ≥ 1: ℓ(n²) + ℓ(n³) ≢ 1 (mod 5). (b) If `KFeasible b k` with k ≥ 1, then kb ≢ 1 (mod 5) and
there is r ∈ {0, …, p − 1} with r² + r³ ≡ k·b(b − 1)/2 (mod p). (c) For every n ≥ 1: Σ_c N_c(n) = ℓ(n²) + ℓ(n³) and
Σ_c c·N_c(n) ≡ n² + n³ (mod p).

*Proof.* (a) Let L = ℓ(n), b^{L−1} ≤ n < b^L. Then ℓ(n²) ∈ {2L − 1, 2L} and ℓ(n³) ∈ {3L − 2, 3L − 1, 3L}, and
ℓ(n²) = 2L forces n ≥ b^{L−1/2}, hence n³ ≥ b^{3L−3/2}, hence ℓ(n³) ≥ 3L − 1. So the sum is one of 5L − 3, 5L − 2,
5L − 1, 5L. (b) A witness n has n ≥ 1 (k ≥ 1); use (a) and r := n mod p. (c) A number is congruent to its digit sum
modulo b − 1. ∎

**Order of the argument.** §1 is the only analytic tool (the digits of a sparse rational polynomial in b). §2 is
arithmetic in ℤ/d², the lattice, and the collision integers. §3 computes the digits of n² and n³ in the bulk. §4
builds the coefficients. §5 is the ideal (limiting, continuous) count map. §6 builds the high part of the root,
shows that n² and n³ are site expansions, and proves that a switch changes the count vector by exactly d_c. §7
shows that the true count map is exactly affine, compares it with the ideal map, and solves the count equations
up to a bounded error. §8 is lengths and residue. §9 assembles everything in a non-circular order. §10 lists what
is and is not established.

**The construction in one paragraph.** n = R + C + H·b^{(m+1)V} with R = (b^V − 1)(1 + b^{mV})/d, C a sparse integer
polynomial with m columns of width V and q = b offsets x_j per column, H a sparse integer with a leading term and
many "switches". In n² the long gaps between the sparse sites show a constant digit that is prescribed column by
column and state by state (a state = an interval between two offsets); in n³ they show periodic strings whose
digit statistics do not depend on those prescriptions. The count vector is an exactly affine function of
(V, x_1, …, x_q); its linear part has rank b − 1 and the equal-count target is hit inside the region of validity up
to a bounded rounding error; that error lies in the lattice Λ of index b − 1 and is removed by flipping switches,
each of which changes the count vector by one generator d_c of Λ and nothing else.

---

## 1. Site calculus: the digits of a sparse rational polynomial in b

**Setting 1.0.** b ≥ 2; D ≥ 1 with gcd(D, b) = 1; P ≥ 1 with b^P ≡ 1 (mod D); w ≥ 1 a multiple of P. A **site
expansion** is a finite list of *sites* e_1 < e_2 < … < e_r (integers ≥ 0, **all multiples of P**) with
*coefficients* A_1, …, A_r ∈ D⁻¹ℤ ∖ {0} such that

  (S1) e_{k+1} − e_k ≥ w for all k;  (S2) b^w > 2D·max_k |A_k|;  (S3) U := Σ_k A_k b^{e_k} is a positive integer;
  (S4) A_r is an integer ≥ 1 and, if r ≥ 2, A_{r−1} > 0.

For x ∈ ℝ write {x} := x − ⌊x⌋. For φ ∈ D⁻¹ℤ/ℤ (represented in [0, 1)) and a sign σ ∈ {+, −} put

  dig(φ, σ) := ⌊bφ⌋ if φ ≠ 0;  dig(0, +) := 0;  dig(0, −) := b − 1,
  π(φ, σ) := Σ_{r=0}^{P−1} e_{dig({b^r φ}, σ)} ∈ ℤ^b   (the count vector of one period; Σ_c π_c = P),
  Ω(φ, A, σ) := Σ_{i=0}^{w−1} e_{ω_i},  ω_i := (⌊X_i⌋ − [X_i ∈ ℤ and σ = −]) mod b,  X_i := b^{w−i}φ + A·b^{−i}.

(bφ is never an integer for φ ≠ 0, because gcd(b, D) = 1; so dig(φ, σ) ∈ {0, …, b − 1}.) For a site k let

  F_k := Σ_{l>k} A_l mod 1 ∈ D⁻¹ℤ/ℤ  (the **upper fraction** of site k; F_r = 0),  σ_k := sign of A_k,  σ_0 := +.

**Lemma 1.1 (cut formula).** In Setting 1.0 let i ≥ e_1 be a position and k the largest index with e_k ≤ i.

(a) (gap) If i ≥ e_k + w, the digit of U at position i is dig({b^{e_{k+1}−1−i}·F_k}, σ_k) (for k = r it is 0).
(b) (window) If e_k ≤ i < e_k + w, the digit of U at position i is ω_{i−e_k} computed with (φ, A, σ) = (F_k, A_k, σ_{k−1}).

*Proof.* The digit at position i is ⌊U/b^i⌋ mod b. For an index k ≥ 1 and a real i put T(k, i) := Σ_{l≤k} A_l b^{e_l−i}
(T(0, i) := 0). By (S1), e_l ≤ e_k − (k − l)w, so by (S2), for i ≥ e_k + w:

  (1.1) |T(k, i)| ≤ b^{e_k+w−i}·max|A|·Σ_{t≥1} b^{−tw} ≤ b^{e_k+w−i}·2 max|A|·b^{−w} < b^{e_k+w−i}/D.

Also (1.2): for i ≥ e_k the sign of T(k, i) is σ_k, because T(k, i)·b^{i−e_k} = A_k + T(k − 1, e_k), |T(k − 1, e_k)| < 1/D by
(1.1) (e_k ≥ e_{k−1} + w), and |A_k| ≥ 1/D (A_k ∈ D⁻¹ℤ ∖ {0}).

(a) Let i ≥ e_k + w, k < r. Then U/b^i = Y + T(k, i) with Y := Σ_{l>k} A_l b^{e_l − i}. All sites are multiples of P and
b^P ≡ 1 (mod D), so b^{e_l − e_{k+1}} ≡ 1 (mod D) for l > k and Σ_{l>k} A_l b^{e_l − e_{k+1}} ≡ F_k (mod 1) (A_l(b^t − 1) is an
integer when D | b^t − 1). Hence Y = b·G with G ∈ D⁻¹ℤ, G ≡ b^{e_{k+1}−1−i}F_k (mod 1). By (1.1), |T(k, i)| < 1/D, and by
(1.2) its sign is σ_k. If Y ∉ ℤ, its distance to ℤ is ≥ 1/D > |T(k, i)|, so ⌊U/b^i⌋ = ⌊Y⌋; if Y ∈ ℤ, then ⌊U/b^i⌋ = Y if
σ_k = + and Y − 1 if σ_k = −. Finally ⌊bG⌋ ≡ ⌊b{G}⌋ (mod b), and bG ∈ ℤ ⟺ G ∈ ℤ ⟺ {G} = 0 (gcd(b, D) = 1), in which case
⌊bG⌋ ≡ 0 and ⌊bG⌋ − 1 ≡ b − 1 (mod b). This is dig({G}, σ_k). For k = r: U/b^i = T(r, i) ∈ (0, 1) (A_r > 0), digit 0.

(b) Let e_k ≤ i < e_k + w and j := e_k + w. Then U/b^i = b^{j−i}·Y_j + A_k b^{e_k−i} + T(k − 1, i), with
Y_j := Σ_{l>k} A_l b^{e_l − j} ∈ D⁻¹ℤ, Y_j ≡ F_k (mod 1) (as in (a); j is a multiple of P and e_l ≥ j for l > k). Since
j − i ≥ 1, b^{j−i}⌊Y_j⌋ ≡ 0 (mod b), so the digit is ⌊X + T(k − 1, i)⌋ mod b with X := b^{j−i}{Y_j} + A_k b^{e_k−i} = X_{i−e_k}. X is a
multiple of 1/(D·b^{i−e_k}), and |T(k − 1, i)| < b^{e_{k−1}+w−i}/D ≤ b^{e_k−i}/D by (1.1); so ⌊X + T(k − 1, i)⌋ = ⌊X⌋ unless X ∈ ℤ
and T(k − 1, i) < 0, when it is X − 1; and the sign of T(k − 1, i) is σ_{k−1} by (1.2) (T(0, i) = 0 for k = 1). ∎

**Lemma 1.2 (count formula).** In Setting 1.0 with e_1 = 0, the digit-count vector of U (positions 0 ≤ i < ℓ(U)) is

  **N(U) = Σ_{k=1}^{r−1} ((e_{k+1} − e_k − w)/P)·π(F_k, σ_k) + Σ_{k=1}^{r} Ω(F_k, A_k, σ_{k−1}) − (w − ℓ(A_r))·e_0,**

and ℓ(U) = e_r + ℓ(A_r).

*Proof.* Positions e_k + w ≤ i < e_{k+1}: by Lemma 1.1 (a) the digit is dig({b^{ρ}F_k}, σ_k) with ρ = e_{k+1} − 1 − i running
through e_{k+1} − e_k − w consecutive integers, a multiple of P; {b^ρ F_k} depends on ρ mod P only; so these
positions contribute ((e_{k+1} − e_k − w)/P)·π(F_k, σ_k). Positions e_k ≤ i < e_k + w contribute Ω(F_k, A_k, σ_{k−1}) by
Lemma 1.1 (b). For k = r: F_r = 0, σ_{r−1} = + by (S4), X_i = A_r b^{−i}, so the window shows the digits of the integer
A_r followed by w − ℓ(A_r) zeros (ℓ(A_r) ≤ w by (S2); strictly less only for b = 2), and all higher positions are 0 by Lemma 1.1 (a). ∎

**Corollary 1.3 (exact affineness).** Let two site expansions (same b, D, P, w) have the same number r of sites and
the same coefficients A_1, …, A_r in the same order. Then N(U′) − N(U) = Σ_{k<r} ((e′_{k+1} − e′_k) − (e_{k+1} − e_k))/P · π(F_k, σ_k).
In particular the count vector is an affine function of the site positions as long as the ordered list of
coefficients is kept and (S1) holds. ∎

**Corollary 1.4 (same-sign runs).** In a site expansion let k₁ < k₂ ≤ r − 1 be such that A_{k₁+1}, …, A_{k₂} are
**integers** and A_{k₁}, A_{k₁+1}, …, A_{k₂} all have the same sign σ. Then the part of the formula of Lemma 1.2 that
involves the positions or coefficients of the sites k₁ + 1, …, k₂ is

  ((e_{k₂+1} − e_{k₁} − (k₂ − k₁ + 1)w)/P)·π(F_{k₂}, σ) + Σ_{k=k₁+1}^{k₂} Ω(F_{k₂}, A_k, σ).

Consequently N(U) does not change if the sites k₁ + 1, …, k₂ are moved (by multiples of P) to any other positions
strictly between e_{k₁} and e_{k₂+1}, in any order, as long as (S1) is kept and their coefficients are unchanged as a
multiset. If instead the multiset {A_{k₁+1}, …, A_{k₂}} is replaced by another multiset of integers of sign σ with the
same number of elements, N(U) changes by the difference of the sums Σ Ω(F_{k₂}, A, σ).

*Proof.* For k₁ ≤ k ≤ k₂: F_k = F_{k₂} + Σ_{k<l≤k₂} A_l ≡ F_{k₂} (mod 1) and σ_k = σ. So the gap terms k = k₁, …, k₂ add up
to the first displayed term, the window terms of the sites k₁ + 1, …, k₂ are Ω(F_{k₂}, A_k, σ), and no other term of
the formula involves these sites: the window of site k₁ is Ω(F_{k₁}, A_{k₁}, σ_{k₁−1}) with F_{k₁} ≡ F_{k₂}; the window of
site k₂ + 1 is Ω(F_{k₂+1}, A_{k₂+1}, σ), and gaps above k₂ + 1 or below k₁ do not see them (their upper fractions change
by integers only). ∎

**Remark 1.5.** For φ = 0 and an integer A ≥ 1: Ω(0, A, +) = (digit count of A) + (w − ℓ(A))·e_0, and π(0, +) = P·e_0,
π(0, −) = P·e_{b−1}.

---

## 2. Arithmetic of the base

**Notation 2.0.** p = b − 1 ≥ 2. **d := p if p is odd, d := 2p if p is even; P := d³.** Then gcd(d, b) = 1.
(k′_0, k′_1, k′_2) := (1, 2, 1). [x]_p denotes the residue of x in {0, …, p − 1}. υ := the inverse of 2 modulo p if p is
odd, υ := 1 if p is even. For every integer c: **2c/d = ((2p/d)·c)/p ≡ [(2p/d)·c]_p / p (mod 1)**, where 2p/d ∈ {2, 1},
and c ↦ (2p/d)c is a bijection of ℤ/p with inverse a ↦ υa.

**Lemma 2.1.** b^P ≡ 1 (mod d³).

*Proof.* If y ≡ 1 (mod N) then y^N ≡ 1 (mod N²), and if y ≡ 1 (mod N²) then y^N ≡ 1 (mod N³) (binomial theorem). p
odd: b ≡ 1 (mod d), so b^d ≡ 1 (mod d²), b^{d²} ≡ 1 (mod d³), and d² | P. p even: b² = 1 + p(p + 2) ≡ 1 (mod 2p = d)
because p + 2 is even; so b^{2d} ≡ 1 (mod d²), b^{2d²} ≡ 1 (mod d³), and 2d² | d³ = P because d is even. ∎

**Lemma 2.2 (constant digits).** For 1 ≤ a ≤ p − 1: {b·(a/p)} = a/p and ⌊b·a/p⌋ = a. Hence π(a/p, σ) = P·e_a for
1 ≤ a ≤ p − 1, π(0, +) = P·e_0, π(0, −) = P·e_p. *Proof.* b·a/p = a + a/p. ∎

**Definition 2.3 (cosets).** For k′ ∈ {1, 2} put 𝔤 := gcd(3k′, d²/p) (d²/p = p or 4p), U_{k′} := d²/𝔤, and for
δ ∈ ℤ

  𝒦_{k′}(δ) := {ξ ∈ ℤ/d²ℤ : ξ ≡ 3k′δ (mod 𝔤p)},   ω_{k′}(δ) := |𝒦_{k′}(δ)|⁻¹ Σ_{ξ ∈ 𝒦_{k′}(δ)} e_{⌊bξ/d²⌋} ∈ ℚ^b

(ξ represented in [0, d²); 𝔤p divides d²). 𝒦_{k′}(δ) depends only on δ mod p (𝔤 | 3k′).

**Lemma 2.4.** (a) 𝔤p divides d·gcd(3, d), and 3k′/𝔤 is prime to p.
(b) 0 ∈ 𝒦_{k′}(δ) ⟺ p | δ; for δ ≢ δ′ (mod p) the cosets 𝒦_{k′}(δ), 𝒦_{k′}(δ′) are disjoint.
(c) Multiplication by b maps 𝒦_{k′}(δ) bijectively onto itself.
(d) If Λ is uniformly distributed modulo d²/p, then for every ξ₀ ∈ 𝒦_{k′}(δ) the residue ξ₀ + 3k′pΛ (mod d²) is
uniformly distributed on 𝒦_{k′}(δ).
(e) If p ∤ δ, then for every ξ ∈ 𝒦_{k′}(δ): E_Λ[ π((ξ + 3k′pΛ)/d², σ) ]/P = ω_{k′}(δ) (Λ as in (d), either sign σ).
(f) (orbit identity) If p ≥ 5 is prime and p ∤ δ, then for every ξ ∈ 𝒦_{k′}(δ): π(ξ/d², σ)/P = ω_{k′}(δ) = (1/p)(**1** − e_{p−a}),
a := [3k′δ]_p.

*Proof.* (a) p odd: d²/p = p and 𝔤 = gcd(3k′, p) = gcd(3, p) (k′ ∈ {1, 2}, p odd); 𝔤p | p·gcd(3, p) = d·gcd(3, d); 3k′/𝔤 is 3k′
when 3 ∤ p and k′ when 3 | p, both prime to p. p even: d²/p = 4p; for k′ = 1, 𝔤 = gcd(3, 4p) = gcd(3, p), and
3/𝔤 ∈ {3, 1} is prime to p; for k′ = 2, 𝔤 = gcd(6, 4p) = 2·gcd(3, p) and 6/𝔤 ∈ {3, 1} is prime to p (it is 3 only when
3 ∤ p); in both cases 𝔤p | 2p·gcd(3, p) = d·gcd(3, d).
(b) 3k′δ ≡ 3k′δ′ (mod 𝔤p) ⟺ (3k′/𝔤)(δ − δ′) ≡ 0 (mod p) ⟺ δ ≡ δ′ (mod p), by (a). With δ′ = 0 this is the first claim.
(c) Every ξ ∈ 𝒦_{k′}(δ) is divisible by 𝔤 (𝔤 | 3k′ and 𝔤 | 𝔤p), so bξ − ξ = pξ ≡ 0 (mod 𝔤p); b is a unit modulo d².
(d) 𝒦_{k′}(δ) = ξ₀ + 𝔤p·ℤ/d²ℤ, and Λ ↦ 3k′pΛ (mod d²) = p·(3k′Λ mod d²/p) is a homomorphism of ℤ/(d²/p) onto
p·𝔤·ℤ/d²ℤ (the image of multiplication by 3k′ on ℤ/Nℤ is gcd(3k′, N)·ℤ/Nℤ), with fibres of equal size.
(e) By (b) no element of 𝒦_{k′}(δ) is 0, so dig does not depend on σ on this coset. π(·)/P is the average over
ρ = 0, …, P − 1 of e_{dig({b^ρ·})}; for each fixed ρ, ξ ↦ b^ρ ξ permutes 𝒦_{k′}(δ) by (c), so by (d) b^ρ(ξ + 3k′pΛ) is
uniform on 𝒦_{k′}(δ) and the expectation of e_{dig} is ω_{k′}(δ).
(f) Here d = p, 𝔤 = 1, 𝒦 = {ξ : ξ ≡ a (mod p)} = {a + pj : 0 ≤ j < p} with 1 ≤ a ≤ p − 1. b^ρ(a + pj) ≡ a + p(j + ρa)
(mod p²), and ρ ↦ j + ρa runs through all residues modulo p as ρ runs through p consecutive integers (p ∤ a). So
every period of length p of the orbit of ξ is exactly 𝒦, and P = p³ consists of p² such periods:
π(ξ/p², σ) = p²·Σ_{j<p} e_{⌊b(a+pj)/p²⌋}. And ⌊(p + 1)(a + pj)/p²⌋ = j + ⌊(a + j)/p + a/p²⌋ = j for j ≤ p − a − 1 and j + 1 for
j ≥ p − a (because (p − 1)/p + a/p² < 1 and (a + j)/p + a/p² < 2). So the digits are {0, …, p} ∖ {p − a}, each once. ∎

**Lemma 2.5 (the averaged law).** For k′ ∈ {1, 2} let u^{(k′)} := (p − 1)⁻¹ Σ_{δ=1}^{p−1} ω_{k′}(δ). Then u^{(k′)} is the law of
⌊bR′/U_{k′}⌋ for R′ uniform on {0, …, U_{k′} − 1} ∖ pℤ, and for every digit c

  |u^{(k′)}_c − 1/b| ≤ 2/(U_{k′}(1 − 1/p)) ≤ 6/(p(p − 1)),   u^{(k′)}_c = u^{(k′)}_{p−c}.

If p ≥ 5 is prime: u^{(k′)}_0 = u^{(k′)}_p = 1/p and u^{(k′)}_c = (p − 2)/(p(p − 1)) for 1 ≤ c ≤ p − 1.

*Proof.* By Lemma 2.4 (b) the cosets 𝒦_{k′}(δ), δ = 1, …, p − 1, are disjoint, of equal size, and their union is
{𝔤ξ′ : ξ′ ∈ ℤ/U_{k′}ℤ, p ∤ ξ′} (ξ ≡ 3k′δ (mod 𝔤p) ⟺ ξ = 𝔤ξ′ with ξ′ ≡ (3k′/𝔤)δ (mod p), and (3k′/𝔤)δ runs through the
non-zero residues); and 𝔤ξ′/d² = ξ′/U_{k′}. This gives the law. The digit is c iff R′ ∈ [cU/b, (c + 1)U/b); an
interval of length U/b contains U/b + θ₁ integers and U/(bp) + θ₂ multiples of p with |θ₁|, |θ₂| ≤ 1; so
u_c = (U/b − U/(bp) + θ)/(U − U/p) with |θ| ≤ 2. U_{k′} ≥ p²/3 (p odd: p²/𝔤 with 𝔤 ≤ 3; p even: 4p²/𝔤 with 𝔤 ≤ 6). Symmetry:
R′ ↦ U − R′ preserves the set and maps the digit c to b − 1 − c (bR′/U is never an integer: gcd(b, U) = 1, U ∤ R′).
Prime p ≥ 5: by Lemma 2.4 (f), ω_{k′}(δ) = (1/p)(**1** − e_{p−a}) with a = [3k′δ]_p running through 1, …, p − 1. ∎

**Definition 2.6.** u := (2u^{(1)} + u^{(2)})/3 (the cube's ideal digit law; the three bands have k′ = 1, 2, 1). By
Lemma 2.5: |u_c − 1/b| ≤ 6/(p(p − 1)) and u_c = u_{p−c}.

**Lemma 2.7 (the lattice).** Let b ≥ 7, Λ := {v ∈ ℤ^b : Σ_c v_c = 0, Σ_c c·v_c ≡ 0 (mod p)},

  d_c := e_{c+1} − e_c − e_1 + e_0 (1 ≤ c ≤ p − 1),   d_p := 2e_0 − e_p − e_1 + e_{b−5} − e_{b−6}.

Then Λ = ℤd_1 + … + ℤd_p. More precisely every v ∈ Λ is v = Σ_{c=1}^{p} a_c d_c with a_p := −(1/p)Σ_c c·v_c,
a_i := Σ_{c>i} v′_c (1 ≤ i < p), v′ := v − a_p d_p; and |a_c| ≤ (p + 1)(p + 2)·max_c|v_c| for all c.

*Proof.* Σ_c c·(d_c)_c = (c + 1) − c − 1 = 0 for c < p and = −p − 1 + (b − 5) − (b − 6) = −p for c = p; all d_c have
coordinate sum 0. So d_c ∈ Λ, and v′ has coordinate sum 0 and first moment Σ c v′_c = Σ c v_c + a_p·p = 0. Put
v″ := v′ − Σ_{i=1}^{p−1} a_i d_i. For 2 ≤ c ≤ p the coordinate c of Σ a_i d_i is a_{c−1} − a_c (with a_p read as 0 here) = v′_c; so
v″ is supported on {0, 1} with sum 0 and first moment 0 (both are 0 for v′ and for every d_i, i < p); hence v″ = 0.
Bounds: |a_p| ≤ max|v|·(p + 1)/2; |v′_c| ≤ max|v| + 2|a_p| ≤ (p + 2)max|v|; |a_i| ≤ p(p + 2)max|v|. ∎

**Definition 2.8 (collision integers).** L₀ := d²·[p²·(d²)⁻¹]_{b²} (the inverse modulo b², representative in [1, b²]);
so d² | L₀ and L₀ ≡ p² (mod b²) (L₀ = p² if p is odd). X := L₀³. h := the least positive multiple of P with
b^h > 6X. For 1 ≤ c ≤ p: a_c := ⌈c·b^h/(6X)⌉, r_c := 6X·a_c − c·b^h, so 0 ≤ r_c < 6X < b^h. Put

  K^{al}_c := (X + c)·b^h + r_c,   K^{sep}_c := X·b^{h+3P} + c·b^h + r_c.

**Lemma 2.9 (collision).** Let b ≥ 7 and w > ℓ(K^{sep}_c). With Ω as in §1 (any D):

  Ω(0, K^{al}_c, +) − Ω(0, K^{sep}_c, +) = d_c   (1 ≤ c ≤ p).

*Proof.* X ≡ p⁶ = (b − 1)⁶ ≡ 1 − 6b ≡ 1 + (b − 6)b (mod b²): the lowest digit of X is 1 and the next is b − 6 ≥ 1. By
Remark 1.5 each side is a digit count padded with zeros to w places. K^{sep}_c: the h digits of r_c (padded), the
digit c, 3P − 1 zeros, the digits of X, then w − h − 3P − ℓ(X) zeros. K^{al}_c: the h digits of r_c, the digits of X + c,
then w − h − ℓ(X + c) zeros. For c ≤ p − 1: X + c has the digits of X with the lowest digit 1 replaced by 1 + c ≤ p, and
ℓ(X + c) = ℓ(X); the difference of the two counts is (e_{c+1} − e_1) − e_c + e_0 (one more zero in total). For c = p: the
lowest digit becomes 0 with a carry, the next digit b − 6 becomes b − 5 ≤ p, no further carry, ℓ(X + p) = ℓ(X); the
difference is (e_0 − e_1 + e_{b−5} − e_{b−6}) − e_p + e_0. ∎

---

## 3. The root and the digits of its square and cube in the bulk

**Definition 3.0 (the root).** Fix b ≥ 20, p, d, P as in 2.0, integers m ≥ 8 and q := p + 1, and

- V ≥ 1 and offsets 0 < x_1 < … < x_q, **all multiples of P**, with x_q < 2x_1 and 3x_q < V; B := b^V; M := (m + 1)V;
- integers C_i > 0 and D_{ij} < 0 (0 ≤ i ≤ m − 1, 1 ≤ j ≤ q); the *column polynomials* s_i := C_i + Σ_j D_{ij} b^{x_j}
  (0 ≤ i ≤ m − 1), s_m := 0;
- an integer H = H_c + H⁺ with 0 ≤ H_c ≤ p − 1 and H⁺ = Σ_τ h_τ b^τ a finite sum over exponents τ > 0, multiples of P,
  with integers h_τ > 0, **d² | h_τ**, H⁺ ≠ 0.

  **n := R + C + H·B^{m+1},   R := (B − 1)(1 + B^m)/d,   C := Σ_{i=0}^{m−1} s_i B^i.**

n is an integer: B ≡ 1 (mod d³) by Lemma 2.1 (P | V). It is positive under the hypotheses of Lemma 6.5 (proof of
(S3) there), which hold wherever N(n) is used below. Put n₀ := R + C + H_c B^{m+1} (the **macro root**), so
n = n₀ + H⁺B^{m+1}, and S₀ := C + H_c B^{m+1} = Σ_{i=0}^{m+1} s_i B^i with s_{m+1} := H_c.

A **macro site** is an exponent aV + Σ_{j∈S} x_j with a ≥ 0 and S a multiset of at most three offsets; n₀² and n₀³ are
rational polynomials in b whose exponents are macro sites, with at most two, resp. three, offsets, and the macro
sites of column a (a := ⌊exponent/V⌋) lie in [aV, aV + 3x_q] ⊂ [aV, (a + 1)V).

**Lemma 3.1 (integrality of the high part).** For j ∈ {2, 3}: n^j − n₀^j = Σ_{s=1}^{j} C(j, s)·n₀^{j−s}(H⁺)^s B^{s(m+1)} is a
polynomial in b with **integer** coefficients. More precisely the coefficient of n₀^{j−s} at any exponent lies in
d^{−(j−s)}ℤ, and every coefficient of (H⁺)^s is a positive multiple of d^{2s}. ∎ (2s ≥ j − s for s ≥ 1, j ≤ 3.)

**Upper masses.** For a polynomial f = Σ_e f_e b^e with rational coefficients write f(1) := Σ_e f_e,
f^{>y} := Σ_{e>y} f_e, f^{≤y} := f(1) − f^{>y}. For g = Σ_a g_a B^a with polynomials g_a whose exponents lie in [0, V), and
for a ≥ 0, 0 ≤ y < V, the **upper mass** of g above position aV + y is 𝔐_a^y(g) := Σ_{a′>a} g_{a′}(1) + g_a^{>y} (the sum of the
coefficients of g at exponents > aV + y). It is additive in g; 𝔐_a^y(B^m g) = 𝔐_{a−m}^y(g); 𝔐_a^y(g) ∈ ℤ if g has integer
coefficients; and, by telescoping (g has finitely many terms),

  (3.1) 𝔐_a^y((B − 1)g) = g_a^{≤y} + g_{a−1}^{>y} =: ⟨g⟩_a^y,   𝔐_a^y((B − 1)²g) = ⟨g⟩_{a−1}^y − ⟨g⟩_a^y.

(First: ((B − 1)g)_a = g_{a−1} − g_a, so 𝔐 = Σ_{a′>a}(g_{a′−1}(1) − g_{a′}(1)) + g_{a−1}^{>y} − g_a^{>y} = g_a(1) + g_{a−1}^{>y} − g_a^{>y}. Second:
apply the first to (B − 1)g: ((B − 1)g)_a^{≤y} + ((B − 1)g)_{a−1}^{>y} = (g_{a−1} − g_a)^{≤y} + (g_{a−2} − g_{a−1})^{>y}.)

**Definition 3.2 (states).** For a ∈ ℤ and 0 < y < V, y not an offset: **c_a(y) := ⟨S₀⟩_a^y = s_a^{≤y} + s_{a−1}^{>y}** (s_i := 0
outside 0 ≤ i ≤ m + 1) and δ_a(y) := c_{a−1}(y) − c_a(y). Explicitly, for 0 ≤ i ≤ m − 1,

  c_i(y) = C_i + Σ_{j: x_j<y} D_{ij} + Σ_{j: x_j>y} D_{i−1,j}   (D_{−1,j} := 0),

c_m(y) = Σ_{x_j>y} D_{m−1,j}, c_{m+1}(y) = H_c, and c_a(y) = 0 for a ∉ [0, m + 1]. c_i(y) depends on y only through the
**state interval** l ∈ {0, …, q} with x_l < y < x_{l+1} (x_0 := 0, x_{q+1} := V).

**Lemma 3.3 (upper fractions of n² and n³).** Let 0 < y < V, y not a macro offset, a ≥ 0. Modulo 1:

(a) the upper mass of n² above aV + y is ≡ (2/d)[c_a(y) + c_{a−m}(y)] + (1/d²)[ρ_a + 2ρ_{a−m} + ρ_{a−2m}], where ρ_1 := 1,
ρ_0 := −1, ρ_a := 0 otherwise;

(b) the upper mass of n³ above aV + y is ≡ (3/d²)[δ_a(y) + 2δ_{a−m}(y) + δ_{a−2m}(y)] + (3/d)·z_a(y)
+ (1/d³)[ρ′_a + 3ρ′_{a−m} + 3ρ′_{a−2m} + ρ′_{a−3m}], where z_a(y) is an integer and ρ′_2 := 1, ρ′_1 := −2, ρ′_0 := 1, ρ′_a := 0 otherwise.

*Proof.* By Lemma 3.1 it suffices to treat n₀ = R + S₀. n₀² = R² + 2RS₀ + S₀²; S₀² has integer coefficients;
2RS₀ = (2/d)(1 + B^m)(B − 1)S₀ has upper mass (2/d)[⟨S₀⟩_a^y + ⟨S₀⟩_{a−m}^y] by (3.1); R² = d⁻²(B − 1)²(1 + 2B^m + B^{2m}) and
𝔐_a^y((B − 1)²) = ρ_a (the coefficients 1, −2, 1 at columns 2, 1, 0, offset 0). n₀³ = R³ + 3R²S₀ + 3RS₀² + S₀³; S₀³ is
integral; 3RS₀² = (3/d)(1 + B^m)(B − 1)S₀² has upper mass (3/d)[⟨S₀²⟩_a^y + ⟨S₀²⟩_{a−m}^y], an integer multiple of 3/d;
3R²S₀ = (3/d²)(1 + 2B^m + B^{2m})(B − 1)²S₀ has upper mass (3/d²)[δ_a + 2δ_{a−m} + δ_{a−2m}] by (3.1);
R³ = d⁻³(B − 1)³(1 + B^m)³ and 𝔐_a^y((B − 1)³) = ρ′_a (coefficients 1, −3, 3, −1 at columns 3, 2, 1, 0). ∎

**Definition 3.4 (bulk columns).** Square: column a = βm + i is *bulk* if (β = 0 and 2 ≤ i ≤ m − 1) or (β = 1 and
2 ≤ i ≤ m − 2). Cube: column a = βm + i is *bulk* if β ∈ {0, 1, 2} and 3 ≤ i ≤ m − 1. All other columns (7 of the
2m + 2 columns of n², 12 of the 3m + 3 columns of n³) are *boundary columns*.

**Lemma 3.5 (bulk fractions).** (a) In a bulk square column βm + i the upper fraction of n² at offset y is
≡ 2c_i(y)/d ≡ [(2p/d)c_i(y)]_p / p (mod 1). (b) In a bulk cube column βm + i the upper fraction of n³ at offset y is
ξ/d² (mod 1) with an integer ξ ≡ 3k′_β·δ_i(y) (mod d·gcd(3, d)); in particular **ξ ∈ 𝒦_{k′_β}(δ_i(y))**.

*Proof.* (a) c_{a}(y) = 0 for a ∉ [0, m + 1] and ρ_a = 0 for a ∉ {0, 1}. β = 0, 2 ≤ i ≤ m − 1: c_{i−m} = 0 and the indices
i, i − m, i − 2m avoid {0, 1}. β = 1, a = m + i with 2 ≤ i: c_{m+i} = 0 (m + i ≥ m + 2), c_{a−m} = c_i; the indices m + i, i, i − m
avoid {0, 1}. (b) δ_a = 0 for a ∉ [0, m + 2], ρ′_a = 0 for a ∉ {0, 1, 2}. For a = βm + i with 3 ≤ i ≤ m − 1 exactly one
of δ_a, δ_{a−m}, δ_{a−2m} has its index in [0, m + 2], namely the one with index i, and its factor is k′_β; all four indices
a − tm are ≥ 3 or < 0. So the upper mass is ≡ 3k′_βδ_i(y)/d² + 3z/d (mod 1), i.e. ξ ≡ 3k′_βδ_i(y) + 3dz (mod d²), hence
ξ ≡ 3k′_βδ_i(y) modulo gcd(3d, d²) = d·gcd(3, d). By Lemma 2.4 (a), 𝔤p | d·gcd(3, d). ∎

**Lemma 3.6 (signs in bulk square columns).** Assume 2p ≤ C_i < 3p + 4p² and −2p ≤ D_{ij} ≤ −p − 1 for all i, j (this
holds for the coefficients of Definition 4.2). In a bulk square column, the
coefficient of n² at the macro site of offset 0 is > 0, at each offset x_j it is < 0, at each offset x_j + x_l it is > 0;
and all coefficients of n² − n₀² at exponents in [aV + μ, aV + μ′) (μ a macro offset of the column, μ′ the next
one) have the sign of the coefficient of n₀² at aV + μ, or vanish.

*Proof.* Band 0, column i ∈ [2, m − 1]: the column polynomial of n₀² is Σ_{i′+i″=i} s_{i′}s_{i″} + (2/d)(s_{i−1} − s_i) + [i = 2]/d²
(the last term is the coefficient of B² in R²; R² has no other term in these columns; H⁺ contributes only to
columns ≥ m + 1). There are i + 1 ≥ 3 ordered pairs (i′, i″) in [0, m − 1]². Offset 0:
Σ C_{i′}C_{i″} + (2/d)(C_{i−1} − C_i) ≥ 3(2p)² − (2/d)(p + 4p²) > 0. Offset x_j: the coefficient is 2Σ_{(i′,i″)} C_{i′}D_{i″j} +
(2/d)(D_{i−1,j} − D_{ij}) ≤ −3·2·2p·(p + 1) + 2 < 0. Offsets x_j + x_l: sums of products D·D > 0 (S₀² only). Band 1,
column m + i, 2 ≤ i ≤ m − 2: the column polynomial of n² is

  Σ_{i′=i+1}^{m−1} s_{i′}s_{m+i−i′} + 2H·s_{i−1} + (2/d)(s_{i−1} − s_i) + [i = 2]·((2/d)H + 2/d²),

with m − 1 − i ≥ 1 ordered pairs in the first sum (the terms: S₀² restricted to C; 2·C·HB^{m+1}; the second copy of
2RC; for i = 2 the terms (2/d)H·B^{m+2} of 2R·HB^{m+1} and (2/d²)B^{m+2} of R²). Offset 0: every term is ≥ 0 except
(2/d)(C_{i−1} − C_i), which is smaller than the first sum; the part with H⁺ is (2C_{i−1} + [i = 2]·2/d)·H⁺, with positive
coefficients. Offset x_j: 2C·D-terms and 2H·D_{i−1,j} are negative and dominate (2/d)(D_{i−1,j} − D_{ij}); the part with H⁺ is
2D_{i−1,j}H⁺, negative. Offsets x_j + x_l: sums of D·D > 0, no H-part. ∎

**Corollary 3.7 (digits in the bulk).** Assume in addition that n² and n³ are site expansions in the sense of §1
(D = d², resp. d³; this is arranged in §6, Lemma 6.5). Let y be a position of a bulk column at distance ≥ w above the nearest
site below it. Then:

(a) (square) with a := [(2p/d)c_i(y)]_p: if a ≠ 0 the digit of n² is **a**; if a = 0 the digit is **p when x_1 < y < 2x_1
and 0 when y < x_1 or y > 2x_1**.

(b) (cube) if p ∤ δ_i(y), the digits of n³ on every stretch of P consecutive such positions between two consecutive
sites have count vector π(ξ/d², ·) with ξ ∈ 𝒦_{k′_β}(δ_i(y)); for p ≥ 5 prime this is p²·(**1** − e_{p−a}), a = [3k′_βδ_i(y)]_p
(each digit except p − a occurs p² times).

*Proof.* (a) Lemma 1.1 (a), Lemma 3.5 (a), Lemma 2.2; for a = 0 the digit is 0 or p according to the sign of the
nearest site below, which by Lemma 3.6 is positive if that site lies in [aV, aV + x_1) or at/after aV + 2x_1 (the
macro offsets in increasing order are 0 < x_1 < … < x_q < 2x_1 < … because x_q < 2x_1), and negative if it lies in
[aV + x_1, aV + 2x_1). (b) Lemma 1.1 (a), Lemma 3.5 (b), Lemma 2.4 (b), (f). ∎

**Lemma 3.8 (lifts).** Let L_0, …, L_{m−1} be integers and replace C_i by C_i + pL_i for all i (everything else
unchanged). Then every state changes by c_i(y) ↦ c_i(y) + pL_i (0 ≤ i ≤ m − 1), the square's residues [(2p/d)c_i(y)]_p do
not change, and in a bulk cube column βm + i the numerator ξ of Lemma 3.5 (b) changes to

  ξ + 3k′_β·p·(L_{i−1} − L_i)  (mod d²).

*Proof.* The state formula is linear in the C_i, and (2p/d)·p ≡ 0 (mod p). In Lemma 3.3 (b) the term (3/d²)δ_i changes
by (3/d²)p(L_{i−1} − L_i) (i − 1, i ∈ [2, m − 1]). The term from 3RS₀² changes by the upper mass of
3R·(2p·S₀T + p²T²) = (3·(2p/d))(B − 1)(1 + B^m)S₀T + (3p²/d)(B − 1)(1 + B^m)T², T := Σ L_i B^i, a polynomial with
**integer** coefficients (2p/d ∈ {2, 1}, p²/d ∈ {p, p/2} with p even in the second case): an integer. R³ and S₀³ contribute
as before. ∎

---

## 4. Strings, states and coefficients

**Lemma 4.1 (strings).** Let p ≥ 3, M₀ ≥ 1, m := 2(p − 1)M₀, and let v be a probability vector on ℤ/p with
v_a ≥ 1/(2(p − 1)) for all a. There is a string (a_0, …, a_{m−1}) ∈ (ℤ/p)^m such that

(i) |#{i : a_i = a} − m·v_a| < p − 2 for every a;
(ii) the list (a_{i−1} − a_i mod p)_{1≤i≤m−1} is obtained from a list containing every non-zero residue exactly 2M₀ times
by deleting one entry and changing at most p − 1 entries. In particular at most p − 1 of the differences are 0.

*Proof.* λ_a := (2(p − 1)v_a − 1)/(p − 2) ≥ 0, Σ_a λ_a = 1. Choose integers n_a ≥ 0 with Σ n_a = M₀ and |n_a − M₀λ_a| < 1
(round down, then add 1 to the M₀ − Σ⌊M₀λ_a⌋ largest fractional parts). Let W_a := (a, r_1, a, r_2, …, a, r_{p−1}), r_1 < … < r_{p−1}
the residues ≠ a (2(p − 1) symbols), and take the concatenation W_0^{n_0} W_1^{n_1} ⋯ W_{p−1}^{n_{p−1}}. (i) The symbol a occurs
(p − 1)n_a + Σ_{a′≠a} n_{a′} = (p − 2)n_a + M₀ times, and m·v_a = M₀((p − 2)λ_a + 1). (ii) Read cyclically, each block W_a has
the 2(p − 1) differences a − r_t and r_t − a (1 ≤ t ≤ p − 1): every non-zero residue exactly twice. In the
concatenation the difference at the end of a block is r_{p−1} − a′ with a′ the first symbol of the next block; it
equals the cyclic one when the next block is again W_a; there are at most p − 1 block boundaries where a changes,
and the last block has no successor (one entry deleted). ∎

**Definition 4.2 (coefficients from state strings).** Let a^{(l)} = (a^{(l)}_0, …, a^{(l)}_{m−1}) ∈ (ℤ/p)^m, l = 0, …, q, be q + 1
strings ("square residues of state l") and L = (L_0, …, L_{m−1}) ∈ {0, …, 4p − 1}^m ("lifts"). Put c^{(l)}_i := [υ·a^{(l)}_i]_p and

  d_{ij} := [Σ_{r=0}^{i} (c^{(j)}_r − c^{(j−1)}_r)]_p  (0 ≤ i ≤ m − 1, 1 ≤ j ≤ q),  d_{−1,j} := 0,
  **D_{ij} := −2p + d_{ij},   C_i := 2p + [c^{(0)}_i − Σ_{j=1}^{q} d_{i−1,j}]_p + p·L_i.**

So −2p ≤ D_{ij} ≤ −p − 1 and 2p ≤ C_i < 3p + 4p² (the hypotheses of Lemma 3.6). Here **K₀ := 2** denotes the multiple
of p in the base values, D_{ij} = −K₀p + d_{ij} and C_i = K₀p + [·]_p + pL_i; it is fixed at 2 throughout and enters
nothing else (Lemma 3.6 is stated for this value).

**Lemma 4.3.** With Definition 4.2, for 0 ≤ i ≤ m − 1 and y in the state interval l: c_i(y) ≡ c^{(l)}_i (mod p), hence
[(2p/d)c_i(y)]_p = a^{(l)}_i; and for 1 ≤ i ≤ m − 1: δ_i(y) ≡ υ(a^{(l)}_{i−1} − a^{(l)}_i) (mod p).

*Proof.* c_i(y) = C_i + Σ_{j≤l} D_{ij} + Σ_{j>l} D_{i−1,j} ≡ c^{(0)}_i − Σ_j d_{i−1,j} + Σ_{j≤l} d_{ij} + Σ_{j>l} d_{i−1,j}
= c^{(0)}_i + Σ_{j≤l} (d_{ij} − d_{i−1,j}) ≡ c^{(0)}_i + Σ_{j≤l} (c^{(j)}_i − c^{(j−1)}_i) = c^{(l)}_i (for i = 0 recall D_{−1,j} = 0 = d_{−1,j}).
(2p/d)·υ ≡ 1 (mod p) by 2.0. ∎

---

## 5. The ideal count map

**Definition 5.1 (nominal offsets).** q = p + 1, t_1⁰ := 3/20, N₁ := ⌊5p/4⌋, σ := (3/20)/(N₁ + 1/4), ε₀ := σ·4^{−(q+2)},

  **t_j⁰ := 3/20 + (j − 1)σ + ε₀(4^{j−1} − 1)  (1 ≤ j ≤ q),   z := t_q⁰,   ρ := ε₀/12,**

and the box 𝒦_r := {t ∈ ℝ^q : |t_j − t_j⁰| ≤ r for all j}. Weights: w_l := (t⁰_{l+1} − t⁰_l)/(z − t_1⁰), 1 ≤ l ≤ p (Σ w_l = 1).

**Lemma 5.1.** Let p ≥ 19. (a) 0.12/(p + 0.2) ≤ σ ≤ 0.12/(p − 0.4); 0.27 − 0.024/p ≤ z ≤ 0.27 + 0.052/p, and z ≥ 0.27 if p is
odd; w_l ≤ 67/(64p). (b) For multisets S ≠ S′ of at most three indices (the empty one included),
|Σ_{j∈S} t_j⁰ − Σ_{j∈S′} t_j⁰| ≥ ε₀; and 1 − 3z ≥ ε₀, z < 2t_1⁰. (c) For t ∈ 𝒦_ρ the sums Σ_{j∈S} t_j (|S| ≤ 3) are pairwise
≥ ε₀/2 apart, in the same order as at t⁰; t_q < 2t_1 and 1 − 3t_q ≥ ε₀/2.

*Proof.* (a) 5p/4 − 3/4 ≤ N₁ ≤ 5p/4, and N₁ + 1/4 ≤ 5p/4 for odd p. So pσ ∈ [0.12 − 0.024/(p + 0.2), 0.12 + 0.048/(p − 0.4)] and
0.048/(p − 0.4) ≤ 0.0491/p; ε₀(4^p − 1) < σ/64 ≤ 0.002/p. t⁰_{l+1} − t⁰_l = σ + 3ε₀4^{l−1} ≤ σ(1 + 3/256) and z − t_1⁰ ≥ pσ.
(b) The sum over S with |S| = r equals r·(3/20) + σ·I_S + ε₀·Σ_{j∈S}(4^{j−1} − 1), I_S := Σ_{j∈S}(j − 1), and the last term lies
in [0, 3σ/64). If r ≠ r′: (r − r′)(3/20)/σ = (r − r′)(N₁ + 1/4) is at distance ≥ 1/4 from ℤ (|r − r′| ≤ 3), so
|(r − r′)(3/20) + σ(I_S − I_{S′})| ≥ σ/4 and the difference is ≥ σ/4 − 3σ/64 ≥ ε₀. If r = r′ and I_S ≠ I_{S′}: ≥ σ − 3σ/64. If
r = r′, I_S = I_{S′}, S ≠ S′: the difference is ε₀·|Σ_S 4^{j−1} − Σ_{S′} 4^{j−1}| ≥ ε₀, because a multiset of at most three indices is
determined by Σ 4^{j−1} (base-4 digits ≤ 3). 3z ≤ 0.82, z < 0.3 = 2t_1⁰. (c) Each sum moves by at most 3ρ = ε₀/4. ∎

**Definition 5.2 (marginals; the interior condition).** Let b ≥ 20, u as in Definition 2.6, t_1 := t_1⁰ = 3/20, z as
above. Put

  Q := 5/b − 3u_0 (= 5/b − 3u_p),   Ā_0 := Q,   Ā_c := (5/b − 3u_c)/2 (1 ≤ c ≤ p − 1)   (a probability vector on ℤ/p);
  (A_*)_0 := Q/(2(1 − t_1)),   (A_*)_c := (1 − (A_*)_0)/(p − 1) (c ≠ 0);
  A′ := (Ā − (1 + t_1 − z)A_*)/(z − t_1);   ε := 1/20;   **A_l := A′ + ε(e_{l−1} − w)  (1 ≤ l ≤ p)**,

where w := (w_1, …, w_p) is read as a vector indexed by the residues 0, …, p − 1 and e_{l−1} is the unit vector of the
residue l − 1. Σ_c Ā_c = Q + ½(5(p − 1)/b − 3(1 − 2u_0)) = 1; A_*, A′, A_l have coordinate sum 1. **IC(b): all entries
of A_* and of A_1, …, A_p are ≥ 1/(2(p − 1))** (so they are probability vectors to which Lemma 4.1 applies). State
marginals: A^{(0)} := A^{(q)} := A_*, A^{(l)} := A_l (1 ≤ l ≤ p).

**Definition 5.3 (ideal map).** For t ∈ ℝ^q (t_q in the role of z) let S(t) ∈ ℝ^b be

  S_0(t) := (1 − t_1)(A_*)_0,
  S_c(t) := (1 + t_1 − t_q)(A_*)_c + Σ_{l=1}^{p} (t_{l+1} − t_l)(A_l)_c   (1 ≤ c ≤ p − 1),
  S_p(t) := Σ_{l=1}^{p} (t_{l+1} − t_l)(A_l)_0 + (2t_1 − t_q)(A_*)_0,

and **F^{id}(t) := m·(2S(t) + 3u)**. (S(t) is the digit law of the square in an ideal column: state l occupies
(t_l, t_{l+1}), l = 0, …, q, with t_0 = 0, t_{q+1} = 1; the residue 0 shows the digit p on (t_1, 2t_1) and 0 elsewhere.)

**Lemma 5.4.** (a) Σ_c S_c(t) = 1 for all t. (b) F^{id}(t⁰) = (5m/b)·**1**. (c) Let J be the p × p matrix
(∂S_c/∂t_j)_{0≤c≤p−1, 1≤j≤p}. Then J is invertible, and for r ∈ ℝ^p the solution τ of Jτ = r satisfies
|τ|_∞ ≤ ι·‖r‖₁ with **ι := (1 + 3/(A_*)_0)/ε ≤ 120p** (under IC(b)). Moreover ‖∂S/∂t_j‖₁ ≤ 3 for every j ≤ q.

*Proof.* (a) The sum is (A_*)_0(1 − t_1 + 2t_1 − t_q) + (1 + t_1 − t_q)(1 − (A_*)_0) + (t_q − t_1) = 1. (b) Σ_l (t⁰_{l+1} − t⁰_l)A_l
= (z − t_1)(A′ + ε(Σ_l w_l e_{l−1} − w)) = (z − t_1)A′. So for 1 ≤ c ≤ p − 1: S_c(t⁰) = (1 + t_1 − z)(A_*)_c + (z − t_1)A′_c = Ā_c
and 2Ā_c + 3u_c = 5/b. S_0(t⁰) = Q/2 and 2·Q/2 + 3u_0 = 5/b. S_p(t⁰) = (z − t_1)A′_0 + (2t_1 − z)(A_*)_0
= Ā_0 − (1 + t_1 − z)(A_*)_0 + (2t_1 − z)(A_*)_0 = Q − (1 − t_1)(A_*)_0 = Q/2, and 3u_p = 3u_0. (c) Row c = 0: ∂S_0/∂t_1 = −(A_*)_0,
∂S_0/∂t_j = 0 (j ≥ 2). Rows 1 ≤ c ≤ p − 1: ∂S_c/∂t_1 = (A_* − A_1)_c, and for 2 ≤ j ≤ p: ∂S_c/∂t_j = (A_{j−1} − A_j)_c
= ε([c = j − 2] − [c = j − 1]). So Jτ = r means τ_1 = −r_0/(A_*)_0 and, with r′_c := r_c − (A_* − A_1)_c τ_1,
ε(τ_{c+2} − τ_{c+1}) = r′_c for 1 ≤ c ≤ p − 1 (τ_{p+1} := 0); hence τ_{c+1} = −ε⁻¹Σ_{c′≥c} r′_{c′}: a unique solution, with
|τ_j| ≤ ε⁻¹(‖r‖₁ + 2|τ_1|) ≤ ε⁻¹(1 + 2/(A_*)_0)‖r‖₁ and |τ_1| ≤ ‖r‖₁/(A_*)_0. (A_*)_0 ≥ 1/(2(p − 1)) gives ι ≤ 20(1 + 6(p − 1)).
Each ∂S/∂t_j is a difference of two probability vectors, or that plus a vector of ℓ¹-norm ≤ 2(A_*)_0 ≤ 1. ∎

**Proof of Proposition IC.** Write η_u := 6/(p(p − 1)); by Definition 2.6, |3u_c − 3/b| ≤ 3η_u. Two identities (direct
from Definition 5.2, with κ(z) := (0.55 + z)/(1.7(z − 0.15)), decreasing in z):

  A′_0 = κ(z)·Q,   (p − 1)(z − t_1)·A′_c = (p − 1)Ā_c − (1 + t_1 − z)(1 − Q/1.7)  (c ≠ 0),

and by Lemma 5.1 (a): (A_l)_a ≥ A′_a − ε·67/(64p) > A′_a − 0.0524/(p − 1).

*Prime p ≥ 19.* By Lemma 2.5, u_0 = u_p = 1/p and u_c = (p − 2)/(p(p − 1)), so Q = (2p − 3)/(p(p + 1)),
Ā_c = (1 − Q)/(p − 1), and the second identity becomes A′_c = (1 − κ(z)Q)/(p − 1). Q is decreasing in p (p ≥ 4), so
Q ≤ 7/76; z ≥ 0.27 (p odd) gives κ(z) ≤ κ(0.27) = 205/51; κQ ≤ 1435/3876 < 0.3703. Hence (A_l)_c ≥ (0.6297 − 0.0524)/(p − 1)
> 1/(2(p − 1)) for c ≠ 0. pQ = (2p − 3)/(p + 1) ≥ 1.75; z ≤ 0.2728 gives κ(z) ≥ 3.94; (A_l)_0 ≥ (6.89 − 0.06)/p;
(A_*)_0 = Q/1.7 ≥ 1.02/p; (A_*)_c = (1 − Q/1.7)/(p − 1) ≥ 0.94/(p − 1). All are ≥ 1/(2(p − 1)).

*p ≥ 215.* Q ≥ 2/(p + 1) − 18/(p(p − 1)) ≥ 1.906/p and Q ≤ 2.09/p; (p − 1)Ā_c ≥ (p − 1)/(p + 1) − 9/p for c ≠ 0.
(A_*)_0 ≥ 1.12/p; (A_*)_c ≥ 0.99/(p − 1); z ≤ 0.2703 gives κ(z) ≥ 4, A′_0 ≥ 7.6/p, (A_l)_0 ≥ 7.5/p. For c ≠ 0, using
1 + t_1 − z = 1 − (z − t_1) and dropping the non-negative term (1 + t_1 − z)Q/1.7:

  (p − 1)(z − t_1)A′_c ≥ 1 − 2/(p + 1) − 9/p − 1 + (z − t_1) ≥ (z − t_1) − 11/p,

and z − t_1 ≥ 0.1198, so A′_c ≥ (1 − 91.9/p)/(p − 1) ≥ 0.5725/(p − 1) and (A_l)_c ≥ 0.5201/(p − 1) > 1/(2(p − 1)). ∎

---

## 6. The high part: site structure of n² and n³, and the switches

**Definition 6.1 (the high part).** Given: the macro data (m, C_i, D_{ij} as in Definition 4.2, H_c ∈ {0, …, p − 1}); an
integer j_max ≥ 3; a *leading coefficient* A_top, a positive multiple of d² with A_top < b^{j_max+1}; a number n_s ≥ 0 of
*switches* with *types* c(1), …, c(n_s) ∈ {1, …, p} and *settings* η_1, …, η_{n_s} ∈ {0, P}. Define, in this order
(L₀, X, h, a_c from Definition 2.8):

- 𝒜₀ := 4/d + Σ_i |C_i| + Σ_{i,j} |D_{ij}| + H_c (the sum of the absolute values of the coefficients of n₀);
- A_max := max(b^{j_max+1}, L₀·b^h);  𝒜 := 8(1 + 𝒜₀)³·A_max³·b^{h+3P};  **w := the least multiple of P with b^w > 2d³𝒜**;
- guards Z₀ := w + 2h + 3P, **Z_ν := Z₀·4^{ν−1}**, Z_max := Z₀·4^{max(n_s,1)−1};
- **G := the least multiple of P that is ≥ w + 4h + 3Z_max + 3P**;
- codes (integers): E_{ν,1} := 16^{3ν−2}, E_{ν,2} := 16^{3ν−1}, E_{ν,3} := 16^{3ν}; σ_ν := E_{ν,1} + E_{ν,2} + E_{ν,3}; α_ν := 3E_{ν,1};
  β_ν := 3E_{ν,2}; γ_ν := 3E_{ν,3}; θ := 16^{3n_s+1};
- exponents: s_ν := Gσ_ν, u_ν := Gα_ν, v_ν := Gβ_ν, w_ν := Gγ_ν − h, **T := Gθ**; so **u_ν + v_ν + w_ν = 3s_ν − h**;
- **H⁺ := A_top·b^T + Σ_{ν=1}^{n_s} L₀·( b^{u_ν} + b^{v_ν} + a_{c(ν)}·b^{w_ν} + b^{s_ν − Z_ν} + b^{s_ν + η_ν} )**,  Θ := 3T + 2w.

All exponents of H⁺ are positive multiples of P (s_ν − Z_ν ≥ G − Z_max > 0, w_ν ≥ G − h > 0), all its coefficients are
positive multiples of d² and are ≤ A_max (L₀a_c ≤ L₀(c·b^h/(6X) + 1) ≤ L₀b^h). None of w, Z_ν, G, T, Θ depends on V,
on the offsets, or on the settings η. The exponents of H⁺ do not depend on V or on the offsets, and all of them except
the upper-copy exponents s_ν + η_ν are also independent of the settings.

**Patterns.** The *labels* are the symbols s_ν, u_ν, v_ν, w_ν (1 ≤ ν ≤ n_s) and T, with codes σ_ν, α_ν, β_ν, γ_ν, θ. A
*pattern* is a pair (E, l): E a multiset of at most three labels, and l = (l_ν) with 0 ≤ l_ν ≤ r_ν(E) := multiplicity of
s_ν in E (how many of the copies of s_ν are *lower* copies b^{s_ν−Z_ν}; the others are *upper* copies b^{s_ν+η_ν}). Its
position and code are

  pos(E, l) := G·code(E) − h·#{w-labels in E} − Σ_ν l_ν Z_ν + Σ_ν (r_ν(E) − l_ν)·η_ν,   code(E) := Σ_{labels of E} codes.

For s ∈ {1, 2, 3}: (H⁺)^s = Σ_{|E|=s} Σ_l coef(E, l)·b^{pos(E,l)}, where coef(E, l) is a positive integer multiple of d^{2s},
equal to (number of orderings) × (product of the s label coefficients) ≤ 6A_max³. The empty pattern has position 0.

**Lemma 6.2 (decoding).** If E ≠ E′ are multisets of at most three labels with code(E) = code(E′), then
{E, E′} = {{s_ν, s_ν, s_ν}, {u_ν, v_ν, w_ν}} for some ν. Moreover code(E) ≤ |E|·θ with equality only for E = {T, …, T}.

*Proof.* code(E) = Σ_ν Σ_{i=1}^{3} (r_ν + 3μ_{ν,i})·E_{ν,i} + r_T·θ, where r_ν, μ_{ν,1}, μ_{ν,2}, μ_{ν,3}, r_T are the multiplicities of
s_ν, u_ν, v_ν, w_ν, T in E. The coefficients r_ν + 3μ_{ν,i} are in [0, 12] ⊂ [0, 15], so they are the base-16 digits of
code(E) and are determined by it; likewise r_T. From (r_ν + 3μ_{ν,i})_{i=1,2,3} one reads r_ν mod 3; r_ν ∈ {0, 1, 2, 3}, so
r_ν is determined unless all three digits are multiples of 3 and ≥ 3, where r_ν ∈ {0, 3} are both possible; r_ν = 3
means E = {s_ν, s_ν, s_ν} (|E| ≤ 3), with digits (3, 3, 3), and the other reading is μ_{ν,i} = 1: E′ = {u_ν, v_ν, w_ν}.
Otherwise all multiplicities are determined. Last claim: every code other than θ is ≤ 3·16^{3n_s} < θ/3. ∎

**Lemma 6.3 (separation of patterns).** For every setting η and all patterns (E, l) ≠ (E′, l′):

(a) |pos(E, l) − pos(E′, l′)| ≥ w + h, **except** for the *designed pairs* E = {s_ν, s_ν, s_ν} with l_ν = 0 and
E′ = {u_ν, v_ν, w_ν}, where pos(E, 0) − pos(E′) = h + 3η_ν ∈ {h, h + 3P};
(b) if code(E) < code(E′) then pos(E, l) < pos(E′, l′); the patterns of {s_ν, s_ν, s_ν} with l_ν ≥ 1 lie below
pos({u_ν, v_ν, w_ν});
(c) 0 ≤ pos(E, l) ≤ |E|·T, with pos(E, l) = |E|·T only for E = {T, …, T}.

*Proof.* In pos(E, l) the terms other than G·code(E) lie in [−3h − 3Z_max, 3P]. (a), (b) for code(E) ≠ code(E′):
|G(code(E) − code(E′))| ≥ G ≥ w + 4h + 3Z_max + 3P, so the positions differ by ≥ w + h in the order of the codes. For
E = E′, l ≠ l′: pos(E, l) − pos(E, l′) = −Σ_ν (l_ν − l′_ν)(Z_ν + η_ν); |Σ_ν (l_ν − l′_ν)Z_ν| ≥ Z₀ (the l_ν, l′_ν ∈ {0, …, 3} are base-4
digits) and |Σ_ν (l_ν − l′_ν)η_ν| ≤ 3P; so the distance is ≥ Z₀ − 3P = w + 2h. By Lemma 6.2 the only remaining case is
E = {s_ν, s_ν, s_ν}, E′ = {u_ν, v_ν, w_ν}: pos(E, l) − pos(E′) = h − l_ν Z_ν + (3 − l_ν)η_ν, which is h + 3η_ν for l_ν = 0 and
≤ h − Z₀ + 2P = −(w + h + P) for l_ν ≥ 1. (c) code(E) ≥ 1 for E ≠ ∅ gives pos ≥ G − 3h − 3Z_max > 0; the upper bound
follows from Lemma 6.2 and (b), since pos({T, …, T}) = |E|·T. ∎

**Definition 6.4 (separated offsets).** (V, x) is **Θ-separated** if V and x_1, …, x_q are positive multiples of P,
the sums Σ_{j∈S} x_j over multisets S of at most three indices are pairwise ≥ Θ apart, x_1 < … < x_q < 2x_1, and
V − 3x_q ≥ Θ.

**Lemma 6.5 (n² and n³ are site expansions).** Let the data be as in Definitions 3.0, 4.2, 6.1 and (V, x)
Θ-separated, Θ = 3T + 2w. For j ∈ {2, 3}, a macro site μ and 0 ≤ s ≤ j put
κ^{(s)}_μ := C(j, s)·(coefficient of b^{μ−sM} in n₀^{j−s}) ∈ d^{−(j−s)}ℤ. Then:

(a) n^j = Σ_μ Σ_{s=0}^{j} Σ_{|E|=s} Σ_l κ^{(s)}_μ·coef(E, l)·b^{μ+pos(E,l)}; the exponents μ + pos(E, l) are pairwise distinct for
distinct (μ, E, l), except for the designed pairs with the same μ; a designed pair has κ^{(3)}_μ ≠ 0, which happens
only for j = 3, μ = 3M (κ^{(3)}_{3M} = 1).

(b) After merging, for j = 3, μ = 3M and each ν, the two sites of the designed pair into one site at exponent
3M + 3s_ν − h with coefficient K^{sep}_{c(ν)} (if η_ν = P) or K^{al}_{c(ν)} (if η_ν = 0), and deleting vanishing coefficients, the
list of sites of n^j satisfies (S1)–(S4) of Setting 1.0 with D = d^j and the w of Definition 6.1; all sites are
multiples of P.

(c) (clusters) Call the sites with a given μ the *cluster* of μ. All sites of a cluster with |E| = s have the sign
of κ^{(s)}_μ and, for s ≥ 1, integer coefficients. The highest site of the cluster is (μ, {T}^{s*}) with
s* := max{s : κ^{(s)}_μ ≠ 0}; its sign is that of κ^{(s*)}_μ. The cluster of μ lies in [μ, μ + 3T], and distinct clusters are
in the order of their macro sites. The coefficients and the positions relative to μ of the sites of a cluster do
not depend on (V, x).

(d) ℓ(n^j) = jM + jT + ℓ(A_top^j).

*Proof.* (a) n^j = Σ_s C(j, s) n₀^{j−s}(H⁺)^s B^{s(m+1)}; expand. For the same μ use Lemma 6.3 (a); for μ < μ′: μ′ − μ ≥ Θ > 3T ≥
pos (macro sites of one column differ by a difference of two sums of at most three offsets, or a column end:
V − 3x_q ≥ Θ; Definition 6.4). n₀^0 = 1 has the single exponent 0, so κ^{(3)}_μ ≠ 0 iff j = 3 and μ = 3M. (b) Sites are
multiples of P by construction. Coefficient of the merged site: coef({s_ν}³, 0) = L₀³ = X at 3s_ν + 3η_ν and
coef({u_ν, v_ν, w_ν}) = 6L₀³a_c = c·b^h + r_c at 3s_ν − h; their sum is b^{3M+3s_ν−h}·(X·b^{h+3η_ν} + c·b^h + r_c). (S1): inside a
cluster by Lemma 6.3 (a) — a site other than the two members of a designed pair is ≥ w + h from both members, hence
≥ w from the merged site, which sits at the lower member — and between clusters by μ′ − μ − 3T ≥ 2w. (S2): the
coefficients of n₀^{j−s} are bounded by 𝒜₀^{j−s} (triangle inequality), so |κ^{(s)}_μ·coef(E, l)| ≤ 3(1 + 𝒜₀)³·6A_max³ ≤ 𝒜; a merged
coefficient is < 2X·b^{h+3P} ≤ 𝒜. (S3): n^j is an integer because n is (Definition 3.0); it remains to show n ≥ 1.
Expand n = R + C + H·B^{m+1} with R = (B^{m+1} + B − B^m − 1)/d. Its only negative terms are −B^m/d, −1/d and
D_{ij}b^{x_j}B^i (0 ≤ i ≤ m − 1, 1 ≤ j ≤ q); the terms B^{m+1}/d, B/d, C_iB^i, H_cB^{m+1}, H⁺B^{m+1} are ≥ 0. Since x_j < V,
b^{x_j}B^i < B^{i+1} ≤ B^m, so the negative terms have total absolute value < (2/d + Σ_{i,j}|D_{ij}|)·B^m ≤ 𝒜₀·B^m. Further
𝒜₀ < 𝒜 < b^w ≤ B (V ≥ V − 3x_q ≥ Θ > w), so 𝒜₀B^m < B^{m+1} ≤ H⁺B^{m+1} (H⁺ ≥ d²b^P ≥ 1). Hence n > 0, so n ≥ 1 and
n^j ≥ 1. (S4): the cluster of μ = jM has κ^{(s)}_{jM} = C(j, s)(1/d + H_c)^{j−s} > 0 for all
s, so all its sites are positive; its highest site is {T}^j at jM + jT with coefficient A_top^j (Lemma 6.3 (c)); it is
the highest site of n^j (jM is the highest macro site, and by (c) every other cluster lies below jM). The site
immediately below it is not, in general, the pattern {T}^{j−1}; but it also belongs to the cluster of jM, because that
cluster has other sites (the macro site jM itself, E = ∅, coefficient (1/d + H_c)^j > 0). So its coefficient is positive. (c) Lemma 3.1
and coef > 0; Lemma 6.3 (c) for the highest site ({T}^s is the highest pattern with |E| ≤ s by Lemma 6.2, 6.3 (b));
the rest is (a). (d) Lemma 1.2. ∎

**Lemma 6.6 (a switch moves the count by exactly d_c).** In the situation of Lemma 6.5 let η and η′ be two settings
that differ only at one switch ν₀, with η_{ν₀} = P ("separated") and η′_{ν₀} = 0 ("aligned"), and let n, n′ be the two
roots (same V, x, macro data, A_top, types). Then ℓ(n′²) = ℓ(n²), ℓ(n′³) = ℓ(n³), and

  **N(n′) − N(n) = d_{c(ν₀)}.**

Consequently, for any two settings η, η′: N(n_{η′}) − N(n_η) = Σ_{ν: η′_ν=0, η_ν=P} d_{c(ν)} − Σ_{ν: η′_ν=P, η_ν=0} d_{c(ν)}, with equal lengths.

*Proof.* Lengths: Lemma 6.5 (d). Fix j ∈ {2, 3}. By Lemma 6.5 both n^j and n′^j are site expansions with the same
(D, P, w); their sites are indexed by the same triples (μ, E, l); the coefficient of a site is the same in both,
except for the merged site of ν₀ (j = 3, μ = 3M); the position of (μ, E, l) is the same in both unless
r_{ν₀}(E) − l_{ν₀} ≥ 1, in which case it is higher by (r_{ν₀}(E) − l_{ν₀})·P in n^j. The merged site of ν₀ is at
3M + 3s_{ν₀} − h in both.

*Clusters other than the top cluster of the cube.* Fix such a cluster μ and a multiset E with r_{ν₀}(E) ≥ 1 and
κ^{(|E|)}_μ ≠ 0; let 𝒢 be the set of sites (μ, E, l), all l (the *group* of E). The group consists of consecutive sites
of the expansion, in either setting. Indeed, a site of another cluster μ′ ≠ μ is not between two sites of 𝒢: the
cluster of μ′ lies in [μ′, μ′ + 3T], that of μ in [μ, μ + 3T], and |μ′ − μ| ≥ Θ > 3T (Lemma 6.5 (c) and its proof). A site
(μ, E′, l′) of the same cluster with E′ ≠ E has code(E′) ≠ code(E): by Lemma 6.2 equal codes would make {E, E′} a designed
pair {{s_ν, s_ν, s_ν}, {u_ν, v_ν, w_ν}}, so |E| = 3 and κ^{(3)}_μ ≠ 0, which by Lemma 6.5 (a) happens only for the top
cluster of the cube (j = 3, μ = 3M), excluded here. Then by Lemma 6.3 (b) (valid in every setting) the site (μ, E′, l′)
lies below all sites of 𝒢 if code(E′) < code(E), and above all of them if code(E′) > code(E). By Lemma 6.5 (c) the
coefficients of 𝒢 are integers of one sign; its lowest site is the one with l_ν = r_ν for all ν (all lower copies), which does not move;
and the highest site of the whole expansion is not in 𝒢. So Corollary 1.4 applies with k₁ := the lowest site of 𝒢 and
k₁ + 1, …, k₂ := the other sites of 𝒢: the moving sites of 𝒢 stay strictly between the lowest site of 𝒢 and the first
site above 𝒢, with (S1) (Lemma 6.3 for both settings). Hence moving the sites of 𝒢 from their positions in n^j to
their positions in n′^j does not change the count vector. Doing this for one group after the other (the groups
occupy disjoint ranges, so every intermediate list satisfies (S1)–(S4)) transforms all these clusters of n^j into
those of n′^j without changing the count vector.

*The top cluster of the cube* (μ = 3M). All its sites are positive (Lemma 6.5 (b), proof of (S4)); its lowest site
is the macro site 3M itself, with coefficient (1/d + H_c)³ > 0; all its other sites have integer coefficients; its
highest site A_top³·b^{3M+3T} is the highest site of n³ and is the same in n³ and n′³. Apply Corollary 1.4 with
k₁ := the site 3M and k₁ + 1, …, k₂ := all other sites of the cluster except the highest: F_{k₂} ≡ A_top³ ≡ 0 and σ = +.
Moving the sites to their positions in n′³ changes nothing, and replacing the coefficient K^{sep}_c of the merged
site of ν₀ by K^{al}_c (c := c(ν₀)) changes the count vector by Ω(0, K^{al}_c, +) − Ω(0, K^{sep}_c, +) = d_c (Lemma 2.9;
w > ℓ(K^{sep}_c) by (S2)). (The top cluster of the square, μ = 2M, has only patterns with |E| ≤ 2 and is covered by the
first case.)

The last sentence of the lemma follows by changing one switch at a time. ∎

---

## 7. The count map: exactly affine, close to the ideal map, solvable inside the chamber

**Definition 7.1 (chamber).** For Θ > 0 let 𝒬_Θ be the set of (V, x) with V, x_1, …, x_q positive multiples of P,
x/V ∈ 𝒦_ρ and ε₀V ≥ 2Θ. By Lemma 5.1 (c) every (V, x) ∈ 𝒬_Θ is Θ-separated (Definition 6.4), and the order of the sums
Σ_{j∈S} x_j (|S| ≤ 3) is the order of the sums Σ_{j∈S} t_j⁰. A **formal site** of a column is such a sum; the **formal gaps**
g ∈ 𝒢 of a column are the intervals between consecutive formal sites, the last one ending at V; λ_g(t) denotes the
length of g as a function of t = x/V (an integer linear form in t, plus 1 for the last gap; λ_g ≥ ε₀/2 on 𝒦_ρ;
Σ_g λ_g = 1); l(g) ∈ {0, …, q} is the state interval that contains g. |𝒢| ≤ C(q + 3, 3).

**Macro data** means: (b; m; the strings a^{(l)}; the lifts L; hence C_i, D_{ij} by Definition 4.2; H_c).

**Lemma 7.2 (exact affine formula).** Fix the macro data. There are α, β_1, …, β_q ∈ ℚ^b, depending only on the macro
data, such that for every high part as in Definition 6.1 (any j_max, A_top, n_s, types, settings; Θ = 3T + 2w) there
is E ∈ ℚ^b with

  **N(n) = V·α + Σ_{j=1}^{q} x_j β_j + E   for all (V, x) ∈ 𝒬_Θ.**

E depends on the macro data and the high part (settings included), not on (V, x). With F(t) := α + Σ_j t_j β_j:

  (7.1) F(t) = Σ_{j∈{2,3}} Σ_{(μ, μ⁺)} ((μ⁺ − μ)/V)·π(Φ^{(j)}_μ, ς^{(j)}_μ)/P,

the inner sum over the pairs of consecutive macro sites of n^j with non-empty clusters, (μ⁺ − μ)/V read as a linear
form in t; Φ^{(j)}_μ := Σ_{μ′>μ} κ^{(0)}_{μ′} mod 1 (the upper fraction of n₀^j above μ) and ς^{(j)}_μ := the sign of κ^{(s*)}_μ (notation of
Lemma 6.5). Moreover Σ_c F_c(t) = 5(m + 1) for all t, and Σ_c E_c = 5T + ℓ(A_top²) + ℓ(A_top³).

*Proof.* For (V, x) ∈ 𝒬_Θ, n² and n³ are site expansions (Lemma 6.5); apply Lemma 1.2. Which formal macro sites carry
a non-empty cluster, the numbers κ^{(s)}_μ, and the order of the macro sites are the same for all (V, x) ∈ 𝒬_Θ; inside a
cluster the relative positions and coefficients are fixed (Lemma 6.5 (c)). Two consecutive sites of the
expansion are either in one cluster — then their distance is a constant — or they are the highest site of the
cluster of μ and the lowest site of the cluster of the next macro site μ⁺; then their distance is (μ⁺ − μ) plus a
constant, the upper fraction of the lower one is Σ_{μ′≥μ⁺} Σ_s κ^{(s)}_{μ′}·(H⁺)^s(1) ≡ Φ_μ (mod 1) (the terms with s ≥ 1 are
integers, Lemma 3.1), and its sign is ς_μ (Lemma 6.5 (c)). So Lemma 1.2 gives N(n^j-part) = Σ_{(μ,μ⁺)} ((μ⁺ − μ)/P)·π(Φ_μ, ς_μ)
plus a vector that does not depend on (V, x). The κ^{(s)}_μ, s*, Φ_μ depend only on n₀. Coordinate sums: Σ_c π_c = P, the
lowest macro site of n^j is 0 (coefficient (C_0 − 1/d)^j ≠ 0) and the highest is jM, so Σ_c V·F_c(x/V) = 2M + 3M for
(V, x) ∈ 𝒬_Θ; the points x/V with (V, x) ∈ 𝒬_Θ are dense in 𝒦_ρ, and an affine function that equals 5(m + 1) on a dense
subset of a box is constant. Σ_c N_c(n) = ℓ(n²) + ℓ(n³) = 5M + 5T + ℓ(A_top²) + ℓ(A_top³) by Lemma 6.5 (d). (The same
density argument shows that α, β_j are determined by the identity, and that (7.1), derived at the points x/V, holds
for all t.) ∎

**Columns.** By (7.1), for t ∈ 𝒦_ρ, F(t) = Σ_{columns} Γ(t), where the Γ of a column of n^j collects the terms of (7.1)
restricted to the positions of that column (a gap (μ, μ⁺) reaching into the next column is split); each Γ(t) has
non-negative entries and coordinate sum 1. Two cases are explicit.

(i) *Bulk square column βm + i.* Γ(t) = Σ_{l=0}^{q} (t_{l+1} − t_l)·ψ_l(a^{(l)}_i), where (t_0 := 0, t_{q+1} := 1) ψ_l(a) := e_a for a ≠ 0,
ψ_0(0) := e_0, ψ_l(0) := e_p for 1 ≤ l ≤ q − 1, and (1 − t_q)·ψ_q(0) := (2t_1 − t_q)e_p + (1 − 2t_1)e_0. *Proof.* All offsets 0, x_j,
x_j + x_l of the column are macro sites with non-zero coefficient (Lemma 3.6), so every gap (μ, μ⁺) of the column
lies in one state interval l and on one side of 2x_1. Its Φ_μ is a^{(l)}_i/p (Lemmas 3.5 (a), 4.3), so π/P = e_a for
a = a^{(l)}_i ≠ 0 (Lemma 2.2); for a = 0, π/P is e_0 or e_p according to ς_μ, and by Lemma 3.6 ς_μ is the sign of the macro
coefficient at μ: + at offset 0 and at the offsets x_j + x_l, − at the offsets x_j. The offsets in increasing order
are 0, x_1, …, x_q, 2x_1, … . ∎

(ii) *Bulk cube column βm + i.* Γ(t) = Σ_{g∈𝒢} λ_g(t)·π(ξ_{β,i,g}/d², ς)/P with ξ_{β,i,g} ∈ 𝒦_{k′_β}(δ^{(l(g))}_i), where
δ^{(l)}_i := υ(a^{(l)}_{i−1} − a^{(l)}_i) mod p. *Proof.* A gap (μ, μ⁺) of the column is a union of formal gaps, on each of which
the upper fraction is Φ_μ; by Lemmas 3.5 (b) and 4.3 it is ξ/d² with ξ ∈ 𝒦_{k′_β}(δ_i(y)), δ_i(y) ≡ δ^{(l)}_i. ∎ (If p ∤ δ^{(l(g))}_i
then ξ ≠ 0 and the sign ς is irrelevant.)

**Lemma 7.3 (comparison with the ideal map).** Assume IC(b), and let the strings a^{(l)} be those of Lemma 4.1 for the
marginals A^{(l)} of Definition 5.2 (l = 0, …, q). For β ∈ {0, 1, 2}, g ∈ 𝒢 and a digit c put

  X_{β,g,c} := Σ_{3≤i≤m−1, p∤δ^{(l(g))}_i} [π(ξ_{β,i,g}/d², ·)]_c / P,   X̄_{β,g,c} := Σ_{3≤i≤m−1, p∤δ^{(l(g))}_i} [ω_{k′_β}(δ^{(l(g))}_i)]_c.

If for some η ≥ 0

  (Lift_η)  |X_{β,g,c} − X̄_{β,g,c}| ≤ ηm for all β, g, c,

then ‖F(t) − F^{id}(t)‖₁ ≤ 3p² + 3bηm for all t ∈ 𝒦_ρ.

*Proof.* *Square.* S(t) = Σ_{l=0}^{q} (t_{l+1} − t_l) Σ_a A^{(l)}_a ψ_l(a) (compare Definition 5.3 with the definition of ψ; states
1, …, q − 1 = p). Each ψ_l(a) is a probability vector on 𝒦_ρ (2t_1 > t_q, 2t_1 < 1). For one band, by (i),
‖Σ_{i bulk} Γ_{βm+i}(t) − m·S(t)‖₁ ≤ Σ_l (t_{l+1} − t_l) Σ_a |#{i bulk : a^{(l)}_i = a} − m·A^{(l)}_a| ≤ p(p − 2) + 3, by Lemma 4.1 (i) and
because the bulk omits at most 3 of the m columns. Two bands: 2p(p − 2) + 6. The 7 boundary columns contribute
at most 7. *Cube.* For one band β, by (ii), Σ_{i=3}^{m−1} Γ_{βm+i}(t) = Σ_g λ_g(t)(X_{β,g} + Y_{β,g}), where Y_{β,g} is the sum over the
i with p | δ^{(l(g))}_i; there are at most p − 1 such i (Lemma 4.1 (ii); υ is a unit), so ‖Y_{β,g}‖₁ ≤ p − 1. ‖X_{β,g} − X̄_{β,g}‖₁ ≤ bηm.
By Lemma 4.1 (ii) the list (δ^{(l)}_i)_{1≤i≤m−1} arises from a list containing every non-zero residue 2M₀ times by one
deletion and at most p − 1 changes; so X̄_{β,g} differs from 2M₀ Σ_{δ=1}^{p−1} ω_{k′_β}(δ) = m·u^{(k′_β)} by at most
1 + 2(p − 1) + 2 probability vectors (the deleted entry, the changed entries, i = 1, 2): ‖X̄_{β,g} − m·u^{(k′_β)}‖₁ ≤ 2p + 1.
With Σ_g λ_g = 1 and Σ_β u^{(k′_β)} = 3u: the three bands give ≤ 3bηm + 3(p − 1) + 3(2p + 1) = 3bηm + 9p. The 12 boundary
columns contribute at most 12. Total: 2p² + 5p + 25 + 3bηm ≤ 3p² + 3bηm (p ≥ 19). ∎

**Lemma 7.4 (lifts).** Let the strings be fixed and η > 0. If m > 3b·C(q + 3, 3)/η², there are lifts
L ∈ {0, …, 4p − 1}^m for which (Lift_η) holds. If p ≥ 5 is prime, L = 0 satisfies (Lift_0).

*Proof.* Prime p: by Lemma 2.4 (f), π(ξ/d², ·)/P = ω_{k′}(δ) for every ξ ∈ 𝒦_{k′}(δ), p ∤ δ; so X = X̄. General p: let
L_0, …, L_{m−1} be independent and uniform on {0, …, 4p − 1}. The residues a^{(l)}_i, hence the δ^{(l)}_i and the index sets, do not
depend on L. By Lemma 3.8, ξ_{β,i,g}(L) ≡ ξ_{β,i,g}(0) + 3k′_β p(L_{i−1} − L_i) (mod d²); L_{i−1} − L_i is uniform modulo 4p, hence
modulo d²/p ∈ {p, 4p}; ξ_{β,i,g}(0) ∈ 𝒦_{k′_β}(δ^{(l(g))}_i). By Lemma 2.4 (e) the expectation of [π(ξ_{β,i,g}(L)/d², ·)]_c/P is
[ω_{k′_β}(δ^{(l(g))}_i)]_c. So E X_{β,g,c} = X̄_{β,g,c}. X_{β,g,c} = Σ_i f_i(L_{i−1}, L_i) with 0 ≤ f_i ≤ 1, and f_i, f_{i′} are independent for
|i − i′| ≥ 2; so Var X_{β,g,c} ≤ Σ_i Var f_i + 2Σ_i |Cov(f_i, f_{i+1})| ≤ m/4 + m/2 < m. By Chebyshev's inequality
Pr(|X_{β,g,c} − X̄_{β,g,c}| > ηm) < 1/(η²m). There are at most 3·C(q + 3, 3)·b triples (β, g, c); the probabilities add up to
less than 1. ∎

**Lemma 7.5 (the solution lies inside the chamber).** Assume IC(b); strings as in Lemma 7.3; put **η := ρ/(24bι)**
(ι of Lemma 5.4; for prime p one may put η := 0); lifts with (Lift_η); and **m ≥ 24ιp²/ρ**. Let Π : ℝ^b → ℝ^p drop the
last coordinate and 𝔅 := Π·[β_1 ⋯ β_p] (a p × p matrix). Then

(a) 𝔅 is invertible and |𝔅⁻¹r|_∞ ≤ (ι/m)·‖r‖₁ for all r ∈ ℝ^p;
(b) there is exactly one t* ∈ ℝ^q with t*_q = z and F(t*) = (5(m + 1)/b)·**1**, and t* ∈ 𝒦_{ρ/2}.

*Proof.* G := F − F^{id} is affine on ℝ^q and ‖G(t)‖₁ ≤ c₂ := 3p² + 3bηm on 𝒦_ρ (Lemma 7.3). Write
G(t) = G(t⁰) + Σ_j (t_j − t_j⁰)γ_j. For |τ|_∞ ≤ ρ, ‖Σ_j τ_j γ_j‖₁ = ‖G(t⁰ + τ) − G(t⁰)‖₁ ≤ 2c₂; by homogeneity
‖Σ_j τ_j γ_j‖₁ ≤ (2c₂/ρ)|τ|_∞ for all τ. Since β_j = 2m·∂S/∂t_j + γ_j, 𝔅 = 2mJ + Πγ′ with γ′ := [γ_1 ⋯ γ_p], and by Lemma 5.4 (c)
|J⁻¹Πγ′τ′|_∞ ≤ ι·(2c₂/ρ)·|τ′|_∞. Now 2ιc₂/ρ = 6ιp²/ρ + 6ιbηm/ρ ≤ m/4 + m/4. So 𝔅 = 2mJ(I + 𝔈) with ‖𝔈‖_{∞→∞} ≤ 1/4,
𝔅 is invertible, and |𝔅⁻¹r|_∞ ≤ (4/3)(2m)⁻¹ι‖r‖₁. (b) ΠF(t⁰ + (τ′, 0)) = ΠF(t⁰) + 𝔅τ′ and F(t⁰) = (5m/b)**1** + G(t⁰)
(Lemma 5.4 (b)); so the first p coordinates of the equation are 𝔅τ′ = Π((5/b)**1** − G(t⁰)), with a unique solution,
|τ′|_∞ ≤ (ι/m)(5 + 3p² + 3bηm) ≤ 4ιp²/m + 3bηι ≤ ρ/6 + ρ/8 < ρ/2. The last coordinate of the equation follows from
the first p, because Σ_c F_c(t) = 5(m + 1) (Lemma 7.2). ∎

**Lemma 7.6 (bounded error after rounding).** In the situation of Lemma 7.5 put

  **B_* := (P/2)·max_c Σ_{j=1}^{p} |β_{j,c}|**   (it depends only on the macro data).

Fix a high part (Definition 6.1) with its E and Θ, and put e₁ := 2‖E‖₁ + P‖β_q‖₁,
V₀ := max(8ιe₁/(mρ), 4P/ρ, 2Θ/ε₀). Let V ≥ V₀ be a multiple of P such that k := (5(m + 1)V + Σ_c E_c)/b is an integer, and
x_q := P⌊zV/P⌋. Then there are multiples x_1, …, x_p of P with (V, x) ∈ 𝒬_Θ and

  N(n) = k·**1** + Σ_{j=1}^{p} θ_j β_j with |θ_j| ≤ P/2;   in particular |N_c(n) − k| ≤ B_* for all c.

*Proof.* Look for real numbers x_j^ℝ = V(t*_j + τ_j), 1 ≤ j ≤ p, with V·α + Σ_{j≤p} x_j^ℝ β_j + x_q β_q + E = k·**1**. Using
V·F(t*) = (5(m + 1)V/b)**1** this reads V Σ_{j≤p} τ_j β_j = ((Σ_c E_c)/b)**1** − E − (x_q − zV)β_q. Its first p coordinates are
V𝔅τ = Π(…), solvable with |τ|_∞ ≤ (ι/m)·e₁/V ≤ ρ/8 (Lemma 7.5 (a); |x_q − zV| ≤ P); the last coordinate then holds too,
because both sides of the full equation have coordinate sum kb (Lemma 7.2). Let x_j be a multiple of P nearest to
x_j^ℝ and θ_j := x_j − x_j^ℝ. Then |x_j/V − t_j⁰| ≤ ρ/2 + ρ/8 + P/(2V) ≤ ρ for j ≤ p, |x_q/V − z| ≤ P/V ≤ ρ, and ε₀V ≥ 2Θ: (V, x) ∈ 𝒬_Θ.
By Lemma 7.2, N(n) = V·α + Σ_{j≤q} x_j β_j + E = k·**1** + Σ_{j≤p} θ_j β_j. ∎

---

## 8. Lengths and residue

**Lemma 8.1 (leading coefficients).** Let b ≥ 20. For every j ≥ 3 and λ ∈ {2, 3, 4, 5} there is a multiple A_{λ,j} of d²
with b^j ≤ A_{λ,j} < b^{j+1} and ℓ(A_{λ,j}²) + ℓ(A_{λ,j}³) = 5j + λ.

*Proof.* For b^j ≤ A < b^{j+1}: ℓ(A²) = 2j + 1 + [A ≥ b^{j+1/2}] and ℓ(A³) = 3j + 1 + [A ≥ b^{j+1/3}] + [A ≥ b^{j+2/3}]. So
ℓ(A²) + ℓ(A³) = 5j + λ on I_λ, where I_2 := [b^j, b^{j+1/3}), I_3 := [b^{j+1/3}, b^{j+1/2}), I_4 := [b^{j+1/2}, b^{j+2/3}), I_5 := [b^{j+2/3}, b^{j+1}).
Each I_λ has length ≥ b^j(b^{1/6} − 1) ≥ 0.64·b³ > 4b² > d², so it contains a multiple of d². ∎

**Lemma 8.2.** For the root of Definitions 3.0, 4.2, 6.1 with (V, x) Θ-separated:
ℓ(n²) + ℓ(n³) = 5(m + 1)V + 5T + ℓ(A_top²) + ℓ(A_top³), and n ≡ Σ_i (C_i + Σ_j D_{ij}) + H_c (mod p).

*Proof.* Lemma 6.5 (d). b ≡ 1 (mod p); R = (B − 1)(1 + B^m)/d ≡ 0 (mod d²) because d³ | B − 1; H⁺ ≡ 0 (mod d²); p | d. ∎

---

## 9. Proof of Theorem C (order of the choices)

Let b ≥ 20 satisfy IC(b). All of the following depends on b only.

1. p, d, P (2.0); q = p + 1; t⁰, z, ε₀, ρ (5.1); u (2.6); the marginals A^{(l)} (5.2); ι (5.4); η := ρ/(24bι).
2. M₀ := the least integer with m := 2(p − 1)M₀ ≥ max(24ιp²/ρ, 3b·C(q + 3, 3)/η² + 1, 8).
   (The second term is the composite-case threshold of Lemma 7.4. It is imposed here for every b, including b − 1
   prime, where it is not needed: there L = 0 satisfies (Lift_0), hence (Lift_η), and Lemma 7.5 allows η := 0, so
   m ≥ max(24ιp²/ρ, 8) would suffice. Taking the larger m is harmless, since every lemma used asks only for m at least
   a threshold.)
3. Strings a^{(0)}, …, a^{(q)} by Lemma 4.1 for the marginals A^{(0)}, …, A^{(q)}.
4. For every residue r ∈ {0, …, p − 1}: H_c^{(r)} := [r − Σ_i (C_i + Σ_j D_{ij})]_p (computed with L = 0; the lifts change
   Σ_i C_i by a multiple of p); lifts L^{(r)} with (Lift_η) for the macro data with H_c = H_c^{(r)} (Lemma 7.4). This is
   the macro data 𝔪_r. It determines α, β_j, F, t*, B_*^{(r)} (Lemmas 7.2, 7.5, 7.6). **B_* := max_r B_*^{(r)}.**
5. **J := (p + 1)(p + 2)·B_*** (rounded up), n_s := 2pJ switches: for each type c ∈ {1, …, p}, 2J switches; in the
   *reference setting* J of them are aligned (η_ν = 0) and J are separated (η_ν = P).
6. j_max := 2 + (m + 1)P; leading coefficients A_{λ,j}, λ ∈ {2, 3, 4, 5}, 3 ≤ j ≤ j_max (Lemma 8.1).
7. For every (r, λ, j): the high part of Definition 6.1 for the macro data 𝔪_r, A_top := A_{λ,j}, the n_s switches of
   step 5. Its parameters w, Z_ν, G, T =: T_r, Θ_r do not depend on (λ, j) or on the setting. Let E_{r,λ,j} be the vector
   of Lemma 7.2 for the reference setting and V₀(r, λ, j) the bound of Lemma 7.6.
8. V₀ := max V₀(r, λ, j), T_max := max_r T_r, and **K(b) := ⌈(5(m + 1)(V₀ + P) + 5T_max + 5j_max + 5)/b⌉**.

No step uses a later one: B_* is defined from the macro data alone (Lemma 7.2: α, β_j do not depend on the high
part), the number of switches from B_*, the exponents of the high part from the number of switches, and V₀ last.

*Proof of Theorem C.* Let k ≥ K(b) with `KFeasible b k`. By Lemma 0.1 (b), kb ≢ 1 (mod 5), and there is
r ∈ {0, …, p − 1} with r² + r³ ≡ k·b(b − 1)/2 (mod p). Let λ ∈ {2, 3, 4, 5} with λ ≡ kb (mod 5), W := (kb − λ)/5 − T_r ∈ ℤ, and
j ∈ {3, …, j_max} with j ≡ W (mod (m + 1)P) (the range has (m + 1)P consecutive integers). Put V := (W − j)/(m + 1): a
multiple of P, and V ≥ V₀ because kb ≥ 5(m + 1)V₀ + 5T_max + 5j_max + 5. Take the macro data 𝔪_r and the high part (r, λ, j)
in the reference setting. Σ_c E_c = 5T_r + ℓ(A_{λ,j}²) + ℓ(A_{λ,j}³) = 5T_r + 5j + λ (Lemmas 7.2, 8.1), so
(5(m + 1)V + Σ_c E_c)/b = (5(W − j) + 5T_r + 5j + λ)/b = k. Lemma 7.6 gives offsets x with (V, x) ∈ 𝒬_{Θ_r} and a root n with

  v := k·**1** − N(n),  max_c |v_c| ≤ B_*.

Σ_c v_c = kb − ℓ(n²) − ℓ(n³) = 0 (Lemma 8.2). n ≡ r (mod p) by Lemma 8.2 and the choice of H_c^{(r)}, so by Lemma 0.1 (c)
Σ_c c·v_c ≡ k·b(b − 1)/2 − (n² + n³) ≡ k·b(b − 1)/2 − (r² + r³) ≡ 0 (mod p). Hence v ∈ Λ, and by Lemma 2.7,
v = Σ_{c=1}^{p} a_c d_c with integers |a_c| ≤ (p + 1)(p + 2)B_* ≤ J. Change the setting: for every c with a_c > 0 make a_c of the
J separated switches of type c aligned; for every c with a_c < 0 make |a_c| of the J aligned switches of type c
separated. Let n′ be the root with the new setting (same V, x, macro data, A_top). (V, x) is Θ_r-separated and
the parameters w, Z_ν, G, T_r, Θ_r of Definition 6.1 do not depend on the setting, so Lemma 6.6 applies: ℓ(n′²) = ℓ(n²), ℓ(n′³) = ℓ(n³), and

  N(n′) = N(n) + Σ_c a_c d_c = N(n) + v = k·**1**.

So n′ is k-nice. ∎

*Proof of Theorems A and B.* Theorem C and Proposition IC; `conj5` is Theorem A with b₀ := 216, K := K(b). ∎

---

## 10. What is established, and what is not

**Proved in this text (by me, unchecked by anyone else):** Lemmas 0.1–8.2, Proposition IC, Theorems A, B, C. I know
of no gap. The argument is long and was written in one sitting; a referee should treat every lemma as unverified
until read. The steps I consider most exposed, in this order:

1. **Lemma 7.5 with Lemmas 7.2–7.3** (the system is solved inside the chamber where the affine formula holds).
   The proof avoids every chamber change by taking the tiny generic box 𝒦_ρ (ρ = σ·4^{−(q+2)}/12) and m ≥ 24ιp²/ρ.
   What must be right: (7.1) with slopes that do not depend on the high part; the bound of Lemma 7.3 uniform on
   𝒦_ρ; the count of exceptional columns.
2. **Lemma 6.6 with Lemmas 6.3, 6.5** (isolation and additivity of the switches): that every moving site belongs
   to a run of integer sites of one sign whose lowest site is fixed (Corollary 1.4), and that the top cluster of
   the cube is entirely positive with upper fraction 0.
3. **Lemma 3.6** (signs; it decides 0 against p for the residue 0) and the definition of the bulk (column 2m − 1
   is *not* bulk for the square: it has no site at 2x_1).
4. **Lemmas 2.4, 3.8, 7.4** (cosets, lifts, the second-moment choice): needed only when b − 1 is not prime.
5. **Proposition IC** for b ≥ 216 by hand (margin 0.02/(p − 1) at p = 215); `check.py` T8 confirms IC(b) exactly
   for every b in [71, 400].

**Tested exactly (`check.py`, 13/13 pass, about 160 s; tests are not proof steps):** the count formula against the
real digits of random rational site expansions (T3) and of structured roots with up to 1.07·10⁶ digits in bases 8,
6, 10, 7, 12, 9, including d = 2p (T4, T5); the bulk fractions, the sign rule and the lift formula on those roots
(T4); exact affineness in the offsets on real integers (T5); every setting of up to three switches with the
parameters of Definition 6.1, by the count formula, in bases 8, 10, 7, 12 (T6a); one switch on a real root with
6.2·10⁶ octal digits (cube 1.86·10⁷ digits) (T6b); a scaled-down end-to-end prediction
N(x + 5P, aligned) = N(x) + 5Δ + d_c on real integers (T7); the limiting map F of Lemma 7.2 against the ideal map in
base 8 with strings from Lemma 4.1: ‖F − F^{id}‖₁ = 12.6, 20.7, 22.4 for m = 60, 120, 240 (total mass 305, 605, 1205;
the bound proved in Lemma 7.3 is 158 there), and F identical for two different high parts (T12); the arithmetic
lemmas, the lattice, the design and IC, the strings, the lengths (T1, T2, T8, T9, T10).

**Not done:** (i) no k-nice number has been produced by the construction — the sizes forbid it (below); T7 is an
analogue in base 8, where IC fails; (ii) no independent reading; (iii) no formalisation; (iv) the tests never
exercise Lemmas 7.4–7.6 and the assembly at their real scale (m ≥ 24ιp²/ρ), only their ingredients; (v) for
composite b − 1 the comparison of Lemma 7.3 was not tested in aggregate, only its ingredients (T1, T4).

**Thresholds.** b₀ = 216 (by hand); every b ≥ 71 if the exact computation of T8 for 71 ≤ b ≤ 215 is accepted;
b − 1 prime ≥ 19. K(b) is finite and determined by the steps of §9 but astronomically large and not evaluated:
ρ⁻¹ ≈ 100p·4^{p+3}; m ≥ 24ιp²/ρ ≈ 3·10⁵·p⁴·4^{p+3} (§9 step 2 as written also imposes m > 3b·C(p + 4, 3)/η²
≈ 2·10¹⁴·p¹⁰·16^p with ι ≈ 120p; the exact value at b = 26 is 7.4·10⁵⁷); B_* ≤ 4P·p·m (by the proof of Lemma 7.5,
‖β_j‖₁ ≤ 2m·3 + 2c₂/ρ ≤ 6m + m/(2ι) ≤ 7m); n_s = 2p(p + 1)(p + 2)B_*; T = G·16^{3n_s+1}; and K(b) > T. These
estimates are rough and are not used by any step of the proof. So log K(b) is exponential in b. Nothing was
optimised; the liaison's exact tests suggest that m of order 10⁶ suffices at b = 32 if chamber changes are
treated, which this proof deliberately does not do.

**Departures from the outside model's lead.** (1) The periodic-gap rule is replaced by an exact count formula with
explicit windows (Lemma 1.2), from which affineness (1.3) and the invariance of same-sign runs (1.4) are
corollaries. (2) No common-sum condition on the states is needed (Lemma 4.3). (3) The square's bulk excludes
column 2m − 1. (4) Explicit generic offsets for every p (the choice σ = t_1/(N₁ + 1/4) and a base-4 perturbation).
(5) Isolation is proved through runs and an explicit code (radix 16 for the centres, radix 4 for the guards)
instead of a genericity argument; the macro separation needed is Θ = 3T + 2w. (6) The composite case uses the
cosets 𝒦_{k′}(δ); for b − 1 prime no lift is needed. (7) IC: p ≥ 19 prime (found by the liaison), b ≥ 216 by hand.
(8) The residue is taken from the feasibility witness, so Theorem F's closed form is not needed. (9) The length
classes are reached by the length j of the leading coefficient, with T fixed.

**What a Lean formalisation would need.** §1 (a finite list of rational sites; `Nat.digits` of Σ A_e b^e) is the
core and is self-contained; §2 is finite arithmetic; §§3–4 are polynomial identities in ℚ[b^{±}] with bookkeeping
of supports; §5 is linear algebra over ℚ with explicit inverses; Lemma 7.4 needs a finite second-moment argument
(or, for b − 1 prime, nothing); §6 is the largest piece of bookkeeping (patterns, codes, order). The statement
`conj5` itself needs only Theorem A and Lemma 0.1.

---

## Status

1. Written 2026-12-12 by one author, alone.
2. Read by three independent AI referees, with no error found: a cold line-by-line reading (`CHECK-A.md`); a construction on real integers, stage by stage (`CHECK-B.md`); the central step, §7 and §9, at the proof's real parameters in exact arithmetic (`CHECK-C.md`).
3. Repairs applied after the checks (the old text is in `PROOF-v1.md`): positivity of n proved in Lemma 6.5 (S3), with Definition 3.0 pointing to it; the consecutiveness of a group proved in Lemma 6.6, first case; K₀ defined in Definition 4.2; wording corrected in Definition 6.1, Lemma 6.5 (S4) and §9 (end of the proof of Theorem C); a note on the prime-case threshold in §9 step 2; the size estimates in §10 corrected; a pointer to this section at the top. No statement of a theorem or lemma changed.
4. Not formalised, and not read by a human.
5. No explicit k-nice number is produced: the sizes forbid it (§10).
