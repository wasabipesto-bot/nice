# PUSH24/V2 — notes (conjecture 5 by explicit construction)

Work done 2026-12-12 07:43–09:06 UTC (one prover, alone, no subagents, no network, no Lean).
Files: `SKETCH.md` (plan, written first), `PROOF.md` (the proof), `check.py` + `lib.py` (exact tests),
`check_out.txt` (their output, exit code 0), this file.

## 1. Outcome in one paragraph

`PROOF.md` contains a complete written argument for **(A): `conj5` as stated, with b₀ = 216**, obtained as
Theorem C (every b ≥ 20 that satisfies an explicit interior condition IC(b)) plus Proposition IC (IC holds for
every b ≥ 216 and for every b with b − 1 prime ≥ 19). So (B) is included with the explicit threshold p ≥ 19, and
by an exact computation (`check.py` T8) IC(b) holds for every b in [71, 400], which would lower b₀ to 71
(computer-assisted for 71 ≤ b ≤ 215). **Status: written and self-checked only.** It has not been read by a second
person or model, and it is not formalised. I found no gap, but the proof is long (10 sections, about 45
numbered statements) and was written in under two hours; the honest description is "a candidate proof of
conj5 that survived every exact test I could build", not "conj5 is proved".

## 2. What is proved, what is tested, what is guessed

| item | status |
|---|---|
| Site calculus: cut formula, count formula, affineness, same-sign runs (Lemmas 1.1–1.4) | proved in the text; tested on real digits (T3, T4, T5) |
| b^P ≡ 1 mod d³; digits of a/p; cosets 𝒦(δ); the lift is uniform on a coset; averaged law u and |u_c − 1/b| ≤ 6/(p(p−1)); orbit identity for prime p (2.1–2.5) | proved; tested exhaustively for b ≤ 40 (T1) |
| Lattice Λ = ⟨d_1..d_p⟩ with coefficient bound (2.7) | proved; tested (T2) |
| Collision vector d_c (2.9) | proved; tested inside T6/T7 |
| Upper fractions of n², n³; bulk formulas; sign rule; lifts (3.3–3.8) | proved; tested on real roots in bases 8, 6, 10, 7, 12, 9 (T4) |
| Strings and coefficients (4.1–4.3) | proved; tested (T9, inside T12) |
| Nominal offsets, marginals, ideal map, Jacobian (5.1–5.4) | proved; tested with exact rationals (T8) |
| Proposition IC (b ≥ 216; b − 1 prime ≥ 19) | proved by hand; T8 confirms on [20, 400] and lists the 19 failing b |
| High part: decoding, separation, site structure, switch lemma (6.2–6.6) | proved; tested for every setting of 1–3 switches with the proof's parameters by the count formula (T6a), and for one switch on real integers (T6b) |
| Exact affine formula; comparison with the ideal map; lifts by second moment; solution in the chamber; rounding (7.2–7.6) | proved; the comparison is tested in base 8 for m = 60, 120, 240 (T12: defect 12.6, 20.7, 22.4 against total mass 305, 605, 1205; F identical for two high parts); 7.4–7.6 are not testable at their real scale |
| Lengths, residue, assembly (8.1, 8.2, §9) | proved; lengths tested (T10) |
| "IC(b) for 71 ≤ b ≤ 215" | exact computation only (T8), not proved by hand |
| Size estimates of K(b) in PROOF §10 | rough, not proved, not needed |
| A k-nice number produced by the construction | **none**; see §5 |

Nothing in the proof is taken from a test. Nothing is guessed in the proof. What is *not* established is that the
proof is free of errors.

## 3. Thresholds

- b₀ = 216 by hand (Proposition IC, margin 0.02/(p − 1) at p = 215: tight but explicit).
- b − 1 prime: every prime ≥ 19 (b = 20, 24, 30, 32, …). The primes 5 ≤ p ≤ 17 fail IC with these marginals.
- IC(b) fails exactly for b ∈ {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70} in [20, 400]
  (with ε = 1/20, t_1 = 3/20, z ≈ 0.27). Other choices of (t_1, z, ε) would move this list; not explored.
- K(b): defined by §9, finite, not evaluated; log K(b) is exponential in b (m ≳ 3·10⁵·p⁴·4^{p+3}, then the number of
  switches n_s ≈ 2p³·B_* and T = G·16^{3n_s+1}). The construction is an existence proof and nothing more.

## 4. Where an independent checker should attack first

1. **Lemma 7.5 / 7.3 / 7.2** — the equal-count system is solved inside the box 𝒦_ρ in which the count map is the
   affine map (7.1). Check: (a) that the slopes α, β_j really do not depend on the high part (sign of the top site
   of each cluster = sign of κ^{(s*)}_μ; upper fractions unchanged because the high part only adds integers);
   (b) the list of exceptional columns in Lemma 7.3 (7 + 12 boundary columns, ≤ p − 1 zero differences and ≤ 2p + 1
   deviations per state and band, p(p − 2) + 3 for the string rounding); (c) the Neumann-series step.
2. **Lemma 6.6** — a switch changes the count by exactly d_c. Check the claim that in every cluster other than the
   cube's top one the sites of one centre multiset E are consecutive, integer, of one sign, with a fixed lowest
   site, and that the cube's top cluster is all positive with upper fraction 0. Then Corollary 1.4.
3. **Lemma 3.6 and Definition 3.4** — signs. Found while testing: column 2m − 1 of the square has no site at 2x_1,
   so the "digit p exactly on (x_1, 2x_1)" rule fails there; it is excluded from the bulk. A checker should look
   for another such column.
4. **Lemma 3.5 (b)** — the congruence is modulo d·gcd(3, d), not modulo 3d (my first version asserted 3d and the
   test caught it); the coset 𝒦 is defined modulo 𝔤p, which divides d·gcd(3, d) in all four cases.
5. **Proposition IC** arithmetic for b ≥ 216.
6. For composite b − 1 only: Lemmas 2.4, 3.8, 7.4.

## 5. Why there is no explicit k-nice number, and what was done instead

The construction needs IC(b), so b ≥ 20; q = b offsets whose sums of three are all distinct force V ≥ C(b + 2, 3)·P
with P = (b − 1)³ (or 8(b − 1)³), i.e. V > 10⁷ at b = 20 before any separation margin; the proof takes
m ≳ 10²³ columns at b = 20; and the switches are more numerous still. No instance is within reach of exact
arithmetic, with any amount of computing time available here. `check.py` therefore tests each mechanism on real
integers in small bases (where IC fails but every mechanism is the same), and T7 is a **scaled-down analogue of
the final step, not a k-nice number**: in base 8, with one offset and one switch, the count vector of the root
with the offset moved by 5P and the switch aligned is predicted exactly as N(x) + 5Δ + d_3 and confirmed digit by
digit (root of 6.2·10⁶ octal digits, cube 1.86·10⁷ digits). T11 lists a few genuine k-nice numbers in bases 2–5
found by brute force; they have nothing to do with the construction and only check the definitions.

## 6. What `check.py` covers (13 checks, exit code 0, about 160 s)

T1 arithmetic lemmas · T2 lattice · T3 count formula vs real digits (394 random expansions) · T4 structured roots
in six bases incl. d = 2p (real digits = formula; bulk fractions; sign rule; lift formula) · T5 exact affineness on
real integers · T6a every switch setting with Definition 6.1's parameters (bases 8, 10, 7, 12; count formula) ·
T6b one switch on real integers · T7 scaled-down end-to-end · T8 design, Jacobian, IC scan · T9 strings ·
T10 lengths · T11 brute-force sanity · T12 limiting map against the ideal map for m = 60, 120, 240.
Not covered by any test: Lemmas 7.4–7.6 and the assembly at their real scale; the composite-base comparison in
aggregate (only its ingredients: T1, T4).

## 7. Things learnt on the way (for the next leg)

- The outside model's construction survives when written out; its periodic-gap rule becomes an exact *count
  formula* (Lemma 1.2), which is the single tool. Affineness, switch isolation and additivity are corollaries.
- No common-sum condition on the states is needed.
- With m = 2 columns every column is a boundary column and the slope in the offset is 0 (seen in a first version
  of T7); a meaningful affine test needs m ≥ 4.
- For b − 1 prime the lifts are unnecessary (orbit identity); for composite b − 1 a second-moment choice of the
  lifts suffices, and only cosets modulo 𝔤p matter.
- The proof avoids chamber changes by brute force (a box of radius ≈ 4^{−b}); the liaison's measurements say the
  true solution is at distance ≈ 10³/m from the nominal point, so a version that treats chamber changes could
  bring m down from 4^b to about 10⁶ at b = 32. Not attempted.

## 8. What a Lean formalisation would need

- §1 as a standalone library: finite lists of rational "sites", `Nat.digits` of Σ A_e b^e, the count formula.
  This is the core and the most reusable part (also for conj. 10-type constructions).
- §2: finite arithmetic in ZMod (d²), a second-moment bound (or restrict to b − 1 prime first: no probability).
- §§3–4: identities between sparse polynomials (supports in columns), telescoping; tedious, not deep.
- §5: explicit rational linear algebra (bidiagonal inverse).
- §6: the largest bookkeeping (patterns, codes in radix 16 and 4, order).
- §7: affine maps on ℚ^q, a Neumann series; §9 assembly; `conj5` then follows from Theorem A and Lemma 0.1.
- A sensible first target: Theorem B for one fixed base (b = 20), where IC is a finite rational computation.

## 9. Open

- An independent line-by-line check of `PROOF.md` (first: §7 and §6).
- Bases below 71 that fail IC, and bases below 20: other marginals / other (t_1, z).
- A proof with chamber changes (small m) and an economical supply of switches — the only route to a witness.

## After the checks

Edited 2026-12-12 10:48–10:54 UTC after `CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md` (three independent AI referees, no
error found). The unchanged first version is `PROOF-v1.md`. **No statement of a theorem or lemma changed.** One
definition-level remark was weakened (Definition 3.0, below). Line numbers refer to the new `PROOF.md`.

Gaps found by referee A and closed by A; I checked each argument line by line before writing it in:

1. **Lemma 6.5, proof of (S3)** (line ≈586): "n^j ≥ 1" asserted without argument. Inserted the proof. The negative
   terms of n are −B^m/d, −1/d and D_{ij}b^{x_j}B^i, with total < (2/d + Σ|D_{ij}|)B^m ≤ 𝒜₀B^m. Also 𝒜₀ < 𝒜 < b^w ≤ B
   (V > Θ > w) and H⁺ ≥ 1, so n > 0. Note: A's line "< 𝒜₀B^m < B^{m+1}" needs 𝒜₀ < B. That holds only under the
   hypotheses of Lemma 6.5 (it uses w from Definition 6.1 and Θ-separation), not in the generality of Definition 3.0.
2. **Definition 3.0** (line ≈269): "n is a positive integer" became "n is an integer …; it is positive under the
   hypotheses of Lemma 6.5 (proof of (S3) there), which hold wherever N(n) is used below". This is why: with
   Definition 3.0 alone (no bound on the D_{ij} relative to B) positivity does not follow, and the text never argued
   it. Every use of N(n) (Corollary 3.7, Lemmas 6.6, 7.2, 7.6, 8.2, §9) is under Lemma 6.5's hypotheses (or on 𝒬_Θ, a
   subset of them). It is a definition, not a theorem or lemma statement.
3. **Lemma 6.6, first case** (lines ≈614–621): "by Lemma 6.3 (b) the group consists of consecutive sites" became an
   argument. Other clusters lie in disjoint ranges [μ′, μ′ + 3T] (Lemma 6.5 (c), Θ > 3T). In the same cluster, E′ ≠ E
   has a different code (Lemma 6.2: equal codes only for a designed pair, which needs |E| = 3 and κ^{(3)}_μ ≠ 0, i.e.
   the cube's top cluster, Lemma 6.5 (a)), so it lies entirely below or above 𝒢 by Lemma 6.3 (b), in every setting.

Slips:

4. **Definition 4.2** (line ≈404): K₀ was undefined (referee A, slip 2). The proof text uses K₀ nowhere else, and
   Lemma 3.6's hypotheses are stated with explicit numbers. The meaning is clear from Definition 4.2's own formulas
   (D_{ij} = −2p + d_{ij}, C_i = 2p + …): K₀ is the multiple of p in the base values. This matches `check.py`'s
   `macro()`/`switch_design()` (`Dm = -p*K0 + …`, `C = p*K0 + …`). Defined there as K₀ := 2.
5. **Definition 6.1** (line ≈513): "None of w, Z_ν, G, the exponents depends … on the settings" became: w, Z_ν, G, T, Θ
   are independent of V, the offsets and the settings; the exponents of H⁺ are independent of V and the offsets; all
   except the upper-copy exponents s_ν + η_ν are also independent of the settings (A, slip 3). The same imprecision in
   **§9, proof of Theorem C** (line ≈823), "Definition 6.1 does not depend on the setting", became "the parameters w,
   Z_ν, G, T_r, Θ_r of Definition 6.1 do not depend on the setting".
6. **Lemma 6.5, proof of (S4)** (line ≈592): "the site below it belongs to the same cluster (e.g. the pattern
   {T}^{j−1})" became: the site immediately below is not in general {T}^{j−1}. It lies in the cluster of jM because
   that cluster has other sites (jM itself) and every other cluster lies below jM. So it is positive (A, slip 4).
7. **§9 step 2** (line ≈789): added a parenthesis (C, S1). The composite threshold 3b·C(q + 3, 3)/η² + 1 is imposed
   for every b. For b − 1 prime it is unnecessary (L = 0 gives (Lift_0); Lemma 7.5 allows η = 0; m ≥ max(24ιp²/ρ, 8)
   would do). The larger m is harmless.
8. **§10, Thresholds** (line ≈870): the composite m estimate "≈ p⁸·16^p·10¹¹" (too small by ≈10³·p²; C, S2; A, slip
   6) became "≈ 2·10¹⁴·p¹⁰·16^p with ι ≈ 120p; exact 7.4·10⁵⁷ at b = 26". I recomputed the constant: it lies between
   1.8 and 2.9·10¹⁴ for p ∈ [19, 215] with ι = 120p, and tends to 1.7·10¹⁴. C's "1.6·10¹⁴" is the same order.
   "B_* of order P·m·p³" (unproved) became "B_* ≤ 4P·p·m", from ‖β_j‖₁ ≤ 6m + 2c₂/ρ ≤ 7m in the proof of Lemma 7.5.
   The paragraph now says these estimates are rough and used by no step.
9. **Top of PROOF.md** (line 7): a sentence saying the first paragraph and §10's account of checks describe the
   first version, pointing to "Status".
10. **New section "Status"** at the end of PROOF.md (five items).

Tested parameters that differ from the proof's (nothing added to the proof; A, slip 5):

- `check.py` uses P = the multiplicative order of b modulo d³ (`mult_order(b, d**3)`), not the proof's P := d³.
  Examples: P = 49 in base 8 (proof: 343), 25 in base 6 (125), 81 in base 10 (729), 72 in base 7 (1728), 121 in base 12
  (1331), 512 in base 9 (4096). This applies to T4, T5, T6a, T6b, T7, T12. Setting 1.0 needs only b^P ≡ 1 (mod D), so
  the lemmas of §1 are tested in their own generality. But T6a's "with Definition 6.1's parameters" (here §2, §6,
  and PROOF §10) is not literally true: w = 392 = 8·49 in base 8. Referee A's tests 3b, 13 and referee B's x2/x5
  runs (b = 6, 8) do use P = d³.
- `check.py` builds its coefficients with K₀ = 3 (T4 also uses K₀ = 2 and 5; T6a, T6b use K₀ = 3). With K₀ = 3 the
  stated hypotheses of Lemma 3.6 (−2p ≤ D_{ij} ≤ −p − 1) do not hold. The sign rule is checked directly on the
  polynomials there, so the tests exercise the mechanism, not Lemma 3.6 as stated (K₀ = 2).
- Referee B's T6b note: macro separation 2T + 3P + w in the test, against Θ = 3T + 2w in the proof.

Not changed: CHECK-B asks for no change to the text. Its two remarks, on small-m degeneracy and on the defect not
being flat at small m, are about behaviour below the proof's thresholds. Referee A's observation (the lower guard
copies were never shown to be necessary) is not a defect.

`check.py` re-run after the edits (unchanged script): see the last line of this section.

`check.py` re-run 10:51:08–10:53:49 UTC (`nice -n 19 timeout 300 python3 -I check.py`, script unchanged): exit code 0, 13/13 PASS in 161.1 s.
