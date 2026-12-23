# Q9: cubic Weyl sums to prime-power moduli, read against W(θ) of Q-CUBES and against route S

*Refereed once on 2026-12-23 (`EX/REFEREE-Q9.md`); its repairs applied 2026-12-23 16:15 UTC. Not checked by the referee: `q9/checks.py` and `q9/top.c` (not re-run; his `q9-ref/check.py` replaces them); the Milićević, Blomer–Milićević, VMVT (Wooley, BDG), Postnikov/Gallagher/Iwaniec and Vaughan sources; whether (2e) is proved at λ = 1/3; Q-ROUTES Prop. S beyond REFEREE-Q4's account.*

Written 2026-12-23 16:03 UTC (from `date -u`) by agent Q9 of brief brief 2 of line EX (not published), alone. Folder `EX/q9/`. Labels: **[P]** proved
here (complete proof below), **[V]** verified by computation (script, command, output), **[R]** read (source, place),
**[S]** a source's claim, unchecked (or known only through memory or a quotation), **[J]** my judgement.

## 0. Summary

1. **Target.** W(θ) of `EX/Q-CUBES.md` §6 (O1) (implication to Lemma Q re-derived in `EX/REFEREE-Q2.md` §5): for prime powers b → ∞, every class P mod b − 1 of I_b and every h with
   b^L < q_h ≤ b^(2L), |E_(n∈P) e(hn³/b^(2L))| ≤ b^(−θL + o(L)). Writing q_h = b^((1+x)L), x ∈ (0, 1] (x = j/L − 1 with q_h = b^j),
   these are incomplete pure-cube sums of length X ≈ b^L (up to b^(O(1))) to modulus q = X^(1+x).
2. **Barrier [P, Theorem C].** W(θ) is **false for every θ > 1/3**: for b = p^r with p ≥ 5 and σ ≡ 0 (mod 3), the sum equals
   (density of n ≡ 0 mod p^(σ/3)) + O(p^(1/2)q^(1/2) log q / |P|), so it has size q^(−1/3)(1 + o(1)) whenever q ≤ X^(6/5 − δ); at
   q = p^σ just above b^L this is b^(−L/3 + O(1)). Refuted: W(θ) exactly as written (uniform over every class mod b − 1 and every level
   b^L < q_h ≤ b^(2L)) and its A_b form, for θ > 1/3. Not touched: the level-weighted form the implication to Lemma Q actually uses,
   W(θ) restricted to levels x ≥ θ + 1/4 − η, and W′ (§3 after Corollary C′, §4).
3. **Improvement [P, Theorem B, which is classical in shape].** |E_P e(an³/p^σ)| ≤ b^(O(1))·(q^(−1/3) + q^(1/2)(1 + ln q)/X). In
   level units θ_B(x) = min((1 + x)/3, (1 − x)/2): above Weyl's 1/4 exactly for x < 1/2 (best 2/5 at x = 1/5), worthless at x → 1.
4. **Consequence for Lemma Q [P, Proposition D]: none.** With the level-weighted bookkeeping (frequencies of low level see
   the *means* of the high positions, which cost b^(−1/2) instead of b^(+1/2); a level m occurs only if m − 1 ∈ S, the referee's
   sharpening), the binding level is x* = (max S + 1)/L ≥ |S|/L; for |S| ≥ L/2 it has x* ≥ 1/2, where only Weyl's 1/4 is known.
   The pure lemma still stops at |S| < L/2, whatever the shape of S (the referee's Corollary D′, §3). The open hypothesis
   sharpens to W′ (§4): a saving > min(x, s) − s/2 only at levels x ≥ 1/4 + s/2 − η.
5. **Literature [R/S, §2]:** at q ≈ X² nothing beats 1/4: Heath-Brown (2009) states Weyl's 3/4 for cubic sums "has never been
   improved on" [R]; his q-van der Corput improvement needs N ≤ q ≤ N^(3/2) and coprime factors (useless for prime powers and for
   the top level) [R]; Kerr (2021) improves only for q ≥ N^(2+c) [R]; VMVT pointwise bounds give 1/6 < 1/4 for k = 3 [S]; the p-adic
   exponent pairs of Blomer–Milićević / Milićević are for p-adically analytic phases and, at length √q, save less than 1/4 [S].
6. **Route S [§5]:** even the stripped sums (no exterior weight) need θ(x) > (x − λ/2)/2 at x up to 1 − λ/2; at λ = 1/3 this is 1/3
   at x = 5/6 (shortfall 1/12 against Weyl); at λ = 1/2, 1/4 + η at x = 3/4 (shortfall η). Theorem B does not help there.

## 1. The exact target and the table

**The sums.** From Q-CUBES C1 (k = 0, no TOP, cube band [L, 2L), a₃ = L, A₃ = 2L) and Q-CUBES §6 (O1) [R]: the error of Theorem A is
Σ_(h≠0) Γ̂(h)S_J(h), S_J(h) = E_(n∈P) e(hn³/b^(2L)), P = {n ∈ I_b : n ≡ r₀ mod b − 1}. Lemma 1 (iv) kills every h with
1 < q_h ≤ b^L, so q_h = p^σ with rL < σ ≤ 2rL (b = p^r). With h = a·b^(2L)/q_h (p ∤ a), S_J(h) = E_P e(an³/q), q = q_h.
Length: |P| ∈ [b^(L−2)/3, b^L/(b − 1) + 1] for large b (|I_b| ≥ b^(L−1)/2, Q-CUBES §1 [R]).
**W(θ) (Q-CUBES §6 (O1), quoted exactly; the implication re-derived in REFEREE-Q2 §5):** "for b → ∞ prime powers, every class P mod b − 1 of I_b and every h with
b^L < q_h ≤ b^(2L), |E_(n∈P)e(hn³/b^(2L))| ≤ b^(−θL + o(L))". It implies pure Lemma Q for
2(Kb + 1)/ln(b/2) ≤ |S| ≤ (2θ − ε)L [R, REFEREE-Q2 §5, proved there]. The quantifiers: one θ for all levels; o(L) uniform in P, h.

**Level.** x := ⌈σ/r⌉/L − 1 ∈ (0, 1]; q = b^((1+x)L) up to a factor b^(O(1)), and |P| = b^(L + O(1)).

**Table** (exponent θ such that the sum is ≤ (resp. ≥) b^(−θL + o(L)); all [P] unless marked):

| x = j/L − 1 | Lemma 3 (Weyl) | Theorem B | best proved | complete-sum size q^(−1/3) | lower bound proved | needed by C1 at |S| = sL, S at bottom |
|---|---|---|---|---|---|---|
| 0⁺ | 1/4 | 1/3 | 1/3 | 1/3 | ≤ 1/3 (Thm C) | 0 |
| 1/5 | 1/4 | 2/5 | 2/5 | 2/5 | ≤ 2/5 (Thm C, limit) | > min(1/5, s) − s/2 |
| 1/2 | 1/4 | 1/4 | 1/4 | 1/2 | none beyond 1/2 (Parseval, on average) | > min(1/2, s) − s/2 |
| 3/4 | 1/4 | 1/8 | 1/4 | 7/12 | none | > min(3/4, s) − s/2 |
| 1 | 1/4 | 0 | 1/4 | 2/3 | none | > s/2 |

Reading: (i) Lemma 3's exponent is min(1, 1 + x, 2 − x)/4 = 1/4 on the whole range (its 3/X term) [P, Q-CUBES Lemma 3]. (ii) "Complete-sum
size": if the sum were complete (X a multiple of q) its normalised value would be p^(−⌈σ/3⌉)·O(p^(1/2)) = q^(−1/3+o(1)) (§3 (a)); for x < 1/5
the incomplete sum has this size too (Theorem C), so 1/3-ish is the truth there, not a weakness of a method. (iii) Square-root: for
every q, Σ_(h mod q)|E_P e(hn³/q)|² = q·#{(n, n′) ∈ P² : n³ ≡ n′³ (mod q)}/|P|² ≥ q/|P| (Parseval; diagonal), so Σ_(h≠0) ≥ q/|P| − 1 and no bound uniform in h
beats |P|^(−1/2) (θ ≤ 1/2 + o(1)) [P]; restricting this to the top level alone is [J]. (iv) The last column is the need of Proposition D's displayed
bound (§3) at each level. By the referee's sharpening (§3, after Proposition D) only levels m with m − 1 ∈ S occur, so for S at the bottom
only x ≤ s occurs; in general the binding level is x* = (max S + 1)/L ≥ s, and s ≥ 1/2 needs θ(x*) > 1/4 at some x* ≥ 1/2, where only Weyl's
1/4 is known.

**Where 1/4 is lost and where square-root would not help.** Nowhere is 1/4 lost (Weyl holds at every level). Square-root (θ = 1/2
everywhere) would allow s < 1 (C1 to 0.98L), but the q^(−1/3) main term (Theorem C) makes θ = 1/2 FALSE at levels x < 1/2; with the
level-weighted bookkeeping this does not matter (the need there is min(x, s) − s/2 ≤ x < (1 + x)/3 for x < 1/2; Corollary D), so the main-term
barrier hurts only the *uniform* hypothesis W(θ), not the route.

## 2. Literature, read against the target

1. **Heath-Brown, "Bounds for the cubic Weyl sum", arXiv:0905.1869 (2009)** [R: §1 and §§2–3 read in full; the rest skimmed;
   q9/src/hb-0905.1869.pdf (downloaded papers or their text; not published), q9/txt/ (downloaded papers or their text; not published)]. (a) Intro: Weyl's S(α, N) ≪ N^(3/4+ε) for a/q with N ≤ q ≤ N², and "the exponent 3/4 ... has
   never been improved on" [R]. (b) Theorem 2: for a/q, N ≤ q ≤ N^(3/2), q = q₁q₂q₃ **pairwise coprime**, q₃ squarefree, N ≤ min(q₁q₃, q₂q₃):
   S ≪ (1 + N³|α − a/q|)(N^(1/2)q₁^(1/2) + N^(1/4)q^(1/4)q₂^(1/4) + N^(1/4)q^(1/4)q₃^(1/8))q^ε [R]. Hypotheses fail for us: a prime power has no
   nontrivial coprime factorisation, and the range q ≤ N^(3/2) is x ≤ 1/2, where Theorem B already beats 1/4. (c) §2 (Lemma 1 and
   (1)–(2)): S(a/q, N) ≪ Nq^(−1/3) + q^(1/2+2ε) for N ≤ q ≤ N^(3/2), via Loxton–Vaughan S(a, h; q) ≪ q^(1/2+ε)(q, h)^(1/4) [R; Loxton–Vaughan
   known through this quotation, S]. HB states Lemma 1 for N ≤ q ≤ N^(3/2); "uniform in q, any q" is my gloss [J], not the source's. This is Theorem B's shape; Theorem B below is a self-contained prime-power
   version with explicit constants and the exact main term. (d) Theorem 1 (5/7 for quadratic irrational α) is conditional on abc [R];
   irrelevant (our α is rational with p-power denominator).
2. **Kerr, "On the cubic Weyl sum", arXiv:2101.08058 (2021)** [R: abstract, §1 and Theorem 1 statement; proof not read]. Theorem 1:
   for q^(1/3+δ) ≪ N ≪ q^(1/2−δ/10+o(1)), Σ_(n≤N) e(an³/q + γn) ≪ (qN)^(1/4+o(1))q^(−δ/20), any coprime a, q. Also: Weyl's bound "remains
   sharpest for d ≤ 5" for general polynomials [R]. Range: q ≥ N^(2 + 2δ/5) only. Our top level has q = X²·b^(O(1)) = X^(2+o(1)), so
   δ → 0 and the saving q^(−δ/20) disappears: **not usable** at any fixed x ≤ 1 (and below x = 1 even less).
3. **Milićević, "Sub-Weyl subconvexity for Dirichlet L-functions to prime power moduli", Compositio 152 (2016), arXiv:1407.4100**
   [abstract only]: L(1/2, χ) ≪ p^r q^(θ+ε), θ ≈ 0.1645, fixed r, via "a p-adic analogue of the method of exponent pairs" for short sums
   with p-adically analytic phases [R, abstract]. Universality of the constants in p is a search snippet's claim [S]. Translation [J]:
   via the approximate functional equation, Weyl-strength (θ = 1/6) corresponds to saving 1/6 on sums of length √q, θ = 0.1645 to about
   0.171: below 1/4. Our phase is a polynomial, for which two Weyl steps already give 1/4, so the analytic-phase machinery is weaker here.
   **Blomer–Milićević, "p-adic analytic twists and strong subconvexity", Ann. Sci. ENS (2015)** [known through the same search summary
   only, S]: p-adic Farey dissection and van der Corput, Weyl-type bound in the depth aspect. Same verdict [J].
4. **Vinogradov mean value (Wooley's cubic case, Adv. Math. 2016; Bourgain–Demeter–Guth, Annals 2016)** [S, from memory; Kerr's
   remark (2) is the read confirmation that Weyl stays best for d ≤ 5]. The pointwise bound obtainable from VMVT is X^(1 − 1/(k(k−1)) + ε),
   i.e. saving 1/6 for k = 3, for q ∈ [X, X^(k−1)]: worse than 1/4. Wooley's odd-cubic paper (arXiv:1401.7152) gives X^(2/3) only on
   average over minor arcs [S, search snippet].
5. **Postnikov's formula, Gallagher (1972), Iwaniec (1974)** [S, from memory, not re-read]: these treat multiplicative characters
   χ mod p^n, writing χ(1 + p^κ x) = e(F(x)/p^(n−κ)) with F a p-adic logarithm, for p fixed (Gallagher/Iwaniec lose p^(O(1)) or worse).
   For us the polynomial is exact: the analogous step is the split n = c + p^κ v, which is Theorem B's proof. Nothing beyond it at x = 1.
6. **Vaughan, The Hardy–Littlewood Method, Theorem 4.1** [S, from memory]: f(a/q + β) = q^(−1)S(q, a)v(β) + O(q^(1/2+ε)(1 + N^k|β|)^(1/2)),
   uniform in q; with q^(−1)|S(q, a)| ≪ q^(−1/k) (Hua). At β = 0 this is Theorem B again.

Verdict [J]: no published result gives a pointwise cubic saving > 1/4 at q ≈ N² for any modulus; for q ≤ N^(3/2) the classical
complete-sum method (= Theorem B) does better, and that is exactly the range where the C1 bookkeeping does not need it.

## 3. Theorems

Notation: p prime, σ ≥ 1, q = p^σ, p ∤ a; q₀ ≥ 1 with p ∤ q₀; P = {n ∈ ℤ ∩ [U, U + Y) : n ≡ r₀ (mod q₀)}; δ_p = 1 if p = 3 else 0;
m_p = 4 if p = 2 else 2; k = ⌈σ/3⌉; N_k = #{n ∈ P : p^k | n} (n = 0 included); for e ≥ 0, σ_e = σ − 3e.

**(a) Complete sums [P; V].** C(σ) := Σ_(x mod p^σ) e(ax³/p^σ) satisfies C(σ) = p²C(σ − 3) for σ ≥ 3, p ≠ 3, C(2) = p, so |C(3k)| = p^(2k)
(normalised p^(−k) = q^(−1/3)). The unit part Σ_(p∤x) e(ax³/p^σ) = 0 for σ ≥ 2, p ≠ 3.
*Proof.* x = y + p^(σ−1)z (y mod p^(σ−1), z mod p): x³ ≡ y³ + 3y²p^(σ−1)z (mod p^σ) for σ ≥ 2; the z-sum is p·1[p | 3y²]. For p ≠ 3 this
forces p | y: unit part 0, and C(σ) = p·Σ_(y′ mod p^(σ−2)) e(ay′³/p^(σ−3)) = p·p·C(σ − 3) for σ ≥ 3 (the summand has period p^(σ−3) in y′);
σ = 2 gives p·#{y mod p : p | y} = p. □ Verified for p = 5, 7, 11, 13 (σ ≤ 8, 7, 5, 5) and the unit sums for p = 2, 5, 7, 11 (p = 3:
nonzero at σ = 2, as the proof allows) [V, §6].

**Theorem B [P].** |Σ_(n∈P) e(an³/q) − N_k| ≤ 1.55·m_p·p^(1/2)q^(1/2)(1 + ln q) + Z, where Z = #{n ∈ P : e* ≤ v_p(n) < k} and e* is the least
e ≥ 0 with σ_e ≤ 1 + 2δ_p. Z ≤ p^((1+2δ_p)/3)Y/(q₀q^(1/3)) + 1, and Z = 0 when p ≥ 5 and σ ≢ 1 (mod 3). Consequently
|Σ_(n∈P) e(an³/q)| ≤ 3p·Y/(q₀q^(1/3)) + 2 + 6.2·p^(1/2)q^(1/2)(1 + ln q).

*Proof.* Split P by e = v_p(n).
(i) v_p(n) ≥ k: 3v_p(n) ≥ σ, so an³/q ∈ ℤ: these n contribute exactly N_k.
(ii) e < k with σ_e ≥ 2 + 2δ_p. Then n = p^e u, p ∤ u, u ∈ P_e := {u ∈ [U/p^e, (U + Y)/p^e) : u ≡ r₁ (mod q₀), p ∤ u}, r₁ ≡ r₀·p^(−e)
(mod q₀), and an³/q = au³/p^(σ_e). Put κ = ⌈σ_e/2⌉, τ = σ_e − κ = ⌊σ_e/2⌋ ≥ 1 + δ_p. For a unit residue c mod p^κ, by CRT the u ∈ P_e with
u ≡ c (mod p^κ) are u = u_c + q₀p^κv, v in a set J_c of consecutive integers (possibly empty). Since 2κ ≥ σ_e,
(u_c + q₀p^κv)³ ≡ u_c³ + 3u_c²q₀p^κv (mod p^(σ_e)), so the u-sum over this class is e(au_c³/p^(σ_e))·Σ_(v∈J_c) e(β_cv), β_c = 3au_c²q₀/p^τ.
Write 3 = p^(δ_p)·3′, τ′ = τ − δ_p ≥ 1: β_c ≡ x_c/p^(τ′) (mod 1), x_c ≡ 3′aq₀c² (mod p^(τ′)) (u_c ≡ c mod p^κ, τ′ ≤ κ), x_c a unit. As
|Σ_(v∈J) e(βv)| ≤ 1/|sin πβ| ≤ 1/(2‖β‖), |T_e| ≤ Σ_(c unit mod p^κ) 1/(2‖x_c/p^(τ′)‖). For a unit x mod p^(τ′), the c with x_c ≡ x number
p^(κ−τ′)·#{unit square roots of x/(3′aq₀) mod p^(τ′)} ≤ m_p·p^(κ−τ′) (a unit has ≤ 2 square roots mod an odd prime power, the unit group
being cyclic, and ≤ 4 mod 2^t). With M = p^(τ′) ≥ 2: Σ_(x=1)^(M−1) 1/(2‖x/M‖) ≤ 2Σ_(1≤y≤M/2) M/(2y) ≤ M(1 + ln(M/2)) ≤ M(1 + ln q). So
|T_e| ≤ m_p p^κ(1 + ln q) ≤ m_p p^((σ_e+1)/2)(1 + ln q) = m_p p^(1/2)q^(1/2)p^(−3e/2)(1 + ln q). Summing over e ≥ 0 with
Σ_e p^(−3e/2) ≤ 1/(1 − 2^(−3/2)) < 1.55 gives the first term.
(iii) e < k with σ_e ≤ 1 + 2δ_p: then e ≥ e*, these n are counted by Z. Z ≤ #{n ∈ P : p^(e*) | n} ≤ Y/(q₀p^(e*)) + 1, and
p^(e*) ≥ p^((σ−1−2δ_p)/3). For p ≥ 5, σ_e ≤ 1 with e < σ/3 forces σ ≡ 1 (mod 3).
The final form: N_k ≤ Y/(q₀p^k) + 1 ≤ Y/(q₀q^(1/3)) + 1, 1 + p^((1+2δ)/3) ≤ 3p, 1.55·4 = 6.2. □

**Theorem C (the main term is attained) [P].** If p ≥ 5 and 3 | σ, then |Σ_(n∈P) e(an³/q) − N_(σ/3)| ≤ 2.2·p^(1/2)q^(1/2)(1 + ln q), and
Y/(q₀q^(1/3)) − 1 ≤ N_(σ/3) ≤ Y/(q₀q^(1/3)) + 1.
*Proof.* Theorem B with m_p = 2, Z = 0, and Σ_e 5^(−3e/2) ≤ 1.0984; N counts a progression of difference q₀p^(σ/3) in an interval of length Y. □

**Corollary C′ (W(θ) fails for θ > 1/3) [P].** Let b = p^r be a prime power with p ≥ 5, b mod 5 ≠ 1, P a class mod b − 1 of I_b,
σ = 3⌈(rL + 1)/3⌉ (so b^L < p^σ ≤ p³b^L ≤ b^(2L)), h = a·b^(2L)/p^σ with p ∤ a. Then E_P e(hn³/b^(2L)) = q^(−1/3)(1 + O(L ln b·b^(−L/6 + 5))), q = p^σ,
so |·| ≥ ½b^(−(L+3)/3) for large b. Hence no θ > 1/3 satisfies W(θ) along such b (in particular along primes b).
*Proof.* Theorem C with q₀ = b − 1, Y = |I_b| ∈ [b^(L−1)/2, b^L], |P| ≥ Y/q₀ − 1. Relative error: [2.2p^(1/2)q^(1/2)(1 + ln q) + 1]/(|P|q^(−1/3)) ≤
b^(1/2)·b^(5(L+3)/6)·(1 + 2L ln b)·3b^(2−L) + 3b^(2−L)q^(1/3) = O(L ln b·b^(−L/6 + 5)) (referee's repair; still → 0, conclusion
unchanged; the corollary is purely asymptotic, needing L > 30); and |P|^(−1)|Y/q₀ − |P|| ≤ 1/|P|. □
*What is refuted and what survives* [P, REFEREE-Q9 §3]. Refuted, for every θ > 1/3 along prime powers b = p^r with p ≥ 5, b mod 5 ≠ 1:
W(θ) exactly as written (every class mod b − 1 of I_b, every h with b^L < q_h ≤ b^(2L), one θ), and its A_b form (A_b is a union of
classes, and multiples of p^(σ/3) are equidistributed among them). Not refuted (Theorem C does not touch them): the level-weighted form
that the implication to Lemma Q needs (Proposition D: at level x only θ(x) > min(x, s) − s/2, which is < 1/5 < (1 + x)/3 where C′ bites);
**W(θ) restricted to levels x ≥ θ + 1/4 − η** (Weyl covers the levels below), the referee's restatement of O1's sufficient condition;
and W′ (§4). A version over n prime to p is also not refuted, but C1 needs all n.
(Same argument: the sum has size q^(−1/3)(1 + o(1)) at every level σ ≡ 0 (mod 3) with q ≤ X^(6/5)b^(−C), i.e. x < 1/5.)

**Proposition D (level-weighted form of C1's error) [P].** In C1's setting (k = 0, no TOP, cube band [L, 2L), φ_(L+i) = e(c_i·²/b) for
i ∈ S, ≡ 1 otherwise), for each class P,
|E_P Π − μ| ≤ (3 + L ln b)(4 + ln b)^L·Σ_(σ=rL+1)^(2rL) (2b)^(|S∩[0,m_σ)|/2)·(2/b)^(|S∩[m_σ,L)|/2)·M(σ),
with m_σ = ⌈σ/r⌉ − L and M(σ) = max_(p∤a) |E_P e(an³/p^σ)|.
*Proof.* Theorem A step 3 (Q-CUBES §2) gives E_PΓ − μ = Σ_(h≠0) Γ̂(h)S(h), Γ̂(h) = Ĝ(h′)κ(h), h′ = h mod b^L, Ĝ(h′) = ∏_(s<L) φ̂_s(h′b^s/b^L)
(Lemma 1 (i), (ii)). If h′ = 0 then q_h ≤ b^L and κ(h) = 0 unless h = 0 (Lemma 1 (iv)). Otherwise let ν = v_p(h′) < rL; then
v_p(h) = ν, q_h = p^(2rL−ν) =: p^σ, and S(h) = E_P e(an³/p^σ), p ∤ a. For s ≥ L − ⌊ν/r⌋ =: m we have b^(L−s) | h′, so the argument
h′b^s/b^L is an integer and the factor is φ̂_s(0) = mean φ_s; m = L − ⌊(2rL − σ)/r⌋ = ⌈σ/r⌉ − L. For s < m the factor is ≤ w_η(φ_s), η the
base-b digit of h′ at place L − s − 1 (Lemma 1 (ii)). The h′ with v_p(h′) = ν have zero digits at places < ⌊ν/r⌋ (positions s ≥ m), so
summing over their free digits, Σ_(v_p(h′)=ν)|Ĝ(h′)| ≤ ∏_(s<m) W(φ_s)·∏_(s≥m)|mean φ_s|. Insert W(1) ≤ 4 + ln b, mean 1 = 1,
W(quadratic) ≤ (4 + ln b)(2b)^(1/2), |mean quadratic| ≤ (2/b)^(1/2) (Q-CUBES Lemma 2), Σ_(h≡h′)|κ(h)| ≤ 3 + L ln b (Lemma 1 (iii)), and
|S(h)| ≤ M(σ). □

**Sharpening (the referee's, REFEREE-Q9 §4) [P].** For s = m − 1 the argument h′b^(m−1)/b^L ≡ η/b exactly, η the (non-zero) b-digit of h′ at
place ⌊ν/r⌋. If φ_(m−1) ≡ 1 the factor is mean_d e(−ηd/b) = 0. So in the pure setting only levels m with m − 1 ∈ S contribute, and there
the factor at m − 1 is ≤ (2/b)^(1/2) instead of W.

**Corollary D [P].** If M(σ) ≤ b^(−θ(x)L + o(L)) at level x = m_σ/L, then |E_P Π − μ| ≤ b^(o(L))·max_(1≤m≤L, m−1∈S) b^((|S∩[0,m)| − |S∩[m,L)|)/2 − θ(m/L)L).
The proved θ(x) = max(1/4, min((1 + x)/3, (1 − x)/2)) − o(1) (Lemma 3 and Theorem B; Theorem B's version: M(σ) ≤ 3p·q^(−1/3)(1 + o(1)) +
19p^(1/2)b^(2−L)q^(1/2)(1 + ln q) + 6b^(2−L), from |P| ≥ b^(L−2)/3).
**Corollary D′ (the referee's, REFEREE-Q9 §5) [P]: no positional corollary beyond C1.** With this θ the bound gives pure Lemma Q exactly for
|S| < (1/2 − ε)L, whatever the shape of S. *Proof (referee's).* Take m* = max S + 1, x* = m*/L ≥ |S|/L. The term m* has exponent
|S|/2 − θ(x*)L. If |S| ≥ L/2 then x* ≥ 1/2, (1 − x*)/2 ≤ 1/4, θ(x*) = 1/4, and the exponent is ≥ 0. □ The binding level is x* = (max S + 1)/L,
not x = 1: level-1 frequencies vanish unless L − 1 ∈ S (in O1's range S ⊆ [.01L, .99L] they always vanish). The same holds for shortened
bands [L + t′, 2L − t) ⊇ S [P, arithmetic: (1 − u)/2 < max(1/4, u/2) iff u > 1/2]. That no other ℓ¹ × per-level-sup bookkeeping does
better is [J].

## 4. Where each route stops (paragraphs fit for DEAD-ENDS.md)

**Single p-adic split (Theorem B).** n = p^e(c + q₀p^κv), κ = ⌈σ_e/2⌉: the cube becomes linear in v, the v-sums geometric, and the
c-sum costs p^κ ≈ q^(1/2). Result: q^(−1/3) + q^(1/2)/X. It beats Weyl's 1/4 exactly when q < X^(3/2) (x < 1/2) and is trivial at q = X²,
confirming the director's calculation. Stops at: the dual sum (Poisson in v, then stationary phase in c) has length q/X, equal to X at
the top level: the B-process is an involution there and gains nothing [J].

**Iterated p-adic van der Corput (A then B).** Shifts by multiples of p^κ reduce the modulus to p^(σ−κ) but make the diagonal 1/H with
H = X/p^κ, worse than Weyl's 1/X. At q = X², one A-step followed by the quadratic Gauss-sum evaluation gives |S/X|² ≲ p^κ/X + p^(−(σ−κ)/2) +
p^((σ−κ)/2)/X, optimised at p^κ = X^(2/3): saving 1/6 < 1/4 [J, heuristic sketch: the input inequality is not proved (gcd(h, p) losses, logs, the incomplete quadratic sum); the optimisation is arithmetic]. That other A/B schedules do no better is [J]. After the B-process the dual
phase is ℓ ↦ ℓ^(3/2) p-adically (a p-adically analytic, non-polynomial phase), i.e. exactly the Blomer–Milićević setting, whose best known
exponent pair saves about 0.17 at length √q [J, via §2.3]. Stops at: polynomial structure is lost after one B-step; at q ≈ X² the best
p-adic methods are weaker than Weyl.

**Higher moments over h instead of sup (Hölder).** Σ_h|Γ̂||S| ≤ ‖Γ̂‖_(2s/(2s−1))‖S‖_(2s); with ‖Γ̂‖ ≈ b^(|S|(1/2 − 1/(2s))) and the diagonal
hypothesis Σ_(top h)|S(h)|^(2s) ≤ b^(o(L))q/X^s, this would give |S| < (s − 2)L/(s − 1) → L [P for the arithmetic]. But that hypothesis is a
power-saving asymptotic for #{Σ_(i≤s)(x_i³ − y_i³) ≡ 0 mod b^(2L)}, x_i of size b^(L) ≈ q^(1/2), whose main term comes from the low levels;
Gallagher's large-sieve inequality mixes levels and gives only O(1), and the 4th moment with Weyl's sup gives |S| < L/2·(s − 2)/(s − 1) < L/2 [J: arithmetic given an unproved O(1) 4th-moment bound over top-level h].
Stops at: no mean value at modulus ≈ (length)² separating the minor-arc part from the major-arc part [J].

**The sharpest open statement (W′).** For a fixed s ∈ (1/2, 0.98]: for all levels x ∈ [1/4 + s/2 − η, 1] (j/L ≥ 5/4 + s/2 − η),
max_(p∤a) |E_P e(an³/p^σ)| ≤ b^(−θL) with θ > min(x, s) − s/2 + η. By Corollary D (Weyl covers x < 1/4 + s/2 − η with margin η) this implies pure Lemma Q for
|S| ≤ sL. At s = 0.98 it asks θ > x − 0.49 on [0.74, 0.98] and θ > 0.49 on [0.98, 1]: near square root at the top level only. Theorem C
does not obstruct W′ (q^(−1/3) ≤ b^(−(1+x)L/3) ≤ b^(−0.58L) on that range). Its x = 1 case is the classical open problem of beating Weyl's
3/4 for cubic sums with q ≈ N² (Heath-Brown 2009, §1 [R]), here only for prime-power q.

## 5. Consequence for route S

**S(ε) in this notation** [R, `EX/Q-ROUTES.md` Prop. S and `EX/REFEREE-Q4.md` §4]. y = M_w = the cube digits L + w, …, 2L − w − 1 read as an
integer (m = L − 2w digits, A = b^m; w = G in the plain version, w = λL/2 in the λ-version), T*_(D,Φ)(κ) = E[1_(X_D)Φ(e)(e(κy/A) − Π_y e_κ(y))],
and S(ε): |T*| ≤ N^(−ε) (N = b^L) for all D ∈ 𝒟, Φ, κ, b ≥ b₀; needed ε > m/(2L) + η, i.e. ε > (1 − λ)/2 + η in the λ-version.
These are **not** Theorem A's sums: (i) one character of a digit window instead of a product, (ii) under the weight 1_(X_D)Φ(e), which is an
arbitrary bounded function of every exterior digit of n² and n³ and of the ends, (iii) minus a projection onto rationals with denominators
coprime to b. Only the stripped part (weights ≡ 1, projection dropped) reduces to W-type sums [P]: e(κy/A) = Γ(n³ mod b^(L+w+m)) with
Γ(z) = G(⌊z/b^(L+w)⌋), G = the character e(κ·/b^m), so Ĝ(h′) = 1[h′ = κ] and by Lemma 1 (i), (iii),
E_P e(κy/A) = Σ_(h ≡ κ mod b^m) κ(h)·E_P e(hn³/b^(2L−w)), Σ|κ(h)| ≤ 3 + (L + w) ln b. If κ has t active digits (b^(m−t) ∥ κ in the b-adic
sense), q_h ≈ b^(L+w+t): level x = (w + t)/L ∈ (λ/2, 1 − λ/2].

**Level-weighted bookkeeping of Prop. S** [P, same digit argument as Prop. D]. In Prop. S step 2, the digits i ≥ t of y see the frequency
0 and contribute |mean v_ψ| ≤ L/b ≤ 1, the t active digits at most W(v_ψ) ≤ (4 + ln b)√L = b^(1/2 + o(1)). So Prop. S's conclusion holds
under the weaker S_lev: |T*(κ)| ≤ b^(−t(κ)/2 − ηL) for every κ. For the stripped sums this asks θ(x) > (x − λ/2)/2 + η at every
x ∈ (λ/2, 1 − λ/2].

**What is needed and what is available** [P for the arithmetic; the available θ is Weyl and Theorem B, for the stripped sums only]:
- Weyl's 1/4 covers x < 1/2 + λ/2. Theorem B covers x < 1/2 + λ/4 (from (1 − x)/2 > (x − λ/2)/2), a subset: it adds nothing.
- **λ = 1/3 (what is proved for (2e) today):** open levels x ∈ [2/3, 5/6], need θ(x) > (x − 1/6)/2, rising to **1/3 + η at x = 5/6**
  (q ≈ X^(11/6), i.e. j = 11L/6). Available: 1/4. **Shortfall 1/12** at the top level, η at x = 2/3.
- **λ = 1/2:** one open level x = 3/4 (j = 7L/4), need **1/4 + η**; available exactly 1/4 (Lemma 3 with ε → 0). Shortfall η.
- Plain version (w = G ≈ .03L): need ≈ 0.47 at x ≈ 0.97. Shortfall ≈ 0.22.
- Theorem C is no obstruction here (its main term is ≤ b^(−(1+x)L/3) ≤ b^(−0.55L) for x > 2/3).
- Beyond the exponent: the true S(ε) carries the exterior weight 1_(X_D), an arbitrary function of ≈ 4L digits; the Fourier route would pay
  their ℓ¹ mass (up to b^(1/2) each), so even square-root cancellation in the stripped sums does not give S(ε) [J]. What route S really
  needs is a bound for one window character uniformly against arbitrary exterior weights, which no Weyl-sum statement provides.

## 6. Computations [V]

On ivory under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout … '`, load ≤ 0.5, one at a time, seconds each.
- `EX/q9/checks.py` → `checks.out` (`python3 -I checks.py`): (a) |C(σ)| for p = 5: 1, 0, 5, 25, 0, 125, 625, 0, 3125 (σ = 0..8); p = 7, 11, 13 likewise;
  max |C(σ) − p²C(σ − 3)| ≤ 2·10⁻¹⁰. (b) unit sums ≤ 10⁻¹¹ for p = 2, 5, 7, 11 (σ ≥ 2); p = 3 nonzero (4.6) at σ = 2 only. (c) 119 random
  progressions (p ∈ {2, 3, 5, 7, 11, 13}, q up to 10¹³, Y ≤ 6·10⁴, q₀ ∈ {1, 4, 6, 10, 12, 22, 26, 30}): max |Σ|/(Theorem B bound) = 0.167; max
  |Σ − N|/(Theorem C bound) = 0.018. (c′) main term visible: p = 5, σ = 6: E = 0.0401 vs q^(−1/3) = 0.0400; p = 7, σ = 6: 0.0198 vs 0.0204;
  p = 11, σ = 3: 0.0911 vs 0.0909; p = 5, σ = 9 (q^(5/6) > Y, outside Theorem C's useful range): 0.0099 vs 0.0080.
- `EX/q9/top.c` → `top.out` (`cc -O2 -o top top.c -lm; ./top p σ U`): top level q = X², all units a: max |E| ·X^(1/2) = 3.2–4.3, rms·X^(1/2) = 1.00–1.06
  (p = 3, 5, 7, 13; X = 169–729), and no a with |E| > X^(−1/4). Consistent with square-root cancellation at the top level, but at these X the
  values X^(−1/4) and 4X^(−1/2) are within a factor 1.5: illustration only, no evidence for the asymptotics [J].

## 7. Rules

Followed: no subagents; writes only in `EX/q9/` and this file; nothing under /tmp or /dev/shm (downloads in EX/q9/src/ (downloaded papers or their text; not published), text in
EX/q9/txt/ (downloaded papers or their text; not published)); compute on ivory only seconds long, under the wrapper, load read first; the M4 was not used; no model name in files; nothing
pushed or sent. Papers: Heath-Brown 0905.1869 (§1–§3 read, rest skimmed), Kerr 2101.08058 (abstract, §1, Theorem 1), Milićević 1407.4100
(abstract only), Blomer–Milićević, Wooley, BDG, Vaughan, Gallagher, Iwaniec, Loxton–Vaughan (memory or quotation only, marked [S]).
`ps -o pid,ni,etimes,cmd -u $USER` at 16:03 UTC: nothing of mine running.
