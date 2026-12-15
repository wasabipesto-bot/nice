# XII-14: conjecture 12 for b − 1 = d·P, every cofactor d ≥ 11 (2026-12-15, written 03:35–03:47 UTC)

*Correction 2026-12-15 04:23 UTC, from the second reading `CHECK-B.md`: §0's summary said the only cofactors d ≤ 10 not
proved are 4, 7, 8; it now says, as §6 does, that d = 1 and d = 3 are proved from their own thresholds and still have
open finite ranges (d = 1: 10⁶ < P < 6,880,923; d = 3: 333,334 ≤ P < 3,700,000) pending the exact runs. Two independent
readings (`CHECK-A.md`, `CHECK-B.md`) found the theorems proved as stated; the line "No independent check yet" below is
superseded.*

*No independent check yet. Nothing is in Lean.*

Everything below is proved here line by line, except the inputs marked **[C12]**, **[X5.1]**, **[X5.2]**,
**[X5.C]** (used in Theorem U and Proposition E), and **[X8.4]**, **[X2.5]**, **[X9.W]** (used only in §6, for
d = 8, d = 4 and d = 7). Their exact statements, and the hypotheses I checked, are in §1. Every step has a test in
`check.py` (part letters in brackets; outputs `check.out`, `checkD.out`). No computation is part of a proof here:
the computations are tests (§7) and the data of §6.

## 0. Setting and results

b ≥ 3 is the base, m = b − 1, L = ⌈b/5⌉, ‖z‖ the distance from z to ℤ, {z} the fractional part. A two-run word is
n = [a]^u [c]^v (u, v ≥ 1, a ≠ c, 1 ≤ a ≤ m, 0 ≤ c ≤ m). J(x), K(x) are the low and high ends of [C12]. For a digit
1 ≤ x ≤ m − 1 put X = x³ and, for every integer k (C(k, 2) = k(k − 1)/2, also for k ≤ 0),

  F(k) = X·C(k, 2) + X·k/m + X/m²,  φ(k) = {F(k)/m},  **D(k) = ⌊b·φ(k)⌋** ∈ {0, …, m}.

By [X5.1] the cube digits of both ends are values of D on consecutive integers.

Throughout **m = d·P with P an odd prime**; d ≥ 1 is the cofactor. Put

  **ϱ(d) := min(d, 168,723)**,  **P₀(d) := 6216 · d · ϱ(d)^{7/4}**

(so P₀(d) = 6216·d^{11/4} for d ≤ 168,723; P₀(11) ≈ 4.543·10⁶, P₀(8) ≈ 1.892·10⁶, P₀(7) ≈ 1.311·10⁶).

**Lemma W (reflection wall).** Let m = d·P, P an odd prime, 1 ≤ x ≤ m − 1, X = x³, and let q ≥ 1 and τ ≠ 0 be
integers with q·X ≡ τ (mod m). Suppose q·d ≥ 4 and 6·|τ|·q·d² ≤ m. Then among any P + 4qd consecutive integers
there are two, k < k′, with D(k) = D(k′). More precisely, with ζ = (qX − τ)/m: for every integer k₁ such that
P | τ·(2k₁ + 2qd − 1) + 2ζ (these k₁ form exactly one residue class modulo P),

  D(k₁) = D(k₁ + 2qd)  or  D(k₁ − qd) = D(k₁ + 3qd).

**Corollary W.** Under the hypotheses of Lemma W, J(x) ≤ P + 4qd − 1 and K(x) ≤ P + 4qd + 5.

**Proposition E (end bound, every cofactor d ≥ 4).** Let d ≥ 4, P a prime with P ≥ P₀(d), m = dP ≥ 2,496,644 (this
last condition holds by itself when d ≥ 5). Then every digit 1 ≤ x ≤ m − 1 of the base b = m + 1 has

  J(x), K(x) ≤ max(⌈m/10⌉ − 1, P + 16·ϱ(d)·d + 5).

**Theorem U (every cofactor d ≥ 11).** Let d ≥ 11 be an integer, P a prime with P ≥ P₀(d), and b = d·P + 1. Then
every digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10. Consequently **base b has no nice two-run number.**

**Corollary U′.** Conjecture 12 holds in every base b such that b − 1 has a prime factor P with (b − 1)/P ≥ 11 and
P ≥ 10.3·(b − 1)^{11/15}. (For cofactors d ≥ 168,723 the condition P ≥ 8.74·10¹²·d, i.e. P ≥ 2.96·10⁶·√(b − 1),
suffices.)

**Proposition V (cofactors with nothing to prove).** If 5 | m, or m ≡ 2 (mod 4), base b = m + 1 has no nice number
at all. So for d ≡ 0 (mod 5) and for d ≡ 2 (mod 4) every base dP + 1 (P an odd prime) is settled; among d ≤ 10
these are d = 2, 5, 6, 10.

**What is proved for the cofactors d ≤ 10, and what is not (§6).** With the earlier lines (d = 1: XII-7; d = 3:
XII-12/13; d = 9: XII-9/10) and Proposition V, the cofactors for which "conjecture 12 for b = dP + 1, P ≥ P₀(d)" is
**not** proved are exactly **d = 4, 7, 8**; d = 1 and d = 3 are proved from their own thresholds (§6), and their finite
ranges (d = 1: 10⁶ < P < 6,880,923; d = 3: 333,334 ≤ P < 3,700,000) still wait on the exact runs in progress. For these Proposition E gives ends ≤ m/d + O(d²), which is above the
bar m/10. Proved here for them: Corollary 8 (d = 8: a nice word must contain a digit outside the class 𝒦₈ with an end
≥ L − m/8 − 1,029), Corollary 4 (d = 4: a nice word must contain an odd digit) and Corollary 7 (d = 7: a digit with
an end ≥ m/10 lies in a class q·x³ ≡ τ with q even and τ odd). The exact open statements (O4), (O7), (O8) and the
data on them are in §6.

**Why d ≥ 11 and not all d.** A digit with a long end is "slow" (q·x³ ≡ τ with small q, τ: [X5.C]); a slow digit
repeats a cube digit by reflection about a vertex of its parabola, and the vertices recur with period P (Lemma W).
So no end is longer than P + O(qd) = m/d + O(d²). This beats the bar m/10 exactly when d ≥ 11. For d ≤ 10 an end
may be shorter than the wall and still longer than m/10; then the true bound is the coset law of the class
(m/9 for d = 3, 9; m/8 for d = 4, 8), which the wall does not see.

## 1. Inputs (cited)

- **[C12]** (`PUSH24/XII2/PROOF.md` §0, from `DAN12/C12`). "If n is nice then u + v = L, v ≤ J(c) and u ≤ K(a), where
  J(c) is the largest v ≤ L − 1 such that the low v digits of c²/m² and −c³/m³ (b-adic) are 2v distinct values, and
  K(a) is the largest u ≤ L − 1 such that the *forced* digits (digits z₂+1 … u−3 after the point of (a/m)² and
  z₃+1 … u−4 of (a/m)³, z₂, z₃ the numbers of leading zeros, z₃ ≤ 2) are distinct, with K ≥ 7 by convention."
  Also (`PUSH24/XII5/PROOF.md` §0): J(0) = 0, J(m) ≤ 1, K(m) = 2.
- **[X5.1]** (`PUSH24/XII5/PROOF.md`, Lemma 1(c)). "Digit j ≥ 0 of −X/m³ is ⌊b{F(−j − 1)/m}⌋ and digit j ≥ 1 of
  (x/m)³ is ⌊b{F(j − 1)/m}⌋, where F(k)/m = X·C(k, 2)/m + X·k/m² + X/m³." (1 ≤ x < m, X = x³.) In the notation
  above: **low cube digit j is D(−j − 1), high cube digit j is D(j − 1).** [B: re-tested here, 4,800 digits by long
  division.]
- **[X5.2]** (ibid., proof of Lemma 2; it restates [C12]). If J(x) = v, the cube digits j = 0, …, v − 1 of −X/m³ are
  pairwise distinct. If K(x) = u, the cube digits j = z₃ + 1, …, u − 4 of (x/m)³ are pairwise distinct, and z₃ ≤ 2.
- **[X5.C]** (ibid., Theorem C, with its table at α = 1/10: B₁ = 2,496,644, R = 6,250, H = 56.66, G = 10, D = 27.)
  "Let α ∈ (0, 1/5), m ≥ B₁(α), and let x < m have J(x) ≥ αm or K(x) ≥ αm. Then there are integers r, e₀, p with
  r | m/d, 1 ≤ r < R(α); e₀ | d and gcd(e₀r, X) = e₀; 1 ≤ p < 2e₀r and gcd(p, e₀r) = 1, such that, with τ′ the residue
  of absolute value ≤ e₀m/2: (r odd) p·X ≡ τ′ (mod e₀m), and (r even) p·X + e₀m/2 ≡ τ′ (mod e₀m), with
  0 < |τ′| ≤ H(α)·e₀·r^{3/4} and e₀ | τ′. Reduced mod m: q·x³ ≡ τ (mod m) with q = p, τ = τ′ (r odd) or q = 2p,
  τ = 2τ′ (r even); d | τ, τ ≢ 0 (mod m). Moreover g ≤ G(α) and d ≤ D(α)." **There "d" is gcd(X, m) and
  g = gcd(x², m); I write d_X for that gcd, to keep d for the cofactor.** The digit range there is 1 ≤ x < m.
  I re-read its proof (XII-5 §§3–5) for composite m: nothing in it uses the factorisation of m. The value H(1/10) is
  recomputed from its definition in [E1]: 56.6571 < 56.66.
- **[X8.4]** (`PUSH24/XII8/PROOF.md`, Corollary 4, case G = 8; it rests on its Theorem 3 and on Theorem M2 of
  `PUSH24/XII2/PROOF2.md`). "Let m = G·M, M prime, and n = [a]^u [c]^v nice with a, c ∈ 𝒦_G(m). … G = 8: m < 447,000,
  or W > L − 7m/100, or the pair is the one of (c) (impossible by [M2])." Here W = max(u, v) and
  𝒦₈(m) = {x : gcd(x², m) = 4, x³ ≡ τ (mod 4m) for some τ ∈ {±8, ±24}}.
- **[X2.5]** (`PUSH24/XII2/PROOF.md`, Lemma 5). "If 4 | m, a and c are even and n is nice, then e := v₂(m) is odd,
  e ≥ 3, and 2v₂(n) = e − 1."
- **[X9.W]** (`PUSH24/XII9/PROOF.md`, Theorem W; same D(k) as here). "Let m = G·M with G ≥ 3 odd and M an odd prime,
  1 ≤ x ≤ m − 1, and suppose q·x³ = P·m + τ with integers q ≥ 1 odd, P, τ, M ∤ τ, and M ≥ 100·G·q·|τ|. Then any set
  of consecutive integers k on which the cube digits D(k) are pairwise distinct has at most
  M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements. Hence J(x) ≤ M/2 + 1 + 6Gq + √(2GqM/|τ|),
  K(x) ≤ M/2 + 7 + 6Gq + √(2GqM/|τ|)." (There P is an integer, not the prime; the prime is M.)

## 2. Lemma W

Let x, q, τ, ζ be as in the statement: q·X = m·ζ + τ with ζ ∈ ℤ, τ ≠ 0.

**Step 1 (the difference of F over an even multiple of qd).** For integers k and Δ,

  F(k + Δ) − F(k) = X·Δ(2k + Δ − 1)/2 + X·Δ/m,  (1)

because C(k + Δ, 2) − C(k, 2) = Δ(2k + Δ − 1)/2 (an integer). Let i ≥ 1 and Δ = 2qd·i. Then
X·Δ(2k + Δ − 1)/2 = (qX)·d·i·(2k + 2qdi − 1) = (mζ + τ)·d·i·(2k + 2qdi − 1) ≡ τ·d·i·(2k + 2qdi − 1) (mod m), and
X·Δ/m = 2di·(qX)/m = 2di·ζ + 2di·τ/m. So, with **E_i(k) := τ·(2k + 2qdi − 1) + 2ζ** ∈ ℤ,

  F(k + 2qdi) − F(k) ≡ d·i·E_i(k) + 2di·τ/m (mod m).  (2)

("≡ (mod m)" between rationals means that the difference is an integer multiple of m.) If P | E_i(k), then
d·i·E_i(k) is a multiple of dP = m, hence

  F(k + 2qdi)/m ≡ F(k)/m + 2di·τ/m² (mod 1).  (3)

Note E_i(k) = E_1(k + qd(i − 1)). [A1: (2) for 4,000 random (d, P, x, q, τ, k, i), any representative τ.]

**Step 2 (wall points).** From 6|τ|qd² ≤ m = dP we get |τ| ≤ P/(6qd) < P; P is an odd prime, so P ∤ 2τ. Hence the
congruence E_1(k) ≡ 0 (mod P), i.e. 2τ·k ≡ −2ζ − τ(2qd − 1) (mod P), has exactly one solution class modulo P. Call
its elements *wall points*. Let k₁ be a wall point and t := E_1(k₁)/P ∈ ℤ. Then P | E_1(k₁) and
P | E_2(k₁ − qd) = E_1(k₁), so by (3) with (k, i) = (k₁, 1) and (k₁ − qd, 2):

  φ(k₁ + 2qd) ≡ φ(k₁) + δ,  φ(k₁ + 3qd) ≡ φ(k₁ − qd) + 2δ (mod 1),  **δ := 2dτ/m²**.  (4)

[A2: both congruences at 3,993 wall points.]

**Step 3 (when a pair fails to be a collision).** Let ε := b·|δ| = 2d|τ|b/m², and let k, k′ be integers with
φ(k′) ≡ φ(k) + c·δ (mod 1), c ∈ {1, 2}, and c·ε < 1. Put u = b·φ(k) ∈ [0, b), so D(k) = ⌊u⌋. Claim:

  D(k′) ≠ D(k) ⟹ {u} ≥ 1 − cε (if τ > 0), {u} < cε (if τ < 0).  (5)

τ > 0: if φ(k) + cδ < 1 then φ(k′) = φ(k) + cδ and D(k′) = ⌊u + cε⌋, which differs from ⌊u⌋ only if {u} + cε ≥ 1.
If φ(k) + cδ ≥ 1 then u ≥ b − cε, and as u < b and cε < 1, {u} = u − (b − 1) ≥ 1 − cε. τ < 0: if φ(k) − c|δ| ≥ 0
then D(k′) = ⌊u − cε⌋ ≠ ⌊u⌋ only if {u} < cε; if φ(k) − c|δ| < 0 then u < cε < 1, so {u} = u < cε.

**Step 4 (the two left ends are not both near an integer).** Put u₁ = b·φ(k₁), u₂ = b·φ(k₁ − qd). Since b is an
integer, u₁ − u₂ ≡ (b/m)·G (mod 1) with G := F(k₁) − F(k₁ − qd). By (1) with Δ = qd and base point k₁ − qd, and
w := 2k₁ − qd − 1:

  G = X·qd·w/2 + X·qd/m = (mζ + τ)·d·w/2 + d·ζ + d·τ/m

(qd·w/2 is the integer C(k₁, 2) − C(k₁ − qd, 2); the second form is the same rational number). Now
P·t = E_1(k₁) = τ·(w + 3qd) + 2ζ, so τ·w = P·t − 2ζ − 3τqd and τ·d·w/2 = m·t/2 − d·ζ − 3τqd²/2. Therefore

  **G = m·(ζ·d·w + t)/2 − 3τqd²/2 + d·τ/m**,  (6)

and, as b/m = 1 + 1/m,

  (b/m)·G = [b·(ζdw + t) − 3τqd²]/2 + ρ,  **ρ := −(dτ/m)·(3qd/2 − b/m)**.  (7)

The first term is half an integer. From qd ≥ 4 and b/m ≤ 2: 3qd/2 − b/m ≥ 4 > 0, so
0 < |ρ| < (d|τ|/m)·(3qd/2) = 3|τ|qd²/(2m) ≤ 1/4 (hypothesis 6|τ|qd² ≤ m). A number h/2 + ρ with h ∈ ℤ and |ρ| ≤ 1/4
has distance to ℤ equal to |ρ| (h even) or 1/2 − |ρ| ≥ 1/4 ≥ |ρ| (h odd). Hence

  ‖u₁ − u₂‖ ≥ |ρ|.  (8)

[A3, A4: (6), and that (b/m)G − ρ is a half-integer, at 3,993 wall points.]

**Step 5 (|ρ| ≥ 2ε).** |ρ| ≥ 2ε ⟺ (d|τ|/m)(3qd/2 − b/m) ≥ 4d|τ|b/m² ⟺ 3qd/2 ≥ 5b/m. As m = dP ≥ 5 (if d = 1 then
q ≥ 4 and m ≥ 6·4 = 24; otherwise m ≥ 2·3 = 6), 5b/m = 5(1 + 1/m) ≤ 6 ≤ 3qd/2. In particular 2ε ≤ |ρ| ≤ 1/4 < 1,
so Step 3 applies with c = 1 and c = 2. [E5]

**Step 6 (conclusion).** Suppose D(k₁) ≠ D(k₁ + 2qd) and D(k₁ − qd) ≠ D(k₁ + 3qd). By (4) and (5) (c = 1 for the
first pair, c = 2 for the second): if τ > 0 then {u₁} ≥ 1 − ε and {u₂} ≥ 1 − 2ε, so both fractional parts lie in
[1 − 2ε, 1); if τ < 0 they both lie in [0, 2ε). In either case ‖u₁ − u₂‖ ≤ |{u₁} − {u₂}| < 2ε ≤ |ρ|, against (8).
So one of the two pairs is a collision.

Finally let k₀, …, k₀ + N − 1 be N ≥ P + 4qd consecutive integers. The integers k₀ + qd, …, k₀ + N − 1 − 3qd are
N − 4qd ≥ P consecutive integers, so one of them is a wall point k₁, and then k₁ − qd, k₁, k₁ + 2qd, k₁ + 3qd all
lie in the given set. ∎

[C: exact digits, big integers. (i) every digit x and every q ≤ 12 of 18 bases dP + 1 (d from 2 to 36, P from 809
to 10,007): 7,752 triples (x, q, τ) satisfy the hypotheses; at their 31,010 wall points in [−2P, 2P] the first
pair is a collision 30,524 times, only the second 486 times, neither **0** times. (ii) 349 digits constructed in
classes q·x³ ≡ τ with d from 11 to 200,000, P₀(d) ≤ P ≤ 1.25·P₀(d), q ≤ 4ϱ − 2, |τ| < 259·ϱ^{3/4} (the range of
Theorem U): 1,396 wall points, neither pair 0 times. (iii) 1,500 digits at the edge of the hypothesis (P the first
prime ≡ 2 mod 3 above 6|τ|qd): 9,000 wall points, neither pair 0 times (only the second pair 35 times, so the
second pair is needed). (iv) control with the hypothesis violated: neither pair at 370 of 9,292 wall points, so the
test can fail.]

**Remarks.** (a) Nothing is assumed about gcd(x, m), gcd(q, m) or gcd(τ, d): the lemma holds for coset classes
(gcd(x², m) > 1) and for digits prime to m alike. (b) For odd cofactor and odd q an earlier line has a sharper wall,
M/2 + O(√M) ([X9.W]; I have not re-derived it: it is used only in Corollary 7). Lemma W is the version without
parity conditions, with period P instead of P/2 and an error term 4qd without a square root. The period P cannot be
lowered in general: the digit m − 2 (q = 1, τ = −8) has K = P + 7 in every base tested with d = 8 or 16 and K = P + 9
with d = 24 (§6). (c) Tried first and dropped: translations k ↦ k + jP. They give a collision only if
j·X ≡ ρ (mod m) with |ρ| < d/2 and gcd(ρ, d) | (jX − ρ)/m, which fails for most classes (`NOTES.md`).

## 3. Corollary W

Let v = J(x). By [X5.2] and [X5.1] the values D(−j − 1), j = 0, …, v − 1, are pairwise distinct: v consecutive
integers −v, …, −1. Lemma W gives v ≤ P + 4qd − 1. Let u = K(x). The values D(j − 1), j = z₃ + 1, …, u − 4, are
pairwise distinct: u − 4 − z₃ ≥ u − 6 consecutive integers (if this number is ≤ 0 there is nothing to prove). So
u − 6 ≤ P + 4qd − 1. (If K(x) = 7 by the convention of [C12], the bound is trivial: P + 4qd + 5 ≥ 3 + 16 + 5.) ∎

[D: the 781 digit-ends ≥ m/25 of the 505 bases of §6. For 770 of them some q ≤ 200 with the centred residue τ of
q·x³ satisfies the hypotheses of Lemma W; none exceeds its bound; the largest ratio end/bound is 0.9999 (x = m − 2 at
b = 2,400,057 = 8·300,007 + 1: K = P + 7, bound P + 37). No listed digit-end at all exceeds P + 9.]

## 4. Proposition E and Theorem U

*Proof of Proposition E.* Let d ≥ 4, P ≥ P₀(d) prime, m = dP ≥ 2,496,644 = B₁(1/10), ϱ = ϱ(d). Then P ≥ 6,250 and P
is odd [E4: P₀(d) ≥ 6216·d·ϱ ≥ 6216·16]; for d ≥ 5 the condition on m follows from P ≥ P₀(d) [E4]. Let
1 ≤ x ≤ m − 1 and suppose J(x) ≥ m/10 or K(x) ≥ m/10 (otherwise both ends are ≤ ⌈m/10⌉ − 1 and there is nothing to
prove). Apply [X5.C] with α = 1/10:

1. g = gcd(x², m) ≤ 10. As P is a prime > 10, P ∤ x, so P ∤ X and d_X = gcd(X, m) divides d.
2. r | m/d_X = (d/d_X)·P and r < 6,250 ≤ P, so P ∤ r and r | d/d_X; in particular r ≤ 6,249.
3. e₀ | d_X, and d_X ≤ D(1/10) = 27, so e₀ ≤ 27. With 2: **e₀·r divides d_X·(d/d_X) = d**, and e₀·r ≤ 27·6,249 =
   168,723. Hence e₀·r ≤ ϱ.
4. There are q ≥ 1 and τ with q·X ≡ τ (mod m), where q ∈ {p, 2p} and p ≤ 2e₀r − 1, so **q ≤ 4e₀r − 2 ≤ 4ϱ − 2**; and
   τ ∈ {τ′, 2τ′} with 0 < |τ′| ≤ H·e₀·r^{3/4}, so τ ≠ 0 and
   |τ| ≤ 2H·e₀·r^{3/4} = 2H·e₀^{1/4}·(e₀r)^{3/4} ≤ 2·56.66·27^{1/4}·ϱ^{3/4}, i.e. **|τ| < 259·ϱ^{3/4}** [E1, E2].

The hypotheses of Lemma W hold: P is an odd prime; qd ≥ 4; and
6|τ|qd² < 6·259·ϱ^{3/4}·4ϱ·d² = 6216·ϱ^{7/4}·d² = d·P₀(d) ≤ m [E3]. By Corollary W,
J(x), K(x) ≤ P + 4qd + 5 ≤ P + 4(4ϱ − 2)d + 5 < P + 16ϱd + 5. ∎

*Proof of Theorem U.* Let d ≥ 11 and P ≥ P₀(d). Then m ≥ 2,496,644 and P·(d − 10) > 10·(16ϱd + 5): indeed
P ≥ 6216·d·ϱ, so P(d − 10) ≥ 6216·d·ϱ > 160·ϱ·d + 50 [E4: also checked for every d from 11 to 2·10⁶]. That is,
P + 16ϱd + 5 < dP/10 = m/10. With Proposition E: every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10 (the first term
of the maximum is ⌈m/10⌉ − 1 < m/10).

Now let n = [a]^u [c]^v be nice in base b. By [C12], u ≤ K(a), v ≤ J(c), u + v = L ≥ (m + 1)/5 > m/5, and J(0) = 0,
J(m) ≤ 1, K(m) = 2. If c = 0 then v ≤ 0, impossible. If a = m then u ≤ 2 and v ≥ L − 2 > m/10 (m > 20), so
c ∉ {0, m} and J(c) > m/10 with 1 ≤ c ≤ m − 1: impossible. If c = m then v ≤ 1 and u ≥ L − 1 > m/10 with
1 ≤ a ≤ m − 1 (a ≠ c): impossible. Otherwise 1 ≤ a, c ≤ m − 1 and K(a) + J(c) < m/5 < L: impossible. ∎
(This is the argument of `PUSH24/XII7/PROOF.md` §3.7.)

*Proof of Corollary U′.* Let m = b − 1 = dP with P prime, d ≥ 11. If P ≥ 10.3·m^{11/15} then
P^{15/4} ≥ 10.3^{15/4}·m^{11/4} = 10.3^{15/4}·d^{11/4}·P^{11/4}, so P ≥ 10.3^{15/4}·d^{11/4} ≥ 6216·d^{11/4} ≥ P₀(d)
(10.3^{15} ≥ 6216⁴ [E6]). For d ≥ 168,723, P₀(d) = 6216·168,723^{7/4}·d < 8.74·10¹²·d [E6], and
P ≥ 8.74·10¹²·d ⟸ P² ≥ 8.74·10¹²·m ⟸ P ≥ 2.96·10⁶·√m. Theorem U. ∎

**The range of Theorem U against the range that can be computed.** P₀(11) = 4.543·10⁶, so the smallest base
covered for d = 11 is near 5.0·10⁷; the all-digit program (`PUSH24/XII6/bridge.c`) stops at 1.6·10⁷. Nothing here
bridges that gap, and nothing here is claimed for d ≥ 11, P < P₀(d). Proposition E, on the other hand, is within
reach of the program for d = 5, 6, 7, 8 (d·P₀(d) = 2.6·10⁶, 5.1·10⁶, 9.2·10⁶, 1.51·10⁷), and was tested there on all
digits of eight bases [G, §7]. The constants 4 and 259 come from [X5.C], which is far from the data: in the 505
bases of §6 every digit with an end ≥ m/25 satisfies q·x³ ≡ τ (mod m) with q ≤ 2 and |τ| ≤ 361, and for d ≥ 25 no
digit has an end ≥ m/25 at all (P between 2·10³ and 10⁵ there). The proof of Theorem U uses the bounds on q and τ
only through 6|τ|qd² ≤ dP and P + 4qd + 5 < dP/10; a classification with smaller q and |τ| would lower P₀(d)
accordingly (it would also have to hold below B₁(1/10) = 2,496,644). None is proved here.

## 5. Proposition V

Let n be nice in base b: the digits of n² and n³ together are 0, 1, …, m, once each.

(i) *5 | m.* Let n have ℓ digits (b^{ℓ−1} ≤ n < b^ℓ). Then n² has 2ℓ − 1 or 2ℓ digits and n³ has 3ℓ − 2, 3ℓ − 1 or
3ℓ digits, so the total b lies in {5ℓ − 3, …, 5ℓ}: b ≢ 1 (mod 5), i.e. 5 ∤ m.

(ii) *m ≡ 2 (mod 4).* b ≡ 1 (mod m), so every integer is congruent modulo m to its digit sum; hence
n² + n³ ≡ 0 + 1 + … + m = m(m + 1)/2 = m·(m/2) + m/2 ≡ m/2 (mod m) (m is even). Reduce modulo 2 (2 | m):
n²(n + 1) ≡ m/2 ≡ 1 (mod 2). But n²(n + 1) is even. ∎

For b = dP + 1 with P an odd prime: 5 | d gives 5 | m, and d ≡ 2 (mod 4) gives m ≡ 2 (mod 4).
[F: exhaustive search over all n in every base 4 ≤ b ≤ 21: no nice number in b = 6, 7, 11, 15, 16, 19, 21; the only
nice number in these bases is 69 in base 10.]

## 6. The cofactors d ≤ 10: what is proved, what is open, and the data

**The data (kill test KT-0; `kt_all.summary`, `NOTES.md`).** 505 bases b = dP + 1 (P prime, m from 1.2·10⁵ to
2.4·10⁶), 63 cofactors d from 1 to 144 (366 of the bases have d ≥ 11); for each base every digit with J(x) ≥ m/25 or
K(x) ≥ m/25, with its exact end (programs `bridge.c` of XII-6 and `ends.c` of XII-9, unmodified; validated on three
bases before use). Measured, not proved:

- every one of the 781 digit-ends ≥ m/25 has gcd(x², m) > 1 (no digit prime to m reaches m/25);
- largest end/m by cofactor: d = 4: 0.12505; 5: 0.0797; 6: 0.0901; 7: 0.0625; 8: 0.12506; 9: 0.1003; 10: 0.0798;
  11: 0.0562; 12: 0.0793; 13: 0.0517; 16: 0.06256; 17: 0.0406; 19: 0.0420; 21: 0.0469; 24: 0.04174; for d = 1, 2,
  15, 20, 23 and all 42 cofactors tested from 25 to 144, no digit reaches m/25; d = 3 was sampled on 4 bases only
  (0.060; its law m/9 is in XII-12);
- no listed end exceeds P + 9 = m/d + 9; the digit m − 2 has K = P + 7 in all 29 bases with d = 8 and all 29 with
  d = 16, K = P + 9 in all 10 with d = 24, K = (P + 13)/2 in all 29 with d = 4 and K = (P + 15)/2 in all 29 with d = 12;
- end-passing pairs (K(a) + J(c) ≥ L): 20 at d = 4 and 10 at d = 8, all with both digits in the classes
  gcd(x², m) = 4, x³ ≡ ±8, ±16, ±24 (mod 4m); none at any other cofactor tested (d = 3, 9: 4 bases each, too few
  to see their known pairs).

So the data agree with Theorem U far below its threshold (for d ≥ 11 no end reaches m/10 anywhere; the largest is
0.0793·m at d = 12), and they show that for d = 4 and d = 8 end-passing pairs are real: no theorem of the form
"every end < m/10" can hold there.

**d = 2, 5, 6, 10:** Proposition V. **d = 1, 3, 9:** earlier lines, each with its own threshold (XII-7; XII-12 and
XII-13; XII-9 and XII-10). Not re-proved here.

**d = 8.**
**Corollary 8.** Let P ≥ P₀(8) (≈ 1.892·10⁶) be prime, m = 8P. Then (a) every digit 1 ≤ x ≤ m − 1 has
J(x), K(x) ≤ m/8 + 1,029; (b) no nice two-run number of base 8P + 1 has both digits in 𝒦₈(m); (c) a nice two-run
number [a]^u [c]^v of base 8P + 1 has a ∉ 𝒦₈(m) with K(a) ≥ L − m/8 − 1,029, or c ∉ 𝒦₈(m) with
J(c) ≥ L − m/8 − 1,029 (and L − m/8 − 1,029 > 0.0749·m).

*Proof.* (a) Proposition E with d = 8: P + 16·8·8 + 5 = m/8 + 1,029, and m/10 < m/8. (b) Let n = [a]^u [c]^v be
nice with a, c ∈ 𝒦₈(m). Class digits satisfy 1 ≤ x ≤ m − 1 (gcd(x², m) = 4), so by [C12] and (a),
W = max(u, v) ≤ m/8 + 1,029 ≤ 13m/100 < L − 7m/100 (the middle inequality is m/200 ≥ 1,029, true for m ≥ 205,800;
and L > m/5). Also m ≥ 447,000. This contradicts [X8.4]. (c) By (b) one digit is outside 𝒦₈(m). If it is a, then
v ≤ J(c) ≤ m/8 + 1,029 when 1 ≤ c ≤ m − 1 (and v ≤ 1 if c ∈ {0, m}), so K(a) ≥ u = L − v ≥ L − m/8 − 1,029. If it is
c, symmetrically with u ≤ K(a) (u ≤ 2 if a = m). Finally L − m/8 − 1,029 > 3m/40 − 1,029 > 0.0749·m for
m ≥ 1.03·10⁷, and m = 8P ≥ 1.51·10⁷ [E7]. ∎

**(O8), open:** for P ≥ P₀(8): every digit x ∉ 𝒦₈(8P) has J(x), K(x) < L − m/8 − 1,029. With Corollary 8 this is
conjecture 12 for b = 8P + 1. Data (29 bases with m ≤ 2.4·10⁶, and 2 bases with m ≈ 1.5·10⁷): the largest end
outside 𝒦₈ is 0.0676·m (class gcd(x², m) = 4, 2x³ ≡ ±16 mod 4m; 0.0638·m for 10⁶ ≤ m ≤ 2.4·10⁶, 0.0628·m at
m = 15,139,304), then 0.0625·m (gcd = 8, 2x³ ≡ ±64 mod 8m) and 0.0616·m (gcd = 8, x³ ≡ ±64); the bar is 0.075·m.
Each of these classes needs its coset law (as XII-13 did for d = 3).

**d = 4.**
**Corollary 4.** Let P be an odd prime. A nice two-run number of base 4P + 1 has an odd digit.
*Proof.* [X2.5] with 4 | m: if a, c were both even, v₂(m) would be odd; but v₂(4P) = 2. ∎

All 20 end-passing pairs of the data at d = 4 are pairs of even digits, so they are excluded by Corollary 4.
**(O4), open:** for P ≥ P₀: (a) every even digit of base 4P + 1 has ends ≤ m/8 + O(1) (observed: 0.12505·m, the digit
m − 2 with K = (P + 13)/2); (b) every odd digit has ends < 3m/40 − O(1) (observed: no odd digit reaches m/25 in 29
bases). (a) and (b) with Corollary 4 give conjecture 12 for b = 4P + 1. Proposition E gives only m/4 + 261 here,
which is above L: the wall is useless for d = 4.

**d = 7.**
**Corollary 7.** Let P ≥ 3,603,600 be prime, m = 7P, and let 1 ≤ x ≤ m − 1 have J(x) ≥ m/10 or K(x) ≥ m/10. Then
there are integers q, τ with **q·x³ ≡ τ (mod m), q even, τ odd**, 2 ≤ q ≤ 12, |τ| ≤ 396; and J(x), K(x) ≤ m/7 + 341.

*Proof.* P ≥ P₀(7) and m ≥ 2,496,644. As in the proof of Proposition E (steps 1–4, α = 1/10, d = 7): P ∤ x and
e₀·r | 7. m is odd and r | m, so r is odd, q = p ≤ 2e₀r − 1 ≤ 13 and τ = τ′ with
0 < |τ| ≤ H·e₀·r^{3/4} ≤ 56.66·7 < 397 (the pairs (e₀, r) are (1, 1), (7, 1), (1, 7)) [E7]. If q and τ are both
even, then q·X − τ = m·ζ with m odd forces ζ even, so (q/2)·X ≡ τ/2 (mod m); repeat. This gives q*, τ* with
q*·X ≡ τ* (mod m), 1 ≤ q* ≤ 13, 0 < |τ*| ≤ 396, and either q* odd, or q* even and τ* odd. Suppose q* is odd. Then
[X9.W] applies with G = 7, M = P: P ∤ τ* (0 < |τ*| < P) and P ≥ 3,603,600 = 100·7·13·396 ≥ 100·G·q*·|τ*|. So
J(x), K(x) ≤ P/2 + 7 + 42·q* + √(14·q*·P/|τ*|) ≤ P/2 + 7 + 42·13 + √(14·13·P) < 7P/10 = m/10: the last inequality is
P/5 − 553 > √(182·P), true at P = 3,603,600 and from there on (the left side minus the right side has derivative
1/5 − √182/(2√P) > 0 for P > 1,138) [E7]. This contradicts the hypothesis on x. So q* is even (q* ≤ 12) and τ* is
odd. The bound on the ends is Corollary W with (q*, τ*): P + 4·12·7 + 5 = P + 341; its hypotheses hold:
q*·7 ≥ 4 and 6·396·13·49 = 1,513,512 ≤ 7P. ∎

**(O7), open:** for P ≥ 3,603,600: every digit of base 7P + 1 in a class q·x³ ≡ τ (mod m) with q even, τ odd,
q ≤ 12, |τ| ≤ 396 has both ends < m/10. With Corollary 7 this is conjecture 12 for b = 7P + 1 (as in the proof of
Theorem U). Data (29 bases with m ≤ 2.4·10⁶, and 2 bases with m ≈ 10⁷): the largest end in such a class is 0.0611·m
at m = 9,175,607 and 0.0585·m below (gcd(x², m) = 7, 2x³ ≡ ±49 mod 7m); the largest end at d = 7 overall is 0.0625·m
(x³ ≡ ±49 mod 7m, an odd class: below its wall m/14); no end-passing pair. The even classes keep the period
P = m/7 > m/10 and need their coset law.

**The obstruction, in one sentence.** For m = d·P the uniform mechanism that ends a slow digit is the reflection
wall, which acts at distance P = m/d (P/2 for odd d and odd q); it is below the bar m/10 for every class if and only
if d ≥ 11. For d ≤ 10 a class can end between m/10 and its wall, and then (d = 3, 4, 8, 9) end-passing pairs exist,
or (d = 7, even q) they do not appear in the data but are not excluded by any proof; closing these needs the coset
law of each class (exact counting, as in XII-10, XII-12, XII-13) and, for d = 8, the middle theorem.

## 7. Checks (`check.py`; `check.out`, `checkD.out`; data `kt_*.out`)

| part | what | result |
|---|---|---|
| A | (2), (4), (6), (7) in exact rational arithmetic, 4,000 random cases, 3,993 wall points | 0 failures |
| B | D(k) against long division of (x/m)³ and the b-adic digits of −x³/m³, 4,800 digits | 0 failures |
| C(i) | Lemma W, every digit and q ≤ 12 of 18 bases: 7,752 classes, 31,010 wall points | neither pair: 0 |
| C(ii) | Lemma W, 349 constructed digits in the range of Theorem U (d ≤ 200,000), 1,396 wall points | neither pair: 0 |
| C(iii) | Lemma W at the edge of the hypothesis, 1,500 digits, 9,000 wall points | neither pair: 0 |
| C(iv) | control, hypothesis violated, 9,292 wall points | neither pair: 370 |
| D | Corollary W on the 781 digit-ends of the KT-0 data (770 with an admissible class) | 0 above the bound |
| E | E1: H(1/10) < 56.66 (60-digit decimals); E2: 2·56.66·27^{1/4} < 259; E3: 6·259·4 = 6216; E4: P₀(d) ≥ 6250 (d ≥ 4), d·P₀(d) ≥ 2,496,644 (d ≥ 5), P(d − 10) > 10(16ϱd + 5) (d = 11 … 2·10⁶); E5: 5b/m ≤ 6; E6: 10.3^{15} ≥ 6216⁴, 6216·168,723^{7/4} < 8.74·10¹²; E7: the constants of Corollaries 4, 7, 8 | hold |
| F | Proposition V: exhaustive search, bases 4 … 21 | no nice number in the excluded bases |
| G | **Proposition E inside its range, all digits** (`kt_E.*`): two bases each for d = 5, 6, 7, 8 with P ≥ P₀(d) (b from 2,598,056 to 15,920,057), every digit with an end ≥ m/25 by the exact program | no end above max(⌈m/10⌉ − 1, P + 16d² + 5); d = 8: largest end P + 7 at both bases (bound P + 1,029); d = 5, 6, 7: largest 0.058·m, 0.077·m, 0.061·m |

Not tested, because out of reach: the conclusion of Theorem U on every digit of a base in its range (m ≥ 5.0·10⁷;
the program stops at 1.6·10⁷). What is tested in that range is Lemma W on constructed class digits (C(ii)); what is
tested on all digits is Proposition E for d = 5, …, 8 (G), which uses [X5.C] and Lemma W in exactly the same way.

## 8. The weakest steps, for the referees

1. **[X5.C] for composite m with r > 1.** Theorem U rests on Theorem C of XII-5 at α = 1/10 exactly as stated. Its
   check (`PUSH24/XII5/CHECK.md`) signed it but tested it numerically only where r = 1. I re-read §§3–5 of its
   proof for composite m and found nothing that uses the factorisation. The use made of it here is only: a digit
   with an end ≥ m/10 (P ∤ x) satisfies q·x³ ≡ τ (mod m) with 1 ≤ q ≤ 4ϱ − 2 and 0 < |τ| < 259·ϱ^{3/4}, through
   e₀ ≤ 27, r ≤ 6,249 and e₀·r | d (step 3 of the proof of Proposition E: this divisibility is mine, not XII-5's).
   Test G is the only test of this chain on all digits (eight bases, d ≤ 8).
2. **Step 3 of Lemma W** (the wrap cases of (5)) and **Step 4** (the half-integer in (7)): short, but every case
   matters; C(iii) exercises them (35 wall points where only the second pair collides).
3. The K end: Corollary W uses z₃ ≤ 2 from [C12]/[X5.2], hence the constant + 5.
4. §6 is conditional on its citations: Corollary 8 on [X8.4] (Theorem 3 of XII-8 and Theorem M2 of XII-2),
   Corollary 7 on [X9.W], Corollary 4 on [X2.5]. Theorem U uses none of them.
