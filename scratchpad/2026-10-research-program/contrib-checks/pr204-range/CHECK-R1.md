# Reading R1: C4.36 (O = `contrib/lumen/offset-words/NOTES.md`) at p^(7+δ) ≤ Q ≤ p^(15/2), O's own block sizes

Started 03:44 UTC (read by `date -u`). Files: `contrib-checks/pr204-range/R1/` (`FIRST.md`, written after reading O
whole and before opening any report; `margins.py`/`.out`, exact exponent margins; `counts.py`/`.out`, a small exact
counting check of O §4). Nothing computed on the M4. Contributed scripts and Lean files not run; Lean not read.
Not read, by the assignment: `R2/`, `CHECK-R2.md`, `pr212/`, `pr216/`.

Notation: R = Q, ρ = log_p R, b = pR = p^(ρ+1); the reading is ρ ≤ 15/2 (b ≤ p^(17/2)); n = 800, h = 801,
m = ⌊i/100⌋, D₀ = ⌊i/4⌋, d = ⌈p^(2/5)⌉, s = ⌊⌊(b+3)/5⌋/2⌋ ≤ b/10 + 1/2 (= b/10 when 10 | b, as in PR 214).

## 1. Breaking step

**None.** Every step of O §2 to §7 re-derived from the start holds at ρ ≤ 15/2 with n = 800, h = 801,
m = ⌊i/100⌋, with exact exponents below. The first step to fail as R grows is in O §4 at R > p⁸ (two places,
lines 315–318 and 329–330, both at ρ = 8); §4 (800, 80) fails at ρ > 80/9, §3.1 at ρ ≥ 17/2. At ρ = 15/2 the
tightest margin is the next-digit bound of O §4 (a factor p^(1/2)), then the (80, 8) top-string bound (p^(9/2)).

## 2. Completeness of the earlier lists (the question of this reading)

My list (`R1/FIRST.md`, 24 entries, each with O's line) set against the union of `pr204/CHECK-A.md`, `CHECK-B.md`,
`pr206/CHECK-A.md` (b), `CHECK-B.md` (b), `pr214/CHECK-A.md` (d), `CHECK-B.md` (d).

**On my list and on none of theirs as a range place (none breaks; all three are recorded so the list is closed):**

1. **O §6.2 line 571 / §7 line 581: the exponent of "p^(O(1))" grows linearly with ρ, so a "for large p"
   threshold moves with the range.** max A_i ≤ M·exp(cs) with M = O(h·N_*), c = K(L_*+2)/b, L_* = log N_*,
   N_* = 2|ℋ| ≤ 2(R + R^n + R^(n+1)). With s ≤ b/10 + 1/2: exp(cs) ≤ exp(K(L_*+2)(1/10 + 1/(2b))), and
   L_* ≤ ln 6 + 801·ρ·ln p = ln 6 + 6007.5·ln p at ρ = 15/2 (ln 6 + 5607·ln p at ρ = 7). So
   max A_i ≤ p^((801ρ/10)K + 801ρ + O(1))·e^(O(K)), i.e. about p^(600.75K) at ρ = 15/2 against p^(560.7K) at ρ = 7.
   §7 then needs s·p^(600.75K + O(1))·e^(−p^(1/4)/10) = o(1): p^(1/4) > 10(600.75K + 6017)·ln p. This threshold
   moves with ρ but is dominated by the ρ-free threshold p ≥ e^(0.4K) of (t + t²)/p ≤ 1 (pr204 B (G1)), K ≥ C ≈ e^1800.
   The earlier lists say "p^(O(1))" and "s/b = 1/10" but none names the ρ-dependence of the exponent through L_*.
   Harmless.
2. **O §3.1 line 159: the summed rounding term, b^(2m)·O(1/N).** Distinct from the interval-length inequality
   (line 126) that `pr214` A item 2 and B (G1) list. Exponent: (2ρ+2)m − i ≤ (17/100 − 1)i = −83i/100 at
   ρ = 15/2 (−84i/100 at ρ = 7); fails only at ρ ≥ 46.5. Harmless.
3. **O §5 lines 375 and 461: b ≥ p used silently** (|Z| ≤ C/p absorbs the λ-change O(1/b); O(b^(−2)) is absorbed
   into O(1/(pb))). Monotone in the right direction: a larger R only helps. Harmless.

**On their lists and missed by me: none.** Every item of the six lists is on mine: §3.1 boxes (my 2), interval length
(3), i ≤ p⁸ (4), N_* in ε_i (5), test count (7), v ≥ 9 (8), (v, t) bounds (9), O(R/p^n) (10, 14), O(1/(Rp)) = O(1/b)
(13), λ_j ≥ 3/4 via s/b (12), t_i ≤ e^K p^(1/4) via s/b (17), 2ε_(i−1) ≤ 1/b (18; on `pr206` A (b) only), growth via
s/b (21), ≤ p⁸ steps (23), m > h and i ≥ 160,600 (range-free; my "free" list).

**Conclusion on completeness.** With the three additions above, the list of places where R or b against p enters
O §2–§7 is complete by this reading; none of the three changes a conclusion. Places of O that I checked and found
free of R: §2 (union bound Σ(4l+3)/p = O(d²/p), weight (1 − (2d+1)/p)^(−2d)), §3.2 (line identity, p^(l−m)),
§3.3 (4^i·16^(2i), density ≥ 7/13, 2^(10i) against p^(−i/400)), §3.4 (class C needs only gcd(p, R) = 1; p^l words
per class), §5.1 (3^(2n), λ_j^(−2n)(1 + O(D + 1/p)), no cap when D < 1/10), (6)–(8) apart from items 16, 18, 19 of
FIRST.md, the count in §7.

## 3. Per section at ρ ≤ 15/2, with the exponents (all re-derived by me; fractions exact, `R1/margins.out`)

**§2 (sound, ρ-free).** Level-l letter = offset (fixed by lower digits) + R·quotient; quotient affine in the new
root digit t with slopes R^(−(l+1))(2y, 3y²), difference ∝ y(2 − 3y) ≡ −8 (y ≡ 2): ≤ 4l + 3 exclusions out of p;
Σ_(l<d)(4l+3)/p = O(d²/p) = O(p^(−1/5)); cap automatic as 2d + 1 ≤ ⌊p/2⌋; ν_i1 = 1 + O(d²/p), 1 ≤ i ≤ d.

**§3.1 (sound).** Box ⟺ X_k = R^(−i)y^k mod p^i in an interval of length p^r/R^m = N/b^m ≥ p^(i − 17i/200) = p^(183i/200).
Per box (i ln p)²(p^(−D₀) + p^(m−⌊i/2⌋+D₀)); the second via the shift y ↦ y + p^⌈i/2⌉t (preserves a = y mod p^m,
kills quadratic terms as 2⌈i/2⌉ ≥ i) and one unit class mod p^(⌊i/2⌋−g), conditional probability ≤ p^(m−⌊i/2⌋+D₀).
Over b^(2m) ≤ p^(17m) boxes: exponents 17m − D₀ ≤ −8i/100 + 3/4 and 18m − ⌊i/2⌋ + D₀ ≤ −7i/100 + 1/2, against −5i/100:
margin ≥ 2i/100 − 1 (O at ρ = 7: 3i/100). (i ln p)² is absorbed for i ≥ d whatever the upper bound on i (i²p^(−εi) is
decreasing for i ≥ 2/(ε ln p)), so O's "i ≤ p⁸" (line 160) is not needed; i ≤ s ≤ p^(17/2)/10 in any case.
Limit for these block sizes: ρ < 17/2.

**§3.2 (sound, ρ-free).** y = x + p^r z, 2r ≥ i: W(y) = W(x) + R^m(R^(−i)(2a, 3a²)z mod p^m) mod b^m, floors exact.
Characters surviving Π_l have p^l ∤ (u, v); constant on the line iff p^(m−g) | 2u′ + 3av′, probability ≤ p^(1−m+g) ≤
p^(l−m). (1): (8p^(−i/20) + p^(l−m))^(1/2) ≤ p^(−i/400) for i ≥ 160,600 (the 8 for 4: pr204 A's slip, immaterial).

**§3.3 (sound; R enters through N_* only).** Sign identity cost 4^i; Z_c density 1 + 2Σ_(k≤⌊p/2⌋)F_c(k)16^(−k)cos kt ≥
1 − 2Σ(3/16)^k = 7/13, E Z_c^k = 16^(−k)F_c(k) for all k ≥ 0 (zero above the cap); cost 4^i·16^(2i) = 2^(10i),
uniform in the R bins. ε_i = p^(−i/1000) needs N_*·e^(2t)·2^(10i)·p^(−i/400) ≤ p^(−i/1000): with N_* ≤ 6p^(801ρ),
801ρ = 12015/2, this holds once 3i/2000 > 12017/2 + 10i/log₂p + 2t/ln p, i.e. i ≥ about 4.0·10⁶ and log₂p > 20000/3;
both covered by i ≥ d = ⌈p^(2/5)⌉ for large p.

**§3.4 (sound, ρ-free).** C ≡ −v·R^(−j)·p^(−j) mod R^l is fixed by the depth-j root (p a unit mod R); each class
mod R^l has exactly p^l words; each exposed letter is uniform over p letters of one bin with equal completions;
weight ratio p/(m_c − k_c) turns this into "uniform among available", killed at the cap; for l ≤ h a bin has
≥ p − 1 − ⌊p/2⌋ ≥ 2h letters, so drawing on without killing is defined.

**§4 (sound; three R-places).** Count R + R^n + R^(n+1) ≤ 3p^(801ρ). Next digit at v ≥ 9 left:
(p^(v−1)/R + 1)/(p^v/R − 1) = (p^(v−1) + R)/(p^v − R) ≤ (p⁸ + p^(15/2))/(p⁹ − p^(15/2)) ≤ 2/p: O(1/p) (needs R = O(p⁸);
O, line 316, states it without naming R ≤ p⁸). Top strings: (p^v/(Rb^t) + 1)/(p^v/R − 1) ≤ 3/b^t ⟺ b^t + 3 ≤ 2p^v/R;
(800, 80): p^680 against p^(1585/2), margin p^(225/2); (80, 8): p^68 against p^(145/2), margin p^(9/2) (O at ρ = 7:
p^153, p^9). The case split (top 80; top 8 against below top 80, conditioning on the bottom 720; pairs ending before
n − 8 sequentially) covers every pair of positions. (3): proportion R^(−1)(1 + O(R/p^n)), R/p^n ≤ p^(−1585/2).
Exact small test (`R1/counts.out`, p = 5, 7, R ≈ p^(15/2), v = 9, 10, 1350 random classes): both counting bounds hold,
worst ratios 0.9957 and 1.0 (they are sharp counting bounds; identities only, not the regime).

**§5 (sound; R enters only through b = pR and §4).** λ_j = 1 − 2j/b ≥ 4/5 − 1/b ≥ 3/4 since s ≤ b/10 + 1/2.
(4): |Z| ≤ C/p; E|Z| ≤ 3^(2n)·O(1/R)·3/p = O(1/b); (5) R^(−1)(1 + O(D + 1/p))·(pλ_j)^(−1)(1 + O(D + 1/p)) =
(bλ_j)^(−1)(1 + O(D + 1/p)); double hit O(1/(bp)); drift O((D + 1/p)/b). No cap in the block when D < 1/10: used
≤ (1/4 + 1/10)p + 2h < ⌊p/2⌋. The constant C depends on n only (3^1600, (λ/(λ − D))^1600), not on R in this range:
the §4 constants at ρ = 15/2 are those of ρ = 7 up to factors 1 + O(p^(−1/2)).

**§6 (sound; R enters through L_* and 2ε ≤ 1/b).** (6) for 0 < t ≤ C_*p^(1/4): second-order error
O(t²E Z² + (t²/p)E|Z|) = O(t²/(pb)), first-order via |E[JZ]|; C independent of C_* once (t + t²)/p ≤ 1.
§6.1: t_i ≤ p^(1/4)e^(K s/b) ≤ e^(K/10 + K/(2b))p^(1/4); (7) with x = t_(j+1)D, V′ = V_j(t_j); C/b ≤ q;
2ε_(i−1) ≤ 1/b needs (i − 1)/1000 > ρ + 1 + log_p 2, i.e. i > 8,601 at ρ = 15/2 (covered by i > d).
(8) with c = q(L_* + 2). §6.2: W_i + 1 ≤ (1 + c)·max ⇒ A_i ≤ M e^(ci) ≤ p^(O(ρK)) (item 1 of §2 above).

**§7 (sound).** Mass with D ≥ 1/10 at depth j ≤ A_j e^(−t_j/10) ≤ p^(O(ρK))e^(−p^(1/4)/10); per step
ν_i1 ≥ ν_(i−1)1 − that − 2ε_(i−1); s ≤ p^(17/2)/10 steps (O's "p⁸", line 592, becomes p^(17/2)): total loss
o(1) (the ε-sum is geometric, ≤ 2p^(−(d−1)/1000)/(1 − p^(−1/1000))). ν_s1 ≥ 1 − o(1) ≥ 1/2.

## 4. The cap and the count of capped suffixes (PR 214 §4, (7))

- **The cap is O's own retained support.** O lines 72–75: bins are the R offset classes mod R (every c, bin 0 without
  the letter zero); a prefix is retained iff its 2i digits (both words together) are distinct, nonzero, and the
  number k_c of them in bin c is ≤ ⌊p/2⌋ for every c. F_c(k) = 0 above the cap (lines 79–83), §3.3's Z_c reproduces the
  cutoff exactly, §3.4 kills draws at the cap, and §7's lower bound is on ν_s1, the weighted mass of retained (capped)
  prefixes only. So "capped" costs nothing: it is exactly what O counts. PR 214 (3) (#{d ∈ E_η : d ≡ c mod Q} ≤ ⌊p/2⌋,
  E_η the letters of both low words) is k_c ≤ ⌊p/2⌋ on a repetition-free list. PR 214 says correctly that O's displayed
  theorem omits the cap.
- **The count.** ν_s1 = p^(−(s−1))Σ_(u ≡ 2 mod p) w(u)·1[retained], w(u) = Π_c p^(k_c)/(m_c)_(k_c) ≤ 3^(2s) (O: F_c(k) ≤ 3^k;
  in fact ≤ 2^k, so 4^s). Hence #retained ≥ p^(s−1)ν_s1/9^s ≥ p^(s−1)/(2·9^s). u ↦ η = Q^(−s)u mod p^s is a bijection on
  units mod p^s; Q^s η ≡ u mod p^s and Q^s | (Q^sη)^k, so the s low digits of y^k, y = Q^sη, are O's V_(k,s)(u) by CRT;
  η is a unit, so (3η², p) = 1 for p > 3. With 10 | b, O's s = ⌊⌊(b+3)/5⌋/2⌋ = b/10, PR 214's s. **|S| ≥ p^(s−1)/(2·9^s)
  follows exactly as PR 214 §4 derives it.** PR 214 §4's own numbers re-checked: Qb^80 ≤ p^(1375/2), Qb^8 ≤ p^(151/2),
  b^(2m) ≤ p^(17m), worst summed exponent −7i/100 + O(1), s ≤ p⁹ steps: all correct.

## 5. What the record may state

*C4.36 (O) holds, by its own written proof with its own block sizes (n = 800, h = 801, m = ⌊i/100⌋), for every
R prime to p with R ≤ p^(15/2) (the lower bound R ≥ p⁶ is unused), p ≥ p₀ (ineffective, of order exp(0.4·e^1800));
in particular its retained support, which includes the cap of at most ⌊p/2⌋ letters of the two words in every offset
bin mod R, has at least p^(s−1)/(2·9^s) classes η mod p^s at depth s, which is PR 214's Input 1.*
Level: written proof, contributed; at R ≤ p⁷ read line by line by two referees (PR 204); at p⁷ < R ≤ p^(15/2)
re-derived from §2 to §7 once, from the start, by this reading (R1), the range places also by PR 214's two referees.
Not formalised (the Lean files of PR 204 carry local lemmas only, per the PR 204 reports). What stays ineffective:
p₀ (through C ≈ e^1800 from n = 800, and the moving thresholds of item 1 of §2, which it dominates).
The same proof, by this reading, carries to R ≤ p⁸ without change of block sizes (both §4 places hold at ρ = 8,
the (80, 8) bound with a factor 2 only); this is information, not part of the requested statement.

## 6. What I only read, not re-derived

- The Fourier L¹ bound Σ_u|Î(u)| = O(log N) and its p^D-multiples version: standard, checked in outline only.
- The sign identity of TL.6 and Lemma D of C4-QD: re-derived directly from O's text; the cited notes not opened.
- Lean files of PR 204 (`Lifts.lean`, `Lines.lean`, `Potential.lean`, `Budget.lean`): not opened; their content is taken
  from the PR 204 reports. The contributed `check.py`, `reproduce.sh`: not opened (nothing rests on them).
- PR 214 §5 onward and C4.38 / C4.37 (Input 2): outside this reading.
- No numerical test reaches the regime; `counts.py` tests only two counting identities of §4 at small p.

## 7. My slips

- The first Python run on ivory (`margins.py`) was under `nice -n 19 ionice -c3 timeout 20` but without the `ulimit -v`
  cap of `TOOLS/IVORY-RULES.md` rule 2; the second (`counts.py`) had it. Both ended in under a second, load ≤ 0.19.
- No process of mine is left on ivory; nothing ran on the M4 (no folder made there).
