# PR 158 (`tail-tree`, issue 156, problem P1): referee A

*Working copy `~/projects/niceness-conjectures` at `40490d0`, directory `contrib/lumen/tail-tree/` (read only: `NOTES.md`,
`Tree.lean` in full; `check.py`, `count.cpp`, `reproduce.sh` read, not run). Compared with `PUBLIC/OPEN.md` (P1),
`AGENDA/CHECK-B.md` (our referee's TB.1), `EXPERIMENTS.md` TB.1, and Stoyell's `Basic.lean` (copy
`../2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Basic.lean`, rev 2c578d2, whose definitions
`dig`, `lowDigits`, `word`, `Nice`, `rootLen`, `rootBound`, `lengthRoots`, `I` I read). Own code in `pr158/A/`
(`tree.c`, `analyze.py`, `follow.py`, `special.py`, `constants.py`), run on the M4 in
`~/claude/contrib-check-pr158-a/`, one process at a time at `nice -n 19`; outputs copied to `pr158/A/out/`. Started
2026-12-21 17:54 UTC (`date -u`).*

## Verdict

| claim | verdict |
|---|---|
| (1) prime b, in Lean | Statements READ and set beside P1: **they are P1 as posed** (and slightly more: b = 3, every k ≥ 1). Scan clean. **Lean not compiled** (eventeo down; batch rule). |
| (2) every prime power, in writing | **PROVED AS STATED** (two wording slips, no gap). |
| (3) every base, in writing | **PROVED AS STATED** as an asymptotic statement; the O-constants are absolute but large along the notes' route (made explicit below). |

**Recordable statement.** Let T_k(b) = #{r < b^k : the k low digits of r² and of r³ are 2k distinct values}, L = ⌊(b + 3)/5⌋,
F_j(u) = ∏_{1≤i<j}(1 − (2i − u)/b), c = ½(0.4 + 0.6 ln 0.6) = 0.0467523128702…
(a) *Lean (not compiled here):* for every prime b ≥ 3 and every k ≥ 1, T_1 = b − 2 and T_k ≤ (b − 2)·∏_{i=1}^{k−1}(b ∸ 2i)
(truncated subtraction; identical to the integer product for k ≤ (b + 1)/2, and 0 = T_k beyond); the number of nice
numbers in base b (pinned `I`, `Nice`) is at most (b − 2)·∏_{i=1}^{L−1}(b − 2i); for every b ≥ 2 a nice n ∈ I_b lies
below b^L and is counted by T_L.
(b) *Writing:* for every prime power b = p^a and 1 ≤ k ≤ b/2, T_1 = b − p^⌊a/2⌋ − 1 and
T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{i=1}^{k−1}(b − 2i); more precisely, for each valuation v = ord_p(r) of the root (fixed from
depth 1), T_{i+1}^{(v)} ≤ (b − 2i)·T_i^{(v)} at every i ≥ 1. In particular TB.1's product bound (b − 2)·∏(b − 2i) holds
for every prime power, b = 2^m included.
(c) *Writing:* for every b ≥ 2 and 1 ≤ k ≤ b/2, T_k/b^k ≤ E[F_k(σ)/F_t(σ)] (the finite valuation sum (3)); for
1 ≤ k ≤ L, T_k ≤ b^k((1 − π)F_k(0) + πF_k(1) + O(F_k(0)/b)) with an absolute O (π = 0 for odd b, ½ for even b); hence
the number of nice numbers in ANY base b is at most T_L ≤ b^L·e^(−c·b + O(1)), and the low-digit tree lists them in
worst-case time b^L·e^(−c·b + O(log b)).

## 1. The Lean file (`Tree.lean`, 257 lines, read in full)

**Scan.** No `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`. Hits for related words: `decide` (kernel `decide`
on closed small facts such as `2 ≠ 0`, `0 < 1`, `n ∈ {0,1} → n² = n³`; lines 53, 69, 111, 113–114, 175–176, 180) and
four `#print axioms` lines (196, 197, 243, 244). Tactics used: `simp`, `simpa`, `omega`, `grind` (in `extend`),
`ring`, `positivity`, `linarith`-family. **Lean not compiled** (eventeo is down; no Lean in this batch); the author's
claim that the printed axioms are `propext`, `Classical.choice`, `Quot.sound` only is unverified here.

**Definitions used.** `letters b n k = lowDigits b (n^2) k ++ lowDigits b (n^3) k` and
`tree b k = (range (b^k)).filter (letters … ).Nodup`, with Stoyell's `lowDigits b x k = (range k).map (dig b x)`,
`dig b x i = x / b^i % b`. So `#(tree b k)` is exactly T_k(b) of P1/TB.1 (zero-padded low digits of n² and n³, n < b^k).

**The statements, beside P1 (`PUBLIC/OPEN.md`) and TB.1 (`AGENDA/CHECK-B.md` §1.1).**

| Lean | reads | P1 / TB.1 |
|---|---|---|
| `prime_tree (hb : b.Prime) (h3 : 3 ≤ b) (k) (hk : 1 ≤ k) : #(tree b k) ≤ (b-2)*∏ j ∈ range (k-1), (b-2*(j+1))` | T_k ≤ (b − 2)∏_{i=1}^{k−1}(b ∸ 2i), every k ≥ 1 | P1: prime b ≥ 5, 1 ≤ k ≤ (b − 1)/2; TB.1: b ≥ 3, k ≤ (b + 1)/2 |
| `level_one … : #(tree b 1) = b-2` | T_1 = b − 2 | TB.1's first clause |
| `prime_nice … : #((I b).filter (Nice b)) ≤ (b-2)*∏ j ∈ range (rootLen b - 1), (b-2*(j+1))` | #nice ≤ (b − 2)∏_{i=1}^{L−1}(b − 2i) | P1's second sentence, verbatim on the pinned definitions |
| `inside (hb : 2 ≤ b) (hn : n ∈ I b) (nice : Nice b n) : n ∈ tree b (rootLen b)` | nice roots are depth-L tree nodes, every b ≥ 2 | CHECK-B §1.3 |
| `square_digit`, `grouped` | the coset identity (r + Ju)² = r² + b^i(cu + Hu²) and injectivity of the new digit under `∀ z, Coprime b (c + H z)` | auxiliary to claim (2)/(3); used by no theorem in the file |
| two final `example`s | P1's two statements with P1's exact hypotheses (prime, `5 ≤ b`, `1 ≤ k`, `k ≤ (b-1)/2`) on the unrepackaged `lowDigits`, `I`, `Nice`, `rootLen`; closed by `prime_tree`, `prime_nice` | P1 as posed |

- *Index:* `range (k-1)` with factor `b-2*(j+1)` is i = j + 1 from 1 to k − 1: the right product (not the "∏_{i<L}"
  misreading TB.1 warns about).
- *Natural subtraction:* inside P1's range (k ≤ (b − 1)/2) every factor is b − 2i ≥ 3, so the ℕ statement is the
  integer statement. Beyond (b + 1)/2 a factor b ∸ 2i is 0 for 2i ≥ b, the bound is 0, and T_k = 0 (2k > b letters cannot
  be distinct), so the Lean statement stays true and does not overreach; it avoids TB.1's "literal product negative" trap
  rather than asserting it. `fork` bounds a node's children by `#(range b \ used) = b - 2*i`, exact because the 2i
  used letters are distinct and `< b`.
- *Range of b:* b = 3 is allowed (trivially true, as TB.1 notes); P1's examples instantiate with `5 ≤ b`.
- *The `inside` step:* if len(n²) = j < L then n³ < b^(2j), total length ≤ 3j ≤ 3(L − 1) < b, contradicting
  `len b (n^2) + len b (n^3) = b`; so the zero-padded low L digits are true prefixes of `Nat.digits` (proved in
  `headDigits` via `Nat.getD_digits`), and the permutation in `Nice` gives `Nodup`. `rootBound b 2 3 = (b−2)/5 + 1 = L`
  for b ≥ 2 (integer division: (b − 2) + 5 = b + 3). Correct.
- *Proof shape:* `fork` = injection t ↦ new square digit (p² / b^i + 2pt) mod b (`next`), cancellable because
  gcd(b, 2p) = 1 (b odd prime, p a unit by `unit`, which uses that 0 would be a common letter of n² and n³); `total`
  sums over fibres; `prime_tree` inducts. This is TB.1's proof exactly.
- *Build caveat for the later compiler:* `reproduce.sh` does NOT compile against the pinned `Basic.lean` as is: it
  edits one doc line, checks a hash, and replaces `import Mathlib` by three Mathlib modules. The theorem statements are
  unaffected, but `Tree.lean` uses non-`only` `simp`/`simpa` and `grind`, whose behaviour can change with the full
  `import Mathlib` environment. The compile should be done on the unmodified pinned file (`import Mathlib`), as the
  notes say is possible, and only then may the record say "Lean, against the pinned definitions".

**What the Lean proves and does not.** It proves (if it compiles) the prime case of P1 in full, plus the inclusion
of nice roots in the tree for every b ≥ 2. It does not prove claims (2) or (3): of those only two algebraic lemmas
(`square_digit`, `grouped`) are formalised, and nothing uses them.

## 2. Claim (2): prime powers (NOTES §2–§3), line by line

General setting of §2 (also used by (3)). n uniform mod b^k, v_p = min(ord_p n, k e_p), D = ∏ p^(v_p + δ_p),
t = min(k, 1 + max_p ⌊(2v_p + 2δ_p)/e_p⌋). Checked:
- t ≤ i < k ⇒ e_p i ≥ 2v_p + 2δ_p + 1 for every p (from i ≥ 1 + ⌊x/e⌋ ⇒ e i > x). A capped v_p = k e_p forces t = k (no
  transition is claimed for it). ✓
- J = b^i/D, H = b^i/D² integral, ord_p H ≥ 1 for every p | b; ord_p J = e_p i − v_p − δ_p > v_p, so the class is a
  union of full cosets mod J; c₀ = 2r/D is a unit. ✓
- (r + Ju)² = r² + b^i(c₀u + Hu²) exactly; old square digits fixed; the new digit mod b is a bijection of u mod b because
  the difference factors as (u − w)(c₀ + H(u + w)) with a unit second factor; u is uniform mod b^k/J, a multiple of b. ✓
- Cube: J² terms are multiples of b^i; ord_p(3r²J) ≥ e_p i + v_p − δ_p, so only p = 2 with v_2 = 0 loses one bit, and
  then r³ is still fixed mod b^i/2, hence mod b^(i−1): the old i − σ cube digits are fixed. ✓
- E_i coset-constant, E_{i+1} ⊂ E_i, the new square digit must avoid 2i − σ fixed distinct labels: (2) per class. ✓
  (3) by averaging over classes with Pr(E_t) ≤ 1. ✓ The class masses (1 − 1/p)p^(−v), cap p^(−k e_p), independent by
  CRT. ✓
- Prime power b = p^a: level 1 dies iff b | n²(n − 1) iff p^⌈a/2⌉ | n or n ≡ 1 (b); disjoint;
  T_1 = b − p^⌊a/2⌋ − 1 exactly (the p^⌊a/2⌋ multiples of p^⌈a/2⌉ and the residue 1). Survivors have 2v < a, a fact of
  n mod b, so the class is fixed from depth 1 and below every cap. ✓
- Odd p: t = 1 for every surviving class, (2) from i = 1, Pr(E_k | v) ≤ Pr(E_1 | v)·F_k(0); summing gives the product. ✓
- p = 2, odd roots: ordinary children, cube digit (⌊r³/b^i⌋ + 3r²u) mod b is a bijection (3r² odd): per node ≤ b − 2i. ✓
- p = 2, even roots v ≥ 1: (1) at i ≥ 2 needs 2a ≥ 2v + 3, true since a ≥ 2v + 1 and v ≥ 1 (the text says "since
  a ≥ 2v + 1 ≥ 3", which is the right conclusion with a loose reason: slip 1). At i = 1, (1) fails only for h = a − 2v ∈ {1, 2}:
  first labels 2^(2v) and 0 (8 at a = 4, v = 1), next square label (u² − 1)/2^h mod b uniform on multiples of 2^(3−h)
  (u uniform on odd residues mod 2^(2a−v) ⊇ mod 2^(a+h); odd squares mod 2^m uniform on 1 mod 8, four roots each), so
  Pr(E_2 | v) ≤ 1 − 2^(4−h)/b ≤ 1 − 2/b. ✓ (The text's "1 − 2·2^(3−h)/b" is the same number.)
- Per-valuation ratio T_{i+1}^{(v)} ≤ (b − 2i)T_i^{(v)}: follows because the class mass is the same at depths i and i + 1
  (v below the cap) and E_i is the tree event at depth i (σ = 0, or the per-node argument for odd roots). ✓
- Slip 2 (wording): §3 says "(1) now holds for every i ≥ 1, with σ = 0" for odd p; correct, but the sentence "Survival
  at depth one is fixed on the groups at i = 1" needs the check that J = p^(a−v) and J² ≡ 0 mod b, i.e. 2v ≤ a, which
  holds. No gap.

**The failing nodes, followed through the grouping** (`A/out/follow.txt`, own direct-digit code):
- b = 16, class ord₂ = 1 at depth 1: parents 2, 6, 10, 14 have 0, **16**, 8, 8 children: total 32 against the grouped
  limit 4·(16 − 2^(4−2)) = 48 (special transition, h = 2) and 4·14 = 56. r = 6 exceeds b − 2 alone; r = 2 has none.
  Exactly what the notes say: the ratio holds per class, not per node.
- b = 10 (not a prime power; claim (3) only): the class of r = 82 (v₂ = 1, v₅ = 0) has D = 4, t = 5, so no factor is
  claimed before depth 5; at depth 2 → 3 its 7 parents have 6, 4, 2, 2, **8**, 4, 4 children (total 30 against 42).

**Exact counts** (`A/tree.c`: depth-first over the tree, exact 128-bit identities for ⌊r′²/b^i⌋, ⌊r′³/b^i⌋, a verify
mode recomputing every child from r′², r′³ directly, run at b = 7, 9, 11, 16 to k = 3 and b = 32 to k = 4: no mismatch;
`A/analyze.py`; outputs `A/out/tree_*.txt`, `A/out/analyze_final.txt`). Prime powers counted: 4 (k ≤ 2), 8 (≤ 4), 9 (≤ 4),
16 (≤ 8, full depth), 25 (≤ 7), 27 (≤ 7), 32 (≤ 6), 49 (≤ 5), 64 (≤ 5), 81 (≤ 5), 121 (≤ 4), 125 (≤ 4), and the primes
2–37. Results, **no failure**:
- T_1 = b − p^⌊a/2⌋ − 1 at every prime power counted (1, 5, 5, 11, 19, 23, 27, 41, 55, 71, 109, 119). Exact, as claimed.
- T_k ≤ (b − p^⌊a/2⌋ − 1)∏(b − 2i) at every depth; T_k / that bound falls from 1 with k (e.g. at
  b = 81, k = 5, T = 1,727,145,570, T/TB.1-product = 0.656; b = 64, k = 5, T = 447,501,915, 0.597; b = 32, k = 6,
  T = 84,995,294, matching the notes' table).
- Grouped ratios T_{i+1}^{(v)}/T_i^{(v)} ≤ b − 2i (b − 2^(4−h) at the special first transition) at every class and
  transition. **Tight** exactly at the special transition: b = 32, v = 2 (h = 1): 96/4 = 24 = 32 − 8; b = 64, v = 2 (h = 2):
  480/8 = 60 = 64 − 4; b = 8, v = 1: 0/2 (the class dies, as the notes say).
- `A/out/special.txt`: for b = 2^a, 3 ≤ a ≤ 11, every class with h ∈ {1, 2}: first labels as stated ((4, 0) at 8, (4, 8)
  at 16, (2^(2v), 0) otherwise), next square label uniform on the multiples of 2^(3−h), and the exact Pr(E_2 | v) (0, 1/2,
  3/4, 15/16, 29/32, …) ≤ 1 − 2^(4−h)/b, with equality at a = 3, 5, 6. Odd squares mod 2^m uniform on 1 mod 8, four
  roots each, m = 3..20.

## 3. Claim (3): every base (NOTES §4)

- (4): t > j ⇔ some p has v_p ≥ ⌈(e_p j − 2δ_p)/2⌉, probability p^(−that) (or 1 if ≤ 0). Each term ≤ 2·2^(−j/2) for
  p = 2 and ≤ p^(−j/2) for odd p, so Pr(t > j) ≤ min(1, 2^(1−j/2) + Σ_{odd n≥3} n^(−j/2)). **Point to note:** for j = 1, 2
  the union bound Σ_{p|b} p^(−j/2) is unbounded in the number of prime factors of b; the notes' "smaller j cost a
  constant" is right only through the trivial cap Pr ≤ 1. With that cap, C = sup_j 2^(j/2)·min(1, …) = **2.935**
  (attained at j = 4; `constants.py`). Uniform in b. ✓
- Chord: −ln(1 − 2x) ≤ 5 ln(5/3)·x on [0, 1/5] (convex, equal at both ends; 5 ln(5/3) = 2.55413…), and
  ln(5/3) = 0.5108 < ln 2. For t ≤ k ≤ L, (t − 1)/b < 1/5 (L − 1 ≤ (b − 2)/5), so ln(1/F_t(0)) ≤ 5ln(5/3)t(t−1)/(2b)
  ≤ (ln(5/3)/2)·t. Then 1/F_t(0) − 1 ≤ X e^X ≤ (5ln(5/3)/(2b))·t²(5/3)^(t/2), and
  E[t²(5/3)^(t/2)] ≤ Σ_j j²(5/3)^(j/2) min(1, C·2^(−(j−1)/2)) < ∞ because (5/3)^(1/2)·2^(−1/2) = (5/6)^(1/2) < 1. ✓
  **Explicit:** b·E[1/F_t(0) − 1] ≤ K₁ = 1.40·10⁴ along this route (the sum is 1.09·10⁴: the decay ratio (5/6)^(1/2) =
  0.913 is slow). Absolute, so the O(F_k(0)/b) is genuine and uniform in 1 ≤ k ≤ L; but the error term only falls below the
  main term for b above about 1.4·10⁴·e^(1/3) ≈ 2·10⁴. The statement is asymptotic; no finite-b use should be made of
  this route's constant.
- F_t(σ) ≥ F_t(0) and F_k(σ) ≤ F_k(1); ln(F_k(1)/F_k(0)) = Σ_{1≤i<k} ln(1 + 1/(b − 2i)) ≤ Σ 1/(b − 2i)
  ≤ (L − 1)/(b − 2(L − 1)) ≤ (b − 2)/(3b + 4) < 1/3 for k ≤ L (max over b ≤ 5000: 0.2553). ✓ So
  T_k ≤ b^k((1 − π)F_k(0) + πF_k(1) + e^(1/3)K₁F_k(0)/b), π = Pr(b even, n odd) = 1/2 or 0. ✓ No independence of t and σ
  is needed (the error is bounded pointwise by its σ = 0 worst case). ✓
- c: −∫_0^{1/5} ln(1 − 2x)dx = ½(0.4 + 0.6 ln 0.6) = **0.04675231287020279503834577110890…** (50-digit Decimal, two
  routes agree), = −G(0.4)/2; G(0.4) = −0.0935046… = −2c, so "the P2 rate at L would double c" is right. ✓
- ln F_L(0) ≤ −cb + O(1): for decreasing f(x) = ln(1 − 2x), Σ_{1≤i<L} f(i/b) ≤ b∫_0^{(L−1)/b} f, and
  (L − 1)/b ≥ 1/5 − 6/(5b), so ln F_L(0) ≤ −cb + 1.2 ln(5/3) = −cb + 0.613 for every b. Measured: ln F_L(0) + cb ∈
  [−0.051, 0.357] for 5 ≤ b ≤ 3000 and b = 10007, 100003, 1000003. ✓ (The notes' "bounded derivative" argument is
  this, with a one-sided version sufficing.)
- **Explicit form of (c) at k = L:** T_L ≤ b^L·e^(−cb)·e^(0.613)·((1 − π) + πe^(1/3) + e^(1/3)K₁/b).
- Whole range 1 ≤ k ≤ b/2: Pr(t = j) ≤ C√2·2^(−j/2), F_k(σ)/F_j(σ) ≤ F_k(1)/F_j(1); the terms are log-convex in j
  (ratio 2^(−1/2)/(1 − (2j − 1)/b), increasing), so each is at most the larger endpoint and the sum is
  ≤ k·C·max(F_k(1), √2·2^(−k/2)). ✓
- **Listing.** Algorithm: depth-first extension of the low-digit tree from depth 1 (try all b children of each
  survivor, keep those whose 2(i + 1) low digits are distinct), at depth L test membership in I_b and Nice by direct
  powering, sort. Counted: Σ_{i<L} b·T_i child trials + T_L final tests, each poly(b) bit operations on numbers of
  O(b log b) bits. Since b^{i+1}F_{i+1}(0) = (b − 2i)·b^iF_i(0) with b − 2i ≥ 1 for i < L, every T_i ≤ e^(O(1))·b^LF_L(0);
  hence time b^L·e^(−cb + O(log b)). ✓ It is a worst-case bound on this tree search; no saving below b^L in the leading
  exponent.

**The valuation sum (3), exact** (Fractions, per class and total; `analyze.py`): every b from 2 to 40 and 45, 49, 64,
81, 121, 125, at every depth counted (k ≤ 5–8 below 40, see the file heads), 231 pairs (b, k): every class count is at
most #class·F_k(σ)/F_t(σ) and every T_k at most b^k·E[F_k(σ)/F_t(σ)]; the largest ratio T_k/(3) is 0.952 (b = 125,
k = 1), the largest class ratio 1 (depth-1 classes that survive whole, e.g. multiples of 5 not of 25 at b = 125).
**No failure.** (Observation only, not claimed by the PR: TB.1's product (b − 2)∏(b − 2i) also held at every composite
b counted, depths as above.)

## 4. What the record may say

- **Against TB.1:** the prime statement (b ≥ 3, every k; T_1 = b − 2; the nice count) has a Lean proof submitted
  (`Tree.lean`), statements read and equal to P1 as posed, **not compiled here**; until compiled the trust line stays
  "written, re-proved by one referee; Lean submitted, not yet compiled". TB.1's open question ("does the total bound hold
  for every b?") is **answered for every prime power, b = 2^m included, in writing (checked by this referee)**, with the
  sharper first factor b − p^⌊a/2⌋ − 1 (exact) and the ratio bound per valuation class (per node it fails, as TB.1 says).
  For other composite b (10, 12, 14, 15, 18, …) the exact product bound (b − 2)∏(b − 2i) remains **open** (it held in
  every count here as well); what is proved for every b is the asymptotic T_L ≤ b^L·e^(−cb + O(1)), the same exponent c
  as the prime case, with π = ½ raising the constant for even b. So "the number of nice numbers in any base is at most
  b^L·e^(−0.04675·b + O(1))" may be recorded (written, one referee so far).
- **Against conjecture 2:** nothing changes. The listing time b^L·e^(−cb + O(log b)) = b^(L − cb/ln b + O(1)), and
  cb/ln b ≈ 5c·L/ln b = o(L): the exponent is L(1 − o(1)), leading coefficient 1, far above the target b^((1/2 − ε)L).
  Conjecture 2 stays open; this is a worst-case guarantee for the plain tree search, not a new method.

## 5. Not checked

- The Lean is not compiled (batch rule); its axioms are not printed here.
- The listing-time claim's RAM model is taken at the notes' level ("poly(b) on the logarithmic RAM"); not formalised.
- No literature search. The contributed `check.py`, `count.cpp`, `reproduce.sh` were read for orientation only (not run,
  not copied); their 128-bit width claims were not audited.
- Depths: see the tables; full depth b/2 only for b ≤ 16 and a few composites.

## 6. Process

ivory: reading and writing only (no computation); nothing under `/tmp` or `/dev/shm`. M4: only inside
`~/claude/contrib-check-pr158-a/`, one process of mine at a time, `nice -n 19`, small memory; two detached batch
runs (PIDs recorded in `run.pid`, `run2.pid`), both finished. `FIRST.md` was written after a first pass through the
notes (I had read them to locate the statements), not strictly before reading the proof: a deviation from the brief's
method, stated here. No contributed script run. No other referee's file read. Nothing sent, nothing pushed, the plan file
not touched.

Both M4 batch PIDs confirmed gone at 18:00:15 UTC (`date -u` on the M4); nothing of mine runs on ivory. Incidental: my
end-of-run `ps` listing on ivory displayed other agents' command lines (including one in `pr158/B/`); I did not open
any of their files and used nothing from it. Finished 2026-12-21 18:00 UTC (`date -u`).
