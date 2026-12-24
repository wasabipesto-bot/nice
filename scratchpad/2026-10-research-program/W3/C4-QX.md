# C4QX: conjecture 4, the size bound for (W*) rectangles that contain a carry

Brief: `W3/BRIEF-C4QX.md`. Files: `W3/c4qx/`. Cited, frozen: `W3/C4-QW.md` = [QW] (with the referee, unrefereed),
`W3/C4-QT.md` = [QT]. Labels [P], [C], [J], [L]. **Nothing here is a proof or a refutation of conjecture 4.**

## State and next step

- **[Director's note, 2026-12-24 21:35 UTC, from the referee's report `W3/C4-QX-REFEREE.md`; the text below is otherwise
  the author's and unchanged.]** Every [P] statement of this report is proved; two defects of wording. (1) The
  sentence that leads 1 and 2 "cannot reach (T′_carry)" holds for the two leads USED AS PER-PAIR SIZE BOUNDS with
  absolute constants: Proposition L (ii) is about the two inequalities only and does not rule out using lead 1
  through the sets it bounds, for instance together with Lemma Q; the extra condition about [d₀, 2d₀] is not
  needed. (2) The open statement (M) needs its quantifiers (every b ≥ 7, or every virtual (b, s, e) with s ≥ 1; C
  absolute), and ν(Y) is the maximum over window tuples of the number of valid x with that tuple; so stated, (M)
  and (T′_carry) imply each other given Theorem T*, with the constant max(C, 18.72).
- **[Director's note, 2026-12-24 21:35 UTC: the pinned b = 26 rows.]** The author's run A (the exact search of
  `W3/C4-QW.md` at pinned b = 25 and 26) ended on the M4 at 21:31 UTC, after this report was handed back. Its
  final output is `W3/c4qx/runA.final.out` (copied by the director, unchanged). Its b = 26 rows (s = 2, e = 1,
  U = 17576, B = 676) read: mode W*: "best 652 = 326 x 2 ratio 0.32557 | best with a non-(C) pair 652 = 326 x 2
  ratio 0.32557" (Y = {0, 338}); mode W: "best 324 = 162 x 2 ratio 0.16179 | best with a non-(C) pair 18 = 9 x 2
  ratio 0.00899". Both are below b^(s + e/3). Not checked by anyone: whether the 326 × 2 rectangle contains a
  carry in the sense of `W3/C4-QW.md` (the program's column says "non-(C) pair"); if it does, 652/26^(3/2) = 4.92
  exceeds the constant 4.1 of the judgement (J2), which was read off the rows up to b = 25.
- (2026-12-24 21:24 UTC) Started; read the brief.
- (21:29 UTC) Lead data (`c4qx/leads.py`), Lemma Q and its test done; report written. **Handed back.** Next for the
  director: (T′_carry) needs an arithmetic input beyond leads 1–2 (§3); Lemma Q to a referee if wanted.

## Running processes

On the M4, folder `w3-c4qw/` (previous leg): run A, now at pinned b = 26 in mode (W\*) then (W) (wrapper PID 25392,
inner `sh runA.sh` 25397 and its current `rectw`; marker `runA.done`). Nothing of this leg runs (run L ended, marker
`runL.done`); nothing on ivory.

## 0. Result in short

1. **[C] Lead 1 holds in the data; it is not enough.** For every pair of prefixes, the number S₁ of suffixes y < B at
   which T(x, y) − T(x′, y) is within U of 0 mod N never exceeded 1.23·H₁, H₁ = (dB³/N)^(1/3) + (N/(dB))^(1/2) + 1
   (all pairs at 19 parameter sets, sampled at 4 more). **[P, implication]** If lead 1 and its dual (lead 2) hold with
   absolute constants, they give only |X||Y| ≪ b^(13s/9 + 2e/3), short of b^(s + e/3) by b^(4s/9 + e/3): **leads 1–2
   cannot prove (T′_carry)**, however they are proved.
2. **[C] Lead 2 holds only up to a constant and fails in its literal form**: at b = 120 (virtual s = 1, e = 0) the pair
   y₁ = 50, y₂ = 70 is shared by ALL 119 prefixes (T(x, 70) − T(x, 50) = 3e′x(Bx + σ′) with e′ = 20, σ′ = 120, and
   3e′B = 3e′σ′ = 7200 = B²/2, so it equals (B²/2)·x(x + 1) ≡ 0 mod N = B² for every x), against H₂ = 68.3; ratio 1.74.
   Mechanism (lead 4's point): the leading coefficient 3e′B/N of the dual curve can have a small denominator, so the
   real-variable bound must be replaced by an arithmetic one when gcd(3e′B, N) is large. Lead 1 cannot fail this
   way: 3d/N has denominator ≥ N/(3U) = B/3 (§2).
3. **[P] Lemma Q (the exact form of the second difference).** For any x ≠ x′ (d = x − x′) and y₁ < y₂ < y₃, with
   r_i the residue of T(x, y_i) − T(x′, y_i) mod N: 3d·(y₂ − y₁)(y₃ − y₁)(y₃ − y₂) ≡ (y₃ − y₂)r₁ − (y₃ − y₁)r₂ +
   (y₂ − y₁)r₃ (mod N). In a (W\*) rectangle |r_i| < U (Lemma A of [QW]), so the residue of 3dD mod N is < 2U(y₃ − y₁)
   in absolute value. Tested on 197,010 random cases, 0 failures; mutant without the 3 fails in 196,062.
4. **[P] The regime |Y| ≤ K at e = 0 is trivial:** |X|·|Y| ≤ K·U = K·b^(s+e/3). At e = 1 the case |Y| = 2 is NOT
   trivial (|X| up to U = b^(s+1)); data: 2·F(2)/b^(s+e/3) ≤ 0.94 at every e = 1 base run.
5. **Where I stop:** (T′_carry) is open. The missing inequality, in the regime that matters (e = 0, |Y| large; e = 1,
   any |Y|): see §3.

## 1. Data [C]

Notation of [QW] §1: N = b^(2s+e), U = b^(s+e), B = b^s, T(x, y) = B²x³ + 3Bx²y + 3xy², valid x ∈ [U/b, U).

**Leads 1, 2, 4** (`c4qx/leads.py`, output `runL.out`; exhaustive over all pairs of valid prefixes unless "sampled").
- Lead 1: S₁(x, x′) = #{y < B : T(x, y) − T(x′, y) mod N ∈ (−U, U)} — by Lemma A of [QW] it contains the suffixes of
  every (W\*) rectangle through x, x′ — against H₁ = (dB³/N)^(1/3) + (N/(dB))^(1/2) + 1, d = x′ − x. Largest S₁/H₁:
  (1, 0): 0.60–0.76 at b = 50, 64, 97, 100, 120, 160, 200 (the last two sampled: 199 prefixes of 199, i.e. all);
  (1, 1): 1.23 (b = 16), 1.12 (20), 1.06 (24), 1.23 (30), 0.91 (36, 210 of 1260 prefixes), 0.94 (40, 223 of 1560);
  (2, 0): 0.73, 0.72, 0.66, 0.67, 0.63, 0.60 at b = 9, 10, 12, 13, 16, 18; (2, 1): 0.85, 0.91, 1.09 at b = 5, 6, 7.
  Small cases (`b = 7, 12, 30` at s = 1, …): ≤ 1.07. **No sign of failure; constant ≈ 1.25.**
- Lead 4 (by g = gcd(3d, N)): the largest S₁ in each class stays below H₁; the pairs with large g are those with
  NO carry (residue 0: e.g. b = 18, s = 2: d = 243, g = 729, 27 suffixes, all congruent), as Theorem T\* of [QW]
  predicts; carries dominate at small g.
- Lead 2 (dual: for y₁ < y₂, the largest number of valid x whose T(x, y₁) − T(x, y₂) mod N lie in one open arc of length
  2U, against H₂ = (e′U²)^(1/3) + U/B + (U/(Be′))^(1/2) + 1): largest ratio 1.19 (b = 64), 1.22 (100), **1.74 (b = 120:
  (y₁, y₂) = (50, 70), all 119 prefixes)**, 1.27–1.35 at (1, 1), 1.23 and 1.10 at (2, 0) b = 9, 10, 1.33 at (2, 1)
  b = 6. The literal form (constant 1) is false; see §0 item 2 for the mechanism.

**Lead 3 (|Y| = 2).** From [QW]'s exhaustive runs (`W3/c4qw/run{A,B,C}.out`): 2·F(2)/b^(s+e/3), F(2) the largest |X|
over (W\*) rectangles with |Y| ≥ 2: at most 1.2 (s = 1, e = 0, b = 5), 0.94 ((1, 1), b = 5), 0.65 ((2, 0)), 0.89
((2, 1), b = 24). Large m (number of (C\*)-classes) occurs only with |Y| = 2 ([QW] §2).

**Run A of [QW] (pinned b = 25, 26), recorded here as the director asked.** b = 25 (s = 2, e = 1), exhaustive:
(W\*) largest 67 × 2, ratio 0.0733, a rectangle with a non-(C) pair; F(k) = 67, 32, 24, 24, 13, 7, 3, 2, …;
(W) largest 24 × 5, ratio 0.0657 (as [QT]'s 120), with a non-(C) pair 40 × 2 (0.0438, as [QT]). b = 26: still running
at hand-back (§ Running processes); `W3/c4qw/runA.out` will hold it.

## 2. Proofs [P]

**Lemma Q.** For integers x ≠ x′, d = x − x′, y₁ < y₂ < y₃, D = (y₂ − y₁)(y₃ − y₁)(y₃ − y₂) and any integers r_i ≡
T(x, y_i) − T(x′, y_i) (mod N): 3d·D ≡ (y₃ − y₂)r₁ − (y₃ − y₁)r₂ + (y₂ − y₁)r₃ (mod N). If X × Y has (W\*) and x, x′ ∈ X,
y_i ∈ Y, the r_i can be chosen with |r_i| < U, and then the least absolute residue of 3dD mod N is < 2U(y₃ − y₁).
*Proof.* P(y) = T(x, y) − T(x′, y) = 3d·y² + 3dBσ·y + dB²q (σ = x + x′, q = x² + xx′ + x′²) is a quadratic in y with
leading coefficient 3d. For any quadratic ay² + βy + γ, the combination (y₃ − y₂)P(y₁) − (y₃ − y₁)P(y₂) + (y₂ − y₁)P(y₃)
kills γ (coefficients sum to 0) and β (Σ c_i y_i = 0) and equals a·D (check at (y₁, y₂, y₃) = (0, 1, 2): 0 − 2 + 4 = 2 =
1·1·2·1; in general it is the Vandermonde identity). Reduce mod N. The second sentence: Lemma A of [QW] gives
|r_i| < U, and |c₁| + |c₂| + |c₃| = 2(y₃ − y₁). ∎ [C] 197,010 random cases (b < 60, s ≤ 2): 0 failures; mutant without
the 3: 196,062 failures (`lemq.out`).

**Remark (why lead 1 cannot fail by arithmetic, why lead 2 can).** The leading coefficient of the lead-1 curve is
3d/N with 0 < d < U, so its denominator in lowest terms is N/gcd(3d, N) ≥ N/(3d) > B/3: the points cannot fill whole
residue classes of small modulus. The dual curve has leading coefficient 3e′B/N, whose denominator can be 2 (b = 120
example), and then the curve is (nearly) integer-valued on whole classes. So any proof of lead 2 must split by
gcd(3e′B, N) (lead 4), with Theorem C/R-type arithmetic on the large-gcd side.

**Proposition L (what leads 1 and 2 can give).** Suppose, for absolute C₁, C₂, every (W\*) rectangle with both sides
≥ 2 satisfies, for every pair of distinct prefixes at distance d and every pair of distinct suffixes at distance e′,
 (L1) |Y| ≤ C₁[(dB²/U)^(1/3) + (U/d)^(1/2) + 1], (L2) |X| ≤ C₂[(e′U²)^(1/3) + U/B + (U/(Be′))^(1/2) + 1].
(i) Then |X|·|Y| ≤ C·b^(13s/9 + 2e/3) with C depending on C₁, C₂ only.
(ii) The system (L1), (L2) does not imply anything below b^(19s/15 + 2e/3): there are sizes and gap patterns
consistent with both, up to constants, with |X||Y| ≍ b^(19s/15 + 2e/3) > b^(s + e/3).
*Proof.* Note dB³/N = dB²/U and N/(dB) = U/d (N = BU), so (L1) is lead 1. (i) Let k = |Y|. Some pair of suffixes has
e′ ≤ B/(k − 1) ≤ 2B/k, and e′ ≥ 1, so (L2) gives |X| ≤ C₂[(2BU²/k)^(1/3) + U/B + (U/B)^(1/2) + 1]. Apply (L1) to the
two extreme prefixes, d = max X − min X ∈ [|X| − 1, U): |Y| ≤ C₁[B^(2/3) + (U/(|X| − 1))^(1/2) + 1]. If the first term
is the largest, k ≤ 3C₁B^(2/3) and |X|k ≤ C₂[(2BU²)^(1/3)k^(2/3) + 3(U/B)k] ≤ C·[(BU²)^(1/3)B^(4/9) + U·B^(−1/3)];
otherwise k ≤ 3C₁·max((2U/|X|)^(1/2), 1) and |X|k ≤ 3C₁·max((2U|X|)^(1/2), |X|) ≤ 6C₁U. In exponents
(BU²)^(1/3)B^(4/9) = b^(13s/9 + 2e/3) and U = b^(s+e) ≤ b^(13s/9 + 2e/3) for s ≥ 1. (ii) Take X an arithmetic
progression of K = b^ξ terms with step U/K and Y an arithmetic progression of k = b^κ terms with step B/k. The
differences of X are the multiples of U/K; the minimum of (dB²/U)^(1/3) + (U/d)^(1/2) over d > 0 is about 2B^(2/5),
at d₀ = U·B^(−4/5), and when U/K ≤ d₀ some multiple of U/K lies in [d₀, 2d₀], so (L1) allows k up to a constant times
B^(2/5) for every pair. (L2) is weakest at the smallest gap B/k and allows K up to (BU²/k)^(1/3). With κ = 2s/5 and
ξ = (3s + 2e − κ)/3 = 13s/15 + 2e/3 ≥ 4s/5 (so U/K ≤ d₀ holds), ξ + κ = 19s/15 + 2e/3. ∎
So leads 1 and 2, even proved with constants, leave (T′_carry) open; the missing input is arithmetic (which y can
satisfy the condition for MANY pairs of X at once), not the shape of one curve. [The examples in (ii) are abstract
sizes, not rectangles: no rectangle of that size was found in any run.]

**Proposition K (|Y| ≤ K at e = 0) [P].** For e = 0 every rectangle has |X| ≤ U − U/b < U = b^(s+e/3), so
|X|·|Y| ≤ K·b^(s+e/3) when |Y| ≤ K. ∎ (Stated because lead 3's "|Y| = 2 first" is trivial at e = 0; at e = 1 it is not.)

## 3. Where I stop

(T′_carry) is not proved. Its hard regimes are (e = 0, |Y| → ∞) and (e = 1, any |Y| ≥ 2). The exact statement missing,
in the form the data support and that would suffice together with Theorem T\* of [QW]:
> **(M)** For a set Y of suffixes let ν(Y) = the largest number of valid x sharing one window per y ∈ Y. Then
> ν(Y)·|Y| ≤ C·b^(s+e/3) whenever |Y| ≥ 2 and the maximising class contains a carry.

(M) is (T′_carry) restated through the named quantity ν. Lemma Q reduces one carry pair (x, x′) and three suffixes to "3dD lies within 2U(y₃ − y₁)
of a multiple of N"; what is missing is a count of the triples (or of the y) satisfying this SIMULTANEOUSLY for all
pairs of a large X — an incidence bound between the differences of X and the cubic expressions D of Y, which lead 1
(one pair at a time) cannot provide (Proposition L (ii)).

## 4. Leads, not covered, slips

- **Lead 1**: correct in the data (constant ≈ 1.25), not proved here; insufficient (Proposition L). **Lead 2**: false
  in its literal form (ratio 1.74 at b = 120), true up to a constant ≤ 1.75 in the data; needs the gcd split. **Lead 3**:
  trivial at e = 0 (Proposition K); not proved at e = 1. **Lead 4**: confirmed as the right split for the dual; for
  lead 1 the large-gcd pairs are the congruent (non-carry) ones.
- **Not covered**: a proof of lead 1 itself (Huxley/Branton–Sargos type) or of any form of (M); pinned s ≥ 3; Lean.
- **Slips**: (1) one ssh command contained `sleep 0` (no wait, but against the letter of the rules); (2) one quoting
  error made an ssh status call fail (no effect); (3) I recorded only the wrapper and inner shell PIDs of run L at
  start, not its python children (it ended by itself).
