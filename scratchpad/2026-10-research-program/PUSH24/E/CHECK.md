# CHECK of PUSH24/E/PROOF.md (Line E: the edge model as a theorem)

An independent reader checked this file on 2026-12-12 between 02:33 and 02:55 UTC. I did not write PROOF.md and I did not edit it. I read
PROOF.md §0–§10, SKETCH.md, LOG.md, check.py and its output, the probes, and `LEAN610/BLUEPRINT-6.md` §2 and §4
(D1–D4). I took the following as given, as the brief allows: `es_chain` (D2), (F0)–(F8) (D3), and D4.1, D4.2, D4.5 and D4.6.
My experiments are in `PUSH24/E/check2/`. Each one is run with `nice -n 19 timeout 300 python3 -I <script>`, and its output is saved beside it.

## Verdict

| theorem | verdict |
|---|---|
| E1 (one exceptional set E with #E < b^(λ−σ); every low part outside E, every H, every J with #J ≤ j, every v) | **sound** |
| E2 (factorial moments within 8e^(2q)·b^(q−ρ); the LLN for distinct values; the CLT reduced to the model) | **sound** (the LLN stands as stated) |
| E3 (the middle is uniform conditionally on any event in (H, n mod b^s), plus the term P(n ∉ R given 𝓔)) | **sound** |

I found **no ERROR**. There are two GAPs, both with a repair given below, and seven SLIPs. Nothing in the conclusions changes.

## Theorem E1, step by step

**Restated, with the quantifiers in order.** Take any j, ρ ≥ 1, σ ≥ 0 and h ≥ 0, and any b satisfying (S). Then there is a set E of residues mod b^λ,
built from (b, j, ρ, σ) alone, with #E < b^(λ−σ). Now take any admissible s, any H ≥ 0, any a < b^s with a mod b^λ ∉ E, any J ⊂ 𝓜(s, m)
with 1 ≤ #J ≤ j, and any v. Then the pattern count over x < X is X·b^(−#J)·(1 ± 2b^(−ρ)).

- **§1.1 Lemma 1.1** (I_b is an interval with four shapes): correct. Lemma 1.2: correct. Each of the four intervals has length at least b^(1/3) − 1, and I checked the case b = 64 for τ = 1, 2.
- **§1.3 (a)–(d)**: correct. In (a), L ≥ (b−1)/5, κ ≤ W and 60j + 246 ≤ 2W, and 127W ≤ 2W·log₂ b because log₂ b ≥ 100. (c) matches N8.
- **§2 Lemma P**: correct. (i) holds: γ₃M₃ = Σ h_i·b^(3s+3T−κ−2−t_i). (ii) holds: Q₃²γ₂M₂ = Q₃²·Σ h_i·b^(2s+2T−κ−2−t_i) + 3n₀Q₃z·b^(2T−κ−1−s), and 2T−κ−1−s ≥ T+λ−1.
  The bounds C·M₃ < X³, C·M₂ < X² and C·M₁ ≤ b^(κ+s+λ−1) < b^T all hold.
  - Case μ ≥ 2s+λ never used coprimality.
  - In case μ < 2s+λ the factor n₀ is now kept. This is the only place D4.4 divided by n₀.
  - Res⁺ depends only on n₀ mod b^λ, because it is a polynomial congruence.
  - **The change is necessary, and Res⁺ is enough** (X1). Take b = 7, s = 3, λ = 2, n₀ = 7³·5 and h = 1 at (2, 5). Then |S| = X exactly. The old Res fails for every Q < b^λ, but Res⁺ holds with Q = 1. So D4.4 with the hypothesis gcd(n₀, b) = 1 simply deleted is false.
- **§3 Lemma C**:
  - (i) is correct (D4.6 (a), (b), (c)).
  - (ii) is correct. Write a = g·a₁ with gcd(a₁, M/g) = 1. Then M | Q·g·a₁·f ⇔ M′ | Q·a₁·f ⇒ M′ | Q·f, and D4.6(a) at modulus M′ gives the count. The bound gcd(N, M′) ≤ gcd(N, M) holds.
  - a = 0 has gcd(0, M) = M > G₀, so it never reaches (ii).
- **Lemma R**: correct. Π_b ≤ (2+√2)^ω(b) ≤ b^1.7716, using 2^ω(b) ≤ b. The two Rankin bounds are correct, and a = 0 is counted once, as a multiple of g = b^λ.
- **Proposition X**: correct. See "union bound" below.
- **§4 E1 proof**: correct.
  - Admissibility gives T ≥ s+λ+κ.
  - Every position of 𝓜 satisfies s+λ ≤ t, t+κ+2 ≤ e·m and t+1 ≤ b.
  - The error is X·(δ·Σ Wt + Σ_J resW⁺_J) ≤ X·(b^(−3j−ρ+2#J) + b^(−j−ρ)) ≤ 2X·b^(−#J−ρ).
  - H is arbitrary, because Lemma P takes any n₀.
- **Corollary E1.1**: correct. b^λ | b^s, so every full block contains each residue class mod b^λ exactly b^(s−λ)·X times.
- **Remark E1.3**: correct in substance. One mis-statement: S1.

### The points the brief asked about

1. **Union bound over all J and all 𝐡 (no hidden "on average").** E_res is defined by the *sum* Σ_{J∈𝒥} resW⁺_J(a′), over every J ⊂ {2,3}×[0, b) with #J ≤ j.
   - The count: #𝒥 ≤ 2(2b)^j, Σ_𝐡 Wt ≤ b^(2j), Σ_{Q ≤ b^κ} Q ≤ b^(2κ), the Lemma C/R factor is 6b²·2^(−λ/4), and the Markov factor is b^(j+ρ).
   - These multiply to 12·2^j·b^(4j+ρ+2κ+2)·b^λ·2^(−λ/4). With 2^(λ/4) = 2^(W(ℓ+1)+j+4) > b^W·2^(j+4) and W = 4j+ρ+2κ+σ+3, this gives #E_res < 0.75·b^(λ−σ−1).
   - The exponent identity is linear in j, so it holds for **every** j, with no separate numeric check needed. #E_gcd ≤ b^(λ+1.78)·2^(−λ/4) < b^(λ−σ−1).
   - **Confirmed: #E < 1.75·b^(λ−σ−1)**. That is a proportion below 1.75·b^(−σ−1), one factor of b better than the b^(−σ) claimed.
   - E does not depend on s, H, J, v or h: Res⁺ involves only 𝐡, the positions, λ and κ.
2. **Lemmas used in a stronger form than stated.** Lemma P uses D4.1 and D4.2, and Proposition X uses D4.5, outside D4's stated setting (n₀ coprime to b; good positions). Their proofs do not use either hypothesis. This is GAP G1.
3. **How the bound depends on #J.** κ depends only on δ = b^(−d) (es_chain gives Q ≤ 2^68·δ^(−22)), not on #J. The ℓ¹ norm is b^(2#J) by (F8), which needs t+1 ≤ b, and that holds by 1.3(b). With d = 3j+ρ, δ·b^(2#J) ≤ b^(−#J−ρ). They combine as claimed.
4. **Degeneracies without coprimality.**
   - If b^t | a with t ≤ λ, the fibre is constant only at positions below s+t, which lie outside 𝓜.
   - The cube's linear term 3n₀²x·b^s gives constancy at (3, s+λ) once b^(λ/2+1) | a. Such an a has gcd(a, b^λ) > 2^(λ/2) = G₀, so it is in E_gcd.
   - In general, a ∉ E_gcd means v_p(a) ≤ λ/(2·log₂ p) for every p | b. Then v_p(2a) and v_p(3a²) are at most λ·v_p(b), including p = 2 and p = 3 (for λ ≥ 3), so gcd(2a, b^∞) and gcd(3a², b^∞) divide b^λ.
   - X3a confirms this exactly: every a with gcd(a, b^λ) ≤ G₀ gives exactly uniform single digits throughout the linear regime s+λ ≤ t < 2s, for b = 6, 8, 10, 12 (about 2,400 tests, 0 non-uniform).
   - E_gcd alone is **not** enough. X3b: b = 7, a = 115, gcd(a, b^λ) = 1. The pair (2,6), (3,6) hits only 14 of the 49 cells, with χ²/df = 195. Res⁺ with Q = 1 catches it, for 𝐡 = (1, −1) with Wt = 0.019. A comparison a = 100 gives χ²/df = 1.75 and is not resonant.
   - So E_res does real work, and the definition handles it.
5. **The range of j.** It comes from one requirement only: s = λ must be admissible (3λ + κ ≤ m, with λ ≈ 640·j·log₂ b and m ≈ b/5). (S) is a sufficient form of this.
   - X4: j_max(S) = b/(10,240·log₂ b) exactly, as claimed (1.238·10²⁴ at b = 2^100). Admissibility alone allows about 6 % more.
   - At j_max the edge is about a quarter of all digits: g/b = 0.747 at s = λ. See S6.
6. **Positions near the boundaries.** s+λ and e·m−κ−2 are exactly the limits in Lemma P's hypotheses (μ ≥ s+λ+1; t+κ+2 ≤ e(s+T)). Nothing is off by one.

## Theorem E2, step by step

**Restated.** Fix q ≥ 1, and set K = ⌈e²q + ρ·ln b⌉ with j ≥ 2K−1. For each A ⊂ ℕ and each fibre (H, a ∉ E), the fibre average of (N_A)_q is within
8e^(2q)·b^(q−ρ) of its value for g independent uniform digits. Consequences:
- The LLN with ρ = 2: |D_all − (1−1/e)·b| ≤ t√b + 2(b−g) + 1, for all of R outside a proportion 2/t².
- Moment transfer when σ_A² ≥ cb.
- The CLT, conditional on the model's moment CLT.

- **Lemma B**: correct. The one-variable step uses C(Z−1, K−1) ≤ C(Z, K), which is true when Z ≥ K and when both sides are 0. Vandermonde and C(Y,y)·C(Y−y,κ) = C(y+κ,y)·C(Y,y+κ) complete it.
- **Lemma F**: correct. The v_i are distinct, so the subsets J_i are disjoint, and there are g!/(m!(g−M)!) of them. Each one is a pattern on M ≤ j positions of 𝓜, so E1 applies.
- **Lemma M1**: correct. The mixed moments have order |y|+k ≤ |y|+K′ ≤ j, and Σ_{|κ|=k} 1/κ! = q^k/k!. The constant (2+2b^(−ρ)) ≤ 3 is fine.
- **Lemma M2**: correct.
- **Proposition M**: correct.
  - The y with |y| < K need |y|+K ≤ 2K−1 ≤ j. This is exactly where the condition **j ≥ 2K−1** is used, and it is the right condition.
  - q^K/K! ≤ (eq/K)^K ≤ e^(−K) ≤ b^(−ρ) (X5c: no violation for q ≤ 10⁵ and ρ ≤ 1000).
  - 2e^(2q) + 3e^q + 3 ≤ 8e^(2q).
  - There are (b)_q ≤ b^q tuples V.
  - The extra I_b term is correct (and conservative).
- **Corollary 6.1 (LLN)**: correct.
  - j = 2⌈2e² + 2 ln b⌉ ≥ 2K−1 for q = 1, 2.
  - ε₁ ≤ 8e²/b and ε₂ ≤ 8e⁴.
  - μ₂ ≤ μ²: X5a, exact over 2 ≤ g ≤ b ≤ 200, 0 violations.
  - E_x(N₀−μ)² ≤ 2b on every fibre.
  - D_mid ≤ D_all ≤ D_mid + (b−g). This counts exactly the b digits of n², n³, because ℓ₂ + ℓ₃ = b on I_b and every middle position lies below the lengths.
  - |μ − b/e| ≤ 1 + (b−g) (X5a).
  - **All uncovered positions are in b−g = 2s + 2λ + 2κ + 5h + O(1)**: the low block, the buffer of λ, and the top κ + 2h (for n²) and κ + 3h (for n³).
  - **The LLN stands as stated.** One proviso: the error is O(t√b + log² b) only for σ, h = O(log b) (S5).
- **Corollary 6.2**: correct. It uses Stirling numbers, binomial expansion with 0 ≤ μ ≤ b, B_l ≤ B_i and e^(2l) ≤ e^(2i). The CLT transfer is correct as a conditional statement, with ρ(b) → ∞, j(b) ≥ 2(e²q₀ + ρ·ln b) eventually for each q₀, and σ ≥ 1.

## Theorem E3, step by step

**Restated.** Let 𝓔 ⊂ I_b be any event that is a function of (H, n mod b^s). For J ⊂ 𝓜 with #J ≤ j, and any v, the conditional pattern probability is within
2b^(−#J−ρ) + P(n ∉ R given 𝓔) of b^(−#J).

- **Proof**: correct. 𝓔 ∩ R is a union of whole fibres, and the remainder deviates by at most its conditional mass, since max(b^(−#J), 1 − b^(−#J)) ≤ 1.
- **The example showing the last term is needed** (𝓔 = {b^(2λ+2) | n²}, s ≥ 2λ+2): correct. v_p(n) ≥ (λ+1)·v_p(b) for every p, so b^(λ+1) | a, and r = λ+1 ≤ s.
- **Proposition E3.2**: correct. Since m ≥ s+1 and s ≥ 1, n² ≡ a² + 2ax·b^s (mod b^(s+1)).
- **Corollary E3.3**: correct. 𝓛 is an interval of integers, at most two of its level-m′ blocks are partial, and those blocks are full blocks of I_b. Its constant 4·b^(m′) is conservative (2·b^(m′) suffices).

## Findings by severity

### ERROR
None.

### GAP
- **G1 (§2 Lemma P, line 130; §3 Proposition X, line 170).** D4.1 and D4.2 are cited with n₀ not coprime to b, and D4.5 is cited for J at arbitrary positions t ∈ [0, b), not only good ones. In BLUEPRINT-6 §4 all three are stated inside D4's setting, which assumes "n₀ coprime to b" and "every position good".
  - **Repair:** none of the three proofs uses either hypothesis. D4.1 is a ring identity. D4.2 uses only that h_i ≠ 0 ⇒ t_i + 1 ≤ μ; the claim μ ≥ s+λ+1 does use goodness, but Lemma P has it. D4.5 uses injectivity and (F5).
  - The blueprint's own D4.8 already applies D4.5 and D4.7 to J at arbitrary positions, so this is consistent with the checked design.
  - A formaliser must state `numE_not_dvd` and `numE_spec` without coprimality or goodness hypotheses (or check that the Lean versions have none).
- **G2 (§6.1, lines 292–293: "the same argument gives N_r = b·e^−1/r! + O_P(√b)").** The argument for N₀ used μ₂ ≤ μ², which is not shown for r ≥ 1.
  - **Repair:** Efron–Stein (moving one ball changes N_A by at most 2) gives Var_mod(N_A) ≤ 2g ≤ 2b for every A. Then E_x(N_A − μ_A)² ≤ Var_mod + O(1) ≤ 3b, and Chebyshev applies, with 3/t² in place of 2/t².
  - Numerically, μ₂ ≤ μ² does hold for r ≤ 3 at b ∈ {10, 50, 200, 1000} (X5b), and Var/b ≈ 0.233, 0.116, 0.043 for r = 1, 2, 3.

### SLIP
- **S1 (§4 Remark E1.3, lines 210–212).** "With r = λ+1 the middle position (2, s+λ) is constant" needs r ≤ s, so s ≥ λ+1.
  - At s = λ, the condition b^(λ+1) | a forces a = 0, and digit (2, 2λ) is x² + 2H·x·b^(m−s) mod b, which is not constant. X6 (b = 7): the histogram is [2401, 4802, 4802, 0, 4802, 0, 0].
  - It is still non-uniform, so "E1 fails for a ≡ 0" survives. Same for §7 line 346.
- **S2 (§6.3, line 316).** "q up to ≈ b/(2.4·10⁵·log₂ b)": j_max/(2e²) is b/(1.51·10⁵·log₂ b) (X5d). The value is understated and harmless.
- **S3 (§0, lines 58–59).** "every normalised moment … of N_A … up to O_{q₀}(b^(q₀/2−ρ))" leaves out Corollary 6.2's hypothesis σ_A² ≥ c·b. The constant depends on c.
- **S4 (§8 item 2, line 371).** The top cut is κ + 2h + O(1) positions of n² and κ + 3h + O(1) of n³, not "κ + 2h + O(1)" overall. §0's count 2κ + 5h is right.
- **S5 (§0 line 58, §6.1 line 278).** "Any σ, h" together with "λ = O(log² b)": λ contains 4σ(ℓ+1), and the edge term contains 5h. The LLN error is O(t√b + log² b) only for σ, h = O(log b), and (S) must still hold.
- **S6 (§4 Remark E1.2, line 206).** "The middle still all but O(j log b) positions" is true, but at j_max the edge 4λ + 2κ ≈ 2,560·j·log₂ b is about 0.25·b. X4: g/b = 0.747 at s = λ for b = 2^100 … 2^200.
- **S7 (§0 line 41).** "The set built for j serves every j′ ≤ j" holds only with 𝓜 defined by j's λ and κ. The positions in [s+λ_{j′}, s+λ_j) that j′'s own theorem covers are not covered by E_j. Nothing uses this.

### Test-quality notes (not proof defects)
- check.py §6 ("Prop M toy") cannot fail. Its bounds (13–281,808) are at least the trivial range (b)_q of (N_A)_q at those sizes. The per-y M1 test in the same section *is* meaningful.
- check.py §1 tests Lemma P's algebra (implication from the cleared denominators to Res⁺), not its use of es_chain. That is the right scope.
- check.py N1 tests the proof's own closed-form bound. The derivation is linear in j, and I re-derived it by hand.
- The probes test conclusions at b ≤ 10 with toy edges of 2 positions, far below λ, so they cannot test E. They are consistent with it, and the b | a, b³ | a failures are correctly attributed.

## Experiments (check2/)

| script | what | result |
|---|---|---|
| `x1_resonance.py` → `x1_out.txt` | X1: D4.4 without coprimality at b = 7, 10, 6 | |S|/X = 1. The old Res fails for all Q < b^λ at b = 7. Res⁺ holds with Q = 1 in all three. (At b = 6 and 10 the old Res holds only because Q may absorb factors of b at toy sizes.) |
| same | X2: Proposition X's per-𝐡 count (union over branches and over Q ≤ Qmax, a′ ∉ E_gcd) against 3⌊b/2⌋^λ·ΣQ·(1 + Σ_{g ≤ G₀} g) | 1,158 cases (b ∈ {6, 7, 10, 12, 30}): max ratio 0.012, never > 1 |
| same | X3a: single linear-regime digits for all a with gcd(a, b^λ) ≤ 2^(λ/2) | about 2,400 exact tests, 0 non-uniform |
| same | X3b: gcd 1 but a 2-position resonance | χ²/df = 195 (14 of 49 cells hit). Caught by Res⁺ with Q = 1. The non-resonant comparison gives 1.75. |
| `x4_numerics.py` → `x4_out.txt` | X4: j_max and the edge | j_max = b/(10,240·log₂ b); 3λ + κ ≤ m holds there; g/b = 0.747 |
| same | X5a–d: μ₂ ≤ μ²; |μ − b/e| ≤ 1 + b − g; Var of N_r; N4; the 6.3 constant | 0 violations; S2 |
| same | X6: Remark E1.3 at s = λ | not constant (S1) |

An experiment that could have falsified a step and did not: X1 would have shown Res⁺ failing on a large exponential sum. X3a would have shown a degenerate single digit with a ∉ E_gcd. X2 would have broken the Lemma C + R count with actual (𝐀, 𝐁).

## What I could not check
- `es_chain`, (F0)–(F8) and D4.5/D4.6 are taken from BLUEPRINT-6 as instructed.
- E1 cannot be tested with the real λ and κ at any computable size: λ ≥ 4·218·(ℓ+1). E is not computable in practice, so the "in E / not in E" experiments use toy analogues (G₀ = 2^(λ/2) with a toy λ, and Res⁺ with small Q).
- E2's bound is never sharp at toy sizes, because q^K/K! ≪ b^(−ρ) needs K ≈ ρ·ln b.
- I did not check the classical model CLT. For A = {0} (empty boxes, g/b → 1) it is classical (Weiss 1958; Rényi 1962). Moment convergence would follow from a McDiarmid tail. So the "conditional" CLT is probably unconditional for A = {0}, but I have not verified this here.

## For a formaliser
1. State `phase_poly`, `numE_spec` and `numE_not_dvd` without `Nat.Coprime n₀ b` and without goodness of positions (G1). `es_res_plus` keeps the factor a in the c = 2 branch.
2. In Proposition X, E_res is a single Markov bound on the **sum over all J ⊂ {2,3}×[0,b) with #J ≤ j**. Do not quantify over J after choosing a prefix. The exponent bookkeeping is the identity W = 4j + ρ + 2κ + σ + 3 together with 2^(ℓ+1) > b.
3. Lemma R can be simplified to Π_b ≤ 4^ω(b) ≤ b², as §9 suggests. The margin absorbs it, since W ≥ σ + 5.
4. Remark E1.3 needs s ≥ λ+1 (S1). The general-r variance step needs Efron–Stein, not μ₂ ≤ μ² (G2).
5. (S) is only used through 3λ + κ ≤ m and 3m < b. Formalise those two directly.
