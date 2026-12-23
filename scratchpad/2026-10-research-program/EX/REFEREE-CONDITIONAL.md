# EX-D: referee report on `EX/CONDITIONAL.md` (the conditional theorem "F′ ⇒ nice numbers exist")

Written 2026-12-23 06:01 UTC by referee EX-D, alone. Read: `EX/CONDITIONAL.md` (all), the paper
(a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md`) at §1 lines 1–41, §8 lines 606–618 and 704–727, §10 lines
809–830 and 1005–1022, §17 lines 1462–1611 (all), `EX/LEMMA2-CHECK.md` (for H2's statement), and the status table of
`Z3/READING-PAPER.md` §3. NOT read before this verdict: the outside model's answers, the liaison's log,
`EX/CONFIGURATION.md`. Labels: **[V]** verified by me (how); **[R]** read only; **[S]** a source's claim, unchecked;
**[J]** my judgement. Line numbers "C n" are lines of `EX/CONDITIONAL.md`; "P n" lines of the paper.

## Verdict (five lines)

1. **HOLDS, with cosmetic changes only**: every step of the chain checked by hand; no step refuted, none needed repair.
   Changes: (a) C 228–229 "threshold may be *raised*" should read *lowered* (a smaller η_b is a weaker H1), and η_b there
   may be ε_b(6 + 2 log(1/ε_b)), not 2ε_b(…); (b) C 144/215: case A needs log log b > 8·10²⁶, not ≳ 10²⁶; (c) H3 status, see 3.
2. **Hypotheses after my reading**: H1 = Lemma F′(5·10⁻¹⁸, K, (log b)^(−1/4)) in the product-only form of C 49–52 with any
   fixed K > 1 + 2.2 ln 2 (K = 3 as stated); H2 = Lemma 2 in EX-B's form (o(b) suffices); H3 = paper §8 (1), §8 (3a),
   §10 (2e), §10 (3e) (= §17 (2)), §17 (3), (5) and the proof of (4) with (6) re-proved. No other dense estimate is used.
3. **Statements nobody here has read line by line**: §8 (1) and (3a) (our reader: "not checked line by line [R]") and
   §10 (2e), (3e) with all of §10's general argument (our reader: "not checked [R]"; only its p-specific steps were
   checked). §17 was read line by line by our reader and is re-verified here at every place it is used.
4. H2 itself rests on one checker for S1–S6/D1 (EX-B); I did not re-check those (not my assignment); the parts the
   theorem uses beyond the black-box statement (the Λ large-sieve bound, the atypical-D′ treatment) I verified.
5. The theorem is exactly as strong as H1 (open) and H2 (one reader); nothing unconditional follows, as C 231 says.

## 1. Step by step

| step | claim (C lines) | verdict |
|---|---|---|
| Notation | I_b is an interval; the lengths of n² and n³ are constant on it (C 24) | **[V]** total length is nondecreasing in n, so {total = b} is an interval; two nondecreasing lengths with constant sum are both constant |
| Notation | nice ⇔ X and middle a bijection onto D; every nice n lies in A_b | **[V]** b distinct digits sum to b(b − 1)/2 ≡ n² + n³ (mod b − 1) |
| Step 1 | torus identity (1.1) (C 111–115) | **[V]** ∏v_ψ(z_i) = 1[z ∈ D^L]e(ΣN_aψ_a); ∫e(Σ(N_a − 1)ψ_a) = 1[N ≡ 1] and ΣN_a = L = \|D\| |
| Step 1 | (1.3): integrate, exchange with the finite sums of Π_y, \|ε_D\| ≤ sup_ψ\|err_D\| (C 117–127) | **[V]** both sides of (1.2) are trigonometric polynomials in ψ; Π_y is a finite linear operator commuting with ∫dψ; T^D has measure 1. All errors absolute; no cancellation over ψ used |
| Step 2 | expansion (2.1), 2^(L−2g) terms, \|f_I\| ≤ 2^\|I\|; err_D = Σ_I E[1_(X_D)Φ_ψ(f_I − Π_y f_I)] (C 129–135) | **[V]** Π_y fixes digits outside y, so Π_y(Φ_ψ f_I) = Φ_ψ Π_y f_I and Σ_I Π_y f_I = Π_y(∏ over [g, L − g)) |
| Step 3 | inclusion–exclusion for 1_(X_D) with 2^(b−L) products (C 137–139) | **[V]** Σ_(T⊆S⊆E_D)(−1)^(\|E_D∖S\|) = 1[T = E_D]; T = E_D with b − L positions is X ∩ {D(n) = D} |
| Step 3 | unprojected dense: each product meets H1 (C 140–141) | **[V]** designated factors r/2 at I ⊆ [g, L − g) ⊂ [.01L, .99L), \|I\| ≥ τL ≥ c\*L, F(r/2) ≤ η_b (Lemma B); all other factors (1_S, Φ_ψ, s, r/2) have modulus ≤ 1 |
| Step 3 | case A, \|I ∩ y\| ≥ τL/2 (C 142–144) | **[V]** c_θ factorises over the independent digits of y′; r-factors give ≤ F(r) ≤ 2η_b each, others ≤ 1; \|Θ\| ≤ Q²; log of the bound ≈ 2Cb − (τb/40)log log b → −∞ faster than any −Kb. Threshold: log log b > 80C/τ = 8·10²⁶ (C 215 says ≳ 10²⁶: cosmetic) |
| Step 3 | case B (C 145–147) | **[V]** ≥ τL/2 = c\*L of I lie in the guards [g, G) ∪ [L − G, L − g) ⊂ [.01L, .99L); for each θ the y-digits carry e(θb^j d), modulus 1; H1 per product; Σ_θ\|c_θ\| ≤ (1 + o(1))2^\|I∩y\| by §17 (5) applied to f_y/2^\|I∩y\| (bounded digit product; P 1543 "independently of sparsity") |
| Step 3 | dense total (C 148) | **[V]** count ≤ 2^L, factor 2^\|I\| ≤ 2^L, 2^(b−L) products: 2^L·3·2^b e^(−Kb) (the exact sum Σ_I 2^\|I\| = 3^(L−2g) would be smaller; the stated bound is valid) |
| Step 4 | cut lemma (3) (C 151) | **[V]** re-derived: greedy disjoint witness intervals of total length < \|I\|/σ per side; 2τL/σ = .002L excluded among ≈ .01L offered |
| Step 4 | the proof of (4) uses about f only \|f\| ≤ 1 and (6) (C 154–156) | **[V]** against P 1563–1573: shells use (2) and (6) for f and Πf; the low-height part uses ⟨f, (1 − Π)χ_κ⟩ (Π = Σ_θ rank-one self-adjoint projections, so self-adjoint) and \|f\| ≤ 1; (2) does not involve f |
| Step 4 | digit factorisation \|F̂(κ)\| ≤ ∏_i w_(κ_(L−2w−1−i))(φ_i) (C 156–157) | **[V]** κb^i/A ≡ (κ mod b^(n−i))/b^(n−i) = (κ_(n−i−1) + t)/b, t ∈ [0, 1), n = L − 2w; w_j takes the sup over t |
| Step 4 | κ with H(κ) ≤ Z determined by u top and v bottom digits (C 157–158, marked [R] there) | **[V]** by me: witnesses r/q, r′/q′ differ by ≤ b^(−u) + 2Z/A ≤ 3/(8Z²) < 1/(qq′), so equal; then \|κ − κ′\| ≤ 2Z < b^v/2. u + v ≤ 3 log_b Z + 4 for b ≥ 4 |
| Step 4 | (6) for f and Πf with s, r/2 factors (C 160–163) | **[V]** active (r/2) used digits ≤ σ(u + v) by (3), weight ≤ b each; s-digits W(s) ≤ b^(σ/4); character digits ≤ 4 + log b = b^(o(1)); total b^(O(1))Z^(15σ/4 + o(1)) ≤ b^(O(1))Z^(4σ). Overlap case: all digits used, active ≤ σ(L − 2w) by (3) with j = L − 2w. For Πf character by character, then (5) |
| Step 4 | shells and low height verbatim; uniform in D, ψ, w (C 163–165) | **[V]** E ≥ e^b since Z ≥ Q = e^(Cb) ≥ e^(50000b); 4σ = 4·10⁻¹⁴ < 1/50000; N-case N^(4σ−ε) ≤ N^(−ε/2) beats 4^b e^(200b); U = b^(G−w) ≥ b^s ≥ e^(10Cb). Only uniform properties of s, r are used |
| Step 4 | §17 (2) = §10 (3e) with g := w and test 1[D = D₀]Φ (C 73–74) | **[R]** the §10 hypotheses .01L ≤ g ≤ .03L (P 815) admit g := w ∈ [g, w₁]; complex Φ allowed (P 1514); (3e) allows Φ(D, V). The proof of (3e) is unrefereed here (see verdict 3) |
| Step 5 | (5.1) (C 167–171) | **[V]** the y′ with 1_bij(e, y′) = 1 are the m! values S_σ, \|D′\| = m |
| Step 5 | on-congruence part = (b − 1)·1[y ≡ ΣD′] (C 173–174) | **[V]** a/(b − 1) ∈ Θ, distinct mod 1, b^j ≡ 1 mod b − 1 |
| Step 5 | congruence holds on every counted root (C 175–177) | **[V]** total digit sum ≡ Σ_(a<b) a on A_b; exterior = E_D, ends = D ∖ D′ |
| Step 5 | typical D′: Re Ξ ≥ b − 1 − δ(b) (C 178–179) | **[V]** given H2 (Θ = −Θ); m ≥ 0.19b ≥ b/6 = μb |
| Step 5 | atypical D′: \|Ξ\| ≤ Λ = 1.1b^ℓ/ℓ! = e^(o(b)) (C 180–185) | **[V]** S_σ restricted to a block is b^s·n_π with ℓ! distinct n_π < b^ℓ; θ ↦ b^sθ keeps distinct points of Θ Q⁻²-separated (reduced denominator of b^s(θ − θ′) is > 1, coprime to b); large sieve (b^ℓ + Q²)/ℓ!; Cauchy–Schwarz over θ for every (A₁, A₂, rest), then average; log Λ ≤ ℓ(log b − log ℓ + 1) + 1 = O(Cb log log b/log b) |
| Step 6 | assembly (C 187–198) | **[V]** real parts and nonnegativity; the tests Ψ_typ, Ψ_atyp are 0–1 tests of (D, W), so (2e) applies at w = G ∈ [.01L, .03L]; under W\*, injectivity has probability (L)_(2G)/b^(2G) and D′ is a uniform m-subset; Hoeffding without replacement, real/imaginary parts, both signs, union over h: 4b·exp(−m(ε₀ − b^(−1/4))²/4) ≤ 4be^(−ε₀²b/100); (m!/b^m)(L)_(2G)/b^(2G) = L!/b^L |
| §8 (3a) ⇒ Pr(D ∈ 𝒟 \| X) → 1 (C 69–70) | | **[V]** the algebra: mean_(d∈D) e(jd/b) = (b(1 − p)/L)·b⁻¹Σ_d g_D(d)e(jd/b) since Σ_d e(jd/b) = 0; (b(1 − p)/L)·C√(log b/b) ≤ b^(−1/4) eventually. (3a) itself [R] |

## 2. The weakening of F′ (brief item 2)

- **Inclusion–exclusion** [V]: correct, 2^(b−L) signed products with coefficients ±1. The end test Φ_ψ is already a
  product; s factors are bounded by 1; no non-product test enters H1 anywhere (step 3 unprojected, case B; case A and
  step 4 do not use H1).
- **Counting** [V]: per D: 2^L choices of I × 2^|I| ≤ 2^L × 2^(b−L) products; over D: ≤ 2^b. Total 2^(2b+L) ≤ 2·2^(2.2b).
  The main term is T ≥ e^(−b) (by §8 (1) and b! ≥ (b/e)^b) [V]. So 2^(2.2b)e^(−Kb) = o(e^(−b)) iff K > 1 + 2.2 ln 2 ≈ 2.525;
  K = 3 gives relative error e^(−0.475b) [V]. The claim "any K > 1 + 2.2 ln 2 works" is right.
- **Is H1 all that is used?** [V, by searching the text and checking each step] Yes. Dense-type input appears only in
  step 3 (unprojected and case B). Case A uses only Lemma B and |Θ| ≤ Q². §17 (5) and (6) are Fourier bounds, not dense
  estimates. §16 and §§11–15 are not invoked (§16 is replaced by step 5; §17's own Consequence (1) is not used). I
  grepped the paper's §§8 and 10 for references to §§11–17 or the dense estimate: none (the hits start at P 1040, §11).
- **Uniform model claim for H1** (C 56) [V]: with independent uniform digits |E∏φ_j| ≤ ∏_(designated) F(φ_j) ≤ η_b^(c\*L).
- **Remark in C 227–230** [V, with a correction]: the flatness threshold may be *lowered* to
  η_b = ε_b(6 + 2 log(1/ε_b)) with ε_b ≍ (log log b/log b)^(1/2) (W(s) ≤ b^(σ/4) still holds under the stated condition;
  case A still gives e^(−ω(b)) since log(1/η_b) → ∞). The text says "raised" and writes 2ε_b(…) (that is the bound on
  F(r), whereas H1 is applied to r/2). Both slips go the safe way for correctness of the main proof; only the remark's
  wording is wrong. Whether H1 is true is not examined here (EX-A's question) [J].

## 3. Lemma B, the torus identity, order of operations

- **Lemma B** [V, by hand, every inequality]: k ≤ ε⁻² (Parseval); |B| ≥ b(ρ/2)^k (pigeonhole into ⌈1/ρ⌉^k ≤ (2/ρ)^k boxes;
  differences from a fixed point of the fullest box lie in B); ŝ = v̂μ̂, Σ|μ̂|² = b/|B|, ‖ŝ‖₁ ≤ (2π/ε)^(ε⁻²/2);
  |K(x)| ≤ min(1, 1/(2b‖x/b‖)) and, for |k| ≥ 2 and t ∈ [0, 1], b‖(k − t)/b‖ ≥ |k| − 1 (checked including the wrap at
  k ≈ −b/2), so Σ_j sup_t|K| ≤ 4 + log b; |r̂| ≤ 2ε on and off Spec; near part 2ε(4 + log H) with log H ≤ 2 log(1/ε) + 1 for
  ε ≤ ½; tail √2·ε by Cauchy–Schwarz with Σ_(m≥H)1/m² ≤ 1/(H − 1). Sum ≤ 2ε(6 + 2 log(1/ε)). Correct.
- **Use at ε_b = (log b)^(−1/3)** [V]: F(r/2) ≤ ε_b(6 + ⅔ log log b) ≤ (log b)^(−1/4) eventually; log W(s) = O((log b)^(2/3)log log b)
  = o(log b). The stated threshold (log b)^(1/3) ≳ 10¹⁴ log log b is the right order (exact: ≥ (2/σ)(⅓ log log b + log 2π)).
- **Sanity run** [V, exact up to grid sups]: `EX/d/lemmab.py`, `EX/d/lemmab.out` (b = 31, 61; random, single-character,
  interval and 1_D·e(ψ) functions; ε = 0.5, 0.3): all inequalities of (i)–(iii) and the |B| bound hold. **What it cannot
  show**: at these sizes the bounds (ii), (iii) are far above the trivial ones (the (iii) bound is below 2 only for
  ε < 0.08, a regime needing b ≫ e^(ε⁻²)); the run only guards against a sign or normalisation slip. The proof is by hand.
- **Measurability, uniformity in ψ** [V]: everything is a trigonometric polynomial in ψ; every bound used (|s| ≤ 1,
  |r/2| ≤ 1, F(r/2) ≤ η_b, W(s) ≤ b^(σ/4)) is uniform in D and ψ; sup_ψ is taken before summing over D.

## 4. The sparse comparison with complex low-weight factors

Checked in the table (step 4 rows). §17 (3): re-derived [V]. §17 (5): its proof (P 1543) uses only boundedness of the
digit factors on two disjoint length-ℓ blocks of y [V, read line by line: Gram matrix off-diagonal sums
O(Q² log(2Q)/K) with K = b^ℓ ≥ e^((2C+1)b)]. §17 (4): used within its hypotheses once (6) is re-proved, which it is [V].
§17 (2): used as written (complex Φ, any w ∈ [g, w₁], 1_(X_D) as a test of D) [R: from §10 (3e), unrefereed].

## 5. The use of H2

- **Form used** [V]: exactly the statement at C 59–61, which matches `EX/LEMMA2-CHECK.md` §1 (fixed C, μ; ε₀(C, μ) fixed
  bias bound at the frequencies h/b; uniform over E; sum over off-congruence θ ∈ Θ), with C = 10⁸, μ = 1/6, E = D′,
  M = m ≥ 0.19b. Θ is the paper's Θ.
- **"o(b) suffices"** [V]: δ(b) enters only through (b − 1 − δ(b)) = (b − 1)(1 − o(1)) when δ(b) = o(b).
- **Atypical alphabets** [V]: atypical D (∉ 𝒟) are dropped (nonnegative terms); atypical D′ are bounded pointwise by Λ
  (not by H2) and their mass is e^(−c₁b) relative via (2e) and Hoeffding. Both directions are handled.
- **Ends and guards** [V]: the 2G end digits (g-ends plus guards) are the test variables W of (2e) at w = G; injectivity
  and D′ are functions of (D, W).

## 6. Ledger and final bound

Every row of C 202–212 re-derived [V]; the only correction is the case-A threshold (8·10²⁶, not 10²⁶). Main term
T = (b − 1)(L!/b^L)Pr(X)(1 − o(1)); with §8 (1), (L!/b^L)(b)_(b−L)/b^(b−L) = b!/b^b [V], so the bound is
(1 − o(1))(b − 1)·b!/b^b·|A_b|. **Is it the uniform model's count?** [J, yes] b uniform digits form a permutation with
probability b!/b^b, and on A_b the digit sum condition mod b − 1 (probability 1/(b − 1) for uniform digits) holds
automatically, hence the factor b − 1. Consistency with the paper's Theorem 1 [V]: nice/(X ∩ Y) = (b − 1)L!/L^L, the
model ratio. |A_b| ≥ b^(L−O(1)) (one class mod b − 1 in a band of width b^(L−O(1)), P 41 [R]) makes the count → ∞.

## 7. Remaining caveats (not failures)

- All thresholds are ineffective and astronomical (ε₀(10⁸, 1/6) from H2; log log b > 8·10²⁶) [V, arithmetic].
- C 75–77 labels the cut lemma, (5) and the proof of (4) "line by line by our reader": confirmed by `Z3/READING-PAPER.md`
  §3 row §17 ("proved as read, given Sections 10 and 15") [R]. C 68–74 "read once" for §8 and §10 matches that table's
  "not checked line by line" / "not checked" [R]; nobody here has refereed those proofs.

## After the verdict

I did not read `EX/CONFIGURATION.md`, the outside model's answers or the liaison's log; no comparison made.

## Machine use

ivory only: one run of `EX/d/lemmab.py` under the rules' wrapper (load 0.05 before, a few seconds). M4 not used.
Nothing under /tmp. Nothing of mine left running (ps checked 06:01 UTC).
