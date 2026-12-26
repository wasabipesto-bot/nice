# Check A of pull request 176 (`local-slopes`, claim 175, O1)

State (13:54 UTC): complete. Verdict proved as stated (slips only); the M4 run finished (marker 13:32:31 UTC), outputs in `A/`, all lemma tests passed, no resonance in the exact averages; nothing of mine runs on the M4.

Referee A: line-by-line reading of all 568 lines of `NOTES.md` at `origin/main` (commit 7f275a52 of the folder),
re-derivation of every step and exponent, reading of `Slopes.lean` and `check.py` (neither run; Lean not compiled by
me), own programs in `pr176/A/` run on the M4. Referee B's files not read.

## Verdict

**PROVED AS STATED (qualitatively; no η and no threshold, as the text itself says), with the slips below, none of
substance.** I found no gap and no counterexample. Every inequality between explicit quantities and every exponent was
recomputed; the finite identities used were tested on exact integers with 0 failures (section "Data").

Statement the record may carry: *for every fixed τ ∈ (0, 1] there are η(τ) > 0 and b₀(τ) such that for every admissible
b ≥ b₀(τ) (b mod 5 ≠ 1, b mod 4 ≠ 3, prime power or not, even or odd), every S ⊆ [0, L) with |S| ≥ τL and all units
c_j mod b, |E_(n∈A_b) e(Σ_(j∈S) c_j d_(L+j)(n³)²/b)| ≤ (b^L)^(−η(τ)); the same on every class mod b − 1 of I_b. In
particular pure Lemma Q (O1) holds in full, at every fixed rate e^(−Kb), endpoints included.* η and b₀ are not
computed; the proof as written needs b₀(τ) at least about exp(5·10⁸/τ²) (one factor alone, below), far above EX.6's
10^150. It must NOT be stated: anything about arbitrary factors at other positions ((O2), H1, Lemma Q with free
factors), existence of a nice number, a computable base, or an explicit η.

## How the text gets past half the band

Our line (EX.6) expands the quadratic phases first; each costs √b of Fourier ℓ¹ mass (EX.5), and the Weyl saving at the
cubic levels pays for at most half of them (EX.11, D′). The text differences FIRST and expands after:

- **Case 2 (≥ ξk active positions among the lowest k = ⌊λL⌋ middle positions).** Four van der Corput steps with shifts
  d·h₀ (≤ T^a), d·h₁, d·h₂ (≈ T³), d·r (r < T¹⁰⁰). At each tested digit the alternating sum over the 16 vertices of the
  squared digit sum of the inputs of (13) is 2(D₀₁D₂₃ + D₀₂D₁₃ + D₀₃D₁₂) plus carry-linear terms (14): every product
  of inputs whose index sets do not cover {0,1,2,3} cancels by inclusion–exclusion. So the phase is LINEAR in the
  digits of the four r-dependent inputs, with coefficients 2c_j·D_uv(n) given by digits of the stationary C_uv. A
  linear digit phase has ℓ¹ mass O(log b) per digit, not √b: this is the whole gain, and it is what EX.5's
  obstruction (mass of the quadratic phase) does not see. Carries are fixed by 11^(16(L+1)) patterns whose interval
  indicators are expanded into linear twists (mass O(log M) each). Then the r-sum is a quadratic Weyl sum whose
  linear coefficient γ_n (17) carries the n-dependent frequencies; the large-sum lemma (11), the quadratic
  recurrence (10) (which makes 3d·m_A·sq/N² an integer) and the linear recurrence (9) on T^(6+o(1)) pieces give the
  congruence (19); for two hits in one (F₀₁, F₀₂) group, (20) is exact on the 1/b^(7k) grid, so m₀ takes ≤ C·h₀ values,
  each fixing ≥ ξk low digits of F₁₂ up to 2 choices: total hits ≤ N·T^(2a−ξ+o(1)), against N·T^(−o(1)).
- **Case 1 (fewer).** The few low active digits are expanded at cost T^(ξ+o(1)) (arbitrary-function bound); the upper
  part gets one van der Corput step in short shifts r < T^(1/4); one difference makes the upper square digits linear
  (wrap identity, A_i = 2c(w_i + δ_i)), frequency majorant (C log b)^(L−k) after fixing 2^(L−k+1) carry patterns; the
  bad event (7) for the ACTUAL slope t = {3dh n²/N²} is reduced to the Lebesgue measure of a set E_j by branches
  (3dh + 1 of them), pieces of length 1/(Q⌈T^(1/3)⌉) and the root spacing ≥ h/(bN); |E_j| is bounded by a four-corner
  count on two adjacent digit blocks X, Y of t, using that m(t) reads t's digits in reverse order:
  ‖(U(X) − U(X′))(Y − Y′)/D²‖ < 1/D² forces U(X) = U(X′) or Y = Y′.

Why this is available here and not in the fixed-base literature (EX.5's (P5), Mauduit–Rivat): the text never
truncates to a carry window; it expands ALL carries exactly, at cost 11^(16(L+1))·(C log b)^(16L) = b^(o(L)) = T^(o(1)),
which is subpower only because the base grows (T = b^(λL)). At a fixed base the same bookkeeping would cost a power.

Neither case uses a Weyl bound beyond Weyl's own 1/4 at moduli N and NT with frequencies ≤ T (in (2)), where N ≥ T¹⁰⁰⁰
leaves room: the claim "no improvement of the individual Weyl bound" is TRUE. |S| ≥ τL is used only in case 1 (a block
of ℓ = ⌊k/100⌋ digits with ≥ τℓ/2 active positions); case 2 needs only ξk active low positions.

## Section by section: re-derived (R) or only read (Rd)

- **Result and scope.** R: L = ⌊(b+3)/5⌋ = ⌈b/5⌉ for b mod 5 ≠ 1; N^(−η) ≤ e^(−Kb) once ln b ≥ 5K/η.
- **§1 root measure.** R: lengths 5L + 2 − ⌈2v⌉ − ⌈3v⌉, the four v-intervals (exact endpoint test, 239 admissible b ≤ 400, 0 failures); sieve class
  n ≡ 0 (even b), n ≡ d/2 − 1 (odd admissible b, 4 | d) (tested in the same 239 bases; Lean `oddSieve` read, identity re-derived).
  R: N ≥ T¹⁰⁰⁰, b = T^(o(1)), (C log b)^L = T^(o(1)); the "sequence with averages ≥ T^(−o(1))" reduction (standard
  diagonal argument; every loss below is uniform in S, c and the class).
- **(2) and its Weyl estimate.** R: |S_j|⁴ ≪ N(N² + Σ min(N, 1/‖6jhl/P‖)), divisor bound T^(o(1)) (log τ(u)/log T → 0),
  |S_j|/N ≪ T^(o(1))(T/N)^(1/4) ≤ T^(−100); kernel ≥ 4J/π² for ‖x‖ ≤ T^(−1/50) (sin y ≥ 2y/π, J‖x‖ ≤ 1/4), mean ≤
  1 + 2JT^(−100). Holds as written.
- **(3), Fejér smoothing.** R (standard; the dropped (1 − h/R) weights only weaken).
- **§1 digit Fourier estimate.** R: digit i from the top pairs with ⌊m/b^i⌋ mod b; factor ≤ C/(1 + |u_i|); mass
  (C′ log 2b)^w; continuous factor C/(1 + |l|). Numerically, the largest per-digit constant needed was 1.393 (60 random weights).
- **§2 reduction to (4), short shifts, (5).** R: lower mass T^(ξ+o(1)); Taylor error 3d²T^(−1/2) cells; |p|d³R³/(NT)
  negligible; β = 6pd²hn/(NT); G_t(z) = F(z + t)F̄(z) since F is 1-periodic; smoothing errors via (2) at P = N, NT.
- **§2 carries, (6), (7).** R: (u_i + w_i + δ_i)² − u_i² = 2u_i(w_i + δ_i) + const mod b (Lean `wrapped` read);
  2^(L−k+1) patterns; |l| ≤ 2T^(1/20); geometric sum ≤ T^(−1/10) off (7).
- **§2 four-corner count.** R in full: (8) by multiplying by h; derivative of B_j is pdh/(Tz₀) ≤ T^(1/10+o(1)) (text
  says T^(3/20+o(1)), conservative); change on a piece ≤ T^(−1/4); hits per branch ≤ |E_j|(N T^(−2/3) + bN/h);
  alternating sum = (U − U′)(Y − Y′)/D² + integer (exact rationals, 3000 cases, 0 failures); 12T^(−1/10) < 1/D² = T^(−1/50);
  rectangle count ≥ ρ⁴D⁴ by Cauchy–Schwarz twice; Pr[U(X) = U(X′)] ≤ (2/b)^(τℓ/2) (fibers ≤ gcd(2, b)); block choice:
  lost positions < 3k + 2ℓ ≤ 0.0302τL; |E_j| ≤ T^(−τ/800+o(1)); (4) ≤ T^(−τ/1600+o(1)) ≫ T^(ξ) = T^(τ/10⁵). Holds.
- **§3 (9), (10), (11).** R in full (walk count O(q + Pσ + qΔ/σ + PΔ); pair differences; partial summation). Hold.
- **§4 four differences, (12), (13).** R: (12) from the fourth van der Corput with the r-sum inside; (13) exact
  (Lean `expansion` read); d³H³ ≤ T^(301+o(1)) and (2) at P = N with |w| ≤ bT¹⁰⁰ ≤ T¹⁰².
- **§4 digit-level expansion, (14)–(17).** R in full: inclusion–exclusion (only C_uv·C_wx with {u,v,w,x} = {0,1,2,3}
  survive; squares and A-terms cancel); the r-dependent inputs A₃, C₀₃, C₁₃, C₂₃ have no pairwise products left, so the
  phase is linear in their digits; sums of 11 pieces + carry ≤ 10 stay < 16M; indicator masses O(log M); per moving
  input mass (C log b)^L·C log N; all T^(o(1)). (14) with actual carries: 10,080 digit cases, 0 failures. γ_n, θ_n as in (17).
- **§4 (18), (19).** R: T^(6+o(1)) pieces (monotone floors, sum of ranges); discarded ≤ NT^(−2); (10) gives
  ‖sq·3dm_A/N²‖ ≤ T^(−84+o(1))/N² < 1/N², hence integral on all pieces; (9) gives T^(−92+o(1))/N. The class-mod-d
  issue is handled as the text says (density loss 1/d = T^(−o(1))).
- **§4 counting.** R in full: groups ≤ T^(3+a+o(1)); (20) exact since only digits j < 7k of m₀ move
  (F₁₂ ≤ 6d²h₁h₂ < b^(7k)) and 2T^(−92) < T^(−7); m₀ values ≤ gcd(Ch₀, N) ≤ T^(a+o(1)); F₁₂ values per m₀ ≤
  (2 + T^(2+o(1)))·T(2/b)^(ξk) = T^(3−ξ+o(1)); representatives ≤ NT^(−6+o(1)); product NT^(2a−ξ+o(1)), 2a = ξ/5.
- **Reproduction section.** Rd only (not run, by rule).

Only read, not re-derived: nothing of the mathematics; the standard facts used without proof (divisor bound, Fejér
kernel tail, the geometric-sum bound) are textbook.

## Quantifiers and losses (item b)

τ fixed first; λ = min(1/1000, τ/100), k = ⌊λL⌋, ξ = τ/10⁵, a = ξ/10 depend on τ only; the shifts h_i, the multipliers
q, s, s′ and the carry patterns are chosen per base inside the contradiction argument; η(τ) exists, not computed;
"sufficiently large" depends on τ only and is uniform in S, the units and the class. Units: trivial bound 1; square-root
cancellation is about N^(−1/2) (|A_b| = N·b^(−O(1))); the theorem gives some N^(−η), η of order 10⁻⁸τ² or less.
Each T^(o(1)) loss is b^(O(L)/log b·log log b) or 11^(16(L+1)) etc., i.e. exponent O(log log b/(λ log b)) in units of
log T: o(1) uniformly, but the factor 11^(16(L+1)) alone needs ln b ≥ 16 ln 11/(λ·(4ξ/5)) ≈ 4.8·10⁸/τ² (τ ≤ 1/10) to
fit under case 2's margin T^(ξ−2a). This is a size, not a gap: the claim names no threshold.

## Against the record (item c)

- EX.5 (ℓ¹ mass of quadratic digit phases): avoided, not contradicted: the quadratic phases are never expanded except
  for < ξk digits in case 1; after differencing only linear digit phases (mass O(log b)) and interval indicators are.
  EX.5's scoped claim concerns arbitrary free factors, which the text does not treat.
- EX.10 (after two differences the alternating sum of four shifted cubes is 6rs′n + const, not constant): the text does
  not need it constant; the n-dependent terms C_ij = 6d²nh_ih_j are kept as inputs, their digits become the
  n-dependent coefficients (15)–(16), handled by the floor partition and the count. No contradiction.
- EX.11 (uniform W(θ) false past 1/3; D′: no positional bookkeeping with known exponents passes L/2): only Weyl's 1/4 is
  used, at moduli N and NT for (2), with a huge margin; D′ concerns EX.6's scheme. No contradiction.

## Kill rules of issue 175 (item d)

Met: absolute rate N^(−η) beats e^(−Kb) for every fixed K; all unit multipliers, no averaging over multipliers; any
placement with |S| ≥ τL; the root interval and sieve (every class mod b − 1 of I_b, each nonempty sieve class);
prime powers and composite, even and odd bases; carries and wrap (patterns with indicators, the discarded overflow);
the actual slope (branches and root spacing convert the count over actual t to Lebesgue measure; the four-corner count
is over t's digits, not over artificial slopes).

## Slips (none affects the result)

1. §2: Lipschitz constant of B_j is T^(1/10+o(1)), stated T^(3/20+o(1)) (harmless overestimate).
2. §2: "separated by at least 1/(bN)" then "spacing at least h/(bN)": the true spacing on 𝓘 is ≥ 6d²h/(bN); the
   second is the one used and holds.
3. (2): the Weyl sum is over [1, N]; it is applied on translates [1 + w, N + w]; same bound (unstated).
4. (9): the walk count is O(q + Pσ + qΔ/σ + PΔ); q and Pσ ≤ 2PΔ are dropped silently; harmless.
5. §4: (9)/(10) are stated for intervals of integers but the hits lie in one class mod d; the text's "regard the hits
   as a subset of all integers" is the repair (density loss 1/d), adequate.
6. The text says (C log b)^L-type losses are T^(o(1)) "uniformly"; true, but the implied threshold is astronomically
   large (above); a record line must not suggest anything computable.

## Lean file (`Slopes.lean`), read, not compiled by me

Scan of rule 5: no `sorry`, `admit`, `axiom` declaration, `native_decide`, `#eval`, `IO`, `unsafe`, `extern`,
`implemented_by`, `elab`, `macro`, `syntax`, `opaque`, `initialize`, `run_cmd`; only `#print axioms` lines (hits of the
word "axiom", harmless) and one `set_option maxHeartbeats`. Seven statements, all integer ingredients: `wrapped`
(one-digit square difference with wrap), `mixed` (the four-corner numerator), `corner` (|mixed| < 1 after clearing D²
forces u = v or y = z), `twoPreimages` (w + 2cx mod b has no three preimages for c prime to b), `complementary`
(the 16-vertex identity (14) as a polynomial identity, without carries), `expansion` ((13) with remainder), `oddSieve`
(the odd sieve class). They prove none of the analytic estimates (2), (3), (9)–(11), the Fourier majorants, the carry
expansion or the counts; the text says so. Each statement matches the use I found in the text.

## `check.py`, read, not run

Tests digit lengths and the sieve for b ≤ 20, the four-corner numerator, the carry-pattern Fourier decomposition,
the fourth difference with carries on Z_J (moving masks 8, 9, 10, 12 = A₃, C₀₃, C₁₃, C₂₃; the complement 15 − i gives
D_uv, correct), fiber counts. It tests ingredients, not the saving; my own tests (Data) repeat the decisive ones
independently.

## Data

Run on the M4 (one process, nice 19), programs and outputs in `A/` (`avg.c`, `lemmas.py`, `run.sh`, `out-*.txt`,
`lemmas.txt`). My own code from our definitions, not from check.py.

- Lemma tests (`lemmas.txt`): (1) the fourth difference (14) with actual carries on Z_J, 14 bases from 4 to 64
  (2^k, 3^k, 5², 7² among them), L ∈ {2, 3, 5, 8}: 10,080 digit cases, 0 failures (the Z_J digits differ from the true
  cube's at 32,540 vertex tests: these are the small shifts outside the asymptotic range, which is why (2) is needed);
  (2) four-corner identity in exact rationals: 3,000 cases, 0 failures; (3) §1 majorant: per-digit constant ≤ 1.393;
  (4) I_b endpoints against the four v-intervals and the sieve class: 239 admissible b ≤ 400, 0 failures.
  No mutants were run; (1), (2), (4) are exact identities whose failure would be seen; (3) only bounds a constant.
- Exact averages over A_b, max over every S ⊆ [0, L) of a given size and every unit vector on S (b = 29: 10 sampled
  units per axis). Max |avg| by |S| = 1, 2, …, L:
  b 20 (L 4): .330 .119 .059 .032; b 24 (L 5): .290 .088 .031 .016 .010; b 25 (L 5): .202 .042 .010 .004 .004;
  b 28 (L 6): .268 .072 .020 .006 .003 .002; b 29 (L 6, sampled): .186 .035 .008 .002 .002 .001;
  b 22 (L 5): ≤ .012 at every size; b 30 (L 6): ≤ .001 at every size; endpoints {0, L − 1} at b = 28: .072.
  At b ≤ 18 |A_b| ≤ 1,112 (b = 5: A_b empty, L = 1), noise-dominated. Large values occur only for one or two positions
  (where no claim is made); at |S| ≥ L/2 the maximum falls with L at every tested base. No resonance; this can
  neither confirm nor refute an asymptotic statement with no η and no threshold.

What cannot be tested: the saving itself (no η, no threshold; the statement is vacuous at every base where A_b can
be enumerated, as EX.6's was); the analytic lemmas (2), (9)–(11) at the asymptotic sizes (T ≥ b^100 needs L ≥ 10⁵).

## Rule breaches of my own

One state time first written before reading the clock (corrected); the detached start command contained a `sleep 0`
(a no-op). The plan-file line of the brief was not written: today's rules forbid plan files.
