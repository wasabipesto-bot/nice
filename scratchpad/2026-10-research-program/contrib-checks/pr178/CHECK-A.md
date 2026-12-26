# PR 178 (twisted-slopes), referee A

State: 2026-12-26 13:46 UTC final. Verdicts: (1) proved as stated conditional on 176 §1–§3; §5 proved as stated given (1); no gap. Tests: t1 eight finite lemma tests, 0 failures. t2 (averages over A_b) gave NO data: my script crashed at b = 5 (empty A_b, division by zero, no guard); no average against the trivial bound was measured. Nothing of mine runs on the M4.

Contribution read with `git show origin/main:contrib/lumen/twisted-slopes/{NOTES.md,Twist.lean,check.py,reproduce.sh}`
(public repository at ab93406b; the cited 176 commit 7f275a52 has `local-slopes/NOTES.md` identical to origin/main).
All 358 lines of NOTES.md read line by line; 176's NOTES.md §1–§3 read where cited. Contributed scripts not run. Lean
not compiled by me. My files: `pr178/A/` (programs `t1_lemmas.py`, `t2_averages.py`, outputs `t1_out.txt`, `t2_out.txt`).

## Verdict

- **No gap and no counterexample found.**
- **(1) (the twisted estimate): PROVED AS STATED, conditional on the elementary lemmas of 176 listed below** (all of
  them in 176 §1–§3; none from 176 §4, the "many active positions at the bottom" case under the heaviest suspicion).
  Every exponent and constant of §2–§4 was recomputed (list below); the slips found are harmless.
- **Digit consequence (§5): PROVED AS STATED given (1)**, read exactly: arbitrary single-digit factors (|f| ≤ 1) at any
  ≤ ηL/2 positions of n² and n³ together, bound N^(−η/3), η = η(τ) the unknown exponent of (1).

## The object and quantifiers (both referees' items (a), (b))

- L = ⌊(b+3)/5⌋ equals our ⌈b/5⌉ exactly when b ≢ 1 mod 5, so on every admissible base. A_b, I_b as ours (176 §1
  lines 67–81 restate our sieve n²(n+1) ≡ b(b−1)/2 mod b−1). The proof runs on one class mod b−1 of I_b; A_b is a
  union of such classes, so the passage back is an exact convex combination (no loss).
- Digits d_(L+j)(n³), 8k ≤ j < L: the middle cube block minus its lowest 8k ≤ .008L positions; units required at ≥ τL
  positions in [.01L,.99L] ⊂ [8k, L−1−4k] (b large); other c_j arbitrary integers. So every S ⊂ [.01L,.99L] of Lemma Q
  (O1) is covered, endpoints of [.01L,.99L] included; positions j < 8k (e.g. j = 0) cannot carry a phase.
- Every admissible base: prime powers, composite, even and odd. Evenness enters only in the fibre bound (two preimages
  of t ↦ 2ct+w mod b), which the text uses; nothing uses primality (the Weyl bound in (2) uses only a divisor bound).
- "The joint bounded weight at the two ends": W(n) = B(n mod T, ⌊n²/(NT²)⌋, ⌊n³/(N²T²)⌋), any |B| ≤ 1 — a joint
  function of the lowest k digits of n (hence of n², n³ mod T) and of the top L−2k positions (padded) of n² (positions
  L+2k..2L−1) and of n³ (positions 2L+2k..3L−1). Confirmed.
- Passages: (i) translation n → n+dr, d = (b−1)T, 0 ≤ r < T^(1/4): preserves the class mod b−1 and n mod T, endpoint
  loss O(T^(1.25)/|I|); (ii) the end weight frozen at cost T^(−3/4+o(1)) (≤ (1+N/T²) jumps × (1+dR) starts, each jump's
  starts an interval, so the proportion is the same among class members); (iii) the cube argument replaced by x + rα,
  α = 3d(n/N)² the ACTUAL slope, discarded terms ≤ 3d²(2R)²/T⁸ + … = T^(−5.5+o(1)) grid units, exceptions by the
  boundary estimate at shifts |w| ≤ d(R+H) ≤ T²; (iv) Fejér smoothing at order QT^(1/20), error T^(−3/100) off the
  T^(−1/50)/2Q-neighbourhoods; (v) §3 returns to actual integer samples. No model slope and no smoothed root weight.
- Quantifiers: τ fixed first; λ, k, T depend on τ and b only; η = η(τ) and the threshold b₀(τ) come from the standard
  compactness argument (if no η works, take η_m = 1/m and b_m → ∞; then N^(−1/m) = T^(−O_τ(1)/m) = T^(−o(1)) since
  N = T^(L/k), L/k = O(1/λ)). Every bound used is uniform in P, B, the c_j and the class, so "sufficiently large" is
  uniform over all of them. Units: N^(−η) against trivial 1 and square-root cancellation |A_b|^(−1/2) = N^(−1/2+o(1)).

## What of 176 is used (178 cites 176 at 7f275a52; identical to origin/main)

| 176 item (NOTES.md lines) | used in 178 at | inside what 176 states? |
|---|---|---|
| §1 root measure: I_b an interval in [N/b,N), classes of size NT^(−o(1)) (65–83) | 70–72 | yes; spot-checked by t2 |
| §1 conventions, compactness, (C log b)^L = T^(o(1)) (85–97) | 84–87 | yes; re-derived |
| boundary estimate (2), stated for P = N, NT, |w| ≤ T^102 (101–126) | 74–83, 105, 129–130 | **no: used at P = NT⁸**; the proof was re-run by me (below): valid |
| translation estimate (128–129), van der Corput (3) interval form (130–138) | 73, 91, 109 | yes; re-derived |
| Fejér smoothing (140–146) | 125–130 | yes, with Q = N/T⁸; re-derived |
| digit Fourier estimate, common majorant, tail factor (148–172) | 139–143, 304–309 | yes; re-derived and tested (t1 d, e) |
| §2 "Carries and Fourier centers", A_i = 2c(w_i+δ_i) (213–243) | 124–147 | yes, with L−8k digits; re-derived, tested (t1 c) |
| linear recurrence (9) (318–328) | 185–189 | yes: interval size T^6.6..T^(6.65+o(1)), Δ = T^(−1/5); proof re-derived |
| large incomplete sums (11) (342–357) | 159–162 | yes: P = R = T^(1/4); proof read, standard |

Not used: 176 §2's four-corner count (178 §4 redoes and extends it), 176 §4 and later (four differences). Consequence
worth recording: (1) with P = 0, B = 1 is pure Lemma Q for every S ⊂ [.01L,.99L], so (O1) on that range rests on the
same elementary argument (176 case 1 already covers it, since S ∩ [0,k) = ∅ there) and NOT on 176 §4.

The (2) at P = NT⁸, re-derived: S_j = Σ_(n≤N) e(jn³/P), 1 ≤ j < T^(1/50)/4, q = P/gcd(P,6j) ∈ [NT⁷/6, NT⁸] (the
text's lower bound N/(6T) is weaker and true). Two Weyl steps: |S_j|⁴ ≪ N³ + N·Σ_(h,l≤N) min(N, 1/‖6jhl/P‖); hl ≤ N²
has d(m) = T^(o(1)) representations (d(m) ≤ exp(O(log m/log log m)), log m = O(L log b), T = b^k, k ≍ λL); complete
periods give |S_j|⁴/N⁴ ≪ T^(o(1))(1/N + 1/q + q/N³ + log terms) ≤ T^(−990) as stated, so |S_j|/N ≤ T^(−247), and the
Fejér-kernel step gives Pr(‖(n+w)³/(NT⁸)‖ ≤ T^(−1/50)) ≤ T^(−1/50+o(1)) on [1, N+T²], then on the class (size NT^(−o(1))).
This is the Weyl exponent 1/4 at q ≤ NT⁸ ≪ N², no improvement (EX.11 untouched).

## Section by section: re-derived (R) or only read (r)

- §1 statement: R (definitions against ours; implications e^(−Kb), W's positions, scope sentences).
- §2: R entirely. Linear coefficient in r (line 158) = mα + 6p₃d²hn + 3p₃d³h² + 2p₂d²h, quadratic 3p₃d³h (by hand, t1 b,
  and Lean `shift`). (4): hqmα = qm(j+t) ≡ qmt mod 1 as m ∈ ℤ, γ = 6qp₃d²h², β = qh(3p₃d³h² + 2p₂d²h); tolerance
  h·T^(o(1))/R = T^(1/20−1/4) = T^(−1/5); W₀ = 3dh = T^(21/20+o(1)) needs h ≥ T^(1/20−o(1)), which the pigeonhole gives.
  Majorant mass 2^(L−8k+1)·(C log 2b)^L·O(log T) = T^(o(1)); pigeonholing the indices before averaging in n is legitimate
  (Σ M_c a_c ≥ ε, Σ M_c ≤ S, a_c ≤ 1 ⇒ max a_c ≥ ε/S).
- §3: R. Subcell count T^(21/20)·Q·T^(3/10) = NT^(−6.65); variation of qm(t)t per subcell T^(o(1))·QT^(1/20)/(QT^(3/10))
  = T^(−1/4); discarded mass ≤ NT^(−6.65)·T^(6.6) = NT^(−0.05); (9) with P ∈ [T^6.6, T^(6.65+o(1))], Δ = T^(−1/5):
  ‖vγ‖ ≤ T^(−6.8+o(1)); A = N·(signed vγ), |A| ≤ NT^(−6.8) = QT^(1.2) (uses n ∈ ℤ, before interpolation: correct order);
  n/N = z_j(t) exactly. (5): z' ∈ [1/(2W₀), b/(2W₀)], |z''| ∈ [1/(4W₀²), b³/(4W₀²)]. Subcell variation of Az:
  QT^(1.2)·T^(−1.05)/(QT^(0.3)) = T^(−0.15) < T^(−0.13)/2 eventually. Spacing of samples 2W₀/(bN) (text: W₀/(bN), weaker,
  harmless); clipped samples ≤ bN/(QT^(0.3)) + 2W₀ (text omits +2W₀; both are T^(7.7+o(1)) = o(N/T)); hits per branch
  ≤ O(bN/W₀)|E_j| since each subcell holds ≫ 1 samples; ≤ W₀+1 branches ⇒ some |E_j| ≥ T^(−o(1))/b.
- §4: R. Cross terms: b^(i₁−i₀)V(Y)X/D ∈ ℤ when i₁−i₀ ≥ ℓ; the other is (7); unmixed terms, lQt (linear in t) and the
  frozen parts cancel in the mixed difference. (8): the four arguments are a, a+x, a+y, a+x+y, Δ = xy·g''(ξ) on
  [a, a+x+y] ⊂ I_j. Small case: i₀ ≥ 4k, i₁ = i₀+ℓ ⇒ |AΔz| ≤ T^(3−2.10−8+o(1)) = T^(−7.1); 4T^(−0.13) + T^(−7) < D^(−2)
  = T^(−0.04) ⇒ D² | p(U−U′)(Y−Y′); unavailable positions 8k + 4k + 2ℓ ≤ 12.04λL ≤ 0.1204τL < τL/2; pigeonhole over
  first blocks gives one with ≥ τℓ/2 units; P(U = U′) ≤ (2/b)^(τℓ/2) = T^(−τ/100+o(1)) (U = U′ iff every output digit
  agrees); otherwise modulus D²/gcd(D², p(U−U′)) > D/p, count ≤ p+1 (t1 g). Large case: i₀ = ⌊0.3k⌋,
  i₁ = ⌊log_b|A| − 2.35k⌋: at |A| = T³, i₁ − i₀ = 0.35k − O(1) ≥ ℓ; at |A| = QT^(1.2+o(1)), i₁ + ℓ ≤ L − 8k − 1.13k;
  |(7)| ≤ pD·b^(i₀−i₁) ≤ T^(−0.33+o(1)); |A|b^(−i₀−i₁) ∈ [T^2.05, b²T^2.05]; so |AΔz| ∈ [T^(−0.09−o(1)), T^(−0.05+o(1))]
  with |X−X′||Y−Y′|/D² ∈ [D^(−2), 1). Both inequalities hold at both ends of the range, uniformly (the window does not
  depend on |A| because i₁ moves with |A|): T^(−0.09−o(1)) − T^(−0.33) > 4T^(−0.13) and T^(−0.05+o(1)) + T^(−0.33) +
  4T^(−0.13) < 1. The two ranges |A| ≤ T³ and T³ < |A| ≤ QT^(1.2+o(1)) meet; there is no middle range. Box inequality
  E[f f f f] ≥ (Ef)⁴ (t1 h); four-hit probabilities T^(−τ/100+o(1)) + (1+p)/D and 2/D; |E_j| ≤ T^(−c(τ)), contradiction.
- §5: R. Fourier coefficient of Φ(u) = ∏_(i∈J) φ_i(d_i(u)) on ℤ/b^w factorises over digits; summing over the digits of
  the frequency gives Σ_a|Φ̂(a)| ≤ ∏_i Σ_(m<b) sup_t |(1/b)Σ_x φ_i(x)e(−(m+t)x/b)| (our W(φ_i) of `EX/CONDITIONAL.md` §0),
  ≤ b for a free factor, ≤ C log 2b for an unused digit (t1 e: no violation; unused cost 2.33..2.93 at b = 3..7). Over
  2L + 3L digits: b^u·T^(o(1)). Each term adds an/N² + a′n³/N³ to P; (1) applies termwise.
- §6 and the Lean file: r (statements compared below). check.py and reproduce.sh: r, not run.

## §5 against the ℓ¹ budget (the item to look at hardest)

What is expanded: the digit functions of n² and n³ at the extra positions, as functions of n² mod b^(2L) and n³ mod
b^(3L) (not polynomials in n; their additive characters e(an²/N²), e(a′n³/N³) are). The text charges b per free factor
(cruder than the √b of a single digit's ℓ¹ mass on ℤ/b, because the shift t of the neighbouring digits is taken in sup),
and C log 2b per unused digit; the factor L of the per-digit expansion is avoided by grouping. Budget: u free factors
cost b^u = N^(u/L); with u ≤ ηL/2 this is N^(η/2) against the saving N^(−η): inside the budget, and the text says so
(lines 41–42, 309–321). So the "fixed positive fraction" is η(τ)/2 of L positions with η not computed (from the proof's
shape it is tiny, of order τ·λ times small constants); it is NOT a fraction one may choose, and it is the reason this is
a part of (O2), as the text itself says (lines 50–57).

## Against the recorded obstructions (item (c)) and the kill rules (item (d))

- EX.5 (P5) and EX.10: avoided, not contradicted. There is ONE van der Corput step in n (in the translation index r,
  shifts < T^(1/20)); the cube's quadratic term in r is invisible on the grid of positions ≥ L+8k (T^(−5.5) cells), so no
  twisted box 6rs′n arises. The second "difference" is a box in two digit blocks of t, driven by the exact curvature of
  z_j = √((j+t)/W₀) (identity checked: t1 a, Lean `curvature`).
- EX.11: no improvement of the cubic Weyl exponent is used; the only Weyl bound is the 1/4-exponent bound in (2) at
  modulus ≤ NT⁸; the uniform W(θ) is not used. Corollary D′ concerns positional bookkeeping of Weyl sums, which this
  argument does not do: no contradiction.
- Kill rules of issue 177, each met: arbitrary real twist incl. near-rational (γ, β arbitrary, A of any size); actual
  interval and sieve (classes of I_b, exact); units, carries, even bases (carry patterns, two preimages); discrete slope
  spacing before any continuous step (§3: γ reduced on integer samples, subcells and spacing); a fixed positive fraction
  of free factors in a range not reached by EX.6 (|S| up to .98L with ηL/2 free factors); no claim of full O2 or H1.

## Slips (none affects the result)

1. Line 82: "N/(6T) ≤ q" — true q ≥ NT⁷/6 (stronger). 2. Line 212: spacing is ≥ 2W₀/(bN). 3. Line 215: clipped count
omits + 2W₀ (still o(N/T)). 4. Line 258: T^(3−2.10−8) = T^(−7.1), written later as T^(−7) (weaker, fine). 5. Line 74–83:
the boundary estimate is used outside 176's stated P ∈ {N, NT}; "the same proof" is correct but should say so as a new
instance (done above). 6. Line 15: L = ⌊(b+3)/5⌋ differs from ⌈b/5⌉ at b ≡ 1 mod 5 (not admissible; harmless).

## Data (all on the M4, own code from the definitions)

t1 (finite lemmas; `A/t1_out.txt`): curvature identity residual 1e−62 in 80-digit arithmetic, mixed difference negative
and inside xy·[min,max]|z''| in 2000/2000; twist identity exact 2000/2000; carry linearisation of G_t exact 27,000/27,000
(b = 2..12, arbitrary c, incoming carry); digit Fourier factorisation to 1e−14, majorant constant C = 1.96; §5 mass ≤
product of costs, 15/15, ratios 0.06–0.33; fibre bound 0 failures b < 80; class count ≤ p+1 always (max 0.75(p+1));
box inequality 300/300.

t2 (averages over A_b; `A/t2_out.txt`): NO DATA. The run ended with exit 1 at its first base, b = 5: A_b is empty there and my
script divided by |A_b| without a guard (my slip). No pure or twisted average was measured; not re-run. It could not have
changed a verdict (k = 0 at every computable base).

Cannot be tested: (1) itself. At every computable base k = ⌊λL⌋ = 0 (λ ≤ 1/1000 needs L ≥ 1000), so T = 1 and (1) is
vacuous there; the asymptotic steps (pigeonholes at T^(o(1)), (9), (11)) have no finite form at test scale.

## Lean (`Twist.lean`, read, not compiled by me)

Scan: the only hits are the four `#print axioms` commands (lines 64–67); no sorry, admit, axiom declaration,
native_decide, #eval, IO, unsafe, extern, macro or opaque. It proves four ingredients only: `shift` (the twist
difference as a polynomial in r, = line 158), `curvature` (the cleared mixed-difference identity of §6, for any reals
satisfying the four square relations; no positivity or bounds), `mixed` (the integer block cross-term identity behind
(7)), `impossible` (no integer within t of a+b if t+|b| < |a| and |a|+|b|+t < 1, the large-case exclusion). None of the
estimates (2)–(8), the pigeonholes, or (1) is in Lean. The import `Mathlib.Basic.Real.Basic` is the name 13 other files
of the repository use; whether it resolves at the pinned Mathlib is for the compile report.

## The record

May state: "Contributed (pull request 178, refereed once, in writing; four algebraic ingredients in Lean): for fixed
τ > 0 there is η(τ) > 0 such that for every sufficiently large admissible base (threshold not computed), every class
mod b−1 of I_b and A_b, all integers c_j (8k ≤ j < L) that are units at ≥ τL positions in [.01L,.99L], every real
polynomial P of degree ≤ 3 and every |B| ≤ 1 of (n mod T, ⌊n²/(NT²)⌋, ⌊n³/(N²T²)⌋) (T = b^⌊λL⌋), the average (1) is
at most N^(−η); with arbitrary single-digit factors at any ηL/2 further positions of n², n³ it is at most N^(−η/3).
Conditional on the elementary lemmas of 176 §1–§3 (not on 176 §4)."
Must not state: H1, full (O2), Lemma Q with arbitrary factors at all other positions, anything on existence or
listing, a value of η or of the threshold, a fraction of free positions other than ηL/2 with η unknown, or that the
result is independent of 176's lemmas.
