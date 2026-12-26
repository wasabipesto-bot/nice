# PR 182 (matched-digits): check by referee B

Written 2026-12-26 from 19:25 UTC (first note `B/FIRST.md`, from §1 only, written before §§2–6 were opened); report
finished after 19:35 UTC. Lean not compiled by me; Match.lean not read in full (only its theorem names). The
contributed `check.py` and `reproduce.sh` were read, not run. Referee A's files were not opened.

## Verdict

**Theorem (1): PROVED AS STATED**, conditional on the same elementary tools of 176 (`local-slopes`) §§1–3 on which
EX.19 is recorded as conditional (list below, §4), one of them used at a new modulus, which I re-derived. No gap,
no counterexample. Every step with a finite form was tested exactly (10 test families, about 5.8 million cases,
0 failures, all 18 mutants caught). Slips of the text: five, none of substance (§3). Nothing asymptotic is
confirmed by data, and at every computable base the statement is empty (g, ⌊κL⌋, τL ≤ 2).

## 1. The statement (item (a)), written before the proof

Quantifiers: ∀ δ ∈ (0,1), f ≥ 0, κ ≥ 0, τ > 0, σ with κ + f < σ ≤ δ, ∃ η > 0, b₀, ∀ admissible b ≥ b₀, ∀ class 𝓘
(or A_b), ∀ J ⊆ [⌈δL⌉, L) with |J| ≤ fL, ∀ integers c_j with ≥ τL units mod b outside J, ∀ |B| ≤ 1 on (E, C),
∀ real cubic P: |E_𝓘 B(E(n), C(n)) e(P(n) + b⁻¹Σ c_j d_{L+j}(n³)²)| ≤ N^(−η). η comes before J, c, B, P and the class.

- **At g = 0** (f = 0): with κ = 0, σ = δ, B ≡ 1, P = 0 it is EX.18 restricted to S ⊆ [δL, L): nothing new. With B and
  κ > 0 it is EX.19's first part in a different shape (band from δL with top cube data from (2 + σ)L, σ ≤ δ; EX.19
  needs band start ≥ 8λL against data from (2 + 2λ)L; here the top digits of n are also given). Consistent.
- **f > 0** is the new content: a lookup table on fL digits, f fixed before η (EX.19: ≤ ηL/2 single-digit factors).
- **Refutation** would be a sequence b → ∞ with choices making the average ≥ N^(−o(1)). The hypotheses are the
  necessary ones I could find: fibres of (E, C) on a class have ≥ N^(σ−κ−f−o(1)) points (κ + f < σ); a unit at J or
  a non-unit could be cancelled or be trivial. An adversary through P (e(n³/b^(L+j+1)) ≈ e(d_{L+j}/b)) only adds a
  linear digit term; the complete mean of e((c d² + k d)/b) is ≤ √(2/b), attained at b ≡ 0 mod 4, still a power.
- **Against the record:** nothing contradicts (1). EX.6's C1–C3 are sufficient conditions (weight budgets), not
  limits; EX.6's relation (R) concerns linear phases /(b − 1) over all digits, not of this form; EX.11 concerns
  Weyl sums. The worked examples meet the constraints: δ = .25, κ = 0, σ = .25, f = .20 < σ; band .75L, outside J
  ≥ .55L ≥ .54L, τ = .53 ✓; δ = .01, f = .009 < σ = .01 ✓; N^(−η) = exp(−ηb ln b/5) beats exp(−Kb) ✓.

## 2. The argument, re-derived from the definitions (items (b)–(f))

For each step: re-derived (R) by me, tested (T, with test number of §5), or only read.

**§2, smoothing before paying b^g (b).** R. V reads ⌊Q{x}⌋, Q = b^(L−a): digits of n³ at L + a … 2L − 1 ✓; jumps only
at multiples of 1/Q. ‖F − V‖₁ ≤ 2·(Fejér tail beyond N^(−ε/2)/Q) = O(N^(−ε/2)) off the exception, and |⟨B, F − V⟩| ≤
‖F − V‖₁ uniformly in B, J, c. Exception: Q n³/N² = n³/(N b^a); for 1 ≤ j ≤ N^(ε/2), q = N b^a/gcd(N b^a, 6j) ∈
[N^(1−ε/2)/6, N²], so Weyl gives |S_j|/N ≤ N^(−1/4+ε/8+o(1)), and the Fejér majorant of order N^(ε/2)/4 gives
N^(−ε/2+o(1)) after enlarging to [1, N] (positivity) and dividing by the class size N^(1−o(1)). This is LS (2)'s
proof at the modulus P = N b^a (LS states N and NT); re-derived, not merely cited. Uniform in everything but b.

**§3, matching (c).** R. Translation by dDk keeps n mod d and n mod D; endpoints N^(w−1+o(1)); cuts: ⌊n/N^σ⌋,
⌊n²/N^(1+σ)⌋, ⌊n³/N^(2+σ)⌋ are monotone with O(N^(1−σ)) jumps on [0, 2N], each affecting ≤ 1 + dDH starts:
N^(w−σ+o(1)), w < σ ✓. Both errors are absolute and come before Cauchy–Schwarz, so b^g never multiplies them ✓.
Cauchy–Schwarz over words and starts: Σ_w |B|² ≤ b^g ✓. Diagonal ‖F‖₂² ≤ ‖F‖₁² ≤ 1: b^g/H ≤ N^(f−λ+o(1)) ✓. Pairs
grouped by h and −h (conjugates), each pair average re-indexed to the lesser shift and the maximising class I_h
chosen: no endpoint loss times b^g ✓. (2) ✓.
- *Match condition.* R and T1: ⌊Q{y + t}⌋ = ⌊Qy⌋ + ⌊Qt⌋ + c₀ mod Q (c₀ ∈ {0,1} from the tails); digit i matches iff
  t_i + ν_i ≡ 0 mod b, hence t_i ∈ {0, b − 1}; independent of y; necessary only (T1 found mismatches with t_i = b − 1).
  |S| = 2^g b^(k−g) cells exactly, π = (2/b)^g, and 2^g ≤ 2^(fL) = N^(o(1)) ✓.
- *(3).* R and T8: T(n) = W((n + s/2)²/N² + s²/(12N²)) (T7), T′ ∈ [2W/(bN), ≈4W/N] on [N/b, 2N]; O(W) branches ×
  Qπ cells × (1 + bN/(WQ)) integers, divided by N^(1−o(1)): ≤ N^(o(1))π since WQ/N = N^(w−δ+o(1)) < 1. Holds for an
  arbitrary set of cells and every ξ, h ✓.
- *Second translation, relative error.* R: E* = N^(−1+max(8ε, w+4ε)+o(1)) from the exact Taylor remainders (T7);
  M·E* = N^(−δ+ε+max(…)) ≤ N^(−11ε) (the w + 4ε branch gives −15ε) ✓. Moving e₁, e₀ onto the kernels is a change of
  variables on the circle; |K(v − e) − K(v)| ≤ |e|·sup|K′| ≪ E*·M·K*(v) with K* doubling ≤ 4 under shifts ≤ 1/M
  (T6: constants 1.28, 3.67, 3.95); the raw pair vanishes off {T(n) + v₁ − v₀} ∈ S, so (3) is applied inside the
  integral at ξ = v₁ − v₀: absolute N^(−11ε+o(1))π, times b^g: N^(−11ε+o(1)) ✓. The relative form is genuinely needed
  and is correct.

**§4, one frequency function (d).** R and T4. G_t is band-limited to |m| < 2M exactly; its coefficients are the raw
pair's integrated against K(v₁)K(v₀) (exact). For a fixed carry pattern (tail carry, every digit carry, overflow:
2^(L−a+1)), the set of y is a product of digit intervals and a tail interval; the phase difference per digit is
c((Y + u − bκ)² − Y²)/b ≡ c(2Yu + u²)/b, u = t_i + ν_i (T1, exact), so the centre is 2c(t_i + ν_i); m's digit i from
the LOW end pairs with word digit i from the HIGH end (T4; the reversed pairing and the centre c·u are both caught).
Majorant 2/(1 + |r_i|) per digit and C/(1 + |l|) for the tail; T4 worst ratio .44. **Order of choices:** (v₁, v₀),
pattern, l and offsets are fixed by pigeonhole over the WHOLE average (1/H)Σ_h E_n (weights summing to N^(o(1))),
before any shift is singled out; afterwards m(t) = lQ + Σ b^i((2c_{L−1−i}t_i + v′_i) mod b) depends on t's digits
only. No later step uses a shift-dependent frequency: q (from LS (11)) and v (from LS (9)) are pigeonholed globally,
so m* = |p m(t)| is common to all retained h at fixed t ✓. The coefficient phases depend on n, h, not on r ✓.
(5) ≥ b^(−g)N^(−o(1)) ≥ πN^(−o(1)) ✓. α = (T(n) − (3ns² + s³)/N²)/u exactly (T7); error × q m ≤ N^(w−δ+ε) = N^(−19ε) ✓;
linear coefficient in r of P(n + s + dr) − P(n + dr) is 6p₃ds·n + 3p₃ds² + 2p₂ds (T7) ✓. (6) ✓.

**§5, relative transfer (e).** R. Subintervals: O(W)·Qπ·A = N^(1−17ε+o(1))π; spacing bN/(WQA) = N^(17ε+o(1));
starts in short subintervals ≤ N^(1−.5ε)π < hits NπN^(−o(1)) ✓. On a subinterval m is fixed, the first term of (6)
moves ≤ 2qM/(uQA) = N^(−2ε+o(1)) ✓; LS (9) with Δ = N^(−2ε), P₀ ≥ N^(16.5ε): ‖vqγ_h‖ ≤ N^(−18.5ε+o(1)) ✓ (hits are
class members, density N^(−o(1)) among all integers, as the text says). (7) then holds on every subinterval that
contains ONE hit: variations N^(−2ε) and N^(−18.5ε)·N^(17ε) = N^(−1.5ε), total ≤ N^(−ε) ✓. (8): my own count — ≥
NπN^(−17ε−o(1)) hit-containing long subintervals, each of t-measure 1/(QA) — gives ≥ πN^(δ−20ε) = πN^(w) = WπN^(−o(1)) ✓.

**§6, integer branches and the shift average (f).** R. R₀ = ⌊W(N^(−3ε/4)/|A_h|)^(1/l)⌋ ∈ [N^(w−(1+ε)/l), W] when
|A_h| ≥ N^(−ε/2), lw > 2 ✓. Cube lemma: Gowers–Cauchy–Schwarz induction, proportion ≥ ν^(2^l) (T3, exhaustive on
Z_n, n ≤ 9, l = 2, 3, plus Sidon/random sets in Z_23, Z_31, Z_41; the mutant ν^(l+1) is caught). Excluding small
increments costs ≤ ν^(2^l)/8 + l/(4R₀) < ν^(2^l) for large N ✓. Lift: parallel edges in the block [0, R₀) ⊂ Z_(4R₀)
have equal integer lifts (T3, exhaustive R₀ ≤ 8; the mutant group order R₀ + 1 fails) ✓. Alternating difference
kills the affine terms (l ≥ 2); Z^(l) = (1/2)(−1/2)…(3/2 − l)W^(−l)Z^(1−2l) of constant sign; magnitude
N^(−3ε/4±o(1)) (T10, 80-digit decimals) — strictly between 2^l N^(−ε) and 1/2 ✓: |A_h| < N^(−ε/2) on every
retained h. (10): count ≤ (L_j/q′ + 1)(2Δq′ + 1), q′ = u/gcd(u, pm) (T9; the mutant q′ = u fails) ✓. Divisor sum
Σ_h gcd(Dh, m*) ≤ D Σ_h gcd(h, m*) ≤ D Σ_(e|m*) e⌊H/e⌋ ≤ DHτ(m*) (T2, 288,000 cases; mutants: no D, m = 0, a single
shift with m = Dh, all fail) and h ≥ HN^(−o(1)): N^(−λ+o(1)) ✓. Zero frequency: m = 0 forces l = 0 and every digit
term 0; at a unit c, 2ct ≡ −v′ has ≤ gcd(2, b) ≤ 2 solutions (T5, all b ≤ 200; non-units and the bound 1/b at even
b are caught); digits outside J are uniform on S: measure ≤ π(2/b)^(τL) = πN^(−τ+o(1)) ✓. Final π(N^(−ε/2) +
N^(−λ) + N^(−τ))N^(o(1)) against πN^(−o(1)): contradiction ✓.

**The losses N^(o(1)).** Each is one of: b, 2^g, 2^(L−a+1) patterns, (C log 2b)^(L−a) offset mass, log M (tail l),
τ(m*) for m* ≤ N^(1+o(1)), q and v from LS (11), (9) (bounded by a power of the inverse density, which is itself
N^(−o(1)) along the assumed sequence), the class size ratio N/|𝓘| ≤ b², and ν^(2^l) with l fixed by w. None depends
on J, c, B, P, the class, h, t, ξ, the pattern or the offsets; all are functions of b (and of the sequence's
density) alone. Uniformity in the positions and coefficients is used in (3) and §4 (common majorant); in the
frequencies in §4's pigeonhole; in the shifts in (8)–(10) (common m*); in B only in the Cauchy–Schwarz. No loss
depends on b-varying data beyond b itself.

## 3. Slips of the text (none of substance)

1. §3: T′ lies in [2W/(bN), ≈4W/N], not "[W/(bN), 6W/N]"; the stated range contains the true one, harmless.
2. §5: "one remaining interval has hit density N^(−o(1))" — (8) needs the count of hit-containing long subintervals
   (≥ NπN^(−17ε−o(1))), which the next paragraph supplies; the sentence alone is too weak.
3. §6: the exclusion of small increments needs the extra l/(4R₀) term, negligible since R₀ is a power of N.
4. §2: LS (2) is cited "at the modulus n³/(N b^a)", outside the moduli N, NT for which LS states it (the same kind of
   extension as EX.19's NT⁸); the needed estimate holds (re-derived above).
5. §1: "the band starts strictly above the number of free digits" — exact form is f < σ ≤ δ (with κ).

## 4. What is cited, and the standing (item (g))

Uses of 176 (`local-slopes/NOTES.md`): §1 root measure (classes of size N^(1−o(1)), A_b a union of classes) —
EX.19 tool 1; §1 (2)'s Weyl calculation and Fejér majorant, here at modulus N b^a — tool 2, re-derived here; §1
endpoint translation (the trivial part of tool 3; LS (3) itself is not used); §1 Fejér facts — tool 4 (T6); §1 digit
Fourier estimate — tool 5 (T4); §2 "Carries and Fourier centers" — tool 6 (T1, T4); §3 (9) and (11), linear
conclusion — tool 7 (read; 176's referee A re-derived (9)–(11) in full, 178's referee B (9) in full and (11) in
outline; I read LS's proofs of both). Not used: 176's theorem, its §2 four-corner count, its §4; EX.19's theorem.
EX.19 (`twisted-slopes`) is cited for comparison only.
**Standing:** a written proof conditional on EX.19's tools 1, 2 (at the new modulus, re-derived), 4, 5, 6, 7 and
the endpoint part of 3 — the same footing as EX.19, nothing more. Not in Lean (Match.lean holds ingredients per the
text; not checked by me).

## 5. Data (own programs; `B/lemmas.py`, output `B/lemmas.out`; run on the M4 in `~/claude/contrib-check-pr182-b/`)

| Test | What (exact unless said) | Cases | Fail | Mutants (all caught) |
|---|---|---|---|---|
| T1 | match ⇒ t_i ∈ {0, b−1} with carries; centre 2c(t_i+ν_i); \|S\| | 2,589,522 | 0 | "digit 0", "match iff t_i = 0", centre c·u |
| T2 | Σ_h gcd(Dh,m) ≤ DHτ(m); retained-shift form | 288,000 | 0 | no D; m = 0; one shift m = Dh |
| T3 | cube proportion ≥ ν^(2^l); lift in Z_(4R₀) | 2,447 | 0 | ν^(l+1); order R₀+1 |
| T4 | formula (4) majorant (floats, tol. 1e−9), b ≤ 16 | 419,974 | 0 | centre c(t+ν); reversed digit pairing |
| T5 | ≤ 2 roots per unit digit, b ≤ 200; P(m=0 \| S) ≤ (2/b)^#units | 16,431 | 0 | non-unit c; 1/b at even b |
| T6 | Fejér K ≤ C₁K*, \|K′\| ≤ C₂MK*, doubling ≤ 4 (floats) | 80,000 | 0 | \|K′\| ≤ 4K* without M |
| T7 | T(n), α, Taylor remainders, γ_h, β_h (Fractions) | 3,000 | 0 | s²/4; β without 3p₃ds² |
| T8 | (3): integers per (branch, cell) ≤ 1 + bN/(WQ), any ξ | 2,427,057 | 0 | without the "1 +" |
| T9 | (10) rotation count with q′ = u/gcd | 4,000 | 0 | q′ = u |
| T10 | (9) l-th difference of √ between derivative bounds (80 digits) | 360 | 0 | Z^(1−l) |

Not testable: the theorem itself and every N^(o(1)) or power-saving inequality (empty at computable bases); LS (9),
(11) at their asymptotic sizes; Weyl's inequality at the modulus N b^a. The contributed check.py tests the match
condition, (3)'s branch cells, the gcd sum, the rotation count and the root differences; it does not test the cube
lemma, the frequency majorant (4) or the even-base zero frequency jointly with S — T3, T4, T5 do.

## 6. Kill rules of issue 181 (item (h))

Met: worst-case J and c (any set, any coefficients); even and composite bases (only gcd(2c, b) ≤ 2 and the divisor
bound are used); every class and A_b (convex combination of classes); a fraction f fixed independently of η; every
exponential rate; the full b^g charged by Cauchy–Schwarz and repaid by π = (2/b)^g; the diagonal b^g/H; carry
boundaries (patterns, exact band-limit); discrete slopes (integer branches, lifted cubes). **Not met in its own
form:** "retain entropy in both varying blocks" — the method replaces the two blocks by the shift average, as §1's
method paragraph says; nothing in the proof needs it.

## 7. The record

**May state:** for fixed 0 < δ < 1, f, κ ≥ 0, κ + f < σ ≤ δ and τ > 0 there is η > 0 such that, for every
sufficiently large admissible b (threshold not computed), every class mod b − 1 of I_b and A_b, every set J of at
most fL indices in [⌈δL⌉, L), all integers c_j on that band with at least τL units outside J, every |B| ≤ 1 of
(n mod b^⌊κL⌋, ⌊n/N^σ⌋, ⌊n²/N^(1+σ)⌋, ⌊n³/N^(2+σ)⌋, the cube digits at L + J) and every real cubic P, the average (1)
is at most N^(−η); written, two readings, conditional on EX.19's elementary tools of 176 §§1–3; asymptotic.
**Must not state:** full (O2) (free factors only on cube digits in [L + δL, 2L), fraction below δ, none in n² or
outside the band), Lemma Q with free factors in general, H1, existence, conjecture 4, any numerical η or threshold,
or that anything was observed at a computable base.

## 8. My own rule notes

The run's due time was not written down before the look; my single look (19:35 UTC) found it finished (end marker
present, its PID gone). Nothing of mine is left running on the M4; nothing computed on ivory; nothing under /tmp.
