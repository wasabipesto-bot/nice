# PR 110 (`contrib/lumen/full-separation/`), referee A

Report written 2026-12-20 (`date -u` before writing: 02:33 UTC). Read in full: `PROOF.md`, `NOTES.md`, `check.js`
(read, not run). Also read: `PUSH24/III/NOTES.md` §1, `DAN12/README.md` (conjecture 3), `DAN12/C10U/PROOF.md` §0.2
(Theorem A, table row d = 2) and Lemma 1.2, `middle-alphabet/PROOF.md` §§1, 4 and Results, and the reports
`contrib-checks/pr28/CHECK-A.md`, `CHECK-B.md` (long-prefix, G) and `pr30/CHECK-A.md`, `CHECK-B.md` (middle-alphabet).
`pr110/A/FIRST.md` was written from the Statement before the proof was read. Own script: `pr110/A/check_a.py`,
output `pr110/A/check_a.out` (run once on eventeo, `~/research/contrib-check-pr110-a/`, `nice -n 15`, finished).
No Lean files in this contribution.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** I followed §§1–6 line by line and found no step that fails. The one gap is a
wording slip in §5.2 (the four starting labels must be kept when U is resized); the rest are slips that change no
conclusion. The relative-error structure, which is the point of the contribution, is sound: the only absolute
errors are E^(−c), which is exp(−c·b·√(log b)/10⁴), so it is super-exponentially small compared with the event's
exp(−0.6232b). Every error compared with the exponentially small main term is relative, by construction (§4).

## Recordable statement

There is b₀ (not evaluated, ineffective: it inherits the o(1) of G/MA and needs at least log b > 3.5·10⁸ for
E^(−1/3) < exp(−0.6232b)) such that for every **prime power** b ≥ b₀ with b mod 5 ≠ 1, with L = ⌊(b+3)/5⌋,
T = ⌈b/√log b⌉, s = L − 1 − T, there is an L-set M of labels (a union of O((log b)⁴) intervals, the same for every
class) such that in every residue class r mod b − 1, at least exp(−0.624b)·#{n ∈ I_b : n ≡ r} roots n ∈ I_b,
n ≡ r, have: all L cube digits at positions L ≤ i < 2L in M; every other digit of the ordinary words of n² and n³
(leading and lowest included) outside M; the low s digits of n² and of n³ 2s-distinct; at least 0.5573b distinct
exterior labels and 0.6838b in all. Hence on A_b (a union of classes), in particular for b = 2^k, 4 ∤ k, k large:
#{n ∈ A_b : no middle letter occurs in the exterior} ≥ exp(−0.624b)|A_b| > exp(−0.85b)|A_b|.
The exponent is exactly 2/5 + log(5/4) = 0.6231435513…

## Against conjecture 3 (attack point 1)

Conjecture 3 (pinned `conj3`, `PUSH24/III/NOTES.md` §1): for large b = 2^k, 4 ∤ k,
#{n ∈ A_b : exterior Nodup ∧ middle ∩ exterior = ∅} ≥ e^(−0.85b)|A_b|. The definitions here match the pinned ones
(middle = cube digits L…2L−1; exterior = all digits of n² plus the cube digits outside the middle, ordinary words;
on the block used all n have word lengths w₂ + w₃ = b and n < b^L, so they lie in A_b when in a sieve class).
The theorem gives the **second conjunct alone** at more than the required count, on the right sieve and family
(2^k with 4 ∤ k is a prime power with 2^k mod 5 ≠ 1). It says nothing about the conjunction: counts of the two
conjuncts separately do not combine. **What remains of conjecture 3 is all of it as a joint statement**: roots with
the b − L exterior letters pairwise distinct AND separated. Here only the 2s ≈ 0.4b low letters are distinct;
the ≈ 0.4b interior exterior letters, the h low letters above s and the top words can repeat.
A remark for the record (model heuristic, not a proof): the fixed-M route cannot reach conjecture 3's count. With M
fixed, |U| = b − L equals the number of exterior letters, so a distinct exterior must be a permutation of U:
model cost (1/5)log 5 + (4/5)(1 − log(4/5)) = 0.3219 + 0.9785 = 1.300 > 0.85. Conjecture 3 needs the C(b, L) ≈
e^(0.5004b) freedom in M (its model exponent is 0.8).

## Section by section

**§1 (scales).** E = b^(T/10⁴) = exp(b√(log b)/10⁴), so E^(−c) = exp(−ω(b)) and every b^O(1) and exp(O(b log log b))
is E^(o(1)). b^h ≥ b^(T/6 − 1) > E^1600 once T > 150. D = b^(T/100) < b^(h/2). C_j/B = b^(jm−s−2h) integral.
Lengths: b − 5m ∈ {2,3,4,5} ↔ κ = 2,5,7,10 (/12); w₂ + w₃ = 5m + Σ(⌊jκ⌋+1) = b checked for the four cases
(script §2); jκ never an integer. Exact check (script §3): no power of b lies in (H^j, (H+1)^j] for every
b < 2000 (b mod 5 ≠ 1) and b = 2^k, 11 ≤ k < 400, except three bases ≤ 13: the length claim holds "for large b"
as stated. Every root of I_b has L digits (5l − 3 ≤ b ≤ 5l forces l = L when b mod 5 ≠ 1). |F_a| = Y + O(1) by CRT.

**§2 (inverse estimate).** Checked against C10U: Theorem A, d = 2: Q ≤ 2⁶δ⁻², ‖Qγ₂‖ ≤ 2¹⁶δ⁻⁶M⁻² (table row
(a,e,c,f) = (6,2,16,6)); Lemma 1.2: q ≤ 8/η, ‖qβ‖ ≤ 64ε/(η²H) under 0 < η ≤ 1, ε ≤ η/16, H ≥ 64/η². Quoted
exactly. Every step recomputed:
- mean square ≥ E⁻¹ ⇒ Σ_a|Σ|² ≥ S(Y−1)²/E ≥ NY/(2E); differences lSQ (l ≥ 1) have smaller endpoints exactly
  the n ≡ r in [HP,(H+1)P − lSQ); if < YE⁻² shifts had |Σ| ≥ NE⁻², the total would be ≤ N+1+4Y(N+1)E⁻² < NY/(2E)
  (Y = b^(T−1)·(1+o(1)) ≫ E). ✓
- leading z² coefficient of the difference is 3lSQ³α₃; δ = E⁻²/2 (M ≤ N+1, |Σ| ≥ NE⁻² ⇒ M ≥ NE⁻²):
  q ≤ 256E⁴ ≤ E⁵, distance ≤ 2²²E¹⁶/N² ≤ E¹⁷/N². Pigeonhole: one q for ≥ YE⁻⁷ shifts. Lemma 1.2 with H′ = ⌊Y⌋,
  η = E⁻⁷, ε = E¹⁷/N² (ε ≤ η/16 ✓, H′ ≥ 64E¹⁴ ✓): q′ ≤ 8E⁷, distance ≤ 64E³¹/(N²⌊Y⌋) ≤ E³²/(N²Y). q₃ = 3q′qQ³ ≤
  E¹⁴; SN²Y = N³ = P³/Q³ gives |β₃| ≤ E³²Q³/P³ ≤ E³³/P³. ✓
- rational cubic difference: (A₃/(q₃S))·lSQ·(3n² + 3cn + c²) depends only on n mod q₃, i.e. on z mod q₃ ✓; the β₃
  factor has variation ≤ 2π|β₃|(bP)³ = O(E³³b³) ((n+c)³ − n³ monotone, n + c ≤ bP) ✓; partial summation and
  NE⁻² ≤ q₃E³⁴/(2‖step‖) give ‖2lSQ²q₃α₂‖ ≤ E⁵⁰/N for every one of the ≥ YE⁻² shifts (the cubic approximation is
  a property of α₃, so all shifts qualify, not only those of the fixed q) ✓. Lemma 1.2 with η = E⁻²,
  ε = E⁵⁰/N: q″ ≤ E³, distance ≤ E⁵⁵/(NY); NY = P²/(Q²S) ⇒ |β₂| ≤ E⁵⁶/P² ✓; q₂ = 2Q²q₃q″ ≤ E¹⁸, q₃ | q₂ ✓.
- **Prime power.** b = p^e: the p-part p^v ≤ E¹⁸ < b^h, so p^v | b^h, and A_j/(q_jS) splits as λ_j/B + g_j/d_j
  with d_j prime to b, joint d ≤ E¹⁸ ≤ D. **This is the only place the hypothesis is used** (elsewhere only
  (d, b) = 1 for the elements of Γ is needed, which is built in). It is genuinely needed by this argument: for b with
  a prime p, v_p(b) = 1, a p-power up to E¹⁸ has exponent up to 18T·log_p b/10⁴ ≫ h, so it neither divides b^h nor
  is prime to b; enlarging h or shrinking E breaks h ≤ T/6 or E^(−c) ≪ e^(−0.63b). I see no immediate repair; the
  theorem as stated restricts to prime powers, which covers conjecture 3's family.

**§3 (characters).** Checked:
- the f_j average for |ξ_j| > b^(2h): ratio e(ξ_jB/P^j), |ξ_j|B/P^j ≤ 1/2, bound P^j/(2C_j|ξ_j|) = b^h/(2|ξ_j|);
  |Γ| ≤ D³. ✓
- uniqueness of the remaining centre: γ_j − γ′_j ∉ (1/B)ℤ has distance ≥ 1/(B dd′) ≥ 1/(BD²) from (1/B)ℤ (dd′
  prime to B); need P² > 2BD²b^(2h): exponents s + 3h + T/50 ≤ m − T/2 + T/50 < 2m ✓.
- small displacements: |W_j/P^j − y^j| ≤ C_j/P^j + b^(−h) = 2b^(−h) ✓; true side: index mod b^h fixes n mod B
  (Q a unit mod b^h), index mod d runs z over all classes (S prime to d) so n mod d has the law of v = r + Qz even
  when gcd(d, Q) > 1 ✓; mesh BQd/P = b^(h+1+T/100−T), integrand variation O(b^(h/2+2)): error exponent
  ≤ 1.5h + 3 + T/100 − T < −h ✓; incomplete periods b^h d/Y → 0 ✓.
- larger displacements: geometric factor ≤ π‖t‖/(2|t|) (|tB/C_j| ≤ b^(s+3h−jm) ≤ 1/2) ✓; (8) is Poisson summation
  of the linear interpolant with triangle kernel, coefficients sinc² ≥ 0 summing to 1 ✓; |t_j + l|b^h ≥ b^(h/2) for
  the indicated coordinate ✓; the van der Corput bound O((b/R)^(1/3)) on [H, H+1] ⊂ [0, b] with the two cases
  |C| < R/(10b) (then |f″| ≥ 2R − 0.6R) and otherwise (|f‴| ≥ 0.6R/b, excised interval O((b/R)^(1/3))) ✓.
- the contrapositive of §2: if (5) held, its γ (d ≤ E¹⁸ ≤ D, |ξ| ≤ D < 1/(2B)·P^j) is the remaining centre with a
  small displacement; so in the other cases the true mean-square is < E⁻¹ ✓.
- Fourier L¹ of G: Ĝ(l) = ∏_i b⁻¹Σ_{d′∈A_i}e(−d′b^iα), t = digit w−1−i of l (bijective), per factor
  ≤ #intervals·min(1, 1/(2min(t, b−1−t))); sum over l = ∏(O((log b)⁵)) = exp(O(b log log b)) = E^(o(1)) ✓.
  Hence (3) with E^(−1/2+o(1)) ≤ E^(−1/3). ✓

**§4 (relative error; attack point 2).** This is where the exponentially small main term meets the rational terms,
and it is done correctly: each γ ≠ 0 term factorises (v independent; u, f₂, f₃, (y, U₂, U₃) independent), the low
and top factors are bounded by their unsigned versions (ratio ≤ 1) and the interior factor divided by its unsigned
version is exactly the product of normalised alphabet sums. So (10) is a bound **relative to p_a**, uniform in a and
r, with no absolute error anywhere. Then:
- §4.1: lcm(d₂, d₃) ≥ d/Q³ ✓ (proof correct; tested exactly, script §5, 173,324 pairs); |K|⁴ ≤ Pr(d₃ | 6uv)
  ≤ 6τ(d₃)/d₃ ≤ 12/√d₃ (two differences on ℤ/d are exact; tested exactly, max |K|⁴√d₃ = 1.52); for d₃ < d^(1/4):
  cubic constant on z mod d₃, quadratic denominator ≥ d/(Q³d₃³) ≥ d^(1/8) iff d ≥ Q²⁴ (true for d ≥ b²⁴) ✓. So
  |K| ≪ d^(−1/32) for d ≥ b²⁴.
- small d (≤ b^A): the doubling argument (wrap impossible since .9 < 1 − .9/b) ✓, tested exhaustively for small b,
  A = 1, 2 (script §4, no failure); factor (1/1.8 + L/b)/(1 − L/b) → 0.9444 < .96 ✓; total O(b^(3A)e^(−c_A b)).
- §4.2: k = ⌈2 log_b R⌉ + 1 gives b^(−k) ≤ 1/(bR²) < spacing 1/R² ✓; Gallagher on arcs, Parseval ∫|F|² = |U|^(−k),
  Bernstein ‖F′‖ ≤ 2πb^k‖F‖ ✓; Cauchy–Schwarz between two stretches and the Cartesian enlargement (injective; 0 is
  in each list with F = 1, harmless) ✓; (1+4π)²(b/|U|)^(2k) = R^(O(1/log b)) ≤ R^(1/64) for large b, uniformly ✓;
  with |K| ≪ R^(−1/32): O(R^(−1/64)) per dyadic range, O(b^(−A/64)) in all ✓.
So the relative error in (9) is O(b^(−A/64)) + O(b^(3A)e^(−c_A b)) for every fixed A ≥ 24: "smaller than any
fixed power of 1/b" **relative to p_a** — correct as claimed. The absolute error of (3), E^(−1/3) on average over a,
is compared with (1/S)Σ_{a∈𝒜}p_a ≥ exp(−0.6232b) ≫ E^(−1/3); in §6 the per-pattern absolute errors E^(−1/6) are
divided by p_a ≥ E^(−1/12) (discarded a cost ≤ E^(−1/12) + E^(−1/6+o(1)) in (12)). Every "o(1)" is located in
§§1–6 above; none is used as a relative error without its relative proof.

**§5.1 (top words; attack point 4).** Digit l of ⌊z + U⌋ is ⌊b·{(z+U)/b^(l+1)}⌋ for real z (carry included) ✓.
Derivative ∈ [F/2, 4F], F = b^(h−l−1+(j−1)κ) ✓. Scale exponents lie in (ℤ + κ) ∪ (ℤ + 2κ), never integers; min gap
2/12 (script §2), so consecutive ratio ≥ b^(1/6) (the text says b^(1/12): true, weaker). Boundedly many small
scales; their digit ranges have ≤ 4b^(11/12) + O(1) labels each, put into U ✓. Shrunken cells absorb the
perturbation U·b^(−l−1) ≤ 1/b ✓, total length ≥ 0.8 − O(J/b) > .7 ✓. Nested pull-back: F|I| ≥ 16 ⇒ ≥ F|I|/4 full
turns, retained ≥ .7|I|/16, discarded ≤ |I|/250 + O(|I|/16000), retained ≥ |I|/40 ✓; next scale satisfies F′·len ≥
b^(1/12)/(1000J) ≥ 16 for large b ✓. Probability ≥ 40^(−2h−O(1)) = e^(−o(b)) for all roundings ✓. Top positions
≥ 3m − h ≥ 2L are exterior ✓; leading digits nonzero (H^j ≥ b^⌊jκ⌋) ✓.

**§5.2 (low parts; MA and G).** The statement used is MA §1 (1) (checked in pr30 A and B, conditional on G; G was
checked in pr28 A and B — PROVED AS STATED both), at u = 4/5 and with the stopping time s + h in place of s. That is
inside what was checked: G's lemma is for any s(b)/b → α (here (s+h)/b → 1/5), uniform for s ≤ α*b, α* < 1/2;
MA's density floor u_k = |U|/b − 2k/b ≥ 4/5 − 2(s+h)/b > 2/5 > u* = 1/5 ✓ (2(s+h) < 2m − 5T/3 < 2b/5); MA §1 allows
o(b) adjustments with protected labels ✓; o(b) changed labels move normalised Fourier coefficients by o(1) and the
valid next choices by ≤ 5 each ✓. Count of u mod B with 2(s+h) distinct low digits in U: B·exp(b(J − o(1))),
J = J(4/5) ✓. Independence of the two low words is not used ✓. Uniform in r: the low law is the same for every r
(n mod B uniform over u ≡ a mod S, shown in §3) ✓.

**§6.** (12): low ≥ e^(bJ − o(b)), middle (L/b)^L, interior exterior positions 5m − 2s − 4h − L = (2/5 + o(1))b at
density (b−L)/b, top e^(−o(b)). Stretches ≥ b/10: square m … 2m−h−1 (≈ b/5), cube 2L … 3m−h−1 (L − 3 − h ≈ b/5) ✓.
Occupancy: per pattern, (3) + Markov (union over polynomially many patterns), (9) on G and G′, division by
p_a ≥ E^(−1/12): relative error O(b^(−A/64)) per pattern; Bonferroni sums Σ C(g,i)(l/d)^i = O(1), so the absolute
error is small ✓; Chebyshev per a ✓. Counting: ≥ (Y−1)·Σ_{a∈𝒜} over a class of size ≤ P + 1 (the text's bP/Q + 1
is looser and also fine): loss O(b) ✓.

## Gaps and slips (in order of seriousness)

1. **§5.2, resizing U (gap, filled).** "removing the same number in increasing order outside the protected labels"
   must also skip the four starting labels 1, 2, b−2, b−1 (MA §1 protects them; increasing order would otherwise
   remove 1 and 2 first and break MA's start a ≡ b − 1 mod b²). Fill: count {1, 2, b−2, b−1} among the protected
   labels; nothing else changes (still o(b) changes in O(1) extra intervals).
2. §5.1: consecutive scale ratio is ≥ b^(1/6) (min gap 2/12); the stated b^(1/12) is true and suffices.
3. §1: "this class of I_b has size at most bP/Q + 1": true but loose (I_b ⊂ [P, bP), so ≤ P + 1).
4. §4.1: "|K| ≪ d^(−1/32)" — the constant is 12^(1/4) (case d₃ ≥ d^(1/4)) or √2·d^(−1/16) (other case); fine.
5. §2: "A fixed q works for at least YE⁻⁷ shifts" then the α₂ step correctly uses all ≥ YE⁻² shifts (η = E⁻²);
   worth one sentence saying the cubic approximation holds for all of them.
None of these changes a conclusion.

## Constants (attack point 5), recomputed exactly (script §1, rational enclosures: atanh series with geometric
tail for logs, alternating partial sums for exponentials)

- Exponent: J + (1/5)log(1/5) + (2/5)log(4/5) = **2/5 + log(5/4)** exactly (in the basis {1, log 2, log 5}), enclosure
  [0.623143551314, 0.623143551314] (width < 10⁻¹⁵); margin to 0.624: 0.000856.
- Exterior: 2/5 + (2/5)(1 − e^(−1/2)) = 4/5 − (2/5)e^(−1/2) = 0.557387736115…, margin over 0.5573: 8.8·10⁻⁵.
- Overall: + (1/5)(1 − e^(−1)) = 0.683811847881…, margin over 0.6838: 1.2·10⁻⁵.
All three margins are strict, so they absorb the o(1)'s for large b. They agree with check.js's claims and with
pr30's recomputation of MA (same constants). J alone = −0.2119985…

## What I did not check

- G §§1–5 and MA §§1, 4 themselves: relied on pr28 (A, B) and pr30 (A, B) for those statements; I verified only that
  the use here is inside their checked hypotheses (u = 4/5, stopping time s + h).
- The analytic estimates were followed line by line and their exponent bookkeeping redone, but not tested
  numerically at the theorem's scales (impossible: b₀ is astronomical). Small exact tests only (script §§3–5).
- I did not evaluate b₀; it is ineffective (o(1) of G) and at least e^(3.5·10⁸).
- `check.js` was read, not run.

## Rule breaches of my own

None. Nothing written under /tmp or /dev/shm; one short script run on eventeo (`nice -n 15`, `ulimit -v 3000000`,
`timeout 500`, finished, rc = 0); nothing left running on ivory or eventeo (checked with `ps`). No Lean.
