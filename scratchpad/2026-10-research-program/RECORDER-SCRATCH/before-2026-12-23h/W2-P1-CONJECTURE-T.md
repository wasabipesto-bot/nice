# P1T: Conjecture T (wave 2)

Refereed once on 2026-12-23 (`W2/REFEREE-P1T.md`, scripts `W2/p1t-ref/`); the referee's five wording repairs applied
at 17:11:44 UTC (`date -u`). The referee recomputed independently, with his own programs, every T_k of the 598 bases, the
class tallies of the sixteen bases 2q and of 50, 98, and every translation claim of §4 on every node at seven bases, and
found full agreement. He did NOT check: the step from nice numbers to the tree, family-wise goodness for q ≥ 43, or
this report's programs' code (his numbers were compared with their outputs).

*One agent of this program, working alone. 2026-12-23; the first `date -u` of this work reads
16:35:54 UTC (at the first M4 launch). Folder `W2/p1t/`; M4 directory `~/claude/w2-p1t/`.*

## 0. Result in brief

1. **Proved here (§3, §4, §4a):** for every base b = 2q and every base b = 2q², q ≥ 5 prime, Conjecture T holds at the
   levels i = 1, 2 and 4: T_2 ≤ (b − 2)T_1, T_3 ≤ (b − 4)T_2, T_5 ≤ (b − 8)T_4 (level 1 for 2q²: written proof for q ≥ 29,
   for 5 ≤ q ≤ 23 the same proof with the referee's exact count of N, §4a). In particular T_k(b) ≤ T_1·∏_{1≤i<k}(b − 2i) for k ≤ 3. These are the first composite non-prime-power bases in the record with any level of Conjecture T proved.
   **What stands (the referee's words):** levels 1, 2 and 4 for b = 2q and 2q², q ≥ 5 prime, hence
   T₃(b) ≤ T₁(b)(b − 2)(b − 4) there; level 3 and every level ≥ 5 open there; no level proved for any other composite
   base that is not a prime power. (Level 1 for 2q²: see Theorem A′ in §4a, now for every q ≥ 5.)
2. **Proved here (§5, Theorem C):** for b = 2q and b = 2q², q ≥ 5, at every level i, Conjecture T at level i follows from one
   inequality on a *residual* set (a sufficient condition, one direction only: level i can hold with R_i not good) of nodes R_i (the even nodes with 2-adic valuation m ≥ (i − 1)/2 when i is odd, with
   m = i/2 − 1 when i ≥ 6 is even); every other node class satisfies the class-wise inequality. The first open level
   for b = 2q is i = 3, where R_3 is the whole even class.
3. **Proved here (§5, Proposition D):** on R_i the parity classes (Π₂, Π₃) of the new square and cube digits, hence
   |S| and |K|, are functions of the letters: no letter-preserving map flips a parity, and the averaging of §4 gives
   nothing on R_i. That a proof must compare nodes with different letters (or use more than |S| and |K|) is my
   judgement [J]. For b = 2q at level 3 a node loses fewer than 6 children only if both new digits are odd and at
   most one of its six letters is odd (Corollary 7), and level 3 follows from goodness of the families of siblings with at most one odd
   letter (Proposition 9, with Lemma 8: the next parities are read off the new letters mod 4); the crude per-member
   bounds do not close it (verified counter-instances at b = 58, 62), the families themselves are good for 22 ≤ b ≤ 82.
4. **Verified by computation (§6):** Conjecture T at i = 1, 2, 3 for every 3 ≤ b ≤ 200 and at i = 1, 2 for every
   201 ≤ b ≤ 600 (exact integer counts); the residual inequality of Theorem C for b = 2q, 5 ≤ q ≤ 61, at the depths of
   §6. **Never refuted.** Margins b(1 − ratio) at the residual sets are 2i + 1 to within 0.2 at every b ≥ 34 counted.
5. **Not reached:** Conjecture T for any composite base with an odd prime zero divisor class (b = 15, 21, 30, …: depth-1
   nodes at which at least one of the coefficients 2r₀, 3r₀² shares an odd prime with b — an obstruction to this
   method, not to Conjecture T; every composite non-prime-power base other than 2q, 2q²
   (q ≥ 5) has such nodes, §7), and level 3 for b = 2q, 2q². The exact open sub-statements are in §7.

## 1. The exact statement

From the record, quoted. `W2/P1-COMPOSITE.md` §1 (quoting `AGENDA/CHECK-B.md` §1.1): "for b ≥ 2 and k ≥ 1, a residue
r mod bᵏ; 'the low k digits of r²' are the base-b digits at positions 0..k − 1 of r² mod bᵏ, zero-padded, likewise r³;
**T_k(b) = #{r mod bᵏ : these 2k digits are pairwise distinct}**." Its §3: "**Conjecture T.** For every b ≥ 3 and every
i ≥ 1 with 2i < b: T_{i+1}(b) ≤ (b − 2i)·T_i(b). Consequently, for 1 ≤ k ≤ ⌊b/2⌋, T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) =
(b − s_b)·∏_{1≤i<k}(b − 2i)", with (its §2, Proposition 2, proved and refereed) T_1(b) = b − s_b,
s_b = ∏_{p^a∥b}(p^⌊a/2⌋ + 1). The "exact product bound" of item P1 (`PUBLIC/OPEN.md`, `AGENDA/CHECK-B.md` §3) is
T_k(b) ≤ (b − 2)·∏_{1≤i<k}(b − 2i); Conjecture T implies it with the smaller first factor T_1(b).

Terms used below. A *node at depth i* is a residue r mod bⁱ with T_i's property (the 2i digits distinct); its *letters*
U(r) are those 2i digits (as a set; "the same letters" below means the same digits position by position, i.e.
r′² ≡ r², r′³ ≡ r³ mod bⁱ); r₀ = r mod b. Its *children* are the nodes r + t·bⁱ (t mod b) at depth i + 1; ch(r) is their
number and **L(r) = b − ch(r)** its *loss*. Since T_{i+1} = Σ_r ch(r) over the nodes at depth i, **Conjecture T at level
i is equivalent to Σ_r L(r) ≥ 2i·T_i**. A set X of depth-i nodes is called **good** if Σ_{r∈X} L(r) ≥ 2i·|X|; if the
depth-i nodes are a disjoint union of good sets, Conjecture T holds at level i.

The children's new digits (CHECK-B §1.2 (a); `P1-COMPOSITE.md` §4): for any integer representative R of r, with
c = ⌊R²/bⁱ⌋ mod b and c′ = ⌊R³/bⁱ⌋ mod b,
  d₂(t) = (c + 2R·t) mod b,  d₃(t) = (c′ + 3R²·t) mod b,
and the low i digits of (R + tbⁱ)², (R + tbⁱ)³ are those of R², R³ (expand; 2i ≥ i + 1 for i ≥ 1). 2R ≡ 2r₀ and
3R² ≡ 3r₀² (mod b). A child t survives iff d₂(t) ∉ U, d₃(t) ∉ U and d₂(t) ≠ d₃(t).

Nearest earlier items: TB.1 (`AGENDA/CHECK-B.md`: the per-node step for primes), TB.2 (`contrib/lumen/tail-tree/`:
grouping by valuation; prime powers), TB.3 (`W2/P1-COMPOSITE.md`: Proposition 2, Lemma 3 (TB.2's grouping step
re-proved), the zero-divisor obstacle of §4, and the pointer to b = 2q in §6). Nothing below redoes them; TB.3's Lemma 3
is used as proved (refereed, `W2/REFEREE-P1C.md` D3).

## 2. The base b = 2q: two lemmas

Throughout §2–§5, b = 2q with q ≥ 5 prime.

**Lemma 1 (proved here).** r₀ mod b is a node at depth 1 iff r₀ mod q ∉ {0, 1}. Hence every node at every depth has
r₀ either odd and prime to q (a *unit node*) or r₀ = 2s even with q ∤ s (an *even node*).

*Proof.* TB.3 Proposition 2's first line: r₀ dies iff b | r₀²(r₀ − 1); 2 always divides r₀²(r₀ − 1), and q divides it iff
r₀ ≡ 0 or 1 (mod q). r₀ is fixed along a branch. ∎

**Lemma 2 (unit nodes; proved here).** For a unit node r at any depth i ≥ 1, L(r) ≥ 2i.

*Proof.* gcd(3r₀², 2q) = 1 (r₀ odd, q ∤ r₀, q ≠ 3), so t ↦ d₃(t) is a bijection of ℤ/b; each of the 2i distinct letters is
hit by exactly one t, and that child dies. ∎

**Lemma 3′ (even nodes: the τ-reduction; proved here).** Let r be an even node at depth i ≥ 1, r₀ = 2s, q ∤ s. Let
Π₂(r) ∈ {0, 1} be the parity of c and Π₃(r) that of c′ (b is even, so parity is defined mod b), and E₀, E₁ the sets of
even and odd residues mod b (q elements each).
(a) d₂(t) and d₃(t) depend only on τ = t mod q, and τ ↦ d₂(τ) is a bijection ℤ/q → E_{Π₂}, τ ↦ d₃(τ) a bijection
ℤ/q → E_{Π₃}. Π₂, Π₃ do not depend on the representative R.
(b) With S = {τ : d₂(τ) ∈ U}, K = {τ : d₃(τ) ∈ U}, C = {τ : d₂(τ) = d₃(τ)}: **L(r) = 2·|S ∪ K ∪ C|**, |S| = |U ∩ E_{Π₂}|,
|K| = |U ∩ E_{Π₃}|.
(c) If Π₂ = Π₃, then C = {τ : 2s(1 − 3s)τ ≡ (c′ − c)/2 (mod q)}: one element if 3s ≢ 1 (mod q); if 3s ≡ 1 ("the
special node"), C = ∅ or C = ℤ/q.

*Proof.* (a) 2R ≡ 4s and 3R² ≡ 12s² (mod b); 4s·q = 2s·b and 12s²·q = 6s²·b vanish mod b, so only τ matters. d₂ = c + 2y
with y = 2sτ mod q; y ↦ c + 2y is well defined mod 2q and injective from ℤ/q onto E_{parity of c}, and 2s is invertible
mod q. Likewise d₃ = c′ + 2(6s²τ) with 6s² invertible mod q (q ≥ 5). Changing R to R + zbⁱ changes c by 2Rz and c′ by
3R²z mod b, both even (R even): the parities do not change. (b) child t dies iff τ ∈ S ∪ K ∪ C, and each τ is the
residue of exactly two t. (c) d₂ − d₃ = (c − c′) + 4s(1 − 3s)τ mod 2q; c − c′ is even, so the congruence divides by 2
to one mod q; 2s(1 − 3s) is invertible mod q iff 3s ≢ 1. ∎

**Corollary 4.** If Π₂(r) ≠ Π₃(r) then L(r) ≥ 2·max(|U ∩ E₀|, |U ∩ E₁|) ≥ 2i. (|S ∪ K| ≥ max(|S|, |K|), and the two
intersections have 2i elements together.)

## 3. Level 1 (proved here)

**Theorem A.** For b = 2q, q ≥ 5 prime: T_2(b) ≤ (b − 2)·T_1(b) (T_1 = b − 4).

*Proof.* Show Σ_{r₀} L(r₀) ≥ 2T_1. Unit nodes: L ≥ 2 (Lemma 2). Even node r₀ = 2s: its letters x = r₀² mod b and
y = r₀³ mod b are both even (b even), and distinct. Here R = r₀, c = ⌊r₀²/b⌋, c′ = ⌊r₀³/b⌋ mod b.
- Π₂ = 0: S has |U ∩ E₀| = 2 elements, L ≥ 4. Likewise Π₃ = 0: L ≥ 4.
- Π₂ = Π₃ = 1: S = K = ∅ and, by Lemma 3′ (c), |C| = 1 and L = 2 unless 3s ≡ 1 (mod q).
So L ≥ 2 at every node except possibly the special even node r₀* (r₀* even, r₀* ≡ 2·3⁻¹ mod q; one residue mod 2q by
CRT, a node since 2·3⁻¹ ≢ 0, 1 mod q for q ≥ 5), where L ≥ 0. The even node r₀ = 2 (a node: 2 mod q ∉ {0, 1}) has
c = ⌊4/b⌋ = 0, Π₂ = 0, hence L ≥ 4, and it is not special (3·1 ≡ 1 mod q would need q | 2). So
Σ L ≥ 2(T_1 − 2) + 0 + 4 = 2T_1. ∎

(b = 6, the case q = 3: T_1, T_2, T_3 = 2, 4, 1, **verified by computation** (`m4out/tk_3_200_K4.txt`, and TB.3's table);
T_2 = 4 ≤ 4·2 and T_3 = 1 ≤ 2·4. b = 4 is a prime power, TB.2.)

## 4. Levels 2 and 4: a parity-flipping translation (proved here)

**Lemma 5 (translation).** Let i ≥ 2, r an even node at depth i with representative R, and h an integer with b | h and
q^i | h. Put R′ = R + h, r′ = R′ mod bⁱ. If v₂(h(2R + h)) ≥ i and v₂(h(3R² + 3Rh + h²)) ≥ i, then r′ is an even node
with r′₀ = r₀ and the same letters as r, and
  Π₂(r′) ≠ Π₂(r) ⇔ v₂(h(2R + h)) = i,   Π₃(r′) ≠ Π₃(r) ⇔ v₂(h(3R² + 3Rh + h²)) = i.

*Proof.* R′² − R² = h(2R + h) and R′³ − R³ = h(3R² + 3Rh + h²); both have q-adic valuation ≥ i (q^i | h) and 2-adic
valuation ≥ i by hypothesis, so both are ≡ 0 mod 2ⁱqⁱ = bⁱ: the low i digits agree, so r′ is a node with the same
letters, and r′₀ = r₀ as b | h. Write R′² = R² + bⁱX, X = h(2R + h)/(2ⁱqⁱ) ∈ ℤ. Then ⌊R′²/bⁱ⌋ = ⌊R²/bⁱ⌋ + X, so
c(R′) ≡ c(R) + X (mod b), and the parity changes iff X is odd iff v₂(h(2R + h)) = i (q is odd). The same for the cube.
Π does not depend on the representative (Lemma 3′ (a)). ∎

**Theorem B.** Let b = 2q, q ≥ 5 prime.
(i) For every even i ≥ 2 with 2i < b, the set Y_i of even nodes at depth i with r ≡ 0 (mod 2^{i/2}) is good.
(ii) For i = 4 < b/2, the set Z_4 of nodes at depth 4 with r ≡ 2 (mod 4) is good.
(iii) Hence **T_3(b) ≤ (b − 4)·T_2(b)**, and **T_5(b) ≤ (b − 8)·T_4(b)** (b ≥ 10).

*Proof.* (i) Take h = 2^{i/2}q^i (b | h since i/2 ≥ 1). For r ∈ Y_i every representative R has 2^{i/2} | R
(2^{i/2} | bⁱ), so v₂(2R) ≥ i/2 + 1 > v₂(h) = i/2, v₂(2R + h) = i/2 and v₂(h(2R + h)) = i; and each of 3R², 3Rh, h² has
v₂ ≥ i, so v₂(h(3R² + 3Rh + h²)) ≥ 3i/2 ≥ i. By Lemma 5, θ(r) := (r + h) mod bⁱ is a node with the same letters and the
opposite Π₂, and θ(r) ≡ 0 mod 2^{i/2}: θ maps Y_i into Y_i, and it is injective (a translation of ℤ/bⁱ), so it is a
bijection of Y_i. Put f(r) = |U(r) ∩ E_{Π₂(r)}|. Then f(θr) = |U(r) ∩ E_{1−Π₂(r)}| = 2i − f(r), and
Σ_{Y_i} f = Σ_{Y_i} f∘θ = Σ_{Y_i}(2i − f), so Σ_{Y_i} f = i·|Y_i|. By Lemma 3′ (b), L(r) ≥ 2|S| = 2f(r); so
Σ_{Y_i} L ≥ 2i·|Y_i|.
(ii) Take h = 4q⁴. For r ∈ Z_4 write R = 2a, a odd. 2R + h = 4(a + q⁴) with a + q⁴ even, so v₂(h(2R + h)) ≥ 2 + 3 = 5 > 4.
3R² + 3Rh + h² = 4(3a² + 6aq⁴ + 4q⁸), and 3a² + 6aq⁴ + 4q⁸ is odd, so v₂(h(3R² + 3Rh + h²)) = 2 + 2 = 4 = i. By Lemma 5,
θ(r) = (r + h) mod b⁴ has the same letters and the opposite Π₃, and θ(r) ≡ 2 mod 4: θ is a bijection of Z_4. The same
averaging with g(r) = |U(r) ∩ E_{Π₃(r)}| and L ≥ 2|K| = 2g gives Σ_{Z_4} L ≥ 8|Z_4|.
(iii) At depth 2 every even node has r ≡ r₀ ≡ 0 mod 2, so the nodes are the unit nodes (good by Lemma 2) and Y_2 (good by
(i)). At depth 4 the even nodes are Y_4 (r ≡ 0 mod 4) and Z_4 (r ≡ 2 mod 4). ∎

What averages to exactly 2i is the lower bound 2|S| = 2f (resp. 2|K| = 2g), not the loss L itself (Σ L exceeds it).
The two identities Σ_{Y_i} 2f = 2i|Y_i| and Σ_{Z_4} 2g = 8|Z_4| are also **verified by computation** (`mtree2`, the
columns Qdef and Q3def, which are exactly Σ(2f − 2i) and Σ(2g − 2i) per class; they sum to 0 over m ≥ i/2 at i = 2, 4 and
Q3def = 0 on m = 1 at i = 4, at b = 10, 14, 22, 26, 34, 38: `W2/p1t/m2_small.txt`).

## 4a. The bases b = 2p² (proved here)

Let p ≥ 5 be prime and b = 2Q, Q = p². Then r₀ mod b dies at depth 1 iff b | r₀²(r₀ − 1) iff p² | r₀²(r₀ − 1) iff
p | r₀ or r₀ ≡ 1 (mod p²) (TB.3 Proposition 2's computation), so **every node has p ∤ r₀**: it is a unit node or an
even node with p ∤ s. The proofs of Lemma 2, Lemma 3′ (a), (b), Corollary 4, Lemma 5 and Theorem B use about q only
that q is odd, prime to 6, that the node's r₀ (resp. s) is prime to q, and q^i | h; all hold with q replaced by Q
(2s and 6s² are invertible mod p² when p ∤ s, p ≥ 5). Theorem C's proof uses TB.3 Lemma 3 with v = (m, 0), whose
hypothesis at p reads 2i ≥ 1. Proposition D's first step (Q^i | h) goes through p-adically: p ∤ R, so one of R′ ∓ R is
prime to p and the other carries p^{2i}; R′ ≡ −R (mod p) is excluded as before. Hence **Theorem B, Theorem C and
Proposition D hold verbatim for b = 2p²** (levels 2 and 4 proved; the residual sets R_i as defined). Lemma 3′ (c),
Lemma 6, Corollary 7 and Proposition 9 are *not* claimed for 2p² (the collision coefficient 2s(1 − 3s) can be divisible
by p). The two averaging identities of Theorem B are also **verified by computation** at b = 50 (levels 2, 4) and b = 98
(level 2) (`W2/p1t/m2_2p2.txt`: Qdef sums to 0 over m ≥ i/2, Q3def = 0 on m = 1 at i = 4).

**Theorem A′.** For b = 2p², p ≥ 5 prime: T_2(b) ≤ (b − 2)·T_1(b). As it now stands: **proved for every p ≥ 29** by
the written proof below; **for 5 ≤ p ≤ 23** by the same proof, whose inequality Σ L ≥ 2T_1 − 2p + 2N holds for every
p ≥ 5, together with the referee's exact count of N (N = 8, 19, 52, 71, 127, 165, 245 for p = 5, …, 23, each ≥ p; N ≥ p
for every prime p ≤ 199; `W2/p1t-ref/a2check.py`, `a2check_out.txt`; credit: the referee, repair R2). Independently,
the seven bases b = 50, 98, 242, 338, 578, 722, 1058 are **verified by exact count** of T_1, T_2 (the TB.3 referee's
`W2/p1c-ref/t2_all.txt`: ratios 0.94024, 0.96824, 0.98697, 0.99061, 0.99477, 0.99584, 0.99712; this work's `tk` at
b ≤ 600; the referee's `rcount`, `W2/p1t-ref/level1_2p2.txt`).

*Proof for p ≥ 29.* As in Theorem A: unit nodes have L ≥ 2; an even node r₀ = 2s has two even letters; if Π₂ = 0 or
Π₃ = 0 then L ≥ 4; if Π₂ = Π₃ = 1 then L = 2|C| with C the solutions τ ∈ ℤ/p² of 2s(1 − 3s)τ ≡ (c′ − c)/2: |C| = 1 if
p ∤ 1 − 3s, so L = 2. The even nodes with p | 1 − 3s ("p-special": s ≡ 3⁻¹ mod p, s ∈ [1, p²), p of them, all nodes)
have L ≥ 0. So Σ L ≥ 2T_1 − 2p + 2N, where N is the number of non-p-special even nodes with Π₂ = 0 (each has L ≥ 4);
it suffices that N ≥ p. For r₀ = 2s < b, c = ⌊4s²/2p²⌋ = ⌊2s²/p²⌋, which equals 2m (even) for s ∈ [p√m, p√(m + ½)).
For m = 0, …, 5 these six intervals have total length p·Σ_{m=0}^{5}(√(m + ½) − √m) ≥ 1.4680·p (the terms are
0.70711, 0.22474, 0.16693, 0.13878, 0.12132, 0.10914) and lie in [0, 2.346p) ⊂ [0, p²); each contains at least its length
minus 1 integers. Remove s ∈ {0, p, 2p} (p | s; these are the multiples of p below 2.346p) and the at most 3 p-special
s below 2.346p; every other such s is a non-p-special even node (p ∤ s, and 2s ≡ 1 mod p² would need
s ≥ (p² + 1)/2 > 2.346p). So N ≥ 1.4680p − 6 − 3 − 3 ≥ p once 0.468p ≥ 12, i.e. p ≥ 26. (The threshold comes only from this crude lower bound for N; the exact N removes it, above.) ∎

## 5. Every level for b = 2q: a sufficient condition, and where it stops

For an even node at depth i let m(r) = min(v₂(r mod 2ⁱ), i) (well defined mod bⁱ), and X_{i,m} the even nodes with
m(r) = m (1 ≤ m ≤ i).

**Theorem C (proved here).** Let b = 2q, q ≥ 5 prime, 1 ≤ i < b/2. The following sets of depth-i nodes are good: the
unit nodes (Lemma 2); X_{i,m} for every 1 ≤ m ≤ (i − 3)/2; ∪_{m≥i/2} X_{i,m} when i is even (Theorem B (i)); X_{4,1}
(Theorem B (ii)). Consequently Conjecture T at level i for b = 2q follows from (one direction only; not an equivalence) goodness of the **residual set**
  R_i = ∪_{m ≥ (i−1)/2} X_{i,m} (i odd, i ≥ 3),   R_i = X_{i, i/2−1} (i even, i ≥ 6)
is good; for i ∈ {1, 2, 4} there is no residual set (Theorems A, B).

*Proof of the middle item.* TB.3's Lemma 3 (proved, refereed) with final depth k = i + 1 and class v = (v₂, v_q) =
(m, 0): its hypothesis a_p·i ≥ 2v_p + 1 + 2δ_p reads i ≥ 2m + 3 at p = 2 and i ≥ 1 at p = q; σ(v) = 0 (b even, v₂ ≥ 1), so
it gives #{n mod b^{i+1} : E_{i+1}, v(n) = v} ≤ (1 − 2i/b)·#{n mod b^{i+1} : E_i, v(n) = v}. For m < i the class
"v₂(n) = m, q ∤ n" depends only on n mod bⁱ, and the even nodes of depth i in it are exactly X_{i,m} (q ∤ r₀ for every
node). The right side is (1 − 2i/b)·b·|X_{i,m}|, the left side Σ_{X_{i,m}} ch: this is Σ ch ≤ (b − 2i)|X_{i,m}|. The
classes that remain after the four items are exactly R_i (i odd: m ≥ (i − 1)/2; i even: m = i/2 − 1, which is ≥ 1 only for
i ≥ 4, and i = 4 is item four). ∎

**Proposition D (locking; proved here).** Let b = 2q, q ≥ 5, i ≥ 3, and r, r′ ∈ R_i with the same letters. Then
Π₂(r′) = Π₂(r) and Π₃(r′) = Π₃(r).

*Proof.* Let R, R′ be representatives, h = R′ − R. First q^i | h: q^i divides (R′ − R)(R′ + R) and
(R′ − R)(R′² + R′R + R²); if q ∤ R′ − R then q^i | R′ + R, so R′ ≡ −R mod q and R′² + R′R + R² ≡ R² mod q, which q^i
must divide, forcing q | R: impossible (Lemma 1). Then q | R′ − R, so R′ + R ≡ 2R is prime to q and q^i | R′ − R. Also
2 | h, so b | h and Lemma 5 applies: a parity changes iff v₂(R′² − R²) = i (resp. v₂(R′³ − R³) = i). Let m, m′ be the
classes.
- m ≠ m′, μ = min(m, m′) < i: v₂(R′ ± R) = μ, so v₂(R′² − R²) = 2μ, which must be ≥ i; and v₂(R′² + R′R + R²) = 2μ (one
  term has valuation 2μ, the others more), so v₂(R′³ − R³) = 3μ. In R_i with i odd 2μ ≠ i, hence 2μ ≥ i + 1 and
  3μ > i; with i even m = m′ (R_i is one class). Neither parity changes.
- m = m′ < i: R = 2^m a, R′ = 2^m a′, a ≠ a′ odd. One of a′ ± a is 2 mod 4, so v₂(R′² − R²) ≥ 2m + 3; and
  a′² + a′a + a² is odd, so v₂(R′³ − R³) = 3m + v₂(a′ − a) ≥ 3m + 1. On R_i: i odd, m ≥ (i − 1)/2 gives 2m + 3 ≥ i + 2 and
  3m + 1 ≥ (3i − 1)/2 ≥ i + 1 (i ≥ 3); i even ≥ 6, m = i/2 − 1 gives 2m + 3 = i + 1 and 3m + 1 = 3i/2 − 2 ≥ i + 1.
- m = m′ = i (2ⁱ | R, R′): both valuations are ≥ 2i > i. ∎

Moreover every node with the same letters as a node r ∈ R_i lies in R_i: unit nodes have odd digit-0 letters (r₀²
mod b is odd), even ones even; and an even r′ in another class m′ would give, by the first case, v₂(R′² − R²) =
2·min(m, m′) ≤ i − 1 (i odd: m′ ≤ (i − 3)/2; i even: min(m, m′) ≤ i/2 − 1), so different letters. So on R_i
the parities (Π₂, Π₃), hence the sizes |S| = |U ∩ E_{Π₂}| and |K| = |U ∩ E_{Π₃}|, are functions of the letters; no
letter-preserving map flips a parity, and Theorem B's averaging gives nothing on R_i (proved). **My judgement [J]:** a
proof that R_i is good must either compare nodes with different letters or use more than |S| and |K| (the overlap
S ∩ K and the collision set C, which are not functions of the letters). (The bound 3m + 1 is attained at i = 4, m = 1, which is why Z_4
could be flipped.) TB.3 §4 judged that "no per-node argument" supplies
the slack; Proposition D is the exact form of that judgement for b = 2q, at the level of letters rather than nodes.

**Lemma 6 (proved here).** Let r be an even node with Π₂ = Π₃ = Π and u = |U ∩ E_Π|. Then L(r) ≥ 2u, and if u = 2 then
L(r) ≥ 6.

*Proof.* L = 2|S ∪ K ∪ C| ≥ 2|S| = 2u. Let u = 2. If S ≠ K, |S ∪ K| ≥ 3. Let S = K. Non-special node: C = {τ_c}. If
τ_c ∉ S, |S ∪ K ∪ C| = 3. If τ_c ∈ S, let τ′ be the other element of S: d₂(τ′) and d₃(τ′) lie in U ∩ E_Π = {d₂(τ_c), d₂(τ′)};
d₃(τ′) ≠ d₃(τ_c) = d₂(τ_c) (injectivity), so d₃(τ′) = d₂(τ′), τ′ ∈ C = {τ_c}: a contradiction. Special node: if C = ℤ/q,
L = b ≥ 10. Otherwise C = ∅ and d₃(τ) = d₂(τ) + w with w = c′ − c even and ≢ 0 mod b; S = K would make the 2-set U ∩ E_Π
invariant under x ↦ x + w, a permutation of E_Π all of whose orbits have q > 2 elements: impossible. ∎

**Corollary 7 (level 3; proved here).** For b = 2q, q ≥ 5, a node at depth 3 has L < 6 only if it is even, Π₂ = Π₃ = 1,
and at most one of its six letters is odd.

*Proof.* Unit nodes: Lemma 2. Even nodes: if Π₂ ≠ Π₃, Corollary 4. The digit-0 letters R² mod b and R³ mod b are even
and distinct, so |U ∩ E₀| ≥ 2: if Π₂ = Π₃ = 0, Lemma 6 gives L ≥ 6. If Π₂ = Π₃ = 1 and |U ∩ E₁| ≥ 2, Lemma 6 again. ∎

**Lemma 8 (the next parities from the new letters; proved here).** Let i ≥ 2, p an even node at depth i with
representative P, C = ⌊P²/bⁱ⌋, C′ = ⌊P³/bⁱ⌋, and r = P + t·bⁱ a child with new letters s = d₂(t), k = d₃(t) (as integers
in [0, b)). Then Π₂(r) = [s ≢ C (mod 4)] and Π₃(r) = [k ≢ C′ (mod 4)].

*Proof.* r² = P² + 2Ptbⁱ + t²b²ⁱ, so ⌊r²/b^{i+1}⌋ = ⌊X/b⌋ + t²b^{i−1} with X = C + 2Pt (write P² = bⁱC + ρ, 0 ≤ ρ < bⁱ).
Π₂(r) is the parity of digit i + 1 of r², i.e. of ⌊r²/b^{i+1}⌋ (b even), and t²b^{i−1} is even (i ≥ 2), so
Π₂(r) = [X mod 2b ≥ b]. X mod b = s, so X mod 2b ∈ {s, s + b}; X ≡ C (mod 4) since 4 | 2P; and b ≡ 2 (mod 4). Hence
X mod 2b = s iff s ≡ C (mod 4). Cube: ⌊r³/b^{i+1}⌋ = ⌊(C′ + 3P²t)/b⌋ + 3Pt²b^{i−1} + t³b^{2i−1}, the last two even,
4 | 3P²t: the same argument. ∎

**Proposition 9 (level 3 from families; proved here).** Let b = 2q, q ≥ 5. Group the even depth-3 nodes by their
parent (an even depth-2 node p): the *family* F(p). All members of F(p) have the same number o_F of odd letters (the
parities of s₀, k₀ (even), s₁, k₁ (the parent's) and of s₂, k₂ (Π₂(p), Π₃(p)) do not depend on the child). Then:
(a) if o_F ≥ 2, every member has L ≥ 6;
(b) if o_F ≤ 1, a member with (Π₂, Π₃) ≠ (1, 1) has L ≥ 10, and a member with (Π₂, Π₃) = (1, 1) has L ≥ 2 (non-special),
    L ≥ 4 (special, o_F = 1), L ≥ 0 (special, o_F = 0).
Hence F(p) is good if o_F ≥ 2, or if n₁₁ ≤ n_other (non-special), 2n₁₁ ≤ 4n_other (special, o_F = 1),
6n₁₁ ≤ 4n_other (special, o_F = 0), where n₁₁ and n_other count the members with (Π₂, Π₃) = (1, 1) and the others; by
Lemma 8 the condition (Π₂, Π₃) = (1, 1) reads s₂ ≢ C and k₂ ≢ C′ (mod 4).

*Proof.* e_F = 6 − o_F ≥ 2. (a) o_F ∈ {2, 3, 4}: Π₂ ≠ Π₃ gives L ≥ 2·max(e, o) ≥ 6 (Corollary 4); Π₂ = Π₃ = Π gives
u = e_F or o_F ∈ {2, 3, 4}, and L ≥ 6 by Lemma 6 (u = 2) or L ≥ 2u (u ≥ 3). (b) e_F ≥ 5: Π₂ ≠ Π₃ gives L ≥ 2e_F ≥ 10;
(0, 0) gives u = e_F ≥ 5, L ≥ 10; (1, 1) gives u = o_F ≤ 1 and L = 2|S ∪ K ∪ C| with |C| = 1 (non-special) or, for the
special node, C = ℤ/q (L = b) or C = ∅ and d₃ = d₂ + w with w ≢ 0, so that for u = 1 the sets S and K are the
τ's with d₂ = x and d₂ = x − w (x the odd letter), distinct, and |S ∪ K| = 2u. ∎

**Verified by computation** (`W2/p1t/family3.py`, `family3b.py`, outputs `family3_out.txt`, `family3b_out.txt`; direct
big-integer arithmetic): Lemma 8 at every even depth-2 node and child for b = 10, 14, 22, 26, 34, 38, 46, 58, 62, 74, 82
(no violation). **Every family F(p) is good** at b = 10 and at every b = 22, 26, 34, 38, 46, 58, 62, 74, 82; at b = 14 one
family of two members is not (shortfall 8; R_3(14) is good as a whole). **The sufficient condition of Proposition 9 is
false** in a few families: b = 14 (3), 22 (1), 34 (1, special), 58 (1: n₁₁ = 26 > 24), 62 (2: 28 > 24; one special): the
crude per-member bounds of (b) do not suffice, and the share n₁₁/(n₁₁ + n_other) among families with o_F ≤ 1 reaches
0.54 at b = 62 (expected about 1/4 if s₂ mod 4 and k₂ mod 4 were independent; they are linked by the affine map
x ↦ 3s·x + w of Lemma 6's proof, and for some s the link is strong).

**Verified by computation** (`W2/p1t/check_i3.py`, independent Python with direct arithmetic, `check_i3_out.txt`): at
b = 10, 14, 22, 26, 34, 38, every even depth-3 node with L < 6 has Π₂ = Π₃ = 1 and at most one odd letter (0, 2, 46, 90,
222, 296 such nodes among 56, 314, 1986, 4172, 11100, 16652), and L = 2|S ∪ K ∪ C| at every even node of depths 1–3. Such deficit nodes exist (about 2 % of R_3 at
b = 22 to 38): R_3 is good in every count, but not node by node.

*Why index 2, and not an odd zero divisor (my judgement, with the computation that supports it).* Theorem B works
because a translation by kh shifts the class of the new square digit by Δ(k) = (2Rkh + k²h²)/bⁱ, and modulo 2,
k² ≡ k: the shift is additive in k and the two cosets are visited equally. For an odd prime p | gcd(r₀, b) in the
transient range (2v_p(R) ≥ i·a_p, the complement of TB.3 Lemma 3's hypothesis), the p-part of Δ(k) mod p is either
B·k² (when v_p(h) < v_p(R)) or A·k + B·k² with B ≢ 0 (when v_p(h) = v_p(R) and 2v_p(R) = i·a_p), and when v_p(h) > v_p(R)
and the letters are preserved it is ≡ 0 mod p (the p-part of the coset does not move); a non-degenerate quadratic in k is not equidistributed mod p, so the average of
|U ∩ (coset)| over an orbit is not |U|/p in general. That is why the method stops at the prime 2 and why b = 15, 21, 30
(class-wise failures in TB.3 §4) are not reached.

## 6. Computations

All counts are exact integer counts; every child's digits are computed by full 128-bit arithmetic mod b^K (no linear
shortcut), so the programs are independent of `W2/p1c/ptree.c` (TB.3) and of the referee's `rtree.c`.

Programs (`W2/p1t/`): `tk.c` (T_k for all bases in a range, any b ≤ 4000, depth K; prints per level the ratio
T_{i+1}/((b − 2i)T_i), the margin b(1 − ratio) and the exact excess T_{i+1} − (b − 2i)T_i); `mtree.c` (b ≤ 126: per
level and per class — unit, or even with m = min(v₂(r), i), or other gcd — the node count N, the children S, the exact
class excess S − (b − 2i)N, and Σ|{t : d₂(t) ∈ U}|); `mtree2.c` (adds the cube count), `mtree3.c` (adds deficit-node
counts); `analyze.py` (exact Fractions over tk/mtree outputs: maximum ratio, minimum margin per level, any excess > 0);
`resid.py` (sums the residual classes R_i of Theorem C); `check_i3.py` (§5). Agreement with the record: tk and mtree give
T_k(10) = 6, 36, 126, 147, 22 and T_k(20) = 14, 229, 2740, 25118, equal to `W2/p1c/counts1.txt`.

Runs. On ivory (IVORY-RULES wrapper, each a few seconds): `mtree2`/`mtree3` at b = 10, 14, 22, 26, 34 to K = 5
(`m2_small.txt`, `m3_small.txt`), `check_i3.py 10 14 22 26` and `34 38`. On the M4 (`run1.sh`, `run2.sh`, one process at a time,
nice 19; outputs copied to `W2/p1t/m4out/`):
- `mtree` for b = 2q: K = 7 for b = 10, 14, 22, 26; K = 6 for 34; K = 5 for 38, 46, 58, 62; K = 4 for 74–122
  (`m_<b>.txt`). A second batch with deeper class tallies was prepared and not started (not needed for any claim).
- `tk 3 200 4` (i = 1, 2, 3 for every 3 ≤ b ≤ 200) and `tk 201 600 3` (i = 1, 2 for 201 ≤ b ≤ 600), both complete
  (`m4out/tk_3_200_K4.txt`, 198 lines; `m4out/tk_201_600_K3.txt`, 400 lines; `run1.log` empty).

Results (`python3 -I analyze.py m4out/tk_3_200_K4.txt m4out/tk_201_600_K3.txt m4out/m_*.txt`, output
`analyze_out.txt`; `resid.py` over `m4out/m_*.txt`, output `resid_run1.txt`):
- i = 1, every 3 ≤ b ≤ 600 (598 bases): max ratio T_2/((b − 2)T_1) = 0.996018 (b = 570); min margin b(1 − ratio) =
  1.7741 (b = 78; 2.2697 at b = 570 is the minimum over 201–600).
- i = 2, every b ≤ 600 with T_2 > 0 (596 bases): max ratio 0.991656 (b = 599); min margin 4.1667 (b = 10; 4.8971 over
  201–600, at b = 230).
- i = 3, every b ≤ 200 with 6 < b (194 bases): max ratio 0.964989 (b = 200); min margin 6.4528 (b = 9).
- violations: none (no T_{i+1} > (b − 2i)T_i, no positive class excess in any `mtree` file).

No count gives T_{i+1} > (b − 2i)T_i, and no class of `mtree` (unit or even class m) has a positive excess, at any
level counted. Residual sets (Theorem C) for b = 2q: the ratio S/((b − 2i)N) on R_3 is at most 0.943 (b = 122) and its
margin b(1 − ratio) lies in [6.82, 7.33] for every 10 ≤ b ≤ 122 counted (the model value is 2i + 1 = 7); on R_5 and R_6
(b ≤ 34 at i = 5, b ≤ 26 at i = 6) the margins are 10.5–11.0 and 12.6–13.0. The tightest residual case is thus not
close to failing in the scale-free sense.

## 7. What is open

- **[open] Level 3 for b = 2q** (the first open level of the first family): for every prime q ≥ 5,
  Σ_{r ∈ R₃(2q)} ch(r) ≤ (2q − 6)·|R₃(2q)|, R₃ the set of even depth-3 nodes (even residues r mod (2q)³ whose six low
  digits are pairwise distinct). With Lemma 2 it is sufficient for T₄(2q) ≤ (2q − 6)·T₃(2q), not necessary. Verified
  for 5 ≤ q ≤ 61 (§6; recounted by the referee). By
  Proposition 9 it is a sum over the families F(p) of depth-2 parents; only families with at most one odd letter can
  fall short, and in them the members with (Π₂, Π₃) = (1, 1), i.e. (Lemma 8) s₂ ≢ C and k₂ ≢ C′ (mod 4), must be
  outweighed by the others. Along a family s₂ runs over one parity class mod 2q and k₂ = ψ(s₂) with ψ affine of slope 3s
  in the coordinate y of Lemma 3′, and within a family the condition (Π₂, Π₃) = (1, 1) is a condition on the least residues mod 4 of s₂
  and of k₂ = ψ(s₂) as integers in [0, b), i.e. on parities of the least residues of y and of an affine image of y
  mod q: a lattice-point count over τ (y ∈ [0, q)), not a congruence count mod q; and a family's goodness depends
  further on its members' own losses (through their collision sets), which the parities do not determine. Family-wise goodness holds for 11 ≤ q ≤ 41 and fails once at q = 7
  (`family3_out.txt`); the crude member bounds of Proposition 9 (b) are not enough (false as a sufficient condition at
  q = 29, 31), so a proof needs the actual losses of the (1, 1) members or a comparison across families with the same
  slope. By Proposition D no letter-preserving map flips a parity. **My judgement:** the most promising next step is the
  family count for slopes 3s of large height (where (s₂ mod 4, ψ(s₂) mod 4) is nearly independent, giving n₁₁ ≈ N/4) plus
  a separate treatment of the few small-height slopes (3s ≡ ±1, ±2, ±1/2, …) by averaging over the families that share
  the slope; not attempted.
- **[open] Every level for b = 2q and 2q²**: R_i good for i odd ≥ 3 and i even ≥ 6 (Theorem C; §4a). For 2q² also
  Corollary 7 and Proposition 9 are not available (collision coefficient divisible by q).
- **[open] Every other composite non-prime-power base**: no level is proved; the obstruction to this method (not to Conjecture T) is the odd zero-divisor
  classes (§5, last paragraph). (**Proved here**, short, at depth 1, for at least one of the coefficients 2r₀, 3r₀²: if 3 | b every node has
  3 | 3r₀² (only the cube coefficient: at b = 18 no node has 3 | r₀); if b has two odd primes p, p′,
  TB.3 §4's node r₀ ≡ 0 mod p^a, r₀ ≡ 2 mod p′^{a′} has p | r₀; if b = 2^a p^c with p ≥ 5 and c ≥ 3, r₀ ≡ p mod p^c
  survives (v_p(r₀²(r₀ − 1)) = 2 < c, so b ∤ r₀²(r₀ − 1)); if a ≥ 2 and c ≤ 2, r₀ ≡ 0 mod p^c, r₀ ≡ 3 mod 4 survives (v₂(r₀²(r₀ − 1)) = 1 < a). The remaining composite non-prime-powers prime
  to 3 are exactly b = 2p, 2p², p ≥ 5.) For b = 15, 21, 30, … even level 1 is open (verified to b = 1450 by the TB.3 referee and
  here to b = 600).
- **Not refuted** anywhere counted.

Not checked: deeper levels than listed; a second independent count was not needed (no counterexample); the step from
nice numbers to the tree (TB.1/TB.2, read only in TB.3).

## 8. Process

- ivory: light work only, every run under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, load1 read
  before each (≤ 1.0 every time); four compiles of single small C files (`cc -O2`: tk, mtree, mtree2, mtree3); runs of
  0.1–5 s, except `family3.py 58 62 74 82` (14 s, longer than "a few seconds"). Nothing under /tmp.
- M4: `~/claude/w2-p1t/`, busy-process count read before each launch (3 both times). The first launch of `run1.sh`
  failed at once (no exec bit after scp; nothing ran); relaunched with `bash ./run1.sh` (PID 80202) at 16:38:54 UTC.
  It finished at about 16:55 UTC (checked 16:55:46 UTC: `run1.done` present, PID 80202 gone). Nothing else was
  started on the M4.
- Rules not followed: one ivory run of 14 s (`family3.py 58 62 74 82`), longer than "a few seconds"; otherwise none
  known. Many short status calls to the M4 while run1 ran (each a single `tail`/`ls`, no loop, no sleep). Nothing pushed or sent; nothing changed outside `W2/p1t/` and this report.
