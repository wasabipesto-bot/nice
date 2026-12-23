# The tail law made effective (line TL, relay of 2026-12-23)

**A tail-nice residue is not a nice number.** It says only that the last (b − 1)/2 digits of r² and of r³ are b − 1
distinct digits. It says nothing about the leading digits, the length or the digit sum. Nothing here is a statement
about nice numbers.

*Written __WHEN__ (from `date -u`) by the agent of the brief `TL/BRIEF.md`, working alone. Folder `TL/e/`.*

Labels: **[P]** proved here (full proof below); **[V]** verified by computation (script, command, output named);
**[R]** read (where); **[S]** a source's claim, unchecked; **[J]** my judgement.

## Summary

1. **Computation [V].** For every prime 23 ≤ b ≤ __B__ a tail-nice residue r mod b^((b−1)/2) was found by a depth-first
   search on the M4, and every witness was re-checked by a separate few-line Python program (__NW__ witnesses, 0
   failures). Together with the exact counts for 5 ≤ b ≤ 19 (`Z3/c/`, [R]), and the same search for 5 ≤ b ≤ 19 here [V]:
   **tail-nice residues exist for every prime 5 ≤ b ≤ __B__.**
2. **Theorem [P].** For every prime b ≥ b₁ = 3·10²³ and every 1 ≤ k ≤ (b − 1)/2,
   |T_k(b) / (b^k·(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶. In particular T_((b−1)/2)(b) ≥ (1 − 10⁻⁶)·b!/b^((b−1)/2) > 0: a tail-nice
   residue exists for every prime b ≥ 3·10²³. (b₁ = e⁵⁴ rounded up; the method's own asymptotic limit is about e^52.1.)
   The proof is in §2. It follows the architecture of Section 3 of the outside paper (sign trick, block step, centering,
   equidistribution of the offset) but is written for primes with every constant tracked, a different and sharper
   one-step inequality, and its own equidistribution lemma. One finite part (the sum over depths 17 ≤ d ≤ 1500) is a
   floating-point evaluation of an explicit closed formula, with a margin of six orders of magnitude [V].
3. **The two do not meet.** Open range: primes __B__ < b < 3·10²³. The search cost grows like e^(c√b) (fit below) and
   the method of §2 cannot go below about e^52 without a new idea (§3), so neither side will close this gap.

## 1. Computation

### 1.1 Method

`TL/e/tsearch.c` (one C file, digit arrays). For prime b, K = (b − 1)/2, it searches r = Σ t_j b^j digit by digit.
The root digit t₀ = r₀ must have r₀² ≢ r₀³ (mod b). At depth j ≥ 1 the new digit t changes digit j of r² by 2r₀t and
digit j of r³ by 3r₀²t (mod b), with no carry from below, so the two new digits are A + 2r₀t and C + 3r₀²t, where A, C are
digit j of the current r², r³. The program keeps r² and r³ mod b^K as digit arrays per depth, updates them exactly
(r′² = r² + 2rt·b^j + t²b^(2j), r′³ = r³ + 3r²t·b^j + 3rt²·b^(2j) + t³b^(3j), all mod b^K), and checks at every
child that the stored digits equal the predicted ones (an internal consistency check; it never fired). Children are
tried in a random cyclic order (seed 1); there is a node limit per prime (2·10⁹).

`TL/e/check.py` is the independent checker: it rebuilds r from the printed digits, computes r² and r³ mod b^K with
Python integers, and checks that the 2K low digits are distinct and that b is prime. It shares no code with the search.

### 1.2 Runs [V]

- ivory (light tests, `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`): `./tsearch 5 113 1 1e8` →
  `TL/e/test_small.txt`; `./tsearch 114 700 1 1e8` under a 100 s timeout → `TL/e/test_mid.txt` (primes 127–349). All
  checked: `python3 -I check.py test_small.txt` → `verified 28 failed 0`.
- M4 (`~/claude/tl-e/`, `nice -n 19`, two processes, started 2026-12-23 14:48 UTC):
  `./tsearch 23 3000 1 2000000000 2 0` (PID 56078, every other prime) and `… 2 1` (PID 56080, the others), outputs
  `runA.txt`, `runB.txt`, copied to `TL/e/runA.txt`, `TL/e/runB.txt`. __RUNSTATE__
- Witness file: `TL/e/witnesses.txt` (one line per prime: `W b nodes seconds digits`, digits of r little-endian, base b).
  Checker output: `TL/e/check_out.txt`: __CHECKOUT__

### 1.3 Cost [V, fit J]

Nodes visited to the first witness, geometric mean per 50-wide band of b (seed 1; `TL/e/cost_table.txt`):

__COSTTABLE__

The spread inside a band is large (a factor 10–100 between neighbouring primes: the first-solution time of a
depth-first search is heavy-tailed). ln(nodes) fits ≈ 1.04√b − 4.3 on 100 ≤ b ≤ 500 [J: least squares by eye on the
band means; e^(c√b) is also the heuristic prediction: the tree narrows to a funnel in the last ≈ √b/2 levels, where the
expected branching (b − 2j)(b − 2j − 1)/b drops below 1, and the probability of crossing it is about e^(−√b)]. The
M4 does ≈ 10⁶ nodes per second per core at b ≈ 500 (cost per node grows linearly in b). Extrapolated [J]: b ≈ 600 needs
≈ 10⁹ nodes (tens of minutes per prime), b ≈ 700 ≈ 10¹⁰ (hours per prime), b ≈ 1000 ≈ 10¹² (months on one core).
**The search stops being feasible at about b ≈ 700–800 on this hardware**; even a 1000-core cluster would not pass
b ≈ 1200. A child ordering by the next level's branching (`TL/e/tsearch_ord.c`, test `TL/e/ord_test.txt`) cut nodes
by about 2× but not time; not used.

## 2. The explicit theorem

### 2.0 Notation

b is a prime, b ≥ 10¹⁰ wherever constants are evaluated. K = (b − 1)/2. For d ≥ 1 and n mod b^d let E_d(n) be the event
that the 2d digits at positions 0..d − 1 of n² and n³ are distinct. q_d = T_d/b^d = Pr_n(E_d), p_d = (b)₂d/b^(2d) (the
probability that 2d uniform independent labels are distinct), R_d = q_d/p_d. L(j) = −ln((b)_j/b^j) and
Λ(z) = z + (1 − z)ln(1 − z) (0 ≤ z ≤ 1, Λ(1) = 1). Labels are the elements of [b] = {0, …, b − 1}.

### 2.1 Lemma 0 (falling factorials) [P]

(a) For 1 ≤ j ≤ b: bΛ((j − 1)/b) ≤ L(j) ≤ bΛ(j/b). (b) For 1 ≤ r < d with 2d ≤ b:
L(2d) − L(2r)/2 ≤ d·ψ(x), ψ(x) = 1 + x − x·ln x, x = (2(d − r) + 1)/(2d). (c) bΛ(j/b) is nonincreasing in b; ψ is
increasing on (0, 1).

*Proof.* (a) ln(1 − t) is decreasing, so b∫ over [i/b, (i+1)/b] ≤ ln(1 − i/b) ≤ b∫ over [(i−1)/b, i/b]; sum the left
inequality over 0 ≤ i < j (giving L(j) ≤ bΛ(j/b)) and the right one over 1 ≤ i < j (giving L(j) ≥ bΛ((j − 1)/b)), with ∫₀^z ln(1 − t)dt = −Λ(z). (b) By (a),
L(2d) − L(2r)/2 ≤ b·g(z), g(z) = Λ(z) − Λ(cz)/2, z = 2d/b ≤ 1, c = (2r − 1)/(2d). g(0) = 0 and
g″(z) = 1/(1 − z) − (c²/2)/(1 − cz) ≥ (1/2)/(1 − z) > 0, so g(z)/z is nondecreasing and b·g(z) = 2d·g(z)/z ≤ 2d·g(1)
= d(2 − Λ(c)) = d·ψ(1 − c). (c) d/db[bΛ(j/b)] = Λ(z) − zΛ′(z) = z + ln(1 − z) ≤ 0 (z = j/b); ψ′(x) = −ln x > 0. ∎

Consequences: 1/p_d ≤ exp(bΛ(2d/b)) ≤ e^(2d); √p_r/p_d ≤ exp(dψ(x)).

### 2.2 Lemma 1 (fixed depth) [P]

For 1 ≤ d ≤ 16 and b ≥ 10¹⁰: 1 − 498/b ≤ R_d ≤ 1 + 2·10⁻⁷.

*Proof.* Upper: R_d ≤ 1/p_d ≤ exp(bΛ(32/b)) ≤ exp(32²/b) (Λ(z) ≤ z² for z ≤ 1/2). Lower: R_d ≥ q_d (p_d ≤ 1). Count
residues greedily. A root digit r₀ ∉ {0, 1, 2/3 mod b} (b − 3 choices) gives r₀² ≢ r₀³. At depth j ≥ 1 the new digits
are x = A + 2r₀t, y = C + 3r₀²t (§1.1). t ↦ x and t ↦ y are bijections (r₀ a unit, b ≥ 5), so "x used" and "y used"
exclude at most 2j values of t each, and x = y exactly when (2r₀ − 3r₀²)t ≡ C − A, one value of t because
r₀(2 − 3r₀) is a unit. So at least b − 4j − 1 digits t continue, and
q_d ≥ (b − 3)∏_{1≤j<d}(b − 4j − 1)/b^d ≥ 1 − (3 + Σ_{j<d}(4j + 1))/b = 1 − (2d² − d + 2)/b ≥ 1 − 498/b. ∎

### 2.3 Lemma 2 (block step) [P]

Let d = r + m with r ≥ m ≥ 1, P = b^r, B = b^m. For n mod b^d write n = x + Pz with x ∈ [0, P), z ∈ [0, B) (uniform
n ⇔ independent uniform x, z). Put a = x mod B, C₂(x) = ⌊x²/P⌋ mod B, C₃(x) = ⌊x³/P⌋ mod B. Then digits r..d − 1 of n²
and of n³, read as two elements of Z/B, are W_x(z) = (C₂ + 2az, C₃ + 3a²z) mod B, and digits 0..r − 1 depend only on x.

*Proof.* n² = x² + 2xPz + P²z², n³ = x³ + 3x²Pz + 3xP²z² + P³z³; P²z² ≡ 0 mod b^d since 2r ≥ d. Digits r..d − 1 of
x² + 2xPz are ⌊x²/P⌋ + 2xz mod B, and 2xz ≡ 2az mod B; the same for the cube. ∎

### 2.4 Lemma 3 (equidistribution of the offset) [P]

Let s ≥ 1, m ≥ 1, r ≥ 4m + 12s, b ≥ 10¹⁰. For x uniform on the integers [0, P), the law of (a, C₂(x), C₃(x)) is within
total variation Δ ≤ 19·b^(−s) of the uniform law on (Z/B)³.

*Proof.* Parameters H = b^(m+2s), Y = b^(2m+6s), ρ = b^(−s)/B. Then 3HY ≤ P and ρB ≤ 1/2.

*Shift.* Take w uniform on [0, P), y uniform on [0, Y), independent, x′ = w + By. The law of x′ is within total
variation BY/P of the uniform law on [0, P) (its point masses are ≤ 1/P, and equal 1/P on [BY, P)), so the triple of x′
is within BY/P of the triple of x. Now a(x′) = w mod B is exactly uniform, and given w, (C₂, C₃)(x′) is the B-grid cell
of θ(y) = (x′²/(PB), x′³/(PB)) mod 1 ∈ T² (⌊B{x′²/(PB)}⌋ = ⌊x′²/P⌋ mod B). So
Δ ≤ BY/P + E_w TV(cell law of ν_w, uniform cells), ν_w the law of θ(y) given w.

*Smoothing.* Let η = (η₁, η₂) be independent with the Fejér density K_H(t) = (H + 1)⁻¹(sin π(H + 1)t / sin πt)² on T.
K_H(t) ≤ 1/(4(H + 1)t²) on |t| ≤ 1/2, so τ = Pr(|η₁| > ρ) ≤ 1/(2(H + 1)ρ). The law of θ + η has density 1 + f,
f = Σ_{(h,l)≠0, |h|,|l|≤H} K̂(h)K̂(l)ν̂_w(h, l)e(hθ₁ + lθ₂), so ‖f‖₂² ≤ Σ_{(h,l)≠0, |h|,|l|≤H} |ν̂_w(h, l)|².
For a cell Q let Q⁺ be its closed ρ-neighbourhood in the max-distance (|Q⁺| = (1/B + 2ρ)²). If θ ∈ Q and
|η|_∞ ≤ ρ then θ + η ∈ Q⁺, so ν(Q) ≤ Pr(θ ∈ Q, θ + η ∈ Q⁺) + Pr(θ ∈ Q, |η|_∞ > ρ) and
ν(Q) − B⁻² ≤ [Pr(θ ∈ Q, |η|_∞ > ρ)] + [|Q⁺| − B⁻²] + |∫_{Q⁺} f|. Summing the positive parts over the B² cells:
TV ≤ 2τ + B²((1/B + 2ρ)² − B⁻²) + 4∫|f| (a point lies in at most 2 enlarged intervals per coordinate, as 2ρB < 1)
≤ 1/((H + 1)ρ) + 4ρB(1 + ρB) + 4‖f‖₂.

*Energy.* |ν̂_w(h, l)|² = E_{y,y′} e(φ(x′(y′)) − φ(x′(y))) with φ(x) = (hx² + lx³)/(PB). With X = w + By, v = y′ − y:
φ(X + Bv) − φ(X) = [3lvX² + (2hv + 3lBv²)X + hBv² + lB²v³]/P, an integer polynomial over P, so averaging over w (X is
uniform mod P for each y) gives a complete sum mod P = p^r (here p = b). For odd p and α ≢ 0 mod p^n with p^t ‖ α,
|Σ_{X mod p^n} e((αX² + βX)/p^n)|² = p^n·Σ_{u: p^n | 2αu} e((αu² + βu)/p^n) ≤ p^(n+t) (substitute X = Y + u and sum over
Y). Hence:
- l = 0, h ≠ 0: the sum vanishes unless P | 2hv; 0 < |2hv| < 2HY < P for v ≠ 0, so only v = 0 counts:
  E_w|ν̂_w|² = 1/Y.
- l ≠ 0: v = 0 contributes 1/Y; for v ≠ 0, α = 3lv satisfies 0 < |α| < 3HY ≤ P and gcd(3lv, P) = gcd(lv, P) ≤
  gcd(l, P)gcd(v, P) (p ≠ 3), so the term is ≤ √(gcd(l, P)gcd(v, P)/P).
- Σ_{1≤v≤N} √gcd(v, p^r) ≤ N(1 + p^(−1/2)) (write √gcd(v, p^r) = Σ_{0≤j≤v_p(v), j≤r} w_j, w₀ = 1,
  w_j = p^(j/2) − p^((j−1)/2), and count multiples of p^j), so E_{y,y′}[1_{v≠0}√gcd(v, P)] ≤ c := 2(1 + b^(−1/2)) and
  Σ_{0<|l|≤H} √gcd(l, P) ≤ cH.
Total: E_w Σ|ν̂_w|² ≤ ((2H + 1)² − 1)/Y + c²H(2H + 1)/√P ≤ 4(1 + 1/H)b^(−2s) + c²(2 + 1/H)b^(−2s), using
H²/Y = b^(−2s) and H²/√P ≤ b^(2m+4s−r/2) ≤ b^(−2s).

*Collect* (Jensen for E_w‖f‖₂): Δ ≤ b^(−m−6s) + b^(−s) + 4b^(−s)(1 + b^(−s)) + 4b^(−s)√(4(1 + 1/H) + c²(2 + 1/H))
≤ 18.86·b^(−s) ≤ 19b^(−s) for b ≥ 10¹⁰. ∎

### 2.5 Lemma 4 (one step) [P]

Let d = r + m, r ≥ m ≥ 1, k = m − 1, θ ∈ (0, 1), and Δ the total variation of Lemma 3 for (r, m). Then
|q_d − q_{d−1}·p_d/p_{d−1}| ≤ √q_r·θ^(−r)·[(1 − θ)^(−m)·b^(−m/2) + (1 − θ)^(−2m)·√Δ].

*Proof.* *Signs.* Give every label an independent sign, + with probability θ. For x let S_σ(x) = 1[the 2r low labels of
x (digits 0..r − 1 of x², x³) are distinct and all +]; for w ∈ (Z/B)² let F_σ(w) = 1[the 2m digits of w are distinct
and all −]. For a fixed configuration, E_σ[S_σ F_σ] = θ^(2r)(1 − θ)^(2m)·1[all 2d labels distinct] (a shared label
would need both signs). With Lemma 2: q_d = c_θ⁻¹·E_σE_{x,z}[S_σ(x)F_σ(W_x(z))], c_θ = θ^(2r)(1 − θ)^(2m).

*Split.* Π_k F(w) is the average of F over the top m − k digits of both coordinates of w (uniform), and
G = F − Π_kF ∈ [−1, 1]. Main term: averaging the signs inside the projection, c_θ⁻¹E_σ[S_σ(x)·Π_kF_σ(W_x(z))] =
1[E_{r+k}(n)]·(b − 2(r + k))_{2(m−k)}/b^(2(m−k)), because the top 2(m − k) labels are replaced by uniform ones; so the
main term is q_{r+k}·p_d/p_{r+k} = q_{d−1}p_d/p_{d−1}.

*Error.* Ψ_σ(x) = E_z G_σ(W_x(z)). Expand G in characters of (Z/B)²: E_z e((u(C₂ + 2az) + v(C₃ + 3a²z))/B) =
e((uC₂ + vC₃)/B)·1[2au + 3a²v ≡ 0 mod B]. S_σ(x) = 0 unless b ∤ x (else digit 0 of x² and x³ are both 0), and then a is
a unit. Cauchy–Schwarz over (σ, x): |c_θ⁻¹E_σE_x S_σΨ_σ| ≤ c_θ⁻¹·(E_σE_x S_σ)^(1/2)·(E_σE_x 1[a unit]|Ψ_σ|²)^(1/2),
and E_σE_x S_σ = θ^(2r)q_r. The function 1[a unit]|Ψ_σ|² of (a, C₂, C₃) lies in [0, 1], so its mean is at most its
mean under the uniform law plus Δ. Under the uniform law (Parseval in (C₂, C₃)):
E = B⁻¹Σ_{a unit} Σ_{(u,v): 2u+3av≡0} |Ĝ_σ(u, v)|². Ĝ_σ vanishes on (u, v) with b^(m−k) | u and b^(m−k) | v
(Π_k removes exactly those characters), so min(v_b(u), v_b(v)) = 0 on its support. If v_b(u) ≠ v_b(v) no unit a solves
2u + 3av ≡ 0 (p ∤ 6); if both are 0, a is determined mod B: a fraction 1/(b^(m−1)(b − 1)) of the units. So
E ≤ Σ|Ĝ_σ|²/b^m ≤ E_w F_σ/b^m, and E_σE_wF_σ = (1 − θ)^(2m)p_m ≤ (1 − θ)^(2m). Hence the error is at most
c_θ⁻¹θ^r√q_r·√((1 − θ)^(2m)b^(−m) + Δ) ≤ √q_r·θ^(−r)[(1 − θ)^(−m)b^(−m/2) + (1 − θ)^(−2m)√Δ]. ∎

### 2.6 Theorem [P, with one finite evaluation V]

**Theorem.** Let b ≥ 3·10²³ be prime. Then |R_d − 1| ≤ 10⁻⁶ for every 1 ≤ d ≤ (b − 1)/2. In particular
T_((b−1)/2)(b) ≥ (1 − 10⁻⁶)·b!/b^((b−1)/2) > 0: tail-nice residues exist for every prime b ≥ 3·10²³.

*Proof.* For d ≥ 17 choose integers m ≥ 1, s = ⌊(d − 5m)/12⌋ ≥ 1 and θ ∈ (0, 1) (choices below); r = d − m ≥ 4m + 12s.
Claim: R_j ≤ 2 for all j ≤ (b − 1)/2. Induction on d: for d ≤ 16 by Lemma 1; for d ≥ 17, Lemma 4 divided by p_d, with
q_r ≤ 2p_r (r < d), Lemma 0 and Lemma 3, gives |R_d − R_{d−1}| ≤ ε_d,

ε_d = √2·exp(min(dψ(x), bΛ(2d/b)))·θ^(−r)·[(1 − θ)^(−m)b^(−m/2) + (1 − θ)^(−2m)√19·b^(−s/2)], x = (2m + 1)/(2d).

So R_d ∈ [R₁₆ − Σ_{17≤j≤d} ε_j, R₁₆ + Σ ε_j], and it suffices that Σ_{d≥17} ε_d ≤ 5·10⁻⁷ (then R_d ∈ [1 − 10⁻⁶, 1 + 10⁻⁶]
by Lemma 1, which closes the induction). Every factor of ε_d is nonincreasing in b (Lemma 0(c)), so it suffices to bound
the sum at b = e⁵⁴ ≤ 3·10²³, with the same parameters for every larger b.
- *17 ≤ d ≤ 1500* [V]: `TL/e/b1check.py` (`python3 -I b1check.py 54 1500`, output `TL/e/b1check_out.txt`) evaluates
  ε_d at b = e⁵⁴ for each d, with m and θ from small grids (any choice is valid); the sum is 1.37·10⁻⁷, the largest
  term e^(−17.9) (d = 28, m = 1). Here bΛ(2d/b) < 10⁻¹⁵.
- *d > 1500* [P]: take m = ⌈0.054d⌉, θ = 0.94, and the bound dψ(x). Then x ≤ x̄ = 0.054 + 3/3000, ψ(x) ≤ ψ(x̄) = 1.2145;
  0.054d ≤ m ≤ 0.054d + 1, s ≥ (d − 5m − 11)/12 ≥ d(1 − 5·0.054)/12 − 4/3, r ≤ d. With ln b = 54:
  ln(first term) ≤ ln√2 − κ₁d, κ₁ = 0.054(27 − ln(1/0.06)) − ψ(x̄) − ln(1/0.94) = 0.0297;
  ln(second term) ≤ ln√2 + ½ln19 + 2ln(1/0.06) + (2/3)·54 − κ₂d,
  κ₂ = (1 − 0.27)·54/24 − ψ(x̄) − ln(1/0.94) − 0.108·ln(1/0.06) = 0.0623.
  Geometric sums from d = 1501: 2.2·10⁻¹⁸ (same script, last line of `b1check_out.txt`).
Total ≤ 1.4·10⁻⁷ ≤ 5·10⁻⁷; with Lemma 1 (R₁₆ ∈ [1 − 498/b, 1 + 2·10⁻⁷]) every R_d lies in [1 − 10⁻⁶, 1 + 10⁻⁶]. ∎

*Constants.* b ≥ 10¹⁰ is used for Lemma 3's 19 and Lemma 1's margins; b₁ comes only from the sum. With exact
rational arithmetic the finite part could be made a proof in the strict sense; the margin (1.4·10⁻⁷ against 5·10⁻⁷, and
each term computed in double precision from closed formulas with exponents below 10³) makes rounding irrelevant [J].

### 2.7 What limits b₁ [J]

The binding depth is d ≈ K, where √p_r/p_d ≈ e^(1.22d) (Lemma 0(b) at z = 1) must be paid for by b^(−s/2) with
s ≈ (1 − 5μ)d/12. Optimising μ = m/d and θ in the large-d conditions gives ln b ≥ 52.07 as the method's limit
(`TL/e/asym.py`: 52.07 with Lemma 0(b); 79.1 with the cruder 1/p_d ≤ e^(2d) and √q_r ≤ 1). The 12 in r ≥ 4m + 12s
comes from the Fejér tail (H = B·b^(2s)) and the square-root loss of one Weyl difference (P ≥ H⁴b^(4s)); a kernel with
faster-decaying tails would bring it towards 8: the same optimisation gives ln b ≥ 45.7 with 9.33 (a Jackson-type
kernel) and 42.3 with 8 (computed with the `asym.py` formula, the kernel lemma itself not written) [J]. Nothing of this
kind brings b₁ near 10³. Compared with the paper's own route (ln b₀ ≈ 650 or more after the referee's extension,
constants untracked; `Z3/REFEREE-P2.md` §3 [R]), the gain comes from: Lemma 4's error √q_r·θ^(−r)(…) instead of
4^d·(…) (biased signs, θ near 1, and √q_r ≤ √(2p_r) by induction), the exact prime centering
fraction 1/(b^(m−1)(b − 1)) with k = m − 1 (one depth per step), and the normalisation √p_r/p_d instead of 1/p_d.

## 3. Do the two meet?

No. Verified: every prime 5 ≤ b ≤ __B__ [V]. Proved: every prime b ≥ 3·10²³ [P]. **Open: primes __B__ < b < 3·10²³.**
Neither side can close it [J]: the search grows like e^(1.04√b) (b ≈ 10⁴ would need ~e^100 nodes), and the analytic
method bottoms out near e^40–e^52. Closing the gap needs a new idea, e.g. a constructive family (explicit r with
controllable digits of r² and r³), or an equidistribution statement for the offsets μ(x) that is exact for primes
instead of Fourier-analytic. So the sentence "a tail-nice residue exists for every prime b ≥ 5" is **not** proved.

Suggested replacement for P2's status line [J]: "(P2) The tail law: T_k(b) = b^k(b)₂ₖ/b^(2k)·(1 + O(…)) uniformly in k ≤
(b − 1)/2 for prime powers b ≥ b₀ (outside paper, Section 3, referee-checked); for primes made explicit here:
|T_k/model − 1| ≤ 10⁻⁶ for every prime b ≥ 3·10²³ (written proof, one finite evaluation, not refereed, not in Lean).
Tail-nice residues verified for every prime b ≤ __B__. Open: __B__ < b < 3·10²³."

## 4. Hygiene

__HYGIENE__
