# C4QW: conjecture 4, rectangles on which the window is a function of the suffix alone, without the congruence

Brief: `W3/BRIEF-C4QW.md`. Files: `W3/c4qw/`. Cited, frozen: `W3/C4-QT.md` = [QT] (with the referee, not changed),
`W3/C4-QT-REFEREE.md` = [QTR], `W3/C4-Q.md` = [Q1], `W3/C4-QE.md` = [QE]. Labels [P], [C], [J], [L]. **Nothing here is a
proof or a refutation of conjecture 4.**

## State and next step

- **[Director's note, 2026-12-24 21:32 UTC, from the referee's report `W3/C4-QW-REFEREE.md`; the text below is otherwise
  the author's and unchanged.]** Every [P] statement of this report is proved as stated; no defect of truth. One
  defect of wording: "Theorem T* contains Theorem T′" is true only for rectangles with both sides at least 2
  (Theorem T′ also covers |X| = 1, and |Y| ≥ 2 cannot be dropped from T*: X × {0} at b = 13824 has ratio 24 >
  18.72). The equivalence of (T′_W*) with (T′_carry) holds with the constant max(C, 18.72).
- (2026-12-24 21:05 UTC) Started; read the brief and [QTR].
- (21:15 UTC) Exhaustive search `c4qw/rectw.c` written and checked against a subset brute force (14 parameter sets,
  all three conditions agree). Data runs A (pinned b ≤ 26), C (virtual s = 2) running; B (virtual s = 1) stopped by me
  at b = 104 for e = 1 to free a slot (its PIDs 25394, 25398, 26545). Theory written: Corollary P\*, Theorem T\* (the
  bound for translated-congruence rectangles), Lemmas A, B. Next: run D (non-(C\*) rectangles), tests, data section.

- (21:21 UTC) Runs C, D, E and the tests finished and are recorded (§2, §6); the report is complete except the pinned
  rows b = 25, 26 of run A, still running. **Handed back.** Next for the director: a referee for Theorem T\*,
  Corollaries P\*, D and Lemmas A, B; the open statement is (T′_carry) of §5.

## Running processes

On the M4, folder `w3-c4qw/`: run A, pinned b = 25, 26 in mode (W\*) then (W) (wrapper PID 25392, inner `sh runA.sh`
25397 and its current `rectw`; marker `runA.done`; output `runA.out`, not yet copied in full). Nothing else; nothing on
ivory.

## 0. Result in short

1. **[C] Data first.** Exhaustive largest rectangles (both sides ≥ 2) for (W), (W\*), (C\*) at every pinned base
   7 ≤ b ≤ 24 (25, 26 see §2) and at virtual parameters (s, e) = (1, 0) b ≤ 300, (1, 1) b ≤ 103, (2, 0) b ≤ 40,
   (2, 1) b ≤ 22. Largest |X||Y|/b^(s+e/3): 1.80 (virtual b = 5), 1.14 (pinned b = 7), otherwise ≤ 1.00; **no growth
   in b or s; no family beating b^(s+e/3) exists in these ranges.** The maxima are translated separated families.
2. **[P] Corollary P\*.** Theorem P's reduction holds on every (W\*) rectangle with window(y) := the common value.
3. **[P] Theorem T\*.** Every rectangle with the TRANSLATED congruence (C\*) — (xB + y)³ mod b^(L+s) independent of
   x ∈ X for each y — and both sides ≥ 2 has |X||Y| < 18.72·b^(s+e/3) (4·3^(2/3) if e = 0), at every b ≥ 7 and every
   virtual (b, s, e). It contains Theorem T′ of [QT]; (C\*) ⇒ (W\*).
4. **[P] Lemmas A, B, Corollary D.** A (W\*) pair without (C\*) has a nonzero difference |δ| < U mod N (gcd < U);
   for gcd(3y, b) = 1 the map x ↦ T(x, y) is a permutation mod N and a p-adic isometry (the director's lead: it bounds
   nothing alone, and it shows such a y forces carries for every pair); |X||Y| ≤ 18.72·m·b^(s+e/3) with m the number
   of (C\*)-classes (unbounded in the data).
5. **Stop.** (T′_W\*) is reduced to (T′_carry): rectangles containing a carry triple. Data: those have
   |X||Y| ≤ 4.1·b^((s+e)/2) at every base run (J2). The missing step is a uniform count of y for a quadratic
   short-interval congruence (§5).

## 1. Definitions

As in [QT] §1: b, L = 2s + e, U = b^(s+e), B = b^s, N = b^(2s+e) = U·B; valid prefixes U/b ≤ x < U, suffixes 0 ≤ y < B;
n = xB + y; window w(x, y) = ⌊n³/b^L⌋ mod B; T(x, y) = (n³ − y³)/B = b^(2s)x³ + 3b^s x²y + 3xy². "Virtual parameters"
means the same definitions with (b, s, e) chosen freely instead of s = ⌊L/2⌋, L = ⌊(b+3)/5⌋. For a rectangle X × Y
(sets, |X|, |Y| ≥ 2 unless said otherwise):
- **(W)**: w(x, y) = w(0, y) for all pairs; **(W\*)**: for each y ∈ Y, w(·, y) is constant on X (so (W) ⇒ (W\*));
- **(C)**: n³ ≡ y³ (mod b^(L+s)) for all pairs; **(C\*)** ("translated congruence"): for each y ∈ Y,
  (xB + y)³ mod b^(L+s) is the same for all x ∈ X, i.e. T(x, y) ≡ T(x′, y) (mod N) for x, x′ ∈ X.
  (C) ⇒ (C\*) ⇒ (W\*) and (C) ⇒ (W) ⇒ (W\*) [P: n³ ≡ n′³ (mod b^(L+s)) gives equal ⌊·/b^L⌋ mod B, as in Lemma S].
- A useful exact form [P]: since n³ = y³ + B·T, w(x, y) = ⌊(T(x, y) + y³/B)/U⌋ mod B. So (W\*) at y says that the
  numbers T(x, y) + y³/B, x ∈ X, lie in one block [kU, (k+1)U) modulo N.

## 2. Data [C]

**Program.** `c4qw/rectw.c` (C, exact 128-bit arithmetic; the M4). Exhaustive in this sense: every valid x and every
y < B are tabulated; a depth-first search over Y = {y₁ < y₂ < …} keeps the agreement class C of x's (equal windows,
or equal to w(0, ·) for (W), or equal cubes mod b^(L+s) for (C\*)); at every node the closure (every y on which C
agrees) is taken; every rectangle with |X| ≥ 2 lies in a node's class with its closure, so the largest |X|·|Y| with
both sides ≥ 2 is exact. A node is skipped only when |C|·B cannot beat the best value of the tracked category (exact
pruning). Checked against `c4qw/brutews.py` (every subset Y of [0, B), so tiny parameters only) at 14 parameter sets
for (W\*), (W), (C\*) and the pure-carry count: all equal; (W) agrees with [QT]'s `bruteW.out` at every pinned b
tested (7, 10, 12, 14, 16, 18, 21, 24). Outputs `c4qw/runA.out` (pinned), `runB.out`, `runC.out` (virtual, s = 1, 2),
`runD.out` (rectangles with a non-(C\*) pair; (C\*) rectangles), `runE.out` ((C\*)-classes, pure carry);
summaries by `c4qw/summ.py`. Ratio r = |X||Y|/b^(s+e/3), both sides ≥ 2 throughout.

**Pinned bases b = 7 … 24 (exhaustive; b = 25, 26 below if finished).** Largest (W\*): r = 1.14 (b = 7, 4 × 2), 1.11
(b = 9, 2 × 5), then ≤ 0.96 (b = 18: 102 × 3, 0.944; b = 21: 140 × 3, 0.952; b = 24: 736 × 2, 0.886; b = 22: 116 × 2;
b = 23: 33 × 2, 0.044). Largest (W): the same or smaller, ≤ 0.952 for b ≥ 12. At every pinned b ≥ 18 the (W\*)
maximum is a (C\*)-rectangle of the separated or translated kind (e.g. b = 22: 116 × 2 against (W)'s 115 × 2: one
more prefix by translation).

**Virtual parameters (scaling in b at fixed s, e; exhaustive per base).**
| (s, e) | bases | max r, (W\*) | max r, (W\*), b ≥ 37 | max r, (C\*) | largest product with a pair NOT (C\*) |
|---|---|---|---|---|---|
| (1, 0) | 5 … 300 | 1.80 (b = 5) | 1.000 exactly (translated families) | 1.000 | 32 (b = 162); r falls to 0.12 at b = 200 |
| (1, 1) | 5 … 103 | 0.94 (b = 5) | 0.72 | 0.90 | 100 (b = 49), r ≤ 0.56 for b ≥ 40 |
| (2, 0) | 5 … 40 | 0.974 (b = 39) | — | 0.967 | 90 (b = 27), r 0.06 at b = 30 |
| (2, 1) | 5 … 22 | 0.54 (b = 12, 18) | — | 0.53 | 54 (b = 13) |
**The ratio does not grow in b at any fixed (s, e)**, and does not grow from s = 1 to s = 2. The largest ratios come
from (C\*)-rectangles (translated separated families: X = x₀ + M·[0, K), Y ⊆ G·Z; e.g. b = 300, s = 1: X ≡ 1 (mod 3),
Y = {0, 100, 200}, 100 × 3, r = 1 exactly; for (W) the same with x₀ ≡ 0, 99 × 3). At bases with few small prime
factors (primes, 5·7, …) the maximum is instead a rectangle containing a carry pair, but then it is small: r ≤ 0.48
at (1, 0) for b ≥ 29, ≤ 0.56 at (1, 1) for b ≥ 40, ≤ 0.15 at (2, 0) for b ≥ 17, decreasing in b (`runD.out`).

**Carries (pairs with (W\*) but not (C\*)), `runD.out`, `runE.out`.** Rectangles containing such a pair are small:
the largest products grow like b^((s+e)/2): 32 at (1, 0), b = 162; 100 at (1, 1), b = 49; 90 at (2, 0), b = 27; 54
at (2, 1), b = 13. The (C\*)-classes of a (W\*) rectangle: the number m of classes is NOT bounded (up to 50 at (1, 1),
b = 50; 26 at (2, 0), b = 26), but large m occurs only with |Y| = 2 and classes of one prefix: the largest
"pure-carry" rectangle (one prefix per class) has m·|Y| ≤ 4.02·b^((s+e)/2) at every base run (typically 1–3·b^((s+e)/2)):
(1, 0) b ≤ 160, (1, 1) b ≤ 50, (2, 0) b ≤ 26, (2, 1) b ≤ 13, pinned b ≤ 16. Witnesses: X a progression with step a
divisor-power of b, Y = {0, 1} or {0, small} (family W2 of [QT]), or Y = {0, y} with y a large multiple.

**The director's lead (Lemma B below).** Checked: for every suffix prime to 3b, x ↦ T(x, y) is a permutation mod N
and preserves v_p(x − x′) (1,554 suffixes at 99 parameter sets, 0 failures); for the other 1,765 suffixes it is never
a permutation (the mutant "every y" fails on all of them). It gives no bound by itself (below).

## 3. The reduction on (W\*) rectangles [P]

**Corollary P\*.** Let X × Y be a rectangle of valid prefixes and suffixes with (W\*), and for y ∈ Y let v(y) be the
common window of the pairs (x, y), x ∈ X, and S(y) = set(E(y)) ∪ set(digits of v(y)). Then every pair of X × Y passes
`JoinPasses` iff (a) every D(x) has no repeat; every E(y) has no repeat and no digit of v(y) lies in E(y); (b)
set(D(x)) ∩ S(y) = ∅ for all pairs; (c) n_lo ≤ xB + y < n_hi and (x + y) mod (b − 1) ∈ R_b for all pairs.
*Proof.* By Lemma 1.1 of `W3/C4-PROVE.md` [L] a pair passes iff (i)–(iv). By (W\*) the window of (x, y) is v(y), so
(iii) ∧ (iv) is: D(x), E(y) without repeat, disjoint, and v(y)'s digits outside both; that is (a) for x and y together
with (b). (i), (ii) are (c). ∎ [Nothing fails; the only change from Theorem P is that v(y) is defined through X: the
condition on y is single-entry once X is fixed, which is what Theorem I's encoding uses.]

## 4. Translated congruence rectangles: Theorem T\* [P]

**Theorem T\*.** Let b ≥ 7 (or any virtual (b, s, e) with s ≥ 1), X a set of valid prefixes and Y a set of suffixes,
|X| ≥ 2, |Y| ≥ 2, with (C\*) on X × Y. Then |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s+e/3) < 18.72·b^(s+e/3) (κ = 27/(7·13·19)^(1/3)),
and ≤ 4·3^(2/3)·b^(s+e/3) if e = 0. In particular every (C)-rectangle with both sides ≥ 2 (Theorem T′) and every
(C\*)-rectangle obeys the trade-off of Proposition T.

*Proof.* Let x₀ = min X, D = {x − x₀ : x ∈ X, x ≠ x₀} (positive integers) and Ỹ = {x₀B + y : y ∈ Y} (positive
integers, as x₀ ≥ 1). For d = x − x₀ ∈ D and ỹ = x₀B + y: dB + ỹ = xB + y, so (dB + ỹ)³ ≡ ỹ³ (mod b^(L+s)) by (C\*):
D × Ỹ satisfies the congruence of Theorem C of [QT], whose statement and proof use only d ≥ 1, ỹ ≥ 0 integers (no
range). So Theorem R of [QT] applies to D × Ỹ at every p | b. Now repeat the proof of Theorem T′ of [QT] with these
changes: α_p = min_D v_p(d), γ_p = min_Ỹ v_p(ỹ) (Ỹ has no zero), M, G, Q, Λ, Σ as there.
- Step 1: M | d for d ∈ D, G | ỹ for ỹ ∈ Ỹ. Hence X ⊆ x₀ + M·{w : 0 ≤ w < R_x}, R_x = U/M (as 0 ≤ x − x₀ < U), and
  Ỹ ⊆ G·{u : u ∈ [x₀B/G, x₀B/G + R_y)}, R_y = B/G, an interval of length R_y.
- Step 2 and (★) unchanged: R_x·R_y = b^(2s+e)/(MG) ≤ 3^(2/3)·b^(s+e/3)·Q^(2/3) (Theorem R's two kinds only).
- Step 4: for p ∈ Λ the residues of w = (x − x₀)/M mod q_p lie in A_p = {0} ∪ (unit)·W (w = 0 for x = x₀ is the
  class 0, already in A_p), |A_p| ≤ 3; those of u = ỹ/G in V_p, |V_p| ≤ 2, |A_p||V_p| ≤ 4.
- Step 5 unchanged: |X| ≤ |A|·max(1, 2R_x/Q), |X| ≤ max(1, 2R_x), and the same for Y with R_y, V. As |X|, |Y| ≥ 2,
  the second forms give 2R_x ≥ 2 and 2R_y ≥ 2.
- Step 6, cases (i)–(iv) word for word (each uses only Step 5, (★) and |A_p||V_p| ≤ 4, |A_p| ≤ 3, |V_p| ≤ 2,
  p ≥ 7 on Λ). If e = 0, Λ = ∅ (Theorem C) and case (i) gives 4·3^(2/3). ∎
Remark: (C\*) is a condition on DIFFERENCES x − x₀ and on the translated suffixes x₀B + y; a separated family is the
case x₀ ≡ 0. The translates explain the data's (W\*) maxima (e.g. b = 300 virtual s = 1: X = {1, 4, 7, …} ≡ 1 (mod 3),
Y = {0, 100, 200}, 100 × 3, ratio exactly 1, while (W) has 99 × 3).

**Lemma A (what is left: the carries) [P].** If (W\*) holds on X × Y, x, x′ ∈ X, y ∈ Y and T(x, y) ≢ T(x′, y)
(mod N), then the representative δ of T(x, y) − T(x′, y) mod N in (−N/2, N/2] satisfies 0 < |δ| < U, hence
gcd(T(x, y) − T(x′, y), N) < U. If moreover gcd(3y, b) = 1, then gcd(T(x, y) − T(x′, y), N) = gcd(x − x′, N), so
gcd(x − x′, N) < U.
*Proof.* By §1, w(x, y) = w(x′, y) means T(x, y) + c and T(x′, y) + c (c = y³/B) lie in one block [kU, (k+1)U) mod N,
so their difference is ≡ δ with |δ| < U; δ ≠ 0 by hypothesis, and gcd(·, N) divides δ. For the last sentence:
T(x, y) − T(x′, y) = (x − x′)·g with g = 3y² + 3b^s y(x + x′) + b^(2s)(x² + xx′ + x′²) ≡ 3y² (mod p) for every p | b
(s ≥ 1), a unit when p ∤ 3y. ∎

**Lemma B (the director's lead) [P].** If gcd(3y, b) = 1, then x ↦ T(x, y) mod N is a permutation of Z/N, and
v_p(T(x, y) − T(x′, y)) = v_p(x − x′) for every p | b and all integers x ≠ x′.
*Proof.* T(x, y) − T(x′, y) = (x − x′)·g with g ≡ 3y² (mod p) (Lemma A's proof), a unit at every p | b: this gives the
valuations, hence injectivity mod p^k for every k, hence bijectivity mod every p^k and, by CRT, mod N. ∎
**What it gives.** (1) For each window value exactly U residues x mod N have it (one block of U consecutive values of
T + y³/B); the valid x are U − U/b of the N = U·B residues, so the AVERAGE class size is (1 − 1/b)U/B, but nothing
bounds the largest class: the lead alone does not bound |X|. (2) If such a y lies in Y and |X| ≥ 2, no two x ∈ X have
T(x, y) ≡ T(x′, y) (mod N) (|x − x′| < U < N), so at that y every pair is a carry pair in the sense of Lemma A, with
gcd(x − x′, N) < U. So a (W\*) rectangle containing a suffix prime to 3b is never (C\*), and conversely every (C\*)
rectangle with |X| ≥ 2 has gcd(3y, b) > 1 for all its suffixes.

**Corollary D (decomposition) [P].** Let X × Y have (W\*), |Y| ≥ 2, and let X₁, …, X_m be the classes of X under
x ~ x′ ⟺ T(x, y) ≡ T(x′, y) (mod N) for every y ∈ Y. Then |X|·|Y| ≤ 18.72·m·b^(s+e/3).
*Proof.* Each X_i × Y has (C\*); if |X_i| ≥ 2, Theorem T\* gives |X_i||Y| ≤ 18.72·b^(s+e/3); if |X_i| = 1,
|X_i||Y| ≤ B ≤ b^(s+e/3). Sum over i. ∎ The data show that m is not bounded (§2), so this does not give (T′_W\*).

## 5. Where I stop

(T′_W\*) is equivalent, by Theorem T\*, to the same bound for the (W\*) rectangles that contain a CARRY triple
(x, x′; y): w(x, y) = w(x′, y) but T(x, y) ≢ T(x′, y) (mod N). The statement missing is
> **(T′_carry)** there is an absolute C with |X|·|Y| ≤ C·b^(s+e/3) for every rectangle of valid prefixes and suffixes,
> |X|, |Y| ≥ 2, with (W\*) on X × Y and at least one carry triple.

The data support a much stronger form, **(J2) [C at the ranges of §2, J beyond]: |X|·|Y| ≤ 4.1·b^((s+e)/2)** for such
rectangles (`runD.out`, `runE.out`: (1, 0) b ≤ 200, (1, 1) b ≤ 60, (2, 0) b ≤ 30, (2, 1) b ≤ 14; largest seen 4.0·b^((s+e)/2)
at the virtual b = 5, at most 3.4·b^((s+e)/2) for b ≥ 9), and b^((s+e)/2) ≤
b^(s+e/3) always, so (J2) implies (T′_carry) with room. Where the proof fails: by Lemma A a carry triple only says that
(x − x′)·g(x, x′, y) is, mod N, a NONZERO residue of absolute value < U; for a fixed pair x ≠ x′ the condition on y is
a quadratic congruence "3d·y² + 3dσB·y + const lies in an interval of length about U·(something) mod N" (d = x − x′,
σ = x + x′; for e = 0 exactly ⌊3dy²/B⌋ + 3dσy ≡ c (mod B), c ∈ {−2, …, 1}), and I have no bound for the number of
y < B satisfying it that is uniform in (d, σ): its solutions cluster around the stationary points of the quadratic,
and the cluster sizes depend on how well 3dσ/B and 3d/B² are approximated by rationals of small height. A bound of
the form #{y} ≤ C·(1 + B/(d·|X|)) for the pair of closest prefixes would give (T′_carry) for e = 0 (with U = B); I
could not prove it. Nothing here gives an explicit family beating b^(s+e/3): none was found in any run.

**What this does to the record's verdict [J].** Every (W\*) rectangle without carries obeys Proposition T's trade-off
(Theorem T\*, proved); rectangles with carries were, in every exhaustive run, of size O(b^((s+e)/2)), far below it. So
the hole in "Proposition E fails on separated families" is closed for every rectangle on which the window is a function
of the suffix through the cubes (translated congruence), and open only for carry rectangles, which the data put two
orders of b below the trade-off. Not a proof; nothing here bears on conjecture 4 directly.

## 6. Tests, not covered, slips

- **Tests** (`c4qw/tests.py` → `tests.out`): Lemma A on 135,757 carry pairs (every class at 65 small parameter sets),
  0 failures, mutant |δ| < U/b fails 118,924 times; Lemma B: 1,554 suffixes prime to 3b, 0 failures, mutant (every y)
  fails on all 1,765 others; Corollary P\*: 32,534 triples with equal windows, digit part of `JoinPasses` (pinned
  forced digits and window, my transcription) with the own window and with the common one: 0 mismatches; mutant
  (unequal windows): 19,392 mismatches. Theorem T\*: the (C\*) maxima of `runD.out` are ≤ 1.000·b^(s+e/3) (bound
  18.72); mutants: constant 1/2 fails ((1, 0): r = 1 at many bases), and "every (C\*) rectangle is a (C)
  rectangle" fails (b = 300: 100 × 3 translated against 99 × 3). Corollary D is an addition of Theorem T\*.
- **Not covered.** Pinned bases with s ≥ 3 (b ≥ 27): the window table has U·B ≥ 4·10⁸ entries and the search did not
  scale; virtual (1, 1) stopped at b = 103 (I stopped it); no proof of (T′_carry) or (J2); no Lean.
- **Slips.** (1) The first summary sentence of §2 said every (W\*) maximum above b ≈ 30 is a (C\*) rectangle; false at
  bases with few small prime factors (`runD.out`); corrected before hand-back. (2) A first build of the class counter
  did not compile (declaration order); fixed, and the counter was checked against the brute force. (3) Run B stopped by
  me (PIDs 25394, 25398, 26545) to free a slot; its inner PIDs were not recorded at start but read with `ps` by parent.
