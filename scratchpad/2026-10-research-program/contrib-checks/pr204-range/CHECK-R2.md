# Reading R2: C4.36 (O = `contrib/lumen/offset-words/NOTES.md`) at cofactors up to p^9 with the constants of `paired-heads/NOTES.md` §2.1 at A = 9

Referee R2, working alone. Started 03:42 UTC (`date -u`), report written 03:47–03:48 UTC on 2026-12-28. Read only:
the contributed scripts were not run, no Lean was compiled, nothing was computed off ivory (one Python call of
well under a second, `R2/arith.py`, niced, under `timeout 20`; output `R2/arith.out`). `R2/FIRST.md` (my own list of
the 25 places where R or b against p enters O §2–§7) was written before I opened §2.1 or any report.
Notation: R ≤ p^A, b = pR ≤ p^β, β = A+1; s ≤ b/10. At A = 9: β = 10, i ≤ s ≤ p^10/10.

## Verdict

**No step breaks with the constants of §2.1 at A = 9.** O's OWN constants break at A = 9 in three places (§3.1, and
twice in §4, the second of which means n = 800 itself is too short); §2.1 changes exactly the constants that
break and two that did not need to change (m, and n at A = 7), and the changes carry through O §3 to §7. Each
change is right, with one slip already on record (the √2 in (1), below). **§2.1's list is complete in substance**:
the two places of my list that §2.1 does not write down (2ε_{i−1} ≤ 1/b in O§6.1; the step count p^8 in O§7) hold
at A = 9 with a moved threshold, and the second is replaced by §2.2's own mass recurrence. Both later uses
(`own-window/NOTES.md` §3, `full-heads/NOTES.md` §5) use §2.1 at A = 9 as §2.1 states it.

## 1. Places on my list that §2.1 or the earlier lists do not have (first, as the assignment asks)

1. **O L315–319, the sequential tier "u < n−8, v ≥ 9".** It needs p^(v−1)/R ≥ const, i.e. v ≥ A+1. At A = 7, v = 9
   gives p^(v−1)/R ≥ p. At A = 9, v = 9 gives only p^8/R ≥ p^(−1): the denominator p^v/R − 1 may be 0 and the bound
   O(1/p) is lost at positions n−9. **Not in pull request 212's referee A list** (it names (800,80) only) **nor in
   pull request 206's lists** (they check §2.1's new pairs, not O's old ones). §2.1 treats it: "before the final
   k₀ = A+1 letters", so v ≥ A+2 = 11 and p^(v−1)/R ≥ p (margin p^1, exact).
2. **O L329–330, the pair (v,t) = (80,8).** Sufficient condition v − A ≥ βt (from 2X ≥ b^t + 3 with X = p^v/R ≥
   p^(v−A), b^t ≤ p^(βt); this is also iff up to the constant when R = p^A). A = 7: 73 ≥ 64. A = 9: 71 ≥ 80 **false**.
   Pull request 212 A names only (800,80) (791 ≥ 800 false). §2.1 replaces both pairs.
3. **n = 800 is itself too short at A = 9 for O's argument shape** (not on any earlier list). The three tiers
   need: small tier t₁ ≥ A (sequential bound for v ≥ A+1); the middle tier conditions on all positions below the
   top block and needs a continuation v ≥ βt₁ + A to dominate the top t₁ letters; the top block must then have
   T ≥ βt₁ + A + 1 = (A+1)² letters dominated by the whole word, i.e. n ≥ βT + A = (A+1)³ + A. A = 7: 519 ≤ 800.
   **A = 9: n ≥ 1009 > 800.** Shortening the continuation does not help (its top letters equidistribute worse).
   So no choice of the two thresholds 8 and 80 alone repairs O at A = 9: the block length must grow. §2.1 does
   grow it: n = 1129 ≥ 1009, t₀ = 111 ≥ 100, k₀ = 10 ≥ 9 (margins p^10, p^2, p^1).
4. **O L158–160, §3.1 fails but is not fatal at O's m.** With m = i/100, D = i/4, β = 10 the two per-unit-i
   exponents are 2mβ − D = −1/20 (no room for (i ln p)² and floors) and m(2β+1) − 1/2 + D = −1/25 > −1/20 (as pull
   request 212 A found). **Not on the earlier lists:** what O's m still gives is TV ≤ p^(−i/25 + O(log i)) (say
   p^(−i/30) for i ≥ d), and then (1) ≤ (4p^(−i/30) + p^(h−⌊i/100⌋))^(1/2) ≤ p^(−i/400) still holds for i ≥ d. So O's
   §3 survives at A = 9 with its own m; only the intermediate exponent i/20 is false. §2.1's m₀ = ⌊i/(100(A+1))⌋
   is a change that is not necessary, harmless and correct (below). Positivity needs only m < i/(4(2β+1)) = i/84.
5. **Silent b against p, O L545 (§6.1): 2ε_{i−1} ≤ 1/b.** Not written in §2.1 (pull request 206 A has it). With
   ε_i = p^(−i/10000) it needs p^((d₀−1)/10000) ≥ 2p^10: true for large p; threshold moves.
6. **Silent b against p, O L592 (§7): "at most p^8 steps".** §2.1 does not restate it; §2.2 replaces O§7's
   summation by its recurrence "over at most b steps" with per-step error O(p^(−1/8)/b), and the exceptional mass
   (3) p^(O_A(1))exp(−p^(1/8)) is o(p^(−1/8)/b) because b ≤ p^10. Pull request 206 A has it.
7. **Silent, O L160: "i ≤ p^8"** in the log factor: i ≤ p^10 now; harmless for any i since i ≥ d₀ (pull request
   206 A has it).

Places of theirs I had missed in `FIRST.md`: none on the range. The √2 slip in §2.1's (1) (pull request 206 A,
slip 2) I found independently (§3 below). Pull request 204 A's factor 8 versus 4 in (1) (TV against L¹) is a
constant, not range-dependent; §2.1 already writes 8.

## 2. §2.1 at A = 9: the constants (exact, `R2/arith.out`)

k₀ = A+1 = 10; t₀ = (A+1)k₀ + A + 2 = 111; n = (A+1)t₀ + A + 10 = 1129; h = 1130; m₀ = ⌊i/1000⌋;
ε_i = p^(−i/10000); d₀ = ⌈p^(2/5)⌉ with threshold d₀ ≥ 1000(A+1)(h+1) = 11,310,000; tests ≤ R + R^n + R^(n+1) ≤
3p^10170, L* = log N* ≤ 10170 ln p + O(1). (At A = 7 §2.1 gives n = 601, not O's 800: §2.1 is a different
constant set, not an extension of O's; immaterial.)

## 3. Per section of O, re-derived at R ≤ p^9 with §2.1 at A = 9

**O§2 (L54–106).** R-free. Per step the two new letters have fixed offsets and their quotients by R move affinely
mod p with slopes R^(−(l+1))(2y, 3y²), different since y ≡ 2; ≤ 4l+3 exclusions; cap inactive (2d₀+1 < p/2);
ν_i1 = 1 + O(d₀²/p) = 1 + O(p^(−1/5)), i ≤ d₀. Sound.

**O§3 (L109–290).**
- §3.1: word box W_k = w ⟺ R^(−i)y^k mod p^i lies in an interval of length p^r/R^(m₀) = N/b^(m₀) ≥ p^(0.99i).
  Boxes b^(2m₀) ≤ p^(2β·i/(100β)) = p^(i/50) (exact). Per-box error (i ln p)²(p^(−⌊i/4⌋) + p^(m₀−⌊i/2⌋+⌊i/4⌋)) + O(p^(−i)):
  summed, exponents −23/100 and −229/1000 per unit i (+O(1)), both < −1/20 with room: TV ≤ p^(−i/20) for i ≥ d₀.
  Uses gcd(p,R) = 1, p ∤ 6, m₀ ≤ ⌈i/2⌉ (shift preserves a), ⌊i/2⌋ − g > m₀. Sound.
- §3.2: y = x + p^r z, r = i − m₀, 2r ≥ i, r ≥ m₀; T = p^(m₀−l)R^(m₀)ℤ (l ≤ h < m₀); a character surviving Π_l is
  constant on the line only if p^(m₀−g) | 2u′+3av′, probability ≤ p^(1−m₀+g) ≤ p^(l−m₀). Then
  (1) ≤ (8p^(−i/20) + p^(l−m₀))^(1/2). **Slip (known, pull request 206 A slip 2):** §2.1's stated margin
  m₀ − l ≥ i/(200(A+1)) gives only √2·p^(−i/(400(A+1))). Repair from its own threshold: for i ≥ d₀,
  h+1 ≤ i/(1000(A+1)), so m₀ − l ≥ i/(100(A+1)) − (h+1) ≥ 9i/(1000(A+1)) = 9i/10000; half of that, 9/20000, exceeds
  1/4000 (exact), so (1) ≤ p^(−i/4000) with room. Also gives m₀ > h.
- §3.3: separation cost 4^i·16^(2i) = 2^(10i), R-free (Z_c per bin, no cost per empty bin). ε_i = p^(−i/10000)
  absorbs 2^(10i)·N*·e^(O(p^(1/4))) once p^(3/20000) > 1024·(…), i.e. log₂ p > 200000/3 plus i ≥ d₀ = p^(2/5) for
  N* ≤ 6p^10170 and the Taylor cost. Sound; threshold moves with A.
- §3.4: classes mod R^l fixed by the depth-j root (p a unit mod R); draws without killing for l ≤ h need
  p − 1 − ⌊p/2⌋ ≥ 2h = 2260: large p. R-free otherwise. Sound.

**O§4 (L292–350).** With §2.1: ordinary words exact (1/p per letter); narrow continuation counts p^v/R ± 1;
positions before the last k₀ = 10: v ≥ 11, (p^(v−1)/R + 1)/(p^v/R − 1) ≤ 4/p; top-string bounds ≤ 3/b^u at
(n,t₀) = (1129,111) (p^n/(R b^(t₀)) ≥ p^10) and (t₀,k₀) = (111,10) (≥ p^2). Coverage of all pairs P₁ < P₂:
P₂ ≤ n−11 sequential; both in top 111 by the first top bound; P₂ in top 10 and P₁ below top 111 by conditioning on
positions < n−111 and the second bound. Complete. (3): proportion R^(−1)(1 + O(R/p^n)), R/p^n ≤ p^(−1120). Sound.

**O§5 (L352–464).** Re-traced; no comparison of b with a power of p occurs: every error is a multiple of 1/b
(offset O(1/R) from (3) and the density, letter O(1/p) in the bin; double hits O(1/(bp))). Uses: λ_j ≥ 1 − 2s/b
≥ 4/5; p/3 available after 2h deletions; density 3^(2n) = 3^2258 and (λ/(λ−D))^(2n) on D < 1/10, so the drift
constant C depends on n = 1129 only. (4) holds with constants depending on A only, as §2.1 asserts. Sound.

**O§6 (L466–575).** (6) as in O with t ≤ C*p^(1/4), (t+t²)/p ≤ 1; q = K/b, t_i ≤ e^(K/10)p^(1/4) (s ≤ b/10);
charge (7) with L* ≤ 10170 ln p + O(1); 2ε_{i−1} ≤ 1/b (item 1.5); c = O(L*/b), c·s = O_A(log p);
max_i A_i ≤ p^(O_A(1)). §2.1's (3): Markov on A_j, ν_j[Δ ≥ p^(−1/8)] ≤ A_j e^(−t_j p^(−1/8)) ≤ p^(O_A(1))exp(−p^(1/8));
empty for j ≤ d₀ (Δ = O(p^(−3/5))). Sound.

**O§7 (L577–595) and §2.2.** Mass: per step loss ≤ p^(O_A(1))exp(−p^(1/4)/10) + 2ε_{i−1}; ≤ p^10/10 steps:
o(1); Σ_{i>d₀} 2ε_{i−1} = O(p^(−d₀/10000)/ln p) = o(1). §2.2 (with U = ∅) gives the same: ν_s1 = 1 + o(1).
Count ≥ p^(s−1)(1 − o(1))/9^s ≥ p^(s−1)/(2·9^s) (weights ≤ 3^(2s); the cap ⌊p/2⌋ is unchanged and R-free). Sound.

## 4. The two later uses

**`own-window/NOTES.md` §3 (L88–297).** Q ∈ [p^8, p^9], so A = 9 is the right instance. It quotes k₀ = 10,
t₀ = 111, n = 1129, h = n+1, m₀ = ⌊i/1000⌋ (L141–142), (2) with error p^(−i/10000) = ε_i (L146), box error
p^(−i/20) and projection error p^(−i/4000) = p^(−i/(400(A+1))) (L159): all exactly §2.1 at A = 9. Its own
additions: the reserved interval I factors over the split and costs 1 in sup norm (right); per-bin initial count
m_c = λp + O(1) by spacing Q (I is an interval of ≈ wpQ integers: wp ± 1 per residue mod Q); the interval
probability at narrow positions with v > 10 (matches k₀ = 10, since v ≥ 11 = k₀+1) and, for the last ten, the
unconditional top-ten string at (n,10): margin n − A − 10β = 1020, so ≤ 3/b^10 (a pair not listed in §2.1 but
valid a fortiori); λ_s = 1 − 1/25 − 1/5 = 19/25 = 0.76 (exact); normalisation p^(−i/10000)·2^d ≤ p^(−i/20000)
needs log₂ p ≥ 20000; steps ≤ p^10. Consistent with §2.1. Its initial discrepancy O(w) (not o(1)) is its own
change, paid by choosing w after K; checked by pull request 212's referees, not part of §2.1.

**`full-heads/NOTES.md` §5 (L415–436).** Q = 10⌈p^8/10⌉ = p^8 + 9 for p > 5 (p^8 ≡ 1 mod 10), so
p^6 ≤ Q ≤ p^9, p ∤ Q for p > 9: A = 9 is right. It uses §2.2's (2) with U = ∅ (mass 1 + o(1)) and weight ≤ 9^s per
class: p^(s−1)/(2·9^s) suffixes. Exactly as §2.1–§2.2 state.

## 5. The sentence the record may state

"The proof of C4.36 (`offset-words/NOTES.md` §2–§7), run with the constants of `paired-heads/NOTES.md` §2.1 at
A = 9 (k₀ = 10, t₀ = 111, n = 1129, h = 1130, m₀ = ⌊i/1000⌋, ε_i = p^(−i/10000), d₀ = ⌈p^(2/5)⌉ ≥ 11,310,000),
proves: for every sufficiently large prime p and every R prime to p with R ≤ p^9 (the stated lower bound p^6 is
unused), b = pR, s = ⌊⌊(b+3)/5⌋/2⌋, at least p^(s−1)/(2·9^s) classes η mod p^s prime to p have the 2s low digits of
y², y³ (y = R^s η) jointly distinct and nonzero; and the weighted estimates (2) and (3) of `paired-heads` §2.1–§2.2
hold in that range. With O's own constants (n = 800, m = ⌊i/100⌋) the proof does NOT cover R up to p^9 (O L316,
L329–330: n = 800 is too short there)."
Level: re-derived from the start once, by this reading, at every place where R or b enters, with the exact
exponents above; the R-free core (the Fourier and line identities, the separation, the drift) re-traced against
the text and against pull request 204's two re-derivations, not recomputed by code here. **Ineffective**: p₀ is
far beyond computation (density 3^2258 in the drift constant, K ≥ C, (t+t²)/p ≤ 1 needs p ≳ e^(0.4K); also
log₂ p > 200000/3 and d₀ ≥ 11,310,000).

## 6. What I only read; my slips

Only read, not re-derived: the Lean files (scan and compile reports of pull request 204 relied on); the O(log N)
Fourier ℓ¹ bound for an interval indicator (standard); the floor-exact line identity of §3.2 (pull request 204
tested it exhaustively); `own-window` §3's initial-mass and potential steps beyond their use of §2.1 (checked by
pull request 212's referees); the rest of `paired-heads` (§3 on). No numeric test of a split: none is in range.
My slips: none found in `FIRST.md` on re-reading; its item 4 used p^(−i/30) as a convenient weakening of
p^(−i/25+o(i)), stated as such. Nothing of mine is running on ivory; no machine other than ivory was used, so
my folder on the second machine was not created.
