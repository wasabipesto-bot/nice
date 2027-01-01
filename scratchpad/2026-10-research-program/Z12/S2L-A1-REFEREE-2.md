# S2L-A1, second referee: Theorem 3 (Case B), Corollary 3A (Case A) and the lemmas under them

Referee leg of brief `Z12/BRIEF-S2L-A1-REFEREE-2.md` (2027-01-01), on `Z12/S2L-A1-MAJOR.md` as it stands after its two
rounds of repairs (406 lines). One referee, independent of the author and of the three earlier referees. Labels:
**[V]** proved by me in full, or verified by an exact computation (named); **[R]** read and agreed, not checked line by
line; **[J]** judgement. Programs and outputs: `Z12/s2l-a1-ref2/`. Nothing about the existence of nice numbers is
claimed by anyone here.

## 1. Verdict

- **Theorem 3 stands as stated** at the parameters at which Theorem 20′ of `Z12/S2L-A2-MINOR.md` uses it (κ′ =
  (κ + 5/32)/2, ε = min(5/32 − κ′, 1/10), 0 < ρ ≤ min(2·10⁻⁶η, εη/8), C₀ ≥ 10⁸, b satisfying (b1)–(b6)): every step,
  0 to 6, is correct; the exponent 5/32 = (1 − 3/8)/4 comes out exactly as claimed [V]. I found no gap that needs
  more than a sentence; three slips in the written proof (Lemma 9's printed inequality, two constants of Step 4) do not
  touch any statement (§4).
- **Corollary 3A stands as stated** (≤ e^(−100b) + 2e^(−101b) under (b1)–(b7), C₀ ≥ 10⁸, (b8) for the main term and
  (b5′) for the errors of Steps 3–4; (b5′) follows from (b11) as the A2 report shows, which I checked [V]). One error
  term (the second one of Step 4) is not named in Case A; it is smaller than the named ones (§4, G3).
- **Lemmas 1, 2, 3, 4, 9, 10, 11, 12, 13: proved** (9 with a correction to its proof, not to its statement). The
  factorisation, the l-sum identity, the CRT split, the two-lift inequality and Lemma 13's spacing and fibre
  structure I derived myself before reading the proofs (`Z12/s2l-a1-ref2/FIRST.md`) and they agree with the report.
- The record may say: "Theorem 3 and Corollary 3A of S2L-A1 are proved (two independent full readings; second
  referee's corrections are to the proof of Lemma 9 and to constants only)". It must not say that (20) or Theorem 20′
  is proved on the strength of this report: the minor arcs (Lemma 16 / Theorem M) are outside it.

## 2. Independence and what was read

Before `FIRST.md`: Part 1 of the report; the Part 2 block, which prints the statements of Lemmas 1–4 and 9–13 with
their short proofs interleaved (so those short proofs were seen with the statements; FIRST.md says so); the statement
of Theorem 3 and §3.0; the statement of Theorem 20′ and §2.2–2.4 of the A2 report. After FIRST.md: Part 3 (Steps 0–6,
Corollary 3A), Parts 4–5, the report's own list of repairs (which names the earlier referees' items C1–C4 by their
effect; it is part of the report), A2's Lemma B and (b11) (to judge Corollary 3A's (b5′)), and for Part 1 the Lean
definitions `fractions`, `core`, `splice`, `rewritten`, `kernel`, `weight`, `functional` (single statements). The
earlier referee reports and the diff against the before-repairs copy were opened only after §1–§5 of this file were
written (§6); the earlier referees' folders, the author's programs and the outside sketch were not opened.

## 3. Verdicts, lemma by lemma and step by step

| Item | Verdict | Note |
|---|---|---|
| Part 1: D is the Lean functional; the class 𝒞(ρ) | PROVED AS STATED [V] | Θ symmetric mod 1 (u/q ↦ (q−u)/q, 0 ↦ 0), so the cosine kernel is Σ e(·); summing z gives P_ΘM₂ ⊗ P_ΘM₃. Rate arithmetic [R]. |
| L1 factorisation (30) | PROVED AS STATED [V] | own derivation; brute-force DFT check T4(a) |
| L2 boxes | PROVED AS STATED [V] | uniqueness by the coprime/b-smooth split; ℓ^w > B makes b^w·(smooth part) 2-adic; denominators ≤ B²b^w ⇒ centres ≥ B⁻⁴b^(−2w) apart > 2B/D_min |
| L3 core bounds | PROVED AS STATED [V] | |Δ| ≤ 3 is all Steps 1 and 6 use; the "model's share" clause is not used by Theorem 3 |
| L4 cleared boxes | PROVED AS STATED [V] | count H³·(4/3)4^(G−w)·b^(2w)(2B+1)²; total ≤ 226H⁷B³4^G b^(−3G/4) ≤ 300…; (b7) |
| L9 complete cubic sums | PROVED WITH A CORRECTION (proof only) [V] | C-L9a, C-L9b below; statement and constant 2.2 hold; T1: max |S|p^(k/4) = 1.554 |
| L10(a), (b) | PROVED AS STATED [V] | gcd(2^d, A, C) ≤ 2^(2w); gcd(q, A, C) \| (b−1)³; the loss (b−1)^(3/4) is real (T1) |
| L11 two-lift, lift sum | PROVED AS STATED [V] | √2 is attained (T2); 1 + √2/b for phased; induction on fibre sums |
| L12 grid envelope | PROVED AS STATED [V] | σ ≤ 3 + H_(b/2) ≤ 4 + ln b; T2 max σ/(4+ln b) = 0.57 |
| L13 short block | PROVED AS STATED [V] | y determines θ; fibres are Lemma 11's over all a mod 2^d; spacing 1/(4Q²2^d) > b^(−m); ⌊(G−w)/m⌋ ≥ 7G/(16m) |
| Step 0, 1 | PROVED AS STATED [V] | Top: i − w ≥ L_j − v − w ≥ d; atoms π(b−1)-Lipschitz; Σ_(i<L−v) b^(i−L) ≤ b^(−v)/(b−1) |
| Step 2 (l-sum) | PROVED AS STATED [V] | exact; λ-set independent of l since D_j b^(−w) l ∈ ℤ; T4: identity to 10⁻³⁰ |
| Step 3 (replacement) | PROVED AS STATED [V] | done after the l-sum, at each λ; #(θ,d,a,λ) ≤ H³B²log₂(2B)(2B+1)² |
| Step 4 (completion, CRT) | PROVED, two constants absorbed [V] | C-S4 below; partial summation gives p₀(2 + 8πB) per class |
| Step 5 (Dirichlet) | PROVED AS STATED [V] | avg ≤ 2M/N + 1 + ln M, M = 2B+1 ≤ N = b^v; T2 max 0.77 of 3 + ln(2B+2) |
| Step 6 (assembly) | PROVED AS STATED [V] | Q-sum 58.2 ≤ 59; d-sum ≤ 11·2^(−(5/32−ε′)G); b^(3.85) ≤ b⁴ |
| Theorem 3 | PROVED AS STATED [V] | at κ′ and the ρ-range of Theorem 20′ |
| Corollary 3A | PROVED AS STATED, one term unnamed [V] | G3 below; main term by (b8), errors by (b5′) ⇐ (b11) |
| Part 5(a) cube identity | PROVED AS STATED [V] | T5: exact for F ≤ 18; transfer of N9.1's argument [R] |

## 4. Corrections and gaps, in full

**C-L9a (Lemma 9(i), p ∤ A; proof only).** The printed inequality |S|² ≤ p^(−k) + p^(v(6)/2)(1 + p^(−1/2))p^(−k/2)
is wrong in its first term for p = 2, 3: the u with v(u) ≥ k − v(6) have |G_u| ≤ 1 and total weight p^(v(6)−k), so the
correct form is |S|² ≤ p^(v(6)−k) + p^(v(6)/2)(1 + p^(−1/2))p^(−k/2). The constants printed beside it, 1.85 (p = 2) and
1.94 (p = 3), are those of the correct form (my values 1.848 and 1.932, attained at k = 2; k = 1 is covered by |S| ≤ 1),
and 1.57 for p ≥ 5 is conservative (correct form: 1.376). Statement unaffected [V].

**C-L9b (Lemma 9(i), p = 2, v(A) = 1, C odd; proof only).** Here G_u never vanishes and the Gauss bound gives
|S|² ≤ 3.414·2^(−k/2) + 4·2^(−k) (the u with v(u) ≥ k − 2 weigh 2^(2−k)); this is ≤ (1 + 3.414)2^(−k/2) only for
k ≥ 4. For k ≤ 4 the trivial |S| ≤ 1 ≤ 2.11·2^(−k/4) holds (2^(4/4) = 2 < 2.11). So |S| ≤ 2.11·2^(−k/4) for every k,
as claimed; the proof needs this one sentence [V]. (Exact values, T1: |S|2^(k/4) ≤ 1.554, at k = 3.)

**C-S4 (Step 4 and Corollary 3A, constants).** The completion errors are errors of the n-sum, and the main term
carries 𝔉₀·Top with |𝔉₀| ≤ 3, |Top| ≤ 1; and |∏_j e(−λ_jz_j/D_j) − 1| ≤ 2·2πBb^w/D_min (two coordinates). Both
factors are missing from the printed error sums. They are absorbed by the slack of the counts: #(θ,d,a,λ) ≤
4.5H³B⁴log₂(2B), so 3·4.5H³B⁴log₂(2B) ≤ 10H³B⁵ (Case B) and 3·9B⁷log₂(2B)·27 ≤ 5·10³H⁴b³·B⁷ (Case A), since log₂(2B) is
far below B and H⁴. No condition changes [V].

**G3 (Corollary 3A; filled).** Corollary 3A lists, for Step 4 in Case A, only the partial-summation term. The second
term, from dropping e(−λ_jz_j/D_j), is ≤ 3·9B⁷log₂(2B)·4πBb^w·|𝔟|/D_min ≤ 340B⁸log₂(2B)b^(w+1−2L)|A_b| (one band,
D_min ≥ b^(2L−1)). The honest first term is ≤ 3·9·27·B¹⁰log₂(2B)b^(w+1) ≤ 1458·log₂(2B)B¹⁰b^(w+3−L)|A_b| (|A_b| ≥
b^(L−2)/2). Their sum is ≤ 10⁴H⁴B¹⁰b^(w+6−L)|A_b| (as log₂(2B) ≤ H⁴b³/2), hence ≤ e^(−101b)|A_b| by (b5′): the printed
total 2e^(−101b) holds; the proof should name the term. Theorem 20′ is unaffected [V].

**Remarks, no change needed.** (i) Lemma 13 is applied with Q ≤ H, but it is the cap q ≤ B of Lemma 2 that makes
8Q²2^d ≤ 8B³ and so (b3) sufficient; worth a parenthesis. (ii) Step 6 sums the bands with the Step-4 error not
proportional to |𝔟|; at b ∈ F₂ there is one band (A2 Lemma B(i)), so "3·2^(−G)" is right. (iii) The sketch's worry
about the model's share in Case B does not arise: Step 6 bounds |Δ| ≤ 3 and takes all saving from the n-sum, which is
common to the word and the model. (iv) The saving 2^(−(d−2w)/4) is not sharp (the true exponent is nearer 1/3; T1's
1/3 column stays ≤ 2), so κ < 5/32 is a limit of this proof, not of the sums.

## 5. Own computations and mutants

All programs are mine, written before I opened the author's; pure Python, exact integer or rational phase arguments
reduced mod 1 before the exponential. T1–T4 ran on the M4 at nice 19, one process at a time (≈ 15 min in all); T5 on
ivory (< 1 s).

- **T1 `t1_cubic.py` → `t1.out` (Lemmas 9, 10).** (i) Exhaustive over A, C, E mod p^k up to 2¹⁰, 3⁶, 5⁴, 7³, 11², using
  that m ↦ m + h maps (A, C, E) to (A, C + 3Ah, E′), so C may be taken mod gcd(3A, p^k) (checked against all A, C at
  2⁵, 3³, 5²; a first attempt that also multiplied the phase by a unit was wrong, since a Galois conjugate need not
  have the same modulus, and was dropped). max |S|p^(k/4) = 1.554 (2³), 1.509 (3³), 1.082 (5), 1.102 (7), 0.975
  (11); it falls below 1 for 2^k ≥ 2⁶. (ii) 143 397 sums with p | A, C, p ∤ E: all zero. (iii) every M ≤ 40, all A, C,
  E mod M: max ratio to 2.2^(ω(M))(M/gcd(M,A,C))^(−1/4) = 1 (at M = 1). Lemma 10(a): b ∈ {14, 22, 34}, w = 1 (d ≤ 9)
  and w = 2 (d ≤ 7): max ratio 0.455. Lemma 10(b): b ∈ {14, 22, 34, 38}, q < 70 coprime to b, all classes: max ratio
  0.146; at q = (b − 1)², θ = (0, 1/q) the sum is exactly 1 against q^(−1/4) = 0.16–0.28, so the factor (b − 1)^(3/4)
  is needed. **Mutants:** exponent 1/2 in place of 1/4: max |S|p^(k/2) grows (4.00 at 2¹⁰, 5.96 at 3⁶): fails, as it
  must (the m ≡ 0 terms of e(m³/p³)). Exponent 1/3: stays ≤ 1.99: holds (Hua), so 1/4 is safe but not sharp.
- **T2 `t2_lift.py` → `t2.out` (Lemmas 11, 12, Step 5).** Two-lift, general masks: random f ≤ 1.392, a constructed f
  attains √2 to 12 digits (the inequality is sharp). Phased: max (|φ(x)| + |φ(x+½)|)/(1 + √2/b) = 0.99965 over b even
  ≤ 100, 1000, 4000. Lift sum: 162 exhaustive cases (b ∈ {6, 10, 14}, d ≤ 6, θ ∈ {0, two odd fractions}, mixed phased
  and adversarial masks, every y ∈ X_j, j ≤ d + 2): max fibre sum / ∏c = 1.000000. **Mutant** c = 1 + √2/b also for
  non-phased masks: ratio 1.284, fails. Lemma 12: max σ/(4 + ln b) = 0.573 (sup sampled, 61 points per interval). Step
  5: average of min(2B + 1, 1/(2‖y − z/N‖)) over N ≥ 2B + 2 points ≤ 0.769·(3 + ln(2B + 2)); with the exact kernel and
  a non-integer offset ≤ 0.434·(…). **Mutant** N = 2 < 2B + 2: 410 times the bound, so (b6)'s first half is needed.
- **T3 `t3_short.py` → `t3.out`, `t3b.out` (Lemma 13).** b ∈ {14, 22}, w = 1, G ∈ {9, 11}, Q ∈ {4, 8, 16}, d ≤ 3, up to
  270 336 points (θ, a), r₀ ∈ {0, 1, 2, 16}, masks random phased, χ = 1, or aligned so that 𝓛(x*) = 1 at one point.
  In every run: each cell of side b^(−m) holds at most one pair y = b^(j₀)x, and y determines θ. Σ𝓛 ≤ 1.0 throughout
  (aligned: 1.000, 0.037, 0.094, 0.010), against bounds 10⁵–10¹⁵: the lemma holds with a large margin at toy sizes, as
  its (4 + ln b)^(2m) predicts. **Mutant** m − 1: cells with 2 and 4 pairs at b = 22 (the spacing claim then fails);
  at b = 14 the spacing has slack and the mutant does not fail.
- **T4 `t4_box.py` → `t4.out`, `t4b.out` (Lemma 1; a Case-B box sum at a toy base).** Lemma 1 by brute-force DFT
  (b = 14, L = 4, core 2 digits, |Θ| = 7, 40 k): |Φ̂ − formula| ≤ 3.3·10⁻¹⁷, |Ψ̂ − formula| ≤ 1.7·10⁻¹⁸. Box sums: b = 14,
  one band n ∈ J with n² + n³ ≡ 0 mod 13 (two classes), L₂ = 9, L₃ = 13, G = 2, w = 1, v ∈ {1, 2}, H = 5 (|Θ| = 7),
  B ∈ {4, 8}, θ ≠ 0 (q = 3, 5, 15) and θ = 0, d ∈ {2, 3} (Case B: d > G − w), exceptional masks in the mid, core, bottom
  and top blocks, other masks phased with a character per position (random, or aligned with the centre so that Δ is
  of size 1). X_direct = Σ_(l,λ) Ĉ(k)N(k) computed from the definitions; each step's object computed separately.
  Aligned run (`t4b.out`, four boxes): Step 1, 𝔉 and Top independent of l: deviation 0. Step 2, X_direct = Step-2
  form to ≤ 1.7·10⁻¹⁴ (|X_direct| up to 2.69). Step 3, sup_λ|𝔉 − 𝔉₀| ≤ 0.031 against 70H²Bb^(−v) ≥ 71. Step 4, CRT
  E_c(P) = E_c^cop·E₂ on a full period to ≤ 1.7·10⁻¹⁷; partial summation inside its bound. Step 5, max_n|𝒯(n)| ≤ 0.89
  against (3 + ln(2B+2))² ≥ 28. Step 6: |𝔉₀| ≤ 3𝓛(x), |E₂| ≤ 2.2·2^(−(d−2w)₊/4), max_c|E_c^cop| ≤ 2.2^(ω(q))
  (b−1)^(3/4)q^(−1/4) in all four, and |X_main| ≤ |𝔟|(3 + ln(2B+2))²|𝔉₀||E₂|max_c|E_c^cop| (e.g. 3.25 ≤ 132.5, 0.51 ≤
  24.8); the actual |X_direct − X_main| (Steps 3–4 together) is 0.02–0.77, far inside their printed bounds. The first
  run (`t4.out`, random characters) passes too but trivially (|Δ| ≈ 10⁻¹⁹). **Mutants (order of summation):** absolute
  values taken before the l-sum multiply the total by 13–47 (the lost b^(2w)-type cancellation), before the λ-sum by
  3.5–15.5: the printed order (l exact, λ inside the Dirichlet kernel) is the one that is needed.
  Theorem 3's own bound C·b⁴·2^(|T|/2)·2^(−κG) is vacuous at toy sizes (C ≥ C₁, ln C₁ up to 4·10¹³); the test is of
  each inequality of the chain, with its printed constants, on the actual box.

## 6. Against the earlier referees

Read after §1–§5 were written: `Z12/S2L-A1-REFEREE.md`, `Z12/S2L-A2-REFEREE-A.md`, `Z12/S2L-A2-REFEREE-B.md` (verdicts and
every passage on A1), and the diff of the second repair round. I referee the repaired text, so each earlier correction
was already applied when I read it; "found" below means my own check reached the same conclusion on the repaired text
or predicted it in `FIRST.md`.

| Earlier item | Mine | Accept? |
|---|---|---|
| A1 ref C1: (b6) second half "≤ b²" false for large b, incompatible with (b2) at C₀ ≥ 250; read "≤ b³", Step 6 b^3.85 ≤ b⁴ | Not seen unrepaired. I verified the repaired (b6) and the b^3.85 bookkeeping; the arithmetic of C1 is right ((6·10⁻⁴η·b ln b)² ≤ b² needs ln b ≲ 1667/η) | yes |
| A1 ref C2: in Case A q runs to B, so #θ ≤ B³, p₀ ≤ B²b^w; (b5) covers the counts at level 2^(−G) | Found independently on the repaired text (C-S4, G3: same counts, plus the factor 3 and the unnamed second Step-4 term, both absorbed) | yes |
| A1 ref C3: Lemma 4 needs (b7); Lemma 2's disjointness needs D_min > 2B⁵b^(2w) | Verified on the repaired text (my count 226H⁷B³4^G b^(−3G/4), theirs 12.5·…, both ≤ 300·…) | yes |
| A1 ref C4: Σ2^(−k/40) = 58.21; index slip y₁, y₂ | 58.2 found independently (FIRST.md (vi)); the indexing is right in the repaired text | yes |
| A2 ref B C1 (and ref A's addendum): Case-A errors of Steps 3–4 are only 2^(−G) by (b5); need (b5′), implied by (b11) | Predicted in FIRST.md (delicate point 4: "(b5) cannot do it"); on the repaired text I checked (b11) ⇒ (b5′) line by line | yes |

Not accepted: the A1 referee's sentence (their C4 and their Lemma 9 paragraph) that Lemma 9's printed constants
1.85/1.94/1.57 are "looser than mine (1.77/1.82/1.38) because p^(−k) ≤ p^(−k/2) is used", and their reading of the
v₂A = 1 bound as |S|² ≤ 2^(−k) + 3.414·2^(−k/2). Both take the printed first term p^(−k) at face value; it should be
p^(v(6)−k) (resp. 4·2^(−k)), see C-L9a, C-L9b. With the correct term the Weyl bound gives exactly the printed 1.85 and
1.94 (not 1.77, 1.82), valid for k ≥ 2 (k = 1 trivial), and the v₂A = 1 line needs the trivial bound for k ≤ 3. This
is a correction to a proof that both of us accepted, not to any statement: the exact maxima (1.554, 1.509) are far
below 2.2. Nothing else in the three reports conflicts with mine. What is new here: C-L9a, C-L9b, the two missing
factors of Step 4 and the unnamed second Step-4 term of Corollary 3A (all harmless), and the computations T2–T4 on
θ ≠ 0 box sums with top digits, offsets and aligned characters.

## 7. What the record may state, and what it must not

- May state: Theorem 3 (Case B, every κ < 5/32, C·b⁴·2^(|T|/2)·2^(−κG), masks off T phased, possibly different) and
  Corollary 3A (Case A ≤ e^(−100b) + 2e^(−101b) for C₀ ≥ 10⁸, under (b1)–(b8) and (b5′)) are proved, with the cleared
  bound b^(−G/2) of Lemma 4 under (b7); refereed twice in full; the corrections are to the proof of Lemma 9 and to
  constants of Step 4 (none changes a statement or a condition).
- Must not state: that (20) or Theorem 20′ follows from this report alone (Theorem M / Lemma 16 is another report);
  that κ = 5/32 is reached (only κ < 5/32); anything about the existence of nice numbers.

## 8. What I did not check

The minor arcs (Lemma 16, Theorem M, (b9)–(b11) beyond the implication (b11) ⇒ (b5′)); the joint satisfiability
table of A2 §2.4 and the value ln C < 5·10¹³ (read, not recomputed); Part 1's rate arithmetic and the consumer's
statement [R]; Part 5(b)–(d) [R]; the transfer of N9.1's argument in Part 5(a) [R]; the author's programs and outputs
(neither run nor read) and the outside sketch (not read). The numerical tests are toy sizes: they check identities
and inequalities of the chain, not the asymptotic constant. Slip: on the compute machine the idle `sh` wrapper of
the detached runs had a lower nice value than 19 (the Python processes themselves ran at nice 19); it used no CPU.
