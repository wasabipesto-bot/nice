# PR 112 (`interval-law`): referee B

Written 2026-12-20, finished about 02:50 UTC (`date -u` read at 02:43 UTC). I read `PROOF.md`, `NOTES.md`, the
head of `check.js` (not run), and `DAN12/C10/PROOF.md` §§0–7. My working files are in `pr112/B/`. I wrote
`FIRST.md` there before reading the proof. All computation ran on the M4 in `~/claude/contrib-check-pr112-b/`,
one process at a time, under `nice -n 19`.

## Verdict

- **(3) Joint estimate: PROVED, WITH THE GAPS FILLED BELOW.** Every gap is one of exposition. I found no false
  step and no missing idea.
- **(1) Balanced intervals: PROVED, WITH THE GAPS FILLED BELOW.** It follows from (3) through (7)–(8) and the
  exact ratio of §5.2.
- **(2) Interval local limit: PROVED, WITH THE GAPS FILLED BELOW.** It follows from (3) and the standard local
  limit for the binomial, uniform in p, which §5.1 sketches correctly.

All three are asymptotic and give no threshold. Writing "b large" requires at least b^{1/1000} ≥ 3, so that the
edge partitions of (2) are admissible, and G ≤ b^{1/900}, which needs b^{1/9000} to exceed c·log b. So b must be
astronomically large. None of this changes the status of a conjecture.

## Statements that may be recorded

Let δ = 1/1000, b ≢ 1 (mod 5), and b ≥ b₀ for an ineffective b₀. Take n uniform on any class of I_b modulo
b − 1 (for b ≥ 64 every class is nonempty), or on any union of such classes, for example A_b when it is nonempty.

- **(1)** Partition the labels into intervals of sizes m_i ≥ b^{1−δ}. Then
  Pr(every C_i = m_i) = (1 + O((log b)² b^{−1+δ}))·b!/b^b·∏ m_i^{m_i}/m_i!.
  The same holds for parts that are unions of J_i intervals with J_i b/m_i ≤ b^δ.
- **(2)** Uniformly over intervals with min(p, 1 − p) ≥ 2b^{−δ} and over integers t:
  σ Pr(C = t) − φ((t − bp)/σ) → 0.
- **(3)** As stated in §1, with D = ⌈K log₂ b⌉ + 2K + V_* + 2R + 10, R = ⌈10(A + k + 1)⌉, K = 4 + 78R,
  V_* = 5 + 232R.

Exact empty cases (my computation, 2 ≤ b ≤ 400):

- I_b = ∅ exactly when b ≡ 1 (mod 5), and also when b = 3.
- A_b = ∅ exactly when b ≡ 1 (mod 5) or b ≡ 3 (mod 4), and also when b = 3 or b = 5.
- For every b ≥ 6 with b ≢ 1 (mod 5), all b − 1 classes meet I_b.

## What must hold in a general base, and how §2–§4 meet it

**Lengths (my derivation).** Put x = log_b n. Then ℓ(n²) + ℓ(n³) = ⌊2x⌋ + ⌊3x⌋ + 2. On [j, j + 1) the sum
⌊2x⌋ + ⌊3x⌋ takes the values 5j, 5j + 1, 5j + 2 and 5j + 3, never 5j + 4. So I_b = ∅ for every b ≡ 1 (mod 5).
This needs no size condition and no power of two. Otherwise I_b is one interval [β_t, β_{t+1}), where the ratio
β_{t+1}/β_t is b^{1/3} or b^{1/6}. §2 says the same. C10 Lemmas 1.1–1.2 never use b = 2^k: they need only
b ≥ 64 and β_{t+1} ≥ 8b. So the bounds M ≥ V/(4b), n₁ < 4bM, b^{w₂} ≤ 16b³M² and b^{w₃} ≤ 64b⁴M³ hold in
every base b ≥ 64.

**Sieve (my derivation).**

- For b even, the target is 0 and the class n ≡ 0 meets it.
- For b ≡ 3 (mod 4), the target (b − 1)/2 is odd, while n²(n + 1) is even and b − 1 is even. So A_b = ∅.
- For b ≡ 1 (mod 4), the contributor's witness n ≡ (b − 1)/2 − 1 works. Write c = (b − 1)/2, which is even, so
  n = c − 1 is odd. Then n²(n + 1) − c = c(n² − 1) ≡ 0 (mod 2c).

The witness is only a class. A_b ≠ ∅ also needs that class to meet I_b, which holds for b ≥ 64 by Lemma 1.2. In
my computation it holds from b = 6 on (output `B/empty_out.txt`). The exceptions are below 6:

- b = 3: I_b = ∅ although b ≢ 1 (mod 5).
- b = 4: I_b = {2}, one class.
- b = 5: I_b = {3, 4}, and it misses the sieve class 1.

"Exactly the empty cases for large b" is correct, and in fact correct from b = 6 on.

**Hidden powers of two in C10.** I read every use of b = 2^k in C10 §§0–7.

- **Lemma 6.2 is the only one that the argument needs.** It says that a dyadic r with q ≤ b^K has q | b^K. In
  a general base this fails: a denominator made only of primes of b need not divide b^K. My exact enumeration
  (`lemmas_out.txt` (A)) finds 1 to 258 such failures per base and K for b = 6, 10, 12, 30, 60 (K ≤ 3).
- **What §4 does instead is correct.** Every valuation of q is at most log₂ q ≤ K log₂ b, so
  q | b^{⌈K log₂ b⌉}. I asserted this for every q ≤ b^K supported on the primes of b, for 2 ≤ b ≤ 60 and K ≤ 3.
  The smallest i with q | b^i stays below ⌈K log₂ b⌉ in every case. For this reason the edge width D has to grow
  like log b, and the proof's D does.
- **The non-b-adic half also holds.** Take r = a/q where q has a prime that does not divide b. Then
  ‖bⁱr‖ ≥ 1/q for all i ≥ 0, with no i ≥ K condition, and every K + 1 consecutive positions include one with
  ‖bⁱr‖ ≥ 1/(2b). I checked this exactly for 13 pairs (b, K), including b = 3, 5, 6, 7, 9, 10, 12, 15 and 18,
  K ≤ 3, and 341,000 rationals in total (`lemmas_out.txt` (B)).
- **Lemma 3.2 (ρ = 0.96) is specific to the half alphabet.** (5) replaces it, as below.
- **The rest is base-free.** Lemma 2.1, Lemma 5.1 and Proposition 4.5 hold for every base. So does Lemma 6.1,
  which the proof re-derives as (4).

**Proposition 4.5 as cited.** The citation is exact: a real cubic, |Σ| ≥ M/T, T ≥ 1 and any M give
Q ≤ 2²⁴⁰T⁷⁸ and ‖Qγ_j‖ ≤ 2⁷¹¹T²³²M^{−j} for j = 2, 3. I recomputed the passage to (4):

- Q′ = Q(b − 1)³ ≤ 2²⁴⁰b³T⁷⁸.
- ‖Q′α₂‖ ≤ EM^{−2}((b − 1) + 3n₁/M) ≤ 13bEM^{−2} ≤ 208b⁴E·b^{−w₂}.
- ‖Q′α₃‖ ≤ EM^{−3} ≤ 64b⁴E·b^{−w₃}.
- 208 ≤ 2⁸, which gives V_T = 2⁷¹⁹b⁴T²³².

The proposition has no range condition on T, so the small-sum use at every scale T = b^R·2^l is covered.

## Reading of §§3–5 (the attack points)

**Relative error against an exponentially small product.** This is the classic failure, and it does not occur.
Each interior factor is normalised to b·1_U/|U| before the Fourier expansion. So the true and comparison
expectations are Pr(F, Y = y)/p₀ and Pr(Y = y), which are quantities of order one. Their h = 0 terms are equal
(both factors are 1 at t = 0). Every later bound is a bound on this normalised difference, and no absolute error
is ever turned into a relative one.

**The order of quantifiers in (7).** The interior bounds are uniform in the allowed sets:

- 2∏g on the small sums;
- 4πb^{1+V_*−D} on the large b-adic sums;
- 2exp(−c′b^{1−3δ}) on the large non-b-adic sums.

They depend only on h and on the class of admissible sets, so R_y := Σ_h |Z(h)|·L_y(h)·(bound) does not depend
on x. Summing over y reproduces the §4 bounds, because Σ_y L_y(h) = ∏_{edge positions} Σ_parts |φ_part|.
In (8), the mass of the interior part-strings compatible with y is exactly one shifted multinomial B_y. I checked
the identity B_y/P_* = b^d/(b)_d·∏(m_i)_{e_i}/m_i^{e_i} in exact rationals in 300 random cases
(`lemmas_out.txt` (D)). With d < min m_i this gives 1 + O(d²/min m_i) uniformly in y. So the b^{−3} from (8)
really is relative to P_*.

**The adversarial cases I tried.** None of them breaks the argument.

- **Every interior U is a single interval of exactly b^{1−δ} labels.** The frequency with all fractional digits
  1, α ≈ 1/(b − 1), is the digit-sum character. For it |Z| ≈ 1 on a class: this is the global constraint
  digit sum ≡ r² + r³ (mod b − 1). It is non-b-adic, with ‖bⁱα‖ ≈ 1/b ≥ 1/(3b) at every interior position. The
  normalised factor is about 1 − (π²/6)b^{−2δ}, so the product is about exp(−c b^{1−2δ}), and the comparison
  factor φ₁(1/(b − 1)) = 1/b. Its relative effect is therefore far below b^{−A}. The alternating digit sum
  modulo b + 1 behaves the same way.
- **Intervals at either end of the label range.** The envelope and (5) do not depend on where the interval
  sits.
- **A part of exactly b^{1−δ} labels.** Every inequality that uses the size is non-strict:
  - Jb/|U| ≤ b^δ, for g;
  - N ≥ b^{1−δ}, for (5);
  - d < min m_i, for §5.2.
- **Top-edge frequencies.** These are h < b^D, so α < b^{D−w} and the interior arguments lie in [0, 1/b), where
  g = 1. When |Z| ≥ b^{−R}, (4) forces r = 0 and h ≤ V_T ≤ b^{V_*}. So ‖bⁱα‖ ≤ b^{V_*−D−1} on the interior and
  the difference is tiny. When |Z| < b^{−R}, these h are counted by the free suffix in Lemma 5.1. The proof
  leaves this case implicit, but it is covered.
- **Edge records.** Only the sum over y is controlled, and the proof says so. No pointwise relative claim is
  made for a rare edge outcome.

**Exponents (my recomputation; referee A redoes them).**

- Small sums: 32b^kG^{28+776 log_b(2T)}/T ≤ 64b^{k+28/900}T^{−124/900}.
  - With T ≥ b^R and R = ⌈10(A + k + 1)⌉ the exponent is at most k + 0.031 − 1.378(A + k + 1) < −A.
  - The geometric sum over l contributes a factor (1 − 2^{−124/900})^{−1} ≈ 10.5.
- Large sums: 32b^{−2R}G^{28+776R} ≤ 32b^{−1.138R+0.031}.
- Q_T ≤ b^K and V_T ≤ b^{V_*} once b ≥ 2²⁴⁰ and b ≥ 2⁷¹⁹ respectively.
- p_T ≤ 2K + 1 ≤ D and s_T ≤ V_* + 1 ≤ D.
- 4πb^{1+V_*−D} ≤ b^{−2R}, because D ≥ V_* + 2R + 10.
- p_T + s_T ≤ 12 + 1202/log₂ b + 388 log_b T ≤ 14 + 388 log_b T once b ≥ 2⁶⁰¹.

## Gaps (filled), in order of weight

1. **§3, (5)** is only sketched. Here is a full argument.
   - Let N ≥ |U|/J ≥ b^{1−δ} be the longest interval of U, with ‖t‖ ≥ 1/(3b).
   - If N‖t‖ ≥ 1, the interval mean has modulus at most 1/(2N‖t‖) ≤ 1/2.
   - Otherwise b^{−δ}/3 ≤ N‖t‖ < 1, and 1 − |interval mean| ≥ (N‖t‖)². I measured the minimum of
     (1 − |mean|)/(N‖t‖)² at 1.002 for N ≥ 4 (`lemmas_out.txt` (E)). The same bound follows from
     1 − cos x ≥ 2x²/π² on [0, π] over the pairs with gap in [N/4, N/2].
   - So |φ_U(t)| ≤ 1 − (N/|U|)·min(1/2, b^{−2δ}/9) ≤ 1 − b^{−3δ}/9, using N/|U| ≥ 1/J ≥ b^{−δ}. So c = 1/9.
   - The full alphabet gives at most 0.83 at ‖t‖ ≥ 1/(3b).
2. **§2 "every nonempty residue class"** is the same as "every class" for b ≥ 64 (C10 Lemma 1.2, which holds in
   any base). Exactly, it is "every class" from b = 6 on. The text does not say this.
3. **§3, the envelope.** The two inequalities behind g are true:
   - |(1/|U|)Σ_{x∈U} e(−xt)| ≤ Jb/(2|U| min(a, b − 1 − a));
   - Σ_parts |(1/b)Σ_{x∈part} e(−xt)| ≤ (#intervals)/(2 min(a, b − 1 − a)).

   They rest on b‖t‖ ≥ min(a, b − 1 − a) for t in [a/b, (a + 1)/b). I tested both on 80,000 random unions,
   partitions and adversarial t, including t at both ends of a cell. The maximum ratio to the bound was 1.000000,
   attained only where the bound is the trivial 1 (`lemmas_out.txt` (C)). The exceptions cost a factor b
   because g ≥ 2b^{δ−1}.
4. **§5.1** cites the uniform-in-p binomial local limit by a sketch. The steps are correct:
   - |1 − p + pe^{iu/s}|² = 1 − 4p(1 − p) sin²(u/(2s)), giving the Gaussian majorant on |u| ≤ πs;
   - the cumulant expansion on |u| ≤ s^{1/8};
   - an edge shift |e₁ − dp| ≤ d = O(log b) = o(σ).

   This is the classical theorem. I did not re-derive its constants.

Slips: none of substance. `NOTES.md` says "for all sufficiently large b" where the exact statement holds from
b = 6.

## Numerics (trend only; the laws are asymptotic)

I enumerated I_b exhaustively for every b from 7 to 33 with b ≢ 1 (mod 5), except b = 31, which is ≡ 1, and 34,
which I stopped. That is 22 bases, up to 3.3·10⁹ roots at b = 33. Each class was taken separately, and also the
pooled law and the sieve union. The program is `B/enum.c`, the analysis is `B/analyze.py`, and the output is
`B/analyze_out.txt`.

Interval [0, ⌊b/2⌋), pooled law:

| b | sup_t \|σP − φ\| | mean − bp | P(C = m)/binomial main term | per-class range of that ratio |
|---|---|---|---|---|
| 13 | 0.067 | +0.44 | 1.19 | 0.26–2.04 |
| 18 | 0.055 | +0.50 | 0.935 | 0.83–1.08 |
| 20 | 0.074 | +0.70 | 0.925 | 0.88–0.97 |
| 25 | 0.052 | +0.55 | 0.935 | 0.921–0.945 |
| 28 | 0.057 | +0.62 | 0.983 | 0.980–0.987 |
| 30 | 0.039 | +0.42 | 0.952 | 0.951–0.953 |
| 32 | 0.088 | +1.05 | 0.941 | 0.940–0.942 |
| 33 | 0.039 | +0.49 | 0.992 | 0.991–0.992 |

- **The central interval** [⌈(b − ⌊b/2⌋)/2⌉, +⌊b/2⌋) is better: its sup falls to 0.017–0.042 for b from 30 to
  33, and its ratio lies between 0.97 and 1.01.
- **The leftover deviation is an O(1) edge shift of the mean.** The shift depends on b mod 5 (larger at
  t = 0, b = 27 and 32) and does not grow with b. Its effect on the ratio matches exp(−shift²/(2σ²)) to about
  0.01. This is the size of error (2) and (1) allow.
- **Variance.** var/σ² is within 0.95–1.08 from b = 18 on.
- **Uniformity in the class.** The spread across classes shrinks from a factor 8 at b = 13 to 0.1 % at b = 33.
- **The sieve union** is indistinguishable from the pooled law from b = 22 on.
- **Odd b, ⌈b/2⌉-label interval, at the count ⌊b/2⌋.** P·√(πb/2) is 0.66–0.86 for b from 17 to 33, rising.
  This is the same edge shift seen against a target that is one below the mean.
- **(1) for a two-part partition** is the ratio column above. It is the same for the quarter interval: 0.89–1.00
  for b from 22 to 33.
- **(1) for a three-part balanced partition:** 0.90, 0.97, 0.96, 0.93, 0.87 and 0.995 for b = 25, 28, 29, 30, 32
  and 33.

No exact lemma failed on exact data.

## Not checked

- The constants inside the binomial local-limit sketch of §5.1.
- Any explicit threshold b₀; none is claimed.
- Numerics at b ≥ 34; b = 34 was stopped, see below.
- `check.js`: read in part, not run.
- The rational-exponent bookkeeping in exact arithmetic. That is referee A's task. I redid it with decimals
  above, with margins of at least 0.3 in the exponent.

No Lean file is involved.

## Rule breaches

One run was not detached. The b = 34 enumeration was launched inside a foreground ssh call with a 560-second
limit. When the call timed out, the process kept running on the M4 for about 2.5 minutes, not detached with
nohup. I then stopped it by its PIDs (17977, 17978), which I took from `ps` for my user, and discarded its empty
output. Nothing ran on ivory beyond file writes, tar, and an ssh client. Nothing was written under `/tmp`. I did
not use eventeo.

At the end, `ps` on the M4 shows none of my processes, and nothing of mine is running on ivory. The working copy
on the M4 is in `~/claude/contrib-check-pr112-b/`; its outputs were copied to `pr112/B/`.
