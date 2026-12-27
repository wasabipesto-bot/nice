Verdicts (second reading, Referee A): 1 N12.2 as repaired CONFIRMED · 2 N12.3 CONFIRMED (Proposition TV used inside its proved range; "Z12.11 is not needed" right) · 3 N7.3/N7.4/`small_rate` with q CONFIRMED · 4 tests: no violation; N12.2's per-step count is attained exactly. No new error. Differences with Referee B: none of substance (§5).

# N12 cross reading A: the low side and the substitutions

Marks [P] derived here, [L] read (declaration or record named), [C] computed (file named), [J] judgement. Evidence
`Z12/n12-refA/cross/` (`n122x.py` → `n122x.out`). Report read as repaired (391 lines). Census and G1 not part of this.
No source text of the outside package is reproduced.

## State and next step

- 05:47 UTC (date -u): brief and rules read; repaired report §0, §2.2, §2.3 (R17) read.
- 05:48–05:49 UTC: read N2 §2.6 (Lemma 2.7 itself), N8 §3, `W3/TL-2Q-TV-READER.md` §1/§4, N7 §2.5, N7-REFEREE §D,
  port `LowInit` (`mean_start`, `inventory_start`) and `LowStart.low_failures` (in-memory rebuild). Derived §1–§3.
  Then (about 05:49) `Z12/N12-REFEREE-B.md` read, BEFORE my test and before writing §1–§3 down (order stated exactly).
- 05:50 UTC: `n122x.py`, 6 runs, one at a time, nice 19 / ionice -c3 / ulimit 1.5 GB / `timeout 20`, load ≤ 0.7.
- 05:51 UTC (date -u): report written; shortened to 130 lines afterwards. Nothing of mine runs; M4, eventeo unused.
- Next step: none from this reading; N12.1–N12.5 and the substitutions now have two readings each.

## Limits

- Paper only; nothing compiled. TV's proof not read (as recorded, read twice by others). N8.2's identities (b), (e)
  taken as refereed in Z12.11; I re-derived only the one-pair, no-class case of (e).
- Tests reach b ≤ 221, k ≤ 3, for N12.2 only (§4).

## 1. Lemma N12.2 (scale Λ = ⌊p/4⌋), from N2's recursion itself [P]

N2 Lemma 2.7 is written for b = p^a; its skeleton is general: f_(k+1) ≤ b·f_k + (regular good x < b^k)×(bad z per x);
new digits d_k(n²) ≡ c₂ + 2x₀z, d_k(n³) ≡ c₃ + 3x₀²z (mod b); a linear congruence in z has 0 or gcd(μ, b)
solutions (F1). At b = pq, p < q primes ≥ 5:
- Regular: x₀ mod p, mod q ∉ {0, 1, 2·3⁻¹} (needs 3 ∤ b). Irregular ≤ 3(p+q) (exactly 3p + 3q − 9).
- First digit: x₀, x₀ − 1 units ⇒ x₀² ≢ x₀³; unit square/cube fibres ≤ 2·2, 3·3 (CRT, cyclic unit groups):
  f₁ ≤ 3(p+q) + 13m.
- Step: 2x₀ unit (b odd), 3x₀² unit (3 ∤ b), x₀(2 − 3x₀) unit (regular): ≤ 2|D| + 1 ≤ 4k + 1 + 2m bad z. This is
  the only use of "b odd, prime to 3" besides the definition of regular. (At p^a N2 needed the scale p^j because the
  gcds were p^(j−1); at pq every gcd is 1.)
- Induction: f_(k+1)/b^k = f_k/b^(k−1) + (4k + 1 + 2m), so b·f_k ≤ b^k[3(p+q) + 2k² − k − 1 + (2k + 11)m] ≤
  b^k[3(p+q) + 3S], S = startCost = 2k² + k + (2k+3)m (2k + 11 ≤ 6k + 9; with 2S it fails at k = 1, 2, as repaired).
- Scale: Λ(3(p+q) + 3S) ≤ (p/4)·6q + (3p/4)S ≤ 1.5b + 0.75bS ≤ 2bS (S ≥ 3), and failures ≤ f_k: Λ·failures ≤
  2·b^k·S, the port's `low_failures` form ("2^(s/3)·failures ≤ 2·(b^k·startCost)") with Λ for 2^(s/3) [L].
- Consumers [L, `LowInit`]: `mean_start` reads it once (6·startCost/Λ); `inventory_start` assumes 1000(2T+10)² ≤
  scale and derives 2000·startCost(T, ≤4) ≤ scale inside. With Λ: 1000·2314² ≈ 5.4·10⁹ ≤ b^(1/10)/4 for b ≥ 2^360.
  The report's "2000·startCost(T) ≤ Λ" is the inner form, B's "1000(2T+10)² ≤ Λ" the stated one: consistent.
- **CONFIRMED** (as repaired).

## 2. Lemma N12.3 (low transfer per step) [P, given TV]

Setting N8 §3: n = x + Pz, P = b^r, B = b^m, m = ⌊i/6⌋, r ∈ [5m, 5m+5], W = C(x) + (2a, 3a²)z, a = x mod B.
- (c′) L = (b^(m−1)ℤ/B)²; φ̃ = uniform average over the top digit pair. Modes of f: b ∤ (p₁, p₂); some r ∣ b has
  min v_r(p_i) < e_r, so v_r(Q_p) ≥ (m−1)e_r + 1.
- (d′) Constancy ⇔ Q_p ∣ a(2u + 3v′a), (u, v′) primitive. r-part, g = ⌈β/2⌉: r^g ∣ a (prob r^(−g)) or
  r^g ∣ 2u + 3v′a (≤ 1 class if r ∤ v′, needs r ≠ 3; none if r ∣ v′, needs r ≠ 2). Pr ≤ 2c^(−(m−1)/2);
  E_unif Ψ ≤ 32c^(−(m−1)/2).
- TV [L, TV reader §1, §4]: x uniform in [0, b^r), r ≥ 5m, a = x mod b^m, τ(P) ≤ b^(m/16), ln b ≥ 76.73 (two prime
  factors); no prime-power or parity hypothesis, every line base-free. At pq τ(b^r) = (r+1)² as at 2q; m ≥ 192.
  Inside its proved range.
- Cauchy–Schwarz |E G f| ≤ 4(E_xΨ)^(1/2) ≤ 4(√32c^(−(m−1)/4) + 16b^(−m/32)); ×4^i (signs) ×4^i (1/p_i, room ≥ b/2):
  E(i) with 4√32 ≤ 32. The square root sits where the repaired §2.2 says.
- (e′) The top-pair average of the falling counts is s(s−1)/b², s = size μ − 2(i−1), the same for every prefix; the
  first i − 1 pairs depend on n mod b^(i−1), uniform; `mass_add` gives the φ̃ part = ρ_(i−1)(μ) exactly. No κ term.
- Sizes: c ≥ 2^200 (p > 2^12000), m − 1 ≥ i/6 − 2: 2^(105−4.33i); 2^(−4891) at i = 1153; sum < 2^(−4880).
- Use [L, `LowExterior`]: `expose_high` (w_n ≥ 0, Σw = high ≤ 2a by `HighLaw`); μ_n = ν − heads_n, D ≤ 4, size
  b − 2g, room b − 2g − 2i ≥ b/2 from 8g ≤ b. h₁ ≤ 2a·2^(−4880) ≪ 0.035a. No start estimate below 1152, no
  κ-comparison: **"Z12.11 is not needed" is right**; Z12.11 was forced at 2ℓ only because c = 2 there.
- **CONFIRMED.**

## 3. N7.3, N7.4, `small_rate` with q (q > √b) for ℓ = b/2 [P]

Every place in N7 §2.5 and N7-REFEREE §D where ℓ = b/2, ℓ > b/3 or the cofactor 2 entered:
- N7.3: v_q(3q′j) ≤ log_q(3R⁴) = 4g·log_q b + log_q 3 ≤ 8g + 1 (was log_ℓ b ≤ 2; now log_q b < 2 by q > √b);
  total ≤ 10g − 1 < 15g ≤ v_q(G) (v_q(b) = 1). Needs only q ≳ b^0.31. q^g ∤ m ⇒ R ∤ m: `Retained`'s fields follow.
- N7.4: gcd(6q^g k, N) ≤ 6q^g·gcd(k, N), Σ gcd(k, N) ≤ K·τ(N): base-free; K = R¹⁰⁰/q^g; τ(R²¹⁰) = (210g+1)² (two
  primes, as at 2ℓ). Excluded d ≤ R²⁰ + R²⁵/q^g. C ≤ 7 uses only q^g ≤ R and R ≥ 1000.
- `small_rate`: 7/q^g ≤ 7R^(−1/2) ≤ 7y² (1/R ≤ y⁴). At 2ℓ: 2^g/R ≤ R^(−1/2). The one place where the cofactor's
  size matters; p alone gives only R^(−1/10), so q is needed.
- `discarded`/`badD` redefined with q^g deliver N7.3's exclusions. No other use of ℓ found in what N7 and its
  referee read. **CONFIRMED**; unread consumers as B lists (`SceneAG`, `moment`, `combine`, `Retained.factor`).

## 4. Tests [C, `n122x.out`]

- N12.2 exhaustively at b = 35, 55, 77, 85, 143, 221; k ≤ 2 (k ≤ 3 at 35); m ∈ {0, 1, 3, 6}; F = the most frequent
  first digits, or a spread set (B used a greedy F). Checked: irregular count; per-step bad z; the induction bracket
  and its 3S bound; Λ·f_k ≤ 2b^kS (Λ = p/4 as a real where ⌊p/4⌋ ≤ 1). All hold.
- **The per-step bound 2|D| + 1 is attained exactly** (b = 35: 5, 7, 11, 17 at k = 2; 9, 11 at k = 3): sharp.
- Cannot show: the unrepaired k = 1, 2 slip (masked by irregular slack, as B found); anything at the consumer's
  size (Λ ≥ 5.4·10⁹). N12.3 and N7.3/N7.4 not tested: (d′) is per prime (B's `surv.out`); TV, m ≥ 192, R = b^g
  are out of reach; N7.3/N7.4 are valuation arithmetic at exponents R²¹⁰.

## 5. Comparison with Referee B

- N12.2: same derivation line by line (B found the 2S → 3S slip, now repaired); mine adds the sharpness of the
  step bound; the consumer constant differs only in form (§1).
- N12.3: same (B: "N8.2 (e) with n = 1 and no class"); same TV range check; sizes 2^(−4880) both.
- N7.3/N7.4: same conclusion; my threshold for N7.3 (q ≳ b^0.31) is sharper than B's b^(1/2.75); both suffice and
  `small_rate` needs q > √b anyway.
- Neither of us re-derived N8.2's identities beyond the one-pair case, nor TV's proof.

## What I read, what I did not

Read: as in State. Not read: TV's proof; N7.3/N7.4's further consumers; `n12-refB/`.

## Slips

One. The edit of this report's State lines was made with an inline `python3` run on ivory WITHOUT the
`timeout 20` wrapper (instantaneous; the brief requires the wrapper also for edits made with Python). Otherwise none:
six test runs under the wrapper, one at a time; nothing under /tmp; no Lean; no other file edited.
