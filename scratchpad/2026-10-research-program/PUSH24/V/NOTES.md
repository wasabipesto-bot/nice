# PUSH24/V — notes

Leg 2026-12-12 04:19:55 – 05:10 UTC, one prover, alone, no subagents, no Lean build, no network. Files:
`SKETCH.md` (04:34; outcome section added 05:09), `probe.py`, `probe2.py`, `probe_out/` (04:36–04:51), `PROOF.md`
(04:54–04:58, revised 05:00), `check.py`, `check_out.txt` (last run 05:08: 1437 checks, 0 failed, 29 s), this file.
**Nothing here has been read by anyone but its author.**

## 1. Verdict

**`conj5` is not proved, and the route through the local limit theorem for the whole count vector fails with
the tools of this program at one named place: the minor arcs in θ** (hypothesis (MIN) of PROOF.md §0.4). The
other three worries of the brief are settled, the first two in favour of the route:

| question of the brief | answer | status |
|---|---|---|
| (1) is the comparison small enough against w^{−(b−1)/2}? | **Yes.** The comparison of `PUSH24/L` is uniform in the digit function, so integrating over the torus costs nothing; in a fixed base the error can be pushed to b^{1−Y₀} ≤ b^{−3}(kb)^{−(b−1)} at the price of an edge of D ≈ 5.4·10⁴·b·ln(kb) digits, which a multinomial with kb − 4D trials does not see | proved (Prop. 4.3, Lemma 5.1) |
| (2) the lattice; coherence of the major arcs | The necessary conditions are the total and the digit sum mod b − 1, nothing else was seen in bases 3–8; the b − 1 major arcs are exact copies of one another and add up coherently **exactly** when the residue is the feasible one | identity proved (Thm R, Step 2); "nothing else" measured |
| (3) the edges | no sub-family is needed: the edges are kept exactly in the model and only a lower bound for the multinomial is used | proved |
| (4) cheaper routes (repair by prescribed digits) | none found; see §6 | dead ends, not theorems |
| minor arcs in θ | **the L¹ method cannot reach them**: it needs Σ_a g(a) ≤ b^{1/447}, a generic digit function has ≈ 0.886·√b, the Thue–Morse digit function ≥ b^{0.188} | Prop. G (a), (b) proved; 0.886 measured |

## 2. What is proved (in writing, unread), exactly

- **Theorem F.** For b ≥ 4096: `KFeasible b k` ⟺ kb ≢ 1 (mod 5) and not (b ≡ 3 (mod 4) and k odd). (For
  smaller b the same holds as soon as the length class has ≥ b − 1 roots; the probe finds the two forms equal
  except at w ≤ 8, where the class has one or two roots.)
- **Theorem V.** If (⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b (true for b ≥ 2^5562 with R₀ = 1, j = 0), then for every set
  J of j digits and every feasible k ≥ b⁴ there is n with ℓ(n²) + ℓ(n³) = kb, n² + n³ ≡ kb(b − 1)/2 (mod b − 1),
  N_c(n) = k for c ∈ J and Σ_{c∉J}(N_c(n) − k)² < (46(b − 1)/R₀)². Thresholds explicit: b₀ = 2^5562 … 2^5582
  according to (R₀, j) (table in §0.3), K(b) = b⁴.
- **Theorem R.** For b ≥ 2^5564 and feasible k ≥ b⁴: #{k-nice n} ≥ (b − 1)|A|P₀/4 − ∫_𝔪|χ|. So (MIN) ⟹ a k-nice
  number exists.
- **Proposition G (a), (b).** Lower bounds for the L¹ norm that the comparison needs.

What these do **not** say: nothing about exact balance of all b digits; nothing for b < 2^5562; nothing for
k < b⁴; Theorem V does not give the number of such n (only existence; a two-sided weighted count would follow
from the same proof and was not written).

## 3. What is measured (probe; exact enumeration, `probe_out/`)

- **Lattice.** In every length class of bases 3–8 with enough roots (up to 2.5·10⁷ roots per class), for every
  residue t of n² + n³ mod b − 1 that occurs, the differences of the attained count vectors span a lattice of
  index exactly b − 1 in {Σ = 0} — the predicted one (index computed by integer row reduction on up to 400
  vectors per residue; 265 classes in bases 3–8, of which all 187 with more than 74 roots give exactly b − 1; the
  only exceptions are 40 classes with at most 74 roots, where the sample is rank-deficient or too small). The congruence Σ c·N_c ≡ n² + n³ held for every root. **No extra
  obstruction (kill criterion K4 not met).**
- **Support.** Of the lattice points near the centre that the naive model (all digits uniform, conditioned on the
  residue) expects ≥ 20 times, all are attained in bases 3 and 8, and all but 1–8 per class in 12 classes of
  bases 4–7 (of 1,900–24,768 points checked per class); the missing ones
  (listed by `probe2.py` for b = 4, w = 64 and b = 6, w = 49) are 2.5–4 standard deviations out in one coordinate,
  where the naive model has the wrong tail (trailing zeros of even roots: the empirical sd of the digit 0 is
  4.25 against 3.46). Not a lattice effect.
- **Centre.** #{k-nice}/(naive model) at the largest classes: b = 3: 0.86, 0.92, 0.89 (k = 24, 26, 28); b = 4: 0.80, 0.87,
  0.85 (k = 13, 15, 16); b = 5: 0.86, 0.84, 0.87 (k = 8, 9, 10); b = 6: 0.73, 0.86 (k = 7, 8); b = 7: 0.79 (k = 6); b = 8: 0.76
  (k = 5). Below 1 by a bounded factor, as the edge-corrected model predicts (the low digits of squares and
  cubes are not uniform); correcting only the two leading digits changes the ratio by < 0.01.
- **k-nice numbers against `KFeasible`** (all roots of the class enumerated; "–" = infeasible or no class):

| b | k: number of k-nice roots (smallest) |
|---|---|
| 3 | 4: 0; 6: 0; 8: 1 (160); 10: 3 (521); 14: 91; 16: 153; 18: 534; 20: 3795; 24: 41347; 26: 80047; 28: 260928; odd k and k = 12, 22: – |
| 4 | 1: 0; 3: 1 (23); 5: 4 (170); 6: 1 (633); 7: 4; 8: 22; 10: 176; 11: 185; 12: 598; 13: 2604; 15: 23235; 16: 28707; k = 4, 9, 14: – (length); k = 2: the class is the single root 7, congruence fails |
| 5 | 2: 0; 3: 0; 4: 2 (383); 5: 4; 6: 31; 7: 25; 8: 351; 9: 458; 10: 5730 |
| 6 | 2: 0; 3: 0; 4: 1 (3869); 5: 13; 7: 357; 8: 1406; k = 1, 6: – |
| 7 | 2: 1 (173); 4: 3 (32891); 6: 748; odd k: –; k = 3: – (length) |
| 8 | 1: 0; 3: 0; 4: 7 (310807); 5: 183; k = 2: – |
| 9 | 1: 0; 2: 0; 3: 7 (72150) |
| 10 | 1: 1 (69); 2: 1 (6534); 3: 10 (497375) |
| 11 | 2: 0 (17921 roots); odd k: – |
| 12 | 1: 0; 2: 0 (36856 roots) |

  So in bases 3–10 every feasible k from some small k₀(b) on, as far as enumerated, has k-nice numbers, and the
  closed form of `KFeasible` agrees with the definition in every class with ≥ b − 1 roots. The conjecture's
  repository has no k-nice data of its own (`first-pass/` is about cubes).
- **Characteristic function.** At the dual points J·(c/(b − 1))_c, |χ| equals the value forced by the congruence
  to 6 digits (exact symmetry). At 20 random θ and at the sub-base digit-sum points (b = 4, 8: θ_c = s₂(c)/2),
  |χ|/#roots is between 0.5 and 4 times (#roots)^{−1/2} (≈ 2·10⁻⁴ … 1·10⁻³ at 10⁷ roots): square-root cancellation,
  nowhere near the model's |μ_θ|^w (10⁻²⁰ and below), and far above what (MIN) asks only because #roots is tiny
  at this scale. This says nothing for or against (MIN).
- **Theorem V's mechanism at toy scale** (base 4, w = 48, 108,160 roots; `check.py` §V): Σ_n Ψ_J(N(n) − k) is
  positive and 0.89–0.92 of the model value, also with one exact digit.
- **L¹ norms** (`check.py` §G, §L): random phases 0.886·√b (b = 256, 1024, 4096); Thue–Morse b^{0.32…0.38}; the
  constant of Lemma 3.1 (b) is at most 1.33 on the samples, against the proved 1 + 2π = 7.28.

## 4. What is a guess or unverified

- **Literature, from memory, not checked in this leg (no network):** that the Thue–Morse sequence along cubes
  was shown to be balanced in 2023 by a method specific to it, and that the analogous statement for the sum of
  digits in base 3 modulo 3 along cubes (Gelfond's question for cubes) and for general digit functions is open.
  PROOF.md does not depend on this.
- **What a local limit theorem would imply (my derivation, not written out):** a uniform local limit theorem
  for N(n) on the lattice of Theorem F in a base b = q^r, together with the trivial variance bound, would give
  Σ_{n∈𝒞} e((s_q(n²) + s_q(n³))/q) = o(#𝒞), since s_q is a linear function of the base-b count vector that is not
  determined by the lattice. (MIN) itself is an integral bound and is weaker than a pointwise bound; I do not
  claim it implies any known open statement, only that the pointwise route would.
- That the attainable count vectors fill the predicted coset for all large k (the content of `conj5`).
- "The proportion of roots within Δ of the centre is ≍ k^{−(b−1)/2}Δ^{b−1}": heuristic.

## 5. The step an independent checker should attack first

1. **Lemma 2.3 (the re-reading of `Ladder.arcsJ`).** The whole of §§2–8 rests on using `compareL` and the arcs for
   w₂ + w₃ = kb instead of b. `compareL` itself has no `Setup` (certain: its hypotheses are `Arcs`, `Loc`, `HypL`).
   The arcs are proved in Lean only under `Conj10.Setup`, which contains `hw : w₂ + w₃ = b`, `hw2`, `hw3`; I claim
   from reading `Conj10/Transfer.lean:85–159` and `Ladder/Transfer3.lean:20–55` that only `hM`, `hN`, `s2`, `s3` are
   used. **A checker should confirm this by compiling**: copy `Setup` without `hw`, `hw2`, `hw3` and rebuild
   `transfer10`, `transfer_top3`, `arcsJ` (expected: no change to any proof). This was not done here (no build
   in this leg).
2. **Lemma 3.1 (b)** (the Plancherel–Pólya step: Σ_a sup_{cell a}|ε| ≤ (1 + 2π)S). Short, new, and the only place
   where the ℓ² size of θ enters; numerically it holds with room (1.33 against 7.28).
3. **Lemma 4.1 / Proposition 4.3** (the parameters): every inequality is evaluated in `check.py` §P at
   b = 2^{L*}, 2^{L*+1}, 2^6000, 2^20000 and k = b⁴, b⁵, b^17, b^1000 only (k a power of b, where Y₀ is exact); the
   proof covers all k ≥ b⁴ through monotonicity, which a reader should re-derive.
4. **Lemma 6.2 and Step 4 of §7** (sign bookkeeping of Ψ⁺, Ψ⁻ against the multinomial weights).
5. Theorem R, Step 2 (the phase computation) and Step 3 (disjointness).

## 6. Dead ends of route (4), so that nobody repeats them (reasoning, not theorems)

- **Prescribed digits cannot be decoupled from the rest.** For roots n ≠ n′, n² − n′² ≥ n and n³ − n′³ ≥ n²: any
  change of the root changes digits of n² up to position ≈ L and of n³ up to ≈ 2L. A family in which a set S of
  positions runs over all strings while every other digit stays fixed would need 2nδ + δ² and 3n²δ + … to be
  sparse in base b, which forces n itself to be a two-term sparse number (long runs of 0 or b − 1: unbalanced).
- **Linear blocks.** For n = A + g·b^u the digits [u, 2u) of n² and of n³ are exactly linear in g
  ((⌊A²/b^u⌋ + 2Ag) mod b^u and (⌊A³/b^u⌋ + 3A²g) mod b^u), hence exactly uniform when g runs through a full
  residue system; but all positions from 2u up to L + 2u (resp. 2L + 2u) also depend on g, through the same low
  digits of g. With b^v values of g there are ≥ 5v "wild" positions; the L¹ method needs < 2v. Conditioning does
  not help: sup over unimodular W of |E_g F(αg)F(βg)W(g)| is 1.
- **Sparse or periodic roots** (blocks separated so that the products do not overlap): the zero padding exceeds
  the share 1/b of zeros by a constant factor (no perfect B₃ set).
- **Second moment / L².** ∫|χ|² = Σ_v c_v² is the collision count; it gives ∫_𝔪|χ| ≲ |A|·k^{−(b−1)/4}, half the needed
  exponent, and only if the upper bound for c_v were known.
- **Smoothing by an independent exact part** would need a parameter on which only ≥ C·b²·ln w positions depend:
  impossible for the same reason as the first item.

## 7. Where the numbers come from, and what would improve them

- 447 = 1 + (2·84 + 232) + (2·10 + 26): `Conj10.invTwo` for the second coefficient (h₂), `WeylTop.invTop 3` for h₃.
  With `PUSH24/T`'s sharper top-coefficient theorem only the 46 would shrink (to 34 or 24); the 400 of the
  two-coefficient theorem dominates. A sharper two-coefficient inverse theorem is the one lever on b₀ and on
  the range of R₀ and j.
- Δ = 46(b − 1)/R₀: 46 ≥ (1 + 2π)·2π. A large-sieve form of Lemma 3.1 (b) would give about 2π·1.4 ≈ 9 (measured
  constant 1.33); the kernel (product of one-dimensional cosine windows, η = 1) loses another factor ≈ 2π against
  the optimal ball. None of this changes the order b/R₀, and R₀ ≤ b^{1/447}.
- **The structural limit of the method:** the count vector can be localised to scale b/R with R ≤ b^{1/g}, g the
  L¹ exponent; exact balance of all digits needs R ≈ √b·(b)^{1/2}, i.e. the minor arcs. Exact balance of j digits
  costs 15√j in G, so j ≲ b^{2/447}/225.
- Not done, would follow from the same proof: (i) Theorem V with simultaneous exact balance of m blocks (m | b),
  by using the ladder's block characters in the J-coordinates (G grows by a factor ≈ m); (ii) a two-sided
  asymptotic for the Ψ-weighted count; (iii) off-centre targets k·**1** + v₀ with ‖v₀‖₂ ≪ √k; (iv) the same for one
  power alone (n² or n³), or for any integer polynomial with the top-coefficient arcs of `C10U`.

## 8. Formalisation (estimate from measured leg rates, in hours; nothing built)

Reused unchanged from the audited packages: the core (`digitProd_inversion`, `arc_mass`, `phi`, `env`,
`sum_env_le`, `norm_phi_le_env/inv/near`, `stabIndex_log`), `Ladder.Loc` (generic lemmas), `Ladder.CompareL` (all of
it: `compareL` is exactly Theorem 2.4), `Ladder.ExpandL` (`pdig_expansion`, `pdigE_expansion`), the generic lemmas of
`Ladder.ParamsJ` (`bpow_ps_le`, `G_pow_arcs`, `sigma_le_arcs`, `hsmall_real`, `hQJ`, `hVJ`, `hpJ`, `hsJ`,
`TJ_strictMono`), `Conj10.invTwo`, `Z10_eq_weyl`, `WeylTop.invTop`. Reused after a mechanical change: `Conj10.Setup`
without `hw`, `hw2`, `hw3` (then `transfer10`, `transfer_top3`, `arcsJ`, `chi_subL` with a residue t and exponent
w₂ + w₃ − 4D): a refactor, ≈ 100 lines touched. New: (a) length classes and Theorem F in integer form, ≈ 15
lemmas; (b) `Loc` for f close to 1 (Lemma 3.1 needs Parseval for a trigonometric polynomial and its derivative on
[0, 1], or a discrete substitute), ≈ 12 lemmas; (c) the parameters of §4, ≈ 25 lemmas in the style of `ParamsJ`;
(d) Lemma 5.1, ≈ 8 lemmas (`Multi.lean` has the descFactorial tools); (e) the kernel. As written it uses
integrals over ℝ^I, Fubini and Parseval on the circle; for Lean it should be **redesigned as a finite object**
(a trigonometric polynomial on ℤ/n in each coordinate, n > 2kb, with the ladder's `coeff_extract` and the code
of `CountJ` for the J-coordinates), ≈ 30 lemmas; (f) the end, ≈ 10 lemmas. About 100 lemmas, 2,500–3,500 lines:
one blueprint leg (the finite kernel is a genuine design task) and, at the measured 300–900 lines per proving
leg of 10–40 minutes, roughly 6–10 proving legs plus an audit; **hours, not days**, with no human or hardware
dependency beyond the usual build host. Theorem R is a conditional statement and would not be formalised
before (MIN) has a proof.

## 9. Departures from the brief, and small things

- The brief asked for b = 3…8 in the probe; bases 9–12 were added for the k-nice list only.
- `probe.py`'s support test and total variation use the naive model without edges, which is why worst z-scores
  are large; they are not tests of the theorem's model.
- `check.py` §P evaluates the parameter inequalities with exact integers for b, Y₀, K₁, K₂, D and 60-digit
  decimals for ratios and logarithms (a first version lost all precision by subtracting numbers of 1,700 digits
  and reported false failures; fixed 05:04 UTC).
- PROOF.md cites Lean statements by name and file; I read their statements in the `.lean` sources (not only in the
  blueprint) for `compareL`, `Loc`, `Arcs`, `pdig_expansion`, `pdigE_expansion`, `arcsJ`, `transfer_top3`,
  `transfer10` (proof body scanned for uses of `S`), `sigma_le_arcs`, `hsmall_real`, `G_pow_arcs`, `bpow_ps_le`,
  `stabIndex_log`, `InArc`, `QT`, `VT`, `env`, `sum_env_le`, `norm_phi_le_env`, `norm_phi_le_inv`, `norm_phi_le_near`,
  `Z10`, `Setup`, `InvTwo`, `invTwo`, `HypL`, `etaL`, `EbigL` (`CompareL.lean:27–55`). The proofs of `compareL` and of
  the core lemmas were not re-read; they are covered by the package audits.
