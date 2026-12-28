# PR 218 (`contrib/lumen/prefix-sampler/`), referee A: line by line, exact arithmetic

Written 2026-12-28 (`A/FIRST.md` 11:50 UTC, before §2–§8 were read; report begun 12:00 UTC; both by `date -u`).
Files: `contrib-checks/pr218/A/` (`FIRST.md`; `arith.py`, my own code; `arith.out`, run on the M4 in the assigned
folder `contrib-check-pr218-a`, foreground, busy count 0 before each of two runs). The other referee's files not read.
**Lean not compiled by me.** `check.py`, `reproduce.sh` not run. Issue 217 read with `gh issue view` (read only).
NOTES.md sha256 3304d3cb…448b2f, Proposal.lean sha256 e529775c…f7f925b.

## Errors, gaps, counterexamples first

**No error, no counterexample, no hypothesis that nothing satisfies at large bases.** One difference of statement
from Proposition E (S1 below: "for all sufficiently large bases" against "for every d ≥ 2"), harmless for Theorem I.
Four gaps of exposition, filled below (G1–G4); three slips (S2–S4). Thresholds ineffective (ln b ≥ 1.34·10⁶ at least).

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW**, as a written argument **conditional on** estimate (5) of
`paired-heads/TRANSFER.md` (C4.37) with the band change of C4.38 §3 and the fixed-depth start of C4.38 §2 (all three
checked by two referees each, PR 206 and PR 208; see (b)), and only for d ≥ d₀ (ineffective).
- §1 statement: matches my `FIRST.md`; (P1)–(P3) for large d, with S1 ((a)).
- §2 grid, trial, schedule: sound ((c)). §3 (3), (4), (5), (6): sound, G1/G2 filled ((d)).
- §4 background and derandomisation: sound ((e)). §5 (12): sound; no union over vectors needed ((f)).
- §6 typical point: sound ((g)). §7 (13): sound ((h)). §8 (15) and the total: sound ((i)).
- `Proposal.lean`: scan clean; statements as described in (j); they carry the finite identities only.

## (a) The statement against `W3/C4-QS.md` §1–§3 [re-derived]

10 | b ⇒ L = ⌊(b+3)/5⌋ = b/5, s = b/10, e = 0, U = B = b^s; family G at e = 0 is Mx = P^(2s), My = Q^s.
Family conditions, primes of P (a = v_p(b)): α = 2as, γ = 0: 0 ≥ 0, 4as ≥ as, 2as ≥ 2as; primes of Q: α = 0, γ = as:
0 ≥ 0, as ≥ as, 2as ≥ 2as. Holds; checked exactly on all 2,294 coprime splits with P ≥ 3, 10 | b ≤ 3000 (0 failures,
`arith.out` §6). So this grid is a separated family at fixed P and at log P = o(log b) alike (P's size does not enter).
(P1): x/B ∈ [1/2, 199/200) gives U/b ≤ x < U; Mx | x and x ≡ r by definition; on the band n = xB + y has n² of 4s
digits, n³ of 6s (n³ ≥ B⁶/8 ≥ b^(6s−1) as b ≥ 8), sum b; x ∈ I (n_lo, n_hi) is the same band and the same definitions
as C4.38, re-derived by PR 208 referee A ((a) there) — read, not redone. (P2), (P3): the trial's final check tests
H(x) (first s digits of each power at the left endpoint) and (1) itself; D(x) = `common` ⊑ H(x) (`common_left` of
C4.39), so D repeat-free and ⊆ Z ∪ A follow from H; A ⊆ D(x) is checked directly. Outputs are verified, so only the
success bound is at issue. Public data: b, P, Q, r, Z, the d markers; vector-dependent: A only. Success
2^(−o(b)) = 2^(−ε(d)d) with b = Θ(d); cost poly(b) per trial; Z in poly(b) (degree ≈ 600, see (e)).
Explicit bases b = 90⌈100d′/90⌉ + 30: 10 | b, Q = b/3 = 10(3k+1), 3 ∤ Q, ⌊b/100⌋ ≥ d′, 100d′+30 ≤ b < 100d′+120,
b ≥ 5d′ − 3 (exact for d′ ≤ 2·10⁵, 0 failures, §5). "Uniformly in the residue": every estimate used is uniform in ξ.
**S1 (statement).** Proposition E asks the bound for every d ≥ 2; the theorem holds for b ≥ b₀ only (below b₀ the
trial returns FAIL, success 0). Theorem I's proof fixes c and takes N, hence d, large, so the eventual form suffices
for Theorem I; the record must say "for d ≥ d₀ (ineffective)". Z_S, the suffix and r₁ + r₂ ∈ R_b are not addressed
(said in §1). With |Z| = (3/4 ± θ)b, Z_S has at most b/4 − d + θb letters.

## (b) The cited inputs at these bases [re-derived where marked]

**What is cited.** TRANSFER (5): for tests G on the first r′ = i − ⌊ci⌋ pairs and φ on the last m = ⌊ci⌋ pairs,
both bounded by one, |E G(φ − Πφ)(z(t))| ≪ b^(−γi/2), on a grid t = (j+ξ)/N. C4.38 §3: band [1/2, 199/200), all
T < i ≤ s. C4.38 §2: continuum start at fixed depth T for any alphabet omitting ≤ 3b/10 letters (both powers).
**Where these were proved and checked.** TRANSFER §1 is stated for an integer base b, real N > 0, arbitrary
ξ ∈ [0, 1), T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d). I read §2.1–§3 again for any use of the arithmetic of b: none — b enters
only through R_* = b^r, D, w, ρ as powers of b; no prime, no coprimality, no factorisation (also PR 208 A item 4:
"stated in i and N only"). PR 206 A and B re-derived it on [1/2, 3/4) with z* ≥ 3b/4 and applied it at
b = p·P₂·Q, ξ ∈ (1/(b−1))ℤ; PR 208 A and B re-derived the band [1/2, 199/200), the alphabet change (z ≥ 7s only for
p_i ≥ 4^(−i)), d = s as the end point of d ≤ b/10, and the start §2, on family G with 3 ≤ P ≤ b^(1/8−ε) (C4.38 §1
names b = 3Q, 10 | Q, 3 ∤ Q, i.e. P = 3 is inside); PR 214 A and B confirmed ξ enters no estimate. The outline-only
part of C4.37 (its NOTES §2.1, C4.36 at large A) is **not** used here, nor C4.38 §5.
**Hypotheses here, one by one.** (i) Base: any; P = 3 and log P = o(log b) give P ≤ b^(1/8−ε) eventually.
(ii) Grid: Mx = P^(2s) is a unit mod b − 1 (P | b), x = Mx((b−1)j + k₀) gives u = (j + k₀/(b−1))/N with
N = B/((b−1)P^(2s)) exactly — the homogeneous case already used in PR 206/208. (iii) Constants c = 6/25,
γ = 1/10⁴, T = 10⁶ (exact, §1): 100γ = 1/100 < min(c, 1 − 4c) = 1/25; shell exponents −393/10⁴, −19183/30000,
−197/7500, each < −20γ; 4c + 9γ = 9609/10⁴ ≤ 1; Nw exponent 1 − 2c + 3γ > 0; m ≥ 100γi − 1 and the low-mode condition
2m/3 − 2 ≥ γi for i ≥ T; γT ≥ 1 so β = b^(r′)/N ≤ b^(−5γi) for every i ≤ s once N ≥ b^((1−c+6γ)s).
(iv) **N ≥ b^((1−c+6γ)s) is exactly what TRANSFER needs with final depth d = s** (s = b/10 is allowed). Here
log_b N = s(1 − 2log_b P) − log_b(b − 1), so the condition is 2log_b P + 1/s·log_b(b−1) ≤ 0.2394: eventually, for
fixed P and for log P = o(log b). At P = 3 on the explicit family the margin is positive from b ≈ 10⁴; all schedule
conditions together first hold at b = 810,210 (§7). (v) Band: [1/2, 199/200), as C4.38. (vi) Alphabets: TRANSFER (5)
has none; the slot-dependent use is new here and re-derived in (d). (vii) The start: levels ≤ T carry only Z
(markers start at s/3 > T) and |Z| ≥ (3/4 − θ)b ≥ .7b once θ ≤ .05 (b ≥ 20¹⁶): C4.38 §2 applies; grid cost O(b^T/N).
(viii) The stability clause of TRANSFER is not used (correctly: D is reached through H and the retention step).
**Conclusion of (b): every hypothesis of the cited statements is met at these bases, P = 3 included.**

## (c) §2, the trial [re-derived]

Cell = grid points whose u² and u³ share their first i digits: an intersection of two u-intervals (both powers
increasing on I), so an interval of indices; the ≤ b⁴ children at i + 2 likewise; membership is decided by integer
comparisons of (xB)², (xB)³ with digit thresholds (H(x) = first s fractional digits of u², u³ exactly, as (xB)² has
4s digits). Uniform rank decode; rejection with ⌈log₂ m⌉ bits and b attempts loses ≤ 2^(−b) per step, (1 − 2^(−b))^s
= 1 − o(1). Schedule: h least even ≥ b^(3/4), R largest even with b^(R+4) ≤ N; even levels in [s/3, 2s/3] number
≥ s/6 − 1 = b/60 − 1 ≥ ⌊b/100⌋ for b ≥ 150; h < s/3, R > 2s/3 + 2 eventually (computed: §7; at b = 100,020 still
h > s/3, at 1,000,020 all hold). s − R = 2s·log_b P + O(1) (computed: s − R − 2s·log_b 3 ∈ [5, 7] at four bases).

## (d) §3 [re-derived]

(3): the sign identity holds with slot-dependent alphabets: with blocks internally distinct, E_σ over fair signs of
[first block +][last block −] is 4^(−i)·[no letter shared], and after refreshing the last pair the 4^i-weighted
average counts exactly the extensions distinct from all earlier letters. Multiplier: given a clean string at i − 1,
extensions at i number (a − a_(i−1))(z − n_(i−1)) at a marker level, (z − n_(i−1))(z − n_(i−1) − 1) otherwise, i.e.
b²·p_i/p_(i−1) from (2) (A ∩ Z = ∅). Exact.
p_i ≥ exp(−Ci): background factors ≥ (z − 2s)/b ≥ .55 − θ > 1/2 once θ < .05; markers only at levels ≥ s/3, and
(a)_(a_i)/b^(a_i) ≥ a!/b^a ≥ e^(−b) (b^a/a! ≤ e^b) with b ≤ 30i; so C = 30 + ln 4. Normalised error
4^i·b^(−γi/2)/p_i ≤ (16e³⁰·b^(−γ/2))^i; "summed above j at most b^(−γj/4)" needs 16e³⁰b^(−γ/4) ≤ 1/2, i.e.
ln b ≥ 1,338,629 (§4). Fine eventually; ineffective, as §1 says.
**G1 (wording of (4)).** "Since C_T ≫ 1" must read C_T/p_T ≥ c(T) > 0 (C4.38 §2 plus grid cost O(b^T/N), p_T a
constant at fixed T); then C_s/p_s = C_T/p_T + O(b^(−γT/4)), and C_T/p_T ≤ 1/p_T. So C_s ≍ p_s uniformly in A, M, r.
First-two-pair events: impose E in G from level T; C^E_s/p_s ≤ Pr_grid(E)/p_T + O(b^(−γT/4)) = o(1) when
Pr_grid(E) = o(1). Sound.
**(5), the restricted recurrence (asked for). G2, the telescoping written out.** Restricted event: background
slots through i avoid F (|F| = t). It is a slot-dependent alphabet (Z∖F at background slots ≤ i), so (3) applies with
multipliers λ_j: ordinary for j > i (the restriction sits in G or φ, never in the refreshed pair), and
(z − t − n_(j−1)) in place of (z − n_(j−1)) for background factors at h < j ≤ i (all used letters lie outside F).
With y_j = C^F_j/p_j, ρ_j = λ_j/(p_j/p_(j−1)) ≤ 1: y_j = ρ_j·y_(j−1) + e_j, |e_j| ≤ err_j/p_j, so
y_s ≤ (∏_(h<j≤s) ρ_j)·y_h + Σ_(j>h)|e_j| (ρ ≤ 1 prevents amplification; this is what "at most the original ones"
means). y_h ≤ C_h/p_h (dropping the restriction below h is an upper bound) = C_s/p_s + O(b^(−γh/4)).
∏ρ = (z_h − t)_(n_i−n_h)/(z_h)_(n_i−n_h) = (z_i)_t/(z_h)_t ≤ (z_i/z_h)^t (identity re-derived from factorials).
Dividing by C_s/p_s ≍ 1 gives (5) with error O(b^(−γh/4)) ⊆ O(b^(−γh/5)), uniform in F and t ≤ z_i (the bound
t ≤ 3⌈b^(1/8)⌉ is not needed). Sound.
(6): refresh the level of the restricted slot; ratio ≤ |V|(z − n)/((z − n)(z − n − 1)) ≤ |V|/(z − 2s); ordinary
recurrence above; C_(j−1)/p_(j−1) = C_s/p_s + O(b^(−γh/4)). Sound (it is a P_* probability, not a conditional one).

## (e) §4, one background for all vectors [re-derived]

Tests: J endpoints (b⁶ each), α ∈ [1/2, 2] (≈1.5b⁴), β (b⁶), e (b): O(b²³) (§2). (7) is a nonnegative combination of
triple indicators of mass ≤ |J|/b² + 2/b. (9): first square slot once; first cube slot O(1) indices r (steps α ≥ 1/2,
≤ 2 periods); second cube slot: equal f at r ≠ r′ gives |αb(r − r′) − bℤ| < 3, i.e. ‖(r − r′)α‖ < 3/b, excluded for
|r − r′| ≤ ⌊√b⌋ by (8) (6/b); so ≤ √b + 1 indices, d_l ≪ b^(−1/2); Σd_l ≤ 3. (10): bounded differences,
Σd_l² ≤ 3·max d_l ≪ b^(−1/2); tail 2exp(−c₀t²√b); 200th moment ≪ (√b)^(−100) = b^(−50). Expected estimator
O(b^(23 + 200/16 − 50)) = O(b^(−29/2)) (exact exponent, §2). **Derandomisation:** Φ = Σ_tests E[((Y − μ_Y)/θ)^200 |
bits fixed] with μ_Y the unconditional mean is a conditional expectation of one random variable, hence a martingale
in the bit order; choosing the smaller branch keeps Φ ≤ Φ₀ < 1; at the end each |Y − μ_Y| < θ. Exact computation:
each Y has ≤ 3b + 1 monomials of degree ≤ 3 (≤ 3 values of (c, f) per r), (Y − μ)^200 expands into O(b^200) products,
each evaluated as the fixed values times (3/4)^(#distinct unfixed bits); coefficients are rationals cut at the
crossings of αv + β (mesh b^(−4)), θ = 1/⌈b^(1/16)⌉ rational. Polynomial, degree ≈ 2·10² + 23 + 1 in b (honestly
"very high"). (11) follows for all tests at once. "Nothing uses A or a prefix": confirmed; markers chosen after Z
enter no test (tests see only S ⊆ Z). Sound.

## (f) §5, (12) after deletions [re-derived]

E_* L(S_i)^k = Σ (coeff products, total ≤ 1)·P_*(F ⊆ S_i), |F| ≤ 3k, zero unless F ⊆ Z; by (5) ≤ E L(T_i)^k +
O(b^(−γh/5)) (this is `raw` with an extra comparison point of weight O(b^(−γh/5)) where every G = 1). Mean of
L(T_i) = (z_i/z_h)³L(Z) ≤ (z_i/b)³|J|/b² + O(θ) (z_h/b = 3/4 + O(θ + b^(−1/4))). Markov at μ + 2θ:
((μ+θ)/(μ+2θ))^k ≤ e^(−kθ/2) = e^(−Θ(b^(1/16))); the error terms times (2θ)^(−k) = e^(O(b^(1/8) log b)) against
e^(−c₀b^(3/8)) and e^(−γb^(3/4) log b/5) (exponents 1/8 < 3/8, 1/8 < 3/4, §3). Union over O(b²⁴) (test, level):
o(1). The statement is per vector under its own P_*, with Z fixed beforehand by (11), so no union over vectors or
marker sets is needed. Sound.

## (g) §6, a typical completed point [re-derived]

Slope: {u ∈ I: ‖3qu/2‖ < 10/b} has measure O(1/b) per q; summed over q ≤ √b, exact rationals give 0.3015 at
b = 10³ and 0.0985 at 10⁴ (×√b ≈ 9.5, 9.9: O(b^(−1/2)), §8); enlargement and grid cost o(1); P_* by G1. Rounded
slope keeps ‖qα‖ ≥ 6/b (rounding moves qα by ≤ b^(−3.5)). Cell size: if no boundary of either power lies within
δb^(−i) of u (u-distance) then |C| ≥ 2δb^(−i), Δ ≥ δ; a boundary within that distance puts digit i + 1 of that power
in the outer 3δb + 2 letters (derivatives ≤ 2, 3); level i + 1 is odd, background in both powers; (6) gives O(δ) per
step, expected O(sδ) thin steps, Markov at b√δ: O(√δ). Band-end cells: two-pair enlargement, G1. Retention: width of
u² over [u, u + 1/B] is < 2/B, so a change of the first j = ⌊2s/3⌋ square digits forces digit j + 1 = b − 1
(2b^(j+1−s) < 1, §9); level j + 1 > 2s/3 is not a marker slot; (6): O(1/b). Then every marker (levels ≤ j) is in the
common square list, and D ⊑ H gives the rest. "Good" has P_* ≥ 1 − o(1), so ≥ c₂p_s|X| good points. Sound.

## (h) §7, (13) [re-derived]

v = br + e + t; cube coordinate b^(i+2)u′³ = b^(i+2)w^(3/2), w = u′²: slope 3u/2 ∈ [3/4, 1.4925] ⊂ [1/2, 2], Taylor
error O(b^(i+2)·b^(−2i)) = O(b^(2−i)); rounding to mesh b^(−4) moves ordinates by O(b^(−2)); floors change on a set of
normalised measure O(b^(−2)); endpoints O(b^(−4)). L(S_i) ≤ (z_i/b)³Δ + O(θ) by (12) with |J| = b²Δ. Fraction of C
with this e: b·L/(b²Δ) (1 + O(b^(−i))) + O(b)/(N|C|) = (1/b)((z_i/b)³ + O(θ/Δ)) + O(b^(i+1)/(NΔ)); with
i + 2 ≤ R, b^(R+4) ≤ N this is O(b^(−5)/Δ) (S2: the text's O(b^(i+2)/(NΔ)) inside the parentheses is the same up to
the factor b, harmless). Marker step: sum over a − a_i letters; else over z_i; (z_i/b)³ ≥ .166 makes O(θ/δ) relative;
z_i³ → (z_i)₃ costs (1 + O(1/b)) per step, e^(O(s/b)) = O(1) in all. Equals p_(i+2)/p_i. Sound, including one marker.

## (i) §8, (15) and the total [re-derived]

Mass is constant on each level cell (all points of a level-i cell are clean through i, so the parent pool is the
whole cell, the denominator of q_i); a step multiplies by #cell/#eligible = 1/q_i. Hence (15). Good points: (13) on
≥ s/2 − b√δ steps, factor e^(O(bθ/δ)); thin steps q ≤ 1 ≤ (p_(i+2)/p_i)·16b (one marker per step at most, its factor
≥ 1/b, three background factors ≥ 1/2): e^(O(b√δ log b)). Success ≥ c₂p_s·p_h/p_R·e^(−O(…)); markers lie in (h, R]
so a!/b^a cancels; p_h, p_s/p_R ≥ .55^(2h), .55^(2(s−R)). −log ≤ O(h + s − R + bθ/δ + b√δ log b + 1) with exponents
of b: 3/4, (1 − ε_b) for s − R = (b/5)log_b P (o(b) for fixed P: Θ(b/log b); for log P = ε_b log b: Θ(ε_b·b)),
31/32, 63/64. o(b) in both regimes. Sound. (At fixed P the loss is 2^(−Θ(b/log b)), not 2^(−O(b^(1−η))).)

## (j) `Proposal.lean` (read in full; Lean not compiled by me)

Scan of rule 5 (whole-word grep for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro,
syntax, native_decide, sorry, admit, axiom, opaque; and attributes): **no hit**. Imports `Selected` (C4.39).
- `Chain`: finite `grid`, nested `live i`, codes `code i` with code(i+1) equal ⇒ code i equal. `law 0 = 1/|grid|`,
  `law (i+1) x = Σ_{y ∈ parent i x} law i y / |nextPool i y|` (parent = live i ∩ same code; pool = live(i+1) ∩ same
  code i). In ordinary terms: the forward mass of the trial, steps abstract.
- `Chain.same`: equal code at i ⇒ equal law at i. `Chain.exact_mass`: law i x = (1/|grid|)·∏_{j<i} |parent j x| /
  |nextPool j x| (division by 0 is 0 in Lean; consistent). This is (15) **provided** parent j x is all grid points of
  the cell — the digit fact of (i), not in Lean. `Chain.lower`: G ⊆ live i and D ≤ ∏ ratio on G ⇒
  |G|·D/|grid| ≤ Σ_G law i. The step "Σ_G law = probability of success" (disjoint terminal points) is not in Lean.
- `raw`: nonnegative c and a per-tuple inequality Σ_x w∏F ≤ Σ_y v∏G for every k-tuple ⇒ the same for the k-th
  powers of Σc_iF_i, Σc_iG_i: the moment comparison of §5 (no positivity of w, F needed).
- `common_markers`: leftWord (= H(x)) nodup, its letters ⊆ Z ∪ A, A ⊆ key ⇒ `common` nodup, key ⊆ Z ∪ A, A ⊆ key.
  This is (1) from H plus retention; retention itself is a hypothesis.
Not carried by any lemma: TRANSFER and C4.38, (3)–(14), the derandomisation, the cell-interval structure, the link
of `Chain` to the grid. The Lean is auxiliary, as the notes say.

## (k) Tests — B's point; I ran none on contributed code. A small base cannot show any of (4)–(13): every
threshold is beyond b ≈ e^(1.3·10⁶).

## (l) Kill rules of issue 217

Linear dimension (d = ⌊b/100⌋), one alphabet and marker set independent of the vector, poly cost, 2^(−o(b)) per
vector, the full actual lists with all undesigned levels (H tested to s), the required residue, rare histories (thin
cells), carries (retention), selection of public data (deterministic Z): **met as written**. The issue is closed.

## Sentence the record may state

"For 10 | b, b = PQ, gcd(P, Q) = 1, P ≥ 3, log P = o(log b) (P fixed allowed; e.g. P = 3, b = 90⌈100d′/90⌉ + 30), for
all b ≥ b₀ (ineffective, ln b₀ > 1.3·10⁶): a background Z with |Z/b − 3/4| ≤ b^(−1/16) is computed deterministically
in poly(b); for any ⌊b/100⌋ markers outside Z, every residue r mod b − 1 and every A among them, a poly(b) trial
outputs FAIL or x, P^(2s) | x, x ≡ r, x/B ∈ [1/2, 199/200), with H(x) and D(x) repeat-free, A ⊆ D(x) ⊆ Z ∪ A, with
probability ≥ 2^(−o(b)) uniformly; so (P1)–(P3) and PRE of Proposition E hold on family G for d ≥ d₀." Level:
written, contributed; read line by line by referee A; conditional on C4.37 TRANSFER (5) and C4.38 §2–§3 (checked by
the PR 206 and PR 208 referees; none of their outline-only parts used); finite identities in Lean (compile separate).
**Must not state:** Proposition E (no SUF, no Z_S, no residue pair in R_b), a suffix sampler, Theorem I's
conclusion, an OV reduction, anything on conjecture 4, an effective threshold, a guarantee at every d ≥ 2, a
statement for log_b P bounded below (cost exponential), the translated bases of C4.42.
**Target A:** (P1)–(P3) and PRE now on paper (conditional, as above) in family G with public data (b, P, r, Z,
markers); SUF and (S1)–(S3) with Z_S ⊆ [0, b) ∖ (Z ∪ markers) of size ≈ b/4 − d remain, so Proposition E and the
conditional statement on the pinned join remain open.

## What I re-derived, what I only read

Re-derived: §1–§8 step by step (above), all constants of TRANSFER at c = 6/25, γ = 10⁻⁴ (exact), the restricted
recurrence, the derandomisation, the exponent bookkeeping, the explicit bases, the family conditions. Only read:
TRANSFER §2–§3's estimates themselves and C4.38 §2's start (relying on the PR 206 and PR 208 reports, after checking
they are the same statements with the same hypotheses); the band membership x ∈ I (PR 208 A (a)); the absolute
constants (implied constants not explicit).

## Rule breaches of my own

The memory bound inside `arith.py` was refused by the M4 (all three limits; noted in `arith.out`); the script used a
few megabytes and ran under a second, twice (the second run only to try a compliant bound). Nothing else.
