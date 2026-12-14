# XII-10: referee B (second independent check of `PROOF-v1.md`), 2026-12-14 16:57–17:30 UTC

Written before opening `CHECK.md` or `check2/`; the last section ("Against the first check") was added after.
Scripts and outputs: `checkB/`. Computations ran on eventeo (`~/research/xii10-refB/`, one process at a time,
`nice -n 10`, `timeout`; about 11 min of CPU in all); on ivory only checks of a few seconds.

## Verdict

**No ERROR and no GAP found. Theorems A, B, D and C hold as stated**, given the cited inputs ([C12], [N], [X5.n],
[X7.1-proof], [X7.R], [X8.2], [X8.5], [X8.2c], XII-9's Proposition A, Theorem W and Theorem 4 rerun at
M₀ = 1,777,778) and the finite computations that are declared part of the theorems (`thresholds.out` §§1–4 and
Computation X). I re-derived by hand every lemma of Parts A, B and the integrality step of Theorem D, and wrote
Theorem C's assembly before reading the author's: the two agree case by case. Three SLIPs (wording, nothing
that changes a statement). My experiments agree with every claim they touch (numbers below).

## The theorems as I would sign them

Notation of the proof: b = 9M + 1, m = 9M, M prime, E = ⌈177m/2000⌉, J, K the ends of [C12].

**Theorem A.** Let (q⁰; t) ∈ {(2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1)} and M ≥ M_A(q⁰, |t|) prime, with
M_A = 1,552,263; 16,161,395; 388,061; 271,314; 136,820 (and 311,261 for the two digits (m ± 3)/2 of (8; ±1)). Then
every digit of the class has J(x) ≤ E − 1 and K(x) ≤ E − 1. *(The thresholds are where the computed inequality (★)
first holds; it holds for every larger M because ℓ is fixed at its value at M_A and every factor of (★) is monotone.)*

**Theorem B.** Let M ≥ 1,777,778 be prime and x a digit, 3 ∤ x, of one of the 16 classes (2; ±τ), τ ∈ {7, 11, 25, 29,
43, 47, 61, 65}, (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49, 59, 67}. (a) If |ν_M(r)| ≥ N_r (r ≤ 12, N as in the proof) then
J(x), K(x) ≤ E − 1. (b) The digits failing the profile are the 150,870 digits at 25,037 primes produced by
Computation X; the list is complete (every such digit makes its prime M ≥ 1,777,778 divide one of 129,152 nonzero
integers of absolute value < 1.82·10¹⁰, and x mod M is then determined), and each has J, K ≤ E − 1 by an exhibited
collision. *(b) is a finite computation; I checked its logic, not its output in full.*

**Theorem D.** Let M ≥ 4,775,437 be prime, a ≠ c in 𝒞₄ ∪ 𝒦₉, not both in 𝒦₉, u + v = L, min(u, v) ≥ 4m/45 − 3.8.
Then [a]^u [c]^v is not nice. *(Via XII-8 Theorem 2 with X₇ (a + c ≠ m, every split) or X₅ / X₃ (a + c = m, u ≥ v / u < v);
Φ ≤ 0.41011, resp. 0.27403, both decreasing in M.)*

**Theorem C.** For every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number. For 1,777,778 ≤ M < 4,775,437
a nice two-run number would have one digit in (4; ±1) with its own end ≥ E, the other in (4; ±1) ∪ 𝒦₉, both runs
≥ 4m/45 − 3.8. For M ≥ 16,161,395 Theorems A and B alone suffice.

## My own assembly of Theorem C (written before reading §8's)

Let M ≥ 1,777,778 be prime and n = [a]^u [c]^v nice. Call a digit *long* if it is a with K(a) ≥ E or c with J(c) ≥ E.
1. XII-9 Theorem 4 with the lists of Computation T at M₀ = 1,777,778 (`thresholds.out` §1; the lists can only
   shrink as M₀ grows, since S₉, S₁ decrease and ½ − Ē_d increases): some long digit x lies in ℛ′(m) = the five
   3 | x classes of Theorem A and the 16 classes of Theorem B. (Odd-q⁰ classes: walls, 900q|τ| ≤ 510,300 ≤ M; 𝒦₉
   = (2; ±1) is not in ℛ′; M | x, 0, m: runs ≤ 13.)
2. x is not in a Theorem B class: (a) for digits with the profile, (b) for the others (completeness of the list).
3. x is not in (2; ±3), (4; ±3), (6; ±3), (8; ±1): their thresholds (largest 1,552,263, and 311,261 for (m ± 3)/2)
   are below 1,777,778. Lemma 7 makes the generic profile automatic above M_I, and the only (8; ±1) digits that can
   fail it are (m ± 3)/2, which have their own threshold.
4. So x ∈ 𝒞₄, and M < 16,161,395 (else Theorem A for (4; ±1)).
5. gcd(x², m) = 9, so by [X8.2c] the run of x is ≤ m/9 + 4; the other digit y has run ≥ L − m/9 − 4 ≥ 4m/45 − 3.8,
   which is > E for m > 12,343. By [C12], y is long on its side. y ∉ {0, m}, M ∤ y (runs ≤ 13).
6. By Proposition A and the walls, y ∈ 𝒦₉ ∪ ℛ′(m); by steps 2–3 (y is long), y ∈ 𝒦₉ ∪ 𝒞₄. Then gcd(y², m) = 9, the run
   of y is ≤ m/9 + 4, and the run of x is ≥ 4m/45 − 3.8 too.
7. The pair: a ≠ c, both in 𝒞₄ ∪ 𝒦₉, not both in 𝒦₉ (x ∈ 𝒞₄), min(u, v) ≥ 4m/45 − 3.8: Theorem D excludes it for
   M ≥ 4,775,437.
Pair types reached: (𝒞₄, 𝒞₄) generic, (𝒞₄, 𝒞₄) with a + c = m, (𝒞₄, 𝒦₉) and (𝒦₉, 𝒞₄) in both orders (a + c = m is
impossible there: c = m − a stays in the class of a). (𝒦₉, 𝒦₉) cannot occur at step 7 (one digit is x ∈ 𝒞₄); it is
handled inside step 1 by [X8.4]. **This is the author's proof of Theorem C step for step; nothing is missing.**

## Findings

No ERROR. No GAP.

**SLIP 1 (header, line 19).** "there only the class (4; ±1) is open (2 or 6 digits per base)": 0, 2 or 6 (for
M ≡ 1 mod 3 the residues ±1/4 may have no cube root; e.g. 0 digits at M = 4,775,437, 9,876,553, 16,161,403 in my run).
§9 says it correctly ("0 or 6 otherwise").

**SLIP 2 (Theorem A statement, line 77).** "an explicit arc of ⌊ℓM⌋ − 7 residues": Lemma 4 gives *at least* ℓM − 7
(M − (d⁺ − d⁻) − 7 with d⁺ − d⁻ ≤ (1 − ℓ)M), and the proof uses only 2T₃ − 1 ≤ ℓM − 7. Wording only.

**SLIP 3 (Lemma 9, line 493).** "(Here G = 9, and 9 ∤ j, 0 ≤ j ≤ 17.)" contradicts the statement's "j = 0 or G ∤ j"
(j = 0 is used for Z_a, Z_b). Wording only.

Remarks (not findings):
- Lemma 8(b)'s proof derives |Σ − ∫| ≤ 2 + π|ζ|ℓ/m, i.e. |c − h| ≤ 4/ℓ + 2π|ζ|/m, and states the weaker (4 + 2π|ζ|)/ℓ;
  harmless (ℓ < m).
- Lemma 8(c): I read "(1 − (0.0111π)²/6)⁻³ ≤ 1.0007, so ≤ 8.005" as correct; it is not literally (see the comparison).
- Lemma 8(d)'s "|g⁗| ≤ 1 for |u| ≤ 0.012" is tight (the series gives about 0.93 + 0.001 at u = 0.012) but true.
- In Theorem D the family could also use X₇ (resonant only at j ≡ 0 mod 4, sum ≈ 0.16 instead of 0.23); the choice X₅/X₃
  is valid, so nothing to change.
- The integrality bound is attained simultaneously: max over all (q_a, q_c, j, η, t_a, t_c) of |L| + |R| is exactly
  4,775,436, and 4,775,437 is itself prime, so M₁ is sharp for this argument.

## What I re-derived by hand

- **Lemma 1, 1′, 2** (cube digit modulo 9 and M with the carry γ_k; square digit 9u_p + ρ_S + [u_p ≥ σ*] at both ends;
  Q(n) along a residue class, α = 3yq⁰², M ∤ α): every identity, including (c)'s window 9Λ − 10 < ι < 9Λ.
- **Lemma 3** (matched arc): κ ∈ {−1, 0, 1} from |𝔡_n| ≤ M − 8; δ ∈ {−1, 0, 1} from n = 0; all six (κ, ε) cases, with the
  two impossible ones; γ = 1 for z ≥ Λ + 2, γ = 0 for z ≤ Λ − 4 (the ambiguous carry values z ∈ [Λ − 3, Λ + 1] never lie
  in the arc); 1 ≤ z − δ ≤ M − 2. The reductions at z ∈ {0, 1, M − 2, M − 1} are handled in Proposition 5 (at most 8
  pairs: two roots of a quadratic modulo M times one p).
- **Lemma 4** (uniform rectangle; the "worst phase"): it is a *proved* supremum, not a sampled one. The comb of q⁰
  phases is 9/q⁰-periodic (a·i mod q⁰ is a permutation), gaps ≤ 9/q⁰ + 3|t|/M; case 1 (a traverse contains 0) gives
  W = ℓ ≤ 1 − ℓ; case 2 gives W ≤ g/2 + ℓ ≤ 1 − ℓ. N₀ ≥ (E − 6)/q⁰ − 1 holds for both ends (low: E positions; high:
  [2, E − 5], E − 6 positions).
- **Proposition 5, Lemma 6, Lemma 7, Theorem A's step 1–4**: the reduction of Proposition 5's inequality to (★); every
  ingredient of ε̄_S and its monotonicity (sinc² with Lipschitz π and |rT₃/M − rℓ/2| ≤ 4r/M; sin u ≥ u(1 − u²/6); the
  tail term); Lemma 7's 2-adic argument and the (8; ±1) exception (x = (m + 3t)/2, profile ν(4k) = k, |ν| ≥ M/4 − 10
  otherwise). (★) at M_A for (4; ±1) by hand: both sides 2.4925·10⁻⁴. M_I = q⁰²(N − 1)³ + R³t² + 1 for all five classes.
- **[X7.R]** (Lemma R of XII-7): reread; periodised triangles, Gauss sum of modulus √M with leading coefficient
  aα/2 ≢ 0 (M odd).
- **Theorem 1w and (W)**: support condition ⇒ 0 < a_i − b_j < m; Σ_h F|P|² = b‖α‖² (f vanishes at nonzero integers);
  Cauchy–Schwarz; h = ±(2m + 1), ±2m terms; total constant 3π²/(4b³).
- **Lemma 8**: (a) the cot form and its closed form, also the fourth-difference form for φ² (coefficients 3/8, −1/4,
  1/16); (b) the Euler–Maclaurin bound, |H′| ≤ π/2 − 2/π; (c) the envelope 8.005/(πu(u² − 4.000001)) from (m/ℓ)³ ≤
  8(1 + 10⁻⁶); (d) 128/(π(|ζ| − 4)⁵) from (cot πu)⁗ = 24/(πu⁵) + g⁗.
- **Lemma 9**: Fourier on ℤ/m; (r − jM)a/m + jMa/b = (a/m)(r − j′); r = 0: K_T(−js/G), ‖js/G‖ ≥ 1/G; r ≠ 0:
  ν ≡ r·s (mod M), |ν| ≥ |ν_M(r)|. **No main term at 9 ∤ j**: correct, the only h with ν = 0 is h ≡ 0, which for 9 ∤ j is
  r ≡ jM (mod m), |r| ≈ M ≫ 12, inside the tail.
- **Theorem B(a)**: ērr₀ ≈ 0.059 recomputed by hand from h(r/2), μ₀ = 11.2995 and τ₀(12) ≈ 0.016; Ξ = 1.2033; the
  non-resonant term 0.45808 at M₀ by hand ((√m/t)(3bΞ/t − ½), t = 707,997); monotone in m. The split q⁰ | p (Lemma 9
  for P, Q) / q⁰ ∤ p incl. j = 9 (|P||Q| ≤ 1, ϱ ≥ 1/q⁰ − p|τ|/(q⁰m₀)); w̄_j; κ argument monotone.
  Read `lib10.certU`, `errU`, `thrA_holds`, `boundD_*`: they compute what the text says.
- **Computation X logic**: q⁰²ν³ − r³τ² ≠ 0 (v₂ ≡ 1 or 2 vs 0 mod 3); |D| ≤ 16·1042³ + 1728·67² < 1.82·10¹⁰; two prime
  factors ≥ 1,777,778 would exceed it; trial division to 181,020 > √(1.82·10¹⁰) leaves 1 or a prime; x₀ = τr(q⁰ν)⁻¹
  satisfies both congruences for each sign of τ; `exc.in` has the 16 classes × 12 values of r with the right N_r
  (129,152 integers). **Why finitely many:** M | D ≠ 0 with |D| bounded. **Why complete:** every exceptional
  digit gives such a D.
- **Theorem D**: d_j(X₇) = 27·dist(jX′, 3Mℤ); the congruence 27j³q_a t_c ≡ q_c(q_aη + 2jt_a)³; the three pair types
  (and an exhaustive enumeration: only (4, 4) has solutions, 14 of them, all with 4η + 2jt_a = 3jt_c); c′ ≡ t_at_c·a′
  mod 3M (x′ ≡ t_x mod 3); M ∤ X₇ via d₉; the family: 4a′³ = 3Ma₀ + t_a with a₀ odd, phases 5i/(3M) and ½ − 5j/(6M),
  T₁ ∈ [0.4M − 3.9, 0.45M]; the resonant sum ≈ 0.2326 by hand (j = 2: 0.1695; j = 4: 0.0441; j = 6: 0.0081; …);
  E(θ, 9, m) = 24√m(m + 1)/((4m/45 − 7.8)m) = 0.04118 at M₁. XII-8 Theorem 2's hypotheses: 27 | a³, a²c, ac², c³;
  X₇ is designated for every split, X₅ for u ≥ v, X₃ for u < v; m ∤ a², c²; T₁ ≤ L/4 < M; Lemma 5's θ ≤ w/m, w ≤ L/2,
  θ ≤ 1/10, (1/5 − θ)m = m/9 + 3.8; G | X.
- Counts: 200,353 primes in [1,777,778, 4,775,437), the largest 4,775,431; 907,297 primes up to 16,161,395; the first
  prime ≥ 1,777,778 is 1,777,781 (own sieve).

What I only read: [C12], [N], [X5.1]–[X5.5], [X7.1-proof], XII-8 Theorem 2 and Lemma 5 (independently checked
there), XII-9's Computation T code and Theorem W; the Python of `lib9`; `probe.c` beyond its digit form.

## Experiments (`checkB/`)

**E1. Exact ends of the residual digits above M₁** (`ends.c`, own enumeration by brute force over x′ < 3M and x < m,
class by definition incl. lowest terms; J, K from the b-adic and ordinary expansions by exact 128-bit recursions;
validated against Python big-integer digit definitions on every class digit at M = 211 and 1,009 (342 digits, 0
mismatches)). Nine primes: 4,775,437; 4,775,447; 5,500,067; 6,200,003; 8,000,009; 9,876,553; 12,000,017; 16,161,403;
23,456,789 (`ends.out`, `ends_b.out`; all of XII-9's ℛ(m), 27 + 5 classes, plus 𝒦₉). **No digit of ℛ(m) has an end ≥ E.**
Largest end/m per class over the nine primes: (2; ±3) 0.0590, (4; ±1) 0.0292, (4; ±3) 0.0119, (6; ±3) 0.00025,
(8; ±1) 0.00027; 3 ∤ x ≤ 0.00035. (𝒦₉ digits reach K = 0.108·m at M = 23,456,789 and J = 0.097·m at M = 8,000,009,
as expected: that is why XII-8's middle theorem exists.)

**E2. Lemmas 2–4 and the count of Lemma R against true collisions** (`exp1.py`, own construction of Lemma 4's
rectangle: for every residue class and lift the window of c₁ consecutive n minimising W; digits from the expansions,
not from [N] or [X5.1]). Six primes 40,009–40,099, 12 digits per class, both ends: 120 digit-ends.
- Lemma 4: W ≤ (1 − ℓ)M every time; largest W/((1 − ℓ)M) per class 0.977, 0.872, 0.978, 0.952, 0.978 (the bound is
  nearly attained, as the proof's KT-A says).
- δ ∈ {−1, 0, 1} every time (asserted).
- Lemma 3: 58,215 solutions of the congruence inside the rectangles, **every one with 2 ≤ z ≤ M − 3 an equality of
  the two real digits** (5 with z at the edge); the weighted count of real collisions is never below the congruence
  count.
- Lemma R: |N_cong − (T₁²/M)S₂|/(√M·T₁T₂T₃) ≤ 0.053, 0.022, 0.056, 0.044, 0.073 per class.

**E3. Lemma 9 / Lemma 8 on real digits, including the digits next to the exceptional set** (`gen2.py`, `lemma9.c`).
Digits (`dig2t.in`): 10 class digits at M = 1,777,781 (first prime ≥ 1,777,778), 30 exceptional digits (the first 5
primes of `exc_digits.in`, 1,778,159–1,779,361) and 54 *border* digits: digits with N_r ≤ |ν_M(r)| ≤ N_r + 6 for some r
(so just outside the exceptional set, satisfying the profile), found by my own factoring of q⁰²ν³ − r³τ² at primes
1,777,778 ≤ M ≤ 3·10⁶. For each digit: four progressions with step s (low-end a_i, high-end a_i, b_j, random start),
both Hann windows, every j ∈ {0, …, 17} \ {9}, exact T: 752 (digit, progression, window), **12,784 comparisons**.
- Lemma 9 with the *exact* c(r − j′) of Lemma 8(a) (computed from integers; the closed form itself checked against direct
  sums, E5), the digit's own |ν_M(r)| and the tail τ_j(12): **largest |S_j − main|/bound = 0.482** (an exceptional
  digit, |ν_M(3)| = 76, j = 13); border digits ≤ 0.209; class digits ≤ 0.030.
- The uniform bound errbar_j of §7 (h + 2·10⁻⁵, μ₀, t₀, N_r), on the 8,704 comparisons whose digit has the profile
  (class and border): **largest ratio 0.099** (a border digit); second moment against errbar⁽²⁾: largest 0.037.
No bound is approached; the "no main term at 9 ∤ j" claim holds on every exceptional and border digit tested.

**E4. Exceptional digits, exact ends by my own code** (`ends2.c`, validated against `ends.c` on 282 digits).
A sample of `exc_digits.in` (every 650th prime with M ≤ 2·10⁸ and the largest such, 30 primes from 1,778,159 to
199,997,113, 180 digits): exact J and K from the expansions: **none ≥ E; largest end 0.00053·m** (`ends2.out`).

**E5. Small checks on ivory.** Lemma 8(a)'s closed form against direct summation (300 random (m, ℓ, ζ, θ₀): largest
difference 3·10⁻¹⁴). Theorem D's integer equation enumerated exhaustively (above).

## What I did not check

- The output of Computation X in full (only its logic, and E4's sample), and `probe.c`'s search order (irrelevant to
  soundness: only exhibited witnesses decide).
- XII-9's Computation T rerun at M₀ = 1,777,778 (`thresholds.out` §1): I read the code path and checked the
  monotonicity argument that makes the shorter list valid, not the numbers S₁, S₉ themselves.
- Lemma 8(b)–(d)'s constants were re-derived but not re-evaluated numerically beyond E3.
- The inputs from XII-5, XII-7, XII-8, XII-9 beyond the hypotheses (read, not re-proved). §§9–10 (bridge, estimates
  for 3M, 8M) are not part of any theorem; not checked.

## Against the first check (added after reading `CHECK.md`)

Agreement: same verdict (no ERROR), same theorem statements, same case-by-case assembly of Theorem C (its steps 1–4 are
my steps 1–7), same reading of Theorem D's integrality step and of XII-8 Theorem 2's hypotheses in both orientations.
No disagreement on any point of substance.

**What it found that I did not.**
- Its SLIP 1 (Lemma 8(c), 1.0007·8 = 8.0056 > 8.005): correct; I passed over this line. The true factor 1.00061 gives
  8.0049, so the envelope holds; I agree it is a slip.
- Its GAP 1 (the (8; ±1) digits: "≥ (M − 3)/4" should be "≥ (M − 3)/4 − 9" after adding k): I used the corrected bound
  in my own re-derivation (above: M/4 − 10) without flagging the wording; I agree it is wording only.
- Its GAP 2 ("exactly 25,037 primes" is proved in the form "the exceptional digits lie at these primes and are all
  listed"): agreed; I also read it that way without flagging it.
- Its SLIP 2 (`compX.sh` deletes the witness file): not looked at by me.
- It ran the bridge (1,777,778 ≤ M < 4,775,437) and recomputed every constant and Computation X in full. I did neither
  (outside my brief); my experiments are smaller and different in kind (E2: Lemmas 3, 4 and Lemma R against true
  collisions on my own rectangles; E3: Lemma 9 with exact c on border and exceptional digits at true size; E1, E4: own
  exact ends), and agree with all its numbers where they overlap (e.g. largest exceptional-neighbour end 0.00053·m in
  both; class maxima of ends above M₁ of the same size: mine 0.0590, 0.0292, 0.0119 vs its 0.0618, 0.0369, 0.0127 on
  more primes).

**What I found that it did not.** Only my three SLIPs (header "2 or 6 digits per base" should allow 0; Theorem A's "arc of
⌊ℓM⌋ − 7 residues" should be "at least ℓM − 7"; Lemma 9's parenthesis "9 ∤ j, 0 ≤ j ≤ 17" contradicting j = 0). None
affects a statement.

**Minor difference of wording only.** It reports the integer equation of Theorem D as solvable "only for (4, 4), (2, 2)";
I enumerated only the three pair types the proof uses and found solutions only for (4, 4). Same fact.
