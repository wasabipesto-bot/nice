# Referee report on W3/C4-M6.md (e = 1: repairs of C4-M5, LB0, LB2, the order bound, RN, VS, KR, conditional C2, (RUN))

Brief: `W3/BRIEF-C4M6-REF.md`. Files: `W3/c4m6-ref/` (M4 folder `w3-c4m-ref/m6`). Started 2026-12-25 05:18 UTC (`date -u`).

## 0. What I read

`W3/C4-M6.md`: **read whole** (lines 1–160). `W3/BRIEF-C4M6-REF.md`: read whole. `W3/C4-M5.md`: the seven dated notes read
whole (extracted by a text filter), the rest **read whole** in my previous job and now checked only through the filtered
copy (§1). The author's files in `W3/c4m6/`: **not read**; none of the author's code used.

**Finding (reported first, as the brief asks): R(c) = 2 occurs at prime-power bases.** At e = 1, s = 1, b = 1024, 2048
and 8192, class shapes with α = β = 1 and odd h have a c with TWO maximal runs of small triples (`rcount.c`, `runR1.out`,
`runR3.out`; each case dumped point by point with `dumpz.c`, `dumpz.out`, `dumpz2048.out`, `dumpz8192.out`):
- b = 1024, h = 219, c = 511 (= g/2 − 1), g = 1024, V = 512: Z(c) = {0, 112, 113, 114, 226, 798, 910, 911, 912}; the small
  triples are (112, 113, 114) and (910, 911, 912) (S = 3hQ′ = 1314), all others big: **R(c) = 2**;
- b = 2048, h = 451, c = 1023: runs (248, 249, 250) and (1798, 1799, 1800);
- b = 8192, h = 1547, c = 4095 (3 such (shape, c) pairs): runs (480, 481, 482) and (7710, 7711, 7712).
The two runs are mirror images about g/2 (c = g/2 − 1): they lie on the two arms of the same parabola modulo g², which
is exactly the "far arm" case the report says it cannot exclude. So (RUN) is false with R₀ = 1 and the report's [C]
"R(c) ≤ 1 … the only run is the cluster" does not extend; an absolute R₀ is not refuted: the largest R(c) in all my
data is 2, and it occurs only at s = 1. At s ≥ 2 (the range of Theorem C2) and at every composite base I ran,
R(c) ≤ 1.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Seven dated notes in C4-M5 (the brief says six) | confirmed | they say what my defects asked; nothing else changed (reading check, §2) |
| Pinned b = 24, 736 × 2 | confirmed, with a correction of its reading | Y = {0, 384}; NO carry (a (C\*) rectangle); 4 classes mod 24 but 1 class mod 2 and mod 3 |
| LB0, LB2 | proved as stated | LB2 tested at its own c* |
| Order lower bound at b = p^a | proved as stated (a lower bound for max kub) | the "true order" b^((3−s)/4) is proved only from below |
| Proposition RN | proved as stated | one quadratic per run (two points fix a quadratic of given leading coefficient); Lemma Z applies at e = 1 |
| Lemma VS, Corollary KR | proved as stated | — |
| Theorem C2 (conditional on (RUN)) | proved as stated | uses C1 with the repaired constant; s ≥ 2 needed |
| [C] data | confirmed where rerun (§4), except (RUN) | — |
| (RUN) with R₀ = 1 / "R(c) ≤ 1" | **false at s = 1** | R(c) = 2 at b = 1024, 2048, 8192 (mirror runs, c = g/2 − 1); max R = 2 everywhere; R ≤ 1 at every s ≥ 2 set and every composite set (§5) |

## 2. The repairs in C4-M5 and the pinned b = 24 rectangle

- **The notes.** `W3/C4-M5.md` carries seven dated notes (05:03 UTC), not six as §1 of C4-M6 and the brief say: §0 item 1
  (≥ 4 classes, with the b = 24 rectangle), §0 item 4 (LTc and the 1/3), §3 (≥ 4 classes), the heading of LTc in §4 (the
  sharper statement with its proof, which is my argument, correctly reproduced), Theorem C1 (C′ = max(6, C)), the
  Corollary of KPc (2|Y| kept; (21.34b + 19.48)·b^s, ≤ (21.4b + 21.5)·b^s), §5 ("the 1/3 enters only through LTc" withdrawn).
  All are correct and say what my defects 1 and 2 asked. **How I checked "nothing else changed":** I stripped every
  bracket "[Note 2026-12-25 …]" from the file (a text filter, copy `W3/c4m6-ref/C4-M5.without-notes.txt`) and read the
  result against my reading of the original in my previous job: same 208 lines, same text; this is a reading check, not
  a diff against a saved copy.
- **The pinned b = 24 rectangle** (`b24.c`, `b24.out`, from the pinned definitions): X = 576 + 18·[0, 736) is valid
  (576 … 13806 in [576, 13824)); the suffixes with one window on X are exactly **Y = {0, 384}**, so it is a (W\*)
  rectangle of size 736 × 2 = 1472 = 0.886·24^(7/3); **each column has ONE cube class modulo b^(L+s): no carry**, so it is
  a translated-congruence (C\*) rectangle (covered by Theorem T\* of `W3/C4-QW.md`, ≤ 18.72·b^(s+e/3)); X meets **4 classes
  mod 24 (0, 6, 12, 18) but ONE class mod 2 and ONE class mod 3** (every x ≡ 0 mod 6); exactly 736 valid prefixes share
  its windows at Y, so it is maximal in X. Largest at b = 24 among |Y| = 2: yes. My own `wstar.c` run (`wstar24.out`, every 2-element Y, every (W*) group, 49,295,352 groups) gives a largest ratio of 0.8860 for (W*), (W) and (C*) alike, attained by this 736 × 2 rectangle at y₁ = 0; Theorem T* and Corollary D have 0 failures there, and both mutants fail. |Y| ≥ 3 at b = 24 was not run.

## 3. The proofs, step by step

- **Setting.** At e = 1 for class shapes, Lemma Kc of C4-M5 gives exactly the e = 0 formula with g = g_c; V = g²/(PB)
  ≤ g/P ≤ g/2 because g ≤ B. So Lemma Z of `W3/C4-M4.md` (which uses only the formula, V ≤ g/2 and P′ < g) applies
  verbatim ✓.
- **LB0.** For 0 ≤ z < √(V/(3h)): 0 ≤ 3hz² < V ≤ g/2 < g²/2, so the centred residue is 3hz² ✓; z < √(g/6) < g ✓;
  ⌈√(V/(3h))⌉ integers ✓. Any shape, any base, e = 0 or 1.
- **LB2.** z(z + c*g) = δ² − g²/4 + (δ + g/2)(g/G′)g ✓; times 3h the last two terms vanish mod g² (4 | 3h; G′ | 3h; g even)
  ✓; residue 3hδ² < V ✓; |δ| < √(g/6) ≤ g/2 keeps z ∈ [0, g) ✓; 2⌈r⌉ − 1 integers ✓. (Tested at its own c*, §5.)
- **The order lower bound** (b = p^a, α = β = 1, h = p^m): g = p^min(as, v_p(6) + a + 2m) ✓; LB0 gives max kub/D_t ≥
  g/(h^(3/2)√(6B)) ✓; with the largest m having v_p(6) + a + 2m ≤ as, g = 6_p·b·h² and h² > B/(6_p·b·p²) ✓, so max kub/D_t ≥
  (6_p·b)^(3/4)·B^(−1/4)/(√6·p^(1/2)) ✓. Range: such an m ≥ 0 exists iff v_p(6) + a ≤ as (every s ≥ 2; s = 1 needs
  v_p(6) = 0 or uses h = 1 separately), and h·2 < B holds. It is a LOWER bound for max_c kub (an upper bound for |Y|), so
  it shows what a count through kub cannot beat; the "true order" claim needs an upper bound of the same order, which
  is VS (a) for the run term only (§3 RN) — i.e. it is proved only up to (RUN) and the big-triple term b^(1/3).
- **Proposition RN.** S = Q′·ν[z₁, z₂, z₃] (the identity of C4-M §4), so "small" (S = 3hQ′) means the three points lie
  on a quadratic of leading coefficient 3h ✓; two overlapping small triples share two points and a quadratic with
  leading coefficient fixed is determined by two points ✓, so by induction ALL points of a run lie on ONE real quadratic q
  ✓, with |q| < V there. {|q| < V} is one interval of length ≤ 2√(2V/(3h)) (if min q ≥ −V) or two intervals each of
  length √(a + 2V) − √a ≤ √(2V) over √(3h) ✓; integer points: ≤ 2√(2V/(3h)) + 2 in both cases ✓. Isolated points other than
  z₁, z_k have a big centred triple, distinct for distinct points ✓. #big ≤ 3 + (12hg)^(1/3) by Z1's span argument
  (j ≥ 1 for a big triple by Lemma Z) ✓. Proved, any base, e = 0 or (class shapes) 1.
- **Lemma VS.** g ≤ B and g | 3bh²αβP, with p^(v_p) ≤ 3·b·h²·P at b = p^a (p^t ≤ 3 also for p = 3; p^q ≤ P since p divides
  at most one of α, β, P) ✓; min(B, X) ≤ B^(1/4)X^(3/4) ✓; P^(1/4)/M ≤ 2^(1/4) ✓. (b): g ≤ 6bh²M³ ✓. Proved.
- **Corollary KR.** 2√2·6^(1/4) = 4.427, 72^(1/3) = 4.160 ✓. Proved.
- **Theorem C2 (conditional).** s ≥ 2 gives b^((3−s)/4) ≤ b^(1/4) ≤ b^(1/3) ✓; KR and D_t ≥ 1 give kub ≤ C″·D_t on every
  class shape with g ≥ P ✓ (C″ ≥ 6); Theorem C1 with the repaired constant C′ = max(6, C) ✓ (the repair is used, and is
  correct). Hypotheses: b a prime power, e = 1, s ≥ 2, X in one class, (RUN). At s = 1 the same argument gives only the
  exponent s + 1/2 (the run term b^(1/2)), which the theorem rightly does not claim. **Proved as a conditional statement.**

## 4. My fit of the last report against b^((3 − s)/4)

**My fit of the last report was wrong; the author's order is right.** In `W3/C4-M5-REFEREE.md` §4 I fitted "exponent ≈ 0.33
along 2^k between b = 8 and 256", but b = 8 (and 16, 27) were at s = 3 and the larger bases at s = 2: the fit mixed two
values of s, and by the author's order these have different exponents (bounded at s = 3, b^(1/4) at s = 2). Recount at
FIXED s (`rcount.c`, `runR1.out`, every class shape with α + β ≤ Pmax and h up to B/P or 512–1024, exact max over c):

| s | bases | largest max_c kub/D_t | fitted exponent |
|---|---|---|---|
| 1 | 2^k: 64, 128, 256, 512, 1024; 3^k: 81, 243, 729; 5^k: 125, 625 | 5, 6, 8, 11, 15; 4, 7, 13; 6, 11 (all at h = 1) | 0.40 (64 → 1024), 0.45 (256 → 1024); 0.56 (243 → 729): about b^(1/2), and 15/32 = 0.47, 13/27 = 0.48 of b^(1/2) |
| 2 | 2^k: 4, 8, 16, 32, 64, 128 (and 256, 512, 1024 from my last runs); 3^k: 9, 27, 81 (243, 2187) | 1.5, 2, 2, 4, 3.5, 4.75 (4.75, 6.75, 6.75); 2, 3, 3.17 (4.11, 6.74) | odd k: 0.29 (8 → 512), even k: 0.27 (4 → 1024), 3^k: 0.22 (9 → 2187): about b^(1/4) with the parity oscillation |
| 3 | 4, 8, 16; 9, 27; 5, 25, 7 | 1.5, 1.5, 1.25; 1.67, 1.33; 1, 1, 1 | bounded |
| ≥ 4 | 4, 3, 9, 5 (s = 4); 2 (s = 8, 10, 12); 3 (s = 6, 8) | ≤ 1.67 | bounded |

So the data support b^((3−s)/4) (b^(1/2), b^(1/4), bounded for s = 1, 2, ≥ 3), with the parity factor visible as the
alternation along 2^k at s = 2; the exponent 0.33 of my last report is withdrawn. The lower half of the author's claim
is proved (§3); the upper half rests on (RUN) and on the big-triple term.

## 5. (RUN): exact data

`rcount.c` (my own; Z(c) built for EVERY c by the coset method, consecutive triples classified small/big by S = 3hQ′
exactly, runs counted; RN, LB0, LB2 at its own c*, VS checked on every (shape, c)): (b, s, Pmax, Hmax), e = 1:
- **prime powers, s = 1:** b = 4, 8, …, 1024 (all 2^k), 2048 (Pmax 6), 4096, 8192 (Pmax 2), 9, 27, 81, 243, 729, 2187
  (Pmax 4), 6561 (Pmax 2), 25, 125, 625, 3125, 49, 343, 2401 (Pmax 2); h up to b: up to 3.4·10⁷ (shape, c) pairs per set;
- **s = 2:** 4, 8, 16, 32, 64, 128, 9, 27, 81, 5, 25, 125, 7, 49, 11, 13 (h up to 512–3280); **s = 3:** 4, 8, 16, 9, 27, 5, 25, 7;
  **s = 4:** 4, 3, 9, 5, 8; and 2 (s = 8, 10, 12), 3 (s = 6, 8);
- **composite, e = 1:** 6 (s = 2, 3, 4), 10 (2, 3), 12 (2, 3), 15 (2), 30 (2, 3), 42 (2), 60 (2), 210 (2), 420 (2), 2310 (1);
  **e = 0:** 2 (s = 10), 6 (s = 4), 30 (s = 3), 3 (s = 8).
**Largest R(c): 2, only at (1024, 1), (2048, 1), (8192, 1) (five (shape, c) pairs in all); R(c) ≤ 1 in every other
set**, including every s ≥ 2 set and every composite set (no growth with the number of primes: R ≤ 1 at 6, 30, 210, 2310).
0 failures of RN (isolated ≤ #big + 2, run size ≤ 2√(2V/(3h)) + 2, #big ≤ 3 + (12hg)^(1/3), the total), of LB0 (at c = 0),
of LB2 at its own c* (up to 3,818 shapes per set), and of VS (a) at prime powers and VS (b) everywhere. Mutant (run size
≤ √(2V/(3h)) + 1) fails wherever runs are long (e.g. 40 at (8, 2)).

## 6. What the record may state

- LB0, LB2, the order lower bound, RN, VS and KR are proved. C2 is proved conditionally on (RUN) with some absolute R₀,
  and C2 holds at s ≥ 2 for every R₀; the record must not write R₀ = 1.
- (RUN) is open. The data allow "R(c) ≤ 2 in every set computed (§5); R(c) = 2 only at s = 1, at b = 1024, 2048, 8192".
- The pinned b = 24 rectangle is a no-carry (C*) rectangle with Y = {0, 384}. It has 4 classes mod 24 but 1 mod 2 and 1 mod 3. Its ratio is 0.886, and it is the largest |Y| = 2 rectangle at b = 24.
- The "true order" b^((3−s)/4) for max kub is a proved lower bound plus data. My earlier 0.33 fit is withdrawn.

## 7. Not covered; slips; what runs

- Not covered: proofs of (RUN) or (CL) (not my task); |Y| ≥ 3 at b = 24; the author's `W3/c4m6/` files (not read).
- Slips: one trivial arithmetic `python3 -I -B -c` ran on ivory (24^(7/3)); the quick foreground `rcount` runs at
  b = 8, 9 and the `b24` run had no recorded PIDs; `b24.c` prints 0.8873 from a hard-coded divisor 1658.94, but the true
  value 24^(7/3) = 1661.47 gives 0.886.
- Brief discrepancy: C4-M5 carries seven dated notes, not six.
- What runs: nothing. Drivers 43814, 43815 and 44101, the wstar child 43971, and dumpz 44044 and 44190 have all ended.
  The `ps -p` check found none of them. All children are listed in `runR*.pids`, and the done markers are all present.
