# Referee report on `EX/Q-CT.md` (Q11)

Written 2026-12-23 by an independent referee of this program, alone. Started 18:52 UTC, finished 18:58 UTC.
My folder is `EX/q11-ref/`; my folder on the M4 is `~/claude/q11-ref/`.

Labels used here:
- **[P]**: proved here, or a proof re-derived line by line;
- **[V]**: verified by my own computation;
- **[R]**: read;
- **[J]**: my judgement.

"The report" means `EX/Q-CT.md`, and I use its numbering. The author's files were read and not edited.

## 0. Verdict per item

1. **Lemma P, Lemma U, Proposition S′ and (Δ-H1_K): all proved as stated, with constants and quantifiers checked.**
   - The chain (CT^B_K)(h_b) ⇒ (Δ-H1_K) ⇒ H1 (for every K″ ∈ (2.53, K)) holds.
   - Lemma U costs only constants (c\*/2, η_b + b^(−1/4), K″ < K) and loses nothing of substance.
   - (Δ-H1_K) is sufficient for H1, but it is not shown to be implied by H1, and nobody claims it is.
   - "Narrowest" is a judgement. §8 labels it as one; §0 item 2 states it as fact (repair 1).
2. **Lemma D′: proved as stated.** No step of Theorem D or Lemma I uses the fact that the whole base point is resampled.
   - Steps 2–4 use only that the h block digits t are uniform and independent of everything else.
   - Lemma I uses only z ∈ [0, b^(μ+ϖ)), so the uniformity of z is never used.
   - I recomputed both partial translates by brute force from their definitions, with an adversary [V]: 20 cases, worst ratio 0.072 (§2).
3. **N1–N4: proved as stated.**
   - **N5: the lemma is proved.** Its consequences are worded more strongly than the lemma gives.
     - What is proved: (CT⁴_K) ⇒ an **f_J-weighted** single-copy bound on intervals.
     - Not shown: that this weighted bound implies O1/O2 as `Q-CUBES.md` states them (A_b, no weight).
     - "(SB_dig) implies (CT⁴_K)" is right, by the proof of Proposition SB.
   - **The "consequence" (a proof must use the identity of the corners or also solve O1/O2) is a judgement, not a theorem.** "Does not use the identity" has no formal meaning. Repairs 2 and 3.
4. **Route (a): Lemma C1 (the exact splitting) and Lemma C2 (2b^(k−μ)) are proved as stated.**
5. **Overclaims and mislabels.**
   - §5, second bullet: labelled [P], but it proves the claim for (CT_K), not for (CT♮_K). The carry part is not bounded there (repair 4).
   - §0 item 6 / N5: "contains O1/O2" (repair 2).
   - §0 item 2: "narrowest" (repair 1).
   - Lemma P: a missing hypothesis (repair 5).
   - (79)-style counts and §4: none found.
   - The summary otherwise matches the body.
6. **Two sentences for P13:** §8.

## 1. Lemma P, Lemma U, Proposition S′

**Lemma P [P].**
- With 𝓛 ≤ e^(−4Kb)/(512b⁴), the main term is 2√2·𝓛^(1/2) = e^(−2Kb)/(8b²).
- The remaining terms are bounded using b^(−D) ≤ e^(−(4K+1)b):
  - 2b^(−D) ≤ 2e^(−2Kb−b/2);
  - 2√2·b^(−D/2) ≤ 2√2·e^(−2Kb−b/2);
  - 24b^(5−3D) ≤ 24b⁵e^(−2Kb−b/2).
- So their sum is ≤ e^(−2Kb)/(8b²) once 8b²(4.83 + 24b⁵) ≤ e^(b/2). At b = 80 this reads 4.0·10¹⁵ ≤ 2.35·10¹⁷.
- Hence |E_J Φ| ≤ e^(−Kb)/(2b), and the class average is ≤ 2(b−1)e^(−Kb)/(2b) < e^(−Kb).
- The split 𝓛 ≤ |avg 𝓧| + |avg(𝓑 − 𝓧)| with each part ≤ e^(−4Kb)/(1024b⁴) is right.
- "J = I_b suffices" is right: Proposition S only ever uses Lemma R on the classes of I_b.

**Lemma U [P].** I re-derived every step.
- A is affine in each single value φ_j(d): each n uses one value per position.
- Off 𝒥, the maximum modulus of an affine function of one variable is attained on the unit circle.
- Random rounding on 𝒥: ψ = ω e^(iσα) has E ψ = ω cos α = φ. Distinct values carry independent signs, so E_σ A(ψ) = A(φ).
- Flatness after rounding:
  - Y(β) is a Rademacher sum with Σa_d² ≤ 1/b. Hoeffding gives 4e^(−t²b/2).
  - Lipschitz constant ≤ πb. Grid spacing b^(−5/4)/(2π), at most 7b^(5/4) points.
  - With t = b^(−1/4)/(2√2), the failure probability is ≤ 28b^(5/4)e^(−√b/16).
- The flatness events for different j are independent. The bound P(Gᶜ) ≤ 2^|𝒥| p_b^(|𝒥|/2) = (4p_b)^(|𝒥|/2) is right and superexponentially small.
- |A(φ)| ≤ E_σ|A(ψ)| ≤ e^(−K′b) + P(Gᶜ).
- The positions in 𝒥 that come out bad are unimodular and arbitrary, which H1 allows.
- Nothing is lost except constants.

**Proposition S′ [P].**
- (i) Lemma D′ gives |avg 𝓧| ≤ 740(2 + h_b ln b)(1 + o(1))e^(−5Kb) ≤ ε_K(b). The interior conditions of Lemma I are met:
  - B ⊂ [1.01L, 1.995L);
  - h_b ≤ L/250;
  - H ≥ 156;
  - D ≤ L/10⁴.

  For (CT_K) itself, b^(−10)/2 ≤ b^(−4)/1024 once b⁶ ≥ 512. Every unimodular family and J = I_b are special cases of what (CT_K) quantifies over.
- (ii) The steps are:
  - Lemma U with K′ = K;
  - Lemma R on the classes of I_b;
  - a partition into m ≤ 0.99L/h_b blocks (needs h_b ≤ 0.01L);
  - some block then holds ≥ c\*h_b/2 flats, and the last block ends below 1.99L + h_b < 1.995L;
  - η′^(c\*h_b/2) ≤ e^(−5Kb) for h_b = ⌈50Kb/(c\* ln ln b)⌉ once ln ln b ≥ 14. The exponent is 6.25Kb − 25Kb·ln 2/ln ln b;
  - Lemma P.
- h_b ≤ L/250 needs ln ln b ≥ 6.25·10⁴K/c\*, as the report says.

**Is (Δ-H1_K) as strong as stated, no more and no less? [P/J]**
- It quantifies over every block B in the range and over every unimodular family. Proposition S′(ii) needs only the blocks of one partition. The extra generality is harmless.
- Up to a factor 2 in precision, (Δ-H1_K) is equivalent to (CT^B_K)(h_b) restricted to families with a flat block. One direction is S′(i). The other is |avg(𝓑 − 𝓓^B)| ≤ |avg 𝓑| + |avg 𝓓^B|.
- It is not shown to follow from H1. H1 concerns single-copy averages and (Δ-H1_K) a twice-differenced one. No such implication is claimed.

## 2. Lemma D′

**Proof [P].**
- Put y = Y + b^(μ+ϖ)t with the block digits of Y equal to 0 and t < H. Then ⌊y/b^(μ+ϖ)⌋ = Hv₁ + t, with no carry.
- The three-part reading of corner c (lower digits, block (t + a′_c) mod H, upper v₁ + ⌊(t + a′_c)/H⌋) is exactly Step 1 of Theorem D. The only change is that (n, z, v₁) are now functions of (n, ω′).
- Step 2 is pointwise in (n, z, v₁).
- Step 3 averages a over the uniform law on (ℤ/H)³, which does not depend on Y.
- Step 4 is Cauchy–Schwarz against whatever law a has.
- Lemma I bounds P[a(n,z) = a(n′,z′)] using only |z − z′| < b^(μ+ϖ). The remaining probability is over (n, n′) alone.
- **No step uses uniformity of the non-block digits.**

Both instances fit the setting:
- 𝓓♮: Y = (n³ mod b^μ) + b^μv′. This equals A_μ of (67).
- 𝓓^B: Y = n³ with its block zeroed. All four corners are shifted by the same (t − β)b^(μ+ϖ).

For 𝓓^B, Γ_Y ≥ H³/X because the law is deterministic. That is harmless for the bound.

**Recomputation [V].**
- Program: `q11-ref/dprime.py`, batch `batch.sh`, run on the M4 at 18:56:39–18:56:46 UTC. Output: `dprime.out`.
- Method: corners are read directly from the definitions, with no transfer matrix and no use of the Step 1 decomposition:
  - 𝓓♮: base point (n³ mod b^μ) + b^μv, v over all of ℤ/M;
  - 𝓓^B: n³ with block digits replaced by t, t over all of ℤ/H.
- Setup:
  - Γ_Y is computed exactly from the law of z = Y mod b^(μ+ϖ);
  - corner 1 carries a flat block e(d²/b);
  - every other digit function of all four corners is free;
  - optimised by coordinate ascent on E_n|inner| (2 restarts, 2 sweeps).
- Parameters: (b, μ, ℓ, h) = (3, 1, 5, 1) at ϖ = 0–3; (5, 1, 4, 1) at ϖ = 0–2; (2, 2, 7, 2) at ϖ = 0, 1, 3. r = s = 1, X = 20.
- Results:
  - |𝓓_Y|/bound ≤ 0.0715 (𝓓♮) and ≤ 0.0634 (𝓓^B) in all 20 cases.
  - At the bottom block (ϖ = 0) the adversary reaches |𝓓♮| = 1.000 for b = 3 and b = 2, against bounds 21.5 and 28.7. This is the degenerate box seen in Q10.
  - The author's worst ratio (0.082, `dext`) is of the same size.

## 3. N1–N5

**Fact 0 [P].** |J(r,s)| ≥ N₀ − 2b^(L−3) ≥ N₀(1 − 4/b²).

**N1 [P].** The product of four indicators is ≤ the indicator at corner 1. In 𝓓, corner 1 is v + ⌊z₀/b^μ⌋ = v, which is uniform. So 𝓓 ≤ |V₀|/M₃. Right.

**N2 [P, every line re-derived].**
- The second-moment pairing is complete: the sign expectation is 1 only if Y₁(ω) ∈ V₀ or Y₁(ω) is paired.
- a₂ ∈ [1, M₃), because 1 ≤ ⌊3rn²/b^μ⌋ and a₂ < 4b^(L+2D+3) < M₃.
- a₃ ≡ 0 forces 3sn² ≡ 0 (mod b^μ). Then v_p(3s) ≤ eD, which holds also for p = 3, since v_p(s) ≤ eD − 1. Hence v_p(n) ≥ e(μ−D)/2.
- a₄ ≡ 0:
  - E₄(n+1) − E₄(n) = 3η(2n + 1 + η) with |η| ≥ b^μ/2, so the steps are > 2b^μ (the interval length) and < b^(ℓ₃);
  - ≤ 18b^(L−4D−3) + 2 intervals I_k are met.
- The cross term is ≤ 4/M₃.
- With L ≥ 10D + 8 each small term is ≤ b^(−4D−2), so β = 40b^(−4D−2). Then 2√β ≤ 12.65b^(−2D−1).
- Hoeffding and the union bound over M₃ frequencies give failure probability 1/2. Markov gives 1/4.
- Right as stated. The hypotheses μ ≥ D + 1 and L ≥ 10D + 8 hold in (CT_K)'s regime.

**N3 [P].**
- 𝓑 = |J(r,s)|/N₀ and 0 ≤ 𝓓 ≤ (|J(r,s)|/N₀)|S|/b^λ.
- |S| ≤ b^L − b^(L−1) gives the factor 1/b at λ = L and 1 − b^(L−λ) beyond.
- The test function is an indicator of a block of ≥ L consecutive digits, not a per-digit product. So N3 refutes the block-product variant (as in the lead's (60)), not (CT_K).
- The report says so ("a proof must use that every factor sees fewer than L consecutive digits"). Right.

**N4 [P].**
- The choices are w = conj ∏𝔉^(c) and h = ⌈6b/ln b⌉ flat quadratic positions.
- F ≤ √2(3 + ln b)/√b for prime powers [R: `Q-CUBES.md` §4, "Flatness of the quadratic phase"].
- Theorem D with Lemma I bounds 𝓓^w by e^(−b).
- Right.
- This is consistent with Theorem L, which uses the ℓ¹ mass of the square window, a structured weight.

**N5 [P for the lemma].** Put 𝔉₂ = 𝔉₃ = 𝔉₄ ≡ 1 and 𝔊 ≡ 1. Then 𝓑 averages to E_J f_J 𝔉(x(n)) and 𝓓 to (E_J f_J)E_v𝔉, since corner 1 of 𝓓 is uniform. Right, exactly as stated.

**What the consequences say [P/J].**
- "(SB_dig) ⇒ (CT⁴_K)" holds. The proof of Proposition SB bounds T_(k,a) by sup|P| over the full torus. In that sup the four corners are independent coordinates, and (79) and the deletion lemma do not involve the functions.
- **"That contains O1/O2 on intervals" goes beyond the lemma.** What follows is the f_J-weighted statement on intervals.
  - f_J ≠ 1 on a set of relative measure ≤ 4/b².
  - Removing the weight costs O(b^(−2)), far above e^(−4Kb).
  - f_J is a positive mixture of interval indicators, but recovering an unweighted interval sum from the weighted ones is not done.
  - O1/O2 are stated on A_b, which needs a twisted single-copy statement. N5 gives no twist.
  - So: "(CT⁴_K) implies an f_J-weighted single-copy bound on intervals of O1/O2 type" [P]; "this is as hard as O1/O2" [J, plausible].
- **"A proof of (CT_K) that does not also solve such a problem must use that the four corners carry the same function" is a judgement.**
  - The formal content is the implication (CT⁴_K) ⇒ weighted single-copy.
  - Any argument whose output is (CT⁴_K) therefore carries that single-copy content.
  - A proof that "does not use" corner identity but proves only (CT_K) is not covered by any theorem.
- "The identity of the corners is used by no tool in our record" is right [P, by inspection]:
  - Theorem D needs only E|A_c|² ≤ 1 for c ≥ 2;
  - Theorem L's ℓ¹ mass and diagonal are per corner;
  - Proposition SB's torus coordinates are independent.

## 4. Route (a)

**Lemma C1 [P].**
- ⌊(n³ + E_c)/b^μ⌋ = x + ⌊(z + E_c)/b^μ⌋ with z = n³ mod b^μ.
- E₃ ≡ 0 (mod b^μ).
- E₄ − E₂ − E₃ = b^μδ, so E₄ ≡ E₂ (mod b^μ). Hence corners 2 and 4 share the carry bit κ = 1[z + ρ ≥ b^μ].
- In 𝓓 the carry is 1[z₀ + ρ ≥ b^μ], which is Bernoulli(ρ/b^μ) and independent of v.
- In 𝓓♮ it is the true κ.
- The displayed formula for 𝓓♮ − 𝓓 follows. "The base-point part involves no carry" is right.

**Lemma C2 [P].**
- Under A_k the base point is (n³ mod b^k) + b^k·(uniform mod b^(ℓ₃−k)). Its part below μ is c₀ + b^kU, independent of the uniform window part.
- P(κ = 1 | n) = 1 − ⌈(b^μ − ρ − c₀)/b^k⌉/b^(μ−k). The numerator differs from (b^μ − ρ)/b^k by less than 1, and clamping only helps. So the difference is < b^(k−μ).
- |Q(1) − Q(0)| ≤ 2 then gives 2b^(k−μ).
- The threshold m₀ ≥ (4Kb + 4 ln b + ln 4096)/ln b is right (ln 4096 = 8.3 ≤ 9).

The carry densities (`kappa.out`) were not re-run.

## 5. Overclaims, mislabels, numbered repairs

1. **§0 item 2.** "(Δ-H1_K) the narrowest statement overall" should be "the narrowest in this chain [J]". (§8 already labels it [J].)
2. **§0 item 6, N5 bullet, and §6.5 "Consequences".**
   - Replace "That contains the open problems O1/O2 of `Q-CUBES.md` on intervals" by: "implies an f_J-weighted single-copy bound on intervals for every window product with a flat block, of the kind of O1/O2 (which are stated on A_b without weight) [P for the implication, J for 'as hard as O1/O2']".
   - Apply the same change to "(SB_dig) is at least as strong as the single-copy statement above" (keep it, with "f_J-weighted").
3. **§0 item 6 last sentence, §6.6 table, §8.**
   - "A proof … must use that the four corners carry the same function" should be labelled [J].
   - What is proved is: any argument that yields the independent-corner version (CT⁴_K), in particular the moment route through (SB_dig), yields the weighted single-copy bound.
4. **§5, second bullet ("[P for the first two bullets]").**
   - Theorem L bounds 𝓑 − 𝓓. It does not bound 𝓑 − 𝓓♮ = (𝓑 − 𝓓) − (𝓓♮ − 𝓓).
   - For a family with one non-trivial position q near the bottom of the window, the carry part avg[w(κ − ρ/b^μ)(Q(1) − Q(0))] is not bounded by anything in the record. Lemma C2 removes only the digits below μ − m₀.
   - The author's own f0 data show the carry part comparable to the base part at the two lowest positions (sampling floor).
   - So "(CT♮) must hold there. It does" is not proved. Relabel the bullet [J], or restrict it to (CT_K).
   - The conclusion of §5 (no contraction argument) is unaffected: the stochastic T_i do not contract whether or not (CT♮) holds there.
   - It also means (CT♮_K) is not shown to be implied by, or to imply, (CT_K). The report says as much in §2.5. §0 item 3's "(CT_K) without its carry part" should not be read as "weaker".
5. **Lemma P.**
   - Add "under the hypotheses of Lemma R" (L ≥ 8·10⁴, 8 ≤ D ≤ L/10⁴). The lemma uses (R), and b ≥ 80 alone does not supply them.
   - The same applies to the threshold "b ≥ 80" quoted in §0.
6. **Minor.** The (Δ-H1_K) box in §8 should name the quantifier over the shifts' range (1 ≤ r < R, 1 ≤ |s| < S₀), as §2.5 does.

No summary item states a [P] that the body lacks, apart from repairs 2–4.

## 6. Not checked

- Route (b)'s digit-sum paragraph (§4.1, last part) beyond the identity.
- §4.3 and the [J] parts of §5 and §6.6.
- The author's C programs `dext.c` and `rsign.c`, which I did not read. I re-computed Lemma D′ only, with my own code.
- The carry-density computation `kappa.py`.
- Whether the f_J weight can be removed in N5.
- The report's statements about the Q12 files.

## 7. What a proof must use (my summary, labelled)

Proved [P] exclusions, given the five lemmas:
- per-digit products (N1, N2);
- factors on fewer than L consecutive digits (N3, block variant);
- more about the weight than |w| ≤ 1 (N4);
- more than ℓ² ((61)).

Proved [P] implication: (CT⁴_K) gives a weighted single-copy bound of O1/O2 type (N5).

Judgement [J]: a proof of (CT_K) by a method that treats the corners independently would solve that single-copy problem, so a new proof is likely to need the identity of the corners, which no tool in the record uses.

## 8. Two sentences for P13 of `PUBLIC/OPEN.md`

> *Narrowest open statement (EX.Q11, written, refereed once):* H1 follows, through two van der Corput steps and a
> block version of the common-translate bound, from a statement (Δ-H1) about the twice-differenced average over n in
> I_b alone, for unimodular digit functions on the cube window [L − O(b/log b), 2L + O(b/log b)) with one flat block of
> o(b) positions, at precision e^(−4Kb)/(512 b⁴); its flatness-free core is that resampling o(b) consecutive digits of
> the base point does not change that average. Proved obstructions: the comparison fails for window functions that are
> not digit products, for indicators of a block of L consecutive digits, and for an arbitrary bounded weight in place
> of the square digits; its version with four independent corner functions, which is what the moment method gives,
> already implies a weighted single-copy bound along cubes of the kind still open in `Q-CUBES.md` (O1/O2).

## 9. Files, rules, state

- **Files.** `EX/q11-ref/dprime.py`, `batch.sh`, `dprime.out`, `batch.start`, `batch.done`. The M4 copies are in `~/claude/q11-ref/`.
- **ivory.**
  - One smoke test of `dprime.py`: two runs of a few seconds under the IVORY-RULES wrapper, load 0.23 before.
  - Small text tools only.
  - Nothing under /tmp or /dev/shm.
- **M4.**
  - The busy count read 2, in a call of its own, before the only start.
  - Batch `bash ./batch.sh` under nohup and nice 19, PID 20066, 18:56:39–18:56:46 UTC, one process, `timeout 600` per run.
  - No sleep and no waiting loop.
- **Rules.** All followed. No subagents. Nothing sent or pushed. No model name in any file. The author's files and `EX/q12/` were not touched.
- **State at 18:57 UTC (`date -u`).** No process matching `q11-ref` or `dprime` runs on the M4, and nothing of mine runs on ivory.
