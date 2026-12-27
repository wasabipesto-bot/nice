# PR 206 (`contrib/lumen/paired-heads/`), referee A: line-by-line check

Written 2026-12-27 (started 20:31 UTC, report 20:43 UTC, both by `date -u`). Files: `contrib-checks/pr206/A/` (`FIRST.md`
written before the proofs were read; `steps.py`, `run200.out`; `script_counts.py`, `script_counts.out`; `model.py`,
`model.out`). The other referee's files not read. No Lean in this contribution. `check.mjs` read, not run.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW** (as a written argument; no failing step, no counterexample). Every inequality
between explicit quantities in `TRANSFER.md` §1-§4 and `NOTES.md` §2.1-§5 was recomputed (exponents and constants by
hand, exact fractions where finite). Two slips (below) are cosmetic. The weight of the result rests on C4.36's
internal estimates, used here with new constants: what is used, and what the PR 204 referees verified, is in (b).

**Section verdicts.** TRANSFER §1 statement: matches what NOTES §4 applies (hypothesis by hypothesis, (d)). TRANSFER
§2.1-§2.4: sound (every exponent re-derived). TRANSFER §3: sound. TRANSFER §4: sound; the per-step error is
4^i·b^(−γi/2), not O(1/b), so the sum over d steps is o(1) ((e)). NOTES §2/§2.1/§2.2: sound as a re-run of C4.36 with
A-dependent constants (exponent bookkeeping re-derived; the C4.36 steps themselves cited, see (b)). NOTES §3: sound.
NOTES §4: sound (exact arithmetic of the base family and of the example). NOTES §5: sound; the clause of the true join
not covered is named in (g). NOTES §6 / script: consistent with my recomputation (h).

**Sentence the record may state.** *For every fixed 0 < θ < 4/9 there are infinitely many TZ3 bases b = p·P₂·Q (p a
sufficiently large prime, P₂ the least power of 2 ≥ p^k, Q the least power of 5 ≥ p^(2k−5), k fixed large in terms of
θ; 20 | b, e = 0, s = b/10) and a (Y0) class η mod p^s (at least p^(s−1)/(2·9^s) such classes) with low set E₀ such
that, with d = ⌊θs⌋, in every residue class mod b − 1 the proportion of multiples x of M_x with x/B ∈ [1/2, 3/4) whose
SHORTENED head list D_d(x) (cap d in each of the square and cube heads, both of full length d) is repetition-free,
nonzero and disjoint from E₀ is (1 + o(1))·(b−1−2s)_(2d)/b^(2d); consequently one set of 2d high letters, one low
list and residues 0, 0 give a rectangle of size b^Ω(s) × b^Ω(s) passing every clause of Lemma 1.1 of
`W3/C4-PROVE.md` with D_d in place of D.* Level: written, contributed; read line by line by referee A (this report);
nothing in Lean; thresholds ineffective (far beyond any computation, see (e)).
**Must NOT be stated:** (X) (even partially "up to depth d" as a statement about D), (Q), (b), an all-pass rectangle,
anything on conjecture 4, θ = 4/9, s/3 or beyond as a depth for D, a fixed or small p, a prescribed E₀, an explicit
base. Open list: item 8 gains a partial count for the shortened test only; the digits from d to s of each head (2(s−d)
letters) stay entirely open, and in the random model they cost a factor e^(−0.047b) to e^(−0.062b) (a), i.e. the full
(X) is not approached in the exponent of the success probability, only in the prefix-domain technique.

## Gaps filled, slips (in order of weight)

1. **Threshold (statement constant, not an error).** Nothing is effective. In the worked example (θ = 2/5, k = 25,
   A = 71) the C4.36 re-run uses k₀ = 72, t₀ = 72·72 + 73 = 5257, n = 72·5257 + 81 = 378,585, so the density constant
   3^(2n) = e^(8.3·10^5) replaces C4.36's 3^1600; on the PR 204 reading (p₀ ≈ exp(0.4·C)) p₀ is of order
   exp(e^(8·10^5)). TRANSFER needs b^(γ/2) > 32 (geometric sum of 16^i·b^(−γi/2)), i.e. b > 2^(10^5) at γ = 10^(−4),
   and T = 10^6. The text says "no practical search range": honest; the record must say "ineffective".
2. **Slip, NOTES §2.1 Projection.** "(8p^(−i/20) + p^(l−m₀))^(1/2) ≤ p^(−i/(400(A+1))). Here m₀ − l ≥ i/(200(A+1))":
   the stated margin gives only ≤ √(1+o(1))·p^(−i/(400(A+1))). Repair (from the text's own threshold
   d₀ ≥ 1000(A+1)(h+1)): m₀ − l ≥ i/(100(A+1)) − (h+1) ≥ 9i/(1000(A+1)), so the bound holds with room. (This also
   absorbs PR 204 referee A's gap 2, the i-threshold of C4.36's (1), and the text uses 8p^(−i/20), the TV-vs-L¹ factor
   that referee found missing.)
3. **Slip, TRANSFER §2.3.** The per-frequency cost after squaring omits the (1/(Nw))² term from the "+1" points of each
   piece. Summed over ≤ (4D+1)² frequencies it is ≪ b^((6c−2−4γ)i) (using Nw ≥ b^((1−2c+3γ)i)), below b^(−10γi) since
   6c − 2 + 6γ < 0. Harmless.
4. **Observation (wording, NOTES §1).** "x/B ∈ [1/2, 3/4)" lies in the domain U/b ≤ x < U only because e = 0 (U = B);
   NOTES §4 forces e = 0 (20 | b). With e = 1 the band would be empty. Correct as written.
5. **Observation (script).** The two TZ3 rows use (p, P₂, Q) = (3, 40, 11), (3, 80, 11): TZ3-shaped but not §4's
   family (40, 80 are not powers of 2, p = 3 is not large); NOTES §6 says so. No claim rests on them.

## Per point

**(a) Statement.** D(x) = commonTop((xB)², (xB+B−1)², s) ++ commonTop(cubes, s) (`W3/C4-PROVE.md` §1). D_d: cap d in
each; "both strings of length d" is required (it is the stability event of TRANSFER §1, second form). With e = 0,
L = 2s, n = xB + y ∈ [xB, xB+B) gives n/b^L ∈ [t, t + b^(−s)), t = x/B; n² has 2L digits ((1/2)² ≥ 1/b), n³ has 3L
((1/2)³ > 1/b, 3/4 + b^(−s) < 1), so the heads are the fractional digits of t'², t'³ and len(n²)+len(n³) = 5L = b for
every n (clause (i)). Common top of length ≥ d ⟺ the first d digits are constant on [t, t+b^(−s)] (monotone). Main
term: 2d i.i.d. uniform letters, all distinct, nonzero, outside the 2s letters of E₀: (b−1−2s)_(2d)/b^(2d) exactly
(my FIRST.md count). Distance to the full test: a depth-d survivor still needs the next ≤ s − d common digits of each
head (2(s−d) letters) distinct, nonzero, outside E₀ ∪ D_d (and the window, zero here, is then also passed). Random-model
conditional pass fraction p_s/p_d: ln/b → −0.0621, −0.0500, −0.0471 at θ = 0.2, 0.4, 4/9 (`model.out`); at b = 2640,
d = 12 it is e^(−184.8). The contributor's 0 of 17 is what the model predicts. Also from `model.out`: 4096·p₁₂ = 16.8
at b = 2640 against the 17 depth-12 survivors of the script: consistent.
**My FIRST.md worry (the two heads are functions of one t, so D_d lives on ~b^(d+O(1)) of the b^(2d) cells)** does
not break the proof: the clean indicator is written, by the sign identity (TRANSFER §4, re-derived: E_σ[G_σ φ_σ] =
4^(−i)·clean, a shared letter cannot carry both signs), as an average of PRODUCTS G(first r digit pairs)·φ(last m
pairs); estimate (5) is needed only for such products, and the coupling of digit i of t³ to the digits of t² runs
through the integer parts (first r digits), which a product test cannot exploit beyond what the Fourier bound (6)
controls. Numerical sanity (continuous t, `run200.out`, b = 200, 2·10⁷ points, random E₀): step ratios
(A_i/A_(i−1))/(p_i/p_(i−1)) = 0.9965, 1.0009, 1.0002, 1.0013, 1.0002 (± 0.0002…0.0007) for i = 2…6, A₁/p₁ = 1.17 (the
first letters are confined to [b/4, 9b/16) and [b/8, 27b/64), so depth 1 depends on where E₀ sits: this is what NOTES
§3's averaging handles). Deviations shrink with depth, as (5) says. Outside the regime; no counter-indication only.

**(b) NOTES §2, §2.1, §2.2.** *What of C4.36 is used* (all internal estimates, not its stated theorem): O§2 (initial
depths, unit slopes, weights ≤ 3^(2i)), O§3.1 (unweighted uniformity, TV ≤ p^(−i/20)), O§3.2 (1) (line + Parseval),
O§3.3 (sign/bin separation, cost 4^i·16^(2i)), O§3.4 (2) (projection identity with ε_i), O§4 (pattern family, narrow
classes, the (v, t) top-string bounds), O§5.1 (5) and O§5.2 (last-pair hitting, drift (4)), O§6 (6)-(8) and §6.2
(potential, max A_i ≤ p^(O(1))), O§7 (mass). All of these were re-derived by BOTH PR 204 referees at n = 800, R ≤ p⁷
and found sound (pr204 CHECK-A (b)-(g), CHECK-B (b)-(g)); both found R ≥ p⁶ unused and the constants depending on n.
What is NEW here and was not verified there: (i) the range p⁶ ≤ R ≤ p^A, A ≥ 7 fixed, with m₀ = ⌊i/(100(A+1))⌋,
k₀ = A+1, t₀ = (A+1)k₀ + A + 2, n = (A+1)t₀ + A + 10, h = n+1, d₀ = ⌈p^(2/5)⌉ ≥ 1000(A+1)(h+1); (ii) the tail bound
(3); (iii) the fixed-letter lemma (2). I re-derived: boxes b^(2m₀) ≤ p^(2(A+1)m₀) ≤ p^(i/50); per-box exponents
i/50 − i/4 and i/50 + i/(100(A+1)) − i/4 + O(1), both < −i/20 for large i; log factor (i log p)² with i ≤ s ≤ p^(A+1);
p^i/b^(m₀) ≥ p^(0.99i); m₀ > h from d₀; (1) with slip 2 repaired; ε_i = p^(−i/(1000(A+1))) absorbs 1024^i·p^(O_A(1))
·e^(O(p^(1/4))) since i ≥ d₀ = p^(2/5) and p^(1/(400(A+1)) − 1/(1000(A+1))) > 1024 for large p; and 2ε_(i−1) ≤ 1/b
(needed by O§6.1). Narrow-class bounds: p^v/(R b^u) ≥ p^(v−A−(A+1)u) = p^10 at (n, t₀) and p² at (t₀, k₀), so
(p^v/(Rb^u)+1)/(p^v/R−1) ≤ 3/b^u; positions before the last k₀: v ≥ A+2, p^(v−1)/R ≥ p, O(1/p) each; the three
collision cases (within top t₀; last k₀ vs below top t₀; sequential before last k₀) cover all pairs; R/p^n = O(1/p);
|H| ≤ R + R^n + R^(n+1) = p^(O_A(1)). (3): Markov on the potential, ν_j[Δ ≥ x] ≤ A_j e^(−t_j x), t_j ≥ p^(1/4),
x = p^(−1/8); for j ≤ d₀ the set is empty (Δ = O(p^(−3/5))); the delayed-sum factor exp(O_A(s(1+log p)/b)) = p^(O_A(1))
since s/b = 1/10. **Where C4.36 compared b with p⁸**: §3.1 (boxes, i ≤ p⁸), §4 ((v,t) bounds with b ≤ p⁸), §7 (≤ p⁸
steps): each replaced above by p^(A+1); I found no other use. The new range is consistent with the PR 204 finding (the
lower bound R ≥ p⁶ unused; here R ≥ p^(3k−5) anyway). Avoidance set of fixed size M in O§5.1 (5): O§5.1 already allows
"a further fixed set of at most n letters"; M ≤ n or the same O(M/p) union bound. *§2.2 (2) re-derived*: through d₀,
M_i = ν_i1 − ν_i[U ⊄ S] = 1 + O(d₀²/p) − O(M d₀/p); for i > d₀, M_i − M_(i−1) = −(2a/(bλ_j))M_j + O_(A,M)(p^(−1/8)/b)
from (5) summed over a values × 2 slots (double hits O(1/(bp))), exceptional roots (3), projections 2ε; replacing
(M_j, λ_j) by (M_(i−1), λ_(i−1)) costs O(h/b²); λ_i^a = λ_(i−1)^a(1 − 2a/(bλ_(i−1))) + O(b^(−2)); error recursion
e_i = (1 − 2a/(bλ_(i−1)))e_(i−1) + O(p^(−1/8)/b + b^(−2)), factors in [0,1] (2a/(bλ) ≤ 2M/(0.8b)); over ≤ b steps
|e_s| ≤ o(1) + O(p^(−1/8) + 1/b). Total mass ≤ 1 + o(1) via one-pair projections (l = 1 allowed). Sound.

**(c) NOTES §3.** (2) gives, uniformly in U ⊂ [1,b) ∖ D₀ with |U| ≤ 4T, ν_s[U ⊂ S] = λ_s^|U| + o(1); hence
E C(Z) = E_t[1(U(t) distinct, misses {0} ∪ D₀)·(λ_s^(2T) + o(1))] and E C(Z)² the same with two independent t, |U| = 4T.
The "1 − o(1)" over t re-derived: single digits O(1/b) by bounded densities; for two slots, ‖b^j t^k − b^(j′)t^(k′)‖ ≤ 1/b,
M′(αt² + δt³) with max(|α|,|δ|) = 1, derivative M′t(2α + 3δt): if |δ| < 1/4 then |2α+3δt| ≥ 2 − 9/16 on I; else the
small-derivative set (it contains t = 2/3 for j = j′, k ≠ k′) has length O(b^(−1/2)); elsewhere image length
O((M′+1)/b) times inverse derivative O(b^(1/2)/M′): O(b^(−1/2)) per pair, 4T² pairs. Then E(C − p_T)² =
(λ^(2T) − p_T)² + o(1) = o(1) (p_T = λ_s^(2T) + o(1), λ_s = 4/5), Chebyshev with tolerance (mean square)^(1/4) + 1/p:
normalized mass 1 − o(1) of roots with C/p_T = 1 + o(1). No union bound over the ~b/5 letters is used: (2) is
applied only to sets of fixed size; that is exactly what the averaging replaces. Grid: the depth-T strings are
constant on O(b^T) intervals, cost O(b^T/N) uniformly in ξ, Z. Count: weights ≤ 3^(2s) = 9^s, normalized mass ≤
9^s(1+o(1))/p^(s−1) per root, so ≥ p^(s−1)/(2·9^s) good roots, η = R^(−s)y bijective. **Dependence η ↔ heads:** the
heads see E₀ only through Z; the root is chosen by a property of Z alone (C(Z)/p_T ≈ 1), then TRANSFER is applied with
"no regularity of Z" uniformly in Z and ξ. Nothing is assumed independent. The same E₀ serves every residue class.
(Noted: the low words V_(k,s) = R^s(R^(−s)y^k mod p^s) are exactly the low digits of (R^sη)^k, CRT.)

**(d) TRANSFER §1-§2.** *Hypotheses vs NOTES §4:* I = [1/2, 3/4), t = (j+ξ)/N with N = B/((b−1)M_x) real and
ξ = (r₁M_x^(−1) mod (b−1))/(b−1) (gcd(M_x, b−1) = 1); Z = S, z* = b − 1 − 2s = 4b/5 − 1 ≥ 3b/4; T ≤ d = ⌊θs⌋ ≤ b/10;
s ≥ 2d (θ < 1/2); N ≥ b^((1−c+6γ)d) from (1−c+6γ)θ < α_k and log_b N/s → α_k. Exactly what §4 applies.
*Parameter claims re-derived:* β = b^(i−m)/N ≤ b^(1−6γi) ≤ b^(−5γi) (γi ≥ 1); Nw ≥ b^((1−2c+3γ)i); Dw ≍ b^(−2γi);
βKw ≤ 2b^(−7γi); √Λ/N ≤ b^((1+γ)/2 − (1−c+6γ))i → 0; Kw² ≤ b^(−m−5γi), K^(4/3)w² → 0.
*§2.1:* Kusmin-Landau and the second-derivative test, standard; the splitting argument is right.
*§2.2:* inflection t₀ = −u/(3v), derivative in j there −βu²/(3v) (re-derived); t₀ ∈ [1/4, 1] ⇒ 0.75|v| ≤ |u| ≤ 3|v|,
|v| ≥ K/3. Case β ≤ K^(−1/3): spacing β(2|u|+1)/(3|v|) ≥ β/2, range O(βK), O(1+βK) hits per v, O(K + K^(5/3)) total.
Case β > K^(−1/3), K ≥ 8000: H₀ ≥ 2, window 2K^(−1/3) ≤ 1/(2H₀); per v ≪ K/H₀ + √(KH₀β) + √(K/(H₀β)) ≤ 10K^(2/3) +
K^(2/3)/√10 + √(10K) (β ≤ 1, β > K^(−1/3)). O(K^(5/3)) holds. Derivative aliases (φ′ near a nonzero integer away from
t₀) are the pieces cut out in §2.3 with second derivative ≍ Λ·dist(t, t₀)/N²; t₀ outside I (in [1/4,1]) is a vertex
interval only for J at the band's end, covered. *§2.3, all three shell costs and exponents re-derived* (m ≤ ci,
R_* ≥ b^((1−c)i)): K(1+log)/(w²R_*) → 4c − 1 + 7γ; K^(8/3)/(wR_*²) → (17c − 6)/3 + 17γ/3; K/(wR_*^(2/3)) → (8c−2)/3 + 4γ.
Each < −20γ: needs 1−4c > 27γ, 6−17c > 77γ, 2(1−4c) > 72γ, all implied by 100γ < min(c, 1−4c). The non-vertex case
(v = 0, or t₀ ∉ [1/4,1]: |2u+6vt| ≥ min(|u|/2, 1.5|v|) ≫ K on I, re-derived) and the stationary points of the phase
(t = −2u/(3v), e.g. k = (−1, 1) at t = 2/3) are inside the a-pieces. (2) follows (log absorbed); (4) by Parseval and
Cauchy-Schwarz; strips: Fejér mass outside ρ is O(1/(Dρ)) = O(b^(−γi/2)), majorant argument correct.
**The regime asked for:** with these bases N = b^((α_k+o(1))s); the grid has fewer points than joint cells (b^(2d))
as soon as θ > α_k/2, and fewer than cells of ONE power (b^d) when θ > α_k (up to θ < 4α_k/3). There the estimate
asserts only that the PROPORTION of grid points with clean heads is p_d·(A_T/p_T + o(1)): an average over a union of
≥ (b/4)^(2d) cells, of which most are hit by no grid point; it never asserts that cells or strings are hit. The first
r = i − ⌊ci⌋ < log_b N − 5γi digit pairs are resolved by the grid (β < 1); only the last ⌊ci⌋ < i/4 are sub-grid, and
for those (5) is a Weyl-type equidistribution against PRODUCT tests. N·p_d ≥ b^((1−c)d)·4^(−d) → ∞.

**(e) TRANSFER §3-§4.** (5) re-derived step by step: smoothing cost O(b^(−γi/2)) (strips + Fejér tail); ‖F‖ ≤ 2,
‖∇F‖ ≪ D; H = ⌊b^(−γi)/β⌋ ≥ b^(4γi); shift changes R_*P by ≤ 1.69·b^(−γi) ≤ 4b^(−γi) (|P′| ≤ (1.5, 1.69) on I), G
changes with probability O(b^(−γi)); Taylor cost O(Db^(−2γi)/R_*); freezing cost O(DHβw) = O(b^(−3γi)); low modes
|f̂(k)| ≪ |k|b^(1−m) (mean zero on parents), total O(b^(2−2m/3)); high modes O(a + (1+βK′)/(aβK′H)) = O(b^(−γi)) with
a = b^(−γi), Hβ ≥ b^(−γi)/2, m ≥ 100γi − 1. §4: refresh identity (1/b²)·#extensions = (z*−2i+2)(z*−2i+1)/b² = p_i/p_(i−1)
(checked also by the script's exhaustive b = 6 test, (h)); |A_i − (p_i/p_(i−1))A_(i−1)| ≪ 4^i b^(−γi/2); p_i ≥ 4^(−i)
since z* − 2i + 1 ≥ 0.55b; Σ_(i>T) 16^i b^(−γi/2) ≤ 2(16b^(−γ/2))^T → 0. **The answer to "O(1/b) per step summed over
d ≈ θb/10 steps is not o(1)":** the per-step error is not O(1/b); it is 4^i b^(−γi/2), exponentially small in the
depth, because each step compares product tests at scale b^(−m) with m = ⌊ci⌋ growing with i. The stability version:
instability needs z within 4R_*b^(−s) ≤ ρ of b^(−m)ℤ (s ≥ 2d gives 4b^(d−s) ≤ b^(−γd/2)), probability O(b^(−γd/2)),
o(p_d). **Where 4/9 comes from:** β < 1 needs r ≈ (1−c)i < log_b N; §2.3's first and third shell terms need c < 1/4;
so d < (4/3)·log_b N, and log_b N/s = α_k < 1/3 for every k (α_k → 1/3). θ < 4/9 is where both the proof and the
statement stop (NOTES §5: no exclusion of longer clean heads is claimed).

**(f) NOTES §4.** Exact: R = P₂Q ∈ [p^(3k−5), 10p^(3k−5)) ⊂ [p⁶, p^(3k−4)] for k ≥ 5, p ≥ 10; pairwise coprime
(p ∉ {2, 5}); 20 | b ⇒ L = b/5 ≡ 0 mod 4, s = b/10 even, e = 0, U = B. C4-AP's exponents:
a₀ = s/2, γ₂ = s/2, α₂ = max(0, s/4, s) = s, γ_Q = max(s/2, ⌈3s/4⌉): M_x = p^(2s)P₂^sQ^(s/2), M_y = P₂^(s/2)Q^(⌈3s/4⌉)
as displayed. log_b N/s = q/2 − π + O(1/s) (using π + π₂ + q = 1) → (2k−7)/(2(3k−4)) = α_k; suffix exponent
1/6 − q/4 − π/2 → 1/(12(3k−4)) = β_k (both re-derived in fractions). P₁ = p < b^(1/6) (π → 1/(3k−4) ≤ 1/11).
Example exact: (151/200 + 3/5000)·2/5 = 7556/25000 = 0.30224 < 43/142 = 0.302816…; 100γ = 1/100 < min(49/200, 1/50);
β₂₅ = 1/852; T = 10^6. N/4 + O(1) points per class; (1 + o(1)) uniform in the class (TRANSFER uniform in ξ; §3's start
independent of ξ). Infinitely many bases for each θ: one per large prime p.

**(g) NOTES §5.** Prefix side: (N/4)(1+o(1))p_d ≥ b^((α_k+o(1))s)·4^(−θs) = b^((α_k+o(1))s); partition by the SET of
2d letters (≤ 2^b = b^(o(s)) parts): largest part b^((α_k−o(1))s). (Partitioning by strings, b^(2d) parts, would not
work; by sets it does, and a set is what (b)-style single masks need.) Suffix side: one CRT progression of step
(b−1)p^sM_y below b^(L/3) = b^(2s/3) < B: b^((β_k+o(1))s) elements; R^s | M_y² ⇒ E(y′) = E₀. Clauses of Lemma 1.1:
(i) λ(n) = b (above); (ii) r₁ + r₂ = 0 ∈ R_b since b(b−1)/2 ≡ 0 mod (b−1) for b even; (iii) D_d clean, E₀ clean,
disjoint by (1); (iv) B | M_x²M_y and B² | M_xM_y² (Q-exponent s/2 + 2⌈3s/4⌉ ≥ 2s, re-derived), so n³ ≡ y′³ < B² mod
B³ and W = ⌊n³/b^L⌋ mod B = 0; 0 ∉ E₀ ∪ D_d. **Not covered:** clauses (iii) and (iv) for the digits of D(x) beyond the
first d of each head, i.e. that the remaining ≤ 2(s−d) common head digits are distinct, nonzero (zero would meet the
zero window) and disjoint from E₀ ∪ D_d. Note the high-letter set H is chosen AFTER the count, as the text says.

**(h) Script (read, not run).** Claims resting on it: none of the proof. Recomputed (`script_counts.out`, own code):
vertex rows 360,363 candidates, near 180,792 / 90,225 / 22,886, exact 648 / 158 / 61 at q = 3, 16, 64 (identical);
these are ≈ 4δ·(candidates) (δ = min(1/q, 1/8)), i.e. the uniform heuristic, and at K = 512 the O(K^(5/3)) = O(32,768)
bound is not tested (the text says so). Grid sizes: N/4 = 107.05 at b = 1320 (row "full", 107 points) and
30,222,042.6 at b = 2640 (stride 7,379 × 4,096 samples): consistent. 82,944 = 64·36·36 word tests: consistent. The
row at 2640 (17 survivors at depth 12 of 4,096) matches the main term (16.8, `model.out`). The (Y0) node counts (229,
470) and the 4,800 "independent-sign" count not recomputed.

**(i)** Referee B's point; my own small runs are in (a).
**(j) Kill rules of issue 205** (read only): positive normalized start for one compatible E₀ (§3) — met; uniform
summable transfer errors after normalization (TRANSFER §4) — met; spacing (grid, §2-§3), endpoint perturbation
(TRANSFER §4, NOTES §4), family sizes (§4-§5), residues, zero window (§5) — met; depth cut back at the first unsupported
inequality — met in the sense that θ stops at 4α_k/3 with the reason stated; "formalize local steps in Lean where
practical" — not done (no Lean). The claim aimed at s/3; the result reaches 4s/9.

## What I re-derived, what I only read

Re-derived: all of TRANSFER §1-§4; NOTES §2.1 (the exponent and constant bookkeeping of every changed C4.36 estimate),
§2.2, §3, §4, §5, the script's counts above. Only read (cited, relying on the two PR 204 reports): the C4.36 steps
themselves (O§3.1's Fourier bound, O§3.2's line, O§3.3's bin separation, O§3.4's draw identity, O§5's drift, O§6's
potential, O§7), which I checked only for where R's range and n enter. Not recomputed: the (Y0) node counts of the
script, its 4,800 count. Nothing numerical in the regime is possible (thresholds above).

## Rule notes (my slips)

My first tiny self-test of `steps.py` on ivory (20,000 points, under 1 s) ran with `nice -n 19`, `ulimit -v` and
`timeout 20` but without `ionice -c3`. On the second machine: two foreground runs (1.4 s; then 2·10⁷ points, under
5 minutes, `timeout 280`), each after a busy count of 0 read in a call of its own; the hard memory cap was refused
there, the script's own RSS check was the bound. Nothing of mine is left running on ivory or the second machine.
