# P15: the exterior with repeated labels (conjecture 1 beyond H1)

*Refereed once on 2026-12-23 (`EX/REFEREE-P15.md`); repairs R1 to R8 applied at 2026-12-23 17:25 UTC.*

Written 2026-12-23 17:10 UTC by the author of C1.3 (`EX/C1-CONDITIONAL.md`), alone, as assignment P15. Labels: **[P]** proved
here (proof given), **[V]** verified by computation (script, command, output), **[R]** read (source and place), **[J]** my
judgement. "Paper" = the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof` (zeolite311/Nice3-proof
@ 389b0ab), cited by line. C1.3 = `EX/C1-CONDITIONAL.md` as repaired; H8, H10, H27 = `EX/H3-SECTION8.md`, `EX/H3-SECTION10.md`,
`EX/H3-CALLED.md`. Files of this assignment: `EX/p15/`.

## Outcome

**Theorem P15 [P, conditional].** Let b → ∞ through ℬ = {2^k : k ≥ 3, 4 ∤ k}, the pinned family. Assume:
- H1 (C1.3 §3) with any fixed K > 1 + 2.2 ln 2, and H2;
- H3⁺ = H3 + §4 (1)–(2) + §10 (1), (1t), as written in the paper. H3 is §8 (1), (3a), §10 (2e), (3e) and §17 (3)–(6);
  §4 (1)–(2) are lines 201 and 206, §10 (1), (1t) are lines 826 and 845. These are statements of a written outside proof,
  each read once by this program and not machine-checked:
  - §4 (1)–(2): §4's own steps re-derived by H8, the estimates §4 calls (§2's mixing, §3's offset energy, §4.2) by H27;
  - §10 (1), (1t): re-derived by H10, with H10's repair R1 to (1)'s smoothing step.
- **EXT′** (§1, with its quantifiers), with constants satisfying **C₁·64/125 + C₂·256/625 < 96/25**. EXT′ is an aggregated
  upper bound for the level-one-pattern exteriors with one or two repeated labels (the pairs 𝒫_r of §1), together with their
  atypical-alphabet part (the Λ_b term of §1).

Then Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b) for all sufficiently large b ∈ ℬ, which is conj1 as pinned. The threshold is ineffective.
More precisely, Q₁ ≤ (4/25 + C₁κ₁ + C₂κ₂ + o(1))·M₁ and Q₀ ≥ (1 − o(1))·M₀, with κ₁ → 64/125 and κ₂ → 256/625; with
C₁ = C₂ = C the condition is C < 25/6. The threshold depends on those of H1, H2 and the paper's statements (for the chosen G),
on EXT′'s o(1) and margin, on the convergence of κ_r, and on Theorem H4's requirement c(ε₁/8)·b ≫ b log log b/log b. It is not
computed.

**What changed against C1.3's Theorem C.**
- H4 is now **proved** from the paper's §4 (1)–(2) and §8 (1), at the reading depth stated above (§2): in fact
  Pr(bias(D) > ε | X) ≤ e^(−(c(ε)+o(1))b).
- EXT-b is **proved** from §10 (1), (1t), at H10's reading depth (§3).
- EXT-a and EXT-c are replaced by one aggregated inequality per r, EXT′, upper bounds only.
- EXT′ follows from a single counting statement, EXT-a⁺ (§4) [P]. EXT-a⁺ is an analogue of the paper's §4 (1)–(2) and §8 (1a)
  for exteriors with r ≤ 2 prescribed doubled labels; its case r = 0 is proved (§4). Whether the paper's method gives it is **open**: §5 marks each step,
  and the decisive steps (§§2–4's transfers) are not re-proved here.

**As a consequence, under H1–H3⁺ alone [P]:** Q₀ = (1 + o(1))·M₀, and the level-one roots with distinct exterior number at
most (4/25 + o(1))·M₁. Their model share is 0.1296.

**Not claimed.** Nothing here is unconditional: H1 is open (P13), and EXT′ is open. Conj1 as pinned speaks about the family
ℬ only, all sufficiently large b in it. The theorem has exactly that form, so it would give the pinned statement and nothing
about bases outside ℬ. It says nothing about any particular base, and it gives no value of B.

## 1. H4, EXT, and the weakest pair that Theorem C uses

**As worded (OPEN.md P15; C1.3 after the referee's repair R4) [R].**
- **H4:** for every fixed ε > 0, Λ_b·Pr(bias(D) > ε | X) → 0, where bias(D) = max_(1≤h<b)|mean_(d∈D) e(hd/b)| and
  log Λ_b = O(b log log b/log b).
- **EXT:** for R ⊆ [b] with |R| = r ∈ {1, 2}, let X^R be the event "each label of R appears exactly twice among the b − L
  exterior digits, every other label at most once", let D be the L + r absent labels, and let
  ν(R, A) = Pr_unif(X^R ∩ {A ⊆ D}). Uniformly over r, R and |A| = 2:
  - (a) Pr(X^R ∩ {A ⊆ D}) ≤ (C_X + o(1))·ν(R, A);
  - (b) (2e) and (3e) hold on X^R, uniformly in r, R, w, Ψ, with the O(1) uniform;
  - (c) Λ_b·Pr(X^R ∩ {A ⊆ D} ∩ {bias(D) > ε}) = o(ν(R, A)).

**What the proof of Theorem C actually uses [P, by inspection of C1.3 §3].**
- **H4′:** only Λ_b·Pr(bias(D) > ε₁/8 | X) → 0, for the single ε₁ = ε₀(10⁸, 1/40) of H2, as an upper bound.
- **EXT′:** for r = 1, 2, let 𝒫_r be the compatible pairs:
  - 𝒫₂ = {(R, A) = ({2a, 2c + 1}, {2a + 1, 2c}) : a ≠ c};
  - 𝒫₁ = {({2a}, {2a + 1, 2c}), ({2c + 1}, {2c, 2a + 1}) : a ≠ c}.

  EXT′, with its quantifiers: there are constants C₁, C₂ ≥ 0 with C₁·64/125 + C₂·256/625 < 96/25 such that, for r = 1, 2,

      limsup_(b→∞, b∈ℬ)  LHS_r(b) / Σ_((R,A)∈𝒫_r) ν(R, A)  ≤  C_r,
      LHS_r(b) := Σ_((R,A)∈𝒫_r) [ Pr(X^R ∩ {A ⊆ D}) + Λ_b·Pr(X^R ∩ {A ⊆ D} ∩ {bias(D) > ε₁/8}) ].

  Here n is uniform on A_b, D is the set of L + r labels absent from the exterior, and ε₁ = ε₀(10⁸, 1/40) is H2's constant.
  Because ε₁ is defined only through H2, EXT′ as written depends on H2's constant. The form "for every fixed ε > 0" in
  place of ε₁/8 is stronger and free of H2. Use in step 6′: (b + Λ_b)/(b − 1) ≤ Λ_b for b ≥ 3, so step 6′'s bracket is
  ≤ (b − 1)(1 + o(1))·LHS_r [P, REFEREE-P15 §6].
- **EXT-b**, in the upper-bound direction for (2e) and as stated for (3e). This is now proved (§3).

Where each part enters is C1.3 §3, step 6′. The count clause replaces §8 (1) and the atypical clause replaces H4, both
summed over the compatible pairs exactly as the r-th term of Q₁ needs them. Relation to EXT: (EXT-a ∧ EXT-c) ⇒ EXT′ with
C₁ = C₂ = C_X [P, sum the inequalities over 𝒫_r]. The converse is not claimed: EXT′ is aggregated and one-sided.

**Constants [P, V].**
- κ₀ = L²/(m(m − 1)), κ₁ = 4(n_e)₂L/(b)₃ and κ₂ = (n_e)₄/(b)₄, with n_e = b − L.
- Their limits are 4/25, 64/125 and 256/625; the threshold (4 − κ₀)/(κ₁ + κ₂) → 25/6.
- κ₁ → 0.512 against the exact model share f₁ → 0.4608: the bound counts the case "both copies of the other doubled label in
  the middle" with weight 1 instead of 1/2 (#arr(Z) ≤ L!), so κ₁/f₁ → 2/(1 + q) = 10/9 with q = 4/5 (REFEREE-P15 §5). κ₂ = f₂
  exactly.
- `EX/p15/verify.py` (3), output `verify.out`: the threshold is 4.1426 at b = 2^5, 4.1654 at 2^10, and 4.16667 at 2^20
  and 2^40.
- In the uniform model C₁ = C₂ = 1, so the bound would be (4/25 + 576/625)·M₁ = 1.0816·M₁: a margin factor of 3.70 under
  the allowed 4·M₁.

## 2. H4 is a consequence of the paper's §4 (2) [P]

**Theorem H4.** Let b → ∞ through admissible prime powers and let n be uniform on A_b. For every fixed ε > 0,
Pr(bias(D) > ε | X) ≤ exp(−(c(ε) + o(1))·b) with c(ε) = min(ε²/8, λ₀²)/10, λ₀ = 1/(240e). In particular Λ_b·Pr(bias(D) > ε | X) → 0,
which is H4 and hence H4′.

*Inputs [R].*
- **§4 (1)–(2):** §4 (1)'s first assertion is Pr(J) = (1 + O(b^(−1/9)))·(b)_m/b^m (line 201). §4 (2): on the event J (distinctness of the m = b − L − t_s − 2g tested exterior positions; the paper's line 199), the
  unused set D₀ of size d = L + t_s + 2g satisfies Pr(W ⊆ D₀ | J) ≤ C′·(d)_w/(b)_w uniformly in |W| = w ≤ b/20. This holds
  on any class or union of classes modulo b − 1, so on A_b (line 186). H8 checked that C′ depends only on the fixed T, H
  (H8 §3).
- **§8 (1):** Pr(X) = (1 + O(b^(−1/9)))·(b)_(b−L)/b^(b−L) ≥ e^(−0.48b) for large b (H8, §8.3).
- Notation: t_s = 2(g − v), g = ⌈Gb/log b⌉ for the paper's fixed G, d = b − m = L + t_s + 2g.

(Repair R2, applied: the first draft used §8 (3), (6) for step 1; §4 (1) with §8 (1) gives the same bound directly, so H3⁺
no longer contains §8 (3), (6).)

*Proof.*
1. **J has larger mass than X by at most e^(O(b/log b)).** By §4 (1) and §8 (1), for large b,
   Pr(J)/Pr(X) ≤ 2·[(b)_m/b^m]/[(b)_(b−L)/b^(b−L)] = 2·b^k/(d)_k with k := d − L = t_s + 2g, since (b)_(b−L) = (b)_m·(d)_k.
   As (d)_k ≥ L^k and b/L ≤ 5, Pr(J) ≤ 2·5^k·Pr(X) = e^(O(Gb/log b))·Pr(X).
2. **Exponential moments on J.** Let f: [b] → [−1, 1] have mean f̄ over [b], put h = 1 + f ≥ 0, and fix
   0 < λ ≤ λ₀ := 1/(240e). The identity exp(λΣ_(x∈D₀) h(x)) = Σ_(W⊆D₀) ∏_(x∈W)(e^(λh(x)) − 1) has nonnegative
   coefficients, so
   E[exp(λΣ_(D₀) h) | J] = Σ_(W⊆[b]) ∏_W(e^(λh) − 1)·Pr(W ⊆ D₀ | J).
   - For |W| ≤ b/20 use §4 (2): Pr(W ⊆ D₀ | J) ≤ C′·Pr(W ⊆ U), with U a uniform d-subset of [b].
   - For |W| = w > b/20 use Pr ≤ 1, e^(λh) − 1 ≤ e^(2λ) − 1 ≤ 6λ and C(b, w) ≤ (20e)^w. These terms sum to at most
     Σ_(w>b/20)(120eλ)^w ≤ 2·2^(−b/20).

   Hence E[exp(λΣ_(D₀) h) | J] ≤ C′·E exp(λΣ_U h) + 2^(1−b/20). Multiplying by e^(−λd(1+f̄)) ≤ 1, and using Hoeffding (1963,
   Theorem 4: sampling without replacement is dominated by sampling with replacement for convex functions; then Hoeffding's
   lemma for range 2),
   E[exp(λΣ_(D₀)(f − f̄)) | J] ≤ C′·e^(dλ²/2) + 2^(1−b/20).
3. **Large deviation for D₀.** By Markov's inequality with λ = min(s, λ₀),
   Pr(Σ_(D₀)(f − f̄) ≥ s·d | J) ≤ (C′ + 2)·exp(−min(s, λ₀)²·d/2 + o(b)).

   For 1 ≤ h < b apply this to f = ±cos(2πh·/b) and f = ±sin(2πh·/b) (f̄ = 0), with s = ε/(2√2): if
   |mean_(D₀) e(h·/b)| > ε/2, one of the four sums is ≥ s·d. A union over h and d ≥ b/5 give
   Pr(bias(D₀) > ε/2 | J) ≤ 4b(C′ + 2)·exp(−c(ε)b + o(b)).
4. **From D₀ to D.** On X ⊆ J, D ⊆ D₀ with |D₀ ∖ D| = k := t_s + 2g = O(b/log b). Then
   |mean_D e(h·/b)| ≤ (d/L)|mean_(D₀) e(h·/b)| + k/L ≤ |mean_(D₀) e(h·/b)| + 2k/L. For large b, 2k/L < ε/2, so
   bias(D) > ε forces bias(D₀) > ε/2. Hence
   Pr(X ∩ {bias(D) > ε}) ≤ Pr(J ∩ {bias(D₀) > ε/2}) ≤ 4b(C′ + 2)·e^(−c(ε)b + o(b))·Pr(J),
   and by step 1 this is at most e^(−c(ε)b + O(Gb/log b))·Pr(X). Since log Λ_b = O(b log log b/log b) = o(b), the theorem
   follows. □

*Earlier record.* This is the paper's own §8.5 argument (line 721–726, re-derived in H8 §8.5), run on J at a fixed deviation
instead of at C√(log b/b). The difference is that §4 (2) gives inclusion bounds for lists of linear size (|W| ≤ b/20),
whereas (1a) gives them only for |W| ≤ b^(1−δ). C1.3 had considered (1a) alone (C1.3 §3, "What the paper gives") and
missed §4 (2): that judgement in C1.3 is withdrawn here.

**Corollary [P].** C1.3's Theorem B holds without H4: under H1, H2 and H3⁺, Q₀ = (1 + o(1))·M₀ and
Q₁^(0) ≤ (1 + o(1))·(L²/(m(m − 1)))·M₁ ≤ (4/25 + o(1))·M₁. (C1.3's proof with H4 supplied by Theorem H4.)

## 3. EXT-b is a consequence of §10 (1), (1t) [P]

**Proposition.** Uniformly in r ∈ {1, 2}, R, w ∈ [.01L, .03L] and the tests:
- (2e) on X^R: E[1_(X^R)Ψ(D, W)] = E[1_(X^R)Ψ(D, W*)] + e^(−ω(b)) for every test 0 ≤ Ψ ≤ 1 of (D, W);
- (3e) on X^R: for e^b ≤ E ≤ N^(10⁻⁹) and H(κ) > E^50000, |E[1_(X^R)Φ(D, V)e(κM/A)]| ≤ b^(O(1))4^b/E, with |Φ| ≤ 1.

*Proof.* Follow the passage from §10 (1) to (2e), (3e) exactly as H10 re-derived it (H10 §3, item P; paper line 1021). Only
the enumeration of the outside sets changes.
- **The decomposition.** Every exterior digit lies in exactly one of three places:
  - the low block (square and cube positions < L − t), a function of x = n mod P;
  - the guards (S, C mod T, ⌊H/B⌋);
  - the high block, a function of the two monotone high words, with ≤ 2N/T + 2 cuts on the band.

  For a multiset S_lo of labels, A_lo(x) := 1[the low digits have multiset S_lo] is a function of x. For a multiset S_hi,
  Z_hi(n) := 1[the high digits have multiset S_hi] is constant between those cuts. Hence

      1_(X^R)·Ψ(D, W) = Σ_((S_lo, S_hi)) A_lo(x)·Z_hi(n)·F(S, C, H),
      F := 1[guards ⊎ S_lo ⊎ S_hi has the pattern of X^R]·Ψ(D, W),

  with D = [b] minus all exterior labels, a function of the guards and of the fixed multisets.
- **The count.** Only multisets in which every label has multiplicity ≤ 1, or 2 for labels of R, can contribute. There are
  at most 2^b·3^r of them per block, so at most 4^b·9^r pairs. This is b^(O(1))·4^b, where the paper had ≤ 4^b sets.
- **The projection.** D does not involve the averaged ends W, so ΠF = 1[…]·E_(W*)Ψ(D, W*) and
  Σ A·Z·ΠF = E_(W*)[1_(X^R)Ψ(D, W*)] pointwise.
- **The class.** The class characters of A_b separate as in H10 (coefficient sum ≤ b − 1).
- **(2e).** Apply §10 (1) with E = e^(Kb) to each pair. The total error is b^(O(1))·4^b·e^(−Kb) for every K, i.e. e^(−ω(b)),
  uniform in Ψ, w, r, R.
- **(3e).** Apply (1t) to each pair with the test Φ(D, V); the error is b^(O(1))·4^b/E. □

*Earlier record.* This is C1.3's judgement "EXT-b looks like the cheapest" (C1.3 §3), now proved. The mechanism is H10's item
P with multisets in place of sets.

## 4. What remains, and one sufficient statement

**EXT-a⁺ (open for r = 1, 2).** There is a constant C_X such that, uniformly in r ∈ {1, 2}, R with |R| = r, and W ⊆ [b] ∖ R
with |W| ≤ b/20 + 2:
- Pr(X^R ∩ {W ⊆ D}) ≤ e^(o(b))·ν(R, W), the e^(o(b)) uniform in R and W;
- Pr(X^R ∩ {W ⊆ D}) ≤ (C_X + o(1))·ν(R, W) when |W| ≤ 2.

(Repair R6: the range b/20 + 2 is what the proof below uses, since it applies the first clause to A ∪ W. Alternatively cut
the expansion at b/20 − 2 and take λ₀ = 1/(252e).)

**The case r = 0 [P] (repair R7; the first draft's sentence "which hold for R = ∅, with constant 1 + o(1)" was wrong at linear
list size).** For R = ∅ the paper gives inclusion on X, Pr(W ⊆ D | X) ≤ C_δ(L)_u/(b)_u, only for |W| ≤ b^(1−δ) ((1a), line
674), and its constant is C_δ = C′ + o(1), not 1 + o(1) (H8 §3). [J: that the constant tends to 1 for bounded u follows from
line 250, but neither the paper nor H8 states it.] At linear |W| the paper gives inclusion on J, not on X. With e^(o(b)) in
place of a constant, the first clause does hold for R = ∅, from §4 (1)–(2) and §8 (1):
Pr(X ∩ {W ⊆ D}) ≤ Pr(J ∩ {W ⊆ D₀}) ≤ 2C′(b − w)_m/b^m, while ν(∅, W) = (b − w)_m/b^m·(b − w − m)_k/b^k ≥ (b − w)_m/b^m·(0.14)^k
with k = O(b/log b), so the ratio is e^(O(b/log b)) (REFEREE-P15 §6). The second clause for R = ∅ is (1a) with constant C_δ.

**Proposition [P].** EXT-a⁺ ⇒ EXT′ with C₁ = C₂ = C_X.

*Proof.*
- **Count clause.** This is EXT-a⁺ with W = A, summed over 𝒫_r.
- **Atypical clause.** Fix (R, A) and let E := X^R ∩ {A ⊆ D}. Run §2's steps 2–3 on E in place of J, expanding
  exp(λΣ_(D∖A) h):
  - For |W| ≤ b/20 (so |A ∪ W| ≤ b/20 + 2) the coefficients are bounded by e^(o(b))·ν(R, A ∪ W) =
    e^(o(b))·ν(R, A)·Pr(W ⊆ U′), with U′ a uniform (L + r − 2)-subset of [b] ∖ (R ∪ A). Under the uniform model, given
    X^R ∩ {A ⊆ D}, D ∖ A is exactly such a subset [P].
  - Centring: the mean of e(h·/b) over [b] ∖ (R ∪ A) is O(1/b), not 0; this shifts the threshold by O(1/b) and is absorbed.
  - For |W| > b/20, Pr(E ∩ {W ⊆ D}) ≤ Pr(E) ≤ e^(o(b))·ν(R, A), and the tail is as in §2.

  This gives Pr(E ∩ {bias(D) > ε}) ≤ 4b·e^(−c(ε)b + o(b))·ν(R, A), the shift by the two labels of A costing
  e^(4λ) = O(1). Multiplied by Λ_b = e^(o(b)) this is o(ν(R, A)). The proof uses the first clause's constant only multiplied
  by e^(−c(ε)b), which is why e^(o(b)) suffices. Summing over 𝒫_r finishes the proof. □

Hence, with §§2–3: **H1 + H2 + H3⁺ + EXT-a⁺ (C_X < 25/6) ⇒ conj1** [P], via Theorem C of C1.3 with H4 and EXT-b proved.

**Proof of Theorem P15 [P].** It is C1.3 §3, Theorem C, unchanged except in three places, so it is not repeated:
- its step 6′ uses EXT′ in place of EXT-a and EXT-c (they are needed only summed over 𝒫_r, as displayed in §1);
- Theorem H4 replaces H4;
- §3's Proposition replaces EXT-b.

The step 3 identity for 1_(X^R_D) (C1.3, proof of Theorem C, point (1)) and Lemma M (C1.3 §3) are already proved there.

## 5. The paper's count, step by step, for an exterior with at most two doubled labels

Marks: **unchanged**; **explicit factor** (changes by a stated factor or a stated identity, proved here); **expected explicit
factor, sketch** [J] (a one-line reason, no written proof; repair R3); **open** (needs a re-proof not done here; the reason is
given). Theorem P15 uses none of the [J] rows; they bear only on the open route to EXT-a⁺. "Read" columns follow H8 / H10 / H27.

| step (paper) | what it does | mark for X^R | why |
|---|---|---|---|
| §10 (1), (1t) | end comparison for any bounded test A(x)Z(n)F | **unchanged** | test-agnostic (H10) |
| §10 (2e), (3e) | passage to tests of (D, ends) on X | **explicit factor** b^(O(1)) [P, §3] | multisets instead of sets in the outside enumeration |
| §7 (1) | cube-window comparison, full joint test | **unchanged** | no Fourier condition on the test (H8 §8.1) |
| §8.1 (3) | Pr(X) = p_c Pr(X₁) | **expected explicit factor, sketch** [J] | outside multisets b^(O(1))4^b; ΠF is the iid-uniform completion of the two g-windows given the rest. When R-copies may sit in the windows, Pr(X^R) becomes a sum of ≤ 3^r terms p_c(s)·Pr(X₁^(R,s)), each with its own rest event needing its own count (REFEREE-P15 §4) |
| §6 (1) | central-square comparison, any F with \|F\| ≤ 1, \|ΠF\| ≤ 2 | **unchanged** | test-agnostic (H8, H27 item 5) |
| §8.2 (4) | projection identity of the square window | **expected explicit factor, sketch** [J] (the finite identity extends; not written out) | with a doubled copy in M, the y′ completing the pattern are the arrangements of a multiset; the identity becomes mean·[1 + Σ_θ e(θM)E e(−θM′)] with M′ a uniform arrangement of a multiset with ≤ 2 doubles. Same proof (an identity in the finite test) |
| §5 (1) / §8.2 (5) | Σ_θ\|E e(θM′)\| small on average | **expected explicit factor, sketch** [J], given the inclusion hypothesis (open) | Lemma M's run reduction (C1.3 §3) carries over: the longest run free of doubled copies has length ≥ (t_s − 4)/5 and its label set is a uniform subset of D, so §5 (1) applies to it with sample-length constant 2(G − 1000)/5. G is chosen larger; §5 allows any large constant (H8 §8.2). Θ is invariant under ×b^s. §5's inclusion hypothesis on J^R is part of EXT-a⁺'s §4-analogue |
| §8.2 (6), §8.3 | truncation, telescoping | **expected explicit factor, sketch** [J] | Markov as in H8; the telescoping is the chain rule for iid uniform digits, so the product of window factors with the outside model is ν exactly |
| §8.4 (1a), (2a) | inclusion through the windows | **expected explicit factor, sketch** [J], given the J^R analogue of §4 (2) | same measures μ_A, with the R-copies fixed |
| §8.5 (3a) and H4 | bias of D | **proved** at a fixed ε for R = ∅ [P, §2]; for R ≠ ∅ given EXT-a⁺ [P, §4] | |
| §4 (1), (2) | joint transfer of low and high inventories, lists ≤ b/20 | **open** | it rests on §§2–3, whose step tests are distinctness tests made into products by random signs |
| §3 step (offsets → surviving lists) | equidistribution of the next m-digit block for any [0, 1] test (line 160) | **unchanged** | test-agnostic [R, H27 item 2] |
| §3 sign identity | distinctness of old ∪ new as a product of an old test and a new test, averaged over signs | **explicit factor** [P, V] | extends to prescribed doubled labels: give signs only to labels outside R and split each x ∈ R by its count in the old block (0, 1, 2). Identity proved below and checked exhaustively |
| §3 iteration, normalisation | q_d/p_d = q_T/p_T + O(b^(−2)) | **open**, expected explicit factor [J] | with r copies the model p_d gains a factor of order d^(2r)/b^r and the recursion couples patterns (copies old/old, old/new, new/new). The step error 4^d·b^(−m/32) normalised by p_d^R is larger by at most b^r, absorbed by taking T larger. Not written out |
| §3 fixed depth | collisions at depth ≤ T | **open**, expected harmless [J] | prescribed coincidences at fixed depth are not model-like: for b = 2^k the units digits of n² and n³ coincide with probability ≍ b^(−1/2) (n₀ = 1, or 2^⌈k/2⌉ \| n₀), against 1/b in the model (line 180, re-derived in H8 §3). Relative to ν(R, ·), which sums over ≍ b² position pairs, the deviation is O(T⁴·b^(−3/2)), so it should not matter; not written out |
| §2 | leading inventories (real-variable transfer, random-sign calculation, line 248 "omit signs for the missing positions") | **open**, expected explicit factor [J] | the same sign extension applies; the transfer is real-variable and coincidences among leading digits have smooth probability ≈ 1/b. Not re-derived |
| §4.2 | interchange of T low and H high starting pairs | **open** [J] | needs the pattern version of the starting-pair ratio; for bounded lists the paper's ratio is 1 + O(1/b) (H8 §3), and the pattern analogue should be 1 + o(1) as well |

**The sign identity with prescribed doubled labels [P, V].** Let o and w be words over [b], R ⊆ [b], and s: R → {0, 1, 2}.
For ε ∈ {±1}^([b]∖R), put
- T_o(ε) = 1[count_o(x) = s(x) ∀x ∈ R; the labels of o outside R are distinct, each with ε = +1];
- T_w(ε) = 1[count_w(x) = 2 − s(x) ∀x ∈ R; the labels of w outside R are distinct, each with ε = −1].

Then, with N_o = |o| − Σs and N_w = |w| − Σ(2 − s),

    2^(N_o+N_w) · mean_ε T_o(ε)·T_w(ε) = 1[the R-counts are as s prescribes; non-R labels are distinct within o, within w, and between o and w].

*Proof.* A non-R label used in both words needs both signs, so the product vanishes. Each of the N_o + N_w used non-R labels
has its sign fixed, with probability 1/2 each. Unused labels are free. □

Summing over s gives the indicator that o ⊎ w has R doubled and the rest distinct, as a sum of 3^r products. This is what
§3's step needs [J: the projection step "given the old block succeeds, the new block is uniform" then yields an explicit
falling-factorial factor for each s].

[V] `EX/p15/verify.py` (2): exhaustive over all words and all sign vectors for (b, |o|, |w|, R) = (4, 2, 2, {0}),
(4, 3, 2, {1}), (5, 2, 3, {0, 3}), (5, 3, 3, {2}): 65,840 cases, 0 mismatches.

**Where exactly the method stops [J].** In §5's chain, the comparisons of §§6, 7, 10, EXT-b and the H4 argument go through
with proofs here; §8's window steps for patterns are sketches (the [J] rows). The one place not done is the pattern version
of the transfers §§2–4, which carry the whole outside count. The sign identity above removes the obvious obstruction
(distinctness was made into a product by signs; prescribed doubles are compatible with that). What is missing is the
bookkeeping: coupled recursions over where the copies sit, the normalisation by p_d^R, the fixed-depth base case with its
arithmetic coincidences, and the interchange of §4.2. I estimate this as a re-writing of about lines 42–254 of the paper,
by a measured leg rate of several hours for a prover plus a referee. It is not a new idea, but it is not done.

## 6. The counts by exterior type: upper bounds with explicit constants

- **r = 0 (model share 0.1296)** [P]: under H1–H3⁺, Q₁^(0) ≤ (4/25 + o(1))·M₁ (§2, corollary). Constant 0.16 against the
  model's 0.1296.
- **r = 1 (model share 0.4608) and r = 2 (0.4096)** [P, conditional on EXT′]: Q₁^(1) ≤ (C₁κ₁ + o(1))·M₁ and
  Q₁^(2) ≤ (C₂κ₂ + o(1))·M₁ with κ₁ → 0.512 and κ₂ → 0.4096. The 0.512 is above the model's 0.4608 by the dropped weight 1/2 of a
  doubled middle label: the ratio is 10/9 (§1, Constants).
  - Requirement: C₁·64/125 + C₂·256/625 < 96/25. With C₁ = C₂ = C this is C < 25/6.
  - Margin in the model (C = 1): 1.0816·M₁, a factor of 3.70.
  - **Not proved: any value of C₁, C₂ under H1, H2, H3⁺ alone.** That is EXT′.
- **Measured analogues at small bases [V]** (`EX/p15/ext.c`, `ratios.py`, outputs `all_runs.txt`, `ratios.out`). These
  are the empirical counterparts of C₀, C₁, C₂: the true aggregated sums S_r over A_b divided by |A_b| times the model
  sums. S₀ uses #odd·#even pairs on X; S₁ and S₂ are the sums over 𝒫₁ and 𝒫₂ of EXT′'s count clause.

  | b | \|A_b\| | X₀ | X₁ | X₂ | S₀ (count) | S₁ (count) | S₂ (count) |
  |---|---|---|---|---|---|---|---|
  | 22 | 80,406 | 0.44 | 0.77 | 0.79 | 0.39 (21) | 0.80 (148) | 0.82 (83) |
  | 24 | 98,707 | 0.98 | 0.54 | 0.67 | 1.17 (17) | 0.64 (36) | 0.63 (23) |
  | 28 | 5,749,318 | 0.54 | 0.83 | 0.87 | 0.54 (137) | 0.75 (685) | 0.85 (488) |
  | 30 | 34,095,592 | 0.81 | 0.77 | 0.81 | 0.83 (267) | 0.77 (972) | 0.89 (804) |
  | 32 | 150,656,514 | 0.75 | 0.77 | 0.78 | 0.75 (1,409) | 0.75 (4,717) | 0.78 (3,038) |

  X_r is the share of A_b with r doubled exterior labels (others distinct), divided by the uniform model. At the even bases
  22–32 of the table the measured C₁, C₂ lie in 0.63–0.91 (b = 20: 0.91, 0.79). **Only b = 32 lies in the family ℬ; 20, 22,
  24, 28 and 30 are not prime powers at all**, so the paper's statements do not apply there, and b = 64 is out of reach (the
  band runs to 64^13). The table is evidence only about small-base counts of the same shape. It is no evidence on the
  asymptotic constants, and at b = 32 only one base of ℬ. [J] Even b = 32 is far from the asymptotic regime (b^(−1/9) = 0.68
  there, H8). The table shows only that repeated-label exteriors are not out of line with distinct ones
  where they can be counted. It proves nothing. Q₁ = 0 at every b from 12 to 32 that was run, so the level-one split by r is
  empty there (Q₁ by r: b = 8: (0, 1, 0); b = 10: (0, 1, 0)).

## 7. Verification

- **Exterior-pattern counter [V].** `ext.c` (C, 128-bit) against `ext_ref.py` (independent Python):
  - identical output for every b = 8–20 (`ivory_ext_small.txt` = `ivory_ref_small.txt`; `ivory_ext_mid.txt` =
    `ivory_ref_mid.txt`; `diff` empty), on ivory under the wrapper;
  - b = 20 identical on ivory and the M4;
  - the A_b-only mode agrees with the full mode at b = 20, 22, 24;
  - three counts agree with a third program by another agent (H8's `xcount.c`): X on I_25 = 73, X on A_25 = 15,
    X on A_32 = 138;
  - |A_32| = 150,656,514 agrees with C1.3's `qcount.c`.
  - M4 runs: `./ext b` for b = 20–28 (20 s in all), `./ext 29` (alone, 164 s), `./ext 30 A` (11 s), `./ext 32 A` (25 s).
    `./ext 30` without the A_b filter was stopped by its own 140 s alarm and replaced by the A-only run.
- **ν(R, A) [V].** The closed form n_e!/(2^r(n_e − 2r)!)·(b − r − |A|)_(n_e−2r) matches brute-force enumeration of all words
  for 3 ≤ b ≤ 6, word length ≤ 6, R ∈ {∅, {0}, {0, 1}}, |A| ≤ 2: 245 cases, 0 mismatches (`verify.py` (1)).
- **The sign identity [V]:** see §5.
- **The constants [V]:** `verify.py` (3), exact rationals.
- **Not verified by computation:** Theorem H4 (asymptotic; nothing at reachable b tests it), and the propositions of §§3–4
  (proofs only).

## 8. What I did not check

- The paper's §§2–4 were not re-derived for patterns; they are the open part. §§11–16 were not read (not used here).
- §10 (1), (1t) and §4 (1)–(2) are used as H8, H10 and H27 read them, not re-read line by line here.
- The H1 threshold K: I kept C1.3's K > 1 + 2.2 ln 2 for the upper bounds. Whether Q-ROUTES Proposition K's K > 2.3322
  also serves the upper-bound direction was not checked.
- The pattern versions of §8's window steps are sketches ([J] rows of §5), needed only for the open route to EXT-a⁺, not for
  Theorem P15 as stated.
- The referee's list of what he did not check (REFEREE-P15 §9): whether the outside Lean development contains §4 (2) or a
  two-sided §8 (1) for b = 2^k; §§2–3 of the paper and the pattern versions of §§2–4; §10 (1), (1t) themselves (H10's reading
  used); C1.3's Theorems B and C beyond the places P15 changes (REFEREE-C1H relied on); whether Proposition K's K > 2.3322
  serves the upper bounds (his judgement: it does, since every D in (B.3) has |D| = L or L + r; not written out); H1 itself.

## 9. Dead end / open, one paragraph (for `DEAD-ENDS.md` or P15)

**P15 after the first attack (2026-12-23).**
- H4 is proved from the paper's §4 (1)–(2) and §8 (1): §4 (2) gives inclusion bounds for lists of linear size on the outside event J, so a Chernoff
  bound at fixed deviation gives Pr(bias(D) > ε | X) ≤ e^(−c(ε)b). (C1.3 had looked only at (1a), which is limited to
  lists of size b^(1−δ).)
- EXT-b is proved from §10's comparisons, which are test-agnostic. §8's window steps for patterns are only sketched.
- What remains is one estimate, EXT′: an aggregated upper bound with C₁·64/125 + C₂·256/625 < 96/25 for level-one-pattern exteriors with
  one or two doubled labels. A sufficient form is EXT-a⁺, the paper's §4 (1)–(2) for exteriors with prescribed doubled labels.
- The paper's sign identity extends to prescribed doubles (proved). The coupled recursions of §§2–4, the fixed-depth base
  case, and the starting-pair interchange are not re-done.
- Measured analogues of the constants at the even bases 20–32 are 0.63–0.91 (only 32 is in ℬ).
- Conjecture 1 is still not reduced to H1–H3. The case r = 0 of EXT-a⁺ (with e^(o(b))) is proved.

## 10. Housekeeping

- ivory:
  - one `cc -O2` of `ext.c`;
  - `ext` for b ≤ 24, each a few seconds;
  - `ext_ref.py` for b ≤ 20, under 4 minutes in all;
  - `verify.py`, under a minute.

  All under the wrapper; load 0.10–0.20 before each.
- M4: the busy count was 2, 3, 3 and 3 before the four runs; one process at a time; each run under 5 minutes; files in
  `~/claude/exq-p15/`.
- Nothing of mine is running on either host (17:10 UTC).
- Nothing was written under /tmp; the clone was only read; no subagents.
- Rules not followed: none.
