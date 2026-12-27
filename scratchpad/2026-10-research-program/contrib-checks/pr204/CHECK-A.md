# PR 204 (`contrib/lumen/offset-words/`), referee A: line-by-line check

Written 2026-12-27 (report started 17:26 UTC by `date -u`). Files: `contrib-checks/pr204/A/` (`FIRST.md`, `check_a.py`,
`check_a.out`). Lean not compiled by me. The other referee's files not read. Nothing run on the second machine.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** I found no failing step and no counterexample. Every inequality between
explicit quantities that the proof uses was recomputed (exactly where it is a finite statement; by hand, with the
exponents written out, where it is asymptotic). The compressed steps (§3.1 per-box accounting, the constant in (1),
the dependence of the constants on n = 800, the size of the threshold) are filled below; none changes the statement.
The threshold p₀ is ineffective and astronomically large (§(e) below); the statement claims no explicit threshold.

**Recordable statement.** For every sufficiently large prime p (threshold not effective) and every integer R prime to
p with p⁶ ≤ R ≤ p⁷, with b = pR, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋: at least p^(s−1)/(2·9^s) classes η mod p^s, p ∤ η, have
the s low base-b digits of y² and of y³ (y = R^s·η) 2s pairwise distinct nonzero digits. Hence (Y0) of `W3/C4-AP.md`
§1.1 holds at infinitely many TZ3 bases b = p·2^α·5^γ (P₁ = p ≈ b^(2/15) < b^(1/6), P₂ = 2^α ≥ p⁴ minimal, Q = 5^γ ≥
p^(5/2) minimal), with both size exponents of §2.2 positive (coefficients → 1/30 and 1/60). Level: written proof, read
line by line by referee A (referee B pending); the Lean files carry only the local lemmas listed in (i).
**Must not be stated:** anything on (X), an all-pass rectangle, (Q), (b), P = 3 (item 8), conjecture 4, an explicit
p₀, or that the theorem is formalised. Open list 1(b): the suffix side (Y0) is answered for this family of bases;
(X) stays open, so Theorem TZ still gives nothing unconditionally. Item 8 (P = 3) stays open.

## Per point

**(a) Statement.** Matches (Y0) (P = p ≥ 3, gcd(P, R) = 1, η prime to P, y = R^s η, the s lowest digits of y², y³,
2s pairwise distinct nonzero). The 2s digits depend only on η mod p^s (y^k ≡ 0 mod R^s, ≡ (R^sη)^k mod p^s; CRT),
and §2's words V_{k,s}(y) with η = R^(−s)y are exactly these (`check_a.py` crt: 5,596 cases, also consistency on
truncation). The proof works on the p^(s−1) roots y ≡ 2 (mod p), a fixed fraction 1/(p−1) of the units: allowed.
Plausibility re-derived: random-digit model P(2s distinct nonzero) ≈ exp(b∫₀^{1/5}ln(1−x)dx) = exp(−0.0215 b) ≈
e^(−0.215 s); claimed fraction 1/(2p·9^s) ≈ e^(−2.197 s): far below. Per level p lifts, each moving both new letters
bijectively inside their (fixed) offset classes; available fraction λ ≥ 3/4 per letter, so ≈ λ² ≥ 9/16 of the lifts
survive per level, against the 1/9 the bound spends: consistent. (Observation: F_c(k) ≤ 2^k for k ≤ ⌊p/2⌋, checked
exactly for p < 400 and true in general since each factor p/(m_c−j) ≤ 2p/(p+1); so 4^s could replace 9^s.)

**(b) §2, measure on prefixes.** Re-derived: the level-l letter is c + R·a with c fixed by lower digits and
a ≡ R^(−(l+1))(y^k − V_{k,l} − b^l c)/p^l (mod p), slope R^(−(l+1))·k·y^(k−1) in the new root digit t; the two new
letters coincide only if same offset and t on a line of slope ∝ y(2−3y) ≡ −8 at y ≡ 2: nonzero for p odd. Exclusions
≤ 2(2l+1)+1 = 4l+3 (exhaustive: p = 11, 13, R = 3/4, levels 1–2, worst 7 and 6, bound holds). Level 0: 4 ≢ 8 mod p.
Weights F_c(k) = p^k/(m_c)_k ≥ 1, so ν_i1 ∈ [1 − O(d²/p), 1 + O(d²/p)], d²/p ≈ p^(−1/5). Mass: what §7 needs is
ν_s1 ≥ 1 − o(1); weights ≤ 3^(2s) (indeed ≤ 4^s). Sound.

**(c) §3, projection.** *§3.1* re-derived. Box W_k = w ⟺ X_k := R^(−i)y^k mod p^i lies in an interval of length
p^r/R^m = N/b^m (≥ p^(0.99i−0.07i) > 1). Phase average over y ↦ y + p^⌈i/2⌉t (preserves a since ⌈i/2⌉ ≥ m; quadratic
terms vanish as 2⌈i/2⌉ ≥ i) is ≤ P(p^(⌊i/2⌋−g) | y(2u′+3v′y)) ≤ p^(m−⌊i/2⌋+D) (one unit class mod p^(⌊i/2⌋−g), and
⌊i/2⌋−g > i/4 − 1 > m); none if p | v′ (p ∤ 6). `check_a.py`: 32,640 primitive pairs at p^k = 25, 49, 121, 13, 125:
at most one unit root, none when p | v. Fourier mass: Σ_u|ĉ_u| = O(log N); over nonzero multiples of p^D, O(p^(−D)log N).
Sum over b^(2m) ≤ p^(16m) boxes: exponent 16/100 + 1/100 − 1/2 + 1/4 = −2/25 < −1/20 (the both-divisible part gives
the smaller b^m p^(−D) + b^(2m)p^(−2D)); log² N = (i ln p)² is absorbed for i ≥ d. Sound. *§3.2* re-derived: with
y = x + p^r z, V(y) − V(x) ≡ 0 mod R^i and ≡ k x^(k−1)p^r z mod p^i (2r ≥ i), so it is b^r·Δ′ and the top word moves
by R^m·(R^(−i)k a^(k−1)z mod p^m) mod b^m, floors included (exhaustive 17,988 cases, 0 failures; mutant 2r < i:
9,116 of 11,052 fail, as it must). T = b^(m−l)R^l ℤ = p^(m−l)R^m ℤ: characters invariant iff p^l | ξ₂, ξ₃; a character
in the support of φ − Π_lφ is constant on the line iff 2ξ₂′ + 3aξ₃′ ≡ 0 mod p^(m−g), g < l: probability ≤ p^(1−m+g)
≤ p^(l−m). Then (1) is ≤ (p^(l−m) + 8p^(−i/20))^(1/2) (slip: the text's "4p^(−i/20)" should be 2·4·TV if §3.1 is an L¹
sum; immaterial). (1) ≤ p^(−i/400) once ⌊i/100⌋ − 801 ≥ i/200 + 2, i.e. i ≥ 160,600 (computed), true for i ≥ d when
p ≥ ~10¹³. *§3.3* re-derived: sign identity (all 2i letters distinct ⟺ lower distinct, upper distinct, disjoint;
P(lower all +, upper all −) = 4^(−i) iff disjoint); Z_c density positive (2Σ(3/16)^k = 6/13 < 1), E Z_c^k = 16^(−k)F_c(k)
for every k ≥ 0 including the cutoff; cost 4^i·16^(2i) = 1024^i. ε_i = p^(−i/1000) needs p^(1/400 − 1/1000) > 1024·(…),
i.e. log₂p > 20000/3, plus i ≥ d = p^(2/5) to absorb e^(2t), t = O(p^(1/4)), and N* = p^(O(1)): holds for large p.
*§3.4* re-derived: the top-l class mod R^l is fixed by the depth-j root (p a unit mod R); each next letter uniform
over the p letters of a forced bin with equal completions (`check_a.py` narrow/offset: 8,339 class–offset checks; the
weight-ratio/draw-mass identity: 6 parents, all exact). Mass is lost only at the cap; on D < 1/10 never. Coprimality:
the argument uses gcd(p, R) = 1 and p ∤ 6 only; R even and 5 | R (as §8 needs) are allowed. Sound.

**(d) §4, patterns.** The slot's offset is a function of the n previous letters of its word; its law under
depletion is not uniform a priori, so §5.1 needs the narrow class (3) in the test family to control "previous n
letters available AND offset c". Count R + R^n + R^(n+1) ≤ 3R^801 ≤ 3p^5607: polynomial in p, L* = O(log p). The
O(1/p) estimates re-derived: ordinary words exactly 1/p per letter; narrow continuation ≥ 9 letters: (p^(v−1)/R+1)/
(p^v/R−1) = O(1/p) (p^v/R ≥ p²); top 80 of 800: p^800/(R·b^80) ≥ p^153, so ≤ 3/b^80 per string; top 8 after n−80:
p^80/(R b^8) ≥ p^9. All pairs of positions are covered (top-80 pairs by the first, pairs ending before n−8 by the
sequential bound, earlier × top-8 by the second). Sound.

**(e) §5, drift (first attack).** The proof does NOT sum an O(1/p) error over s levels: the per-level drift of every
δ_H is |E[JZ]| ≤ C(D + 1/p)/b, because a level changes H only if one of the two new letters hits the test tuple,
probability O(a/b); |Z| ≤ C/p is used only inside t²E[Z²] ≤ t²(C/p)E|Z| = O(t²/(pb)). Re-derived (5): density of the
first n pairs vs two ordinary words = ∏ p/|S_c^cur| ∈ λ_j^(−2n)(1+O(D+1/p)) on D < 1/10; P_ref(offset c) =
R^(−1)(1+O(R/p^n)) by (3); P_ref(both words distinct ⊂ S | offset c) = H_narrow(S)·H_ord(S) = λ_j^(2n) + O(D);
disjointness and avoidance of ≤ n letters O(1/p); last letter 1/|S_c^cur| (also for the cube letter in the same bin).
§5.2: E[H(S−) − H(S+)] = 2aH(S)/(bλ_j) + O((D+1/p)/b), λ_{i−1}^a − λ_i^a = 2aλ^(a−1)/b + O(b^(−2)). Sound. Summed over
s ≤ (b+3)/10 levels: the 1/p part gives t·s/(pb) ≤ t/(10p) → 0; the D part goes into the potential. **Uniform in the
level and in R**, with constants depending on n: (λ/(λ−D))^(2n) ≤ (0.75/0.65)^1600 ≈ e^229 and 3^(2n) = 3^1600 enter
C, so K ≥ C ≥ e^229, t_i ≤ e^(K/10)p^(1/4), and (t+t²)/p ≤ 1 needs roughly p ≥ e^(K/5): p₀ is at least of order exp(e^229/5). This is
the "sufficiently large" of §1; it is finite, not effective. λ_j ≥ 3/4 for b ≥ 12 (exact for 12 ≤ b < 10⁵; fails at
b = 7 only below 12).

**(f) §6, all tests at once.** (6) re-derived: drop the last pair's survival (f ≥ 0), expand e^(σtZ) − 1, move the
prefactor to depth j at cost O(t/p) (2n letters, O(1/p) each; λ change O(n²/b)); C independent of C* once
(t+t²)/p ≤ 1. (7) = Lean `charge` (hypotheses card ≤ e^L, e^x ≤ Σe^u: x = t·D is the max of the list ±tδ);
V_j((1+q)t_{j+1}) = V_j(t_j); C/b ≤ q; 2ε ≤ 1/b. (8) follows; the summation (W_i = A_i + Σ_{i+1−h ≤ k < i} B_k) is
Lean `delayed` (statement matches (8) with the index shifted by one). c·s = O(log p)·s/b ≤ O(log p)/10, so
max A_i ≤ p^(O(K)). "At least p/3 available": on retained prefixes k_c ≤ ⌊p/2⌋ gives ≥ (p−1)/2 − 2h ≥ p/3; a bin
that fills up needs |δ| ≥ 0.25 − O(1/p) on its type-1 test, and the weighted mass with D ≥ 1/10 is ≤ A_j e^(−t_j/10)
≤ p^(O(K))e^(−p^(1/4)/10). Cost: nothing beyond the threshold. Sound. (Real fluctuations of bin sizes are
~(log R/p)^(1/2) ≪ p^(−1/4), so the potential is not asked for more than is true.)

**(g) §7.** ν_i1 ≥ ν_{i−1}1 − ν_j[D ≥ 1/10] − 2ε_{i−1}, summed over ≤ s ≤ p⁸ levels: p^(8+O(K))e^(−p^(1/4)/10) +
Σ_{i>d}2p^(−(i−1)/1000) + O(p^(−1/5)) → 0. Count ≥ p^(s−1)(1−o(1))/9^s ≥ p^(s−1)/(2·9^s). η = R^(−s)y bijective on
units. Sound.

**(h) §8.** Exact checks for primes 11 ≤ p < 3000: R = P₂Q with R² ∈ [p¹³, 100p¹³), p⁶ ≤ R ≤ p⁷, gcd(p, R) = 1,
20 | b (p = 7 fails R ≤ p⁷; text says "eventually"). Pairwise coprime full prime-power parts, P₁ ≥ 3. π₁ → 2/15,
q₀ → 1/3; exponents re-derived from C4-AP's α₂ = s+O(1), a₀ = s/2+O(1), γ₂ = s/2+O(1), γ_Q = 3s/4+O(1):
s(q₀/2 − π₁) → s/30, s(1/6 − q₀/4 − π₁/2) → s/60 (exact fractions), π₁ = 2/15 < 1/6. The O(1/log p) corrections to
π₁, q₀ leave both coefficients positive for large p. What Theorem TZ consumes as (Y0) is one η prime to P₁ with E₀ =
2s distinct nonzero digits; Lemma TZ (b) then gives E(y) = E₀ on Y(η₀): exactly what §1 supplies. §8 correctly says
(X) is not touched. Sound.

**(i) Lean (read in full; not compiled by me).** Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit.
`unique`: p prime > 3, (u, v) not both divisible by p, a, b units with p^k | a(2u+3va), p^k | b(2u+3vb) ⇒ a ≡ b mod p^k
(the simple-root step of §3.1/§3.2). `subgroup`: (pR)^(m−l)R^l = p^(m−l)R^m. `continuation`/`offset`: for R prime to
p, w + b^r x ≡ w + b^r y mod R^(n+1) ⟺ x ≡ y mod R^(n−r+1) (offset: r = n, mod R). `lines`: the two quotient
congruences of §3.2 at depth r+m with m ≤ r from the CRT specifications and R^(r+m)c ≡ 1. `charge` = (7); `paired`:
0 ≤ x ≤ y ⇒ cosh x ≤ cosh y; `delayed` = §6.2. Not carried by any Lean statement: §3.1, (1), §3.3, §3.4's draw
identity, §4, §5 / (4), (6), §7, §8 — i.e. the whole analytic proof.

**(j) Script (read, not run).** Recomputed the counts: tree nodes 5⁴+7³+11³+5⁵+7⁴ = 7,825, lines 15,650; primitive pairs
(625−25)+(2401−49)+(121−1) = 3,072; next-offset 3⁵·3 + 4⁴·4 + 6⁴·6 = 9,529. "18 projected parents, 8 losing mass"
not recomputed (my own projection test uses other parameters: 6 parents, 6 losing mass, identity exact). No claim of
the proof rests on the script.

**(k)** Referee B's point; my own finite tests are listed above. None reaches the regime (p ≳ 2^6667 at least).

**(l) Kill rules of issue 203** (read with `gh issue view`, read only): joint distinctness and zero avoidance at the
pinned depth — met; no unconditioned heuristic — met; projection under the actual conditioning and weights with the
splitting cost — met (§3.3, cost 1024^i paid by p^(−i/400)); initial levels — met (§2); coprime hypotheses — met;
simultaneous error control to the final depth — met (§6–7); closure of pattern estimates — met (§4); exact tree
identities and negative controls (p = 3, short block) — present; P < b^(1/6) — met (2/15). Met as written.

## Gaps filled, observations, slips (in order of weight)

1. Threshold: constants of (4) are of size e^229 (from n = 800), so p₀ is of order exp(e^229) or more; finite and
   uniform in R and in the level, not effective. The statement's "sufficiently large" is honest; the record should
   say "for all sufficiently large p (ineffective)".
2. §3.2: (1) needs i ≥ 160,600 (and m > h needs i ≥ 80,200); covered by i ≥ d = ⌈p^(2/5)⌉ for p ≳ 10¹³; not said.
3. §3.1/§3.2 constant: "4p^(−i/20)" should carry the TV-vs-L¹ factor; immaterial.
4. §6.1 line "t_i ≤ e^K p^(1/4)": true; the sharper e^(K/10)p^(1/4) is what s ≤ b/10 gives.
5. Observations (not needed): R ≥ p⁶ is never used (only R ≤ p⁷, gcd(p, R) = 1, and b ≥ const·p); 9^s can be 4^s.

## What I recomputed / did not

Re-derived myself: §2, §3.1–3.4, §4, §5.1–5.2, (6)–(8), §6.2, §7, §8, the exponents and constants above.
`check_a.py` (own code; ivory, `timeout 20`, under 20 s): output in `check_a.out`. Not read: TL.6's notes and C4-QD's
Lemma D text (the facts used — the sign identity and the offset structure — I re-derived directly); C4-AP beyond §1.1,
§2.2–2.3; the referee report beyond §4. Not checked: nothing numerical in the regime (impossible).

## My slips / rule notes

`FIRST.md` was written after a first read of the whole `NOTES.md` (one read returned the file whole), not before.
Nothing run on the second machine; no process of mine left on ivory (checked). No plan file written.
