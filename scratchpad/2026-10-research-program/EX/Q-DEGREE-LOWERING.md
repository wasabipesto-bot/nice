# Q6: route 3 (the twisted box, degree lowering) taken to a decision

Repairs of the referee's report (`EX/REFEREE-Q6.md`) applied 2026-12-23 15:52 UTC.

Written 2026-12-23 by an agent of this program, assignment Q6 (given in the launch message; the standing rules are
brief 2 of line EX (not published)). Folder `EX/q6/` (code `tbox.c`, batch script `runs.sh`, outputs `out-*.txt`); the same code ran on
the M4 in `~/claude/exq-q6/`. Labels: **[P]** proved here (proof below), **[C]** verified by computation (script,
command, output), **[R]** read (place given), **[S]** a source's claim (unchecked), **[J]** my judgement. Points taken from the referee's report are cited as
"(referee)"; I checked each before applying it.

## 0. Verdict

**What is proved:** the configuration (exact identities I1–I3, no carries); the box-norm identity |E T| ≤ Λ^(1/4) + edge
with cut⁴ ≤ Λ-per-box ≤ cut (Lemma 3); the one-direction implication "the remaining box statement implies Lemma Q's
estimate on those boxes"; the identification of the band rows with route 2's two-slope progressions (Lemma 4); and the
refutation of the first lemma proposed for route 3 whenever the window is longer than n (Lemma 5).
**What is judgement:** that the route has nothing further to offer.

1. **No lemma toward Lemma Q was proved.** The route stops at the place named in §7.
2. [P] After the two van der Corput steps the twisted box is exactly the **box norm** of F on the boxes n₀ + r + s·b^µ,
   in the integer variable m; the twist 6rs′n is the exact second difference of m³ (I1). [P] What remains (small cut
   norm on most boxes) implies Lemma Q's estimate on those boxes; the converse is not shown. [J] Degree lowering has
   nothing to lower except box → mean, and that step is no easier than Lemma Q itself.
3. [P] On cube positions [µ, 2µ) every row of the box is a digit word along an exact progression with slope
   3(n₀+r)² mod b^µ, and the slope difference of two rows is 3(r′−r)(2n₀+r+r′): route 2's two-slope relation
   (Lemma 4). [J] In the wording of the brief ("collapse into route 2") the kill test is met; in the narrower wording of
   Q-LIT §6 (the defect becomes constant) it is not, since the defect still varies with n₀.
4. [P] The first lemma proposed for route 3 in `EX/Q-LITERATURE.md` §6 is false in every reading where the window keeps
   length w > L and the error is o(1) uniformly in g: there is a g with Λ(g) = 1 and ‖ĝ‖_∞ ≤ b^(−(σ+1)) + 2√((w ln b + 3)/b^w)
   (Lemma 5; realised at b = 5 by the referee). This meets kill criterion (a) of Q-LIT §6 for route 3 as worded there.
5. [J] Start and slope of each band progression lie on the one-parameter curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) mod b^µ (proved,
   Lemma 4(c)). This excludes arguments that replace their law by the uniform law in total variation; it does not
   exclude Weyl-sum arguments along the curve, which were not examined.
6. [C] **No flat digit-product counterexample at small base.** Exact box averages at b = 5, 7, 13: Λ − floor falls by
   about ×10 per added flat position; free factors gain no more than on the random-digit control. A real structured
   excess (about 28 control standard deviations at one flat position, b = 5; referee's measurement), cause untested,
   decays with added flat positions (§6.2).
7. Rules: §8. Author's reply to the referee: §9.

## 1. Success and failure, fixed before the work

Fixed before any box computation (written into this file at 15:19 UTC). The only box computation run before
that was a validation run at b = 5 (§6.2).
- **Success:** a proved inequality Λ ≤ C·∏_(j∈S) F(φ_j)^c + e^(−K′b) for the configuration that two van der Corput steps
  produce. It must hold with C ≤ e^(o(b)) and c > 0 independent of b, uniformly in the free factors and for
  |S| ≥ c*·L flat positions, with b → ∞ and L ≈ b/5, so that |E T| ≤ Λ^(1/4) + (boundary) gives e^(−Kb) with K > 2.53.
  For the single-flat-position question, success is Λ ≤ b^(−2+o(1)).
- **Failure:** a proof that the configuration admits no inequality in terms of Fourier flatness. Either a flat
  counterexample, or an exact identification of the configuration with a statement at least as strong as Lemma Q,
  or with route 2 (the kill tests of the literature report).

## 2. The configuration, exactly

Notation. b ≥ 2 (b prime in the computations), L ≥ 3, I = [b^(L−1), b^L). By (P1) of `EX/Q-LITERATURE.md` [R, §3; the
proof there is complete and I checked it] bounded factors reduce to unimodular ones, so all factors are unimodular:
T(n) = ∏_(j<3L) φ_j(d_j(n³)) ∏_(j<2L) ψ_j(d_j(n²)). The flat positions are j ∈ S ⊂ [1.01L, 1.99L) (cube), with
F(φ_j) ≤ η. (The letter S also names the second-step shift count below; context decides.) The first-step shifts are
0 ≤ r < R = b^ρ. The second-step shifts are s·b^µ, 0 ≤ s < S = b^σ, with µ + σ ≤ L − 1 for the identities; for a saving
e^(−Kb) the edge term of Lemma 3 needs µ ≤ L − σ − 1 − ⌈Kb/ln b⌉ (gap G2, §3). Write c(m) = ⌊m³/b^µ⌋ for the cube read from position µ upward.

**Identities (all exact, no carries).** [P; also checked by brute force, §6.1] For integers n, r, s ≥ 0 put
s′ = s·b^µ and u_(e₁e₂) = c(n + e₁r + e₂s′). Then
- (I3) (n + s′)³ ≡ n³ and (n + r + s′)³ ≡ (n + r)³ (mod b^µ);
- (I1) u₁₁ − u₁₀ − u₀₁ + u₀₀ = 6nrs + 3r²s + 3rs²b^µ;
- (I2) u₀₁ ≡ u₀₀ + 3n²s and u₁₁ ≡ u₁₀ + 3(n+r)²s (mod b^µ).
Proof. (n+s′)³ = n³ + 3n²s b^µ + 3n s² b^(2µ) + s³ b^(3µ), so (n+s′)³ − n³ is divisible by b^µ (this is I3), and
(n+s′)³ ≡ n³ + 3n²s·b^µ (mod b^(2µ)). The same holds with n + r for n. By I3, n³ and (n+s′)³ have the same remainder
mod b^µ, so c(n+s′) − c(n) = ((n+s′)³ − n³)/b^µ exactly; the same holds for the pair n + r, n + r + s′. Hence
u₁₁ − u₁₀ − u₀₁ + u₀₀ = [(n+r+s′)³ − (n+r)³ − (n+s′)³ + n³]/b^µ = [6nrs′ + 3r²s′ + 3rs′²]/b^µ, which is I1. Reducing
((n+s′)³ − n³)/b^µ = 3n²s + 3ns²b^µ + s³b^(2µ) mod b^µ gives I2 (µ ≥ 1). ∎

**Step 1 (shifts r).** |E_I T|² ≤ E_(r,r′<R) E_n T(n+r)·conj T(n+r′) + O(R/|I|) (corrected display, referee; nothing
below uses it, since Lemma 3 does both steps at once). Since (n+r)³ − n³ < 4R·b^(2L), the cube
digits above about 2L + ρ change only through a carry run, and the square digits above about L + ρ likewise. That is
the standard carry truncation, as in Q-LIT (P5b) [R]; I do not use it below. **Every cube position below 2L remains
in both copies, so the whole flat band [1.01L, 1.99L) is still present, doubled:** φ_j(d_j((n+r)³))·conj φ_j(d_j(n³)).
The free factors become the products ψ(·)·conj ψ(·) of the same free function at two related arguments.

**Step 2 (shifts s·b^µ), done as a box.** By I3, every factor at a cube or square position below µ is the same for
n and n + s′, so it cancels exactly. What remains is the window [µ, λ) of the cube (λ ≥ 2L, the carry truncation from
step 1) and [µ, L + ρ + O(1)) of the square. Write the window word as g, so F(m) = g(c(m) mod b^w, ⌊m²/b^µ⌋ mod b^(w₂)) with w = λ − µ: F carries the
square digits of the window as well (referee). Below "g∘c" is shorthand for this.
Then the configuration is

  Λ = E_(n₀) E_(r,r′<R) E_(s,s′<S) F(n₀+r+sb^µ)·conj F(n₀+r′+sb^µ)·conj F(n₀+r+s′b^µ)·F(n₀+r′+s′b^µ)
    = E_(n₀) ‖F_(n₀)‖_□⁴,  F_(n₀)(r, s) := F(n₀ + r + s·b^µ),

and the four window values form a box whose alternating sum is, by I1 applied to m = n₀ + min(r,r′) + min(s,s′)b^µ,
p = |r′−r|, q = |s′−s|, the **defect ±(6mpq + 3p²q + 3pq²b^µ)**, which varies with n₀. That is the twisted box of the literature report.
Its length: w ≥ 2L − µ ≥ L + σ + 1 > L. **The window is longer than n** (Q-LIT P5b) [P: µ ≤ L − σ − 1].

**What the flat quadratic phases become.** [P] Take a flat position j in [µ, 2µ) and φ(d) = e(c·d²/b). Call the
four window digits at j d₁ (for (r,s)), d₂ (for (r′,s)), d₃ (for (r,s′)), d₄ (for (r′,s′)). Define a, β, δ ∈ ℤ/b by
d₂ = d₁ + a, d₃ = d₁ + β, d₄ = d₁ + a + β + δ. Then exactly

  φ(d₁)·conj φ(d₂)·conj φ(d₃)·φ(d₄) = e(c·[2aβ + δ² + 2δ(a + β) + 2δ·d₁]/b)

(expand (d₁+a+β+δ)² − (d₁+a)² − (d₁+β)² + d₁²). Here δ is digit j of the box defect, up to a carry term of absolute
value at most 3 (the referee sharpens this to a term in {−2, …, 1}). For squares the defect is the constant 2rs′, so δ is fixed up to carries and the term 2cδ·d₁/b is a
linear phase of fixed slope. **For cubes the linear phase 2cδ·d₁/b in the base digit has a slope δ that moves with
n₀.** This is the variation that route 3 proposes to exploit. Exploiting it needs the base digit d₁ to vary
independently of δ.

**Single flat position.** S = {j₀}. Step 1 leaves φ(d_(j₀)) twice. Step 2 leaves four copies with the identity above.
The free factors are the box product of one arbitrary digit word on the rest of the window (cube [µ, λ) minus j₀,
square [µ, L+ρ+O(1))), which still covers more positions than n has digits.
**Positive proportion.** The product over j ∈ S of the phases above, times the box product of the free word on the
remaining window positions. The slopes δ_j are the digits of one integer D, so they are not independent across j.

## 3. What the configuration is: a box norm in the integer variable

**Lemma 3 (sandwich).** [P] Let F: [R]×[S] → ℂ, |F| ≤ 1, and let cut(F) = sup |E_(r,s) F(r,s)·χ(r)·ψ(s)| over
|χ|, |ψ| ≤ 1. Then cut(F)⁴ ≤ ‖F‖_□⁴ ≤ cut(F). For T: I → ℂ unimodular, with I₀ = [b^(L−1), b^L − R − S·b^µ),

  |E_(n∈I) T(n)| ≤ (E_(n₀∈I₀) ‖T_(n₀)‖_□⁴)^(1/4) + 4(R + S·b^µ)/|I|.

Also ‖F‖_□⁴ ≥ max(1/R, 1/S) for unimodular F, and exactly ‖F‖_□⁴ = 1/R + 1/S − 1/(RS) + (off-diagonal part).

Proof. Lower bound: |E Fχψ|² ≤ E_r|E_s F(r,s)ψ(s)|² = E_(s,s′) ψ(s)conj ψ(s′)·E_r F(r,s)conj F(r,s′), and by
Cauchy–Schwarz in (s, s′) this is ≤ (E_(s,s′)|E_r F(r,s)conj F(r,s′)|²)^(1/2) = ‖F‖_□². Upper bound:
‖F‖_□⁴ = E_(r′,s′) F(r′,s′)·E_(r,s) F(r,s)·conj F(r,s′)·conj F(r′,s). For fixed (r′, s′) the inner average is ⟨F, χ⊗ψ⟩
with χ(r) = conj F(r,s′) and ψ(s) = conj F(r′,s), so it is ≤ cut(F). Second claim: Σ_(n₀∈I₀) Σ_(r,s) T(n₀+r+sb^µ)
= Σ_n w(n)T(n) with 0 ≤ w ≤ RS, and w(n) = RS except for n within R + Sb^µ of an end of I. The weights
w/Σw and the uniform measure on I differ in total variation by at most the uniform mass of the non-core,
2(R + Sb^µ)/|I| (on the core the weights are larger than uniform), hence |E_I T − E_(I₀)E_(r,s)T| ≤ 4(R + Sb^µ)/|I|. Then |E_(n₀)E_(r,s)T|⁴ ≤ E_(n₀)|E_(r,s)T_(n₀)|⁴ ≤ E_(n₀)‖T_(n₀)‖_□⁴ by
Hölder and the lower bound with χ = ψ = 1. Diagonal: the terms with r = r′ contribute E_r E_(s,s′)|F(r,s)|²|F(r,s′)|² = 1
times weight 1/R, and the same for s = s′, with overlap 1/(RS); the rest is the off-diagonal part (it can be negative,
so the "floor" is not a lower bound; batch C has a value below it). ∎

Two gaps, closed (referee; checked by me) [P]:
- **(G1) A_b instead of I.** A_b = {n ∈ I : n²(n+1) ≡ b(b−1)/2 (mod b−1)} (`EX/CONDITIONAL.md` §1) is a union of
  residue classes mod b − 1. Since b^µ ≡ 1 (mod b − 1), on a box n ≡ n₀ + r + s, so every character e(kn/(b−1)) is
  rank-one on the box and leaves ‖·‖_□ unchanged. Expanding 1_(A_b) in these b − 1 characters (coefficients of modulus
  ≤ #classes/(b−1)) and dividing by |A_b|/|I| ≈ #classes/(b−1) gives the same bound for E_(A_b) T times a factor
  ≤ (b − 1)(1 + o(1)) = e^(o(b)).
- **(G2) The edge term needs room.** 4(R + Sb^µ)/|I| ≈ 4b^(µ+σ−L+1)/(b−1) is not small when µ + σ = L − 1. For a
  saving e^(−Kb) one needs L − 1 − µ − σ ≥ Kb/ln b + O(1), i.e. µ ≤ L − σ − 1 − ⌈Kb/ln b⌉. With σ ≈ 4Kb/ln b this is
  still µ = L − o(L), so §4's band condition µ ≥ .995L survives.

The box norm is unchanged when F is multiplied by a(r)·c(s) with |a| = |c| = 1. That is exactly why step 2 deletes
the digits below µ (by I3 they depend only on r). With the window taken up to λ = 3L (no top truncation),
|E T| ≤ Λ^(1/4) + 4(R + Sb^µ)/|I| holds exactly with F = g∘c. Truncating at λ ≈ 2L + ρ + κ instead adds the standard
carry error (the top digits are a function of s alone outside a carry set). None of the results below depend on that
choice, except that Lemma 5 uses w > L.

**Consequence: what "degree lowering" would have to do.** In the integer variable the configuration
{n₀ + r + sb^µ, …} is a linear 2-dimensional box, and Λ = E ‖F_(n₀)‖_□⁴ is a U²-type (box) quantity. [P] By Lemma 3,
E cut⁴ ≤ Λ ≤ E cut, so Λ is small iff, up to fourth powers, F_(n₀) has no correlation with rank-one twists χ(r)ψ(s) on
most boxes. The "twisted box" is this box seen through m ↦ c(m); the twist is the second difference of the cube.

Call the remaining statement A: E_(n₀) cut(F_(n₀)) is small. [P] A implies Lemma Q's estimate for the same T on those
boxes: the factors that step 2 removed are of the form a(r) (digits below µ depend on r alone, I3; with the window up
to 3L nothing lies above), so take χ = conj a, ψ = 1 and average over n₀. **The converse (Lemma Q ⇒ A) is not shown**:
rank-one twists χ(r)ψ(s) are not digit products of n. [J] So calling route 3 "a reformulation, not a reduction", or A
"a mild strengthening of Lemma Q", is my judgement, not a theorem. Degree-lowering arguments (Peluse 2019;
Peluse–Prendiville 2024: recalled, not read; not checked) lower the Gowers order controlling a counting operator using
a free base variable over the whole group. [J] Here the order is already 2 (box), and the only lowering left is
box → mean, which is statement A.

## 4. The collapse into route 2 (kill test b)

**Lemma 4.** [P] Let µ ≥ 1, n₀ ≥ 0, 0 ≤ r < R, 0 ≤ s < S. Put m = n₀ + r, u_r = ⌊m³/b^µ⌋ mod b^µ, α_r = 3m² mod b^µ.
(a) The cube digits of (n₀ + r + s·b^µ)³ at positions µ, …, 2µ − 1 are the base-b digits of (u_r + α_r·s) mod b^µ.
(b) For two rows r, r′: α_(r′) − α_r ≡ 3(r′ − r)(2n₀ + r + r′) (mod b^µ). This is the box defect of I1 per unit of
s′ − s.
(c) Write m = m₁ + b^µ·m₂ with 0 ≤ m₁ < b^µ. Then u_r ≡ ⌊m₁³/b^µ⌋ + 3m₁²·m₂ and α_r ≡ 3m₁² (mod b^µ). So the
progression of row r is {⌊m₁³/b^µ⌋ + 3m₁²·t : t = m₂ + s} mod b^µ. Its start and slope depend on m₁ alone, and the
row variable s only continues t = m₂ + s, which is n's own digits at positions ≥ µ.

Proof. (a) is I2 with n = n₀ + r: (m + sb^µ)³ ≡ m³ + 3m²s·b^µ (mod b^(2µ)), and m³ and (m+sb^µ)³ have the same remainder
mod b^µ. So ⌊(m+sb^µ)³/b^µ⌋ ≡ ⌊m³/b^µ⌋ + 3m²s (mod b^µ), and the digits at positions µ … 2µ−1 of a number X are the
digits of ⌊X/b^µ⌋ mod b^µ. (b) 3(n₀+r′)² − 3(n₀+r)² = 3(r′−r)(2n₀+r+r′). (c) m³ = m₁³ + 3m₁²m₂b^µ + (multiple of
b^(2µ)), and m₁³ = b^µ⌊m₁³/b^µ⌋ + (m₁³ mod b^µ), so ⌊m³/b^µ⌋ ≡ ⌊m₁³/b^µ⌋ + 3m₁²m₂ (mod b^µ). Also 3m² ≡ 3m₁². ∎

So, on the flat positions in [µ, 2µ), ‖F_(n₀)‖_□⁴ = E_(r,r′)|E_s G_r(s)·conj G_(r′)(s)|². Here G_r(s) is the digit word
(flat band times the free factors of the same zone) at u_r + α_r s, multiplied by the free factors of the rest of the
window. **That is route 2's object: a product of two digit words along two progressions whose slopes differ by
3(r′−r)(2n₀+r+r′)**, the relation α₁ − α₀ = (6xv + 3v²)/Q of `EX/CONFIGURATION.md` §1 Step E/G [R], with v ↔ r′ − r.
The band [1.01L, 1.99L) lies inside [µ, 2µ) as soon as .995L ≤ µ ≤ L − σ − 1 − ⌈Kb/ln b⌉ (G2), i.e.
σ + ⌈Kb/ln b⌉ ≤ .005L − 1. That is compatible
with what the saving needs: Lemma 3 needs R, S ≥ e^(4Kb) for |E T| ≤ e^(−Kb), i.e. ρ, σ ≈ 20K·L/ln b = o(L), and the G2 margin is o(L) too. For
smaller µ, the part of the band in [µ, 2µ) collapses in the same way, and the part above 2µ also sees the term
3m s² b^(2µ) (quadratic in s). [P] So on the band route 3's box is exactly route 2's two-slope configuration. [J] Whether that "meets" kill test (b):
yes in the brief's wording (collapse into route 2); no in Q-LIT §6's wording ("the defect becomes constant along the
progressions"), since the defect still varies with n₀. "No content beyond route 2" is my judgement.

Does route 2's named enemy (four windows x, x+h, x+2h, x+3h, quadratic phases (1, −3, 3, −1)) occur inside it? The four
points x₁ = u_r + α_r s, x₂ = u_(r′) + α_(r′)s, x₃ = u_r + α_r s′, x₄ = u_(r′) + α_(r′)s′ carry the signs (+, −, −, +), each
once. [P] For Q(x) = x², x₁² − x₂² − x₃² + x₄² = (s − s′)[α_r(2u_r + α_r(s+s′)) − α_(r′)(2u_(r′) + α_(r′)(s+s′))]; with
S ≥ 3 this vanishes identically in (s, s′) only if α_r² ≡ α_(r′)² (mod b^µ), i.e. m⁴ ≡ m′⁴ with m = n₀ + r, m′ = n₀ + r′.

**Proportion bound (repaired).** My earlier bound 4b^(−(µ−ρ+1)) was **wrong** for v ≥ 1 (referee's counterexample:
b = 5, µ = 6, p = r′ − r = 5: true proportion .024 against .00128; [C] confirmed by me by exhaustive count over m mod 5⁶,
python one-liner on ivory, load .64, under a second; also b = 7, µ = 5, p = 7: .0204; b = 13, µ = 5, p = 13: .01775).
[P] (referee's proof, checked by me) Let b be prime ≥ 5, b^v ∥ p, 4v ≤ µ, k = v_b(m). Write m⁴ − m′⁴ = (m − m′)(m + m′)(m² + m′²).
- k < v: v_b(m′) = k, v_b(m + m′) = k, and m² + m′² = b^(2k)(x² + y²) with y ≡ x (mod b), x unit, so x² + y² ≡ 2x² is a
  unit. The valuation is v + 3k < 4v ≤ µ: no solution.
- k > v: v_b(m′) = v and the valuation is 4v, ≥ µ only if 4v = µ; that affects a proportion b^(−v−1).
- k = v: m = b^v x, m′ = b^v y, x, y units, y = x + p′ with p′ = p/b^v a unit. The condition is
  b^(µ−4v) | (x + y)(x² + y²). Not both factors are divisible by b (else b | 2x²). b^(µ−4v) | 2x + p′ gives one class of
  x; b^(µ−4v) | 2x² + 2p′x + p′² has discriminant −4p′², so at most two classes (−1 a square; simple roots, since the
  derivative vanishes only at x ≡ −p′/2, which is not a root). At most 3 classes of x mod b^(µ−4v), i.e. a proportion
  ≤ 3b^(−(µ−4v))·b^(−v) of m.
Hence the proportion of n₀ is ≤ 3b^(−(µ−3v)) for 4v < µ, and ≤ b^(−v) + b^(−v−1) ≤ 3b^(−v) = 3b^(−(µ−3v)) for 4v = µ.
Uniformly over pairs with |r′ − r| < b^ρ (so v ≤ ρ − 1) and 4(ρ − 1) ≤ µ: ≤ 3b^(−(µ−3ρ+3)). [C] The bound holds in every
case I counted (b = 5, 7, 13; v = 0, 1, 2) and is attained at (5, 6, 5) and (13, 5, 13). With ρ = o(L), µ ≈ L the
conclusion "not a positive proportion" survives. [J] Whether "x ↦ x² vanishes on the box" is the same as route 2's
named enemy (whose phases are digit-wise) is my judgement.

**The one-parameter curve.** [P] By Lemma 4(c) the joint law of (start, slope) of the band progressions is carried by
the b^µ points (⌊m₁³/b^µ⌋, 3m₁²) mod b^µ, so it is at total-variation distance ≥ 1 − b^(−µ) from uniform on (ℤ/b^µ)².
[J] This excludes exactly one class of argument: replacing the law of (start, slope) by the uniform law with a
total-variation (or counting-discrepancy) error. It does **not** exclude Fourier arguments: expanding
E_(m₁)|E_s G(start + slope·s)|² in characters of G gives Weyl-type sums E_(m₁) e(k⌊m₁³/b^µ⌋/b^µ)·Φ(m₁²) along the curve,
where m₁ and the window both have µ digits (so §5's thinness does not apply). I did not examine these; the referee
judges the curve may be usable. Route 2's averaged-slope step is therefore not shown to be unavailable.

## 5. The proposed first lemma is false (thinness)

The lemma, quoted exactly from `EX/Q-LITERATURE.md` §6, route 3 [R]: "*First lemma:* for g₁…g₄ on ℤ/b^w and the map
n ↦ (u, A, B, D)(n) from the cube restricted to a short progression (to fix the window-length problem, P5b),
|E_n g₁(u) g₂(u+A) g₃(u+B) g₄(u+A+B+D)| ≤ C·min_i ‖ĝ_i‖_∞^(c) + error." (My first version dropped the clause "restricted
to a short progression"; referee.) C, c and "error" are unspecified there.

**Lemma 5.** [P] Let V = {c(m) mod b^w : b^(L−1) ≤ m < b^L}, so |V| ≤ b^L. There are signs ε_v ∈ {±1} (v ∉ V) such that
g := 1 on V, ε_v off V, satisfies ‖ĝ‖_∞ ≤ b^(L−w) + 2√(ln(8b^w)/b^w), where ĝ(h) = b^(−w) Σ_v g(v) e(−hv/b^w). For this g
and every choice of shifts with all four points in [b^(L−1), b^L), and every restriction of n to a subset (a short
progression included), the twisted-box average equals 1. Since w ≥ L + σ + 1 (§2), ‖ĝ‖_∞ ≤ b^(−(σ+1)) +
2√((w ln b + 3)/b^w); the stronger b^(−(ρ+σ)) holds only if the top cut satisfies λ ≥ 2L + ρ, which §2 does not establish
(referee). So no bound C·Φ(min ‖ĝ_i‖_∞) + error with Φ(x) → 0 as x → 0 and error o(1) uniformly in g holds when w > L.

Proof. Each of the four points is c(m′) mod b^w for some m′ in range, so all four factors equal 1 and the product is
1. For the Fourier bound: ĝ(h) = b^(−w)[Σ_(v∈V) e(−hv/b^w) + X_h] with X_h = Σ_(v∉V) ε_v e(−hv/b^w). For independent
uniform signs, Re X_h and Im X_h are each a sum of at most N = b^w independent mean-zero terms bounded by 1, so by
Hoeffding P(|Re X_h| ≥ a) ≤ 2e^(−a²/(2N)), and the same for Im. Hence P(|X_h| ≥ √2·a) ≤ 4e^(−a²/(2N)). Take
a = √(2N ln(8N)). The union over the N frequencies has probability ≤ 4N/(8N) = 1/2 < 1, so some choice of signs has
|X_h| ≤ 2√(N ln(8N)) for all h. Then |ĝ(h)| ≤ |V|/b^w + 2√(ln(8N)/N). ∎

**Scope** [P]: restricting n to a short progression keeps every visited point of the form c(m′) mod b^w with
m′ ∈ [b^(L−1), b^L), so the same g works. The refutation therefore holds for every reading in which (i) the window keeps
length w > L, which the two-step window forces (§2), and (ii) "error" is o(1) uniformly in g. It does not refute a
reading in which the short progression shortens the window to w < L; for a word on the band alone (length about
.98L < L) the image of one window is all of ℤ/b^(.98L) and this construction does not exist.
**Realisation** (referee, `EX/q6-ref/lemma5.py`, cited as his, not rerun by me): b = 5, L = 4, µ = 2, w = 7, R = S = 5:
|V| = 496, sup_h |ĝ(h)| = .0112 by full DFT, exact box average Λ(g) = 1.000000 over all 370 starts × 625 shift tuples;
a single quadratic digit phase has ‖φ̂‖_∞ = .447. [P] This g meets kill criterion (a) of Q-LIT §6 for route 3 as worded
there ("an explicit family of flat window words with twisted-box average ≥ b^(−o(1))"); §6.2 tests only the narrower
digit-product version. [J] Lemma 5 excludes bounds through min ‖ĝ_i‖_∞ (or any norm small for the random-sign g) with
w > L; that a proof must use the digit-product structure beyond this is my judgement.

## 6. Computations

### 6.1 The identities [C]
`EX/q6/tbox.c`, mode `check` (128-bit integers; random n ∈ I, r, s < b). Run on ivory under the ivory rules
(`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 60`, single small C file, seconds):
`./tbox check b L mu 200000 7` for (b, L, µ) = (5,12,9), (13,8,6), (13,8,7), (7,10,8), (17,7,5). Output: "I1 failures
0, I2 failures 0, I3 failures 0" in all five.

### 6.2 Kill test (a): a flat counterexample at small base [C]
**What is computed.** `tbox box|ctrl b L R S stride sweeps restarts seed flat…` evaluates exactly
Λ = E_(n₀) ‖F_(n₀)‖_□⁴, F(m) = ∏_k fac[k][digit_k], over the boxes n₀ + r + s·b^µ, with µ = L − 2, 0 ≤ r < R, 0 ≤ s < S, and
n₀ over every `stride`-th admissible start in [b^(L−1), b^L − R − S·b^µ). The digits are those of m³ at cube positions
[µ, 2L+2) and of m² at square positions [µ, L+2) (window of 12–16 positions, longer than n). The flat positions carry
e(d²/b). Every other window position is free and is maximised by alternating maximisation of the four-linear form
Λ(F₁, F₂, F₃, F₄): each update is exact because Λ is linear in each factor. Box Cauchy–Schwarz and Hölder give
|Λ(F₁..F₄)| ≤ max_i Λ(F_i), and the program prints the symmetric values. Restart 0 starts from free factors ≡ 1, the
others from a random word. **Control (`ctrl`)**: the same, with the digits replaced by independent uniform digits for
every (m, position), which keeps the shapes and destroys the arithmetic. **Yardsticks**: the diagonal floor
1/R + 1/S − 1/(RS) (Lemma 3, exact for unimodular words), and the independent-digit model
floor + (1 − floor)·b^(−2|S|) (each flat factor has mean of modulus b^(−1/2), a Gauss sum).
**Validation** [C]: in every run the four contraction orders and a naive five-fold sum agree to 6 digits (lines
"validation" in the outputs). With no flat position the program returns Λ = 1 (b = 5, L = 6). Commands are in
`EX/q6/runs.sh`; outputs `EX/q6/out-A.txt` … `out-D.txt`.

**Rule.** Fixed in §1 before any computation: failure of the route would be a flat word whose Λ stays large. Made
precise only after batch A had been seen (said openly): a counterexample is a word whose excess Λ − floor does not
decrease as flat positions are added. In the asymptotic regime the yardstick is the diagonal floor ≈ 1/R + 1/S, not
the independent-digit model b^(−2|S|): the route needs Λ ≤ e^(−4Kb), while b^(−2|S|) is far smaller than 1/S.

Batch A (b = 5, L = 8, µ = 6, R = S = 19, every 4th start: 3902 of the 15 606 boxes (corrected; the referee finds stride 1
gives the same .14828), floor .10249; flat positions inside the linear zone [6, 12)):

| flat positions | CUBE flat-only | CUBE best | CTRL flat-only | CTRL best | model | CUBE best − floor | CTRL best − floor |
|---|---|---|---|---|---|---|---|
| {8} | .14828 | .14835 | .13780 | .13789 | .13839 | .0459 | .0354 |
| {8,9} | .10572 | .10576 | .10376 | .10381 | .10393 | .0033 | .0013 |
| {8,9,10} | .10279 | .10285 | .10247 | .10255 | .10255 | .00036 | .00006 |
| {8,9,10,11} | .10254 | .10261 | .10247 | .10253 | .10249 | .00012 | .00004 |

Batch B (b = 7, L = 6, µ = 4, linear zone [4, 8), R = S = 13, every 4th box: 17404 boxes, floor .14793):

| flat positions | CUBE flat-only | CUBE best | CTRL flat-only | CTRL best | model |
|---|---|---|---|---|---|
| {6} | .16860 | .16884 | .16530 | .16551 | .16532 |
| {6,7} | .14938 | .14957 | .14787 | .14866 | .14829 |

Batch C (b = 13, L = 4, µ = 2, linear zone [2, 4), R = S = 13, every 2nd box: 12077 boxes, floor .14793):

| flat positions | CUBE flat-only | CUBE best | CTRL flat-only | CTRL best | model |
|---|---|---|---|---|---|
| {2} | .14618 | .14966 | .15244 | .15372 | .15297 |
| {2,3} | .14778 | .14914 | .14818 | .14956 | .14796 |
| {4} | .15280 | .15407 | .15192 | .15336 | .15297 |
| {4,5} | .14837 | .14925 | .14784 | .14948 | .14796 |

Batch D (b = 5, L = 8, µ = 6, every 4th box): one flat position at window heights 3, 4, 5, six flat positions, and
the dependence on R = S for one flat position at height 2:

| R = S | flat positions | floor | model | CUBE flat-only | CUBE best | CTRL flat-only | CTRL best |
|---|---|---|---|---|---|---|---|
| 19 | {9} | .10249 | .13839 | .14836 | .14843 | .13849 | .13856 |
| 19 | {10} | .10249 | .13839 | .14082 | .14089 | .13853 | .13860 |
| 19 | {11} | .10249 | .13839 | .14173 | .14179 | .13829 | .13837 |
| 19 | {8,…,13} | .10249 | .10249 | .10249 | .10260 | .10249 | .10252 |
| 9 | {8} | .20988 | .24148 | .24693 | .24703 | .24088 | .24100 |
| 5 | {8} | .36000 | .38560 | .38316 | .38329 | .38497 | .38509 |

**Reading** [C for the numbers, J for the interpretation].
- No counterexample. Λ − floor falls by about an order of magnitude with each added flat position, until it reaches
  the noise level of about 10⁻⁴, for the cube as for the control: b = 5: .046, .0033, .00036, .00012 for 1–4 flat positions, .0001 for six; b = 7: .021, .0016; b = 13:
  ≤ .006 and ≤ .0013. With six flat positions the flat-only word sits on the floor to five digits.
- The free factors buy nothing measurable. Alternating maximisation (three restarts, one from free ≡ 1) raises Λ by
  about .0001 at b = 5 and .0002 at b = 7 (where the control gains up to .0008). At b = 13 it gains .0009–.0035, and
  the control gains .0013–.0016. At b = 13 the cube's best is below the control's best in three rows and .0007 above it in one. So the
  gain is the overfitting floor of the optimisation. The optimiser is a local ascent, so this is a search, not a proof of
  optimality.
- One structured effect, real. At b = 5 and b = 7, with one or two flat positions, the cube exceeds the
  independent-digit model by up to .010 (b = 5, height 2–3, S = 19). The referee reproduced the cube values exactly
  with his own code and measured the control's spread over ten seeds: the excess is about 28 control standard
  deviations at {8} and about 18 at {8, 9}. It is a deterministic correlation of the cube's digits along the
  s-progressions, not noise. It shrinks with height (about .0025 at heights 4–5) and with more flat positions, and is
  absent at b = 13. Its cause is untested; [J] my guess (autocorrelation of one digit along a short progression of
  generic slope) and the referee's guess (rows of slowly varying digits for m ≡ 0 mod b) are both unverified.
- What this cannot show: anything about e^(−Kb) at large b. The windows here have 12–16 positions, the band has
  1–6 flat positions, and S ≤ 19. The test excludes, at these sizes and for free factors found by local ascent, a flat word whose
  Λ − floor fails to decrease as flat positions are added; it says nothing about globally optimal free factors, S ≫ b,
  free digits above 2L + 2, or any asymptotic statement.

## 7. The stopping point (paragraph for `DEAD-ENDS.md`; the referee's version, adopted unchanged)

**Route 3 (Lemma Q for cubes via the twisted box), EX-Q6, 2026-12-23, refereed.** Proved: with shifts r < b^ρ and
s·b^µ, |E T| ≤ (E_(n₀)‖F_(n₀)‖_□⁴)^(1/4) + edge, a box norm on the linear boxes n₀ + r + sb^µ. The "twist" is the exact
second difference 6nrs + 3r²s + 3rs²b^µ. cut⁴ ≤ ‖·‖_□⁴ ≤ cut, so what remains is a box-local Lemma Q against arbitrary
rank-one twists χ(r)ψ(s), which implies Lemma Q's estimate (converse not shown). Proved: on cube positions [µ, 2µ) each
row is a digit word along ⌊m₁³/b^µ⌋ + 3m₁²t, m₁ = (n₀+r) mod b^µ (route 2's two-slope relation). Proved: Q-LIT's first
lemma (bound by min ‖ĝ_i‖_∞) is false whenever the window is longer than n (g = 1 on the image, random signs elsewhere).
Judgement, not proved: nothing is left for degree lowering, and Weyl sums along the curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) were
not ruled out. No flat digit-product counterexample at b ≤ 13 (tiny parameters).

## 8. Rules

All computation beyond the brute-force identity check ran on the M4 in `~/claude/exq-q6/`, one process at a time,
each invocation under `nice -n 19 timeout 280`. The ivory runs were the identity check and one validation (each under
a second, under the ivory command form, load ≤ 1.1). The M4 count used the coordinator's corrected command
(`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="<user>"' | wc -l`). The command in the launch message
prints 0 on that machine. No subagents; nothing under /tmp; nothing pushed or sent. One incident: I edited `runs.sh` on the M4 (scp) while batch A
was running from it. The shell then read the changed file at a wrong offset and began an unintended extra run. I
killed it and its batch by the recorded PIDs (63305, 65173, 65174) after all eight runs of batch A had completed; no
result of the interrupted run is used. Batches B–D ran from an unchanged script (one process, PID 65297), each run
preceded by the count gate in `runs.sh`. Final check at 15:38 UTC: `ps` on ivory and on the M4 shows no process of
this assignment running. The other processes listed under the shared account on ivory belong to other sessions. M4
directory `~/claude/exq-q6/` keeps `tbox.c`, `tbox`, `runs.sh`, `out-A…D.txt`, `pid-*.txt`. Every rule of the brief
was followed; the deviation is the mid-run script edit above, contained as described. Repairs (15:52 UTC): one exhaustive count on ivory
(python, under a second, `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 60`, load .64); no M4 use; nothing under
/tmp; nothing in `EX/q6-ref/` changed.

## 9. Author's reply to the referee

Every point of `EX/REFEREE-Q6.md` was checked and applied: the step-1 display and the square digits in F (§2); the
one-direction reading of Lemma 3 and the gaps G1, G2 (§3); the wrong proportion bound, replaced by 3b^(−(µ−3v)) with
proof, the counterexample confirmed by my own count (§4); the curve statement relabelled [J] and limited to
total-variation transfer (§4, §0.5); the exact quote of the Q-LIT lemma, the readings refuted, b^(−(σ+1)), his
realisation and kill criterion (a) (§5); the stride wording and the real, unexplained excess (§6.2); the seven
over-reaching wordings (§0, §3, §4, §5, §7); Peluse and Peluse–Prendiville marked "recalled, not read; not checked" (§3);
and his §7 adopted unchanged, since I found no clause of it wrong. Not re-run by me: his `lemma5.py` realisation and
his ten-seed control spread (cited as his). Nothing was declined.
