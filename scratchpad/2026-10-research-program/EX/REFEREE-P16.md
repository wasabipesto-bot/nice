# Referee report on P16 (`EX/P16-EXT.md`)

Written 2026-12-23 17:56 UTC (`date -u`) by an agent of this program, alone, as referee of P16. Labels: **[P]** proved here,
**[V]** verified by computation (script, command, output), **[R]** read (source and place), **[S]** a source's claim
(unchecked), **[J]** my judgement. "Paper" = the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof`
(@ 389b0ab), cited by line. H8, H10, H27 = `EX/H3-SECTION8.md`, `EX/H3-SECTION10.md`, `EX/H3-CALLED.md`; P15, REF15 =
`EX/P15-EXTERIOR.md`, `EX/REFEREE-P15.md`. My files: `EX/p16-ref/`. Nothing in the report or in `EX/p16/` was changed;
`verify16.py` was not read.

## Verdict per item

| item | verdict |
|---|---|
| 1. H3^int | **Not "the paper as written" as stated.** Of its 18 displays (§1 table), 8 are used within their stated scope (test-agnostic as written) and were read line by line by H8 or H27 (plus the Cauchy part of 170–172); one ((5)) is used with a larger family than stated, and its proof is generic (fine); 8 (121–123, 125, 50, the sign part of 170–172, 176, 246/248, 250, and 254, stated for A = ∅) are specific to the paper's distinctness test or list and are **not** used as written but replaced by the report's own pattern versions (so they should leave the hypothesis); one (line 182) is **false as written** for a forbidden label 0 when b = 2^k (rate b^(−1/3), not b^(−1/2)) and that part was read by nobody. **Repair H1′:** replace H3^int by H3^int′ (§1 below) and add Lemma Θ (proved here). |
| 2. Proposition S, Lemma T, Lemma F | S: **proved as stated** [P, V: own program, 9,165 configurations × targets, 0 mismatches; a mutated kernel is caught]. T: **proved**, with a cosmetic repair of the normalisation display (R2). F: **proved as stated**; its input θ_low is mis-rated in the report (b^(−1/2) → b^(−1/3), **R3**), harmless. "Posterior weight O(1/b)" holds at linear final depth only; Lemma F is used only there. |
| 3. Theorem J^R and §8 chain | **Proved with repairs, at the depth of a step-by-step correspondence**, which I checked step by step against lines 222–254 and 620–668. No gap found. Risk points (a)–(d): all correct. Fifth and further points: (e) line 182 (R3); (f) line 254 is stated for A = ∅ and is used for the nonempty list A ∪ R (**R4**: cite lines 75 and Lemma Θ instead; same conclusion); (g) list sizes reach b/20 + 4, beyond the paper's b/20 (**R5**: state it; the paper's bounds have the slack); (h) the inclusion constant must not depend on G (checked: it does not). The state space changes the mean-value steps by a factor ≤ 3^r (§§2–3) and 3^(r/2) (§4.1, under the square root): bounded. |
| 4. Theorem E → EXT-a⁺ → EXT′; P16's assembly | **Proved as stated** (conditional). 10C₁ + 8C₂ < 75 equals P15's condition exactly; 1.0816 = 676/625 recomputed; every hypothesis of P15 is still needed. |
| 5. Negative results | Route (c): **proved, but narrower than worded** (**R6**): it shows that no bound of the doubled mass by a function of distinctness probabilities on position sets that all contain one common set T₀ can hold over all laws on words; it says nothing about arguments using other properties of the law. Its arithmetic is off by a factor 5 (ratio ≈ n_T³/(3n_e²), not n_e b/(3(b − n_e))); still ≍ b. Route (b): 6.25 is labelled heuristic [J], correctly; the deletion identity is **proved**. |
| 6. Computations | b = 32 recomputed with my own counter: counts identical (4,717 and 3,038), S₁ = 0.753, S₂ = 0.778, 10S₁ + 8S₂ = 13.76. Small bases cannot test any asymptotic claim here. |
| 7. Wording, record | No unconditional statement of conjecture 1, EXT′ or EXT-a⁺. Three wording repairs (**R7**): "every step of the paper is test-agnostic" (line 13), "valid for arbitrary bounded tests … within its stated scope" (lines 279–280), "every step's original was read" (line 70). Theorem P16 as it stands and two sentences: §7. |

## 1. H3^int, display by display

"In scope" = the paper states and proves the display for an arbitrary test/list of the kind the report needs. "Reader" =
who re-derived that line (H27's table, lines 315–330; H8 §§3–4 lines 223–275).

| display (line) | paper's text (exact, abridged only by "…") | in scope? | reader |
|---|---|---|---|
| §2 line 117 | "for any function A of the first r pairs and any B-grid function F of the remaining m pairs, both valued in [0,1], \|E[A · (F−T_k F)]\| ≤ b^O(1) B^(−1/32)" | **yes** | H27 item 1 (re-derived); H8 read |
| §2 lines 121–123 | "Give each label an independent fair sign … \|p_d − p_(r+k) P_d/P_(r+k)\| ≤ 4^d b^O(1) b^(−m/32)" | no (distinctness); **replaced** by Prop S | H8, H27 |
| §2 line 125 | "Since P_d≥exp(−O_ε(d)) … error in the normalized ratio is ≤b^(C₀−d/300) … The sum of the errors over d>H is O_A(b^(−A))" | no; **replaced** by Lemma T + normalisation (the sentence "centering on finer cells implies centering on coarser cells" is general) | H27, H8 |
| §2 lines 71–75 | "For any fixed H, a failure comes from a forbidden label or two equal digits. Each event is contained in a condition dist(P(X),ℤ)≤1/b … the normalized ratio at any fixed H is 1+O_{H,C}(b^(−1/9))" | **yes** (any prescribed label) | H8 (re-derived) |
| §2 line 50 | "For any fixed A>0 there is H(A) … the ratio of the leading success probability to P_h differs from the corresponding ratio at H by O(b^(−A)) … the list can have linear size as long as b−\|D\|−2h≥εb" | no (distinctness); **replaced** by Theorem L | H27 item 4 (with its R4) |
| §3 line 164 | "For each fixed [0,1]-valued test on the new pair of words subtract its uniform conditional mean given the first k low pairs. Call the result F. Then E_x \|E_z F(W_x(z))\|² ≤ b^{−m/16+o(m)}+√12 b^{−k/2}" | **yes** | H27 item 2 (lines 140–158); H8 (root count 166–168) |
| §3 lines 170–172 | "Give the labels independent fair signs … Apply the centered estimate to each fixed sign test before weighting by the prefix indicator in x. Cauchy gives \|q_d−q_{r+k}p_d/p_{r+k}\| ≤ 4^d b^{−m/32+o(m)}" | the Cauchy step (any prefix weight) **yes**; the sign part **replaced** by Prop S | H8 |
| §3 line 176 (and 131) | "q_d/p_d=q_T/p_T+O(b^{−2}) … normalized step error is at most b^{−d/300} … T=10000" | no; **replaced** by Lemma T | H8 |
| §3 line 182 | "The two multiplicities for a forbidden label are at most 2p^s and 3p^(2s) … Thus a union bound over fixed H yields failure probability O_H(1/√b)" | **false as written** for a forbidden label at the units digit (below); the report uses it for prescribed labels | H8 re-derived the collision part and the multiplicities above the units; the units-digit forbidden-label case: **unread** |
| §4 (4), line 216 | "real function f_z on the B by B grid, bounded by one … Suppose T_k f_z=0 … E R² ≤ 1/N + 2√12 τ(B)b^(−k/2) … f_z can encode an entirely different leading word at every z" | **yes** | H8 (re-derived) |
| §4 (5), lines 236–240 | "√[(1+2^b)(b−1)(…)] … Indeed bound the squared maximum by the sum of squares … absolute step error is at most exp(C₀ b+o(b)) b^(−j/16) … All independent denominators are at least 10^(−b)" | stated for the family of 1 + 2^b members; used with 3^r(1 + 2^b): **beyond stated scope, proof generic** (the family size enters only through the sum of squares, line 238) | H8 (re-derived); line 238's exponents also H27 |
| §4.2 line 244 | "replace the leading words by their continuous legal-band law and the low root by an independent uniform residue modulo b^i₀. This costs b^(c+i₀−L+O(1)) in absolute probability" | **yes** (absolute, any event of leading cells and low residue) | H27 item 4 (re-derived) |
| §4.2 lines 246, 248 | "Apply Section 3 at i₀ with this list … differs from its ratio for a fixed number T of low pairs by O(b^(−2))"; "the fixed-depth transfer in Section 2 applies through depth c … bounded normalized high success probability, including for the linear list A" | no (distinctness); **replaced** by Theorem L (pattern forms); depth extension per H27 R4 | H27 item 4; H8 partly |
| §4.2 line 250 | "Exposing T low pairs before or after the full leading list gives the same product of independent falling factorials" | no; **replaced** by report §3.4 step 5 (an exact identity, checked below) | H27, H8 |
| §4 line 254 | "For A empty, fixed low failure has probability O_T(b^(−1/2)) … fixed high failure … O_{T,H}(b^(−1/9)) … proving the first assertion" | stated for A = ∅; used for A ∪ R ≠ ∅: **beyond scope**; repair R4 | H8 |
| §5 (1), line 264 (+258–262, 266, 307) | "Let D be a random subset … of deterministic size d≥ρ b. For every specified subset W of size u≤b/20 assume Pr(W⊆D) ≤ C₀ (d)_u/(b)_u … The argument is uniform in its distribution given the displayed hypothesis. One can replace the length assumption by t=o(b), t≥G b/log b"; line 307 "by multiplying the original inclusion estimate by (N)_u/(d)_u" | **yes**; line 307 is an exact identity (Pr(W ⊆ R \| D) = 1[W ⊆ D](N)_u/(d)_u for R = D minus a uniform subset) | H8 (all of §5, re-derived) |
| §6 (1), line 356 | "Suppose \|F\|≤1 and \|ΠF\|≤2. Then for any \|A(x)\|≤1 and \|Z(n)\|≤1 constant on intervals … \|E A(x) Z(n) (F−ΠF)(S)\| ≤ exp(−Db)" | **yes** | H8; H27 item 5 |
| §7 (1), line 437 | "Let F be **any** complex function of these three words with modulus at most one … \|E_n A(x) Z(n) (F−ΠF)(S,C,H)\| ≤ exp(−Db)" | **yes** | H8, H27 item 3, H10 (§7.4) |

**Line 182 is false as written for a forbidden label [P, V].** Take b = 2^k and the forbidden label 0. The units digit of
n³ is u³ mod b with u = n mod b uniform, and u³ ≡ 0 mod 2^k iff 2^⌈k/3⌉ | u, so the failure probability is at least
2^(−⌈k/3⌉) ≥ b^(−1/3)/2, which is not O(b^(−1/2)). Computed: Pr(u³ ≡ 0)·√b = 1.41, 2.0, 2.83, 4.0, 5.66, 8.0 at
k = 3, 6, 9, 12, 15, 18 (`p16-ref/theta.out`, part (1)). The paper's text handles the units digit only for the coincidence
u² ≡ u³ and the forbidden label only above the units. Consequence for the paper: none (line 254 uses the low failure only
for A = ∅; with A ≠ ∅ only upper bounds are used). Consequence for P16: the rate of θ_low; see Lemma Θ.

**Lemma Θ (replaces the forbidden-label part of line 182) [P].** Let b = p^e and n uniform modulo b^H, H fixed. For every
label x and every index i < H, Pr(digit_i(n^j) = x) ≤ 4b^(−1/3) + O(b^(−1/2)) for j ∈ {2, 3} (≤ 4b^(−1/2) + O(log b/b) for
j = 2). *Proof.* i = 0: the digit is u^j mod b. If x = 0 the probability is p^(−⌈e/j⌉) ≤ b^(−1/j). If x ≠ 0 with
t = v_p(x) < e, a solution needs j | t and u = p^(t/j)w, p ∤ w, w^j ≡ x/p^t mod p^(e−t); a unit has at most 4 j-th roots
modulo a prime power for j ≤ 3, so the number of u mod p^e is ≤ 4p^((e−t/j)−(e−t)) = 4p^(t(1−1/j)), and the probability is
≤ 4p^(t(1−1/j)−e) ≤ 4p^(−e/j)·p^(−(1−1/j)) ≤ 4b^(−1/j). i ≥ 1: writing n = n′ + t_i b^i with n′ = n mod b^i,
digit_i(n^j) = (⌊n′^j/b^i⌋ + j u^(j−1) t_i) mod b, u = n mod b, with t_i uniform and independent of n′; so the conditional
probability is ≤ gcd(j u^(j−1), b)/b. Averaging over u with Pr(v_p(u) = s) ≤ p^(−s): for j = 2, ≤ Σ_s 2/b = O(log b/b); for
j = 3, ≤ Σ_(p^(2s)≤b) 3p^s/b + Σ_(p^(2s)>b) p^(−s) = O(b^(−1/2)). □ The bound is attained up to constants (x = 0, cube).

**H3^int′ (repair R1): the hypothesis the report actually needs.** Lines 117, 71–75, 164 with the Cauchy step of 170–172,
(4) at 216, (5) at 236–240 with the family size as a parameter, 244, §5 (1) with 266 (and the identity at 307), §6 (1),
§7 (1); and the depth extension of §2's continuous estimates noted by H27 (item 4, R4: line 117 and the survival step are
depth-free in the continuous model). Every one is a statement of the paper used within its stated scope (or, for (5), with a
proof that is generic in the family), and every one was re-derived by one reader (§7 (1) by three). None is a new statement.
Everything else in the report's list is not assumed but replaced by the report's own (proved) pattern arguments.

## 2. Proposition S, Lemma T, Lemma F

**Proposition S [P, V].** Re-derived. (a) For (o, w) with R-counts c_o, c_w and N = |o| + |w| − |σ| non-R letters, the term
s contributes only if s = c_o and c_w = σ − s; a non-R letter in both words needs both signs; otherwise exactly N signs are
fixed, mean 2^(−N). (b) Each product is an admissible test of the step (old part × new part). (c) Given T_o(ε) = 1 and the
first k new pairs w_k valid with negative signs, the free labels (non-R, non-A, unused by o and w_k) number
f = b − r − u − N_o − N_k, have independent signs, and the completion probability is arr·(|F₋|)_(n_c)/b^(n′) with
|F₋| ~ Bin(f, 1/2); E(Bin(f, 1/2))_(n_c) = 2^(−n_c)(f)_(n_c) (factorial moment), and 2^N = 2^(N_o+N_k+n_c) cancels every
sign factor. The result is 1[o ⊎ w_k ∈ G^(σ′)(A)]·K(σ′ → σ). The kernel formula and Chapman–Kolmogorov are immediate in the
iid model.
[V] `p16-ref/propS_check.py` (my code, written from the definitions; T_k by enumerating completions, not by the closed form),
run on the M4: `nice -n 19 timeout 280 python3 -I propS_check.py` (1 s), output `propS.out`: 12 parameter sets, b ∈ {4, 5, 6},
|R| ∈ {1, 2}, |A| ≤ 2, |o| + |w| ≤ 5, every k from 0 to |w| that was listed, all targets σ ∈ {0,1,2}^R: 9,165
(o, w_k, σ) configurations, 0 mismatches in (a), (c) and in the closed-form kernel against brute force; Chapman–Kolmogorov,
P_n^σ by brute force and stochasticity of the posterior W: 0 failures on 4 sets; Lemma F's kernel-ratio identity: 0 failures
on 3 sets. Negative control (`mutation.out`): the kernel with b + 1 in place of b gives 228 mismatches of 1,125, so the test
discriminates.

**Lemma T [P].** Correct as stated: dividing step j by P_(e_j)^σ gives the posterior kernel W_(e_(j−1), e_j)(σ′|σ), which is
stochastic in σ′ because Σ_σ′ P^(σ′)K(σ′ → σ) = P^σ; the θ_j are averaged with weights summing to one. **Repair R2
(cosmetic):** the normalisation display (report line 156) has a garbled middle term; the correct statement is
P_n^σ = [n!/((n−|σ|)!∏σ!)]·b^(−|σ|)(b−r−u)_(n−|σ|)/b^(n−|σ|) ≥ b^(−|σ|)P_n^∅(A ∪ R) ≥ b^(−4)P_n^∅(A ∪ R), valid whenever
n ≥ |σ| (otherwise P_n^σ = 0 and the ratio is undefined); every chain depth used is ≥ min(H, T) ≥ 4, so this holds. The extra
b⁴ is absorbed: b^(4−d/300) summed over d ≥ T = 10⁴ is b^(−29).

**Lemma F [P].** Correct as stated. I re-derived K(σ′ → σ)/K(0 → σ) = [∏σ!/∏(σ−σ′)!]·(F₀+δ)_δ/(N+δ)_δ (also [V],
`propS.out`, last line) and P_(N_f)^σ ≥ P_S^0K(0 → σ). **Repair R3:** the report's "Inputs for θ" (lines 173–176) and table
row (line 81) give θ_low = O(b^(−1/2)) from line 182; the correct rate is O(b^(−1/3)) (Lemma Θ). Step 6 of §3.4 already
uses θ = O_(T,H)(b^(−1/9)), which covers both, so no conclusion changes.

**Uniformity, and the overweights 128 and 512 [P].** The contribution of start states σ′ ≠ 0 is ≤ 4(b/(N_f − s₀ − 4))^δ·
Pr(some R-label in S)/P_S^0, uniform in R (θ is a maximum over labels) and applied once, at the final depth. At an
intermediate depth n it would be ≲ (b/n)^δ·s₀θ, which is o(1) only for n ≫ b·θ^(1/δ) (for a doubled label at the units
digits, where Pr ≍ b^(−1/2), n ≫ b^(3/4)). The report's runs measure the single-label ratio ρ_d at depths d ≤ 5 ≪ b^(3/4):
128 = (1/8)/(1/1024) at b = 32 and 512 at b = 64 (I re-derived both by hand: Pr(n² ≡ n³ ≡ 0 mod 2^k) = 2^(−⌈k/2⌉) = 1/8 for
k = 5, 6; aggregates 5 = 32·(5/32) and 9 = 64·(9/64) from u²(u − 1) ≡ 0). Theorem E uses Lemma F only at N_f ≥ 2L (the
configuration at i₀), and the windows only through exact kernels at full length, so it uses only depths where the excess is
O(θ) = O(b^(−1/9)). This is consistent with C_X = 1 + o(1); at reachable b none of it is visible. The phrase "posterior
weight O(1/b)" is right only at linear final depth (it is O(s₀/n) at depth n); the report uses it only there.

## 3. Theorem J^R and the §8 chain

I followed §3.4 and §4 step by step against lines 222–254 and 620–668.

- **Step 1 (§4.1).** The test "pattern G^σ(A) through the current tested positions" given the previous low inventory
  (R-counts and non-R set: ≤ 3^r·2^(b−r) members) and the frozen leading words (encoded in f_z, line 220) is a bounded grid
  function of the new pairs; its uniform projection onto the bottom k new pairs is Σ_σ′ 1[retained ∈ G^(σ′)]K(σ′ → σ)
  (kernel formula; untested cube positions [a, c) integrate to one, as line 230 says). The family enters (5) under the square
  root ("bound the squared maximum by the sum of squares", line 238): factor 3^(r/2) ≤ 3. Absolute step error
  3·e^(C₀b+o(b))b^(−j/16); normalised by P ≥ 10^(−b)b^(−4): still summable to e^(−4b) for G large. **Correct.**
- **Step 2 (line 244).** Absolute, test-independent. **Correct.**
- **Step 3.** For a fixed leading word ℓ ∈ G^τ(A), the low words must lie in G^(σ′−τ)(A_ℓ); §3's chain with Prop S and
  Lemma T, free fraction ≥ 1/10 (|A_ℓ| ≈ 0.4b, i₀ = o(b)). **Correct.**
- **Step 4.** The model identity Σ_τ P_lead^τ(A)·P^(low, σ′−τ)(|A| + len ℓ − |τ|) = P^(σ′) holds (iid model, len ℓ fixed by
  b since S₂, S₃ are). **Correct** (risk (d)).
- **Step 5.** The event identity {ℓ ∈ G^τ(A), low_T ∈ G^(τ′)(A ∪ nonR ℓ)} = {low_T ∈ G^(τ′)(A), ℓ ∈ G^τ(A ∪ nonR low_T)}
  holds (both say: R-split (τ, τ′), all non-R letters distinct and outside A). The leading chain with list A ∪ nonR(low_T)
  is §2's transfer in pattern form, at depth c (H27's R4 extension). **Correct.** Its O(b^(−2)) error, summed against
  Pr(low_T ∈ G^(τ′)), is O(b^(−2)) times a posterior average that Lemma F bounds; the report does not say this, but it holds.
- **Step 6.** Composite model kernels compose (the model is iid on all positions); Lemma F at N_f ≥ 2L with θ = O(b^(−1/9))
  and ρ_start^∅(A ∪ R) = 1 + O(b^(−1/9)). **Repair R4:** line 254 states this start ratio only for A = ∅; for the bounded
  nonempty list A ∪ R it follows from lines 71–75 (high, any forbidden label) and Lemma Θ (low), with the same rate
  b^(−1/9). (J1) and, with Lemma F's linear form, (J2) follow. **Correct with R4.**
- **(J3).** {W ⊆ D_av} ∩ J^σ(A) ⊆ J^σ(A ∪ W) (equality when W avoids R ∪ A), and P^σ(A ∪ W)/P^σ(A) = (d_av)_w/(F)_w.
  **Correct.** It needs (J2) for lists of size ≤ b/20 + 4 (A, W and the R-labels): **R5** below.
- **§8 (3) pattern (report 4.1).** ΠF of §7 averages exactly the 2g window digits uniformly (C mod T and ⌊TH/B⌋ retained,
  line 433); the projection of the pattern test is Σ_σ′ 1[rest ∈ G^(σ′)(W)]K_c(σ′ → σ_R); outside multisets ≤ 9^r4^b as in
  P15 §3 (refereed). **Correct.**
- **§8 (4)–(6) pattern (report 4.2).** (4) is a finite identity with |𝒞|/U = K_s(σ″ → σ′). Under M′ uniform on 𝒞 the copy
  set I is a uniform κ-set (every I carries the same number of completions) and the rest an injective uniform sample from
  D_av; the longest copy-free run has length ≥ (t_s − 4)/5; ×b^(j₀) permutes Θ ∖ {0} (denominators coprime to b). D″ (D_av
  minus the off-run letters) satisfies §5's hypothesis with C₀ = C′e^(0.3) by (J3) and the exact identity of line 307;
  condition on I first, so that |D″| and t′ are deterministic, as §5 requires. Truncation at Λ > 1/K_s gives |ΠF| ≤ 2;
  Markov bounds the discarded mass. **Correct.**
- **Combine (4.3).** Chapman–Kolmogorov gives Σ K_cK_sP_m^(σ″)(W) = ν(R, W); the linear-|W| bound via
  min_σ″ Σ K_sK_c ≥ b^(−8)(0.14)^(t_s+2g) = e^(−O(b/log b)). **Correct.**

**The four risk points.** (a) Line 117 is stated for any [0,1] function A of the first r pairs; its proof (H27 item 1) uses
only that A is a step function with b^(O(1)) pieces, which every function of the first r pairs is: **correct**. (b) Yes,
under the square root (line 238): **correct**. (c) Lemma F is applied at N_f ≥ 2L only: **correct**, with R3 for θ_low.
(d) **correct** (above).

**Further points found.** (e) Line 182's forbidden-label rate (§1; R3, Lemma Θ). (f) Line 254 used beyond A = ∅ (R4).
(g) **R5:** the lists reach |A ∪ W ∪ R| ≤ b/20 + 4, beyond the paper's u ≤ b/20; the paper's uses of u ≤ b/20 (denominators
≥ 10^(−b), free fraction ≥ 1/10, §5's cutoff) all have slack, so state the range b/20 + 4 in H3^int′ or cut §5's expansion
at b/20 − 4 (as P15's R6 offers). (h) §5 needs G large in terms of the inclusion constant; that constant comes from
Lemma F's linear form, (1 + 4ε^(−4))/P_S^∅ with ε ≈ 2/5 and a start of fixed size, so it is independent of G (as the paper's
line 654 needs for its own constant): **checked, no repair**.

**State space and the mean-value steps.** §§2–3: the estimate is applied per sign test and averaged, with ≤ 3^r values of s
and the same 2^N ≤ 4^d as the paper: factor 3^r ≤ 9. §4.1: factor 3^(r/2) ≤ 3 under the square root. Normalisation: b⁴.
All absorbed by the paper's free choices of H, T, G. Bounded (or polynomial and absorbed), as the report says.

**Depth of this check [J].** The report writes Theorem L and §3.4 as a correspondence to the paper's steps, not as a
self-contained proof; the test-independent parts (lines 232–240's offset replacement and progression bookkeeping, §2's
mixing) are taken over unchanged, which is legitimate because they are stated for arbitrary bounded tests. I checked every
step of the correspondence and found no gap beyond R3–R5. One referee.

## 4. Theorem E, EXT-a⁺, EXT′, assembly

- Theorem E (|W| = O(1)): (1 + o(1))ν, uniform in R ∋ 0 included (θ is a maximum over labels). (|W| ≤ b/20 + 2):
  e^(O(b/log b))ν. These are EXT-a⁺ (i) and (ii) with C_X = 1 as repaired in P15 (R6: range b/20 + 2; R7: e^(o(b))).
  **Proved (conditional).**
- EXT-a⁺ ⇒ EXT′ with C₁ = C₂ = 1: P15 §4 Proposition, refereed in REF15 §6; the atypical clause needs
  c(ε)b ≫ log Λ_b + O(b/log b), which holds. "For every fixed ε": yes.
- [V] `p16-ref/ratios_ref.py`, output `ratios_ref.out`: C₁·64/125 + C₂·256/625 < 96/25 ⇔ 10C₁ + 8C₂ < 75 (coefficients 10, 8,
  75 exact); C = 25/6; C₂ = 1 → C₁ < 67/10; C₁ = 1 → C₂ < 65/8; 4/25 + 64/125 + 256/625 = 676/625 = 1.0816. All as in P16.
- Hypotheses of P15 still needed: H1 (bounds and CT), H2 (Lemma M, ε₁), H3⁺ (§4 (1)–(2) and §8 (1) for H4; §10 (1), (1t) for
  EXT-b; H3 for CT and the ledger). Theorem E replaces only EXT′. **Correct.**

## 5. Negative results

**Route (c) [P, with R6].** The argument needs every S ∈ 𝒮 to contain a common set T₀ (the report writes "𝒯_(G₁) ⊆ ∩𝒮",
which holds for its 𝒮 = {E} ∪ {𝒯_G : G ∈ [G₀, G₁]} but not for "any family containing" these: a family that also contains
𝒯 ∖ {j}, as route (b) uses, is not covered). Within that: moving mass between two words that both fail distinctness on T₀
leaves every number of 𝒦 fixed and changes the doubled mass; the source mass is ≥ c·b·ν({x}, A). **What it shows exactly:**
over the class of ALL probability laws on exterior words, no inequality "doubled mass ≤ C·f(𝒦)" with C bounded holds when 𝒦
consists of distinctness-and-avoidance probabilities on supersets of one fixed set. It does not show that the paper's
statements together with other properties of the law of n ↦ word (digit uniformity, the step estimates) cannot give it;
indeed Theorem E uses exactly such properties. **Arithmetic (R6):** the ratio is ≈ n_T³/(3n_e²) (≈ n_e/3 for T₀ ≈ E), not
n_e b/(3(b − n_e)) (5 times larger); still ≍ b [V, `theta.out` part (2): 10.0, 42.0, 170.0, 682.0 at b = 40, 160, 640, 2560
with T₀ = E, against n_T³/(3n_e²) = 10.67, 42.67, 170.67, 682.67].
**Route (b).** 6.25 = 1/(q(1 − q)) at q = 4/5, labelled [J, heuristic], correctly. The identity
Σ_j [Pr(J_(𝒯∖j)) − Pr(J_𝒯)] = 2·Pr(exactly one coincident pair on 𝒯, all else distinct) is **proved** (a word distinct on
𝒯 ∖ j but not on 𝒯 has the letter at j equal to exactly one other; words with a triple or two pairs are distinct on no
𝒯 ∖ j). "Route (b) is subsumed by (a)" is a judgement.

## 6. Computations [V]

- `p16-ref/c1count.c`, my own counter written from P15 §1's definitions (not from `ext.c` or `extref.c`; the A_b rule for
  b = 32 reduces to n ≡ 0, −1 mod 31). M4, `~/claude/exq-p16ref/`: `nice -n 19 cc -O2 -o c1count c1count.c`;
  `./c1count 3`, `./c1count 4` (instant): b = 8: band [16, 23), |A_8| = 2, X₁ = 1, S₁ count 1; b = 16: band empty (inadmissible,
  not in ℬ). `nice -n 19 timeout 280 ./c1count 5` (14 s, `run32.txt`): band [1073741824, 3408917802), |A_32| = 150,656,514,
  X = (138, 5328, 75976), S₁ count 4,717, S₂ count 3,038, identical to P15 and REF15.
- Ratios with my own ν (`ratios_ref.out`): **b = 32: S₁ = 0.7531, S₂ = 0.7784, 10S₁ + 8S₂ = 13.76** (allowed 75);
  b = 8: S₁ = 3.03 from one root (meaningless).
- **What small bases can show:** that the counts of exteriors with one or two doubled labels are of model size at the one
  reachable base of ℬ, and the mechanism of Lemma F (large single-label ratios at depth ≤ 5). **What they cannot show:**
  anything about C_X = 1 + o(1): the start in the proof has s₀ = 2T + 2H ≥ 2·10⁴ positions (more than b), the error terms are
  b^(−1/9) (0.68 at b = 32) and b^(4−d/300), and b = 64 is out of reach (P15, REF15). S < 1 at b = 32 is consistent with,
  and no evidence for, C₁ = C₂ = 1.

## 7. Wording, the record, and Theorem P16 as it stands

**Wording (R7).** Line 13 ("every step of the paper is test-agnostic and is applied unchanged") contradicts the report's own
table, which replaces the sign, iteration and interchange steps: write "every step of the paper used as a hypothesis is
test-agnostic; the distinctness-specific steps are replaced by Proposition S, Lemma T and §3.4". Lines 279–280 ("valid for
arbitrary bounded tests or arbitrary lists, so the pattern use is within its stated scope"): replace by H3^int′. Line 70
("Every step's original was read"): except the units-digit forbidden-label case of line 182, which nobody read and which is
false. Line 47 ("the converse fails in general"): "is not claimed" (REF15 §6's point). Lemma F's summary "posterior weight
O(1/b)": add "at linear final depth". Nothing states conjecture 1, EXT′ or EXT-a⁺ without hypotheses; nothing of P15, C1.3
or the readings is restated as new or contradicted (Prop S extends P15's sign identity and says so; Lemma F proves P15 §5's
[J] row "expected harmless"). Line 392–394's judgement that H3^int is "not stronger than H3⁺ in trust" is fair for H3^int′,
not for the list as written (it contained a false display).

**Theorem P16 as it stands [P, conditional; one referee].** Assume:
- H1 (C1.3 §3, any fixed K > 1 + 2.2 ln 2): **open**;
- H2: a lemma of this program, checked once (REF15's wording);
- H3⁺ = H3 (§8 (1), (3a), §10 (2e), (3e), §17 (3)–(6)) + §4 (1)–(2) + §10 (1), (1t): **statements of the paper, each read
  line by line by one reader** (H8, H10, H27; REF15 §1);
- H3^int′ = the paper's lines 117, 71–75, 164 (with the Cauchy step of 170–172), (4) at 216, (5) at 236–240 (family size as
  a parameter), 244, §5 (1) with 266 and 307, §6 (1), §7 (1), each for lists of size ≤ b/20 + 4: **statements of the paper,
  used within their stated scope, each read line by line by one reader** (§7 (1) by three); no new statement.

Then for all sufficiently large b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b); more precisely
Q₁ ≤ (676/625 + o(1))·M₁ and Q₀ ≥ (1 − o(1))·M₀. The threshold is ineffective. The proof is P15's Theorem with EXT′ (C₁ = C₂
= 1) from Theorem E, which rests on Proposition S, Lemmas T, F, Θ (complete proofs) and on Theorem L, Theorem J^R and §4's
window steps, written as a step-by-step correspondence with the paper's §§2–4 and §8 and checked once, by me, with repairs
R1–R7.

**Two sentences for the public record.** "Assuming the open estimate H1, a lemma H2 of this program, and statements of the
outside paper's Sections 2–8 and 10 as written (each read line by line once by this program, not machine-checked), the
paper's own transfer argument, run with the counts of one or two prescribed doubled labels carried as a state, gives the
model count (1 + o(1))·ν for exteriors with one or two repeated labels, and with Theorem P15 this gives conjecture 1 for all
sufficiently large b in its family {2^k : k ≥ 3, 4 ∤ k}, with an ineffective threshold. This pattern argument has been
checked once, step by step against the paper's proof, and H1 is open, so conjecture 1 is not proved."

## 8. What I did not check

- The paper's displays in H3^int′ themselves: I used H8's and H27's re-derivations (I re-read lines 42–254, 256–310, 343–358,
  418–440, 604–726 for scope and wording, not to re-derive §2's mixing, §3's energy, §5's coefficient bounds, §6 or §7).
- H1, H2, C1.3's Theorem C beyond the places P15 changes (REF15 relied on REFEREE-C1H).
- The report's `verify16.py` and `lowpat.c` (not read or run; I checked the quoted numbers 128, 512, 5.00, 9.00 by hand).
- Whether the outside Lean development contains any of these displays.

## 9. Housekeeping

- ivory: one sub-second Python run (`ratios_ref.py`) under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 60 …'`,
  load 0.41 before it; file reads; no compile. Nothing written under /tmp or /dev/shm; the clone was only read.
- M4 (`~/claude/exq-p16ref/`): busy counts 1, 1, 1 (separate calls, read before each start); one process at a time:
  `theta_check.py` (< 1 s), `propS_check.py` (1 s) and its mutation control (< 2 s), `c1count` compile at nice 19, runs at
  b = 8, 16, 32 (14 s). Files left there: the three sources, `c1count`, outputs (copied to `EX/p16-ref/`).
- Nothing of mine is running on either host (checked 17:56 UTC). No subagents; nothing pushed or sent.
- Rules not followed: none.
