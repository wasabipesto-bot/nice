# C6M: second referee (B) on `PROOF-v1.md`

Written 2026-12-14, 16:57–17:10 UTC, without opening `CHECK.md`, `check2/` or the note at the top of `PROOF.md`
until the last section. Scripts and outputs: `C6M/checkB/` (`own.py`, `conic.py`, `mainB.py` and their `.out`
files). All runs were on ivory, under `nice -n 19 ionice -c3`, a 1.5 GB cap and `timeout 300`, one at a time, with
load1 below 0.5 at each start; the longest took 11 s. eventeo was not used.

## Verdict

**No ERROR found. The theorem holds as stated.** I re-derived every formula, inequality and constant the analytic
range depends on and found nothing that changes k₀ = 57 or any constant. Two minor GAPs (one verification step
recorded in words but not done by the script, and the Weil citation, which I could not check against the
literature offline) and four SLIPs, all cosmetic.

## The theorem as I would sign it

Let k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ, and n_k = H·b^E + (b^E − 1)/p + τ with the parameters of §1 (case A
k ≡ 1, case B k ≡ 3 mod 4). Then ℓ_b(n_k²) + ℓ_b(n_k³) = b, n_k < b^L, and the digits of n_k² and n_k³ take at
least 3b/4 distinct values. n_k is computed in poly(b) bit operations. For k ≥ 57 the proof is analytic and
cites only Weil's bound for additive characters of a rational function on P¹, in the form
(#poles − 2 + Σ pole orders)·√p over the 𝔽_p-points that are not poles. For k = 13, 17, 19 it is an exact
big-integer computation. For k = 31 it is a C count over the proved digit formulas. Not covered: composite 2ᵏ − 1,
i.e. most of 𝓑. The conjecture is not proved.

(This is the PROOF's statement unchanged. I would sign it with the Weil bound marked as cited.)

## Findings, most serious first

**GAP 1 (minor). Lemma 7.2's window inequalities for large q (proof of Lemma 7.2; status table, row 2).**
The text says the window and regime conditions are linear in q and that "the checks at q = 24 and the slopes
suffice". But `check.py` §A tests the window conditions only numerically, at q = 24…400, 10⁶ and 10¹², and it
never computes their slopes. The slope check is done only for the 20 conditions of Lemmas 2.3 and 3.2. A linear
inequality that holds at q = 24 and at q = 10¹² can still fail beyond 10¹² if its slope is negative, and every
Mersenne k ≥ 61 has q ≈ 2ᵏ/30 ≥ 7.7·10¹⁶. *Supplied here, by hand.* Each condition, with its slope, holds for
all q ≥ 24:
- Case A: 15q+15 ≤ 16q−8 (q ≥ 23); 21q+1 ≥ 18q+10; 12q ≤ 16q−8; 24q−28 ≥ 18q+10; 21q+15 > 18q+10;
  24q−28 < 24q+2; 21q+1 < 24q+2; 21q+15 ≤ 24q+2; 10q < 12q; |W₁| = 2q+19 ≤ p/10; |W₂| = 3q−1 ≤ p/10.
- Case B: 15q+20 ≤ 16q−4 (q ≥ 24); 21q+7 ≥ 18q+15; 12q+2 ≤ 16q−4; 24q−24 ≥ 18q+15; 21q+18 > 18q+15;
  24q−24 < 24q+8; 21q+7 < 24q+8; 21q+18 ≤ 24q+8; 10q+3 < 12q+2; 2q+20 ≤ p/10; 3q−3 ≤ p/10.
- The interval ends of Lemma 7.2 (no clamping): on W₁ in case A, v − c₃ + 1 ∈ [q − 22, 3q − 4] and
  (p + M − v)/2 ∈ [3q − 19, 4q − 10]; on W₂, v − 3h + 1 ∈ [3q − 12, 6q − 14] = [·, |R| − 1]. Case B is the same
  up to constants.

`mainB.py` also checks the full set description of Lemma 7.2 for every v ∈ [1, p − 1], comparing each set
{r : ζ_i(r) > v} and {r : ζ_i(r) < v} with the stated intervals. It finds 0 discrepancies at q = 24…60, 97, 160
in both cases.

**GAP 2 (citation, not checkable here). Lemma 5.4(ii), the Weil bound.** The form cited, (m − 2 + Σdᵢ)√p
over P¹(𝔽_p) minus the poles with dᵢ < p, is the standard one. Its degree count agrees with the Euler
characteristic of the Artin–Schreier sheaf on P¹ minus m points (−χ_c = m − 2 + Σ Swan conductors, and the
sheaf is pure because it is totally wild at every pole). The reduction from "not g^p − g + c" to 1 ≤ dᵢ < p is
right. The pole analysis on the conic is right in all cases:
- γ ≠ 0: two double poles, bound 4√p.
- γ = 0, two simple poles: 2√p.
- γ = 0, α = ∓βρ (possible only when ρ ∈ 𝔽_p): one simple pole. f is then a degree-1 coordinate, so its sum is
  exactly 0, and the sum over Q is one unit term, |S| = 1.

My `conic.py` measured exactly |S| = 1.000 in that third case at p = 8191 and 131071. What I could not do offline
is check the bibliographic details (Bombieri 1966; Perel'muter 1969). This is the one non-elementary input.

**SLIP 1. Lemma 5.1.** "π/(4(6 − π²/4)) = 0.22231…": the value is 0.222329. Every computation uses the exact
expression (`check.py`, my `mainB.py`), so no number changes.

**SLIP 2. After Lemma 8.2.** "The constant comes from the 2·7 + 3·11 positions removed by the clean windows" is
loose. The windows remove 47 positions, and E = (p − 11)/5 (case A) removes 11 more. The S₀′ term,
3|R||S₀′|/p = (6/25)p − 25.68 + O(1/p), gives back about 25.7, and the Ω term costs about 0.33. Net −32.65 ✓.
The number is right; only the attribution is wrong.

**SLIP 3. Lemma 8.1 proof.** "In each window the window ends have parities independent of q … splitting v by
parity" lists only W₁. In case A, W₂'s top end 27q does change parity with q, but the W₂ summand has no floor or
ceiling, so no parity split is needed there. The argument is right; the sentence over-generalises.

**SLIP 4. Lemma numbers in the scripts.** `check.py`'s comments use the sketch's lemma numbers. Its §A says
"Lemmas 2.2, 3.1, 7.1" where the PROOF has 2.3, 3.2, 7.2, and its §E says "Lemma 7.2" for the PROOF's 7.3. Its
tail comment uses 1.1λ³ where the PROOF uses 1.03λ³. Both versions are valid.

Nothing else found. In particular I found no sign error in the covariance or collision term, no dropped boundary
term and no constant off.

## What I re-derived by hand

- **§1.** Both residue classes of p mod 30. h, d, E, M, L in q for both cases (all as in the table). q = 273 at
  k = 13.
- **Lemma 1.1.** Both cases: the bounds on U, and the lengths (2L−1, 3L−2) and (2L−1, 3L−1). Also n < b^L, which
  Lean's I_b needs.
- **Lemma 2.1.** The split X = G_l b^{(l+1)E} + X_lo, the δ < p^{−m} criterion, (α+β)^m < b^{w_m} for w = 7 and
  11, and G₀ ≡ −β^m b^{−E}.
- **Lemma 2.2.** (i), (ii) including the y + z = p − 1 boundary, and (iii) for negative t.
- **Lemma 2.3.** All five strings, with every expansion mod p³: α³, α²β, G₁ ≡ −2 + Mp + Np², and β³. Every
  normalisation (u, z, y), including u = p − 2 for the middle string, which gives c = [y + z ≥ p − 1] and
  ζ₂ = p + M − 2r. I agree with the proof's correction of the outside answer (b) and with (a), the square bottom
  digit 2d + E − r.
- **Lemma 2.4.** The constants A, B, C, and the equations 9J = B + C − 2A − 2 and 3T = B − A − 1 − 3J.
- **Lemma 3.2.** The Legendre symbols for p ≡ 7 (mod 8). All eight range conditions, by hand, in case A.
- **Lemma 4.1.** The at-most-two-preimages argument and the lower bound through S₀′.
- **Lemmas 5.1–5.3.**
- **Lemma 5.4.** (i), and the case analysis in (ii) given above.
- **Lemma 6.1.** Including the constant 2λ(λ + 1/5) per string.
- **Lemma 7.1.** The bijection Q_ij → {y_j(s) ≡ y_i(r) + 1}, the condition y ≤ p − 2, and the phase
  αU + βV + γa_iU² + const.
- **Lemma 7.2.** The substitution into v, the windows, the 13 pieces (3 on W₂, 2 + 8 on W₁; (2,1) and (3,1)
  empty), and the fixed end of every piece.
- **Lemma 7.3.** All three frequency regimes. In each, the normalisation Ĝ = p⁻²(1_P g_α h_β)^ and the sums
  Σ_{α≠0} csc(πα/p) = pλ. The slope-½ characters are well defined mod p on a parity class. The result is
  λ²(λ+ι) + (2/5)λ(λ+ι) + (1/25)(λ+ι)², as stated.
- **Lemma 7.4.** The constant 52 = 13 · 4.
- **Lemmas 8.1 and 8.2.** The A(v)B(v) factorisation, all four window formulas, and the leading term 72q³ on W₂.
  The limit 847/1125, from 30q − 7.2q − (8/1125)·30q.
- **Theorem 9.1.** 847/1125 − 3/4 = 13/4500, and the tail constants: T(0.1) ≤ 1.03λ³ and 6λ(λ+0.2) ≤ 0.31λ³ at
  λ = 20 (8216.96 ≤ 8240 and 2424 ≤ 2480, both ratios decreasing in λ), λ̄ ≤ 0.45k for k ≥ 69, and 2^{k/2}/k³
  increasing for k ≥ 9.

**Read only, not re-derived:** the Lucas–Lehmer list (standard), and the k = 19 big-integer count. For k = 31 I
read `bitmap31.c` and did not rerun it. Its recurrences y(r+1) − y(r) are 3h + r, M − 2r and (r − E) − 3d, all
correct. The truncating i128 division of s(s−1) is exact. The ranges r ≤ E − 8 and r < E − 11 are right. My
independent `own.py` reproduces its argument line for k = 31 exactly
(h, d, E, J, T, N, M = 501079522, 214748360, 429496727, 302238447, 723781516, 190887233, −429496759).

## Experiments (`checkB/`)

`own.py` is an independent implementation. It does not import `c6m_lib`, and it derives each cube digit from
residues mod p³ by Lemma 2.2(ii) directly, not through the closed forms.

| | k = 13 | k = 17 |
|---|---|---|
| closed forms of Lemma 2.3 against own residue arithmetic | 0 mismatches | 0 |
| vertex form; pre-carry repeats | 0; 0 | 0; 0 |
| lengths (n², n³), sum = b, n < b^L | (3277, 4915) ✓ | (52429, 78643) ✓ |
| clean-range digits against big-integer digits | 0 mismatches | 0 |
| first failure past the clean window (cube) | r = 1629 (window ends at 1624) | 26205 (window ends at 26200) |
| D exact | 6152 = 0.75098 b ≥ 6144 | 98670 = 0.75279 b ≥ 98304 |
| D_clean; Lemma 4.1 lower bound | 6132; 6130 | 98653; 98651 |
| Σ|Ω_ij| from the definition | 3,927,861,066 = cubic at q = 273 exactly | (per pair in `own_17.out`) |
| largest |N_ij − |Ω_ij|·#Q/p³| / √p over the 9 pairs | 0.034 | 0.039 |
| Σ|dev| against the proved 52√p·T(0.1) | 13.3 vs 1.0·10⁶ | 70.8 vs 8.8·10⁶ |
| largest |P_i − |R||S₀′|/p| against the bound 2λ(λ+0.2)√p | 21.3 vs 6334 | 91.9 vs 42718 |

`conic.py` runs the Lemma 5.4(ii) sums for all four types (a, a′) ∈ {½, −1}². At p = 8191 it uses 380–400
frequencies per type (random ones, random γ = 0, pure α = β = 0, and the degenerate α = ±βρ): max |S|/√p = 3.107.
At p = 131071 it uses 35–55 per type: max 3.091. Both are below 4, and every degenerate one-pole sum has
|S| = 1.000. Point counts are p − (aa′/p) in all eight cases.

`mainB.py`:
- Lemma 7.2 set descriptions: 0 discrepancies (above).
- My own direct Σ|Ω| at q = 24…28, fitted with a degree-4 polynomial, gives exactly the stated cubics (x⁴
  coefficient 0). They match the direct sum again at q = 31, 44, 77 and 120.
- 1125p³(M − 847p/1125 + 34) in x = q − 24 gives exactly the stated coefficients in both cases.
- Theorem 9.1 in 60-digit decimals: margin/Err = 0.70525 (k = 55), 0.94564 (56), 1.26915 (57), 4.15367 (61),
  22190.9 (89). The minimum over k = 57…1000 is 1.26915, at k = 57. This agrees with the error-budget table to
  every digit shown.

## What I did not check

- The Weil bound itself, and its bibliography (no network).
- k = 19 by big integers, and k = 31 (not rerun, by instruction).
- Lemma 7.3 on exact 3-D transforms of actual decomposition pieces. The smallest admissible p is about 727, which
  makes p³ too heavy for ivory. The bound is re-derived by hand only.
- The other 63 members of the family, and the outside-answer section §11 beyond points (a) and (b).

## Against the first check (opened after everything above was written, 17:08 UTC)

The first check (`CHECK.md`) and I reach the same verdict: no ERROR. Every number we both computed agrees,
including the error budget at k = 55…127 to every digit shown, and D = 6152, 98670.

**What I found that it did not.**
- **The large-q window argument (my GAP 1).** Its G1 notes that the range conditions rest on a script. It then
  re-derives them by hand in case A and brute-forces Lemma 7.2 at q = 24…32 and 60. It does not notice that
  `check.py` tests the Lemma 7.2 window conditions only up to q = 10¹², with no slope computation, while every
  Mersenne exponent k ≥ 61 has q > 7·10¹⁶. So the proof's sentence "the checks at q = 24 and the slopes suffice" is
  not backed by the script for those conditions. My GAP 1 lists all 11 window inequalities with their slopes, for
  both cases, which closes it.
- **SLIP 1:** the numerical value 0.22231 of π/(4(6 − π²/4)); it is 0.222329.
- **SLIP 3:** the parity sentence of Lemma 8.1 over-generalises to W₂. The first check calls that argument
  complete, which is true of the argument itself.
- **SLIP 4:** the scripts' lemma numbers and tail constant differ from the PROOF.

**What it found that I did not.**
- **Its S2:** X_o = 0 is left implicit in Lemma 3.2. I used it without flagging it.
- **Its S3:** the Weil hypothesis is best stated as "each dᵢ prime to p". I accepted the text's 1 ≤ dᵢ < p
  as equivalent here, and it is.
- **Much heavier verification.** It re-did the k = 19 and k = 31 counts by a route through Lemma 2.1 only. It
  checked the digit formulas against true digits at k = 31 in windows and at random positions. It ran exact DFTs
  of pieces at p = 61, and measured the conic sums on the real conics at k = 13, 17 and 19. I did none of these
  (by brief, or for ivory's limits).

**Disagreements.** None. It is the stronger computational check; mine adds the one place where a written
justification and the script do not match. That place is harmless after the hand check.
