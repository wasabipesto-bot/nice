# Pull request 198 (`contrib/lumen/joint-retention/`), referee A

Written 2026-12-27 11:54 UTC (date -u). Files `contrib-checks/pr198/A/` (`FIRST.md`, `checkA.py` → `checkA.out`, run on the M4 in a
folder of my own). Lean not compiled by me. The contributed `check.py` and `reproduce.sh` were read, not run. I did
not read `contrib-checks/pr198/B/` or `CHECK-B.md`. I rely on my own earlier readings of N6, N7 (author), N12
(Referee B and cross-reader B) where said, and re-checked anything this text uses differently.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW**, for the local statements: the R17 exclusion, both discard counts, the pool
cost 58/R and `small_rate` (Lean, read line by line and re-derived), the low start of §3 and the per-step transfer
b^(−4) of §4 (written; every step re-derived, every inequality recomputed in exact arithmetic). **No error, no
unserved row and no false constant found.** The three gaps are of wiring and level, not of mathematics (§1).
The family-level application (§5) is **conditional**, exactly as the notes say: on the census of the remaining steps
(by text, with gap G1) and on the restated consumers, none compiled end to end.

**Recordable statement.** For every integer R ≥ 4, retaining t only if R ∤ t and gcd(R^15, t) < R^5 (for the
multiplier m_a and the shift d) gives G ∤ 3qjm d whenever R^15 ∣ G and 1 ≤ q, j ≤ R²; for every selection with
1 ≤ m_a ≤ R^100 and |6m_a(Wa)/(W·R^210) − z_a| ≤ R^(−100), at most 24·R^209 indices a < R^210 and at most 5·R^24
shifts d < R^25 are discarded, the normalised pool term is ≤ 58/R, and the rate inequality of `small_rate` holds
(Lean, local, read by two referees, compiled separately). In writing (checked twice): the low start with scale
⌊p^⌈a/3⌉/4⌋ from any one whole component p^a with (p^a)^10 > b, components at 2 and 3 allowed; and, given Proposition
TV, |ρ_i − ρ_(i−1)| ≤ b^(−4) for i ≥ 1152 and room s₀ − 2i ≥ b/2 when b ≥ 2^120000 and every whole component exceeds
b^(1/10). **Level of the application:** an extension of the Z12.15 candidate on paper to b ≥ 2^120000, b mod 4 ≠ 3,
b mod 5 ≠ 1, (p^a)^10 > b for every component (two to nine components, even b and prime-power components included),
conditional on the census and on G1; not a theorem; nothing compiled end to end.
**Must not be stated:** an existence theorem; that the consumers are restated or compiled in Lean; anything for
components below b^(1/10) (OPEN 3(d2)) or for 2ℓ.

## 1. Gaps (in order of seriousness), each with the missing line

1. **The consumers are not restated (wiring) [L, J].** The Lean files prove the arithmetic interface; the fields of
   `Retained` (add the gcd conditions), the sets `discarded` and the bad shifts of `Selection.pool`, `Plenty`,
   `pooled` and `small_rate` in the package are changed only in words. I read the consumers earlier (N7 §2.5;
   N12 referee B §3): `Retained.mode` uses `no_small` only to refute G ∣ q·3jmd with 0 < q, j ≤ R² and R^15 ∣ G
   (G = Q/(P²R²³) from P²R³⁸ ∣ Q); `Selection.pool` uses only the two counts and the trivial bound on the bad cells;
   `small_rate` only the rate. So the Lean statements are the needed ones; their insertion is a compile question.
2. **Natural vs integer m, d [L].** The package's `Retained R P Q (m d : ℤ)` and `no_small`'s conclusion
   "¬ (G:ℤ) ∣ q * (3*j*m*d)" are over ℤ; `Lumen.Retention.no_small` is over ℕ. On the closure path m = u a and d
   are naturals cast to ℤ (`cell_actual`, `Pick.cell`: "¬ R ∣ m", "¬ R ∣ d" with m d : ℕ), so the statements agree
   there. For a signed m the condition must read gcd(R^15, |m|) < R^5 (the notes say so in words). Missing line:
   the restated `Retained` field "Nat.gcd (R^15) m.natAbs < R^5".
3. **§5 is a mapping, not an audit [J].** The rows set beside Z12.15 are right as far as I can check (§4 below), but
   rows 1–13 rest on the census by text (N10 and its referee; N12 referee A §2) and G1; the notes say this.

**Slips:** none affecting a statement. (The notes' "`Lumen.Retention.start`" lives in `Low.lean`, namespace
`Lumen.Retention`: correct name.)

## 2. (a), (b) R17 as the proof has it, against the Lean statements [P, L, C]

- **What the consumer needs [L, re-read].** `Retained.no_small`: for R^15 ∣ G, 0 < j ≤ R², 0 < q ≤ R²,
  ¬ G ∣ q·3jmd. Selection: `Selection R W P m` with pos 1 ≤ m a, cap m a ≤ R^100, approx "∃ z : ℤ,
  |6·m_a·(W·a)/P − z| ≤ 1/R^100", pool with P = W·R^210, a < R^210, d < R^25, d ≥ R^20 retained; pool total
  ≤ R^25·P·ε + R^25·2W·#discarded + 2P·#badD (N7 referee §D); `small_rate` needs 1/R ≤ y⁴.
- **`no_small` (Retention.lean)**: hypotheses 4 ≤ R, R^15 ∣ G, 0 < q ≤ R², 0 < j ≤ R², keep m, keep d; conclusion
  ¬ G ∣ q·3·j·m·d (ℕ). Proof re-derived: G ∣ X ⇒ R^15 = gcd(R^15, X) ∣ q·3·j·gcd(R^15,m)·gcd(R^15,d) (gcd of a product
  divides the product of gcds, applied twice), which is positive and ≤ 3R⁴·R^5·R^5 = 3R^14 < R^15. Same statement as
  the consumer's, same quantifiers. [P]
- **Counts.** `tau`: τ(R^15) ≤ R⁴ by induction on a prime factor, using τ(xy) ≤ τ(x)τ(y) and τ(p^15) = 16 ≤ p⁴
  (no coprimality needed). `cover`/`mem_cover`: a bad t ≤ R^(k+5) is R·u with u ≤ R^(k+4) or h·u with h ∣ R^15,
  h ≥ R^5, u ≤ R^k; `cover_card` ≤ (R^(k+4)+1) + R⁴(R^k+1) ≤ 4R^(k+4). `shift_count` (k = 20, plus d < R^20) ≤ 5R^24.
  `strip_card`: for 0 < c ≤ E < N and |ca − zN| ≤ E (both sides), z ∈ [0, c] and the pair (z, ⌊(ca + E − zN)/c⌋)
  determines a, so the count is ≤ (c+1)(⌊2E/c⌋+1) ≤ 6E. `discard_count`: c = 6t ≤ 6R^100 ≤ R^110 = E < R^210 = N,
  4R^99 bad values (k = 95) times 6R^110 = 24R^209. Every inequality re-derived. [P]
- **Real-to-integer conversion (`clear_selection`, Pool.lean)**: from |6m(Wa)/(W·R^210) − z| ≤ R^(−100) it clears
  W and multiplies by R^210 (R^210·R^(−100) = R^110), then proves z ≥ 0 (z ≤ −1 would give zR^210 ≤ −R^210 <
  6ma − R^110) and passes to z.toNat. The expression (W·a cast as a product of casts) equals the package's
  "(W*a:ℕ)" cast. Right. [P]
- **`pooled`**: 2W·B/(W·R^210) + 2D/R^25 ≤ 48/R + 10/R = 58/R from B ≤ 24R^209, D ≤ 5R^24: the package's pool
  term divided by R^25·P (re-derived). `small_rate`: 4(32/R + 128(3y² + 58/R)) ≤ (1000y)² from 1/R ≤ y⁴ ≤ y²
  (y² ≤ 1): the left side ≤ 31,360·y² [C, `checkA.out`]. [P]
- **"The old exclusions alone fail at R = 385" [C, `checkA.out`]:** m = 5^15, d = 77^15(R^10 + 1), q = j = 1,
  G = R^15: R ∤ m, R ∤ d, m ≤ R^100, R^20 ≤ d < R^25, G ∣ 3md: all true in exact integers. At a = 0, z = 0 the
  selection inequality holds for any m. The new rule keeps m (gcd = 5^15 < R^5) and discards d (gcd = 77^15 ≥ R^5).
  TRUE as an abstract-interface statement (it says nothing about a particular selector), as the notes say.
- Own small tests [C]: at R = 4 and 6 every kept t < R⁶ has gcd(R^15, t) < R^5 and 3R⁴·gcd² < R^15; the bad-value
  count ≤ 4R^(k+4) for R = 4, 5, 6, k ≤ 2 (e.g. R = 6, k = 2: 46,687 ≤ 186,624); the strip bound ≤ 6E for every
  1 ≤ c ≤ E < N, N ∈ {50, 97, 128}: 0 violations.

## 3. (c) §3 and §4, components at 2 and 3 [P, C]

**§3, the low start (re-derived step by step).** Component p^a ∥ b, j = ⌈a/3⌉ (`third`: 3(j−1) < a, 2(j−1) ≤ a − j),
Q = p^j > b^(1/30). Irregular first digits ≤ 3b/Q (3x₀ ≡ 2 mod Q: one class, none at p = 3; at p = 2 the class
exists since 3 is a unit). Regular x₀: v_p(x₀²(x₀−1)) ≤ 2(j−1) < a, so x₀² ≢ x₀³ mod b. Fibres counted mod p^a and
lifted by b/p^a: e = v_p(x₀) ≤ j − 1, he < a fixes e; unit roots ≤ 4 (squares; at 2: at most four classes, the
factor argument (v−1)(v+1)) and ≤ 3 (cubes; bijective at 2); lifting p^((h−1)e); so ≤ 4b/Q and ≤ 3b/Q because
3j − 2 ≤ a. Next digit: gcds with p^a of 2x₀, 3x₀², x₀(2 − 3x₀) at most 2p^(j−1), 3p^(2j−2), p^(2j−2) (both
valuations may be positive at p = 2 in the third; the factor 3 only at p = 3), each times b/p^a ≤ the claimed
2b/Q, 3b/Q, b/Q (2j − 1 ≤ a, 3j − 2 ≤ a). So Q f₁ ≤ b(3 + 7t) and Q f_(k+1) ≤ bQ f_k + b^(k+1)(5(2k + t) + 1);
the induction gives Q f_k ≤ b^k[5k² − 4k + 2 + (5k + 2)t] ≤ 3b^k S(k, t) (`start` in Low.lean has exactly this
recursion and conclusion). Λ = ⌊Q/4⌋ gives Λ f_k ≤ b^k S, stronger than the consumers' factor 2; 1000(2·1152 + 10)²
≈ 5.4·10⁹ ≤ Λ since Q > 2^4000. N12.2's use of "b odd and prime to 3" is gone: the single-component count does not
need it. [C, `checkA.out`] unit square/cube roots mod 2^u (u ≤ 6), 3^u (u ≤ 4), 5³, 7²: maxima 4 and 3; the three
gcd bounds and x₀² ≢ x₀³ for every regular x₀ mod p^a, p ∈ {2, 3, 5}, a ≤ 9: hold; 2j − 1 ≤ a, 3j − 2 ≤ a for a ≤ 9;
the induction constant for k, t < 300: holds.
**§4, the transfer.** The projection is N12.3's (refereed twice, I derived it in N12 referee B §2) with the trivial
class: φ̃ refreshes the top pair; its part equals ρ_(i−1) exactly; Cauchy–Schwarz and TV as in N8.2 (d). New here:
- **TV inside its range.** TV (TL.2 record: b ≥ 3, 5m ≤ r ≤ 5m + 5, τ(P) ≤ b^(m/16), no prime-power hypothesis).
  τ(b^r) = Π(r e_p + 1) ≤ (1 + rs)^9 (at most nine components, e_p ≤ s = ⌊log₂ b⌋), 1 + rs ≤ 7sm (r ≤ 6m),
  (7sm)^9 ≤ 2^(9(3+s+m)) ≤ 2^(sm/16) ≤ b^(m/16) iff 144(3 + s + m) ≤ sm, true for s ≥ 120000, m ≥ 192 (`tv_slack`;
  it needs only m ≥ 144.2 at that s) [P, C].
- **Surviving modes and the kernel divisor 6.** A mode outside (bℤ/B)² has some component with min v_p < e, so
  β = v_p(D) ≥ (m − 1)e + 1; with L = p^⌈β/2⌉, L ∣ a or L ∣ 2u + 3va; in the second case h = gcd(L, 3v) ∣ 2u and,
  as gcd(L, u, v) = 1 (L ∣ D), h ∣ gcd(6L, 6u, 6v) = 6 (`kernel`); at most six roots mod L; probability ≤ 7/L ≤
  7b^(−(m−1)/20) since L ≥ (p^e)^((m−1)/2), p^e > b^(1/10). [P] [C] the maximum number of roots over primitive (u, v)
  for L ∈ {8, 9, 16, 27, 32, 64, 72, 81, 216} is exactly 6: the bound is sharp, so "4" would have been wrong.
- **The total.** |ρ_i − ρ_(i−1)| ≤ 16^i·4√(112b^(−(m−1)/20) + 256b^(−m/16)) ≤ 16^i·64(b^(−(m−1)/40) + b^(−m/32));
  16^i·128 ≤ 2^(24m+27) ≤ b^(m/1000) (b ≥ 2^120000); (m − 1)/40 ≥ 4 + m/1000 iff m ≥ 167.7 and m/32 ≥ 4 + m/1000
  iff m ≥ 132.2, both below 192 (`transfer_slack`) [P, C]. So ≤ b^(−4) per step, and over at most b steps the
  port's `transfer` budget b^(−2) holds; the port's hypotheses (size ν ≤ b, b + 4d ≤ 2·size ν, 1152 ≤ T) give the
  room. Only `inventory_start` at T = 1152 is then needed (§3). [P]
- Uses the WHOLE component: for a component below b^(1/10) the saving 7/L is lost, as the notes say.

## 4. (d) §5, the 25 rows, for two to nine components, prime powers and even b [P, L, J]

- Row 24 (clearing, N12.1): needs (p^e)^40 ≥ b per component; given. Rows 20–21 (N12.4 multi-component): the
  components with p^(42ag) ∣ 3cj multiply to ≤ (3R²²)^(1/(42g)) ≤ b^(23/42), so D ≥ b^(19/42), D^x ≥ L^7.24 > L⁵ >
  12R²²L⁴ ≥ |3cjm| (L ≥ R^430) [P]; ScaleAC's c ≤ R^17, J ≤ R^5 needed, as before. Row 18 (N12.5): v_p(r) < 10ag
  per component, then R^730 ∣ C·r with |Cr| < R^701 [P]. Row 19: §2 (no prime); R15a from total order of b-powers.
  Rows 17, 22: N7.2 (b-powers only). Row 14: §3. Rows 15–16: §4 (R12 and the intermediate uniform lemmas not used).
  Row 25: off the path. Rows 1–13: the census (both parities were covered: F₂ even, F₃ odd) [L].
- **Where the number of components mattered in Z12.15** (N12 §1: R17's q > √b and `small_rate`): both replaced by
  §2. I find no other row depending on two components or on b odd. For even b the 2-component must itself exceed
  b^(1/10), which excludes 2ℓ and the N9.1 witness (2^(a+1) > height after clearing). [J for "no other row": rests
  on the census.]
- **b mod 4 ≠ 3, b mod 5 ≠ 1**: the port's `family_mod_four` (Even b ∨ b % 4 = 1, consumed by `full_sieve`,
  `digit_class_of`; N6.0: the digit-sum class exists iff b mod 4 ≠ 3) and `family_mod_five` (`full_sieve`; N2
  Lemma 2.2: b ≡ 1 mod 5 empties I_b). At most nine components: Π(p^a) > b^(k/10) forces k ≤ 9.
- **The example families of §1**: (i) fixed primes including 2 and 5, each power the first ≥ 2^t: b ≡ 0 mod 4 and
  mod 5; p^e < p·2^t, so (p^e)^10 ≥ 2^(10t) > (Π p)·2^(9t) > b for large t with at most nine primes. Right.
  (ii) one prime ≡ 13 mod 20 and the rest ≡ 1 mod 20 in [x, 2x]: b ≡ 13 mod 20 (≡ 1 mod 4, 3 mod 5), b < (2x)^9 <
  x^10 ≤ p^10 for x > 512. Right (given the prime number theorem in progressions).

## 5. (e) Lean files (read in full, not compiled by me)

- Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
  `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: **no hit** in the four files.
- Retention.lean: `keep`, `no_small`, `tau`, `cover`, `cover_card`, `mem_cover`, `shift_count` (as in §2).
  Selection.lean: `strip_card`, `discard_count`. Pool.lean: `clear_selection`, `pooled`, `small_rate` (imports
  "Mathlib.Basic.Real.Basic", the module name of the reals in our Mathlib per the TL.6 compile record; the compile
  will tell). Low.lean: `third`, `startCost`, `start`, `kernel`, `tv_slack`, `transfer_slack`: arithmetic only;
  the digit counts, the Fourier projection and TV are not in Lean.
- What the Lean does not prove: the consumers' restatement, the low start's counting, the transfer, the family.
- The script (read): controls only; no step of the proof rests on it.

## 6. What I did not check; rule notes

- Not checked: the census of rows 1–13 and G1 (compile questions); TV's proof (recorded, read twice); the bodies of
  `Selection.pool`, `moment`, `combine` beyond the earlier readings; the kill rules of issue 197 beyond reading it
  (they ask for exactly what §2 supplies).
- Rules: one computing process on the M4 (busy count 0 before the start), foreground, about 30 seconds, in my own
  folder; nothing on ivory beyond reading and writing; nothing under /tmp; no subagents. Nothing of mine runs.
