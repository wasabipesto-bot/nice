# Referee report on EX/Q-CUBES.md (assignment Q2 of brief 2 of line EX)

Written 2026-12-23 15:23 UTC by a referee agent of this program, alone. Report under review: `EX/Q-CUBES.md` (written
15:10 UTC), its checks `EX/q2/checks.py`, `checks.out`. My folder: `EX/q2-ref/`. Labels as in rule 8: **[P]** proved
here, **[C]** verified by computation (script, command, output), **[R]** read (source, place), **[S]** a source's claim
(unchecked), **[J]** my judgement. "The author" = agent Q2. Section numbers §n refer to Q-CUBES.md.

## Verdicts in one table

| Item | Verdict |
|---|---|
| 1. Theorem A (statement and every step) | **Proved as stated.** Two wording repairs to the §0 summary (below) |
| 2. Corollary C1 | **Proved as stated.** b₀ = b₀(ε, K) only; astronomically large |
| 3. C2, C3, b^(−1/2) attained | C2 **proved**; C3 **proved with a repair** (missing E_run term; ill-defined "−o(L)"); attainment **proved** |
| 4. Relation (R), decoupling refutation, "no contradiction with H1" | **Proved**; the refutation can be **strengthened** to flat ψ (below) |
| 5. O1, O2 | O1 **stated nearly exactly** (boundary repair); "W(θ) ⇒ Lemma Q for \|S\| ≤ (2θ − ε)L" **proved**. O2 is a judgement, correctly labelled in part |
| 6. Correction to Q-LITERATURE | **Right**, with the scope given below |
| 7. Numerics | No explicit inequality refuted; Theorem A's displayed bound is vacuous (> 1) at every computable base, so I tested its steps |
| 8. Labels | Five statements marked [P] or unlabelled are judgements (list below) |

## 1. Theorem A

**Statement (as I read it, and as the proof supports it).** b = p^r, P = {n ∈ [U, U + Y) : n ≡ r₀ mod q₀}, gcd(q₀, p) = 1,
U + Y ≤ b^L. Positions of n² and n³ are split as LOW (< k, both powers; arbitrary factors), BAND_e = [a_e, A_e) (arbitrary
factors, paid for by 𝒲 = ∏_band W(φ_j)), TOP_e = [P_e, ∞) (arbitrary factors), GAP_e (factors ≡ 1). The conclusion is the
displayed inequality with E_run = 2RX₁/M₀, R = b^(2L−P₂) + b^(3L−P₃) + 1, σ₃, σ₂ exactly as written. Every constant is
explicit; the only non-explicit object is the choice of ε in C(ε) = (2/ε)^(2^(1/ε)). The "exponent Δ" of the summary
appears only in C2, through the parameter choices (σ₃, σ₂ ≤ b^(−ΔL/4 + εL/2 + O(log L))). Uniformity: the bound depends on
P only through M₀ = ⌊Y/Q⌋ and on the run structure only through X₁; it is uniform in r₀, U, the factors and the bands.

I re-derived every step [P]:

- **Lemma 1 (i)** (factorisation y = vb^a + u): correct. **(ii)** Ĝ(h) = ∏_s φ̂_s(hb^s/b^w) because the digits of a
  uniform v ∈ ℤ/b^w are independent and uniform; hb^s/b^w ≡ (η + θ)/b mod 1 with η the digit of h at place w − s − 1 and
  θ ∈ [0, 1), so |φ̂_s| ≤ w_η(φ_s) (φ̂ is 1-periodic), and h ↦ (digits) is a bijection: Σ_h|Ĝ(h)| ≤ ∏ W. Correct; the sign
  convention e(−βd) of w_j agrees with that of φ̂. **(iii)** |κ(h)| ≤ min(1, 1/(2b^a‖h/B‖)); for h ≡ h′ mod b^w the
  b^a points j + h′/b^w are 1-spaced on ℝ/b^aℤ, ≤ 2 at distance < 1, ≤ 2 in each [m, m + 1): sum ≤ 2 + H(b^a/2) ≤ 3 + a ln b.
  Correct. **(iv)** q_h is a power of p dividing B; q_h ≤ b^a forces q_h | b^a, and then κ sums b^a/q_h full periods of a
  nontrivial character. Correct. Consequently a nonzero Γ̂_e(h) has h ≡ 0 or q_h ≥ p·b^(a_e) (powers of p above p^(ra)).
- **Lemma 2.** φ̂(β) = Σ_h φ̂(h/b)K(h − bβ), K b-periodic, so Σ_j sup_t|φ̂((j+t)/b)| ≤ W(1)·Σ_h|φ̂(h/b)|; W(1) ≤ 2 +
  Σ_(1≤j≤b−2) 1/(2 min(j, b−1−j)) ≤ 3 + ln b. Correct. Gauss sums: for odd p, completing the square (2c invertible) gives
  every |φ̂(h/b)| = b^(−1/2); for b = 2^r, r ≥ 2, the moduli are 0 or (2/b)^(1/2) and Parseval forces ℓ¹ = (b/2)^(1/2). These
  are standard [S]; the author's computation (1) and mine (below) agree.
- **Lemma 3 (cubic Weyl).** This is the classical double van der Corput–Weyl differencing with an explicit divisor bound,
  in the form |S/X|⁴ ≤ 8τ*(1 + ln q₆)(1/q₆ + 3/X + q₆/X³), for an EXACTLY rational leading coefficient α = a′/q (so no
  "|α − a/q| ≤ q^(−2)" hypothesis is needed: the hypothesis question of the brief reduces to the size of the exact reduced
  denominator). I re-derived: |S|⁴ ≤ 2X Σ_(h₁)|T(h₁)|², Δ_(h₂)Δ_(h₁)f(m) = 6αh₁h₂m + const (the m² and m terms of f drop out,
  so the square-band phase is harmless), ≤ 4X pairs with h₁h₂ = 0, sign symmetry gives the factor 4, grouping ν = h₁h₂ < X²
  with ≤ τ* representations, 6α = a″/q₆ with q₆ = q/gcd(q, 6) because gcd(a′, q) = 1, block count ≤ X²/q₆ + 1, block sum
  ≤ X + q₆(1 + ln q₆). Expanding, the 1/X coefficient is 8/X·(1 + τ*(1 + ln q₆) + τ*) ≤ 24τ*(1 + ln q₆)/X. Correct.
- **Lemma 4 (quadratic Weyl):** |S|² ≤ X + 2Σ_(1≤h<X) min(X, 1/(2‖2αh‖)); the 1/X coefficient 1 + 2(1 + ln q₂) + 2 ≤ 5(1 + ln q₂).
  Correct.
- **Lemma 5 (divisor bound):** max_x (x + 1)2^(−xε) = 2^ε/(eε ln 2) ≤ 2/ε, fewer than 2^(1/ε) small primes. Correct.
- **Step 1 (LOW).** d_j(n^e), j < k, depends on n mod b^k; CRT (gcd(q₀, b) = 1) makes each P_s an arithmetic progression
  of difference Q = q₀b^k with ⌊Y/Q⌋ or ⌈Y/Q⌉ terms. The decomposition of E_P Π − μE_P Π_LT is exact. Correct.
- **Step 2 (TOP).** Ω is a function of (⌊n²/b^(P₂)⌋, ⌊n³/b^(P₃)⌋); each coordinate is nondecreasing along P_s and takes
  ≤ b^(eL−P_e) + 1 values, so ≤ R runs. Short runs: total length < RX₁, each term ≤ 2|J|/|P_s|. Correct.
- **Step 3 (Fourier).** Inversion on ℤ/B₂ × ℤ/B₃, Γ̂ = Γ̂₂ ⊗ Γ̂₃, Γ̂(0, 0) = μ, Σ|Γ̂| ≤ (3 + a₂ ln b)(3 + a₃ ln b)𝒲. Correct.
- **Step 4 (Weyl).** α = h₃Q³/B₃. Because B₃ is a power of p and gcd(q₀, p) = 1, gcd(h₃Q³, B₃) = gcd(h₃b^(3k), B₃) ≤
  gcd(h₃, B₃)b^(3k), so q ≥ q_(h₃)b^(−3k) ≥ p·b^(a₃−3k), and q ≤ B₃ = b^(A₃); q₆ ≥ q/3 because q is a power of one prime.
  Small denominators "after cancellation" can come only from b^(3k) (handled by the factor b^(3k−a₃) in σ₃) or from the
  6 (handled by q₆); frequencies with 1 < q_(h₃) ≤ b^(a₃) are exactly the ones Lemma 1 (iv) kills. When a₃ ≤ 3k the theorem
  is true but vacuous. Monotonicity in X and τ* ≤ C(ε)X^(2ε) ≤ C(ε)b^(2εL) (X ≤ |P_s| ≤ b^L) are right. The quadratic case
  h₃ ≡ 0 is identical with Q², q₂ ≥ q/2. Correct.
- **Transfer to A_b.** A_b is a union of classes mod b − 1 intersected with I_b; I_b is an interval (the total digit length
  is nondecreasing in n, so its level set is an interval) with |I_b| ≥ b^(L−1)/2: I re-derived all four length cases
  (b = 5L − j, j = 0..3; the intervals are [b^(L−1/3), b^L), [b^(L−1/2), b^(L−1/3)), [b^(L−2/3), b^(L−1/2)),
  [b^(L−1), b^(L−2/3)); the worst ratio is b^(1/2) − b^(1/3) ≥ 0.83 at b = 8, increasing) [P]; j = 4 (b ≡ 1 mod 5) is empty.
  The author wrote out only j = 3; the claim is right.

Two wording repairs to the summary (§0), not to the theorem: (a) item 1 says the error is b^(−ΔL/4 + o(L))·𝒲; that is
right only with ε = ε(b) → 0 (e.g. ε = 2/log₂ L makes C(ε)b^(2εL) = b^(o(L))); with fixed ε it is b^(−ΔL/4 + εL/2 + o(L)).
(b) item 3 says "∏W ≤ b^((1/4 − ε)L) ... with arbitrary factors at low/top positions": with LOW and TOP nonempty (κ, ρ > 0)
the budget is b^((Δ/4 − ε)L) with Δ ≤ 1 − κ − 2ρ < 1; the exponent 1/4 is reached only with no LOW and no TOP (κ = 0, TOP
empty, E_run = 0, which Theorem A allows but C2 as stated, with ρ > 0, does not).

**Verdict 1: proved as stated** [P].

## 2. Corollary C1

Re-derived [P]: k = 0, no TOP, no square band, cube band [L, 2L) (a₃ = L, A₃ = 2L), X₁ = M₀ ≥ b^(L−3); bracket ≤ 3b^(−L) +
3b^(3−L) + b^(9−L) ≤ 7b^(9−L); 𝒲 ≤ (2(4 + ln b))^L·b^(|S|/2); exponent |S|/2 + εL/2 − L/4 ≤ −εL/2 for |S| ≤ (1/2 − 2ε)L; the
remaining factors are b^(O(L/ log b · log log b)) = b^(o(L)); main term |μ| = ∏|mean e(c_i d²/b)| ≤ (2/b)^(|S|/2) ≤ e^(−Kb)/2 iff
|S| ≥ 2(Kb + ln 2)/ln(b/2), implied by the stated lower bound. Only |S| enters (𝒲's bound, μ's bound), not the shape of S
nor the units, and S may be anywhere in [0, L). The bound holds class by class, so on A_b.

b₀ depends on ε and K only (through C(ε), the b^(o(L)) factors and the nonemptiness of the |S| range), not on S, the units,
the class or b's prime. How large the written chain makes it [C]: `EX/q2-ref/b0.py` (run `nice -n 19 timeout 60 python3 -I
b0.py`, output `b0.out`): for K = 3, ε = 1/8 (|S| ≤ L/4) the chain closes from ln b ≈ 345 (b ≈ 10^150); for K = 3, ε = 1/16
beyond b ≈ 10^304 (the script's cap); for K = 1, ε = 1/8 from b ≈ 10^76. The theorem is purely asymptotic; this is not a
defect, but it should be said beside the result.

Remark [P, same proof]: the pure case of H1 itself follows the same way: flat factors (F ≤ η_b, W ≤ (4 + ln b)√b by Lemma 2)
on 𝒥 and ≡ 1 elsewhere give |E| ≤ η_b^(|𝒥|) + b^(−εL/3) ≤ e^(−Kb) when 4(Kb + 1)/ln ln b ≤ |𝒥| ≤ (1/2 − 2ε)L, a range
that is nonempty only for ln ln b > 40K/(1 − 4ε). Not claimed by the author; recorded for completeness.

**Verdict 2: proved as stated** [P].

## 3. Corollaries C2, C3; attainment of b^(−1/2)

**C2** [P]. R = 2b^(⌊ρL⌋) + 1 ≤ 3b^(ρL); M₀ ≥ b^((1−κ)L−2)/2 ≥ b^((1−κ)L−3); E_run ≤ 2·3b^(ρL)·2b^((1−κ−2ρ)L)/b^((1−κ)L−3) ≤
12b^(3−ρL) (the author's 12b^(4−ρL) is weaker, fine). Bracket of σ₃: 3b^(3k−a₃) ≤ 3b^(−ΔL), 3/X₁ ≤ 3b^(−ΔL) (Δ ≤ 1 − κ − 2ρ),
b^(A₃)/X₁³ ≤ b^(−ΔL): ≤ 7b^(−ΔL). Bracket of σ₂: ≤ 2b^(−ΔL/2) + b^(−ΔL) + b^(−ΔL/2) ≤ 4b^(−ΔL/2). Both σ's are
b^(−ΔL/4 + εL/2 + o(L)). Bands lie between LOW and TOP (a₃ ≥ 3κL ≥ k, A₃ < 3L − ρL). The heavy-count condition h <
(Δ/2 − ε)L and the Lemma Q consequence (with |μ| ≤ (2/b)^(|S|/2), |E Π_LT| ≤ 1) are right. Example κ = ρ = .05, Δ = .5: I
recomputed every endpoint; correct. "Budget 0.25L" is right for that example (Δ/2 = .25, minus ε); it is not a maximum:
any κ, ρ > 0 give (1 − κ − 2ρ)/2 − ε, and κ = 0 with TOP empty gives (1/2 − ε)L (C1).

**C3: proved with a repair.** As written, "|E ψ(z_p)∏φ_j| ≤ |mean ψ|·|E Π_LT| + b^(−εL/3)" drops C2's E_run term 12b^(4−ρL),
which is not ≤ b^(−εL/3) when ρ < ε/3, and the hypothesis "𝒲/W(ψ) ≤ b^((Δ/4−ε)L − 1/2 − o(L))" is not a well-defined
condition. Repaired statement [P]: under C2's hypotheses, p in the cube band, 𝒲/W(ψ) ≤ b^((Δ/4 − ε)L), and b ≥ b₀(κ, ρ, Δ, ε),

  |E_(A_b) ψ(z_p)·∏_(j≠p) φ_j| ≤ |mean ψ|·|E_(A_b) Π_LT| + 12b^(4−ρL) + b^(−εL/3).

Proof: |μ| ≤ |mean ψ| (other band means have modulus ≤ 1); 𝒲 ≤ (4 + ln b)√b·b^((Δ/4−ε)L); C2 gives the error
b^(−ΔL/4 + εL/2 + o(L))·b^((Δ/4−ε)L + 1/2) = b^(−εL/2 + o(L)) ≤ b^(−εL/3). For ψ = e(c·²/b) the right side is
(2/b)^(1/2) + o(b^(−1/2)) as claimed.

**Attainment [P, C].** With all other factors ≡ 1, C1's setting with |S| = 1 gives E e(cz_p²/b) = g + O(b^(1/2 + εL/2 − L/4 +
o(L))), |g| = b^(−1/2) (odd p), (2/b)^(1/2) (p = 2). At b = 25 over all of A_b [C, below]: max_p |E e(z_p²/25)| = .2013 against
|g| = .2000, and per class |E − g| ≤ .0026.

**Verdict 3:** C2 proved; C3 proved with the repair above; b^(−1/2) attained, proved.

## 4. Relation (R) and the refutation of single-digit decoupling

**(R), proved here [P].** Σ_j d_j(x) ≡ x (mod b − 1) since b ≡ 1. On A_b, n² + n³ = n²(n + 1) ≡ b(b − 1)/2, so the total digit sum
s(n) of n² and n³ satisfies s ≡ b(b − 1)/2 (mod b − 1), and ∏_j e(a·d_j/(b − 1)) = e(a·s/(b − 1)) = e(ab/2 + a·t) = (−1)^(ab).
**Verified by computation [C]** with my own program `EX/q2-ref/digits.c` (`cc -O2 -o digits digits.c -lm`; `./digits b`
under the ivory wrapper; outputs `digits-small.out`, `digits-25.out`): over ALL of A_b for the admissible bases b = 8, 9, 13,
17, 25 (|A_b| = 2, 5, 36, 483, 1,606,456): 0 violations of the congruence, max |∏ e(d/(b − 1)) − (−1)^b| = 1.2·10⁻¹⁶;
I_b contiguous with |I_b| ≥ b^(L−1)/2 in every case. (b = 29, 32 would need the M4; see §7.)

**The refutation (Consequence 1): correct [P].** With ψ(z) = e(z/(b − 1)), mean ψ = 1/b exactly, and ψ(z_p)T ≡ (−1)^b, so the
difference is ≥ 1 − 1/b. But this ψ has F(ψ) = 1 (take β = −1/(b − 1)), and H1 is only about flat factors, so this refutes a
statement nobody needed. **Strengthening, proved here [P]:** relative decoupling fails for a FLAT ψ as well. Take
ψ(z) = e(cz²/b + z/(b − 1)) (F(ψ) = F(e(c·²/b)) ≤ √2(3 + ln b)/√b, since F is invariant under multiplication by e(γd)), and
T = ∏_(j≠p) e(d_j/(b − 1)) over all other digits of n², n³. By (R) with a = 1, ψ(z_p)T = (−1)^b e(cz_p²/b) and
T = (−1)^b e(−z_p/(b − 1)) on A_b. By Theorem A (C1 setting, one band factor of weight ≤ (4 + ln b)√b), E[ψ(z_p)T] =
(−1)^b(g + o(b^(−1/2))) and |E T| = |mean_d e(−d/(b − 1))| + o(b^(−1)) = 1/b + o(1/b). Hence
|E[ψ(z_p)T] − mean ψ·E T| ≥ |g| − √2(3 + ln b)b^(−3/2) − o(b^(−1/2)) ≥ b^(−1/2)/2 for large b. **Verified [C]** (same
program, part (D)): at b = 25 the difference is .2001–.2021 at every middle position while |mean ψ|·|E T| ≤ .0083; at
b = 13, 17 it is .17–.31. So no "telescoping one flat digit at a time with error e^(−K′b)" can exist even for flat ψ; the
true per-step discrepancy is of order b^(−1/2), i.e. the size of the factor itself.

**"Does not contradict H1": correct [P].** F(φ) = sup over all REAL β (`EX/CONDITIONAL.md` §0, "Flatness" [R]) is invariant
under φ ↦ φ·e(γ·) for every real γ. Multiplying every free factor by e(a·d/(b − 1)) therefore maps an H1 instance to an H1
instance with the same 𝒥 and the same flatness on 𝒥 (the relation moves the character onto 𝒥, where it does not change F),
and the two averages differ by the sign (−1)^(ab). H1 predicts both are ≤ e^(−Kb); no contradiction. The author's
justification cites the bound (3 + ln b)/√b from Q-LITERATURE P4, which is proved there for b an odd prime only; for odd
prime powers the same proof works, for b = 2^r a factor √2 appears. The invariance argument above needs no bound at all.
The parenthetical "C1's proof applies to them" needs the main-term threshold adjusted to
|S| ≥ (Kb + 1)/ln(√b/(√2(3 + ln b))) (because |mean| of the twisted phase is bounded by F, not by (2/b)^(1/2)); minor.

**(AP)** [P]: d_q((1 + b^q)m) = d_0(m) for m < b^q, no carries. Correct; its consequence for block proofs is labelled [J].

**Verdict 4: proved**; the refutation should be restated with the flat ψ above, which is the form that matters for H1.

## 5. O1 and O2

**O1.** "W(θ) implies pure Lemma Q for |S| ≤ (2θ − ε)L" [P, re-derived]: in C1's setting the only sums that occur are
S_J(h) = E_(n∈P) e(h₃n³/b^(2L)) with q_(h₃) > b^L (h₂ = 0, one run), exactly W(θ)'s sums; the error is ≤ b^(|S|/2 − θL + o(L)),
and the main term needs |S| ≥ 2(Kb + 1)/ln(b/2) (this lower bound should be written into the implication). Boundary
repair: C1 covers |S| ≤ (1/2 − 2ε)L for each fixed ε with b₀(ε, K), so the exact open set is: for some fixed τ′ > 0 and
every K, all S ⊆ [.01L, .99L] with (1/2 − τ′)L < |S| ≤ .98L, uniformly in b ≥ b₀; "|S| ≥ L/2" is the right picture but
not the exact boundary. W(1/4) holds (Lemma 3, with ε → 0 as in §1 (a)). W(θ) for θ near 1/2 asks near square-root
cancellation, uniformly in h, for incomplete cubic sums of length X ≈ q^(1/2) to prime-power modulus q; I know of no
such result [J; no literature search done]. Note that Lemma 3 can never give more than X^(−1/4) for any q (its 3/X term),
so the author's "position-weighted" idea needs a different bound for q_h ≤ b^(1.5L) (complete-sum or p-adic), as the author
says [J].

**O2** is a judgement and is labelled [J] only for its last sentence; "Every ℓ¹ route stops before this" is also [J]
(see §8).

**Verdict 5:** O1 stated nearly exactly (repair above) and the implication from W(θ) is proved; O2 is an open problem
stated correctly as open, with the route-level claims being judgements.

## 6. The correction to EX/Q-LITERATURE.md

Q-LITERATURE §0 item 2 and (P3) [R] conclude from ℓ¹(φ̂) ≥ 1/F(φ) that "every ℓ¹ method is excluded for H1 and for Lemma Q".
That inference compares a per-digit ℓ¹ exponent with the small savings of the published theorems. Theorem A shows that in
the present regime the Weyl saving is a power of N (b^(−L/4) at moduli up to b^(2L)), so √b per heavy digit is affordable
for fewer than about L/2 heavy digits. The correction is right [P, via C1/C2]. Exact scope:

- **Refuted part of Q-LITERATURE's claim:** pure Lemma Q (all non-S factors ≡ 1) with τL ≤ |S| ≤ (1/2 − 2ε)L, and Lemma Q
  with arbitrary factors at LOW ∪ TOP, ≡ 1 on the gaps, and fewer than (Δ/2 − ε)L heavy band factors (C2); also the pure
  case of H1 for (4(Kb + 1)/ln ln b) ≤ |𝒥| ≤ (1/2 − 2ε)L (§2 remark). These are proved by an ℓ¹ method.
- **Standing part (as a judgement, not a theorem):** H1, and Lemma Q as stated in the brief (arbitrary bounded factors at
  ALL other positions, in particular Θ(L) arbitrary factors at middle and gap positions), are out of reach of the
  ℓ¹ × uniform-sup scheme: arbitrary factors can have W ≈ √b each, and no uniform bound over all frequencies can beat
  |P|^(−1/2) (mean square = diagonal, Parseval), so the scheme needs fewer than about L heavy expanded positions. That
  limits this scheme; it does not prove that "every ℓ¹ method" fails [J]. Q-LITERATURE's "Arbitrary free factors exclude
  them a second time" is the correct half of its sentence.

**Verdict 6: right, with this scope.**

## 7. Numerical tests

Theorem A's and C1's displayed inequalities are explicit but **vacuous at every base where A_b can be enumerated**: at
b = 25 (C1 setting, X₁ ≈ 2.7·10⁵), σ₃ ≥ (8(1 + 2L ln b)·b^(2L)/X₁³)^(1/4) ≈ 1.08 even with C(ε)b^(2εL) replaced by 1, and it is
multiplied by (3 + L ln b)𝒲 ≥ 1. So no small base can refute them; C1 and C2 are asymptotic (claimed for b ≥ b₀; the written chain closes only from b ≈ 10^76 even for K = 1).
I therefore tested the explicit inequalities inside the proof, which are claimed for every b, and the main-term
prediction.

**(a) Steps 3–4 exactly, `EX/q2-ref/fw.c`** (`cc -O2 -o fw fw.c -lm; ./fw`, ivory wrapper, 5 s, output `fw.out`) [C]. For
b ∈ {4, 7, 8, 9, 13} (p = 2, 3, 7, 13 and 2², 2³, 3²), k ∈ {0, 1}, Q = (b − 1)b^k, cube bands and square bands of width 1–3,
random factors with |φ| ≤ 1, a progression of X = 40–300 terms: (i) the Fourier identity E_J Γ = Σ_h Γ̂(h)S_J(h) with Γ̂ from
Lemma 1 (i)–(ii) holds to ≤ 3·10⁻¹³; (ii) Γ̂(h) = 0 for every h with 1 < q_h ≤ b^a (Lemma 1 (iv)), 0 violations; (iii) for
EVERY frequency with Γ̂(h) ≠ 0 (16,128 to 524,880 per case) the exact reduced denominator q of hQ^e/B satisfies
q ≥ q_h b^(−ek), 0 violations; (iv) |S_J(h)| ≤ the Lemma 3 (e = 3) or Lemma 4 (e = 2) bound with exact q₆/q₂ and exact τ*:
max ratio .20. **(b) Lemmas 3 and 4 against exact sums** (same program, part 2): 7,360 cases, p ∈ {2, 3, 5, 7, 11}, q = p^σ ≤
2·10⁵, X ∈ {q^(1/3), q^(1/2), q^(2/3), q, 2q} (≤ 2000), random units, random real β, γ and offsets: max exact/bound = .398
(Lemma 3), .390 (Lemma 4). Lemmas 3, 4 are claimed for all parameters, so these are genuine refutation attempts; none
succeeded.

**(c) Main term on A_b, `digits.c` part (Q)** [C]: max over all S ⊆ [0, L) of |E_(A_b) ∏_(i∈S) e(c_i z_i²/b)| against
|μ| = b^(−|S|/2): b = 25: |S| = 1..5 gives .2013/.2000, .0405/.0400, .0085/.0080, .0023/.0016, .0005/.0003 (units ≡ 1;
random units alike). At b = 13, 17 the averages are within noise of the main term (|A_b| = 36, 483). This is consistent with
Theorem A's main term; it cannot test the asymptotic error bound.

The M4 count was 5 and then 6 busy niced processes, so by the coordinator's rule I started nothing there; all runs were on
ivory under the wrapper, each ≤ 7 s, load ≤ 1.3. b = 29 and 32 were not run.

## 8. Labels

Statements marked [P] or unlabelled that are judgements:

1. §4 Consequence 1: "Any proof must therefore be non-relative (absolute bounds) and must see real frequencies" — a
   judgement about proofs, inside a [P] paragraph. (The strengthened refutation of §4 here makes it better supported.)
2. §5 Route 4, marked [P]: "spreading or concentrating the flat positions changes nothing; the free factors are the
   obstruction". Proved only inside Theorem A's regime (pure or low-weight factors); for H1 it is a judgement.
3. §5 Route 2: "the uniform cubic saving available is Weyl's |P|^(−1/4)" and "never for H1 or Lemma Q with arbitrary free
   factors" — judgements (the author labels only the mean-square conclusion [J]); no literature check of improved
   cubic Weyl bounds for prime-power moduli is reported.
4. §6 O2: "Every ℓ¹ route stops before this (route 2)" — judgement, unlabelled.
5. §0 item 2: "This corrects ... ('every ℓ¹ method is excluded for Lemma Q')" — right for the pure / low-weight case only
   (§6 here); as written it reads as a correction of the whole claim.

Also: §0 items 1 and 3 overstate slightly (o(L) vs εL/2; the 1/4 budget with LOW/TOP present), see §1 here. Lemma 2's
Gauss-sum moduli are correctly marked [S] + [C]. §1's |I_b| bound is marked [R] + [P] for one case; I proved all four.

## Summary for the coordinator

- **Verdicts.** (1) Theorem A: proved as stated. (2) C1: proved as stated; b₀ = b₀(ε, K), from the written chain ≈ 10^150
  for K = 3, |S| ≤ L/4. (3) C2 proved; C3 proved with a repair; b^(−1/2) attained, proved. (4) (R) proved and verified on all
  of A_b for b = 8, 9, 13, 17, 25; refutation correct but uses a non-flat ψ, strengthened here to a flat ψ; "no
  contradiction with H1" correct, because F is twist-invariant. (5) O1 nearly exact, implication from W(θ) proved; O2 a
  judgement. (6) Correction to Q-LITERATURE right, with the scope below. (7) No explicit inequality refuted. (8) Five
  judgement statements carry [P] or no label.
- **Repairs.** C3: add the term 12b^(4−ρL) (or assume ρ > ε/3) and replace the hypothesis by 𝒲/W(ψ) ≤ b^((Δ/4 − ε)L).
  Summary item 3: budget b^((Δ/4 − ε)L), Δ ≤ 1 − κ − 2ρ; 1/4 only without LOW and TOP. Summary item 1: o(L) only with
  ε → 0. O1: the open range is (1/2 − τ′)L < |S| ≤ .98L, and the implication from W(θ) needs the lower bound
  |S| ≥ 2(Kb + 1)/ln(b/2). Consequence 1: use ψ = e(cz²/b + z/(b − 1)) (F ≤ √2(3 + ln b)/√b); the discrepancy is
  ≥ b^(−1/2)/2.
- **Gaps.** None in Theorem A, C1, C2.
- **What stands as proved after my reading.** For every prime power b with b mod 5 ≠ 1 and n uniform on A_b (or any class
  mod b − 1 of I_b): Theorem A as displayed in §2 of Q-CUBES.md. Hence, for every fixed ε ∈ (0, 1/8], K > 0 and
  b ≥ b₀(ε, K): every S ⊆ [0, L) with 2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and units c_i satisfy
  |E_(A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b)| ≤ e^(−Kb) (pure Lemma Q below L/2); with arbitrary factors on positions < κL of
  both powers and ≥ eL − ρL of n^e, trivial factors on the gaps, and fewer than (Δ/2 − ε)L heavy band factors, the same
  (C2). Relative single-digit decoupling is false on A_b even for flat ψ, with discrepancy ≥ b^(−1/2)/2.
- **Not checked.** The literature on cubic Weyl sums with prime-power moduli (whether W(θ), θ > 1/4, is known); the
  author's route 3 L² estimate (not written out by the author); Q-LITERATURE's P5b (cited by the author, not re-derived by
  me); the 2-adic Gauss sum moduli beyond the computations (standard, [S]).
- **Rules.** All followed: no subagents; writes only in `EX/q2-ref/` and this file; nothing under /tmp; nothing changed in
  Q-CUBES.md or `EX/q2/`; ivory runs under the IVORY-RULES wrapper, one at a time, load read first; the M4 was not used for
  computation (busy count 5, then 6); the empty directory `~/claude/exq-q2ref/` I had created there was removed. Final
  `ps` in the hand-back.
