# Referee report on W3/C4-M3.md (e = 0: Proposition R, Lemmas R and W, Theorem KP, Theorem MP)

Final version 04:02 UTC (`date -u`).

Brief: `W3/BRIEF-C4M3-REF.md`. Files: `W3/c4m3-ref/` (M4 folder `w3-c4m-ref/m3`). Started 2026-12-25 03:50 UTC
(`date -u`). None of the author's code was used or read.

## 0. What I read

`W3/C4-M3.md`: **read whole** (lines 1–159). `W3/BRIEF-C4M3-REF.md`: read whole. The author's files in `W3/c4m3/`
(`kc.c`, `rho.c`, `tri.c`, the outputs and `.pids`): **not read**.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Proposition R | proved as stated | uses NB1 of C4-M2 only in its TRUE clause (g ≥ P is derived first); triples with g < P are handled by "\|Y\| < 6D"; runs use the strict "< k/C₀" |
| Lemma R | proved as stated | p odd: two classes; p = 2: four residues under "4 \| c′ or E ≤ 2"; false without the proviso (up to 64 solutions at E = 11, 12) |
| Proviso at every use | satisfied | the only use is in Theorem KP: γ − v ≥ 2 gives 4 \| c′; γ − v = 1 gives E = 2 − m ≤ 2 |
| Lemma W | proved as stated | — |
| Theorem KP | proved as stated | every term and constant checked; g a power of p for b = p^k; p \| 3h and p ∤ 3h alike; C₀ = 20.399, 9.232, 8.399 |
| Theorem MP | **proved as stated** | rests only on refereed statements used as proved; every b = p^k, e = 0, pinned or virtual, every (W\*) rectangle; no side condition |
| [C] parts | confirmed where rerun | §3 |

## 2. The proofs, step by step

- **Proposition R.** (a) If |Y(triple)| < 6D ≤ C₀D, done. Otherwise hP ≤ 2D ≤ |Y|/3 and the argument of S0 (a) of C4-M
  (Corollary LY0 and Lemma AF) gives g ≥ P; only THEN is NB1 of C4-M2 invoked, in its true clause (g ≥ P and
  g² ≤ P·b^s·A ⇒ |Y| ≤ 3^(2/3)h + 1 < 6D). The false clause of NB1 (for g < P; my defect 1 on C4-M2) is NOT used:
  triples with g < P are disposed of by the first line (they have |Y| < 6D, which follows from LY0). So the triple is
  hard and |Y| ≤ kub(c(x₁)) ≤ max_c kub ≤ C₀D (Lemma K of C4-M2). ✓ (b) Runs with gaps < k/C₀ (the strict form I asked
  for in my last report); a run of three gives a triple with D < k/C₀ and |Y(triple)| ≥ k > C₀D; the ≥ k/C₀ gaps sum
  to < U − U/b < B (e = 0); so |X| < 2 + 2C₀B/k and |X||Y| < 2|Y| + 2C₀B. ✓ No side condition on |X|, |Y| is needed
  (k ≥ 1; k = 0 is empty). The constant is right for |Y| up to b^s: 2|Y| + 2C₀b^s ≤ (2 + 2C₀)b^s.
- **Lemma R.** Two unit solutions give p^E | (w − w′)(w + w′ + c′) (u invertible). p odd: if w ≡ w′ (mod p) the second
  factor ≡ 2w is a unit, else the first is: two classes. p = 2, E ≤ 2: at most 2^(E−1) ≤ 2 odd residues. p = 2, 4 | c′:
  the two factors are even with sum 2w + c′ ≡ 2 (mod 4), so exactly one has valuation 1 and the other ≥ E − 1: at most
  two classes mod 2^(E−1), four residues mod 2^E. ✓ r need not be a unit. Without the proviso the bound is false (my
  count: 2, 4, 8, …, 64 solutions at E = 3 … 12 with c′ ≡ 2 mod 4).
- **The proviso at every use (Theorem KP).** The only use: c′ = c·p^(γ−v), E = 2γ − t − m − 2v ≥ 1. If γ − v ≥ 2 then
  4 | c′ for p = 2; if γ − v = 1 then E = 2 − m ≤ 2 (t = 0 at p = 2). ✓ So the proviso holds wherever the lemma is used.
- **Lemma W.** W = p^(2γ−n−t−m)/P; γ = min(n, t + 2m + q) gives 2γ ≤ n + t + 2m + q; p divides at most one of α, β, P,
  so p^q ≤ P; p^m ≤ h. ✓ (The hypothesis t + m < 2γ is not needed for the inequality.)
- **Theorem KP.** b = p^k: B = p^n, g = p^γ, everything is in p (k only enters through n = ks). The split: (i) z = 0 and
  z with t + m + 2v ≥ 2γ: v_p(3hz(z + cg)) ≥ t + m + v + min(v, γ) ≥ 2γ, ν = 0 for every c; these are the multiples of
  p^⌈(2γ−t−m)/2⌉ below p^γ, i.e. p^⌊(t+m)/2⌋ of them, or all g when t + m ≥ 2γ; p^(t+m) = 3^t·p^m ≤ 3h (t = 1 only at
  p = 3, where 3^(m+1) | 3h), so Z ≤ √(3h) in both cases ✓. (ii) z ≠ 0 with t + m + 2v < 2γ: v < γ ≤ v_p(cg), so
  v_p(z + cg) = v and ν = p^(t+m+2v)·r with p ∤ r and |r| < V_v; fewer than 2V_v such r ✓; r ≡ u·w(w + c′) (mod p^E)
  with u = 3h/p^(t+m) a unit (this is where p | 3h and p ∤ 3h are treated alike), Lemma R: ≤ ρ classes, each with
  ≤ L/p^E + 1 values below L ✓; V_v·L/p^E = V/(g·p^v) ✓. (iii) Sums: Σ_v p^(−2v) ≤ p²/(p² − 1), Σ_v p^(−v) ≤ p/(p − 1) ✓;
  W ≤ h (Lemma W) and V/g = g/(PB) ≤ 1/P ≤ 1/2 ✓. (iv) Constants: with 1 ≤ h ≤ D, C₀ = √3 + 2ρp²/(p² − 1) + ρp/(p − 1)
  = 20.399 (p = 2), 9.232 (p = 3), 8.399 (p = 5, decreasing in p) ✓, so 20.41, 9.24, 8.41 are valid.
- **Theorem MP.** Uses: Proposition R (hence S0 (a)/LY0/AF and Lemma 0 of C4-M, Lemma K and the TRUE clause of NB1 with
  Proposition LT of C4-M2, all refereed and proved as used) and Theorem KP (Lemmas R, W). Every statement used is proved
  as used. Range: every b = p^k (k ≥ 1), e = 0, s ≥ 1, pinned (L even) or virtual; no condition on |X|, |Y|; with or
  without carry. Constants 2 + 2C₀ = 42.82, 20.48, 18.82 ✓. Theorem MP is **proved**.

## 3. My tests (the M4; `W3/c4m3-ref/`)

- **Lemma R** (`rhor.c`, `runB.out`): exhaustive for p ∈ {2, 3, 5, 7, 11, 13}, every E with p^E ≤ 4096, every c′ ≡ 0
  (mod p) and every r; every unit u when p^E ≤ 256, three units above (u only relabels r). Maximum number of unit
  solutions: 2 for every odd p and E (claim 2); 4 for p = 2 under the proviso (claim 4, attained from E = 3); without
  the proviso (c′ ≡ 2 mod 4, E ≥ 3) 2, 4, 8, 8, 16, 16, 32, 32, 64, 64 at E = 3 … 12. Mutant (bound 1 for p odd, 2 for
  p = 2): fails in every set with E ≥ 1 (p odd) and E ≥ 3 (p = 2).
- **Theorem KP** (`kp.c`, `runB.out`): every shape with P ≤ Pmax, gcd(α, β) = 1, every h with hP < B − B/b and g ≥ P, and
  for EVERY c ∈ [0, g), kub(c) recounted by brute force from Lemma K's definition, at b = p^k: (2, 8), (2, 10), (2, 11),
  (3, 5), (3, 7), (4, 5), (5, 4), (5, 5), (7, 4), (8, 3), (9, 3), (11, 3), (13, 3), (16, 3), (25, 2), (27, 2), (49, 2)
  (Pmax 12–20; up to 14,143 shapes per set). **0 failures** of the first form (with Z, W, V/g), of the second form, of
  kub ≤ C₀D, and of "the number of z with ν = 0 is Z". The first form is nearly attained (largest kub/bound 0.9928).
  Mutant "kub ≤ Z" (carry term dropped) fails in every set (up to 1,000 shapes). Over hard shapes the largest kub/D is
  0.56 (p = 3), 0.5 (p = 2), 0.28 (p = 5), 0.22 (p = 7), far below C₀.
- **Theorem MP directly on rectangles** (`maxrect.c`, `runA1.out`, `runA2.out`): every maximal (W\*) rectangle (closure
  of the window classes, |X| ≥ 2; rectangles with |X| = 1 have |X||Y| ≤ b^s trivially) at e = 0, b = p^k:
  b = 2 (s = 5 … 10), 3 (s = 3 … 6), 4 (s = 2 … 4), 5 (s = 1 … 4), 7, 8, 9 (s = 1 … 3), 11, 13, 16, 25 (s = 1, 2), 27 (s = 1): 35 parameter sets, up to 97,023 maximal rectangles per set ((3, 7), (4, 5), (4, 6) exceeded my 120-s limit; (27, 2) and the s = 1 sets b = 32 … 1024 were not reached). Largest |X||Y|/b^s: 1.80 (b = 5, s = 1: 3 × 3), 1.14 (b = 7, s = 1), 1.11 (b = 9, s = 1), 1.00 (b = 27, s = 1: 9 × 3); at every set with s ≥ 2 the maximum is X × {0} with all prefixes, ratio exactly 1 − 1/b; **0 failures of |X||Y| < 2|Y| + 2C₀b^s** (C₀ computed for the
  actual p, i.e. at most the report's constants). The data stay below the bound by a factor of at least 10 (18.80/1.80 at b = 5; about 20 to 40 elsewhere).
  Mutant |X||Y| ≤ b^s: fails at b = 5, s = 1 (3 × 3) and b = 7, s = 1 (4 × 2).

## 4. Composite bases: which loss is real [J]

Exact max_c kub (brute force over every c and z, `kp.c`, `runB.out`) over hard shapes at composite b, against D and
against h, and on hard shapes whose (αβP)_b ≥ 4P (where the author's loss (ii) is largest):

| b (ω) | s, Pmax | max kub/D | max kub/h | max kub/D on (αβP)_b ≥ 4P |
|---|---|---|---|---|
| prime powers (1) | many | ≤ 0.56 | ≤ 1.33 | — (never occurs) |
| 6 (2) | 4, 20 | 0.83 | 2.0 | 0.30 |
| 10 (2) | 3, 20 | 0.20 | 0.6 | 0.12 |
| 12 (2) | 3, 20 | 1.00 | 2.5 | 0.40 |
| 30 (3) | 2, 30 | 0.50 | 4.0 | 0.50 |
| 42 (3) | 2, 40 | 0.50 (h = 1, (3, 4, 7): kub = 2, as the author) | 2.0 | 0.50 |
| 210 (4) | 1, 40 | 0.80 (h = 1, (2, 5)) | 4.0 | 0.80 |
| 2310 (5) | 1, 40 | 0.64 (h = 1, (10, 11): kub = 7) | 7.0 | 0.64 |

[J] **Loss (ii), (αβP)_b/P in Lemma W, is real as a loss relative to h**: at h = 1, kub reaches 4 (b = 210) and 7
(b = 2310), on shapes where (αβP)_b/P = 10 and 110; so no bound kub ≤ C·h with absolute C holds at composite b, and an
argument that measures the carry term by h (as Lemma W does) must lose. **Relative to D it is an artefact in the data**:
kub/D stays ≤ 1 in every set, because the shapes with large (αβP)_b/P have large max(α, β). **Loss (i), 2^ω(g) from
Lemma R across primes, is not seen**: max kub/D does not grow with ω (0.56, 0.83–1.0, 0.5, 0.8, 0.64 for ω = 1 … 5);
the per-r multiplicity 2^ω is a worst case per residue that the short range and the size condition do not let
accumulate in these ranges. So the composite statement to aim at is "kub ≤ C₀·D" proved with D (not h) as the unit,
and the 2^ω loss looks like an artefact of the per-residue count. Limits: s ≤ 4 and P ≤ 40, g ≤ 4096; b = 30030 and
(210, s = 2), (60, 2) were stopped by me unfinished.

## 5. What the record may state

- **Proposition R:** at e = 0, if every hard triple has max_c kub(c) ≤ C₀·D for some C₀ ≥ 6, then every triple has
  |Y(triple)| ≤ C₀·D and every (W\*) rectangle has |X||Y| < 2|Y| + 2C₀·b^s.
- **Lemma R, Lemma W, Theorem KP** as stated (Lemma R for p = 2 with "4 | c′ or E ≤ 2"; false without it).
- **Theorem MP:** for every prime-power base b = p^k at e = 0 (pinned or virtual), every (W\*) rectangle of valid
  prefixes and suffixes, with or without a carry, has |X||Y| < 2|Y| + 2C₀·b^s < (2 + 2C₀)·b^s, with C₀ = 20.41 (p = 2),
  9.24 (p = 3), 8.41 (p ≥ 5): below 42.82·b^s, 20.48·b^s, 18.82·b^s. Hence (M), (T′_carry) and (T′_W\*) hold at e = 0
  for prime-power bases. It rests on Lemma 0, LY0, AF, S0 (a) and LT of `W3/C4-M.md`, Lemma K and the TRUE clause of
  NB1 of `W3/C4-M2.md` (that is: a triple with g ≥ P and g² ≤ P·b^s·gcd(3h, g²) has |Y(triple)| ≤ 3^(2/3)h + 1), all
  refereed. [C] exhaustive maximal-rectangle searches stay far below the bound (§3).
- Composite bases and e = 1 are open.

## 6. Not covered; slips; what runs

**Not covered.** Theorem MP on rectangles at (3, 7), (4, 5), (4, 6) (time limit), (27, 2) and the s = 1 sets b ≥ 32;
KP at shapes with g > 4096; composite b beyond the table; e = 1.

**Slips.** (1) I stopped my own drivers to shorten the lists: runA (38802 with child 38845, b = 2, s = 11), runA2 (39026;
its children had ended), runA3 (39889 with 40298/40299, b = 27, s = 2), runB (38803 with 39822, b = 30030) and two runB
children 39228 (b = 60) and 39624 (b = 210, s = 2); the children's PIDs were read with `ps`, not recorded at start.
(2) Some status checks on the M4 were close together (no loop, but many single calls).

**What runs:** nothing of mine (checked 04:01 UTC on the M4 and on ivory). The author's job was not touched.
