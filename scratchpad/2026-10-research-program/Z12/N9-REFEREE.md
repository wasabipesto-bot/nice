# N9 referee: independent check of "the sparse comparison at b = 2ℓ"

**Verdicts.** (1) Prop N9.1: CONFIRMED. (2) Prop N9.2: CONFIRMED. (3) Lead (i): CONFIRMED. (4) Lemmas N9.3–N9.5:
CONFIRMED AFTER THE REPAIR GIVEN (E1: the constant of N9.4). (5) Route R, Lemma S_avg, the §3.4 table: CONFIRMED as an
open programme (S_avg not refuted; R2 can be raised from [J] to proved; R5's constant as in E1).

Labels: [P] proved by me, [C] computed by me (`Z12/n9-ref/`), [L] read only, [J] judgement. No source text of the outside
package or of the port is quoted beyond single statements in words; declaration and file names only.

## State and next step

- 00:18 UTC (`date -u`): brief, `TOOLS/IVORY-RULES.md`, N9 read; Lean statements read (list in §A).
- 00:20–00:25 UTC: own toys `n9-ref/toy.py` (part A) and `n9-ref/kill.py` (part C) run on ivory, one at a time, each
  under nice 19, ionice, ulimit, `timeout 20`, load ≤ 0.22, each run under 5 s.
- 00:28 UTC (`date -u`): this report written and checked against the outputs. Nothing of mine runs anywhere; the M4 and eventeo were not used.
- **Next step (not mine):** the record may be amended as in §F; then a session on Lemma S_avg (or on a direct proof of
  CommonSparse at budget e^(−100b)).

## Errors in N9 (reported first)

- **E1 (N9.4, §3.2).** N9.4 assumes "V = b^m ≥ H^80"; the hypothesis `make_rows` and `bridge_at` supply is
  "height^40 ≤ b^m" [L], so V ≥ H^40 only. The lemma's proof then gives |P̂(k)| ≤ 2H^(−38)·|Low(k)·High(k)| (not 2H^(−78)),
  and the 2-adic part of §3.3 costs ≤ Σ|Ŵ(k)| + 2b⁶H^(−35) (not 2b⁶H^(−75)). Still inside the b⁶H^(−25) budget, so
  nothing downstream changes. [P]
- **E2 (N9.1, parenthesis "the same holds at every even b that is not a power of 2 with F = v₂(b)·G + 2").** The gap is
  then 2^(−(v₂(b)G+1)/2), which beats e^(−101b) only while v₂(b) < about 485/η; for bases with a large 2-part (e.g.
  b = 3·2^v, v ≫ 1/η) the claim fails, exactly as at b = 2^s. Outside F₂; no consequence for F₂. [P]
- No error found in the refutation itself, nor in N9.2.

## A. Prop N9.1 (the mask-by-mask statements are false on F₂)

**(i) Statements [L].** `FewMasks b L ρ f`: `cap b f` (every |f i d| ≤ 1 for d < b) and a set I ⊆ range L with |I| ≤ ρb
such that "∀ i < L, i ∉ I → ∃ β : ℝ, f i = betaAL β" — **the ∃ β is inside the ∀ i: one phase per position**.
`betaAL β d` = `turnZ (β*d)`, `turnZ x` = exp(2πix): so e(βd), real β, no other normalisation. `digitsAJ b m f n` =
Π_{i<m} f i (dig b n i), `dig b x i` = x / b^i % b: least significant digit first, positions 0..m−1. `projectAJ Θ V F y`
= Σ_{θ∈Θ} e(θy)·(Σ_{n<V} F(n)·conj e(θn))/V. `projectedAL Θ b a m f n` = (low a digits exact)·`projectAJ` of the
middle m digits at y = n/b^a % b^m·(next a digits exact, read from n/b^(a+m)). `compareAt` = actual(n²)·actual(n³) −
`projectedAL (spectrum p b) b (guard p b) (L − 2·guard p b)` for n² and for n³. `guard` = ⌊3η·rootLen b⌋, `height` =
⌊e^(C₀b)⌋, rootLen b = (b+3)/5. `spectrum` = image of `freq` (u/q) of `fractions`; the port's `fractions` = pairs
u < q ≤ H with gcd(u, q) = 1 and **gcd(b, q) = 1** (original: q odd). (0, 1) qualifies, so 0 ∈ Θ. `A b` = `sieveRoots b
2 3`: n < b^rootBound with len n² + len n³ = b and n² + n³ ≡ b(b−1)/2 mod (b−1); no 2-adic condition. `Circle.band b s`
= A b filtered by len n² = s. `BridgeInput` (port): ∃ N, ∀ b ∈ `primePowFamily`, N ≤ b, ∀ m ∈ A b, ∀ f g with
`FewMasks` at density ρ, ‖Σ_{band} compareAt‖ ≤ e^(−101b)·|A b| (N10 replaces the family by F₂). `Phased χ`: ∃ ξ β,
|ξ| = 1 ∧ χ i = ξ·exp(iβ·i). `SparseComparison D Character ρ`: for all bounded f and |T| ≤ ρb with "∀ i ∉ T,
Character (f i)" (docstring: "a different phased real character at each nonexceptional position"),
‖D(wordProduct f)‖ ≤ e^(−100b). `SparseEstimate p ρ` = ∃ N, ∀ b in the family, `SparseComparison (functional p b)
Phased ρ`. `functional`: (Σ_{n∈A} F(sample(word n)) − Σ_n Σ_{z∈strings} weight·F(sample(rewritten n z)))/|A|, `word` =
digits n² ++ digits n³ (LSB first), `rewritten` = `splice` of each (low guard and high digits kept, middle = digits of z),
`weight` = `kernel` at the cores: Σ_{u,v∈fractions} cos 2π(θ_u(y₁−z₁)+θ_v(y₂−z₂)) / b^(W₂+W₃).
`density p` = η/(32·depth) (`GuardScales`), depth ≥ 1.

**(ii) The proof, re-derived [P].** b = 2ℓ, F = G + 2, f_i(d) = e(−d·b^i/2^F) (= `betaAL` of −b^i/2^F) at every
position, g ≡ 1. (a) For i ≥ F the phase b^i/2^F = 2^(i−F)ℓ^i is an integer, so Π_i f_i(dig_i n²) = e(−n²/2^F) exactly,
for every length. (b) Middle word on y < V: Π_j e(−d_j b^(G+j)/2^F) = e(−x·y) with x = ℓ^G/4 mod 1 ∈ {1/4, 3/4}. For
θ = u/q ∈ Θ, q is odd (gcd(q, b) = 1), so x ± θ has odd numerator over 4q, ‖x ± θ‖ ≥ 1/(4q), and each sample is
≤ 2q/V ≤ 2H/V; |Θ| ≤ (H+1)². (c) n³ side: projection of 1 is 1 + O(H³/V₃). (d) M₂ = L₂ − 2G ≥ rootLen for large b (G ≤
0.15·rootLen), so the projected sum is ≤ |band|·H^(−70) eventually. (e) The band is {len n² = s, len n³ = b − s} (an
interval) intersected with classes mod b − 1; b − 1 is odd, so along each class n runs through all residues mod 2^F
each 2^F steps; complete Gauss sum |G(−1; 2^F)| = 2^((F+1)/2) (F ≥ 2, classical), average modulus 2^(−(F−1)/2) =
2^(−(G+1)/2), incomplete periods cost ≤ 2^F·(b − 1). (f) N9 uses "A_b is at most two bands"; **not needed**: even with
|band| ≥ |A_b|/b the gap 2^(−(G+1)/2)|A_b|/(4b) beats e^(−101b)|A_b|, since G ≤ 0.03(b+3) gives 2^(−(G+1)/2) ≥
e^(−0.011b−1). (g) For `functional`: the word is LSB-first n² then n³; positions ≥ F carry integral phase (n³ digits
sit at positions ≥ L₂ > F), so F(word n) = e(−n²/2^F); on `rewritten` the middle gives e(−x z₁) and the cosine kernel
sum over z₁ is ≤ 2·2H per (u, v); model term ≤ O(H(H+1)⁴/b^(W₂)). Every step holds. The witness has I = J = ∅ and
T = ∅. F₂ is infinite (Dirichlet), so **`BridgeInput p ρ` and `SparseEstimate p ρ` over F₂ are false for every p with
C₀ > 0, 0 < η ≤ 1/20, and every ρ ≥ 0.** [P]

**(iii) Why the witness does not refute the compiled theorems [P, C].** At b = 2^s (spectrum: odd q): for F ≤ sG the
middle phase b^G/2^F is an integer, the middle word is 1 and the projection is exact (the 2-adic factor sits in the
exact low guard); a gap needs F > sG and is then 2^(−(F−1)/2) ≤ √2·b^(−G/2) = e^(−(G/2)ln b + O(1)) with G ≈ 0.6ηb,
below e^(−101b) once ln b > ~340/η. At an odd prime power b = P^s: 2^F ≤ H is coprime to b, so −x mod 1 ∈ Θ and the
projection reproduces e(−xy) up to O(H³/V). The step that changes is (b): only at b = 2ℓ does a 2-adic frequency with
denominator 4 appear in the middle while the exact guard holds only G binary digits of 2-adic information — because
v₂(b) = 1, the cost is 2^(−G/2), not b^(−G/2). N9's "Consistency" paragraph says this; it is right.

**(iv) Own toy [C]** (`n9-ref/toy.py`, outputs `toyA1.out`–`toyA3.out`; G = 2, H = 17, exact digit definitions as
read, middle samples by direct summation over y < V, bands = len n² fixed, the most common len n³, digit-sum class;
≤ 1500 n per row):

| b | F | actual avg | 2^(−(F−1)/2) | projected avg | gap/|band| |
|---|---|---|---|---|---|
| 6, 10, 14, 22 | 4 | 0.352, 0.354, 0.352, 0.354 | 0.354 | ≤ 1.1e−4 | 0.352, 0.354, 0.352, 0.354 |
| 10 | 6 | 0.177 | 0.177 | 1.5e−4 | 0.177 |
| 8 (= 2^3) | 4 (≤ sG) | 0.358 | — | 0.358 | 0.0001 |
| 8, 16 | 8, 10 (> sG) | 0.094, 0.035 | 0.088, 0.044 | ≤ 3.5e−4 | 0.094, 0.035 (≤ √2·b^(−G/2)) |
| 9, 13, 25 | 4 | 0.62, 0.002, 0.62 | — | ≈ actual | ≤ 0.0013 |

(At odd b the digit-sum class constrains n mod 2, so the actual average is not the Gauss value; the gap vanishes.)

## B. Prop N9.2 (what the consumer takes) [L, P]

- Users of `SparseEstimate` (text search over the package; closure table `n3-direct.tsv` lists the same names):
  `common_of_character` (the only one that unpacks it), `discrepancy_of_character`, `discrepancy_of_original`
  (`PermFar`), `of_product_estimates` (`OneRemaining`), `sparse_of_bridge`/`bridge_input` (producers). All consumers pass
  it to `common_of_character`. `SparseComparison` is used only by `near_bound` and `common_of_split` (`Contour`).
- `near_bound` (statement and body read): f i = χ + 2w for i ∉ T, **one χ** with `Character χ`, |T| ≤ (ρ/2)b; masks
  W = f on T, χ off T; G = 0 on T, w off T; each branch S is sent to `SparseComparison` when |S| ≤ (ρ/2)b with
  exceptional set T ∪ S (|T ∪ S| ≤ ρb) and masks χ off it; larger branches go to `ManySmall … (ρ/2) 100`; total weight
  Σ_S 2^|S| = 3^b; result e^(−98b). `common_of_split` gives `CommonMask D ρ₁ c` with c ≤ 1; `common_of_character` takes
  c' = min(c_far, 1), ρ₁ = min(ρ', ρ/2). `CommonEstimate` = ∃ c ρ, 0 < c ≤ 1, 0 < ρ, eventually `CommonMask`: any c > 0.
- `FarEstimate` (masks equal to one far u off T) and `ManyEstimates` (`ManySmall` with `Uniform` masks) do not mention
  `Phased` or the sparse estimate; `discrepancy_of_products` takes only `CommonEstimate` and `ManyEstimates`. So nothing
  else on the path reads a per-position phase.
- **`remove_phase` and `normalize_words` (read): a common χ stays common [P].** For i ∉ T, g_i = `betaAL`(β_i/2π) with
  (ξ_i, β_i) chosen from `Phased (F i)`; since b ≥ 2, χ(1)/χ(0) = e^(iβ) fixes β mod 2π, and `betaAL` on naturals depends
  only on β/2π mod 1; so equal F i give equal g_i whatever the choice. `skip` shifts the index; conjugation sends β to −β.
- **The statements the record can quote.** *CommonSparse(p)*: ∃ ρ > 0, ∃ N, ∀ b ∈ F₂ with b ≥ N, ∀ χ with `Phased χ`,
  ∀ T ⊆ Fin b with |T| ≤ ρb, ∀ f bounded by 1 with f i = χ for all i ∉ T: ‖functional p b (wordProduct f)‖ ≤ e^(−100b)
  (N9's variant with e^(−c₁b), c₁ > ln 3, also suffices: 3^b·e^(−c₁b) and c = min(c_far, 1, c₁ − ln 3) [P]).
  *BridgeInput_common(p, ρ)*: as `BridgeInput` over F₂, but `FewMasks` replaced by "cap, and one β with f i = betaAL β for
  every i ∉ I (|I| ≤ ρb)", the same β for f and g. BridgeInput_common ⇒ CommonSparse needs `sparse_band`, `two_bands`,
  `sparse_of_bridge` restated with "common β" [J: their bodies not read by me; `normalize_words` part proved above].
- N9.1's witness is not in either class: its phases −b^i/2^F mod 1 are pairwise distinct for i < F, so one β matches at
  most one of them and the exceptional set needs ≥ F − 1 = G + 1 > ρb positions (ρ ≤ η/32 < 0.6η) [P].

## C. Kill attempt on CommonSparse [P, C, J]

- **Common χ with a (b−1)-adic phase** β = j/(b−1): the middle word is e(j·y/(b−1)) exactly (y ≡ digit sum mod b−1),
  denominator coprime to b and ≤ H, so in Θ: projection exact, no gap [P]. **2-adic common β** (e.g. 1/2): the word is
  e(β·digit sum), whose transform is uniformly small (atoms ≤ 1/(2b‖β − x_i‖) at all but O(1) positions) [J]; no gap.
- **Exceptional positions with independent phases** (the brief's suggestion: top of the low guard and bottom of the
  middle window), χ = 1 elsewhere: computed exactly with n uniform mod b^(G+1) (digits 0..G of n² depend only on n mod
  b^(G+1)); the projected middle is mean(f_G) since the middle word's transform lives on k/b (not coprime to b); lower
  bound by explicit masks (alternating maximisation), upper bound Σ|kernel| [C] `n9-ref/kill.py`, `kill_*.out`:

| (b, G) | T = {G} | t = 1 (top) | t = 2 (top) | t = 3 (top) | b^(−G/2) |
|---|---|---|---|---|---|
| (10, 3) | 0.070 | 0.140 | 0.348 | — | 0.032 |
| (10, 4) | 0.022 | 0.044 | 0.134 | — | 0.010 |
| (14, 3) | 0.031 | 0.094 | — | — | 0.019 |
| (6, 4) | 0.053 | 0.106 | 0.158 | 0.252 | 0.028 |

  Placing the t positions at the bottom of the guard instead gives less (0.078, 0.107 at (10,3); 0.024, 0.029 at
  (10,4)). Each top position bought multiplies the gap by about b^(1/2) (between 2 and 3.2 at b = 10): the gap is
  ≈ C·b^(−(G−t)/2). Note: this is the b-adic, not only 2-adic, non-uniformity of n² mod b^(G+1), present at prime powers
  too; there it is harmless for the same reason.
- **Best gap found:** ≈ b^(−(G − t)/2) with t ≤ ρb ≤ ηb/32 and G ≈ 0.6ηb, i.e. e^(−(0.28η + o(1))·b ln b), far below
  e^(−100b) and e^(−1.1b) for large b. **CommonSparse is not refuted** [C at b ≤ 14, G ≤ 4; scaling J].
- **A digit-structured k** (E below) gives atoms ≈ 1 on at most log_b H positions; it does not help a witness.

## D. Lemmas N9.3, N9.4, N9.5 and lead (i) [P unless marked]

- **N9.3**: correct: with f, e ≤ a, z·b^a/q reduces to a denominator dividing q₂ (coprime to b, ≤ H), error ≤ H/(q·b^a);
  uniqueness of the reduced fraction holds (two within H/A differ by ≥ 1/H² > 2H/A). `restore_coeff`'s use of NearGrid
  and spacing taken from N6's referee [L]; loss ≤ H^(−28) under H^40 ≤ b^a, b^m checked.
- **N9.4**: proof correct; constant wrong (E1). Mass ≤ 2 from `sample_l1` taken as stated [L].
- **N9.5**: correct (geometric-sum bound 1/(2‖α‖); one of two consecutive atoms has ‖β − x‖ ≥ δ_i/2; δ_i = ‖(b−1)x_i‖).
- **Lead (i)**: correct: b even ⇒ y ≡ d₀(y) mod 2, so (−1)^(d₀(y)) = e(y/2), coefficient 1 at 1/2, with T = {G}.

## E. Route R and Lemma S_avg [P, J]

- S_avg is stated exactly enough to be attacked; its hypotheses (H^40 ≤ b^a, b^m) are those of `make_rows` [L]. That the
  2-adic L¹ must be ≤ ~b⁶H^(−25) rests on `RowSpec` (err ≤ H^(−28)) [L] and on `diff_mass` being the only reader of
  `near` (N9 [J]; I did not read `Rows`, `low_mass`, `summed`). The consumer's own budget is far wider (e^(−100b)), so the
  H^(−25) is forced only for a proof routed through `Rows`, as N9 says.
- **Refutation attempt of the worst-case form:** for k = A·c/2^f with c ≈ j·2^f/(b−1) and β = j/(b−1), the base-b digits
  of cℓ^f are constant (= j) over about log_b(2^f) ≤ log_b H positions, so atoms ≈ 1 there; outside, generic. Since
  c/2^f and j/(b−1) differ by ≥ 1/(2^f(b−1)) ≥ 1/H², the stretch is at most log_b H, which is exactly the allowance
  "κ(a − log_b H)" in S_avg's digit form. Not refuted [P for the stretch bound; J that nothing better exists].
- Table §3.4: R1 right (with the e^(−100b) form it is the unchanged `near_bound` proof); **R2 can be marked proved for
  `normalize_words`/`remove_phase`** (§B), [J] for `sparse_band`; R5 constant per E1; R10, R11 right; R7 open; R8 [J].

## F. What the record may say

- **Z12.12's hypothesis is false.** `BridgeInput p (density p)` over F₂ (port spectrum, denominators coprime to b) is
  false for every p with C₀ > 0 and 0 < η ≤ 1/20 (indeed for every ρ ≥ 0), and so is `SparseEstimate` there: an explicit
  per-position 2-adic witness, gap ≈ 2^(−(G+1)/2)·|A_b| (N9.1; one author, refereed once here; toy-checked). Z12.12's
  conditional statement is therefore vacuous as written and must be re-based. It does not contradict the compiled
  theorems at prime powers (§A(iii)).
- **Corrected conditional statement (on paper, not compiled):** IF CommonSparse(p) holds over F₂ (one common phased
  character off at most ρb positions, some ρ > 0, budget e^(−100b), for every p with C₀ = 100000001 and 0 < η ≤ 1/20, or
  all small η) THEN there is a B (≥ 2^120000, not effective) such that every b ∈ F₂ with b ≥ B has a nice number — given
  Z12.9–Z12.11 at their levels, with `near_bound`, `common_of_split`, `common_of_character` (and the producers'
  `SparseComparison` type) restated for the common class: the proofs go through verbatim because every branch already
  has one χ off T ∪ S [P].
- The rest of N10's chain is untouched: `FarEstimate`, `ManyEstimates`, `discrepancy_of_products`, the kernel,
  `MainEvaluation` and the spectrum do not read the sparse estimate or per-position phases [L].
- Qualifiers: CommonSparse is not shown false (kill attempt §C failed; best gap e^(−Θ(b ln b)) heuristically);
  it is open; S_avg is one route to it. No restated consumer is compiled.

## Slips

- One Python heredoc edit of my own `toy.py` ran on ivory without the nice/timeout wrapper (instantaneous string
  replacement). A first run of `toy.py` failed at once (no numpy on ivory; `toyA.out` holds that traceback) and was
  rewritten in pure Python.
- Nothing under /tmp or /dev/shm; no subagents; no Lean; nothing sent; patch and sources read in place only.
