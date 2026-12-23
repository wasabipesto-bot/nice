# Referee report on EX/Q-WEYL.md (cubic Weyl sums to prime-power moduli)

Written 2026-12-23 16:13 UTC (from `date -u`) by a referee agent of this program, alone. Report under review:
`EX/Q-WEYL.md` (written 16:03 UTC) and `EX/q9/`. My folder: `EX/q9-ref/` (script `check.py`, output `check.out`).
Labels as in rule 8: **[P]** proved here, **[C]** verified by computation, **[R]** read (source, place), **[S]** a
source's claim (unchecked), **[J]** my judgement. "The author" = agent Q9. §n = section of Q-WEYL.md.

## Verdicts

| Item | Verdict |
|---|---|
| 1. Target, sums | **Right, with an attribution repair**: W(θ) is quoted word for word from `Q-CUBES.md` §6 (O1), not from REFEREE-Q2 §5 (which only re-derives the implication and adds the lower bound on \|S\|). The sums of Theorems B, C are exactly Theorem A's sums in C1's setting (k = 0, one run, B₃ = b^(2L), Q = q₀ = b − 1, P = class ∩ I_b, h = a·b^(2L)/q_h, p ∤ a) |
| 2. Theorem B | **Proved as stated**, uniformly in p (including p = 2, 3) and in r; valid for every σ ≥ 1, every interval (U may be negative), every q₀ prime to p. Worst ratio on 300 random exact instances 0.82 (0.019 when Z = 0); adversarial sweep 0.28 |
| 3. Theorem C, Corollary C′ | Theorem C **proved as stated**. C′ **proved with a repair** (the relative error is O(L ln b·b^(−L/6+5)), not O(b^(−L/6+5)); conclusion unchanged). It refutes W(θ) **exactly as written** (uniform over all levels b^L < q_h ≤ b^(2L)) for θ > 1/3. It does **not** touch the form the implication to Lemma Q actually uses (level-weighted; see below) |
| 4. Proposition D | **Proved as stated.** It can be sharpened (below): a level m contributes only if the band factor at position m − 1 is non-trivial |
| 5. "Top level x = 1 always binds" | **Wrong as worded, conclusion right.** Level-1 frequencies vanish identically unless S contains the top band position. The binding level is x* = (max S + 1)/L ≥ \|S\|/L. Proved here: no positional corollary beyond \|S\| < L/2 follows from Weyl + Theorem B + Proposition D (even sharpened) |
| 6. Route-S arithmetic | **Right**: 1/3 + η at x = 5/6 (λ = 1/3), 1/4 + η at x = 3/4 (λ = 1/2), 0.47 at x ≈ 0.97 (plain). One slip: at λ = 1/3, x = 2/3 the shortfall is η, not 0 |
| 7. Literature | Heath-Brown and Kerr quotations **checked against the text: correct**, with one overreach ("uniform in q, any q" is the author's gloss; HB states it for N ≤ q ≤ N^(3/2)). Milićević, Blomer–Milićević, VMVT, Postnikov/Gallagher/Iwaniec, Vaughan 4.1: correctly marked [S]/abstract; not checked by me |
| 8. Three "where it stops" paragraphs | Calculations right; the stopping claims are **judgements**. The A-then-B bound labelled "[P, the calculation]" is a heuristic sketch (unproved inequality "≲"); relabel [J]. Two unlabelled sentences (B-process "involution"; "4th moment with Weyl's sup") are [J] |
| 9. Public record | Two sentences at the end |

## 1. The target

[R] `Q-CUBES.md` §6 (O1): "Hypothesis W(θ): for b → ∞ prime powers, every class P mod b − 1 of I_b and every h with
b^L < q_h ≤ b^(2L), |E_(n∈P)e(hn³/b^(2L))| ≤ b^(−θL + o(L))." The author's quotation is verbatim; its source label
"REFEREE-Q2 §5" should read "Q-CUBES §6 (O1), implication re-derived in REFEREE-Q2 §5". [P] In C1's setting Theorem A's
step 3–4 sums are S_J(h) = E_(m∈J) e(h(t + Qm)³/b^(2L)) with Q = q₀ = b − 1 and J the whole class (no TOP, k = 0), i.e.
E_(n∈P) e(an³/q_h) with q_h = p^σ, rL < σ ≤ 2rL (Lemma 1 (iv) removes q_h ≤ b^L), a = h p^(−v_p(h)) a unit. Theorem B
sums exactly this (unnormalised), with Y = |I_b| and the same progression. Correct.

## 2. Theorem B

Re-derived every step [P]:
- (i) v_p(n) ≥ k = ⌈σ/3⌉ ⇒ p^σ | n³: contribution exactly N_k (n = 0 included). Correct.
- (ii) n = p^e u, P_e as stated (r₁ = r₀p^(−e) mod q₀ is legitimate since p ∤ q₀). κ = ⌈σ_e/2⌉, τ = ⌊σ_e/2⌋ ≥ 1 + δ_p because
  σ_e ≥ 2 + 2δ_p. CRT gives u = u_c + q₀p^κv on consecutive v; 2κ ≥ σ_e kills the v² and v³ terms (also for p = 2).
  β_c = 3au_c²q₀/p^τ ≡ x_c/p^(τ′) with τ′ = τ − δ_p ≥ 1, x_c a unit (it depends on c mod p^(τ′), and τ′ ≤ κ). Geometric sum
  ≤ 1/(2‖β‖). Fibres: c² ≡ x/(3′aq₀) mod p^(τ′) has ≤ 2 unit solutions (odd p, cyclic unit group) or ≤ 4 (p = 2), each
  lifting to p^(κ−τ′) classes mod p^κ: ≤ m_p p^(κ−τ′). Σ_(x=1)^(M−1) 1/(2‖x/M‖) ≤ M·H(⌊M/2⌋) ≤ M(1 + ln(M/2)) (checked also at
  M = 2). So |T_e| ≤ m_p p^κ(1 + ln q) ≤ m_p p^(1/2)q^(1/2)p^(−3e/2)(1 + ln q); Σ_e 2^(−3e/2) = 1.5469 < 1.55. Correct.
- (iii) σ_e is decreasing in e, so the e < k not in (ii) are exactly e* ≤ e < k; Z ≤ Y/(q₀p^(e*)) + 1, e* = ⌈(σ − 1 − 2δ_p)/3⌉.
  For p ≥ 5: σ − 3e ≤ 1 with 3e < 3k forces σ − 3e = 1. Correct.
- Final form: (1 + p^((1+2δ)/3)) ≤ 3p (p = 2: 2.26 ≤ 6; p = 3: 4 ≤ 9), 1.55·4 = 6.2. Correct.

Definitions: m_p = 4 (p = 2), 2 (p odd) is the bound for the number of square roots of a unit; 1.55 ≥ Σ_(e≥0) p^(−3e/2) at
p = 2; Z counts the n with e* ≤ v_p(n) < k, on which σ − 3v_p(n) ≤ 1 + 2δ_p and the sum is bounded trivially. Uniformity:
the constants do not depend on p, r, a, q₀, U, Y; r enters only through q = p^σ. Validity: all σ ≥ 1. It is non-trivial
only when p^(1/2)q^(1/2)ln q ≪ Y/q₀, i.e. at level x < 1 up to b^(O(1)); θ_B(x) = min((1 + x)/3, (1 − x)/2) follows [P]
(beats 1/4 iff x < 1/2, best 2/5 at x = 1/5).

**[C]** `EX/q9-ref/check.py` part A (run on ivory, `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I
check.py > check.out'`, load 0.2, about 2 s): 300 random instances, p ∈ {2, 3, 5, 7, 11, 13}, q = p^σ ≤ 2^40, q₀ ≤ 40 prime
to p, Y ≤ 2·10⁴, U ∈ {0, random in [−q, q], random up to 10¹²}, phases computed exactly from a·n³ mod q. Max |Σ − N_k|/bound
= 0.8158 (p = 7, σ = 1, where Z is the whole sum and the bound is trivially near-tight); max over instances with Z = 0:
0.0185; max |Σ|/(final form) 0.129; Theorem C (46 instances) max 0.0125; the Z-bound and "Z = 0 for p ≥ 5, σ ≢ 1" had no
violation. Part A2 (all small units a ≤ 21, p^σ ≤ 2^10, 3^7, 5^5, 7^4, four lengths, three offsets): max 0.2813.

## 3. Theorem C and Corollary C′ (the negative claim)

**Main term [P].** For p ≥ 5, 3 | σ: k = σ/3, Z = 0, and n with v_p(n) ≥ σ/3 have trivial phase, so they contribute
N_(σ/3) exactly; Theorem B with Σ_e 5^(−3e/2) ≤ 1.0982 gives the 2.2 constant. N_(σ/3) counts a progression of difference
q₀p^(σ/3) (CRT, p ∤ q₀) in an interval of length Y: Y/(q₀q^(1/3)) ± 1. Correct.
**[C]** part B: p = 5, σ = 6, q₀ = 24, |P| ≈ 41,700: E = 0.0399, 0.0395 (a = 1, 2) vs q^(−1/3) = 0.0400; p = 7, σ = 6: 0.0202,
0.0210 vs 0.0204; p = 11, 13, σ = 3: within 0.001 of q^(−1/3); p = 5, σ = 9 (q^(5/6) > |P|): 0.0087, 0.0052 vs 0.0080 (error
comparable, as predicted). |S − N|/√q ≤ 0.66 throughout.

**Quantifiers [P].** W(θ) is stated for every class P mod b − 1 of I_b, i.e. all n in the class, with no condition on
p-divisibility; since gcd(b − 1, p) = 1, every class contains its share p^(−σ/3) of multiples of p^(σ/3). It is stated for
every h with b^L < q_h ≤ b^(2L), one θ for all of them. Corollary C′ uses σ = 3⌈(rL + 1)/3⌉ ∈ (rL, rL + 3], admissible. So
C′ refutes **W(θ) exactly as written**, for every θ > 1/3, along prime powers b = p^r with p ≥ 5, b mod 5 ≠ 1 (one
subsequence suffices to refute a "b → ∞" statement). It equally refutes the A_b version (A_b is a union of classes mod
b − 1, and the multiples of p^(σ/3) are equidistributed among them). It would **not** refute a version over n prime to p
(for p ≥ 5 the complete unit sum is 0, §3 (a)); but C1 needs all n, so that version is not the needed input either.

**Repair to C′'s error term [P].** Relative error ≤ 2.2·p^(1/2)q^(5/6)(1 + ln q)/|P| + 3b^(2−L)q^(1/3) ≤
6.6(1 + (L + 3) ln b)·b^(−L/6 + 5) + 3b^(3 − 2L/3), using p ≤ b, q ≤ b^(L+3), |P| ≥ b^(L−2)/3. Write O(L ln b·b^(−L/6+5)), not
O(b^(−L/6+5)); still → 0, and the conclusion |E| ≥ ½b^(−(L+3)/3) for large b stands. The proof needs L > 30, i.e. b > 150:
**[C]** part C at b = 25 (|P| = 267,743, q = 5^12) shows |E| = 0.0042, 0.0006 against q^(−1/3) = 0.0016: the main term is
not visible at computable bases (q^(5/6)/|P| ≈ 36), as expected; the corollary is purely asymptotic.

**Which form the implication needs [P].** REFEREE-Q2 §5's proof of "W(θ) ⇒ Lemma Q for |S| ≤ (2θ − ε)L" bounds every
level by the same sup; Proposition D shows that what is used at level x is only θ(x) > (|S ∩ [0, xL)| − |S ∩ [xL, L)|)/(2L),
whose worst case over |S| = sL is min(x, s) − s/2. At the levels where C′ bites (x < 1/5) the need is ≤ x − s/2 < 1/5 <
(1 + x)/3. So the refuted uniform form is stronger than needed; the level-weighted form (W′ of §4, or "W(θ) at levels
x ≥ x₀" for suitable x₀) survives Theorem C. The correct restatement of O1's sufficient condition: **W(θ) restricted to
levels x ≥ θ + 1/4 − η (Weyl covers the levels below, since there min(x, s) − s/2 ≤ x − θ < 1/4 at s = 2θ)**, or W′;
this restricted form is not touched by Theorem C (there q^(−1/3) ≤ b^(−(5/4 + θ − η)L/3), and (5/4 + θ)/3 > θ for θ < 5/8). True statement for the record: W(θ) as written is false for θ > 1/3 and
was never needed in that strength.

## 4. Proposition D

Re-derived [P]: h′ = h mod b^L ≠ 0 (else κ(h) = 0 for h ≠ 0), ν = v_p(h′) < rL, v_p(h) = ν, q_h = p^(2rL−ν); for
s ≥ m = L − ⌊ν/r⌋ = ⌈σ/r⌉ − L the argument h′b^s/b^L is an integer, factor = mean φ_s; h′ with v_p(h′) = ν has its b-digits
below place ⌊ν/r⌋ zero, so the digit sum gives ∏_(s<m)W(φ_s)∏_(s≥m)|mean φ_s|; then Lemma 2, Lemma 1 (iii). Correct.
What it weakens: C1 needs one uniform saving b^(−L/4) at every q_h; Proposition D needs at level m only
b^(−θ(m/L)L) with θ(m/L)L > (|S ∩ [0, m)| − |S ∩ [m, L)|)/2 + εL.

**Sharpening [P; C part D].** For s = m − 1 the argument h′b^(m−1)/b^L ≡ η/b exactly (all lower digits vanish), with η
the b-digit of h′ at place ⌊ν/r⌋, which is non-zero (h′/b^(⌊ν/r⌋) has v_p < r). If φ_(m−1) ≡ 1 the factor is
mean_d e(−ηd/b) = 0. Hence **only levels m with m − 1 ∈ S contribute** (in the pure setting), and at those the factor at
m − 1 is |φ̂(η/b)| ≤ (2/b)^(1/2) instead of W. Checked: b = 5, L = 3, 20 random S ⊆ [0, L − 1): max |Ĝ(h′)| over b ∤ h′ is
9·10⁻¹⁵.

## 5. Does the top level bind? Positional corollaries

The sentence "the binding constraint is always the top level x = 1, where every position pays its full weight" is
**wrong as a statement about the sum** (by §4's sharpening, level-1 frequencies are absent unless L − 1 ∈ S; in O1's own
range S ⊆ [.01L, .99L] they are always absent) and **right as a statement about Proposition D's displayed bound** (which
uses W(1) ≥ 1 at trivial positions). The conclusion is nonetheless correct; the author's "shortened bands" paragraph
covers it. Exact statement [P]:

*Corollary D′.* Let θ(x) be any proved per-level exponent. Then |E_PΠ − μ| ≤ b^(o(L))·max_(m−1∈S)
b^((|S∩[0,m)| − |S∩[m,L)|)/2 − θ(m/L)L). With θ(x) = max(1/4, min((1 + x)/3, (1 − x)/2)) (Weyl, Theorem B) this gives pure
Lemma Q for exactly those S with |S| < (1/2 − ε)L, and no S with |S| ≥ L/2: take m* = max S + 1, x* = m*/L ≥ |S|/L; the
term m* has exponent |S|/2 − θ(x*)L; if |S| ≥ L/2 then x* ≥ 1/2, (1 − x*)/2 ≤ 1/4, θ(x*) = 1/4, and the exponent is ≥ 0.
No position of S (bottom, top, spread) helps; the sets with |S| < L/2 are already C1's. **No positional corollary beyond
C1 is available** [P]. That no other bookkeeping of the same ℓ¹ × per-level-sup type does better is [J].

## 6. Route S

Re-derived [P, arithmetic, given Q-ROUTES Prop. S with REFEREE-Q4's repair "proved modulo (2e) at w = λL/2"]: m = (1 − λ)L,
w = λL/2; a κ with t active (lowest-place) digits has F̂ factors = mean at the m − t digits it does not see, so the ℓ¹ mass
at "t active" is ≤ ((4 + ln b)√L)^t = b^(t/2 + o(t)) (|v_ψ| ≤ 1 so |mean| ≤ 1); q_h ≈ b^(L+w+t), level x = (w + t)/L ∈
(λ/2, 1 − λ/2]. Need θ(x) > (x − λ/2)/2 + η. Weyl covers x < 1/2 + λ/2; Theorem B covers x < 1/2 + λ/4 (subset). λ = 1/3:
open x ∈ [2/3, 5/6], need 1/3 + η at x = 5/6 (shortfall 1/12; at x = 2/3 shortfall η, not 0 as written). λ = 1/2: x = 3/4,
need 1/4 + η (shortfall η). Plain (λ ≈ 0.06): 0.47 at x ≈ 0.97. At the top level this coincides with Prop. S's uniform
ε > (1 − λ)/2 + η, as it must. Theorem C no obstruction ((1 + x)/3 > (x − λ/2)/2 always). The statement that the exterior
weight 1_(X_D)Φ(e) defeats any Weyl-sum route is [J], correctly labelled. Whether (2e) is proved at λ = 1/3 ("what is
proved today") I did not check.

## 7. Literature

- Heath-Brown, arXiv:0905.1869 [R, EX/q9/txt/hb-0905.1869.txt (downloaded papers or their text; not published) pp. 1–4]: "the exponent 3/4 ... has never been improved
  on" (for N ≤ q ≤ N², |α − a/q| ≤ q^(−2)): verbatim. Theorem 2 (pairwise coprime q₁q₂q₃, q₃ squarefree,
  N ≤ q ≤ N^(3/2), N ≤ min(q₁q₃, q₂q₃), the three-term bound): quoted correctly. §2: "S(a, 0; q) ≪ q^(2/3)", h = 0 term
  ≪ Nq^(−1/3), Lemma 1 for N ≤ q ≤ N^(3/2), Loxton–Vaughan (1), (2), conclusion S ≪ q^(1/2+2ε): correct. **Repair:**
  "uniform in q, any q" is not in the source (Lemma 1 is stated for N ≤ q ≤ N^(3/2)); mark it [J]. Theorem 1 conditional
  on abc: correct. The author's use (prime powers fail the coprime factorisation; x ≤ 1/2 range) is consistent.
- Kerr, arXiv:2101.08058 [R, EX/q9/txt/kerr-2101.08058.txt (downloaded papers or their text; not published) pp. 1–2]: Theorem 1 range q^(1/3+δ) ≪ N ≪ q^(1/2−δ/10+o(1)),
  bound (qN)^(1/4+o(1))q^(−δ/20); "(1) remains sharpest for d ≤ 5": verbatim. Use ("only for q ≥ N^(2+c)", useless at
  q = X^(2+O(1/L))): consistent.
- Milićević (Compositio 2016) and Blomer–Milićević (Ann. ENS 2015): abstract / search summary only, as the author says;
  the translation to "about 0.17 at length √q" is [J]; the abstract is not saved in `q9/`, so I could not check the
  quoted θ ≈ 0.1645 [S].
- VMVT pointwise exponent 1/(k(k−1)) (1/6 for k = 3), Wooley odd-cubic, Postnikov/Gallagher/Iwaniec, Vaughan Theorem 4.1:
  from memory or snippet, correctly marked [S]; agrees with my own memory [S], not re-read.
- The verdict "no published result gives a pointwise cubic saving > 1/4 at q ≈ N²" rests on HB's sentence (2009) and
  Kerr (2021) remark [R] plus memory: [J], correctly labelled.

## 8. The three "where it stops" paragraphs; labels

- Single split: θ_B and "trivial at q = X²" [P]; "the B-process is an involution there and gains nothing" is
  unlabelled and is [J].
- A then B: the optimisation (p^κ = X^(2/3), saving 1/6) is right arithmetic [P], but the input inequality
  |S/X|² ≲ p^κ/X + p^(−(σ−κ)/2) + p^((σ−κ)/2)/X is not proved (gcd(h, p) losses, logs, the incomplete quadratic sum): the
  label "[P, the calculation]" should read "[J, heuristic sketch; the optimisation is arithmetic]". "1/6 < 1/4" says
  nothing about other A/B schedules: [J].
- Higher moments: the exponent arithmetic |S| < (s − 2)L/(s − 1) is right [P] (Hölder, ‖Γ̂‖_(2s/(2s−1)) ≈
  b^(|S|(1/2 − 1/(2s))), ‖S‖_(2s) ≤ b^(L(2−s)/(2s))). "4th moment with Weyl's sup gives |S| < (L/2)(s − 2)/(s − 1)" is
  right arithmetic only given a 4th-moment bound O(1) over top-level h, itself unproved: [J]. "No mean value exists"
  is [J], labelled.
- Table §1: correct, except that the last column ("S at bottom") is the need of Proposition D's bound; by §4 above, for S
  at the bottom only levels x ≤ s occur. Parseval row: subtract the h = 0 term (harmless for q ≫ |P|).
- §0 item 4 and §1 "Reading (iv)" repeat the "top level always binds" wording: repair as in §5.
- W′ boundary: as written it starts at x = 1/4 + s/2 with Weyl below, but just below that point Weyl's margin is o(1);
  start W′ at x ≥ 1/4 + s/2 − η (or require θ > min(x, s) − s/2 + η on all of (0, 1] with Weyl counted). Then
  "W′ ⇒ pure Lemma Q for |S| ≤ sL" is proved by Proposition D [P].

## 9. For the public record

"For the cubic Weyl sums Σ e(an³/p^σ) over a residue class of length X that arise in the digit-band argument, an explicit
complete-sum bound O(q^(−1/3) + p^(1/2)q^(1/2) log q / X) (q = p^σ) is proved, improving Weyl's saving 1/4 only for
q < X^(3/2); and for p ≥ 5, 3 | σ, the sum is asymptotic to the share q^(−1/3) of n divisible by p^(σ/3) when q < X^(6/5−δ),
so the hypothesis W(θ), stated uniformly over all moduli in (b^L, b^(2L)], is false for every θ > 1/3. Neither fact moves
the pure quadratic lemma beyond |S| < L/2: the binding modulus is about X^(1+x*), x* = (max S + 1)/L ≥ |S|/L, where only
Weyl's 1/4 is known, so the open input remains a saving above 1/4 for prime-power moduli of size about X^(3/2) to X²
(the level-weighted hypothesis W′)."

## What I did not check; rules

Not checked: `EX/q9/checks.py` and `top.c` were not re-run (my own script replaces them); the Milićević,
Blomer–Milićević, Wooley, BDG, Vaughan, Postnikov sources; whether (2e) is proved at λ = 1/3; Q-ROUTES Prop. S beyond
REFEREE-Q4's account. Rules: all followed (alone; writes only in `EX/q9-ref/` and this file; nothing under /tmp; one
compute run of about 2 s on ivory under the IVORY-RULES wrapper, load read first (0.24); M4 not used; no model name;
nothing pushed or sent). `ps -o pid,ni,etimes,cmd -u $USER` at 16:13 UTC: nothing of mine running (the processes listed
belong to other sessions).
