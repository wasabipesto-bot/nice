# Referee report on W2/P6-CONGRUENCE.md (no further congruence)

*Written by one agent of this program, alone, no subagents; started 2026-12-23 (`date -u` at the first M4 launch:
16:17:49 UTC). Scripts and outputs in `W2/p6-ref/`; M4 work in `~/claude/w2-p6ref/` (copied back). Nothing in
`W2/P6-CONGRUENCE.md` or `W2/p6/` was changed. Labels: **proved here**, **verified by computation**, **read**,
**a source's claim (unchecked)**, **my judgement**. P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`.*

## Verdicts

| item | verdict |
|---|---|
| 1. Statement (§1) | faithful reading of OPEN.md P6, proved as stated; it is the strongest natural reading (root classes imply A_b). Two small corrections: b = 2 is admissible with A_2 = {1} (omitted below 12); "class" stays a choice of the report |
| 2. Lemmas 1–3 (§2) | proved as stated |
| 3. Certificates (§3) | verified independently: 191 of 191 root classes at 12–100, counts 54 / 191 agree, 158 of 158 stored certificates at 33–100, finer and split classes at two bases each, failure below 12 reproduced |
| 4. Theorem D (§4) | proved as stated (construction + computation); construction re-run by direct arithmetic at 13 bases from 2082, sample of the computation re-done (see below). Threshold per residue: from K ≥ 416, i.e. b ≥ 2082, 2083, 2084, 2085 for b ≡ 2, 3, 4, 0 (mod 5); the first admissible bases are 2082, 2088, 2084, 2085 |
| 5. §5 | O1 and O3 proved as stated; template lemma proved; coverage spot-checked (degree 6, 7, 8); 5.2 symmetry proved, "half rank" only measured; **TC is not well posed as written and needs a repair** (below); 5.4(i) is judgement |
| 6. Earlier items | nothing restated as new, nothing contradicted; one nearer item omitted (BX.5 statement (1)) |
| 7. Two sentences | below |

## 1. The statement (§1)

**Read** (`PUBLIC/OPEN.md` lines 202–204; `AGENDA/AGENDA-2026-12-21.md` lines 185–193; `PUBLIC/RESULTS.md` line 57;
`EX/CONDITIONAL.md` lines 23–26): the quotations in §1 are exact. I_b, A_b, admissibility (b mod 5 ≠ 1, b mod 4 ≠ 3)
are as the record has them. "Labels" and "class" are not defined in the record.

- Histogram. h(n) counts the base-b digits of n² and of n³ together, with multiplicity, no leading zeros. That is the
  record's object: Σ_{digits of n², n³} w(d) is a sum over the b digits of the concatenation, i.e. w·h(n). **Proved
  here**: on I_b each of the two digit lengths is constant (they are nondecreasing in n and sum to b; also read in
  `EX/CONDITIONAL.md` line 25), so Σ h = b and the separate counts are fixed; the split extension of §3 uses this.
- Root classes. On a root class the congruence defining A_b is a single residue condition; A_b is the disjoint union
  of its root classes, and Λ_{A_b} ⊇ Λ_C for every root class C, so **P6 on every root class implies P6 on A_b**
  (proved here: both lattices lie in Λ_triv by Lemma 1, and Λ_C = Λ_triv forces Λ_{A_b} = Λ_triv). Finer classes are
  stronger still. So P6(b, C) on root classes is a sharpening of the record's text under the reading "a class = A_b",
  and is exactly the record's text under the reading "a class = a root class". **My judgement:** the reading is the
  natural one and the report says plainly that it is a choice; a sentence in the public record should name it.
- The trivial family. **Proved here** (this is Lemma 2(a) and Lemma 1): the pairs (w, M) with w·Λ_triv ⊆ MZ are
  exactly w ≡ α + βd (mod M) with M | (b − 1)β, and each of these is constant on all of A_b. Nothing trivial is
  missing: a weighting that sees only the number of digits is a constant (Σ h = b), i.e. α; the per-power digit sums
  are invisible to the merged histogram (they are the split extension); position-dependent filters (W, b + 1, b^r ± 1
  of `S23/DESIGN.md` §2.2) are not functions of h. The weighting "number of nonzero digits" is not affine, and it is of the form α + βd mod M only for M = 1 (w₀ = 0,
  w₁ = w₂ = 1 force 1 ≡ 0), so on every certified class it is constant modulo no M ≥ 2 (by P6 itself); it is not a
  missed trivial congruence.
- The remark on real weightings is right: full rank of Λ_C over Q forces a real w annihilating Λ_C to be constant.
- **Correction (verified by computation, `W2/p6-ref/small_out.txt`):** below 12 the report's list "admissible b with
  A_b ≠ ∅ are 4, 8, 9, 10" omits b = 2 (admissible; I_2 = {1}, A_2 = {1}, since m = 1). Its single class has rank
  0 < 1, so P6 fails there too; the conclusion "fails on every root class for every admissible b < 12" stands.

## 2. Lemmas 1–3 (§2): proved as stated

Read line by line; each step checks.
- Lemma 1: Σ(h(n) − h(n′)) = b − b = 0; s_b(N) ≡ N (mod m) because b ≡ 1; so S(n) ≡ n² + n³ ≡ b(b − 1)/2 on A_b.
  The second claim: S_w ≡ αb + βS, and βS(n) − βS(n′) = βm·(integer) ≡ 0 when M | βm. Correct.
- Lemma 2(a): v_d = e_d − e_0 − d(e_1 − e_0) has Σ = 0 and Σ d·v = d − d = 0; u = m(e_1 − e_0) has Σ d·u = m. Both lie in
  Λ_triv; w·v_d ≡ 0 and w·u ≡ 0 give w_d ≡ w_0 + d(w_1 − w_0), m(w_1 − w_0) ≡ 0. Correct (generation of Λ_triv by
  these is not needed for this direction, and the converse is Lemma 1).
- Lemma 2(b): finite index is not needed. If Λ_C ⊊ Λ_triv (whether of smaller rank or of finite index > 1), the
  quotient is a nonzero finitely generated abelian group, hence has a nonzero character into Q/Z; Q/Z is injective,
  so the character extends from Λ_triv to Z^b; a common denominator M of the values on e_0, …, e_m gives w with
  w·Λ_C ⊆ MZ, w·Λ_triv ⊄ MZ. Valid for every M, including M sharing factors with b − 1. When the rank is smaller the
  witness can even be taken with exact constancy (w rational, orthogonal to Λ_C and not to Λ_triv). "Iff" holds in
  both directions.
- Lemma 3: under Z^b_0 ≅ Z^m (drop v_0), Σ d·v_d involves only v_1, …, v_m and has coefficient 1 at d = 1, so Λ_triv is
  the kernel of a surjection Z^m → Z/m: **[Z^m : Λ_triv] = b − 1 exactly**. For a nonsingular m-subset spanning L′ ⊆ L,
  [Z^m : L′] = |Δ| = [Z^m : L]·[L : L′], so [Z^m : L] | Δ; hence it divides the gcd m; and m | [Z^m : L] because
  L ⊆ Λ_triv. So L = Λ_triv. Smith form diag(1, …, 1, m) is the same statement (rank m, index m). Correct.

## 3. The certificates (§3): verified independently

Own program `W2/p6-ref/ref.py` (written from scratch; no code read from `W2/p6/` beyond the file formats of
`cert2_J0_33_100.txt`): digit lengths by exact power comparison, I_b by bisection on the total digit count (no closed
form), R(b) by brute force over residues, members sampled uniformly in each class (the whole class when it has at most
3b + 50 members), every difference asserted to lie in Λ_triv, and the exact index of the span computed by an echelon
form modulo the determinant Δ of one nonsingular (b − 1)-subset (Bareiss), completed to a Howell form, so that the index
is the product of the pivots (exact; correct because ΔZ^m ⊆ L). Self-test against a plain unreduced echelon on 300
random lattices (`ref.py selftest`: ok); for dimension ≤ 40 each certified class was also cross-checked by the plain
echelon (assertion in `certify_class`). Runs on the M4 (`run_m4.sh`, one process at a time) and on ivory (seconds,
under the wrapper).

- **Root classes 12–100** (`roots_12_100.txt`; `ref.py roots 12 100 11`): every admissible b has R(b) ≠ ∅ and a
  nonempty I_b; **54 bases, 191 classes, all 191 have index exactly b − 1** (SUMMARY line). 12–32: 13 bases, 33
  classes, all certified (also on ivory, `ref.py roots 12 32 3`). Counts agree with the report. Up to 2200 the root
  counts give 1,314 admissible bases and 7,658 classes with no base lacking a root, as reported (one-line count on
  ivory, recorded in `counts.txt`).
- **Stored certificates 33–100** (`stored_33_100.txt`; `ref.py stored cert2_J0_33_100.txt 1`): all 158 CERT2 lines
  re-checked (not only a sample): every listed root is in I_b and in its class, and the span of its differences has
  index exactly b − 1: **158 of 158 OK**, by an index computation (not by the report's minors).
- **Finer classes** (`fine_*.txt`): mod (b − 1)b at b = 20 (40 of 40 classes) and b = 28 (112 of 112); mod (b − 1)b² at
  b = 24 (1,152 of 1,152) and b = 29 (1,682 of 1,682): all certified. The totals 673 (mod (b − 1)b, b = 17–32) and
  15,504 (mod (b − 1)b², b = 22–32) are |R(b)|·b and |R(b)|·b² summed over the admissible bases: agree (`counts.txt`).
- **Split histogram** (`split.txt`): trivial lattice of index m² in Z^{2m} (both lengths fixed on I_b; per-power digit
  sums ≡ r², r³). b = 20: 2 of 2 classes, index 361; b = 28: 4 of 4, index 729; b = 13: both classes fail, each has 18
  members and the rank is 17 < 24 = 2m. Agrees with the report (29 classes at 14–32 counted: `counts.txt`).
- **Below 12** (`small_out.txt`, whole I_b enumerated): b = 2: A = {1}; b = 4: A = {2} (class r = 0 empty); b = 5: A
  empty; b = 8: classes of size 1; b = 9: sizes 1, 2, 2; b = 10: four classes of 6 members, rank 5 < 9 each; A_10 as a
  whole (24 members) has rank 9 and index 9 = m, so P6 holds on A_10 but not on its root classes. **Why it fails:** a
  class with k members spans rank ≤ k − 1, and P6 needs rank b − 1, so k ≥ b; with rank 5 < 9 at b = 10 a rational w
  orthogonal to Λ_C and outside span(1, d) exists (the orthogonal complement has dimension 10 − 5 = 5 > 2), giving an
  exactly constant non-trivial weighting. Agrees with the report's table (rank and Hermite products 12, 3, 1, 4 for the
  b = 10 classes are the report's; I checked rank and index 0 only).

## 4. Theorem D (§4): proved as stated

**The logic** (proved here, read line by line). σ(v) = Σ d·v_d / m maps Λ_triv onto Z with kernel Λ_0. If Λ_C has v
with σ(v) = ±1, then Λ_C + Λ_0 = Λ_triv; a weighting α + βd constant mod M on C gives βm·σ(v) ≡ 0, so M | βm; and
Λ_C = Λ_triv ⇔ Λ_0 ⊆ Λ_C (⇐: Λ_C ⊇ Λ_0 + Zv = Λ_triv). Correct. For 12 ≤ b ≤ 2200, gcd_i (S(n_i) − S(n_0))/m = 1 gives
such a v by linearity of σ. Correct.

**The interval I_b and A** (proved here). ⌊2τ⌋ + ⌊3τ⌋ + 2 with τ ∈ [K, K + 1) is 5K + 2 + j, j = 0, 1, 2, 3 on
[0, 1/3), [1/3, 1/2), [1/2, 2/3), [2/3, 1); so b ≡ 2, 3, 4, 0 (mod 5) and K = (b − 2 − j)/5. A = ⌈b^θ₀⌉ and A + 1 ≤
b^θ₁ for b ≥ 64 (the four differences checked). My program does not use this closed form: it finds I_b by bisection
and confirmed A·b^K ∈ I_b at every base tested.

**Slot lemma** (proved here, line by line). Sizes: e = 0 values ≤ 6·(b − 1)³ < b⁴ (A < b since θ₀ < 1); e = 1 values
≤ 6b²·2 < b³ for b ≥ 13; e = 2 values ≤ 3m·ρ < 3b² (ρ < b assumed); e = 3 values < b. Offsets g·t ≤ 27 for D ≤ 3, so
each slot lies in [base, base + 30). Bases: within one p, e is fixed by (α, β, γ), so equal α forces distinct (β, γ),
and β ≤ 3 < 4 makes β + 4γ distinct: difference ≥ G = 32 > 30. Different α: difference ≥ K − 12G ≥ G when K ≥ 13G.
The lower part is < b^{4G+1} ≤ b^K. Everything checks. (The same argument gives the general form used in §5.3 with
G ≥ g(3D + 1), K ≥ 13G.)

**Construction** (proved here). R̃₁² = 1,2,3,2,1; R̃₂² = 1,2,1,2,2,0,1; cubes as listed (recomputed by hand-free
arithmetic in `ref.py thmd`); R̃(1) = 3 for both. Slots with γ ≥ 1 need γ + e ≤ 3, so e ≤ 2, and e = 2 forces
(0, 0, 1, 2) in n³ with c = 3w = 3m. Hence V = H̃(9m) − H̃(3m) − H̃(6m), and c·m = (c − 1)b + (b − c) gives the stated
V with Σ d·V_d = −m. Correct. **Threshold:** the only binding condition is K ≥ 416, i.e. b ≥ 5·416 + 2 + j: 2082
(b ≡ 2), 2083 (b ≡ 3; but 2083 ≡ 3 mod 4 is not admissible, so the first admissible base of this residue is 2088),
2084 (b ≡ 4), 2085 (b ≡ 0). The "range 2082 to 2085" is this residue dependence; the overlap with the computation up to
2200 is ample.

**Verified by computation** (`thmd.txt`; `ref.py thmd 2082 2083 2084 2085 2088 2089 2090 2092 2094 2097 2100 2500
3002`): the four roots built as integers from the definition (no slot formula), for every root class of each base:
membership in I_b and in C_{b,r} (direct digit counts and residue), the actual histograms, V equal to the predicted
vector, Σ d·V_d = −m. All 12 admissible bases ALLOK (2083 is not admissible), 2 to 32 classes per base, 88 classes in all; I_b found by bisection contains A·b^K at every base. This covers the smallest base of every residue (2082, 2088, 2084, 2085) and all four
residues again above.

**Computation 12–2200** (`dsample.txt`; `ref.py dsample 12 2200 70 7 12 13 14 17 2197 2198 2200`): own digit sums, own
sampling. 77 bases (70 drawn at random from the 1,314 admissible bases in 12–2200, plus 12, 13, 14, 17, 2197, 2198, 2200; 40 of them above 1000), **479 root classes, 479 OK** (gcd 1 reached with 2 to 11 members, 3 or 4 for most; every member checked in I_b and in its class; every difference S(n) − S(n₀) checked ≡ 0 mod b − 1). The report flags no class as special (`mpart_12_2200.txt` has only MPART and DONE lines; no
NOROOT): nothing further to check.

## 5. Section 5

- **O1 (proved as stated).** The listed coefficients are exactly the multinomial coefficients of n², n³ in separated,
  carry-free position; a_s² and a_s³ are 1 or composite, 2a_s a_t is even, the other two are multiples of 3; so no
  prime p ≥ 5 occurs as a digit, h_p = 0, every difference has v_p = 0, while e_{p} − e_{p−1} − e_1 + e_0 ∈ Λ_0 has
  v_p = 1. Needs 5 ≤ p ≤ b − 1, i.e. b ≥ 6, as stated. The conclusion "carries are necessary" is proved only relative
  to this class of roots (that is how it is stated).
- **5.2.** The symmetry h(n(x, y)) = h(n(y, x)) is proved (the multiset of monomial values is invariant under x ↔ y,
  multinomial coefficients are symmetric, the class depends on x + y). "Rank about b/2" is measured, not proved, and
  symmetry alone does not bound the rank by b/2; label it [V] only. Not recomputed by me.
- **5.3 template lemma (proved).** With equal coefficient multisets and equal multisets of nonzero square
  coefficients, the slots with e ≤ 2 agree and only (0, 0, 0, 3) differs; each cube coefficient is a single digit
  (< b), so the vector is Σ(e_ρ − e_0) − Σ(e_ρ′ − e_0); it lies in Λ_0 (Σ ρ = R̃(1)³ = R̃′(1)³). **O3 (proved):**
  (Σ a_t x^t)³ ≡ Σ a_t³ x^{3t} = Σ a_t x^{3t} (mod 3) for a_t ∈ {0, 1}; the same congruence holds for every integer
  coefficients with a_t³ ≡ a_t, so labels ≡ 2 (mod 3) arise only from coefficients ≡ 2. **Coverage (verified by
  computation, own code `W2/p6-ref/tmpl.py`, `tmpl_out.txt`):** D = 6: unit pivots at every label 9–33 (ivory); D = 7: 9–63 (`tmpl_D7.txt`); D = 8: 9–81 (`tmpl_D8.txt`); at every D labels 2, 3, 5, 8 (and 1, which σ fixes) get no pivot; 0/1 polynomials of degree ≤ 9: no pivot at any label ≡ 2 (mod 3) (ivory). All agree with the report; D = 9 (9–147) not rerun. The coverage sentence "then with the balanced
  vectors on labels ≤ 8 it contains Λ_0 ∩ Z^{[0,B]}" is correct as algebra, but those small-label vectors are not
  shown to lie in Λ_C: the coverage is conditional on them (the report says so in 5.4(ii)).
- **TC (gap: not well posed as written; repair).** (a) "the explicit vectors V of §4 and their relatives" is
  undefined, and V depends on b (labels b − 3, b − 6, b − 9) and is not in Λ_0 (σ(V) = −1), so the statement is not
  "stated without b" and the part that matters (labels 2, 3, 5, 8) is hidden in the undefined word. (b) "There is
  c > 0" is too weak for the implication: the slot lemma needs 13·g·(3D + 1) ≤ K ≈ (b − 5)/5, i.e. D ≤ (b − 200)/585
  for g = 3, so c must be at most about 1/585; with a large c the slot lemma does not apply. **Repair (exact):**
  *TC′. For every B ≥ B₀, the template vectors of polynomials with coefficients in {0, 1, 2}, degree ≤ B/600, all
  square and cube coefficients ≤ B, together with Λ_0 ∩ Z^{[0,8]}, span Λ_0 ∩ Z^{[0,B]}.* *S8. For every admissible
  b ≥ b₁ and every root class C, Λ_0 ∩ Z^{[0,8]} ⊆ Λ_C.* **Proved here:** TC′ and S8 imply P6(b, C) for every root
  class of every admissible b ≥ max(b₀ for B₀, b₁, 7,961). Proof: take B = b − 1, so Λ_0 ∩ Z^{[0,B]} = Λ_0. A template
  pair of degree D ≤ (b − 1)/600 ≤ (b − 200)/585 (true for b ≥ 7,961) satisfies the slot lemma with g = 3,
  G = 3(3D + 1), K ≥ 13G (e = 1 values < 12b² < b³, e = 2 values ≤ 3m·B < b³, e = 3 values ≤ B < b), and with
  w = 0 and u ≡ r − A − R̃(1) both members lie in C; so every template vector lies in Λ_C; with S8, Λ_0 ⊆ Λ_C, and
  Theorem D finishes. TC′ is a statement about integer polynomials only; S8 is not, and is the real open core at
  the small labels (no template reaches 2, 3, 5, 8; label 1 never has a pivot because σ fixes it).
- **"Where each route stops".** O1 and O3 are proved obstructions (for the stated classes of roots); 5.2's half rank
  is a measurement; 5.4(i) ("every member whose digits are explicit in b is sparse", "carries come from c·(b − 1)^j
  and templates") is **judgement**, not proved. One piece of 5.4(i) is provable and I record it (proved here): a
  {0, 1, 2}-polynomial with k nonzero coefficients has every cube coefficient ≤ 8k² (fix two of the three indices), so a
  template reaching label ≈ b/2 needs k ≥ √(b/16); "about √b" is right as an order of magnitude lower bound.

## 6. Earlier items

**Read:** BX.5 (`EXPERIMENTS.md`, heading at line 3847; the report's line 3758 does not point to it),
S23 §2.2 (`S23/DESIGN.md` lines 84–99), REP.1 (`EXPERIMENTS.md` line 5759), AGENDA line D. Nothing in the report is
already in the record as a result: BX.5 measured a different lattice (rectangle defects of the search's pair graph,
index 1 or 2) at six bases; S23 §2.2 shows positional sums give no pruning, not a statement about the histogram on
roots. No contradiction: BX.5's index 2 at odd b is for the defect lattice, not for Λ_C. **Omitted nearer item:**
BX.5 also records an outside answer's statement (1), "every histogram checksum into an abelian group factors through
the digit sum mod b − 1 or has separation rank b^Ω(L)" (asymptotic, verified there on 200 cases, vacuous at bases
60–200); that is the closest earlier statement in spirit to P6 and should be named next to Theorem D.

## 7. Two sentences for the public record

"For every admissible base 12 ≤ b ≤ 100 and every residue class r mod b − 1 of A_b, the digit histogram of n², n³ on
the class carries no congruence other than the digit sum mod b − 1 (exact lattice certificates, checked by two
independent programs; also on finer classes mod (b − 1)b and (b − 1)b² up to b = 32), while for every admissible
b < 12 the classes are too small and the statement fails. For every admissible b ≥ 12 it is proved that the digit sum
itself carries nothing beyond mod b − 1 on every such class (an explicit construction from b ≈ 2082 and computation
below), so what stays open for large b is only the balanced part Λ_0 ⊆ Λ_C, in particular at the small labels 2, 3, 5,
8."

## What I did not check

The report's own programs (not run, not read beyond file formats); the 7,658-class computation in full (sample only);
5.2's rank measurements and the D = 9 template run (labels 9–147); the M4 timestamps of the report.

## Rules

Followed: no subagents; nothing under /tmp or /dev/shm; ivory computations seconds each under the wrapper of
`TOOLS/IVORY-RULES.md` with the load read first (0.47–1.77); M4 only inside `~/claude/w2-p6ref/`, nice 19, one process
at a time, busy count read in a separate call before each launch (4, 3, 3); no sleep; no pkill/pgrep -f.
**Deviation:** my first M4 batch was too slow (unreduced echelon at b = 49); I killed it by its recorded PIDs (77193
bash, 77196 python) and relaunched with the modular index. Final `ps` (ivory 2026-12-23 16:25 UTC, `date -u` in the same call; M4 the same minute): nothing of mine runs on either machine (the processes listed for user claude on ivory belong to other sessions). The M4 folder keeps only my scripts and outputs, all copied into `W2/p6-ref/`.
