# Q12: a numerical adversary for (CT_K)

Written 2026-12-23 (started 18:21 UTC, final time in §8) by an agent of this program (assignment Q12 of
`EX/BRIEF-3.md`), alone. Folder `EX/q12/`; runs on the M4 in `~/claude/ex-q12/` and on eventeo in
`~/research/ex-q12/` (outputs copied back to `EX/q12/m4/` and `EX/q12/ev/`). Protocol fixed before the first search
run: `EX/q12/PROTOCOL.md` (18:26 UTC; the later changes are listed there with times and reasons). Labels: **[P]** proved
here (proof given), **[C]** computed (program, range), **[J]** judgement. The report `EX/Q-CUBES-TWOSIDED.md` did not
yet say "repairs applied" when I started; I took (CT_K), Lemma R and Theorem D in the referee's corrected form
(`EX/REFEREE-Q10.md` §§0, 4, 6). Nothing here says anything about the existence of nice numbers.

## 0. Verdict

**Main statement [C: `EX/q12/ctx.c`, cells b = 3 (L = 5 … 11, D = 1; L = 5 … 7, D = 2), b = 5 (L = 4 … 6), b = 7
(L = 4, 5), b = 9 (L = 4), plus edge scans at b = 3, L = 12; tables in §3 and `EX/q12/tables.md`].** No
refutation of (CT_K), and no evidence for it. At every (b, D) the worst |Δ| found decreases with L, at b = 3, D = 1
from 0.50 (L = 5) to 0.031 (L = 12) with a period-3 pattern (0.026 at L = 10, 0.050 at L = 11); no family of any
class has non-decaying |Δ|, though one class meets my protocol's non-decay clause by its letter (below). The worst
cases are of exactly two kinds:
- **edge families** (the worst case at b = 3, D = 1 for L = 5 and every L ≥ 8, and in every cell whose window
  reaches an end of n³, μ = 0 or L ≤ 4D + 2): indicators or densities at the bottom (or top) window position, which see the
  non-uniform digit marginals of cubes at the ends of the window (p-adic at the bottom: n divisible by p^j with
  p^(3j) ≈ b^μ; leading digits at the top when the window reaches them). They are genuinely structural (14–110 times
  their own value on randomised base points at b = 3) and decay only like b^(−m/3), m = min(μ, 3L − ℓ₃) the depth of the
  window inside n³ (μ = L − D − 3), with a period-3 pattern;
- **generic families**: dense unimodular configurations over the middle of both windows, at the sampling floor;
  they look like random functions position by position, appear equally on randomised base points, and exceed the
  randomised optimum (null 2) only by a factor 1.1–1.9.

Nothing extremal is near a character (window characters give Δ = 0 exactly [P]), a quadratic phase, or the carry
event, except that the edge families carry a non-negligible carry part. In every cell the worst |Δ| is below
b^(−m/3) [C].

**Against my own protocol (PROTOCOL.md §7) [C, J].** For the generic families the L-clause of the refutation
criterion is not met (they fall like b^(−L/2), §4). **For the edge class it is met by its letter** at b = 3, D = 1 on L = 10, 11, 12 (best
edge indicator 0.026, 0.050, 0.031: the value at L = 12 is more than half the value at L = 10, and more than 3 times
the generic null optimum there, 0.0062 extrapolated from the floor law of §4; that law is measured up to L = 11,
where the null optimum is 0.0105 and the edge indicator 0.050, 4.8 times more). I do not count
this as a refutation, for three reasons: the class decays at the rate b^(−μ/3) along each residue of μ mod 3 (a
factor about 3 every three steps; 0.501 → 0.031 from L = 5 to 12, α = 0.34), and the window L = 10 … 12 happens to
start at a μ ≡ 0 (mod 3) dip; the clause "half its value over three values of L" cannot tell α = 1/3 at b = 3
(3^(−2/3) = 0.48 over three steps) from no decay, so it was mis-calibrated, which I report instead of silently
relabelling; and in the regime of (CT_K) the same rate gives b^(−m/3) = e^(−Ω(b log b)), far below its precision.
The D-clause ("does not decay with D at fixed (b, L)") is met literally: at b = 3 and L = 5, 6, 7 the
edge families are larger at D = 2 than at D = 1 and exceed the null by more than 3 (§3). I judge this not to be
evidence against (CT_K), and the clause to have been mis-specified: at fixed L, raising D lowers the window bottom
μ = L − D − 3 and raises the top ℓ₃ = 2L + 4D, so the depth m of the window inside n³ shrinks and the edge
families grow, exactly as b^(−m/3) predicts. (CT_K) has D ≤ L/10⁴, where m ≈ L; that regime cannot be reached
here. What the data allow in its place is the m-dependent statement (CT_μ) below.

**For the prover [J, §6].** The data point to splitting the window: at positions where the four corners' digits
agree (bottom and top ends), (CT) is a digit-marginal statement with error of order b^(−m/3), which is enormously
smaller than e^(−4Kb) in the regime of (CT_K) and should follow from complete sums; in the middle no structure was
found. The narrowest open statement I would state is (CT_μ) of §6: |Δ| ≤ b^(−cm+CD) for some c > 0 and C < 10³c.
It implies (CT_K) [P], and the edge families indicate c ≤ 1/3 [J; C at b = 3, 5, 7].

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
coordinate ascent in every cell where both ran: b = 3, L = 5 … 8: 0.464, 0.260, 0.133, 0.079 against 0.368, 0.194,
0.103, 0.058; b = 5, L = 4, 5: 0.286, 0.089 against 0.200, 0.057; b = 7, L = 4: 0.757 against 0.065 (§3).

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

(1) **One carry bit.** Write E_c := ((n+h_c)³ − n³) mod b^(ℓ₃) = q_c b^μ + ρ_c with 0 ≤ ρ_c < b^μ. Then ρ₃ = 0 and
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

(3) **Window characters are exact.** If 𝔉(x) = e(ax/M₃) (a digit product, φ_j(d) = e(adb^j/M₃)), then G_κ(x) =
e(a(q₄ − q₂ − q₃)/M₃) does not depend on x or κ, so 𝓑_e = 𝓓_e for every element and every square weight: Δ = 0.
[C: |Δ| ≤ 7·10⁻¹⁷ in every cell with a `fams_*.out`; 𝔉 ≡ 1 gives ≤ 9·10⁻¹⁶.] Likewise Δ = 0 whenever 𝔉 ≡ 1, for every 𝔊.

(4) **Positions where the corners agree see only the modulus.** If at window position j the corner digits satisfy
d_j(X₁) = d_j(X₃) and d_j(X₂) = d_j(X₄) (or 1 = 2 and 3 = 4) for an element, then φ_j enters that element only as
|φ_j(·)|²|φ_j(·)|², and a unimodular φ_j cancels. For b = 3 and μ ≥ 1 this holds at the bottom position j = 0
for **every** element: q₃ = 3n²s + 3ns²b^μ + s³b^(2μ) ≡ 0 (mod 3), corner 3 gets no carry (ρ₃ = 0), and
q₄ − q₂ = 3(n+r)²s + 3(n+r)s²b^μ + s³b^(2μ) ≡ 0 (mod 3) with the same κ (using ρ₄ = ρ₂). (This is the referee's b = 3 degeneracy of his §3, here at the level of (CT).) At the top
of the window the pairs (1, 2) and (3, 4) agree up to carries on about 3D − 2 cube and 3D − 2 square positions,
because q₂ < b^(L+2D+5) while the cube window has L + 5D + 3 digits, and the square analogue of q₂ is < b^(2D+5)
while the square window has 5D + 3. [C: agreement profiles, `agree.py`, `agree.out`: at b = 3, L = 7, D = 1 the
bottom cube position agrees for 100 % of elements and the top for 85 %; at D = 2 the top four positions for 75–100 %.]

## 3. Worst |Δ| per (b, L, D), with the family attaining it [C]

{{TABLES}}

Reading of the tables:
- "adversary real" is the best of the restarts of the unimodular gradient adversary (the spread of the restarts is in
  brackets); "null 1/2" the same optimiser, same settings, on the two nulls; "best cylinder" the best digit pattern
  on the bottom or top k window positions, with the size of its carry part Δ_carry (§2 (1)) and its value on null 2;
  "mean field" the projection of the referee's example (class 4) on the real data and on the null (null 1 where it
  comes from `fams`, null 2 where it is restart 0 of the adversary).
- The second table gives, per cell, the worst |Δ| over every class, the family attaining it, and its ratio to the
  null-2 optimum and to b^(−m/3). The fits and the floor table are in §4; the last table (edge series) lists the best
  cylinder (with its Δ_samp and Δ_carry) and the best digit-set indicator, each with its own null-2 value.
- Every value is reproducible from the files named in §8 (seed 1 everywhere except the two extra random-start runs
  at b = 3, L = 11, seed 2, which `collect.py` merges into that cell; null 2 is seeded by the seed + 777). At b = 3,
  L = 12 only the cylinder and set scans ran.

## 4. Decay, and what these bases can and cannot say

**Fits [C: `collect.py`, least squares of log_b|Δ| against L; `tables.md`].**

{{FITS}}

**What the small bases can say [J].**
- (CT_K) is posed at L = ⌈b/5⌉ with (4K+1)b/ln b ≤ D ≤ L/10⁴, which needs ln b ≥ 5·10⁴(4K+1) ≈ 5.6·10⁵ at K = 2.53.
  No computable (b, L, D) is anywhere near it. Its precision e^(−4Kb)b^(−10)/2 is 5.5·10⁻¹⁹ at b = 3, 5.4·10⁻³⁰ at
  b = 5, 3.0·10⁻⁴⁰ at b = 7, 4·10⁻⁵⁰ at b = 9 (`precision.out`); every nonzero |Δ| computed here exceeds it by
  15 orders of magnitude or more, which says nothing, since the statement only bites for b ≥ b₀. Even the precision
  rescaled to the computed D (b^(−0.91D)·b^(−10)/2, the same power of b^(−D) that e^(−4Kb) is at the smallest
  allowed D) is 3·10⁻⁶ at b = 3, D = 1, below the sampling floor of every reachable cell.
- The generic floor behaves as the supremum of an empirical process with P := 2(b − 1)(Wc + Ws) real parameters and
  N₀ base points: the null optimum divided by (P/N₀)^(1/2) is constant, 0.35–0.37 at b = 3 for L = 5 … 10 (both
  nulls), 0.19–0.20 at b = 5, 0.15 at b = 7 [C: `collect.py`, last table of `tables.md`], so α = 1/2 in b^(−αL) up
  to the slow growth of P. The real generic optimum, in the same units, falls from 0.64 to 0.49 at b = 3 for
  L = 5 … 10, towards the null's 0.36: its excess over the null shrinks as L grows.
- The edge families decay like b^(−m/3), m = min(μ, 3L − ℓ₃), i.e. α = 1/3 at fixed D, so at every fixed (b, D)
  they overtake the generic floor as L grows (at b = 3, D = 1 the best edge indicator is ahead at L = 5 and at every
  L ≥ 8; at L = 6 the two are equal, 0.260 and 0.259; at L = 7, the μ ≡ 0 dip, the generic family is ahead).
- So the data can only (a) look for a family whose |Δ| does not decay as L grows at fixed (b, D) — none was found —
  and (b) identify which mechanisms set the decay. What they cannot do: say anything about b → ∞, about D ≥ 3, or
  about the regime D ≪ L ≪ b in which both window ends lie deep inside n³.
- In b, at fixed μ, the worst values fall (μ = 1: 0.464 at b = 3, 0.089 at b = 5; μ = 0 cells are edge-dominated
  at every b, 0.29 at b = 5 and 7), but three or four bases per μ do not support a fitted exponent in b, and I give
  none.

## 5. The structure of the extremal families

Two kinds of extremal family appear, and nothing else. [C: `structure.py` on every dumped best family with its
ablation file `abl_*`; `pairs_*` for the split by carry bit and by shift pair; `agree.out`; `marginals.out`.]

**(A) Edge families: the digit marginals of cubes at the two ends of the window (structural, absent from the
nulls).** These are the bottom-position cylinders, the digit-set indicators, and the mean-field family (class 4).
- The mean field at 𝔉 ≡ 1 is exactly the deviation of the four corners' digit marginals from uniform (the translate's
  corners are uniform). Those marginals are not uniform at the two ends of the window [C: `marginals.py`,
  `marginals.out`]:
  - **bottom (p-adic):** at position μ the deviation is of order b^(−μ/3), with a pattern of period 3 in μ (it
    vanishes for μ ≡ 0 mod 3 at b = 3 and 5, not at b = 7): max_d |P(d_μ(n³) = d) − 1/b| = 0.333, 0.222, 0, 0.111, 0.074, 0,
    0.037, 0.025, 0, 0.012, 0.008 for b = 3, μ = 1 … 11, that is 3^(−(μ+2)/3), 2·3^(−(μ+4)/3), 0 for μ ≡ 1, 2, 0 (mod 3),
    to the printed digits [C: `marginals.out`, `digitbias.out`, `digitbias2.out`, `digitbias3.out` … `digitbias7.out`]; 0.160, 0.160, 0,
    0.032, 0.032, 0, 0.0064 for b = 5, μ = 1 … 7 (a factor 5 per three steps); 0.122, 0.122, 0.041, 0.017, 0.017 for b = 7, μ = 1 … 5 (a factor 7 per three steps). The mechanism [J, elementary, not written as a proof]: if p^j ∥ n then
    n³ = p^(3j)m³, so digit μ of n³ is digit μ − 3j of m³ when 3j ≤ μ and 0 when 3j > μ; the cubes of units are
    uniform above the lowest one or two digits; so the deviation comes from the n with p^(3j) ≈ b^μ, a fraction
    ≈ b^(−μ/3) of all n;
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
  a product, and it works exactly when the window reaches both ends of n³.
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
- Their carry part Δ_carry is not small: 0.071, 0.029, 0.0064, 0.0065, 0.0127 for the b = 3 bottom cylinder at
  L = 5 … 9 (D = 1), against Δ_samp = 0.108–0.144, 0, 0.072, 0.048. The carry excess κ − ρ₂/b^μ has mean zero
  (§2 (2)) but correlates with the bottom digit of q₂: the largest correlation over r ∈ {1, 2} and the digit is
  0.11, 0.17, 0.07, 0.03, 0.03, 0.02, 0.007, 0.005, 0.003, 0.001 at b = 3, μ = 1 … 10, the last four falling by
  about 3^(−1/3) to 3^(−1) per step [C: `carrybias.py`, `carrybias.out`, `carrybias3.out`]; 0.10, 0.03, 0.02, 0.004, 0.003 at b = 5, μ = 1 … 5
  [C: also `carrybias2.out`]. So the carry event matters exactly for the
  edge families, and its effect also decays with μ.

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
  the best values is 1.4–1.9 (§3). The extra factor comes from a few real restarts that reach a higher local maximum
  (b = 3, L = 5: two restarts at 0.43–0.46, the other six at 0.25–0.27, the null's eight at 0.23–0.26; b = 5, L = 4:
  five restarts at 0.25–0.29 against eight null restarts ≤ 0.11); at μ = 0 these include the bottom digits of cubes
  modulo b, i.e. the edge effect of (A) reached through modulus-one factors at positions where the corners do not
  agree.

**(C) Families that are exactly harmless [P, §2].** Additive characters of the window value (Δ = 0 for every square
weight), 𝔉 ≡ 1 (Δ = 0 for every 𝔊), and, at b = 3, any unimodular change of φ at bottom position 0.

## 6. For the prover

What the data say a proof of (CT_K) has to do, in decreasing order of confidence.

1. **Split the window by corner agreement [P for the identity, C for the sizes].** At positions where the corner
   digits agree (§2 (4): bottom position at b = 3, about 3D − 2 top cube and 3D − 2 top square positions in general,
   up to carries), a factor acts only through |φ_j|², a density. There, (CT) is a statement about the law of a few
   digits of n³ and n² (and of the carry bit κ), not about cancellation, and I expect it to hold with an error of
   the size of the digit-marginal deviation [J]: of order b^(−μ/3) at the bottom (p-adic: n divisible by p^j with
   p^(3j) ≈ b^μ) and of order b^(−(3L−ℓ₃)) at the top (leading digits). In the regime of (CT_K), μ = L − D − 3 ≈ b/5 and 3L − ℓ₃ = L − 4D ≈ b/5,
   so both are e^(−Ω(b log b)), far below e^(−4Kb) [J, elementary]. These families act pointwise in (r, s) (§5 (A)),
   so the average over the shifts in (CT_K) buys nothing against them; it is the depth m that does. This part should be provable by complete
   exponential sums of n³ modulo b^(μ+k) (`Q-CUBES.md` Lemma 1 (iv) and Lemma 3 type bounds).
2. **The carry bit is a covariance with mean zero [P, §2 (2)].** Δ_carry = Ω⁻¹Σ w (κ − ρ₂/b^μ)(E G₁ − E G₀) and
   Σ_n(κ − ρ₂/b^μ) = 0 over complete residue systems. Numerically Δ_carry is negligible (≤ 10⁻⁴) for every family
   except the edge families, where its correlation with the bottom digit of q₂ decays with μ (0.17 → 0.001 for
   μ = 2 → 10 at b = 3). Route (a) of the brief (the carry structure) therefore has a concrete target: bound
   E_n[(κ − ρ₂/b^μ)·Ψ(digits of q₂, q₃, q₄ at the bottom)] for functions Ψ of a bounded number of bottom digits.
3. **The middle has no visible structure.** The worst families there are dense, use cube and square factors alike,
   and are indistinguishable from the extremals on randomised base points (§5 (B)). A proof must use the digit
   product (the referee's §4), but the data give no hint of a further structural obstruction: nothing near
   characters (exactly harmless, §2 (3)), quadratic phases or the carry event.
4. **The narrowest open statement the data point to [J].**

   **(CT_μ)** There are c > 0, C > 0 and b₀ such that for every prime power b ≥ b₀, every D with
   (4K+1)b/ln b ≤ D ≤ L/10⁴, every interval J as in (CT_K) and every family of window digit functions of modulus
   ≤ 1: |Ω⁻¹Σ w_r w_s(𝓑_(r,s) − 𝓓_(r,s))| ≤ b^(−c·m + C·D), where m := min(μ, 3L − ℓ₃) = min(L − D − 3, L − 4D)
   is the depth of the window inside n³ from either end.

   If C < 10³c, it implies (CT_K) for b ≥ b₀(K, c, C) [P: with L = ⌈b/5⌉ and D ≤ L/10⁴, m ≥ L − 4D − 3, so
   b^(−cm+CD) ≤ exp(−(c − (4c + C)·10⁻⁴ − o(1))(b/5) ln b), which is ≤ e^(−4Kb)b^(−10)/2 once ln b is large].
   The edge families indicate that **c ≤ 1/3** is forced (§5 (A); [J] from the elementary mechanism there, [C] at
   b = 3, 5, 7): no exponent larger than 1/3 in m can hold, so a proof aiming at a precision of b^(−L/2) type
   (square-root cancellation over the N points) must fail at the window ends unless it treats them separately as in
   item 1. In every computed cell the worst |Δ| is at most b^(−m/3) (§3, last column) [C], so the data allow
   c = 1/3 with C = 0 at D ≤ 2.

## 7. Not checked

- No cell is in the regime of (CT_K) (§4); nothing here supports (CT_K), and nothing refutes it as stated.
- The gradient adversary is a local search: its values are lower bounds for the true maxima over digit products. It
  works with unimodular values; values in the disk were searched only from the best cylinder (one restart per cell)
  and, at b = 3, L = 5, once from random starts (lower). Indicators were searched exhaustively only on one or two
  positions at the window ends.
- D = 2 was reached only at b = 3 with L ≤ 7, where the window's top reaches the leading
  digits of n³ (ℓ₃ = 2L + 8 ≥ 3L − 2 for L ≤ 10): those cells measure the top edge, not the D-dependence of the
  middle. The dependence on D at fixed (b, L) with both edges deep was not measured.
- b = 11 and b = 5, L = 7 were not run (cost; §8); b = 9 only at L = 4, where μ = 0.
- The general claim that the edge families have |Δ| ≥ c·b^(−m/3) for every b is a judgement from b = 3, 5, 7 and
  the elementary mechanism of §5 (A); it is not proved.
- The generic (random-start) search was not run at b = 3, L = 11 (only the mean-field start; PROTOCOL change of
  19:16 UTC); its floor there is the extrapolation of §4.
- The referee's non-product example itself (not its product shadow) was not re-run; Q11 has code for it (`q11/rsign.c`).

## 8. Rules, files, state

**Files in `EX/q12/` (all mine).**
- `PROTOCOL.md` (fixed 18:26 UTC, changes listed with times and reasons).
- `ctx.c`: the program (modes `check`, `refrep`, `fams`, `adv`, `evalf`, `pairs`, `cylscan`, `setscan`; build
  `cc -O2 -o ctx ctx.c -lm`; options by environment: `UNIMOD`, `DFREQ`, `LR`, `NULLKIND`, `SETMAXSZ`, `SETNPOS`).
- `batch.sh` (first batches, tags m4a and ev1), `batch4.sh` (tags m4b, ev4), `batch5.sh` (tags m4c, ev5);
  `batch2.sh`, `batch3.sh` were written but superseded by `batch4.sh` before they ran.
- Outputs: `m4/` and `ev/` (copies of the remote folders: `fams_*`, `adv_*_{real,null,null2,diskcyl}.out`,
  `best_*.txt` (the extremal families, every value written out), `abl_*`, `pairs_*`, `cyl_*`, `set_*`, `*.log`);
  on ivory: `check_ivory.out`, `refrep_ivory.out`, `adv_b3L5D1_null2.out`, `cyl/` (bottom cylinders at b = 3),
  `digitbias.out`, `digitbias2.out` … `digitbias7.out`, `marginals.out`, `carrybias.out`, `agree.out`,
  `carrybias2.out`, `carrybias3.out`, `precision.out`, `adam_variants_b3L5.out`, `structure_summary.txt`, `tables.md`.
- Analysis scripts: `structure.py`, `collect.py` (writes `tables.md`), `fill.py` (puts it into this report),
  `digitbias.py`, `digitbias2.py` … `digitbias7.py`, `marginals.py`, `carrybias.py`, `carrybias2.py`, `carrybias3.py`, `agree.py`; `mf_b3L8D1.txt` with `abl_mf_b3L8D1.out` (the
  mean-field family at b = 3, L = 8 and its ablation), `pairs_ivory_b3.out`.
- To rerun a cell: `UNIMOD=1 DFREQ=10 LR=0.08 ./ctx b L D adv 1 NR IT 0 out.txt mf` (real) and the same with
  `NULLKIND=2` and `1` in place of `0` (null 2); `./ctx b L D cylscan 1 K out.txt` with `NULLKIND=2`.

**Rules.**
- ivory: only editing, compiles of `ctx.c` (one small C file, nice 19), the code checks, the reproduction, the Adam
  variants at b = 3, L = 5, a few small evaluations (cylinders at b = 3, L ≤ 9, pairs at L = 7, 8) and the Python
  analyses, each a few seconds to about a minute, one at a time, under the wrapper of `TOOLS/IVORY-RULES.md`; nothing
  under /tmp or /dev/shm. **Slips:** (1) one 3-second run (`ctx 5 5 1 cylscan`, about 18:50 UTC) was started while load1
  was 4.54, above the 2.5 limit of rule 3, because I read the load in the same command instead of before it;
  (2) one inline Python computation of about 5 seconds (the μ = 9 point of `carrybias.out`, 19:02 UTC) ran without
  the nice/ionice/ulimit/timeout wrapper of rule 2; (3) one command contained `sleep 1` (18:43 UTC), against the ban
  on foreground sleep. No other slip that I know of.
- M4 (`~/claude/ex-q12/`): busy count read in its own call before each start (2, 3, 3, 1); one process of mine at a
  time, nice 19, nohup; batch PIDs 15652 (18:31:12 UTC, stopped 18:56 by its PIDs 15652, 19833, 19834) and 19979
  (18:56:15 UTC); a 20-iteration timing probe (about 20 s, foreground, nice 19, under timeout) before the first batch.
- eventeo (`~/research/ex-q12/`): hold file `~/research/keep-up.ex-q12` created before the first run; one process of
  mine at a time, nice 19, `ulimit -v 1500000`; batch PIDs 32986/32987 (18:31:27 UTC, stopped 18:51 by its PIDs
  32986, 32987, 38167, 38168), 38356 (18:51:35 UTC; its shells 38356, 38357 stopped at 19:16 after b = 7, L = 4,
  its last run left to finish) and 48476 (19:18:23 UTC, b = 7, L = 5); `~/research/f12s-r6/` and its lock not
  touched; the off script not run.
- No subagents, nothing sent, posted or pushed; other agents' files only read (`q10/`, `q10-ref/`, `q11/`).

{{STATE}}
