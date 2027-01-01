# N8-REFEREE-2: second referee of Theorem N8 (the low transfer at b = 2ℓ)

Written 2027-01-01. Refereed text: `Z12/N8-LOW-TRANSFER.md` (243 lines, its §9 included). Independent of the author
and of the first referee: my plan `Z12/n8-ref2/FIRST.md` was written after §0, §1 and the statement only; the first
referee's report was read after every verdict below was written (last section). Labels: **[V]** proved by me in full
or verified by an exact computation (named); **[R]** read and agreed, not checked line by line; **[J]** judgement.

## Verdict

**Theorem N8 stands as stated, given Proposition TV [V on paper, TV cited].** For b = 2ℓ ≥ 2^8192 (ℓ an odd prime),
every guard g with 1152 ≤ g, 8g ≤ b, every target t with inventory ν, under `HighLaw g 1152 t` and the start estimate
at the depths 974 ≤ j ≤ 1152: |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|. I found no false step and no gap.
Corrections are of presentation only (C1–C4 below); none changes the statement. The bound is about 1.1·10^(−12)·|A_b|
[V], so the stated 10^(−10) has a factor ~100 of room, and the compiled consumer needs 2|A_b|/1000 (point 5).

## Table of verdicts

| Item | Verdict |
|---|---|
| Lemma N8.1 (parity forcing) | PROVED AS STATED [V; exact check on 144,952 roots, b ∈ {10, 12, 14, 16}, d ≤ 3] |
| Lemma N8.2 (a) root split | PROVED AS STATED [V] (needs r ≥ m, B ∣ P: r ≥ 5m) |
| N8.2 (b) signs | PROVED AS STATED [V] (injection count: each injection of the 2i letters is counted by 2^(size − 2i) subsets) |
| N8.2 (c) the L-projection | PROVED AS STATED [V]; see remark R1 (the annihilator carries no 2-adic condition) |
| N8.2 (d) TV + survival | PROVED AS STATED, given TV [V]; survival count sharp (ℓ ≥ 5), fails at ℓ = 3 [V, M2] |
| N8.2 (e) the φ̃ part exactly | PROVED AS STATED [V]; identity checked exactly at b = 10, 14 (T2) |
| Lemma N8.3 (the comparison) | PROVED AS STATED [V]; needs v₂(b) = 1 (distinctness), see R2; inequality checked exactly (T3) |
| Sizes (E₁, κ, capped range) | PROVED AS STATED [V, `sizes.py`]; C3 (a sharper capped count) |
| §4, bullet 1 (two exposures) | PROVED AS STATED [V against the Lean statements of `expose_high`, `expose_low`] |
| §4, bullet 2 (Φ(j) ≤ 1.061a, W ≤ 1.05a) | PROVED AS STATED [V]; C1 (only the upper half of the start is used) |
| §4, bullet 3 (ranges) | PROVED AS STATED [V]: b − 4g ≥ b/2; min_{i≥1153} (i − n(i)) = 974 at i = 1153 |
| §4, bullet 4 (bootstrap) | PROVED AS STATED [V]; C2 (write the recursion for M, not Φ) |
| §4, bullets 5–6 (sum) | PROVED AS STATED [V] |
| §4 Consequence | PROVED WITH A CORRECTION (C4: the constant the Lean consumer states is 2a/1000); N8 survives |
| §9 repairs 1–6 | each ACCEPTED [V] (details below); repair 3 can be sharpened (C3) |

## Corrections (none affects the statement)

- **C1 (hypothesis used).** N8 uses the start estimate only as ρ_j(ν) ≤ 101/100 for 974 ≤ j ≤ 1152, and `HighLaw` only
  as high ≤ (21/20)a, at μ = ν and at μ = ν − counts(lowWord j x) with size b − 2j, 974 ≤ j ≤ 1152. The two-sided
  forms are what the compiled lemmas give and what h₂, h₃ use at j = 1152; N8 itself needs the upper halves only.
- **C2 (bootstrap, wording).** The line "Φ(i) ≤ Φ(i−1) + W·(E₁ + E₁′) + κ_i·M(i−1)" is right (Φ(j(i)) ≤ M(i−1) since
  974 ≤ j(i) = i − n(i) ≤ i − 1); the induction is on M(i) = max(M(i−1), Φ(i)) ≤ (1 + κ_i)M(i−1) + W(E₁ + E₁′), base
  M(1152) ≤ 1.0605a, and Π(1 + κ_i) ≤ exp(1.02·10^(−12)). Not circular: step i uses Φ only at depths ≤ i − 1.
- **C3 (capped range).** With N = ⌊½ log₂ b⌋ one has b < 2^(2N+2), so at most b/8 < 2^(2N−1) capped steps; the total at
  N = 4096 is ≤ 2^(−10187.0 + 8191) = 2^(−1996.0) [V]. The report's 2^(−1994.0) counts 2^(2N+1) steps: true, weaker.
- **C4 (the consumer's constant).** See point 5: the compiled `independent_bound` states h₁ as ≤ 2a·(1/1000); 0.035a
  is only the slack of its closing inequality (0.1 − 0.055 − 0.01 = 0.035 [V]) and would need the h₁ line restated.
  N8's 10^(−10)a meets both, so this changes nothing in N8 but §0 and §1 should say "the Lean line asks 2a/1000;
  the closing arithmetic would tolerate 0.035a".

## Remarks (why the right steps are right)

- **R1 (where 2 goes).** L = (b^k·2^n ℤ/B)². Its annihilator is {p : B ∣ p·b^k 2^n} = {p : ℓ^n ∣ p₁, p₂}, since
  B/(b^k 2^n) = 2^(m−k−n)ℓ^(m−k) = ℓ^n. So the 2-adic structure lies entirely in φ̃, which step (e) evaluates exactly
  (D_n), and every mode of f has v_ℓ(Q_p) = m − min(v_ℓ p₁, v_ℓ p₂, m) ≥ m − n + 1 = k + 1. This is the design that
  avoids the 16^d loss of the sign-separated route; it is correct.
- **R2 (what separates 2ℓ from 2^s in this proof).** Not N8.1 (true at every even base). Two places: (i) N8.3's
  orthogonality needs v₂(u(b^a − b^(a′))) = v₂(b)·min(a, a′) < n for all a ≠ a′ < n, i.e. v₂(b) = 1; for v₂(b) ≥ 2
  E_unif|P_u|² exceeds 1/n! (exact values, M1: b = 12, 20 give 2/n! at n = 4; b = 16 gives 6/n! at n = 4); (ii) N8.2 (d)
  needs a prime ℓ ≥ 5 with ℓ^m ∣ B, i.e. a large odd component. At b = 2^s neither holds.
- **R3 (the constant 3).** In N8.3 each residue class mod H holds ≤ b/H + 1 labels, ≤ b/H + 3 tokens (D ≤ 4), against
  F − 2n + 1 ≥ b/2 + 1 remaining tokens (F = size μ − 2j ≥ b/2 + 2n); the ratio is ≤ 2/H + 6/b ≤ 3/H as H ≤ √b ≤ b/6.
  The sum of κ depends sharply on this constant [V, `sizes.py`]: 1.4·10^(−28) (2), 1.0·10^(−12) (3), 1.1·10^(−6) (3.5),
  0.19 (4), 1.1·10^8 (5). With 8g ≤ b the true constant is 2 + o(1), so 3 holds with room.
- **R4 (TV as used).** TV (both readings agree on the statement): b ≥ 3, m ≥ 1, 5m ≤ r ≤ 5m + 5, B = b^m, P = b^r,
  x uniform in [0, P), a = x mod B, C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B, τ(P) ≤ b^(m/16) ⇒ TV(L(a, C(x)), Unif((ℤ/B)³)) ≤
  16b^(−m/16), half-L¹ normalisation. N8 uses it at (i, m = ⌊i/6⌋, r = i − m) and at (i − 1, m′ = ⌊(i−1)/6⌋,
  r′ = i − 1 − m′): r = 5m + (i mod 6) ∈ [5m, 5m + 5] in both; τ(P) = (r + 1)² ≤ b² ≤ b^(m/16) for m ≥ 32 (here
  m ≥ 192, r < b); the test function Ψ(a, c) = |E_z f(c + (2a, 3a²)z)|² is a function on (ℤ/B)³ with values in
  [0, 16], so E_x Ψ ≤ E_unif Ψ + 16·TV = E_unif Ψ + 16·16b^(−m/16), as written. The moduli 2^n ℓ^k do not enter TV.
  Every use is inside the hypotheses [V].
- **R5 (survival count).** For ℓ^β ∣ a(2u + 3v′a), β ≥ k + 1, (u, v′) not both ≡ 0 mod ℓ: the bound 2ℓ^(−⌈β/2⌉) is
  attained (ratio 1.000 at β odd for ℓ = 5, 7, 11) and fails at ℓ = 3 (ratio 1.5 at β = 1, 3) [V, M2]. At b ≥ 2^8192,
  ℓ ≥ 2^8191, so ℓ ≠ 3 holds; the report's "(ℓ ≥ 5)" is the right condition.
- **R6 (constants in (d)).** |E G f|² ≤ 16(32ℓ^(−(k+1)/2) + 256b^(−m/16)), so |E G f| ≤ 4(√32 ℓ^(−(k+1)/4) +
  16b^(−m/32)); times 4^i (signs) and 1/p_i ≤ 4^i gives 16^i(24ℓ^(−(k+1)/4) + 64b^(−m/32)) ≤ E₁(i, k) [V].

## §9 repairs, one by one

1. N8.2 for every 1 ≤ n ≤ ⌊i/6⌋ with E₁(i, k); N8.3 at (i, n(i)) and (i − 1, n(i) − 1): ACCEPTED [V]. The proof of
   N8.2 uses n only through k = m − n ≥ 0 and 2^n ∣ b^n; m′ = ⌊(i−1)/6⌋ ≥ m − 1 gives 1 ≤ n − 1 ≤ m′ and
   k′ = m′ − n + 1 ≥ k ≥ ⌈i/100⌉ + 1; the TV ranges hold at both depths (R4).
2. Denominator F − 2n + 1, F ≥ b/2 + 2n, constant 2 + o(1): ACCEPTED [V] (R3).
3. Capped total 2^(−1994.0): ACCEPTED as a true bound; 2^(−1996.0) with the exact step count (C3) [V].
4. N8.1 at every even base; the separation is not parity: ACCEPTED [V: T1 includes b = 12, 16]. R2 says where this
   proof does separate 2ℓ from 2^s.
5. §5.1 restated (per-ν, per-step b^(−3) open, not needed): ACCEPTED (text).
6. Qualifiers and the start range 974 ≤ j ≤ 1152: ACCEPTED; C1 narrows what is used.

## Point 4: the hypotheses in exact form

For matching against a compiled statement (all objects as in the Lean text; a := (A b).card):
- **Base.** b = 2ℓ, ℓ prime, ℓ ≠ 2, 2^8192 ≤ b. (Used: ℓ ≥ 5 and v₂(b) = 1 (R2, R5); ℓ^(1/400) ≥ 2^20 and
  b^(1/192) ≥ 2^42 (E₁); N = ⌊½ log₂ b⌋ ≥ 4096 (cap, H = 2^n ≤ √b).)
- **Guard.** g : ℕ, 1152 ≤ g, 8·g ≤ b.
- **Target.** t : Joint.Target b (t = none ∨ Even b holds since b is even); ν := Joint.inventory b t, so D ν ≤ 4
  (`inventory_bound`) and size ν = b (`inventory_sum`).
- **High law.** HighLaw g 1152 t, i.e. ∀ μ ≤ ν, b ≤ size μ + 2·1152 → |high μ g − a| ≤ a/20. The same g as the
  guard, depth T = 1152, the same t. Used at μ = ν and at μ = ν − counts b (lowWord b j x), 974 ≤ j ≤ 1152 (C1).
- **Start.** ∀ j, 974 ≤ j → j ≤ 1152 → |normalized ν j − 1| ≤ 1/100 (only normalized ν j ≤ 101/100 is used, C1).
- **Conclusion.** |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·a (in fact ≤ 1.1·10^(−12)·a).

This is exactly the shape of the draft field `LowTransferBound` of the restated statements (not compiled), with
B₀ = 2^8192 and a stronger conclusion than its 2a/1000 [V, read].

**The start from the compiled tree.** The large-component start lemma `inventory_start_large` (present in the
family tree's latest patch) has hypotheses: q ∈ b.primeFactors, q ≠ 2, b ≤ (q^(v_q b))^10, 30 ≤ s, 2^s ≤ b,
8·(1000·(2T + 10)² + 1) ≤ 2^(s/30) (natural division); conclusion |normalized (Joint.inventory b t) T − 1| ≤ 1/100
for t = none ∨ Even b. At q = ℓ: ℓ ∈ primeFactors(2ℓ), ℓ ≠ 2, v_ℓ(b) = 1 and 2ℓ ≤ ℓ^10. Take s = ⌊log₂ b⌋ ≥ 8192,
so s/30 ≥ 273. The depth condition is increasing in T; at T = 1152 its left side is 8·(1000·2314² + 1) =
42,836,768,008 < 2^36, at T = 974 it is 30,670,112,008 < 2^35 [V, `sizes.out`]. So it holds at every T ≤ 1152 as
soon as s/30 ≥ 36 (s ≥ 1080), in particular at every 974 ≤ j ≤ 1152 for b ≥ 2^8192: **yes, the compiled lemma
supplies the start exactly as N8 uses it, two-sided, at every depth of the range.** (The specialised 1152-only
forms, `inventory_start_1152` and the constant-component form, do not; the general-T form must be cited.) The
cited paper lemma N6.3 gives the same through the prime-power form's condition 1000·(2T + 10)² ≤ 2^(s/3) [R].

## Point 5: what the consumer needs

In the compiled `independent_bound` the h₁ line reads |mixed ν g g − mixed ν g 1152| ≤ 2·a·(1/1000), obtained from
`high_first` with high ≤ 2a and 1/b² ≤ 1/1000; the closing `linarith` uses h₁ + (11/10)(a/20) + a/100 ≤ a/10, which
would tolerate h₁ ≤ 0.035a. **The constant the Lean statement asks is 2a/1000** ("the later reading" is right about
the statement; §0's 0.035a is right only about the arithmetic, and would need the h₁ line restated). The draft
field also asks 2a/1000. N8 gives 10^(−10)a, below both (C4) [V, read].

## Computations (own programs, `Z12/n8-ref2/`; none of the author's or the first referee's programs was run)

- `sizes.py` (ivory, < 1 s): κ_i = 4^n(3^n/n!)^(1/2) along n(i): first term (i, n, j) = (1153, 179, 974),
  log₂ κ = −43.36; Σ_(i≥1153) κ_i = 1.0113·10^(−12) (N = 4096, 5000, 8192); κ_i < 1 from i = 828; min j(i) = 974;
  k ≥ ⌈i/100⌉ + 1 asserted for every i; cap from i = 26154 at N = 4096; capped total ≤ 2^(−1996.0), decreasing in N;
  E₁ terms ≤ 2^(−23863) for 1153 ≤ i < 30000 at b = 2^8192; start arithmetic and the 0.035 budget (above).
- `small.py`, `small2.py` (the M4, exact rationals): T1 N8.1 on 144,952 roots (b = 10, 12, 14, 16; d ≤ 3): 0
  failures. T2 step (e) of N8.2 from the definition (average over the L-coset, t over all of [0, b^n)) against
  the D_n formula: equal in 8 cases (b = 10: (i, m, n) = (3,1,1), (4,1,1), (4,2,1), (4,2,2), three inventories;
  b = 14: (3,1,1)); one case is degenerate (ρ = 0). The f-part ρ_i − ρ̃ is of size 0.003–0.29 there (at tiny b no
  bound on it is claimed). T3 N8.3's pointwise inequality |D_n − D_(n−1)| ≤ 4^n(R^n/n!)^(1/2), R the actual
  class ratio H·maxclass/(F − 2n + 1), and |E e_H(uX + v′Y)| ≤ (R^n/n!)^(1/2) for u odd: 1009 cases (the μ_v of
  T2 for n = 1, 2 and random D ≤ 4 inventories at b = 10, 14, 22): largest ratios 0.48 and 0.71, never above 1.
- `mutants.py` (ivory, < 2 s): M1–M4 below.

## Mutants

- **Multiplicity above 2.** The proof uses D ≤ 4 in two places: weights in [0, 4] (E₁'s constants) and "≤ b/H + 3
  tokens per class" (R3). A bounded number of extra tokens keeps the constant 2 + o(1); what breaks N8.3 is mass
  concentrated in one class mod H: 10 tokens of multiplicity 3 in one class mod 4 give max|D₂ − D₁| = 12 against
  0.10 for a spread D = 4 inventory (M3). Theorem N8 as stated is not affected (targets have D ≤ 4).
- **Guard with 8g > b.** F = size μ_n − 2j ≥ b − 4g; N8.3's constant is then b/F + o(1) and 1/p_i ≤ (b/F)^(2i). The
  constant stays ≤ 3 for g ≤ b/6·(1 − o(1)) and E₁ survives any fixed F/b > 0; so the proof, not the theorem, fails
  once g > b/6 (constant 3.5 gives Σκ ≈ 10^(−6), 4 gives 0.19, R3). 8g ≤ b is a Lean hypothesis: no issue.
- **Depth below 974.** The bootstrap needs Φ at j(i) = i − n(i), which is 974 at i = 1153. With the start only at
  1152 (the Lean proof's use) the first steps would need n ≤ i − 1152, where κ ≥ 1 until n ≥ 128: the proof fails.
  974 is what this choice of n(i) needs, not sharp: n = 150 at i = 1153 (j = 1003) still has log₂ κ ≈ −17 [J].
- **ℓ = 2, b = 2^s, v₂(b) ≥ 2.** N8.3's orthogonality fails (M1: E_unif|P_u|²·n! = 2 at b = 12, 20, n = 4; = 6 at
  b = 16, n = 4), and N8.2 (d) has no odd prime to survive on: neither lemma holds in its proof at b = 2^s.
- **ℓ = 3.** The survival count fails (M2: ratio 1.5 at β = 1, 3); excluded by b ≥ 2^8192.
- **Unweighted form.** A per-μ bound |ρ_g(μ) − ρ_1152(μ)| ≤ ε would need an a-priori bound on ρ_j(μ_n) at
  974 ≤ j ≤ 1152 for each head-deleted μ_n; neither the start (about ν) nor `HighLaw` (about high, at depth ≤ 1152)
  gives one. The weighted sum Φ(j) = Σ w_n ρ_j(μ_n) is exactly what `expose_low` + `HighLaw` + start control. So the
  proof gives the weighted form only, as the report says; the per-μ statement is neither proved nor refuted here.

## Against the first referee (`Z12/N8-REFEREE.md`, read after all of the above)

- §0.1 (N8.2 needed for every n ≤ m): already repaired in the text I read, so not found independently; I checked
  the repaired form (repair 1). Agreed.
- §0.2 (denominator F − 2n + 1): already repaired; my own count (R3) gives the same ratio and the same 2 + o(1).
- §0.3 (capped total 2^(−1994.0), not ≤ 2^(−2000)): found independently in the sharper form 2^(−1996.0) (C3).
  Its remark on §5.1 ("below 2^(−2000)/b" holds from N = 6000): not checked by me.
- §0.4 (N8.1 at every even base): agreed and checked (T1 at b = 12, 16). I add where the proof does separate 2ℓ
  from 2^s (R2: v₂(b) = 1 in N8.3, the odd prime in N8.2 (d)), with exact mutants; the first referee does not say.
- §0.5 (§5.1 wording): agreed.
- §A (reading, closure of the users of `transfer`): I did not re-check the closure table; [R] only. Its reading of
  `independent_bound` ("any h₁ ≤ 0.035a suffices") is right as arithmetic; I add that the compiled line and the
  draft field both state 2a/1000 (point 5). Its start is the prime-power form with N6.3; I checked in addition the
  compiled large-component lemma at q = ℓ (point 4), which the record can now cite in place of the paper lemma.
- §B, §C, §D: every step it confirms I confirmed independently, with the same constants (E₁, κ sum 1.011·10^(−12),
  first κ < 1 at i = 828, min j = 974, survival 2ℓ^(−⌈β/2⌉), TV ranges). Its exact tests overlap mine in kind
  (identity (e), orthogonality at v₂(b) = 1, both-even part); mine add the pointwise κ-inequality with the actual
  class ratio, the survival count's sharpness and failure at ℓ = 3, and orthogonality failure at v₂(b) ≥ 2.
- Nothing in it I do not accept. One wording: its §C.5 "j ≥ 974 ≥ 968" has a stray "≥ 968"; harmless.

## What the record may state, and what it must not

- **May state:** Theorem N8 as in point 4 (hypotheses in exact form), proved on paper by the author and re-derived
  independently by two referees, given Proposition TV (proved, twice read). The start hypothesis at every depth
  974 ≤ j ≤ 1152 is supplied at b = 2ℓ ≥ 2^1080 by the compiled lemma `inventory_start_large` at q = ℓ (general-T
  form). The bound obtained is about 1.1·10^(−12)·|A_b|, far below the 2|A_b|/1000 the h₁ line of
  `independent_bound` states. With it, on paper, h₁ holds at b = 2ℓ without `transfer`/`block_step`.
- **Must not state:** that anything is compiled (the weighted replacement of `high_first` is not written in Lean);
  that `block_step` (per ν, per step, b^(−3)) holds at b = 2ℓ (open); that the per-μ (unweighted) transfer holds;
  that `HighLaw` holds at b = 2ℓ (a hypothesis here, the high side, not examined); that the threshold 2^8192 is
  needed (used, not shown necessary; §5.2's "from about 2^8000" not checked); anything about the existence of nice
  numbers.

## What I did not check

- Proposition TV's proof (cited; both statements read and matched, R4). Lemma N6.3's proof (read, [R]).
- The closure claim that `high_first` is the only consumer of `transfer` on the exterior path ([R], first referee).
- `HighLaw`/`high_law` at b = 2ℓ, `decouple_relative` and its family hypothesis, `exterior`'s other fields.
- §6 (Route F, [J] by the author); §5.2's threshold remark; the first referee's programs (not run).
- The draft field and `exteriorSite_h1` are not compiled: I matched statements only.

Hygiene: ivory runs under `timeout 20` at nice 19 (load ≤ 1.01 before each), nothing under /tmp; two runs on the
M4 at nice 19, one at a time, detached with marker files, outputs copied here. No Lean, no subagents, nothing sent.
