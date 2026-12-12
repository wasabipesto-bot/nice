# PUSH24/V2 — CHECK-A: independent referee report on `PROOF.md` (conjecture 5)

Referee A (one AI reader, alone, no subagents, no network, no Lean). Read 2026-12-12 09:07–10:10 UTC.
`PROOF.md` was read cold before `SKETCH.md` / `NOTES.md`; `check.py`, `lib.py` were not used (only their printed
output was looked at, after my own tests). All code is my own, written from the definitions, in
`P/PUSH24/V2/checkA/`. `checkB/` and `CHECK-B.md` were not opened.

## 1. Verdict

**Sound. I found no error and no gap that I could not close in two lines.** Every lemma was re-derived by
hand; every lemma that makes an exact claim about digits, counts, residues or inequalities was also tested by
independent code, on real integers where the sizes allow (up to a 91.8-million-digit word in base 8) and through
the count formula (itself confirmed on 2,188 real integers, 262,026 positions) with the proof's own parameters
where they do not. What rests on reading alone is the assembly at its real scale: Lemmas 7.4–7.6 and §9 (the
second-moment choice of lifts, the Neumann step, the rounding, the order of choices) and Proposition IC for
b > 400. I read those line by line and checked every inequality; I could not break them.

The usual caveat stands and is not a formality here: the argument is long (about 45 statements), was written in
one sitting, and has now been read by two machines and no human. It is not formalised. No k-nice number is
produced (K(b) is beyond any computation).

## 2. The theorem as I would sign it

> **Theorem C.** Let b ≥ 20 satisfy the explicit finite condition IC(b) (Definition 5.2: all entries of the
> rational vectors A_*, A_1, …, A_{b−1} are ≥ 1/(2(b − 2))). Then there is K(b) such that for every k ≥ K(b) with
> `KFeasible b k` there is a natural number n with `KNice b k n`.
>
> **Proposition IC.** IC(b) holds for every b ≥ 216 and for every b with b − 1 prime ≥ 19.
>
> **Theorem A.** `conj5` (as stated in `Statements.lean` §5) holds with b₀ = 216.
> **Theorem B.** The same conclusion for every b with b − 1 prime ≥ 19.
>
> Computer-assisted addition (my own exact rational computation, agreeing with the author's): in [20, 400],
> IC(b) fails exactly for b ∈ {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70}; so
> Theorem C covers every b ≥ 71.

Label I would attach: *written proof, checked line by line by an independent AI referee with exact tests of
every mechanism; assembly at scale checked by reading only; not read by a human; not formalised.*

**Does it imply `conj5` as the Lean file states it?** Yes.
- Quantifiers: `∃ b₀, ∀ b ≥ b₀, ∃ K, ∀ k ≥ K, KFeasible b k → ∃ n, KNice b k n`. Theorem A gives b₀ = 216, K = K(b)
  depending on b only (§9 steps 1–8 use nothing but b), and treats **every** b ≥ 216 (IC by hand for all p ≥ 215,
  no subsequence) and **every** feasible k ≥ K(b): the class of kb mod 5 (λ ∈ {2, 3, 4, 5}; residue 1 is infeasible)
  is reached by the leading coefficient A_{λ,j}, the class of the length modulo 5(m + 1)P by j ∈ [3, j_max] and V,
  the residue of n mod b − 1 by H_c^{(r)} with r taken from the feasibility witness. Nothing restricts k to a
  residue class or a sparse set. Only the direction "feasible ⇒ kb ≢ 1 (mod 5) and a root residue exists"
  (Lemma 0.1, elementary, re-checked) is used.
- The word: `word b 2 3 n = Nat.digits b (n²) ++ Nat.digits b (n³)`, no padding. Lemma 1.2 counts exactly the
  positions 0 ≤ i < ℓ(U) (the term −(w − ℓ(A_r))·e_0 removes the zeros of the top window above the leading digit),
  and ℓ(U) is proved. Confirmed against `Nat.digits`-style digit lists in every real-integer test below.
- n ∈ ℕ: R = (B − 1)(1 + B^m)/d is an integer because P | V and b^P ≡ 1 (mod d³) (Lemma 2.1, checked for b < 500);
  C, H are integers. Positivity is not argued in the text (SLIP 1) but is immediate.
- `KFeasible`'s congruence uses `k * (b * (b - 1) / 2)` in ℕ; b(b − 1) is even, so this is the proof's k·b(b − 1)/2.

## 3. Findings, in order of seriousness

**ERROR: none found.**

**GAP: none that survives.** Two places where the text asserts without argument and I supplied it:

- G1 (Definition 3.0, Lemma 6.5 (S3)): "n is a positive integer: B ≡ 1 (mod d³)" proves integrality only, and
  "(S3): n^j ≥ 1" is asserted. Argument: the only negative terms of n are −B^m/d, −1/d and the D_{ij} b^{x_j} B^i
  (i ≤ m − 1, x_j < V), of total absolute value < 𝒜₀·B^m < B^{m+1} ≤ H⁺·B^{m+1} (H⁺ ≥ d²·b^P). So n ≥ 1.
- G2 (Lemma 6.6, first case): "by Lemma 6.3 (b) the group consists of consecutive sites of the expansion" also
  needs that no site of another cluster and no other multiset with the same code sits inside the group's range;
  both are in the text elsewhere (Lemma 6.5 (c): clusters occupy disjoint ordered ranges; Lemma 6.2: equal codes
  only for designed pairs, which need |E| = 3, i.e. the cube's top cluster). Fine once assembled.

**SLIP (no effect on the result):**

1. Positivity of n (above).
2. Definition 4.2: "(the hypotheses of Lemma 3.6 with K₀ = 2)" — K₀ is not defined anywhere.
3. Definition 6.1: "None of w, Z_ν, G, the exponents depends on … the settings η" — the upper-copy exponents
   s_ν + η_ν do, by definition; meant: all the others.
4. Lemma 6.5 (S4): "the site below it belongs to the same cluster (e.g. the pattern {T}^{j−1})" — the site
   immediately below the top one is not {T}^{j−1} (patterns such as {T, …, T, w_{n_s}} lie higher); what is used is
   only that it lies in the all-positive top cluster, which is true.
5. `NOTES.md` / `check_out.txt` T6a says "with Definition 6.1's parameters", but the output shows w = 392 = 8·49 in
   base 8, i.e. P = 49 (the order of 8 mod 7³), whereas the proof sets P := d³ = 343. Harmless for the proof
   (Setting 1.0 only needs b^P ≡ 1 mod D), but the sentence is not literally true. My tests 3b and 13 use P = d³.
6. §10's size estimates ("B_* of order P·m·p³") are unproved and unused.

**Observation (not a defect).** The lower guard copies b^{s_ν − Z_ν} are what makes Lemma 6.6 a proof (every moving
site sits above a fixed site of its own group, same sign). In 13 instances I removed them and the switch effect was
still exactly d_c (the zero-fraction, mixed-sign configuration they protect against did not occur). So my tests
confirm the lemma but do not show the guard is necessary.

## 4. The points the assignment asked about

- **(a) carries.** Lemma 1.1 is correct. The only "carry" is the lower tail T(k, i), bounded by b^{e_k+w−i}/D
  < 1/(D·b^{i−e_k}) — strictly less than the spacing of the grid on which the upper part lives — so it changes a
  floor only when the upper part is an integer and the tail is negative (a borrow of exactly 1, digit b − 1 in
  zero-fraction gaps). It cannot propagate: each digit is computed from ⌊Y + T⌋ directly, not from its
  neighbours. Block boundaries are the windows (w digits per site, computed exactly); the tops of n², n³ are the
  last window. Tested at every position of 2,188 real integers including borrow chains, integer X_i with negative
  lower site, spacing exactly w, coefficients at the (S2) limit.
- **(b) cube.** Periodicity is Lemma 1.1 (a) with b^P ≡ 1 (mod D). "Fixed while the square is steered": for prime p
  the count of a period depends only on [3k′δ]_p (orbit identity, exact), and each state's string has a balanced
  difference list, so the bulk cube law is u up to 2p + 1 per band and state; for composite p the same after
  averaging the lifts. Checked exactly, column by column, with the full design at b = 20 (q = 20 offsets).
- **(c) affine, and inside the chamber.** N(n) = Vα + Σ x_j β_j + E on 𝒬_Θ is proved (Corollary 1.3 + fixed order
  and clusters) and confirmed on real integers with α, β_j computed from n₀ alone. "The solution is inside" is
  **proved, not assumed**: ‖F − F_id‖₁ ≤ 3p² + 3bηm on the whole box 𝒦_ρ; an affine map bounded by c₂ on a box of
  radius ρ has linear part ≤ 2c₂/ρ; so with m ≥ 24ιp²/ρ (≈ 3·10²³ at b = 20, i.e. the 4^b scale) 𝔅 = 2mJ(I + 𝔈),
  ‖𝔈‖ ≤ ¼, and |t* − t⁰|_∞ ≤ 7ρ/24. The c/m approach seen by the liaison is exactly what this uses. At feasible m
  the solution is far outside (measured |t* − t⁰|_∞ = 2.1 at m = 108, 3.2 at m = 180, against ρ = 3.1·10⁻¹⁷), as
  the proof says it must be.
- **(d) rank.** Proved for every b with IC: J is explicit (one pivot −(A_*)_0, then an ε-bidiagonal block),
  |J⁻¹r|_∞ ≤ ι‖r‖₁; then perturbation. Checked exactly: max entry of J⁻¹ = 131.6, 135.4, 139.2, 146.3, 148.7 for
  b = 20, 24, 26, 36, 39 (ι = 1127 … 2033).
- **(e) rounding and lattice.** |θ_j| ≤ P/2, |N_c − k| ≤ B_* (depends on macro data only). The residual lies in
  Λ = {Σ v = 0, Σ c·v_c ≡ 0 mod p} by length and digit sum; Λ = ⟨d_1, …, d_p⟩ is proved for **every** b ≥ 7 (explicit
  decomposition, no primality), with |a_c| ≤ (p + 1)(p + 2)max|v|. The composite case's lifts: existence **is**
  proved (pairwise-dependent sum, Var < m, Chebyshev, union bound over ≤ 3b·C(q + 3, 3) triples, needs
  m > 3b·C(q + 3, 3)/η², which §9 step 2 imposes).
- **(f) switches.** Isolation: codes in radix 16, guards in radix 4; effect exactly d_c; additivity because all
  switches are permanently present and only upper copies move. Room: none needed — T = G·16^{3n_s+1} is fixed
  first, V is chosen afterwards (V ≥ 2Θ/ε₀). Lengths unchanged (Lemma 6.5 (d)); the affine part is that of the
  reference setting and the switches add exactly Σ ± d_c; the residue is not needed after the flip.
- **(g) lengths.** ℓ(n²) + ℓ(n³) = 5(m + 1)V + 5T + 5j + λ exactly; λ from four mantissa intervals each containing a
  multiple of d² (checked for 780 (b, j, λ)); j and V absorb the rest. No parity case split is needed: the
  feasibility witness supplies the residue r.
- **(h) IC.** Recomputed (§6 below). Hand proof for p ≥ 215 and for prime p ≥ 19 re-derived; every constant
  checked (7/76, 205/51, 1435/3876, 3.94, 1.906, 2.09, 91.9, 0.5725, 0.5201).
- **(i) every digit.** Windows and gaps partition all positions of n² and of n³; digit 0 and digit b − 1 need no
  special treatment beyond the sign rule and the top-window correction.

## 5. Lemma table

"hand" = re-derived line by line; "exp" = my experiment number (§6).

| statement | verdict | how |
|---|---|---|
| 0.1 lengths mod 5, residue, digit sum | correct | hand; exp 10 |
| 1.1 cut formula | correct | hand; exp 1 (every position) |
| 1.2 count formula, ℓ(U) | correct | hand; exp 1, 2, 5, 9 |
| 1.3 affineness, 1.4 same-sign runs | correct | hand; exp 5, 9, 13 |
| 2.1 b^P ≡ 1 mod d³ | correct | hand; exp 4 (b < 500) |
| 2.2 constant digits | correct | hand; exp 2 |
| 2.4 (a)–(f) cosets, lift uniform, orbit identity | correct | hand; exp 4 (1,050 cosets, 4 ≤ b < 34) |
| 2.5 averaged law, bound 6/(p(p − 1)), symmetry | correct | hand; exp 4 |
| 2.7 lattice Λ = ⟨d_c⟩, coefficient bound | correct (all b ≥ 7) | hand; exp 4 |
| 2.8/2.9 collision integers, vector d_c | correct | hand; exp 4b (175 (b, c), P = d³) |
| 3.1 integrality of the high part | correct | hand |
| 3.3 upper fractions of n², n³ (all columns) | correct | hand; exp 2 |
| 3.5 bulk fractions; coset modulo 𝔤p | correct | hand; exp 2, 8 |
| 3.6 signs in bulk square columns | correct | hand; exp 2, 8 |
| 3.7 bulk digits | correct | exp 2 (real digits), exp 8 (exact, full design) |
| 3.8 lifts | correct | hand; exp 2 |
| 4.1 strings; 4.2/4.3 coefficients | correct | hand; exp 7, 11 |
| 5.1 generic offsets | correct | hand; exp 6 (exact, 20 ≤ b ≤ 80, 100, 128, 150) |
| 5.4 ideal map, Jacobian, ι | correct | hand; exp 6, 12 |
| Proposition IC | correct | hand; exp 6 |
| 6.2 decoding, 6.3 separation | correct | hand; exp 3a (n_s ≤ 4, every setting) |
| 6.5 n², n³ are site expansions | correct | hand; exp 3b (S1–S4 checked directly, proof's parameters) |
| 6.6 a switch moves the count by d_c | correct | hand; exp 3b, 5 (real integers), 13 |
| 7.2 exact affine formula, slopes independent of the high part | correct | hand; exp 9 (real), 13 |
| column formulas (i), (ii) of §7 | correct | exp 8 (exact, every bulk column) |
| 7.3 comparison with the ideal map | correct | hand; exp 7, 8, 11 |
| 7.4 lifts by second moment | correct | hand only (ingredients: exp 2, 4) |
| 7.5 solution inside the chamber | correct | hand only (consistent with exp 7) |
| 7.6 rounding | correct | hand only |
| 8.1 leading coefficients, 8.2 length and residue | correct | hand; exp 10 |
| §9 order of choices, Theorem C | correct, not circular | hand only |

Dependency graph (as I reconstructed it): 1.1 → 1.2 → {1.3, 1.4}; 2.1 feeds §1 (D = d², d³); 2.4 → 2.5 → u →
{Def 5.2, 5.4 (b), 7.3, IC}; 2.4 (e) → 7.4; 2.4 (f) → 7.4 for prime p; 3.1 → 3.3 → 3.5, 3.6 → 3.7 → (i), (ii); 3.8 → 7.4;
4.1 (needs IC) + 4.3 → 7.3; 5.1 → chamber 𝒬_Θ → 7.2; 6.2 → 6.3 → 6.5 → {6.6, 7.2, 8.2}; 2.9 + 1.4 + 6.5 → 6.6;
7.2 + (i), (ii) + 4.1 + 7.4 → 7.3; 7.3 + 5.4 → 7.5 → 7.6; {7.6, 2.7, 6.6, 8.1, 8.2, 0.1} → Theorem C; + IC → A, B.

## 6. Experiments (all exact; my own code; `nice -n 19 timeout 300 python3 -I`, one thread)

1. **Cut and count formula** (`t1_sites.py`): 2,188 site expansions (bases 2, 3, 5, 6, 7, 8, 10, 12, 20; D up to
   (2(b − 1))², incl. D = 1), random and adversarial (borrow chains, integer X_i with negative lower site,
   spacing exactly w, coefficients at the (S2) limit): digit at each of 262,026 positions, count vector and length
   all equal to the real integer's. 0 failures.
2. **Structured roots on real integers** (`t2_root.py`; random strings with forced zero residues and zero
   differences, random lifts, H⁺ = A_top·b^T): bases 8 (q = 3 and q = 2), 10, 7, 12, 16, 9, 20, 22; n up to 830,478
   digits (b = 16), 714,756 (b = 9), 503,959 (b = 20, the smallest base allowed), 615,639 (b = 22). In each: count
   formula = real digits for n² and n³; Lemma 3.3 in **all** columns (169–750 (column, offset) pairs); Lemma 3.6
   and Cor. 3.7 (a) on real digits in every bulk square gap (33–110 gaps, 4–30 with residue 0); Lemma 3.5 (b)
   coset membership and the periodic count in every bulk cube gap (60–300 gaps), orbit identity for prime p;
   Lemma 3.8 exactly. (b = 13 timed out: size, not a failure.)
3. **High part.** (a) `t3_patterns.py`: Lemmas 6.2, 6.3 by exhaustive enumeration of all patterns for
   n_s = 1, …, 4 (84, 364, 969, 2,024 patterns) in every setting (2, 4, 8, 16), base 8, P = 343. (b) `t3_switch.py`:
   with the proof's own parameters (P = d³, w, Z, G, radix-16 codes; T up to 3.9·10²¹), n², n³ expanded as sparse
   polynomials, (S1)–(S4) checked directly, the only close pairs are the n_s designed pairs with coefficients
   K^{al}/K^{sep}, lengths as in 6.5 (d), and N(setting) − N(all separated) = Σ d_c over aligned switches (count
   formula): b = 8 (1, 2, 3, 4 switches, incl. type p), 10, 7, 9, 12, 20, 22, 16 (2–3 switches), 13 (1 switch,
   d = 24). All settings pass.
4. **Arithmetic** (`t4_arith.py`, `t4b_collision.py`): 2.1 for b < 500; 2.4 (a)–(f), 2.5 for 4 ≤ b < 34; 2.7 on 1,080
   random lattice vectors in 36 bases; 2.9 for 175 (b, c).
5. **Switches on real integers** (`t5_real_switch.py`; base 8, P = 49, searched small codes, guards by the
   formulas of Def. 6.1, hypotheses checked on the polynomials). One switch (type 5): n has 4,726,936 octal
   digits, n³ 14,180,808; formula = real in both settings; N(al) − N(sep) = [1, −1, 0, 0, 0, −1, 1, 0] = d_5. **Two
   switches** (types 6 and 7 = p): n has 18,357,658 octal digits, n² 36,715,316, n³ 55,072,973 (word: 91,788,289
   digits); all four settings; formula = real; differences d_6, d_7, d_6 + d_7 exactly; lengths equal.
6. **Design and IC** (`t6_ic.py`, `t6b_51.py`, `t12_J.py`): IC(b) for 20 ≤ b ≤ 400 fails exactly on the 19 bases
   listed above; smallest margin (min entry)/(1/(2(p − 1))) = 1.040 at b = 76 on [71, 400], 1.600 at b = 220 for
   b ≥ 216, 1.178 at b = 20 among b − 1 prime. Lemma 5.1 exact for 64 bases (smallest gap 9ε₀); S(t⁰) gives 5/b in
   every digit and the Jacobian has the claimed structure for 14 bases.
7. **Limiting map against the ideal map, b = 20, full design** (`t7_F.py`; q = 20, strings of Lemma 4.1, F from
   the formal polynomial n₀: up to 953,304 macro sites in the cube): ‖F(t⁰) − F_id(t⁰)‖₁ = 51.5, 100.4, 139.8, 214.5
   for m = 36, 72, 108, 180 (bound 842 = 2p² + 5p + 25; total mass 185 … 905). The growth is the string rounding at
   small M₀, which saturates: evaluated from the strings alone (`t11_strings.py`) the square term per band is
   29, 56, 113, 148, 14, 68, 144, 152 for m = 36 … 36,000 (bound 323) and the cube term ≤ 4 (bound 39).
8. **Column formulas (i), (ii), exactly, column by column** (`t8_columns.py`): b = 20 (m = 36: 67 + 99 bulk
   columns; m = 72: 139 + 207), b = 12; b = 26, 9, 7, 10, 13 (composite; (i) exact, (ii) holds as a coset statement,
   per-column deviation from ω up to 1.6 as expected without averaging); b = 39 (p even, IC true; square only).
9. **Affine formula on real integers** (`t9_affine.py`): N(V + aP, x + P·move) = N + aP·α + Σ move_j P·β_j with α, β_j
   from n₀ alone, 6 moves × 2 different high parts: base 8 (q = 2, 3; n up to 1,049,044 digits), base 10 (655,941
   digits), base 7 (583,059 digits). Exact in all 48 cases; same slopes for both high parts.
10. **Lengths and residue** (`t10_len.py`): 0.1 (a) on 49,000 n; 8.1 for 780 (b, j, λ); 8.2's residue for every r in
    bases 8, 9, 20, 22 (H_c computed at L = 0, lifts applied afterwards).
13. **Affine + switches together, proof's high part** (`t13_combined.py`, count formula): 90 (move, setting)
    combinations in bases 8, 10, 7 with 1–3 switches: exact.

Negative control (`t3c_control.py`, and exp 5 without lower copies): see the observation in §3.

**Largest fully verified partial instance.** No k-nice number from the construction is reachable (b ≥ 20, q = b
offsets, m ≳ 10²³). The largest real-integer instance of the full root-plus-switch mechanism is exp 5 (two
switches, 91.8 million digits). The largest instance with the proof's exact parameters is exp 3b/13 (count
formula only; n³ of about 10²⁴ digits). The final design itself (b = 20, all 20 offsets, Lemma 4.1 strings) is
verified at the level of the limiting map for m ≤ 180 (exp 7, 8).

## 7. What I did not check

- Lemmas 7.4, 7.5, 7.6 and §9 at their real scale: reading only. In particular (Lift_η) for composite b − 1 was
  never observed in aggregate at a meaningful m (only: the lift formula on real integers, the expectation
  identity 2.4 (e) by brute force, and the variance argument by hand).
- Proposition IC for b > 400: hand proof only (re-derived; the exact scan stops at 400).
- Lemmas 6.2–6.6 for more than 4 switches: the general proofs, read; the proof uses about 2p³·B_* of them.
- Real integers only with q ≤ 3 offsets; q = b only through the formal polynomial (exp 7, 8) and the count formula.
- The cube's column formula in an even-p base where IC holds (b = 39: square only; even p covered at b = 7, 9, 13
  with ad hoc marginals and on real integers at b = 7, 9).
- `check.py` / `lib.py` were not audited (not needed: nothing in the proof depends on them).
- No formalisation; no human reading.

## 8. The lemma I trust least

Lemma 7.3 in the composite case together with Lemma 7.4: it is the one step whose content (after the lifts, the
bulk cube counts match Σ ω for every one of the ≈ b³/6 formal gaps simultaneously, to within ηm with η ≈ 4^{−b}) is
a statement about m ≈ 16^b columns and cannot be probed. The argument is a textbook second-moment bound and I
checked each line (independence at distance ≥ 2, Var < m, the union bound, the requirement on m in §9 step 2),
but it has had no empirical contact. For b − 1 prime (Theorem B) this step is empty and the corresponding claim
was verified exactly.
