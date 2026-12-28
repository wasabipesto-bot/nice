# PR 214 (`contrib/lumen/cube-lifts/`), referee A: line by line, exact arithmetic

Written 2026-12-28 (`FIRST.md` 03:26 UTC; report begun 03:32 UTC; both by `date -u`). Files: `contrib-checks/pr214/A/`
(`FIRST.md`, written before the contribution was opened; `check_a.py`, my own code and transcription of the pinned
definitions; `check_a.out`, run once on the second machine, foreground, after a busy count of 0). The other referee's
files not read; the folders of pull requests 212 and 216 not read. **Lean not compiled by me.** `check.py`,
`reproduce.sh` read, not run. Issue 213 read with `gh issue view` (read only).

## Errors, gaps, counterexamples first

**None found.** No error, no counterexample, no hypothesis that nothing satisfies at large bases, no difference
between the Lean statement of `from_counts` and the notes that changes content. Two small gaps of exposition and three
inherited slips, all filled or harmless (below, G1–G2, S1–S3). The claim is, as the notes say, **conditional on two
written inputs**; what those inputs rest on that no report had verified before this one is stated in "Inputs" below.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW, conditional on Input 1 and Input 2 as stated in NOTES §3–§5.**
- §1 statement: matches my `FIRST.md`; display (1) gives (b) and (Q) exactly as `W3/C4-AP.md` §1 states them ((a)).
- §2 window under the shift and (5): sound; re-derived with every carry, tested exhaustively ((b)). In Lean.
- §3 finite conclusion: sound; `from_counts` translated hypothesis by hypothesis ((c)). In Lean.
- §4 Input 1 (C4.36 at Q ≤ p^(15/2), with the cap): sound at every place where the cofactor range enters C4.36's
  proof (re-derived in exact fractions); the other steps of C4.36 are cited unchanged (same block sizes) ((d)).
- §5 Input 2 (C4.38 on every translate): sound; the translate is an offset ξ of TRANSFER's grid, which TRANSFER
  states for arbitrary ξ; h is fixed before the alphabet and nothing is averaged over h on the prefix side ((e)).
- §6 sizes and scope: sound; every exponent recomputed ((f)).

## (a) The statement against (b) and (Q)

`W3/C4-AP.md` §1: (Q) = ∃ c > 0, infinitely many b, an all-pass rectangle on valid lists (`JoinInput`, every pair
`JoinPasses`) with |X|, |Y| ≥ 2^(b^c); (b) = the same with sides ≥ 2^(cb) and single mask: set D(x) = H and x ≡ r₁
on X, set E(y) = G and y ≡ r₂ on Y, H ∩ G = ∅, r₁ + r₂ ∈ R_b. Display (1) plus §3 give exactly this: key K = set D(x)
constant on X, E constant on Y, x ≡ r, y ≡ t with r + t ≡ 0 (0 ∈ R_b for b even: b(b−1)/2 = (b−1)·5s), K ∩ E = ∅
(Lean conclusion `Disjoint K E`). Domain: x = p^s h + p^(2s) t with B ≤ 2x < 2B lies in [b^(s−1), b^s) = the pinned
prefix range (L = 2s, L − s = s), y = Q^s η < p^sQ^s = B. Band [1/2, 199/200) ⊂ [1/2, 1). Sizes: b^(κs) =
2^((κ/10)·b·log₂b) ≥ 2^(cb) for every c once log₂b ≥ 10c/κ, and ≥ 2^(b^c) for c < 1: so one κ > 0 at infinitely many b
gives both (b) (every c > 0) and (Q) (every c < 1). Exponents: log_b p = 1/(8+δ) + o(1) when Q is the least admissible
multiple of 10 above p^(7+δ); |Y| = b^((log_b p − o(1))s), |X| = b^((1 − 2log_b p − o(1))s) = b^((3/4 + 2ε − o(1))s),
ε = 1/8 − 1/(8+δ) (exact: 1 − 2/(8+δ) = 3/4 + 2ε, `check_a.out` §3). Over the whole range Q ∈ [p^(7+δ), p^(15/2)],
log_b p ∈ [2/17, 1/(8+δ)]; κ < 1/8 is reached by δ → 0, as §6 says. Residues: one each side, opposite. **Display (1)
gives (b) and (Q) as the record states them**, at the bases of §6, if the inputs hold.

## (b) §2, the window under the shift [re-derived; tested]

n = xB + y = Q^s(η + p^(2s)h + p^(3s)t) (B = p^sQ^s). Cubing: Q^(3s)·3η²p^(2s)h = B²·Q^s·3η²h; the term 3η²p^(3s)t·Q^(3s)
= 3η²t·B³; every term with (p^(2s)h + p^(3s)t)² carries p^(4s)Q^(3s) = B³p^s. So n³ ≡ y³ + B²Q^sCh (mod B³), C = 3η².
Digits 2s…3s−1 of n³ = digits 0…s−1 of ⌊n³/B²⌋ mod B = (⌊y³/B²⌋ + Q^sCh) mod B, exactly: y³ mod B³ = y³ (y < B) and the
added term is a multiple of B², so there is no further carry; the carries from the low cube digits are inside
A = ⌊y³/B²⌋. Independent of t. E(y) unchanged (n ≡ y mod B); D(x) depends on x only. **Digit step:** h ↦ h + p^i z adds
Q^sCp^iz = b^i·Q^(s−i)Cz: digits below i unchanged; digit i = (⌊(A + Q^sCu)/b^i⌋ + Q^(s−i)Cz) mod b; for i < s,
Q | Q^(s−i) fixes it mod Q (one bin); mod p it is affine in z with unit slope (p ∤ Q, p ∤ C), so z ↦ digit is a
bijection of [0, p) onto the p digits of the bin (CRT). Later steps add multiples of b^(i+1). With (3) at most ⌊p/2⌋
values of z are lost per step, so #{h < p^s : E_η ∩ W_η(h) = ∅} ≥ k^s, k = p − ⌊p/2⌋ ≥ p/2 (5). Repeats within a window
are irrelevant to the pinned join (only "no forced digit in the window" is asked). **Tests** (`check_a.out` §1–2):
identity (4) against the pinned window at 8 splits, 400 random (η, h, t) each: 0 failures; mutants (translate p^(s−1)h;
formula without the shift term) differ on 233–400 of 400. (5) exhaustively at (p, Q) = (5, 6), (5, 8): 40 resp. 136
admissible η, minimum good shifts 43 resp. 158 ≥ 27 resp. 81 (the contributor's 40/43, 136/158 reproduced); at (7, 10)
three admissible η and two cap-tight arbitrary sets E: ≥ 103,853 ≥ 4⁷; the digit step (one bin, p distinct digits,
lower digits fixed) 0 failures. **Lean** (read): `window` (hypotheses b = pQ, rootLen b = 2s, 0 < b, x = p^sh + p^(2s)t;
conclusion joinWindow b x (Q^sη) = lowDigits b (⌊(Q^sη)³/b^(2s)⌋ + Q^s·3η²·h) s) is (4) exactly, via the polynomial
identity `alg` (I expanded it: correct) and `dig_eq` mod b^(3s); `step` is the digit step for i ≤ s; `children` (i < s,
p ⊥ Q, p ⊥ C, cap) is "≥ p − ⌊p/2⌋ children"; `count` the induction (rows of length i, i ≤ s); `through_window` is (5)
with E any capped set (not only a low list — more general than the text).

## (c) §3, the inputs and `from_counts` [translated hypothesis by hypothesis]

`from_counts`: naturals p, Q, b, s, L; finite S. Hypotheses: 0 < p; b = pQ; b = 10s; 0 < s; gcd(p, Q) = 1; S ≠ ∅;
every η ∈ S admissible (η < p^s; gcd(p, 3η²) = 1; E-list of Q^sη nodup; cap (3) on its set); 0 < L; `prefixCount`:
for EVERY h < p^s and EVERY η ∈ S there are r with r + Q^sη ≡ 0 (mod b−1) and a set X of ≥ L naturals x with
x = p^sh + p^(2s)t for some t, b^s ≤ 2x, x < b^s, x ≡ r, H(x) = `leftWord b x s` nodup, set H(x) ∩ E_η = ∅,
set H(x) ∩ W_η(h) = ∅ (W_η(h) = set of `win`). Conclusion: X, Y, K, E, W, r, t with X, Y ≠ ∅, L ≤ 2^b|X|,
|S|(p − ⌊p/2⌋)^s ≤ p^s·b·2^b·2^b·|Y|, `JoinInput b X Y`, r + t ≡ 0, K, E, W pairwise disjoint, key(x) = K and x ≡ r
on X, set E(y) = E and y ≡ t on Y, and for all pairs `JoinPasses b x y` and set(joinWindow b x y) = W.
- **Input 1 delivers** the S-hypothesis: retained support of ν_s, η = Q^(−s)u (u ≡ 2 mod p, hence a unit; p > 3 gives
  gcd(p, 3η²) = 1), low lists 2s distinct nonzero digits, (3) because ν kills at the cap.
- **Input 2 delivers** `prefixCount` with L = ⌊c_δN·4^(−s)⌋, uniformly in (h, η) — more than the proof uses (it uses
  one h and one representative η).
- **Quantifier order** in the proof (`columns`, then `hx h hh a`, then `bucket … key`): one shift h (a maximiser of
  Σ_η 1[good]), then one label (residue, E, W) by a largest fibre with representative a, then the prefix rows of
  (h, a), then one common mask K by a largest key fibre. Same order as the text; the only averaging is over h on the
  SUFFIX side, where max ≥ mean costs nothing; the prefix side is used at the chosen h only, from a hypothesis that
  holds at every h. h = 0 is nowhere used or needed.
- **The conclusion is about the pinned `JoinPasses` and `JoinInput`** (I compared the definitions used — `forcedDigits`,
  `joinWindow`, `JoinPasses`, `JoinInput`, `A`, `rootLen`, `rootBound`, `dig`, `lowDigits` — with our read-only
  `Z12/src-df752ab` copy; `reproduce.sh` builds `Pinned` from the same line ranges as PR 210, read). `passes`: band
  (Selected `band`), forced ⊑ E ++ H (`forced_sub`) hence nodup, forced = E ++ D (`forced_exact`), E ∩ W = ∅ (good),
  D ⊆ H, H ∩ W = ∅: re-derived; the window bridge is `window` (no zero residue needed, unlike `same_window` on G).
- `label_count` (≤ b·2^b·2^b labels: residue < b − 1 < b, two subsets of [0, b)), `bucket` (largest fibre of an image),
  `columns` (the averaging, exact in integers): re-derived.
- **Satisfiability:** at large bases the hypotheses are exactly what the inputs give (N ≫ 1). At tiny bases
  `prefixCount` can fail for every S (b = 30, p = 5: h ∈ [91, 108) has no x in the band at all, since x = 125h or
  125h + 15625 only); not a defect — the theorem is used only where N = Q^s/(p^s(b−1)) is huge. A product instance at a
  small split is referee B's point; I verified the two §7 single pairs pass with my transcription (`check_a.out` §4),
  and that at h = 0 the same rows with y fail (the unshifted window hits E).
- **Scan (rule 5) of the three files:** no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
  `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`, `attribute`,
  `notation`, `decide`. One `instance` (`Pick.lean` 26: `Decidable (good …)` by `infer_instance`): harmless.
  sha256: LiftsGrid 85de33b3…, Pick 86c9cea5…, Product 42eb0d02…. Tactic closure (`simp only`, `omega`, the `ring`
  in `alg`, `simpa` in `heq`) taken on trust; the compile agent settles it.
- **Not in Lean:** Inputs 1 and 2 themselves (§4–§5), (7), (8), the sizes (1) and §6.

## (d) §4, Input 1 with the cap [THE FIRST ATTACK; re-derived where the range enters]

**Is Q ∈ [p^(7+δ), p^(15/2)] inside what C4.36's reports verified? No.** Both PR 204 referees verified p⁶ ≤ R ≤ p⁷
(b ≤ p⁸; R ≥ p⁶ unused). PR 206's extension to R ≤ p^A (with n, k₀, t₀ growing with A) is outline-checked only (PR 206
CHECK-B). PR 214 does not use PR 206's outline: it keeps n₀ = 800, h₀ = 801, m = ⌊i/100⌋ and re-checks the places where
R's size enters. The places, from both PR 204 reports and PR 206 referee A's list ("§3.1 boxes, §4 (v, t) bounds, §7 step
count; no other use"), and my reading of C4.36's checked steps; exact values in `check_a.out` §3:
1. O§3.1 boxes: b^(2m) ≤ p^(17m); summed exponents 17/100 − 1/4 = −2/25 and 17/100 + 1/100 − 1/2 + 1/4 = −7/100 < −1/20;
   (i log p)² with i ≤ s ≤ p^(17/2) is p^(O(1)), absorbed for i ≥ d = ⌈p^(2/5)⌉. ✓ (text: "−0.07i + O(1)").
2. O§3.1 interval length p^i/R^m > 1 (PR 204 A (c)): exponent 1 − (15/2)/100 = 37/40 > 0. ✓ **Not listed in §4 (G1).**
3. O§3.2 (1): (8p^(−i/20) + p^(l−m))^(1/2) ≤ p^(−i/400) for i ≥ 160,600: independent of R. ✓
4. O§3.3/§3.4: cost 1024^i, ε_i = p^(−i/1000), N* = #tests ≤ Q + Q^800 + Q^801 ≤ 3p^(12015/2) = p^(O(1)). ✓
5. O§4 (v, t) = (800, 80): p^800/(Qb^80) ≥ p^(800 − 15/2 − 680) = p^(225/2); (80, 8): ≥ p^(80 − 15/2 − 68) = p^(9/2)
   (C4.36: p^153, p^9). "≤ 3/b^t" needs X = p^v/(Qb^t) with 2X ≥ 1 + 3/b^t: ✓. Next-digit bound for v ≥ 9:
   (p^(v−1)/Q + 1)/(p^v/Q − 1) with p^8/Q ≥ p^(1/2): = (1/p)(1 + O(p^(−1/2))) = O(1/p). ✓ (C4.36 had p^(v−1)/R ≥ p.)
   Last-offset error O(Q/p^800). ✓ The three collision cases (top 80; top 8 × below top 80, conditioning on the bottom
   720; earlier pairs sequentially) are C4.36's, unchanged.
6. O§5 drift: hit probability O(1/(Qp)) = O(1/b) since b = pQ exactly; density 3^1600 and (λ/(λ−Δ))^1600 depend on n₀
   only. ✓
7. O§6/§7: growth exp(O(s(1 + log p)/b)) = p^(O(1)) (s/b = 1/10); mass loss p^(O(1))e^(−p^(1/4)/10) + 2ε_(i−1) per step
   over ≤ s ≤ p^9 steps → 0. ✓
**The cap:** C4.36's measure kills at k_c > ⌊p/2⌋ (mass lost only there, PR 204 A (c)/(f), B (b)), so its retained
support satisfies (3) for every bin including bin 0 (whose zero letter is excluded). "Before dropping the cap" is the
right object; (7) |S| ≥ p^(s−1)/(2·9^s) follows from ν_s1 ≥ 1/2 and weights ≤ 9^s (4^s in fact). ✓
**Conclusion (d):** every place where the size of R enters C4.36's proof that the two PR 204 reports, PR 206 referee A and
I could find is re-derived and holds at Q ≤ p^(15/2) with C4.36's own block sizes. All other steps are C4.36's, with
unchanged constants (they depend on n₀ = 800 only), checked twice in PR 204. What remains unverified by anyone except by
this reading: that there is no further use of R ≤ p⁷ in C4.36 §5–§6 (neither PR 204 referee was asked to look for one;
PR 206 referee A looked and found none; PR 206 referee B did not re-derive §4–§6 at the new constants).

## (e) §5, Input 2 on every translate [re-derived]

- **The grid.** x ≡ p^sh (mod p^(2s)), x ≡ r (mod b−1), gcd(p^(2s), b−1) = 1: x = x₀ + (b−1)p^(2s)j, so
  x/B = (j + ξ)/N with N = B/((b−1)p^(2s)) (the same N as C4.38) and ξ = x₀/((b−1)p^(2s)) ∈ [0, 1). Every nonnegative
  solution is p^sh + p^(2s)t, t ≥ 0 (p^sh < p^(2s)). ✓
- **Which statement allows an arbitrary shift:** TRANSFER §1 (`paired-heads/TRANSFER.md` line 14: "t = (j+ξ)/N for
  integer j, arbitrary 0 ≤ ξ < 1 and real N > 0", conclusion "uniformly in all other parameters"). Both PR 206 referees
  re-derived TRANSFER §1–§4 as stated and called it uniform in ξ (A: (f); B: (b)/(f)), but applied it only at
  ξ ∈ (1/(b−1))ℤ. ξ occurs nowhere else in TRANSFER (one occurrence in the file); its estimates are exponential sums over
  integer j of phases in t = (j + ξ)/N (Kusmin–Landau, second-derivative test, counts Nw + O(1) per interval, the shift
  by H grid steps), all invariant under a shift of the summation variable. So the arbitrary-ξ form is the stated,
  refereed form; no new estimate is needed.
- **C4.38's uniform start (its §2) survives:** it is a continuum statement for every Z with z ≥ 7s; at fixed depth T the
  event is a union of O(b^T) t-intervals (monotone powers), each hit by its length·N + O(1) grid points for every ξ:
  error O(b^T/N), uniform in ξ (PR 208 A (c) says the same). Band and alphabet changes are those of C4.38 §3, checked
  there; p_i ≥ (z − 2s + 1)/b per factor > 1/2, so p_i ≥ 4^(−i) through s. ✓
- **Hypotheses of C4.38:** b = pQ ≥ p^(8+δ) ⇒ p ≤ b^(1/(8+δ)) = b^(1/8−ε); gcd(p, Q) = 1; P = p ≥ 3; N ≥ b^((3/4+2ε)s − 1)
  ≥ b^((3/4+ε)s) once εs ≥ 1; c = 1/4 − ε/2, γ = ε/51 satisfy 100γ < min(c, 1 − 4c) and 1 − c + 6γ < 3/4 + ε (exact at
  δ = 1/4, 1/10, 1/100: ε = 1/264, 1/648, 1/6408). This is why Q ≥ p^(7+δ): C4.36 as recorded (R ≤ p⁷ ⇒ p ≥ b^(1/8))
  and C4.38 (p ≤ b^(1/8−ε)) have DISJOINT ranges; the extension of (d) is what makes them meet.
- **Alphabet and order:** h is fixed first (by the suffix count alone), then the label (E, W, residue), then
  Z = [0, b) ∖ (E ∪ W), |E ∪ W| ≤ 2s + s, z ≥ 7s; C4.38's lower bound c_δ·p(z) is uniform in Z, residue and ξ, so it
  costs nothing that Z depends on h and η. No union over alphabets, no averaging over h. (7s)_(2s)/b^(2s) ≥ 4^(−s): exact
  for s < 400 and per factor (≥ 5s/10s) in general. L = ⌊c_δN4^(−s)⌋ > 0 for large b. ✓
- "Averaging over h gives no lower bound at h = 0": correct and respected; item 9 (V at h = 0) is untouched.

## (f) §6, size; §7 and the scripts

(6): |Y| ≥ |S|k^s/(p^s·b·4^b) ≥ p^s/(2pb·(9·2·4^10)^s) = p^s·e^(−16.76s)/(2pb), and 2pb = e^(O(log p)) = e^(o(s)):
|Y| ≥ p^s·exp(−O(s)). |X| ≥ L/2^b ≥ c_δN·4^(−s)·2^(−10s) − 1: (1) holds. §6's base choice: the least multiple of 10 at
or above p^(7+δ), else the next (p cannot divide two multiples of 10 differing by 10 when p > 10): b = pQ, 10 | b,
Q ≤ p^(7+δ) + 20 ≤ p^(15/2). ✓ §7: the two examples recomputed with my code (b = 30: E = 24,4,2,18,27,7; translated
window 8,9,6; unshifted 2,14,8; b = 40: unshifted window contains 30 ∈ E): both pairs pass, both h = 0 pairs fail.
`check.py`'s counts (40/43, 136/158) reproduced. No claim rests on the script.

## Gaps and slips (in order of weight; none changes a conclusion)

- **G1** §4 omits one range-dependent place of O§3.1, the box interval length p^i/Q^m > 1; it holds (exponent 37/40).
- **G2** §4's audit is complete only relative to the list of range-dependent places; that list comes from PR 206
  referee A and this reading, not from a full re-derivation of C4.36 §5–§6 at Q ≤ p^(15/2) (see "Inputs").
- S1 §4 "(4p^(−i/20) + p^(l−m))^(1/2)": the factor is 8 (PR 204 A slip 3), immaterial.
- S2 §4 weights "≤ 9^i": 4^i holds (PR 204 B G3); the count could be p^(s−1)/(2·4^s).
- S3 `prefixCount` demands rows at every h < p^s; only the selected h is used. Harmless (Input 2 gives all h).

## Inputs: what they rest on that no report has verified

- **Input 1:** C4.36's proof at Q ∈ (p⁷, p^(15/2)] (no C4.36 or C4.37 report covers it; PR 206's general-A form is
  outline-checked). Verified now: the range-dependent places, by PR 214 §4 and by this report. Not verified by anyone:
  the absence of any other use of R ≤ p⁷ in C4.36 §5–§6 beyond PR 206 referee A's search and mine.
- **Input 2:** nothing beyond what C4.38 already rests on (TRANSFER (5) of C4.37, re-derived by both PR 206 referees;
  band/alphabet changes by both PR 208 referees), except the use of TRANSFER at an offset ξ outside (1/(b−1))ℤ, which is
  the form TRANSFER states and which its referees re-derived, but never applied; ξ enters none of its estimates.

## The record

**May state:** "For every fixed 0 < κ < 1/8 there are infinitely many bases b = pQ (p a large prime, Q the least multiple
of 10 not divisible by p at or above p^(7+δ), 1/(8+δ) > κ, δ ≤ 1/4; threshold ineffective) with a single-mask all-pass
rectangle on valid lists (one common-mask set, one low set, one window set, opposite residues, pairwise disjoint sets),
both sides ≥ b^(κs); hence (b) and (Q) of item 1 hold — conditional on (i) the proof of C4.36 run at cofactors up to
p^(15/2) with its own block sizes (written in PR 214 §4; range-dependent places re-derived by referee A of PR 214) and
(ii) C4.38's prefix count on a translated grid (conditional on C4.37's TRANSFER)." Level: written, contributed; read
line by line by referee A (this report), referee B pending; window identity, (5) and the whole finite implication
`from_counts` in Lean (compile: separate report).
**Must not state:** (b) or (Q) proved unconditionally or "settled"; anything on V at h = 0 or a lower bound for V (item 9
stays open); (X) (item 8 unchanged); conjecture 4 (an all-pass rectangle contradicts nothing, C4.22); Proposition E, a
sampler, a fast construction or an OV reduction; an explicit base or threshold; that C4.36 as recorded or its referees
covered Q > p⁷; that §4–§6 are in Lean.
**Item changes (if B concurs):** item 1 (b) and (Q): from open to "conditional on the two inputs above"; item 8, item 9:
unchanged; route to Proposition E: the translated progression is a new family in which the window is movable by one
shared parameter; no sampler.

## What I re-derived, what I only read

Re-derived: §1–§3 and §5–§6 in full; (4), the digit step and (5) (also tested); every inequality of §4 where the range
enters; `from_counts`, `passes`, `columns`, `label_count`, `bucket`, `window`, `step`, `children`, `count`,
`through_window` in ordinary mathematics. Only read (cited, relying on the PR 204/206/208/210 reports): C4.36's
Fourier, line, separation, pattern, drift and potential arguments themselves; TRANSFER's estimates; C4.38's start and
count; Lean tactic closure. Not done: Lean compile (separate agent).

## Rule notes (my slips)

One foreground run on the second machine (under a minute), after a busy count of 0 read in its own call; the hard
memory cap was refused there and only the script's RSS check bounded it. Two Python edits of my own script on ivory
(niced, idle I/O, `timeout 20`, under a second). Nothing written under /tmp; no plan file written. Nothing of mine left
running on ivory or on the second machine (checked 03:32 UTC).
