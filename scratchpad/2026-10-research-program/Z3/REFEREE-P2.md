# Referee Z-C: Section 3 of the outside paper against our problem P2 (the tail law)

**Verdict.**
1. (a) **Holds.** Section 3 with A = ∅ is exactly our T_k: T_k(b) = b^k·(b)_(2k)/b^(2k)·(1 + O(b^(−1/2))) for k ≤ L, every prime power b ≥ b₀ (for prime b even 1 + O(1/b)).
2. (b) **Holds.** b − 2d ≥ b/10 is used only for p_d ≥ 10^(−2d); p_d ≥ e^(−2d) for all 2d ≤ b is a stronger bound, so every k ≤ ⌊b/2⌋ follows, at a smaller b₀ than the paper's own (ln b ≥ 2,994 with the first reader's exponents, against 5,297 for the paper's own range; about 650 with sharper bookkeeping; absolute constants untracked).
3. (c) **Holds as stated.** Tail-nice residues exist for every prime b ≥ b₀ (not for every prime b ≥ 5); the asymptotic half of P2 is answered with relative error 1 + O(b^(−1/2)).
4. Allowed sentence: see §5.
5. Wrong in Section 3: nothing that affects the result; three slips (§2.4), none needing more than a sentence.

*Written 2026-12-23 03:54 UTC (from `date -u`) by referee Z-C of the round's brief, working alone. Source: the clone
a local clone of `github.com/zeolite311/Nice3-proof` at commit `389b0ab`, `paper/Conjecture_3.md` lines 1–183 (Section 1, Section 2
for context, Section 3 in full). I went through Section 3 before opening `Z3/READING-PAPER.md`; after my pass I read only
its lines 1–40, 70, 95 (heading), 148 and 226. Computation: `Z3/c/` (`tk.c`, `ratio.py`, outputs `tk_out_*.txt`,
`ratio_out.txt`), all on ivory under the IVORY-RULES wrapper; no single run took more than a few seconds; the M4 was not used.*

Labels: **[V: how]** verified by me; **[R]** read only; **[S]** the source's claim, unchecked; **[J]** my judgement.

## 1. The objects compared

- **Ours** (`AGENDA/AGENDA-2026-12-21.md` §2 B, `OPEN.md` P2) [R]: T_k(b) = #{r mod b^k : the low k digits of
  r² and of r³ are 2k distinct values}. No unit condition, no congruence modulo b − 1, no length band, the low digit
  positions 0..k−1. Tail-nice: r mod b^((b−1)/2) whose square and cube end in b − 1 distinct digits, i.e.
  T_((b−1)/2)(b) > 0.
- **Section 3** (l. 129) [R]: forbidden list A; q_d = probability, for a root uniform modulo b^d, that the lowest d
  digits of each power are distinct and avoid A; p_d = (b − |A|)_(2d)/b^(2d).
- **Translation** [V: by definition]: with A = ∅, q_d = T_d/b^d exactly, and b^d·p_d = b^d·(b)_(2d)/b^(2d) is our model.
  The low d digits of n² and n³ depend only on n mod b^d, so "root uniform modulo b^d" is our residue count. Nothing
  else differs. The congruence modulo b − 1 and the length band of Theorem 1 belong to Sections 1, 2 and 4, not to
  Section 3.

## 2. What Section 3 proves, step by step

Notation of the paper: d > T, m = ⌊d/6⌋, r = d − m (so 5m ≤ r ≤ 5m + 5), B = b^m, P = b^r, k = ⌈m/2⌉, n = x + Pz with
x < P, z < B independent uniform, a = x mod B, C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B.

### 2.1 Each step checked

1. **Step identity** (l. 134–138) [V: by hand]. n² = x² + 2xPz + P²z², n³ = x³ + 3x²Pz + 3xP²z² + P³z³; since
   B | P, the digits r..d−1 are W_x(z) = C(x) + (2a, 3a²)z mod B. Correct.
2. **Wrapping** (l. 142) [V: by hand]. w + By with y < Y = B³ is a shift of Unif[0, P) by at most B⁴, so the TV
   distance is ≤ B⁴/P ≤ b^(−m) (r ≥ 5m); w + By ≡ w mod B, so a is uniform. The TV inequality (adjoin w, then project to a)
   is correct.
3. **Torus coding** [V: by hand]. ⌊X²/P⌋ mod B is the B-grid cell of X²/(PB) mod 1, the same for X³. Correct.
4. **Energy bound** (l. 148–156) [V: by hand]. With X′ = X + Bv the phase of |μ̂_w(h, l)|² is
   [3lvX² + v(2h + 3lBv)X + hBv² + lB²v³]/P, which I re-derived; it has integer coefficients, so E_w is a complete
   mean modulo P. Diagonal: (2H + 1)²/Y ≪ H²/Y = b^(−3m/4). l ≠ 0: one Weyl difference gives
   |S|² ≤ #{t mod P : P | 6lvt}/P = gcd(6lv, P)/P; gcd(6lv, P) ≤ 6·gcd(l, P)·gcd(v, P), and
   Σ_(t≤X) gcd(t, P) ≤ X·τ(P) (sum over divisors), so the l ≠ 0 part is ≪ H²τ(P)²/√P ≤ τ(P)²·b^(−m/4) (r ≥ 5m). All correct.
5. **Smoothing back to grid cells** (l. 158) [V: by hand]. Fejér smoothing of degree H, L¹ ≤ L² = √energy by
   Parseval, E√ ≤ √E; ρ-enlargement of a union of B-grid cells costs ≤ 4Bρ + 4ρ², the Fejér tail is O(1/(Hρ)); doing the
   same for the complement bounds the TV. With ρ = B^(−1)b^(−m/16): TV ≤ C·(b^(−m/16) + τ(P)·b^(−m/8)). τ(p^(er)) = er + 1
   = 1 + r·log_p b, which is b^(o(m)) uniformly in m ≥ 1 as b → ∞; correct.
6. **Centered estimate** (l. 162–168) [V: by hand]. Replacing (a, C) by uniform costs ≤ TV because |E_z F|² ∈ [0, 1].
   With uniform independent (a, C), Parseval in C gives Σ_(u,v) |F̂(u, v)|²·1[a(2u + 3va) ≡ 0 mod B]. F = φ − (conditional
   mean given W mod b^k) has F̂ supported on frequencies whose common denominator q does not divide b^k; for b = p^e this
   forces q > b^k (**the only use of the prime-power hypothesis in Section 3**; for b with two prime factors q ∤ b^k does not
   give q > b^k). After reducing to a primitive pair (u′, v′) mod q: g = gcd(2u′, 3v′, q) ∈ {1, p} with g = p only for
   p ∈ {2, 3}; the reduced polynomial has a unit coefficient; at most 2√(q/g) roots mod q/g if the quadratic coefficient
   is a unit (I re-derived it through the valuation of the second root −c₁/c₂), one root (a ≡ 0) if only the linear one
   is. Fraction ≤ 2√(g/q) ≤ √(12/q) < √12·b^(−k/2). Correct. (The first reader also checked this root count exhaustively for
   q = p^t ≤ 128, p ≤ 7 [R].)
7. **Sign identity and projection** (l. 170–174) [V: by hand]. For a fixed collection of 2d labels,
   E_σ[1(old 2r distinct, allowed, all +)·1(new 2m distinct, allowed, all −)] = 4^(−d)·1(all 2d distinct and allowed): exact.
   Splitting φ_σ = F_σ + Π_kφ_σ: the Π_k part, read backwards through the same identity with the upper m − k pairs replaced
   by independent uniform labels, is exactly q_(r+k)·(b − |A| − 2(r + k))_(2(m−k))/b^(2(m−k)) = q_(r+k)·p_d/p_(r+k). The F_σ part
   is bounded by Cauchy–Schwarz against the arbitrary prefix weight S⁺(x): ≤ (C b^(−m/16) + √12 b^(−k/2))^(1/2). Hence
   |q_d − q_(r+k)·p_d/p_(r+k)| ≤ 4^d·b^(−m/32+o(m)). Correct; it does not need independence of history and offset.
8. **Normalisation and recursion** (l. 176) [V: by hand, arithmetic in §3]. Divide by p_d; with p_d ≥ 10^(−2d)
   (from b − |A| − 2d ≥ b/10) and m ≥ d/7 the normalised step error is ≤ b^(−d/300) for b large; the recursion
   d → r + k = d − ⌊m/2⌋ lands at T by enlarging k to T − r < m at the last step (a larger k only shrinks √12·b^(−k/2)); the
   sum over the distinct depths d > T is ≤ 2b^(−T/300). So q_d/p_d = q_T/p_T + O(b^(−T/300)), stronger than the stated O(b^(−2)).
9. **Fixed depth** (l. 178–182) [V: by hand; T_1 checked by enumeration]. For b = p^e: digit 0 coincides iff u = 1 or
   p^⌈e/2⌉ | u, so T_1 = b − 1 − p^⌊e/2⌋. The enumeration gives exactly that at b = 8, 9, 16, 25, 27 (5, 5, 11, 19, 23) and b − 2 at
   every prime. Higher digits enter with slopes 2u, 3u² and fibre sizes ≤ 2p^s, 3p^(2s) (s = v_p(u) < e/2), expectation
   O(√b)/b; equality fibre gcd(u(2 − 3u), b) ≤ 2(gcd(u, b) + gcd(2 − 3u, b)), which I checked including p = 2 (v₂(u) = 1 forces
   v₂(2 − 3u) ≥ 2) and p = 3 (2 − 3u is a unit). Hence q_T/p_T = 1 + O_T(b^(−1/2)) for a fixed list A; for prime b the fibres are
   all of size 1 except the class u ≡ 2/3, and the same count gives 1 + O(T²/b) [J, my count].

### 2.2 What Section 3 proves [V, as above]

For b = p^e a prime power, a forbidden list A (fixed size for the fixed-depth step), and every T ≤ d with
b − |A| − 2d ≥ b/10 (stated for d ≤ L = ⌊(b + 3)/5⌋): q_d/p_d = q_T/p_T + O(b^(−T/300)), and q_T/p_T = 1 + O(b^(−1/2)); for
d < T the fixed-depth estimate gives the same. Primes are the case e = 1. The constants are effective in principle (every
step is explicit; the "o(m)" is the factor τ(P) = 1 + er) but are not computed, and "sufficiently large b" is not quantified.

### 2.3 Completeness

The proof is complete as written, at the level of detail of the paper: each step above could be checked from the text
without outside input [J].

### 2.4 Slips (none affects the result)

1. l. 156: "With l = 0, only P | 2hv survives, giving at most 2H positive v < P per nonzero h." The separations satisfy
   0 < |v| < Y and 0 < |2hv| < 2HY < P (b ≥ 3), so no off-diagonal l = 0 term survives at all. The stated count
   over-counts (v < P instead of v < Y) and is harmless.
2. l. 176: "for sufficiently large b" hides ln b ≥ 5,297 or more (§3); it is worth stating, since Theorem 1's b₀ inherits it.
3. l. 129: the hypothesis b − |A| − 2d ≥ b/10 is stronger than the proof needs (see §3); stating the section for
   2d ≤ b − |A| with p_d ≥ e^(−2d)(1 − |A|/b)^(2d) would cost nothing.

## 3. Claim (b): the extension to all k ≤ (b − 1)/2

**Every use of the range of d or of b − 2d in Section 3 and in what it cites** (Section 3 cites no earlier lemma; it
re-proves its own offset, centering and fixed-depth estimates. Section 2 is a parallel argument for leading digits and
is not used) [V: by reading every line, 129–182]:

| place | what is used | needs b − 2d ≥ b/10? |
|---|---|---|
| step identity, wrapping, energy, smoothing (2.1 items 1–5) | r ≥ 5m, B | P, τ(P) = 1 + er, m ≥ 1 | no |
| centered estimate (item 6) | k ≤ m, b a prime power | no |
| sign identity and projection (item 7) | p_(r+k) > 0, i.e. 2(r + k) ≤ b − \|A\| | no (2d ≤ b suffices) |
| normalisation (item 8) | lower bound for p_d | **yes, only here** |
| recursion and tail sum (item 8) | depths decrease, all ≥ T | no (the hypothesis is monotone in d anyway) |
| fixed depth (item 9) | T fixed, \|A\| fixed | no |

**The replacement bound** [V: by hand]. For A = ∅ and n = 2d ≤ b: ln p_d = Σ_(i<n) ln(1 − i/b) ≥ b·∫_0^(n/b) ln(1 − t) dt
= b·G(n/b) ≥ −n, since ln(1 − t) is decreasing (left sums dominate the integral; the integral is finite up to t = 1) and
G(z) = −z − (1 − z)ln(1 − z) ≥ −z. So p_d ≥ e^(−2d) for every 2d ≤ b. Since e^(−2d) > 10^(−2d), this is **stronger** than
the bound the paper uses in its own range: the extension makes the step easier, not harder.

**The arithmetic** [V: by hand]. Normalised step error ≤ 4^d·e^(2d)·b^(−m/32+o(m)).
- With the first reader's exponents (m ≥ d/7, target b^(−d/300)): need (ln 4 + 2)/ln b ≤ 1/224 − 1/300 = 0.0011310,
  i.e. ln b ≥ 3.3863/0.0011310 = 2,994. The first reader's "ln b ≳ 3000" is right.
- The paper's own range with 10^(−2d): (ln 4 + 2 ln 10)/0.0011310 = 5.9915/0.0011310 → ln b ≥ 5,297. So the extension
  lowers the threshold.
- Sharper [J]: m ≥ (d − 5)/6 and any summable target suffice; the step error is ≤ C·(4e²)^d·b^(−(d−5)/192), summable in d
  once ln b > 192·(ln 4 + 2) = 650, plus whatever the untracked absolute constants (Fejér tails, the 4Bρ term, τ(P) ≤ b^(m/16))
  require. No explicit b₀ follows without tracking those constants.

**Conclusion (b)** [V]: for every prime power b ≥ b₀ and every 1 ≤ k ≤ ⌊b/2⌋ (all k ≤ (b − 1)/2 for odd b):
T_k(b) = b^k·(b)_(2k)/b^(2k)·(1 + O(b^(−1/2))), uniformly in k; for prime b the error is O(1/b) [J, through §2.1 item 9].
Since ln((b)_(2k)/b^(2k)) = b·G(2k/b) + O(log b) uniformly for 2k ≤ b (Stirling) [V: standard], this is P2's
T_k = b^k·exp(b·G(2k/b) + o(b)) with o(b) = O(log b), for b ≥ b₀.

## 4. Claim (c) and what remains of P2

- **Holds** [V, from §3]: T_((b−1)/2)(b) ≥ b^((b−1)/2)·b!/b^(b−1)·(1 − O(b^(−1/2))) > 0, so tail-nice residues exist for every
  prime b ≥ b₀ (indeed for every odd prime power b ≥ b₀). Not for every prime b ≥ 5: nothing in the paper covers b < b₀.
- **The asymptotic half of P2** (the law with o(b), "uniformly in k ≤ (b − 1)/2 for prime b") is answered, with a far
  stronger error term; P2's "Done: a written proof" is met for that half, in the paper's written form plus the one-line
  extension of §3 (checked here, by one referee, not in Lean) [J].
- **Open:** (i) an explicit b₀ (the paper's own constants give ln b₀ of order 5,300; the extension's of order 3,000 or 650,
  plus untracked absolute constants); (ii) existence of a tail-nice residue for primes 23 ≤ b < b₀: exact full-depth
  counts exist only for b = 5, 7, 11, 13, 17, 19 (§6), and the counts grow like e^(Θ(b log b)), so exhaustive
  verification much beyond b ≈ 23 is not possible; a constructive or explicit-b₀ argument is needed; (iii) Lean: nothing
  of Section 3 is in our packages; whether the clone's Lean contains a form of it (for b = 2^s) I did not check; (iv) P3
  (both ends) is not part of this verdict.

## 5. The sentence allowed in our public list (replacing P2's status)

> **(P2) The tail law: answered for large prime powers.** Section 3 of the outside proof of conjecture 3
> (`zeolite311/Nice3-proof`, written, checked by our referee, not in Lean), with a one-line extension of ours (its
> hypothesis b − 2k ≥ b/10 is used only for a bound that holds for all 2k ≤ b), gives T_k(b) = bᵏ·(b)₂ₖ/b²ᵏ·(1 + O(b^(−1/2)))
> uniformly in 1 ≤ k ≤ ⌊b/2⌋ for every prime power b ≥ b₀; hence tail-nice residues exist for every prime b ≥ b₀. Still
> open: an explicit b₀ (the constants give ln b₀ in the thousands) and tail-nice residues for every prime 23 ≤ b < b₀
> (exact counts show them for b = 5, 7, 11, 13, 17, 19).

## 6. Numerical check [V: exact enumeration]

`Z3/c/tk.c` counts T_k(b) exactly by depth-first search on the digit tree (128-bit integers; b^(2K) < 2^128 in every run);
`Z3/c/ratio.py` prints T_k·b^k/(b)_(2k) with exact rationals. Every value that overlaps `AGENDA/probe_out_tree.txt`
(b = 7, 11, 13, 17 to k = 6, 19 to k = 6, 23 to k = 5) agrees exactly. New: b = 5, 17 to k = 8, 19 to k = 9, 23 to k = 7, and the
prime powers 8, 9, 16, 25, 27.

| b | k range | ratio T_k/(b^k·(b)₂ₖ/b²ᵏ) | T_1 ratio | full depth T |
|---|---|---|---|---|
| 5 | 1–2 | 0.750, 0.833 | (b−2)/(b−1) | T_2 = 4 |
| 7 | 1–3 | 0.68–0.93 | same | T_3 = 10 |
| 11 | 1–5 | 0.90–1.017 | same | T_5 = 252 |
| 13 | 1–6 | 0.910–0.936 | same | T_6 = 1,190 |
| 17 | 1–8 | 0.938–0.952 | same | T_8 = 48,225 |
| 19 | 1–9 | 0.944–0.949 | same | T_9 = 357,279 |
| 23 | 1–7 | 0.955–0.965 | same | (k = 11 not run) |
| 8 = 2³ | 1–4 | 0.20–0.71 | 5/7 | T_4 = 2 |
| 9 = 3² | 1–4 | 0.56–0.81 | 5/8 | T_4 = 45 |
| 16 = 2⁴ | 1–8 | 0.645–0.733 | 11/15 | T_8 = 3,159 |
| 25 = 5² | 1–5 | 0.792–0.797 | 19/24 | (k ≤ 5 only) |
| 27 = 3³ | 1–5 | 0.885–0.909 | 23/26 | (k ≤ 5 only) |

Reading [J]: the ratio is flat in k from k ≈ 2 to full depth and sits near its fixed-depth value, exactly the shape of
Section 3 (q_d/p_d ≈ q_T/p_T). For primes 1 − ratio ≈ 1/b (b = 19: 0.053 against 1/19 = 0.053); for 25 = 5² it is
1.02/√b throughout, so the O(b^(−1/2)) of the prime-power statement is attained when e is even and cannot be improved there.
Tail-nice residues exist at b = 5, 7, 11, 13, 17, 19.

## 7. Hygiene

All runs on ivory under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, one at a time, load read before
(0.05–0.13); one small C file compiled with `cc -O2`. Nothing written outside `Z3/c/` and this report; the clone was only
read and none of its scripts was run.
