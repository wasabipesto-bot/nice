# Second referee report on P16 (`EX/P16-EXT.md`)

Written 2026-12-23 18:30–18:42 UTC (`date -u` at 18:30:56 and 18:40:10) by an agent of this program, alone, as the second,
independent referee of P16. Labels: **[P]** proved or re-derived here, **[V]** verified by computation (script, command,
output), **[R]** read (source and line), **[J]** my judgement. "Paper" = the read-only clone
`~/projects/nice/scratchpad/2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md` (zeolite311/Nice3-proof @ 389b0ab),
cited by line; it was only read. REF1 = the first referee's `EX/REFEREE-P16.md`, read only after items 1–3 below were done.
My files: `EX/p16-ref2/`. Nothing in the report, in `EX/p16/` or in `EX/p16-ref/` was changed.

## Verdict per item

| item | verdict |
|---|---|
| 1. Pattern argument, new lemmas (§§2–4) | **Correct at the depth of a step-by-step correspondence with the paper.** Kernel formula, Chapman–Kolmogorov, Proposition S, Lemma T (with its normalisation), Lemma F, Lemma Θ: re-derived, complete, constants right. Theorem L, Theorem J^R, Theorem E: every step checked against the paper's lines 42–254 and 620–668; each display the report calls test-agnostic is stated in the paper for arbitrary tests, lists or families of the kind used. Constants: C_X = 1, C₁ = C₂ = 1, 676/625 and 10C₁ + 8C₂ < 75 all re-derived. Two cosmetic slips (R10, R11). |
| 2. H3^int′ (§5) | **In scope, but the list is incomplete as a label** (R9): structural steps of the paper are used that the list does not name (§2's depth-c / unequal-length extension, line 248, which the §5 table has but the hypothesis list in §4 and REF1's list drop; §4.1's set-up, lines 224–232; §8's separation into outside sets, lines 627, 638, 640). All were read by H8 or H27; no new statement, no gap. **Line 182 is false as written** (confirmed by direct count, below), and the report avoids it. **New finding (R8): the paper itself states and proves Lemma Θ, at line 751 (§9.1)**, with the same proof; the report and REF1 both say the case was "read by nobody". Lemma Θ is proved in the report, correctly, and stated exactly. |
| 3. Small-base tests (§7) | **Reproduced with my own programs**: the low-block table (b = 32, depths 1–5; b = 64, depths 1–4) agrees with `EX/p16/run32_5.txt` and `run64_5.txt` in every printed column; Proposition S re-checked by my own exhaustive program (0 mismatches, mutation caught); the report's `verify16.py` re-run gives an identical output. |
| 4. REF1 | **Agree** with all of REF1's verdicts and with R1–R7 (now applied). Additions and two small disagreements below (§4): the line-751 point, the list mismatch, and the e^(−4b) bookkeeping. |
| 5. Verdict | **Theorem P16: proved with repairs (R8–R11, all wording/labelling; no mathematical gap found), conditional on H1, H2, H3⁺ and H3^int′ as completed by R9.** H1 is open; conjecture 1 remains open. |

## 1. The pattern argument and the new lemmas

**Kernel formula and Chapman–Kolmogorov [P].** K(σ′ → σ) counts the words of n′ further iid letters that contain exactly
(σ − σ′)(x) copies of each x ∈ R and otherwise distinct letters from the F = b − r − u − (n − |σ′|) letters outside R, A and
the used set: positions of the R-copies by a multinomial, the rest an ordered choice. Correct. The model is a Markov chain
in (n, σ′) because the extension probability depends only on (n, σ′); composition is exact. P_n^σ = K(0 → σ) from the empty
word. [V] my `propS_own.py`: the closed-form K against brute force and Chapman–Kolmogorov on three parameter sets, 0
mismatches.

**Proposition S [P, V].** (a) For a pair (o, w), only s = count_o on R can contribute; a non-R letter in both words needs
both signs; a repeated or forbidden non-R letter kills its own test; otherwise exactly N = |o| + |w| − |σ| signs are fixed
(N is the same for every s), so the mean is 2^(−N). (b) Each product T_o^s(ε)·T_w^(σ−s)(ε) is a [0,1] test of the
"old × new" form that line 117 (§2: "for any function A of the first r pairs and any B-grid function F of the remaining m
pairs, both valued in [0,1]") and line 164 with the Cauchy step at 170 (§3: "each fixed [0,1]-valued test on the new pair of
words … before weighting by the prefix indicator in x") are stated for. The number of s ≤ σ is ∏(σ(x)+1) ≤ 3^r, and
2^N ≤ 4^d: error ≤ 3^r·4^d·η′ as stated. (c) Given T_o^s(ε) = 1 and w_k valid with sign −, the letters of o carry +, so the
completion alphabet with sign − is the sign-(−) part of the f = b − r − u − N_o − N_k free letters, whose signs are
independent of the conditioning; E(Bin(f,½))_(n_c) = 2^(−n_c)(f)_(n_c) and 2^N = 2^(N_o + N_k + n_c) cancel every sign. The
result is 1[o ⊎ w_k ∈ G^(σ′)(A)]·K(σ′ → σ). Correct. Line 174 ("This step does not require the old history to be
independent of the offset") confirms that the paper's projection is exact for the same reason.
[V] `EX/p16-ref2/propS_own.py` (written from the definitions, without reading `verify16.py` or REF1's checker; T_k by
enumerating completions): 7 parameter sets, b ∈ {4, 5}, |R| ∈ {1, 2}, |A| ≤ 2, σ ∈ {0, 1, 2, (2,1), (1,1), (2,2)}, k ∈ {0, 1}:
2,576 word pairs, 0 mismatches in (a) and in (c); a kernel with n → n + 1 gives 3 projection mismatches (the test
discriminates). Output `propS_own.out`.

**Lemma T and the normalisation [P].** Dividing step j by P_(e_j)^σ and using Σ_σ′ P^(σ′)K(σ′ → σ) = P^σ gives a stochastic
posterior kernel; substitution downwards averages each θ_j with weights summing to one. Correct, two-sided. Normalisation:
P_n^σ/P_n^∅(A ∪ R) = [(n)_(|σ|)/∏σ!]/(b − r − u − n + |σ|)_(|σ|) ≥ b^(−|σ|) for n ≥ |σ| (the b^(−|σ|) in the display cancels
against b^n/b^(n−|σ|)); so the displayed chain P_n^σ ≥ b^(−|σ|)P_n^∅(A ∪ R) ≥ b^(−4)P_n^∅(A ∪ R) is right. The paper's
normalised step errors (lines 125, 176) are absolute errors over P_d ≥ e^(−O(d)), so the extra b⁴·3^r is absorbed:
4 − 10⁴/300 = −29.3, as stated. The paper's chains descend geometrically (d → d − ⌊d/5⌋ + ⌊d/10⌋ in §2,
d → d − ⌊d/6⌋ + ⌈d/12⌉ in §3), so the sum is dominated by its smallest depth ≥ H or T.

**Lemma F [P].** State-0 term: copies are a uniform arrangement under the model, so W(0|σ) ≥ 1 − |σ|s₀/N_f. Other terms:
P_(N_f)^σ ≥ P_S^0K(0 → σ), and K(σ′ → σ)/K(0 → σ) = [∏σ!/∏(σ − σ′)!]·(F₀ + δ)_δ/(N + δ)_δ with N = N_f − s₀ − |σ| (I re-derived
this ratio: the falling factorials telescope to (F₀ + δ)_δ, the multinomials to 1/(N + δ)_δ); ≤ 4(b/N)^δ ≤ 4ε^(−4)(1 + o(1)).
Σ_(σ′≠0)p_S^(σ′) ≤ r s₀ θ by a union bound. Statement and proof correct. In §3.4 step 6 the start state is split (τ′, τ″)
(low, leading); since the model is iid on all positions, Σ_τ K^low(τ′ → σ′ − τ)K^lead(τ″ → τ) is the kernel of the combined
state τ′ + τ″, so Lemma F applies verbatim (the report does not say this; it is true).

**Lemma Θ [P, V].** i = 0: x = 0 gives p^(−⌈e/j⌉); x ≠ 0 forces j | v_p(x) = t, then ≤ 4 roots of a unit modulo p^(e−t) and
p^(t − t/j) lifts, probability ≤ 4p^(t(1−1/j)−e) ≤ 4b^(−1/j) because t ≤ e − 1. i ≥ 1: digit_i(n^j) = (⌊n′^j/b^i⌋ +
j u^(j−1)t_i) mod b (the next term has b^(2i), divisible by b^(i+1)), multiplicity gcd(j u^(j−1), b), averaged with
Pr(v_p(u) = s) ≤ p^(−s). Correct and stated exactly (b = p^e, n uniform mod b^H, every x, every i < H, j ∈ {2, 3}).
[V] `theta_count.py`, output `theta_count.out`, b = 2^k, k = 3…20: Pr(n³ ≡ 0 mod b) equals 2^(−⌈k/3⌉) exactly for every k
(asserted in the script); max_x Pr(u³ ≡ x)·b^(1/3) ∈ [0.63, 1.00] and max_x Pr(u² ≡ x)·b^(1/2) ∈ {1.00, 1.41} (so the
constant 4 is generous); at digit index 1 (k ≤ 10), max_x Pr·b/log₂b ≤ 0.84 for squares and max_x Pr·b^(1/2) ≤ 0.89 for
cubes, decreasing.

**Theorem L, Theorem J^R, Theorem E [P, conditional].** Followed step by step:
- §3.4 step 1 (§4.1). The paper's family "at most 1 + 2^b members" (line 230) becomes ≤ 3^r(1 + 2^b); line 238 bounds "the
  squared maximum by the sum of squares" and line 240 says "the only exponential factor in (5) is the square root of the
  family size", so the factor is 3^(r/2) ≤ 3. The projection with the frozen leading words is the kernel, by Proposition S
  form (b) (the untested cube positions integrate to one, line 230). Correct. Bookkeeping: see R10.
- Step 2 (line 244): absolute, depends only on the event being a union of leading cells × low residues. Correct.
- Step 3: the low chain with the linear list A_ℓ; line 246's "only needs b − |A′| − 2i ≥ b/10" holds (|A_ℓ| ≈ 2b/5 + u,
  2i ≤ g = o(b)). Correct.
- Step 4: Σ_τ P_lead^τ(A)·P^(low,σ′−τ)(u + len ℓ − |τ|) = P^(σ′) in the iid model. Correct.
- Step 5: both sides are "ℓ ⊎ low_T has R-split (τ, τ′), non-R letters distinct and outside A"; with the product law the
  conditioning on low_T is legitimate. The leading chain needs §2 through depth c ≈ b/5 − o(b), which is beyond §2 (1)'s
  stated range h ≤ (1/5 − ε)b; the paper covers it at lines 50 and 248 (continuous law, free fraction only), read by H27
  (item 4) and H8 (line 247 of H8). Correct, but see R9.
- Step 6: composition, Lemma F at N_f ≈ 2L − g + v ≥ (2/5 − o(1))b, θ = O(b^(−1/9)). For (J1)'s lower bound the start ratio
  ρ_start^∅(A ∪ R) ≥ 1 − o(1) needs: low collisions (line 182's collision part, which I checked numerically for the units:
  Pr(u² ≡ u³ mod 2^k) ≤ 1/b + 1/√b with equality at even k, `theta_count.out`), low forbidden labels (Lemma Θ, or the paper's
  line 751), high failures (lines 71–75). Correct.
- (J3): Pr(W ⊆ D_av | J^σ(A)) = Pr(J^σ(A ∪ W))/Pr(J^σ(A)), (J2) above and (J1) below, P^σ(A ∪ W)/P^σ(A) = (d_av)_w/(F)_w.
  Correct.
- 4.1: §7's ΠF retains C mod T and ⌊TH/B⌋ (line 433) with T = b^(g₀−g) (line 627), i.e. it averages exactly the 2g window
  digits; F may be any function (line 433: "**any** complex function"); the outside tests are a function of n mod
  b^(L−g₀) and an interval function (line 627). Outside multisets with R-multiplicity ≤ 2: ≤ 6^r·3^b ≤ 9^r·4^b. Correct.
- 4.2: under M′ uniform on 𝒞, every copy set I carries κ!/∏mult!·(d_av)_(t_s−κ) completions, so I is uniform; given I and the
  letters off the longest run, the run is a uniform injective sample of D″, the other letters a fixed unit phase; ×b^(j₀)
  permutes the nonzero reduced fractions with denominators coprime to b. For fixed I, D″ = D_av minus a uniform injective
  sample, so line 307's identity gives the inclusion hypothesis of §5 (line 260) with C₀ = C′·(b)_u/(b − r − |W|)_u.
  §5 (1) is "uniform in its distribution given the displayed hypothesis" and allows t = o(b), t ≥ Gb/log b (line 266);
  t′ ≥ (t_s − 4)/5. Truncation: |ΠF| ≤ K_s(1 + Λ) ≤ 2. Correct. Constant: R11.
- 4.3: Chapman–Kolmogorov gives Σ K_cK_sP_m^(σ″)(W) = ν(R, W); for linear W, the inner completion sum is ≥ b^(−4)(0.14)^(t_s+2g)
  (the report's b^(−8) is conservative). Correct.

**Constants [P].** 4/25 + 64/125 + 256/625 = (100 + 320 + 256)/625 = 676/625 = 1.0816. κ₁ = 4(n_e)₂L/(b)₃ → 4·(16/25)·(1/5) =
64/125, κ₂ = (n_e)₄/(b)₄ → 256/625, κ₀ = L²/(m(m−1)) → 4/25 (P15 lines 80–81). C₁·64/125 + C₂·256/625 < 96/25: multiply by
625/32: 10C₁ + 8C₂ < 75; C₁ = C₂ = 1 gives 18 < 75; C = 25/6; C₂ = 1 → C₁ < 6.7; C₁ = 1 → C₂ < 8.125. Theorem E gives
(1 + o(1))ν for |W| ≤ 2 uniformly in R, i.e. EXT-a⁺ (ii) with C_X = 1, and e^(O(b/log b))ν for |W| ≤ b/20 + 2, i.e. (i);
P15's Proposition then gives EXT′ with C₁ = C₂ = 1. All as stated.

## 2. H3^int′ and line 182

**Each display of the list, in scope? [R].** Line 117: stated for any [0,1] A and B-grid F — yes. Lines 71–75: "a failure
comes from a forbidden label or two equal digits … Subtract the desired digit divided by b" — any prescribed digit, yes.
Line 164 with the Cauchy step (170): yes. Line 182 collision part: yes (and true, [V] above). (4) at 216: "f_z can encode an
entirely different leading word at every z" — yes. (5) at 236–240: family size enters only under the square root — beyond the
stated family, proof generic, as the report says. Line 244: absolute — yes. §5 (1) with 266 and 307 — yes. §6 (1) (356):
"Suppose |F| ≤ 1 and |ΠF| ≤ 2 … no bound required on the Fourier absolute sum of F" — yes. §7 (1) (437): any F — yes.
List sizes b/20 + 4 (R5): the paper's three uses of u ≤ b/20 have slack (denominator (0.15)^(0.8b) ≈ e^(−1.52b) ≥ 10^(−b);
free fraction 0.55 ≥ 1/10; §5's cutoff applies to W only). Agreed.

**Used but not in the list [R] (R9).** (a) §2's continuous estimates through depth c and with unequal word lengths
(lines 50 and 248: "omit signs for the missing positions … Both words are still fully tested through r+k"): in the report's
§5 table (row 3) but missing from the hypothesis list in the Consequence (report lines 291–293), and also missing from
REF1's "Theorem P16 as it stands" list, although REF1's own H3^int′ paragraph (its line 68) includes it. (b) §4.1's set-up,
lines 224–232 (descent parameters, freezing cost O(b^(c+ℓ−L)), the translation and the progression in z): used in step 1 as
"unchanged"; read by H8 (H8 line 228). (c) §8's separation, lines 627, 638 and 640 (outside sets with ≤ 4^b classes, the low
test a function of n mod b^(L−g₀), the high test an interval function, class characters, class mass b^(O(1)); "J = guards +
outside"): used in 4.1 and 4.2; H3⁺ contains §8 (1) only as a statement; read by H8 (H8 lines 42–95). None of these is new,
none is outside its stated scope, none is distinctness-specific; the defect is only that the hypothesis is not named.

**Line 182 [V, R].** Direct count: Pr(n³ ≡ 0 mod 2^k) = 2^(−⌈k/3⌉) for k = 3…20 (exact equality asserted in
`theta_count.py`), while b^(−1/2) is smaller by the factor ≈ b^(1/6) (e.g. k = 18: 0.0156 against 0.00195). Since §3 fixes
"a forbidden list A" (line 128) and line 182 ends "a union bound over fixed H yields failure probability O_H(1/√b)", the
sentence is false for A ∋ 0 (and for labels 2^(3s)·odd with 3s close to k). The report uses line 182 only for its collision
part (u² ≡ u³ at the units, multiplicities above the units), which is true. Agreed with the report and REF1.

**New: the paper corrects this itself, at line 751 [R] (R8).** §9.1 (lines 745–751), proving Pr(A ⊆ D | X) for fixed sets,
uses the low start with a nonempty list A (line 749: "the independent fixed leading and low starting lists there succeed while
avoiding A with probability 1+O_{u₀}(b^(−1/9))") and then says (line 751): "For clarity, low hits on any single prescribed
label also cost o(1) with the required rate … At the units, for r=2,3 the fraction of x modulo b with x^r equal to a given
label is O(b^(−1/r)) … at most four solutions there and P^((r−1)j) lifts per solution … For a higher fixed digit … slope
r x₀^(r−1) … Averaging costs O(Σ_{j<e/2} P^j/b) = O(b^(−1/2))." This is Lemma Θ, with the same proof. Consequences: (i)
Lemma Θ is proved in the report and need not enter H3^int′, but it should cite line 751 as the paper's own statement; (ii)
"which nobody read" (report line 73, REF1 §1) should become "which the paper itself corrects at line 751 (read here)"; (iii)
the report's "the paper's own results are unaffected (line 254 uses the low failure only for A = ∅ …)" is incomplete: the
paper does use the low start with A ≠ ∅ (line 749), and line 751 supplies the rate there (b^(−1/3) ≤ b^(−1/9)).

## 3. Small-base tests [V]

All on ivory, each under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout … '`, load ≤ 0.47 before each run.
- **Low block with one prescribed label** (report §7 (2)): my own counter `EX/p16-ref2/lowcount.c` (written without reading
  `lowpat.c`; one `cc -O2`), raw counts per (depth, label, s), analysis with exact fractions in `lowcount_an.py` (ratios,
  aggregate, and the depth-1 posterior prediction Σ_s′ W(s′|s)ρ_1^(s′)). `./lowcount 32 5` (2.1 s, `counts32_5.txt`,
  `an32_5.txt`) and `./lowcount 64 4` (`counts64_4.txt`, `an64_4.txt`). Every printed number agrees with `EX/p16/run32_5.txt`
  (all 15 rows) and with rows d ≤ 4 of `EX/p16/run64_5.txt` (12 rows; d ≤ 4 depends only on n mod b⁴). In particular
  ρ_max for s = 2: 128 → 15.60 → 7.23 → 4.37 → 3.10 at b = 32, 512 → 48.4 → 20.8 → 11.95 at b = 64; aggregates 5.00, 1.08,
  0.92 (b = 32, d = 1, 3, 5) and 9.00, 1.16 (b = 64, d = 1, 3). Posterior weights sum to one exactly (asserted). I did not
  rerun b = 64, d = 5 (91 s on the M4 in the report). Nit: "within 0.08 (b = 32)" is 0.0816.
- **Proposition S**: §1 above (`propS_own.out`). The report's own `verify16.py` re-run (0.2 s): output identical to
  `EX/p16/verify16.out` (`verify16_rerun.out`).
- What these show: the algebra is right and the fixed-depth overweights are real and decay with depth as described; nothing
  at reachable b tests an o(1) or b^(−1/9) claim (REF1 §6, agreed).

## 4. The first referee's report

**Agreement.** I agree with every verdict of REF1's table, with its repairs R1–R7 (now applied in the report), with its
four risk points (a)–(d), with (h) (the inclusion constant is independent of G), with its route (c) narrowing and arithmetic,
and with its uniformity discussion (the n ≫ b^(3/4) remark for a doubled units label is right: (b/n)²·b^(−1/2) = o(1)).

**REF1 §8 "What I did not check", item by item.**
- The displays of H3^int′ themselves: I did not re-derive §2's mixing, §3's energy bound, §5, §6 or §7 either. I re-read
  lines 42–312, 340–360, 415–442 and 600–756 for scope and wording, and checked numerically the parts that are finite
  arithmetic: line 182's collision part (units), line 751's units rates, and digit-index-1 rates (`theta_count.out`).
- H1, H2, C1.3's Theorem C: not checked by me either.
- `verify16.py` and `lowpat.c`: now checked — the first re-run with identical output, the second reproduced by an independent
  counter, all compared numbers equal (§3).
- The outside Lean development: its README says the formal theorem is conjecture 3 for powers of two and "the broader claims
  in the two papers are outside the formal theorem"; its 43 modules (57k lines) are organised differently (Inclusion,
  EndAverage, WindowRemoval, …). I did not check whether any H3^int′ display is formalised there. Not checked.

**Where I differ or add.**
1. Line 751 (R8): REF1 §1 says the units-digit forbidden-label case was "unread" and proves Lemma Θ as new; the paper states
   and proves it at line 751. REF1's "Consequence for the paper: none" is right, and more strongly so, but its reason
   (line 254 uses only A = ∅) misses line 749.
2. The hypothesis list (R9): REF1's own H3^int′ (its line 68) includes the depth extension; its "as it stands" list and the
   report's Consequence omit it; neither names lines 224–232 or 627/638/640.
3. Step 1's e^(−4b) (R10): REF1 accepts "still summable to e^(−4b) for G large". I agree it holds for G large, but it does not
   follow from the paper's stated e^(−5b): e^(−5b)·10^b·b⁴ = e^(−2.70b + o(b)). Wording only.
4. 4.2's e^(0.3) (R11): REF1 accepts C₀ = C′e^(0.3); this holds for r + |W| ≤ 5 (it is e^((r+|W|)/19 + o(1))), which covers
   EXT-a⁺ (ii); for a general bound |W| ≤ w₀ the constant and hence G depend on w₀. Wording only.

## 5. Verdict

**Theorem P16: proved with repairs (conditionally).** No mathematical gap found; the four repairs below are labelling and
wording. Hypotheses, exactly: H1 (open); H2 (a lemma of this program, checked once); H3⁺ (§8 (1), (3a), §10 (2e), (3e),
§17 (3)–(6), §4 (1)–(2), §10 (1), (1t)); H3^int′ as completed by R9. Lemmas Θ, F, T and Proposition S are proved in the report
(Θ also in the paper at line 751).

**R8** (report §5, the paragraph "Line 182 of the paper is false as written", and Lemma Θ's label; also §2 line 73 and the
§2 table row for lines 178–182). Replace "which nobody read and which is false as written" by: "whose final union bound is
false as written for a forbidden label at the units digit; the paper itself states and proves the correct rate at line 751
(§9.1: O(b^(−1/r)) at the units, O(b^(−1/2)) above), read by the second referee". Append to Lemma Θ's label: "[P, REF-P16 §1;
the same statement and proof are in the paper at line 751]". Replace "the paper's own results are unaffected (line 254 uses
the low failure only for A = ∅, and with A ≠ ∅ only upper bounds are used)" by "the paper's own results are unaffected: line
254 uses the low failure only for A = ∅, and where the paper uses the low start with A ≠ ∅ (line 749) it supplies the rate
itself at line 751".

**R9** (report §4, Consequence, the H3^int′ bullet, and §5's table). Replace the bullet's list by: "the paper's lines 117,
71–75, 164 (with the Cauchy step of 170–172), the collision part of 182, §2's continuous estimates through depth c with
unequal word lengths (lines 50 and 248, H27 item 4), §4.1's set-up (lines 224–232: descent parameters, freezing cost,
translation), (4) at 216, (5) at 236–240 (family size as a parameter), 244, §5 (1) with 266 and 307, §6 (1), §7 (1), and §8's
separation of the outside tests (lines 627, 638, 640), each for lists of size ≤ b/20 + 4"; add rows for lines 224–232 (reader
H8) and 627/638/640 (reader H8) to the §5 table.

**R10** (report §3.4 step 1). Replace "+ e^(−4b)" by "+ e^(−4b), taking G larger than the paper needs (the paper's
e^(−5b) absolute error over the denominator 10^(−b)b^(−4) gives only e^(−2.70b + o(b)))".

**R11** (report §4.2). Replace "the ratio (b)_u/(b − r − |W|)_u ≤ e^(0.3)" by "the ratio (b)_u/(b − r − |W|)_u ≤
e^((r+|W|)/19 + o(1)) ≤ e^(0.3) for r + |W| ≤ 5, which covers EXT-a⁺ (ii); for |W| ≤ w₀ the constant, and G, depend on w₀".

**Two sentences for the public record.** "Assuming the open estimate H1, a lemma H2 of this program, and statements of the
outside paper on conjecture 3 (zeolite311/Nice3-proof @ 389b0ab, Sections 2–8 and 10, used within their stated scope, each
read line by line once by this program, not machine-checked), the paper's own transfer argument, run with the counts of one
or two prescribed doubled labels carried as a state, shows that exteriors with one or two repeated labels occur at the model
rate up to a factor 1 + o(1), and with Theorem P15 this gives conjecture 1 for all sufficiently large b in
{2^k : k ≥ 3, 4 ∤ k}, in the form Q₁ ≤ (676/625 + o(1))·M₁, with an ineffective threshold. This pattern argument has been
checked by two referees at the depth of a step-by-step correspondence with the paper, and H1 is open, so conjecture 1 remains
open."

## 6. Housekeeping

- ivory only; the M4 was not used. Runs (each under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, one at
  a time, load 0.25–0.47 before each): `theta_count.py` (seconds), `propS_own.py` (seconds), one `nice -n 19 cc -O2` of
  `lowcount.c`, `lowcount 32 5` (2.1 s), `lowcount 64 4` (about 1 s), two `lowcount_an.py` runs, the report's `verify16.py`
  (0.2 s).
- Nothing written under /tmp or /dev/shm; the clone was only read (nothing run from it); no subagents; nothing sent, posted or
  pushed. At 18:40 UTC no process of mine was running.
