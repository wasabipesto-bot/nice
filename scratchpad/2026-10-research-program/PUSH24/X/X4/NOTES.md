# X4: counting without visiting, per subtree, with the exact digit expansion (2026-12-12, 02:50–03:00 UTC)

Labels: **[P]** proved here (short proofs below) or plain computation; **[M]** measured; **[J]** judged.

## What was tried

The earlier verdict (BX.3; `BX/a2-digitsets` I3) was about *global* counting: Ryser/Walsh over all n, 2^b terms.
X4 localises it: on one subtree of the search (n ≡ r mod b^s, leading j digits of n fixed; X points) the
certified digits U are known, a nice n needs every uncertified output digit in C = complement of U (a product of
single-digit indicators), and exactly C (2^|C| product events by inclusion–exclusion over C, not 2^b). The D3
expansion writes a product event exactly in characters, and its transform factorises digit-wise:
F̂(A) = ∏_t φ_t(A·b^t/N), φ_t(θ) = b^−1·Σ_{d allowed at t} e(−dθ) (so coefficients are free; the cost is the sums
S(A) = Σ_{n in subtree} e(A·n^e/N)). Hoped-for certificate: a few exactly computed terms (the main term, the
resonant or "structured" frequencies) plus bounds on the rest (Weyl, inverse theorem: D2/D4.4) giving "< 1".

## Results

**1. [P] No absolute-value certificate ever certifies an empty subtree.** Let G be any function on
ℤ/N₂ × ℤ/N₃ that is not identically zero (the nice event, or any product event, as a function of
(n² mod N₂, n³ mod N₃)), P a non-empty set of n, and T = Σ_{A,B} |Ĝ(A,B)|·|S(A,B)|. For any translate
(v₂, v₃), Σ_{n∈P} G(n² − v₂, n³ − v₃) = Σ_{A,B} Ĝ(A,B)·e(−Av₂/N₂ − Bv₃/N₃)·S(A,B), so T ≥ that count for every
translate. Pick n₀ ∈ P and (m₂, m₃) with G(m₂, m₃) = 1 and put v_e = n₀^e − m_e: the count is ≥ 1. Hence
**T ≥ 1**, and T ≥ max over translates of the count. Any certificate "main term + Σ (upper bound on |term|)" is
≥ T, and the D3/D4 form Σ_𝐡 Wt(𝐡)·(bound on |S(𝐡)|) over per-position frequency vectors is ≥ T as well (group the
vectors 𝐡 by (A, B) = (Σ h_i b^(w₂−t_i−1), Σ h_i b^(w₃−t_i−1)), triangle inequality). So the Weyl / inverse-theorem
machinery, however sharp, never yields "this subtree holds no nice number"; it yields asymptotic counts only.
Checked: T ≥ max of 64 random translates and ≥ 1 in every subtree run (out_e1_*), e.g. b = 12: T = 27–103
while the true event count is 0–7.

**2. [P + M] The cheap frequency families are the two trees.** For the subgroup K_k = {A : b^(w−k) | A}
(sums over it see only n^e mod b^k, so they are complete and trivial), Σ_{A∈K_k} F̂(A)·S(A) = (#x whose low k
digits pass) × ∏_{t≥k} |allowed_t|/b exactly: the low-tree node at depth k with the uniform model above it, and
the majorant supported on K_k is the low-tree indicator itself (verified exactly k = 0…5, out_e3_b12.txt). The
low frequencies |A| ≤ N/b^k resolve n^e to relative precision b^−k, i.e. leading digits: the high tree, up to
Fejér-type smearing [J]. Neither carries a certificate on its own (out_e3: with everything else bounded in
modulus the bound stays 18–60 at b = 12, versus a true count 0).

**3. [M] The smallest truncation that certifies needs far more terms than the subtree has points.** Best case
for any method: the kept terms computed exactly and the dropped ones bounded by their *exact* moduli, terms
kept in the most favourable order (largest |F̂S| first). Since the true count is Re Σ_all = 0, the bound equals
Σ_rest|τ| − Re Σ_rest τ, so the dropped part must have ℓ¹ mass about 1 or less. Square-only event (the
largest frequency space we can enumerate):

| base | subtree | X | frequencies N | k* (terms needed) | k*/X |
|---|---|---|---|---|---|
| 12 | s = 1, j = 1, three empty subtrees (exact, e1) | 4–12 | 248,832 | 21,902–139,680 | 2,375–34,920 |
| 17–20 | s = 1, j = 1 (sampled, e2) | 289–400 | 4.1·10⁸–2.6·10¹⁰ | 0.04–0.96·N (0.04–0.05 at b = 19) | 1.1·10⁶–6.2·10⁷ |
| 17–20 | s = 2, j = 1 (sampled, e2) | 17–20 | same | 0.04–0.89·N | 1.4·10⁷–1.1·10⁹ |

The sampled estimator reproduces the exact k* at b = 12 (28,530 against 28,501 on the full spectrum; 29,010
from 2·10⁴ samples). k*/X grows with b because N = b^ℓ(n^e) ≈ b^(2L) (square; b^(3L) cube; b^b jointly) while
X ≈ b^(L−s−j). The reason is structural: |F̂(A)| decays only like ∏ 1/(2|h_t|) per position (F4), so the ℓ¹ mass
(17–3,400 at these sizes) is spread over essentially all N frequencies, and the dropped sums have |S| ≈ √X with
random phases. Even at zero cost per sum (complete sums, or Hiary-type fast evaluation of quadratic sums), the
term count alone is ≥ X by factors 10³–10⁹ here. The F5 zeros (multiples of b) and digit-set zeros remove a
constant share (0–73 % of frequencies at b = 12), not an exponent.

**4. [P, accounting] Localised Ryser is worse, not better.** Exactness needs 2^|C| restricted counts per
subtree, each a product event with the frequency count above; at base 64 a surviving pair has |C| = 27, i.e.
1.3·10⁸ counts per pair where the search pays about one test.

Not done: the joint (square × cube) event at full spectrum (b^b frequencies; out of reach even at b = 10); result 1
covers it by proof, result 3 only by the square-only proxy. A majorant with small *non-subgroup* Fourier support
(Beurling–Selberg in several digits) is not excluded by proof [J: its mean must be < 1/X while it dominates a
product indicator whose translates all reach 1 somewhere; I see no way, and result 2 shows the natural supports
give the trees].

## Verdict: **fails** (kill criterion (a) and (b) both met)

For the dead-ends file: *Counting a subtree through the exact digit expansion (BLUEPRINT-6 D3, transforms
factorise digit-wise) cannot certify emptiness: every bound of the form "main term + bounds on the moduli of the
other terms" is at least the largest count over translates of the event, hence ≥ 1, however strong the Weyl or
inverse-theorem input [P]; exact truncation needs the dropped terms' ℓ¹ mass below 1, which at bases 12–20 means
keeping 10³–10⁹ times more frequencies than the subtree has points, and the only frequency families with cheap
sums (subgroups b^(w−k) | A, low |A|) reproduce the low and high digit trees [P/M] (`PUSH24/X/X4/NOTES.md`).*

Files: `e1_subtree_fourier.py` (exact full spectrum; out_e1_b10*.txt, out_e1_b12_sq_s1j1.txt, out_e1_b13_sq_s1j1.txt),
`e2_sampled_kstar.py` (out_e2_b12_check.txt validation, out_e2_b17_20.txt), `e3_structured.py` (out_e3_b12.txt).
