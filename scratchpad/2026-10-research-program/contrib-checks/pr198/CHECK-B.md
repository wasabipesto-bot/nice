# Pull request 198 (`contrib/lumen/joint-retention/`): referee B

Rebuilt from the definitions with my own programs. Files: `contrib-checks/pr198/B/` (`FIRST.md`, `check_b.py`,
`check_b.out`); run on the M4 in a folder of my own. Lean not compiled by me. The contributed `check.py` and
`reproduce.sh` were read, not run. The other referee's files were not read.

## Verdicts

- **(1) §2, joint exclusion, counts, cost 58/R: PROVED AS STATED** (re-derived; exhaustive and exact tests at small
  R; mutants fail where they must). It is the arithmetic that R17's consumers take, as N7 §2.5 and N7-REFEREE §D
  describe them. The changed retention fields are carried through `Plenty`, `Pick`, `cell_*` and `Window.retained`
  and into the pool; that wiring is read only, not compiled.
- **(2) §3 low start and §4 transfer with components at 2 and 3: PROVED IN WRITING; no gap found** (every step
  re-derived). It is given Proposition TV, which is used inside its proved range, and N8's projection framework,
  which I read and did not re-derive. My small exact tests pass at bases with components at 2 and 3.
- **(3) §5, conditional application: no unserved row found** for three to nine components, prime-power
  components or even bases. Level: an extension of the Z12.15 candidate on paper, conditional on the census
  (by text) and on G1. It is not a theorem of the record.

## Errors, gaps, unserved rows (first)

No mathematical error, gap or unserved row was found. Points the record must carry. None of them is a failure of
the contribution.

1. **The R17 consumers are read only.** The pool decomposition total ≤ R²⁵Pε + R²⁵·2W·A + 2P·D is N7-REFEREE §D's
   line-by-line reading of `Selection.pool`; I did not re-read it in the package. The consumers that construct and
   use the strengthened fields (`Plenty`, `Pick.plenty`, `cell_*`, `Window.retained`; `Retained.factor`, `SceneAG`,
   `moment`, `combine` are unread by anyone) are wiring, not compiled. The Lean files prove the local inequalities
   only.
2. **Rows 1–13 at even bases with several components** rest on the census by type. N10 read it on b = 2ℓ and N12 on
   odd b = pq; the original port covers 2^s. Each row's stated hypotheses hold on the family: 512 ≤ b, b mod 5 ≠ 1,
   "Even b ∨ b mod 4 = 1" ⟺ b mod 4 ≠ 3, 2^s ≤ b, and N6.0 admissibility for general b (N6 §4.0). That this is all
   they read is the census claim, with G1 (`PairedLayout.Scale.locate`) open. This is the same qualification as
   Z12.15's and is not new.
3. **Stale sentence in N12 §1** (ours): "N12.4 … use[s] one prime r with r^g ≥ R^(1/2)". N12.4's own proof (§2.3)
   already works with the complementary product over several primes. The contributor's row 20–21 remark is right.
   Only `small_rate` used the large prime, and §2 removes that use.
4. **Slack, not an error.** At R ≤ 60 the exact discard counts lie far below the stated bounds (T3). The cost 58/R
   is safe, not sharp.

## 1. R17: what it must deliver, and whether the Lean statements are that statement

**The consumer** (N7 §2.5 and N7-REFEREE §D, read): `Retained.mode` contradicts G ∣ q·3jmd. That divisibility
comes from an integer z = q·3jmd − pG with |z| < 1, under 0 < j ≤ R², 0 < q ≤ R², R¹⁵ ∣ G (G = Q/(P²R²³), and
R¹⁵ ∣ G follows from P²R³⁸ ∣ Q, which is R15a for powers of b). m comes from `Selection` (1 ≤ m_a ≤ R¹⁰⁰, "approx"
|6m_a(Wa)/P − z| ≤ R^(−100), P = WR²¹⁰, a < R²¹⁰). d lies in [R²⁰, R²⁵). The old budget is
2·512/R + 2(R²⁰ + R²⁴ + 1)/R²⁵, about 1028/R. `small_rate` needs 4(32/R + 128(3y² + C/R)) ≤ (1000y)² from
1/R ≤ y⁴ ≤ 1.

**The Lean statements against it** (statements read; the proofs also read once):
- `no_small` (naturals, R ≥ 4, R¹⁵ ∣ G, 0 < q ≤ R², 0 < j ≤ R², `keep R m`, `keep R d`) concludes ¬ G ∣ q*3*j*m*d.
  This is the consumer's divisibility with the stronger field. `keep` contains R ∤ x, so the old fields still
  follow. A signed j enters only through 0 < j, as in the consumer.
- `discard_count` has the selection in cleared form, with any z, ties included, m_a ≥ 1 and a < R²¹⁰.
  `clear_selection` turns the real tolerance with z ∈ ℤ into that form. It first proves z ≥ 0, which needs
  6ma ≥ 0 and R¹¹⁰ < R²¹⁰, and then uses `toNat`. Its real form writes P as (W:ℝ)·(R:ℝ)^210. The package's P is a
  natural cast, so a cast adapter is needed, and it is trivial.
- `shift_count` is #{d < R²⁵ : d < R²⁰ ∨ ¬keep d} ≤ 5R²⁴.
- `pooled` gives 2WA/P + 2D/R²⁵ ≤ 58/R; `small_rate` takes C = 58.
- The quantifiers match the consumers as read. The natural-number subtraction (c·a + E − z·N in `strip_card`) is
  used only under z·N ≤ c·a + E. The natural-number division ⌊2E/c⌋ is bounded correctly.

**Re-derived (by hand):**
- **Exclusion.** R¹⁵ ∣ G ∣ 3qjmd gives R¹⁵ ∣ gcd(R¹⁵, 3qjmd), which divides 3qj·gcd(R¹⁵, m)·gcd(R¹⁵, d). The
  right side is ≤ 3R⁴·(R⁵ − 1)² < 3R¹⁴ < R¹⁵ when R ≥ 4.
- **Bad values.** If t ≤ R^(k+5) and ¬K(t), then either t = Ru with u ≤ R^(k+4), or t = h·u with h = gcd(R¹⁵, t)
  ≥ R⁵ a divisor of R¹⁵ and u ≤ R^k. τ(R¹⁵) ≤ R⁴ because τ(p¹⁵) = 16 ≤ p⁴ and τ is submultiplicative. That gives
  ≤ 4R^(k+4) values.
- **Strip.** Fix m and put c = 6m ≤ R¹¹⁰ = E < N = R²¹⁰. Then 0 ≤ z_a ≤ c, and each z leaves at most ⌊2E/c⌋ + 1
  values of a. That gives ≤ (c + 1)(⌊2E/c⌋ + 1) ≤ 6E indices per value, and 4R⁹⁹·6R¹¹⁰ = 24R²⁰⁹ in all. Adding the
  R²⁰ short shifts gives 5R²⁴.
- **Cost.** 2W·24R²⁰⁹/(WR²¹⁰) + 2·5R²⁴/R²⁵ = 58/R. `small_rate`: from 1/R ≤ y⁴ ≤ y² the left side is
  ≤ 4(32 + 384 + 7424)y² = 31360y² ≤ 10⁶y². This is linear in 1/R, so it also holds whatever the sign of R.

**"The old exclusions alone fail at R = 385": TRUE** (T1, exact). m = 5¹⁵ and d = 77¹⁵(385¹⁰ + 1) satisfy R ∤ m,
R ∤ d, 1 ≤ m ≤ R¹⁰⁰ and R²⁰ ≤ d < R²⁵, and R¹⁵ ∣ 3md. The new rule rejects this d, since gcd(R¹⁵, d) ≥ 77¹⁵ > R⁵.
It is the same phenomenon as N6 C8 at b = 2ℓ.

## 2. §3 (low start) and §4 (transfer), components at 2 and 3

**§3, re-derived step by step.** Notation: p^a ∥ b, j = ⌈a/3⌉, Q = p^j (Q ∣ b; Q > b^(1/30) when p^(10a) > b).
- **Irregular first digits.** There are ≤ 3b/Q of them: 3x₀ ≡ 2 mod Q has ≤ 1 root, and none at p = 3.
- **Regular digits: square ≠ cube.** v_p(x₀²(x₀ − 1)) ≤ 2(j − 1) ≤ 3(j − 1) < a.
- **Root counts.** e = v_p(x₀) ≤ j − 1 and he < a, so the target fixes e. Unit h-th roots number ≤ 2 (odd p,
  h = 2), ≤ 4 (p = 2, h = 2: one of v ± 1 is divisible by 2^(u−1)), ≤ 3 (h = 3: the kernel at p = 3, odd p in
  general) and 1 (p = 2, h = 3). The lift costs p^((h−1)e) ≤ p^(2(j−1)) ≤ p^(a−j), so the base-b counts are
  ≤ 4b/Q and 3b/Q.
- **Next digit.** It is affine in z with coefficients 2x₀ and 3x₀², and the difference has coefficient x₀(2 − 3x₀).
  Their gcds with p^a are ≤ 2p^(j−1), 3p^(2j−2) and p^(2j−2). At p = 2 both x₀ and 3x₀ − 2 may be even, each with
  valuation ≤ j − 1, and the third bound allows for that. Each lift to base b is ≤ b/Q per unit of gcd/p^(a−j),
  because 2j − 1 ≤ a and 3j − 2 ≤ a.
- **Recurrences.** Qf₁ ≤ b(3 + 7t) and Qf_(k+1) ≤ bQf_k + b^(k+1)(5(2k + t) + 1). The induction to 3b^k·S(k, t)
  holds: 9 + 15t ≥ 3 + 7t, and 3(4k + 3 + 2t) ≥ 10k + 5t + 1. Then Λ = ⌊Q/4⌋ gives Λf_k ≤ b^k·S.
- **Consumer need.** This is stronger than N12.2's form Λ·failures ≤ 2b^k·startCost. `inventory_start` needs
  Λ ≥ about 10^10 (either form of its constant); Q > 2^4000 covers it.
- **The definitions match.** N2 §2.6 (read): W_k is the k low digits of the square and of the cube; "good" means
  pairwise distinct and none in F.

**§4, re-derived step by step.**
- **Parameters.** m = ⌊i/6⌋ and r = i − m give 5m ≤ r ≤ 5m + 5. B ∣ P. The next m pairs are
  C(x) + (2a, 3a²)z mod B. I expanded (x + Pz)² and (x + Pz)³: the remaining terms are multiples of P, and B ∣ P.
- **Split identity.** It is exact: each injection lands on the required sides with probability 4^(−i).
- **Refresh identity.** Averaging over (b^(m−1)ℤ/B)² renews only the top pair. The mean number of fillings is
  (s₀ − 2i + 2)₂/b², hence ρ_(i−1) exactly.
- **Cauchy–Schwarz.** It gives |E G f|² ≤ 16·E_x Ψ(a, C(x)), with Ψ ≤ 16.
- **TV.** Proposition TV as stated in `W3/TL-2Q-PE-REFEREE.md` §3 needs b ≥ 3, m ≥ 1, 5m ≤ r ≤ 5m + 5 and
  τ(P) ≤ b^(m/16), and gives TV ≤ 16b^(−m/16) for (a, C(x)). Its proof uses the prime-power structure only through
  τ(P); its second reading is `W3/TL-2Q-TV-READER.md`.
- **τ(P) on this family.** τ(b^r) ≤ (1 + rs)⁹ uses at most nine components, which follows from p^(10a) > b. Then
  ≤ (7sm)⁹ ≤ 2^(9(3+s+m)) ≤ 2^(sm/16) ≤ b^(m/16). The integer step is 144(3 + s + m) ≤ sm for s ≥ 120000 and
  m ≥ 192: true (`tv_slack`). So TV is used **inside its proved range**, and the replacement costs ≤ 16·TV·16 =
  256b^(−m/16).
- **Surviving modes.** f = φ − φ̃ has only modes with b ∤ ξ. For such ξ some p^e ∥ b has min v_p(ξ_i) < e, so
  β = v_p(D) ≥ (m − 1)e + 1. If p^β divides a(2u + 3va), then L = p^⌈β/2⌉ divides a or 2u + 3va. The second
  congruence has gcd(L, 3v) ≤ 6 roots mod L: gcd(L, 3v) ∣ 6·gcd(L, u, v) = 6, and gcd(L, u, v) = 1 because
  L ∣ D. Hence Pr ≤ 7/L ≤ 7b^(−(m−1)/20) and E_unif Ψ ≤ 112b^(−(m−1)/20).
- **Total.** 16^i·4·√(112x + 256y) ≤ 16^i·64(x^(1/2) + y^(1/2)). Then 2^(4i+7) ≤ b^(m/1000), since
  1000(24m + 27) ≤ 120000m, together with (m − 1)/40 ≥ 4 + m/1000 (m ≥ 168) and m/32 ≥ 4 + m/1000 (m ≥ 133).
  This gives |ρ_i − ρ_(i−1)| ≤ b^(−4).
- **Sum and room.** Summed over at most b/8 steps the total is ≤ b^(−3), far inside the 0.035·|A_b| budget of
  N12.3's consumer. The room condition s₀ − 2i ≥ b/2 follows from 8g ≤ b (`guard_room`, read).
- **Even bases (N8.1, parity forcing).** It does not touch this argument. The estimate is an exact Fourier bound
  and asserts no pointwise uniformity of the new pair. The forced parity is carried by modes whose survival is
  ≤ 7/L, and that is small only because the 2-component is whole and above b^(1/10). At b = 2ℓ, L would be
  2^⌈m/2⌉ against a loss of 16^i, which is why Z12.11 needed a different route. The contribution says this itself.
- **Read, not re-derived:** N8 §1's weights, `mass_add`, and the "nonnegative weights" step feeding the weighted
  comparison (as in N12.3, refereed).

## 3. §5: the 25 rows

Each row of N12 §3.1 against the new family. b ≥ 2^120000, b mod 4 ≠ 3, b mod 5 ≠ 1, p^(10a) > b for every
p^a ∥ b; hence ω ≤ 9, and every even member has 2^a > b^(1/10), so 4 ∣ b.

| Row(s) | Status on the family | My check |
|---|---|---|
| 1–13 | census by type (C) | hypotheses hold (512 ≤ b, mod 5, "Even ∨ mod 4 = 1", 2^s ≤ b, N6.0 general b); read only (point 2 above) |
| 14 | §3 | re-derived; single component, p = 2, 3 allowed |
| 15–16 | §4 | re-derived given TV (in range) and N8 §1 (read) |
| 17, 22 | N7.2 verbatim | powers of b, comparable (R15a) |
| 18 | N12.5 | re-derived: v_p(r) < 10ag ≤ v_p(jR¹⁰d), b-part of X = b-part of r, R⁷³⁰ ∣ Cr impossible (0 < \|Cr\| < R⁷³⁰); needs the strict tenth power at every component, 2 and 3 included |
| 19 | §2 | re-derived; no prime needed; R = b^g ≥ 4 |
| 20–21 | N12.4 | re-derived: D = product of p^a with p^(42ag) ∤ 3cj; (b/D)^(42g) ≤ 3R²² ≤ R²³, so D ≥ b^(19/42); D^x ≥ L^(16·19/42) > L⁵ > 12R²²L⁴ ≥ \|3cjm\| > 0 |
| 23 | forwarding | read (field changes as in N12 §2.3 plus the gcd fields) |
| 24 | N12.1 | p^(40a) ≥ b holds; clearing re-checked |
| 25 | off path | `family_primePow` absent; §4 avoids `low_pair_bound`, `low_grid_mixing` |

- **The two residue conditions.** b mod 4 ≠ 3 and b mod 5 ≠ 1 are the port's `full_sieve` conditions ("Even b ∨
  b % 4 = 1", "b % 5 ≠ 1"). By N6 §4.0 they are also necessary for admissibility (N2 Lemmas 2.2 and 2.3).
- **First example family of §1 is right.** Take fixed primes including 2 and 5, each power the first one ≥ 2^t.
  Then 4·5 ∣ b. b ≤ (∏p)·2^(9t) < 2^(10t) ≤ (p^a)^10 once 2^t > ∏p.
- **Second example family of §1 is right.** Take one prime ≡ 13 and the others ≡ 1 mod 20, all in [x, 2x], three
  to nine of them. Then b ≡ 13 mod 20, so b ≡ 1 mod 4 and b ≡ 3 mod 5, and b ≤ (2x)⁹ < x¹⁰ ≤ p¹⁰ for x > 512.
  Such primes exist by the prime number theorem in progressions.
- **Out of scope (stated by the contributor):** components below b^(1/10) (3(d2)), and 2ℓ.

**Kill rules of issue 197** (read only):
- Simultaneous nondivisibility, uniform a and d counts with the actual tolerance, and constants fitting
  `small_rate`: **met**.
- Small exact tests and Lean where possible: met by the contributor and independently here.
- "Stop at any unserved row": none found.
- Written substitution kept apart from a compiled existence proof: **kept** (§1, §5 "Boundary").
- Not met by anyone: a compile of the consumers.

## 4. What the record may state, and what it must not

**May state.** Z12.15 extended on paper (candidate, read as text, not compiled) to every b ≥ 2^120000 with
b mod 4 ≠ 3, b mod 5 ≠ 1 and p^(10a) > b for every whole component p^a ∥ b. That covers two to nine components and
even bases, with components at 2 and 3 allowed. This extension is conditional on:
- the census by text and G1, as Z12.15;
- the unchanged readings of Z12.15: TV, N8 §1, N6.0, N9.3, N12.1, N12.4 and N12.5 as re-checked here;
- the R17 consumer wiring as read in N7 and N7-REFEREE.

The new pieces:
- §2 is a local statement for every R ≥ 4, in Lean in the contributor's files: exclusion, counts 24R²⁰⁹ and 5R²⁴,
  cost 58/R in place of 1028/R; compile result per the separate agent.
- §3 and §4 are written proofs, re-derived by referee B. Their integer slack (`start`, `kernel`, `tv_slack`,
  `transfer_slack`) is in Lean.

**Must not state:**
- an existence theorem;
- any effective threshold;
- that R17 or the family is compiled end to end;
- that the Lean files prove §3 or §4, the digit counts, the Fourier step or TV;
- anything for components ≤ b^(1/10), for b = 2ℓ, or for 3(d2).

It answers 3(d1), and the prime-power variant of 3(d3), at the candidate level only.

## 5. Re-derived and read only

- **Re-derived:** all of §2; §3 entirely; §4 apart from N8 §1's framework; rows 18, 19, 20–21 and 24; the
  residue conditions; both example families; τ and the slack inequalities.
- **Read only:**
  - the pool decomposition and the consumer wiring of R17 (N7, N7-REFEREE §D);
  - rows 1–13 and 23 (census by type);
  - N8 §1;
  - the proof of TV (its statement checked; its proof read twice elsewhere, not by me);
  - N2 Lemma 2.7's definitions (read in N2 §2.6).
- **Lean:** all four files read in full. Rule 5 scan (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
  `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`):
  **no hits**. Not compiled by me.

## 6. What I tested (`B/check_b.py` → `B/check_b.out`, M4, about one minute in all)

- **T1.** The R = 385 witness, exactly: the old rule fails; the new rule rejects d.
- **T2. The exclusion,** exhaustive by capped valuations at R ∈ {4, 6, 8, 9, 10, 12, 14, 15, 16, 18, 20, 24, 30, 36}:
  all divisors of R¹⁵ allowed by K for m and d, and all gcd(R¹⁵, 3qj) with q, j ≤ R². No failure. This includes the
  split valuations (12, 18, 24, 36). Mutants:
  - threshold R⁶ fails at R = 6, 12, 15;
  - the old rule alone fails at 6, 10, 12;
  - q ≤ R³ fails at 6;
  - R = 3 is prime, so K reduces to gcd = 1 and nothing fails, as expected.
- **T3. The bad-value counts,** exact by Möbius sums (checked against brute force in 5 cases), at X = R²⁵ and
  X = R¹⁰⁰ for every R from 4 to 60:
  - D ≤ 0.201·5R²⁴;
  - bad multiplier values ≤ 0.251·4R⁹⁹;
  - cost (values × 6E) ≤ 14.01/R ≤ 58/R.
- **T4. The strip count,** exhaustive over N ∈ {50, 97, 128, 200}, all c ≤ E < N, with every admissible z and ties
  allowed:
  - 0 violations of ≤ (c + 1)(⌊2E/c⌋ + 1) ≤ 6E or of 0 ≤ z ≤ c;
  - maximum 0.5·6E;
  - the mutant c > E exceeds 6E in 8 cases.
- **T5. §3, 26 (base, component) cases** at 12, 18, 24, 36, 40, 45, 48, 54, 63, 72, 80, 96, 108, 144, 162, 192, 384
  with components 2^a, 3^a and 5^a:
  - irregular count, root counts, square ≠ cube, the three gcd bounds, and the exact f_k for k = 1, 2 (k = 1 above
    b = 110) with forbidden sets of sizes 0, 1, 3 and 5 against the recurrences and against 3b^k·S;
  - all hold. Q = 2 cases have no regular digit, and the bound is then trivial.
  - The mutant Q = p^a fails in 18 cases (square = cube, roots, recurrence).
  - The mutant j = ⌈a/2⌉ did not fail at a ≤ 7; it was not a must-fail.
- **T6. Kernel and survival.**
  - Primitive (u, v) mod p^c (p = 2, 3, 5, 7): at most 3 roots, none above 6. Non-primitive (u, v) exceed 6 in 281
    cases.
  - Survival Pr·L ≤ 7 for every mode b ∤ ξ and every qualifying p at b = 6, 10, 12 (m = 2) and b = 4, 6 (m = 3):
    0 violations, maximum 0.43·7.
- **T7. The Parseval chain.** E_unif Ψ equals Σ|f̂|²·Pr_a exactly at b = 6 and 4 (m = 2), for a random φ and for a
  parity-of-top-digit φ. Killed modes are zero.
- **T8.** The refresh identity is exact (fractions) at b = 6, 10, 12 with i = 2, 3. The split identity
  4^i·E[Gφ] = weight holds at b = 6, i = 2, for all n.

**What the tests cannot show.** Nothing at the proof's scale: TV, the R^210 grids and b ≥ 2^120000 are out of
reach. They test the local lemmas and their constants only. No test bears on the existence of nice numbers.

## 7. Rule breaches of my own

- `FIRST.md` was written after I had read NOTES §1–2, statement and proof together, rather than before the proof
  as the method asks.
- The first M4 run stopped at T5 on my own bug (an empty `max` where Q = 2 leaves no regular digit). I fixed it and
  ran again, one process at a time, after a busy count of 2 each time.
- Two short file edits on ivory used Python under `timeout 20`. Nothing under `/tmp`; no Lean, eventeo or plan file.
- Nothing of mine runs on ivory or on the M4: both runs ended with exit 0 and a marker, and I checked the recorded
  PID.
