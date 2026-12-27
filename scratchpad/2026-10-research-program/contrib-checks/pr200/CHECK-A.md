# Pull request 200 (`contrib/lumen/band-ratio/`), referee A

**Verdict: PROVED, WITH THE GAPS FILLED BELOW.**
- `Lumen.Band.band_separate` is true at every integer base b ≥ 2. I re-derived it by hand; the Lean was not
  compiled by me. Its conclusion is exactly the conclusion of the consumer `separateAG`, under hypotheses that the
  consumer's callers can supply.
- The producer facts of §1 hold. I confirmed them from the declarations of the generalised port (the leg-17 tree,
  read as text), not only from the cited reports. `targetBandAH` is off the path.
- The §3 counterexample is correct in exact arithmetic.
- In §4 the two-prime extension (q < p⁹ → q ≤ p³⁹) is sound at the level of Z12.15: q < p⁹ entered Z12.15 only
  through N12.5. The version with pull request 198 is arithmetic I checked, on inputs of 198 I did not check.
- **No error, no counterexample.** One unsupported link (G1′, the rewiring, not written; filled below as an exact
  list) and one slip (S1, "three SceneAG branches").

## The statement that may be recorded

- **The lemma (written, checked by referee A; compiled by the separate agent, not by me).** For integers
  b ≥ 2, g ≥ 1 and R = b^g, U = b^u, W = b^w, let V = (R⁴²W)²/(b^σ·b^λ), where b^σ·b^λ ∣ (R⁴²W)². Suppose
  R⁴²W = U·Q with Q > 0 and R⁷³⁰ ∣ Q, 0 < C < R⁷⁰⁰, |r|, |j| ≤ R, rU + jV ≠ 0, and (V ≤ U·R¹⁰ or r ≠ 0). Then
  R⁴²W ∤ C(rU + jV).
- **The application (a candidate on paper, read as text, not compiled).** It serves `separateAG` (rows R16, R20,
  R22 of N6) for the bands of the middle estimate at every base. So, conditionally on the rewiring of §G1′, on
  N12's other lemmas as refereed, and on the census of the remaining steps with its gap G1, Z12.15 extends from
  q < p⁹ to q ≤ p³⁹:
  b = pq, p < q primes, p⁴⁰ ≥ b, pq ≡ 1 (mod 4), pq ≢ 1 (mod 5), b ≥ B with B ≥ 2^120000 not effective.
- **It must not state:** an existence theorem; that the consumer chain is compiled; anything about the version with
  198 beyond "conditional on 198".
- **It answers 3(d2)** (the middle separation down to the clearing condition), for two primes. The record's Z12.15
  sentence changes only in its threshold.

## G1′ (unsupported link, filled): the rewiring

The NOTES say the change runs from `ratiosAH` through `possible_blockAH` and "the three SceneAG branches" to the
call in `quadAG`, and that it is not compiled. Here is the exact list [L, port text]:
- `ratioAG R U V` ("V ≤ U·R¹⁰ ∨ U·R¹⁰ ∣ V") is consumed only by `SceneAG.cross` and `SceneAG.lower`. Each passes
  it to `cube_fitAG` → `quadAG` → `separateAG`. The ratio is produced only by `ratiosAH`, called once in
  `possible_blockAH` for the degree-3 branch.
- The other users of `cube_fitAG`/`quadAG` call it with the size alternative: `SceneAG.paired` (V = U),
  `SceneAG.far`, `SceneAG.upper` (V ≤ U·R¹⁰ derived), and `square_fitAG` (via `quadAG`, V ≤ U·R¹⁰). For them the
  28-comparison is immediate: V ≤ U·R¹⁰ ≤ U·R²⁸.
- **The restatement:**
  - replace `ratioAG` by its conjunction with "V ≤ U·R²⁸ ∨ U·R²⁸ ∣ V" in the conclusion of `ratiosAH` (proved
    from the b-power data by `Band.both`) and in the hypotheses of `SceneAG.cross`, `SceneAG.lower`,
    `cube_fitAG`, `quadAG`;
  - replace the body of `separateAG` by `Lumen.Band.separate`;
  - the size-branch callers supply the second conjunct from the first.
  - `separateAG` then no longer reads `BaseAG.dy`. Together with N12's field changes this removes every one-prime
    field of `BaseAG` on this path.
- **One input remains:** `ratiosAH` needs the band's start and width to be powers of the same b, and R, U, W to be
  powers of b. This is §1 (below), established from the declarations.
- This is the same level as N12's other "fields to change": written here, not compiled.

## S1 (slip)

- "the three SceneAG branches": only two consume the ratio, `cross` and `lower`. `paired`, `far` and `upper` pass
  the size alternative. Harmless.

## (a) §1, which scales occur [C, L: declarations read in the rebuilt port, archive + regenerated layer + leg-17 patch]

- **Consumer.** `separateAG (s : BaseAG R W Q U) … (v : V ≤ U·R¹⁰ ∨ (U·R¹⁰ ∣ V ∧ r ≠ 0)) … : ¬ R⁴²·W ∣ C·(rU + jV)`.
  Its callers are traced above.
- **Path.** `possible_blockAH` uses `ratiosAH … b.band` for V = `scaleAH b.band`, where `scaleAH` is
  M²/(start·width) and the block list has type `List (BlockAH (R^42*W))`, so M = R⁴²W.
  - `possible_blockAH` is called only in `rowsAH`; `rowsAH` only in `progressionAH`, with
    l = `blocksAH (I.erase k) d …`.
  - `copiesAH` makes four blocks with band `d j` each, so the bands are `d j` for j ∈ I ∖ {k}.
  - `progressionAH` is called only in `weight_bridgeAH`, which proves Y·N = R⁴²W.
  - `weight_bridgeAH` is called only in `denseAH`, `denseAH` only in `direct` (MiddleDirect), and `direct` only in
    `selected` (MiddleSelected). There d = `pairAI l hm f h` and base = `baseAI l big dy low up`.
- **Scales.**
  - `pairAI` is the two `bandAI` families, with start b^(placeAI …), width b^(lenAI …) and modulus M = b^m via
    `hm`; `fits` is b^(start + width exponents) ∣ b^(2m).
  - `baseAI` gives `BaseAG (b^g) (b^(L−43g)) (b^q) (b^(L−g−q))`: R = b^g with g > 0 (36 ≤ b ≤ b^g), W = b^ω,
    U = b^μ, Q = b^q, all with the SAME b as the bands. M = R⁴²W = b^(L−g) = `gridAI` (`grid_eqAI`).
  - So V = (R⁴²W)²/(b^σ·b^λ), with fits b^σ·b^λ ∣ (R⁴²W)², as the NOTES say.
- **`targetBandAH`** (AuxCentered) is used only in `targetBand_okAH`, which has no user in the port.
  - The target band `d k` of `TargetAH` is itself a `pairAI` band, and it is erased from the list
    (`I.erase k`), so it never reaches `possible_blockAH`.
  - So `targetBandAH` is off this path [C, text search over all 498 files].
- **What remains a reading:**
  - The search is textual. The port was compiled at leg 17 (AUDIT-N5B), but a declaration reached only through a
    name my search missed would escape it.
  - The rewiring G1′ is not compiled.
  - The census of the rest of the proof (G1) is as before.
- §1 agrees with N7.2 [L, N7 §2.3, N7-REFEREE §C] and with N6 R21 ("(a) when start·width is a power of b").
  It is now confirmed at the declaration level, not only cited.

## (b) §2, the separation, hypothesis by hypothesis [P, my own derivation; Lean read, not compiled by me]

`Lumen.Band.separate` over ℤ: R ≥ 2, U > 0, V ≥ 0, Q > 0, R⁴²W = UQ, R⁷³⁰ ∣ Q, 0 < C < R⁷⁰⁰, |r|, |j| ≤ R,
rU + jV ≠ 0, guard (V ≤ U·R¹⁰ ∨ r ≠ 0), ratio (V ≤ U·R²⁸ ∨ U·R²⁸ ∣ V) ⟹ R⁴²W ∤ C(rU + jV).
- **Against the consumer.**
  - The conclusion is identical: signed integers r, j, C; the same product C·(rU + jV).
  - The caps |r|, |j| ≤ R and 0 < C < R⁷⁰⁰ are identical.
  - The zero coefficient is excluded as before (rU + jV ≠ 0). In the consumer the zero case goes to `linearAG` in
    `cube_fitAG`, which is unchanged and does not use `dy`.
  - The guard is weaker than the consumer's (V ≤ U·R¹⁰ ∨ (U·R¹⁰ ∣ V ∧ r ≠ 0)), so every call site satisfies it.
  - Q, U, R, W come from `BaseAG`'s `eq`, `den`, `up`, `qp` (casts).
- **Short case** (V ≤ U·R²⁸): |rU + jV| ≤ R·U + R·U·R²⁸ ≤ 2R²⁹U ≤ R³⁰U. Hence
  0 < |C(rU + jV)| < R⁷⁰⁰·R³⁰·U = R⁷³⁰·U ≤ QU. This covers r = 0, |r| = |j| = R, C = R⁷⁰⁰ − 1, and V = U·R²⁸.
- **Long case** (V > U·R²⁸, so U·R²⁸ ∣ V; and V > U·R¹⁰, so the guard gives r ≠ 0). Write V = U·R²⁸·d and
  t = −jR²⁸d. Divisibility gives UQ ∣ C·U·(r − t), hence R⁷³⁰ ∣ C(r − t).
  - (r − t) ∣ r²⁷ − t²⁷, and R⁷⁵⁶ ∣ t²⁷ (28·27 = 756 ≥ 730). So R⁷³⁰ ∣ C·r²⁷.
  - But 0 < |C·r²⁷| < R⁷⁰⁰·R²⁷ = R⁷²⁷. Contradiction.
  - Nothing about how primes split is used.
- **`band_separate`** adds only the producer formula. With R = b^g, U = b^u, W = b^w and fits, V = b^e exactly
  (`scale_power`). A power of b is either ≤ U·R^k or divisible by U·R^k (`compare_at`). It then calls `separate`
  with k = 28. g ≥ 1 gives R ≥ 2.
- **The exponent window** [C, `exact.out`]: with den 730 and C < R⁷⁰⁰, both cases close exactly for
  k ∈ {26, 27, 28}.
  - Short case: 702 + k ≤ 730.
  - Long case: there is an e with k·e ≥ 730 and 700 + e < 730.
  - 28 is the largest choice; 10 (the old comparison) is not in the window.
- **The guard example of the NOTES** (U = 1, W = R⁶⁸⁸, Q = V = R⁷³⁰, C = j = 1, r = 0): R⁴²W = R⁷³⁰ = UQ and
  C·(rU + jV) = R⁷³⁰. Both comparisons hold, so the r ≠ 0 guard cannot be dropped [P].
- **Test** [C, `exact.out`]: the same lemma with scaled exponents (den 12, C < R², comparison at R⁶; the same
  margin structure) at R ∈ {2, 3, 4, 6}, U ∈ {1, R, R²}, Q ∈ {1, 2, 3}·R¹², all V allowed by the ratio (powers of R
  and a grid), all |r|, |j| ≤ R, C ∈ {1, 2, R² − 1}. Result: 260,874 cases, 0 divisible. It tests the mechanism,
  not the real exponents.
- **Verdict (b): sound.**

## (c) §3, the counterexample to the single comparison [C, `exact.out`; P]

- **The instance.** q = 9,765,629 is prime (trial division to √q), and 5¹⁰ = 9,765,625 ≤ q < 2·5¹⁰.
  b = 48,828,145 has b ≡ 1 (mod 4), b ≡ 0 (mod 5) (so b ≢ 1 mod 5), and 5⁴⁰ ≥ b.
- **The construction at g = 1 and g = 2** (R = (pq)^g, U = 1, Q = R⁷³⁰, W = R⁶⁸⁸, C = q^(730g), r = p^(10g),
  j = 1, d ≡ −q^(−10g) mod p^(720g), lifted above R¹⁸ with q ∤ d, V = R¹⁰d). Every hypothesis of the old abstract
  separation without the one-prime field holds: eq, den, C < R⁷⁰⁰, caps, rU + jV ≠ 0, U·R¹⁰ ∣ V with r ≠ 0. Yet
  R⁴²W ∣ C(rU + jV). Also V > U·R²⁸ with U·R²⁸ ∤ V, and V is not a power of b, so `band_separate` is not
  contradicted.
- **In general** [P]: rU + jV = p^(10g)(1 + q^(10g)d) is divisible by p^(730g), and C = q^(730g), so R⁷³⁰ divides
  the product. C < R⁷⁰⁰ ⇔ q³⁰ < p⁷⁰⁰, true for q < 2p¹⁰. A suitable d exists because gcd(q, p) = 1 and among q
  consecutive lifts at most one is divisible by q.
- **The infinite family:** both primes ≡ 13 (mod 20) with p¹⁰ ≤ q < 2p¹⁰ (prime number theorem in progressions,
  standard [L]). Then pq ≡ 9 (mod 20) is admissible, and q < 2p¹⁰ ≤ p³⁹.
- **Verdict (c): correct.** It shows the abstract N12.5 cannot be carried past p¹⁰ ≤ q, so the band-scale input
  of §1 is necessary for the extension.

## (d) §4, the effect on the family [P, L; my cross reading `Z12/N12-CROSS-A.md` and N12 as repaired]

- **Where Z12.15 uses q < p⁹ (p¹⁰ > b):** only in N12.5, i.e. rows R16, R20, R22 (`separateAG`; N12 §1 "the
  binding threshold is the middle divisibility at b^(1/10)"; Referee B and my cross reading agree). With
  `band_separate` that row holds at every b, given §1 and G1′. The other places and their needs at p⁴⁰ ≥ b,
  b ≥ 2^120000 (so p ≥ 2^3000):
  - N12.1 needs p⁴⁰ ≥ b and q⁴⁰ ≥ b: exactly the new condition. Then height ≤ b^(a/40) ≤ p^a < p^(a+1).
  - N12.2 needs p, q ≥ 5 and Λ = ⌊p/4⌋ ≥ 1000·2314² ≈ 5.4·10⁹: Λ ≥ 2^2998.
  - N12.3 needs c = p ≥ 2^200; TV needs τ(b^r) = (r+1)², unchanged. Its error is smaller still.
  - R17 (N7.3/N7.4 with q) needs q > √b: automatic.
  - N12.4 holds at every b ≥ 6. N7.2 is verbatim.
  - The family congruences are unchanged.
  - Nothing else in N12 or its two referee readings carries p¹⁰ > b. **Two-prime extension: sound** at the level
    of Z12.15.
- **The version with 198** (components p^e with (p^e)⁴⁰ ≥ b, so at most 40 of them; b mod 4 ≠ 3, b mod 5 ≠ 1):
  - **TV:** τ(b^r) = Π(r·e_i + 1) ≤ (6ms + 1)^40 ≤ (7sm)^40, using e_i ≤ s = ⌊log₂ b⌋ and r ≤ 5m + 5 ≤ 6m.
    Then 7 ≤ 2³, s ≤ 2^⌊s/4⌋ (`log_bound`, s ≥ 120000) and m ≤ 2^m give (7sm)^40 ≤ 2^(40(3 + ⌊s/4⌋ + m)).
    That is ≤ 2^(sm/16) ≤ b^(m/16), because 640(3 + s/4 + m) ≤ sm ⇔ (s − 640)(m − 160) ≥ 104,320. At the corner
    s = 120000, m = 192 the left side is 3,819,520, and it is increasing in both [P; C: boundary values].
  - **Per step:** with survival 7·b^(−(m−1)/80) (198's constant, NOT checked by me),
    |E G f| ≤ 4(√112·b^(−(m−1)/160) + 16·b^(−m/32)).
    - ×16^i gives ≤ 16^i·64(b^(−(m−1)/160) + b^(−m/32)) ≤ 16^i·128·b^(−min) ≤ b^(m/3000 − 11/10 − m/3000) = b^(−11/10).
    - This uses 3000(4i + 7) ≤ sm for i ≤ 6m + 5 (e.g. 72000m + 81000 ≤ 120000m), 160(3300 + m) ≤ 3000(m − 1)
      (m = 192: 558,720 ≤ 573,000), and 32(3300 + m) ≤ 3000m.
    - Over ≤ b steps the total is b^(−1/10); against the weight sum ≤ 2|A_b| this is ≪ 0.035|A_b|.
    - My arithmetic agrees with `Slack.lean` [C].
  - **Not checked here:** 198's low start with components at 2 and 3, its survival constant 7, its joint R17,
    N12.1 at many components (that one follows from N12.1's statement as written). The 198 version is therefore
    "conditional on 198", as the NOTES say.

## (e) The Lean files (read in full; not compiled by me)

- **Scan** (rule 5 words): no hit in `Separate.lean`, `Band.lean`, `Slack.lean`. Imports: Mathlib tactics and
  `Separate` only.
- **`Separate.lean`:**
  - `lift`: R²⁸ ∣ t and R⁷³⁰ ∣ C(r − t) ⇒ R⁷³⁰ ∣ C·r²⁷;
  - `large`: under the caps and r ≠ 0, R⁷³⁰ ∤ C(r − t);
  - `short`: |rU + jV| ≤ U·R³⁰ when V ≤ U·R²⁸;
  - `separate` as in (b).
  - The steps are the ones I derived; I find no mismatch in the statements.
- **`Band.lean`:**
  - `scale` is the same expression as `scaleAH` (M²/(start·width) with M = R⁴²W);
  - `scale_power` (V = b^((42g + w)·2 − (s + l)) under fits);
  - `compare_at`, `both` (the two comparisons at k = 10 and 28);
  - `band_separate` (stated above).
- **`Slack.lean`:** `log_bound` (s ≤ 2^⌊s/4⌋ for s ≥ 120000), `tv_slack`, `step_slack`, the three integer
  inequalities checked above.
- **What Lean proves and what it does not.** It proves the abstract separation and the producer formula for
  powers of b. It does not prove that the port's bands are such powers (that is §1, by reading), nor the rewiring
  G1′, nor anything about the family.
- **The script** (`check.py`, read, not run): it checks the counterexample (as my (c)), signed endpoint cases of
  the separation, and the Slack margins. I wrote my own checks instead (`A/exact.py`).

## (g) The kill rules of issue 199 (read only)

- Caps, nonzero conditions and the r = 0 branch are explicit: met.
- "The extra ratio condition follows at the actual producers": met for the formula (`Band.both`); the producers'
  shape is from the declarations (§1); the threading is G1′ (written above, not compiled).
- "Exactly the nondivisibility needed": met.
- The comparison with N6's arbitrary-ratio failures: met (§3).
- Lean for the new divisibility: met.
- No existence conclusion: met.

## What I recomputed, what I did not

- **Recomputed [C]:** `A/exact.py` → `A/exact.out` (on the M4, one process, about one second; busy count 2 before
  the start): the counterexample at g = 1, 2; primality; the admissibility congruences; the exponent window; the
  scaled lemma, exhaustively; the Slack boundaries.
- **Derived [P]:** the lemma, both cases, the window, the guard example, the §4 margins.
- **Read [L]:** the port declarations of §1 (in-memory rebuild of the leg-17 tree, `A/port.py`, `A/grep.py`); N6
  R16–R22, N7 §2.3–2.5, N12, my N12 readings; issue 199.
- **Not checked:** 198's inputs (as listed); the rewiring compiled; the census and G1; the proof of TV.
  `B/` and `CHECK-B.md` were not opened.

## Rule notes

- No breach that I know of. ivory was used for reading only, plus a few one-second `python3 -I -B` file reads under
  `timeout 20`. The computation ran on the M4 in `~/claude/contrib-check-pr200-a/`. Nothing under /tmp; nothing sent.
- **Nothing of mine is running** (ps on both machines, 11:53 UTC, date -u).
