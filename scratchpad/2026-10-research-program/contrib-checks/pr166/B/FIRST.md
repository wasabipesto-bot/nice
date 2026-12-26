# PR 166, referee B: first attempt before reading NOTES §1–§3 (written 2026-12-26 from 05:48 UTC)

Read so far: the statement ("Result and scope", "Tests fixed in #165") and W3/C4-Q.md §1. Nothing of §1–§3.

## Statement in my words

b ≥ 2, s ≥ 8 integers, B = b^s, F = (3/2)^max(0, ω(b)−2), real S ∈ [1, 32], A = 32/S, B ≥ S^12·b^(19/3).
For all finite X ⊂ [B, bB) ∩ Z, Y ⊂ [0, B) ∩ Z with |Y| = n ≥ 2, |X| = m, if for every y ∈ Y the map
x ↦ ⌊(xB + y)³/(bB²)⌋ mod B is constant on X, then m·n ≤ 1000·A·F·b^(1/3)·B.
This is W(x, y) of C4-Q §1 at e = L − 2s = 1 (b^L = bB², x ∈ [U/b, U) with U = bB): the same object.
Refuted by one rectangle with mn above the bound. Trivial bound m ≤ (b − 1)B, n ≤ B: the claim is empty unless
(b − 1)n > 1000·A·F·b^(1/3); at S = 1, n = 2: b up to about (16000·F)^(3/2) ≈ 2·10⁶ (ω ≤ 2). So for data the
THEOREM is not testable; only its lemmas, with their constants, at small b and s.

## Setting up

f_y(x) = (xB + y)³/(bB²) = x³B/b + 3x²y/b + 3xy²/(bB) + y³/(bB²). Column constancy: f_y(x) ∈ [c_y, c_y + 1) mod B on X.
Difference with a base column y₀, divided by B, mod 1:
φ_y(x) = u_y·x²/(bB) + β_y·x + γ_y, u_y = 3(y − y₀), β_y = 3(y² − y₀²)/(bB²), lies in an open interval of length 2/B
(centre fixed): "within 1/B of a fixed phase". The x³B/b term cancels in the difference.

## (i) One combination with gcd exactly G

G = gcd(bB, u_y : y ∈ Y), q = bB/G. Every prime of q divides b (bB = b^(s+1)). For p | q, v_p(G) < v_p(bB), so
some y_p has v_p(u_{y_p}) = v_p(G) exactly (the min over y of v_p(u_y) is v_p(G) because it is below the cap).
Weights c_p = b/p^(v_p(b)): coprime to p, and divisible by p'^(v_p'(b)) ≥ p' for every other p' | b.
a = Σ_{p | q} c_p·u_{y_p}: every term is divisible by G; at p | q the p-term has valuation exactly v_p(G), every other
term valuation ≥ v_p(G) + v_p(b) > v_p(G); so v_p(a) = v_p(G). At p | b, p ∤ q, v_p(G) = v_p(bB) and G | a.
Hence gcd(bB, a) = G exactly, at most ω(q) ≤ ω(b) terms, Σ c_p ≤ ω(b)·b/2 (≤ b² for all b; the CORRECT tolerance is
Σ c_p/B, which is ≤ b/B·ω(b)/2 — b²/B is a safe overestimate). The factor 3 in u_y needs no special care:
it is inside every u_y and so inside G (when 3 ∤ b it never touches q; when 3 | b it is a valuation like any other).
q = 1 (empty sum, a = 0) is consistent: gcd(bB, 0) = bB.
Points to check in the text: that it uses the valuation in u_y, not in y − y₀ (if it reduces to y − y₀ the 3 matters
at p = 3 | b); that the same y may serve two primes (harmless); that the combined phase has quadratic coefficient
a/(bB) with reduced denominator exactly q.
Prefix count by exponential sums: Σ c_p φ_{y_p} = (a/(bB))x² + β'x + γ' mod 1 lies within δ = Σc_p/B of a fixed c for
x ∈ X. Count of x in an interval of length N = (b−1)B: ≤ N(2δ + ε) + (Fejér/Erdős–Turán with H ≈ 1/δ):
≲ N·δ + Σ_{h ≤ H} (1/h)|Σ_x e(h(αx² + β'x))|. With α = a/(bB) of reduced denominator q, complete by additive
characters: |Σ_{x ∈ I} e(h(αx² + β'x))| ≤ max_k |Gauss sum mod q/(h,q)|·(N/q' + log q'), Gauss sum ≤ √(2q'),
q' = q/(h, q); valid for ARBITRARY real β' (the completion only uses periodicity of e(hαx²) in x mod q', and the
linear part goes to a geometric sum, bounded uniformly). Expected: m ≲ C₁·b·(Σc_p) + C₂·N·√(gcd-weighted)/√q
≈ C₁b³ + C₂ bB/√q (up to a log or a divisor-type sum unless smoothing removes it). Then columns: every u_y ≡ 0
mod G gives y ≡ y₀ mod M, M = G/gcd(3, G), so n ≤ ⌈B/M⌉ ≤ 3q/b + 1 roughly. The product (3q/b)(bB/√q) = 3B√q is NOT
bounded: so (1) alone does not give mn ≲ B; another bound is needed when q is large (I expect: when q is large,
use the trivial n ≤ B/M against m ≤ b³-ish; the cutoff in q where bB/√q meets b³ is q ≈ B²/b⁴, where n ≤ 3B²/b⁵ — too
big). So the assembly must use something else for large q: I would expect a count from the y side (the same
argument with roles swapped is not available since the window is not symmetric), or a second phase in x
(the first column alone: x³B/b + 3x²y/b mod B, i.e. a cubic phase with denominator b). This is where I expect
the proof to be weakest.

## (ii) Exactly two columns

y₀ < y₁, δ = y₁ − y₀, u = 3δ, G = gcd(bB, 3δ), q = bB/G; β = 3δ(y₀ + y₁)/(bB²) is NOT arbitrary: it is
u·(y₀ + y₁)/(bB²). Phase k(x)/q + βx, k(x) = (u/G)x² mod q. If x ≡ x' mod q then ‖βq·t‖ < 2/B with x − x' = qt:
a Bohr-set condition along each residue class; with βq = 3δ(y₀+y₁)/(G·B) the count of t in range bB/q is
≲ bB/q·(2/B)/... + (denominator effects). If q is small (δ with many factors of b) the quadratic part says almost
nothing and the bound comes from the linear part alone; the residue count needs the number of x mod q with
(u/G)x² ≡ k mod q, ≤ 2^(ω(q)+1)·(√ at ramified prime powers) — NOT bounded by a constant at prime powers of 2 or
non-unit k (x² ≡ 0 mod p^k has p^(⌊k/2⌋) roots). So the two-column bound must also use each single column's own
cubic condition (x³ mod b, with B/b grid) — the "cube congruences" of the assignment. I expect m ≤ C·F·b^(1/3)·B/2 to
need: the column-y₀ condition fixes ⌊x³B/b + 3x²y₀/b + …⌋ mod B, i.e. a cubic congruence in x modulo b (and finer),
whose fibres at non-unit targets are of size up to p^(2k/3) at p^k: the factor b^(1/3) in the theorem is consistent
with x³ ≡ c mod b having up to ≈ b^(2/3) roots out of b (fibre b^(2/3)/b = b^(−1/3)... ). I do not have this proved.

## Tests I plan (own programs, M4)

T1 selector: random and exhaustive u-sets at b ∈ {2,3,4,6,10,12,30,210}, small s: gcd(bB, Σ c_p u_{y_p}) == G.
T2 (1) at enumerated rectangles: maximal X for given Y at small b, s; compare m with the stated bound in q.
T3 two-column lemma: for all pairs (y₀, y₁) at b = 2, s ≤ 12; b = 3, s = 8; b = 6, 10, 12, 30 at s = 2, 3.
T4 counting lemma: brute force of #{x mod p^k: x³ ≡ c} and simultaneous congruences at small moduli.
Mutants: each tested constant lowered (e.g. ÷2 or a term dropped) to see that the test can fail.
