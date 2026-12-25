# Referee report on W3/C4-M11.md (Theorem S2: two columns at a prime base give at most 30·b^s prefixes; (S2p); Corollary MF-NF; Proposition U)

Brief: `W3/BRIEF-C4M11-REF.md`. Files: `W3/c4m11-ref/`. M4 folder: `w3-c4m-ref/m11`.

## 0. What I read

- `W3/BRIEF-C4M11-REF.md`: read whole.
- `W3/C4-M11.md` (207 lines): read whole.
- `W3/C4-M10.md`: the dated notes read whole. The rest was compared, by `diff` on ivory, with the public copy
  `~/projects/niceness-conjectures/W3/C4-M10.md` (the state I refereed).
- Not reread in this job, because I refereed them before: `C4-M.md` Lemma 0, `C4-M8.md` Lemma 2C, `C4-M9.md`
  Proposition R9, and `C4-M7.md` C2′.
- `W3/BRIEF-C4M-REF.md`: not reread.
- The author's files in `W3/c4m11/`: not read.

**No finding: no failing step, and no two-column rectangle above 30·b^s.**
- Theorem S2 is proved, with every constant rechecked. The best uniform constant this argument gives is 29.23 (p = 3).
- Step 1 follows from Lemma 0 directly, with the strict inequality; in integer form it gives 2pB − 1 residues.
- My exact count S₂ covered every pair of columns at 23 prime sets (p = 2, s = 2 … 9; p = 3, s = 2 … 6; p = 5, s = 2 … 4;
  p = 7, s = 2, 3; p = 11, 13, 17, 19, 23, s = 2):
  - 0 failures of Theorem S2;
  - S₂ ≤ 1.333·b^s;
  - the largest count/bound is 0.0913 (p = 3, s = 6).
- The Weyl sums, Lemma G and the Fejér step have 0 failures in 11 sets.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Dated notes in C4-M10 (7 insertions, 4 subjects) | Confirmed; nothing else changed (diff with the public copy). |
| Step 1 | Proved from Lemma 0 directly: 2pB − 1 consecutive residues; ‖f − θ₀‖ < 1/B strict. Same as Lemma 2C. |
| Step 2 (Fejér) | Proved: identity, bound on ‖θ‖ ≤ 1/(2K), K = ⌊B/2⌋ ≥ 2, the passage to Σ\|S_h\|. |
| Step 3 (Lemma W2, Lemma Q) | Proved in every case (q′ = 1, 2, blocks, two r per j, residue 0); constants 9 and 6 right. |
| Step 4 (Lemma G) | Proved; γ_p = 1 + p^(−1/2), γ₂ = 1 + √2. |
| Assembly, the number 30 | Right: 26.24 (p = 2), 29.23 (p = 3), 26.21 (p ≥ 5). Best uniform constant 29.23. |
| Corollary S2p, Corollary MF-NF | Proved (the last form uses c₀ ≥ 2/15). |
| Lemma V, Proposition U, 124.2 | Proved. |
| [C] tests | Confirmed: 0 failures; largest S₂/bound 0.0913; S₂ ≤ 1.333·b^s; the true largest two-column \|X\| ≤ 0.333·b^s. |

## 2. The notes in C4-M10

`diff` of the public copy against the current file shows seven insertions, each one bracketed note dated
"2026-12-25 15:16 UTC", and no other change. They cover the four subjects the author lists:
- Lemma T3's sign (line 158);
- C ≥ 0.46027 (lines 42 and 131);
- the (MC) groups 15 × 2 and 16 × 2 (lines 52 and 243);
- Theorem F3 (d) for B < 27b (lines 37 and 122).

Each says what my report says. **Confirmed.**

## 3. The proofs, step by step

**Step 1, derived from the pinned definition (without Lemma 2C).**
- Let y < y′ be columns of a (W\*) rectangle at e = 1. For each column, w(x, y) = ⌊(n³ mod NB)/N⌋ = v_y is constant on X.
  So Z = n³ mod NB lies in [v_yN, (v_y + 1)N).
- H_y(x) = (Z − y³)/B is an integer (n³ − y³ = B·T). It lies in [(v_yN − y³)/B, ((v_y + 1)N − y³)/B), a half-open interval of
  length N/B = U. So H_y(x) ∈ {L_y, …, L_y + U − 1}: exactly U consecutive integers, with L_y the least integer ≥ the left end.
- Hence D(x) = H_y′(x) − H_y(x) ∈ [L_y′ − L_y − U + 1, L_y′ − L_y + U − 1], a set of 2U − 1 consecutive integers. In real
  terms: the open interval (c − U, c + U), c = L_y′ − L_y, of length 2U.
- And H ≡ T (mod N) with T(x, y′) − T(x, y) = 3Bx²δ + 3x(y′² − y²) = 3δx(Bx + σ) = g(x). So D(x) ≡ g(x) (mod N).
- **So g(x) mod pB² lies in a set of 2U − 1 = 2pB − 1 consecutive residues, i.e. in one open arc of length 2pB, for all
  x ∈ X.**
- Dividing by N: ‖f(x) − θ₀‖ ≤ (U − 1)/N < 1/B with θ₀ = c/N. **The inequality is strict.** It even holds with
  (U − 1)/N = 1/B − 1/N.
- This is exactly Lemma 2C of [M8] ("D(x) lies in one open interval of length 2U"), with the integer refinement 2U − 1.
  My program checks it on every joint window class of every pair of columns (§4).
- q = pB/gcd(3δ, pB) is the reduced denominator of α₂ = 3δ/(pB). Since v = v_p(δ) ≤ s − 1:
  - p ≠ 3: q = p^(s+1−v) ≥ p²;
  - p = 3: gcd(3δ, 3^(s+1)) = 3^(v+1), so q = 3^(s−v) ≥ 3.
  - **Right.**
- No fibre condition is used.

**Step 2 (Fejér).**
- The identity F_K(θ) = Σ_{|h|<K}(1 − |h|/K)e(hθ) = (1/K)|Σ_{j<K}e(jθ)|² = (sin πKθ)²/(K sin²πθ) is standard. **Right.**
- The lower bound on 0 < ‖θ‖ ≤ 1/(2K): πK‖θ‖ ≤ π/2 gives sin ≥ 2K‖θ‖, and sin π‖θ‖ ≤ π‖θ‖. At θ ∈ ℤ, F = K ≥ 4K/π².
  **Right**, with the range closed at 1/(2K).
- With K = ⌊B/2⌋ (≥ 2 as B ≥ 4 for s ≥ 2), 1/B ≤ 1/(2K), so every x ∈ X is in range.
- The passage to the sum:
  - |X| ≤ (π²/(4K))Σ_{x∈I}F_K(f(x) − θ₀), because F ≥ 0 on I ∖ X;
  - the h = 0 term is N_x;
  - the weights 1 − |h|/K ≤ 1;
  - |e(−hθ₀)| = 1;
  - S_{−h} = conj(S_h) gives the factor 2.
  - **Right.**

**Step 3 (Lemma W2).**
- (i) The differencing identity, with x′ = x + d. h(f(x + d) − f(x)) = 2hα₂dx + h(α₂d² + α₁d) is linear in x.
  - The d and −d terms are conjugate, and the d = 0 term is N_x.
  - J_d has N_x − d integers.
  - **Right.**
- (ii) For θ ∉ ℤ, |Σ_J e(θx)| = |sin π|J|θ|/|sin πθ| ≤ 1/sin π‖θ‖ ≤ 1/(2‖θ‖), using sin πt ≥ 2t on [0, 1/2]. **Right.**
- The reduced form: 2hα₂ = 2ha/q, and gcd(2ha, q) = gcd(2h, q) because gcd(a, q) = 1. So q′_h = q/gcd(2h, q). **Right.**
- (iii) **Lemma Q.**
  - Blocks of q′ consecutive d have distinct residues da′ mod q′, and partial blocks too. The number of blocks is
    ⌈M/q′⌉ ≤ M/q′ + 1.
  - In a block, the residue 0 (at most one d) contributes ≤ N_x.
  - Each residue r ≠ 0 contributes 1/(2‖r/q′‖) = q′/(2 min(r, q′ − r)). Each j ≤ ⌊q′/2⌋ is min(r, q′ − r) for at most
    two r. So the block total is ≤ q′Σ_{j≤⌊q′/2⌋}1/j ≤ q′(1 + ln(q′/2)) ≤ q′(1 + ln q′).
  - q′ = 1: every d is the residue 0, the blocks have one d each, total M·N_x ≤ (M + 1)(N_x + 1). **Right.**
  - q′ = 2: r = 1 contributes 1 ≤ 2(1 + ln 2). **Right.**
  - **Lemma Q is right in every case.**
- (iv) The constants.
  - N_x + 2(N_x/q′ + 1)(N_x + q′(1 + λ)) = 2N_x²/q′ + N_x(5 + 2λ) + 2q′(1 + λ). I recomputed it.
  - q′ ≤ q ≤ pB and N_x = (p − 1)B ≥ pB/2 give 2q′(1 + λ) ≤ 4N_x(1 + λ). Total: N_x(9 + 6λ).
  - λ = ln q′ ≤ ln pB.
  - **The constants 9 and 6 are right.** The only uses of p prime here are q ≤ pB (true at any base) and N_x ≥ pB/2 (true
    for p ≥ 2).

**Step 4 (Lemma G).**
- For p odd, gcd(2h, p^m) = gcd(h, p^m). √gcd(h, p^m) = p^(min(v_p(h), m)/2) telescopes to
  1 + Σ_{j=1}^{m}[p^j | h](p^(j/2) − p^((j−1)/2)).
- The count of multiples is ≤ H/p^j, with non-negative terms.
- Σ_{j≥1}p^(−j)(p^(j/2) − p^((j−1)/2)) = (1 − p^(−1/2))Σ_{j≥1}p^(−j/2) = p^(−1/2). So γ_p = 1 + p^(−1/2). **Right.**
- p = 2: gcd(2h, 2^m) = 2^(min(v₂(h)+1, m)) ≤ 2·gcd(h, 2^m), so γ₂ = √2(1 + 2^(−1/2)) = 1 + √2. **Right.**

**The assembly.**
- |S_h| ≤ √2·N_x/√q′_h + √(N_x(9 + 6 ln pB)), by √(a + b) ≤ √a + √b.
- Σ_{h<K} 1/√q′_h = q^(−1/2)Σ_h √gcd(2h, q) ≤ γ_p(K − 1)/√q.
- (K − 1)/K < 1. **The first and second forms are right.**
- The uniform cases. I recomputed every number:
  - N_x/K ≤ 2(p − 1)B/(B − 1). This decreases in B, so it is ≤ 2p²/(p + 1) at B ≥ p² (the only use of s ≥ 2 besides
    q ≥ p²), and that is ≤ (2/(p + 1))·B. This gives 2/3, 1/2 and 1/3 of B at p = 2, 3, ≥ 5.
  - Main term:
    - p = 2: 2√2(1 + √2)·(1/2) = 2 + √2 = 3.414;
    - p ≥ 5: 2√2(1 + 5^(−1/2)) = 4.093, using (p − 1)/p < 1;
    - p = 3: 2√2(1 + 3^(−1/2))·2/√3 = 5.151.
  - Error term: the factor 2√(p(9 + 6(s + 1)ln p)/p^s).
    - At (2, 2) it is 6.554, and at (3, 2) it is 6.194.
    - It decreases in s: the ratio of consecutive values is < 1 for every p ≥ 2.
    - At s = 2 it decreases in p ≥ 2: d/dp of (9 + 18 ln p)/p is (9 − 18 ln p)/p² < 0. So 6.194 bounds every p ≥ 3.
  - "Largest at (2, 2)" is said of the error factor alone, and it is right.
  - The totals, times π²/4:
    - p = 2: (0.667 + 3.414 + 6.554) × 2.4674 = 26.24;
    - p = 3: (0.5 + 5.151 + 6.194) × 2.4674 = 29.23;
    - p ≥ 5: (0.333 + 4.093 + 6.194) × 2.4674 = 26.21.
  - **The largest total is at p = 3 (29.23), so 30 is right.**
  - **The best uniform constant the argument gives is 29.23**, attained only as a bound at p = 3, s = 2.
  - Per prime: 26.24 (p = 2), 29.23 (p = 3), and for p ≥ 5 a value that falls towards π²/4·2√2 = 6.98 as p and s grow,
    because the error term becomes o(B).
- **Theorem S2 is proved.**

**Corollary S2p.** 30·b^s ≤ 30·b^(s+1/3). Every rectangle with |Y| ≥ 2 has two columns. **Right.**

**Corollary MF-NF.**
- Proposition R9 (b = p prime, s ≥ 2) needs (NF) with c₀, and (S2p) for rectangles meeting two fibres with
  2 ≤ |Y| ≤ c₀.
- |X| = 2 gives 2|Y|. For |X| ≥ 3, |Y| ≤ c₀ and |X| ≤ 30·b^s, so |X||Y| ≤ 30c₀·b^s.
- One fibre: Theorem F1 (a) with c ≤ 3, giving 6|Y| + (102 + 264.6b^(1/3))·b^s. **Right.**
- The final form (2 + 30c₀ + 102 + 264.6b^(1/3))·b^s needs 6|Y| ≤ (2 + 30c₀)·b^s, i.e. c₀ ≥ 2/15. That holds for every
  meaningful c₀ ≥ 1, since a triple meeting two fibres can have a common column. A tidier form is
  max(30c₀, 108 + 264.6b^(1/3))·b^s. **Right** as a bound.

**Proposition U.**
- Lemma V: if w = min v_p(y_i − y_j), then all differences are divisible by p^w, so all columns lie in one class mod
  p^w. Hence k ≤ B/p^w, and w ≤ s − 1. **Right.**
- (a) Theorem S2 for the pair with v = w:
  - p ≠ 3: N_x/√q = (p − 1)√(B·p^w/p) ≤ (p − 1)B/√(p·max(p, k)), because p^w ≤ B/max(p, k).
  - p = 3: N_x/√q = 2√(B·3^w) ≤ 2B/√max(3, k).
  - **Right.** So is the O-form for w = 0.
- (b) X splits into its ≤ p classes mod p. Each class part with the same Y is a one-class (W\*) rectangle at
  b = p^1, s ≥ 2, which is exactly Theorem C2′'s hypothesis. **Right.**
- (c) 2p|Y| ≤ 2p·b^s. So 36p + 88.2p^(4/3) ≤ (36 + 88.2)p^(4/3) = 124.2·p^(4/3), using p ≤ p^(4/3). **Right.**

**Not proved, as stated by the author:** the pair count (§3: Lemma Q needs q′ ≲ the number of terms squared; here the
denominator is pB² > B²), the two-phase reading [J], and the composite-base remarks [J].

## 4. Tests

My programs, my own, run on the M4:
- **`s2.c`:** for every pair of columns, Step 1 on every joint window class (D ≡ g mod N, spread ≤ 2U − 2), the exact
  arc count S₂ (2U − 1 consecutive residues) against Theorem S2's first form and against 30·b^s, by v, with two mutants,
  and the true largest two-column class.
- **`wl.c`:** Lemma W2 for every h < K, using exact integer phases and floating sums with a margin of 10⁻⁶ relative;
  the majorant (π²/(4K))(N_x + 2Σ\|S_h\|) against the arc count; Lemma G for every H < K; the Fejér step at sampled x₀;
  one mutant each.

**Results (`runA.out`, `runB.out`; all sets finished).**

**Step 1 on every joint class of every pair** (23 sets): 0 failures of "D ≡ g (mod N) and max D − min D ≤ 2U − 2". The
mutant "spread ≤ U − 1" fails in 21 of 23 sets; it holds only at (2, 2) and (2, 3).

**Theorem S2 against the exact count S₂, by v = v_p(δ)** (every pair; S₂ as a multiple of b^s; the largest S₂/bound in
brackets):

| set | v = 0 | v = 1 | … | v = s − 1 | largest S₂/bound | true largest two-column \|X\| |
|---|---|---|---|---|---|---|
| p = 2, s = 2 … 9 | 0.75 … 0.039 | | falls, then rises | **0.500** (1.000 at s = 2) | 0.040 … 0.090 | **0.125·b^s** (s ≥ 5), at columns {0, B/2} |
| p = 3, s = 2 | 1.111 | 1.333 | | 1.333 | 0.069 | 0.333·b^s |
| p = 3, s = 3 | 0.593 | 0.667 | | **1.333** | 0.068 | 0.222·b^s |
| p = 3, s = 4 | 0.272 | 0.444 | 0.667 | **1.333** | 0.077 | 0.222·b^s |
| p = 3, s = 5 | 0.165 | 0.222 | 0.444, 0.667 | **1.333** | 0.085 | 0.222·b^s |
| p = 3, s = 6 | 0.080 | 0.148 | 0.222, 0.444, 0.667 | **1.333** | **0.0913** | 0.222·b^s |
| p = 5, s = 2, 3, 4 | 0.800, 0.248, 0.083 | | | **1.120, 0.800, 0.800** | 0.058, 0.057, 0.072 | 0.240, 0.104, 0.042·b^s |
| p = 7, s = 2, 3 | 0.612, 0.178 | | | **1.102, 0.857** | 0.057, 0.065 | 0.306, 0.102·b^s |
| p = 11, 13, 17, 19, 23 (s = 2) | 0.39, 0.34, 0.26, 0.23, 0.19 | | | **1.074, 1.065, 1.052, 1.047, 1.040** | 0.058 … 0.064 | 0.149, 0.160, 0.042, 0.067, 0.062·b^s |

- **The order b^s is attained by S₂ at v = s − 1** in every set: 0.5·b^s (p = 2), 4/3·b^s (p = 3), 0.8–1.12·b^s (p ≥ 5).
  At each step down in v it falls roughly by √p, as the main term p^((s+1+v)/2) says.
- **The true largest two-column |X|** (the largest joint window class over all pairs, i.e. the largest rectangle with
  |Y| ≥ 2) is far below S₂:
  - ≤ 0.333·b^s everywhere;
  - of order b^s only at p = 2 (0.125·b^s, at the columns {0, B/2}) and p = 3 (0.222·b^s, at {0, B/3});
  - both of those contain the column 0, so they are one-fibre rectangles (Corollary W0);
  - at p ≥ 5 it falls with s (p = 5: 0.240, 0.104, 0.042).
- So the proved constant is 11 to 25 times above S₂, and S₂ is itself far above the true rectangles.

**p = 3 separately.** q = 3^(s−v) ≥ 3, as the author says. At v = s − 1 (q = 3) S₂ = 4/3·b^s exactly at every s = 2 … 6.
This is the largest S₂ of all sets. Against the bound, 0.069 … 0.091: the p = 3 case is the tightest, as the constants
predict (29.23 there).

**Mutants of Theorem S2:**
- "S₂ ≤ N_x/√q" (main term, constant 1) fails in every set, from 5 to 4,230 pairs.
- "S₂ ≤ (π²/4)(N_x/K + 2√2γ_pN_x/√q)" (without the error term) **never fails**. So the error term is not needed by the data
  in these sets. That makes it a non-failing mutant, which I report as such.

**Lemma W2, the majorant, Lemma G and the Fejér step** (`wl`; p = 2: s = 2, 4, 6; p = 3: s = 2, 3, 4; p = 5: s = 2, 3; p = 7, 11, 13:
s = 2; every δ, σ in steps, every h < K):
- **Lemma W2:** 0 failures in up to 63,960 (δ, σ, h) cases per set. The largest |S_h|²/bound is 0.44 (p = 3, s = 4).
  - The phases h·g(x) mod N are exact integers. The floating sums of N_x ≤ 2028 unit vectors have an error below 10⁻¹¹
    in |S_h|², and the test allows a relative margin of 10⁻⁶. Since every ratio is ≤ 0.44, the margin never mattered.
  - The mutant "without the error term" fails in 7 of 11 sets. It does **not** fail at the p = 3 sets or at (2, 2).
- **The majorant** (π²/(4K))(N_x + 2Σ|S_h|) ≥ the arc count: 0 failures (largest ratio 0.41).
- **Lemma G** for every H < K and every q: 0 failures. The mutant γ = 1 fails in every set.
- **The Fejér step** at x₀ every 1 to 11 prefixes: 0 failures (largest count/majorant 0.65). The mutant (range 2/B) fails
  in every set.

## 5. My opinion: does the count use that b is prime?

**My opinion.**
- Steps 1–3 do not use that b is prime:
  - Step 1 is Lemma 0 and the column difference, true at every base;
  - Step 2 is analysis;
  - Step 3 uses only q′ ≤ bB and N_x = (b − 1)B ≥ bB/2, true at every b ≥ 2.
- Primality enters in two places only:
  - in Lemma G (q a prime power; it extends by multiplicativity with the factor ∏_{p|q}(1 + p^(−1/2)), times √2 if 2 | q);
  - in the lower bound q ≥ p², which turns N_x/√q into O(b^s).
- At a composite base with g := gcd(3δ, bB), q = bB/g, and the main term is N_x/√q ≈ b·B·√(g/(bB)) = √(b·g·B). It is
  ≤ C·b^s exactly when g ≤ C²B/b.
- So the same count bounds every two-column rectangle whose columns differ by a δ with gcd(3δ, bB) ≲ B/b. It says nothing
  useful for δ = kB/t with t small. Those are the pairs of the t = 3 family (δ = B/3) and of the second family
  (δ = 2kB/9), and both have |X| ≈ b^s·(constant) anyway.
- This agrees with the author's [J] of §3.

## 6. What the record may state

- **Theorem S2 is proved:** at a prime base b = p with s ≥ 2, every (W\*) rectangle at e = 1 with two columns y < y′ has
  |X| ≤ (π²/4)(N_x/K + 2√2·γ_p·N_x/√q + 2√(N_x(9 + 6 ln pB))) ≤ 29.23·b^s ≤ 30·b^s. Here q = pB/gcd(3δ, pB),
  N_x = (p − 1)B, K = ⌊B/2⌋, and there is no hypothesis on fibres.
- Its Step 1 follows directly from Lemma 0. In integer form, g(x) mod pB² lies in 2pB − 1 consecutive residues.
- **(S2p) holds**, with b^s in place of b^(s+1/3).
- **Corollary MF-NF:** at prime bases with s ≥ 2, (NF) with c₀ alone gives |X||Y| ≤ max(2|Y|, 30c₀·b^s) for rectangles
  meeting two fibres, and the size bound for all rectangles with both sides ≥ 2.
- **Proposition U** (unconditional, prime bases, s ≥ 2): |X||Y| ≤ min(30|Y|, 2p|Y|/b^s + 34p + 88.2p^(4/3))·b^s
  ≤ 124.2·b^(s+4/3).
- The best uniform constant of this argument is 29.23, reached at p = 3 by the term 2√2·γ₃·2/√3.
- The final form of Corollary MF-NF needs c₀ ≥ 2/15, which every meaningful c₀ ≥ 1 satisfies.
- [C] Against the exact two-column count S₂ at 23 prime sets (p ≤ 23): 0 failures, count/bound ≤ 0.0913. S₂ reaches
  order b^s (≤ 4/3·b^s) exactly at v = v_p(δ) = s − 1, while the true largest two-column rectangle is ≤ 0.333·b^s.
- Open: (NF); the pair count; composite bases.

## 7. Not covered; slips; what runs

**Not covered.**
- Proofs of (NF) and of the pair count (not my task).
- The [J] remarks of §3 (two phases, composite bases), beyond my opinion paragraph.
- Exact counts at p ≥ 29, or s beyond the sets listed.
- The author's `W3/c4m11/` files: not read.

**Slips.**
- One of my mutants (Theorem S2 without its error term) does not fail in range; I report it as such.
- Nothing else: nothing was copied to the M4 from outside the program directory, and nothing was computed on ivory.
- I looked once at each run, at 15:48:39 UTC, after both due times. Both had finished.

**What runs.**
- runA (driver 57244) and runB (driver 57245): program PIDs are in `runA.pids` and `runB.pids`.
- **Nothing of mine runs.** At 15:48:53 UTC, `ps -p` over all 38 recorded PIDs found none.
