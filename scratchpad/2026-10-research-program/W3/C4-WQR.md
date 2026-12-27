# C4WQR: conjecture 4, the window query that Theorem K really asks for

Marks: [P] proved here in writing, [L] read elsewhere (place named), [C] computed (file named, exhaustive or not),
[J] judgement. "OVC" = the Orthogonal Vectors conjecture, deterministic form, as in `W3/C4-REFUTE.md` §1 [L].

## State

Written 2026-12-27 between 05:47:38 and 06:00:08 UTC (clock times from `date -u`). Complete: items 1 to 4 of the
brief are answered below. Nothing of mine runs on any machine. Evidence in `W3/c4wqr/` (three scripts, three
outputs, all run on ivory under `timeout 20`, each under ten seconds). Refereed (`W3/C4-WQR-REFEREE.md`, files
`W3/c4wqr-ref/`, read in full); all five points accepted and repaired 2026-12-27, 06:15 to 06:17 UTC.

## Corrections after the referee (2026-12-27, from 06:15 UTC)

1. Chain of the verdict: "SMK_≥ ⇒ Theorem K's conclusion on every valid input" was unproved (Theorem K\* adds the
   term τ_b·b·2^b·M, not absorbed below the dense size). Now: conjecture 4 ⇒ SMK ⇒ Theorem K's conclusion on every
   valid input; SMK_≥ ⇒ Theorem K\*'s bound on every valid input ⇒ dense. Verdict, §4 and the dead-ends paragraph.
2. "Strictly smaller kernel" withdrawn (neither strictness nor "smaller" is proved; SMK_≥ implies the dense bound,
   so as a target for it it is not easier). New §4 paragraph "What is known about SMK_≥ against dense" [L, referee
   item 5]: padding gives dense ⇒ SMK_≥ above about (b·2^b)^(2−η); the rest is SM inputs below the dense size; SMK_≥
   is empty at small b.
3. Lemma P: gadget 2 is excluded by part (a) in the large-array form only when 20·C·(1 − 2δ₀) > 1 (moot: Lemma G).
4. §1: the proof of Theorem K uses the query sum AND the preprocessing sum; AWQ\* (dense inputs only) covers Theorem
   K's dense clause, not its bound on every valid input.
5. §5: `sm_decomp.py` tests the decomposition, not Theorem K\*'s algorithm; the referee's `W3/c4wqr-ref/kstar.py`
   runs that algorithm (band removal, boundary prefixes, Lemma U blocks) and agrees with the pinned join.

## Limits first

- Nothing here is a proof or a refutation of conjecture 4. Every algorithmic statement is in the word model of
  `W3/C4-PROVE.md` §1 (operation counts in writing; no RAM program, no `RunsWithin` proof), as Theorem K itself.
- Everything about OV is conditional on OVC and concerns reductions, i.e. methods; it bears on the routes, not
  on the truth of conjecture 4. The non-pointwise case of (K1) is covered only as far as Lemma R's extension
  (`W3/C4-REFUTE.md` §6.1 [L]) covers it.
- The new statement (SMK_≥, §4) is a special case of the pinned statement on a subfamily of inputs. Its first lemma
  (Theorem K\*) is a reduction TO it; **no lemma toward proving the bound of SMK_≥ itself was obtained.**
- Computations are at small parameters (gadgets d ≤ 4; decomposition b ≤ 20); they test steps, not asymptotics.

## Kill criterion and verdict

- **(K1) not met.** [P] The gadgets of C4.24 do not embed: every gadget prefix and every gadget suffix is dead
  (Lemma G). More: restricted to the join's own classes and masks, every pointwise reduction to the query is a
  pointwise reduction to the pinned join itself (Lemma T), so refuting WQ\* this way refutes conjecture 4 itself
  under OVC and needs, by Lemma R [L], all-pass rectangles of side 2^⌊d/2⌋ inside ONE class. For the amortised
  form, and for the large-array form, a padding/counting obstacle is proved (Lemma P): b < (2 + o(1))·log₂N/(1 − 2δ₀)
  and at least about 5C(1 − 2δ₀) OV coordinates per prefix digit, against b ≥ 40d in both C4.24 gadgets.
- **(K2) met for the amortised form, literally.** [P] The amortised WQ\* is equivalent to the pinned bound on dense
  inputs (M ≥ b²·4^b) (Proposition A). So Theorem K's dense clause, read in the post-Hölder amortised form, is a
  restatement. (A class-sensitive amortised budget, before Hölder, is not covered by Proposition A [L, referee item 2].)
- **A statement between conjecture 4 and the dense bound** [P]: SMK_≥, the pinned bound on range-free single-mask
  inputs whose two lists both have at least (b·2^b)^(1−2δ) entries (§4), about simpler inputs (one mask, no range, no
  disjointness). conjecture 4 ⇒ SMK ⇒ (Theorem K's conclusion on every valid input); SMK ⇒ SMK_≥ ⇒ (Theorem K\*'s
  bound on every valid input) ⇒ the dense bound; the per-query WQ\* ⇒ SMK. SMK_≥ cannot be refuted without refuting
  conjecture 4. It is NOT shown smaller or easier than the dense bound (it implies it); what it asks beyond the dense
  bound is the pinned bound on single-mask inputs below about (b·2^b)^(2−η) (§4, from the referee). Its first lemma
  here is Theorem K\* (the reduction) with Lemmas U, B; nothing toward its bound.
- **Recommendation [J]:** the continuation condition (a strictly smaller kernel with a first lemma toward it) is NOT
  met: no strictness is proved and no lemma toward SMK_≥'s bound exists. I read this as closing by (K2) in substance,
  with SMK_≥ recorded as the reworded item, not as a funded line (no method is in the record; `W3/C4-PROVE.md` §5
  [L] applies to it unchanged, since every route there already works inside one class). Paragraph at the end.

## 1. WQ\* exactly (item 1)

Notation of `W3/C4-PROVE.md` §1 [L]. Call a valid input **dense** if M ≥ b²·4^b. Alive x: D(x) duplicate-free,
H(x) its set; alive y: E(y) duplicate-free, G(y) its set. Classes: the alive prefixes of X grouped by the key
(H, x mod (b − 1)), each a sorted array A_c with key (H_c, r_c); K ≤ min(|X|, (b − 1)·2^b) classes.
Range of (i) for y: [x′(y), x″(y)) with x′(y) = ⌈(n_lo − y)/B⌉, x″(y) = ⌈(n_hi − y)/B⌉.

**The query set Q\*(X, Y)** of Theorem K's proof (`W3/C4-PROVE.md` §3.4, proof, [L], re-read): one query for each
pair (y, c) with y ∈ Y alive, H_c ∩ G(y) = ∅ and (r_c + y) mod (b − 1) ∈ R_b, namely
(b, F = H_c ∪ G(y), y, [x′(y), x″(y)), A_c). Its answer is {x ∈ A_c ∩ [x′, x″) : no digit of W(x, y) in F}.
[P] By Lemma 1.1 [L] the answer is {x ∈ A_c : `JoinPasses b x y`}, and the answers of Q\*(X, Y) partition
`joinOutput b X Y` (a passing pair (x, y) has x alive in exactly one class, y alive and compatible with it).
Note |F| = |H_c| + 2s ≤ 4s, and F is the forced-digit set of every pair it is used for.

**Per-query form WQ\*(δ₀, c, k₀).** One algorithm that, for every b and every class A_c of every dense valid input,
preprocesses A_c (given b and A_c only) at cost ≤ c·b^k₀·|A_c|^(2−δ₀) and answers every query of Q\*(X, Y) on A_c at
cost ≤ c·b^k₀·(1 + |A_c|^(1−δ₀) + out).
[P, padding] For b ≥ 1,048,937 every nonempty set of alive prefixes with one key is a class of a dense input (pad Y
with suffixes; padding suffixes only add queries) [C: `pad_threshold.txt`, scan of 2 ≤ b ≤ 4·10⁶; above 4·10⁶:
(s − 2)·ln b ≥ ((b − 26)/10)·ln b > b·ln 4 since ln b > 15]. So, at those b, WQ\* is WQ restricted to: arrays = alive
one-key sets (no size condition), alive compatible suffixes, the masks H_c ∪ G(y), the ranges of (i). [C] No dense
input exists at b < 1,048,752 (`pad_threshold.txt`): Theorem K's conclusion is vacuous below that base.

**Amortised form AWQ\*(δ₀, c, k₀).** One algorithm that, for every dense valid input (X, Y), outputs the answers of
all queries of Q\*(X, Y), each tagged by its query, at total cost ≤ c·b^k₀·(1 + (b·2^b)^δ₀·M^(2−δ₀) + Z).
**For its dense clause the proof of Theorem K needs only this form** [P, by reading it]: the per-query and
preprocessing bounds enter only through two sums, Σ_c |A_c|^(2−δ₀) and c·b^(k₀)·(|Y|·K + |Y|·Σ_c |A_c|^(1−δ₀) + Z),
which Hölder turns into the bound above; AWQ\* bounds the total, so it covers both. AWQ\* is defined on dense inputs
only: it gives Theorem K's clause "the pinned bound on inputs with M ≥ b²·4^b", not its bound on every valid input.

**Large-array form WQ\*_≥ [P, Lemma S].** Theorem K's proof goes through with WQ\* asked only for arrays with
|A_c| ≥ τ = (b·2^b)^(1−2δ₀) (δ₀ < 1/2): the smaller classes are tested pair by pair at cost
poly(b)·|Y|·K·τ ≤ poly(b)·M·(b·2^b)^(2−2δ₀) ≤ poly(b)·M^(2−δ₀) on dense inputs (b·2^b ≤ M^(1/2)). So the relevant
size promise is τ, not b²·4^b; the record's phrase "a query restricted to large arrays" (C4.24, limits) is right
only with this threshold, because the classes of a dense input can be small.

## 2. (K1): can the gadgets be embedded? (item 2)

**Lemma G [P].** Let s ≥ 3, B ≤ x < B + b^(s−3) (e = 1, so U/b = B). Then (xB)² and (xB + B − 1)² both lie in
[b^(4s), b^(4s) + b^(4s−2)), so `commonTop` of the squares begins 1, 0, 0 and x is dead.
*Proof.* x = B + t, 0 ≤ t < b^(s−3). (xB)² ≥ B⁴ = b^(4s); (xB + B − 1)² < ((x+1)B)² = B⁴ + 2(t+1)B³ + (t+1)²B²
≤ b^(4s) + 2b^(4s−3) + b^(4s−6) < b^(4s) + b^(4s−2) (b ≥ 3). Both have length 4s + 1, digit 1 at 4s, 0 at 4s−1, 4s−2. ∎
Gadget 1 of C4.24: x = B + P + F₀ with P + F₀ < b^(s−2d−1) ≤ b^(s−3) [L, NOTES §1]; gadget 2: x = B + 1 + E with
E < b^(h+d), h + d = 3d + 5 ≤ s − 3 [L, NOTES §2]. **Every gadget prefix is dead.** Every gadget suffix is dead
(gadget 1: n ≡ c mod b^(2d+2), c² < b, two zero square digits; gadget 2: y = b, y² = b²) [L, CHECK-A §2, §3,
CHECK-B]. [C] `gadgets_dead.txt`: gadget 1, d = 1, 2, 3; gadget 2, d = 1 to 4, every prefix and suffix, pinned
`D_list`/`E_list`: 0 alive of 50 prefixes and 0 of 18 suffixes, D(x) begins 1, 0, 0, 0, 0, 0 throughout. So the
arrays are not classes and the queries are not in Q\*, for each restriction separately and together.
Any modification keeping x ∈ [B, B + b^(s−3)) (the sparse-prefix device of both gadgets and of C4.1) stays dead.

**Lemma T (transfer) [P].** Let u ↦ x(u), v ↦ y(v) on {0,1}^d be a pointwise decision reduction from OV to
per-query WQ\* (or WQ\*_≥): for every instance U, V, preprocess the array {x(u) : u ∈ U}, which must be a class, ask
the queries of y(v), v ∈ V, which must lie in Q\*, and answer "orthogonal pair exists" iff some answer is nonempty.
Then `JoinPasses b x(u) y(v)` ⟺ ⟨u, v⟩ = 0 for all u, v.
*Proof.* Correctness on the singleton instances U = {u}, V = {v}, and §1: the answer is the set of passing x. ∎
*Consequences.* (a) The same maps, fed to a program for the pinned conjecture on X = x(U), Y = y(V) with a clock at
C·b^k·(1 + N^(2−δ)), decide OV; with b ≤ poly(d) this refutes conjecture 4 itself under OVC. So a pointwise
refutation of WQ\* (any restriction to the join's classes and masks) IS a pointwise refutation of conjecture 4,
which the record does not have (C4.4, C4.22 [L]). (b) By Lemma R [L] the image contains a rectangle of
2^⌊d/2⌋ × 2^⌈d/2⌉ valid entries, all in ONE prefix class, on which every pair passes: a positive answer to (Q)
inside one class. (c) Conversely, a pointwise refutation of conjecture 4 whose prefixes fall into at most N^(1−ε)
classes refutes WQ\* (sum the per-query bounds). The gadgets of C4.24 escape Lemma T only because their masks are
not forced-digit sets; that freedom is exactly what WQ\* removes.

**Lemma P (padding and counting obstacle) [P].** (a) A reduction that calls an algorithm for AWQ\* (or the pinned
bound on dense inputs) must write an input with M ≥ b²·4^b entries; for total time O(N^(2−ε)) it needs
4^b < N², i.e. b < log₂N. The same for WQ\*_≥: the array has ≥ (b·2^b)^(1−2δ₀) entries, so
b < (2 + o(1))·log₂N/(1 − 2δ₀). (b) A pointwise reduction is injective (Lemma R [L]), so 2^d ≤ U = b^(s+e) and
d ≤ ((b + 8)/10)·log₂b. With d = ⌈C·log₂N⌉ and (a): log₂b ≥ 5C(1 − 2δ₀)(1 − o(1)) and the d coordinates sit on
s + e ≤ (b + 8)/10 prefix digits, at least 5C(1 − 2δ₀)(1 − o(1)) per digit (10C per digit for AWQ\*).
Both C4.24 gadgets (b = 3c² + 9 ≈ 300d², b = 40d + 102) and C4.1 (b = Θ(d²)) have b > d ≥ C·log₂N: excluded by
(a) for AWQ\* when C ≥ 1; for WQ\*_≥, gadget 2 is excluded by (a) only when 20·C·(1 − 2δ₀) > 1 (corrected after the
referee; moot, since Lemma G kills both gadgets anyway).
"More than one coordinate per digit" is necessary, not shown sufficient; no such gadget is known [J].

**Verdict on (K1) [P + J]:** per-query form: not refuted; any pointwise refutation is one of conjecture 4 itself.
Amortised form: not refuted; any refutation is a refutation of the pinned bound on dense inputs (§3), and any
OV reduction to it has b < log₂N with ≥ 10C coordinates per digit. No partial embedding (per-query only) found.

## 3. (K2): is the remaining statement circular? (item 3)

Let **dense(δ)** be the pinned statement restricted to dense inputs: one program, C, k, listing `joinOutput` at
cost C·b^k·(1 + M^(2−δ) + Z) for every b and every valid input with M ≥ b²·4^b.

**Proposition A [P].** AWQ\*(δ₀) ⇒ dense(δ₀/2), and dense(δ) ⇒ AWQ\*(δ). Hence AWQ\* ⟺ dense (as existential
statements in the exponent).
*Proof.* ⇒: Theorem K's proof [L]: forming the classes costs poly(b)·M; the answers listed are `joinOutput` (§1);
(b·2^b)^δ₀ ≤ M^(δ₀/2). ⇐: run the pinned program on (X, Y) (valid and dense): cost C·b^k·(1 + M^(2−δ) + Z). Tag each
output pair (x, y) with (key of x, y): poly(b) each; sort by tag: poly(b)·Z (log Z ≤ 2·b·log₂b). Every passing pair
lies in exactly one answer and every answer element is a passing pair (§1). Total ≤ c·b^k′·(1 + M^(2−δ) + Z) ≤
c·b^k′·(1 + (b·2^b)^δ·M^(2−δ) + Z). ∎
This extends Corollary 3.3 of `W3/C4-PROVE.md` [L] from complete lists to every dense input, and without the
two leads it used. **So Theorem K's dense clause, read as "AWQ\* ⇒ dense", is a restatement.**

**What Theorem K still buys [P].** (1) Its per-query form is a data-structure statement STRONGER than dense (it
implies AWQ\*; it is online and sublinear per query, and it is not known to follow from conjecture 4: one suffix
against a class is an input of size |A_c| whose pinned budget is |A_c|^(2−δ), not |A_c|^(1−δ)). It is a sufficient
condition, not a kernel. (2) Its proof contains a genuine reduction, between subfamilies of inputs, which survives
the circularity: §4.

## 4. A statement between conjecture 4 and the dense bound (item 4)

**Definitions.** A valid input (X, Y) is **single-mask (SM)** if there are H ∩ G = ∅ and r₁, r₂ with
(r₁ + r₂) mod (b − 1) ∈ R_b such that every x ∈ X is alive with set D(x) = H, x ≡ r₁, and every y ∈ Y is alive with
set E(y) = G, y ≡ r₂ (mod b − 1). It is **range-free** if moreover every pair satisfies (i). On a range-free SM
input every pair satisfies (i), (ii), (iii), every pair has the same forced set F = H ∪ G, and (Lemma 1.1 [L]) a pair
passes iff no digit of W(x, y) is in F: only the window remains, against one fixed mask.

**SMK_≥(δ)** (0 < δ < 1/2): there are a program and C, k such that for every b ≥ 2 and every range-free SM input with
min(|X|, |Y|) ≥ τ_b = (b·2^b)^(1−2δ), the program lists the pairs whose window avoids F at cost
C·b^k·(1 + M^(2−δ) + Z). (SMK: the same without the size condition.)

**Lemma N [P].** conjecture 4 with δ ⇒ SMK(δ) ⇒ SMK_≥(δ). (Range-free SM inputs are valid inputs; on them the
output is `joinOutput`.) So SMK_≥ cannot be refuted, under OVC or otherwise, without refuting conjecture 4.

**Lemma B (range removal) [P].** For every b and y < B, x′(y) ∈ {⌈n_lo/B⌉ − 1, ⌈n_lo/B⌉} and
x″(y) ∈ {⌈n_hi/B⌉ − 1, ⌈n_hi/B⌉} ((n_lo − y)/B ranges over a half-open interval of length 1). So outside the band
{x : n_lo ≤ xB, xB + B − 1 < n_hi} at most two prefixes satisfy (i) with some y; all others satisfy it with none.
[C] `sm_decomp.txt`: at most two distinct values of each end over all y, b = 7 to 10, 12 to 14, 17, 18, 20.

**Lemma U (unbalanced form) [P].** SMK_≥(δ) gives a program that lists every range-free SM input with both sides
≥ τ_b at cost C₁·b^k₁·(1 + q + q·p^(1−δ) + Z), p = min(|X|, |Y|), q = max. *Proof.* Cut the longer list into
⌊q/p⌋ blocks of sizes in [p, 2p) (sublists of a range-free SM input are range-free SM with the same H, G, r₁, r₂, and
both sides stay ≥ τ_b); each block costs C·b^k·(1 + (2p)^(2−δ) + Z_j) plus poly(b)·p for copying; sum over ≤ q/p
blocks. ∎

**Theorem K\* [P].** If SMK_≥(δ) holds (δ < 1/2), then `joinOutput` is listed for every valid input at cost
C′·b^k′·(1 + (b·2^b)^δ·M^(2−δ) + τ_b·b·2^b·M + Z), and on every dense input at cost C″·b^k″·(1 + M^(2−δ/2) + Z).
That is Theorem K's dense clause from SMK_≥; Theorem K's bound on every valid input is NOT obtained from SMK_≥
(the extra term is not absorbed below the dense size; referee, error 1).
*Proof.* Compute D, E (poly(b) each), drop dead entries, sort both sides into classes by key: K_X prefix classes,
K_Y suffix classes, each ≤ min(list size, (b − 1)·2^b). Remove by Lemma B the prefixes outside the band and test
the ≤ 2 boundary prefixes against all of Y: poly(b)·|Y|. For each suffix class c′ and each prefix class c with
H_c ∩ G_c′ = ∅ and compatible residues (cost poly(b)·K_X·K_Y ≤ poly(b)·K_X^δ·|X|^(1−δ)·|Y|): the pair of classes
(band part) is a range-free SM input with sizes p ≤ q. If p < τ_b test all pairs: poly(b)·τ_b·q. Else Lemma U:
C₁·b^k₁·(1 + q + q·p^(1−δ) + Z_cc′). Sums over class pairs: Σ q ≤ K_Y·|X| + K_X·|Y|; Σ q·p^(1−δ) ≤
|Y|·Σ_c |A_c|^(1−δ) + |X|·Σ_c′ |Y_c′|^(1−δ) ≤ (K_X^δ + K_Y^δ)·M^(2−δ) (Hölder); K_Y·|X| ≤ K_Y^δ·|Y|^(1−δ)·|X|. So all
terms except τ_b·Σq are ≤ poly(b)·(1 + (b·2^b)^δ·M^(2−δ) + Z). On a dense input, b·2^b ≤ M^(1/2), so
τ_b·Σq ≤ 2·(b·2^b)^(2−2δ)·M ≤ 2·M^(2−δ) and (b·2^b)^δ·M^(2−δ) ≤ M^(2−δ/2). ∎
(Below the dense size the term τ_b·Σq is not absorbed; with SMK in place of SMK_≥ it disappears and the bound is
exactly Theorem K's conclusion, C′·b^k′·(1 + (b·2^b)^δ·M^(2−δ) + Z), on every valid input.)

**Also [P].** WQ\*(δ₀) ⇒ SMK(δ₀) at b ≥ 1,048,937 (§1, padding: preprocess X, ask each y with F = H ∪ G and the
full range: cost |X|^(2−δ₀) + |Y|·(1 + |X|^(1−δ₀)) + Z ≤ 3·M^(2−δ₀) + Z); at the finitely many smaller bases the lists
are bounded and the trivial join meets SMK with a (huge) constant (the referee sharpens the threshold to every b with
a dense input, by padding X). So: **conjecture 4 ⇒ SMK ⇒ (Theorem K's conclusion on every valid input); WQ\* ⇒ SMK ⇒
SMK_≥ ⇒ (Theorem K\*'s bound on every valid input) ⇒ dense ⟺ AWQ\*.** Not known: SMK_≥ ⇒ conjecture 4 (regime (iii)
of `W3/C4-PROVE.md` §2 stays); dense ⇒ SMK_≥, in either direction of proof.

**What is known about SMK_≥ against dense [L, referee item 5, its proofs read, not re-derived].** (a) Padding Y with
dead suffixes (multiples of b²) gives dense(δ′) ⇒ SMK_≥ on SM inputs with M ≥ (b·2^b)^(2−η), 2 − η = (8 − 4δ′)/(4 − δ′).
(b) No black-box use of a dense program reaches the inputs below that size (a call writes ≥ (b·2^b)² cells), so
SMK_≥ ⟺ dense ∧ (SMK_≥ on τ_b ≤ M < (b·2^b)^(2−η)); the second conjunct, the pinned bound on single-mask inputs below
the dense size, is SMK_≥'s whole content beyond dense. (c) SMK_≥ is empty at small b: both sides of an SM input lie in
one residue class mod b − 1, so min side ≤ ⌈B/(b − 1)⌉ < τ_b up to b = 646, 366, 86, 26, 16 for δ = 0.05, 0.1, 0.25,
0.4, 0.45 (`W3/c4wqr-ref/vacuity.txt`); the uniform-digit model [J] puts one-key classes far above τ_b at the dense
bases, with no proved lower bound. So SMK_≥ is neither shown equivalent to dense nor shown smaller or easier.

[C] `sm_decomp.txt` (exhaustive on complete lists, pinned `join_passes`): the class-pair decomposition, the
compatibility test and the single mask F = H ∪ G per class pair reproduce `joinOutput` exactly at b = 7, 8, 9, 10,
12, 13, 14, 17, 18, 20 (Z = 0, 1, 1, 13, 5, 23, 27, 106, 136, 1,784, equal to the table of `W3/C4-PROVE.md` §3.3);
largest |F| = 8 = 4s at s = 2. This tests the decomposition with (i) checked pair by pair, NOT the algorithm of
Theorem K\* as written; that algorithm (band removal, boundary prefixes, Lemma U blocks) is run by the referee's
`W3/c4wqr-ref/kstar.py` (`kstar_full.txt`, `kstar_sub24.txt`): equal to the pinned join at nine bases ≤ 20 and on a
3,000 × 576 input at b = 24 [L]. At these bases one-key classes have ≤ 3 entries, so the size steps are tested only
as bookkeeping.

**Hard instances [P + J].** [P] SMK_≥ is a subfamily (one mask; (i), (ii), (iii) promised; both sides exponentially
large); it is necessary for conjecture 4 (Lemma N) and sufficient for the dense bound (Theorem K\*). [J] It is not
empty of hard instances: the rectangles of Lemma W (`W3/C4-PROVE.md` §4 [L])
contain, by pigeonhole on keys, SM sublists with Z = 0 on which pair-by-pair methods pay |X|·|Y| — provided enough
alive entries remain, which is unproved there (§4.3 [J] of that report).

**Lemma T′ [P].** Lemma T holds for SMK_≥ in place of WQ\* for pointwise reductions that pad each instance to the size
τ_b and decide by "some pair (x(u), y(v)) is listed": correctness on singleton instances again gives
`JoinPasses b x(u) y(v)` ⟺ ⟨u, v⟩ = 0, and all x(u) (all y(v)) share one key. With Lemma P (a) (the input has both
sides ≥ τ_b ≥ 2^((1−2δ)b), so b ≤ (2 + o(1))·log₂N/(1 − 2δ) and d ≥ C(1 − 2δ)·b/2·(1 − o(1))), Lemma R [L] then gives
an all-pass rectangle inside ONE key-class pair of side 2^⌊d/2⌋ ≥ 2^(C(1−2δ)b/4 − 1): exponential in b.

**First place where I expect it to fail [J].** Not by pointwise OV gadgets: by Lemma T′ they need all-pass
single-mask rectangles of side exponential in b, while the independent-window model (`W3/C4-REFUTE.md` §6.1 [L, J there]) allows side about
3.9·ln b, and the algebraic families of the record are dead or control only top digits (§5.3 there [L]). If it
fails, I expect the failure in the window itself on SM inputs built from smooth prefixes (b^h | x), where for fixed y
the window is the top s digits of an affine progression in x/b^h modulo b^(s+g) (`W3/C4-PROVE.md` §4.2 Corollary
[L]): listing the x whose progression value avoids a digit set is a modular-affine range query, the place where a
lower bound (or an OV embedding with more than one coordinate per digit) would live.

**Tests that could kill it.** (1) Circularity: a proof that dense ⇒ SMK_≥ below (b·2^b)^(2−η), not by padding
(then SMK_≥ is a restatement too).
(2) Hardness: a single-mask all-pass rectangle with sides ≥ 2^(c·b) at infinitely many b (necessary for any pointwise
OV refutation, Lemma T (b)); at small b, an exhaustive search for the largest all-pass rectangle inside one key-class
pair, compared with the unrestricted maxima of C4.5 [L], would show how fast the single-mask maximum grows (not run).

## 5. Computations (all ivory, `nice -n 19`, `timeout 20`, 1.5 GB cap; load read before each, below 0.5)

- `W3/c4wqr/gadgets_dead.py` → `gadgets_dead.txt`: own transcription of both C4.24 gadgets (from NOTES.md formulas),
  pinned `D_list`, `E_list` of `W3/c4a/pinned.py`; exhaustive over {0,1}^d for d ≤ 3 (gadget 1), d ≤ 4 (gadget 2).
- `W3/c4wqr/sm_decomp.py` → `sm_decomp.txt`: exhaustive on complete lists at ten bases ≤ 20 against pinned
  `join_passes` (§4); the decomposition only, not Theorem K\*'s algorithm (see the referee's `kstar.py`).
- `W3/c4wqr/pad_threshold.py` → `pad_threshold.txt`: thresholds b at which U(1 − 1/b), resp. B, reach b²·4^b, scan
  2 ≤ b ≤ 4·10⁶ in floating-point logs (smallest |log-margin| 0.034, far above rounding).

## Paragraph for the dead-ends file

"C4.3's window query WQ, after C4.24: restricted to what Theorem K's proof issues (classes of valid dense inputs,
alive compatible suffixes, masks H_c ∪ G(y), ranges of (i)), the gadgets of C4.24 do not embed (every gadget entry is
dead), and every pointwise OV reduction to the restricted query is one to conjecture 4 itself (`W3/C4-WQR.md`,
Lemmas G, T). In the amortised form, all that Theorem K's dense clause needs, the query is equivalent to the pinned
bound on inputs with M ≥ b²·4^b (Proposition A): that clause so read is a restatement. Its proof does contain a
reduction: the dense bound follows from the pinned bound on range-free single-mask inputs with both sides
≥ (b·2^b)^(1−2δ) (SMK_≥, Theorem K\*), which conjecture 4 implies. SMK_≥ is not shown smaller or easier than the
dense bound: beyond what padding gives, it asks the pinned bound on single-mask inputs below the dense size. No lemma
toward SMK_≥'s bound exists. The item is reworded to SMK_≥ and not funded."

## What was read, what was not

Read in full: the brief; `TOOLS/IVORY-RULES.md`; `W3/C4-PROVE.md`; C4.24's `NOTES.md`; `CHECK-A.md`, `CHECK-B.md` of
pull request 170; the EXPERIMENTS entries C4.1, C4.4, C4.22, C4.24; `W3/C4-REFUTE.md` §§0 to 2 and §6.1; `W3/C4-QD.md`
§§0 to 3; the pinned `conj4` text (`Statements.lean` lines 100 to 122, the copy in the public working copy's
`F6FULL/` audit folder, read only). Not read: `W3/BRIEF-C4QD.md` beyond its lines naming the pinned statement;
`W3/C4-QD-REFEREE.md`; `W3/C4-REFUTE.md` §§3 to 9 except §6.1; C4.5's reports (Proposition E, the sampler, and the
all-pass maxima are cited from the EXPERIMENTS entries only); C4.1's notes; the Lean file and `check.py` of C4.24
(not run, per the rules); the size-bound line C4.5 to C4.31 beyond its titles.

## Slips

None known. No rule breach known to me; no agents started; nothing under /tmp; nothing left running.
