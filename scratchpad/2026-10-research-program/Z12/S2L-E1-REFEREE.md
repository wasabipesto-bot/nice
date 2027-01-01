# Referee of S2L-E1 (existence at b = 2ℓ from three inputs)

Referee leg, 2027-01-01. One referee, independent of the author. Labels: **[V]** proved here in full, or verified against
the compiled Lean text (declaration named), or by an exact computation (named); **[R]** read and agreed, not checked line by
line; **[J]** judgement. Own derivations, written before the report's proofs were read: `Z12/s2l-e1-ref/FIRST.md`
(the first lines of the proof of Proposition 2.1, the choice ρ = 10⁻⁶η², were seen with the statements, as they sit between
them). Programs and output: `Z12/s2l-e1-ref/ref_checks.py`, `ref_checks.out` (arithmetic only, seconds, nice 19). No Lean
was run, nothing was compiled; "the Lean text" below means the compiled tree with its family parameter, read as text.

## Verdict

**Theorem E follows from (H1) Theorem 20′, (H2) Theorem N8 and (H3) the compiled family tree, as the report says.** I found
no gap and no false step. Every item of the report is PROVED AS STATED, except two corrections of wording that change
nothing (C1, C2 below). The "every η" point, which the report left as a judgement (its Part 6, item 1), is settled here
by a proof from the form of each of (b1)–(b12) (§3): at κ = 1/8, ρ = 10⁻⁶η², C₀ = 100000001, every condition holds for
all sufficiently large b at every fixed η ∈ (0, 1/20], with a threshold that depends on η but on no test.
What stands is exactly the report's claim, with its limits: a conditional theorem on paper. (H1) and (H2) are not refereed
here; Parts 2–4 are not in Lean; the threshold is not effective; no person has read any of it.

## 1. Verdicts

| item | verdict | basis |
|---|---|---|
| Part 1: F₂ is a `BaseFamily` | PROVED AS STATED | [V] `BaseFamily` has exactly the three fields; 2ℓ ≡ 2 mod 4; 2ℓ ≡ 1 mod 5 iff ℓ ≡ 3 mod 5 |
| The field CF and "who chooses what" | PROVED AS STATED | [V] §2.1 |
| 2.1(a) constants | PROVED AS STATED | [V] κ′ = 9/64, ε = 1/64, min(2·10⁻⁶η, η/512) = 2·10⁻⁶η |
| 2.1(b) ρ, c₁ | PROVED AS STATED | [V] √u − u ln(1/u) = s(1 + 2s ln s) ≥ s(1 − 2/e); numbers re-derived; `ref_checks.out` §1 |
| 2.1(c) rate | PROVED AS STATED | [V] ⌊(b+3)/5⌋ ≥ (b−1)/5; exponent bookkeeping exact |
| 2.1(d) threshold | PROVED AS STATED, given §3 | [V] N as chosen gives both halves ≤ ½e^(−c₁b); b₀ does not see F, T, χ (no condition names the test) |
| 2.1(e) class, positions, A_b | PROVED AS STATED | [V] `Phased`, `word`, `sample`, `sieveRoots`, `A` |
| 2.1(f) functional = D | PROVED AS STATED | [V] §2.2, from `functional`, `rewritten`, `splice`, `core`, `width`, `strings`, `kernel`, `weight`, `fractions` |
| 2.1(g) guard, height | PROVED AS STATED | [V] `guard`, `height` untouched by the family patch |
| Lemma 3.1 | PROVED AS STATED | [V] own proof (FIRST (iii)); enumeration b ≤ 120, ten densities, `ref_checks.out` §2 |
| Lemma 3.2 | PROVED AS STATED | [V] against `near_bound`, `expansion_bound`, `branch_bounded`, `subset_sum` (§2.3) |
| Lemma 3.3 | PROVED AS STATED | [V] against `CommonEstimate`, `CommonMask`, `ManyEstimates`, `FarEstimate`, `near_decomposition` (§2.3) |
| Lemma 3.4 | PROVED AS STATED | [V] statements of `discrepancy_of_products`, `coefficient_from_products`, `coefficient_from_masks`, `contour_inputs`, `coefficient_rate` |
| The list of replacements | PROVED AS STATED | [V] `far_of_actual`, `many_of_actual` need only 1 ≤ C₀, 0 ≤ η ≤ 1/20 and `ActualFar Φ`/`ActualMany Φ` |
| Proposition 4.1 | PROVED AS STATED | [V] from `TransferRate`, `ActiveCount`, `speed`; brute force at other bases, `ref_checks.out` §3 |
| 0.035 against 2/1000 | PROVED AS STATED | [V] line h₁ of `independent_bound_of` and its final linarith |
| Proposition 4.2 (i) | PROVED AS STATED | [V] `guard_room`; K > 3840/(3η), b ≥ 5K ⇒ rootLen b ≥ K ⇒ g ≥ 3840 |
| 4.2 (ii) | PROVED AS STATED | [V] statement of `high_law` |
| 4.2 (iii) | PROVED AS STATED | [V] statement of `inventory_start_large` at q = ℓ; depth arithmetic, `ref_checks.out` §4 |
| 4.2 (iv) | PROVED AS STATED | [V] N8 §4's hypotheses, each supplied (§2.4) |
| 4.2 (v) | PROVED AS STATED | [V] body of `independent_bound_of` with h₁ replaced; 10⁻¹⁰ + 0.055 + 0.01 < 0.1 |
| 4.2 (vi) | PROVED AS STATED | [V] body of `exterior_of` (= `exterior_const`, whose h₁ is another bound) |
| Table row `mixing_exponential` | PROVED AS STATED | [V] statement, for every Φ |
| Row Part 3 → `Discrepancy` | PROVED AS STATED (on paper) | [V] Part 3 plus `bandSite_any`, `upperSite_any`, `actual_far_of`, `actual_many_of` |
| Row `fixed_of_discrepancy` | PROVED AS STATED | [V] statement, `FixedError Φ p` |
| Row `Mixing` at δ = 1/5 | PROVED AS STATED | [V] line `hM p rfl h0.le le_rfl (1/5)` of `eventual_bounds_of_sites` |
| Row `ExteriorSite F₂` | PROVED AS STATED (on paper) | Proposition 4.2 |
| Row `finite_bounds_of` | PROVED AS STATED | [V] statement and body (uses `has_room` through the family fields only) |
| Row `observed_ordinary`, `A_pos_family`, `mem_niceList` | PROVED AS STATED | [V] statements |
| Row `high_law`, `decouple_relative`, `guard_room`, `inventory_start_large` | PROVED AS STATED | [V] statements |
| The closing chain | PROVED AS STATED | [V] re-derived from the body of `finite_bounds_of`: O ≥ 16M/25 − 5M/25 |

## 2. The checks in detail

### 2.1 The parameter p and the field CF [V]
In `eventual_bounds_of_sites` the parameter is p = ⟨rate, η₀⟩ with (η₀, 0 < η₀ ≤ 1/20, `Mixing Φ p`) taken from the
existential `mixing_exponential Φ rate` (which goes through `permutation_l1 Φ`, so η₀ may depend on the family and is not
known). The same p is used by the sparse side, by `far_of_actual` and `many_of_actual`, by `discrepancy_of_products`, by
the mixing line at δ = 1/5 and by `h.exterior`. The sparse side is read only by `common_of_character`, which passes it to
`common_of_split` and then to `near_bound`; `near_bound` applies it only to branches equal to ONE mask χ off T ∪ S with
|T ∪ S| ≤ ρb. Hence the weakest sufficient field is a single-χ comparison at a rate above the subset cost, for every η in
(0, 1/20] at C₀ = rate, with N chosen after (ρ, c₁) and before the test: that is CF, quantifier for quantifier. Nothing
else about p is used: `far_of_actual`, `many_of_actual` need 1 ≤ C₀ and 0 ≤ η ≤ 1/20; `coefficient_from_products`
quantifies over every p with 0 ≤ η ≤ 1/20 inside its own threshold. The compiled `Sites.bridge` had the same outer
quantifiers (p.C₀ = rate → 0 < p.η → p.η ≤ 1/20).

### 2.2 The class and the functional [V]
`Phased χ` is ∃ ξ, β: ‖ξ‖ = 1 and χ(d) = ξ·exp(iβ·d) for every digit d ∈ Fin b: A1's χ(d) = ξe(βd/2π). CF's tests (one χ off
T, |T| ≤ ρb, arbitrary masks bounded by 1 on T) lie in 𝒞(ρ) ⊂ 𝒞*(ρ). Positions: `word b 2 3 n` = digits(n²) ++ digits(n³),
least significant first, read by `sample`; `rewritten` = `splice` for j = 2 and 3, each keeping `take G`, writing the W_j
low digits of z_j (`lowDigits`), then `drop (G + W_j)`, with W_j = `width` = len(n^j) − 2G. So the positions of the actual
and the model words coincide, and F(word n) = O_F(n)M₂(y₂)M₃(y₃), F(rewritten n z) = O_F(n)M₂(z₂)M₃(z₃) with y_j = `core`.
`fractions` is the set of pairs (u, q), u < q ≤ H, gcd(u, q) = gcd(b, q) = 1, which is in bijection with Θ; it is closed
under (u, q) ↦ (q − u, q) for u ≥ 1, and (0, 1) is fixed, so the sine part of the `kernel` pair sum vanishes at integer
arguments and the cosine sum is Σ e(θ(y₂ − z₂) + θ′(y₃ − z₃)). Summing b^(−W₂−W₃)·that against M₂(z₂)M₃(z₃) over `strings`
gives (P_ΘM₂)(y₂)(P_ΘM₃)(y₃). With the normalisation |A_b|⁻¹ this is A1's D(F). A_b = `sieveRoots b 2 3` (total length b,
n² + n³ ≡ b(b−1)/2 mod b − 1; the search range b^(rootBound) contains every n of total length b).

### 2.3 Part 3 [V]
Lemma 3.2 is the body of `near_bound` with the final sum split at |S| ≤ (ρ/2)b: the decomposition f = W + 2G is the
compiled one; small S: the branch is χ off T ∪ S (W = χ off T, G lives on S), bounded by `branch_bounded`,
|T ∪ S| ≤ |T| + |S| ≤ ρb, so hypothesis (i) applies with the same χ; large S meeting T: a factor G = 0; large S missing T:
every position of S carries w, and ManySmall needs lam·b ≤ |S|, which |S| > (ρ/2)b gives. The weights are 2^|S| from
`expansion_bound` at B = 1, G = 2. Lemma 3.3 matches `CommonEstimate` exactly: `CommonMask (functional p b) ρ₁ c` quantifies
over every bounded u and every T with |T| ≤ ρ₁b and f = u off T. Far case: `FarEstimate` at ζ = 2·cutoff(t, d) with
|T| ≤ ρ′b; near case: `near_decomposition` (needs `¬ Far u ζ`, the same ζ, and [NeZero b], b ≥ 8) gives χ bounded and
phased, w bounded and `Uniform t d`; |T| ≤ ρ₁b ≤ (ρ/2)b. The constants: e^((t−c₁)b) = e^(−δb); 3^b e^(−(c₁+2)b) ≤ e^(−c₁b)
as 3 ≤ e²; δ ≤ c₁; 2e^(−δb) ≤ e^(−δb/2) iff b ≥ 2 ln 2/δ; c = min(c_f, 1, δ/2) ∈ (0, 1]. The tilt remark is right: with
σ = ρ/2, t − H(σ) − σ ln 2 = σ(2 − ln 2) − (1 − σ)ln(1/(1−σ)) ≥ σ(1 − ln 2) > 0 for all σ ∈ (0, 1), not only to first order.

### 2.4 Part 4 [V]
Proposition 4.1: my derivation (FIRST (iv)) is the author's. Brute force at b = 14, 22, 34, 38, 58, 62 and k = 1, 2, 3
gives the count 2ℓ^(k+1) at p = (ℓ^(k+1), 0) and S ≤ 2^(k+1) exactly; the exhaustive search over every admissible pair at
b = 6, 10, 14, k = 1 gives largest admissible S = 2, below 2^(k+1) = 4, consistent with (and stronger than) the bound
used. `exteriorSite_comp` and `exteriorSite_of_start` need b ≤ (q^(v_q b))^10 at q = 2, i.e. b ≤ 1024, and
`exteriorSite_const` needs 2 ≥ 2^1024: neither holds for large b ∈ F₂.
Proposition 4.2: in `independent_bound_of` the predicate and N are read only by line h₁ (`high_first_of`, bound high·b/N,
with b/N ≤ 1/1000); h₂ is `low_first` with `HighLaw` and the start at 1152, h₃ the start; the final step needs
h₁ ≤ 0.035a. N8 §4's hypotheses: b = 2ℓ ≥ 2^8192 (E ≥ 2^120000); t any target, ν = `inventory b t` (D ν ≤ 4, size b, as in
the compiled body); 1152 ≤ g and 8g ≤ b ((i)); `HighLaw g 1152 t` ((ii)); |normalized ν j − 1| ≤ 1/100 for
974 ≤ j ≤ 1152 ((iii): `inventory_start_large` with q = ℓ ∈ primeFactors(2ℓ), ℓ ≠ 2, 2ℓ ≤ ℓ^10, 30 ≤ s, 2^s ≤ b and
8(1000(2T+10)² + 1) ≤ 2^⌊s/30⌋, whose left side is 30 670 112 008 at T = 974 and 42 836 768 008 at T = 1152, both ≤ 2^36,
and the latter > 2^35; so s ≥ 1080 suffices for every such T; the lemma asks t = none ∨ Even b, true as b is even).
`decouple_relative` and `high_law` take only b ∈ Φ and size conditions. The wiring is `exterior_const` with its h₁
replaced, exactly as the report says.

### 2.5 Part 5: what I checked of the census [V, on statements]
I did not re-run the census of the compiled tree. What I checked: every declaration on the path
(`eventual_bounds_of_sites`, `many_nice_of_sites`, `every_large_base_of_sites`, `mixing_exponential`, `bandSite_any`,
`upperSite_any`, `actual_far_of`, `actual_many_of`, `far_of_actual`, `many_of_actual`, `discrepancy_of_products`,
`fixed_of_discrepancy`, `finite_bounds_of`, `A_pos_family`, `decouple_relative`, `high_law`, `guard_room`,
`inventory_start_large`, `observed_ordinary`, `mem_niceList` as used) is stated for an arbitrary `Φ : BaseFamily` (or for
no family at all), and the only family-specific hypothesis of the targets is `Sites Φ`. Since these statements are
compiled (H3) and parametric in Φ, their proofs can use nothing about Φ beyond its carrier membership and its three fields.
So the only places where F₂ has to supply something are the four fields of `Sites`, of which the report replaces two
(bridge → CF, exterior → Proposition 4.2) and supplies two by `bandSite_any` and `upperSite_any`. That the compiled tree
compiles is (H3) and was not re-checked.

## 3. The "every η" point: a proof from the form of each condition [V, given the list (b1)–(b12) of (H1) as complete]

Fix C₀ = 100000001, κ = 1/8 (κ′ = 9/64, ε = 1/64), η ∈ (0, 1/20], ρ = 10⁻⁶η² (so ρ ≤ 5·10⁻⁸η and ρ ≤ εη/8 = η/512).
Notation of A2 §2.3; for b large at this η: G ∈ [0.6η(b−1) − 1, 0.15L], L = ⌊(b+3)/5⌋ ∈ [(b−1)/5, (b+3)/5], w ∈ [G/8 − 1, G/8],
v ∈ [G/2 − 1, G/2], ln H ≤ C₀b, ln B = (G/1000)ln b, ln τ = (G/(2·10⁵))ln b. Since η > 0 is fixed, G ≥ 0.59ηb once
b ≥ 60 + 100/η, so G ln b ≥ 0.59η·b ln b grows faster than any multiple of b. Each condition, in logarithms:
- (b1) ℓ^w > B: (G/8 − 1)ln(b/2) > (G/1000)ln b, true for large b. D_min > 2B⁵b^(2w): (2L − 1)ln b > ln 2 + (0.255G)ln b,
  true as G ≤ 0.15L. w ≥ 1: G ≥ 8. G ≥ 0.59ηb: above. W_j = L_j − 2G ≥ G: L_j ≥ 2L − 1 ≥ 3G as 3G ≤ 0.45L.
- (b2) 4C₀b + ln 5 ≤ G ln b: (0.59η ln b − 4C₀)·b ≥ ln 5, true once ln b > 4C₀/(0.59η) + 1.
- (b3) ⌈3G/1000 + log_b 8⌉ ≤ (G − w)/2, where the right side is ≥ 7G/16: true for G ≥ 8.
- (b4) 2 ln(4 + ln b)/ln b ≤ 1/128: independent of η; true for large b.
- (b5) first half: (v − 8G/1000)ln b ≥ 5C₀b + G ln 2 + ln 10⁴, left side ≥ (0.492G − 1)ln b ≥ 0.28η·b ln b; second half:
  (L − w − 6 − G/100)ln b ≥ 4C₀b + G ln 2 + ln 10⁴, left side ≥ (0.97L − 6)ln b ≥ 0.19·b ln b. Both true for large b.
- (b6) 2B + 2 ≤ b^v: (G/1000)ln b + ln 4 ≤ (G/2 − 1)ln b. (3 + ln(2B + 2))² ≤ b³: the left side is O(b² ln² b). True.
- (b7) 7C₀b + (3G/1000)ln b + G ln 4 + ln 300 ≤ (G/4)ln b: left side ≤ 7C₀b + 0.003G ln b + 1.4G + 6; true once
  0.247G ln b ≥ 7C₀b + 1.4G + 6, i.e. for large b.
- (b8) ln C + 4 ln b + (ρb/2)ln 2 + ln 59 − (C₀b − ln 2)/40 + 2εw ln 2 + ln(2w + 20) ≤ −100b: the b-linear terms are
  ≤ (2.5·10⁻⁸ + 0.0003 − 2.5·10⁶ + 100)·b (ρ ≤ 5·10⁻⁸η, 2εw ln 2 ≤ 0.006η b), the rest O(ln b) with ln C < 5·10¹³ fixed:
  true for large b, at every η.
- (b9) (9G/10⁵ − 4)ln b ≥ 919 ln 2; (b10) b ≥ 729 and (L − 2)ln b ≥ ln 16 + (G/1000)ln b: true for large b.
- (b11) ln(4b) + (4C₀ + 101)b + b ln(4 + ln b) + ρb ln b ≤ (G/(2·10⁵))ln b. The right side is ≥ 2.95·10⁻⁶η·b ln b and
  ρb ln b ≤ 5·10⁻⁸η·b ln b, so it suffices that 2.9·10⁻⁶η·ln b ≥ 4C₀ + 101 + ln(4 + ln b) + 1: true for large b, because
  ln b outgrows ln ln b. (It would also hold with A2's ρ = 2·10⁻⁶η: margin 0.95·10⁻⁶η·ln b.)
- (b12) ln(3C) + 4 ln b ≤ (1/64)G ln 2; ln 3 ≤ G(ln b/2 − ln 2/8); 9e^(−101b) ≤ 2^(−κG) at every b (A2 §2.2): true.
- (b5′) follows from (b11) (A2 §2.3, derivation read [R]); and ρ ≤ εη/8 is Theorem 3's hypothesis, met.
Each condition is, after the corners of the floors, of the form α·b ln b − β·b − O(ln b) ≥ 0 or weaker, with α > 0 (α ∝ η
where G enters), so it holds for every b beyond a point b_i(η); b₀(η) := max_i b_i(η) is independent of F, T and χ. ρ
enters only (b8) and (b11), and there with a sign that makes a smaller ρ better, so no condition needs ρ bounded below.
Hence Theorem 20′ applies at every η ∈ (0, 1/20] with κ = 1/8, ρ = 10⁻⁶η², which is what Proposition 2.1(d) needs when η
comes out of an existential. **No condition fails at any η.** The thresholds grow like 1/η (from (b2), (b7), (b11)),
which is harmless: N is chosen after p.

## 4. Corrections (none affects Theorem E)

- **C1 (the Limits paragraph, line 10–11).** "It fails for η ≲ 10^(−22 500)": the alternative ρ = min(2·10⁻⁶η, η/512) =
  2·10⁻⁶η meets the tilt condition t(ρ) < (0.075η − ρ/2)ln 2 down to about η ≈ 10^(−22 572) (t/r = 0.9969 at 10^(−22 500),
  1.00044 at 10^(−22 580); `ref_checks.out` §1, the author's `checks.out` brackets it between 10^(−22 000) and
  10^(−23 000)). Read "fails for η below about 10^(−22 570)". The proof does not use that choice.
- **C2 (Part 6, item 1; Proposition 2.1(d)).** The claim that (b1)–(b12) hold for all large b at every η ∈ (0, 1/20] and
  ρ = 10⁻⁶η² is labelled a judgement there. It is proved in §3 above from the form of each condition, given that the list
  is complete as (H1) states. The record may carry it as proved (by this referee), not as judgement.
- Note, not a correction: 2.1(b)'s t/r ≤ 0.014 is the bound from √u; the exact ratio is at most 1.1·10⁻⁵ (at η = 1/20)
  and tends to 0 with η.

## 5. Own computations (`Z12/s2l-e1-ref/ref_checks.py` → `ref_checks.out`; about 5 s, nice 19, under `timeout 20`)
1. Rate arithmetic of Proposition 2.1 in 60-digit decimals at η = 1/20, 10⁻², 10⁻³, 10⁻⁶, 10⁻¹², 10⁻³⁰, 10⁻¹⁰⁰, 10⁻¹⁰⁰⁰,
   10⁻²²⁶⁰⁰, 10⁻¹⁰⁰⁰⁰⁰, 10⁻¹⁰⁰⁰⁰⁰⁰: t < √(ρ/2) + ρ and t < r everywhere, t/r from 1.08·10⁻⁵ down to 4·10⁻⁹⁹⁹⁹⁹⁹; the
   alternative ρ = 2·10⁻⁶η crosses t = r between 10^(−22 570) and 10^(−22 580).
2. Lemma 3.1 by enumeration: W(b, σ) = Σ_(j ≤ σb) C(b, j)2^j against e^((σ ln(1/σ) + 2σ)b), b = 1..120, σ ∈ {0.001, 0.01,
   0.05, 0.1, 0.2, 0.3, 0.5, 0.7, 0.9, 1}: 1200 cases, all hold.
3. Proposition 4.1 by brute force at bases the author did not use (b = 34, 38, 58, 62) and at b = 14, 22 with k = 3: count
   2ℓ^(k+1) and S ≤ 2^(k+1) in every case; exhaustive over all admissible pairs at b = 6, 10, 14 (k = 1): largest S = 2.
   The triple (12, 191, 960) meets the four constraints; 111·20^4608 > 2^192 (exact integers).
4. Depth arithmetic: 8(1000(2T+10)² + 1) for T = 974..1152 lies in [30 670 112 008, 42 836 768 008] ⊂ (2^34, 2^36]; the top
   exceeds 2^35, so ⌊s/30⌋ ≥ 36 (s ≥ 1080) is needed and suffices; ⌊8192/30⌋ = 273.
Compared afterwards with the author's `Z12/s2l-e1/checks.out`: every shared number agrees (t/r values to four digits, the
depth values, the counts at b = 14, 22). The author's script only computes (decimal arithmetic, no file or system calls).

## 6. What the record may state, and what it must not
- **May state:** on paper, Theorem E (every sufficiently large b = 2ℓ, ℓ an odd prime, ℓ ≢ 3 mod 5, has a nice number,
  with at least 11/25 of the main term) follows from (H1) Theorem 20′, (H2) Theorem N8 and (H3) the compiled family tree;
  the step from the inputs to Theorem E refereed once, by an AI referee, with no defect found and two wording
  corrections; the "every η" requirement proved from the form of the conditions; the compiled transfer predicate is false
  at every b = 2ℓ and every rate N ≥ 1.
- **Must not state:** that existence at b = 2ℓ is proved outright (it rests on (H1) and (H2), on paper, refereed by AI
  referees only, and on TV and Theorem A); that any part of Parts 2–4 is in Lean or compiled; any explicit threshold (B is
  ineffective: it depends on the unknown η₀ of `mixing_exponential`, and A2's b₀ is of order e^(9·10¹⁵) already at
  η = 1/20; "B ≥ 2^120000" is only a lower bound); that a person has read it.

## 7. What I did not check
- (H1) and (H2) themselves: A1, A2, Theorem A, N8's Lemmas N8.2–N8.3 and TV (their statements were taken as written; N8
  from its §4, Theorem 20′ and (b1)–(b12) from A2 §2.1, §2.3, including that the list is complete and that ln C < 5·10¹³
  does not depend on η or ρ [R]).
- That the Lean tree compiles, the commit named in the report, and the census recorded with entry Z12.19 (I checked only
  the statements listed in §2.5, and argued from their parametricity in Φ).
- The Lean bodies of `mixing_exponential`, `high_law`, `decouple_relative` (read in part), `bandSite_any` (read in
  part), `upperSite_any`, `actual_far_of`, `coefficient_from_products` (statement only), `inventory_bound`,
  `inventory_sum` (roles read from their uses).
- N8's internal depth bookkeeping (j = i − n(i) ≥ 974): taken from N8 §4 [R]; only its interface (the depth range it
  asks for) was checked.
