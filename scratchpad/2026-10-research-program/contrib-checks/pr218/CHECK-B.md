# Pull request 218 (`contrib/lumen/prefix-sampler/`), referee B: rebuilt from the definitions, tested with own programs

Written 2026-12-28 (started 11:46 UTC; `FIRST.md` 11:51 UTC; report begun 12:03 UTC; all by `date -u`). Files in
`contrib-checks/pr218/B/`: `FIRST.md` (before any proof section was read), `trial_b.py`, `dl_b.py`, outputs
`control.out`, `control2.out`, `mutants.out`, `residues60.out`, `second.out`, `dl.out`, `marker1`. All runs on the
second machine, copied here. Referee A's files not read. Lean not compiled by me. `check.py`, `reproduce.sh` read for
their stated purpose only, not run, no code copied.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW**, as a written argument conditional on the transfer estimate (5) of C4.37
(`paired-heads/TRANSFER.md` §3) and on the uniform start of C4.38 §2 with C4.38's band change (§3 item 1). No error, no
counterexample, no hypothesis that nothing satisfies, no difference between the Lean statements and the notes' use of
them. Thresholds not effective; the background's construction is polynomial with exponent in the hundreds.

**First (as the assignment asks): none** of error, gap that fails, counterexample. The gaps below are filled.

## (b) The cited inputs at these bases (attacked first)

What each input proves, from its own text and its check reports:
- **TRANSFER (5)** (C4.37): for ANY integer base b beyond a threshold, any real N > 0, any offset ξ ∈ [0, 1), the
  points t = (j + ξ)/N in I = [1/2, 3/4); at depth T ≤ i ≤ d with d ≤ b/10, c < 1/4, 100γ < min(c, 1 − 4c),
  N ≥ b^((1−c+6γ)d): |E G(t)·(φ − Πφ)(z(t))| ≪ b^(−γi/2) for EVERY complex G bounded by one on the first r = i − ⌊ci⌋
  digit pairs and EVERY φ bounded by one on the next m = ⌊ci⌋ pairs. No alphabet, no prime structure of b, no modulus
  enters (5); the alphabet enters only in TRANSFER §4 through p_i ≥ 4^(−i). Both referees of pull request 206
  re-derived §1 to §4 (A every exponent; B the exponents, explicitly NOT the absolute factors, its line 219). C4.37's
  restriction b = p·2^α·5^γ comes from its suffix side (C4.36) and its start, not from TRANSFER.
- **C4.38 §3** (checked by both referees of pull request 208, each place where TRANSFER uses band or alphabet): band
  [1/2, 199/200) (|P′| ≤ (1.99, 2.971) < 4; vertex distance ≥ 1/200), alphabet z ≥ 7s via p_i ≥ 4^(−i); full depth
  d = s = b/10 is inside TRANSFER's range; the stability clause (s ≥ 2d) is NOT available at d = s and not used.
- **C4.38 §2**: continuous t on [1/2, 199/200), every fixed T, any alphabet omitting at most 3b/10 letters: a positive
  lower bound c_T for "first T digit pairs distinct in the alphabet"; independent of family G; grid passage O(b^T/N).
- C4.38's recorded range 3 ≤ P ≤ b^(1/8−ε) comes ONLY from N ≥ b^((1−c+6γ)s). P = 3 is inside it.

**Hypotheses at the PR's parameters, recomputed:** c = .24, γ = .0001: 100γ = .01 < min(.24, .04); T = 10^6;
1 − c + 6γ = .7606. N = B/((b−1)P^(2s)) gives log_b N = s(1 − 2·log_b P) − log_b(b − 1), so N ≥ b^(.7606·s) as soon as
log_b P ≤ .1196 and s large: true eventually under log P = o(log b), in particular at P = 3. The grid is the
homogeneous one (ξ from the residue; gcd(P^(2s), b − 1) = 1 since P | b). z ≥ .7b: |z/b − 3/4| ≤ θ by (11). So every
hypothesis of the cited statements holds; "N ≥ b^((1−c+6γ)s) eventually" is exactly what TRANSFER needs at d = s.
**New uses, not covered by any earlier check, re-derived here:** (i) slot-dependent alphabets (marker slots of size
a ≤ b/100): the sign identity is unchanged (2i letters, a shared letter cannot carry both signs, factor exactly 4^i),
and the refreshed multiplier is exact, (a − a_(i−1))(z − n_(i−1))/b² or (z − n_(i−1))(z − n_(i−1) − 1)/b², because the
marker and background counts of a clean string are fixed by the schedule and A ∩ Z = ∅. (ii) The normalisation with
p_i far below 4^(−i): p_i ≥ 4^(−i)·a!/b^a ≥ 4^(−i)e^(−b) ≥ (4e^30)^(−i) for i ≥ s/3 (b ≤ 30i), so the normalised step
error is ≤ (16e^30·b^(−γ/2))^i, summable once ln b > 2(30 + ln 16)/γ ≈ 6.6·10^5, and below c_T/2 for larger b (c_T is
about 0.005^T). (iii) Events on the first two pairs, on earlier slots (F avoided) and on one slot (V): all are tests of
the form G·φ of (5), with the same uniform error. **(b) holds.**

## (a) The statement against Proposition E (`W3/C4-QS.md` §1, §3)

At 10 | b: L = 2s, e = 0, U = B. With M_y = Q^s, (P^(2s), Q^s) satisfies the family conditions (P-primes α = 2sa,
γ = 0: 0 ≥ 0, 4sa ≥ sa, 2sa ≥ 2sa; Q-primes α = 0, γ = sa: 0 ≥ 0, sa ≥ sa, 2sa ≥ 2sa): a separated family, at fixed P
and for log P = o(log b). (P1): x/B ∈ [1/2, 199/200) gives U/b ≤ x < U and [xB, xB + B) inside the full-length band
(n/b^(2s) ∈ [1/2, 1), n² has 4s digits, n³ has 6s, 10s = b); P^(2s) | x, x ≡ r. (P2), (P3) with Z_D = Z, markers
a_j any d letters outside Z, A_u ⊆ the markers. Success ≥ 2^(−o(b)) for every u with ALL public data fixed (Z
deterministic, markers and residue arbitrary): this is PRE exactly as Proposition E asks, not an average over public
data. Cost: worst case poly(b) per trial; the data (Z) in poly(b). b = Θ(d). The trial tests H (stronger); the final
check tests (1) on the pinned D, which is what (P2), (P3) need. **Explicit bases:** b = 90⌈100d′/90⌉ + 30 ≡ 30
(mod 90): 10 | b, 3 | b, Q = b/3 ≡ 10 (mod 30) so 3 ∤ Q; b ≢ 1 (mod 5), b ≡ 2m + 2 (mod 4) never 3; ⌊b/100⌋ ≥ d′
and b ≤ 100d′ + 120. **Limits:** only for b beyond a non-effective threshold (Proposition E says every d ≥ 2; Theorem
I needs only large d, so harmless); Z_S, SUF, M_y-side data are not given; with |Z| = (3/4 + o(1))b fixed here,
any SUF must place the 2s = b/5 letters of E(y) into Z_S ∪ A_v with |Z_S| ≤ b − |Z| − d ≈ 0.24b.

## Section by section (re-derived = R; read only = L)

- **§2 the trial (c)** R. A cell (first i pairs of both powers) is {u : ⌊b^i u²⌋, ⌊b^i u³⌋ fixed} ∩ grid, an
  intersection of two intervals of a monotone map: an index interval; tested (0 non-interval cells at every level in
  all runs). Each draw: ≤ b^4 child intervals by bisection on exact integers; exact uniform draw by size-weighted
  choice. Bounded bits: ⌈log₂ m⌉ bits, reject ≥ m, b attempts: each point ≥ (1 − 2^(−b))/m, ≤ s/2 + 1 draws, factor
  1 − o(1). Schedule: h ≈ b^(3/4) < s/3 once b^(1/4) > 30; R > 2s/3 + 2 once log_b N > .67s + 6; ⌊s/6⌋ ≥ ⌊b/100⌋
  even levels in [s/3, 2s/3] for b ≥ 150; s − R = 2s·log_b P + log_b(b − 1) + O(1).
- **§3 (d)** R. (3) as in (b). (4): C_s/p_s = C_T/p_T + o(1), C_T/p_T ∈ [c_T/2, 4^T]. **The restricted recurrence (5)**
  R, with one gap filled: the restriction must be "every background slot of levels 1 to i avoids F" (the text: "the
  background through i also avoid F"); then for h < j ≤ i the number of clean extensions is EXACTLY
  (z − t − n_(j−1))(z − t − n_(j−1) − 1) (or with a marker square slot (a − a_(j−1))(z − t − n_(j−1))), because no letter
  of F was used below j; for j > i the ordinary exact multiplier; at h the restricted mass is ≤ C_h. Had the restriction
  started at h + 1 only, the multipliers would depend on how many letters of F were used below h and would not be
  constants. Telescoping: C^F_s ≤ (p_s/p_h)·C_h·(z_h − t)_k/(z_h)_k + p_s·Σ_(j>h)|e_j|/p_j with k = n_i − n_h, and
  (z_h − t)_k/(z_h)_k = (z_i)_t/(z_h)_t ≤ (z_i/z_h)^t (from (z_h)_(t+k) = (z_h)_t(z_h − t)_k = (z_h)_k(z_i)_t). Divided
  by C_s ≍ p_s with C_h/p_h = C_s/p_s + O(b^(−γh/4)): (5) holds uniformly in F ⊆ Z, |F| ≤ 3⌈b^(1/8)⌉ (and is 0 = 0 for
  F ⊄ Z). (6) R: the restricted slot's multiplier is not exact but is at most |V|/(z − n − 1) ≤ |V|/(z − 2s) times the
  ordinary one, and all terms are nonnegative, so an upper bound suffices.
- **§4 (e)** R. (7): coefficient sum ≤ |J|/b² + 2/b (whole r-blocks plus two ends). (9) R and tested: square slot one
  r; first cube slot O(1) r (the range of αv + β covers ≤ 3 periods of b², each digit value an interval of v-length
  ≤ 2b); second cube slot: two hits at r, r′ give ‖(r − r′)α‖ ≤ 3/b, so with (8) gaps > ⌊√b⌋ and ≤ √b + 1 hits, d_l ≤
  (√b + O(1))/b. (10): bounded differences d_l, Σd_l² ≤ 3·max d_l ≪ b^(−1/2); the 200th moment ≪ b^(−50) (constant
  depending on 200 only). Test count b^(12)·b^4·b^6·b = O(b^23); expected estimator O(b^(23+12.5−50)) = o(1). The
  estimator Φ = Σ((Y − EY)/θ)^200 over tests and the size test, with EY the unconditional mean: E[Φ | bits fixed] is a
  multilinear polynomial evaluated exactly (x² = x, factor 3/4 per unfixed bit); fixing each bit to the smaller
  conditional value keeps E[Φ | …] < 1; at the end every term < 1, i.e. (11) for all tests at once. This is the method
  of conditional expectations on the exact conditional mean, so no pessimism is needed. Cost: Y has ≤ b³ cubic terms,
  Y^200 has ≤ Σ_(k≤600) C(b, k) multilinear monomials: polynomial of degree about 600 per test, times b^23 tests;
  polynomial, with an exponent in the hundreds (the notes say "very high degree"). Uses neither A nor a prefix.
- **§5 (f)** R. L(S_i)^k expands with nonnegative coefficients of total ≤ 1 into indicators of F ⊆ S_i, |F| ≤ 3k;
  (5) compares each with the thinning T_i (keep probability z_i/z_h), additive error O(b^(−γh/5)) once (`raw` with an
  extra atom of that mass). μ = (z_i/z_h)^3·L(Z) ≤ (z_i/b)^3|J|/b² + O(θ) (z_h/b = 3/4 + O(θ + h/b)). Markov at
  μ + 2θ: ((μ+θ)/(μ+2θ))^k ≤ e^(−kθ/2) = e^(−b^(1/16)/2); 2e^(−c₀θ²√b)(2θ)^(−k) = exp(−c₀b^(3/8) + O(b^(1/8)log b));
  b^(−γh/5)(2θ)^(−k) = exp(−(γ/5)b^(3/4)ln b + O(b^(1/8) log b)). Union over O(b^24) (tests × levels). Per vector,
  uniform error; no union over vectors (the only public object, Z, is fixed by (11)).
- **§6 (g)** R. Slope: per q the bad set of u has measure ≍ 1/b in O(q) intervals; Σ_(q≤√b) gives O(b^(−1/2)) (tested:
  share of bad u = 0.62, 0.38, 0.19 at b = 401, 1009, 4001, i.e. 12.2·b^(−1/2): the order is right and the constant
  large); widened to two-pair cells, O(1/b) more; conditional probability o(1) via the first-two-pair consequence of
  (4) (needs O(b^(−1/2))·4^T/c_T → 0, eventually). Cell size: Δ < δ forces a boundary within δb^(−i) of u (|C| ≤
  |C²| as u ≥ 1/2), then the next digit of that power is within 3δb + 2 of an end; level i + 1 is odd, both slots
  background, (6) gives O(δ); Markov gives ≤ b√δ thin steps except O(√δ). Band ends: inside the two-pair cells of the
  endpoints, o(1). Retention: a change of the first j = ⌊2s/3⌋ square digits over [u, u + 1/B] needs {b^j u²} ≥
  1 − 2b^(j−s), digit j + 1 = b − 1 (s − j ≥ 2), a background slot (j + 1 > 2s/3), O(1/b). Then D ⊑ H
  (`common_left`) gives the rest of (1). Good points ≥ c₂p_s|X|.
- **§7 (h)** R. v = b²(b^i u′² − ⌊b^i u²⌋) ∈ [0, b²) since ⌊b^i u′²⌋ is constant on C; ⌊v⌋ = br + e; ⌊b^(i+2)u′³⌋ mod b²
  = bc + f; d/dv of b^(i+2)u′³ = 3u′/2 ∈ [3/4, 1.4925], second-order error (b²)²·O(b^(−i−2)) = O(b^(2−i)); mesh rounding
  O(b^(−2)) in ordinate, floor changes on a share O(b^(−2)) per e; J moved by O(b^(−4)). Per e: v-length of success
  ≤ b·L, fraction ≤ L/(bΔ)·(1 + O(b^(−i))) + O(b·b^i/(NΔ)) ≤ (1/b)((z_i/b)³ + O(θ/Δ) + O(b^(−4)/Δ)) using b^(i+2) ≤ b^R ≤
  N·b^(−4). Summed over a − a_i markers or z_i background letters; z_i^3/(z_i)_3, z_i^4/(z_i)_4 = 1 + O(1/b), and
  (1 + O(1/b))^(s/2) = O(1). (13) holds with relative error O(θ/δ) per step; the per-digit form is what one remaining
  marker needs. Dropping e from L only enlarges the bound.
- **§8 (i)** R. (15) re-derived (mass constant on a cell; redistribution uniform on the eligible points of the cell) and
  tested exactly (below). Product: (p_R/p_h)·exp(O(sθ/δ))·O(b)^(b√δ) on good points. Success ≥ c₂·p_h·(p_s/p_R)·
  exp(−O(b^(1−1/32) + b^(1−1/64)log b)); p_h ≥ 4^(−h), p_s/p_R ≥ 4^(−(s−R)) (no marker slot outside [h, R]); the marker
  factor a!/b^a cancels. −log ≤ O(b^(3/4) + s·log_b P + b^(1−1/32) + b^(1−1/64)log b) = o(b); at P = 3 it is
  Θ(b/log b) from s − R alone, so 2^(−o(b)) holds but no better than exp(−Θ(b/log b)). At the edge log P = o(log b) the
  bound is o(b) for every such P, but N ≥ b^(.7606s) is the binding condition (log_b P ≤ .1196), already implied.
- **(l) Kill rules of issue 217** (read with `gh issue view`, closed): linear dimension (d = ⌊b/100⌋), one alphabet and
  marker set independent of the vector, polynomial cost per trial, 2^(−o(b)) per vector, the full actual common lists
  (final check on D; analysis on complete clean points, levels R to s paid as background factors), the required
  residue (any), rare histories (thin cells), carries (retention), selection of public data (derandomised Z): **met on
  paper**, within the conditional level above.

## Gaps filled, slips (in order of weight)

1. **(5) needs the restriction on ALL background slots of levels 1 to i** (written above); with it every multiplier is
   exact. The text's wording allows this reading; I record it as the reading that makes the proof work.
2. **Normalisation with markers** (not in any earlier check): threshold ln b > 2(30 + ln 16)/γ ≈ 6.6·10^5 for
   summability, and b large against c_T ≈ 0.005^(10^6); ineffective, as the notes say.
3. **Only an upper bound in (6)**: the multiplier with a restricted slot is not exact; the inequality suffices.
4. **Lean `Chain` vs the text's q_i**: `ratio` counts `parent` = live points of the class; the text divides by ALL
   grid points of the cell. They agree because liveness at step j (clean through h + 2j) is a function of the code
   (first h + 2j pairs). My mutant that keys cells one level coarser breaks (15) on every live point (41 of 41).
5. Slips: "C_T ≫ 1" means C_T/p_T ≫ 1 (p_T is a constant); "O(b^(i+2)/(NΔ))" can be O(b^(i+1)/(NΔ)); the slope set
   is O(b^(−1/2)) with a constant near 12 (measured), not small at any computable b.

## Tests (k) and what they show (`trial_b.py`, `dl_b.py`; my own transcription)

Own transcription of `commonTop`, `forcedDigits`' two common lists D, H (top s digits of (xB)², (xB)³), the band (both
ends of [xB, xB + B − 1] give len(n²) + len(n³) = b), the grid (CRT start, step P^(2s)(b − 1), 2x ≥ B, 200x < 199B).
Exact forward law in fractions, cell by cell; (15) from separately counted cell and pool sizes.
- **Base-60 control** (P = 3, Q = 20, r = 0, Z = digits ≢ 3 mod 4, h = 0, R = 4, the marker at the level-2 square
  slot): grid 737; A = ∅: live at R 41, clean at s 5, passing (1) 5, mass 5/217; A = {59}: 4, 1, 1, 1/8; A = {7}:
  2, 0, 0, 0. **The three lines of the notes reproduced exactly.** (15) 0 mismatches; every cell an interval.
- **All 59 residues × 3 marker sets at b = 60**: 177 runs, grids 736 or 737, (15) 0 mismatches, 0 non-interval cells.
- **Second bases, exact fractions point by point**: b = 90 (P = 5, Q = 18, 565 points) and b = 110 (P = 5, Q = 22,
  54,344 or 54,345 points), residues 0, 1, 17, A = ∅, one or two markers at levels 2, 4, schedules (h, R) = (0, 4),
  (2, 6): 36 runs, (15) 0 mismatches, 0 non-interval cells. Every point clean at s has D shorter than 2s (D ⊊ H is
  real); with markers nothing survives to s at these bases.
- **(9)**: 20 slopes with (8) at b = 401, 1009, 4001: at most 2 indices per letter in the first cube slot, 13, 10, 27
  in the second (√b = 20, 31.8, 63.3).
- **Mutants that must fail, and did:** cube digits from the low end (41/5/5 → 0/0/0); the marker in the cube slot
  ({59}: 1/8 → 0); cells one level coarser (mass 5/217 → 7/62, (15) fails on all live points); the pool counted at
  i + 1 instead of i + 2 ((15) fails on 41/41, 4/4, 2/2); stopping at R (clean "at s" 41, mass 18/217); the residue
  dropped (grid 43,457); slope 10/7 violating (8) (second-slot indices 58, 145, 572 ≈ b/7). **Did not trigger
  (said plainly):** D replaced by H, and D computed at xB + B instead of xB + B − 1: no change at b = 60 (the five
  passing points have no marker that H holds and D loses).
- **What a small base cannot show:** at b ≤ 110, s − R is most of s, d = ⌊b/100⌋ ≤ 1, h = 0 replaces b^(3/4), and
  markers never survive to s; the tests check the finite identity (15), the interval structure, the pinned lists
  and (9); nothing about (4), (5), (12), (13) or the success bound.

## (j) `Proposal.lean` (statements only; Lean not compiled by me)

Scan of rule 5 over the file: no hit. `Chain`: a finite grid, decreasing live sets, codes with code_(i+1) determining
code_i. `law 0 x = 1/|grid|`, `law (i+1) x = Σ_(y ∈ parent i x) law i y / |nextPool i y|` (the forward equation).
`same`: law is constant on a code class. `exact_mass`: law i x = (1/|grid|)·∏_(j<i) |parent j x|/|nextPool j x| (real
division, x/0 = 0): identity (15). `lower`: G ⊆ live i and D ≤ ∏ ratio on G give |G|·D/|grid| ≤ Σ_G law i.
`raw`: with c ≥ 0, monomial-by-monomial comparison over all k-tuples (repeats included) gives the k-th moment
comparison. `common_markers`: leftWord (= H) without repeat and inside Z ∪ A, and A ⊆ key, give common (= D) without
repeat, key ⊆ Z ∪ A, A ⊆ key. **Not carried by any lemma:** that `law` is the probability of the random trial; that
live and code are the clean sets and cells (and that parent = the whole cell, gap 4); retention (a hypothesis); every
estimate (3) to (14); the construction of Z; complexity; the success bound.

## The sentence the record may state

*For every sufficiently large b (threshold not effective) with 10 | b, s = b/10, b = PQ, gcd(P, Q) = 1, P ≥ 3 and
log_b P below a function tending to 0 (P = 3 allowed), on the homogeneous grid of multiples of P^(2s) in any residue
class mod b − 1 with x/B ∈ [1/2, 199/200): a set Z with |Z/b − 3/4| ≤ ⌈b^(1/16)⌉^(−1) is computed deterministically
in time polynomial in b (exponent in the hundreds) such that for every choice of d = ⌊b/100⌋ marker letters outside Z,
every residue and every subset A of the markers, a randomised trial of poly(b) worst-case cost returns FAIL or a
grid point x whose pinned common lists D(x) are repetition-free with A ⊆ D(x) ⊆ Z ∪ A, with success at least
exp(−O(b^(3/4) + s·log_b P + b^(1−1/32) + b^(1−1/64) log b)) = 2^(−o(b)), uniformly (exp(−Θ(b/log b)) at fixed P).*
Hence (P1) to (P3) and PRE of Proposition E, with public data fixed, on family G at b = Θ(d) (P = 3,
b = 90⌈100d′/90⌉ + 30). Level: written, contributed, read by two referees; conditional on C4.37's TRANSFER (5)
(implied constants not checked by one of its referees) and C4.38 §2 with its band change; finite steps in Lean.
**Must not state:** a suffix sampler, Proposition E, Theorem I's conclusion, anything about Orthogonal Vectors or
conjecture 4; an effective threshold or a base at which it holds; a practical construction of Z; that it is
formalised; better than exp(−Θ(b/log b)) at fixed P.

**Target A after this:** PRE (P1 to P3) on paper, conditional, in a separated family (G, e = 0, M_x = P^(2s)), public
data fixed and deterministic. Still missing: SUF with S1 to S3 on the same b, with M_y = Q^s, Z_S disjoint from this
Z (at most about 0.24b letters for the 2s = b/5 letters of E(y) and the window), residues with r₁ + r₂ ∈ R_b; then
Theorem I applies as written (it rests also on Theorem P of [C4-Q]).

## Rule notes (my own)

- One look at the detached run (started 12:00:56 UTC, due 12:25 UTC) at 12:02:32 UTC, before its due time: an `ls`
  of my folder on the second machine in the same call as a clock reading; it had finished. A slip.
- The memory cap by `setrlimit` was refused on the second machine; each script records this and carries a manual
  guard on its peak memory instead (all runs small).
- Two foreground runs in one call (`control` then `residues60`), one after the other, after one busy count.
- Nothing of mine is running on either machine (the recorded PID is gone); nothing written under `/tmp`.
