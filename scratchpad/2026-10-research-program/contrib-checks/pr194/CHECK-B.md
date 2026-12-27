# Check B of pull request 194 (common-shifts, issue 193): referee B, from the foundations

**State (12:27 UTC): final.** Nothing of mine is running on the M4 or on ivory.

Read: `contrib/lumen/common-shifts/NOTES.md` (416 lines) whole; the statements of `Shifts.lean` and `Rank.lean`;
`check.py` and `reproduce.sh` (read, not run); issue 193 (read only); C4.31 (`one-digit/NOTES.md`), which I checked
as referee B of pull request 192 (`pr192/CHECK-B.md`); C4.25 §3 as matched there. Not read: `pr194/CHECK-A.md`,
`pr194/A/`, and the A and B files of 196, 198 and 200. **Lean not compiled by me.** Statement before the proof:
`B/FIRST.md`. Programs and outputs: `pr194/B/` (run on the M4; times in `B/RUNS.md`).

## Verdict

**PROVED AS STATED (written proof; every step re-derived by me; finite comparison (10) recomputed exactly).**
No error, no gap that needs a new argument, no counterexample; slips only. With C4.23 and C4.31 this gives
mn ≤ 10000·b^(4/3) at s = 1 for every b ≥ 2 and n ≥ 2, so the open range of C4.31 is closed.
No test failed. Two of my tests were **vacuous on real data**: on real floors at b ≤ 60 every three-row
determinant was 0 (the global rank is ≤ 2 there), and my synthetic generator for rank-two classes found no plane.
Both steps are therefore tested only as identities, or by a few real rank-two classes; they rest on the written
derivation above. The search found mn/b^(4/3) ≤ 0.2204 at bases 1440–2520 (≤ 0.3765 at 256–1260 in pull
request 192); the formerly open range (b ≥ 2162160) cannot be reached by enumeration.

| Part | Verdict | Re-derived / only read / tested |
|---|---|---|
| Statement, reduction (1) | sound; nothing lost against C4.31's open range | derived; τ(t) ≤ 3.53·t^(1/3) recomputed |
| §2 zero coordinates | sound; every hypothesis of C4.31 (8)–(9) holds for the sub-rectangle X × Y₀ | re-derived |
| §3 error vector, rank ≥ 3, grouping | sound | re-derived; tested on real floors |
| §4 rank two | sound, including the integer generators | re-derived; tested real and synthetic |
| §5 rank one, single line, CRT (7) | sound | re-derived; tested |
| §6 (9), choice of D, (10) | sound; uniform in ω(b) and in the exponents | re-derived; (10) recomputed exactly; (9) tested |
| §7 sum | sound | recomputed |

## The statement and (1) (point a)

The hypothesis is (W*) at s = e = 1 (free block length), as in C4.31: the digit is ⌊(x + y/b)³⌋ mod b, i.e.
frac((x + y/b)³/b) lies in one half-open bin of width 1/b on X. **Reduction.** b ≤ 209: C4.23 (every s ≥ 1,
constant 1000). b ≥ 210: C4.31 proves the bound unless all of: n ∈ [161, 10·b^(1/3)); m²T > 10⁶b³ (so m > 1000b,
as T ≤ b); some t_y > √b (so T > √b); every t_y > √b has H(t_y) > 249 (so b ≥ 2162160). Under a violation C4.31's
(4) gives n > 89·b^(1/12) at T > √b, and its (2) with τ(b) ≤ 9b^(1/4) gives m ≤ (4 + 12τ(b))b ≤ 112·b^(5/4).
This is the large-denominator case of C4.31 §3. It is available throughout the open range, since there some
t_y > √b. So (1) is a consequence, and it is weaker than the open range (a superset), so nothing is lost.
τ(t) ≤ 4t^(1/3) for every t: my exact recomputation in pull request 192 gives sup τ(t)/t^(1/3) = 3.5273
(`pr192/B/out_products.txt`). Tail: k + 1 ≤ p^(k/3) for p > 8 and every k; for p ≤ 7 the maxima are finite.

## §2 (point b, the first point named): sound

Claim: a set Y₀ ⊂ Y with common denominator T₀ ≤ √(3b) has n₀ ≤ n/2.
- **What C4.31 (9) needs, rebuilt.** The scale gaps d_i: k_i ≤ d_i ≤ 2k_i·b²/m at every i ≤ J, with
  8^J ≥ T₀/(2n₀). The window condition on the columns used, which holds for the sub-rectangle X × Y₀ since its
  columns are columns of Y. The quadratic in z₀ ∈ [0, T₀) with α_i = 3d_i/(bT₀²), ε = 1/b, T₀ε ≤ 1,
  R_i = T₀√(2/(3d_i)) ≤ T₀/(20·8^i) and εR_i < 1/24. Then n₀ ≤ n₀/5 + 39(bT₀/m)^(1/3) + 11 + (4 + 10T₀/b)(J + 1).
  It needs NO violation by the sub-rectangle, and neither n₀ ≥ 161 nor (5) of C4.31: those entered only C4.31's
  short-diameter step (7) and its endpoint check. **Both are replaced here.**
- **Gaps.** k_J ≤ 6400T₀²/n₀² ≤ 19200b/n₀², while m > 5000·b^(4/3)/n₀ (from n₀ > n/2 and the violation). So
  m − 1 ≥ k_J, and the diameter D ≥ m − 1 ≥ k_i provides the gap when m ≤ 2k_i. The short-diameter
  alternative is indeed bypassed.
- **Endpoints.** 10T₀/b ≤ 10√3/√b ≤ 1. J + 1 ≤ 2 + log₈ b ≤ 2 + 2.123·b^(1/12), so the endpoint terms are at most
  21 + 11.25·b^(1/12). With n₀ ≥ 81 and n₀ > 44.5·b^(1/12): 21/81 + 11.25/44.5 = 0.512 < 0.52, at every b.
- **Close.** 0.28·n₀ ≤ 39Z gives n₀ ≤ 139.3(bT₀/m)^(1/3); m²T₀ ≤ 112²√3·b³ = 21727b³ < 28³b³ = 21952b³; so
  mn₀ ≤ 3920·b^(4/3) < 5000·b^(4/3), the contradiction.

## §3 (point c): sound

- **(2).** For x₀ = r + bk₀ and x = x₀ + bj, T²(P(x) − P(x₀)) ≡ 3jz² + 6jrTz (mod T²). The cross terms
  3x₀bj², 3(z/T)bj² = 3gzj², b²j³ and 2bk₀zT·3j/T² = 6gk₀zj are integers. Same bin: the representative lies
  in (−1/b, 1/b), so E_z = T²·(representative) is an integer with g|E_z| < T. Zero coordinate: E_z = 0 gives
  t_y² | 3j (C4.31 §1 with the reduced fraction). The zero set of one vector has T₀² | 3j < 3b, so §2 applies.
- **Determinant.** Write c_i = (E_{z_i} − 3z_i²j)/T ≡ z_i·(6jr) (mod T), with the same w = 6jr across one row.
  So c_i = z_i·w + T·e_i, and det[j, c₁, c₂] = T·(z₁·det[j,w,e₂] + z₂·det[j,e₁,w]) + T²·det[j,e₁,e₂]
  (det[j,w,w] = 0). Hence T³ | det[j, E₁, E₂]: the factor 3 sits in w and needs no coprimality.
  |det| < 6·b·(T/g)² = 6T³/g. The replaced determinants are also in (−6T³, 6T³), so the codes lie in [−5, 5]³.
  Cramer gives injectivity. j > 0 halves the count: at most 665 projections, each fixing j, each j at most b
  points. So m ≤ 666b < 1000b. Choosing the j-column plus two error columns is possible: the column rank is ≥ 3
  and the j-column is nonzero.
- **Grouping.** d = gcd(j, T) divides every E_z (all three terms are divisible by d). This gives (3).
  Multiplicity: q | 6a(r − r′)z for all z, with gcd(a, q) = 1 and gcd(q, Z) = 1 (minimality of T), so
  q | 6(r − r′) and r ∈ [0, b) gives at most g·d·gcd(6, q).

## §4 (point d, the second point named): sound

- **The pair bound.** w_z = (aU′ − a′U)/T is an integer with w_z ≡ 6aa′(r′ − r)z (mod q). With
  t = gcd(coefficient, q) every w_z is a multiple of t, and each value is taken at at most d·t indices in [0, T).
  So n ≤ (1 + 2W/t)dt ≤ 3dW.
- **The same column for every pair.** For any two bases of one plane the minors differ by one scalar, so the
  maximizing z* is common.
- **Integer generators (the point named).** An integer combination Σn_k(a_k, U_k) satisfies
  U ≡ 3az² + Tcz (mod Tq) with c = 6Σn_k a_k r_k. So the pair bound holds for generators with coefficient
  ac′ − a′c, with no coprimality needed, and det(γ_i, γ_{i+1}) ≥ T·n/(3d) = qn/3 unscaled, n/(3q) scaled.
  The farthest point on ray i is k_i·γ_i with k_i ≥ M_i.
- **Summation.** P = y/(x + |y|) increases with slope. The extra term |y_i|y_{i+1} − |y_{i+1}|y_i is ≥ 0. So
  det ≤ 4ΔP and n·ΣM_iM_{i+1} ≤ 24q. With ΣM_i ≤ 2ΣM_iM_{i+1} (at least two rays): nL_q ≤ 48q.
  Cost ≤ (48q/n)·6gd = 288b/n per class. Over at most τ(T) ≤ 4b^(1/3) classes, (4) holds with 1152.
- **Degenerate classes.** Rank-one classes go to §5. Rank ≥ 3 cannot occur once the global rank is ≤ 2.

## §5 (point e): sound

- **Small and large classes.** Small: 12b/√T per class, 48b in total. Large: h_q ≤ gq/L_q < g√T/2 and
  |V_q| < √T/(2g). Cross minors are ≡ 0 (mod T) and below T/2, so they vanish: one line. Then
  (a, U) = k(h, V) with gcd(kh, q) = 1, hence gcd(h, Q) = 1.
- **(6).** k·Δ_z ≡ 0 (mod Tq) and T | Δ_z, so Δ_z/T ≡ 0 (mod q).
- **(7).** CRT works because Δ(r)/T mod p^e depends only on r mod p^e: the r-terms are 6hrz + 3hr²T.
- **(8).** L_q·W ≤ q/g, and the per-class cost is ≤ T·gcd(6, q)/W. The large classes have distinct q | Q, so
  Σ_{q|Q} gcd(6, q) = ∏(1 + j·gcd(6, p)) = A(Q).

## §6 (point e, uniformity; the third point named): sound

- **The modulus.** G = gcd(3h, TQ) = gcd(3h, T) (Lean `content`). a = 3h/G is a unit mod TQ/G, hence mod
  N = SQ (which divides TQ/G), and V_z/G ≡ a(z + rT)² (mod N). Since S = T/G ≤ D, every class mod D has at most
  ⌈T/D⌉ ≤ G points in [0, T).
- **Roots of ax² ≡ w mod p^e.** p^⌊e/2⌋ at the cap; ρ(p)·p^i at valuation 2i < e; 0 at odd valuation. ρ(2) = 4
  and ρ(p) = 2 bound the unit square roots. Majorize, expand by CRT, and sum over the nonzero multiples of d²
  in [−W/G, W/G]. This gives (9), ℓ ≤ 2W·C(D), with zero excluded.
- **Choice of D.** Remove the whole p^(s+j) at the ⌊f/2⌋ smallest full powers p^k (those with j = k). Pairing
  each with a larger full power shows the removed product is ≤ ∏ p^(2k) ≤ Q, so D ≥ S. Each removed factor
  replaces ρ·Σ ≥ 2 by 1.
- **Where the old loss (1 + H(t_y))^(2/3) disappears.** The count is no longer per column with a cost per start.
  m₃ is controlled by the single divisor sum A(Q), and ℓ by C(D) with the modulus enlarged by Q. Each local
  factor F_{p,k,j} = (1 + j·gcd(6, p))·ρ(p)·Σ_{i≤⌊(k+j)/2⌋} p^(−i)/2^(1_{j=k}/2) is bounded by 8(1 + 3k) at every
  p and k, against p^(k/3). The sup over T is therefore a finite product with no dependence on ω(b) or on the
  exponents. My exact recomputation is below. **Without the discount at j = k the product exceeds the budget**
  (the text's "discarded estimate"), so the choice of D is load-bearing and correct.

## §7 (point f): sound

m₃ℓ ≤ (T·A/W)·2W·C ≤ 2T·1765·T^(1/3) ≤ 3530·b^(4/3), stated as 3600. n ≤ 2ℓ gives 7200. First points:
nb ≤ 10·b^(4/3). Total 10 + 1152 + 480 + 7200 = 8842 < 10000, which contradicts the violation. Lean `total` is
exactly this sum, with B = b^(1/3).

**(10), recomputed exactly** (`B/prod10.py`, `B/out_prod10.txt`; fractions, k ≤ 40, 0 ≤ j ≤ k).
- sup of C(D)A(Q)/T^(1/3) ≤ 1764.1377, the same with primes < 64 and primes < 1000. So 1764⁶ < value < 1765⁶, as
  the author states, and the budget 1800 holds.
- **Mutant without the discount 2^(1/2) at j = k: 142816**, far above 1800. The discount must be there.
- Tails, checked on p < 3000, k < 300:
  - at p ≥ 64, the local factor is ≤ 2(64/63)(1 + j) (< 4 at k = 1 after the discount; < 4^k at k ≥ 2);
  - at every p with k ≥ 40, it is ≤ 8(1 + 3k) < 2^(k/3).
- Constants of §2 and §7: 39/0.28 = 139.3; 112²√3 = 21727 < 21952 = 28³; 140·28 = 3920 < 5000; 8842 < 10000.

## Lean (point g): statements read, not compiled by me

Read for their statements only; not compiled by me. The compile report `contrib-checks/compile-2026-12-27c/` is
not cited. Each theorem in ordinary mathematics:
- `shift`: if the floor windows of x and x + gTj agree at column gz, there are integers E, w with g|E| ≤ T and
  E = 3jz² + 6Tjxz + T²w. This is (2), with the origin x in place of its residue; equivalent modulo T² since
  x ≡ r (mod b).
- `volume`: T³ divides every 3×3 determinant whose rows are (i, err(i, r, z, ·), err(i, r, t, ·)), with
  err = 3iz² + 6Tirz + T²w. This is §3's divisibility, an identity.
- `minor`: a·err(dq, b, s, z, v) − b·err(dq, a, r, z, u) = dq·w with q | w − 6ab(s − r)z. This is §4's w_z.
- `lift`: (6) from (3), with a multiplier k coprime to q.
- `content`: gcd(3h, TQ) = gcd(3h, T) when Q | T and gcd(Q, h) = 1.
- `angle`: det ≤ 4ΔP for the scaled points.
- `rays`: from n·M_iM_{i+1} ≤ 12q·ΔP, ΔP summing to at most 2, and M_i ≥ 1, it gives nΣM_i ≤ 48q.
- `align`: T | hV − kU and the four size bounds force hV = kU (§5's single line).
- `total`: the sum of §7 from the four class estimates.

What is not in Lean: the rank reductions, the use of the lemmas on the sets, the CRT step, the cover argument of
§2, and the root count (9) with the choice of D.

Scan of the brief's rule 5: the only hits are the `#print axioms` lines. `Shifts.lean` imports `LumenWindows`
(C4.28) and `Mathlib.Data.Nat.Prime.Basic`; `Rank.lean`'s first import is `Mathlib.Basic.Real.Basic`, which our
Mathlib was shown to have in the compile of pull request 192.

## The script and the kill rules (points h, j)

`check.py` (read, not run). `constants()` is the sixth-power product of (10) over p < 64 with exact fractions,
asserting that the result lies between 1764⁶ and 1765⁶, plus the endpoint and sum constants. The rest consists of
small controls: local roots, the reduced modulus, and floor families at bases ≤ 60. Only (10)'s product rests on
the script. **I recomputed it independently** (below), together with the tails. Every constant of §2 and §7 I
recomputed by hand above.

Kill rules of issue 193, each met:
- "Target 10000 uniformly in the outstanding range": met.
- "Explicit handling of nonunits, 2 and 3, zero remainders, sparsity, rounding, endpoints": met. ρ(2) = 4;
  gcd(6, q) in the multiplicity; the factor 3 in G; zero coordinates by §2; ⌈T/D⌉; the endpoints of §2.
- "Critical inequalities in Lean or exact arithmetic": met in part. The local lemmas are in Lean, (10) is in
  exact arithmetic, and the rest is in writing.
- "Genuine floors and adversarial progressions as controls": the author's controls are at bases ≤ 60.
- "No listing or conjecture claim": met.

## Tests with my own programs (point i)

Programs: `vec.py`, `prod10.py`, `small.py` and `search.c` (my own, as in pull request 192). Outputs:
`out_vec.txt`, `out_prod10.txt`, `out_small.txt`, `out_search.txt`.

1. **Real floors, bases 6 to 60** (`vec.py`). Column sets: multiples of b/T for every T | b; progressions; random
   sets. X is every simultaneous fibre with |X| ≥ 3, giving 20,362 rectangles.
   - 251,813 error coordinates computed from the exact increment.
   - 0 failures of each of: T²-integrality, the congruence (2), g|E| < T, and t² | 3j at zero coordinates.
   - Grouping: 76,886 normalized vectors, 0 failures of exact division by d, of gcd(a, q) = 1, of (3), or of the
     multiplicity bound g·d·gcd(6, q). The mutant multiplicity g·d was violated 19 times, so the gcd(6, q) is needed.
   - 27 rank-two classes (88 independent pairs): 0 failures of n ≤ 3dW and of nL_q ≤ 48q. Largest nL_q/q = 1.05,
     so the mutant 12q was never violated: loose on data.
   - 15,586 rank-one classes, 14,103 of them large. 0 failures of the single line; the CRT congruence (7) was
     found by enumeration of r in all 14,103 instances.
   - The determinant test is VACUOUS: 264,900 three-row determinants, all zero.
   - Can show: (2), (3), the multiplicities, the rank-one structure and (7) hold on genuine windows. Cannot show:
     anything at sizes in the formerly open range, or the rank ≥ 3 and rank-two steps under stress.
2. **The determinant divisibility as an identity** (`small.py` (i)). 20,000 random rows of the form (2) with any
   r, w and T < 60, all nonzero. 0 failures of T³ | det; the mutant T⁴ | det was violated 14,528 times. Lean
   `volume` states the same identity.
3. **Rank-two planes, synthetic** (`vec.py` part 2, `small.py` (ii)). Vectors satisfying (3) with g|U_z| ≤ q are
   too rare at T ≤ 60: 3 valid vectors and no plane. **Vacuous**; the step rests on my derivation and on the 27
   real classes of test 1.
4. **(9) and the choice of D, synthetic** (`vec.py` part 3).
   - T ∈ {64, 125, 210, 243, 343, 360, 720, 900, 1260, 2160, 2310, 2520, 4620}, every Q | T, h coprime to Q,
     several r. V_z is the centred residue of 3h(z + rT)² mod TQ, on all z or on random subsets: 14,370 instances.
   - 0 failures of D ≥ S and of ℓ ≤ 2W·C(D). The mutant with ρ halved (2 at p = 2, 1 at odd p) was violated 6
     times.
   - Largest C(D)A(Q)/T^(1/3) seen: 439, under 1765.
5. **Refutation search** (`search.c`): bases 1440, 1680, 2160 and 2520.
   - Column lists: progressions a + gj (g ≤ 30); multiples of b/T for every T | b; suffixes near 0. For each list,
     the program finds the exact largest simultaneous fibre over all x ∈ [b, b²).
   - Largest mn/b^(4/3): **0.2204 at b = 2520, Y = {0, 1260}, m = 3779**. Others: 0.133 (1440), 0.112 (1680),
     0.116 (2160).
   - With pull request 192's run at 256–1260 (largest 0.3765), every value found is under 4·10⁻⁵ of the constant.
   - Cannot show: anything at b ≥ 2162160, where the new content lies (b² > 4.6·10¹² prefixes), nor that
     structured lists find the true maximum.

## For the record

**Sentence the record may state (if referee A agrees):** "For every integer b ≥ 2, X ⊂ [b, b²), Y ⊂ [0, b) with
n = |Y| ≥ 2 and the digit ⌊(xb + y)³/b³⌋ mod b constant on X for each y ∈ Y ((W*) at s = e = 1, free block
length): |X|·|Y| ≤ 10000·b^(4/3)." Level: written, resting on C4.23 (b ≤ 209) and C4.31 (b ≥ 210 outside its open
range), with a finite exact computation ((10), recomputed here) and nine local lemmas in Lean. Checked from the
foundations by referee B. With C4.23, C4.25, C4.29 and C4.30 (constant 1000 at every s ≥ 2 and every base), this
gives the size bound at e = 1 with constant 10000 for every b ≥ 2 and every s ≥ 1, |Y| ≥ 2. That closes item 2(i)
at s = 1.

**Must not be stated:**
- anything on one column (n = 1, where the bound fails, C4.28);
- anything on listing;
- anything on the status of conjecture 4, which stays open: a size bound is not a listing method;
- that the Lean files prove the theorem: they prove local identities and inequalities.

## Slips

1. §2: "k_J n₀ ≤ … < mn₀" is used as m − 1 ≥ k_J; the integer step (k_J < m ⇒ k_J ≤ m − 1) is left implicit.
2. §7: "m₃ℓ ≤ 2T·C(D)A(Q) ≤ 3600·b^(4/3)" uses T^(4/3) ≤ b^(4/3) silently (T ≤ b).
3. §3: "absolute determinant strictly below 6b(T/g)² ≤ 6T³": equality b(T/g)² = T³/g, so the inequality is
   strict only through j < b; harmless, since the codes stay in [−5, 5].

