# XII-12, referee B: second independent check of `PROOF-v1.md` (2026-12-14, 21:43–22:13 UTC)

**Verdict: correct as written. No ERROR, no GAP.** Theorem E (every prime M ≥ 631) and the Corollary (every prime
M ≥ 367,001) hold. I re-derived the whole analytic part by hand: digits, windows, criterion, placement, hexagon,
Fourier count, discrepancy and threshold. I reran the finite parts with my own code: exact ends for every
class digit with M < 5,077, 30 exact ends above the threshold, 2,000 of the author's witnesses and the threshold
itself. Everything agrees. The findings are SLIPs in the run record (§7) and one piece of harmless slack. The
analytic margin is thin (g(1 − E₀) = 1.0000111 at M_an), but the bound is rigorous, uniform in M and reproduced
exactly.

I wrote this report before opening `CHECK.md` or `check2/`. The last section was added after.

## 1. The statements as I would sign them

Notation: M is prime, m = 3M, b = m + 1, L = ⌈b/5⌉ and U = ⌈13m/100⌉. 𝒦₃(m) is the set of x = 3x' with
0 < x' < M and 3x'³ ≡ ±1 (mod M). This is the same as gcd(x², m) = 3 and x³ ≡ ±9 (mod 9M), and it is the
G = 3 class of XII-8. J and K are the ends of `bridge.c`, `J_exact` and `K_exact`:
- **J** is the number of steps j = 0, 1, … ≤ L − 2 that run before the first repeat among the b-adic digits of
  x²/m² and −x³/m³.
- **K** is the largest u ≤ L − 1 for which the forced high digits are pairwise distinct. These are S_i with
  z₂ ≤ i ≤ u − 4 and C_i with z₃ ≤ i ≤ u − 5. K = 7 if they already repeat at u = 8.

> **Theorem E.** For every prime M ≥ 631 and every x ∈ 𝒦₃(3M): J(x) ≤ U − 1 and K(x) ≤ U − 1. Consequently
> J(x), K(x) < 0.13·m and J(x), K(x) ≤ L − ⌈7m/100⌉. At M = 619 the bound fails (x' = 477, t = −1: K = 244 ≥ U = 242).

The proof has three parts:
- **631 ≤ M < 5,077:** exact ends.
- **5,077 ≤ M < 654,400,000:** verified witnesses. This finite computation is part of the proof.
- **M ≥ 654,387,561:** the analytic part, Theorem A. It uses only the trivial bound |G| = √M for a complete
  quadratic Gauss sum modulo M.

> **Corollary.** For every prime M ≥ 367,001, no nice two-run number [a]^u[c]^v (a ≠ c, u, v ≥ 1, u + v = L) in base
> 3M + 1 has a, c ∈ 𝒦₃(3M).

The Corollary rests on Theorem E, on XII-8 Theorem 3 (not re-checked here) and on the C12 reduction
"nice ⇒ u ≤ K(a), v ≤ J(c)" (not re-checked here).

**What this gives for conjecture 12, and what it does not.** It disposes of one family: the words whose two digits
both lie in 𝒦₃(3M), for every base b = 3M + 1 with M ≥ 367,001. Below that, XII-8 Corollary 4 together with the
exact run (m ≤ 10⁶) and the XII-8 §8 run (10⁶ ≤ m < 1,101,000) covers the same family, as XII-8 states. I did not
re-check that.

It does not close a single base above 10⁶. The digits outside 𝒦₃, and the mixed pairs, are untouched. The text says
so itself (line 8). §10 is a judgement and is not claimed. I checked its reduction arithmetic and it is right:
(U − 1) + (L − U) < L, and 2(L − U) < L because L < 2U.

## 2. Findings

**ERROR:** none.

**GAP:** none. Every step of §2–§5 follows from what is written. The few one-line inferences the text leaves implicit
are routine; I supplied each one in §3.

**SLIP**
1. **§7, kill-test table: the record is incomplete.** K2's large-M part "crashed … must be rerun". K3–K5 are "not yet
   run". K1 (8 large primes) and K6 are "running at hand-back". Yet the table ends "No kill rule triggered", and the
   header (line 6) cites `check.out` as the test of every lemma. As written, v1 does not record those tests as passed.
   This does not affect the proof, whose lemmas are proved in the text. My own experiments cover K2–K4 (§5 below).
2. **Lemma 6, the bound |S(j)| ≤ (2a + 1 + 2 min(a + 1, 1/|sin 3πθ|))/(2|sin πθ|).** The four-term formula gives
   2a + 2 min(…) in the numerator: the moduli are a + |G(−3θ, a+1)| + a + |G(3θ, a+1)|. The "+1" is slack on the
   safe side. It is not an error, and the threshold is computed with it, so it costs about nothing.
3. **Lemma 4 statement.** (iii) does not mention σ. σ and n are fixed by the construction in the proof, and the
   statement is used only through (iii), so this is harmless. The statement could say "with n, σ as in the proof".
4. **Corollary proof, line 58.** "max(u, v) ≤ U − 1 < 0.13m + 1 − 1" is a clumsy way to write U − 1 < 0.13m. It is
   correct.

## 3. What I re-derived by hand

**Class (§0).** x = 3x' with M ∤ x' is exactly gcd(x², 3M) = 3. Then:
- X − 9t = 9(3x'³ − t) ≡ 0 (mod 9M), so X = Pm + 9t with 3 | P.
- s = 9x'² mod 3M = 3r with r ≡ 3x'² (mod M), and r³ ≡ 27x'⁶ = 3(3x'³)² ≡ 3.
- The class has 2, 6 or 0 elements as stated.

**Lemma 1 (digits).**
- (a) is long division: frac(bⁱZ/m^e) = (bⁱZ mod m^e)/m^e.
- (b) Let T_j be the truncation of Y = R/m^e. Then T_j m^e − R = w b^{j+1} with w ∈ Z, and w ≡ −R b^{−(j+1)} = c_j
  (mod m^e), so T_j/b^{j+1} = w/m^e + R/(m^e b^{j+1}) ∈ [0, 1).
  - For 0 < R < b^{j+1}: I = 0.
  - For R < 0: I = [c_j = 0].
  - The digit is ⌊(b(c_j + I m^e) + R/b^j)/m^e⌋. This gives the two stated formulas, under the exact hypotheses
    0 < R < b^j, resp. −b^j ≤ R < 0.

**Corollary 1 (closed forms).**
- b^i ≡ 1 + im + C(i,2)m² (mod m³), and b^{−n} ≡ 1 − nm + C(n+1,2)m², with C(−n,2) = C(n+1,2).
- High square: m(x²/m² + ix²/m) = q + s/m + i(qm + s) ≡ θ_S + 3ri, exactly, because s = 3r.
- Low square: −x²/m = α₀ + β/m − m.
- Low cube: c_j ≠ 0 because M ∤ x'. Since gcd(b, m) = 1, m³ ∤ bc_j, so ⌊(bc_j − 1)/m³⌋ = ⌊bc_j/m³⌋.
- ⌊b·frac(G/m)⌋ = ⌊ρG⌋ − b⌊G/m⌋ ∈ [0, b).
- **Ranges.**
  - Low square, position j ≥ 2: needs x² < b^j, true from j = 2 on.
  - Low cube, position j ≥ 3: needs X ≤ b^j, true from j = 3 on.
  - High: every index.
  - Excluded positions: low square 0 and 1, low cube 0, 1 and 2. None of them is used in any window. The low
    square window starts at p = 3, i.e. position 2. The low cube window ends at k = −4, i.e. position 3.

**Exact quantities.**
- F(k) = 3Q(k) + θ_C(k), because Xk/m = Pk + 9tk/m.
- Q(k) ≡ 3t·C(k,2) + P'k (mod M), because X/3 = 9x'³ ≡ 3t.
- Q(k + M) ≡ Q(k), because M is odd. So the complete sum over k mod M is well defined.
- h(k + 1) − h(k) = 3t/M.
- ρ·3rp = 3rp + rp/M, so y(p) = frac(η + rp/M).

**Lemma 2 (windows).**
- J is the number of clean steps. So J ≥ U means steps 0, …, U − 1 are clean, which needs U − 1 ≤ L − 2.
- A cube–square equality at positions ≤ U − 1 is a repeat at step max(j, j'), so J ≤ U − 1.
- z₂ ≤ 1: if S₀ = 0, then b²x²/m² ∈ [9, b).
- z₃ ≤ 2: if C₀ = C₁ = 0, then b³X/m³ ∈ [27, b).
- The forced sets are nested in u, so a repeat at u = U gives K ≤ U − 1.
- The high windows [1, U − 4] and [2, U − 5] lie inside [z₂, U − 4] and [z₃, U − 5].
- 8 ≤ U ≤ L − 1 for M ≥ 23.

The text checks the "window table". I checked it again myself:
- High: k ∈ [2, U − 5] (span U − 7) and p ∈ [1, U − 4].
- Low: k ∈ [−U, −4] ↔ positions [3, U − 1] (span U − 4), and p ∈ [3, U] ↔ positions [2, U − 1].

**Lemma 3 (criterion).** From (2): F − S = mz + h − 3n, so ⌊ρF⌋ = ⌊ρS⌋ + bz + ⌊y + ρ(h − 3n)⌋.

I also proved the **converse**, which the text does not claim. Replacing n by n + M shifts ρ(h − 3n) by exactly −b,
because ρ·3M = b. So there is exactly one n in the class rp − Q (mod M) with y + ρ(h − 3n) ∈ [0, b), and the
digits are equal iff for that n the value lies in [0, 1). So the criterion is an equivalence, with a unique n. My
experiment 2 confirms this.

**Hexagon.**
- B = Σ_{|u|≤a}(6a + 1 − 3|u|) = (2a + 1)(6a + 1) − 3a(a + 1) = 9a² + 5a + 1.
- The column descriptions for t = ±1 are right.
- B_a − B_a ⊂ 𝒮 = {|u| ≤ 2a, |v| ≤ 6a, |3tu + v| ≤ 6a}.
- B_a and 𝒮 inject mod M (12a < M), so the mod-M autocorrelation is the integer one.

**Lemma 4 (placement). Both signs.**
- **Pieces.** P_n = [3n + H₃, 3n + 1 − 2H₃ − δ] and N_n = [3n − 1 + 2H₃ + δ, 3n − H₃].
  - Gaps: 2H₃ and γ = 1 + 4H₃ + 2δ.
  - Piece length: 1 − 3H₃ − δ.
  - Period: 2(1 − 3H₃ − δ) + 2H₃ + γ = 3 ✓.
- **Covering.** I checked both cases.
  - α inside a long piece: take c = α.
  - Otherwise the first gap ends at g < α + 3/M + γ, whether α lies in a gap or in a short piece.
  - So c + 3/M < α + γ + 6/M ≤ α + ℓ.
  - ℓ ≥ γ + 6/M ⇔ 3(S − 4a) ≥ M + 24a + 8/3 + 6 ⇔ 36a ≤ 3S − M − 26/3.
  - With S ≥ U − 7 this is implied by 36a ≤ 3U − M − 30, the definition of a.
  - The progression {α + 3i/M} is the same set for t = ±1.
- **σ = +1.**
  - y₀ ∈ [H₃, H₃ + 1/M) and |v| ≤ 6a, so y = y₀ + v/M ∈ [0, 12a/M + 1/M) with no wrap.
  - D = D(K) + 3tu/M ∈ [0, 1 − H₃ − δ].
  - y + ρD < D(K) + 2H₃ + 1/M + 1/m ≤ 1, using δ = 1/M + 1/m. Also ≥ 0.
- **σ = −1.**
  - y₀ ∈ [1 − H₃ − 1/M, 1 − H₃), so y ∈ [1 − 2H₃ − 1/M, 1) with no wrap.
  - Z + D ≤ (1 − y₀) + D(K) + H₃ ≤ D(K) + 2H₃ + 1/M.
  - y − ρD > 1 − D(K) − 2H₃ − 1/M − 1/m ≥ 0, and y − ρD ≤ y < 1.
- **Signs.** The signs are right in both cases.
- **(i) and (ii).** (i) holds by the K-range [k_lo + 2a, k_hi − 2a]. (ii) holds because 2N − 1 ≤ U − 4 ≤ |𝒫|.

**Lemma 5 (count).** I redid the expansion:
- Summing over p forces z = r(l − j), and the factors M⁻¹ and M cancel.
- l = 0, j = 0 gives Main = (B/M²)(N/M)M = NB/M².
- The other l = 0 terms have modulus Main·V(j)P_rel(rj), since ŵ(z) = N·P_rel(z)/M.
- For l ≢ 0, |G(l, i)| = √M: Q is quadratic mod M with leading coefficient 3tl/2 ≢ 0, M is an odd prime ≠ 3, and
  the sum is well defined mod M (above).
- Ŵ ≥ 0, ŵ ≥ 0, ΣŴ = 1 and Σŵ = 1 give |C_*| ≤ √M.
- (a) lifts every nonzero term to k = K + u ∈ 𝒦 and p = p₀ + w ∈ 𝒫 with rp ≡ Y + v. Lemma 4(iii) and Lemma 3
  then apply.

**Lemma 6 (discrepancy).**
- **Small j.** z(j)³ − 3j³ is a nonzero multiple of M, so |z|³ ≥ M − 3J₀³ ≥ Z₀³. The same holds for differences,
  so the positive z's are ≥ Z₀, 2Z₀, … and likewise the negative ones. Jordan's inequality gives
  P_rel ≤ (M/(2N|z|))². Both signs of j together give ζ(2)(M/(NZ₀))².
- **Large j.** I recomputed S(j) column by column:
  - u ≥ 0 gives Σ e(θ(3a − 3u + 1)) − (a + 1)e(−3aθ).
  - u < 0 gives a·e(θ(3a + 1)) − e(−3aθ)Σ_{w=1}^{a} e(3θw).
  - The sum is the text's formula.
  - The angle ranges are right: 3|θ| ≤ ½ in the first range, and |sin πθ| ≥ ½ in the second.
  - Σ_{z≠0} P_rel = M/N − 1.

**Theorem A and the threshold.**
- a ≥ (0.17M − 65)/36, using ⌊n/36⌋ ≥ (n − 35)/36.
- N ≥ (0.39M − 4)/2 and B ≥ 9a².
- Each bound is uniform for M ≥ M₀: α and ν are lower bounds for every M ≥ M₀. √M ≥ isqrt(M₀). The sine lower
  bounds use y ≤ y_max(M₀) and π ∈ [PL, PH]. M/a ≤ 1/α.
- So `anal.py`'s ok(M₀) is a statement about all M ≥ M₀, and its bisection needs no monotonicity.
- I recomputed the threshold with my own code (`checkB/anal_b.py`): **654,387,561** exactly.
  - At M₀: g = 1.001122, E₀ = 0.001110 (small 1.0239·10⁻⁴, large 1.0072·10⁻³), g(1 − E₀) = 1.0000111.
  - At M₀ − 1: 0.9999720.
  - Keeping B = 9a² + 5a + 1 and separate sine factors does not move the threshold.
  - With the exact a, N, B at M = 654,387,561 the value is 1.000011. a sits at its lower bound there, so the
    margin really is about 10⁻⁵, but the inequality is exact rational arithmetic.
  - Lemma 6 needs M ≥ 3·500³ + 650³ = 649,625,000 < M₀ ✓.

**The witness semantics.** `wver.c` checks the following:
- A record's low witness has cube position in [3, U − 1] and square position in [2, U − 1]. Both digits come from
  Lemma 1(b), with b⁻¹ = 1 − m (mod m²) and 1 − m + m² (mod m³); both are right. They are equal, so J ≤ U − 1 by
  Lemma 2(a).
- A high witness has indices in [z₃, U − 5] and [z₂, U − 4], with z₂ and z₃ computed and digits from Lemma 1(a).
  These are forced digits at u = U, so K ≤ U − 1.
- **Completeness:**
  - Its own segmented sieve, exact record order, and no trailing records.
  - The digit count 2/6/0 with three of each sign when 6. This is all of 𝒦₃.
  - The 66 block ranges are contiguous from 101 to 654,400,000. I re-read `blocks.ver`: 66 OK lines, 34,010,340
    primes, 68,017,748 digits, 136,035,453 ends_ok, 43 fails, bad = 0, every fail at M ≤ 5,059.
  - The 10 fails with M ≥ 631 (largest M = 5,059) are all covered by the exact ends of §6.1, which I recomputed.
- **Overflow:** m³ < 2⁹³ and b·c < 2¹²⁴, and mm128 is only ever used with moduli < 2¹⁰⁰.

**Corollary arithmetic.**
- L − ⌈0.07m⌉ > 0.13m − 0.8 is an integer. Also ⌈0.13m⌉ − 2 < 0.13m − 0.8. Hence U − 1 ≤ L − ⌈0.07m⌉. I also
  checked this by machine for every M ∈ [23, 2·10⁶).
- So W = max(u, v) ≤ U − 1 gives w ≥ ⌈7m/100⌉.
- XII-8 Theorem 3 with G = 3 needs, for (a) M > 343,543, and for (b) m ≥ 1,101,000, i.e. M ≥ 367,000. Its class
  𝒦₃ is the same as here (x³ ≡ ±9 mod 3m).

**Only read, not re-derived:**
- XII-8 Theorem 3 itself (checked twice elsewhere).
- The C12 reduction.
- `wit.c`, the generator. Its correctness does not matter, since the verifier decides.
- The author's `ends.c`, `validate.c` and `check.py`.

## 4. Experiments

All on eventeo under `nice -n 10` and `timeout`, one process at a time, about 15.5 min of CPU in total. About 10 of
those were a first run of `exp12.py` that I killed: it formed b^j for j ≈ 10⁸ in an assertion. I fixed it and
reran. Code and outputs are in `checkB/`; `checkB/anal_b.py` ran on ivory (seconds).

| # | what | result |
|---|---|---|
| E1 | Closed forms (Corollary 1) against **literal** digits: b-adic via R·(m^e)⁻¹ mod bⁿ, checked against the exact-division recurrence; real via ⌊Z bⁱ⁺¹/m^e⌋. 20 class digits at M = 10,007, 10,037, 10,061, 1,000,003 (M ≡ 1, 6 digits), 1,000,037, 1,000,121, 660,000,071, 660,000,101, 660,000,239. All window positions up to 1,500 (10⁴) or 600/400 (larger), plus 200 random positions per digit over the whole window, against Lemma 1 digits. Also the identities F = 3Q + θ_C, Q mod M, h-steps, y(p) and r³ ≡ 3. Lemma 1(b), my formula, against literal b-adic digits at 34,700 positions. | 79,900 comparisons in the claimed ranges: **0 failures**. Excluded positions: low square position 0 fails for all 20 digits. Low square 1 and low cube 0, 1, 2 never fail in this sample. Lemma 1(b): 0 failures. Identities: 400 checks pass (`exp12.out`). |
| E2 | Torus criterion, both directions, at M ≈ 10⁴ and 10⁶, both ends. 14,631 (k, p) pairs: random pairs, plus **every** equal-digit pair inside the windows at M = 10,007 and 10,037 (5,031 pairs). Also 187 pairs constructed to satisfy (2)+(3). | criterion ⇔ equal digits on all 14,631 pairs (0 disagreements; never two admissible n). 187/187 constructed pairs have equal digits. |
| E3 | **Exact ends from the definitions above the analytic threshold**, with my C code `endsB2.c`. J uses the exact b-adic division recurrence, division-free; K uses long division in base-m limbs. 30 class digits: 6 primes just above 654,400,000, M = 660,000,337 (M ≡ 1, all 6 digits), and 2 primes each near 7·10⁸, 8·10⁸ and 9·10⁸. Validated first against my Python big-integer ends on all 38 digits of 600 ≤ M < 700. | **All 60 ends < U.** Largest 0.10942·m (M = 654,400,133, K), then 0.10533·m and 0.09824·m. Many ends are tiny (≈ 10⁻⁵·m). (`big_ends.out`) |
| E3b | Same code on every class digit of every prime 5 ≤ M < 5,077 (1,314 digits), against the author's `small_ends.out`. | identical J, K on all digits with M ≥ 23. The only differences are M = 5 and 11 (L − 1 < 8, where bridge.c sets K = L − 1). For M ≥ 631: 373 primes, 1,102 digits, every end < U, largest 0.125867·m (M = 1,009, x' = 676) ✓. 27 digit-ends ≥ U below, largest M = 619 (x' = 477, K = 244, U = 242) ✓. §6.1 confirmed independently. |
| E4 | **2,000 of the author's witnesses**, drawn at random (seed 7) from 5 blocks: [101, 10⁷), [6, 7)·10⁷, [25, 26)·10⁷, [47, 48)·10⁷ and [650,000,000, 654,400,000). 200 digits per block, both ends. For each: windows with my own U, z₂ and z₃, and digits by my own code. The 5 blocks' prime lists compared with my own segmented sieve. Class membership and class size per prime. | **2,000/2,000 verified**, 0 bad. 5/5 prime lists complete and exact. 1,000/1,000 class checks pass (`wsample.out`). |
| E5 | Lemma 4 constructed exactly as written (K, n, σ, Y, p₀) for 16 real digits at M ≈ 10⁴, 10⁵, 10⁶ and 6.6·10⁸, both ends. (3) tested at the boundary of 𝒮: for each u, both extreme v, plus random interior points and the corner columns u = 0, ±2a. | 38,592 points: **0 failures**. The covering condition, window containment and both σ occur (`exp5.out`). |
| E6 | Threshold (`anal_b.py`, my code). | 654,387,561 reproduced exactly (above). |

## 5. What I did not check

- XII-8 Theorem 3 and the C12 reduction: I only verified that the hypotheses match.
- The full witness set: I sampled 2,000 and re-read the merged totals; the first check re-verified every witness.
- `wit.c`, `ends.c`, `validate.c`, `check.py`, `esq.c`.
- §6.3, the certificate route: not used.
- §8, the outside answers' errors: read; they agree with my derivation where the proof uses them.
- §10: a judgement only.
- I did not compute E_sq exactly at any M.

## 6. Against the first check

*(Written after opening `CHECK.md`, 22:11 UTC. Nothing above was changed afterwards, except the date range in the
title line.)*

**Disagreements: none.** Both checks have the same verdict: no ERROR and no GAP. The statements, the threshold
654,387,561 (and its margins 1.0000111 / 0.9999720) and the §6.1 data match exactly.

**Found by me, not by the first check:**
- **Criterion converse (§3).** Lemma 3's criterion is an equivalence with a unique n, because n ↦ n + M shifts
  ρ(h − 3n) by exactly −b. I tested it on 14,631 pairs, including every equal-digit pair in the windows at two
  primes. The proof uses only sufficiency, so this is a strengthening, not a finding against the text.
- **Exact ends where no witness exists (E3).** My 30 digits lie above 6.544·10⁸: 6 primes just above the witness
  range, M = 660,000,337 with all six digits, and primes near 7, 8 and 9·10⁸. That is the region where the theorem
  rests on the analytic part alone. The first check's large-M ends (26 digits, 5.13·10⁸ ≤ M < 6.544·10⁸) are all
  inside the witness range. All 60 of my ends are < U, the largest 0.1094·m.
- **Lemma 4 statement (my SLIP 3).** (iii) leaves σ and n to the proof. This is cosmetic.

**Found by the first check, not by me:**
- **Its SLIP 2.** `check.py` section F does not compare E_sq with the bound. I did not read `check.py`.
- **Its SLIP 4.** The wording "27 genuine digit-ends ≥ U" (§6.1) and NOTES' "10 genuine, 33 artefacts" among the
  43 fails can read as contradictory. I computed the same numbers (27 violations, all M ≤ 619; the 10 fails with
  M ≥ 631 have ends < U) but did not flag the wording.
- **Its SLIP 5** (M = 5 and 11, K when L − 1 < 8). I saw the same difference (E3b) but did not list it as a finding.
  It is irrelevant for M ≥ 23.
- **The inherited caveat XII-8 G1.** The finite computations of XII-8 Theorem 3 are double precision, with a margin
  of about 10⁻⁶. They are an input of the Corollary. I did not read XII-8's reports and did not mention this. It
  should be carried with the Corollary.
- **It did more of the finite work:**
  - It re-verified all 136 million witnesses; I sampled 2,000.
  - It ran Cantor–Zassenhaus roots for 25,879 primes; I did the class-size check on 1,000 sampled digits only.
  - It recomputed every block's prime count; I did 5 blocks.
  - It ran the author's `check.py` C/D/E.

**Same findings:**
- Its SLIP 1 is my SLIP 1 (the stale §7). Its record adds that K1 finished with max 0.08992·m, and that K3–K5 have
  since run in its copy.
- Its SLIP 3 is my SLIP 2 (the "+1" in Lemma 6).

Overlapping experiments agree:
- Placement: its 127,712 points against my 38,592.
- Small-M exact ends: identical.
- The pointwise value at M_an: 1.0000115 there, 1.000011 here.
