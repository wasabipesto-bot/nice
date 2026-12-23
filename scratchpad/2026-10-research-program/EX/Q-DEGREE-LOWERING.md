# Q6: route 3 (the twisted box, degree lowering) taken to a decision

Written 2026-12-23 by an agent of this program, assignment Q6 (given in the launch message; the standing rules are
`EX/BRIEF-2.md`). Folder `EX/q6/` (code `tbox.c`, batch script `runs.sh`, outputs `out-*.txt`); the same code ran on
the M4 in `~/claude/exq-q6/`. Labels: **[P]** proved here (proof below), **[C]** verified by computation (script,
command, output), **[R]** read (place given), **[S]** a source's claim (unchecked), **[J]** my judgement.

## 0. Verdict in eight lines

1. **The route stops; no lemma toward Lemma Q was proved.** What was proved is the configuration (exact identities,
   no carries), the reformulation it amounts to, and two kill results.
2. [P] After the two van der Corput steps the twisted box is exactly the **box norm** of F = g∘c on the boxes
   n₀ + r + s·b^µ, in the integer variable m. In m the four points form an ordinary linear box: the twist
   6rs′n is the second difference of m ↦ m³ read in window coordinates. The configuration is already of U² (box)
   complexity, so a degree-lowering argument has nothing to lower except box → mean, and that step is a twisted,
   box-localised form of Lemma Q itself (§3, Lemma 3).
3. [P] **Kill test "collapse into route 2": met.** On the cube positions [µ, 2µ), which hold the whole flat band when
   µ ≥ .995L, every row of the box is a digit word along an exact arithmetic progression with slope 3(n₀+r)² mod b^µ.
   The twist is exactly the slope difference 3(r′−r)(2n₀+r+r′). That is route 2's two-slope configuration,
   α₁ − α₀ = (6xv + 3v²)/Q in `EX/CONFIGURATION.md` (§4, Lemma 4).
4. [P] **The first lemma proposed for route 3 in `EX/Q-LITERATURE.md` §6 is false as stated.** It asks for a bound for
   general functions g_i on the window group ℤ/b^w in terms of min_i ‖ĝ_i‖_∞. There is a g with Λ(g) = 1 and
   ‖ĝ‖_∞ ≤ b^(−(ρ+σ)) + 2√((w ln b + 3)/b^w), because the window is longer than n (§5, Lemma 5).
5. [P] Why route 2's averaged-slope step is not available either. The start and the slope of each progression are
   both functions of one variable m₁ = (n₀+r) mod b^µ: (⌊m₁³/b^µ⌋, 3m₁²) mod b^µ. That is b^µ points on a curve in
   (ℤ/b^µ)², not a 2-parameter family (Lemma 4(c)). The s-direction continues n's own digits.
6. [C] **Kill test "explicit flat counterexample at small base": none found.** Exact box averages at b = 5, 7, 13 with
   free factors maximised (alternating maximisation, 2–3 restarts): Λ − floor falls by about ×10 per added flat
   position, down to the noise; the free factors gain no more than on the random-digit control. A small structured
   excess (up to .010) at one or two flat positions, at b = 5 and 7, decays with added flat positions (§6.2).
7. [J] Stopping point, for the dead-ends file: §7.
8. Rules: all followed. The M4 count used the coordinator's corrected command; one batch was killed by me (§8).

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
F(φ_j) ≤ η. (The letter S also names the second-step shift count below; context decides.) The first-step shifts are 0 ≤ r < R = b^ρ. The second-step shifts are s·b^µ, 0 ≤ s < S = b^σ, with
µ + σ ≤ L − 1. Write c(m) = ⌊m³/b^µ⌋ for the cube read from position µ upward.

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

**Step 1 (shifts r).** |E_I T|² ≤ E_r E_n T(n+r)·conj T(n) + O(R/|I|). Since (n+r)³ − n³ < 4R·b^(2L), the cube
digits above about 2L + ρ change only through a carry run, and the square digits above about L + ρ likewise. That is
the standard carry truncation, as in Q-LIT (P5b) [R]; I do not use it below. **Every cube position below 2L remains
in both copies, so the whole flat band [1.01L, 1.99L) is still present, doubled:** φ_j(d_j((n+r)³))·conj φ_j(d_j(n³)).
The free factors become the products ψ(·)·conj ψ(·) of the same free function at two related arguments.

**Step 2 (shifts s·b^µ), done as a box.** By I3, every factor at a cube or square position below µ is the same for
n and n + s′, so it cancels exactly. What remains is the window [µ, λ) of the cube (λ ≥ 2L, the carry truncation from
step 1) and [µ, L + ρ + O(1)) of the square. Write the window word as g, so F(m) = g(c(m) mod b^w) with w = λ − µ.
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
value at most 3. For squares the defect is the constant 2rs′, so δ is fixed up to carries and the term 2cδ·d₁/b is a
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
times weight 1/R, and the same for s = s′, with overlap 1/(RS); the rest is the off-diagonal part. ∎

The box norm is unchanged when F is multiplied by a(r)·c(s) with |a| = |c| = 1. That is exactly why step 2 deletes
the digits below µ (by I3 they depend only on r). With the window taken up to λ = 3L (no top truncation),
|E T| ≤ Λ^(1/4) + 4(R + Sb^µ)/|I| holds exactly with F = g∘c. Truncating at λ ≈ 2L + ρ + κ instead adds the standard
carry error (the top digits are a function of s alone outside a carry set). None of the results below depend on that
choice, except that Lemma 5 uses w > L.

**Consequence: what "degree lowering" would have to do.** [P for the equivalence, J for the reading] In the integer
variable the configuration {n₀ + r + sb^µ, …} is a linear 2-dimensional box, and Λ = E ‖F_(n₀)‖_□⁴ is a U²-type (box)
quantity. By Lemma 3, Λ is small if and only if, for most n₀, F_(n₀) has no correlation with rank-one twists
χ(r)ψ(s): up to fourth powers, Λ ≈ E_(n₀) cut(F_(n₀)). The "twisted box" is this box seen through m ↦ c(m). The twist
is the second difference of the cube, not a nonlinearity of the configuration.

What degree-lowering arguments do (Peluse 2019; Peluse–Prendiville 2024, recalled, not read: [S] via Q-LIT #21) is
lower the Gowers order that controls a counting operator, using averages over a free base variable that runs
through the whole group. Here the order is already 2 (box), and the only lowering left is box → mean. That means
showing that g∘c correlates with no non-constant rank-one twist on most boxes, which is a **box-localised Lemma Q
against arbitrary twists χ(r)ψ(s)**. On a box, the factors that step 2 removed are exactly of the form χ(r)ψ(s): the digits below µ depend on r
alone (I3). With the window up to 3L nothing lies above; with a top cut at 2L + ρ + κ, the digits above it depend on
s alone outside a carry set. So that statement is Lemma Q on boxes with the
outer digit products replaced by arbitrary functions of r and of s. It implies Lemma Q's estimate on those boxes,
and is a (mild) strengthening of it. So route 3 is a reformulation after the only digit truncation available, not a
reduction.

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
The band [1.01L, 1.99L) lies inside [µ, 2µ) as soon as .995L ≤ µ ≤ L − σ − 1, i.e. σ ≤ .005L − 1. That is compatible
with what the saving needs: Lemma 3 needs R, S ≥ e^(4Kb) for |E T| ≤ e^(−Kb), i.e. ρ, σ ≈ 20K·L/ln b = o(L). For
smaller µ, the part of the band in [µ, 2µ) collapses in the same way, and the part above 2µ also sees the term
3m s² b^(2µ) (quadratic in s). **Kill test (b) is met: route 3 has no content beyond route 2's two-slope configuration.**

Does route 2's named enemy (four windows x, x+h, x+2h, x+3h, quadratic phases (1, −3, 3, −1)) occur inside it? [P]
Not as a positive proportion of the configurations. The four points x₁ = u_r + α_r s, x₂ = u_(r′) + α_(r′)s,
x₃ = u_r + α_r s′, x₄ = u_(r′) + α_(r′)s′ carry the signs (+, −, −, +), each once, never (1, −3, 3, −1). For
Q(x) = x², x₁² − x₂² − x₃² + x₄² = (s − s′)[α_r(2u_r + α_r(s+s′)) − α_(r′)(2u_(r′) + α_(r′)(s+s′))]. This vanishes
identically in (s, s′) only if α_r² ≡ α_(r′)² (mod b^µ), i.e. (n₀+r′) ≡ ±(n₀+r) or ±i(n₀+r) when −1 is a square. For
prime b ≥ 5, r ≠ r′ and b^v ∥ (r′ − r), v ≤ ρ − 1, that confines n₀ to at most four classes mod b^(µ−v), a proportion
at most 4b^(−(µ−ρ+1)). So the specific enemy does not apply. The obstruction is the thinness of (c) and §5, not that enemy.

## 5. The proposed first lemma is false (thinness)

Q-LIT §6 route 3 proposes, for g₁ … g₄ on ℤ/b^w and the window map: |E_n g₁(u) g₂(u+A) g₃(u+B) g₄(u+A+B+D)|
≤ C·min_i ‖ĝ_i‖_∞^c + error.

**Lemma 5.** [P] Let V = {c(m) mod b^w : b^(L−1) ≤ m < b^L}, so |V| ≤ b^L. There are signs ε_v ∈ {±1} (v ∉ V) such that
g := 1 on V, ε_v off V, satisfies ‖ĝ‖_∞ ≤ b^(L−w) + 2√(ln(8b^w)/b^w), where ĝ(h) = b^(−w) Σ_v g(v) e(−hv/b^w). For this g
and every choice of shifts with all four points in [b^(L−1), b^L), the twisted-box average equals 1. With
w ≥ L + ρ + σ (§2) this gives ‖ĝ‖_∞ ≤ b^(−(ρ+σ)) + 2√((w ln b + 3)/b^w). No bound of the form C·Φ(min ‖ĝ_i‖_∞) with
Φ(x) → 0 as x → 0 can hold uniformly in b.

Proof. Each of the four points is c(m′) mod b^w for some m′ in range, so all four factors equal 1 and the product is
1. For the Fourier bound: ĝ(h) = b^(−w)[Σ_(v∈V) e(−hv/b^w) + X_h] with X_h = Σ_(v∉V) ε_v e(−hv/b^w). For independent
uniform signs, Re X_h and Im X_h are each a sum of at most N = b^w independent mean-zero terms bounded by 1, so by
Hoeffding P(|Re X_h| ≥ a) ≤ 2e^(−a²/(2N)), and the same for Im. Hence P(|X_h| ≥ √2·a) ≤ 4e^(−a²/(2N)). Take
a = √(2N ln(8N)). The union over the N frequencies has probability ≤ 4N/(8N) = 1/2 < 1, so some choice of signs has
|X_h| ≤ 2√(N ln(8N)) for all h. Then |ĝ(h)| ≤ |V|/b^w + 2√(ln(8N)/N). ∎

The lemma uses only that the window (all positions where g lives, the free positions included) is longer than n.
For a word supported on the band alone (length about .98L < L), the image of one window is all of ℤ/b^(.98L), so this
construction does not exist there. A digit-product word cannot be "1 on V" anyway. So any proof along route 3 must use
the product (tensor) structure of g across digits, not its Fourier supremum. That structure is exactly what Lemma Q is
about; the configuration lemma adds nothing (§3).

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

Batch A (b = 5, L = 8, µ = 6, R = S = 19, all 3902 boxes, floor .10249; flat positions inside the linear zone [6, 12)):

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
- One small structured effect. At b = 5 and b = 7, with one or two flat positions, the cube exceeds the
  independent-digit model by up to .010 (b = 5, height 2–3, S = 19), i.e. up to 28 % of the model's excess. The
  excess shrinks with height (about .0025 at heights 4–5) and with more flat positions, and is absent at b = 13 (the
  lowest window digit, a complete Gauss sum along s, even sits below the model). It grows with S from 5 to 19, so it
  is not a 1/S term. My judgement: this is the autocorrelation of one digit along a short progression of generic slope
  (Dirichlet gives a lag t ≤ S with ‖tα/b^(k+1)‖ ≤ 1/S). It is the per-slope phenomenon of route 2, visible because
  S < b^(k+1). It does not grow with the number of flat positions, which is what a counterexample would need.
- What this cannot show: anything about e^(−Kb) at large b. The windows here have 12–16 positions, the band has
  1–6 flat positions, and S ≤ 19. The test can only exclude a gross resonance of the box quantity at small base. It
  excludes one.

## 7. The stopping point (paragraph for `DEAD-ENDS.md`)

**Route 3 (Lemma Q for cubes via the "twisted box" and degree lowering), EX-Q6, 2026-12-23.** The two van der Corput
steps (shifts r < b^ρ, then s·b^µ) are the only steps that truncate digits. Together they amount exactly to the box
norm E_(n₀)‖F_(n₀)‖_□⁴ of F(m) = g(⌊m³/b^µ⌋ mod b^w) on the boxes n₀ + r + s·b^µ. In the integer variable this is a
linear box of U² complexity. The "twist" 6rs′n is only the second difference of m³ read in window coordinates
(exact: u₁₁ − u₁₀ − u₀₁ + u₀₀ = 6nrs + 3r²s + 3rs²b^µ). So there is nothing for degree lowering to lower, except
box → mean, which is a box-localised Lemma Q against arbitrary rank-one twists: at least as strong as Lemma Q. On
the band (cube positions [µ, 2µ)), every row is a digit word along an exact progression with slope 3(n₀+r)² mod b^µ,
and the twist is exactly the slope difference 3(r′−r)(2n₀+r+r′). The route therefore collapses into route 2's
two-slope configuration. There, start and slope are both functions of the single variable (n₀+r) mod b^µ (b^µ points
on a curve in (ℤ/b^µ)²), because the s-direction only continues n's own digits. The 2-parameter equidistribution that
an averaged-slope L² step needs is absent. The literature report's proposed first lemma (bound by min ‖ĝ_i‖_∞ for
general window functions) is false: g = 1 on the image of the cube window and random signs elsewhere gives the value
1 with ‖ĝ‖_∞ ≤ b^(−(ρ+σ)) + O(√(w ln b/b^w)), because the window is longer than n. No flat counterexample for digit
products was found at b = 5, 7, 13 (exact box averages with maximised free factors sit at the noise control). Any
proof must use the digit-product structure, which is the content of Lemma Q itself.

## 8. Rules

All computation beyond the brute-force identity check ran on the M4 in `~/claude/exq-q6/`, one process at a time,
each invocation under `nice -n 19 timeout 280`. The ivory runs were the identity check and one validation (each under
a second, under the ivory command form, load ≤ 1.1). The M4 count used the coordinator's corrected command
(`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l`). The command in the launch message
prints 0 on that machine. No subagents; nothing under /tmp; nothing pushed or sent. One incident: I edited `runs.sh` on the M4 (scp) while batch A
was running from it. The shell then read the changed file at a wrong offset and began an unintended extra run. I
killed it and its batch by the recorded PIDs (63305, 65173, 65174) after all eight runs of batch A had completed; no
result of the interrupted run is used. Batches B–D ran from an unchanged script (one process, PID 65297), each run
preceded by the count gate in `runs.sh`. Final check at 15:38 UTC: `ps` on ivory and on the M4 shows no process of
this assignment running. The other processes listed under the shared account on ivory belong to other sessions. M4
directory `~/claude/exq-q6/` keeps `tbox.c`, `tbox`, `runs.sh`, `out-A…D.txt`, `pid-*.txt`. Every rule of the brief
was followed; the deviation is the mid-run script edit above, contained as described.
