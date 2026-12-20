# PR 114 (`contrib/lumen/half-353/`): referee A

Read at the working copy of `~/projects/niceness-conjectures` (read-only), 2026-12-20, finished 02:29 UTC by `date -u`.
Working files: `contrib-checks/pr114/A/` (`FIRST.md` written before reading the proof; `margins.py` and
`margins.out`; `envelope_sanity.py` and `envelope.out`). Both scripts ran on eventeo in
`~/research/contrib-check-pr114-a/` (one process each, `nice -n 15`, `ulimit -v 3000000`, under a minute each).
`check.js` was read and not run.

## Verdict

**PROVED AS STATED.** I found no gap that needs filling, and every numerical margin holds at k = 353 in exact
rational arithmetic, with rigorous enclosures of ln 2 and π. The one tight inequality is (8), G⁴⁵ ≤ b. It holds
at k = 353 and fails at 351 and 352, so **353 is exactly the cutoff of this argument**. It extends to all larger k
by a derivative argument that is proved, not just asserted. Every other inequality holds from some k ≤ 140, and
each is monotone in k.

Minor slips, none of which matters:
- The spacing lemma (2) proves 64ε/(11ηH), stronger than the 16ε/(ηH) stated.
- In §6, 2000·b stands in for 2000·√b. This is conservative.
- In §4 the suffix sum is bounded by 2G^s where G^s already holds, because the next digit is the fixed trailing
  zero. This is conservative.

## Recordable statement

For b = 2^k with k ≥ 353 and 4 ∤ k, take any residue class r mod b − 1 and let A_r be the integers n with
ℓ_b(n²) + ℓ_b(n³) = b and n ≡ r. Then at least 0.79·|A_r|/√b of them have exactly b/2 digits < b/2 among the
ordinary base-b digits of n² and n³ together, leading digits included. Summing over the classes of the sieve gives
#{n ∈ A_b : S(n) = b/2} ≥ 0.79·|A_b|/√b.

This is conjecture 10's written cutoff lowered from k₀ = 36369 to k₀ = 353, at c = 0.79 (written proof, two-referee
bar; no Lean; it says nothing about the Lean theorem's witnesses).

The margins at k = 353 hold in exact arithmetic. (8) is the only one with small slack: G⁴⁵/b = 0.79422…. Every
other margin has slack of many orders of magnitude.

## Item (1): every inequality used at k = 353

Each inequality below was recomputed by `margins.py`, which uses Fractions throughout. The enclosures are:
- ln 2: 2·atanh(1/3) with a geometric bound on the tail, width < 10⁻³⁰.
- π: Machin's formula with alternating-series brackets, width < 10⁻³⁰.
- Square roots: integer isqrt brackets.

"Smallest k" is the least k₀ such that the inequality holds for every k with k₀ ≤ k ≤ 2000 (or 120 to 400 where
stated); beyond that range, the "Extension" column gives the reason it keeps holding. Where an exact value is given,
its enclosure is narrower than the digits shown.

| § | Inequality (as used) | At k = 353 | Smallest k | Extension to all k ≥ 353 |
|---|---|---|---|---|
| 4 | (8) G⁴⁵ ≤ b, G = 6 + 0.91 ln b | G⁴⁵/b ∈ [0.794222500143, 0.794222500144] | **353** (fails at 351, 352 with the lower enclosure of G) | proved: d/dk of 45 ln(6 + .91k ln2) is < 45/k < ln 2 for k ≥ 65 |
| 4 | contributor's majorant (6 + .91·.694k)⁴⁵ < 2^k | ratio 0.83819 | 353 | same argument (as in the text) |
| 4 | (7) paired column sum: 2 + (√2 + π/b)((2/π)(1 + ln b) + 1) ≤ G | 224.605 ≤ 228.660 | 3 | proved: slope 1.42·2/π = 0.9040 ≤ 0.91, intercept 4.33 ≤ 6 |
| 4 | free last digit: same with 2 in place of √2, ≤ 2G | 316.81 ≤ 457.32 | 1 | slope 1.28 ≤ 1.82 |
| 4 | √2 + π/b ≤ 1.42 | 1.414214 | 10 | monotone |
| 4 | 1/sin x ≤ 1/x + 1 on (0, π/2], i.e. x(1 + x) ≤ 6 at π/2 | 4.038 ≤ 6 | none (constant) | — |
| 5 | I ≤ 5 + 8 log_b T (needs 2²⁸ ≤ b) | holds | 28 | monotone |
| 5 | s ≤ 7 − i + 12 log_b T (needs 3·2⁴⁴ ≤ b, using 2V + 1 ≤ 3V) | holds | 46 | monotone |
| 5 | (10) w₂ ≤ 6 + 24 log_b T (86/k ≤ 1) and w₂ + w₃ ≤ 8 + 40 log_b T (140/k ≤ 1) | holds | 86 and 140 | monotone |
| 6 | (11) 2¹⁹b^(−102/45) < b⁻² ⟺ 855 < 12k | 855 < 4236 | 72 | monotone |
| 6 | 1 − 2^(−1/45) > 1/128 ⟺ 2·127⁴⁵ > 128⁴⁵ | 128⁴⁵/(2·127⁴⁵) = 0.7116 | none (constant) | — |
| 6 | both words covered at T₀ = b¹²⁸: k(b − 11)/5 > 43 + 1537k | holds | 13 | monotone |
| 6 | Q_{T₀} = 2²⁸b¹⁰²⁷ ≤ b¹⁰²⁸; W_{T₀} = 2⁴⁴b¹⁵⁴⁰ ≤ b¹⁵⁴¹ | holds | 28; 44 | monotone |
| 6 | prefix ≤ 2057 < D, suffix ≤ 1543 < D = 4096 | holds | none (constant) | — |
| 6 | dyadic: 2πb⁻²⁵⁵⁴ ≤ b⁻²⁵⁶ (interior length < b) | holds | 1 | monotone |
| 6 | blocks: ⌊(w − 2D)/1029⌋ ≥ b/4000, given w ≥ (2b − 7)/5 | holds | 16 | linear in b, positive slope |
| 6 | 0.96^(b/4000) ≤ exp(−b/10⁵) (ln(1/.96) ≥ .0408 > .04) | holds | none (constant) | — |
| 6 | exp(−b/10⁵) ≤ b⁻³⁰⁰ ⟺ b ≥ 3·10⁷·k ln 2 | holds | 30 | b/k increasing |
| 6 | (12) 2¹¹b^(−256 + 5658/45) < b⁻² | exponent −130.3 | 1 | monotone |
| 6 | 2D ≤ (b − 4D)/4, 2D ≤ w₂, b − 4D ≥ b/2 | holds | 16 | monotone |
| 6 | final: √(2b/(π(b + 1)))(1 − 16D²/(b − 4D)) − 2b^(−3/2) > .79 | lower bound 0.797884560802865 | 35 | each factor increasing in b |
| 6 | √(7/11) > .797 (797²·11 < 7·10⁶) | 0.635209 < 0.636364 | none (constant) | — |
| 1 | C10 Lemmas 1.2, 3.2: b ≥ 64 | holds | 6 | — |

The constant-only steps of §§2–3 were checked by hand, line by line. All of them hold:
- 5ηH/16; d²M ≥ 4; M ≥ 512d⁻⁴ and M ≥ 64d⁻²; 2⁸d⁻⁴; 2¹⁰ + 2⁸ ≤ 2¹².
- q ≤ 2¹¹T⁴; Σ_{q≤Q}√(32/q) ≤ 2√32·√Q = 2⁹T²; 2²⁴ + 9·2²⁰ ≤ 2²⁵.
- 2¹⁵T⁴ ≤ 2²⁶T⁸; M² ≥ 2³⁶T¹² is what is needed (the text states 2⁵²T¹⁶).
- 6·2²⁵ ≤ 2²⁸; 2³⁵·2⁶ ≤ 2⁴⁴ and 2⁴⁰·2⁴ = 2⁴⁴.

The identity behind (5), 4qlc³α₂ = c(2qB) − (cl + 2n₁)(6qlγ₃), was expanded symbolically and holds.
|cl + 2n₁| < 9bM follows from n₁ < 4bM.

The only inequality near its edge is (8). The text defines the threshold k = 353 by it. Everything else holds with
room to spare.

## Items (2)–(6)

**(2) Inverse estimates (§§2–3), derived independently.**
- **Spacing lemma (2).** This is Dirichlet with q ≤ ⌊8/η⌋ followed by reduction. Each z fixes l mod q because
  gcd(a, q) = 1. There are at most H|ν| + 1.5 values of z because 2qε ≤ 1/2, and each class contributes at most
  2ε/|ν| + 1 values of l.
- **Quadratic lemma (3).**
  - Van der Corput gives ≥ d²M/4 good shifts (d²M ≥ 4).
  - (2) applies at H = M, η = d²/4, ε = 4/(d²M), which gives ‖2qA‖ ≤ 2⁸d⁻⁴M⁻².
  - For the linear coefficient, the increments on each class mod 2q are 2qB + ν(2x + 2q). They lie in
    (λ/2, 1 − λ/2) and are monotone when λ > 4M|ν|.
  - The Kusmin–Landau telescoping bound gives 2/λ + 1 ≤ 4/λ, with |1/(1 − e(δ))| ≤ 1/(2λ), real part ½, and
    imaginary part ½cot(πδ) monotone.
  - Hence λ ≤ 4M|ν| + 8q/(dM).
- **§3 alternatives.**
  - Good shifts satisfy d_l ≥ 1/(8T²), Σ d_l ≥ M/(4T²) (needs M ≥ 4T²), and (3) applies because
    M ≥ 2¹⁴d_l⁻⁴ ⟸ M ≥ 2²⁶T⁸.
  - The weighted pigeonhole is correct.
  - (2) is applied twice on the same set of ≥ ηM shifts:
    - cube: ε = 2²⁰T⁸M⁻², which needs M² ≥ 2³⁶T¹²;
    - square: ε = 2²⁵bT⁸/M, which needs M ≥ 2⁴¹bT¹².
  - The multipliers 6qq′c³ and 4qq″c³ are ≤ Q_T.
  - The transfer to (4) uses exactly the (1) factors 64 = 2⁶ ≤ 2⁹ and 16 = 2⁴.
- **Length requirements at k = 353.**
  - w₂, w₃ ≥ (2b − 7)/5 holds because L ≥ (b − 1)/5 (C10 Lemma 1.1).
  - M ≥ b^((w₂−3)/2)/4 follows from (1).
  - (1) is C10 Lemma 1.2, which needs only b ≥ 64.
- **The two short-length ranges.** These are M < 2²⁶T⁸ and 2²⁶T⁸ ≤ M < 2⁴¹bT¹². For fixed M they are just ranges
  of T, and both are paid for in (10) by full masses:
  - G^(w₂) with w₂ ≤ 6 + 24 log_b T, giving 32G^(19+44 log_b T);
  - G^(w₂+w₃) with w₂ + w₃ ≤ 8 + 40 log_b T.

  Both are ≤ 2¹⁰G^(26+44 log_b T). No size of Z is left out.

**(3) Two-digit envelope (6)–(7).**
- The bound |φ|, |μφ₁| ≤ ψ = (2/b)|sin(πbt/2)|/|sin πt| holds. So do |sin(π(a + v)/2)| ≤ |sin(π(a + a′/b)/2)| +
  π/(2b) and 1/sin x ≤ 1/x + 1.
- Pairing a = r with a = b − 1 − r shifts the sine argument by the odd multiple (b − 1 − 2r)·π/2, giving
  |sin| + |cos| ≤ √2.
- The dependence is genuinely one step. The factor at position i is governed by the fractional digits a_{i+1} and
  a_{i+2}. In the chain sum a₁, a₂, … each step's column bound holds for every value of the next digit, and only the
  last letter of a string needs the supremum (bound 2G).
- Float sanity check (`envelope.out`; b = 64, 256, 1024, 5·10⁵ random points and adversarial points):
  - max(|factor| − envelope) = 0;
  - max column sum / G = 0.78;
  - free sum / 2G = 0.52.

**(4) §5.**
- Grouping by b^(i−1) < u ≤ b^i, with radius below W_T b^(1−i−w), is correct.
- The enlarged prefix arc has length < 2b^(−p) ≤ b^(−2i), so it holds at most 2 centres.
- Each centre arc is shorter than b^(s−w), so it meets at most 2 cells.
- This gives 16G^(p+s) per group. With G/(G − 1) ≤ 2 the sum is 32G^(13+20 log_b T).
- **Edge-only use of (9) in §6.** At T₀ all p ≤ 2057 and s ≤ 1543 are < D and p + s ≤ w. So the fallback to G^w is
  never needed, and a weight that bounds only the edge factors (interior factors ≤ 1) satisfies the prefix/suffix
  hypothesis. This is correct.

**(5) Shifted binomial and 0.79.**
- C10 Lemma 8.2 needs 2|x| ≤ M′/2 with |x| ≤ 2D, i.e. 2D ≤ (b − 4D)/4, which holds (b ≥ 12D).
- Lemma 8.1 gives c_{M′/2} > √(2/(π(b + 1))).
- The exact lower bound at k = 353 is 0.797884560802…, against 0.79.
- Fourier inversion with the uniform error < 2b⁻² costs 2b^(−3/2).

**(6) Uses of C10.**
- Lemmas 1.1–1.2 and 3.2 need b ≥ 64.
- §2.3 needs 4D < b and 2D ≤ w₂.
- Lemmas 2.1, 3.1 (‖t‖ ≥ r/b), 3.3 and 6.2 (re-derived inline in §6 with K = 1028) have no size condition.
- Lemmas 8.1–8.2 need m ≥ 1 and 2|x| ≤ m.
- Each is used as stated.
- §7 (k ≥ 720, D = 705, K₁ = 238) and §9 of C10 are not used: the contribution replaces C10 §§4–7.

Nothing in C10 that is used needs k > 353.

## Not checked

- The statement at small k. The theorem claims nothing there; that is referee B's test.
- Wallis' product itself. It is classical, as in C10.

## Rule notes

- No Lean files, so nothing to compile.
- Nothing was written under /tmp. Computation ran on eventeo only.
- Nothing of mine is left running on ivory or eventeo (checked with `ps`).
- The `ps` listing on ivory incidentally showed command lines of other sessions, including referee B's M4 command.
  I did not read B's files.
- Timing: the assignment says referees start after 14:00 UTC on 2026-12-20. I was launched and finished at about
  02:29 UTC the same day. I am noting this, not acting on it.
