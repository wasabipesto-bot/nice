# Referee report on W2/P6-TEMPLATES.md §7b (Part A, 810–3,201) and §7c (Part B, 101–809), before the runs end

*Written by the referee of `W2/P6-TEMPLATES.md` (one agent of this program, alone, no subagents); started 2026-12-23
(`date -u` at the first M4 call of this task: 18:08:55 UTC). Scripts and outputs in `W2/p6b-ref/ab/`; M4 work in
`~/claude/w2-p6bref/ab/`. Nothing in `W2/p6b/` or `~/claude/w2-p6b/` was changed (read and copied only). Labels:
**proved here**, **verified by computation**, **read**, **my judgement**.*

## Verdicts

| item | verdict |
|---|---|
| 1. Part A, Proposition 5(a′) (K ≥ 264) | **proved as stated**: all new pairs multiplied out, thresholds 208 and 264 recomputed, the overlap of my first report is excluded by Lemma 4 for every K ≥ 208 / 264 (a proof, not a sample), Proposition 1's invariants hold for every v_t |
| 2. Part A below 1,322 (checked τ) | **sufficient as stated**: the checks prove Λ_0 ∩ ker ψ = T\* ⊆ Λ_C exactly; with the Φ check, Λ_C = Λ_triv. Labels 1, 2, 3, 5, 8 handled exactly as in Lemma 3 |
| 3. Part B (gcd of maximal minors = b − 1) | **a proof per certified class** (BX.6 Lemma 3), given exact determinants. **Gap: NOCERT classes.** The snapshot already has one, (364, 264), "gcd 2m after 8". It is not a failure of P6: 599 uniform members give F₂-rank m there. A repair is given in §3 |
| 4. Verifiers | written, validated (including tampered input), costs measured. Part A ≈ 30 min. Part B: exact ≈ 7 core-hours (over 4), so I propose the random-prime mode (≈ 0.7 core-hours, error ≤ 10⁻⁴⁰ in total) plus an exact sample (§4) |

## 1. Part A, Proposition 5(a′) — proved as stated

**Read**: §7b, `W2/p6b/parta.py` lines 29–72 (the SMALL table, the families, ALT_H: data only).
- **F0′** (proved here): R = 1 + 3x + λx³, R′ = 1 + 3x + λx⁴. Exponent sets {0,1,3} (Sidon, the single 3-sum
  coincidence (1,1,1) = (0,0,3)) and {0,1,4} (Sidon and B₃): exhaustively checked in my first report
  (`W2/p6b-ref/alg_out.txt`). By Lemma 2 the cube difference is e_t − e_27 − e_{3λ}, where c(1,1,1) = 3³ = 27,
  c(0,0,3) = 3·1²·λ, and t = 27 + 3λ ≡ 0 (mod 3), t ≥ 30. The labels 27 and 3λ are multiples of 3, so ψ = 0. F1 and
  F2 are unchanged from §3.
- **The eight small pairs** (verified by computation, own code `ab/alg_a.py`, output `ab/alg_a_out.txt`; a finite
  check, hence a proof for these eight):
  - every pair has equal coefficient multisets, equal square multisets, and R(1) = R′(1);
  - degree ≤ 7, coefficients ≤ 2, largest square coefficient 9 (t = 24), largest cube coefficient 36;
  - the non-cancelling cube coefficients are ≤ 27 < b;
  - each vector is e_t + (labels < t), with Σ = 0, Σd·v = 0 and ψ = 0, and the eight vectors agree with
    `parta_algebra_out.txt`;
  - v_6 = τ_6.
  The families F1, F2, F0′ were also multiplied out for λ ≤ 1,100 (every t ≤ 3,300): 0 failures.
- **Thresholds** (proved here, Lemma 4 with P₂ = 0, so the slots of one α₀ lie in [α₀K, α₀K + 3H + W)):
  - Families: g = 4, D = 4, W = 4(3·4 + 1) = 52 = H, so K ≥ 3·52 + 52 = **208**. Value bounds, with R(1) ≤ 4 + (b − 2)/3 ≤ b/2:
    - e = 0: ≤ 3(b − 1)³ < b⁴ ≤ b^W;
    - e = 1: ≤ 6(b − 1)²·(b − 2)/3 < b⁴ = b^g;
    - e = 2: ≤ 3(b − 1)(b/2)² < b⁴;
    - e = 3: ≤ (b/2)³ < b⁴;
    - non-cancelling values t, 27, 3λ ≤ m.
  - Small pairs: g = 3, D = 7, W = 3·22 = 66 = H, so K ≥ 4·66 = **264**. Value bounds:
    - e = 1: ≤ 12(b − 1)² < b³;
    - e = 2: ≤ 27(b − 1) < b³;
    - e = 3: ≤ 36.
  - Fit in the interval: u·b^H + R(b^g) < b^(H+1) ≤ b^K. A = ⌈b^θ₀⌉, so the block lies in I_b for b ≥ 64.
  - K ≥ 264 ⇔ b ≥ 1,322, and 1,322 is admissible.
- **The overlap of my first report** (proved here). There the e = 1 windows of slot (3,(1,1,0)) at K + H + 4k met
  those of (3,(0,2,0)) at 2H + 4k′. That happened because K < 3H + W with H = 160. In Lemma 4 every slot with
  α₀ = 0 lies in [0, 3H + W), every slot with α₀ = 1 in [K, K + 2H + W), and α₀ ≥ 2 starts at 2K. So the condition
  K ≥ 3H + W makes all windows of one power disjoint, for every K that satisfies it: 208 for the families and 264
  for the small pairs. No base in 1,322–3,201 is left to sampling.
  - Supporting computation: `ab/provecheck_a.py` (every class, every t, actual vector = predicted) at the bases
    listed in §4: b = 1,322, 1,324, 1,325, 1,328 (the first proved base of each residue mod 5) and 2,334 (the top of my old failure band): every root class (2, 32, 2, 2, 2), 56,746 pairs, 0 mismatches (ab/provecheck_out.txt, M4 18:24-18:26 UTC).
  - Under the old layout my band of failures ended at 2,334 (K = 466 < 640). The new layout is proved there.
- **Lemma 3 carries over** (proved here):
  - v_4 = τ_4 (F1, λ = 1), v_6 (small), v_7 = τ_7 (F1, λ = 2). Restricted to (4, 6, 7) they form
    [[1,0,0],[0,1,0],[0,−1,1]], which is unitriangular.
  - So span{v_4, v_6, v_7} = Λ_T(8), by the argument of Lemma 3(a).
  - The top-down reduction needs only v_t = e_t + (lower labels) in Λ_0 ∩ ker ψ.
  - Proposition 1's invariants: every v_t has v_2 = v_5 = φ_1 = φ_2 = 0 (checked for all t ≤ 3,300 and the eight
    small ones), consistent with Corollary 1.

## 2. Part A below 1,322: what the checked certificate proves

**Statement proved by the checks** (proved here). Suppose, for one class C of an admissible b, all of the following
hold:
- (i) the A:Y members lie in I_b and in C, and the Φ-images of their differences span a lattice of index 3 in Z⁵
  (Hermite form);
- (ii) for every t ∈ {4, 6, 7, 9, …, m} the two rebuilt members, with the default or recorded H, lie in I_b and in C;
- (iii) their histogram difference v_t satisfies Σv = 0, Σd·v_d = 0, ψ(v) = 0, max{d : v_d ≠ 0} = t and v_t = 1.

Then **Λ_C = Λ_triv**. Proof:
1. Each v_t is a difference of two members of C, so it lies in Λ_C. It lies in Λ_0 ∩ ker ψ = T\*, which equals
   Λ_triv ∩ ker Φ (Lemma 3(d)).
2. Take w ∈ T\*. For t = m, m − 1, …, 9 subtract w_t·v_t; each step clears label t and touches only lower labels.
3. The rest lies in Λ_0 ∩ ker ψ ∩ Z^[0,8] = Λ_T(8).
4. v_4, v_6, v_7 lie there too: their support is in [0, 7] by (iii). They are unitriangular on (4, 6, 7) by (iii)
   (top label and coefficient 1), so subtracting w_7 v_7, w_6 v_6, w_4 v_4 leaves a vector of Λ_T(8) supported on
   {0, 1, 2, 3, 5, 8}.
5. That vector is 0: v_2 = v_5 = 0, then v_8 = φ_2 = 0, v_1 = φ_1 = 0, 3v_3 = Σd·v = 0, v_0 = Σv = 0.
6. Hence T\* ⊆ Λ_C. With (i), Φ(Λ_C) = M, and Implication\* (⇐, refereed) gives Λ_C = Λ_triv.

Notes:
- **Labels 1, 2, 3, 5, 8 get no pivot** and need none: they are absorbed by step 5 and by the Φ check, exactly as
  in Theorem P6\*.
- It does not matter which H was used, nor whether v_t equals the predicted vector (at b = 822 one label passed with
  a different vector, `parta_test_522.txt`). Only membership in C and the test count.
- The test must be on the support: no nonzero entry above t. The author's `tau_ok` uses max(v) over the nonzero
  entries, and so does mine.

## 3. Part B: gcd of maximal minors

**Why it is a proof** (proved here; BX.6 Lemma 3, refereed):
- m = b − 1, and Z^b_0 = {Σv = 0} ≅ Z^m via (v_1, …, v_m).
- L is the span of the rows h(n_i) − h(n_0), and L ⊆ Λ_C ⊆ Λ_triv, which has index m in Z^m.
- Each nonzero m × m minor D_j of a subset of rows is the index of the full-rank sublattice L_j ⊆ L that the subset
  spans. So [Z^m : L] divides D_j, and therefore divides gcd_j D_j.
- Minors of a subset can only over-estimate the index. So gcd = m together with m | [Z^m : L] gives [Z^m : L] = m.
  Then L = Λ_triv, and Λ_C = Λ_triv.

Conditions for this to hold:
- the members lie in C;
- the determinants are exact and nonzero;
- the rows enter in the same order as the stored values. The sign does not matter for the gcd, but my verifier
  insists on equality and reports a sign-only mismatch separately.

**Gap: classes without a certificate.**
- The snapshot of `cert_101_809_a.txt` (18:08 UTC, 837 CERT lines, b ≤ 394) contains
  `NOCERT 364 264 1492 gcd 2*m after 8`. That class is uncertified.
- My probe (`ab/probe364.py 364 264 600 1 2`, output `ab/probe364_out.txt`, M4) drew 600 members uniformly from the
  class. The F₂-rank of their 599 differences is **363 = m**. So 2 ∤ [Λ_triv : Λ_C], and there is no mod-2
  congruence.
- [my judgement] The cause is the selection: an m × m subset of rows that span F₂^m is nonsingular mod 2 with
  probability only ≈ 0.29, so eight subsets can all have even quotient.

**Repair (proved here).** Suppose a class has nonzero exact minors with gcd c·m, and for every prime p | c with p ∤ m
the differences of some members of C have rank m over F_p. Then:
- [Z^m : Λ_C] divides c·m;
- p ∤ [Λ_triv : Λ_C] for each such p (rank m mod p means Λ_C + pZ^m = Z^m);
- if every prime of c is of this kind, Λ_C = Λ_triv.

Primes p | gcd(c, m) need a finer test, a rank in Λ_triv/pΛ_triv. For (364, 264) we have c = 2 and m odd, so the
repair applies once the author stores the eight determinants (or reruns with more subsets).

## 4. The verifiers, validation and cost

**Part A**: `ab/verify_a.py`, with `ab/common.py` for the digits, the bisection interval and the Φ check.
- Per class:
  - completeness: classes derived from the class condition, then missing, extra and duplicate lines;
  - K;
  - the Φ check on the A:Y members;
  - tau=proved: K ≥ 264;
  - tau=checked: every t rebuilt and tested (§2);
  - `--tau-all` rebuilds the proved ones too, for samples.
- Validation:
  - The τ check, with the author's recorded alternatives, passes on test classes 822/820, 825/411 and 990/644
    (`ab/val_a_out.txt`). With defaults only it fails at the expected small labels.
  - Synthetic certificate lines in the stated format, with my own members (`ab/mkfake_a.py`):
    - both classes verify (`ab/val_a_fake.txt`), and the 8 absent classes of 822–825 are reported missing;
    - a tampered copy fails as it must (`ab/val_a_tampered.txt`: "tau t=9 H=66: vector fails";
      "tau=proved with K < 264").
- Cost: 0.37–0.67 s per class for the τ part at b ≤ 990, about 1 s at 1,321. The 1,863 classes of 810–1,321 come to
  **≈ 30 min**, plus the Φ part for all 9,452 classes at ≈ 0.02 s each, **≈ 35–40 min in total**.

**Part B**: `ab/verify_b.py` + `ab/detp.c` (determinant modulo primes p < 2³¹, my own elimination).
- Members are regenerated by the stated SHA-256 rule, with I_b found by bisection on the digit count (no closed
  form). Each member is checked to lie in I_b and in the class, and the histograms and rows are rebuilt. For each
  subset the determinant is then checked.
- Exact mode: CRT over fixed primes in (2³⁰, 2³¹) until the product exceeds 2·2^⌈log₂(H + |D|)⌉⁺³ (H the Hadamard
  bound); symmetric residue = D. Random mode: 8 primes drawn uniformly from the primes in (2³⁰, 2³¹) (rejection
  sampling, OS randomness, drawn after the certificate is fixed).
- Error bound in random mode, per determinant: if D′ ≠ D then |D′ − D| ≤ H + |D|. That number has at most
  ⌈log₂(H + |D|)/30⌉ prime factors above 2³⁰, out of 50,697,537 such primes, so the error is at most that ratio to
  the 8th power. The verifier sums these bounds.
- Validation:
  - exact mode on 101–130: 73 of 73 classes, 267 determinants equal (`ab/valB_exact_101_130.txt`);
  - exact mode on the whole snapshot (101–393): 833 of 833 certified classes verified, 2,946 determinants equal, 0 failures, (364, 264) the one missing class (NOCERT), wall time 761 s (ab/valB_exact_snapshot.txt);
  - random mode on 3 classes at 380–382: equal, error bound 4·10⁻⁴⁷;
  - (364, 264) is reported as MISSING/NOCERT.
- Measured cost at m ≈ 380: exact 0.68 s per determinant, random 0.12 s.
- Estimates (scaled m⁴ for exact, m³ for random, 3.5 determinants per class, 2,145 classes): exact **≈ 7
  core-hours** (more than four), random **≈ 0.7 core-hours**.
- **Proposal**: run random mode on everything; run exact mode on every class with b ≤ 450 (≈ 25 min) and on a
  declared random sample of 60 classes above 450 (≈ 1 h). Total error bound below 10⁻⁴⁰. If an exact proof of
  every class is required, the exact run of ≈ 7 h can run detached afterwards.

## 5. Rules

- Alone; wrote only in `W2/p6b-ref/ab/` and this file, and on the M4 in `~/claude/w2-p6bref/ab/`.
- `W2/p6b/` and `~/claude/w2-p6b/` were only read: two `cp` copies into my folder (snapshots).
- ivory: every Python run under the full wrapper, including the one-line edits; load read first (0.13–0.41).
- M4: busy count read in a separate call before every start (2 before the compile and the snapshot copies; then 2, 2, 2, 2, 3, 3, 2, 3, 2 before the nine Python starts); one process of mine at a
  time; `nice -n 19`, including the `cc` compile.
- No sleep, no waiting loop, no pkill. Final state (date -u 18:26 UTC): no process of mine runs on the M4 (PIDs 5322, 5707, 14473 finished) or on ivory. Rules not followed: none that I know of.

## Part A: verification (written 2026-12-23 after 21:50 UTC)

**Verdict.** Every root class of every admissible base 810 ≤ b ≤ 3,201 is certified, and P6(b, C) holds there:
- 1,435 bases and 9,452 classes, counted by my own enumeration;
- every class verified by my own program, 0 failures;
- for b ≥ 1,322 this combines a computation with Proposition 5(a′), refereed above and proved;
- for 810 ≤ b ≤ 1,321 it is a computation only.

My line for §7b (the author's file is not changed): *"§7b: verified by a second, independent program (referee,
`W2/REFEREE-P6B-AB.md`, Part A: verification); 9,452 of 9,452 classes, 0 failures."*

**Runs and logs** (M4, `nice -n 19`, PIDs 34034 and 34035, both started 21:05:54 UTC; logs copied to
`W2/p6b-ref/ab/verA_a.log` and `verA_b.log`). Each log is complete: self-test line, one range line, progress lines,
one SUMMARY line, and no FAIL, MISSING, EXTRA, Traceback or Error line.
- `verA_a.log` (810–1,321, file `cert_810_3201_a.txt`): bases 307; classes expected 1,863, present 1,863, checked
  1,863; τ rebuilt 1,863; verified 1,863; failures, missing, extra and duplicates 0; wall time 1,443 s.
- `verA_b.log` (1,322–3,201, file `cert_810_3201_b.txt`): bases 1,128; classes expected 7,589, present 7,589,
  checked 7,589; τ rebuilt 0 (every line is `tau=proved`, 7,589 by count); verified 7,589; failures, missing, extra
  and duplicates 0; wall time 2,289 s.

**Whose class list.** "Expected" is my own enumeration: the admissible b in the range, and for each the r ∈ [0, m)
with r²(r + 1) ≡ b(b − 1)/2 (mod m), found by brute force. A missing or extra class would be printed, and none was.
- The totals agree with my earlier independent count of the admissible bases (1,435 in 810–3,201).
- They agree with the class count 9,452 in `count_classes.txt`.
- The logs print totals only, not per-base lines. The per-base agreement is implied because the class sets are
  compared as sets of (b, r).

**Files.** I verified the M4 copies in `~/claude/w2-p6b/` (sizes at the start 1,179,376 and 6,285,512 bytes). The
copies on ivory, `W2/p6b/cert_810_3201_{a,b}.txt`, have the same sizes:
- sha256 `48bf805c…263d12` for `cert_810_3201_a.txt`;
- sha256 `50f4726b…ba4f20` for `cert_810_3201_b.txt`.

I did not hash the M4 copies: I was told to start nothing there.

**What is established, in the theorem's terms.**
- (a) For 1,322 ≤ b ≤ 3,201 (K ≥ 264):
  - T\* ⊆ Λ_C for every root class, by Proposition 5(a′) (proved, refereed in §1);
  - Φ(Λ_C) = M, verified by computation: the stored members lie in I_b and in C, and the Φ-images of their
    differences have Hermite index 3;
  - so Λ_C = Λ_triv by Implication\*, i.e. P6(b, C).
- (b) For 810 ≤ b ≤ 1,321, every root class:
  - every τ check was rebuilt and passed: for each t ∈ {4, 6, 7, 9, …, m}, two members in C, with the stored or
    default H, whose difference has Σ = 0, Σd·v = 0, ψ = 0, top label t and coefficient 1 (by the argument of §2
    this gives T\* ⊆ Λ_C);
  - Φ(Λ_C) = M by the same Φ check;
  - so P6(b, C), by computation alone, given §2's proof that the checks suffice.

**Independent and shared.**
- Mine, sharing no code with the author's:
  - the digit expansion, with a self-test against plain division;
  - I_b by bisection on the digit count, not the closed form;
  - membership and class checks;
  - histograms, the Φ map, and the Hermite index in Z⁵;
  - the τ rebuild and test;
  - the class enumeration.
- Shared by necessity:
  - the certificate format, and the member rule A·b^K + Y;
  - the τ-pair layout: the eight small pairs as data from `parta.py`, the families and the default H values, taken
    from §7b's text;
  - the alternative H values, read from the certificate lines;
  - the definitions of class, admissible and ψ/Φ from the record. No routine is shared.

**Not checked.**
- For b ≥ 1,322 the τ part is not recomputed per class; it rests on Proposition 5(a′). The direct check at 1,322,
  1,324, 1,325, 1,328 and 2,334 (§1) supports it.
- The author's run logs and seeds; the hash of the M4 copies.
- Whether H values tried by the author but not stored matter: they do not, since only stored or default ones are
  used.

**What remains of the congruence item P6 after Part A.**
- 101 ≤ b ≤ 809: Part B, still running; its files are not read here.
- Below 101: 12 ≤ b ≤ 100 verified (BX.6); P6 fails for every admissible b < 12 with A_b ≠ ∅ (classes too small).
- Above 3,201: 3,202 ≤ b ≤ 7,021 by the method-1 certificates, verified by my second program (BX.8); b ≥ 7,022 by
  Theorem P6\* (written proof, refereed once, not in Lean).

So once Part B is verified, P6 holds for every admissible b ≥ 12 and every root class.

**Rules.** Read-only on the M4 after the runs: only `scp` of my two logs. On ivory: `sha256sum`, `grep` and `ls`, no
computation. Nothing started on the M4.

## Part B: verification (written 2026-12-24 after 04:05 UTC)

**Verdict.** Every root class of every admissible base 101 ≤ b ≤ 809 is certified, and P6(b, C) holds there:
- 425 bases and 2,145 classes, counted by my own enumeration;
- every class verified by my own program in exact mode, 0 failures;
- completeness: 0 missing, 0 extra, 0 duplicates;
- the class (364, 264) is certified by the CERTP line of `nocert_fix_1.txt`: 8 exact determinants with gcd = m,
  c = 1, so BX.6 Lemma 3 alone suffices and no F_p-rank was needed.

This is a computation, sound by BX.6 Lemma 3 (and Lemma 7 of §7c′ for CERTP lines with primes, of which there are
none).

**Files verified** (sha256 equal on the M4, read 04:07 UTC, and in `W2/p6b/`):
- `cert_101_809_a.txt` `5088c8c8babb2a356cfcc26908b9b074e1f8595c604d6e956cec7dca21e76756`;
- `cert_101_809_b.txt` `ad3c85cad406cf996e2a339b497f2ba4dbbc10544a20abf8e97018731926d0c0`;
- `nocert_fix_1.txt` `048074c661684e6cc63a1b5a424ab19df3402cba6fa9c0443dc259e54b4d6ec0`.

The same call also confirmed that the M4 copies of Part A's files equal the hashes given in the Part A section. That
closes the "not hashed" point there.

**What the exact mode recomputes, per class.**
- The k members, regenerated by §7c's SHA-256 rule, with I_b found by bisection on the digit count.
- Each member is checked to lie in I_b (the digit counts of n² and n³ add up to b) and n ≡ r (mod b − 1); r is a
  root.
- Histograms and difference rows on labels 1..m.
- For every stored subset: the m × m determinant of the rows not excluded, in increasing order. It is computed exactly:
  residues modulo fixed primes in (2³⁰, 2³¹), whose product exceeds twice the Hadamard bound plus |D|, then Chinese
  remaindering to the symmetric range. It must equal the stored D_j and be nonzero.
- gcd |D_j| = b − 1, or for CERTP the Lemma 7 test.
- Totals: 2,145 classes and 7,526 exact determinants, counted from the `s=` field of the counted `ok` lines: 5,175 +
  584 in the first start, 689 + 506 + 314 + 258 = 1,767 in the second. No random primes were used.

**The two starts.**
- The first start (00:43 UTC, ranges 101–704 and 705–809) was cut by the power interruption that rebooted the M4 at
  02:15:32 UTC (logs last written 02:14:47/48 UTC). The logs are kept as `verB_101_704.log.cut1` and
  `verB_705_809.log.cut1`. Both are newline-terminated, so no truncated line was counted.
- The second start (02:42 UTC, four runs) checked exactly the 500 classes without a complete `ok` line, taken from my
  own enumeration (`split_b.py`, lists `rerun_1..4.spec`). The checking code is unchanged; the lists went through its
  `--sample` option.
- `tally_b.py` (output `W2/p6b-ref/ab/tally_b_out.txt`): every one of the 2,145 classes has **exactly one** complete
  `CLASS b r ok` line. None has zero lines or two, none is outside the enumeration, and there is no FAIL line.
  - Per log: `verB_101_704.log.cut1` 1,477; `verB_705_809.log.cut1` 168; `verB2_g1.log` 194; `verB2_g2.log` 144;
    `verB2_g3.log` 88; `verB2_g4.log` 74.
  - Each log's header shows completeness over its whole base range (missing 0, extra 0, duplicates 0).
  - Every second-start log ends `SUMMARY … verified N failures 0 missing 0 extra 0 duplicates 0`, with N = 194, 144,
    88, 74.
- The logs, the markers (`verB2_g1..4.done`, 03:56:36 to 03:57:54 UTC), the cut logs, the lists and `split_b.py` were
  collected to `W2/p6b-ref/ab/` with equal sha256 on both sides (`collect_sha_ivory.txt`, `collect_sha_m4.txt`).

**Shared and independent.**
- Mine: digits (self-tested), I_b by bisection (the author uses a closed form), membership, histograms, my own C
  routine `detp.c` for determinants mod p with my own CRT and Hadamard bound, the gcd and Lemma 7 checks, and the class
  enumeration.
- Shared with the author: the certificate format; the member rule of §7c (the SHA-256 strings, J, N, n_min, and k from
  the line), which a verifier must follow to regenerate the members; the record's definitions. No code is shared.

**Not checked.**
- The author's choice of subsets, seeds and the NOCERT search. None is needed, since a certificate is checked on its
  own content.
- The author's run logs.
- Whether the member rule's closed-form I_b agrees with my bisection outside the members used. Not needed: every
  member is checked directly.

**State of P6 after Parts A and B** (one sentence for the record): for every admissible base b ≥ 12 and every root
class, the digit histogram of n², n³ carries no congruence beyond the digit sum mod b − 1. This rests on:
- exact computation for 12 ≤ b ≤ 100 (BX.6, refereed);
- certificates verified by a second, independent program for 101 ≤ b ≤ 809 (Part B, this section), 810 ≤ b ≤ 3,201
  (Part A, which uses the proved Proposition 5(a′) for b ≥ 1,322) and 3,202 ≤ b ≤ 7,021 (BX.8);
- Theorem P6\* for b ≥ 7,022 (a written proof, refereed once, not in Lean).

Nothing is left open from base 12 on. P6 fails on root classes for every admissible b < 12 with A_b ≠ ∅ (b = 2, 4, 8,
9, 10: the classes have fewer than b members).

**§7c of `W2/P6-TEMPLATES.md` needs a change by its author.** Line 467 reads "**Full run** (computed by the author's
program; verification by the referee's own program pending)". "Pending" should become "verified by the referee's own
program (exact mode, 2,145 of 2,145 classes, 0 failures; `W2/REFEREE-P6B-AB.md`, Part B: verification)". The same
applies to the heading's "(unverified by a second program)", in §7c and §7c′. In §7b, line 433's "verification by the
referee pending" is likewise out of date (Part A verified).

**Rules.**
- M4: four runs, busy count read in its own call before each start (1, 2, 3, 4); one `shasum` after a count of 1.
- No polling or wait loop; nothing of mine runs on the M4 (checked 04:06:58 UTC).
- ivory: `split_b.py` and `tally_b.py` under the wrapper (under a second each), `sha256sum`, and `scp`.
