Verdicts: 1 N7.0 and R14 CONFIRMED AFTER THE REPAIR GIVEN (N7.0 right; the judgement [J] that the tests carry non-tiny energy on N7.0's modes is contradicted by exact data, and the failure is sharper than stated: the lemmas `low_grid_mixing` and `low_pair_bound` in their uniform form are FALSE at b = 2ℓ in the needed range, §A) · 2 N7.1 CONFIRMED (needs ScaleAC's c ≤ R¹⁷, J ≤ R⁵ carried down to `slope_testAC`, §B) · 3 N7.2 CONFIRMED · 4 N7.3, N7.4 CONFIRMED, constant derived: C ≤ 7 · 5 R16, R22 CONFIRMED at the Lean level (R22's paper text read by nobody) · 6 table and verdict CONFIRMED AFTER THE REPAIR GIVEN (wording of R14, §F).

# N7 referee: independent check of Z12/N7-CONSUMERS.md

Labels: [P] proved here by the referee, [C] computed here (program and range), [L] read in the Lean text, not
re-proved, [J] judgement. Working files `Z12/n7-ref/` (`energy.py` → `energy.out`, `n70.py` → `n70.out`; pure Python,
exact integers or `Fraction`, plus one floating DFT). No source text of the outside package or of the port is copied:
declaration names, single quoted statements, words. Sources read: the regenerated layer `audit-lean/gen39/`
(LowFourier, AuxNice3, AuxDistribution, AuxDense, AuxSelection, AuxCentered, AuxSlopes), the outside package
(UpperSlopeDelta, UpperSlopeSelect, UpperSlopeDiscard, UpperSlopePool, UpperSlopeMass, BucketColumn, BucketSquare,
UpperLayoutPlenty, UpperSlopeComplete), and the port patch (read-only, left in place) for `mode_energy`,
`low_grid_mixing`, `weighted_line`, `absorb_ge`, `block_mix`, `block_step`, `no_smallAC`, `BoxAC`, `ScaleAC.box`.

## State and next step

- 22:18 UTC (date -u): brief, rules, N7 report read; report file created. Next: read the Lean sources.
- 22:21 UTC (date -u): read the R14 chain (gen39 + patch). Single-wave counterexample to `low_pair_bound` found [P].
- 22:24 UTC (date -u): `n7-ref/energy.py` under `timeout 20` on ivory (6 s, load 0.10) → `energy.out`.
- 22:25 UTC (date -u): `n7-ref/n70.py` (under a second) → `n70.out`. Read B, C, D, E consumers.
- 22:26 UTC (date -u): report written. Nothing of mine runs anywhere (ps read). The M4 and eventeo were not used.
  Next step for the director: §A.5 (the f-specific form of the low transfer) is the one open mathematical item.

## Errors and missed hypotheses (first)

1. **R14 is sharper than "route-level" [P].** At b = 2ℓ the package's lemma `low_pair_bound` (port form: one
   saving p₀^a, arbitrary weights w with ‖w‖ ≤ 1, arbitrary fibre-centred f with ‖f‖ ≤ 1), transplanted with
   B = b^(k+1), K = b^k, is false as soon as X > 111·2^(k+2) — in particular for X = b^u, k + 1 = 16u, b ≥ 2^17,
   hence in the whole range `block_mix` needs. Proof in §A.3. The same single wave refutes `low_grid_mixing` (it is
   a statement over ALL fibre-centred f, so N7.0's one mode already is a counterexample). So the intermediate
   lemmas are (K) at b = 2ℓ; only `block_mix`/`block_step` for the actual tests remain (O).
2. **The judgement [J] of N7 §2.1 ("I see no reason" for tiny energy on the 2-adic modes) is contradicted [C, P-sketch].**
   For the actual centred test `fluct` the modes of N7.0 carry energy fraction ≈ 0.06/ℓ^(2k) (table §A.4), and
   their share of the needed quantity is below 10 % of the total at every case computed. The f-specific
   variant (bound Σ_p (N_p/B)|c_p(f)|² directly for the tests) is not excluded by N7.0 and the data point its way.
3. **N7.1's hypothesis must be carried down (not an error of the lemma) [P].** The ℓ-adic argument needs
   3c|j| < ℓ^(42g), i.e. ScaleAC's c ≤ R¹⁷ and J ≤ R⁵. `slope_testAC`, `actual_slopeAC`, `poly_testAC` carry only
   3cJ ≤ A = R⁴²; under that alone v_ℓ(3cj) ≥ 42g is possible (c = ℓ^(42g), j = 1). Their only caller in the closure
   is under `ScaleAC` [L], so the restatement must add "3cJ < ℓ^(42g)" (or the two ScaleAC bounds) to all three.
4. Minor: N7 §0 writes the open statement for "b = 2ℓ ≥ B"; the port's `block_step` has b = p^A with
   8192 ≤ s, 2^s ≤ b; at b = 2ℓ read "b ≥ 2^s, s ≥ 8192" (B undefined there).

## A. R14 (claim 1)

**A.1 Prop N7.0 [P, C].** p = (ℓ^(k+1)w₁, ℓ^(k+1)w), w odd, w < 2^(k+1). Not killed: killed means B ∣ p_i·K for both
i, i.e. p_i even and ℓ ∣ p_i; here p₂ is odd. With w₁ = 0:
B ∣ 3ℓ^(k+1)w s² ⇔ 2^(k+1) ∣ s² (the ℓ-part is automatic) ⇔ 2^⌈(k+1)/2⌉ ∣ s; so N_p/B = 2^(−⌈(k+1)/2⌉) and a uniform
X with X·N_p ≤ 2B forces X ≤ 2^(⌈(k+1)/2⌉+1). [C] `n70.py`: max over odd w of N_p/B equals 2^(−⌈(k+1)/2⌉) exactly for
b = 6 (k ≤ 3), 10, 14 (k ≤ 2). With k + 1 = 16u: X ≤ 2^(8u+1), while `absorb_ge` needs 111·20^(4d)b⁶ ≤ b^u, d ≥ 96u.
CONFIRMED.

**A.2 Readings [L].** (i) `mode_energy` (port): for each mode p, either p₀^e ∣ p₁p₀^k and p₀^e ∣ p₂p₀^k (then
`coarse_zero` gives coefficient 0, from `fiberZero`: zero fibre sums mod K), or the bound
"(p₀:ℝ)^a * (∑ x ∈ range (p₀^e), normSq (resonant …)) ≤ (p₀:ℝ)^e*2*normSq (coeff …)" with one a for all p; 
`low_grid_mixing` sums it by Parseval. "Killed" at b = 2ℓ with B = b^(k+1), K = b^k is B ∣ p_iK for both i; N7.0's
modes are not killed (A.1). Confirmed. (ii) `block_mix` (port) takes X = b^u, R = b^(r−u), d = r + k + 1, hypotheses
12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u, and `absorb_ge`: "111*20^(4*d)*b^6 ≤ b^u" feeding `rate_step`'s
"111*20^(4*d)*b^6 ≤ X". Confirmed as the report states. (iii) The port's `block_step`: ν with D ν ≤ 4, b = p^A,
8192 ≤ s, 2^s ≤ b, the same four parameter relations, room "b + 4*(r+k+1) ≤ 2*size ν"; conclusion
"|normalized ν (r+k+1) - normalized ν (r+k)| ≤ 1/(b:ℝ)^3". The open statement of N7 §0 is this conclusion with
b = 2ℓ in place of b = p^A (see error 4). Its proof sums `block_mix` over all subsets P of tokens (signed tests
`signedTest ν P`, `signedTest ν Pᶜ`), so V there is a signed test, not an arbitrary function.

**A.3 The single-wave counterexample [P].** Let B = b^(k+1), b = 2ℓ, P = b^r with r ≥ k + 1, f = wave B p with
p = (0, ℓ^(k+1)) (‖f‖ = 1, fibre sums mod K vanish because p is not killed). For n = x + Pz the cube offset is
⌊x³/P⌋ + 3x²z + 3xPz² + P²z³ ≡ c(x) + 3x²z (mod 2^(k+1)), since 2^(k+1) ∣ P. Hence the line mean of f at slope x is
e(c(x)/2^(k+1))·[2^(k+1) ∣ 3x²] = e(c(x)/2^(k+1))·[2^⌈(k+1)/2⌉ ∣ x]. With w(x) = conj e(c(x)/2^(k+1)) the weighted sum
equals P·2^(−⌈(k+1)/2⌉), so its square is P²·2^(−2⌈(k+1)/2⌉) ≥ P²/2^(k+2). In `block_mix`'s instance the right side of
`low_pair_bound` is at most 111·P²/X (`cost_square`). So the lemma requires X ≤ 111·2^(k+2) = 111·2^(16u+1); with
X = b^u this fails once b ≥ 2^17 (then b^u ≥ 2^(17u) > 222·2^(16u) for u ≥ 8), so for every b ≥ 2^8192. A real version (cos instead of e, real
weights ±) loses a factor ≤ 4 and fails the same way. ∎ This is stronger than N7.0: it excludes any mode-dependent
saving or weighted Parseval that uses only the hypotheses of `low_pair_bound` (bounded weights, fibre-centred f).

**A.4 Energy of the actual test on N7.0's modes [C].** `energy.py`: f = `fluct b k 1 D`, D = range b (test
"low digits and top pair all distinct", centred by the fill factor), exact f, floating 2-D DFT on (ℤ/B)², exact N_p.
ρ_f = Σ_(p not killed)(N_p/B)|c_p|²/Σ|c_p|² (what f needs: X ≤ 2/ρ_f); E2 = energy fraction on non-killed p with
ℓ^(k+1) ∣ p₁, p₂; ρE2 = their share of ρ_f.

| b | k | B | ρ_f | b^(−(k+1)/2) | E2 | ρE2 |
|---|---|---|---|---|---|---|
| 6 | 1 | 36 | 0.174 | 0.167 | 7.8e-3 | 4.8e-3 |
| 10 | 1 | 100 | 0.076 | 0.100 | 2.4e-3 | 1.5e-3 |
| 14 | 1 | 196 | 0.049 | 0.071 | 9.9e-4 | 6.1e-4 |
| 6 | 2 | 216 | 0.044 | 0.068 | 7.7e-4 | 2.8e-4 |
| 8 (=2³) | 1 | 64 | 0.099 | 0.125 | — | — |

E2·ℓ^(2k) ≈ 0.070, 0.059, 0.049, 0.063: the N7.0 modes carry ≈ c/ℓ^(2k) of the energy, and ρ_f tracks
b^(−(k+1)/2) as at the prime-power control. Mechanism [P-sketch, not a proof]: on ℓ^(k+1)∣p the character sees x
only mod 2^(k+1); since b^k ≡ 2^k·(odd) there, the top digit's parity is hidden behind the residue of the low part
mod 2^(k+1), whose distribution over [0, b^k) is uniform up to 1/ℓ^k. Limits: tiny sizes (k ≤ 2), one test family
(D = range b), not the signed tests of `block_step`, not D ν ≤ 4; nothing at the precision 16^(−d)b^(−3).

**A.5 Class and what the route excludes [P, J].** Excluded: every argument that passes through `low_pair_bound`
or `low_grid_mixing` as stated (A.3). Not excluded: a bound on Σ_p (N_p/B)|c_p(f)|² for the actual signed tests
(A.4 points this way); arguments using that the weights are functions of the low word — for the A.3 wave I checked
[P] that weights U(lowWord x) cancel it: x with v₂(x) = v, 2v ≥ k + 1, r ≥ 3v + k + 1 is determined by its low word
only up to x + j·ℓ^r 2^(r−2v), which shifts c(x) by 3x′²j (x′ odd) mod 2^(k+1), a full character sum; x with larger
v₂ were not treated); TL.6's conditioning on classes mod 2^m (not read by me). Neither refuted nor proved: (O) is the
right class for `block_step`; the intermediate lemmas are (K) at b = 2ℓ (error 1). Parity data of N7 (`parity.py`,
read): one parity statistic of the top digit of n², r = 1, k ≤ 3, b ≤ 16; they show decay and nothing at the
needed precision; agreed.

## B. N7.1 (claim 2)

**Proof [P].** Hypotheses: b = 2ℓ, ℓ odd prime, b ≥ 6, R = b^g (g ≥ 1), A = R⁴², W = b^x, L with R⁴³⁰ ≤ L and
L¹⁶ ≤ W, 36 ≤ R, 0 < c ≤ R¹⁷, 0 < J ≤ R⁵, 0 < |j| < J (from `transferAC`: "|j| < J", j ≠ 0 after the case split),
a ∈ ℤ, 0 < m ≤ 4L⁴. (1) 3c|j| < 3R²² < ℓ^(42g), where the last is 3b^(22g) < b^(42g)/2^(42g) ⇔ 3·2^(42g) < b^(20g);
true for b ≥ 6, g ≥ 1 since 6²⁰/2⁴² = 3²⁰/2²² ≈ 832 > 3. So v_ℓ(3cj) < 42g (j of either sign: valuations of |j|).
(2) If a ≠ 0, v_ℓ(Aa) ≥ 42g > v_ℓ(3cj), so v_ℓ(a′) = v_ℓ(3cj); if a = 0, a′ = 3cj (a′ ≠ 0 since c, j ≠ 0).
(3) ℓ^(v_ℓ(a′m)) ≤ 3c|j|·m < 3R²²·4L⁴ ≤ 12L^(4+22/430) < L⁸ (L ≥ 36⁴³⁰). (4) ℓ^x = W/2^x = W^(1−log_b 2) ≥ L^(16(1−log_b 2))
≥ L⁸ for b ≥ 4. Hence v_ℓ(a′m) < x = v_ℓ(W) and W ∤ a′m. ∎ CONFIRMED.
**Consumer [L].** `rationalAC` uses the non-divisibility only through `nonzeroAC` ("1 ≤ |m*((a:ℝ)/W)-p| * W" from
"¬ (W:ℤ) ∣ a*m": a·m − pW ≠ 0) and then `modular_strideAC` with D = m, which needs 6mL⁵ ≤ W (from `room`
24L⁹ ≤ W and m ≤ 4L⁴), 1 ≤ |ma − p|·W and 4|ma − p|L⁴ ≤ 1 (Dirichlet). No lower bound on W/gcd(W, a′m), no
prime-power property of a reduced denominator, no coprimality with 2 or 3. `BoxAC.powers` (port: W = p^e, A·p^r ∣ W)
is used only to produce `no_smallAC`. So the bound J·(8W/L) of `slope_testAC` holds at b = 2ℓ with the ℓ-adic step,
provided error 3's hypothesis is added. W and R powers of b at b = 2ℓ are a choice of the caller (`ScaleAC.box`'s
caller), not read for b = 2ℓ.

## C. N7.2 (claim 3)

**Proof [P].** `ratioAG R U V` is "V ≤ U*R^10 ∨ U*R^10 ∣ V". With R = b^g, U = b^μ, R⁴²W = b^M and a band of
start b^σ, width b^λ, `fits` gives b^(σ+λ) ∣ b^(2M), so σ + λ ≤ 2M and scale = b^(2M−σ−λ); two powers of b are
comparable under divisibility. ∎ **Name-level check [L].** `baseAI` gives R = b^g, W = b^(L−43g), Q = b^q,
U = b^(L−g−q) (so U is a power of b — N7 assumed it without saying). In the closure, `possible_blockAH` is called
from `rowsAH` inside `denseAH` ← `centered_denseAH` ← `dense_productAH`, whose bands d are a hypothesis supplied at
AuxSelection by `pairAI`, which is two families of `bandAI` (start b^(placeAI …), width b^(lenAI …)). The other
constructor, `targetBandAH` (AuxCentered, used by `targetBand_okAH`), is not on this path. CONFIRMED.

## D. N7.3, N7.4, the cost (claim 4)

**N7.3 [P].** Hypotheses of `Retained.no_small` [L]: 0 < j ≤ R², 0 < q ≤ R², R¹⁵ ∣ G. With ℓ^g ∤ m, ℓ^g ∤ d (so m, d ≠ 0):
v_ℓ(3qj) ≤ log_ℓ(3R⁴) = 4g(1 + log_ℓ 2) + log_ℓ 3 ≤ 6.53g + 1 ≤ 8g + 1 (ℓ ≥ 3); v_ℓ(m), v_ℓ(d) ≤ g − 1; total ≤ 10g − 1 <
15g ≤ v_ℓ(G). ∎ **Consumer [L].** `Retained.mode` uses `no_small` only to contradict G ∣ q·3jmd obtained from an
integer z = q·3jmd − pG with |z| < 1; no size of a reduced denominator. `Retained.dyadic` is used only in
`no_small` (and supplied from `Dyadic` in `Window.retained`; that block geometry, R15a, I did not re-read).
**N7.4 [P].** As in N7: for c = 6ℓ^g k, h = gcd(c, R²¹⁰), a ↦ ca mod R²¹⁰ covers each multiple of h exactly h times, so
#{a : ‖ca/R²¹⁰‖ ≤ R^(−100)} ≤ h(2·(R²¹⁰/h)·R^(−100) + 1) = 2R¹¹⁰ + h; gcd(6ℓ^g k, N) ≤ 6ℓ^g gcd(k, N); Σ_(k≤K) gcd(k, N) ≤ Σ_(e∣N) e·K/e =
K·τ(N); K = R¹⁰⁰/ℓ^g; τ(R²¹⁰) = (210g + 1)². Total ≤ 2R²¹⁰/ℓ^g + 6R¹⁰⁰(210g + 1)². ∎ The producer: `Selection`
("approx": |6·m_a·(W a)/P − z| ≤ R^(−100), P = W R²¹⁰, "cap" m_a ≤ R¹⁰⁰) gives exactly the input used; `discarded` and
`badD` are re-defined with ℓ^g. CONFIRMED.
**The constant C [P].** `Selection.pool` [L, read line by line]: total ≤ R²⁵·P·ε + R²⁵·2W·#discarded + 2P·#badD.
Replaced: 2W·(2R²¹⁰/ℓ^g)/P = 4/ℓ^g; 2W·6R¹⁰⁰τ/P = 12(210g+1)²/R¹¹⁰; 2·#badD/R²⁵ ≤ 2(R²⁰ + R²⁵/ℓ^g + 1)/R²⁵. So 1028/R
becomes 6/ℓ^g + 12(210g+1)²/R¹¹⁰ + 2/R⁵ + 2/R²⁵ ≤ 7/ℓ^g (R ≥ 1000, ℓ^g ≤ R). **C ≤ 7** (N7 left it as [J]).
`small_rate` restated: 4(32/R + 128(3y² + 7/ℓ^g)) ≤ (1000y)². From 1/R ≤ y⁴ ≤ 1: 32/R ≤ 32y², and 1/ℓ^g = 2^g/R ≤
R^(−1/2)·2^g/b^(g/2) ≤ y² (b ≥ 4); left side ≤ 4(32 + 1280)y² = 5248y² ≤ 10⁶y². CONFIRMED.

## E. R16, R22 (claim 5)

[L] `quadAG` obtains n from `scale_mulAG` and applies `separateAG s hv hr hj p m z` to a divisibility built from its
own hypothesis; it uses `separateAG`'s conclusion "¬ (R:ℤ)^42*W ∣ C*(r*U+j*V)" as stated plus the ratio hypothesis
hv (R21) and sizes; nothing else of the split. N6.6 (refereed, CONFIRMED in N6-REFEREE) carries the restriction
ℓ > 2^(701/29) ≈ 1.9·10⁷; the record must keep it. R22: the paper's §15 beyond l. 1380 was read neither by N7 nor
by me; R22 is confirmed only as the Lean step. CONFIRMED (Lean level).

## F. Table and verdict (claim 6)

- R15b, R18, R19 (via N7.1 + error 3), R21 (N7.2), R17 (N7.3, N7.4, C ≤ 7), R16 (N6.6), R22 (Lean level):
  CONFIRMED as (S), each at the level "replaced step proved on paper [P] + consumer read [L]". None compiled; a
  restated consumer is not a compiled consumer.
- R14: (O) for `block_step`/`block_mix`; the lemmas `low_grid_mixing`, `low_pair_bound` are (K) at b = 2ℓ in the
  needed range (error 1). Repair of the verdict sentence: "two obstructions at b = 2ℓ: the sparse bridge
  (design-level) and the low transfer, where the package's uniform lemmas are false (one wave) and the conclusion
  of `block_step` is open, with small exact data (centred test energy ≈ 0.06/ℓ^(2k) on the 2-adic modes) favouring
  an f-specific bound."
- Read by nobody: the paper §15 beyond l. 1380; `Window.retained` and `Blocks.dyadic_average`'s use of `Dyadic`
  (R15a); `SceneAG.lower/.upper/.cross`; TL.6's text and whether it covers `normalized ν`; the bodies of
  `cell_*`, `moment`, `combine`; how `ScaleAC.box`'s caller would choose W at b = 2ℓ.
- Nothing about the existence of nice numbers at b = 2ℓ follows.

## Slips

None known. Two Python runs on ivory, each under `timeout 20` with nice/ionice/ulimit (6 s and < 1 s, load ≤ 0.14);
one earlier attempt stopped at once on a missing module (no computation). Nothing under /tmp; no subagents; no
Lean, lake or cargo; M4 and eventeo unused; nothing sent. Nothing of mine is running.
