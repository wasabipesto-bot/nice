# PR 114 (`half-353`), referee B

Written 2026-12-20 (UTC clock read 02:41 just before finishing). Working files: `contrib-checks/pr114/B/`. Computation
on the M4 in `~/claude/contrib-check-pr114-b/` (one niced process at a time). I did not run or copy `check.js`.

## Verdict

**PROVED AS STATED.** I re-derived §§2–6 line by line from the foundations and found no gap. Every new
ingredient holds as written:
- the spacing lemma (2);
- the quadratic-sum lemma (3) with its Kuzmin–Landau step;
- the weighted pigeonhole;
- the translation identity in (5);
- the denominator-dependent covering (4);
- the two-digit envelope (6) and its pairing (7);
- the grouped arc mass (9)–(10);
- the error sums (11)–(12);
- the binomial comparison.

The envelope is never exceeded in my tests. All the margins at k = 353 hold in exact arithmetic. Each later step
gets easier as k grows; (8) is the only binding one.

## Recordable statement

The statement covers every b = 2^k with k ≥ 353 and 4 ∤ k. Fix any residue class r (mod b − 1) with r²(r + 1) ≡ 0,
and take n uniform on A_r. Then:
- |P(S(n) = b/2) − P(S_mod = b/2)| < 2b^(−2), where S_mod is the model with D = 4096 edge positions per end and an
  independent Bin(b − 16384, 1/2) count;
- hence P(S(n) = b/2) ≥ 0.79/√b, so the same bound holds on A_b.

S counts the digits below b/2 in the ordinary base-b words of n² and n³, leading digits included.

The margins:
- **(8)** G^45 ≤ b is the binding inequality. It holds for every k ≥ 353: I checked it exactly for each k up to
  200,000 with ln 2 < .6932, and the derivative argument covers the tail. It fails at k = 352, so 353 is the sharp
  cutoff of this method.
- **The final constant** has a margin of about .0078 above .79.
- **All other margins** hold by hundreds of powers of b.

Nothing is claimed for the Lean theorem.

## What I re-derived (no gaps found)

**(2) Spacing.**
- Dirichlet approximation, then reduction: this only shrinks ν.
- The count of z ≤ H|ν| + 2 uses qε ≤ 1/4.
- At most 1 + 2ε/|ν| values of l per z, because gcd(a, q) = 1.
- The three terms are at most 5ηH/16. This gives |ν| ≤ 64ε/(11ηH) ≤ 16ε/(ηH).

**(3) Quadratic sum.**
- Shift count: if fewer than d²M/4 shifts are good, then M ≤ 4/d², a contradiction.
- (2) applied with η = d²/4 and ε = 4/(d²M): the hypotheses reduce to M ≥ 512d⁻⁴. The result is
  ‖2qA‖ ≤ 2⁸d⁻⁴/M².
- Progressions mod 2q have increments 2qB + ν(2x + 2q). Their perturbation is below λ/2 when λ > 4M|ν|.
- Abel summation with c = 1/(1 − e(δ)) = ½ + (i/2)cot πδ: |c| ≤ 1/(2λ), and the variation is ≤ 2/(πλ). This
  bounds each progression sum by 4/λ.
- So λ ≤ 4M|ν| + 8q/(dM) ≤ 2¹⁰d⁻⁴/M + 2⁸d⁻³/M ≤ 2¹²d⁻⁴/M.

**§3.**
- The phase coefficients are c³α₃ and c²(α₂ + 3n₁α₃).
- Σ_good d_l ≥ M/(4T²) needs only M ≥ 4T².
- q ≤ 2¹¹T⁴.
- Σ_{q≤Q} √(32/q) < 2√(32Q) = 2⁹T², exactly as claimed, so the pigeonhole gives ηM shifts.
- Identity: c·2qB − (cl + 2n₁)·6qlc³α₃ = 4qlc³α₂, checked by expansion. Also 2²⁴ + 9·2²⁰ < 2²⁵.
- (2) conditions: M² ≥ 2³⁶T¹² is needed (2⁵²T¹⁶ is available), and M ≥ 2⁴¹bT¹².
- Final denominators: 6qq′c³ ≤ 2²⁸b³T⁸ and 4qq′c³ ≤ 2²⁷b³T⁸.
- Against (1): 2³⁵T¹²/M³ ≤ W_T b^(−w₃) needs b^(w₃) ≤ 2⁹b⁴M³ (64b⁴M³ is available).
  2⁴⁰bT¹²/M² ≤ W_T b^(−w₂) needs b^(w₂) ≤ 16b³M² (equality of constants).
- Reducing the fraction keeps (4).

**§4 envelope.**
- sup_θ|φ_f(t)| = (2/b)|Σ_{d<b/2} e(−dt)|, which equals (2/b)|sin(πbt/2)|/|sin πt|. The model factor |μφ₁| is
  bounded by the same quantity.
- ‖t‖ ≥ r/b on the cell [a/b, (a+1)/b), and 1/sin x ≤ 1/x + 1 on (0, π/2].
- |sin(π(a+v)/2)| ≤ |sin(π(a + a′/b)/2)| + π/(2b).
- **Is the dependence really one step?** Yes. The factor at position i is bounded by a function of
  (a_{i+1}, a_{i+2}) alone. The rest of v enters only through |v − a′/b| < 1/b, which is paid by π/(2b). So the
  envelope product is a first-order chain, and summing forward is valid: Σ_{a₁}g(a₁, a₂) ≤ G for every a₂, and so on
  along the string.
- **The pairing in (7).** With x = a′/b, a = r gives |sin(π(r+x)/2)|. Since b is even, a = b − 1 − r gives
  |sin(π(r+1−x)/2)|. For either parity of r the pair is {|sin(πx/2)|, |cos(πx/2)|}, so the sum is ≤ √2. Note that
  the sign of x flips between the two members; the pairing still works.
- The resulting sum is 2 + (√2 + π/b)((2/π)(1 + ln b) + 1) ≤ G. With the supremum over a′ in place of a fixed a′,
  the same estimate (2 in place of √2) gives ≤ 2G.

**§5 arc mass.**
- p = 2i + 1 gives an enlarged arc of length ≤ 2b^(−p) ≤ b^(−2i). It holds at most two centres with denominator
  ≤ b^i.
- The enlargement W_T b^(1−i−w) is ≤ b^(−p)/2, because b^s > 2W_T b^(1−i) and p + s ≤ w.
- Each centre's arc is shorter than b^(s−w), so it meets at most 2 cells. That leaves ≤ 4 middle strings per prefix.
- The prefix's last factor depends on the next digit; taking the supremum costs 2G. The suffix ends at a fixed
  trailing zero, giving G^s.
- s ≤ 7 − i + 12 log_b T needs 45/k < 1. I ≤ 5 + 8 log_b T.
- Geometric sum ≤ 2. Result: 32G^(13+20 log_b T), which is (9).
- (10), three ranges:
  - both words covered: 2¹⁰G^(26+40 log_b T);
  - only the cube covered: w₂ ≤ 5 + 86/k + 24 log_b T;
  - short range: w₂ + w₃ ≤ 7 + 140/k + 40 log_b T.

  Every nonzero Z falls in one of the three.
- **Edge-only use of (9) at T₀ = b¹²⁸:**
  - Q ≤ b¹⁰²⁸ and W ≤ b¹⁵⁴¹.
  - The prefix is ≤ 2057 digits and the suffix ≤ 1543, both below D = 4096. So the bound uses edge factors only, and
    the edges are identical in the true and the model products.
  - The interior is handled separately for each centre:
    - **dyadic centre:** u | b¹⁰²⁸, so ‖b^iα‖ ≤ b^(−2556) at interior indices;
    - **non-dyadic centre:** ‖b^i a/u‖ ≥ 1/u. Any 1029 consecutive indices contain one with distance ≥ 1/(2b), so
      some interior index has ‖b^iα‖ ≥ 1/(3b). There are ≥ b/4000 disjoint blocks, giving .96^(b/4000) ≤
      exp(−b/97,987).

**§6.**
- With T = 2^l T₀: (2/T)·2¹⁰G^(26+44 log_b 2T) ≤ 2¹²b^(26/45)T^(−1/45).
- The sum over l is < 128 times the first term.
- The covering at T₀ holds because M ≥ b^((w₂−3)/2)/4.
- C10 Lemmas 8.1–8.2 apply: x = 2D − S_edge satisfies 2|x| ≤ (b − 4D)/2. They give
  c_{M′/2}(1 − 16D²/M′) ≥ √(2/(π(b+1)))·(1 − 16D²/(b − 4D)).

**C10 as cited** (checked against its statements):
- Lemma 1.2 needs b ≥ 64. It also gives M_r ≥ 1, so every eligible class is nonempty.
- Lemma 2.1 and §2.3: the edge/middle model needs 4D < b and 2D ≤ w₂.
- Lemma 3.2 (.96, b ≥ 64).
- Lemma 3.3 (|φ − μφ₁| ≤ 2πb‖t‖).
- Lemmas 8.1–8.2.

Nothing in C10 that is used needs k larger than 353. C10 §§4–7 (the old inverse theorem) are not used: §3 here
replaces them and is self-contained.

## Tests (own code; outputs in `B/`)

**1. Envelope against the exact factor** (`envtest.c`, outputs `envtest.out` and `envtest2.out`).
- Ranges: b = 2^k for k = 1…14. Exact sup over θ, computed by direct summation for k ≤ 8 at the maximising θ and at
  θ = 0, ¼, ½; closed form for larger k. The model factor |μφ₁| was tested too.
- Mesh: every cell a, with 1024–4096 points in v and every a′ at offsets 0, 10⁻¹⁵, 10⁻⁹, ½, 1 − 10⁻⁹, 1 − 10⁻¹⁵
  (the carries).
- Adversarial points:
  - dyadic t = j/2^m for m up to 3k + 4, and ±10⁻¹²;
  - b^(−i)(1 ± 10⁻⁶, 1 ± 1/b, ½, 2) and their reflections;
  - neighbourhoods of 1/3, 2/3, 1/6, 5/6, 1/7, 1/5 and of {b^p/3} etc.
- Result: **no violation** in up to 1.6·10⁹ points per base. Two apparent excesses of 1.8·10⁻¹⁵ occur in cap cells
  (r = 0, envelope 1, where |φ| ≤ 1 trivially); they are double rounding.
- In uncapped cells the smallest slack is positive and scales like b⁻² (1.1·10⁻⁸ at b = 16384), at t ≈ ½ with a = b/2
  and a′ = 0, where the π/(2b) term is the slack.

**2. (7) and the chain sums** (`sumtest.c`, output `sumtest.out`).
- max_{a′} Σ_a g(a, a′) is below the stated intermediate bound and below G for every k ≥ 3, up to k = 13. At k ≤ 2
  only the intermediate bound exceeds G; the sum itself is still ≤ G (irrelevant at k ≥ 353).
- Σ_a sup_{a′} g ≤ 2G.
- Transfer-matrix chain sums: ≤ G^w with the trailing zero, and ≤ 2G^w with a free follower (b ≤ 1024, w ≤ 6).
- Exhaustive true sums Σ_h ∏_i ψ(b^i h/b^w) are ≤ the envelope sums, pointwise as well (b ≤ 16).
- Also confirmed: sup ψ on ‖t‖ ≥ 1/(3b) is .9549 for b ≥ 64, and |φ − μφ₁| ≤ (π/2)b‖t‖.

**3. §2 lemmas on exact data** (`lemtest.c` and `lemtest2.c`; phases with denominator 2⁴⁰ in 128-bit integers).
- (2): β = a/q₀ + ν scanned across η ∈ {1, …, 1/16} and two values of H; 800 configurations met the hypotheses. Worst
  ratio of (achieved)/(claimed bound) = 0.06.
- (3): M = 2¹⁶, N ∈ {M, 3M/4}, A and B near rationals with q ≤ 4; 40 configurations met M ≥ 2¹⁴d⁻⁴. Worst ratio
  0.0013.
- No refutation. These tests are weak by nature: the hypotheses force near-trivial instances, and the lemmas have a
  lot of room. The proofs were checked by hand above.

**4. Exact margins** (`margins.py`, output `margins.out`): every margin listed above is ok.
- One check line of mine is mis-coded and prints FAIL: it compares a product of two negatives with 0. Its intended
  inequality, ln .96/4000 < −1/100000, is printed in the same line and holds: ln .96 = −.04082.

**5. True proportion on the sieve**, given as P·√b (the theorem claims nothing here, and the asymptotic value is
√(2/π) = .7979):

| k | method | per class | pooled |
|---|---|---|---|
| 1 | exact | 0 | 0 |
| 2 | exact | class r = 0 is empty | 0 |
| 3 | exact | 2.83 and 0 (one root each) | 1.41 |
| 5 | exact, 1.5·10⁸ roots (`k5.out`) | .7449 and .7444 | .7446 |
| 6 | sample, 5·10⁵ per class, 8 classes | .767–.777 | .771 |
| 7 | sample, 5·10⁵ per class | .794 and .795 | .795 |
| 9 | sample, 10⁵ per class | .768–.809 | .797 |
| 10 | sample, 10⁵ per class | .766–.826 | .800 |
| 11 | sample, 10⁵ per class | .803–.836 | .814 |

Standard errors of P·√b: .003–.004 at k = 6, 7; .013–.02 at k = 9, 10, 11.

The shape is right: P·√b approaches √(2/π) from below at k = 5, 6 (edge effects) and sits around .79–.80 by k = 7–10.
The constant .79 is close to the truth, which is why the margin at 353 is small. k = 13 was not completed (my
script's print limit). No sampled class sits meaningfully below .79 at k ≥ 7 beyond about 2 standard errors.

## Not checked

- Lean: none submitted.
- The inverse estimate (4) itself on real Z(h): at testable b the constants make it vacuous, since Q_T exceeds b^w.
  It was checked by hand only.
- C10 Lemma 2.1 and §2.3 were taken as checked in C10's readings. I re-read their statements; they are used with
  D = 4096 unchanged.

## Rule compliance

- On ivory: reading and writing only, no computation, nothing under /tmp.
- All compilation and runs on the M4 inside `~/claude/contrib-check-pr114-b/`, one niced process at a time.
- One detached run (the sampler, PID 17671) finished. Nothing of mine is left running on ivory or the M4.
- I did not use eventeo. I did not read the A files or the other pull requests' files.
- I did not write to `PLAN-2026-12-13.md`: the assignment overrides the brief there.
