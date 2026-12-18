# PR 84, referee B: my derivations (working notes)

## The algebra of §1 (all re-derived)
x = Z + aN; x² = 1 + N(2Za + a²N) = Bm + s, s = 1 + cN (0 < s < m since c ≤ h − 1, N ≥ 2).
X = (Z + aN)³ = Z + N(3a + N(3Za² + a³N)) = Z + Ne, ψ = 3Za² + a³N, e = 3a + Nψ.
R = 1 + uN: Rs = 1 + N(us + c + ucN − uc N)… precisely Rs = 1 + N(u + c + ucN) and u + c + ucN = us + c ≡ 0 (mod h)
iff u ≡ −c s⁻¹ (mod h). Even representative: h odd: add h; h even: a odd, x odd, N even, c even, so u even.
(1): u x² ≡ us ≡ −c (mod h) gives uX ≡ −cx; (2Za + a²N)(Z + aN) = 2a + 3Za²N + a³N² = e − a, so −cx ≡ a − e.
Expansion: X·k/m = Zk/m + ek/h; X/m² = Z/m² + 3a/(hm) + ψ/h²; x²/m = B + 1/m + c/h; so
F(k) − εx²/m = X C(k) − εB + (P + hek)/W + σ(k), P = ψ − εch, σ = (Zk + 3a/h − ε)/m + Z/m². Correct.
(2): j/m ≡ z′ − εs/m − εx²/m² − t/m; s/m = c/h + 1/m; x²/m² = a²/h² + 2aZ/(hm) + 1/m²; Rj/m = j/m + uj/h. Correct;
|δ| ≤ (1 + 1 + 2(h−1)/h)/m + 1/m² < 5/m.

## §2 selection (re-derived)
Orbit case (h ∤ eu), k = hn: Ψ(hn) = P + h²en, cut fixed; J₀(hn) − J₀(0) = X C(hn) + en; h | uC(hn) (h odd: h | C(hn);
h even: u even, C(hn) = (h/2)n(hn − 1)). Starts move by −ue/h, a coset of a subgroup of order h/gcd(h, ue) ≥ 2, spacing
≤ 1/2; the longer side is a closed interval of length ≥ 1/2, so it contains a midpoint p; since the side has length
> 1/10, one of [p − 1/20, p], [p, p + 1/20] lies in it: a piece ≥ 1/20.
Shared case (h | eu, v = eu/h): Ψ(k + u) − Ψ(k) = h²v (cut fixed); J₀(k + u) − J₀(k) = X(ku + C(u)) + v;
u·that ≡ uXku + uXC(u) + uv ≡ aku + uXC(u) + uv (h | eu, uX ≡ a − e) and the choice ak ≡ 1 − XC(u) − v times u gives
aku ≡ u − uXC(u) − uv: total ≡ u. So A₀(k + u) = A₁(k). Pieces of the arc after cutting at 0 and L: ≤ 3, one ≥ 1/30.

## §3 sweep (re-derived)
d = Wl: Ψ/W gains ehl; h | d, h | C(d) (h l (h²l − 1) even); (e/h)(dk + C(d)) ∈ ℤ, (e/h)(d/m) = el/N ≡ 3al/N; gives (3).
C(Wλ) = W²C(λ) + λC(W); C(−Wλ) = W²λ(λ+1)/2 − λC(W): distances W²C(λ) + λκ (high), W²λ(λ+1)/2 − λκ (low).
κ bounds use 3ah ≤ 3h(h − 1) ≤ C(W) = h²(h² − 1)/2 (equality at h = 2). Steps ≤ W²(n + 2); total ≥ W²C(n) ≥ m.
η + 2(K* + 12)/m ≤ (W + 2)√(2/m) + (4W² + 6W + 26)/m ≤ 1/32 + 1/512 = 17/512 < 1/30 (510 < 512) at m ≥ 2048(W + 2)².
Lemma A (i), (ii) and the address interval follow as written, with |σ| < (K* + 5)/m and |δ| < 5/m.

## h = 2 by hand
a = 1; a unit needs N even (4 | m). c = 0, s = 1, u = 0, R = 1, e = 3 + N(3Z + N) odd, h | eu: shared, v = 0, k odd.
A₀ = A₁ = ε/4. Ψ(k) = 3Z + N + 2ek ≡ 3Z + N + 2 (mod 4), odd, so τ ∈ {1/4, 3/4}, L ∈ {3/4, 1/4}.
Arcs [1/4, 7/20] (high), [3/4, 17/20] (low) never meet 0 or L in their interior: the piece is the whole arc, 1/10
(XII15's table also gives 1/10 for h = 2; my exact run of the construction gives min piece 1/10).

## h = 3 by hand
a ∈ {1, 2}, a² ≡ 1. e ≡ a³N² ≡ aN² (mod 3), c ≡ 2Za + N ≡ N − Za (mod 3).
N ≢ 0: a unit needs Z + aN ≢ 0, i.e. N ≢ −Za, so N ≡ Za: c = 0, u = 0, R = 1, shared with v = 0, k ≡ a (mod 3);
start εa²/9 ∈ {±1/9, ±4/9}; the arc does not wrap (8/9 + 1/10 < 1), one cut: piece ≥ 1/20.
N ≡ 0: e ≡ 0, shared case; c ≡ −Za ≠ 0, s ≡ 1, u ≡ Za (u = 4 or 2); A₁ = A₀ − u/3; piece ≥ 1/30.
So the orbit case never occurs at h = 3 (it does at h = 5, 9: my runs).

## Diagonal application (re-derived)
m | Q(x³ − Z) ⇒ m/gcd(m, Q) | x³ − Z, and gcd(m, Q) | gcd(m, rQ²) = D, so x³ ≡ Z (mod m/D). m | rQ²(x² − 1) ⇒
m/D | x² − 1 (coprime cofactor). x unit: x ≡ x³·(x²)⁻¹ ≡ Z (mod m/D). h := m/gcd(m, x − Z) | D. x − Z = aN with N = m/h;
h ≥ 2 ⇒ 1 ≤ a ≤ h − 1 (a = 0 or a = h give x = 1 or m − 1, h = 1), gcd(a, h) = 1 by the definition of h. Correct.
Unit diagonal of C12.54 (divisor-ranks §1, §3): r = reduced denominator of Q²(1 − R)X/m, so m | rQ²(1 − R)X;
times x² (Rx² ≡ 1): m | rQ²(x² − 1)X, X unit: m | rQ²(x² − 1). QX = mA + τ with τ = ±Q gives Q(X − Z) ≡ 0.
