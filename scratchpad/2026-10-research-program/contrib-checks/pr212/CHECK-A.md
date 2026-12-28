# PR 212 (`contrib/lumen/own-window/`), referee A: line by line, exact arithmetic

Written 2026-12-28 (`FIRST.md` 03:26 UTC, report begun 03:33 UTC, both by `date -u`). Files: `contrib-checks/pr212/A/`
(`FIRST.md`, written after reading NOTES §1 only; `check212a.py`, my own code; `out.txt`, its output, run on the second
machine and copied here). The other referee's files not read; the folders of pull requests 214 and 216 not read.
**Lean not compiled by me.** `check.py`, `reproduce.sh` read, not run.

## Errors, gaps, counterexamples (first)

**No error, no counterexample, no failing step found.** Three gaps, none of which breaks the argument:

1. **Conditional input (the weight of the result).** §3 runs the proof of C4.36 (O§§2–7) at Q ≤ p⁹ with the block
   lengths of PR 206 NOTES §2.1 at A = 9 (k₀ = 10, t₀ = 111, n = 1129, m₀ = ⌊i/1000⌋). C4.36 was checked for
   p⁶ ≤ R ≤ p⁷ only; on C4.36's own constants the range p⁸ ≤ Q ≤ p⁹ FAILS (§3.1: 20/100 + 1/100 − 1/2 + 1/4 = −1/25 >
   −1/20; §4: p^800/(R·b^80) ≤ p^800/(p⁹·p^800) < 1), so the extension is indispensable, and PR 206 §2.1 is the part its
   referee B marked "checked in outline only" (its referee A re-derived the exponent bookkeeping, not O§4–§6 afresh).
   I re-derived the A = 9 instance of every changed exponent I could find (below, (b)); the count is conditional on
   that outline-checked extension exactly as C4.38 §5 was.
2. **Size of the constants (statement, not logic).** w is fixed AFTER K ≥ C₂ (C₁·w·e^K < 1/100), and C₂ carries the
   density factor 3^(2n) = 3^2258 ≈ e^2481 (n = 1129). So w ≤ e^(−K)/(100C₁) is of order exp(−e^2481), H₀ = 4/w,
   C₀ = 4 log(2048H₀) ≈ 4e^2481, and J = 4000⌈C₀s/log p⌉ ≈ 1.6·10⁴·e^2481·s/log p. "J = o(s)" and "10000m ≤ s" need
   log p ≳ 4·10⁴·e^2481; (1) exceeds 1 only for p > 20H₀; sδ_p → 0 needs p ≫ w^(−2). The record must say that w is
   an ineffective, astronomically small constant (not "about 1/25") and p₀ ≥ exp(e^2481) at least.
3. **The conditional application is a written deduction whose compiled input does not apply.** C4.39 `rectangle`
   has the hypothesis "no letter of E(y) in W(y)" on every column: exactly what is NOT known at the J top positions.
   §1 uses C4.39 only for the window identity; the rest (forced list = E(y) ++ D(x), nodup, D ∩ W = ∅) is the written
   step of C4.38 §4 (PR 208 referee A, gap 1). Note also: after the pigeonhole on (residue, set E, set W) the column
   side has ONE E and ONE W, so the rectangle either passes on every pair (if E ∩ W = ∅) or fails on every pair.
   The text claims nothing from it; correct.

## Verdicts

- **Claim (1)** (the count with all but J window positions): **PROVED, WITH THE GAPS FILLED BELOW**, as a written
  argument conditional on gap 1; threshold and constants ineffective (gap 2).
- §1 statement: sound against the pinned window and item 9 ((a)). §2: sound. §3: sound at my level of reading,
  conditional (gap 1); every reserved-interval change re-derived. §4: sound (every exponent re-derived). §5 (the point
  attacked first): **sound**; the normalisation is right in both directions ((d)). §6: sound. Conditional application:
  sound as a statement that claims nothing (gap 3). `Window.lean`: six lemmas, scan clean, each set beside its step ((g)).

## (d) §5 under joint low-word conditioning (attacked first) [re-derived]

- **Where the rare event is paid.** The proof never conditions on the low event. It works with the WEIGHTED mass
  M_s = E F(η) (F = ∏_c p^(k_c)/(m_c)_(k_c), zero off the low property and above the cap), which (5) bounds below by
  2^(−d−1), d = ⌈p^(2/5)⌉ ≪ s; the rarity of the low event (probability ≥ M_s/9^s, a priori exp(−O(s))) is paid only
  at the end, by F·G_A ≤ (9H₀)^s pointwise. So the comparison E[F·G_A] = M_s(1 + o(1)) is relative to a quantity
  ≥ 2^(−d−1), not to exp(−O(s)), and the conversion to a count uses only the pointwise maximum of the weight: a
  concentration of F on few η cannot spoil it.
- **Upward direction (the leave-one-out terms).** The same uniform estimate for EVERY subset A gives
  E[F·G_(A∖{j})] ≤ M_s(1 + o(1)) for each j: this is the upper bound in the "other direction", used in `leakage`.
  The text rightly refuses the crude bound sδ_p·H₀^s.
- **Arithmetic of the normalisation.** Error ≤ H₀^s·2·1024^s·p^(−m/2); m ≥ C₀s/log p gives p^(−m/2) ≤ e^(−C₀s/2)
  = (2048H₀)^(−2s), so the error is ≤ 2(4096H₀)^(−s); against M_s ≥ 2^(−d−1): (4096H₀)^(−s)·2^(d+2) → 0 since s ≫ d.
  Exact check: ((20/9)^(10d) ≥ 2^(d+2) and (409600)^(−10d)2^(d+2) < 10^(−50) for all d checked).
- **Where the low digits and the window are decoupled.** They are not decoupled as random variables; the proof is
  on one root. η = x + p^(s−m)z, x = a₀ + pt (t < p^(s−m−1)), z < p^m, independent uniform. The bottom s − m letters
  of each low word depend only on x (CRT: Q^(s−m) | y^k, and y^k mod p^(s−m) depends on η mod p^(s−m)); the top m
  letters are ⌊b^m·c_k/p^s⌋, c_k = Q^((k−1)s)η^k mod p^s (re-derived; tested exactly, (k)). O§3.3's separation
  (random signs per digit value: P = 4^(−s) iff the 2(s−m) lower and 2m upper letters are disjoint; a unit variable
  per bin with moments F_c(k)16^(−k), density positive since 2Σ(3/16)^k = 6/13 < 1) writes F = 1024^s·E[G(x)φ(A(x,z))]
  with |G|, |φ| ≤ 1 (4·16² = 1024; cap included in the moments). Cauchy–Schwarz in x removes G; the z-dependence
  sits in φ only, expanded into ≤ b^(4m) point indicators, each a product of four interval tests on Z/p^s with
  Fourier mass O(1 + s log p). What is assumed about the joint law: nothing; the decoupling is by the separation
  identity, an exact identity, and the price is the b^(4m)(1 + s log p)^4·1024^s factor, beaten by p^(−100m).
- **The surviving denominator.** The window difference has no cubic term and t² coefficient 3U·p^(s−m)(z − z′)p²/p^(3s)
  (Lean `difference`): denominator p^D, D = 2s + m − j − v − 2 ≥ s (j ≤ s − 1, v ≤ m − 1). The low-word phases have
  t² denominators dividing p^(s−2) and t³ denominators dividing p^(s−3), so no frequency of the four expansions can
  cancel p^D (Lean `denominator`; exact test with random frequencies, (k)). (7) then holds: r ≥ 1000m by one
  Weyl difference (q ≥ p^(500m), q/N² ≤ p^(−s+2m+2) ≤ p^(−500m)); r < 1000m by splitting mod p^r: D − 2r ≥ s − 2000m,
  n′ − r ≥ s − 1001m − 1, 2n′ − D = j + v − 3m ≥ 3997m, all ≥ 500m (Lean `sizes`; corners checked exactly). Off the
  diagonal b^(4m)(1 + s log p)^4 p^(−100m) ≤ p^(40m + O(1) − 100m) ≤ p^(−50m) (b ≤ p^10); diagonal p^(−m); square root
  ≤ √2·p^(−m/2). (9) holds as stated.
- **Small cases.** At small splits the exact joint counts of the low property and the window-in-I property are
  within the scatter of the independence prediction (table (k)); no forced pattern appeared. These splits are far
  outside the regime (m ≥ 1 needs s ≥ 10000m) and test the formulas only.

## (a) The statement [re-derived]

b = pQ, 10 | b, s = b/10, y = Q^s·η < b^s, so y³ < b^(3s) and the pinned window (digits 2s..3s − 1 of y³, low first;
rootLen b = 2s) is the s leading base-b digits of T = η³/p^(3s), digit 3s − 1 − j = ⌊b^(j+1)η³/p^(3s)⌋ mod b (Lean
`digit`; exact test). Tested: j ∈ [J, s), i.e. positions 2s..3s − J − 1, the FIRST s − J entries of the low-first
window; the omitted J are the most significant. Low letters ∉ I and tested window letters ∈ I give disjointness on the
tested part. "Nonzero" is stronger than item 9 asks (repetition-free); harmless. p | η forces digit 0 of y² to be 0,
so every counted η is a unit, as in V. Family: P = p ≤ b^(1/9) ≤ b^(1/8−ε) for ε ≤ 1/72; gcd(p, Q) = 1. The example
Q = p⁸ + 8p⁴ + 1: 10 | pQ, p ∤ Q, p⁸ ≤ Q ≤ p⁹ for all primes 7 ≤ p < 3000 (exact). Range of Q: outside C4.36's
checked range (gap 1). Threshold: as gap 2. Not V; item 9 stays open: correct and said by the text.

## (b) §3, low words with a reserved interval [re-derived at the changed places; O§§2–7 and P§2.1 cited]

- P§2.1 at A = 9: k₀ = A + 1 = 10, t₀ = (A+1)k₀ + A + 2 = 111, n = (A+1)t₀ + A + 10 = 1129, m₀ = ⌊i/(100(A+1))⌋ =
  ⌊i/1000⌋, ε_i = p^(−i/(1000(A+1))) = p^(−i/10000): all as in the text. s ≤ p^(A+1) = p^10 holds. Box sum exponent with
  b^(2m₀) ≤ p^(i/50): fine. Narrow top strings: p^n/(Qb^10) ≥ p^(1129−9−100) = p^1020 ≥ 1, so ≤ 3/b^10 per string; I then
  has probability ≤ 3|I|/b = O(w) at each of the last ten places. Continuations p^v/Q ≥ p² for v > 10.
- Start: first letters in bin 0 are Q·(Q^(−1)a^k mod p); ≤ 2(wp+1) + 3(wp+1) classes a lose a letter to I; zero,
  equality, 2a ≡ 3a² cost O(1). General unit class a is allowed: C4.36's §3.2 probability p^(1−m+g) needs one fixed
  class mod p, not a ≡ 2.
- Initial mass: per lift ≤ 2wp + O(1) + 4l + 1 exclusions, weight ratio p²/((m_c−k)(m_c′−k′)) ∈ [1, (1/0.46)²] ⊂ [1, 9];
  survival ≥ 1 − 2/25 − o(1) ≥ 1/2: M_l/2 ≤ M_(l+1) ≤ 9M_l and M_d ≥ 2^(−d) (indeed ≥ 0.9^d). The text does not claim
  M_d → 1: right, the reserved interval changes the mass by about (1 − 2w)/(1 − w)² per level.
- Weights: m_c ≥ (1 − w)p − O(1) ≥ 0.96p − O(1), cap p/2: per letter ≤ 1/(0.46 − o(1)) < 3, so F_c(k) ≤ 3^k and
  F ≤ 9^i (exact check for 11 ≤ p < 400, w = 1/25, 1/100, O(1) = 2).
- (3): 1 − H(S₀) = O(w + 1/p) per letter, 1 − λ^(a_H) ≤ a_H·w with a_H ≤ 2(n + 1): C₁ depends on n only. λ_i =
  0.96 − 2i/b ≥ 0.76 at i = s (exact). D < 1/10 gives ≥ 0.66p available per bin; D ≥ 1/10 still ≥ 0.46p − O(1) ≥ p/3
  after 2h deletions. (4) with constants independent of w: they depend on w only through λ ≥ 0.96: confirmed.
- Normalisation by M_d: p^(−i/10000)·2^d ≤ p^(−i/20000) for i ≥ d once log p ≥ 20000·ln 2 ≈ 13863; μ_i1 ≤ 2^h for
  d + 1 − h ≤ i ≤ d. Potential: t_d·D_d ≤ p^(1/4)e^(K/10)·C₁(w + d/p) < p^(1/4)/100 + o(1) ≤ p^(1/4)/50 (C₁we^K < 1/100);
  growth e^(cs) = p^(O(1)) with c ≪ (1 + log p)/b, s ≤ b/10; exceptional mass ≤ p^(O(1))exp(p^(1/4)/50 − p^(1/4)/10)
  = p^(O(1))exp(−2p^(1/4)/25): exact. Tail Σ_(i≥d) 2p^(−i/20000) → 0. Hence (5) M_s ≥ 2^(−d−1): sound given gap 1.

## (c) §4 [re-derived]

(8): |S|² ≤ L′ + Σ_(0<|h|<L′) min(L′, 1/(2‖2ah‖)), q consecutive h cost ≤ L′ + O(q log q), giving
≪ (1 + log q)(1/q + 1/L + q/L²) for any length L′ ≤ L (q odd: p odd). Case analysis as in (d). Slip-level remark: the
outer bound in the case r ≥ 1000m is (s log p)^(1/4)p^(−125m) ≤ p^(−100m), which needs only m → ∞ (s ≤ p^10). Sound.

## (e) §6 [re-derived]

f = translate of h*h, h the uniform density on an interval of length w/4: triangle of half-width w/4, height 4/w = H₀;
Σ|f̂| = Σ|ĥ|² = ∫h² = 4/w (Parseval). K_l = (4^l/C(2l,l))cos^(2l)(πt) has integral one and degree l = p − 1; g = f*K_l is
≥ 0, mean 1, ≤ H₀, Σ|ĝ| ≤ H₀; 4^l/C(2l,l) ≤ 2l + 1 (exact, l < 3000). Digit ∉ I ⇒ |{t} − 1/2| ≥ w/2 − 1/b ⇒ distance to
supp f ≥ w/4 − 1/b ≥ w/8 ⇒ g ≤ (2l+1)cos^(2l)(πw/8) = δ_p ≤ 2p·exp(−(p−1)π²w²/64). U = Σk_jb^j, |k_j| ≤ p − 1:
ord_p U = first j (Lean `first_mode`), in [J, s). Leakage: E[F G_A 1_fail] ≤ Σ_j δ_p E[F G_(A∖j)] ≤ sδ_p M_s(1 + o(1))
(Lean `leakage`). Count ≥ p^(s−1)·(M_s/2)/(9H₀)^s ≥ p^(s−1)2^(−d−2)(9H₀)^(−s) ≥ p^(s−1)(20H₀)^(−s) since (20/9)^s ≥ 2^(d+2).
Why J positions are lost: 2n′ − D = j + v − 3m must be ≥ 500m in the short-sum case, so j ≥ 3500m suffices and the
text takes J = 4000m; m = ⌈C₀s/log p⌉ is forced by the separation cost 1024^s·H₀^s. So J = Θ(s/log p) is what this
argument gives (the barrier paragraph is accurate: at j = 0 the quadratic denominator exceeds N²). (1) =
b^((1−o(1))s·log_b p) ≥ b^(s/10·(1−o(1))): b^Ω(s). Sound.

## (f) Conditional application [re-derived]

Pigeonhole over residue mod b − 1, set E, set W: ≤ (b − 1)·2^b·2^b = (b − 1)4^b classes. |E ∪ W| ≤ 3s, so the
complement has z ≥ 7s = b − 3s: C4.38's (1) holds for EVERY alphabet with z ≥ 7s (boundary case allowed; zero need
not be excluded there). Grid N = b^s/((b − 1)p^(2s)) ≥ b^((7/9)s)/b; p(7s) = (7s)_(2s)/b^(2s) ≥ 4^(−s) (exact, s < 60, and
(5s/10s)^(2s) in general); mask fixed at cost 2^b. All losses exp(O(s)) against p^s and b^s/p^(2s): b^Ω(s) both sides.
Conditional on C4.38, hence on C4.37's TRANSFER (5) (as both PR 208 reports say), and on gap 3's written step.
Nothing is claimed: no all-pass rectangle, no (b), no (Q).

## (g) `Window.lean` (read in full; Lean not compiled by me)

Scan (rule 5 list) over the file: **no hit**. Imports: `Pinned` (the 74-line extract of PR 208's script) and six
Mathlib modules (`Mathlib.Basic.Real.Basic` is the path several earlier contributed files used against the same
Mathlib commit).
- `digit`: p, Q > 0, b = pQ = 10s, j < s: `dig b ((Q^s η)^3) (rootLen b + (s−1−j)) = b^(j+1)η³/p^(3s) mod b` (ℕ
  division). Carries §2's window formula. Uses rootLen b = 2s from b = 10s.
- `first_mode`: p prime in ℤ, p ∤ Q, k ≠ 0, |k| < |p|: (pQ)^j(k + pQw) = p^j·a with p ∤ a. Carries ord_p U = first j.
- `difference`: ring identity, t² coefficient 3(z − z′)p², no t³. Carries (10)'s difference.
- `denominator`: p prime, p ∤ 3, p ∤ a, p ∤ c, j < s, v < m ≤ s, s ≥ 2; D = 2s + m − j − v − 2 (no truncation under
  these hypotheses; D ≥ s): s − 2 < D and 3(p^j a)p^(s−m)(p^v c)p² + p^(2s+2)t = p^(3s−D)R with p ∤ R. Carries "no low
  quadratic perturbation lowers the denominator" (the perturbation t/p^(s−2) written over p^(3s)).
- `sizes`: 10000m ≤ s, m > 0, 4000m ≤ j < s, v < m, r < 1000m ⇒ 500m ≤ D − 2r, 500m ≤ n − r, D − 2r + 500m ≤ 2(n − r)
  (each genuine, not truncated, since 500m > 0). Carries §4's three margins.
- `leakage`: finite sums; drop_j ≥ 0, M ≤ Σw, Σ_x drop_j ≤ B, every non-ok x has j with w ≤ δ·drop_j ⇒
  M − |J|δB ≤ Σ_(ok) w. Carries §6's deletion step (no sign hypothesis on w is needed).
- **Not carried by any lemma:** all of §3 and (5); (7), (8) and the Weyl/splitting argument; the separation identity;
  the Fourier mass of interval tests; (9); the kernel facts (Σ|ĝ| ≤ H₀, δ_p); the hypotheses of `leakage` as
  instantiated (the uniform subset estimate); the final count; the conditional application. As the text says.

## (h)/(i) Contributed scripts; kill rules of issue 211

`check.py` read (not run): window reversal against the pinned Python, low CRT digits, counts by tested length; the
"coefficients 74880" = (5⁴ − 1)·(5² − 1)·5 = 624·24·5 (recomputed). No claim rests on it. Issue 211 (read only):
y = Q^s·η throughout: kept. Pinned depth s = b/10: kept. Cost of conditioning in both directions, caps included:
met (weighted mass, cap in the moments, leave-one-out upper bounds, pointwise maximum at the end). No independence
heuristic: met. Obstruction isolated with the positions stated: met (top J). No conjecture claim: met.

## (k) My computations

`A/check212a.py` (own code, standard library, one niced process on the second machine, a few minutes; output
`A/out.txt`). All exact (integers, fractions).
- **Identities, exhaustive over η < p^s** at (p, Q) = (3, 10), (3, 20), (3, 30), (7, 10), (3, 40), for several m:
  window digit 3s − 1 − j = ⌊b^(j+1)η³/p^(3s)⌋ mod b; bottom s − m letters of y², y³ from η mod p^(s−m) alone; top m
  letters = ⌊b^m·c_k/p^s⌋, c_k = Q^((k−1)s)η^k mod p^s: **0 mismatches**.
- **Modes and the surviving denominator**, 4,000 random cases each at (p, Q, s, m) = (5, 6, 3, 1), (7, 10, 7, 2),
  (11, 10, 11, 3), (13, 10, 13, 4), (101, 10, 101, 7): ord_p(Σk_jb^j) = first j (|k_j| < p), and the reduced denominator
  of 3U·p^(s−m)(z − z′)p²/p^(3s) plus a random perturbation with denominator p^(s−2) is exactly p^D, D = 2s + m − j − v − 2
  > s − 2: **0 failures**.
- **Joint counts (point (d)), exhaustive**, I = {|d/b − 1/2| ≤ w/2}, low property as in the theorem, window positions
  2s..3s − J − 1 in I. (7, 10, s = 7), w = 1/5 (|I| = 15, low-good 3,472 of 823,543): joint 0, 0, 2, 10 at J = 0..3
  against independence predictions 0.04, 0.25, 1.55, 7.24; w = 2/5 (|I| = 29, low-good 22): joint 0 at every J,
  predictions ≤ 0.65. (3, 20, s = 6), w = 1/5: low-good 16, joint 0, predictions ≤ 0.11. At (3, 30), (3, 40) no η has
  the low property (p = 3 is far too small). Nothing beyond chance; no forced pattern; the window-in-I counts follow
  (|I|/b)^(s−J) (e.g. 1,717 against 1,731 at J = 3). These splits are far outside m ≥ 1, s ≥ 10000m: formulas only.
- **Constants**: 2Σ(3/16)^k = 6/13; 4·16² = 1024; 4^l/C(2l,l) ≤ 2l + 1 (l < 3000); F_c(k) ≤ 3^k (11 ≤ p < 400, k ≤ p/2,
  m_c = ⌊(1−w)p⌋ − 2, w = 1/25, 1/100); the example Q (primes 7..2999); `sizes` at the corners (linear, so corners
  suffice) and 2n′ − D = j + v − 3m, D ≥ s; s ≥ 10000m ⇒ s − 2m − 2 ≥ 500m; (20/9)^(10d) ≥ 2^(d+2); λ_s = 19/25;
  0.46, 0.66; (7s)_(2s)/(10s)^(2s) ≥ 4^(−s) (s < 60): **all hold**.

## The sentence the record may state

*For every sufficiently large prime p (ineffective; at least about exp(e^2481) on the text's constants) and every Q
with p⁸ ≤ Q ≤ p⁹, p ∤ Q, 10 | b = pQ, s = b/10, there are an absolute (ineffective, astronomically small) w ∈ (0, 1/25]
and H₀ = 4/w such that at least p^(s−1)/(20H₀)^s integers η < p^s have, at y = Q^s·η, the 2s low digits of y², y³
distinct, nonzero and outside I = {d : |d/b − 1/2| ≤ w/2}, and every digit of y³ at positions 2s to 3s − J − 1 in I,
J = 4000⌈4 log(2048H₀)·s/log p⌉ = O(s/log p); so E(y) misses all but the J most significant entries of its own window.*
Level: written, contributed; read line by line by referee A; conditional on C4.36's proof as extended to R ≤ p^A by
PR 206 NOTES §2.1 (at A = 9; checked there in outline only); six local lemmas in Lean (compile: separate report).
**Must not state:** a lower bound for V, item 9 settled, an all-pass rectangle, (b), (Q), anything on conjecture 4,
w ≈ 1/25 or any explicit threshold, that the theorem is formalised. The conditional application is a remark (it
reduces V on these bases to the J top positions for one fixed (E, W) pair), conditional on C4.38 and C4.37.

## What I only read, and my slips

Only read (not re-derived): C4.36 O§§2–7 and PR 206 §2.1 beyond the exponents listed in (b) (cited, as the
contribution does; I re-read O§3.3 and O§5.1–5.2 to confirm that their constants see w only through λ ≥ 0.96); the
standard Fourier mass O(1 + s log p) of interval indicators on Z/p^s; Lean proofs beyond the statements and the scan;
C4.37 TRANSFER (used only through C4.38 in the conditional application). Nothing in the theorem's regime is computable.

Slips and rule notes: (1) I looked at the run once, at 03:35 UTC, before the due time I had set in my head (03:42)
and had not written down; the run had already ended. (2) The address-space cap in my script was refused on the second
machine (`ValueError`, printed); the bound in force there was the script's own RSS check (abort above 2.5 GB). (3) On
ivory I ran no computation (reading, writing, one `find`/`locate` search of a minute, niced). Busy count 0 before the
start, one process; nothing of mine left running on either machine (checked). No plan file written.
