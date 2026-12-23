Refereed once (`EX/REFEREE-Q12.md`); the seven repairs are applied (2026-12-23 20:25 UTC).

# Q12: a numerical adversary for (CT_K)

Written 2026-12-23 (started 18:21 UTC, final time in §8) by an agent of this program (assignment Q12 of
brief 3 of line EX (not published)), alone. Folder `EX/q12/`; runs on the M4 in `~/claude/ex-q12/` and on eventeo in
`~/research/ex-q12/` (outputs copied back to `EX/q12/m4/` and `EX/q12/ev/`). Protocol fixed before the first search
run: `EX/q12/PROTOCOL.md` (18:26 UTC; the later changes are listed there with times and reasons). Labels: **[P]** proved
here (proof given), **[C]** computed (program, range), **[J]** judgement. The report `EX/Q-CUBES-TWOSIDED.md` did not
yet say "repairs applied" when I started; I took (CT_K), Lemma R and Theorem D in the referee's corrected form
(`EX/REFEREE-Q10.md` §§0, 4, 6). Nothing here says anything about the existence of nice numbers.

## 0. Verdict

**Main statement [C: `EX/q12/ctx.c`; cells b = 3 (L = 5 … 11, D = 1; L = 5, 6, D = 2), b = 5 (L = 4 … 6), b = 7
(L = 4), and edge scans only at b = 3, L = 12, b = 5, L = 7, b = 7, L = 5, b = 9, L = 4; tables in §3 and
`EX/q12/tables.md`].** No refutation of (CT_K), and no evidence for it. At every (b, D) the worst |Δ| found decreases
overall with L (α ≈ 0.36 at b = 3), not monotonically: at b = 3, D = 1 from 0.50 (L = 5) to 0.031 (L = 12), with
0.133 → 0.151 at L = 7 → 8 and 0.026 → 0.050 at L = 10 → 11, from the period-3 pattern. No family found decays more
slowly than b^(−m/3) [C], where m = min(μ, 3L − ℓ₃) is the depth of the window inside n³
(μ = L − D − 3); in every cell the worst |Δ| is below b^(−m/3). The edge class meets my protocol's non-decay clause
by its letter on two windows of three L values, because of that period-3 pattern (below). Among the families found
(local search and exhaustive scans of single positions and pairs), the worst cases are of two kinds [J]:
- **edge families** (the worst case at b = 3, D = 1 for L = 5 and every L ≥ 8, at b = 5 for every L, and in every
  cell whose window reaches an end of n³): indicators or densities at the bottom (or top) window position. They see
  the non-uniform digit marginals of cubes at the ends of the window: p-adic at the bottom (the n divisible by p^j
  with p^(3j) ≈ b^μ), leading digits at the top when the window reaches them. They are structural (14–110 times
  their own value on randomised base points at b = 3) and decay like b^(−m/3), with the period-3 pattern;
- **generic families**: dense unimodular configurations over the middle of both windows, at the sampling floor
  (P/N₀)^(1/2) of an empirical process; they look like random functions position by position, appear equally on
  randomised base points, and exceed the randomised optimum only by a factor 1.4–2.7, which shrinks as L grows at b = 3.

By `Q-CT.md` Lemma U the chain needs (CT_K) only for unimodular window functions. The edge families (indicators,
densities) and the disk-valued extremals (0.757 at b = 7, L = 4; 0.94 at b = 3, D = 2) lie outside that class. For
the class the chain needs, the worst values found are those of the unimodular adversary (b = 3, L = 5 … 8: 0.464,
0.260, 0.133, 0.077; b = 5, L = 4, 5: 0.286, 0.089; b = 7, L = 4: 0.289). At b ≥ 5 bottom positions are visible to
unimodular factors too, and the unimodular extremals of the μ = 0 cells (b = 5, 7, L = 4) are edge-dominated; the
others are generic. [P for Lemma U: read in `Q-CT.md`, not re-proved; C for the values]

Nothing extremal is near a character (window characters give Δ = 0 exactly [P]), a quadratic phase, or the carry
event; the carry part is negligible except in the edge families, where it too decays with μ.

**Against my own protocol (PROTOCOL.md §7) [C, J].**
- The generic families do not meet the L-clause of the refutation criterion (they fall like b^(−L/2), §4).
- **The edge class meets it by its letter** at b = 3, D = 1 on L = 10, 11, 12 (best edge indicator 0.026, 0.050,
  0.031: the value at L = 12 is more than half that at L = 10, and 5 times the generic null optimum there, 0.0062;
  this null is not measured at L = 12 but extrapolated from the floor law of §4, which is measured up to L = 11; at L = 11 the null optimum is 0.0105 and the
  edge indicator 4.8 times that). The same at b = 5 on L = 4, 5, 6 (0.383, 0.208, 0.198; 8 times the null at L = 6). At b = 5 the
  series has one point per μ (μ = 0 … 3), so the decay there rests on a single drop (L = 6 → 7), the one the
  marginals predict.
- I do not count either as a refutation. Along each residue of μ mod 3 the b = 3 class falls by a factor of about 3
  every three steps (0.501 → 0.031 from L = 5 to 12, α = 0.34), and the window L = 10 … 12 starts at a μ ≡ 0 dip; at
  b = 5, L = 4 has μ = 0 and L = 5, 6 both see digit 2 of n³ (marginal deviation 0.160 for both), the plateau before
  the factor-5 drop that the marginals give for L = 7, 8 (deviation 0, then 0.032; the scan at L = 7 gives 0.040, a factor 5 below L = 6). The clause "half its
  value over three values of L" cannot tell α = 1/3 at b = 3 (3^(−2/3) = 0.48 over three steps) from no decay: it
  was mis-calibrated, which I report rather than relabel. In the regime of (CT_K) the same rate gives
  b^(−m/3) = e^(−Ω(b log b)), far below its precision.
- The D-clause ("does not decay with D at fixed (b, L)") is met literally: at b = 3, L = 5, 6 the edge families reach
  0.94 and 0.91 at D = 2 (a top cylinder improved by the disk adversary) against 0.50 and 0.26 at D = 1, more than
  10 times the null. At D = 2, L ≤ 7 the window even reaches above the top digit of n³ (ℓ₃ = 2L + 8 > 3L). The clause
  was mis-specified: at fixed L, raising D lowers μ = L − D − 3 and raises ℓ₃ = 2L + 4D, so m shrinks and the edge
  families grow, as b^(−m/3) predicts. (CT_K) has D ≤ L/10⁴, where m ≈ L; that regime is out of reach here. What the
  data allow in its place is the m-dependent statement (CT_μ) below.

**For the prover [J, §6].** The data point to splitting the window: at positions where the four corners' digits
agree (bottom and top ends), (CT) is a digit-marginal statement with error of order b^(−m/3), which is enormously
smaller than e^(−4Kb) in the regime of (CT_K) and should follow from complete sums [J]; nothing computed here is in
the regime of (CT_K), where both window ends lie at depth ≈ b/5. In the middle no structure was found. A quantitative
strengthening of (CT_K) that the data suggest is (CT_μ) of §6: |Δ| ≤ b^(−cm+CD) for some c > 0 and C < (10⁴ − 4)c;
it implies (CT_K) [P]. The narrowest open statement in the record remains (Δ-H1_K) (`Q-CT.md` §8). The edge families
suggest c ≤ 1/3 [J; constants not controlled in b; C at b = 3, 5, 7].

**What these bases cannot say [J].** No computable (b, L, D) is in the regime of (CT_K) (it needs
ln b ≥ 5·10⁴(4K+1)); its precision e^(−4Kb)b^(−10)/2 (5.5·10⁻¹⁹ at b = 3) is below every value computed here, and
so is the same precision rescaled to D ≤ 2. The decay in b and in D was not measurable cleanly (§4).

**Reproduction [C].** Three of the referee's values (`q10-ref/b1.out`) reproduced to all 7 printed digits with my own
program, and his transfer-matrix check reproduced with my own brute force (§1).

## 1. What was computed

**The statistic [C: `ctx.c`].** As in the report's §§2, 5.1 and the referee's `ct.c`, at small b:
- D ∈ {1, 2} (the statement needs D ≥ (4K+1)b/ln b), L free (the statement has L = ⌈b/5⌉), μ = L − D − 3,
  ℓ₃ = 2L + 4D, ℓ₂ = L + 4D, M₃ = b^(L+5D+3), M₂ = b^(5D+3), R = S₀ = b^D, J = [b^(L−1), b^L);
- one cube window function 𝔉 = ∏_j φ_j and one square window function 𝔊 = ∏_j ψ_j, the same at the four corners
  (conjugated at corners 2, 3), values in the closed unit disk;
- Δ := Ω⁻¹ Σ_(r,s) w_r w_s (𝓑_(r,s) − 𝓓_(r,s)) exactly: 𝓑 directly, 𝓓 by a digit/carry transfer matrix over the
  common translate.

**Checks of my own code.**
- 𝓓 by transfer matrix against brute force over V mod b^(ℓ₃), straight from the definition: worst difference
  3.0·10⁻¹⁶ (b = 2, L = 6, D = 1), 5.5·10⁻¹⁴ (b = 2, L = 7, D = 2), 8.8·10⁻¹⁵ (b = 3, L = 5, D = 1), four random
  elements each, random unimodular families [C: `ctx check`, `check_ivory.out`].
- Analytic gradient of |Δ|² against a central finite difference: relative error ≤ 1.3·10⁻¹⁰ in the three cases [C: same].
- The identity of §2 (1) on every ⌈Ne/2000⌉-th element: 0 mismatches [C: same].

**Reproduction of the referee's values [C: `ctx refrep`, `refrep_ivory.out`].** I re-implemented the generator his
families are drawn from (as his file describes it) and recomputed three of his entries in `q10-ref/b1.out` with my
own evaluation:

| referee's entry (`b1.out`) | his |Δ| | mine |
|---|---|---|
| b = 3, L = 5, D = 1, random unimodular (fam 3), seed 1 | 3.355411·10⁻² | 3.355411·10⁻² |
| b = 5, L = 4, D = 1, quadratic phases (fam 2), seed 1 | 7.026713·10⁻³ | 7.026713·10⁻³ |
| b = 3, L = 6, D = 1, digit characters (fam 1), seed 2 | 1.344922·10⁻² | 1.344922·10⁻² |

avg 𝓑, avg 𝓓 and the pointwise maximum agree to all printed digits as well. My search finds larger |Δ| than his
coordinate ascent in every cell where both ran: b = 3, L = 5 … 8: 0.501, 0.260, 0.133, 0.151 against 0.368, 0.194,
0.103, 0.058; b = 5, L = 4, 5: 0.383, 0.208 against 0.200, 0.057; b = 7, L = 4: 0.757 against 0.065 (§3). His
unimodular search could not reach the indicator and density families that are the worst cases in most cells; with
unimodular values only, my gradient adversary alone gives 0.464, 0.260, 0.133, 0.077 and 0.286, 0.089 and 0.289.

**Adversary classes (PROTOCOL §3) [C: `batch.sh`, `batch4.sh`].**
1. General digit products: Adam ascent on |Δ|² with the exact gradient, unimodular values (angle parametrisation),
   DFREQ = 10 (𝓓 and its gradient refreshed every 10 steps, exact at every recorded value). At b = 3, L = 5 from one
   random start: unimodular 0.427 and 0.426 (two learning rates), the same 0.427 with 𝓓 refreshed at every step,
   disk-valued only 0.217 [C: `adam_variants_b3L5.out`]. Then several restarts per cell (seed 1; restart 0
   starts from the mean-field family of class 4). The disk-valued version (values in the disk, zeros allowed) is run
   from the best cylinder of class 2.
2. Indicator type: random half-sets; **all** digit patterns on the bottom k and the top k window positions
   (k ≤ 2 for b ≤ 7, k = 1 for b ≥ 9; "cylinder scan"), and the indicators of **all** digit sets at window
   positions 0, 1 and the top one (b ≤ 5; sets of size ≤ 2 at positions 0, 1 for b = 7; "set scan"), each evaluated
   on the real data and on null 2. The disk-valued adversary then starts from the best cylinder; see §5 (A) for
   what it found.
3. Character type: random digit characters e(θ_j d), additive characters of the window value e(ax/M₃), a real
   character of the top digits, quadratic phases e(c_j d²/b).
4. The referee's non-product example projected onto products: its digit-product shadow is the first-order direction
   at 𝔉 ≡ 1 ("mean field", F = proj(1 + t·h), h = the steepest first-order direction of Δ at 𝔉 ≡ 1, t scanned). At
   𝔉 ≡ 1 the first-order part of Δ is exactly the deviation of the digit marginals of the four corners from uniform
   (the translate's corners are uniform), so this is the projection of "g = 1 on the cube window values".
5. Concentrated on the carry event: 1[d = b − 1] on the bottom k positions (carry chains), random phases on the bottom k
   positions only (top k for comparison), and for every extremal family the split Δ = Δ_samp + Δ_carry of §2 (1).

**The null.** Null 1 (protocol §5): n³ replaced by an independent uniform x per element. Null 2 (protocol change of
18:33 UTC): one uniform x_n per n, shared by all shift pairs as n³ is. In both, E[𝓑_null] = 𝓓 exactly for every fixed
family, so whatever the optimiser finds on a null is overfitting of a finite sample. Null 2 is the comparison of
record; the two nulls turned out to agree within 5 % where both ran (b = 3, L = 5: 0.262 and 0.249).

## 2. Exact facts found on the way [P]

(1) **One carry bit** (also `Q-CT.md` Lemma C1, found independently). Write E_c := ((n+h_c)³ − n³) mod b^(ℓ₃) = q_c b^μ + ρ_c with 0 ≤ ρ_c < b^μ. Then ρ₃ = 0 and
ρ₄ = ρ₂. *Proof:* E₃ = (n+u)³ − n³ with u = sb^μ is divisible by b^μ; E₄ − E₂ = (n+r+u)³ − (n+r)³ is too. □ Hence with
x₁ := ⌊n³/b^μ⌋ mod M₃ and κ(n) := [n³ mod b^μ + ρ₂ ≥ b^μ], every corner reads X_c = x₁ + q_c + κ·1[c ∈ {2, 4}] mod M₃,
and with G_κ(x) := 𝔉(x) 𝔉̄(x+q₂+κ) 𝔉̄(x+q₃) 𝔉(x+q₄+κ):

    𝓑_e = w_e G_(κ(n))(x₁(n)),     𝓓_e = w_e [(1 − p) E_x G₀ + p E_x G₁],   p = ρ₂/b^μ.

So Δ = Δ_samp + Δ_carry with Δ_samp := Ω⁻¹Σ w(G_κ(n)(x₁) − E_x G_κ(n)) (the window value is sampled, the carry is the
true one) and Δ_carry := Ω⁻¹Σ w(κ(n) − p)(E_x G₁ − E_x G₀) (the true carry against its translate law).
[C: 0 mismatches in `ctx check`.]

(2) **The carry excess has mean zero.** If n runs over a union of complete residue systems mod b^μ, then
Σ_n (κ(n) − ρ₂(n)/b^μ) = 0. *Proof:* (n+r)³ mod b^μ = n³ mod b^μ + ρ₂ − κb^μ, and the two residues have the same sum over
a complete system. □ J is such a union (b^μ | b^(L−1)); J(r, s) differs from it by ≤ 2R + 2|u| elements. So Δ_carry is a
covariance between the carry excess and the carry sensitivity E G₁ − E G₀ of the window function; its size for
concrete families is in §3.

(3) **Window characters are exact** (already in Q10, see `REFEREE-Q10.md` §4). If 𝔉(x) = e(ax/M₃) (a digit product, φ_j(d) = e(adb^j/M₃)), then G_κ(x) =
e(a(q₄ − q₂ − q₃)/M₃) does not depend on x or κ, so 𝓑_e = 𝓓_e for every element and every square weight: Δ = 0.
[C: |Δ| ≤ 7·10⁻¹⁷ in every cell with a `fams_*.out`; 𝔉 ≡ 1 gives ≤ 9·10⁻¹⁶.] Likewise Δ = 0 whenever 𝔉 ≡ 1, for every 𝔊.

(4a) [P] **Positions where the corners agree see only the modulus.** If at window position j the corner digits satisfy
d_j(X₁) = d_j(X₃) and d_j(X₂) = d_j(X₄) (or 1 = 2 and 3 = 4) for an element, then φ_j enters that element only as
|φ_j(·)|²|φ_j(·)|², and a unimodular φ_j cancels. For b = 3 and μ ≥ 1 this holds at the bottom position j = 0
for **every** element: q₃ = 3n²s + 3ns²b^μ + s³b^(2μ) ≡ 0 (mod 3), corner 3 gets no carry (ρ₃ = 0), and
q₄ − q₂ = 3(n+r)²s + 3(n+r)s²b^μ + s³b^(2μ) ≡ 0 (mod 3) with the same κ (using ρ₄ = ρ₂). (This is the b = 3 degeneracy of `REFEREE-Q10.md` §3, here at the level of (CT).)

(4b) [C, J] At the top of the window the pairs (1, 2) and (3, 4) agree, unless a carry propagates from below, on about 3D − 2 cube and 3D − 2 square positions,
because q₂ < b^(L+2D+5) while the cube window has L + 5D + 3 digits, and the square analogue of q₂ is < b^(2D+5)
while the square window has 5D + 3. [C: agreement profiles, `agree.py`, `agree.out`: at b = 3, L = 7, D = 1 the
bottom cube position agrees for 100 % of elements and the top for 85 %; at D = 2 the top four positions for 75–100 %.]

## 3. Worst |Δ| per (b, L, D), with the family attaining it [C]

| cell | elems | adversary real (restarts) | null 1 | null 2 | real/null2 | best cylinder (real; its null 2) | disk from cyl | mean-field real / null |
|---|---|---|---|---|---|---|---|---|
| b3L5D1 | 1248 | 0.4638 (8: 0.198–0.464) | 0.2615 | 0.2487 | 1.87 | 0.1790 (bottom k=1 pat=1; carry part 0.0713; null2 0.0045) | 0.1790 | 0.1981 / 0.0142 |
| b3L6D1 | 3768 | 0.2601 (8: 0.088–0.260) | 0.1473 | – | – | 0.1732 (bottom k=1 pat=0; carry part 0.0287; null2 0.0000) | 0.1732 | 0.0877 / 0.0057 |
| b3L7D1 | 11328 | 0.1332 (8: 0.058–0.133) | 0.0938 | – | – | 0.0109 (top k=1 pat=0; carry part 0.0000; null2 0.0039) | 0.0109 | 0.0581 / 0.0038 |
| b3L8D1 | 34008 | 0.0769 (6: 0.064–0.077) | 0.0531 | – | – | 0.0787 (bottom k=1 pat=0; carry part 0.0065; null2 0.0047) | 0.0787 | 0.0643 / 0.0019 |
| b3L9D1 | 102048 | 0.0447 (4: 0.031–0.045) | 0.0323 | – | – | 0.0368 (bottom k=1 pat=1; carry part 0.0127; null2 0.0013) | 0.0368 | 0.0310 / 0.0015 |
| b3L10D1 | 306168 | 0.0251 (2: 0.018–0.025) | – | 0.0179 | 1.40 | 0.0110 (bottom k=1 pat=0; carry part 0.0110; null2 0.0019) | 0.0110 | 0.0185 / 0.0010 |
| b3L11D1 | 918528 | 0.0211 (2: 0.016–0.021) | – | 0.0105 | 2.00 | 0.0261 (bottom k=1 pat=0; carry part 0.0020; null2 0.0011) | – | – |
| b3L12D1 |  | – | – | – | – | 0.0169 (bottom k=1 pat=0; carry part 0.0009; null2 0.0002) | – | – |
| b5L4D1 | 15840 | 0.2858 (8: 0.112–0.286) | 0.1098 | – | – | 0.2834 (top k=1 pat=0; carry part 0.0000; null2 0.0141) | 0.3831 | 0.1120 / 0.0051 |
| b5L5D1 | 79520 | 0.0887 (4: 0.072–0.089) | 0.0507 | – | – | 0.0962 (top k=1 pat=0; carry part 0.0000; null2 0.0039) | 0.1217 | 0.0721 / 0.0025 |
| b5L6D1 | 397920 | 0.0526 (2: 0.037–0.053) | – | 0.0237 | 2.22 | 0.0335 (top k=1 pat=1; carry part 0.0000; null2 0.0022) | 0.0392 | – |
| b5L7D1 |  | – | – | – | – | 0.0057 (top k=1 pat=0; carry part 0.0000; null2 0.0003) | 0.0057 | – |
| b7L4D1 | 147672 | 0.2887 (4: 0.057–0.289) | – | 0.0524 | 5.51 | 0.3011 (top k=1 pat=0; carry part 0.0000; null2 0.0007) | 0.7570 | 0.2887 / 0.0023 |
| b7L5D1 |  | – | – | – | – | 0.0988 (top k=1 pat=0; carry part 0.0000; null2 0.0047) | – | – |
| b9L4D1 |  | – | – | – | – | 0.3050 (top k=1 pat=0; carry part 0.0000; null2 0.0008) | 0.4905 | – |
| b3L5D2 | 19584 | 0.4724 (8: 0.072–0.472) | 0.0841 | – | – | 0.8537 (top k=2 pat=0; carry part 0.0000; null2 0.0126) | 0.9416 | 0.4724 / 0.0048 |
| b3L6D2 | 59904 | 0.4191 (6: 0.045–0.419) | – | – | – | 0.8673 (top k=2 pat=0; carry part 0.0000; null2 0.0022) | 0.9141 | 0.4191 / 0.0021 |

| cell | worst real |Delta| | attained by | null optimum (null 2; null 1 in brackets where null 2 did not run) | worst/null | worst/b^(-m/3), m = min(mu, 3L-l3) |
|---|---|---|---|---|---|
| b3L5D1 | 0.5014 | edge: indicator of digit set {1, 2} at window position 0 | 0.2487 | 2.02 | 0.72 |
| b3L6D1 | 0.2601 | gradient adversary, random start (generic) | (0.1473) | 1.77 | 0.54 |
| b3L7D1 | 0.1332 | gradient adversary, random start (generic) | (0.0938) | 1.42 | 0.40 |
| b3L8D1 | 0.1508 | edge: indicator of digit set {0, 2} at window position 0 | (0.0531) | 2.84 | 0.65 |
| b3L9D1 | 0.1090 | edge: indicator of digit set {1, 2} at window position 0 | (0.0323) | 3.37 | 0.68 |
| b3L10D1 | 0.0260 | edge: indicator of digit set {0, 2} at window position 1 | 0.0179 | 1.45 | 0.23 |
| b3L11D1 | 0.0502 | edge: indicator of digit set {0, 2} at window position 0 | 0.0105 | 4.76 | 0.65 |
| b3L12D1 | 0.0312 | edge: indicator of digit set {1, 2} at window position 0 | – | – | 0.58 |
| b5L4D1 | 0.3831 | disk adversary from best cylinder | (0.1098) | 3.49 | 0.38 |
| b5L5D1 | 0.2077 | edge: indicator of digit set {1, 2, 3, 4} at window position 1 | (0.0507) | 4.09 | 0.36 |
| b5L6D1 | 0.1976 | edge: indicator of digit set {1, 2, 3, 4} at window position 0 | 0.0237 | 8.33 | 0.58 |
| b5L7D1 | 0.0397 | edge: indicator of digit set {1, 2, 3, 4} at window position 1 | – | – | 0.20 |
| b7L4D1 | 0.7570 | disk adversary from best cylinder | 0.0524 | 14.44 | 0.76 |
| b7L5D1 | 0.0988 | edge: cylinder, top k=1 positions, pattern 0 (base-b digits of the pattern, lowest digit = lowest position) | – | – | 0.19 |
| b9L4D1 | 0.4905 | disk adversary from best cylinder | – | – | 0.49 |
| b3L5D2 | 0.9416 | disk adversary from best cylinder | (0.0841) | 11.19 | 0.94 |
| b3L6D2 | 0.9141 | disk adversary from best cylinder | – | – | 0.91 |

| cell | best cylinder: |Delta| (Dsamp, Dcarry) / null 2 | best set indicator: |Delta| / null 2 | mean field real / null |
|---|---|---|---|
| b3L5D1 | 0.1790 (0.1077, 0.0713) / 0.00446 | 0.5014 (position 0, S = {1, 2}) / 0.02332 | 0.1981 / 0.0142 |
| b3L6D1 | 0.1732 (0.1445, 0.0287) / 0.00001 | 0.2594 (position 0, S = {1, 2}) / 0.01851 | 0.0877 / 0.0057 |
| b3L7D1 | 0.0109 (0.0109, 0.0000) / 0.00386 | 0.0771 (position 1, S = {0, 2}) / 0.00341 | 0.0581 / 0.0038 |
| b3L8D1 | 0.0787 (0.0722, 0.0065) / 0.00474 | 0.1508 (position 0, S = {0, 2}) / 0.00204 | 0.0643 / 0.0019 |
| b3L9D1 | 0.0368 (0.0241, 0.0127) / 0.00132 | 0.1090 (position 0, S = {1, 2}) / 0.00326 | 0.0310 / 0.0015 |
| b3L10D1 | 0.0110 (0.0000, 0.0110) / 0.00191 | 0.0260 (position 1, S = {0, 2}) / 0.00093 | 0.0185 / 0.0010 |
| b3L11D1 | 0.0261 (0.0241, 0.0020) / 0.00109 | 0.0502 (position 0, S = {0, 2}) / 0.00045 | 0.0211 / 0.0007 |
| b3L12D1 | 0.0169 (0.0161, 0.0009) / 0.00018 | 0.0312 (position 0, S = {1, 2}) / 0.00072 | – |
| b5L4D1 | 0.2834 (0.2834, 0.0000) / 0.01412 | 0.3006 (position 1, S = {1, 2, 3, 4}) / 0.03450 | 0.1120 / 0.0051 |
| b5L5D1 | 0.0962 (0.0962, 0.0000) / 0.00386 | 0.2077 (position 1, S = {1, 2, 3, 4}) / 0.00916 | 0.0721 / 0.0025 |
| b5L6D1 | 0.0335 (0.0335, 0.0000) / 0.00223 | 0.1976 (position 0, S = {1, 2, 3, 4}) / 0.00083 | 0.0526 / 0.0029 |
| b5L7D1 | 0.0057 (0.0057, 0.0000) / 0.00026 | 0.0397 (position 1, S = {1, 2, 3, 4}) / 0.00133 | – |
| b7L4D1 | 0.3011 (0.3011, 0.0000) / 0.00068 | 0.4072 (position 0, S = {1, 6}) / 0.00333 | 0.2887 / 0.0023 |
| b7L5D1 | 0.0988 (0.0988, 0.0000) / 0.00470 | – | – |
| b9L4D1 | 0.3050 (0.3050, 0.0000) / 0.00079 | – | – |
| b3L5D2 | 0.8537 (0.8537, 0.0000) / 0.01257 | 0.6406 (position 17, S = {0}) / 0.00544 | 0.4724 / 0.0048 |
| b3L6D2 | 0.8673 (0.8673, 0.0000) / 0.00216 | 0.6512 (position 18, S = {0}) / 0.03200 | 0.4191 / 0.0021 |


Reading of the tables:
- "adversary real" is the best of the restarts of the unimodular gradient adversary (the spread of the restarts is in
  brackets); "null 1/2" the same optimiser, same settings, on the two nulls; "best cylinder" the best digit pattern
  on the bottom or top k window positions, with the size of its carry part Δ_carry (§2 (1)) and its value on null 2;
  "mean field" the projection of the referee's example (class 4) on the real data and on the null (null 1 where it
  comes from `fams`, null 2 where it is restart 0 of the adversary).
- The second table gives, per cell, the worst |Δ| over every class, the family attaining it, and its ratio to the
  null optimum (null 2, or null 1 where null 2 did not run) and to b^(−m/3). The fits and the floor table are in §4; the last table (edge series) lists the best
  cylinder (with its Δ_samp and Δ_carry) and the best digit-set indicator, each with its own null-2 value.
- Every value is reproducible from the files named in §8 (seed 1 everywhere except the two extra random-start runs
  at b = 3, L = 11, seed 2, which `collect.py` merges into that cell; null 2 is seeded by the seed + 777). At b = 3,
  L = 12 only the cylinder and set scans ran.

## 4. Decay, and what these bases can and cannot say

**Fits [C: `collect.py`, least squares of log_b|Δ| against L; `tables.md`].** At b = 3, D = 1 the worst |Δ|
falls as b^(−0.36L) over L = 5 … 12 (the edge class alone: 0.34, §5 (A)), the null optimum as b^(−0.48L). At b = 5
(L = 4 … 7, edge class throughout) the fit is b^(−0.43L), carried by the plateau at L = 5, 6 and the drop at L = 7.
The fits for b = 7 and for D = 2 rest on two points each and are given for completeness only.

| (b, D) | L range | alpha (worst real) | alpha (null 2) | alpha (best cylinder) |
|---|---|---|---|---|
| (3, 1) | 5–12 | 0.356 | 0.479 | 0.289 |
| (3, 2) | 5–6 | 0.027 | – | -0.014 |
| (5, 1) | 4–7 | 0.426 | – | 0.795 |
| (7, 1) | 4–5 | 1.046 | – | 0.573 |
| (9, 1) | 4–4 | – | – | – |

D = 1, all bases, worst real: |Delta| ~ N0^(-0.401) over 15 cells
D = 1, all bases, null-2 adversary: |Delta| ~ N0^(-0.469) over 5 cells

| cell | N0 | P | sqrt(P/N0) | null 1 / sqrt(P/N0) | null 2 / sqrt(P/N0) | generic real / sqrt(P/N0) |
|---|---|---|---|---|---|---|
| b3L5D1 | 162 | 84 | 0.7201 | 0.36 | 0.35 | 0.64 |
| b3L6D1 | 486 | 88 | 0.4255 | 0.35 | – | 0.61 |
| b3L7D1 | 1458 | 92 | 0.2512 | 0.37 | – | 0.53 |
| b3L8D1 | 4374 | 96 | 0.1481 | 0.36 | – | 0.52 |
| b3L9D1 | 13122 | 100 | 0.0873 | 0.37 | – | 0.51 |
| b3L10D1 | 39366 | 104 | 0.0514 | – | 0.35 | 0.49 |
| b3L11D1 | 118098 | 108 | 0.0302 | – | 0.35 | 0.51 |
| b3L12D1 | 354294 | 112 | 0.0178 | – | – | – |
| b5L4D1 | 500 | 160 | 0.5657 | 0.19 | – | 0.51 |
| b5L5D1 | 2500 | 168 | 0.2592 | 0.20 | – | 0.34 |
| b5L6D1 | 12500 | 176 | 0.1187 | – | 0.20 | 0.31 |
| b5L7D1 | 62500 | 184 | 0.0543 | – | – | – |
| b7L4D1 | 2058 | 240 | 0.3415 | – | 0.15 | 0.32 |
| b7L5D1 | 14406 | 252 | 0.1323 | – | – | – |
| b9L4D1 | 5832 | 320 | 0.2342 | – | – | – |
| b3L5D2 | 162 | 124 | 0.8749 | 0.10 | – | 0.33 |
| b3L6D2 | 486 | 128 | 0.5132 | – | – | 0.22 |

**For the chain.** By `Q-CT.md` Lemma U the chain needs (CT_K) only for unimodular window functions. The edge families (indicators,
densities) and the disk-valued extremals (0.757 at b = 7, L = 4; 0.94 at b = 3, D = 2) lie outside that class. For
the class the chain needs, the worst values found are those of the unimodular adversary (b = 3, L = 5 … 8: 0.464,
0.260, 0.133, 0.077; b = 5, L = 4, 5: 0.286, 0.089; b = 7, L = 4: 0.289). At b ≥ 5 bottom positions are visible to
unimodular factors too, and the unimodular extremals of the μ = 0 cells (b = 5, 7, L = 4) are edge-dominated; the
others are generic. [P for Lemma U: read in `Q-CT.md`, not re-proved; C for the values]

**What the small bases can say [J].**
- (CT_K) is posed at L = ⌈b/5⌉ with (4K+1)b/ln b ≤ D ≤ L/10⁴, which needs ln b ≥ 5·10⁴(4K+1) ≈ 5.6·10⁵ at K = 2.53.
  No computable (b, L, D) is anywhere near it. Its precision e^(−4Kb)b^(−10)/2 is 5.5·10⁻¹⁹ at b = 3, 5.4·10⁻³⁰ at
  b = 5, 3.0·10⁻⁴⁰ at b = 7, 4·10⁻⁵⁰ at b = 9 (`precision.out`); every nonzero |Δ| computed here exceeds it by
  15 orders of magnitude or more, which says nothing, since the statement only bites for b ≥ b₀. Even the precision
  rescaled to the computed D (b^(−0.91D)·b^(−10)/2, the same power of b^(−D) that e^(−4Kb) is at the smallest
  allowed D) is 3·10⁻⁶ at b = 3, D = 1, below the sampling floor of every reachable cell.
- The generic floor behaves as the supremum of an empirical process with P := 2(b − 1)(Wc + Ws) real parameters and
  N₀ base points: the null optimum divided by (P/N₀)^(1/2) is constant, 0.35–0.37 at b = 3 for L = 5 … 11 (both
  nulls), 0.19–0.20 at b = 5, 0.15 at b = 7 [C: `collect.py`, last table of `tables.md`], so α = 1/2 in b^(−αL) up
  to the slow growth of P. The real generic optimum, in the same units, falls from 0.64 to 0.49–0.51 at b = 3 for
  L = 5 … 11, towards the null's 0.35: its excess over the null shrinks as L grows.
- The edge families decay like b^(−m/3), m = min(μ, 3L − ℓ₃), i.e. α = 1/3 at fixed D, so at every fixed (b, D)
  they overtake the generic floor as L grows (at b = 3, D = 1 the best edge indicator is ahead at L = 5 and at every
  L ≥ 8; at L = 6 the two are equal, 0.260 and 0.259; at L = 7, the μ ≡ 0 dip, the generic family is ahead).
- So the data can only (a) look for a family whose |Δ| does not decay as L grows at fixed (b, D) — none was found —
  and (b) identify which mechanisms set the decay. What they cannot do: say anything about b → ∞, about D ≥ 3, or
  about the regime D ≪ L ≪ b in which both window ends lie deep inside n³.
- In b, at fixed μ, the worst values fall (μ = 1: 0.50 at b = 3, 0.21 at b = 5; μ = 0 cells are edge-dominated
  at every b and do not fall: 0.38 at b = 5, 0.76 at b = 7, 0.49 at b = 9), but two or three bases per μ do not
  support a fitted exponent in b, and I give none.

## 5. The structure of the extremal families

Among the families found (local search and exhaustive scans of single positions and pairs), two kinds of extremal
family appear [J]. [C: `structure.py` on every dumped best family with its
ablation file `abl_*`; `pairs_*` for the split by carry bit and by shift pair; `agree.out`; `marginals.out`.]

**(A) Edge families: the digit marginals of cubes at the two ends of the window (structural, absent from the
nulls).** These are the bottom-position cylinders, the digit-set indicators, and the mean-field family (class 4).
- The mean field at 𝔉 ≡ 1 is exactly the deviation of the four corners' digit marginals from uniform (the translate's
  corners are uniform). Those marginals are not uniform at the two ends of the window [C: `marginals.py`,
  `marginals.out`]:
  - **bottom (p-adic):** at position μ the deviation is of order b^(−μ/3), falling by exactly a factor b every three
    steps of μ, with a pattern of period 3 (it vanishes for μ ≡ 0 mod 3 at b = 3 and 5, not at b = 7). Values of
    max_d |P(d_μ(n³) = d) − 1/b|:
    - b = 3, μ = 1 … 11: 0.333, 0.222, 0, 0.111, 0.074, 0, 0.037, 0.025, 0, 0.012, 0.008, that is
      3^(−(μ+2)/3), 2·3^(−(μ+4)/3), 0 for μ ≡ 1, 2, 0 (mod 3), to the printed digits;
    - b = 5, μ = 1 … 7: 0.160, 0.160, 0, 0.032, 0.032, 0, 0.0064;
    - b = 7, μ = 1 … 5: 0.122, 0.122, 0.041, 0.017, 0.017
    [C: `marginals.out`, `digitbias.out`, `digitbias2.out` … `digitbias7.out`]. The mechanism [J, elementary, not
    written as a proof]: if p^j ∥ n then n³ = p^(3j)m³, so digit μ of n³ is digit μ − 3j of m³ when 3j ≤ μ and 0 when
    3j > μ; the cubes of units are uniform above the lowest one or two digits; so the deviation comes from the n with
    p^(3j) ≈ b^μ, a fraction ≈ b^(−μ/3) of all n;
  - **top (leading digits):** when the window reaches the leading digits of n³ (ℓ₃ ≥ 3L − 2, i.e. L ≤ 4D + 2), the top
    marginal is far from uniform (0.30 at b = 7, 9, 11 with L = 4; 0.667 at b = 3, D = 2, L ≤ 7); one position lower
    the deviation drops by about a factor b.
- So the edge families measure the non-uniformity of single digits (or two-digit blocks) of n³ at depth μ above the
  bottom and 3L − ℓ₃ below the top. They are best reached with **non-unimodular** (indicator or density) factors,
  and at positions where the corners agree (§2 (4)) only so: at b = 3 the bottom position cancels identically for
  every unimodular φ₀, which is why the referee's coordinate ascent and my unimodular adversary never use it
  (ablation ratio 1.000 at cube position 0 in every b = 3 extremal), and why indicators beat them at L = 5 and from L = 8 on.
- **Where the window is all of n³** (m = 0: every cell with L = 4, D = 1 has μ = 0 and ℓ₃ = 3L), the disk-valued adversary
  started from the best top cylinder (0.301) climbs to **|Δ| = 0.757** at b = 7, L = 4 (avg 𝓑 = 0.81, avg 𝓓 = 0.06;
  `ev/best_b7L4D1_diskcyl.txt`). The family is the digit-product shadow of "x is a cube": at cube position 0 (digit 0
  of n³) φ₀ ≈ (1, 1, −0.77, 0, 0, −0.77, 1) on d = 0 … 6, i.e. +1 on the cubic residues {0, 1, 6} mod 7; at the top
  cube position (the leading digit of n³) φ ≈ 1 on d ≤ 4 and ≈ 0.06–0.1 on d = 5, 6; at the top square position the
  same; every other factor is 1 to the printed digits [C: `structure.py`]. This is the referee's non-product example made
  a product, and it works exactly when the window reaches the ends of n³. The same run gives 0.383 at b = 5, L = 4,
  0.490 at b = 9, L = 4 (60 iterations), and 0.94, 0.91 at b = 3, D = 2, L = 5, 6. There ℓ₃ = 2L + 8 > 3L: the window reaches above the top digit of n³,
  so its top positions are 0 for every corner of the box while the translate makes them uniform, and the cylinder
  "top two digits 0" alone gives 0.85–0.87.
- They act **pointwise**, not through the shift average: for the b = 7, L = 4 mean-field extremal |𝓑_(r,s) − 𝓓_(r,s)|
  lies in [0.2865, 0.2899] for all 72 shift pairs [C: `ev/pairs_b7L4D1_real.out`], whereas a generic family's
  |𝓑 − 𝓓| varies by a factor of about 2.5 across pairs (b = 3, L = 7, 8: `pairs_ivory_b3.out`).
- **The edge series at b = 3, D = 1** (best indicator of a digit set at window position 0 or 1; `cyl/set_*_ivory.out`,
  `m4/set_*`): 0.501, 0.259, 0.077, 0.151, 0.109, 0.026, 0.050, 0.031 for L = 5 … 12 (the L = 12 value from
  `m4/set_b3L12D1.out`, μ = 8). Along each residue of μ mod 3
  it falls by a factor of about 3 every three steps: μ ≡ 1: 0.501, 0.151, 0.050 (L = 5, 8, 11); μ ≡ 2: 0.259, 0.109,
  0.031 (L = 6, 9, 12); μ ≡ 0: 0.077, 0.026 (L = 7, 10). That is the rate b^(−μ/3) (least squares over L = 5 … 12: α = 0.34),
  modulated by the period-3 pattern of the bottom digit marginal. Each value is 14–110 times the same family's value on null 2.
  The size tracks the marginal deviation of the digit the indicator sits on: |Δ| = 1.2–1.5 times that deviation when
  the indicator is at window position 0 (L = 5, 6, 8, 9, 11, 12) and 0.7 times when it is at position 1 (L = 7, 10,
  where position 0 has deviation 0).
- Their |Δ| is far above their own null-2 value (factors 10 to 10⁴), and decays only like the bottom deviation,
  b^(−μ/3) up to the period-3 pattern (§4).
- Their carry part is not small at small μ: for the best bottom cylinder at b = 3, D = 1, Δ_carry = 0.071, 0.029,
  0.006, 0.006, 0.013, 0.011, 0.002, 0.0009 for L = 5 … 12 (edge table of §3 and `cyl/cyl_b3D1.out`). The carry
  excess κ − ρ₂/b^μ has mean zero (§2 (2)) but correlates with the bottom digit of q₂: the largest correlation over
  r ∈ {1, 2} and the digit is 0.11, 0.17, 0.07, 0.03, 0.03, 0.02, 0.007, 0.005, 0.003, 0.001 at b = 3, μ = 1 … 10
  [C: `carrybias.py`, `carrybias.out`, `carrybias3.out`], and 0.10, 0.03, 0.02, 0.004, 0.003 at b = 5, μ = 1 … 5
  [C: `carrybias2.out`]. So the carry event matters exactly for the edge families, and its effect also decays with μ.
- **The edge series at b = 5, D = 1:** 0.383 (L = 4, μ = 0, disk adversary), 0.208, 0.198 (L = 5, 6: digit-set
  indicators on digit 2 of n³), 0.040 (L = 7: the set {1, 2, 3, 4} on digit 4 of n³, 1.24 times its marginal
  deviation 0.032; `m4/set_b5L7D1.out`): a factor 5 below L = 6, as the marginals predict.

**(B) Generic families: dense unimodular configurations at the sampling floor (not structural).**
- The best restarts of the gradient adversary from random starts are spread over almost all positions of the middle
  of both windows: in every cell 8–14 of the cube positions and 4–7 of the 8 square positions are "active"
  (resetting φ_j to 1 removes more than half of |Δ|), and **square factors matter as much as cube factors**.
- Position by position they look like random unimodular functions: the distance to constants, the best character fit
  and the best quadratic-phase fit are at the random baseline (b = 3: const 0.32–0.45 against 0.36, character
  0.75–0.84 against 0.84; b = 5: const 0.21, character 0.64 against 0.20, 0.61). Nothing is near a character, a
  quadratic phase, the carry event or the referee's example.
- The inactive positions are exactly those where the corners agree (§2 (4)): cube position 0 at b = 3 always, and the
  top cube and square positions in part (ablation ratios 0.6–0.95 there, as the agreement fractions 0.6–0.86 predict).
- They are spread evenly: over the shift pairs in proportion to the weights w_r w_s (|𝓑 − 𝓓| is the same at s and
  −s, as the pairing U(r, −s) = conj U(r, s) predicts up to edges, so Δ is real up to edge terms); over the carry bit
  in proportion to its mass (b = 3, L = 7: share 0.68 / 0.32 against mass 0.61 / 0.36; L = 8: 0.56 / 0.44 against
  0.54 / 0.43); over n mod b and over the leading digit of n in proportion to their mass [C: `ctx pairs`,
  `pairs_ivory_b3.out`, `m4/pairs_*`].
- Δ_carry is 10⁻⁷–10⁻⁴ for every such family: the discrepancy is entirely in Δ_samp, the comparison of the sampled
  window value x₁ = ⌊n³/b^μ⌋ with a uniform one at fixed carry. In the telescoping (67) of the report this is the part
  k ≥ μ; the part k < μ (the carry) is negligible for them.
- The same structure, at the same positions, appears in the null-1 and null-2 extremals, and the real/null ratio of
  the best generic values is 1.4–1.8 at b = 3 (shrinking with L), 1.5–2.7 at b = 5 and 2.1 at b = 7 (§4, floor
  table). The extra factor comes from a few real restarts that reach a higher local maximum
  (b = 3, L = 5: two restarts at 0.43–0.46, the other six at 0.25–0.27, the null's eight at 0.23–0.26; b = 5, L = 4:
  five restarts at 0.25–0.29 against eight null restarts ≤ 0.11); at μ = 0 these include the bottom digits of cubes
  modulo b, i.e. the edge effect of (A) reached through modulus-one factors at positions where the corners do not
  agree.

**(C) Families that are exactly harmless [P, §2].** Additive characters of the window value (Δ = 0 for every square
weight), 𝔉 ≡ 1 (Δ = 0 for every 𝔊), and, at b = 3, any unimodular change of φ at bottom position 0.

## 6. For the prover

What the data say a proof of (CT_K) has to do, in decreasing order of confidence.

1. **Split the window by corner agreement [P for the identity, C for the sizes].** At positions where the corner
   digits agree (§2 (4): the bottom position at b = 3, about 3D − 2 top cube and 3D − 2 top square positions in
   general, up to carries), a factor acts only through |φ_j|², a density. There, (CT) is a statement about the law
   of a few digits of n³ and n² (and of the carry bit κ), not about cancellation, and I expect it to hold with an
   error of the size of the digit-marginal deviation [J]: of order b^(−μ/3) at the bottom (p-adic: n divisible by
   p^j with p^(3j) ≈ b^μ) and of order b^(−(3L−ℓ₃)) at the top (leading digits). In the regime of (CT_K),
   μ = L − D − 3 ≈ b/5 and 3L − ℓ₃ = L − 4D ≈ b/5, so both are e^(−Ω(b log b)), far below e^(−4Kb) [J, elementary].
   These families act pointwise in (r, s) (§5 (A)), so the average over the shifts in (CT_K) buys nothing against
   them; the depth m does. This part should be provable by complete exponential sums of n³ modulo b^(μ+k)
   (`Q-CUBES.md` Lemma 1 (iv) and Lemma 3 type bounds) [J]; nothing computed here is in the regime of (CT_K), where
   both window ends lie at depth ≈ b/5.
2. **The carry bit is a covariance with mean zero [P, §2 (2)].** Δ_carry = Ω⁻¹Σ w (κ − ρ₂/b^μ)(E G₁ − E G₀) and
   Σ_n(κ − ρ₂/b^μ) = 0 over complete residue systems. Numerically Δ_carry is negligible (≤ 10⁻⁴) for every family
   except the edge families, where its correlation with the bottom digit of q₂ decays with μ (0.17 → 0.001 for
   μ = 2 → 10 at b = 3). Route (a) of the brief (the carry structure) therefore has a concrete target: bound
   E_n[(κ − ρ₂/b^μ)·Ψ(digits of q₂, q₃, q₄ at the bottom)] for functions Ψ of a bounded number of bottom digits.
3. **The middle has no visible structure.** The worst families there are dense, use cube and square factors alike,
   and are indistinguishable from the extremals on randomised base points (§5 (B)). A proof must use the digit
   product (the referee's §4), but the data give no hint of a further structural obstruction: nothing near
   characters (exactly harmless, §2 (3)), quadratic phases or the carry event.
4. **A quantitative strengthening of (CT_K) that the data suggest [J]** (it is stronger than (CT_K), not a weaker
   sufficient form; the narrowest open statement in the record remains (Δ-H1_K), `Q-CT.md` §8).

   **(CT_μ)** There are c > 0, C > 0 and b₀ such that for every prime power b ≥ b₀, with L = ⌈b/5⌉, every D with
   (4K+1)b/ln b ≤ D ≤ L/10⁴, every interval J as in (CT_K) and every family of window digit functions of modulus
   ≤ 1: |Ω⁻¹Σ w_r w_s(𝓑_(r,s) − 𝓓_(r,s))| ≤ b^(−c·m + C·D), where m := max(0, min(μ, 3L − ℓ₃)) = max(0, min(L − D − 3, L − 4D))
   is the depth of the window inside n³ from either end.

   If C < (10⁴ − 4)c (C < 10³c is a convenient sufficient case), it implies (CT_K) for b ≥ b₀(K, c, C) [P: with L = ⌈b/5⌉ and D ≤ L/10⁴, m ≥ L − 4D − 3, so
   b^(−cm+CD) ≤ exp(−(c − (4c + C)·10⁻⁴ − o(1))(b/5) ln b), which is ≤ e^(−4Kb)b^(−10)/2 once ln b is large].
   The edge families suggest that **c ≤ 1/3** [J: from the elementary mechanism of §5 (A), constants not controlled
   in b; C at b = 3, 5, 7]: an exponent larger than 1/3 in m would fail for them, so a proof aiming at a precision of b^(−L/2) type
   (square-root cancellation over the N points) must fail at the window ends unless it treats them separately as in
   item 1. In every computed cell the worst |Δ| is at most b^(−m/3) (§3, last column) [C], so the data allow
   c = 1/3 with C = 0 at D ≤ 2.

## 6a. Dead end for the search method [P for the fact, J for the advice]

Unimodular-valued numerical searches for (CT) cannot see positions where the four corners' digits agree: there a
unimodular factor enters only as |φ|² and cancels identically (at b = 3, μ ≥ 1 this is the bottom window position for
every element, §2 (4a)). Such searches therefore underestimate the edge discrepancies, which are reached only by
indicators or densities. This matters for small-base numerics, not for the chain, which needs only unimodular
factors (`Q-CT.md` Lemma U).

## 7. Not checked

- No cell is in the regime of (CT_K) (§4); nothing here supports (CT_K), and nothing refutes it as stated.
- The gradient adversary is a local search: its values are lower bounds for the true maxima over digit products. It
  works with unimodular values; values in the disk were searched only from the best cylinder (one restart per cell)
  and, at b = 3, L = 5, once from random starts (lower). Indicators were searched exhaustively only at window
  positions 0, 1 and the top one (digit sets) and on the bottom and top k ≤ 2 positions (digit patterns).
- D = 2 was reached only at b = 3 with L = 5, 6, where the window's top reaches the leading
  digits of n³ (ℓ₃ = 2L + 8 ≥ 3L − 2 for L ≤ 10): those cells measure the top edge, not the D-dependence of the
  middle. The dependence on D at fixed (b, L) with both edges deep was not measured.
- b = 11 was not run, nor b = 3, D = 2, L = 7 (time: PROTOCOL changes of 19:15–20:01); b = 9, L = 4 and b = 7, L = 5
  have only their cylinder scan (and, at b = 9, the disk adversary from it), b = 5, L = 7 only its cylinder and set
  scans: no random-start search and no null there (the b = 7, L = 5 adversary run on eventeo was stopped
  unfinished).
- The general claim that the edge families have |Δ| ≥ c·b^(−m/3) for every b is a judgement from b = 3, 5, 7 and
  the elementary mechanism of §5 (A); it is not proved.
- At b = 3, L = 11 the random-start search ran once (seed 2, 150 iterations, real and null 2), at L = 12 not at all;
  the generic floor at L = 12 is the extrapolation of §4.
- The referee's non-product example itself (not its product shadow) was not re-run; Q11 has code for it (`q11/rsign.c`).

## 8. Rules, files, state

**Files in `EX/q12/` (all mine).**
- `PROTOCOL.md` (fixed 18:26 UTC, changes listed with times and reasons).
- `ctx.c`: the program (modes `check`, `refrep`, `fams`, `adv`, `evalf`, `pairs`, `cylscan`, `setscan`; build
  `cc -O2 -o ctx ctx.c -lm`; options by environment: `UNIMOD`, `DFREQ`, `LR`, `NULLKIND`, `SETMAXSZ`, `SETNPOS`).
- `batch.sh` (first batches, tags m4a and ev1), `batch4.sh` (tags m4b, ev4), `batch5.sh` (tags m4c, m4d, m4e,
  ev5), `m4c.sh`, `ev6.sh`; `batch2.sh`, `batch3.sh` were written but superseded by `batch4.sh` before they ran.
  `report.tmpl` is this report before `fill.py` inserts the tables.
- Outputs: `m4/` and `ev/` (copies of the remote folders: `fams_*`, `adv_*_{real,null,null2,diskcyl}.out`,
  `best_*.txt` (the extremal families, every value written out), `abl_*`, `pairs_*`, `cyl_*`, `set_*`, `*.log`);
  on ivory: `check_ivory.out`, `refrep_ivory.out`, `adv_b3L5D1_null2.out`, `cyl/` (bottom cylinders and set scans
  at b = 3, L ≤ 9, and the b = 5, L = 5 k = 1 scan),
  `digitbias.out`, `digitbias2.out` … `digitbias7.out`, `marginals.out`, `carrybias.out`, `agree.out`,
  `carrybias2.out`, `carrybias3.out`, `precision.out`, `adam_variants_b3L5.out`, `structure_summary.txt`, `tables.md`.
- Analysis scripts: `structure.py`, `collect.py` (writes `tables.md`), `fill.py` (puts it into this report),
  `digitbias.py`, `digitbias2.py` … `digitbias7.py`, `marginals.py`, `carrybias.py`, `carrybias2.py`, `carrybias3.py`, `agree.py`; `mf_b3L8D1.txt` with `abl_mf_b3L8D1.out` (the
  mean-field family at b = 3, L = 8 and its ablation), `pairs_ivory_b3.out`.
- To rerun a cell: `UNIMOD=1 DFREQ=10 LR=0.08 ./ctx b L D adv 1 NR IT 0 out.txt mf` (real) and the same with
  `NULLKIND=2` and `1` in place of `0` (null 2); `./ctx b L D cylscan 1 K out.txt` with `NULLKIND=2`.

**Rules.**
- ivory: only editing, compiles of `ctx.c` (one small C file, nice 19), the code checks, the reproduction, the Adam
  variants at b = 3, L = 5, a few small evaluations (cylinders and set scans at b = 3, L ≤ 9, pairs at L = 7, 8) and
  the Python analyses, each a few seconds to about half a minute, one at a time, under the wrapper of
  the machine rules (not published) with the load read before (0.03–1.12, except slip (1)); nothing under /tmp or /dev/shm. **Slips:** (1) one 3-second run (`ctx 5 5 1 cylscan`, about 18:50 UTC) was started while load1
  was 4.54, above the 2.5 limit of rule 3, because I read the load in the same command instead of before it;
  (2) one inline Python computation of about 5 seconds (the μ = 9 point of `carrybias.out`, 19:02 UTC) ran without
  the nice/ionice/ulimit/timeout wrapper of rule 2; (3) one command contained `sleep 1` (18:43 UTC), against the ban
  on foreground sleep. No other slip that I know of.
- M4 (`~/claude/ex-q12/`): busy count read in its own call before each start (2, 3, 3, 1, 2, 2, 3); one process of
  mine at a time, nice 19, nohup; batch PIDs 15652 (18:31:12 UTC, stopped 18:56 by its PIDs 15652, 19833, 19834),
  19979 (18:56:15, stopped 19:28 by 19979, 24558, 24559), 24859 (m4c, 19:28:26, stopped 20:00 by 24859, 26490,
  28496, 28497), 28584 (m4d, 20:00:08) and 29076 (m4e, 20:02:21); a 20-iteration timing probe (about 20 s,
  foreground, nice 19, under timeout) before the first batch.
- eventeo (`~/research/ex-q12/`): hold file `~/research/keep-up.ex-q12` created before the first run; one process of
  mine at a time, nice 19, `ulimit -v 1500000`; batch PIDs 32986/32987 (18:31:27 UTC, stopped 18:51 by its PIDs
  32986, 32987, 38167, 38168), 38356 (18:51:35 UTC; its shells 38356, 38357 stopped at 19:16 after b = 7, L = 4,
  its last run left to finish), 48476 (19:18:23, b = 7, L = 5; shell stopped 19:36, its adversary 48487/48488
  stopped 19:51 unfinished) and 57692 (`ev6.sh`, 19:51:55, finished 19:59); hold file removed at 19:59:42 UTC;
  `~/research/f12s-r6/` and its lock not touched; the off script not run.
- No subagents, nothing sent, posted or pushed; other agents' files only read (`q10/`, `q10-ref/`, `q11/`).

**State at the end** (written 20:16 UTC, `date -u` 20:16:39): nothing of mine runs anywhere. On ivory
`ps -o pid,ni,etimes,cmd -u $USER` lists only other sessions' processes (no `ctx` or analysis script); on the M4 no
`ctx*` or batch process of mine (the last, m4e, stopped by its PIDs at 20:15); on eventeo none (ev6 finished at
19:59) and the hold file `~/research/keep-up.ex-q12` was removed at 19:59:42 UTC. Work finished 20:16 UTC.
