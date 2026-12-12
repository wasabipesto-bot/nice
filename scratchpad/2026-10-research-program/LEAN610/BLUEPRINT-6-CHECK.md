# BLUEPRINT-6-CHECK: independent check of departures D1–D4 of BLUEPRINT-6

Checked 2026-12-11 23:53 to 2026-12-12 00:05 UTC by an independent reader. I did not write the blueprint and
did not edit it. I read §0, §1.2, §2 and §4 line by line, and §5 as far as the named statements go. I took
`WeylTop.invTop` (d = 2, 3) and `linear_sum_bound` as given. Experiments are in `LEAN610/check6/`. Each one
is run with `nice -n 19 timeout 300 python3 -I <script>`, and its output is saved next to it as `c*_out.txt`.

## Verdict

| departure | verdict |
|---|---|
| D1: roots with one leading digit (`lead_ok`) | **sound** |
| D2: exponential sums with rational coefficients (`es_chain`) | **sound** |
| D3: exact finite Fourier expansion (F0–F8) | **sound** |
| D4: free prefix, resonances as congruences, averaging, greedy (D4.1–D4.10) | **sound** |

**T6 with B = 2^100 and θ = 633/1000 follows from §4 as written**, given the imported inverse theorem. I found
**no ERROR**. There are no GAPs in the mathematics. What remains are a few places where an inequality is used
without its one-line derivation (listed below with the derivation) and some harmless slips. The margin is very
large. At b = 2^100 + 1 the exact bound that `Main` proves is 0.6386133·b. Its loss against the limit
0.2 + 0.8·P₄(0.8) is 137,890 (an absolute number of digits, not a fraction of b), while the room above 0.633·b
is 7.1·10²⁷.

## Step-by-step

### D1 (§4 D1, lines 268–303)

Claim: put L = ⌊(b+3)/5⌋ and choose c₀ by (b+3) mod 5. Then every n in [c₀b^(L−1), (c₀+1)b^(L−1)) has fixed
lengths ℓ₂, ℓ₃ with ℓ₂ + ℓ₃ = b.

- Reduction to (R). Correct: n² ≥ c₀²b^(2L−2), and ℓ₂ − 1 = 2L − 3 + e₂, so b^(ℓ₂−1) ≤ n² follows from
  b^(e₂−1) ≤ c₀². The upper bounds and the cubes go the same way.
- t = 0. Correct.
- t = 1. Correct. (r+1)² ≤ (r−1)³ needs r ≥ 5, and r³ ≤ b² is immediate.
- t = 2. Correct, and needs r ≥ 8.
- t = 3. Correct, and needs b ≥ 4.
- The sums 5L − 3, …, 5L. Correct.
- "Use" paragraph. Correct: x·b^s + a ≤ b^(s+T₀) − 1 = b^(L−1) − 1. Every position t ≤ 2L − 2 of n² and
  t ≤ 3L − 3 of n³ lies below the length.
- **Where b mod 5 ≠ 1 is used.** Only here: t = 4 is excluded, and `params_ok` gets 5L ≥ b. It is exactly what
  is needed. An L-digit n has 5L − 3 ≤ ℓ₂ + ℓ₃ ≤ 5L, so the length equation forces L = ⌊(b+3)/5⌋, and b ≡ 1
  (mod 5) is unreachable. The greedy step, D2, D3 and D4 work for every b.

### D2 (§4 D2, lines 305–347)

Claim: |S| ≥ δX together with the denominator conditions (i) and (ii) gives one Q ≤ 2^68δ^−22 that clears γ₃
and γ₂, and also clears γ₁ for every admissible M₁.

- Classes. Correct. ⌊X/Q⌋ ≥ X/(2Q) when Q ≤ X, and the averaging argument (strict <, non-empty sum) is right.
- Stage 1. Correct: if Q₃γ₃ ∉ ℤ then ‖Q₃γ₃‖ ≥ 1/M₃, which gives X³ ≤ 2^74δ^−26M₃ < C·M₃.
- Stage 2. Correct. X² > C ≥ (2^31δ^−10)², so Q₃ ≤ X. I expanded the difference φ(Q₃y+r) − φ(r) − β_r y − γ₂′y²
  by hand: it is (Q₃γ₃)·(Q₃²y³ + 3Q₃ry² + 3r²y) ∈ ℤ. The exponents check: 2^16·2^2·2^62 = 2^80 and
  6 + 20 = 26.
- Q = Q′Q₃². Correct. Q ≤ 2^68δ^−22, Qγ₃ = Q′Q₃(Q₃γ₃) ∈ ℤ and Qγ₂ = Q′γ₂′ ∈ ℤ.
- Stage 3. Correct. Q ≤ C·M₁ < X. The difference is (Qγ₃)(…) + (Qγ₂)(…) ∈ ℤ.
  ‖Qγ₁‖ ≤ 1/(2δZ_ρ) ≤ Q/(δX), and then X ≤ QM₁/δ ≤ C·M₁, a contradiction.
- Quantifiers. Q is fixed before M₁, and the M₁ clause is universal. That is what D4.4 uses: it needs only one
  specific M₁. Correct.
- "With δ = b^−14 and b ≥ 2^80." Correct: C = 2^80·b^364 ≤ b^365, and 2^68·b^308 ≤ b^365.

### D3 (§4 D3, lines 349–400)

- F0 and F1. Correct. The sign conventions agree: the e(−hk/n) in dcoef cancels against the e(hm/n) in F1.
- F2 and F3. Correct.
- F4. Correct: |sin πx| ≥ 2‖x‖.
- **F5 (vanishing at b | h ≠ 0).** Correct. The digit-t event is an interval of length exactly b^t, and b^t is
  a period of every frequency divisible by b. b^(t+1) | h is impossible for h ∈ cen(b^(t+1)) \ {0}. The
  converse also holds: wt(h) ≠ 0 whenever b ∤ h. So Wt(𝐡) ≠ 0 exactly when no non-zero h_i is divisible by b.
- F6. Correct. The hypothesis t + 1 ≤ b holds at every good position, because 3L − κ − 4 ≤ b.
- F7 and F8. Correct.

### D4 (§4 D4, lines 402–516)

- D4.1. Correct; this is algebra.
- D4.2. Correct. μ ≥ s + λ + 1. A zero h_i with t_i + 1 > μ contributes 0 to numE whatever the truncated
  exponent is.
- D4.3. Correct. Res depends on a only through a mod b^λ, and λ ≤ L − 1, so it depends on n₀ only through a′.
- D4.4 (i). Correct: the cube positions satisfy t + 1 ≤ 3s + 3T − κ − 1, and 2^80·b^(3T−2) < b^(3T).
- D4.4 (ii). Correct, but the inequality 2T − κ − 1 ≥ s is stated without a reason. It follows from hT:
  2T − κ − 1 − s ≥ T + λ − 1 ≥ 0 (see J2).
- Case μ ≥ 2s + λ. Correct: γ₂ = b^(2s−μ)(𝐀 + 3n₀𝐁), so b^(μ−2s) divides Q(𝐀 + 3n₀𝐁).
- Case μ < 2s + λ. Correct. M₁ = b^(μ−s) ≤ b^(s+λ−1). C·M₁ ≤ 2^80·b^(s+λ+363) < b^T. The cancellation of
  n₀ uses gcd(n₀, b) = 1, which is supplied in `Main` by n₀ ≡ a′ ≡ −1 (mod b), with L − 1 ≥ λ ≥ 1.
- D4.5. Correct. It needs only the **top** non-zero frequency and injectivity of pos. Without injectivity it
  fails: at b = 6, pos = ((2,1),(2,1)), 𝐡 = (−17, −13) has Wt ≠ 0 and b | 𝐀.
- D4.6. Correct, including (c): gcd(N, b^k) | gcd(N, b)^k ≤ (b/2)^k. This is where 2, 3 or 6 dividing b is
  handled. In D4.7 the coefficient 2Q or 3Q is pulled out by (b) before (c) is applied, so no gcd condition is
  missing.
- D4.7. Correct. The bound is ≤ 2·b^κ·3b^κ·(b/2)^λ.
- **D4.8 (averaging; the quantifiers).** Correct. The resonance count is proved for **all** a < b^λ. The sum
  over 𝒫 = {a′ ≡ −1 (mod b)} is at most the sum over all a, and dividing by #𝒫 = b^(λ−1) costs one factor b,
  which is accounted for. The total over J ≤ b^13·6b^(2κ)·b^λ/2^λ, so some a′ ∈ 𝒫 has
  Σ_J resW_J(a′) ≤ 6b^(2κ+14)/2^λ ≤ b^−14 ⟸ 2^λ ≥ 6b^758. Since 2^λ > b^800, this holds for every b ≥ 2.
  The family 𝒥 depends on b alone, so it is fixed before a′ is chosen, and one a′ serves every J at once.
  "For every prefix" is never claimed.
- D4.9. Correct: δ·b^8 + b^−14 ≤ 2b^−6.
- D4.10 (greedy).
  - The digit recursion, carries included, is correct: c₂ and c₃ hold the carries, and the terms d²b^k,
    3ad²b^(2k), d³b^(3k) vanish mod b because k ≥ 1.
  - The bad-d bounds gcd(2a,b) ≤ 2 and gcd(3a²,b) ≤ 3 are correct, and so is gcd(a(2−3a), b) = gcd(3a−2, b)
    | 5. That last one uses a ≡ −1 (mod b): this is what the prefix condition is for. Without it the
    "equal digits" condition can exclude up to b values of d.
  - 10(k−λ) + 5 ≤ 10(s−λ) − 5 < b. Correct.
  - Every step keeps a_k ≡ a′ (mod b^λ) and a_k ≡ −1 (mod b). Correct.
  - The controlled digits of n^e equal those of a^e because n ≡ a (mod b^s). Correct.
- Bonferroni and numerics (§2.2 step 7, §5.10–5.12).
  - `bonferroni4` is 1 − c + C(c,2) − C(c,3) + C(c,4) = C(c−1,4) ≥ 0. Correct.
  - The signs are right: lower bounds for j = 1, 3 and upper bounds for j = 2, 4.
  - The corner of `numerics` is the true minimum over its box. The bracket increases in G at fixed β. Along
    G = 0.7999 + β it decreases in β. The coefficient 1 − bracket of y is positive. The exact corner value is
    0.63832699 ≥ 0.637.
  - The Main inputs are correct: (G − 2/b)³ ≥ (G − β)³, ε·ΣC(g,j) ≤ 8/b² ≤ β, and C(g,3) ≥ (g−2)³/6.

## Findings, most serious first

**ERROR:** none.

**GAP:** none in the mathematics. The four items below are inequalities used without their one-line
justification. The justification is supplied with each, so the formalisers do not have to look for it.

- **J1 (§4 D1, lines 290–295).** (R) needs r ≥ 5 (case t = 1) and r ≥ 8 (case t = 2), and the text uses these.
  For the record, from my brute force: the table of D1 holds for every b ≥ 14 with b mod 5 ≠ 1, and fails only
  at b = 3, 4, 8, 9, 13. `lead_ok` assumes b ≥ 2^100, so r ≥ 2^50.
- **J2 (§4 D4.4 (ii), line 428).** "2T − κ − 1 ≥ s" follows from hT: T ≥ s + λ + κ. The exponents 3T − κ − 1
  and 2T − κ − 1 of M₃ and M₂ are non-negative for the same reason. In Lean this is `omega` once hT is in
  context.
- **J3 (§4 D4.4, case μ < 2s+λ).** The step needs μ − s ≥ λ + 1 > 0 so that M₁ is a natural power. This comes
  from μ ≥ s + λ + 1 (D4.2), which the case uses without citing it.
- **J4 (§5.12 step 5).** `Res_congr` needs n₀ % b^λ = a′. This needs λ ≤ L − 1 (b^λ | b^(L−1)) and
  a′ < b^λ. Both hold, but `params_ok` does not list λ ≤ L − 1. It does follow from λ ≤ s ≤ L − 1, so add it
  to `good_spec` or derive it there.

**SLIP:**

- **S1 (§5.8, line 867, against §4 D4.8, line 477).** §5 asks for `6 * b ^ 759 ≤ 2 ^ lam`, while §4 needs
  6·b^758. The displayed §5 inequality carries one extra factor b. It is still a valid sufficient condition,
  and both hold. Harmless.
- **S2 (§4 D4.10, line 490, and `greedy_step` / `exists_completion`).** The hypothesis b ≥ 16 is never used;
  the argument needs only b ≥ 2. Harmless.
- **S3 (§0 item 3 and §2.1).** B = 2^100 is not tight. Every side condition of §4, and the exact bound
  ≥ 0.633, already hold from b = 2^80 on. The binding constraint is C = 2^80δ^−26 ≤ b^κ, together with
  2^80 ≤ b for `es_res`; the numerics alone would allow b ≈ 2^23. This is not an error, since T6 only needs
  some B.
- **S4 (§2.3).** The phrase "0.638613·b − O(log b)" undersells it. The loss is 137,890 at b = 2^100 + 1 (exact,
  c4). The formula 1.70λ + 0.80κ gives 137,652; the difference is the O(1) terms.
- **S5 (§5.8, `card_res_le`).** In `Res`, c ranges over a `Finset ℤ`, while `int_gcd_mul_le` takes a positive
  ℕ factor. The formaliser should case-split c ∈ {1, 2} before applying it. This is a Lean note, not a math
  issue.

## Experiments (all exact integer or `Fraction` arithmetic, except the complex sums in c2, which use a 1e−9
tolerance)

| script | what could have failed | result |
|---|---|---|
| `check6/c1_lead_greedy.py` (`c1_out.txt`) | D1 at every b in 2…6000 (b mod 5 ≠ 1), on the true lengths at both endpoints of the c₀-interval (lengths are monotone in n); uniqueness of L; D4.10 on the true digits (not the formula) for 776 full completions, b in 16…900, including b divisible by 2, 3, 5, 6, 30, b ≡ 1 (mod 5), and b = 625 | D1 fails only at b ∈ {3, 4, 8, 9, 13}. L is forced. The greedy step never fails. The "equal digits" exclusion is exactly gcd(5, b): 5 when 5 \| b, else 1. Without a ≡ −1 the exclusion reaches b (b = 30…120) |
| `check6/c2_fourier_res.py` (`c2_out.txt`) | F1–F6 for **every** b ≤ 12, b^(t+1) ≤ 1400, **every** digit c and **every** m; the converse of F5; D4.5 and D4.7 on **every** Wt ≠ 0 vector of Freq for 11 configurations (b ∈ {4, 6, 10, 12, 15, 30}, mixing n² and n³, λ ∈ {1, 2}, b^κ replaced by Q ≤ 1 or 3) | 253 (b,t,c), no failure. ℓ¹/(2 + (t+1)ln b) ≤ 0.371. 548,010 vectors, no failure; the largest resonant fraction is 0.444 of the D4.7 bound. Non-injective counterexample to D4.5 found, which confirms that hypothesis is needed |
| `check6/c3_numerics.py` (`c3_out.txt`) | Every §4 side condition (2^80 ≤ b, C ≤ b^κ, Q ≤ b^κ, 2^λ ≥ 6b^758, 1 ≤ λ ≤ s, s + λ + κ ≤ T, 10(s − λ) ≤ b, t + 1 ≤ b, #𝒥 ≤ b^5, λ ≤ L − 1, 5L ≥ b), the Lean `params_ok` inequalities, and the **exact** bound of Main [2(s−λ) + #V·(Bonferroni bracket with ε = 2b^−6)]/b ≥ 0.637, on 128 bases: 2^100 + i, the six least primes > 2^100 with p mod 5 ≠ 1, 2^100·{3, 5, 6, 15, 30}, 3^64, 5^44, 6^39, 10^31, 2^k + i up to 2^1000, and random bases below 2^300 | No failure; the least bound is 0.638613333. Everything also holds at 2^80 + 2 and fails below 2^80 only through C ≤ b^κ. `numerics` corner = 0.63832699 |
| `check6/c4_loss.py` (`c4_out.txt`) | The size of the O(log b) loss at b = 2^100 + 1 … + 4 | b·(limit − bound) = 137,890; margin above 0.633·b = 7.1·10²⁷ |

**About the designer's `blueprint6_check.py`.** It does test the right things: §1–§4, §6, §7 and §10 are
randomized checks that could have failed. Its weaknesses:

- §4 uses only c ∈ {0, 1, b−1} and random m. c2 is exhaustive.
- §6 checks D4.5 on random vectors, and only when the top frequencies are not divisible by b; its §7 uses random
  (A, B) rather than vectors from Freq. c2 enumerates Freq.
- §1 tests D1 only from b = 64 up. c1 goes down to b = 2.
- §5 (the exponents) and §9 restate arithmetic. They are correct, but they cannot fail in an informative way.
- §11 and §12 are informational toy runs. Neither the designer's script nor mine can test D4.4 at the real
  constants: δ^−26 = b^364 makes every toy instance vacuous. D4.4 rests on the hand verification above.

## What I could not check

- `WeylTop.invTop`, `expo_table`, `linear_sum_bound` and the `DigitSum` lemmas are taken as given, as
  instructed. I did check that the uses of them in §4 and §5.6 match the stated forms: hypotheses
  0 < δ ≤ 1, M ≥ 1, δM ≤ ‖S‖.
- Lean feasibility: casts, whether the Mathlib names exist, and whether `omega` can handle the 2^100 literal.
  I did not run Lean.
- `Bridge.lean` and §1: I read the statement T6 and the paper proof of T6 ⇒ conj6 (correct), but did not
  re-check the compiled file.
- The older PROOF.md was not re-read. It was not needed: the departures are self-contained.
- The exponential-sum implication ¬Res ⇒ |S| < δX cannot be tested experimentally at any feasible size
  (see above).

## What the formalisers must be told before they start

1. §4 is sound as written; no lemma statement in §5 needs to change for mathematical reasons.
2. Add the one-line derivations J2 and J3 (from hT and `lvl_ge`) inside `es_res`. Add λ ≤ L − 1 (J4) to
   `good_spec` or `params_ok` for `Res_congr` in Main.
3. `greedy_step` and `exists_completion` may keep 16 ≤ b, which is harmless. The prefix condition
   a′ % b = b − 1 is essential: it is the only thing that bounds the equal-digits exclusion by 5.
4. In `exists_prefix`, either 6b^758 or 6b^759 works.
5. D4.5 really needs `Function.Injective pos`; supply it as `Subtype.val_injective` for ι = ↥J.
