# PR 216 (`contrib/lumen/markers/`), reading R3: the projection step of estimate (5)

Written 2026-12-28 (clock 03:52 UTC by `date -u` when drafting began). Referee C, alone, no agents. `FIRST.md` written
at 03:49 UTC before any check report was opened.

## Verdict

**The step holds: PROVED, WITH THE GAP FILLED BELOW.** No step fails. The projection of O§3.2–§3.4, with the final
pair refreshed (l = 1), passes the test "2i letters distinct and all in F" with the weights
G_c(k) = ∏_{j<k} p/max(m_c − j, .01p) (zero for k > m_c), uniformly in the set F, at an error
2^(20i)·p^(−i/4000) ≤ p^(−i/10000) for every depth i where the unweighted input holds, once log₂ p ≥ 400000/3.
Under the projection the expected multiplier of the new pair is at most 1. Hence M_s ≤ 100^(2d₀) + 1 and (5).
No repair is needed, so nothing changes in §4 to §7.

**Taken as given (not mine):** the unweighted projection estimate on the range p⁸ ≤ Q ≤ p⁹ (reading R2):
for d₀ ≤ i ≤ s, m₀ = ⌊i/1000⌋, r = i − m₀, and any complex G(x), φ(W) of modulus ≤ 1, with x = y mod p^r (the
2r lower letters) and W the two top-m₀ words,  |E G(x)(φ − Π₁φ)(W(y))| ≤ p^(−i/4000),  (U)
under the uniform root in one unit class mod p (the class of R§3). Also given: O§3.4's test-free class structure
(the refreshed top letter of each word is uniform over the p letters of one bin fixed by that word's lower
letters, the two words independent), which I checked does not depend on the test or the weights (below, step 2).

## The sentence the record may state about (5)

For every sufficiently large prime p (ineffective through the input (U)), p⁸ ≤ Q ≤ p⁹, b = pQ, s = b/10,
d₀ = ⌈p^(2/5)⌉, and every set F of 2s nonzero letters with at most ⌊.21p⌋ letters in each residue class mod Q:
P_F ≤ (100^(2d₀) + 1)·exp(2s(ln .21 − 20/21 + 4.61/⌊.21p⌋)) ≤ (.21e^(−.94))^(2s)·exp(9.22(p^(2/5)+1)), conditional on
(U) (the extension of C4.36 to Q ≤ p⁹ via PR 206 §2.1, checked elsewhere). The exp(o(s)) of (5) is exactly
exp(O(p^(2/5))) and the per-letter exponent may be sharpened from ln .21 − .94 to ln .21 − 20/21 + O(1/p).

## The step, written out

Notation. y uniform mod p^i in the unit class; V_{2,i}, V_{3,i} the two i-letter words (O§2, letters low to high);
k_c = number of the 2i letters in bin c (residue mod Q); m_c = |F ∩ bin c| ≤ ⌊.21p⌋. For a word pair w put
T_F(w) = 1[2i letters pairwise distinct and all in F], Wt(w) = ∏_c G_c(k_c), and M_i = E_y[T_F·Wt]. Note
G_c(k+1)/G_c(k) = p/max(m_c − k, .01p) ≤ 100, so 0 ≤ G_c(k) ≤ 100^k, and Wt ≤ 100^(2i).

**Step 1 (separation across the cut; uniform in F; no factor per empty bin).** Split the 2i letters into the 2r
lower ones (a function of x = y mod p^r, since V_{k,i} mod b^r is fixed by ≡ 0 mod Q^r and ≡ y^k mod p^r) and the
2m₀ upper ones (functions of W).
(a) Membership in F: T_F's "all in F" is ∏ over letters of 1[letter ∈ F] = (lower product)·(upper product).
(b) Distinctness: give every digit value v ∈ [0, b) an independent fair sign ε_v. Let
A = 1[lower letters pairwise distinct, all ε = +], B = 1[upper letters pairwise distinct, all ε = −]. If the 2i letters
are pairwise distinct, E_ε[AB] = 2^(−2i) = 4^(−i) (2i distinct values, each sign prescribed). If a lower letter equals
an upper letter, that value would need both signs: AB = 0. If a block has an internal repeat, A or B is 0. So
4^i·E_ε[AB] = 1[all 2i distinct], i.e. distinctness costs 4^i. Checked exactly (C/toy.py, 400 cases, 0 mismatches).
(c) Weights: for each bin c take Z_c = e^(iθ) with density ρ_c(θ) = 1 + 2Σ_{k=1}^{m_c} G_c(k)512^(−k)cos(kθ) relative to
dθ/2π. Then ρ_c ≥ 1 − 2Σ_{k≥1}(100/512)^k = 1 − 50/103 = 53/103 > 0 (exact), ∫ρ_c = 1, and
E Z_c^k = G_c(k)512^(−k) for 0 ≤ k ≤ m_c, E Z_c^k = 0 = G_c(k)512^(−k) for k > m_c (ρ_c has degree m_c): the cutoff is
encoded. For a bin with m_c = 0, ρ_c ≡ 1 and E Z_c^k = 1[k = 0] = G_c(k): no factor. With independent Z_c,
E_Z ∏_c Z_c^(k_c^low + k_c^up) = ∏_c 512^(−k_c) G_c(k_c) = 512^(−2i)·Wt, because Σ_c k_c = 2i whatever the bins.
The cost is 512^(2i), independent of Q and of F. Base 512 works because 2x/(1 − x) < 1 needs x = 100/B < 1/3,
B > 300; O used 16 against F_c ≤ 3^k (6/13 < 1).
Together: T_F·Wt = 4^i·512^(2i)·E_{ε,Z}[G_{ε,Z}(x)·φ_{ε,Z}(W)] with
G = 1[lower in F]·A·∏_{lower letters} Z_{bin}, φ = 1[upper in F]·B·∏_{upper letters} Z_{bin}, both of modulus ≤ 1.
The identity is algebraic in the letter lists, so it holds for refreshed words too.

**Step 2 (projection, error).** Apply (U) for each fixed (ε, Z) and integrate (all bounded; Fubini):
|M_i − E_y Π₁[T_F·Wt]| ≤ 4^i·512^(2i)·p^(−i/4000) = 2^(20i)p^(−i/4000), where Π₁[·] averages the integrand over
the top letter of each word in its class (Π₁ acts on W only, so it commutes with E_{ε,Z}, and reassembling by
Step 1 gives back T_F·Wt on the refreshed pair). 2^(20i)p^(−i/4000) ≤ p^(−i/10000) ⟺ 2^20 ≤ p^(3/20000) ⟺
log₂ p ≥ 400000/3, uniformly in i: the depth enters only through (U)'s own range i ≥ d₀ (and l = 1 ≤ m₀ − i/2000
holds for i ≥ 4000, far below d₀; P§2.1's threshold for A = 9 is d₀ ≥ 1000·10·1131 = 11,310,000). The projection
part is O§3.4 verbatim and uses nothing of the test: with j = i − 1, the top letter of word k has residue
C mod Q fixed by v + b^j C ≡ 0 mod Q^(j+1) (v the lower word), so it is uniform over the p letters of one bin
c_k determined by the depth-j root, the two words independent; the lower letters are V_{k,j} (consistency on
reduction, O§2). Hence E_y Π₁[T_F·Wt] = E_{y mod p^j}[ T_F·Wt (depth j) · E_draw μ ], with μ the ratio below.

**Step 3 (multiplier ≤ 1, for both letters).** At a depth-j pair with T_F = 1, let
r₁ = m_{c₁} − k_{c₁} = number of F-letters of bin c₁ not yet used (exact: the used letters of that bin are distinct
F-letters). The square letter L₁ is uniform over p letters; it passes iff L₁ is one of those r₁; then Wt is
multiplied by p/max(r₁, .01p). So E over L₁ of (pass)·(ratio) = (r₁/p)·p/max(r₁, .01p) = r₁/max(r₁, .01p) ≤ 1
(and = 0 if r₁ = 0, consistent with G_c(k) = 0 above m_c). Given L₁ passed, let r₂ be the number of unused F-letters
of bin c₂ after L₁ is used (r₂ = r₁ − 1 if c₂ = c₁). The cube letter L₂ is uniform over its p letters independently of
L₁ (independent words; c₂ is fixed by the cube's lower word, not by L₁), passes iff it is one of those r₂ (this
also enforces L₂ ≠ L₁), and multiplies by p/max(r₂, .01p): conditional expectation r₂/max(r₂, .01p) ≤ 1.
So E_draw μ ≤ 1 pointwise, and since the depth-j measure is positive, M_i ≤ M_{i−1} + p^(−i/10000) for
d₀ < i ≤ s. Exact enumeration with the threshold raised to p/4 (so that 0 < r < threshold occurs at p = 5, 7, 31;
39 of 75 cases): max E μ = 1, never above (C/toy.py). The multiplier is < 1 when r < .01p: only an upper bound on
M_i results, which is all (5) needs.

**Step 4 (start and sum).** Wt ≤ 100^(2d₀) and T_F ≤ 1 give M_{d₀} ≤ 100^(2d₀) (no distinctness argument is used,
unlike O§2). Then M_s ≤ 100^(2d₀) + Σ_{i>d₀} p^(−i/10000) ≤ 100^(2d₀) + p^(−(d₀+1)/10000)/(1 − p^(−1/10000))
≤ 100^(2d₀) + 1 (p^(1/10000) ≥ 2^(40/3); the factor is ≤ 1.0001). With s ≥ p⁹/10, 2d₀ ln 100 = O(p^(2/5)) = o(s).

**Step 5 (from M_s to P_F; checked where it meets referee A).** At depth s, T_F = 1 means the 2s distinct letters
lie in F with |F| = 2s, so the set is F and k_c = m_c for all c: Wt = ∏_c G_c(m_c) > 0 is deterministic, and
P_F = E[T_F at s] = M_s/∏_c G_c(m_c). 1/G_c(m_c) = ∏_{t=1}^{m_c} max(t/p, .01). With g(u) = ln max(u, .01), g
increasing and ≤ 0 on [0, 1]: g(t/p) ≤ p∫_{t/p}^{(t+1)/p} g, so for M = ⌊.21p⌋,
Σ_{t=1}^{M} g(t/p) ≤ p∫_{1/p}^{.21} g ≤ p∫_0^{.21} g + |ln .01|, and p∫_0^{.21}g = .21p(ln .21 − 20/21) (exact:
∫_0^{.21} g = .21 ln .21 − .20). Dividing by M ≤ .21p (the integral is negative): average ≤ ln .21 − 20/21 + 4.6052/M.
The averages of an increasing sequence are nondecreasing in the length, so the same bound holds for every bin with
1 ≤ m_c ≤ M; summing over bins with Σ m_c = 2s gives ∏ ≤ exp(2s(ln .21 − 20/21 + 4.6052/M)). Values:
ln .21 − 20/21 = −2.51303 < ln .21 − .94 = −2.50065, margin exactly 20/21 − .94 = 0.012381, so the bound ≤ ln .21 − .94
holds once M ≥ 372 (p ≥ 1772). Referee A's figures (0.515, log₂ p ≥ 400000/3, −2.51303, −2.50065, monotone averages)
agree with mine. Hence P_F ≤ (100^(2d₀) + 1)(.21e^(−.94))^(2s), which is (5).

## Uniformity in F, point by point (the assignment's list)

| Point | Holds? | What it uses |
|---|---|---|
| membership in F split at the cut | yes | per-letter product; F arbitrary |
| fair signs for distinctness, 4^i | yes | 2i distinct values; nothing of F |
| moments with 512, density > 0 | yes | G_c(k) ≤ 100^k for every F; 53/103 > 0 |
| no factor per empty bin | yes | ρ_c ≡ 1 for m_c = 0; Σ_c k_c = 2i |
| combined error p^(−i/10000) | yes, all i ≥ d₀ | 2^20 ≤ p^(3/20000), i.e. log₂ p ≥ 400000/3 |
| multiplier r/max(r, .01p) ≤ 1, both letters | yes | r = unused F-letters of the bin, updated after L₁ |
| start 100^(2d₀) | yes | Wt ≤ 100^(2i) pointwise |

## Gaps, slips

1. **Gap (filled above): Steps 1–3 were asserted in the text; written out here.** Nothing in them depends on F
   beyond m_c ≥ 0, nor on the number of bins.
2. **Slip (presentation): "the two tests of membership in F split across the cut"** omits that the depth-j factor
   after projection is again T_F·Wt at depth j = i − 1 (consistency of the words on reduction); needed for
   M_i ≤ M_{i−1} + error, true by O§2.
3. **Remark: the sharper exponent.** (5) holds with ln .21 − 20/21 + O(1/p) per letter; the o(s) is O(p^(2/5)).
   This is not needed downstream.

## What (5) feeds (no change needed)

(5) enters §4's (7) (constant-frequency term P_F(1.25w)^(s−J)) and through (7) §5's base
((.77/.21)²e^(1.88)/1.25)^s. §6 and §7 do not use (5) (§6's atom bound is its own argument). The step holding,
these constants stand as written.

## What I computed, what I took as given

- `C/consts.py` → `C/consts.out` (ivory, niced, under `timeout 20`, a second each): 50/103, 53/103, 2^20 = 4·512²,
  log₂ p ≥ 400000/3, tail factor ≤ 1.0001, ln .21 − 20/21 to 50 digits, margin 0.0123809…, M ≥ 372, discrete averages
  at p = 2003, 10007, 100003 (−2.5108, −2.5125, −2.5130, all ≤ −2.50065), monotone averages at p = 2003, P§2.1 at A = 9
  (k₀, t₀, n, h = 10, 111, 1129, 1130; block ⌊i/1000⌋; error exponent 1/4000).
- `C/toy.py` → `C/toy.out`: the sign-and-moment separation identity with G-weights, exact fractions, b = 21
  (400 cases, 0 mismatches); the pair multiplier by enumeration over all p² refreshed pairs (max 1); grid minimum of
  ρ_c (≈ 0.996 ≥ 53/103).
- Taken as given: (U), i.e. the unweighted projection error p^(−i/4000) with block ⌊i/1000⌋ on p⁸ ≤ Q ≤ p⁹ (reading R2),
  and O§3.4's class lemma (checked for PR 204 by both referees; I re-derived the class equation, not `Lifts.lean`).
- Not used: no contributed script read or run; no M4 computation.

## Rule notes

- `C/` existed (empty) when I arrived. One run of `toy.py` hit `timeout 20` (rc 124, killed by the timeout, nothing
  left running); I reduced the sizes and reran. Python edits of my own scripts ran under nice/ionice/timeout.
- Nothing of mine is left running on ivory (checked with `ps` at the end); nothing written outside `pr216/C/` and
  this report.
