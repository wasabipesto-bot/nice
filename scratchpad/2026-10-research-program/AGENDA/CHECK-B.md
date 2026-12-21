# Check of AGENDA-2026-12-21 line B ("the two ends as theorems")

*One independent referee, working alone. Read: `AGENDA/AGENDA-2026-12-21.md` (§0, line B, P1–P3), `AGENDA/treecount.py`
(read, not run), `AGENDA/probe_out_tree.txt`, `PUBLIC/README.md`, Stoyell's `Basic.lean` (definitions of `I`, `rootLen`,
`lengthRoots`; copy in `../2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Basic.lean`), `PUSH24/III/NOTES.md`
§3.1. Own code: `check-B/tree.c`, `check-B/nicecount.c` (run on eventeo in `~/research/agenda-check-b/`, one process,
`nice -n 15`), `check-B/arith.py`, `check-B/arith2.py` (seconds each, on ivory under the IVORY-RULES wrapper). Raw outputs:
`check-B/out_*.txt`. Started 2026-12-21 08:04 UTC (`date -u`).*

## Verdict

**(i) PROVED, WITH A NARROWER STATEMENT** (the narrowing is formal; the substance is right and the three-line proof is
complete). The record may carry:

> For every prime b ≥ 3 and every 1 ≤ k ≤ (b + 1)/2: T_1(b) = b − 2 and T_k(b) ≤ (b − 2)·∏_{i=1}^{k−1}(b − 2i). Hence the
> number of nice numbers in a prime base b is at most (b − 2)·∏_{i=1}^{L−1}(b − 2i) = b^L·e^(−c·b + O(1)) =
> |I_b|·e^(−c·b + β_b·ln b + O(1)), with L = ⌊(b + 3)/5⌋, c = ½(0.4 + 0.6·ln 0.6) = 0.0467523…, and β_b = 1/3, 1/2, 2/3, 0
> for b ≡ 4, 3, 2, 0 (mod 5) (for b ≡ 1 (mod 5) there is nothing to count).

What is narrowed: a range of k is needed (the literal product turns negative for some k > (b + 1)/2 while T_k = 0); the
product in the corollary runs over 1 ≤ i ≤ L − 1 (one line of the agenda writes ∏_{i<L}, which read with i = 0 is b times
larger); "N_b ≈ b^L" is off by b^(−β_b), so the error term is O(log b) and one-signed (the bound is weaker than
N_b·e^(−cb) by up to b^(2/3)); and the cube digit enters at level 1 only. The bound is vacuous (above |I_b|) for every
prime 5 ≤ b ≤ 53 (b ≢ 1 mod 5), below |I_b| at every such prime from 59 to 400 and at 1009 (and for all large b), and below the digit-sum count |A_b| (estimated as N_b·s_b/(b − 1); checked to 197) from the admissible prime 149 on.
**(ii)** confirmed by my own counts (§4). **(iii)** true for every V and every λ, by a one-line double count, and therefore
empty as a statement about the tree (§5). **New to our record:** yes; the record has only lower bounds on the same tree
(§2).

## 1. The theorem

### 1.1 Statement, with every hypothesis

Let b ≥ 2 be an integer and k ≥ 1. For a residue r mod bᵏ, "the low k digits of r²" are the base-b digits at positions
0..k − 1 of r² mod bᵏ, zero-padded (well defined on residues, because r² mod bᵏ is); likewise for r³.
T_k(b) = #{r mod bᵏ : these 2k digits are pairwise distinct}.

**Theorem (prime b).** Let b be prime (b ≥ 3; b ≥ 5 as stated is not needed: b = 3 is trivially true) and
1 ≤ k ≤ (b + 1)/2. Then T_1 = b − 2 and T_k ≤ (b − 2)·∏_{1≤i≤k−1}(b − 2i).

The range of k matters only formally: for k ≤ (b + 1)/2 every factor is ≥ 1; for k > b/2 one has T_k = 0 (2k > b letters)
while for k ≥ (b + 3)/2 the product contains the negative factors −1, −3, …, and is negative whenever their number
k − (b + 1)/2 is odd (first at k = (b + 3)/2), where the literal inequality is FALSE (0 ≤ negative fails). P1's range k ≤ (b − 1)/2 is safe; the agenda's line B (i) states no range.

### 1.2 Proof (checked; my own write-up)

(a) *Digit recursion, every base.* Let r < bⁱ, i ≥ 1, r₀ = r mod b, and rr = r + t·bⁱ (0 ≤ t < b). Then
rr² = r² + 2rt·bⁱ + t²·b²ⁱ, so ⌊rr²/bⁱ⌋ = ⌊r²/bⁱ⌋ + 2rt + t²·bⁱ *exactly*: adding multiples of bⁱ to an integer
does not touch its residue mod bⁱ, so no carry from positions < i enters. Hence digit_i(rr²) = (c + 2r₀t) mod b with
c = digit_i(r²), and digit_j(rr²) = digit_j(r²) for j < i. In the same way digit_i(rr³) = (c′ + 3r₀²t) mod b
(rr³ = r³ + 3r²t·bⁱ + 3rt²·b²ⁱ + t³·b³ⁱ). Neither formula needs b prime or odd. (Tested: `tree.c` in check mode compares
both formulas with full 128-bit arithmetic at every child of every node it visits: no mismatch at b = 7, 11, 13, 17, 19
to full depth and b = 23, 29, 31, 37 to k = 5, and b = 13, 17, 30, 32 at k ≤ 4 against the fast mode.)

(b) *Level 1.* r₀ survives iff r₀² ≢ r₀³ (mod b), i.e. b ∤ r₀²(r₀ − 1). For b prime this excludes exactly r₀ = 0 and
r₀ = 1, so T_1 = b − 2. **This is the only place the cube digit is used.** In particular every surviving residue, at every
depth, has r₀ ∉ {0, 1}, hence r₀ is a unit mod b.

(c) *Level i → i + 1.* Fix a survivor r mod bⁱ (i ≥ 1); its 2i used letters U are distinct. Its children are the
rr = r + t·bⁱ that survive. By (a) the new square digit is (c + 2r₀t) mod b; because b is odd and r₀ is a unit,
t ↦ c + 2r₀t is a bijection of ℤ/b, so exactly b − 2i values of t give a square digit outside U. A child must have that
(and more: a new cube digit outside U and different from the square digit). So each survivor has at most b − 2i
children, and T_{i+1} ≤ (b − 2i)·T_i. Induction from (b) gives the theorem. ∎

Why b odd: for b even 2r₀ is never a unit, the square digit moves in a coset of 2ℤ/b and each value is hit twice, and the
count of t avoiding U is 2·#(coset ∖ U), which is ≤ b − 2i only if all of U lies in that coset. Why r₀ ≠ 0: r₀ = 0 is
already excluded at level 1 (0 = 0), and for it 2r₀t ≡ 0 would make the square digit constant.

### 1.3 From T_L to nice numbers

Definitions (Stoyell's `Basic.lean`, which the record pins): `I b = lengthRoots b 2 3` = {n < b^(⌊(b−2)/5⌋+1) :
len_b(n²) + len_b(n³) = b}; `rootLen b = L = ⌊(b + 3)/5⌋`; nice n ⟺ the digit word of n² followed by n³ is a permutation of
0..b − 1 (so a nice n lies in I_b). N_b := |I_b|.

*Every n ∈ I_b has exactly L digits.* If n has ℓ digits, n ∈ [b^(ℓ−1), b^ℓ), len(n²) ∈ {2ℓ − 1, 2ℓ}, len(n³) ∈ {3ℓ − 2, 3ℓ − 1,
3ℓ}, so 5ℓ − 3 ≤ b ≤ 5ℓ, i.e. ℓ = ⌈b/5⌉ = ⌊(b + 3)/5⌋ = L when b ≢ 1 (mod 5); when b ≡ 1 (mod 5) no ℓ works and I_b = ∅.
(Also ⌊(b − 2)/5⌋ + 1 = L for b ≢ 1 (mod 5), so Stoyell's range bound is the same L.) So **n < b^L is right**, and
I_b ⊂ [b^(L−1), b^L) (confirmed by `nicecount.c` at b = 5, 10, 13, 17, 29: printed flags).

*The map n ↦ n mod b^L is injective on I_b* (all of I_b lies in [0, b^L)). For nice n: n² has 2L − 1 ≥ L digits and n³ has
3L − 2 ≥ L digits, so the low L digits of (n mod b^L)² and (n mod b^L)³ mod b^L are real digits of n², n³ (no padding),
and they are 2L of the b distinct digits, hence distinct. So n mod b^L is counted by T_L, each nice n once, and

  **#{nice n in base b} ≤ T_L(b) ≤ (b − 2)·∏_{i=1}^{L−1}(b − 2i)  (b prime).**

(L ≤ (b + 1)/2 for every b ≥ 2, so the range condition of 1.1 holds.) The same holds with "nice" weakened to "the low L
digits of n² and n³ are 2L distinct values", and with I_b replaced by any set of integers lying in an interval of length
≤ b^L. **Notation trap:** the agenda's line B writes the bound once as "(b − 2)·∏_{i<L}(b − 2i)"; if i = 0 is included
that is b times larger. P1's ∏_{i=1}^{L−1} is the right reading.

For b prime and b ≡ 1 (mod 5) (11, 31, 41, …) or b ≡ 3 (mod 4) (7, 19, 23, …) the count of nice numbers is 0 anyway
(empty I_b, digit sum); the bound has content only for primes b ≡ 1 (mod 4), b ≢ 1 (mod 5): 5, 13, 17, 29, 37, 53, 73, …

### 1.4 The exponent

(b − 2)·∏_{i=1}^{L−1}(b − 2i) = b^L·(1 − 2/b)·∏_{i=1}^{L−1}(1 − 2i/b). With f(x) = ln(1 − 2x), smooth on [0, 1/5 + 1/b],
Σ_{i<L} f(i/b) = b·∫_0^{L/b} f + O(1), and L/b = 1/5 + O(1/b) moves the integral by O(1/b). The constant:

  c = −∫_0^{1/5} ln(1 − 2x) dx = ½·(0.4 + 0.6·ln 0.6) = **0.0467523129…** (= −G(0.4)/2 in the agenda's notation).

So the bound is **b^L·e^(−c·b + O(1))**; measured: ln(bound/b^L) + c·b ∈ [−0.28, +0.34] for every prime b ≤ 400 and at
b = 1009, 10007, 100003 (`check-B/out_arith.txt`, column 4).

Against N_b = |I_b| the O(1) becomes O(log b), with a definite sign: writing n = b^(L−1)·x, n ∈ I_b iff x crosses exactly
3 − (5L − b) of the thresholds b^(1/3), b^(1/2), b^(2/3), so N_b ≈ b^(L−1)·(b^(2/3) − b^(1/2)), b^(L−1)·(b^(1/2) − b^(1/3)),
b^(L−1)·(b^(1/3) − 1), b^L·(1 − b^(−1/3)) for b ≡ 4, 3, 2, 0 (mod 5). Hence

  **bound = N_b·exp(−c·b + β_b·ln b + O(1)),  β_b = 1/3, 1/2, 2/3, 0 for b ≡ 4, 3, 2, 0 (mod 5).**

So "N_b·e^(−0.0467b + O(log b))" holds with N_b = |I_b| (the O(log b) term is positive, at most (2/3)·ln b + O(1)), and
"N_b·e^(−0.0468b + O(1))" holds if N_b is read as b^L (the agenda's "N_b ≈ b^L" is off by the factor b^(−β_b)).
Consequences of the constant: the bound is above N_b (vacuous) at every prime 5 ≤ b ≤ 53 with b ≢ 1 (mod 5) and below it at every
prime 59 ≤ b ≤ 400 with b ≢ 1 (mod 5) and at 1009; at the admissible primes it beats the digit-sum count |A_b| (estimated as N_b·s_b/(b − 1),
s_b = #{x mod b − 1 : x² + x³ ≡ b(b − 1)/2}) first at b = 149 (`check-B/out_arith2.txt`). It is an asymptotic statement
of exponent 0.0468 against the heuristic 1.0 (the agenda's "4.7 %": right).

## 2. Is it new to our record?

Searched (grep for the product, "b − 2i", "2r₀t", "bijection", "upper bound" near nice/tree/count, the constants 0.0467 and
0.0468): `EXPERIMENTS.md`, `LEDGER.md`, `DAN12/FOR-DAN.md`, `DAN12/README.md`, `PUBLIC/OPEN.md`, `PUBLIC/README.md`,
`N5/`, `BX/`, `PUSH24/III/NOTES.md`, and the whole program tree for the product form. Found:
- `PUSH24/III/NOTES.md` §3.1 (lines 121–152): the same tree T_k, exact at b = 32 for k ≤ 3 and sampled to k = L at
  b = 32, 128, 512, with the model ∏(1 − i/b); "What is proved" there is a **lower** bound
  (#T_s ≥ ∏_{1≤j<s}(b − 10j − 5), D4.10 / C6 Lemma 2.4, giving W1, e^(−0.1b)·|A_b|). No upper bound.
- `DAN12/FOR-DAN.md` line 526 and `EXPERIMENTS.md` C6E.1 (Lumen's greedy lemma (G)): again a **lower** bound on the number
  of a < b^s with distinct 2s low digits.
- `EXPERIMENTS.md` line 291 (R6, "a valid upper bound for the count within a factor …") is a requirement in a reopening
  condition, not a bound; CUBE.2's "upper bound" is about conjecture 9's count.
No upper bound on T_k or on the number of nice numbers of this (or any exponential) kind is in the record. It is new to
our record. (No literature search was done; none was asked.)

## 3. Does it extend? (b = 2ᵏ, composite b)

**What the argument gives in every base.** The recursion of 1.2 (a) holds for every b. Call a level-1 survivor r₀
*good* if gcd(2r₀, b) = 1 or gcd(3r₀, b) = 1 (then the square, resp. cube, digit is a bijection in t at every later
level, and every node of the subtree has ≤ b − 2i children). So for every b:
T_k ≤ g_b·∏_{i=1}^{k−1}(b − 2i) + #{nodes at depth k below a bad r₀}, g_b = #good survivors, and nothing is proved about
the bad subtrees. *Exactly two kinds of base have no bad survivor:* b prime (1.2 (b)) and b = p² (a non-unit r₀ = pj has
r₀² ≡ r₀³ ≡ 0 mod p², so it dies at level 1; p = 2 uses the cube digit): for b = p² the theorem holds with the stronger
first factor φ(b) − 1 = p² − p − 1 (counts: T_1 = 5, 19, 41 at b = 9, 25, 49, no non-unit node at any depth computed).
For b = 2ᵐ (m ≥ 3): good = odd r₀ ≠ 1 (cube coefficient 3r₀² odd), g_b = b/2 − 1; bad = even r₀ not divisible by
2^⌈m/2⌉, b/2 − 2^⌊m/2⌋ of them (T_1 = b − 1 − 2^⌊m/2⌋: 5, 11, 27, 55 at 8, 16, 32, 64, matching the counts and
`PUSH24/III/out_tree_32.txt`), so the proved statement is T_k ≤ (b/2 − 1)·∏(b − 2i) + (b/2 − 2^⌊m/2⌋)·b^(k−1), useless for
nice numbers. If 6 | b even the units are bad (2r₀ and 3r₀² both non-units).
**Where the argument fails (exact counterexamples to its per-node step):** the first base is **b = 10**: the node
r = 82 mod 10² (used letters 4, 2 | 8, 6, all even, r₀ = 2) has 8 children, more than b − 2·2 = 6. The first power of two
is **b = 16**: r = 6 (letters 4, 8) has all 16 children against b − 2 = 14 (the new square digit is 2 + 12t, in the
coset {2, 6, 10, 14}, the new cube digit 13 + 12t, in {1, 5, 9, 13}; the used letters 4, 8 lie in neither, and the two
new letters have different parity). At b = 10 the same happens through gcd(4, 10) = 2: square digit 7 + 4t and cube
digit 3 + 2t are odd, the used letters even. b = 12: r = 3 has 12 children against 10. Tested at depth ≤ 5 (≤ 4 above 32): b = 4, 6, 8, 9, 25, 49 show no such node; b = 10, 12, 14, 15, 16, 18, 20, 21, 22,
24, 26, 27, 28, 30, 32, 33, 34, 35, 36, 39, 40, 45, 64 do (b = 38 and other bases not run) (`check-B/out_pernode.txt`,
re-verified by direct digit arithmetic). **But the inequality itself never failed:** T_k ≤ (b − 2)·∏(b − 2i) holds at
every composite b ≤ 36 and b = 39, 40, 45, 49, 64 at every depth computed (to k = 6 for b ≤ 32, k = 7 at 32, k = 5 for
33 ≤ b ≤ 49, k = 4 at 64; full depth at b = 4, 6, 8, 9, 10, 12, 15, 16), with T_k/bound ≤ 0.95 everywhere and falling with
k, and T_k/model between 0.20 and 0.93 (`check-B/out_composite.txt`). So for b = 2ᵏ and composite b the agenda's bound is
**true in every count and unproved**: a proof must handle the bad subtrees (for b = 2ᵐ the r₀ ≡ 2 (mod 4) subtrees carry
letters (x, 3u·x + γ) with x in a coset of 4ℤ/b, u odd, so a per-level bound needs that the used letters meet that coset,
which is false at single nodes as shown, and true only on average).

## 4. The data (own code, eventeo)

`check-B/tree.c` (depth-first, exact; check mode computes every child's digits by full 128-bit arithmetic and compares
them with the linear formula; fast mode uses the formula, full arithmetic for survivors only; both modes agree at
b = 13, 17, 30, 32, k ≤ 4). Outputs `check-B/out_primes.txt`, `out_primes2.txt`, `out_pernode.txt`.

| b | depths (full depth = (b − 1)/2) | T at the last depth | T_k/model: min – max | bound exceeded? |
|---|---|---|---|---|
| 7 | 1–3 (full) | 10 | 0.6806 – 0.9333 | no |
| 11 | 1–5 (full) | **252** | 0.9000 – 1.0167 | no |
| 13 | 1–6 (full) | **1,190** | 0.9104 – 0.9356 | no |
| 17 | 1–8 (full) | 48,225 | 0.9375 – 0.9522 | no |
| 19 | 1–9 (full) | 357,279 | 0.9441 – 0.9492 | no |
| 23 | 1–11 (full) | 26,189,101 | 0.9545 – 0.9652 | no |
| 29 | 1–8 | 2,746,468,113 | 0.9643 – 0.9676 | no |
| 31 | 1–7 | 812,680,696 | 0.9667 – 0.9672 | no |
| 37 | 1–6 | 335,596,474 | 0.9699 – 0.9722 | no |

Model = bᵏ·∏_{j<2k}(1 − j/b). Over the primes 11 to 37 at every depth computed: **minimum 0.9000 (b = 11, k = 1; at k = 1
the ratio is exactly (b − 2)/(b − 1)), maximum 1.0167 (b = 11, k = 5)**, so (ii)'s "between 0.90 and 1.02" is confirmed,
now to full depth also at 17, 19, 23 and deeper at 29, 31, 37 than the agenda's probe; the agenda's numbers agree with mine
wherever both exist (every entry of `probe_out_tree.txt`). b = 7 is outside (0.68 at k = 3), as the agenda's range says.
T_k/bound is 1 at k = 1 and falls with k (at full depth: 0.0296 at 11, 0.0104 at 13, 1.6·10⁻³ at 17); the bound is never
exceeded and, in check mode, no node at any prime base has more than b − 2i children (the per-node step holds as proved).
Tail-nice residues (b − 1 distinct letters at the full depth) exist at every prime 7 ≤ b ≤ 23.

**Direct counts of nice numbers** (`check-B/nicecount.c`, over all of I_b, independent of the tree code;
`out_composite.txt`):

| b | L | I_b | N_b | n ∈ I_b with low L digits distinct | nice | bound (b − 2)∏(b − 2i) |
|---|---|---|---|---|---|---|
| 5 | 1 | [3, 5) | 2 | 2 | 0 | 3 |
| 13 | 3 | [398, 610) | 212 | 48 | 0 | 1,089 |
| 17 | 4 | [4,913, 12,633) | 7,720 | 1,029 | 0 | 32,175 |
| 29 | 6 | [110,455,918, 193,607,416) | 83,151,498 | 5,649,822 | 0 | 167,250,825 |
| 10 (control) | 2 | [47, 100) | 53 | 20 | 1 (n = 69) | 64 (not a theorem at 10) |

Every count is under the bound, trivially: at these bases the bound exceeds N_b itself (§1.4). (b = 37 was not counted
directly: there too the bound, 5.64·10¹¹, exceeds N_37 = 2.21·10¹¹.)

## 5. The handle (iii)

True for every V ⊂ ℤ/b and every λ, invertible or not, with λ⁻¹(W) read as the preimage {x : λx ∈ W}:
Σ_γ |V ∩ λ⁻¹(V − γ)| = Σ_γ #{x ∈ V : λx + γ ∈ V} = Σ_{x∈V} #{γ : λx + γ ∈ V} = Σ_{x∈V} |V| = |V|², because for fixed x,
γ ↦ λx + γ is a bijection. (So the identity is trivial and carries no information about the tree.)
Two remarks for whoever uses it. (1) The parametrisation is right: for b odd and r₀ a unit, the children's letters are
(x, λx + γ) with x = c + 2r₀t, λ = 3r₀·2⁻¹ mod b, γ = c′ − λc (from 1.2 (a)). (2) A child also needs λx + γ ≠ x; with that
condition the exact sum is |V|² − |V| = |V|(|V| − 1) (one γ per x makes the two letters equal, γ = (1 − λ)x), which is the
model's (b − 2i)(b − 2i − 1) when V is the complement of the 2i used letters; at r₀ ≡ 2/3 (λ = 1) the two letters
differ by γ alone, which is the class the agenda's P2 sets apart.

## 6. Not checked, process

- Not checked: the agenda's other claims in line B (the tail law, its "o(b)", the leading-digit and both-ends forms,
  the −0.1195 lower constant, the "sub-exponential only" judgments on histogram and pattern laws, BX.3's join rate); no
  literature search. The composite/2ᵏ form of the bound is supported by counts only (§3).
- No proof of T_k ≤ (b − 2)∏ for b = 2ᵐ is offered; the counts suggest it holds with room (T_k/bound ≤ 0.90 at b = 32).
- Process: on ivory only reading, writing, and two arithmetic scripts of seconds under the IVORY-RULES wrapper
  (`nice -n 19 ionice -c3`, 1.5 GB cap, timeout); nothing under /tmp or /dev/shm. On eventeo: new directory
  `~/research/agenda-check-b/` only, one process at a time at `nice -n 15`, every call under ten minutes (longest single
  run 250 s); one run (b = 31, k = 8) was stopped by me by PID after 8 s because it would have exceeded its 540 s limit,
  and an earlier driver script was stopped by PID (its running child finished normally); `~/research/keep-up.*` not
  touched; no Lean. The eventeo binary `tree` is the version before the per-node report; `tree2` = `check-B/tree.c`.
  Nothing left running on eventeo or ivory (checked 08:16 UTC). No existing file changed; nothing pushed or sent.
- Finished 2026-12-21 08:17 UTC.
