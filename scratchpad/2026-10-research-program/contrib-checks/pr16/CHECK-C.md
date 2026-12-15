# CHECK-C — pull request 16, `contrib/lumen/run-growth/` (third, independent reading: the structure on scales)

Referee C. A predecessor in role C started 2026-12-15 03:13 UTC and was stopped at about 03:24; it left
`C/FIRST.md`, `C/WORK.md`, `C/t_struct.py`, `C/t_proj.py` with outputs. I resumed at 03:25 UTC (`date -u`). I
re-read `PROOF.md`, `NOTES.md` and `Growth.lean` in full, verified every line of `WORK.md` that I keep against the
text myself (below), read both scripts line by line (they test what they claim, from the mathematics, with negative
controls), and re-ran them: identical output (`C/t_struct.rerun.out`, `C/t_proj.rerun.out`). New: `C/t_slack.py`
(`.out`). Sections 1–7 were written before I opened `CHECK-A.md`, `CHECK-B.md`, `A/`, `B/`; section 8 after.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** No step fails. The pigeonhole on scales is exact, with room; the
dependence on k is carried wherever the count of blocks enters; the projection (13)–(14) is an exact identity
plus triangle inequalities, valid on any finite abelian group.

**Recordable statement.** Let b ≥ 2, m = b − 1, and n such that the base-b digits of n² and n³ together use each of
0, …, m exactly once. If the base-b word of n has k ≥ 1 maximal constant runs, then m < 10^(10^(30(k+1)³)). No
hypothesis on b − 1. (The proof supports ≈ 21(k+1)³ as written, and ≈ 2.5–11(k+1)³ with an exact entry count; §1.)

## 1. Scales, thresholds and the pigeonhole (question 1)

**All scales.** K = k + 1, z = ⌊log₁₀ log₁₀ m⌋ ≥ 30K³ (from the negated (1)). Only one family of scales, no second
parameter "T" in this proof: H_j = 10^(4(z+1)·10^(4j)), j = 0, …, 5K³ + 1, so H_{j+1} = H_j^10000 exactly. The 5K³ + 1
open intervals (H_j, H_{j+1}), j = 0..5K³, are consecutive, hence pairwise disjoint, each with ratio of logarithms
exactly 10⁴. An entry equal to an endpoint lies in no interval and is treated consistently: every later use is a
closed inequality ("≤ H", "≥ H^10000", "length ≥ m/H", "≤ m/H^10000"); `Growth.lean` `gap` has exactly this form
(x ≤ H i ∨ H(i+1) ≤ x, card ≤ n gives some i ≤ n).
Powers of the chosen H that occur: H^a for a ∈ {1, 2, 3, 4, 5, 7, 11, 17, 21, 22, 23, 34, 140, 141, 142, 143, 568,
569, 1562, 1707, 1850, 2000, 2698, 4130, 9998, 9999, 10000}. The largest one that must lie below q is 4H^4130
(in (10)), below H^10000 ≤ q; the largest that must lie below m (b) is 4H^2419 (lift additivity) and
H^10000 ≤ H_{5K³+1} ≤ m. Each recomputed by hand; all hold with wide margin.

**Entries (my own enumeration, from every place the proof makes a "≤ H or ≥ H^10000" dichotomy):**

| quantity | number | used at |
|---|---|---|
| m/l, run lengths | k | "some run is long"; prefix t ≤ (k−1)m/H^10000 |
| m/N, square intervals | ≤ C(K+1,2) − 1 gaps + 2 zero-phase cuts | long ⇒ linear block, else in E; anchor square piece |
| m/N, cube intervals | ≤ C(K+2,3) − 1 + 2 | long / E; anchor cube piece |
| g = gcd(X,m), cube intervals | same | anchor cube g ≤ H² ⇒ g ≤ H; B: g > H ⇒ g ≥ H^10000 |
| q = m/g, cube intervals | same | A: q > H ⇒ q ≥ H^10000 (needed by the bin lemma); B likewise |

Junctions: mn = Σ_{j=0}^{L}(a_{j+1} − a_j)b^{L−j} has K terms (the bottom one −a_L possibly 0, kept); (mn)^p has
at most C(K+p−1, p) distinct exponents (multisets), tested: maxima seen equal C(K+p−1,p) for all K ≤ 6, p = 2
(K = 5, 6 cubes: 34/35, 52/56 seen), never above (`t_struct.out`). Zero-phase positions carry digit 0 or m, so ≤ 2
in the whole output; trimming creates no interval. **My count: k + C(K+1,2) + 1 + 3(C(K+2,3) + 1) ≈ K³/2;
text's: k + K² + 2 + 3(K³ + 2) = 3K³ + K² + K + 7 ≤ 5K³ (iff 2K³ ≥ K² + K + 7, true from K = 2).** K = 2: 20 / 37 /
40; K = 3: 42 / 100 / 135; K = 10: 728 / 3117 / 5000. Pigeonhole exact (5K³ entries, 5K³ + 1 intervals).
Nothing else crosses the gap: split classes are used "even short ones"; gcd(s,m) of linear blocks is never compared
(the linear estimate is uniform in it); gcd(x²,m) ≤ H comes directly from the period bound; lift heights are
bounded directly. The entries do not depend on H (no circularity).

**(3) recomputed.** log₁₀ H_{5K³+1} = 4(z+1)·10^(20K³+4) ≤ 10^z needs 20K³ + 4 + log₁₀ 4(z+1) ≤ z; with z = 30K³ it
holds for K ≥ 2 (K = 2: 167 ≤ 240). 100L₀² ≤ 2.5·10^(2z+5) ≤ H₀; 20K³ ≤ H₀. **Slack (exact integer check,
`t_slack.out`):** with the text's 5K³ entries the proof needs z ≥ 20.9K³ (K = 2), → 20.0K³; with my count it needs
10.9K³ (K = 2), 6.5K³ (K = 3), 2.9K³ (K = 10), → 2K³. The 30 is safe.

## 2. Two-run lemmas in the k-run setting (question 2)

Everything in §§3–6 is per block, except these counts, each of which now carries K and is absorbed by
**20K³ ≤ H** (trivial here, since H ≥ 10^(4(z+1)) and z ≥ 30K³):
- number of A-blocks, B-blocks ≤ K³ + 2 ≤ H: used in "|Ĵ(h)| ≥ |Â(h)|/H" for (11), "one block ≥ H^−5" for (12), and
  "some block ≥ H^−142" in (10);
- number of linear blocks ≤ (K² + 2) + H(K³ + 2) ≤ H + H², so W(C) ≤ 1 + (H + H²)·100L₀² ≤ H⁴ (5);
- mass of E ≤ (K² + K³ + 4)/H^10000 + (5K² + 7K³ + 2)/b ≤ H^−9998;
- prefix of short runs t ≤ (k − 1)m/H^10000; anchor gap l − (p−1)t ≥ m/H − 2Km/H^10000, minus ≤ 10 losses, in ≤ 3
  pieces, one ≥ m/(4H).
Checked uses: **anchor** — gap (pt, t+l) in high-end indices has no junction (any tuple using a later change has
index ≥ t + l), X = x^p by telescoping; tested exactly on 4,094 gaps. Density Â(0), F̂(0) ≥ 1/(2H) from ONE block
each (no division by the number of blocks: the worry "largest block ≥ 1/K³" does not arise). **Linear estimate**
— uniform per block, no K. **Bin lemma and lifts** — per block; constants q ≥ 2V^19 (H^2698), V ≤ H^142 checked.
**Lift uniqueness/additivity** — four denominators ≤ H^569, |z| ≤ H^143: |difference|·product ≤ 4H^2419 < b; it
makes z_h independent of the block that produced it (needed because different A-blocks have different relations
tX ≡ τ). **Binary obstruction** — the two-run proof's gcd algebra (revised effective text, §5.2,
gcd(X₁,m) | V²(27U − 8V)) is **not used** here: intermediate gcds are moved to B by the scale gap and handled by
(10) at short-lift frequencies only, and the binary f² = f is replaced by P² ≃ cP. **Chain** — identity
z_{h0}L(3U² − 2U³) = 6L(D(U − U²)) needs pair/triple additivity on S only; constants: ‖D‖₂ ≤ H^17, ‖U − U²‖₂ ≤ H^−57,
RHS ≤ 6H^−40, LHS ≥ ½H^−25. All uniform in K. So the final exponent depends on K only through the number of
scale levels.

## 3. The projection (question 3)

What is projected: multiplication by the indicator C (an orthogonal projection of L²(ℤ/b) with A in its range,
AC = A), compressed to the span of the characters in S and read off on 2S. Precisely, with P = Σ_{h∈S} Â(h)e_h,
θ = B̂(0), c = 1 − θ: the pointwise identity (14) Q := P² − cP = P(P + θ − C) + (P − A)C + (A − P) holds for any
functions with AC = A; supp Q̂ ⊂ 2S; for h ∈ 2S the first product only sees (P + θ − C)^ on 2S − S = 3S (S = −S),
so with η₁ = max_{u∉S}|Â(u)| and η₂ = max_{3S}|(C − P − θ)^|: |Q̂(h)| ≤ η₂W(P) + η₁W(C) + η₁. In the text η₁ ≤ η and
η₂ ≤ η + max_{3S∖0}|B̂| + ‖Ê‖_∞ ≤ 2η by (10) (every element of 3S has a lift ≤ H^2000, as a sum of three) and at 0
(C − P − θ)^(0) = Ê(0) ∈ [0, H^−9998]. W(P) ≤ 2W(C): on S∖0, |Â − Ĉ| ≤ H^−141 + H^−9998 < η/2 ≤ |Â|/2. c ≥ Â(0)
since A, B disjoint. Then ‖Q̂‖_∞ ≤ H^−134, W(Q) ≤ H^11, ‖Q‖₂² ≤ H^−123. **Tested** (`t_proj.py`, re-run): (14),
supp ⊂ 2S and the coefficient decomposition exactly in F_p on 300 cases (indicators and general A with AC = A),
negative control AC ≠ A fails as it must; the bound in floating point on 391 indicator configurations (ratio ≤
0.46); the chain identity exactly on 120 cases, failing under wrap-around; lift additivity exactly, failing when
the height bound is violated. `Growth.lean` `projection` states precisely this coefficient bound.

## 4. Sanity cases (question 4)

**k = 1** (repdigit, K = 2, junctions {0, L, 2L}, {0, L, 2L, 3L}; my 20 entries, 41 intervals; bound 10^(10^240)).
Cube gaps have X = x³, −2x³, x³; the anchor gives gcd(x³,m) ≤ H, so every cube g ≤ 2H ⇒ ≤ H: **B is empty**, θ = 0,
c = 1, and the argument collapses to the binary-f chain argument of the two-run proof. Repdigits are excluded in
every base by Dan Stoyell's computer-assisted proof (`DAN12/C12/SKETCH.md`): consistent, far weaker.
**k = 2** (K = 3; 42 entries by my count, 100 by the text, 136 intervals; bound 10^(10^810)). Implied by the
Lean-proved `F12B.conj12_large` (no nice two-run root for b ≥ 10^(10⁹) + 1): consistent; here B can be nonempty,
which is exactly what the two-run proof handled by its gcd algebra and this proof handles by (10).

## 5. Gaps and slips (none changes a constant)

1. (§2, count) "remaining intervals number at most K² + 2 / K³ + 2": true; exact bound C(K+1,2) + 1, C(K+2,3) + 1.
   Not a gap, the source of the slack.
2. (§5, (11)/(12)) uniqueness of the lift at a mode is what makes the a = 5 lift at h₀ equal z_{h0} and z_h
   block-independent; the text says it ("uniqueness at a mode by using zeros"); one line: both lifts satisfy
   r ≤ H^569, |z| ≤ H^143, so take i = h, j = k = 0.
3. (§5) c ≥ Â(0) needs B̂(0) ≤ 1 − Â(0), i.e. A, B disjoint indicators: one line.
4. (§5, (13)) S ⊂ 3S (as 0 ∈ S) is what lets (10) be applied on S∖0 for W(P) ≤ 2W(C): implicit.
5. (§2) the lower-term bound: Σ_{e ≤ lo}|Z_e|b^e ≤ (Km)^p b^{i−2p−1}, divided by m^p b^{i+1} and times b gives
   K^p b^{−2p−1} ≤ b^{−p−1} < 1/(b m^p) (uses K ≤ b): stated without the arithmetic.

## 6. What was recomputed and tested; not checked

Recomputed by hand: every inequality of §§2–6 (list in `C/WORK.md` plus §§1–3 above). Tests (exact unless
stated): `t_struct.py` (digit formula (2) at 14,057 positions in 1,469 random k-run words, k ≤ 5, b ≤ 30,
zero-phase digits, linear form of squares, stride-q split of cubes, anchor X = x^p, junction counts),
`t_proj.py`, `t_slack.py`. Not checked: nothing with niceness as a hypothesis is testable (smallest relevant base
10^(10^240)); Lean not compiled (not my role).

**Lean** (`Growth.lean`, read in full): `gap` (pigeonhole on scales), `isolate` (bin = prescribed lift, the core
of (10)), `projection` (coefficient bound from (14)). Scan: only hits are the three `#print axioms` lines. These are
local lemmas, not the theorem.

## 7. Rule breaches of my own

One: my first `t_slack.py` compared 10^z as integers (z up to 160,000 by a linear search), ran past 120 s and was
moved by the harness to the background, its output file under `/tmp` on ivory; I stopped it with TaskStop at
once (about 03:30 UTC), rewrote the comparison on exponents, re-ran in < 1 s. The predecessor records one breach
(read the first 40 lines of the proof before writing `FIRST.md`).

## 8. Against the two earlier reports

Read at 03:32 UTC, after sections 1–7 were written. **Agreement:** same verdict, no error found by any of the
three; same reading of the anchor, (10), (14), the B-control on 3S only, and the pigeonhole with endpoint entries.
Their z_min = 167, 548, 1288 (k = 1, 2, 3) coincide exactly with my independent `t_slack.out` for the text's 5K³
budget. My gaps 2–5 overlap theirs (A's gap 2 / B's gap 4 = block counts ≤ H; B's gap 1 = my gap 5; A's text on
S ⊂ 3S = my gap 4); A's gaps 1, 3 (gcd(X/g, q) = 1 for m ∤ 2pX; |l| ≤ 2H^2000) and B's gaps 2, 3 (q ≥ H^10000 via
the q entry; gcd(x³,m) | gcd(x²,m)²) I also verified (`WORK.md`, §1 table) but did not list as gaps; my gap 3
(c ≥ Â(0) needs A, B disjoint) is in neither.
**What this reading adds:** (i) an exact entry count from the junction structure, C(K+1,2) + 1 square and
C(K+2,3) + 1 cube intervals, ≈ K³/2 entries instead of the text's 3K³ + O(K²), so the constant could be ≈ 2–11
(K-dependent, → 2) instead of ≈ 21 (theirs) or 30; (ii) the full list of powers of H and of every dichotomy that
crosses the gap (no unlisted entry); (iii) the two-run binary obstruction (gcd algebra) is not used here, and for
k = 1 the set B is empty so the argument reduces to the binary chain argument.
**One reservation on A:** "k = 1 is also implied by PR #4 with a = c" — not checked by me; the Lean form
`F12B.conj12_large` assumes a ≠ c, so it does not cover repdigits. k = 1 is anyway covered by the repdigit proof of
Dan Stoyell and by this theorem itself.
All three referees in this PR had the same breach (a huge exact power moved to the background by the harness).
