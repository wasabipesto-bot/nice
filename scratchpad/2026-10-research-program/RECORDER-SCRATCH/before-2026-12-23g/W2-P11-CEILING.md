# P11: the ceiling of the reset skeleton

*Refereed once on 2026-12-23 (`W2/REFEREE-P11.md`, scripts `W2/p11-ref/`); repairs R1 to R6 applied 2026-12-23 16:17 UTC (`date -u`). Not checked by the referee: the finite-size value G/used = 0.927 of §2 item 5; whether real members with σ₀ + σ₂ > 2 exist (Proposition 2 is about the hull–density model); anything at k ≥ 25 (true-digit checks stop at k = 23). The referee's remark: the computation cannot test 9/10 at the reachable k, where the stated bound is 1.2 to 1.8·b; the 9/10 ceiling rests on the written proof alone.*

*Written 2026-12-23 from 16:01 UTC (`date -u`), by an agent of this program, alone. Nothing
here is checked by anyone else. Computation: ivory only, light (each run under five seconds of CPU, load below 1);
the M4 was not used. Files: `W2/p11/` (list at the end).*

Labels: **[P]** proved here, complete proof below; **[V]** verified by computation (script, command, output);
**[R]** read in the record (place given); **[S]** a source's claim, unchecked; **[J]** my judgement.

## 1. The statement worked on

The problem, quoted from `PUBLIC/OPEN.md` (P11): "The ceiling 0.90 of the two-breakpoint reset skeleton as a theorem
(the weak step of `AGENDA/LINE-A-STEP1.md` §2.3), or a cap below 1 for every reset geometry whose lanes have length
≤ p^(1/2−ε). Known for macroscopic lanes: W.3."

The weak step, quoted from `AGENDA/LINE-A-STEP1.md` §2.3 [R]: "Otherwise one third has density δ ≤ ½ … the union is
≤ (1 + D₄)/2 ≤ 0.90 … (Two thirds of density ½ interlocking by parity would need (λ₀, λ₂) = (±2, ±2) … I did not find
another way round; this is the weak step.)" What a theorem would need is listed in `C6B/PROOF-PART2.md` §10 item 2
[R]: (i) the digit lemmas for every member, (ii) the classification B1, (iii) the dense case for every q, (iv) a local
density statement for the sparse third, (v) the union bound, including the interlocking case.

Definitions (from `C6A/PROOF.md` §0 and `C6B/PROOF-PART1.md` §1, quoted in substance): k odd, b = 2ᵏ, p = b − 1,
L = ⌊(b + 3)/5⌋; I_b = {n : ℓ(n²) + ℓ(n³) = b}, ℓ = number of base-b digits; **D(n)** = number of distinct values among
the base-b digits of n² and n³. The *three-lane family* of C6B Part 1 §1: 𝒥₆(k) = {j ∈ [3, k) : 5 | p − 6·2^(k−j)};
m = 5·2ʲ, F = (p − 6·2^(k−j))/5, s = ⌊F/m⌋, E = sm, V = F − E (odd, 1 ≤ V ≤ m − 1); e₀ = least integer ≥ s + 3V with
e₀ ≡ 2 (mod 3); v₀ = (p + e₀)/3, v₂ = v₀ − V, e₂ = e₀ − 3V; w₁ = p − v₀ − v₂; block slopes
**λ = (λ₀, λ₁, λ₂) = (ℓ₀, −2 − 2ℓ₀, ℓ₀ + 2)** for an arbitrary integer ℓ₀; free phases a, c ∈ [0, p); d ≡ V²·3⁻¹ − 2s − 1 −
a − c (mod p); n is the integer of Part 1 §1 built from these (head c\*·p²·b^(L−3), tail Σ(H_ι + pT_ι)b^(E−ιm)).
Conditions (C) of Part 1: (C0) j ≥ 3, s ≥ 2; (C1) o = L − 3 − E ≥ 0; (C2) 2s + 12m + 8 ≤ p; (C3) s + 1 + 2c\* < b/2.
This family (repair R1) is the set of members of `AGENDA/br.py setup(k, j, gam=6, q=3, j0=1, ell0, t=0, e0_add=0,
opp=False)` with any phases a, c: odd k, j ∈ 𝒥₆(k), q = 3, γ = 6, j₀ = 1, no dropped blocks (t = 0), e₀ the least
integer ≥ s + 3V in the class 2 mod 3 (no `e0_add`, no opposite-sign steps), any integer ℓ₀. It is a slice of the
two-breakpoint family (`LINE-A-STEP1.md` §2.1). Not in it: even k; γ ≠ 6 (e.g. the γ = 12 S-members (−3, 2, 1),
(−1, −2, 3) of LINE-A-STEP1 §3.1, C6A's γ = 9); q ≠ 3 (C6A's q = 12); j₀ = 2; t ≥ 1; larger e₀ and opposite-sign
steps (the O-member, §3.4). It contains the A1 member (ℓ₀ = −1, C6B.2) and the A2 member (ℓ₀ = 1, C6B.1) (repair R4).

What I set out to prove, and what I proved, is the ceiling on this slice (where (i) is supplied by Part 1); for the
rest of the two-breakpoint family I give the exact place where the method stops.

## 2. Results

1. **[P] Theorem 1 (ceiling 9/10 on the three-lane family).** Let k ≥ 21 be odd, j ∈ 𝒥₆(k), ℓ₀ ∈ ℤ, a, c ∈ [0, p), and n
   the member with these parameters. Assume (C) and

   (H\*)  2m² + 8m + (2|ℓ₀ + 1| + 1)·s + 3 ≤ p/5.

   Then n ∈ I_b and

   **D(n) ≤ 9b/10 + 30b/m + (145 + 72|ℓ₀ + 1| + 1.5|ℓ₀| + 1.5|ℓ₀ + 2|)·s + 3m² + 17.5m + 9**
   **≤ 9b/10 + (59 + 14.4|ℓ₀ + 1| + 0.3|ℓ₀| + 0.3|ℓ₀ + 2|)·b/m + 3m² + 17.5m + 9.**
   (Repair R2: the first version stated + 18m + 13, which this implies; its Step 5 had added 13.5m + 5m as 18m.)

2. **[P] Corollary 1.** (a) For every sequence of members with (C), m → ∞, m²/b → 0 and ℓ₀/m → 0 (any phases),
   limsup D(n)/b ≤ 9/10. (b) The A2 member of C6B.1 (canonical j, ℓ₀ = 1, phases ⌊56p/180⌋, ⌊68p/180⌋) satisfies, for
   every odd k ≥ 21, D ≤ 9b/10 + 556·b^(2/3) + 47·b^(1/3) + 9 (after R2; first version 48·b^(1/3) + 13); with C6B.1
   (D ≥ 9b/10 − 311·b^(2/3), [R], written and checked twice, not mine) this gives **|D(n_k) − 9b/10| ≤ 556·b^(2/3) + O(b^(1/3))**: Theorem A2 is sharp, and 9/10 is
   the exact asymptotic ceiling of the three-lane family in the range of (a). (Repair R5) Labels for (b): [P] for
   k ≥ 27; at k = 21, 23, 25 the upper bound is [P] from conditions (C0)–(C3) of the canonical member that are
   **computed**, not proved (exact evaluation, Part 1 Lemma 1(viii) and §7), so [P + V]; the two-sided form also uses
   C6B.1's lower bound, which is computed, not analytic, at 21 ≤ k ≤ 29 (Part 2, Lemma 9.1), so it is [P + V] for
   21 ≤ k ≤ 29 and [P] (with C6B.1 as read) for k ≥ 31. The asymptotic statements are unaffected.
3. **[P] Where the method stops (Proposition 2, §4).** The proof uses only hulls, counts and a local density bound per
   family. That bookkeeping gives 9/10 exactly when two cube thirds are *hull-tight* (lane steps ≤ s(1 + o(1))) and the
   third has every lane step ≥ 2s. In the hull–density model (repair R6: for q ≠ 3 the model's parameters come from the
   record's lane calculus, derived and checked by computation, not proved) for the q-odd members of the larger
   two-breakpoint family whose outer steps are
   σ₀s, σ₂s of the same sign (σ₀, σ₂ ≥ 1), the bound obtained the same way is 0.2 + 0.2σ₁ + 0.6/σ₁ with σ₁ = σ₀ + σ₂,
   which exceeds 0.9 as soon as σ₁ > 2; at σ₀ = σ₂ = 3/2 an explicit configuration with the same hulls, counts and
   local densities covers the whole circle, so no argument that uses only these data gives any cap below 1 there.
4. **Not proved:** the ceiling for the rest of the two-breakpoint family (other q, γ, j₀, larger or opposite-sign
   e₀, e₂; members with m bounded, m ≥ εb^(1/2) or |ℓ₀| ≥ εm); the designer's parity interlock for q ≡ 2 (mod 4);
   the dense case q ≡ 0 (mod 4) beyond the `lanepack.c` values for q ≤ 32 [R]; and any cap below 1 for general reset
   geometries with short lanes (§5, [J]).
5. **No geometry beating 0.90 was found; none was searched for beyond the checks in §6.** A finite-size remark [V]:
   at k = 21 the S-member has G/used = 0.927 > 0.90 (`hullcheck_out.txt`); this is not a geometry above 0.90: the
   used positions are 0.739·b there and the four hull-tight families leave a free arc larger than p/5; the theorem's
   bound is on D/b, and G/b = 0.685.

## 3. Proof of Theorem 1

Everything cited from Part 1 is **[R]** (`C6B/PROOF-PART1.md`, status table: proved, checked twice, "Lemmas 1–5 hold
for every integer ℓ₀"); everything else is proved here. π denotes reduction ℤ → ℤ/p; an *arc* is π of an interval of
consecutive integers; |·| is the number of elements. Digits lie in [0, p] (b values); I identify [0, p − 1] with ℤ/p
and count the value p separately.

**Facts used from Part 1.** Lemma 1(ii) 5F = p − 30b/m; (iii) 1 ≤ V ≤ m − 1; (iv) s + 3V ≤ e₀ ≤ s + 3V + 2,
s ≤ e₂ ≤ s + 2, e₀ + e₂ ≤ 2s + 3m + 1, 3w₁ = p − e₀ − e₂. Lemma 2: n ∈ I_b (k ≥ 21, (C1)). The used positions
(interface): cube position y = 3E − (αs + i)m − 1 − r of third α, block i, row r is used iff r ∉ X_α with |X₀| ≤ 27,
|X₁| ≤ 18, |X₂| = 9; square position 2E − (hs + i)m − 1 − r is used iff r ∉ Y_h (|Y₀| ≤ 12, |Y₁| = 6) and, in half 1,
X ≠ 0. Lemma 5(a): at a used cube position of third α, digit = Y + [Y ≥ θ_α(r)] with Y = (x_α(r) + λ_α i) mod p.
Lemma 6(i): Y = π(Ŷ_α(i, r)), Ŷ_α(i, r) = ℓ_α(r) + λ_α i with, for r = 3t + ρ (ρ ∈ {0, 1, 2}),
ℓ₀(r) = a + ρv₀ + te₀ + C(r, 2), ℓ₂(r) = c + ρv₂ + te₂ + C(r, 2), ℓ₁(r) = d + ρw₁ − t(e₀ + e₂) − 2C(r, 2).
Lemma 6(ii): ℓ₀(r + 3) − ℓ₀(r) = e₀ + 3r + 3, ℓ₂(r + 3) − ℓ₂(r) = e₂ + 3r + 3, ℓ₁(r) − ℓ₁(r + 3) = e₀ + e₂ + 6r + 6 ≥ 2s.
Lemma 5(b) with 6(vi): at a used square position of half 0, digit = X + [X = p − 1], X = (y_{0,i} + r) mod p; of half 1,
digit = X + 1, X = (y_{1,i} − r) mod p; for i = ℓ + 3u (ℓ ∈ {0, 1, 2}), y_{0,i} ≡ y_{0,ℓ}⁰ + um and
y_{1,i} ≡ y_{1,ℓ}⁰ − um (mod p), where y_{0,ℓ}⁰ = 2h + ℓ·st and y_{1,ℓ}⁰ = y_{1,0} − ℓ·st.

A *lane* (α, ρ) of cube third α is the set of pairs (r, i), r ≡ ρ (mod 3), 0 ≤ r < m, 0 ≤ i < s (all rows, a superset
of the used ones). N_ρ = ⌈(m − ρ)/3⌉ − 1 ≤ (m − 1)/3 is its number of row steps.

**Lemma A (columns with spacing 2s).** Let s ≥ 1, λ ∈ ℤ, and integers x₁ > x₂ > … > x_T with x_t − x_(t+1) ≥ 2s. For every
interval J of ℓ consecutive integers, #{(t, i) : 0 ≤ i < s, x_t + λi ∈ J} ≤ ℓ/2 + (|λ|/2 + 1)s.

*Proof.* If x_t + λi ∈ J for some i ∈ [0, s), then x_t lies in J − λ·[0, s − 1] ⊆ J\*, an interval of ℓ + |λ|(s − 1)
integers. Points of J\* pairwise at distance ≥ 2s number at most ⌊(ℓ + |λ|(s − 1) − 1)/(2s)⌋ + 1 ≤ (ℓ + |λ|s)/(2s) + 1,
and each t contributes at most s pairs. ∎

**Lemma B (the same on the circle).** If moreover all x_t + λi (1 ≤ t ≤ T, 0 ≤ i < s) lie in an integer interval X̂
with |X̂| < p, then for every arc A′ of ℤ/p with |A′| ≤ p,
#{(t, i) : π(x_t + λi) ∈ A′} ≤ |A′ ∩ π(X̂)|/2 + (|λ| + 2)s.

*Proof.* π is injective on X̂. A′ = π(Â) for an interval Â of |A′| ≤ p integers, and π⁻¹(A′) = ⋃_k (Â + kp), disjoint
intervals of period p; an interval of fewer than p integers meets at most two of them. So π⁻¹(A′) ∩ X̂ = J₁ ∪ J₂
(intervals, possibly empty) with |J₁| + |J₂| = |A′ ∩ π(X̂)|. Apply Lemma A to J₁ and J₂. ∎

**Step 1 (positions that are not used).** By Lemma 2 the digit positions of n² and n³ number b. Used positions number at
least s(3m − 27 − 18 − 9) + s(2m − 12 − 6) − s = 5E − 73s. So the set of other positions has U ≤ b − 5E + 73s elements;
5E = 5F − 5V = p − 30b/m − 5V, so b − 5E = 1 + 30b/m + 5V and **U ≤ 30b/m + 5m − 4 + 73s** (using V ≤ m − 1).

**Step 2 (the hull H of thirds 0, 2 and the square).** For α ∈ {0, 2} and lane ρ let lo, hi be the least and largest
Ŷ_α(i, r) over the lane. Since ℓ_α increases along the lane (Lemma 6(ii)), hi − lo = Rise_{α,ρ} + |λ_α|(s − 1) with
Rise_{α,ρ} = ℓ_α(r_last) − ℓ_α(ρ). Let H_{α,ρ} = π([lo, hi + 1]). *Every digit ≤ p − 1 of the lane at a used position lies
in H_{α,ρ}:* it is Y or Y + 1 with Y = π(Ŷ), and if it is Y + 1 ≤ p − 1 then it is π(Ŷ + 1).
Bounds: Rise_{0,ρ} = N(e₀ + 3ρ + 3) + 9N(N − 1)/2 with N = N_ρ ≤ (m − 1)/3. Here Ne₀ ≤ ((m − 1)/3)(s + 3V + 2) ≤ E/3 +
(m − 1)² + m ≤ E/3 + m², N(3ρ + 3) ≤ (m − 1 − ρ)(ρ + 1) ≤ 3m (ρ ≤ 2), and 9N(N − 1)/2 ≤ (m − 1)²/2; so Rise_{0,ρ} ≤ E/3 +
1.5m² + 3m. Likewise Ne₂ ≤ ((m − 1)/3)(s + 2) ≤ E/3 + m gives Rise_{2,ρ} ≤ E/3 + 0.5m² + 4m. Each arc has at most
Rise + |λ_α|s + 2 elements.
Square: for half 0 and ℓ ∈ {0, 1, 2}, the used positions with i ≡ ℓ (mod 3) have X ≡ y_{0,ℓ}⁰ + (um + r) with
0 ≤ um + r ≤ n_ℓm − 1, n_ℓ = ⌈(s − ℓ)/3⌉; a digit ≤ p − 1 equals X, so it lies in the arc π([y_{0,ℓ}⁰, y_{0,ℓ}⁰ + n_ℓm − 1]).
For half 1, X ≡ y_{1,ℓ}⁰ − (um + r) and a digit ≤ p − 1 equals π(X + 1), in the arc
π([y_{1,ℓ}⁰ + 2 − n_ℓm, y_{1,ℓ}⁰ + 1]). Each of these six arcs has n_ℓm ≤ (s + 2)m/3 = E/3 + 2m/3 elements (R2).
Let H be the union of the 12 arcs. Then every digit ≤ p − 1 at a used position of thirds 0, 2 and of the square lies in
H, H^c = ℤ/p ∖ H has at most 12 components (arcs), and

  |H| ≤ 3(E/3 + 1.5m² + 3m + |λ₀|s + 2) + 3(E/3 + 0.5m² + 4m + |λ₂|s + 2) + 6(E/3 + 2m/3)
     = **4E + 6m² + 25m + 3(|λ₀| + |λ₂|)s + 12**.

**Step 3 (the middle lanes are disjoint).** For lane ρ of third 1 let X̂_ρ = [lo, hi] be the least interval containing all
Ŷ₁(i, r) of the lane. ℓ₁ decreases along the lane by steps ≥ 2s; with A_ρ := ℓ₁(ρ) = d + ρw₁ − 2C(ρ, 2) and
Drop_ρ := ℓ₁(ρ) − ℓ₁(r_last), X̂_ρ = [A_ρ − α_ρ, A_ρ + β] with α_ρ = Drop_ρ + max(0, −λ₁)(s − 1) and β = max(0, λ₁)(s − 1),
so α_ρ + β = Drop_ρ + |λ₁|(s − 1). Drop_ρ = N(e₀ + e₂ + 6ρ + 6) + 9N(N − 1) with N ≤ (m − 1)/3; N(e₀ + e₂) ≤
((m − 1)/3)(2s + 3m + 1) ≤ 2E/3 + m², N(6ρ + 6) ≤ 6m, 9N(N − 1) ≤ m²; so **Drop_ρ ≤ 2E/3 + 2m² + 6m**.
The anchors A₀ = d, A₁ = d + w₁, A₂ = d + 2w₁ − 2 have cyclic gaps w₁, w₁ − 2 and p − 2w₁ + 2 ≥ w₁ + 2 (as 3w₁ ≤ p), all
≥ g := w₁ − 2. If α_ρ + β < g for every ρ, then going round from A₀ each interval ends (at A + β) before the next begins
(at A′ − α′ ≥ A + g − α′), the last one ends before A₀ + p − α₀, so **π(X̂₀), π(X̂₁), π(X̂₂) are pairwise disjoint** and
each |X̂_ρ| < p. The condition holds under (H\*): w₁ ≥ (p − 2s − 3m − 1)/3 and E < p/5 give
w₁ − 2 − (2E/3 + 2m² + 6m + |λ₁|s) > p/5 − 2m² − 7m − (|λ₁| + 2/3)s − 7/3 ≥ 0 (with |λ₁| = 2|ℓ₀ + 1|).

**Step 4 (the middle third outside H).** Let T₁′ be the set of digits ≤ p − 1 at used positions of third 1 that are not
in H. Each δ ∈ T₁′ lies in a component A of H^c and comes from a pair (r, i) of some lane ρ with δ ∈ {Y, Y + 1},
Y = π(Ŷ₁(i, r)); so π(Ŷ₁(i, r)) ∈ A′ := A ∪ (A − 1), an arc with |A′| ≤ |A| + 1. Choosing one such pair per digit is
injective. Lemma B (lane ρ: x_t = ℓ₁(ρ + 3t) decreasing with gaps ≥ 2s, λ = λ₁, X̂ = X̂_ρ) gives

  |T₁′| ≤ Σ_A Σ_ρ (|A′ ∩ π(X̂_ρ)|/2 + (|λ₁| + 2)s) ≤ Σ_A |A′|/2 + 36(|λ₁| + 2)s ≤ **(p − |H|)/2 + 6 + 36(|λ₁| + 2)s**,

using the disjointness of Step 3 (Σ_ρ |A′ ∩ π(X̂_ρ)| ≤ |A′|) and at most 12 components A.

**Step 5 (assembly).** The digits of n² and n³ are: those at the U other positions; possibly the value p; and digits ≤ p − 1
at used positions, which lie in H ∪ T₁′. Hence

  D(n) ≤ U + 1 + |H| + |T₁′| ≤ (p + |H|)/2 + U + 7 + 36(|λ₁| + 2)s.

With Step 2, (p + |H|)/2 ≤ p/2 + 2E + 3m² + 12.5m + 1.5(|λ₀| + |λ₂|)s + 6 and 2E < 2p/5, so (p + |H|)/2 < 9b/10 + 3m² +
12.5m + 1.5(|λ₀| + |λ₂|)s + 6. Adding Step 1 (U ≤ 30b/m + 5m − 4 + 73s) and the 7 + 36(|λ₁| + 2)s = 7 + (72|ℓ₀ + 1| + 72)s
above, with |λ₁| = 2|ℓ₀ + 1|, |λ₀| = |ℓ₀|, |λ₂| = |ℓ₀ + 2|: the s-coefficient is 73 + 72 + 72|ℓ₀ + 1| + 1.5|ℓ₀| + 1.5|ℓ₀ + 2|,
the m-terms 3m² + 12.5m + 5m, the constants 6 − 4 + 7 = 9:

  D(n) ≤ 9b/10 + 30b/m + (145 + 72|ℓ₀ + 1| + 1.5|ℓ₀| + 1.5|ℓ₀ + 2|)s + 3m² + 17.5m + 9,

and s ≤ F/m < b/(5m) gives the second form. ∎

*Where the argument uses the structure.* Only two facts carry it: the middle third's columns move by ≥ 2s per lane step
(Lemma 6(ii), because e₀, e₂ ≥ s), so in any arc it takes at most half the integers up to O(s) per lane; and the other
four families are hull-tight: their lane extents exceed their counts by O(m² + |λ|s) only, because e₀, e₂ ≤ s + 3m.
No density statement about the other four families is needed (the "dense families tile" clause of §2.3 is replaced by
hulls), so the interlocking question of §2.3 does not arise on this slice: T₁ may fill holes inside H, but H is
counted in full.

**Proof of Corollary 1.** (a) With s < b/(5m), the error is O((1 + |ℓ₀|)b/m + m²) = o(b), and (H\*) holds eventually:
2m² + 8m + (2|ℓ₀ + 1| + 1)s + 3 = o(b). Lemma 2 needs only (C1). (b) The canonical member has B₃/6 ≤ m < 8B₃/3,
s ≤ (6/5)B₃², B₃ = b^(1/3), and satisfies (C) for every odd k ≥ 21 (Part 1 Lemma 1(viii) [R]: proved for k ≥ 27,
computed by exact evaluation at k = 21, 23, 25; see R5 in §2). (H\*) with ℓ₀ = 1:
2m² + 8m + 5s + 3 < (128/9 + 6)B₃² + 22B₃ + 3 ≤ (B₃³ − 1)/5 for B₃ ≥ 128, since then B₃³/5 ≥ 25.6B₃² and (25.6 − 20.23)B₃² ≥ 687B₃ > 22B₃ + 3.2. Then
b/m ≤ 6B₃², 3m² < (64/3)B₃², 17.5m < (140/3)B₃ < 47B₃, and the coefficient is 59 + 28.8 + 0.3 + 0.9 = 89, so
D ≤ 9b/10 + (534 + 21.4)B₃² + 47B₃ + 9 ≤ 9b/10 + 556B₃² + 47B₃ + 9. (The 556 is unchanged by R2; 48 → 47 and 13 → 9.) ∎

## 4. Where the method stops in the larger family (Proposition 2)

Proposition 2 is a statement about the hull–density model and is proved there. Its link to members (repair R6): take a
q-odd member of the two-breakpoint family whose outer thirds have lane steps σ₀s and σ₂s of the same sign and
whose middle third has steps σ₁s, σ₁ = σ₀ + σ₂. For q = 3 this is Lemma 6(ii) of Part 1 (proved); for q ≠ 3 it rests on
the record's lane calculus (middle step −(e₀ + e₂) up to O(qm), `LINE-A-STEP1.md` §1, §2.2 B2), which the record labels
*derived; calc_check.py: 126 cases*, i.e. derived and checked by computation, **not proved**; and whether real members
with σ₀ + σ₂ > 2 exist with these data is not checked. Normalise p = 1, E = 1/5. A *hull–density
bound* is any bound valid for all five sets with given hulls, counts and local density bounds: here the square has
hull 2/5 at density 1; third a has count ≤ (1/5)min(1, σ_a), hull ≤ σ_a/5 and density ≤ min(1, 1/σ_a) on every long
arc.

**[P] Proposition 2.** Let σ₀, σ₂ ≥ 1. (a) Choosing the middle third as the sparse family and the others as hull gives
union ≤ h + (1 − h)/σ₁ with h = 2/5 + (σ₀ + σ₂)/5, i.e. 0.2 + 0.2σ₁ + 0.6/σ₁ (while h ≤ 1). This is ≤ 0.9 iff
1.5 ≤ σ₁ ≤ 2, so for σ₁ > 2 it exceeds 0.9. (Choosing an outer third, say third 0, as the sparse family gives
h′ + (1 − h′)/σ₀ with h′ = 2/5 + (σ₁ + σ₂)/5 ≥ h; the count bound 2/5 + Σ min(σ_a, 1)/5 is 1. I did not prove that no
other combination of these data does better in general; (b) settles one point.) (b) At σ₀ = σ₂ = 3/2, σ₁ = 3 there are sets with exactly these data whose union is
the whole circle: take **adjacent** arcs A₀, A₂ of length 3/10 each (repair R3: A₀ ∪ A₂ is one arc of length 3/5,
otherwise T₁'s hull exceeds 3/5 and S is not one arc) and S = the complementary arc of length 2/5; counting residues
from the start of A₀ ∪ A₂, T₀ = points of A₀ not ≡ 2 (mod 3), T₂ likewise in A₂, T₁ = points of A₀ ∪ A₂ that are
≡ 2 (mod 3). The
counts are 1/5 each, the hulls 3/10, 3/10, 3/5, the local densities 2/3, 2/3, 1/3. Hence no hull–density argument
proves any cap below 1 for these parameters.

*Proof.* (a) is the computation h + (1 − h)/σ₁ with σ₁ = σ₀ + σ₂; its derivative in σ₁ is 0.2 − 0.6/σ₁², positive for
σ₁ > √3, and it equals 0.9 at σ₁ = 2 and at σ₁ = 1.5. (b) With A₀ ∪ A₂ one arc of 3P/5 integers (P the circle size,
divisible by 30): T₀, T₂, T₁ partition A₀ ∪ A₂ and S is its complement, so the union is the circle; |T₀| = |T₂| =
(2/3)(3P/10) = P/5 and |T₁| = (1/3)(3P/5) = P/5; T₀ ⊂ A₀, T₂ ⊂ A₂ (hulls 3/10), T₁ ⊂ A₀ ∪ A₂ (hull 3/5, one arc), S an arc
of 2/5; in any arc I, a fixed residue class mod 3 counted from one origin has at most |I|/3 + 1 points, so the local
densities are ≤ 2/3, 2/3, 1/3 up to O(1). (The referee verified this at P = 3000, `p11-ref/prop2b_out.txt`.) ∎

So the ceiling for members with σ₀ + σ₂ > 2 (outer steps larger than s by a fixed fraction, e.g. br.py's `e0_add`
of order s, or opposite-sign steps with a large middle step) needs the fine column structure: the shapes of the
columns (intervals for |λ| = 1, residue classes for |λ| ≥ 2), the drift qV per lane step between thirds 0 and 2, and
the coupling of the phases (d ≡ const − a − c). In (b) the gaps of T₀ are single points of one residue class mod 3;
real lanes with |λ₀| = 1 have gaps that are intervals of length about s/2, which a middle column (an interval of s
points, or s points spaced |λ₁| apart) cannot fill. I did not turn that into a proof. [J] I expect 9/10 to survive
in this region, but I have neither a proof nor a search.

**The other open parts of §2.3, unchanged by this work.** (iii) the dense case q ≡ 0 (mod 4): only `lanepack.c`
values for q ≤ 32 [R], in a model without parity; a proof for all q would need, e.g., the equidistribution bound
0.76 + O(1/q) for large q (periodic cube set against the p/3-periodic square) plus an exact finite computation for small
q, and a reduction from members to the model; (ii) B1's claim that the other residue classes of v₀ − v₂ are useless
[R, marked "mine" by the designer]; (iv)–(v) for q ≡ 2 (mod 4) with all λ even, where all three thirds are
parity-striped and the interlock is a real possibility. [J] Measure alone allows it (three striped spans of 2/5 each
can double-cover a free 3/5); at q = 6, j₀ = 1 the free set per period 60U is [52, 80)U ∪ [32, 40)U and its 8U arc
seemed to force losses in the rough picture I worked through. Not a proof, and not computed.

## 5. A cap below 1 for every reset geometry with short lanes

Nothing proved. [J] Proposition 2(b) shows that hull, count and density data do not suffice even inside the
two-breakpoint family, so a general cap needs an input about the fine structure of columns; W.3 [R] gets its cap
from Fourier ℓ¹ bounds of boundedly many arithmetic lanes and Gauss sums for quadratic lanes, and both inputs fail for
reset roots with s ≍ b^(2/3) corrections (unboundedly many lanes, `EXPERIMENTS.md` W.3 "Block-reset roots … are outside
the hypothesis"). I do not know a route.

## 6. Verification

- `W2/p11/hullcheck.py` [V]: for a member (k, j, ℓ₀, phases) it computes the formula digits at all used positions
  (C6B Part 1 Lemma 5 via `AGENDA/br.py`), the 12 hull arcs of Step 2, the middle extents of Step 3, |T₁′|, and checks
  Lemma 6(i) against the formula at sample (i, r). Command (ivory, nice 19, 1.5 GB cap):
  `for l in -4 … 3; for two phase pairs: python3 -I hullcheck.py 21 5 $l …` and `23 6`, `21 9` at three ℓ₀;
  output `W2/p11/hullcheck_out.txt` (22 members). Every Step-2 bound, Step-4 bound and the final inequality
  G + U + 1 ≤ (p + |H|)/2 + … holds; Lemma 6(i) mismatches 0; (H\*) holds for k = 21, j = 5 and k = 23, j = 6 and fails
  (as expected, m > s) for k = 21, j = 9, where Step 3's disjointness also fails. At these k the bound itself exceeds b
  (it is asymptotic); the script checks the inequalities, not the size.
- `W2/p11/k2_ell0_k19.txt` [V]: `AGENDA/br.py test 19 6 6 3 1 ℓ₀ 0 56 180 68 180` for ℓ₀ = 2, −3, 0 (block slopes
  (2, −6, 4), (−3, 4, −1), (0, −2, 2), not tested in Part 1 §7, which used ℓ₀ = ±1): K1 = 0 and K2 = 0 (formula digit
  = big-integer digit at all 452,288 used positions each), n ∈ I_b; exact D/b = 0.650, 0.660, 0.582.
- Not computed: exact D at k ≥ 25; any search over phases, e₀ or q.

## 7. Nearest earlier items, idea by idea

- Hull instead of density for the four other families: the union bound (v) of `C6B/PROOF-PART2.md` §10 and
  `LINE-A-STEP1.md` §2.3 (stated with "the four dense families"); the extents themselves are C6A Lemma 5.4 and
  C6B Part 1 Lemma 6(v), used there for lower bounds.
- Half density of the middle third from spacing ≥ 2s: `LINE-A-STEP1.md` §2.2 B2 (q odd: "one third has density ≤ ½")
  and Part 1 Lemma 6(ii); Lemma A is the counting form of C6A Lemma 5.1's spacing argument.
- The digit formulas for every ℓ₀ and every phase pair: C6B Part 1 Lemmas 3–5 (not mine).
- Lower bound matched: C6B.1 (Theorem A2).
- Fourier/Gauss-sum caps for macroscopic lanes: W.3 (Theorem 7); not used.

## 8. Paragraph for DEAD-ENDS.md

**Hull–density bookkeeping for the 0.90 ceiling of the two-breakpoint skeleton** (2026-12-23, P11): bounding the union
by the hulls of four families plus half the free space for a third whose columns are ≥ 2s apart proves 9/10 exactly
on the three-lane slice (Theorem 1 of `W2/P11-CEILING.md`) and wherever two thirds are hull-tight; it gives
0.2 + 0.2σ₁ + 0.6/σ₁ > 0.9 in the model of q-odd members (for q ≠ 3 via the record's derived lane calculus) with outer
steps summing to σ₁·s > 2s, and at σ = (3/2, 3/2, 3) a configuration with identical hulls, counts and local densities
(A₀, A₂ adjacent) covers everything. Whether real members with these data exist has not been checked. The rest of the family needs the
shapes of the columns, not their densities.

## Rules

Followed: worked alone; wrote only in `W2/p11/` and this file; nothing under /tmp or /dev/shm; ivory runs under
`nice -n 19 ionice -c3`, 1.5 GB cap, `timeout`, load read before each run (0.18–0.95), each run a few seconds; the M4
not used (its count was read once: 4); no model name in files; times from `date -u`; nothing pushed or sent.
No rule was broken that I know of (my runs used `timeout` 60 to 200 s, below the rule's 300). At the end `ps -o pid,ni,etimes,cmd -u $USER` on ivory shows nothing of mine running.

Files: `W2/p11/hullcheck.py`, `W2/p11/hullcheck_out.txt`, `W2/p11/k2_ell0_k19.txt`.
