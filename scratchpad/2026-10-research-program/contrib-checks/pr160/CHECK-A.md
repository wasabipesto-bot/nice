# PR 160 (`contrib/lumen/dyadic-tail`, issue 159): referee A

Working copy at `37991140`; contribution read-only. My files: `contrib-checks/pr160/A/` (FIRST.md written before reading
the proof; `consts.py`, `identities.py`, `tree.c`, `ratio.py` and their outputs `*.out`, `t*.txt`). Computation on the
M4 only, inside its `contrib-check-pr160-a` directory; no contributed script was run. Lean not compiled by me.

## Verdict

**PROVED AS STATED**, relative to three recorded inputs, each used inside its stated hypotheses: TL.3 Proposition W
(with TL.2 Proposition TV and the step (2) of TL.1 Theorem R inside it) and TL.1 Lemma Z. Every step of §§2–6 is either
proved in the text or is one of those citations; every explicit constant recomputed in exact arithmetic holds; the small
instances of (4)–(8) hold on exact data. No gap found. The slips below change nothing.

## The statement that may be recorded

For every prime q ≥ 5 with ln(2q) ≥ 2760, b = 2q, and every 1 ≤ d ≤ q simultaneously:
|T_d/M_d − 1| ≤ 14,000,000/b, where T_d counts v mod b^d whose d low digits of v² and of v³ (zero padding included) are
2d distinct values and M_d = (b)_(2d)/b^d. Hence |T_d/M_d − (b − 4)/(b − 1)| ≤ 14,000,004/b, and T_q > 0 (some v mod b^q
whose two q-digit tails use every digit once). Proved in writing; two auxiliary algebraic lemmas in Lean (not checked by
me). Effective, but only above e^2760; nothing numeric below it. Internally also: for every A ⊂ [b] with |A| + d ≤ q,
ρ_d(A) ≤ b^0.55, and |ρ_d(A) − ρ_D(A)| ≤ 2b^(−1.1) for D = 9N ≤ d ≤ q (N = ⌊log₂ b⌋ − 5). **Nothing about nice numbers**:
the text says so itself (§1), and no sentence claims more.

Same objects as ours: T_d, M_d and the range 1 ≤ d ≤ q are those of `W3/TL-2Q.md` §2 (Conjecture TL2Q (a)); "add 4/b for
the centring (b − 4)/(b − 1)" is right (3/(b − 1) ≤ 4/b for b ≥ 4).

## The proof, step by step

**(2), the projection.** Proposition W (`W3/TL-2Q-BP.md` §2) has hypotheses b = 2q, q ≥ 5 prime, ln b ≥ 77, d ≥ 12,
m = ⌊d/6⌋, 1 ≤ n ≤ m − 1, A any subset, prefix weights in [0, 1] that are a function of the letters below r alone and
per-letter weights at r ≤ i < j. **No bound on the depth or on |A|**: TL.3's limit 0.085·b came from its parity counts
(Lemma P1, Propositions P2, P3), not from W, and the TL.3 referee's §1 states that W needs only ln b ≥ 77. The notes take
G = 1[letters < r outside A], w_i = 1[letter outside A], top list A (Remark (1)); then ω(v) = 1[v ∈ V_j(A)] and the main
term is b^(−j) Σ_(v∈V_j(A)) 2^(−n) Σ_s g_n(U(v) ∪ A; cl_n(v, s)). With g_n = q^(−2n)·#pairs = (F)_(2n)·D_n/b^(2n),
F = K − 2j, and p_j(A)·(K − 2j)_(2n)/b^(2n) = p_d(A), dividing by p_d(A) gives exactly (2). Checked.

**Normalisation.** For i ∈ {d, d − 1}, l ∈ {n, n − 1}, d ≥ 1081, 2 ≤ n ≤ (d − 1)/9: l ≤ m − 1, k ≥ 1, k + 1 ≥ m/4,
5m ≤ r ≤ 5m + 5 (checked for every d ≤ 200,000 at n = 2, 3, ⌊(d − 1)/9⌋: 0 failures). 1/p_i(A) ≤ (2e)^(2i) needs 2i ≤ K
and K ≥ q, both from |A| + d ≤ q. √18·(16e²)^i·b^(−(i−5)/192) ≤ b^(−i/300): exact, 2760(0.995/192 − 1/300) = 5.1031 >
ln 16 + 2.002 = 4.7746; direct maximum of the log-difference over 1000 ≤ i ≤ 20,000 at L = 2760 is −329.1, and it
decreases in i and L. (For information: this step alone holds from L ≈ 2579 at i = 1080.) (3): both applications have
j = d − n; c_(n−1) = c_n mod 2^(n−1); the reduction of s is uniform. Checked.

**(4).** Fourier inversion mod H = 2^n; the both-even frequencies give D_(n−1) because b^(n−1) ≡ 0 mod 2^(n−1) and a
sub-sample of positions of a without-replacement sample is uniform. Modes: 3·4^(n−1) ≤ 4^n. Checked, and tested.

**(5).** Interchange of words when a is even (then t is odd; the sample is symmetric in the two words); given y and the
set of x, all orders of x are equally likely, and the conditional character is P_a. Checked, and tested.

**(6).** The 2-adic valuations of a·b^i (a odd, b = 2q) are exactly i < n, so for σ ≠ τ some slot has a nonzero
frequency mod 2^n, whose complete sum vanishes. Checked; tested; the zero frequency fails as it must.

**(7).** At most ⌈b/H⌉ ≤ b/H + 1 letters per class, K − n + 1 ≥ b/2 − b/100; (1 + 1/32)/(0.49) = 2.1046 < 17/8 (exact);
H ≤ b/32 from n ≤ N. The transfer from uniform to distinct tuples is a density bound on a nonnegative function of z mod H,
then Cauchy–Schwarz. Checked.

**(8), the new step.** For each pair (v, z): v ∈ V_j(A) and z distinct in S_v ⇔ z distinct outside A and
v ∈ V_j(A ∪ [z]). Coefficients b^j/((K)_(2j)(K − 2j)_n) and b^j/((K)_n(K − n)_(2j)) are equal since both denominators
are (K)_(2j+n). Exact identity, any nonnegative ψ. Invariant: |A ∪ [z]| + j = |A| + d. Checked; tested exactly.

**(9).** |L(D_n − D_(n−1))| ≤ Σ_modes L(E_(z⊂S_v)|P_a|) = Σ_modes E_(z outside A)[|P_a(z)|·ρ_j(A ∪ [z])] ≤ R·4^n·√((17/8)^n/n!).
B_n ≤ (94/n)^(n/2): exactly, 34^n·n^n ≤ 94^n·n! for every 1 ≤ n ≤ 4000 (34e = 92.42). The classes c(v, s) leave with the
absolute values, as the text says. Checked.

**§5, the induction (attack point 2).** Statement P(d): ρ_d(A) ≤ R = b^0.55 for every A with |A| + d ≤ q. Base d ≤ 1080:
ρ_d ≤ 1/p_d ≤ (1/2 − 1080/b)^(−2d) ≤ 2·4^1080 < R/2 (exact: 1082·ln 4 = 1499.97 < 0.55·2760 = 1518). Step: telescope
from 1080 to d with the same A; the increment at depth i uses ρ at depth i − n(i) < i ≤ d with list A ∪ [z],
|A ∪ [z]| + i − n(i) = |A| + i ≤ q: strong induction on d, uniform over all lists, closes. **The constant does not grow
with depth**: increments are summed, not multiplied, and R enters only as a multiplier of B_n:
Σ_(n≥120) 9·(94/n)^(n/2) = 8.4·10⁻⁶ ≤ 9·10⁻⁵ (exact majorant sum; (94/120)^60 = 4.3·10⁻⁷, ratio ≤ √(94/121) < 0.9);
the n = N terms number < b and each is ≤ b^(−2.65): (N/2)ln(N/94) − 2.65L = 130.2 at L = 2760, increasing in L
(N ≥ L/ln 2 − 6 > 3970, ln(3970/94) = 3.7432). Additive errors: 2b^(−3.6)/(1 − b^(−1/300)) ≤ 4b^(−3.6). (10):
b·b^(0.55−2.65) + 4b^(−3.6) ≤ 2b^(−1.1). Checked. This is the point where the earlier routes failed (a per-step factor
over q steps); here only the a-priori bound R is inherited, never the error.

**§6.** Lemma Z (TL.1, hypotheses b = 2q, q ≥ 5 prime, any k; upper bound for 2k² < b) gives |ρ_d − 1| ≤ 12d²/b for
d ≤ 1080 and ρ_(d−2) ≤ 2 for d ≤ D = 9N ≤ 12.98·L ≤ 14L. With n = 2: the free set C has b − (2d − 2) letters; the
average over two distinct letters is (h(a)h(ab) − h(a(1 + b)))/((b − r)(b − r − 1)); the three frequencies are nonzero
mod 4 (b ≡ 2 mod 4); |h| ≤ r + 2 ≤ r + 3; 4(2d + 1)(2d + 2) ≤ 100d². Sum over 1081 ≤ d ≤ D: 3200D³/b² + 4b^(−3.6) < 1/b.
12·1080² = 13,996,800; 13,996,800 + 1 + 2b^(−0.1) < 14,000,000 (slack 3,198). Checked.

## Slips (none affects the theorem)

1. §6 "|h| ≤ r + 3": r + 2 suffices (b ≡ 2 mod 4 leaves two extra letters). "At most 16 modes": 12. Both generous.
2. §1 "To include smaller q with an absolute constant one can take a finite maximum": formally true (finitely many
   pairs (b, d) below e^2760) but the constant is neither computed nor bounded; the record must not read this as
   Conjecture TL2Q (a) with a known C for every q ≥ 5.
3. §8 is asymptotic only, and not effective at the theorem's threshold: its bracket 25·√(16/(n − 1) + 8n²/q²) is about
   1.59 at n = N ≈ 3970 (L = 2760); it falls below 1 only from N ≈ 10,000 (ln b ≈ 6,900). The text claims only
   "O(b^(−C)) as b → ∞", which its displayed bound gives; the energy identity E_h − E_(h−1) = 2^(h−1)Σ(m − m′)² and
   Σ I_h² ≤ E_n ≤ (b + 2^n)|S| are correct; the Λ factor 25(I + 2n)/q matches Lemma C's
   f_max(I + 2l + 1)/((f_min − 2l)(f_min − 2l − 1)) with f_min − 2l − 1 ≥ q/5. I did NOT check §8's bracket of Lemma C or its
   iteration in detail: §8 "stands on its own" only as an asymptotic sketch with an unstated, larger threshold. Not needed for (1).

## Saturation (attack point 1): exact counts (mine, `t*.txt`, `ratios_small.out`, `ratios26.out`)

My own depth-first counter (`tree.c`) reproduces the contributor's trees at b = 10, 14 and our recorded counts at b = 22
(depths 1–8, `W3/tl2q/tl_22_8.txt`, unit + even columns) exactly.

| b | d = 1 | d = 2 | d = 3 | d = q − 2 | d = q − 1 | d = q | max_d b·\|T/M − 1\| |
|---|---|---|---|---|---|---|---|
| 10 | −3.33 | −2.86 | −1.67 | −1.67 | −1.90 | −3.94 | 3.94 (d = 5) |
| 14 | −3.23 | −2.92 | −2.84 | −2.78 | −2.54 | −2.57 | 3.23 (d = 1) |
| 22 | −3.14 | −3.68 | −3.81 | −3.84 | −3.84 | −3.84 | 3.88 (d = 4) |
| 26 | −3.12 | −2.63 | −2.56 | (d = 7: −2.59) | not counted | not counted | 3.12 (d ≤ 7) |

b = 26 by my program to depth 7 only (equal to `W3/tl2q/tl_26_7.txt`, unit + even, at every depth); a full run to d = 13
(about 10^10 nodes) was started and stopped by me after two minutes to stay within the time box (`t26.txt` is its empty output).

(entries b·(T_d/M_d − 1)). At b = 22 the ratio is flat to 10⁻³ from d = 3 through saturation d = 11 (T_11 = 1,588,161,
M_11 = 1,923,610.3); b·|T_d/M_d − (b − 4)/(b − 1)| ≤ 0.74 at every d. **An O(1/b) error at saturation is what the data
show**: no growth at the last levels; the parity structure of TL.4 leaves no visible trace at d = q (it is the constant
−3/(b − 1) of the first digit, already present at d = 1). The theorem's constant 14,000,000 is a proof artefact; the
data suggest about 4.

## Tests (`identities.py`, output `identities.out`; exact where counts, floats with tolerance 10⁻⁹ for characters)

- (6): every odd a, n ≤ 3 at b = 10, 14, 22, 26 and n = 4 (a = 1, 3, 7, 15) at b = 10, 14: mean square 1/n!; a = 0 fails
  for n ≥ 2 (the built-in mutation).
- (4) and (5): 720 cases at b = 10, 14, n = 2, 3, |S| ∈ {2n, 2n + 1, 2n + 3} (saturation included): 0 failures.
- (7): 45 cases (b = 10, 14, 22; n ≤ 3; random A): 0 failures.
- (8): 13 exact cases (b = 10, 14; |A| + j + n ≤ q; random nonnegative ψ): equality in every case; `mut8.py`: 20 further cases equal, and a mutated normalisation ((K)_(2j) replaced by
  (K)_(2j−1)·(K − 2j)) differs in 20 of 20, so the check is not vacuous.
- §6 character formula and |h| ≤ r + 3: 80 cases, 0 failures.
- `consts.py` (`consts.out`): every inequality above, 0 failures.

## Inputs, and what was not checked

- Proposition W, Proposition TV, Theorem R's step (2), Lemma Z: recorded and refereed (TL.1–TL.3); I checked that each is
  used inside its hypotheses and in the form stated, not their proofs. The 2760 of the theorem is the threshold of the
  normalisation and of B_N, recomputed above; it is not Proposition TV's (77).
- §8 beyond the points above; the contributor's `check.py` and `reproduce.sh` (read, not run).
- What the threshold could be lowered to (not asked).

## The Lean files (read; not compiled by me)

Scan (rule 5): the only hits are the four `#print axioms` lines (`frequencies`, `mean_square`, `exchange`, `transfer`);
no `sorry`, `admit`, `axiom` declaration, `native_decide`, `unsafe`, `extern`, `implemented_by`, `elab`, `macro`, `syntax`,
`opaque`, `#eval`, `run_cmd`, `IO`, `initialize`.

- `Permanent.lean`: `frequencies` — for odd a, q, i ↦ a·(2q)^i mod 2^n is injective on i < n (the separation in (6)).
  `pair`, `factorial_sum`, `mean_square` — for ANY f: Fin n → Fin M → ℂ with orthogonal rows of squared norm M,
  Σ_x |symSum f x / n!|² = M^n/n!. The instantiation f_i(z) = e_H(a·b^i·z), its orthogonality, and hence (6) itself are
  written, not in Lean (the text says so).
- `Transfer.lean` (imports the contributed `Tree` of PR 158: `tree b j` = residues < b^j with the 2j zero-padded low digits
  of v², v³ distinct; `allowed b j A` = V_j(A)): `exchange` is (8) unnormalised, for any finite family Z of tuples;
  `balance` is (K)_n(K − n)_k = (K)_k(K − k)_n; `enlargement` the cardinality; `transfer` the cleared form of the step
  "ρ_j(A ∪ [z]) ≤ R for all z ∈ Z ⇒ normalised projection ≤ R·E_z ψ" used in (9). Matches the use.
- Not in Lean: (2) (cited), (4), (5), (7), B_n, the induction, §6, (1). It imports `Mathlib.Basic.Real.Basic`; whether
  that module exists in our Mathlib I did not check (the compile agent's item).

## What it changes (attack point 7)

P13, tail-law part at b = 2q: answered for ln b ≥ 2760 over the whole range 1 ≤ d ≤ q, saturation included, in the
shape of TL2Q (a) with an explicit but non-sharp constant. TL.2 (d ≤ b/16) and TL.3 (d ≤ 0.085·b) are superseded in range
and in error (O(1/b) instead of q^(−1/6), q^(−0.0158)) at the same threshold; TL.4's open (SPLIT) and TL.3's (B‴) are no
longer needed for the tail law. Not changed: Conjecture TL2Q for 5 ≤ q < e^2760/2 (no numbers there); the constant
(b − 4)/(b − 1) as a second term; other digit windows; existence of a nice number in any base.

## Rule breaches of my own

One look at the identity run's output before the due time I had noted (the run had finished; its marker was present).
My final process listing on ivory showed another session's command line (referee B's run on the M4); I read none of
referee B's files. Nothing of mine is running on ivory or on the M4 (checked at the end); eventeo not touched.
