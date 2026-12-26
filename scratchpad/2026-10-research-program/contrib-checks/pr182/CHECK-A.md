# Check A of pull request 182 (`matched-digits`, issue 181, partial (O2))

Referee A: line-by-line reading of `NOTES.md` (501 lines, `origin/main` at 1bdd4de4), with every exponent recomputed
by hand in exact form; `Match.lean` read in full (Lean not compiled by me); `check.py` and `reproduce.sh` read, not
run. Cited: `local-slopes/NOTES.md` (LS = 176) and `twisted-slopes/NOTES.md`, our readings `pr176/CHECK-A,B,C`,
`pr178/CHECK-B`. Own tests: `pr182/A/tests.py`, output `pr182/A/tests.out`, run once on the M4 in
`~/claude/contrib-check-pr182-a/`. Referee B's files not read.

## Verdict

**Theorem (1): PROVED AS STATED, qualitatively (no η, no threshold, as the text says), conditional only on the
elementary tools of LS §§1–3 listed under "Standing" (the same kind of dependence as EX.19). No gap, no
counterexample found.** Slips below, none of substance. Every exponent was recomputed (table below); every finite step
with a small form was tested in exact arithmetic with 0 failures, and four of five mutants failed as they should.

The decisive points all hold: (i) b^g is paid exactly once (the Cauchy–Schwarz of §3) and every later loss is either
absolute and below N^(−f) or is RELATIVE to π = (2/b)^g through (3), which is uniform in the shift h, in the circle
offset ξ and in the placement J; (ii) the second translation's Taylor error is moved onto the Fejér kernels and paid
as M·E_*·π, never as E_*·b^g; (iii) the frequency m(t) is fixed, as one function of the fractional difference t, by a
pigeonhole over (v₁, v₀, carry pattern, offsets, l) whose total majorant mass is N^(o(1)) and does not depend on n, h or
r, and the multipliers q, v (hence p = vq) are pigeonholed across all shifts, so m* = |p·m(t)| is the same integer for
every retained shift and the divisor sum Σ_h gcd(Dh, m*) ≤ DHτ(m*) applies; (iv) m(t) = 0 costs (2/b)^(τL) because
m(t) = lQ + Σ b^i·(digit term in [0, b)) vanishes only if l = 0 and every digit term is 0.

## Exponent table (my recomputation; ε = (δ − w)/20, w = κ + λ, Q = N^(1−δ+o(1)), M = N^(1−δ+ε+o(1)))

| line | quantity | claimed | mine | margin |
|---|---|---|---|---|
| 106 | M·R²/N | small | N^(−δ+9ε) ≤ N^(−11ε) | 11ε |
| 106 | M·N^w·R/N | small | N^(w−δ+5ε) = N^(−15ε) | 15ε |
| 122 | Fejér tail off ‖Qz‖ ≤ N^(−ε/2) | N^(−ε/2) | 1/(M·u), u = N^(−ε/2)/Q: N^(−ε/2) | ε/2 |
| 126 | q = Nb^a/gcd(Nb^a, 6j), j ≤ N^(ε/2) | [N^(1−ε/2)/6, N²] | ≥ N^(1−ε/2)b^a/6, ≤ b·N^(1+δ) | holds |
| 128 | normalized cubic sum | (1/N+1/q+q/N³)^(1/4) | ≤ N^(−1/4+ε/8+o(1)) | |
| 131 | exceptional set | N^(−ε/2+o(1)) | O(N^(−ε/2)) + N^(−1/4+ε/8+o(1)); needs ε < 2/5 | ε ≤ 1/20 |
| 137 | endpoints of dDk, k < H | N^(w−1) | N^(w−1+o(1)) | 1 − w |
| 140 | cuts of the three floors | N^(w−σ) | O(N^(1−σ)) cuts × dDH starts / N^(1−o(1)) | σ − κ − λ > 0 |
| 147 | diagonal | N^(f−λ) | b^g/H, b^g ≤ N^f | λ − f > 0 |
| 188 | W·Q/N | N^(w−δ) | 3dDh·Q/N = N^(−20ε+o(1)) | 20ε |
| 195 | endpoints of dr, r < R, × b^g | N^(f+4ε−1) | same | 1 − f − 4ε ≥ 1 − δ + 16ε |
| 200 | E_* (two Taylor errors) | N^(−1+max(8ε, w+4ε)) | 3·2N·d²R²/N², 6dR·2N·s/N², s ≤ N^(w+o(1)) | |
| 201 | M·E_* | ≤ N^(−11ε) | max(N^(−δ+9ε), N^(−15ε)) | 11ε (δ > 20ε) |
| 258 | patterns × offsets × l | N^(o(1)) | 2^(L−a+1)·(C log 2b)^(L−a)·O(log N) | |
| 302 | q·m·N^(w−1) | N^(−19ε) | 2M·N^(w−1) = N^(1−δ+ε+w−1) = N^(−19ε) | exact |
| 307 | (6) | N^(−4ε) | N^(o(1))/R + N^(−19ε) | |
| 319 | #(branch, subinterval) | N^(1−17ε)π | O(W)·Qπ·A = N^(w+1−δ+3ε)π | exact |
| 321 | integers per subinterval | N^(17ε) | bN/(WQA) = N^(δ−w−3ε) | exact |
| 323 | starts in thin intervals | N^(1−.5ε)π | N^(1−17ε)π·N^(16.5ε) | 0.5ε |
| 329 | variation of q·m(j+t−ξ)/u | N^(−2ε) | 2qM/(uQA) = N^(−w−2ε+o(1)), u ≥ N^(w−o(1)) | w |
| 336 | ‖vqγ_h‖ (LS (9)) | N^(−18.5ε) | Δ/P₀ = N^(−2ε)/N^(16.5ε) | exact |
| 348 | (7) on whole subinterval | N^(−ε) | N^(−4ε) + N^(−2ε) + N^(−18.5ε)·N^(17ε) | 0.5ε |
| 364 | (8) | Wπ N^(−o(1)) | Σ(integer counts)/2 · W/(bN) ≥ (NπN^(−o(1)))·W/(2bN) | |
| 380 | R₀ | ≥ N^(c), ≤ W | ≥ N^(w−(1+3ε/4)/l), positive since lw > 2 | w − 2/l |
| 405 | cube difference | N^(−3ε/4) | |A_h|W^(−l)Π|r_i|·|c_l|Z^(1−2l), Z ∈ [1/b, 3]: N^(−3ε/4±o(1)) | ε/4 both sides |
| 415 | after dropping A_hZ_h | 4N^(−ε/2) | N^(−ε) + 3N^(−ε/2) | |
| 422 | count/W | N^(−ε/2) + gcd/u | (W/u′+1)(2Δu′+1)/W, u′ = u/gcd ≤ u ≤ W | |
| 441 | gcd term over shifts | N^(−λ) | τ(m*)/h_min = N^(−λ+o(1)) | |
| 450 | m(t) = 0 | N^(−τ) | (2/b)^(⌈τL⌉) | |

## Section by section (R = re-derived by me, Rd = only read)

**§1 statement (R).** Quantifiers: the five constants fix λ, ε, l and hence η; then b ≥ b₀; then class, J, c, B, P
are arbitrary. At g = 0 it is an EX.19-type statement with B on a fixed fraction κL of low digits and the top
(1 − σ)L digits of n, n², n³ (EX.19 allows only O(λ) fractions there), and with B ≡ 1, P = 0 it is EX.18 restricted
to S ⊂ [δL, L). Necessity check: if f > σ − κ the claim is false (the (E, C) cells would be single n and B could
cancel the phase), so the hypothesis κ + f < σ is of the right shape. Examples: δ = .25, κ = 0, σ = .25, f = .20:
J has .20L of the .75L band indices, .55L remain, .54L units with τ = .53 fit; δ = .01, f = .009 < σ = .01 fits.
"Exceeds EX.6's weight budget": not checked (see "Declined").

**§2 (R).** V → F = K_M * V: Σ_c|V_c − F_c| ≤ 2·(kernel tail) because V has one nonzero entry, so the error is
absolute and no b^g appears; this is BEFORE Cauchy–Schwarz, as claimed. Exception: the Weyl calculation of LS §1 at
modulus N·b^a with frequencies j ≤ N^(ε/2) (a modulus LS does not state; re-derived: |S_j|⁴/N⁴ ≪ N^(o(1))(1/N + 1/q +
q/N³) with q in the range above), Fejér kernel of order ⌊N^(ε/2)/4⌋ is ≥ 8J/π² ≥ 4J/π² on ‖x‖ ≤ N^(−ε/2) ≤ 1/(4J).

**§3 (R).** Translation by dDk preserves the class and n mod D; the cut count and the B-replacement cost
2‖F‖₁ ≤ 2 per affected start (absolute). Cauchy–Schwarz: |Σ_c B_c X_c| ≤ b^(g/2)‖X‖₂, then over n; B is gone after
this step. Diagonal ‖F‖₂² ≤ ‖F‖₁² ≤ 1. The choice of I_h (a shift of the class by the lesser translation) is legitimate:
Σ_k E_(n∈I) f(n + dDk, n + dDk + s) ≤ (H − h)·max_k |E_(n∈I+dDk) f(n, n + s)|. G_t and T(n) = W(((n + s/2)/N)² +
s²/(12N²)) verified (exact identity, tests B). Match condition: equal digit ⇔ t_i + carry ≡ 0 ⇒ t_i ∈ {0, b − 1},
independent of x (tests A; the zero-only mutant fails 41,768 times). |S| = Q(2/b)^g cells exactly (tests A).
(3): branches O(W), cells Qπ, samples per (branch, cell) ≤ 1 + bN/(WQ) since T′ ≥ 2W/(bN) on [N/b, 2N]; total /|I_h|
≤ (WQ/N + b)πN^(o(1)); uniform in h, ξ, J, class (tested at small parameters, tests B). Second translation: the errors
e₀, e₁ ≤ E_* ≤ 1/M are moved onto the kernels; |K_M| ≤ K*, |K′_M| ≪ M·K*, K* changes by ≤ 4 under shifts ≤ 1/M (all
re-derived); the kernel-product difference is ≪ M·E_*·K*(v₁)K*(v₀) and the raw pair vanishes unless {T(n) + v₁ − v₀} ∈ S
with T at the UNshifted n, so (3) applies inside the integral; ∫K* ≤ 2. Relative error after b^g: N^(−11ε+o(1)).
**The contributor's question is answered: the relative error is correct.**

**§4 (R for the algebra, Rd for LS's majorant).** G_t is band-limited to |m| < 2M (product of two functions band-limited
to |m| < M); its coefficients are the kernel integrals of the raw pair's (Fubini, exact). For fixed t and pattern the
paired phase is Σ c_i[(u_i + t_i + ν_i − bκ_i)² − u_i²]/b ≡ Σ 2c_i(t_i + ν_i)u_i/b + const: LINEAR in the digits u_i
(tests G: 16,200 pattern sets, the remainder is constant on each), at J on a match the centre is 0. Majorant
C/(1 + |r_i|) per digit (tests G: worst factor × (1 + |r|) = 1.95 with interval restrictions and fractional offsets),
C/(1 + |l|) for the tail (read in LS). **Order of choices**: (2) for each h → second translation inside |·| → Fourier
expansion of G at |m| ≤ 2M → triangle inequality → ONE (v₁, v₀, pattern, offsets, l) for all h, n, r (mass N^(o(1)),
independent of n, h, r) → trimming of h and n → (11) gives q per pair → q pigeonholed across all pairs. After this
point no frequency depends on h: m is a function of the digits of t only; l is fixed; ν_i, r_i are fixed by the pattern.
The r-phase coefficients 6p₃ds·n and 3p₃ds² + 2p₂ds were re-derived; (11) uses only the linear coefficient, so P is
arbitrary. α = (j + t − ξ)/u − d(3sn + s²)/N² re-derived (Lean `slope` is this identity).

**§5 (R).** Interval count, spacing and thin-interval loss as in the table. On a subinterval m is fixed (one grid cell)
and j is fixed (one branch). LS (9) is applied on one interval per shift with P₀ between N^(16.5ε) and N^(17ε+o(1)),
Δ = N^(−2ε+o(1)), density N^(−o(1)): its hypotheses hold. Reduction vqγ_h ≡ A_h/N (mod 1) uses integral n at the hits
only, then (7) is extended to the real preimage by the variation bound. n/N = Z_h(j + t) − s/(2N) re-derived (tests B,
exact). (8): the t-measure of a subinterval with k integers is ≥ (k/2)·W/(bN), summed over subintervals ≥ the hit
count; correct.

**§6 (R).** Exclusion of |A_h| ≥ N^(−ε/2): block of R₀ indices with R₀N^(−o(1)) hits; cube lemma in ℤ/4R₀ (tests D:
exhaustive l = 2 to order 9, random l = 2, 3; the mutant ν^(l+1) fails); integer lift (tests E: 2,565 cubes); the
l-th difference of A_hZ_h has constant sign, size N^(−3ε/4±o(1)), strictly between 2^l·N^(−ε) and 1/2, while the
affine part is killed exactly: contradiction. Then (10) for each t, h; divisor bound for the fixed m*
(tests C: 57,600 cases, mutant without τ fails); zero frequency: each unit digit outside J has ≤ 2 preimages, even b
included (tests F; the mutant "≤ 1" fails at even b); conditional on S the digits outside J are uniform and
independent (S is a product condition on J digits). Final: π(O(N^(−ε/2)) + N^(−λ+o(1)) + N^(−τ+o(1))) < πN^(−o(1)).

## The N^(o(1)) losses: what each is uniform in, and where that is used

- b, C^L, (C log 2b)^L, 2^g ≤ 2^L, 2^(L−a+1), class sizes N^(1−o(1)): depend on b only (uniform in J, c, B, P, class).
- (3): uniform in h, ξ and J (only b, the spacing and |I_h| enter). Used inside the kernel integral of §3 (all ξ) and
  for the trimming of §4 (all h).
- The majorant mass of §4: independent of n, h, r, t. Used to fix one frequency function before the shifts.
- q (from (11)) and v (from (9)) ≤ N^(o(1)): uniform in the real coefficients θ, γ (hence in P); pigeonholed over
  N^(o(1)) values so that ONE p serves every retained shift; used to make m* independent of h in §6.
- τ(m*) ≤ N^(o(1)) for all nonzero m* ≤ N^(O(1)): uniform in t; used for every t at once.
- ν^(2^l) with l fixed by w: depends only on the hit density N^(−o(1)).
None of these depends on data that vary with b beyond b itself; I found no loss that breaks the sequence argument.

## Slips (none of substance)

1. Line 388: in ℤ/4R₀ the set has density ν/4, not ν; the cube proportion is (ν/4)^(2^l) and the exclusion radius
   should read R₀(ν/4)^(2^l)/(8l). Constant factors only.
2. Line 405: "= N^(−3ε/4+o(1))" is used as a two-sided estimate; the lower bound needs |r_i| ≥ R₀N^(−o(1)) and
   Z^(1−2l) ≥ 3^(1−2l), both available. Line 185: the lower slope is 2W/(bN) (stated W/(bN), weaker, harmless).
3. Line 378–380: "since |A_h| ≤ N" — in fact |A_h| ≤ N^(1−18.5ε+o(1)); harmless.
4. Lines 52–60: "rounding down and using τ = .53" — with κ = 0, σ = δ = .25 and f = .20 the count .20L + .54L = .74L
   uses the whole band below .99L; it fits only with the floors taken as written.

## Standing

Conditional on these parts of LS (none of them EX.18's theorem, its four-corner count or its §4): (1) root measure of
each class (LS §1); (2) the Weyl calculation of LS §1 and its Fejér majorization, here at a NEW modulus N·b^a
(re-derived by me above); (3) Fejér smoothing facts; (4) the digit Fourier estimate with the tail factor C/(1 + |l|);
(5) carries and Fourier centres (LS §2); (6) the linear recurrence (9); (7) the large-sum lemma (11), linear conclusion
only. These are EX.19's seven tools except LS (3) (not used here; the van der Corput step is done afresh), with (2)
at a different modulus. All seven were re-derived by 176's three readings and 178's referee B; I re-derived (2) at the
new modulus and read (9) and (11) to the level of their walking-count and squaring arguments. EX.18's and EX.19's
conclusions are not used.

## Data (tests.py; stdlib Python on the M4, foreground; 469,291 checks, the only "failure" is mutant B below)

A match digit (83,536) and |S| (56); B the T identity, root identity, slope identity (79,164 each) and the cell count
(54 cases, b = 4..10); C gcd sum (57,600); D cube lemma (1,072); E lift (2,565); F preimages (13,110); G per-pattern
linearity (16,200) and the digit majorant (constant 1.95). Mutants: A, C, D, F failed as required. **The mutant of B
(1 + N/(WQ) without the factor b) did NOT fail**: within one residue class the step d = b − 1 absorbs the factor b at
these sizes; the bound actually used (with b) holds, so this only shows the mutant was too weak. Nothing asymptotic is
confirmed: (3), (5)–(10) at their exponents, η and the threshold are not visible at computable bases. Not tested:
LS (9) and (11) numerically; the full Fourier coefficient of the smoothed pair.

## Match.lean (read; Lean not compiled by me)

Scan (rule 5): no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `opaque`; `axiom` matches only the five `#print axioms` lines.
Statements: `matchDigit` (x + y + c = x + bk, y < b, c, k ≤ 1 ⇒ y = 0 ∨ y = b − 1: the match condition GIVEN the column
equation); `centered`, `translate`, `slope` (ring identities for T(n), the second translation, the slope); `averaged`
(Σ_(h≤H) gcd(Dh, m) ≤ D·τ(m)·H for m, D > 0). It does not prove (3), the relative error, the Fourier expansion, (5)–(10),
or anything asymptotic; the text says so (lines 475–482). One point for the compile agent: the import
`Mathlib.Basic.Real.Basic` is not the module name I know (`Mathlib.Data.Real.Basic`); I could not check it here.

## The record

May state: *for fixed 0 < δ < 1, f, κ ≥ 0 with κ + f < σ ≤ δ and τ > 0 there is η > 0 such that for all sufficiently
large admissible b, on every class of I_b mod b − 1 and on A_b, the average of B(E(n), C(n))·e(P(n) +
b⁻¹Σ c_j d_(L+j)(n³)²) is at most N^(−η), for every set J of at most fL band indices in [⌈δL⌉, L), every bounded B of
the J word and the exterior data E (low ⌊κL⌋ digits of n, top digits of n, n², n³ above σ), every real cubic P and all
integer c_j with ≥ τL units outside J* — written, read once by referee A, conditional on the elementary tools of
EX.18 §§1–3 listed above, no η, no threshold, nothing at a computable base.
Must not state: full (O2) (free positions below δL, or more than σ − κ of them, are not covered), H1, Lemma Q in full,
anything on existence or conjecture 4, or a numerical η or b₀.

## Declined by the harness, and not done another way

One combined read-only call (a search of `EXPERIMENTS.md` for EX.6, a directory listing, `date -u`) was declined; I did
not repeat it by another route. So EX.6's weight budget was NOT compared with the claim of line 59, and no clock time
is given in this report. No plan file was written (today's rules). Nothing of mine runs on ivory or the M4.
