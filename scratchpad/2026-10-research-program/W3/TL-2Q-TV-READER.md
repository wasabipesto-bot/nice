# Second reading of Proposition TV (W3/TL-2Q-PE-REFEREE.md §3)

*Independent reader, working alone. Started 09:38:57 UTC 2026-12-24 (`date -u`). Evidence `W3/tl2q-tv-reader/`.
Labels: [P] proved in this text, [C] computed (program, range), [J] judgement.*

## State and next step

(10:18:09 UTC, from `date -u`.) **Complete; nothing running anywhere** (M4 `ps` at 10:18:03 UTC: no process of mine;
run1 ended 09:57:46 UTC, `run1.done` and `run1.log` copied here). Verdict: Proposition TV proved as stated (§1–§3);
the reports get exactly what they use (§4); all tests pass, including the b = 14 row (§5).

## 1. Verdict

**Proposition TV: proved as stated [P].** Every step holds as written; the constants are right, and the final 16
is reached (the sum is 15.43). No repair is needed. Three places where the author's text is looser than it could be,
none affecting the statement:

- (i) the wrapping cost is B(Y − 1)/(2P) < B⁴/(2P), half of what is written;
- (iii) "the same for the complement" is not needed: the total variation (half-L¹ distance, the normalisation used
  everywhere in this chain) equals max over unions A of cells of ν(A) − λ(A), so one sign suffices; and
  ν(A) − λ(A) ≤ … + ½‖ν*K − 1‖_{L¹} would also be true (∫(ν*K − 1) = 0), so the constant 1 in front of the L¹ term
  could be ½;
- (iv) the l = 0 terms are exactly 1/Y (the mean vanishes for every v ≠ 0), stronger than the paper's count of
  surviving v.

With the first two one could write about 10.8 (½ + 6 + ½(3 + 5.43)) in place of 15.43; I do not propose to change
the statement. One more remark: the general part needs only r ≥ 5m; r ≤ 5m + 5 is used only for the divisor count at
b = 2q.

**The two reports get what they use [P, §4].** Proposition TV is exactly the [L] of Theorem R (TL2Q §3.3, step (3)),
of Theorem R′ and of Theorem A (TL-2Q-PE §1, §3): same random variable (x uniform in [0, b^r), a = x mod b^m,
C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B), same ranges (m = ⌊d/6⌋ ≥ 2, r = d − m ∈ [5m, 5m + 5]), same normalisation of TV
(the one for which replacing (a, C) by the uniform law in a [0, 1]-valued test costs at most TV). It gives
C·b^(−m/16+o(m)) with C = 16 and o(m) = 0 for every m ≥ 1 once ln b ≥ 76.73 at b = 2q, far below every threshold the
reports state. The referee's threshold ln b ≥ 2,760 for Theorem A recomputes [C, §5] (with the exact m = ⌊d/6⌋:
the largest requirement over d ≥ 41 is at d = 41). The TL2Q Corollary R thresholds ("about 3·10³ for d ≥ 42",
"about 10⁴ near d = 17") recompute with C = 16 as well [C, §5]. Nothing in either report needs more than
Proposition TV gives.

## 2. Step table

| step | verdict |
|---|---|
| (i) wrapping, L(w + By) a mixture of Unif[By, By + P), TV ≤ B⁴/P ≤ b^(−m) | **correct as written** (the true bound is half) |
| (i) "(a, C) is one map on the integers", X leaving [0, P) | **correct as written**: C is defined by ⌊X²/P⌋ mod B for every integer X ≥ 0; the comparison is of the images of two laws on ℤ under one map; nothing reduces X mod P |
| (i) conditioning on w, projection to a | **correct as written** |
| (ii) ⌊X²/P⌋ mod B = ⌊B·{X²/(PB)}⌋, same for the cube | **correct as written** (any integer X ≥ 0) |
| (iii) ν(A)(1 − τ_K(ρ)) ≤ (ν*K)(A_ρ) | **correct as written** |
| (iii) 2-D Fejér tail τ_K(ρ) ≤ 1/((H + 1)ρ) ≤ 1/(Hρ) | **correct**; the 1-D tail ≤ 1/(2(H + 1)ρ) written out below |
| (iii) λ(A_ρ ∖ A) ≤ 4Bρ | **correct as written** |
| (iii) L¹ ≤ L², Parseval, |K̂| ≤ 1; bound on TV | **correct**: bounds the total variation (half-L¹) with constant 1 (½ possible) |
| (iv) phase polynomial | **correct as written** (expanded below; integer coefficients over P) |
| (iv) complete system mod P | **correct as written** (for fixed y; the phase depends on X mod P only) |
| (iv) v = 0 | **correct**: probability 1/Y per frequency; (2H + 1)² − 1 ≤ 9H² frequencies |
| (iv) l = 0 | **correct as written**: 0 < |2hv| < 2HY ≤ 2b^(33m/8) < b^(5m) ≤ P since b^(7m/8) ≥ 3^(7/8) = 2.62 > 2 |
| (iv) Gauss bound |S|² ≤ gcd(2α, P)/P, any modulus | **correct** (proof below; it is a bound on the square) |
| (iv) gcd(6lv, P) ≤ 6·gcd(l, P)·gcd(v, P) | **correct** (valuation-wise) |
| (iv) Σ_{1≤|l|≤H} gcd(l, P) ≤ 2Hτ(P); E_{y≠y′} gcd(|v|, P) ≤ 2τ(P) | **correct** |
| (iv) square root and 12√6 | **correct**: |S| ≤ √(gcd(6lv, P)/P) ≤ √6·gcd(l, P)·gcd(|v|, P)/√P (√g ≤ g for g ≥ 1), and (2H + 1)·2Hτ·2τ·√6 ≤ 12√6·H²τ² (2H + 1 ≤ 3H) |
| (iv) final display 9b^(−3m/4) + 29.4τ²b^(−m/4) | **correct** (12√6 = 29.39) |
| (v) ρ = B^(−1)b^(−m/16), 4Bρ = 4b^(−m/16), 1/(Hρ) ≤ 2b^(−m/16) | **correct** (H ≥ Bb^(m/8)/2 since Bb^(m/8) ≥ 3) |
| (v) √29.4 = 5.42, total 1 + 6 + 3 + 5.43 = 15.43 ≤ 16 | **correct** |
| (v) b = 2q: τ = (r + 1)², ln b ≥ 32 ln 11 = 76.73 for all m ≥ 1 | **correct** (32 ln(5m + 6)/m is decreasing; 76.73 at m = 1, 44.4 at m = 2) |

## 3. The proof written out [P]

Notation: b ≥ 3, m ≥ 1, r ≥ 5m (the upper limit r ≤ 5m + 5 is used only at b = 2q), B = b^m, P = b^r, Y = B³,
e(t) = exp(2πit). TV(μ, μ′) := sup_S |μ(S) − μ′(S)| = ½Σ|μ − μ′| throughout.

**(i) Wrapping.** Let w be uniform in [0, P) and y uniform in [0, Y), independent; X := w + By. Given y, X is uniform on
[By, By + P). For 0 ≤ s ≤ P, TV(Unif[s, s + P), Unif[0, P)) = s/P (the two sets differ in s points each side, each of
mass 1/P). TV is convex in each argument, so TV(L(X), Unif[0, P)) ≤ E_y(By/P) = B(Y − 1)/(2P) < B⁴/(2P) ≤
b^(4m−r)/2 ≤ b^(−m)/2 (r ≥ 5m). Define f(n) := (n mod B, ⌊n²/P⌋ mod B, ⌊n³/P⌋ mod B) for every integer n ≥ 0. Then
(a, C(x)) = f(x) for x uniform in [0, P), and TV(L(f(x)), L(f(X))) ≤ TV(L(x), L(X)) (the image of a set under f⁻¹
is a set). So the comparison is legitimate even though X can exceed P: nothing in it reduces X mod P, and C(X) is
read off X itself. Next, f(X)₁ = (w + By) mod B = w mod B (B | By), which is uniform on ℤ/B since B | P. So
L(f(X)) = Σ_w P^(−1)·δ_{w mod B} ⊗ L(C(X) | w), and Unif((ℤ/B)³) = Σ_w P^(−1)·δ_{w mod B} ⊗ Unif((ℤ/B)²) (because
w mod B is uniform). Convexity again: TV(L(f(X)), Unif³) ≤ E_w TV_w, TV_w := TV(L(C(X) | w), Unif((ℤ/B)²)).
Hence TV(L(a, C(x)), Unif³) ≤ b^(−m) + E_w TV_w (with b^(−m)/2 in fact).

**(ii) Torus coding.** Let n ≥ 0, N := ⌊n²/P⌋, θ := n²/P − N ∈ [0, 1), N = Bk + c with c = N mod B. Then
n²/(PB) = k + (c + θ)/B with 0 ≤ (c + θ)/B < 1, so {n²/(PB)} = (c + θ)/B and ⌊B{n²/(PB)}⌋ = c. Same with n³. So
C(X) = the cell (⌊BZ₁⌋, ⌊BZ₂⌋) of Z := (X²/(PB), X³/(PB)) mod 1 in the B × B grid of the torus 𝕋², and TV_w =
max over unions A of grid cells of ν_w(A) − λ(A), ν_w := L(Z | w), λ = Lebesgue measure on 𝕋² (the maximum is at the
union of the cells where ν_w exceeds 1/B²).

**(iii) Smoothing.** F_H(t) := Σ_{|j|≤H}(1 − |j|/(H + 1))e(jt) = (H + 1)^(−1)·(sin(π(H + 1)t)/sin(πt))² ≥ 0, ∫F_H = 1;
K := F_H ⊗ F_H, (ν*K)(z) := ∫K(z − z′)dν(z′), a probability density on 𝕋². For ρ ∈ (0, ½) let A_ρ := {z : dist_∞(z, A)
≤ ρ} and τ_K(ρ) := ∫_{|u|_∞>ρ}K(u)du.
- *Smoothing inequality.* (ν*K)(A_ρ) = ∫dν(z′)∫K(u)1_{A_ρ}(z′ + u)du ≥ ∫_A dν(z′)∫_{|u|_∞≤ρ}K(u)du = ν(A)(1 − τ_K(ρ)),
  since z′ ∈ A and |u|_∞ ≤ ρ give z′ + u ∈ A_ρ.
- *1-D Fejér tail.* For 0 < t ≤ ½, sin πt ≥ 2t (concavity), so F_H(t) ≤ (H + 1)^(−1)(sin πt)^(−2) ≤ 1/(4(H + 1)t²);
  hence t₁(ρ) := ∫_{ρ≤|t|≤1/2}F_H ≤ 2∫_ρ^∞ dt/(4(H + 1)t²) = 1/(2(H + 1)ρ). *2-D:* τ_K(ρ) = 1 − (1 − t₁)² ≤ 2t₁ ≤
  1/((H + 1)ρ) ≤ 1/(Hρ). [C: the 1-D bound checked numerically, §5.]
- *Grid lines.* Let z ∈ A_ρ ∖ A and a ∈ A with |z − a|_∞ ≤ ρ (A is closed if cells are taken closed; the boundary has
  measure 0). The segment from z to a stays in the sup-ball of radius ρ about z and runs from the complement of A into A, so it
  meets the boundary of A, which lies on the 2B grid lines {z₁ = i/B}, {z₂ = i/B}. So z is within ρ, in one
  coordinate, of a grid line: A_ρ ∖ A lies in 2B bands of measure 2ρ each, λ(A_ρ ∖ A) ≤ 4Bρ.
- *Assembly.* ν(A) ≤ (ν*K)(A_ρ) + τ_K(ρ)ν(A) ≤ λ(A_ρ) + ∫_{A_ρ}(ν*K − 1) + τ_K(ρ) ≤ λ(A) + 4Bρ + ‖ν*K − 1‖_{L¹} +
  1/(Hρ). Maximising over A: TV_w ≤ 1/(Hρ) + 4Bρ + ‖ν_w*K − 1‖_{L¹}. (Since ∫(ν*K − 1) = 0, ∫_{A_ρ}(ν*K − 1) ≤
  ½‖ν*K − 1‖_{L¹}: the constant could be ½. The complement is not needed.)
- *L² and Parseval.* λ(𝕋²) = 1, so ‖g‖_{L¹} ≤ ‖g‖_{L²}. The Fourier coefficients of ν*K − 1 are ν̂(h, l)K̂(h, l) for
  (h, l) ≠ 0 and 0 at (0, 0) (ν̂(0) = K̂(0) = 1); K̂(h, l) = (1 − |h|/(H + 1))(1 − |l|/(H + 1)) on max(|h|, |l|) ≤ H and 0
  outside, so |K̂| ≤ 1. Parseval: ‖ν*K − 1‖_{L²}² ≤ Σ_{0<max(|h|,|l|)≤H}|ν̂(h, l)|². With Jensen (E√ ≤ √E):
  E_w TV_w ≤ 1/(Hρ) + 4Bρ + (E_w Σ_{0<max(|h|,|l|)≤H}|ν̂_w(h, l)|²)^(1/2).   (3.1)

**(iv) Energy.** ν̂_w(h, l) = E_y e(ψ(w + By)) (up to the sign convention), ψ(X) := (hX² + lX³)/(PB). So
|ν̂_w(h, l)|² = E_{y,y′} e(ψ(w + By′) − ψ(w + By)). With X := w + By and v := y′ − y, w + By′ = X + Bv and
(X + Bv)² − X² = 2BvX + B²v², (X + Bv)³ − X³ = 3BvX² + 3B²v²X + B³v³; dividing by PB:

  ψ(X + Bv) − ψ(X) = [3lv·X² + (2hv + 3lBv²)·X + (hBv² + lB²v³)]/P,

integer coefficients over P (matches the author and the paper, l. 152–155). So e(ψ(X + Bv) − ψ(X)) depends on X only mod P;
for fixed (y, y′), X = w + By runs over [By, By + P), a complete system mod P, as w runs over [0, P). Exchanging the two
finite averages: E_w|ν̂_w(h, l)|² = E_{y,y′} G(h, l, v), G := P^(−1)Σ_{X mod P} e((αX² + βX + γ)/P), α = 3lv,
β = 2hv + 3lBv², γ = hBv² + lB²v³. Real, since G(h, l, −v) is the conjugate of G(h, l, v). Bound term by term,
|E_{y,y′}G| ≤ Pr(v = 0) + E_{y,y′}[1_{v≠0}|G|]:
- *v = 0*: G = 1, Pr = 1/Y. Over all (2H + 1)² − 1 = 4H² + 4H ≤ 8H² frequencies: ≤ 9H²/Y.
- *l = 0, h ≠ 0, v ≠ 0*: G = e(γ/P)·P^(−1)Σ_X e(2hvX/P) = 0 unless P | 2hv. Here 0 < |2hv| ≤ 2H(Y − 1) < 2HY ≤
  2Bb^(m/8)·B³ = 2b^(33m/8), and P ≥ b^(5m) > 2b^(33m/8) because b^(7m/8) ≥ 3^(7/8) = 2.62 > 2. So G = 0 and
  E_w|ν̂_w(h, 0)|² = 1/Y exactly (counted in the v = 0 term). [C: exactly 1/Y in every test, §5.]
- *l ≠ 0, v ≠ 0: Gauss bound for any modulus.* S := P^(−1)Σ_{X mod P} e((αX² + βX)/P). Squaring out and putting
  X′ = X + Z: |S|² = P^(−2)Σ_{Z mod P} e((αZ² + βZ)/P)·Σ_{X mod P} e(2αZX/P). The inner sum is P if P | 2αZ and 0
  otherwise. The Z mod P with P | 2αZ are, with g := gcd(2α, P), those with (P/g) | Z: g of them. So
  |S|² ≤ g/P = gcd(2α, P)/P. This is a bound on the **square**: |G| = |S| ≤ (gcd(6lv, P)/P)^(1/2). [C: exhaustive for
  every P ≤ 400, §5.]
- *Splitting the gcd.* For each prime p | P with N := v_p(P): min(x + y + z, N) ≤ min(x, N) + min(y, N) + min(z, N) for
  x, y, z ≥ 0, so gcd(6lv, P) ≤ gcd(6, P)·gcd(l, P)·gcd(v, P) ≤ 6·gcd(l, P)·gcd(|v|, P). Since gcds are ≥ 1,
  √(6·g₁·g₂) ≤ √6·g₁·g₂.
- *Divisor sums.* For t ≥ 1, gcd(t, P) ≤ Σ_{e|P, e|t} e (gcd(t, P) is one of the terms); so for X ≥ 1,
  Σ_{1≤t≤X}gcd(t, P) ≤ Σ_{e|P} e·⌊X/e⌋ ≤ X·τ(P). Hence Σ_{1≤|l|≤H}gcd(l, P) ≤ 2Hτ(P). For v = y′ − y with y, y′
  independent uniform in [0, Y): Pr(|v| = t | v ≠ 0) = 2(Y − t)/(Y(Y − 1)) ≤ 2/Y for 1 ≤ t < Y, so
  E[gcd(|v|, P) | v ≠ 0] ≤ (2/Y)·(Y − 1)τ(P) ≤ 2τ(P).
- *Sum.* Σ over |h| ≤ H (2H + 1 ≤ 3H values, H ≥ 1) and 1 ≤ |l| ≤ H of E[1_{v≠0}|G|] ≤ (2H + 1)·(√6/√P)·
  Σ_l gcd(l, P)·E[gcd(|v|, P) | v ≠ 0] ≤ 3H·(√6/√P)·2Hτ(P)·2τ(P) = 12√6·H²τ(P)²/√P. **This is where 12√6 comes
  from** (no Cauchy–Schwarz is used; the square root is taken on the Gauss bound itself, and √g ≤ g on the gcds).
  So E_w Σ|ν̂_w|² ≤ 9H²/Y + 12√6·H²τ(P)²/√P. With H ≤ Bb^(m/8): H²/Y ≤ b^(2m+m/4−3m) = b^(−3m/4) and, P ≥ b^(5m),
  H²/√P ≤ b^(2m+m/4−5m/2) = b^(−m/4); 12√6 = 29.39. So

  E_w Σ_{0<max(|h|,|l|)≤H}|ν̂_w(h, l)|² ≤ 9b^(−3m/4) + 29.4·τ(P)²·b^(−m/4).   (3.2)

**(v) Parameters.** H := ⌊Bb^(m/8)⌋ ≥ Bb^(m/8)/2 (Bb^(m/8) ≥ 3 > 2). ρ := B^(−1)b^(−m/16) (< 1/2): 4Bρ = 4b^(−m/16),
1/(Hρ) ≤ 2Bb^(m/16)/(Bb^(m/8)) = 2b^(−m/16). From (3.1), (3.2) and √(x + y) ≤ √x + √y, √29.4 = 5.422:
E_w TV_w ≤ 6b^(−m/16) + 3b^(−3m/8) + 5.43·τ(P)·b^(−m/8). With (i): TV ≤ b^(−m) + 6b^(−m/16) + 3b^(−3m/8) +
5.43τ(P)b^(−m/8). If τ(P) ≤ b^(m/16), each of b^(−m), b^(−3m/8), τ(P)b^(−m/8) is ≤ b^(−m/16), so TV ≤ 15.43·b^(−m/16)
≤ 16·b^(−m/16). (Holds for every r ≥ 5m.)

*At b = 2q, q an odd prime:* P = 2^r q^r, τ(P) = (r + 1)² ≤ (5m + 6)² for r ≤ 5m + 5. τ(P) ≤ b^(m/16) ⇐
ln b ≥ 32·ln(5m + 6)/m. The function ln(5m + 6)/m is decreasing in m ≥ 1 (derivative (5m/(5m + 6) − ln(5m + 6))/m² < 0),
so the worst case is m = 1: ln b ≥ 32 ln 11 = 76.73 suffices for every m ≥ 1. ∎

## 4. The interface

**Where [L] enters.**
- TL2Q §3.3, Theorem R, step (3): |E_x S⁺(x)E_z F*(W_x(z))|² ≤ E_x|E_z F*(W_x(z))|² ≤ TV + Σ_ξ|F̂*(ξ)|²·2q^(−(k+1)/2).
  W_x(z) = C(x) + (2a, 3a²)z mod B, so G(a, c) := |E_z F*(c + (2a, 3a²)z)|² is a function on (ℤ/B)³ with values in
  [0, 1] (|F*| ≤ 1). Then E_x G(a, C(x)) ≤ E_unif G + TV(L(a, C(x)), Unif³) for TV = sup_S|μ(S) − μ′(S)| (for a
  [0, 1]-valued G, |E_μG − E_μ′G| ≤ that TV). Under the uniform law, Parseval in c and the survival count of step (2)
  give the second term. So [L] is *exactly* "TV(L(a, C(x)), Unif((ℤ/B)³)) ≤ C·b^(−m/16+o(m))" with x uniform in
  [0, P), a = x mod B, in the half-L¹ normalisation: Proposition TV's statement. [P]
- Ranges. TL2Q and TL-2Q-PE take m = ⌊d/6⌋, r = d − m, so with d = 6m + s, 0 ≤ s ≤ 5: r = 5m + s ∈ [5m, 5m + 5]
  (the paper, l. 134, the same). d ≥ 12 (Theorem R′) gives m ≥ 2; TL2Q's chains start at T ≥ 12. The landing step
  of the chains enlarges k only; k, n and the 2-adic projection do not enter the TV term. Theorem A applies Theorem R′
  at (d, n) with m = ⌊d/6⌋ and at (d − 1, n − 1) with m′ = ⌊(d − 1)/6⌋, r′ = d − 1 − m′: both in range. [P]
- The prime-power question. In the paper (l. 140–158, "Offset comparison") the prime power enters this estimate only
  in "τ(P) = 1 + r log_p b" (l. 158); I confirm from the text that every other line is base-free, and Proposition TV
  replaces that line by the hypothesis τ(P) ≤ b^(m/16). The paper's other prime-power use (q ∤ b^k ⇒ q > b^k,
  l. 166) is in the centered estimate, which Theorem R replaces by its own survival count (step (2)); that is
  outside Proposition TV and was refereed with Theorem R. [P]
- Normalisation of the error. The reports write C·b^(−m/16+o(m)); Proposition TV gives 16·b^(−m/16) with no o(m),
  valid for every m ≥ 1 once ln b ≥ 76.73 (at b = 2q). Every threshold the reports use is larger:
  - TL-2Q-PE-REFEREE §2.3 (Theorem A): √18·(4e²)^d·b^(−m/32) ≤ b^(−d/300) for d ≥ 41 needs ln b ≥ 2,760; recomputed
    [C, §5]. The 18 = 16 + 2 uses 2q^(−(k+1)/2) ≤ 2b^(−m/16), true since k + 1 ≥ m/2 (both parameter sets) and
    q⁴ ≥ 2q. At depth d − 1 (the second application) the same bound holds with d − 1 ≥ T₁ − 1 = 41 (n ≥ 3).
  - TL2Q Corollary R: "about 3·10³ for d ≥ 42, about 10⁴ near d = 17" — recomputed with C = 16 [C, §5].
- **Places where the reports need more than Proposition TV gives: none found.** Two remarks [J]: (1) the reports'
  labels still say "[P given L]" (TL-2Q-PE l. 24–28 states this deliberately until this reading); with this reading
  they may cite Proposition TV with C = 16 and drop the o(m); (2) TL2Q Theorem R's label says "S3 steps 2–5" for the
  [L]: Proposition TV covers exactly those (wrapping, coding, energy, smoothing), and step 6 (replace (a, C) by the
  uniform law at cost TV) is done in Theorem R's step (3) itself, with constant 1, as above.

## 5. Tests [C]

Programs of my own, written from the statement (I did not read or run any program of the author's):
`W3/tl2q-tv-reader/energy.py` (steps (i)–(iv), exact), `pieces.py` (Gauss sums, gcd sums, Fejér tail,
constants), `mut.py` (a mutation), run as `run1.sh` on the M4 (`~/claude/w3-tv-reader/`); outputs copied here
(`energy_*.txt`, `pieces.txt`, `corR_thresholds.txt`, `mut.txt`). All 0 failures.

**Energy, exact, two independent ways** (`energy.py both b m r`): *direct* — for every w in [0, P) the Y points
Z = (X², X³)/(PB) mod 1, X = w + By, computed in exact integers (s₂ = X² mod PB, s₃ = X³ mod PB), the exact law of the
cell, ν̂_w(h, l) for every |h|, |l| ≤ H, and E_w|ν̂_w(h, l)|²; *formula* — Σ_v Pr(v)·P^(−1)Σ_{X mod P} e(phase of
step (iv)), by FFT in X, with the per-(h, l) bound Pr(v = 0) + Σ_{v≠0}Pr(v)·√(gcd(6lv, P)/P).

| b, m, r | P | Y | H | τ(P) | exact energy | Σ per-(h,l) bounds | proof's middle bound | final (3.2) | direct = formula (max diff) |
|---|---|---|---|---|---|---|---|---|---|
| 6, 1, 5 | 7,776 | 216 | 7 | 36 | 1.2472 | 19.61 | 130.1 | 21,170 | 6.0·10⁻¹⁶ |
| 6, 1, 6 | 46,656 | 216 | 7 | 49 | 1.0982 | 8.95 | 56.35 | 16,012 | 5.9·10⁻¹⁶ |
| 8, 1, 5 (2³) | 32,768 | 512 | 10 | 16 | 1.1428 | 8.39 | 59.80 | 4,159 | 2.6·10⁻¹⁶ |
| 9, 1, 5 (3²) = 3, 2, 10 | 59,049 | 729 | 11 | 11 | 0.8280 | 7.93 | 43.44 | 1,773 | 7.3·10⁻¹⁶ |
| 10, 1, 5 | 100,000 | 1,000 | 13 | 36 | 0.8422 | 10.87 | 171.4 | 20,360 | 7.1·10⁻¹⁶ |
| 14, 1, 5 | 537,824 | 2,744 | 19 | 36 | 0.6458 | 9.536 | 191.0 | 18,753 | — (formula only; `perhl_violations` 0) |

(b = 3, m = 2, r = 10 and b = 9, m = 1, r = 5 are the same object: B = 9, P = 3¹⁰, H = 11; both ran, identical.)
"Middle bound" = ((2H + 1)² − 1)/Y + √(6/P)·(2H + 1)·Σ_{1≤|l|≤H}gcd(l, P)·E[gcd(|v|, P) | v ≠ 0], the line before
2H + 1 ≤ 3H and the divisor bounds. In every case: the direct and the formula energies agree to rounding for every
(h, l) ≠ 0 (this tests the phase polynomial, its integer coefficients and the complete-system claim);
E_w|ν̂_w(h, 0)|² = 1/Y exactly for every h ≠ 0 (the l = 0 vanishing); no (h, l) with l ≠ 0 exceeds its per-(h, l)
bound (largest ratio 0.31 at b = 6, r = 5; 0.36 at b = 6, r = 6; 0.35 at b = 8; 0.48 at b = 9; 0.23 at b = 10; 0.21 at b = 14); and each level of the
chain is above the previous one. The final bound is vacuous at these sizes, as expected (it is designed for
b^(m/4) ≫ τ²).

**Steps (i)–(iii) on the same runs** (direct): ⌊X²/P⌋ mod B = ⌊(X² mod PB)/P⌋ and the same for X³ on every 97th w,
all y (0 mismatches; step (ii)); TV(L(a, C(x)), L(a, C(X))) ≤ B⁴/P (e.g. 0.0217 ≤ 0.1667 at b = 6); TV(L(a, C(X)),
Unif³) ≤ E_w TV_w, and the chain TV(L(a, C(x)), Unif³) ≤ B⁴/P + E_w TV_w (true TV 0.0844, 0.0334, 0.0676, 0.0548, 0.0578 at
b = 6 r = 5, b = 6 r = 6, b = 8, b = 9, b = 10); for every w and five values of ρ (the author's and ρB = 0.02, 0.05, 0.1, 0.2):
TV_w ≤ τ_K(ρ) + 4Bρ + ‖ν_w*K − 1‖_{L²} (τ_K exact) and τ_K(ρ) ≤ 1/(Hρ). [J] These smoothing checks hold with wide
margins and are weak tests: at computable sizes ν_w has only Y atoms and the right side exceeds 1.

**Gauss bound, general moduli** (`pieces.py`): |P^(−1)Σ_{X mod P}e((αX² + βX)/P)|² ≤ gcd(2α, P)/P for every P ≤ 400,
every α, β (21,413,400 cases): 0 violations, and the bound is attained (max ratio 1.000). Sampled α (300 each, half
with a large gcd) at P = 6⁵, 10⁵, 14⁴, 14⁵, 12⁵, 8⁵: 0 violations, ratio 1.000 attained. **Mutation** (`mut.py`):
with gcd(α, P) in place of gcd(2α, P) the bound fails in 6,756 of the (P ≤ 200, α) cases (`mut.txt`; first P = 2, α = 1), all at even P — so the factor 2 matters
exactly at b = 2q, and the author has it.

**gcd facts** (`pieces.py`, at P = b^r for (b, r) = (6, 5), (6, 10), (10, 5), (14, 5), (8, 5), (9, 5), (3, 10), (30, 5),
(202, 6), (12, 6)): gcd(6lv, P) ≤ 6·gcd(l, P)·gcd(v, P) on 20,000 random (l, v) each, 0 violations; Σ_{1≤|l|≤H}gcd(l, P)
≤ 2Hτ(P) for every H ≤ 200,000 (largest ratio 0.70, at 9⁵ and 3¹⁰); E[gcd(|y′ − y|, P) | y ≠ y′] ≤ 2τ(P) for every
Y ≤ 200,000 (largest ratio 0.34).

**Fejér tail**: ∫_{ρ≤|t|≤1/2}F_H ≤ 1/(2(H + 1)ρ) for every H ≤ 300 and 500 values of ρ in [0.001, 0.5] (exact
formula ∫_0^ρF_H = ρ + Σ_{j≤H}(1 − j/(H + 1))sin(2πjρ)/(πj)): largest ratio 0.27.

**Constants** (`pieces.py` §4, `corR_thresholds.txt`): √29.4 = 5.4222, 12√6 = 29.394, 3^(7/8) = 2.615,
32 ln 11 = 76.733; ln b needed for τ((2q)^(5m+5)) ≤ b^(m/16): 76.73 (m = 1), 44.36 (m = 2), 32.47 (m = 3), decreasing.
Theorem A (referee §2.3, C = 16, exact m = ⌊d/6⌋): the per-depth requirement is 2,759.7 at d = 41, the maximum over
41 ≤ d ≤ 10⁵, tending to 1,806. TL2Q Corollary R (C = 16, k = ⌈m/2⌉, both error terms kept): 10,106 at d = 17 (the
maximum over 12 ≤ d < 5,000), 2,586 at d = 47 (the maximum over d ≥ 42): the report's "about 10⁴" and "about 3·10³"
are right.

## 6. Not covered

- The rest of Theorem R/R′ (the survival count of step (2), the main term of step (4)), Lemma C and the rest of
  Theorem A: read only where they meet [L] (§4); not re-refereed. I recomputed the threshold arithmetic only.
- Numerical tests at m ≥ 2 only through b = 3, m = 2 (which is the same object as b = 9, m = 1); at b = 2q the
  energy tests cover b = 6, 10, 14 with m = 1 (larger m is out of reach: P = b^(5m)). The final inequality of the
  proposition cannot be tested where it is non-vacuous (b^(m/16) > 16 needs b^m > 16^16).
- The smoothing checks of step (iii) are weak (right side above 1 at every computable size); step (iii) rests on
  the written proof in §3.
- The paper: lines 128–176 of `paper/Conjecture_3.md` (Section 3 up to the recursion) in the local external clone, read as text;
  nothing run from it. Earlier sections not read.

## 7. Hygiene

ivory: reading and writing; one attempted smoke test of `energy.py` (09:44:42, load 0.59, under the wrapper) stopped
at once on the missing numpy (no computation); the Corollary R threshold arithmetic (`corR_thresholds.txt`, 09:48:00,
load 1.44, under one second, under the wrapper). Nothing under /tmp or /dev/shm. The M4 (`~/claude/w3-tv-reader/`,
`nice -n 19`, interpreter of an existing venv under `~/claude/` used read-only, `-B`, nothing written outside my
folder): busy count read in a call of its own before each start (09:44:46: 0; 09:45:18: 0; 09:47:23: 0; 09:49:12: 1).
Starts: smoke test b = 3, 5 (09:44:57, under a second); run1 first start 09:45:21 failed at once (exec bit lost in
the copy); run1 `bash run1.sh`, PID 11249, 09:47:26; `mut.py` as my second process, 09:49:12 (finished within seconds).
**Slips:** I read the run1 log several times while it ran (09:47:47, 09:48:04, 09:48:28, 09:49:07, 09:49:39, 09:50:06,
09:50:22, 09:50:41), with
writing in between but closer together than "look only later" intends; the first two found runs that had already
finished. run1 (b = 14) ended 09:57:46 UTC; nothing of mine runs on ivory or the M4.
