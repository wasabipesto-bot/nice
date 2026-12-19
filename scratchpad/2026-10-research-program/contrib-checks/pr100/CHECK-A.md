# PR 100 (`contrib/lumen/box-descent/`, working copy ff7a761): referee A

Written 2026-12-19, finished after 06:04 UTC (read with `date -u`). Working files: `contrib-checks/pr100/A/`;
eventeo runs in `~/research/contrib-check-pr100-a/` (final run in `final/`, threshold variations in `m145/`,
`m140/`, `out_9_27_own_M15e6.txt`; all outputs copied back to `A/`).

## Verdict: PROVED AS STATED (a partial result)

Cited inputs taken as checked before: NB = `nonunit-box` §§1–4 (pr96 CHECK-A/B), SL (6),(7) (C12.63),
XII15 Lemmas C and G.

## Recordable statement

Let m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m, g = gcd(m, x²) > 1, X = x³, d = gcd(m, X).
If J(x) or K(x) ≥ ⌈m/10⌉ and Q·X/g = m·A + u with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ t = |u| ≤ 300, then
(g, d, Q, t) lies in the table at the head of `PROOF.md`: seven (g, d) rows, t a positive multiple of the
step and at most the listed bound for that Q, plus (Q, t) = (6, 12) at g = 4 for both d. That is 175 triples
(g, Q, t) after forgetting d, and the eleven classes are among them. There is no claim that every triple occurs.

## Gaps and slips

None found that affect the result. Notes:

- The decisive tight margin is the origin threshold for pairs outside the table, (μ* − O) − μ₀:
  - (9,27): ≥ 15.6 ppm, at (Q, t) = (2, 39) (rigorous lower bound; upper end ≈ 105 ppm);
  - (4,8): 53.6 ppm;
  - (4,4): 140 ppm;
  - (9,9): 202 ppm;
  - (3,3): 364 ppm;
  - (7,7): 415 ppm;
  - (8,8): 606 ppm.

  If one of these were negative, that pair would have to enter the table. The arithmetic error of my bounds is
  below 10⁻⁶ ppm, so all seven are positive beyond doubt. The contributor's μ* is about 11 ppm cruder than mine
  (the joint widening, as in pr96), so their own margin at (9,27) is only a few ppm. It is still valid, because
  their run asserts the same lists.
- Some eliminations in the group test have small slack:
  - (4,8) group 4, line (1,1,53): 1.0 ppm;
  - (4,4) group 5, line (1,1,128): 2.4 ppm.

  None of these is decisive. A surviving line with left side below M would only add zero-polynomial cases, and
  all such cases are listed. The lines whose survival would break (4) are those at (9,27) group 5 with r ≥ 119.
  They are eliminated with slack ≥ 82 ppm.
- Wording slip in §4: "Assign each pair under test to the **first** (q₀,t₀)…". The property used,
  ‖jβ‖ > t₀/m for j ≤ q₀, follows from membership of that group alone. There is no circularity: the
  "preceding upper bound" only makes the group maxima Q_max, t_max that enter (4) small.

## What I derived (line by line)

**§1, the origin bound (2).**

- Fejér kernel ≤ 1/(T² sin²(π‖θ‖)), with T ≥ T₀.
- Non-multiples j ≤ 4096: ‖jA/Q‖ ≥ 1/Q and |ju/(Qm)| ≤ .0768/Q, so ‖jβ‖ ≥ 1/(2Q).
- Multiples j = lQ: ‖jβ‖ = lt/m ≤ 1/6. Since sin(πz) ≥ 3z there, the kernel is ≤ (m/(3Tlt))², and
  m/(3T) ≤ 20/(3(1 − 60/M)) < 6.68 = c.
- The weight of all origin lifts is w·y₀, and H ≤ 1/(π²aξ²) < .203/ξ².
- Tail beyond 4096: 2wC²g³/(3·4096³).
- Using both min-sums is valid.
- In NB, only §1's `loss` used the failure of branch (i). §§2–4 (joint, tail, the one exceptional line,
  inequality (4) and the caps) involve only Z and R. So (4) holds with μ* − O ≥ μ₀ on the left.

**§2.**

- F | LB + n.
- U² = gB³, tested on 639,156 real (m, x, L, n, Q) (`A/test_elim.out`).
- F | L³t² + gn³Q².
- gcd(Z, i+jR) | gcd(F, i+jR)·gcd(r, i+jR), and gcd(F, i+jR) | Lj − Ni, because
  L(i+jR) − i(L+NR) = R(Lj − Ni) with R a unit mod Z. This gives the `off` bound with Z ≥ M/d.
- `off` pays the box off the line without `joint`. `tail` covers everything outside the box, and is exact off
  the line because no vector there is exceptional. So (5) follows.

**§§3–4.**

- (6): the D shifted kernels sum to D/T²·Σ|geometric sums|², with sin(πδ) ≥ 3λ for λ ≤ 1/6.
- The separation argument:
  - |PV₁ − P′U₁| < 4B₁λ ≤ 1;
  - D | V₁ − U₁;
  - ‖2jβ‖ < t₀/m with 2|j| ≤ q₀, a contradiction.
- B₁, z_b, the ±i/M shifts, p_l and E(z) are all re-derived.
- Peaks:
  - i = 1: H(½)² ≤ (2·.203)² < .165;
  - i = 2: C² < .042;
  - i ≥ 3: 4aC/i² < 2C/i².
- Σ H/g = 1 on a translate of ℤ/g (Poisson summation, g > a).

**§5.**

- Off resonance δ ≥ 1/(4eQ); on resonance δ = |P|t/(eQm) ≤ 1/6; the condition is Q | σP.
- Dropping 5 | gcd(Q, t) is valid.
- Parity sieve at (4,8), L = N = 1, t = 2Q, both cases:
  - Q even: A is odd. At even D there is no resonance; at odd D, 2Q | P.
  - Q odd: y ≡ ±1 mod 2^(a₀−1), so R ≡ 1 mod 2^(a₀−2) for every representative mod m/4. v₂(F) ≤ a₀ − 3, so v is
    even and P is even, hence 2Q | P.
- Parity of v is well defined because R is fixed mod m/g = 2Z.
- |H′| ≤ 2πa²/3 < 1.

**Steps.** t is a multiple of 3, 2, 2, 7, 8, 3, 3 by v_p(X/g) against v_p(m) (Lemma G).

## My own computation (`A/descentA.py`, `A/offmax.c`)

The code is written from the text; no contributed program was run or copied.

Method:

- Fractions, with upward rounding at 2⁻⁶⁴.
- sin from 2⁻¹²⁸ interval Taylor series, and a 2¹⁶ upward mesh for §5.
- `off` in C with 128-bit sums of upward integers.
- μ*, W and the NB caps at μ₀ come from our pr96 referee ledger (`ledger96.py`), not the contributor's.

All 43,456 inputs were run (27,456 after forgetting d). Mode "theirs" forces the table and proves everything
outside it; mode "own" uses my own threshold. Result:

- **My table is identical to the contributor's** in every row. My threshold keeps exactly the listed lists.
- The only survivor of §5 is (1,1,6,12): at (4,4) with r ∈ {1, 2, 4}, and at (4,8) with r = 1.
- 175 triples; the eleven classes are kept.
- Zero-polynomial cases, rows in table order: 53, 1165, 1155, 0, 32, 817, 710, as claimed.
  - Patterns (L,N): (1,3) and (3,1) at g = 3; (1,1) and (1,4) at g = 4; (1,2) and (2,1) at g = 8; (1,1) at g = 9.
  - Least slack of an eliminated zero case: 690, 193, 676, —, 10304, 2417, 403 ppm.
- My caps total 1196, 888, 1600, 617, 732, 443, 821 (L,N,r) triples, against the contributor's 1204, 888, 1605,
  618, 733, 445, 823. Mine are never larger.

The group test's largest left sides are identical to all 35 entries of the §4 table. The maximum is
**14,617,908** = 27·108·(57² + 9·14²), at (9,27), group 5, line (1,1,108). The next are 14,076,504 (r = 104) and
13,805,802 (r = 102).

Where the argument would fail (rerunning everything at a lower M, with my own threshold, at (9,27)):

- **M = 15,000,000:** it holds. The table grows by 17 pairs.
- **M = 14,500,000:** (4) fails at (1,1,108), whose left side is 14,617,908.
- **M = 14,000,000:** it holds again, because r = 108 leaves the surviving lines. So failure is not monotone in M.
- The NB margin itself fails near M ≈ 1.07·10⁷ (pr96).

## Use of C12.66's proof

Used:

- NB §1: weights, S, b₀, s, `base`, `axis`, unchanged;
- NB §§2–3: `joint`;
- NB §4: `tail`, the one-line lemma, and inequality (4) with μ* − O ≥ μ₀ (μ₀ = 980–3000 ppm) in place of μ;
- the NB cap search at μ₀.

All at NB's parameters. pr96 CHECK-A covered these. (4) does not depend on the value on its left, which only has
to be positive. New here and checked above: O, `off`, and §§3–5.

## Interfaces

- **98 → 100.** 98's conclusion QX = gmA + τ is 100's hypothesis divided by g (g | x² | X). It is the same relation
  with the same gcd(A, Q) = 1, and u = τ/g.
- **100 → 102.** 102's input table is identical line by line (diff), including (6,12) at g = 4 for both d.
  My run produces exactly this table.

## Lean (`Descent.lean`, sha256 6154e9d8…)

- **Scan:** the only hits are the three `#print axioms` lines.
- **Compile:** compiled on eventeo, Mathlib fc4f59e, `-DwarningAsError=true`, systemd scope with MemoryMax 7500M.
  Descent and my `AxCheck` both exit 0. Axioms for `square`, `eliminate` and `evenStep`:
  [propext, Classical.choice, Quot.sound].
- **Statement audit:** each matches its use: H = F; C = U and Y = B; the signed t = u; Q odd.
- **Not in Lean:** that R is a unit, the size step (4), and all analytic and computed bounds.

## Not checked

- SL (6),(7), XII15 Lemma C (the shifted Gauss decomposition) and NB §§1–4: cited, as checked in pr96.
- I did not see the contributor's individual cap dictionaries (only the totals).
- No digit-level controls (B's task).

## Rule breaches

None of substance. One slip: my first eventeo launch used `python3 -I`, which cannot import my own module, so it
exited at once. A backgrounded `rm` also deleted one output file while it was being written; that run was repeated.
Nothing was written under /tmp. At most two processes of mine ran on eventeo, niced. Nothing of mine is left
running on ivory or eventeo.
