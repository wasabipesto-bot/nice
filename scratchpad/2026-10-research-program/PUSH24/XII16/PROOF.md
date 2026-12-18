# XII-16: the reflection walls for every divisor, Law B′, Theorem L (single long ends) and what they give for conjecture 12 (2026-12-16)

*Written on 2026-12-16 between 05:38 and 06:35 UTC by one prover. Checked by two independent readings on 2026-12-16 (`READING-A.md`, `READING-B.md`: every statement proved as stated) and revised after them (last section). Nothing is in Lean.* Everything below is proved
here line by line, except the inputs marked **[C12]**, **[X5.1]**, **[S]** (Theorem S of `PUSH24/XII15/PROOF.md`, checked
by two readings), **[V]** (Proposition V of `PUSH24/XII14/PROOF.md`) and, in §7 only, the cofactor theorems
**[C3]**, **[C4]**, **[C8]**, **[C9]**; their exact statements are in §1. Every lemma has an exact test (`tests/`, §9).
No computation is part of a proof here; the ledger (§10) is arithmetic.

## 0. Results, in one page

Notation: b the base, m = b − 1, L = ⌈b/5⌉, X = x³, **Z(k)** the cube digit at position k (it is written D(k) in
XII-14 and XII-15; here D is a divisor of m), J(x), K(x) the two ends of [C12]; an end is *long* if it is ≥ ⌈m/10⌉.
A *relation* for a digit x is a triple of integers (q, τ, ζ) with q ≥ 1, τ ≠ 0 and **q·X = m·ζ + τ**. For D | m put
N = m/D and E(s) = τ·(s − 1) + 2ζ. A *wall* is an integer s such that

- (type I, integral centre s/2) s is even and N | E(s); or
- (type H, half-integral centre s/2) q·D is odd, s is odd and 2N | E(s).

**Proved.**

1. **The two-pair criterion (Proposition 4)**, for every m, every relation, every divisor D, both types of wall and
   every admissible pair of multipliers j₁ < j₂: the pairs of positions (s ∓ j₁qD)/2 and (s ∓ j₂qD)/2 contain a
   repeated cube digit unless an explicit rational number Ω is within p·ε of a half-integer. Lemma W of XII-14 is the
   case D = d, m/D prime, (j₁, j₂) = (2, 4).
2. **[W-D] and [W-D½] (Corollary 5)** with explicit constants: [W-D] for **q·D ≥ 3** and 3D|τ|(qD + 2 + 2/m) ≤ m (in
   particular for 6|τ|qD² ≤ m); [W-D½] for q·D odd ≥ 3 and D|τ|(qD + 2 + 2/m) ≤ m (in particular 2|τ|qD² ≤ m).
   **[W-D] as the data suggested it (q·D ≥ 2, pairs c ∓ qD, c ∓ 2qD) is false**: 135 counterexamples inside the end
   range for b ≤ 2,200, the first at b = 70, x = 7, q = 2, τ = −4, D = 1, c = 3 (§3, `tests/w2b.out`). It becomes true
   with the pairs c ∓ qD, c ∓ 3qD (Corollary 5(b), q·D ≥ 2), and for q·D = 1 with the pairs c ∓ 1, c ∓ 5
   (Corollary 5(c)).
3. **Walls for every divisor (Proposition 6): no size condition on D.** If m/D ≥ 2(4|τ| + 2)², every wall of type I
   yields a repeated cube digit within 3r·qD of its centre, with an explicit r ≤ 4|τ| + 1 (r = 1 unless
   4τqD is within 4|τ| of a multiple of m/D); similarly for type H with r ≤ 2|τ| + 1. The hypothesis
   "6|τ|qD² ≤ m" of [W-D] is not needed; this removes the "balanced semiprime cofactor" obstruction of XII-15 §13.5.
4. **Law B′ (Theorem B′, §5)**: for a digit of a class (g; Q; |τ|), Q·x³ = g·m·A + τ, u = |τ|/g, and every divisor D
   of m/g such that N₀ = (m/g)/D is prime to 2u and g·N₀ ≥ 2(4|τ| + 2)²:
   **J(x) ≤ N₀·(½ if Q·D is odd, 1 otherwise) + 6(4|τ| + 1)·Q·D, K(x) ≤ the same + 6**; with variants when N₀ is
   only prime to u (type H alone) and a parity-dependent variant for u ≡ 2 (mod 4).
5. **Theorem L (§6).** Let m ≥ 2·10¹⁷, 5 ∤ m, m ≢ 2 (mod 4). If some digit has an end ≥ ⌈m/10⌉, then
   **m = 3P, 4P, 8P or 9P with P prime, or m is heavy-smooth: m = 2^e·3^f·H with gcd(H, 6) = 1 and H ≤ 31,886**
   (H ≤ 10,560 with the sharper constants of Proposition L′).
   More precisely the digit is in one of ten classes and (class, m) is in the table of §6 (G = 7 is closed; the class
   (8; 1; 64) never has a long end; at 9P only the classes (9; 2; 27), (9; 2; 54) remain). Without the two
   congruences (Theorem L⁺): m = G·P with G ∈ {2, 3, 4, 5, 6, 8, 9, 10}, or the part of m prime to 6 is ≤ 31,886.
   The wall part alone (Theorem L₀) holds for class digits from m ≥ 1.02·10¹⁰.
6. **Theorem P (§7).** For m ≥ 2·10¹⁷, an end-passing pair exists only at the m of Theorem L⁺ (with the congruences:
   of Theorem L). The bar 1/10 suffices for this statement.
7. **Corollary 12 (§7), conditional only on the cited theorems.** For every base b with b − 1 ≥ 2·10¹⁷ whose b − 1 is
   not heavy-smooth (i.e. (b − 1)/(2^{v₂}3^{v₃}) > 31,886; by Proposition L′: > 10,560), **there is no nice two-run
   number.**

**Only tested, not proved:** nothing in items 1–7. **Not proved and not claimed:** any bound for the heavy-smooth
family beyond the table of §6; the law m/16 for the class (4; 2; 16); Law A for general α; unit digits below the bar
1/10; anything below the thresholds of Theorem S. **Failed:** the data form of [W-D] at q·D = 2 (item 2). The open
items are numbered in §8.

## 1. Setting and the cited statements

b ≥ 3, m = b − 1, L = ⌈b/5⌉, {y} the fractional part, ‖y‖ the distance to ℤ, C(k, 2) = k(k − 1)/2 for every integer
k. For a digit 1 ≤ x ≤ m − 1 and X = x³:

 F(k) = X·C(k, 2) + X·k/m + X/m², φ(k) = {F(k)/m}, **Z(k) = ⌊b·φ(k)⌋** ∈ {0, …, m} (k ∈ ℤ).

"≡ (mod m)" between rationals means that the difference is an integer multiple of m.

**[C12]** (`PUSH24/XII2/PROOF.md` §0). "If n = [a]^u[c]^v is nice then u + v = L, v ≤ J(c) and u ≤ K(a), where J(c) is
the largest v ≤ L − 1 such that the low v digits of c²/m² and −c³/m³ (b-adic) are 2v distinct values, and K(a) is the
largest u ≤ L − 1 such that the *forced* digits (digits z₂+1 … u−3 after the point of (a/m)² and z₃+1 … u−4 of
(a/m)³, z₂, z₃ the numbers of leading zeros, z₃ ≤ 2) are distinct, with K ≥ 7 by convention." Also
(`PUSH24/XII5/PROOF.md` §0): J(0) = 0, J(m) ≤ 1, K(m) = 2.

**[X5.1]** (`PUSH24/XII5/PROOF.md` Lemma 1(c)). "Digit j ≥ 0 of −X/m³ is ⌊b{F(−j − 1)/m}⌋ and digit j ≥ 1 of (x/m)³
is ⌊b{F(j − 1)/m}⌋." So the low cube digit j is Z(−j − 1) and the high cube digit j is Z(j − 1). No hypothesis on
m. Consequently (as in XII-14 §3):

> **(E)** if Z is injective on no set of more than B consecutive integers, then **J(x) ≤ B and K(x) ≤ B + 6.**

(J(x) = v gives Z(−1), …, Z(−v) distinct; K(x) = u ≥ 8 gives Z(k) distinct for k = z₃, …, u − 5, at least u − 6
consecutive integers; K = 7 is below every bound used here.)

**[S]** (`PUSH24/XII15/PROOF.md`, Theorem S (a), (b); two readings, proved as stated). (a) If m ≥ 10¹⁶, g = gcd(x², m)
≥ 2 and x has a long end, then there are integers Q ≥ 1, A, τ with Q·x³ = g·m·A + τ, gcd(Q, A) = 1, τ ≠ 0, and the
class (g; Q; |τ|) is one of the 15: (2; 1; 8), (2; 4; 4), (3; 1; 9), (4; 1; 8), (4; 1; 16), (4; 2; 16), (5; 1; 25),
(6; 1; 36), (7; 1; 49), (8; 1; 64), (9; 1; 27), (9; 1; 54), (9; 2; 27), (9; 2; 54), (9; 3; 27). (b) If m ≥ 2·10¹⁷, no
digit with gcd(x, m) = 1 has a long end. I use nothing else of XII-15 (not §13, not Theorem S′).

**[V]** (`PUSH24/XII14/PROOF.md` Proposition V). "If 5 | m, or m ≡ 2 (mod 4), base b = m + 1 has no nice number at
all."

**The cofactor theorems (used in §7 only; statements from `EXPERIMENTS.md`; written proofs, checked three times (C12.13, C12.15, C12.16) or twice (C12.32, C12.34) by its labels):**
- **[C3]** (C12.16, Theorem C: "M ≥ 44,184,955 prime, (H): base 3M + 1 has no nice two-run number", where (H) is
  "every x ∈ 𝒦₃(3M) has J(x), K(x) ≤ L − ⌈7m/100⌉", and C12.15, Theorem E: "for every prime M ≥ 631, m = 3M, and
  every x ∈ 𝒦₃(m) …, J(x), K(x) ≤ ⌈13m/100⌉ − 1", which the entry C12.16 records as giving (H)). With the bridge
  runs of C12.16 the same is recorded for every prime M ≥ 3,700,000; I need only M ≥ 44,184,955.
- **[C4]** (C12.32): "for every prime P ≥ 4,000,000 … no nice two-run number in base 4P + 1".
- **[C8]** (C12.34): "for every prime P ≥ 2,000,000 and b = 8P + 1 there is no nice two-run number".
- **[C9]** (C12.13, Theorem C): "for every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number".

I did not re-read their proofs.

## 2. Lemma W of XII-14, quoted, and what changes

> **Lemma W (XII-14, reflection wall).** Let m = d·P, P an odd prime, 1 ≤ x ≤ m − 1, X = x³, and let q ≥ 1 and τ ≠ 0
> be integers with q·X ≡ τ (mod m). Suppose q·d ≥ 4 and 6·|τ|·q·d² ≤ m. Then among any P + 4qd consecutive integers
> there are two, k < k′, with D(k) = D(k′). More precisely, with ζ = (qX − τ)/m: for every integer k₁ such that
> P | τ·(2k₁ + 2qd − 1) + 2ζ (these k₁ form exactly one residue class modulo P), D(k₁) = D(k₁ + 2qd) or
> D(k₁ − qd) = D(k₁ + 3qd).

In the present notation: D = d, N = P, the wall is s = 2c with c = k₁ + qd (so E(s) = τ(2c − 1) + 2ζ), and the two
pairs are c ∓ qd and c ∓ 2qd, i.e. the multipliers (j₁, j₂) = (2, 4). What changes for a general divisor:

1. **Nothing in the identities.** Steps 1 and 4 of its proof never use that P is prime; they are Lemmas 1 and 3 below,
   for any D | m and any multipliers.
2. **The wall points are no longer one class modulo P.** For N = m/D composite the congruence N | E(2c) is solvable
   iff gcd(2τ, N) | 2ζ − τ, and then c runs over one class modulo N/gcd(2τ, N) (Lemma 8, §4). The primality of P was
   used in Step 2 only for this.
3. **A second family of walls** (odd s, half-integral centres) exists when q·D is odd: the same computation with an odd
   difference Δ = j·qD (Lemma 1, type H). It is not in XII-14. (For m = G·M with G, q odd and M prime, Theorem W of
   XII-9, cited in XII-14 as [X9.W], has the resulting period M/2 with an error term of order √M; here the error is
   O(q·D) and N need not be prime.)
4. **The hypotheses q·d ≥ 4 and 6|τ|qd² ≤ m are artefacts of one choice of pairs.** Steps 5–6 compare the two left
   ends through ‖u₁ − u₂‖; keeping the sign of the difference (Proposition 4) gives q·D ≥ 3 for the pairs (2, 4),
   q·D ≥ 2 for (2, 6), q·D ≥ 1 for (2, 10), and for a large D the size condition is replaced by an arithmetic one
   on 4τqD modulo N, which can always be met by scaling the pairs (Proposition 6).

## 3. The walls

Throughout §3: x is a digit, (q, τ, ζ) a relation, D | m, N = m/D, E(s) = τ(s − 1) + 2ζ,

 **ε := D·|τ|·b/m² = |τ|·b/(m·N)**, σ_τ := the sign of τ.

**Lemma 1 (pair identity).** Let s be a wall and j ≥ 1 an integer, j even if s is of type I, j odd if s is of type H.
Put k^± = (s ± j·qD)/2 (integers). Then F(k⁺) − F(k⁻) ≡ j·D·τ/m (mod m), hence

 **φ(k⁺) ≡ φ(k⁻) + j·D·τ/m² (mod 1).**

*Proof.* For integers k, Δ: F(k + Δ) − F(k) = X·Δ(2k + Δ − 1)/2 + X·Δ/m, since C(k + Δ, 2) − C(k, 2) =
Δ(2k + Δ − 1)/2. Take k = k⁻, Δ = j·qD; then 2k + Δ − 1 = s − 1 and, with qX = mζ + τ,

 F(k⁺) − F(k⁻) = (mζ + τ)·jD(s − 1)/2 + jD·(ζ + τ/m) = m·[ζ·jD(s − 1)/2] + (jD/2)·E(s) + jDτ/m.

Type I: j/2 is an integer, so ζ·jD(s − 1)/2 ∈ ℤ, and (jD/2)·E(s) = (j/2)·D·N·(E(s)/N) ∈ mℤ. Type H: (s − 1)/2 is an
integer, and (jD/2)·E(s) = j·D·N·(E(s)/(2N)) ∈ mℤ. ∎ [`w1`: 40,000 exact cases, any representative τ.]

**Lemma 2 (when a pair is not a collision; XII-14 Step 3).** Let k, k′ be integers with φ(k′) ≡ φ(k) + j·Dτ/m²
(mod 1), j ≥ 1, **j·ε < 1**, and u = b·φ(k). If Z(k′) ≠ Z(k), then {u} ≥ 1 − jε (if τ > 0), {u} < jε (if τ < 0).

*Proof.* Z(k) = ⌊u⌋, 0 ≤ u < b. Let δ = jD|τ|/m², so bδ = jε < 1. τ > 0: if φ(k) + δ < 1 then φ(k′) = φ(k) + δ and
Z(k′) = ⌊u + jε⌋ ≠ ⌊u⌋ only if {u} + jε ≥ 1. If φ(k) + δ ≥ 1 then b − jε ≤ u < b, so ⌊u⌋ = m and
{u} = u − m ≥ 1 − jε. τ < 0: if φ(k) − δ ≥ 0 then Z(k′) = ⌊u − jε⌋ ≠ ⌊u⌋ only if {u} < jε; if φ(k) − δ < 0 then
u < jε < 1 and {u} = u. ∎

**Lemma 3 (the two left ends).** Let s be a wall, E(s) = N·t (t ∈ ℤ; t is even for type H), and j₁ < j₂ of the parity
required by the type. Put n = (j₂ − j₁)/2, p = (j₁ + j₂)/2 (integers), k_i = (s − j_i·qD)/2, u_i = b·φ(k_i),
w = s − 1 − p·qD. Then

 **u₁ − u₂ ≡ H/2 − Ω + n·σ_τ·ε (mod 1), H := b·n·(ζDw + t) − n·p·τqD² ∈ ℤ, Ω := n·p·τ·qD/(2N).**

H is even if (type I and n is even) or (type H and p is even).

*Proof.* u_i ≡ (b/m)·F(k_i) (mod 1) because b is an integer. k₁ − k₂ = n·qD and 2k₂ + n·qD − 1 = w, so by the
difference formula G := F(k₁) − F(k₂) = (mζ + τ)·nD·w/2 + nD(ζ + τ/m). From τ(s − 1) = Nt − 2ζ:
τ·w = Nt − 2ζ − τ·p·qD and τ·nD·w/2 = m·nt/2 − nDζ − np·τqD²/2. Hence

 G = m·(n/2)·(ζDw + t) − np·τqD²/2 + nDτ/m,

and, as b/m = 1 + 1/m, (b/m)·G = [b·n(ζDw + t) − np·τqD²]/2 − np·τqD²/(2m) + n·Dτb/m² = H/2 − Ω + nσ_τ ε
(D²/m = D/N). Parity: type I, n even: both terms of H are even. Type H, p even: s − 1 and p·qD are even, so w is
even, and t is even (2N | E(s)); so n(ζDw + t) and np are even. ∎
[`w1`: 20,000 exact cases, 0 failures; the parity claims on the same cases.]

**Proposition 4 (two-pair criterion).** In the situation of Lemma 3 suppose j₂·ε < 1. If

 **‖Ω − H/2‖ ≥ p·ε**

then Z(k₁) = Z((s + j₁qD)/2) or Z(k₂) = Z((s + j₂qD)/2). In particular the conclusion holds if H is even and
‖Ω‖ ≥ pε, and (whatever the parity of H) if ‖2Ω‖ ≥ 2pε.

*Proof.* Suppose neither pair is a collision. By Lemmas 1 and 2 (j = j₁ and j = j₂), for τ > 0:
{u₁} ∈ [1 − j₁ε, 1) and {u₂} ∈ [1 − j₂ε, 1), so y := {u₁} − {u₂} ∈ (−j₁ε, j₂ε). By Lemma 3,
Ω − H/2 ≡ nε − y (mod 1), and nε − y ∈ (nε − j₂ε, nε + j₁ε) = (−pε, pε). So ‖Ω − H/2‖ < pε. For τ < 0:
{u₁} ∈ [0, j₁ε), {u₂} ∈ [0, j₂ε), y ∈ (−j₂ε, j₁ε), Ω − H/2 ≡ −nε − y ∈ (−pε, pε) again. The last sentence: if
‖Ω − H/2‖ < pε then ‖2Ω‖ = ‖2Ω − H‖ < 2pε. ∎
[`w2`: every digit, q ≤ 3, every divisor, both types, eleven choices of (j₁, j₂), all m from 30 to 329 and 13
adversarial m: 224,925 walls where the criterion applies, 0 without a collision; where it does not apply, most walls
have no collision, so the test can fail.]

**Corollary 5 (small divisors: [W-D], [W-D½], with constants).**

(a) **[W-D].** If **q·D ≥ 3** and **3·D·|τ|·(qD + 2 + 2/m) ≤ m** (in particular if q·D ≥ 3 and 6|τ|qD² ≤ m), then
every integer c with N | τ(2c − 1) + 2ζ has Z(c − qD) = Z(c + qD) or Z(c − 2qD) = Z(c + 2qD).
(b) If **q·D ≥ 2** and **D·|τ|·(4qD + 4 + 4/m) ≤ m** (in particular if q·D ≥ 3 and 6|τ|qD² ≤ m, or q·D = 2 and
7|τ|qD² ≤ m), then every such c has Z(c − qD) = Z(c + qD) or Z(c − 3qD) = Z(c + 3qD).
(c) If **D·|τ|·(12qD + 6 + 6/m) ≤ m** (any q·D ≥ 1; for q = D = 1: 19|τ| ≤ m), then every such c has
Z(c − qD) = Z(c + qD) or Z(c − 5qD) = Z(c + 5qD).
(d) **[W-D½].** If **q·D is odd and ≥ 3** and **D·|τ|·(qD + 2 + 2/m) ≤ m** (in particular if 2|τ|qD² ≤ m), then
every odd s with N | τ(s − 1)/2 + ζ has Z((s − qD)/2) = Z((s + qD)/2) or Z((s − 3qD)/2) = Z((s + 3qD)/2).
(e) If q·D is odd and **D·|τ|·(6qD + 4 + 4/m) ≤ m** (for q = D = 1: 11|τ| ≤ m), then every such s has
Z((s − qD)/2) = Z((s + qD)/2) or Z((s − 7qD)/2) = Z((s + 7qD)/2).

*Proof.* In each case 0 < |2Ω| or |Ω| < 1, so the distance to ℤ is min(|·|, 1 − |·|); put η = D|τ|/m, so ε = η·b/m and
|τ|qD/N = η·qD.
(a) (j₁, j₂) = (2, 4): n = 1, p = 3, |2Ω| = 3η·qD; use the last sentence of Proposition 4. |2Ω| ≥ 6ε ⟺ qD ≥ 2b/m
= 2 + 2/m, true for qD ≥ 3 (m ≥ 3). 1 − |2Ω| ≥ 6ε ⟺ 3η(qD + 2b/m) ≤ 1, the hypothesis. 4ε < 6ε ≤ 1 − |2Ω| < 1
(strict, as Lemma 2 needs j₂ε < 1). If qD ≥ 3 and
6|τ|qD² ≤ m then qD + 2 + 2/m ≤ 2qD, so 3D|τ|(qD + 2 + 2/m) ≤ 6|τ|qD² ≤ m.
(b) (2, 6): n = 2, p = 4, H even, |Ω| = 4η·qD. |Ω| ≥ 4ε ⟺ qD ≥ b/m, true for qD ≥ 2. 1 − |Ω| ≥ 4ε ⟺
4η(qD + b/m) ≤ 1, the hypothesis; then 6ε < 1 because 6b/m < 4(qD + b/m). For qD ≥ 3: 4qD + 4 + 4/m ≤ 6qD.
(c) (2, 10): n = 4, p = 6, H even, |Ω| = 12η·qD. |Ω| ≥ 6ε ⟺ 12qD ≥ 6b/m, true. 1 − |Ω| ≥ 6ε ⟺ η(12qD + 6b/m) ≤ 1.
10ε < 1 as 10b/m < 12qD + 6b/m.
(d) (1, 3): n = 1, p = 2 (even: H even), |Ω| = η·qD. |Ω| ≥ 2ε ⟺ qD ≥ 2b/m, true for qD ≥ 3. 1 − |Ω| ≥ 2ε ⟺
η(qD + 2b/m) ≤ 1. 3ε < 1. And qD + 2 + 2/m ≤ 2qD for qD ≥ 3. The walls: for odd s, 2N | E(s) ⟺ N | τ(s − 1)/2 + ζ.
(e) (1, 7): n = 3, p = 4 (even), |Ω| = 6η·qD. |Ω| ≥ 4ε ⟺ 6qD ≥ 4b/m, true for m ≥ 2. 1 − |Ω| ≥ 4ε ⟺
η(6qD + 4b/m) ≤ 1. 7ε < 1 as 7b/m < 6qD + 4b/m needs 3b/m < 6qD, true. ∎
[`w2`: (a) 12,745, (b) 24,943, (c) 16,187, (d) 29,065, (e) 20,580 walls, 0 failures, and in every tested case the
hypotheses as stated imply the criterion of Proposition 4.]

**Where the data form fails, exactly.** Take the pairs (2, 4), q·D = 2, τ > 0 and H even. Then Ω = 3η and, by
Lemma 3, {u₁} − {u₂} ≡ −3η + ε = −2η + η/m, while the pair c ∓ qD fails iff {u₁} ≥ 1 − 2ε = 1 − 2η − 2η/m and the
pair c ∓ 2qD fails iff {u₂} ≥ 1 − 4ε. So **both fail exactly when {u₂} ∈ [1 − 3η/m, 1)** (η = D|τ|/m): the condition
‖Ω‖ ≥ p·ε of Proposition 4 reads 3η ≥ 3η(1 + 1/m) and fails by 3η/m, and nothing prevents u₂ from falling in that
window. Such walls exist: `tests/w2b_qD2.py` finds **135 walls (of 310,755) with q·D = 2,
6|τ|qD² ≤ m and all four positions within |k| ≤ L** at which neither c ∓ qD nor c ∓ 2qD is a collision, for
b ≤ 2,200; the first are (b, x, q, τ, D, c) = (70, 7, 2, −4, 1, 3), (130, 124, 2, 8, 1, −18), (209, 18, 1, 8, 2, −3).
At all 135 the pairs of (b) collide. The rate (4·10⁻⁴ of these walls; the window has length 3D|τ|/m²) explains why
72,596 sampled centres showed none. The constant: (a) needs 3D|τ|(qD + 2 + 2/m) ≤ m, i.e. about 6|τ|qD²/m ≤ 2 for large qD; the
first failure in the data (ratio 1.728 at qD = 9) has 3D|τ|(qD + 2 + 2/m) = 1.056·m, outside (a), as it must be.
For q·D = 1 both data forms fail often (7–9 % of walls in `w2`), and (c), (e) are the correct statements.

**Proposition 6 (walls for every divisor).** Let (q, τ, ζ) be a relation, D | m, N = m/D, and suppose
**N ≥ 2·(4|τ| + 2)²** (so m > 4|τ|).

*Type I.* Let ω be the residue of 4τ·qD modulo N with |ω| ≤ N/2, a := 4|τ|b/m, and
**r := 1 if |ω| ≥ a or ω = 0, r := ⌊a/|ω|⌋ + 1 otherwise.** Then r ≤ 4|τ| + 1, and for every integer c with
N | τ(2c − 1) + 2ζ there are two distinct integers k, k′ ∈ **[c − 3r·qD, c + 3r·qD]** with Z(k) = Z(k′). Precisely:
(i), (iii) if ω ≠ 0: Z(c − r·qD) = Z(c + r·qD) or Z(c − 3r·qD) = Z(c + 3r·qD);
(ii) if ω = 0 (N | 4τqD): two of Z(c − qD), Z(c + qD), Z(c + 3qD) at consecutive places of this list are equal.

*Type H* (q·D odd). Let ω′ be the residue of τ·qD modulo N with |ω′| ≤ N/2, a′ := 2|τ|b/m, and r′ := 1 if
|ω′| ≥ a′ or ω′ = 0; otherwise r′ := ⌊a′/|ω′|⌋ + 1 if this is odd, ⌊a′/|ω′|⌋ + 2 if not. Then r′ ≤ 2|τ| + 1, and
for every odd s with 2N | E(s) there are two distinct integers k, k′ ∈ **[(s − 3r′·qD)/2, (s + 3r′·qD)/2]** with Z(k) = Z(k′): the pairs
(s ∓ r′qD)/2, (s ∓ 3r′qD)/2 if ω′ ≠ 0; two consecutive of Z((s − qD)/2), Z((s + qD)/2), Z((s + 3qD)/2) if ω′ = 0.

*Proof.* m ≥ N > 4|τ|, so 4|τ| < a = 4|τ|(1 + 1/m) < 4|τ| + 1, and ε = |τ|b/(mN) = a/(4N).
*Type I, ω ≠ 0.* r ≤ a/|ω| + 1 < 4|τ| + 2, so r ≤ 4|τ| + 1, and r·|ω| > a (r = ⌊a/|ω|⌋ + 1 > a/|ω|
always). Also r²|ω| ≤ (a/|ω| + 1)²·|ω| ≤ (a + 1)² (the function (a/y + 1)²y is convex on
[1, a], with values (a + 1)² and 4a at the ends; for |ω| ≥ a, r = 1 and |ω| ≤ N/2), and (a + 1)² < (4|τ| + 2)² ≤ N/2. Apply
Proposition 4 with (j₁, j₂) = (2r, 6r): n = 2r is even, so H is even; p = 4r; Ω = 4r²·τqD/N ≡ r²ω/N (mod 1) with
|r²ω/N| ≤ 1/2, so ‖Ω‖ = r²|ω|/N; and p·ε = 4r·a/(4N) = r·a/N. So ‖Ω‖ ≥ pε ⟺ r|ω| ≥ a, true. j₂·ε = 6r·a/(4N)
≤ 1.5·(4|τ| + 1)²/N < 1.
*Type I, ω = 0.* E(2c + 4qD) = E(2c) + 4τqD ≡ 0 (mod N), so c′ = c + 2qD is also a wall. By Lemma 1 with j = 2 at
s = 2c and at s = 2c′: φ(c + qD) ≡ φ(c − qD) + δ and φ(c + 3qD) ≡ φ(c + qD) + δ (mod 1), δ = 2Dτ/m², b|δ| = 2ε, and
4ε = a/N < 1. Let u = b·φ(c − qD), u′ = b·φ(c + qD), and suppose Z(c + qD) ≠ Z(c − qD). τ > 0: by Lemma 2,
{u} ≥ 1 − 2ε. If φ(c − qD) + δ < 1 then u′ = u + 2ε and {u′} = {u} + 2ε − 1 < 2ε; otherwise φ(c + qD) =
φ(c − qD) + δ − 1 < δ and {u′} = u′ < 2ε. In both cases {u′} < 2ε ≤ 1 − 2ε, so by Lemma 2 Z(c + 3qD) = Z(c + qD).
τ < 0: {u} < 2ε; if φ(c − qD) − |δ| ≥ 0 then {u′} = {u} − 2ε + 1 ≥ 1 − 2ε; otherwise φ(c + qD) = φ(c − qD) − |δ| + 1
≥ 1 − |δ| and {u′} ≥ 1 − 2ε. In both cases {u′} ≥ 1 − 2ε ≥ 2ε and Z(c + 3qD) = Z(c + qD).
*Type H.* The same with (j₁, j₂) = (r′, 3r′): n = r′, p = 2r′ is even, so H is even (Lemma 3); Ω = r′²τqD/N,
‖Ω‖ = r′²|ω′|/N provided r′²|ω′| ≤ N/2; pε = 2r′·a/(4N) = r′a′/N; so the criterion is r′|ω′| ≥ a′. Here
a′/|ω′| < r′ ≤ a′/|ω′| + 2, so r′ ≤ 2|τ| + 1 (an odd integer below 2|τ| + 3, as a′ < 2|τ| + 1) and
r′²|ω′| ≤ max((a′ + 2)², 9a′) < (2|τ| + 3)² ≤ N/2 (the values of (a′/y + 2)²y at y = 1 and y = a′; for the term
9a′: m > 4|τ| gives 9a′ = 18|τ|(1 + 1/m) < 18|τ| + 4.5 < 4τ² + 12|τ| + 9, as 4τ² − 6|τ| + 4.5 > 0 for every τ (its
discriminant is 36 − 72 < 0); at |τ| = 1 this reads 9a′ < 22.5 < 25, where 9a′ < 9(2|τ| + 1) = 27 would not
suffice); 3r′ε < 1.
For ω′ = 0: E(s + 2qD) = E(s) + 2τqD ≡ 0 (mod 2N), s + 2qD is
odd, and the argument of the case ω = 0 applies with j = 1 (shifts ε, and 2ε < 1). ∎
[`w3_large`: 90,912 walls at 280 constructed moduli between 10⁵ and 10²⁶ (G·P, balanced G·P₁·P₂, G·p₁·P, G·P²,
G·P³, three and four primes), every divisor with N ≥ 2(4|τ| + 2)², of which 38,442 walls with 6|τ|qD² > m and 4,164
in the translation case: 0 failures. `w3b`: 450 moduli constructed so that 4τqD (resp. τqD) is ≡ a small non-zero w
modulo N with D ≈ √m (the case r > 1): 72,000 walls, 0 failures; the control (plain pairs (2, 6), (1, 3) at the same
walls) fails at 19 of 60,000 walls of the small moduli, so the scaling by r is needed.]

**Remarks.** (1) For 6|τ|qD² ≤ m and qD ≥ 2 one has |ω| ≥ min(4|τ|qD, N − 4|τ|qD) ≥ min(8|τ|, N/3) ≥ a, so r = 1
(the last step, N/3 ≥ a, needs N ≥ 12|τ|(1 + 1/m), which N ≥ 2(4|τ| + 2)² gives; 6|τ|qD² ≤ m alone does not):
Proposition 6 contains Corollary 5(b) for N ≥ 2(4|τ| + 2)². For q·D = 1 (and 8|τ| ≤ m), ω = 4τ, |ω| < a, r = 2 (pairs
c ∓ 2, c ∓ 6), and ω′ = τ, r′ = 3 (pairs (s ∓ 3)/2, (s ∓ 9)/2): λ_I = 12, λ_H = 9. (2) (A heuristic, not proved
and not used.) The hypothesis on N cannot be dropped altogether: for N ≤ 8|τ| every residue is "small" and no pair
is forced. (3) In (ii) the walls are
translates of each other: this is the mechanism of XII-2 Lemma Q (square factors), here for any N | 4τqD.

**Proposition 7 (end bound from a set of walls).** Let 𝒮 ⊂ ℤ and λ ≥ 0 be such that for every s ∈ 𝒮 there are two
distinct integers k, k′ ∈ [(s − λ)/2, (s + λ)/2] with Z(k) = Z(k′), and suppose every set of Γ consecutive integers
contains an element of 𝒮. Then Z is injective on no set of more than **Γ/2 + λ** consecutive integers; hence
**J(x) ≤ Γ/2 + λ and K(x) ≤ Γ/2 + λ + 6.**

*Proof.* Let I = [k₀, k₁] with n_I = k₁ − k₀ + 1 > Γ/2 + λ. The integers s with 2k₀ + λ ≤ s ≤ 2k₁ − λ number
2n_I − 1 − 2λ ≥ Γ (as 2n_I ≥ Γ + 2λ + 1), so one of them is in 𝒮, and its two positions lie in I. Then (E). ∎

With Proposition 6: λ = 6r·qD for type I walls, 3r′·qD for type H walls, the larger of the two for both.
[`w4`: against exact ends, see §9: 140,260 digit records, 0 violations, equality up to the additive constant in nine
classes.]

## 4. The walls of a class digit

From now on x is a digit with **Q·X = g·m·A + ϵ·g·u**, Q ≥ 1, g ≥ 1, u ≥ 1 integers, ϵ = ±1 (for a class
(g; Q; |τ|) of [S]: g = gcd(x², m), u = |τ|/g, gcd(Q, A) = 1). The relation is (q, τ, ζ) = (Q, ϵgu, gA), and

 E(s) = g·Y(s), **Y(s) := ϵ·u·(s − 1) + 2A.**

**Lemma 8 (wall sets).** Let D | m, N = m/D, **N₀ := N/gcd(N, g)**.
(I) An even s = 2c is a wall iff N₀ | ϵu(2c − 1) + 2A. These c exist iff gcd(2u, N₀) | 2A − ϵu, and then they form one
class modulo N₀/gcd(2u, N₀).
(H) If Q·D is odd, an odd s = 2e + 1 is a wall iff N₀ | ϵu·e + A. These e exist iff gcd(u, N₀) | A, and then they form
one class modulo N₀/gcd(u, N₀).
Consequently:
(a) if gcd(N₀, 2u) = 1: the type I centres c form one class modulo N₀; if moreover Q·D is odd, the walls of both types
together are exactly the integers s with N₀ | Y(s), one class modulo N₀;
(b) if Q·D is odd and gcd(N₀, u) = 1: the type H walls are one class of s modulo 2N₀;
(c) if u ≡ 2 (mod 4) and N₀ = 2^n·N₁ with n ≥ 2, N₁ odd, gcd(N₁, u) = 1: if **A is odd**, the type I centres form one
class modulo N₀/4; if **A is even** and Q·D is odd, the type H walls are one class of s modulo N₀.

*Proof.* N | g·Y ⟺ N₀ | Y (N/gcd(N, g) is prime to g/gcd(N, g)); this is (I), and the solvability of the linear
congruence 2ϵu·c ≡ ϵu − 2A (mod N₀) is standard. (H): for s = 2e + 1, Y(s) = 2(ϵue + A), and 2N | 2g(ϵue + A) ⟺
N | g(ϵue + A) ⟺ N₀ | ϵue + A. (a): N₀ is odd and prime to u; for odd s, N₀ | ϵue + A ⟺ N₀ | Y(s). (b) is (H).
(c): gcd(2u, N₀) = 4 and 4 | 2A − ϵu = 2(A − ϵu/2) iff A is odd (u/2 is odd); gcd(u, N₀) = 2 divides A iff A is
even, and then e runs over a class modulo N₀/2, s over a class modulo N₀. ∎

## 5. Law B′

**Theorem B′.** Let x, Q, g, u, ϵ, A be as in §4, τ = ϵgu, D | m, N = m/D ≥ 2(4|τ| + 2)², N₀ = N/gcd(N, g), and
λ_I := 6·r·Q·D, λ_H := 3·r′·Q·D with the integers r ≤ 4|τ| + 1, r′ ≤ 2|τ| + 1 of Proposition 6 for (Q, τ, D).
Let B be:
- (i) N₀ + λ_I, if gcd(N₀, 2u) = 1;
- (ii) N₀/2 + max(λ_I, λ_H), if gcd(N₀, 2u) = 1 and Q·D is odd;
- (iii) N₀ + λ_H, if gcd(N₀, u) = 1 and Q·D is odd;
- (iv) N₀/4 + λ_I, if u ≡ 2 (mod 4), 4 | N₀, gcd(N₀, u) = 2 and A is odd; N₀/2 + λ_H, if u ≡ 2 (mod 4), 4 | N₀,
  gcd(N₀, u) = 2, A is even and Q·D is odd.

Then Z is injective on no set of more than B consecutive integers, and **J(x) ≤ B, K(x) ≤ B + 6.**

*Proof.* Proposition 7 with the walls of Lemma 8 and the spans of Proposition 6: (i) type I walls, s in one class
modulo 2N₀, Γ = 2N₀; (ii) both types, Γ = N₀; (iii) type H, Γ = 2N₀; (iv) type I with c modulo N₀/4, Γ = N₀/2, resp.
type H with Γ = N₀. ∎

**Law B′, as a function of g, Q, τ and the divisors of m/g.** For D | m/g we have g | N, N₀ = (m/g)/D, and (i), (ii)
read:

> **E(x) ≤ min over the divisors D of m/g with gcd((m/g)/D, 2u) = 1 and m/D ≥ 2(4|τ| + 2)² of
> (m/g)/D · θ(Q·D) + 6·(4|τ| + 1)·Q·D + 6, θ = ½ if Q·D is odd, θ = 1 otherwise.**

In the range 6|τ|QD² ≤ m, Q·D ≥ 2 the factor 4|τ| + 1 is 1 (r = 1), and for Q·D = 1 it is 2. The other divisors of
m, and the cases (iii), (iv), are covered by Theorem B′ itself; in general the bound is Γ/2 + λ with Γ the largest gap
of the wall set of Lemma 8, which depends on A through the two solvability conditions. This is the bound that
`tests/wl.py` (`wall_bound`, `law_Bp`) evaluates.

**What the law says on the classes** (all confirmed on the exact data, §9): at m = G·P, D = 1 or D | G:
(4; 1; 8), (4; 1; 16) at 4P: m/8 (ii); (4; 1; 8) at 8P: m/8 ((i) with D = 2), and m/16 when A is even (Lemma 8 with
D = 1, N₀ = 2P: both types are then solvable and together form one class modulo P); (3; 1; 9) at 3P: m/6 (ii);
(5; 1; 25) at 5P and 10P: m/10 (ii), (i); (6; 1; 36) at 6P: m/12 (ii, D = 3); (7; 1; 49) at 7P: m/14 (ii);
(8; 1; 64) at 8P: m/16 (ii); (9; 1; 27) at 9P: m/18 (ii); (9; 2; 27) at 9P: m/9 (i); (9; 1; 27) at 9·2^e: m/9 (iii).
The exact ends of the data reach 0.98–1.00 of these bounds (§9), except for (3; 1; 9) at 3P (0.81: there Law A,
m/9, binds), (7; 1; 49) at 7P (0.965) and (8; 1; 64) at 8P (0.94).

## 6. Theorem L

Notation for a class c = (g; Q; |τ|): u = |τ|/g, r₀ = 4|τ| + 1, N_min = 2(4|τ| + 2)², Π = the set of primes dividing
2τ, and

 **H\*(c) := 660·r₀·Q/g + 60.**

For an integer m: S = S_c(m) the largest divisor of m composed of primes of Π, H = m/S; e = v₂(m), f = v₃(m).
Values (`tests/ledger.out`): H\* = 8,200 for (3; 1; 9); 5,505, 10,785, 21,510 for (4; 1; 8), (4; 1; 16), (4; 2; 16);
18,634.3 for (7; 1; 49); 8,053.3, 15,973.3, 16,046.7, 31,886.7, 24,040 for (9; 1; 27), (9; 1; 54), (9; 2; 27),
(9; 2; 54), (9; 3; 27); 10,950, 22,500, 13,392, 16,010, 21,262.5 for (2; 1; 8), (2; 4; 4), (5; 1; 25), (6; 1; 36),
(8; 1; 64). In every class g·H\* ≥ N_min.

**Theorem L (single long ends).** Let **m ≥ 2·10¹⁷**, 5 ∤ m, m ≢ 2 (mod 4), and let 1 ≤ x ≤ m − 1 have
J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉. Then g = gcd(x², m) ∈ {3, 4, 7, 9}, x belongs to a class of the following table and
m has one of the shapes listed for it (P denotes a prime; then P ≥ m/9 > 2·10¹⁶):

| class of x | shapes of m that the proof does not exclude |
|---|---|
| (3; 1; 9) | 3P; 3·2^e |
| (4; 1; 8) | 4P; 8P; 2^e (and then A is even) |
| (4; 1; 16) | 4P |
| (4; 2; 16) | 4P; 8P; 2^e·H with e ≥ 4, H odd, H ≤ 21,510 |
| (7; 1; 49) | 7·2^e |
| (8; 1; 64) | none |
| (9; 1; 27), (9; 3; 27) | 9·2^e; 3^f·W with f ≥ 3, 3 ∤ W, W ≤ 2,688 |
| (9; 1; 54) | 3^f·W, 3 ∤ W, with (4 \| W, W ≤ 10,560) or (W odd, f ≥ 3, W ≤ 15,973) |
| (9; 2; 27) | 9P; 2^e·3^f·H with f ≥ 2, (e, f) ≠ (0, 2), gcd(H, 6) = 1, H ≤ 16,046 |
| (9; 2; 54) | 9P; 3^f·W, 3 ∤ W, with (4 \| W, W ≤ 10,560) or (W odd, f ≥ 3, W ≤ 31,886) |

*Remark (not sharp at one entry; reading A).* The entry 8P of (4; 1; 8), and Proposition M at 8P, over-include: if A
is even, D = 1 (N₀ = 2P, u = 2, Q·D = 1) makes both wall types solvable by Lemma 8 (I), (H), with type H centres
e ≡ c + (P − 1)/2 (mod P) for the type I centres c, so the walls of both types together are one class of s modulo P;
Proposition 7 with Γ = P, λ = 12 gives both ends ≤ m/16 + 18 < m/10. So at 8P only A odd can give a long end. This
goes through Proposition 7 directly (gcd(N₀, 2u) = 2, so it is none of the cases (i)–(iv) of Theorem B′). The table
is an implication and stays as stated.

In particular **m ∈ {3P, 4P, 8P, 9P}, or m is heavy-smooth**, where I call m *heavy-smooth* if

 **m₆ := m / (2^{v₂(m)}·3^{v₃(m)}) ≤ 31,886.**

(All the non-G·P shapes of the table are of one of the three forms (α) 2^e·H′, e ≥ 4, H′ odd ≤ 21,510;
(β) 3^f·W, f ≥ 2, 3 ∤ W, W ≤ 31,886; (γ) 2^e·3^f·H, f ≥ 2, gcd(H, 6) = 1, H ≤ 16,046; each has m₆ ≤ 31,886.)

**Theorem L₀ (the wall part, without [S]).** Let m ≥ 1.02·10¹⁰ and let x be a digit with Q·x³ = g·m·A + τ,
g = gcd(x², m), gcd(Q, A) = 1, (g; Q; |τ|) one of the 15 classes. If x has a long end, then (class, m) is in the
table of Theorem L, or in its complement below (Theorem L⁺) when 5 | m or m ≡ 2 (mod 4).

**Theorem L⁺ (no congruence conditions).** Let m ≥ 2·10¹⁷ and let a digit have a long end. Then
**m = G·P with P prime and G ∈ {2, 3, 4, 5, 6, 8, 9, 10}, or m₆ ≤ 31,886.** The additional (class, shape) pairs when
5 | m or m ≡ 2 (mod 4): (2; 1; 8): 2P; (2; 4; 4): 2P, 6P, 10P; (3; 1; 9): 6P; (5; 1; 25): 5P, 10P, 5·2^e;
(6; 1; 36): none; the classes with g = 9 at m ≡ 2 (mod 4): only m = 2·3^f·H with H ≤ H\* (not refined further).

### Proof

Let x have a long end. By [S](b) g ≥ 2, and by [S](a) x is in one of the 15 classes; fix Q, A, τ = ϵgu.

**Step 0 (which m carry which class).** v_p(g) = min(2v_p(x), v_p(m)) for every prime p. Hence: g = 2 ⟹ v₂(m) = 1;
g = 3 ⟹ v₃(m) = 1; g = 4 ⟹ v₂(m) ≥ 2; g = 5 ⟹ v₅(m) = 1; g = 6 ⟹ v₂(m) = v₃(m) = 1; g = 7 ⟹ v₇(m) = 1;
g = 8 ⟹ v₂(m) = 3; g = 9 ⟹ v₃(m) ≥ 2. So under 5 ∤ m and m ≢ 2 (mod 4): g ∈ {3, 4, 7, 8, 9}. Moreover **the class
(4; 1; 16) needs v₂(m) = 2**: if v₂(m) ≥ 3 and g = 4 then v₂(x) = 1, v₂(X) = 3, but v₂(4mA ± 16) = 4. And g | S
(the primes of g are in Π).

**Step 1 (the general exclusion).** *If H has a divisor h with S·h ≥ 11 and H/h > H\*, then x has no long end.*
Take D = (S/g)·h. Then N = m/D = g·H/h, gcd(N, g) = g (H is prime to g), N₀ = H/h is prime to 2τ, hence to 2u, and
N > g·H\* ≥ N_min. By Theorem B′(i), with y := H/h and σ := S·h,

 J(x), K(x) − 6 ≤ y + 6r₀Q·(S/g)·h = y + c₁·σ, c₁ := 6r₀Q/g, and m/10 = σ·y/10.

Now y + c₁σ + 6 < σy/10 ⟺ y(σ − 10) > 10c₁σ + 60, and for σ ≥ 11, y > H\* = 110c₁ + 60:
y(σ − 10) − 10c₁σ − 60 > (110c₁ + 60)(σ − 10) − 10c₁σ − 60 = (100c₁ + 60)(σ − 11) ≥ 0. So both ends are < m/10. ∎

**Step 2 (what remains after Step 1).** Suppose no such h exists.
(a) If S ≥ 11: h = 1 gives H ≤ H\*.
(b) If S ≤ 10: H = m/S ≥ 2·10¹⁶ > 1. Let p₁ be the least prime factor of H. Then S·p₁ ≥ 11 in the classes with
g ≥ 3: p₁ ≥ 3, and S ≥ 4 unless g = 3, S = 3, where 3 ∈ Π and p₁ ≥ 5. So H/p₁ ≤ H\*. If H ≠ p₁ then
p₁ ≤ H/p₁ ≤ H\*, H ≤ H\*², m ≤ 10·H\*² ≤ 1.017·10¹⁰, a contradiction. So **H = P is prime and m = S·P, S ≤ 10.**
(For g = 2, S = 2: h must be ≥ 6; see Step 6.)

**Step 3 (the shapes S·P).** S is the Π-part of m and g | S, S ≤ 10, with the constraints of Step 0 and (in Theorem
L) 5 ∤ m, m ≢ 2 (mod 4): class (3; 1; 9): S = 3; g = 4: S ∈ {4, 8} ((4; 1; 16): S = 4); (7; 1; 49): S = 7;
(8; 1; 64): S = 8; g = 9: S = 9.

**Step 4 (half-integral walls with D = 1).**
- **(8; 1; 64): never.** m = 8·M′ with M′ odd. D = 1, N = m, N₀ = m/8 is odd, prime to 2u = 16; Q·D = 1. Theorem
  B′(ii) with r = 2, r′ = 3 (Remark (1)): both ends ≤ m/16 + 12 + 6 < m/10 (m > 480; N = m ≥ N_min = 133,128).
- **(7; 1; 49) for odd m: never.** D = 1, N₀ = m/7 is prime to 14 (v₇(m) = 1, m odd). Both ends ≤ m/14 + 18 < m/10.
  In particular **m = 7P is excluded.**
- **g = 9 with Q odd ((9; 1; 27), (9; 1; 54), (9; 3; 27)) for odd m with v₃(m) = 2: never.** D = 1, N₀ = m/9 is prime
  to 6, hence to 2u ∈ {6, 12}; Q·D = Q ∈ {1, 3}. Both ends ≤ m/18 + 12 + 6 (Q = 1), ≤ m/18 + 18 + 6 (Q = 3: q·D = 3,
  r = r′ = 1), both < m/10. In particular at m = 9P only the classes with Q = 2 remain.

With Steps 1–3 this gives the G·P entries of the table: 3P for (3; 1; 9); 4P and 8P for the classes with g = 4 (4P
only for (4; 1; 16)); 9P for (9; 2; 27), (9; 2; 54); nothing at 7P and nothing for (8; 1; 64).

**Step 5 (the heavy family: S ≥ 11 and H ≤ H\*).** Here m ≥ 2·10¹⁷ and H ≤ H\* < 3.2·10⁴.
- **(3; 1; 9)**: S = 3·2^e, e ≥ 2. If H > 1 let h = p₁ be its least prime factor (h ≥ 5), D = h (odd; Q·D odd).
  N = m/h, N₀ = N/3 = 2^e·H/h is prime to u = 3. Theorem B′(iii): ends ≤ m/(3h) + 3·19·h + 6 ≤ m/15 + 57H\* + 6 < m/10.
  So H = 1: **m = 3·2^e.**
- **(7; 1; 49)**, m even: S = 7·2^e. If H > 1: D = h = p₁ ≥ 3, N₀ = m/(7h) is prime to 7; (iii): ends ≤
  m/21 + 3·99·H\* + 6 < m/10. So **m = 7·2^e.**
- **(9; 1; 27), (9; 3; 27)** (u = 3, Q odd): m = 2^e·3^f·H. *f = 2:* if H > 1, D = h = p₁ ≥ 5: N = m/h,
  N₀ = N/9 = 2^e·H/h prime to 3; (iii): ends ≤ m/45 + 3·55·3·H\* + 6 < m/10, with H\* = 24,040, the larger value,
  that of (9; 3; 27) (ledger line 12). So H = 1: **m = 9·2^e.** *f ≥ 3:* put
  W = 2^e·H = m/3^f and D = 3^{f−2} (Q·D odd), N = 9W, N₀ = W prime to 3. If W ≥ 2,689 then N ≥ N_min = 24,200 and by
  (iii) ends ≤ W + 3·55·Q·3^{f−2} + 6 < W·3^f/10 = m/10 (it suffices that W·17/30 > 165Q + 2, as
  3^f/10 − 1 ≥ 3^{f−2}·17/30 for f ≥ 3). So **W ≤ 2,688.**
- **(4; 1; 8)** (u = 2): m = 2^e·H, e ≥ 4, H odd. *A odd:* D = 1, N₀ = m/4 = 2^{e−2}·H, 4 | N₀, gcd(N₀, u) = 2.
  Theorem B′(iv): ends ≤ m/16 + 12 + 6 < m/10. *A even, H > 1:* D = h = p₁ ≥ 3 (Q·D odd), N₀ = m/(4h), 4 | N₀;
  (iv): ends ≤ m/(8h) + 3·17·h + 6 ≤ m/24 + 51H\* + 6 < m/10. So A is even and H = 1: **m = 2^e.**
- **(4; 1; 16)**: no heavy case (Step 0: S = 4).
- **(9; 1; 54), (9; 2; 54)** (u = 6 ≡ 2 mod 4) with 4 | m: W = m/3^f = 2^e·H, D = 3^{f−2}, N = 9W, N₀ = W, 4 | N₀,
  gcd(N₀, 6) = 2. If W ≥ 10,561 then N ≥ N_min = 95,048. For (9; 2; 54), A is odd (gcd(Q, A) = 1): (iv) gives ends ≤
  W/4 + 6·217·2·3^{f−2} + 6 < m/10. For (9; 1; 54): A odd: W/4 + 6·217·3^{f−2} + 6; A even (Q·D odd): W/2 +
  3·109·3^{f−2} + 6; both < W·3^f/10 for every f ≥ 2. So **W ≤ 10,560** when 4 | m. For odd m: Step 4 if f = 2;
  otherwise only Step 2(a): W = H ≤ H\*.
- **(4; 2; 16), (9; 2; 27)**: Step 2(a) only (Q is even, so there are no type H walls; for (9; 2; 27) u is odd, so a
  type I wall needs N₀ odd).

Collecting Steps 2–5 gives the table. The three forms (α), (β), (γ): (4; ·; ·): 2^e·H with H odd ≤ 21,510;
3·2^e, 7·2^e, 9·2^e and 2^e are of the form (α) for e ≥ 4 (and e ≤ 3 is impossible at this size); the others are
(β) or (γ). ∎

**Step 6 (Theorem L⁺; the classes with 5 | m or m ≡ 2 (mod 4)).** Steps 1, 2(a) hold for every class. (2; 1; 8)
(v₂(m) = 1, m = 2H, Π = {2}): if H is not prime let h be its least prime factor (h ≥ 3), D = h (Q·D odd),
N₀ = N/2 = H/h odd; Theorem B′(ii): ends ≤ m/(4h) + max(λ_I, λ_H) + 6 ≤ m/12 + 6·33·h + 6 with h ≤ √H, < m/10. So
m = 2P. (2; 4; 4) (m = 2H, H odd, H\* = 22,500): Step 1 needs 2h ≥ 11, so H ∈ {P, 3P, 5P}: m = 2P, 6P, 10P. In
full: if H has a prime factor p ≥ 7 with H/p > H\*, take h = p. Otherwise every prime factor of H is 3, 5, or
≥ H/H\*, and there is at most one of the last kind counted with multiplicity (two would give H ≥ (H/H\*)², but
H > H\*²); so H = 3^i·5^j·P′^{0 or 1}. If 3^i·5^j ∉ {1, 3, 5}, then 9, 15 or 25 divides H; take h ∈ {9, 15, 25}:
2h ≥ 11 and H/h ≥ H/25 > H\*. If P′ is absent, 3^i·5^j = H ≥ 10¹⁷ is not 1, 3 or 5 and the same h works. So
H ∈ {P, 3P, 5P}. (The two size facts H > 25·H\* and H > H\*² = 5.0625·10⁸ hold already for H ≥ 5.1·10⁹, i.e. at the
threshold of Theorem L₀.)
(3; 1; 9) with v₂(m) = 1: S = 6, Step 2(b) (S·p₁ ≥ 30): m = 6P. (5; 1; 25): S = 5·2^e; e = 0: 5P; e = 1: 10P; e ≥ 2:
heavy, and if H > 1, D = p₁ (odd), N₀ = m/(5p₁) prime to u = 5, (iii): ends ≤ m/15 + 3·51·H\* + 6 < m/10; so
m = 5·2^e. (6; 1; 36): m = 6H; D = 3, N = 2H, N₀ = H prime to 12, Q·D = 3 odd; (ii) with r = r′ = 1: ends ≤
m/12 + 18 + 6 < m/10: never. (7; 1; 49) with v₂(m) = 1: S = 14, Step 2(a): H ≤ H\*, i.e. m = 14H < 2.7·10⁵,
impossible. g = 9 with v₂(m) = 1: Step 2(a) only. In every case m is G·P
with G ∈ {2, …, 10} ∖ {7}, or m₆ ≤ 31,886 (5·2^e has m₆ = 5). ∎

**Proof of Theorem L₀.** Steps 0–6 use [S] only to put x in a class. The sizes used (§10): m > 10·H\*² (Step 2(b));
N ≥ N_min wherever Theorem B′ is applied (Step 1: N > g·H\*; Steps 4–6: N ≥ m/H\* or N = 9W); and the final
inequalities of Steps 4–6, which hold from m = 1.53·10⁸. All hold for m ≥ 1.02·10¹⁰. ∎

**Proposition L′ (sharper constants in the heavy family).** In the table of Theorem L the bounds on H and W can be
lowered to: **H ≤ 2,177 for (4; 2; 16); H ≤ 2,688 for (9; 2; 27); W ≤ 10,560 for (9; 1; 54) and (9; 2; 54) in both of
their cases** (the other rows are unchanged). So the three forms become (α′) 2^e·H′, e ≥ 4, H′ odd ≤ 2,177;
(β′) 3^f·W, 3 ∤ W, W ≤ 10,560; (γ′) 2^e·3^f·H, f ≥ 2, gcd(H, 6) = 1, H ≤ 2,688; and **in Theorems L, L₀, L⁺, P and in
Corollary 12 the number 31,886 can be replaced by 10,560** (heavy-smooth: m₆ ≤ 10,560).

*Proof.* H\* was computed for the worst case σ = S·h = 11 of Step 1. In the heavy family (Step 2(a): S ≥ 11,
H ≤ H\*) one has S = m/H ≥ 1.02·10¹⁰/31,887 > 110. Apply Step 1 with h = 1: D = S/g, N = g·H, N₀ = H, σ = S, y = H.
It needs N ≥ N_min, i.e. H ≥ N_min/g, and y(σ − 10) > 10c₁σ + 60; for σ ≥ 110, 10c₁σ/(σ − 10) ≤ 11c₁ and
60/(σ − 10) ≤ 0.6, so H > 11c₁ + 0.6 suffices. Hence a long end forces
**H ≤ H\*\* := max(⌈N_min/g⌉ − 1, ⌊11c₁ + 0.6⌋)**: 962 for (3; 1; 9); 577 for (4; 1; 8); 2,177 for (4; 2; 16); 11,201 for
(7; 1; 49); 2,688 for (9; 1; 27), (9; 2; 27), (9; 3; 27); 10,560 for (9; 1; 54), (9; 2; 54) (the first term of the
maximum is the larger in every class: the crude N_min of Proposition 6 is what binds). Steps 4 and 5 are unchanged;
they reduce (3; 1; 9), (4; 1; 8), (7; 1; 49) to H = 1 as before, and for the classes with |τ| = 54 the bound of Step 5
(W ≤ 10,560 when 4 | m) now also holds for odd m (W = H ≤ H\*\*). ∎
[`t6_table.py … sharp`: the same test as for Theorem L with these constants, at m ≈ 2·10¹⁷ and ≈ 1.02·10¹⁰, with
extra moduli around the new thresholds: 61,190 + 60,324 cases, 0 failures.]

**The part of Law A.** Law A (the square–cube law of XII-15) enters only through [S]: at the bar 1/10 it is what
reduces the 36 classes allowed by 2Q + |τ|/g ≤ 10 to the 15 (XII-15 Proposition 7). Everything after that is Law B′
(cube–cube). Law A for a general α (not proved, O5) would only sharpen bounds at shapes that stay in the list
(m/9 instead of m/6 for (3; 1; 9) at 3P); it cannot remove a shape, because at 3P, 4P, 8P, 9P the long ends exist.

**What the proof cannot exclude, and why.** (1) m = 3P, 4P, 8P, 9P: the long ends are real (m/9, m/8, m/8, m/9).
(2) Heavy-smooth m: to make N₀ prime to 2u the whole Π-part of m must go into D, and then N₀ | H is too small to
carry a wall (N ≥ N_min fails or the span 6r₀QD exceeds m/10); with a smaller D the centre congruence has the
solvability conditions of Lemma 8, which depend on A modulo powers of 2 and 3. Where one of the two types is
solvable for either parity of A (u ≡ 2 mod 4) or always (u odd, type H), Step 5 uses it; what is left is exactly:
2^e, 3·2^e, 7·2^e, 9·2^e (no usable wall closer than m/8, m/3, m/7, m/9); 3^f·W with W small (N₀ would have to be
prime to 3); and the classes with Q even, where type H does not exist ((4; 2; 16): data say m/16, a different
mechanism; (9; 2; 27), (9; 2; 54)). The exact data (XII-15 exp2) have long ends in this family only at m = 2^i·3^j.
(3) At 5 | m the bound m/10 + O(1) of (5; 1; 25) at 5P, 10P is above ⌈m/10⌉ by the additive constant; the data stay
3 below. These bases have no nice number anyway ([V]).

## 7. Theorem P and conjecture 12 above 2·10¹⁷

An *end-passing pair* is a pair of digits a ≠ c, 1 ≤ a, c ≤ m − 1, with K(a) + J(c) ≥ L.

**Theorem P.** Let m ≥ 2·10¹⁷. If base m + 1 has an end-passing pair, then m = G·P with P prime and
G ∈ {2, 3, 4, 5, 6, 8, 9, 10}, or m₆ ≤ 31,886. If moreover 5 ∤ m and m ≢ 2 (mod 4): G ∈ {3, 4, 8, 9}, and the digit
with the longer end is in the table of Theorem L.

*Proof.* L ≥ (m + 1)/5, so max(K(a), J(c)) ≥ L/2 > m/10; an integer > m/10 is ≥ ⌈m/10⌉. Theorem L⁺, resp. L. ∎

The data (XII-15 exp1, exp2) have pairs at G ∈ {3, 4, 6, 8, 9} only; G = 2, 5, 10 are not excluded by this proof (the
wall bounds there are m/4 and m/2 for the two classes with g = 2, and m/10 + 18 for (5; 1; 25)). **The bar 1/10 is all
that this statement needs.**

**Proposition M (the longest end at the four shapes; from Theorem L and Theorem B′).** Let m ≥ 2·10¹⁷, 5 ∤ m,
m ≢ 2 (mod 4), P prime. Every digit 1 ≤ x ≤ m − 1 of base m + 1 has
- m = 8P: **J(x), K(x) ≤ m/8 + 30**;
- m = 9P: **J(x), K(x) ≤ m/9 + 18**;
- m = 3P: J(x), K(x) ≤ m/6 + 18;
- m = 4P: J(x), K(x) ≤ m/8 + 18 unless x is in the class (4; 2; 16), where only ≤ m/4 + 18 is proved.

*Proof.* A digit with an end ≥ ⌈m/10⌉ is in the table of Theorem L (the others have both ends < m/10). 8P: (4; 1; 8) with D = 2 (N = 4P, N₀ = P,
Q·D = 2, r = 1): Theorem B′(i) gives P + 12, and + 6 for K; (4; 2; 16) with D = 2 (Q·D = 4, r = 1): P + 24, + 6.
9P: (9; 2; 27), (9; 2; 54) with D = 1 (N₀ = P, Q·D = 2, r = 1): P + 12, + 6. 3P: (3; 1; 9) with D = 1 (Q·D = 1, r = 2,
r′ = 3): (ii) gives P/2 + 12, + 6. 4P: (4; 1; 8), (4; 1; 16) with D = 1: (ii): P/2 + 12, + 6; (4; 2; 16) with D = 1
(Q·D = 2, r = 1): (i): P + 12, + 6. (For Q·D ≥ 2, |4τQD| ≥ 4|τ|b/m and N is huge, so r = 1; for Q·D = 1, r = 2 and
r′ = 3 by Remark (1) of §3, so λ_I = 12 ≥ λ_H = 9.) ∎

So in an end-passing pair the shorter end is ≥ L − E_max: **≥ 3m/40 − 30 at 8P, ≥ 4m/45 − 18 at 9P**, ≥ m/30 − 18
at 3P (4m/45 − O(√m) would follow from Law A, O5), and nothing at 4P because of (4; 2; 16) (O2).

**What a finer pair theorem would need (not done).** To describe *both* digits of a pair at m = G·P one needs the
second digit's class. By Proposition M the bar needed for the second digit is **3m/40 − 30 at 8P, not ⌈3m/40⌉**:
Theorem S′ of XII-15 (non-unit digits, exactly at 3m/40, m ≥ 10²⁰) does not literally apply there; its ledger would
have to be re-run at a bar α < 3/40 (e.g. 0.0749). At 9P the bar 4m/45 − 18 is above 3m/40, so S′ applies to a
non-unit second digit from 10²⁰. **Unit digits at any bar below 1/10 are not treated anywhere** (item O4). For a
non-unit partner in one of the 25 classes of S′, Theorem B′ applies verbatim (it is stated for any Q, g, u). None of
this is needed for the next corollary, because at m = G·P the pair problem is already settled by the cofactor
theorems.

**Corollary 12.** Let b be a base with **m = b − 1 ≥ 2·10¹⁷ and m₆ > 31,886** (m not heavy-smooth). Then base b has
no nice two-run number. More precisely the conclusion holds for every m ≥ 2·10¹⁷ that is not of one of the forms
(α), (β), (γ) of Theorem L.

*Proof.* Let n = [a]^u[c]^v be nice. By [V], 5 ∤ m and m ≢ 2 (mod 4). By [C12], u ≤ K(a), v ≤ J(c), u + v = L > m/5,
J(0) = 0, J(m) ≤ 1, K(m) = 2. c = 0 is impossible (v ≥ 1). If a = m then u ≤ 2, v ≥ L − 2 > m/10, c ∉ {0, m}, and
J(c) ≥ ⌈m/10⌉ with 1 ≤ c ≤ m − 1. If c = m then v ≤ 1 and K(a) ≥ L − 1 > m/10 with 1 ≤ a ≤ m − 1. Otherwise
1 ≤ a, c ≤ m − 1 and K(a) + J(c) ≥ L. In every case some digit 1 ≤ x ≤ m − 1 has a long end. By Theorem L, m = G·P
with P prime, G ∈ {3, 4, 8, 9} (m is not heavy-smooth), and P = m/G ≥ 2.2·10¹⁶. Then base m + 1 has no nice two-run
number by [C3] (G = 3, P ≥ 44,184,955), [C4] (G = 4, P ≥ 4,000,000), [C8] (G = 8, P ≥ 2,000,000), [C9] (G = 9,
P ≥ 4,775,437): a contradiction. ∎

By Proposition L′ the corollary holds as soon as m₆ > 10,560, and more precisely for every m ≥ 2·10¹⁷ that is not
of one of the forms (α′), (β′), (γ′).

**The thresholds.** Each cofactor theorem starts below 4.5·10⁷, and Theorem L hands over only P ≥ 2.2·10¹⁶: nothing
is left between them. G = 6 does not occur (6P ≡ 2 mod 4: [V]); G = 7 does not occur (Step 4; independently C12.33
covers 7P ≥ 1.6·10⁷); G = 2, 5, 10 do not occur ([V]); cofactors G ≥ 11 do not occur at all (Step 1). **What is used:**
[C12]; [X5.1]; [S] (a), (b); [V]; [C3], [C4], [C8], [C9]; and §§3–6 of this text. Not used: Theorem U, Theorem S′,
XII-15 §13. No computation is made here; the cited results contain their own finite computations (the table of
[S](b); the exceptional digits of [C3] and [C9]; the witnesses of Theorem E for M < 6.6·10⁸), which I did not
re-check.

**What Corollary 12 leaves for conjecture 12.** (1) m < 2·10¹⁷ (the threshold is that of [S](b); the walls need
only 10¹⁰). (2) Heavy-smooth m ≥ 2·10¹⁷: the forms (α′), (β′), (γ′) of Proposition L′. Inside them the rows 2^e (e ≥ 24), 3^e (e ≥ 16),
4·3^j (j ≥ 14), 9·2^i (i ≥ 21), 3·2^i (i ≥ 23) are settled by the contributed proofs C12.35–C12.41, and everything
with b − 1 ≥ 10^72,000 by the contributed uniform bound; the rest of (α′), (β′), (γ′) is open (O1).

## 8. Open items

- **O1. The heavy-smooth family**, exactly (with Proposition L′): (α′) m = 2^e·H′ (e ≥ 4, H′ odd ≤ 2,177), where the
  only classes left are (4; 2; 16) for every such m, (4; 1; 8) with A even at H′ = 1, (3; 1; 9) at H′ = 3, (7; 1; 49)
  at H′ = 7 and the g = 9 classes at 9 | H′; (β′) m = 3^f·W (3 ∤ W ≤ 10,560, for the classes with |τ| = 54; W ≤ 2,688
  for (9; 1; 27), (9; 3; 27) unless m = 9·2^e); (γ′) m = 2^e·3^f·H (H ≤ 2,688), class (9; 2; 27) only. The constants
  come from the crude N_min = 2(4|τ| + 2)² of Proposition 6 and have no significance.
  *What would close it:* for each (class, m) a wall whose solvability condition (Lemma 8) is met, i.e. a case analysis
  of A modulo 4 and 9 as in the row proofs C12.35–C12.41; or the coset laws. The data say long ends occur only at
  2^i·3^j there.
- **O2. The class (4; 2; 16).** Data: ends ≤ m/16 at 4P, 8P and 3/4 of the wall gap at G·P; no long end above
  m = 11,048. A proof of "ends ≤ m/16 + O(√m)" would remove this class from Theorem L (leaving 4P, 8P for (4; 1; 8),
  (4; 1; 16) only), would reduce (α) to m = 2^e, 3·2^e, 7·2^e, 9·2^e·…, and would give E_max ≤ m/8 + 18 at 4P, 8P.
  The walls cannot do it (Q even: no type H; the type I centres are P apart). Similarly (9; 2; 54) at 9P (no long end
  in the data; allowed here).
  *Correction (2026-12-18):* "ends ≤ m/16 at 4P, 8P" is not exact: exact ends exceed m/16 by up to about 2.3·√m (at
  m = 2,400,000,712 = 8P, K = m/16 + 1.715·√m). The law J, K < m/16 + 100√m is proved from m ≥ 10¹⁶ (contributed, pull
  request 64, checked twice: `contrib-checks/pr64/`; `EXPERIMENTS.md` C12.47).
- **O3. Below 2·10¹⁷.** Theorem L₀ holds from 1.02·10¹⁰ for class digits; what is missing is a classification of the
  digits with a long end (Theorem S) below 10¹⁶ (non-unit) and 2·10¹⁷ (unit). The exact runs reach 1.6·10⁷.
- **O4. A bar below 3/40, and unit digits at it** (for a description of both digits of a pair; not needed for
  Corollary 12).
- **O5. Law A for general α** (the square–cube bound α ≤ (g − 2Q)/|τ| + o(1)); proved in XII-15 at α = 1/10 and 3/40
  only; not used here. It is what bounds (3; 1; 9) at 3P by m/9 (the walls give m/6).
- **O6. 5 | m**: (5; 1; 25) at 5P, 10P (the wall bound is m/10 + 18, the data are below ⌈m/10⌉ from m = 10,391).
  Irrelevant for conjecture 12.
- **O7. An independent reading of this text**, and a recomputation of `tests/t6_table.py` (the case analysis) by
  other code.

## 9. Tests (exact integer or rational arithmetic; programs and outputs in `tests/`, eventeo outputs in `tests/ev1/` … `ev4/`)

| test | what | result |
|---|---|---|
| `w1_identities.py` → `w1.out`, `ev2/w1_big.out` | Lemma 1, Lemma 3 (and the parity of H), exact rationals; moduli prime, composite, smooth, 5 \| m, 7P; any representative τ; any D \| m; random (j₁, j₂) | 20,000 + 200,000 cases, 0 failures |
| `w2_criterion.py` → `w2_range_30_150.out`, `ev2/w2_range_150_330.out`, `ev1/w2_list.out` | Proposition 4 and Corollary 5 on exact cube digits: every digit, q ≤ 3, every divisor, both types, 11 pair choices | 0 walls without a collision where the criterion or Corollary 5 applies; Corollary 5's hypotheses always imply the criterion |
| `w2b_qD2.py` → `w2b.out` | the data form of [W-D] at q·D = 2, inside the end range, b ≤ 2,200 | **135 failures of 310,755 walls**; Corollary 5(b) holds at all of them |
| `w3_large.py`, `w3b_resonant.py` → `ev1/w3_large.out`, `ev1/w3b_big.out`, `ev1/w3b_small.out` | Proposition 6 at constructed slow digits: balanced semiprime cofactors, G·p₁·P, G·P², G·P³, 3–4 primes; the resonant case r > 1; the translation case | 90,912 + 72,000 walls, 0 failures; control (unscaled pairs in the resonant case) fails 19 times |
| `w5_rules.py` → `w5.out` | Proposition 6 wall by wall on small bases (every digit, q ≤ 3, every divisor, m from 30 to 259), with the rule (pairs (2r, 6r), (r, 3r) or translation) exactly as stated | 56,034 walls, 0 failures; whenever N ≥ 2(4\|τ\| + 2)² a rule exists |
| `w4_ends.py` → `ev1/w4_*.out` | Proposition 7 / Law B′ against **exact ends**: all digit records of XII-15 exp2 (every b ≤ 30,000; 5 \| m to 2·10⁵; long ends to 10⁶; families to 1.6·10⁷ incl. composite cofactors, 7P, smooth m, prime powers; 61,620 class digits with both ends) | 140,260 records, **0 violations**; 17,625 records have no wall at all; end/bound reaches 0.9998–1.0000 in (4; 1; 8) at 4P, 8P, 12P, 16P, 24P, (4; 1; 16) at 4P, (9; 1; 27) at 9P, 27P and 9·2^e, (9; 2; 27) at 9P, and 0.98–0.998 in (5; 1; 25) at 5P, 10P, (6; 1; 36) at 6P, (8; 1; 64) at 24P, (3; 1; 9) at 12P |
| `t6_table.py` → `t6.out`, `ev2/t6_2e17.out`, `ev3/t6_2e17_b.out`, `ev3/t6_1e10.out` | the case analysis of §6 at the size of the theorem: for 2,092 moduli per run (G·P for 42 values of G, G·P₁·P₂, G·p₁·P, G·P², 1,728 heavy patterns 2^e·3^f·H around every threshold, the 7-family), all compatible classes, both signs, random A with gcd(Q, A) = 1: the proof's own divisor D gives a bound < m/10 whenever the table excludes; the table and the proof agree | m ≈ 2·10¹⁷ and above: 55,318 + 110,595 + 55,402 cases, of which 192,203 excluded with the bound verified; m ≈ 1.02·10¹⁰ (Theorem L₀): 108,721 cases; **0 failures**. (A first run at 10¹⁰, kept as `ev2/t6_1e10_run1_table_bug_e1.out`, reported 75 mismatches, all for the classes with \|τ\| = 54 at m ≡ 2 (mod 4): the TEST's table was wrong there, the proof's answer "not excluded" was right; the table function was corrected and the run repeated.) |
| `t6_table.py … sharp` → `t6_sharp.out`, `t6_sharp_1e10.out` | the same for Proposition L′ (the proof's Step 1 with σ ≥ 110, the table with 2,177 / 2,688 / 10,560) | 61,190 + 60,324 cases, 0 failures |
| `t9_runs.py` → `ev4/t9.out` | Proposition 7 / Theorem B′ on **real digits of real bases above the threshold of Theorem L₀** (15 bases with m between 1.2·10¹⁰ and 1.6·10¹²; G·P₁·P₂ balanced, G·p₁·P, G·P²; digits 2, 3, 4, m − 1, …, m − 4, real class digits of (3; 1; 9), (4; 1; 16), (7; 1; 49), (9; 2; 27) built from cube roots, unit digits with q·x³ ≡ τ): the longest run of positions with distinct exact cube digits, from k = −1 down, from k = 2 up and at two random places, against the wall bound | 468 runs: **0 longer than the bound**; 22 undecided (cut at 2·10⁶ positions); largest run/bound 0.879 |
| `t7_data.py` → `t7.out` | the table of Theorems L, L⁺ against the exact long ends of the data (m ≤ 1.6·10⁷, far below the theorem's range: a test of the statement, not of the proof) | 80,625 long ends of digits in the 15 classes: 80,450 in the table; the 175 outside all have m ≤ 532 |
| `t8_lemma8.py` → `t8.out` | Lemma 8 by brute force: the wall sets from the definitions (N \| E(s), 2N \| E(s)) over a full period, against the solvability conditions and the moduli of (I), (H), (a), (b), (c) | 3,000 class data × every divisor: 33,505 non-empty type I sets, 7,973 type H, 1,620 cases of (c): 0 failures |
| `ledger.py` → `ledger.out` | §10 | all lines hold |

Half-integral centres are exercised in w1–w4 (type H) and are decisive in w4 (the best bound comes from walls of
both types for 51,838 records and from type H alone for 22,052, of the 122,635 records with a wall); composite
cofactors in w3, w4, t6; 5 | m in w4 (28,305 records) and t6; m = 7P in w4 (736 end records of the class (7; 1; 49)
at 7P, largest end/bound 0.965; 14P, 21P, 28P also) and t6.

**Not tested:** exact ends above 1.6·10⁷ (no program reaches there; t9 measures runs of distinct cube digits, which
bound the ends from above); the conclusion of Theorem L on all digits of a
base ≥ 2·10¹⁷ (out of reach; what is tested at that size is the arithmetic of the case analysis on synthetic
(class, A), and the wall lemmas on constructed slow digits).

## 10. LEDGER: every place where the size of m (or of a cofactor) is used

| # | where | inequality | least value |
|---|---|---|---|
| 1 | [S](a) (cited) | non-unit digits: the 15 classes | m ≥ 10¹⁶ |
| 2 | [S](b) (cited) | no unit digit has a long end | **m ≥ 2·10¹⁷ (binding for Theorems L, P, Corollary 12)** |
| 3 | Lemma 2, Proposition 4 | j₂·ε < 1 | implied by each hypothesis of Cor. 5 and by N ≥ N_min in Prop. 6 |
| 4 | Corollary 5(a) | q·D ≥ 3, 3D\|τ\|(qD + 2 + 2/m) ≤ m | as stated; m ≥ 15 |
| 5 | Corollary 5(b)–(e) | as stated | for a class digit with D = 1: m ≥ 1,153 at most (`ledger.out`) |
| 6 | Proposition 6 | N = m/D ≥ N_min = 2(4\|τ\| + 2)² (gives m > 4\|τ\|, 6rε < 1, r²\|ω\| ≤ N/2) | N_min ≤ 133,128 for the 15 classes (8,712 for g = 4; 24,200 and 95,048 for g = 9) |
| 7 | Step 1 | H/h > H\* = 660r₀Q/g + 60 and S·h ≥ 11; N > g·H\* ≥ N_min | H\* ≤ 31,886.7; g·H\* ≥ N_min in all 15 classes |
| 8 | Step 2(b) | H composite ⟹ m ≤ 10·H\*² | m > 1.0168·10¹⁰ |
| 9 | Step 4 | m/16 + 18 < m/10; m/14 + 18 < m/10; m/18 + 24 < m/10; N = m ≥ N_min | m ≥ 481; 631; 541; 133,128 |
| 10 | Step 5, (3; 1; 9) | m/15 + 57H\* + 6 < m/10 | m ≥ 14,022,181 |
| 11 | Step 5, (7; 1; 49) | m/21 + 297H\* + 6 < m/10 | m ≥ 105,656,515 |
| 12 | Step 5, (9; 1; 27), (9; 3; 27), f = 2 | m/45 + 495H\* + 6 < m/10 | m ≥ 152,997,506 |
| 13 | Step 5, the same, f ≥ 3 | W + 165Q·3^{f−2} + 6 < W·3^f/10 and 9W ≥ 24,200 | W ≥ 2,689 (every f ≥ 3) |
| 14 | Step 5, (4; 1; 8) | m/16 + 18 < m/10; m/24 + 51H\* + 6 < m/10 | m ≥ 481; 4,813,046 |
| 15 | Step 5, (9; 1; 54), (9; 2; 54), 4 \| m | W/4 + 1302Q·3^{f−2} + 6, W/2 + 327·3^{f−2} + 6 < W·3^f/10; 9W ≥ 95,048 | W ≥ 10,561 (every f ≥ 2) |
| 16 | Step 6 | (5; 1; 25): m/15 + 153H\* + 6 < m/10; (6; 1; 36): m/12 + 24 < m/10; (2; 1; 8): m/12 + 198√(m/2) + 6 < m/10 | m ≥ 61,469,461; 1,441; 7.1·10⁷ |
| 17 | Corollary 12 | P = m/G ≥ the thresholds of [C3], [C4], [C8], [C9] | P ≥ 44,184,955 suffices; P ≥ 2.2·10¹⁶ is given |

| 18 | Proposition L′ | S = m/H > 110 in the heavy family; H ≥ N_min/g and H > 11c₁ + 0.6 | m ≥ 110·31,887 = 3.6·10⁶; H\*\* ≤ 10,560 (11,201 for (7; 1; 49), which Step 5 reduces to H = 1) |

Lines 3–16 and 18 hold for every m ≥ 1.02·10¹⁰ (Theorem L₀). Lines 1, 2 are the only reason for 2·10¹⁷.

## 11. Where a referee should attack first

1. **Lemma 3 and Proposition 4**: the identity for u₁ − u₂ (in particular the term H/2 and its parity), and the
   signed interval argument. Everything else rests on them. (`w1`, `w2`.)
2. **Proposition 6, the case r > 1 and the translation case**: that the centred residue of r²·4τqD is r²ω
   (needs r²|ω| ≤ N/2) and the wrap cases in (ii).
3. **Lemma 8** (the reduction N | g·Y ⟺ N₀ | Y and the three solvability statements) and **Theorem B′(iv)**.
4. **Step 0** (v₂(m) = 2 for (4; 1; 16)) and **Step 2(b)** (S·p₁ ≥ 11; H prime).
5. **Step 5**, class by class: that the D chosen is odd where type H is used, that N₀ is as stated, and the final
   inequalities (ledger 10–15). `t6_table.py` re-does exactly this with the proof's own D on 55,000 synthetic cases;
   an independent implementation would be the best check.
6. **Corollary 12**: the exact statements of [C3], [C4], [C8], [C9] (I quoted `EXPERIMENTS.md`; [C3] is
   conditional on Theorem E of C12.15 for its hypothesis (H)), and of [S](b), whose threshold is the theorem's.
7. The definition of heavy-smooth (m₆ ≤ 31,886; ≤ 10,560 by Proposition L′) against the table: the three forms
   (α), (β), (γ), resp. (α′), (β′), (γ′).

## Revision of 2026-12-16 after two readings

Made by a reviser, finished 07:37 UTC, applying exactly the corrections that `READING-A.md` (gap G1, slips 1–5) and
`READING-B.md` (slips 1–3) ask for. No statement, threshold, table entry or ledger number changed. Exact checks:
`rev1216/verify.py` → `rev1216/verify.out` (all OK); the text before revision: `rev1216/PROOF-before-rev.md`.

- **Header:** old "No independent reading yet." → new "Checked by two independent readings … revised after them (last
  section)." (brief of the revision).
- **§1, cofactor theorems:** old 'each "written, checked twice"' → new 'checked three times (C12.13, C12.15, C12.16)
  or twice (C12.32, C12.34)'. Reading B slip 3. Verified against the labels in `EXPERIMENTS.md` (C12.13 "checked
  three times", C12.15 and C12.16 third readings 2026-12-15, C12.32/34 "checked twice"; reading B counted C12.16 as
  twice, but its entry records a third reading; the range-A addendum, not used here, was verified by separate code).
- **Corollary 5(a) proof:** old "4ε < 6ε ≤ 1." → new "4ε < 6ε ≤ 1 − |2Ω| < 1 (strict, as Lemma 2 needs j₂ε < 1)."
  Reading B slip 2. Verified: the hypothesis is 1 − |2Ω| ≥ 6ε and |2Ω| = 3ηqD > 0. (The old chain already gave
  4ε < 1; the change only makes the strict inequality explicit.)
- **Proposition 6 proof, type I:** old "r·|ω| ≥ a (if a/|ω| is not an integer, r|ω| > a; if it is, r|ω| = a + |ω|)"
  → new "r·|ω| > a (r = ⌊a/|ω|⌋ + 1 > a/|ω| always)". Reading A slip 1. Verified from the definition of r (and a =
  4|τ|(1 + 1/m) is never an integer for m > 4|τ|).
- **Proposition 6 proof, type H:** added the justification of 9a′ < (2|τ| + 3)²: 9a′ = 18|τ|(1 + 1/m) < 18|τ| + 4.5 <
  4τ² + 12|τ| + 9, since m > 4|τ| and 4τ² − 6|τ| + 4.5 has discriminant −36; at |τ| = 1, 9a′ < 22.5 < 25 (the route
  via 9(2|τ| + 1) = 27 fails). Reading B slip 1. Verified by hand and exactly for |τ| ≤ 5,000 at the worst m = 4|τ| + 1.
- **Remarks after Proposition 6, (1):** added that the step N/3 ≥ a needs N ≥ 12|τ|(1 + 1/m), given by
  N ≥ 2(4|τ| + 2)² and not by 6|τ|qD² ≤ m alone. Reading A slip 2. Verified: 2(4|τ| + 2)² = 32τ² + 32|τ| + 8 >
  12|τ| + 3 ≥ 12|τ|(1 + 1/m) (exactly checked for |τ| ≤ 5,000).
- **Remarks after Proposition 6, (2):** marked "(A heuristic, not proved and not used.)". Reading A slip 5. Verified
  that no step cites Remark (2).
- **§6, after the table of Theorem L:** added the remark that the entry 8P of (4; 1; 8) (and Proposition M at 8P) is
  not sharp: for A even, D = 1, the two wall types form one class modulo P, so both ends ≤ m/16 + 18 < m/10; the table
  is not changed. Reading A slip 4. Verified: from Lemma 8, P | ϵ(2c − 1) + A and P | ϵe + A/2 give e ≡ c − 1/2 ≡
  c + (P − 1)/2 (mod P), so the type H walls 2e + 1 ≡ 2c + P (mod 2P); and by brute force from the wall definitions at
  m = 8P for seven primes P, 21 even A, both signs (294 cases: one class modulo P, gap P every time).
- **Step 5, (9; 1; 27), (9; 3; 27), f = 2:** after "3·55·3·H\* + 6 < m/10" added "with H\* = 24,040, the larger value,
  that of (9; 3; 27) (ledger line 12)". Reading A slip 3. Verified: (495·24,040 + 6)/(1/10 − 1/45) = 152,997,505.71…,
  so the ledger's least m 152,997,506 is the one for H\* = 24,040 (H\* of (9; 1; 27) is 8,053.3).
- **Step 6, (2; 4; 4):** old "(H = 9P, 15P, 25P have h = 9, 15, 25)" → the full five-step argument of reading A, gap
  G1 (expository; Theorem L⁺ only, not used by Corollary 12). Verified each step: H\* = 22,500; (1) a prime p ≥ 7 has
  2p ≥ 11; (2) two prime factors (with multiplicity) ≥ H/H\* would give H ≥ (H/H\*)², impossible as H ≥ 10¹⁷ >
  H\*² = 5.0625·10⁸; (3) 2h ≥ 18 ≥ 11 for h ∈ {9, 15, 25} and H/25 > H\* (H ≥ 10¹⁷ > 562,500); h need not be prime in
  Step 1 and N₀ = H/h is odd; (4) H = 3^i·5^j ≥ 10¹⁷ is not 1, 3, 5; (5) hence H ∈ {P, 3P, 5P}. Both size facts also
  hold at the threshold of Theorem L₀ (H ≥ 5.1·10⁹).
- **Tests re-run on eventeo** (`~/research/xii16/rev1216/`; outputs in `rev1216/ev/`): `ledger.py` → byte-identical
  to `tests/ledger.out`. `t6_table.py` as it was run for `ev2/`, `ev3/` (the eventeo copy of 06:15, kept as
  `rev1216/t6_table_eventeo_0615.py`): `2 5`, `1 8`, `2 6 10200000000` → byte-identical to `ev2/t6_2e17.out`,
  `ev3/t6_2e17_b.out`, `ev3/t6_1e10.out`. The later `tests/t6_table.py` (more moduli, `sharp` mode; its arguments for
  `t6.out`, `t6_sharp*.out` are not recorded) re-run fresh: `1 8` (61,396 cases), `2 6 10200000000` (120,522),
  `2 5` (122,419), `1 8 2·10¹⁷ sharp` (61,396), `1 8 10200000000 sharp` (60,186): 0 failures each.

No correction was declined.
