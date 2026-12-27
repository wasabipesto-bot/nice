# N9: the sparse comparison at b = 2ℓ (what the consumers need from the bridge, and a route)

Report of brief `Z12/BRIEF-N9.md`. Working files `Z12/n9/` (`parity_bias.py` → `parity_bias.out`, `checks.py` →
`gauss.out`, `bias.out`, `spread.out`). One agent, alone. Labels: [P] proved here, [C] computed here (program and
range), [L] read as text elsewhere, not re-proved, [J] judgement. No source text of the outside package or of the
port is in this file: declaration names, single quoted statements, words. Throughout b = 2ℓ, ℓ an odd prime,
ℓ ≢ 3 (mod 5) (the family F₂ of N10); H = `height` = ⌊e^(C₀b)⌋; G = `guard` = ⌊3η·rootLen b⌋, rootLen b = ⌊(b+3)/5⌋;
Θ = the port's `spectrum p b` = {u/q : 0 ≤ u < q ≤ H, gcd(u, q) = 1, gcd(q, b) = 1}; e(x) = exp(2πix).

## State and next step

- 23:54 UTC (`date -u`): file created; brief, `TOOLS/IVORY-RULES.md`, rules of `W3/BRIEF.md`, N6 and its referee read.
- 00:09 UTC (`date -u`): read N10 and the Lean statements listed in §5; `n9/parity_bias.py` run (timeout 20, < 1 s).
- 00:10 UTC (`date -u`): `n9/checks.py` parts `gauss`, `bias`, `spread` run on ivory one at a time (nice 19, ionice,
  ulimit, timeout 20; load 0.16–0.33; each under 20 s). No process of mine left (`ps` read).
- 00:13 UTC (`date -u`): §0–§6 written and checked against the outputs; final `ps`: no process of mine.
- 03:09 UTC (`date -u`), present state: N9 refereed (`Z12/N9-REFEREE.md`, repairs applied); Lemma S_avg examined in
  `Z12/N11-ODD-FAMILY.md` (refereed in `Z12/N11-REFEREE.md`): it is a worst-case digit statement and route R is recorded
  as blocked by it (N11 §1.3); restricting to odd n does not remove it (N11 §3–§4). No further step on this report.
- Nothing of mine runs anywhere. The M4 and eventeo were not used.

## 0. Result in brief (limits first)

- **Nothing about the existence of nice numbers at b = 2ℓ is proved or claimed.** No Lean written or compiled.
  Refereed once (`Z12/N9-REFEREE.md`): N9.1, N9.2, lead (i) confirmed; N9.3–N9.5 confirmed after repair (applied).
- **What may be said (the referee's §F, adopted).** (1) `BridgeInput p (density p)` over F₂ (port spectrum) is false
  for every p with C₀ > 0, 0 < η ≤ 1/20, and every ρ ≥ 0, and so is `SparseEstimate`; this does not contradict the
  compiled theorems at prime powers. N10's conditional statement is therefore vacuous as written. (2) **Corrected
  conditional statement (on paper, not compiled):** IF CommonSparse(p) holds over F₂ for every p with C₀ = 100000001
  and 0 < η ≤ 1/20 (or all small η), THEN there is a B (≥ 2^120000, not effective) such that every b ∈ F₂ with b ≥ B
  has a nice number, given Z12.9–Z12.11 at their levels, with `near_bound`, `common_of_split`, `common_of_character`
  (and the producers' `SparseComparison` type) restated for the common class; those proofs go through verbatim since
  every branch already has one χ off T ∪ S [P]. Here **CommonSparse(p)**: ∃ ρ > 0, ∃ N, ∀ b ∈ F₂ with b ≥ N, ∀ χ with
  `Phased χ`, ∀ T ⊆ Fin b with |T| ≤ ρb, ∀ f bounded by 1 with f i = χ for all i ∉ T: ‖functional p b (wordProduct f)‖
  ≤ e^(−100b). *Remark:* the variant with budget e^(−c₁b), c₁ > ln 3, also suffices (3^b·e^(−c₁b); c = min(c_far, 1,
  c₁ − ln 3)) [P]. **BridgeInput_common(p, ρ)**: as `BridgeInput` over F₂, with `FewMasks` replaced by "cap, and one β
  with f i = betaAL β for every i ∉ I (|I| ≤ ρb)", the same β for f and g. BridgeInput_common ⇒ CommonSparse needs
  `sparse_band`, `two_bands`, `sparse_of_bridge` restated with "common β" [J]. (3) CommonSparse is open, not shown false.
- **Prop N9.1 [P]: `BridgeInput` and `SparseEstimate`, with the port's spectrum (denominators coprime to b), are
  FALSE on F₂**, for every C₀ > 0 and every 0 < η ≤ 1/20, every ρ ≥ 0. The witness uses no exceptional position:
  the masks f_i(d) = e(−d·b^i/2^(G+2)) (one phased character per position, a different phase at each position)
  make the actual word equal e(−n²/2^(G+2)), whose average over the band is a 2-adic Gauss sum of modulus
  2^(−(G+1)/2)·(1 + o(1)); the coprime projection of the same word is below H^(−70). So the gap is 2^(−(G+1)/2)·|band|,
  against the budget e^(−101b)·|A_b|. This is stronger than N6.2/N6.2′ (which killed the bridge's DESIGN): the
  STATEMENT the bridge proves is false at b = 2ℓ, and it is a real 2-adic main-term correlation (lead (ii) of the
  brief, confirmed), not an artefact of the proof. **Consequence: the hypothesis of N10's conditional statement
  (`BridgeInput` over F₂) is false**, so that statement is vacuous as written; it must be re-based on the consumer's
  need (N9.2), which N10's chain supports unchanged [J: N10 §4's other inputs do not involve the sparse step].
- **Prop N9.2 [P] (what the consumer takes): the weakest need is "CommonSparse": the same comparison only for masks
  that equal ONE common phased character χ off a set of at most ρb positions, with budget e^(−(ln 3 + c)·b) for some
  c > 0** (in place of e^(−100b), resp. e^(−101b)·|A_b| per band). It is strictly weaker than `SparseEstimate` (and
  than `BridgeInput`): the only caller, `near_bound` (via `common_of_split` ← `common_of_character`), feeds
  `SparseComparison` masks of the form "χ off T ∪ S". N9.1's witness is NOT of this form. CommonSparse is NOT shown
  false; no corrected main term is needed for it on the evidence of §3.3 [C, J].
- **Lead (i) decided [P]:** route (β) as stated (decay of the digit word's coefficient at frequencies with
  2^(a+1) ∣ q) is impossible: even inside the consumer's class one exceptional position with mask (−1)^d at the
  bottom of the middle window makes the middle word exactly e(y/2), coefficient 1 at 1/2 (§2.2). What survives is a
  decay bound for the FULL inner word (low guard positions included), which is the open Lemma S_avg below.
- **Design (route R, §3):** keep the spectrum, the kernel, `compareAt`, `PermutationEstimate` and `MainEvaluation`
  unchanged (no new main term); restate `SparseEstimate` and `BridgeInput` for the consumer's class (common β);
  split the small frequencies into cleared ones (v₂(q) ≤ a: the package's restoration works, Θ keeps its spacing, so
  N6.2′ does not arise) and 2-adic ones (v₂(q) > a: the projected word's coefficient is ≤ 2H^(−38)·|Low·High| [P], so only the
  actual word's coefficient must be small, in L¹ over those k).
- **Proved [P]:** N9.1, N9.2, N9.3 (cleared frequencies restore with coprime Θ), N9.4 (the projected coefficient at
  2-adic frequencies), N9.5 (pairing bound for the actual coefficient). **Open (exact, §3.4): Lemma S_avg** (L¹ over
  the 2-adic small frequencies of the inner word's coefficient ≤ H^(−25), common β off ≤ ρb positions). Its worst-case
  form needs many large base-b digits of every ℓ^f·c (c odd < 2^f) [J: a digit problem of Stewart type, no
  linear-count result known to me]; [WITHDRAWN, see `Z12/N11-ODD-FAMILY.md` §1.1: S_avg is equivalent to the worst
  case up to b⁶H³, so no averaged form is weaker; route R is blocked by the digit statement.] **Refuted:** route (β) as stated;
  `BridgeInput`/`SparseEstimate` on F₂ (N9.1). Restating `Rows.near` with the package's own precision for 2-adic k
  needs |coefficient| ≤ H^(−28); with the needed count of good positions this is [J] plausible but unproved (blocked: N11 §1.3).

## 1. What the consumers take [L, read in the archive; port differences from N6's referee and N10]

**The statement.** `BridgeInput p ρ`: ∃ N, ∀ b in the family, N ≤ b, ∀ m ∈ A_b, ∀ masks f, g with `FewMasks` (cap
1; all positions outside a set I of at most ρb positions carry a phased mask `betaAL β_i`, β_i free per position):
‖Σ_{n ∈ band b (len b m²)} compareAt(f, g, n)‖ ≤ e^(−101b)·|A_b|. `compareAt` = (word of n² under f)·(word of n³
under g) − `projectedAL`(n²)·`projectedAL`(n³), where `projectedAL Θ b G M f` keeps the low G and high G digits
exact and replaces the middle M = len − 2G digits by `projectAJ`: y ↦ Σ_{θ∈Θ} e(θy)·(1/V)Σ_{y'<V} F(y')e(−θy'),
V = b^M (a Fourier truncation to Θ, not an orthogonal projection).

**The chain upward.** `sparse_band` (via `shifted_band`, `normalize_words`, `compare_formula`, and the
conjugate-adjoint split `projection_split`) turns the per-band bound into ‖Σ_band (word − `projectedProduct`)‖ ≤
e^(−101b)|A_b|; `two_bands` adds the two bands; `sparse_of_bridge` divides by |A_b| and absorbs 2 ≤ e^b:
`SparseEstimate p ρ` = ∃ N, ∀ b, `SparseComparison (functional p b) Phased ρ`, i.e. ‖functional(wordProduct F)‖ ≤
e^(−100b) for all F phased (each position its own ξ, β) off ≤ ρb positions. `functional p b` = (Σ_{n∈A} F(word n) −
Σ_{n∈A} Σ_z weight(n,z)·F(rewritten n z))/|A_b|, `weight` = `kernel` at the actual cores: (Σ_{u,v ∈ fractions}
cos 2π(θ_u(y₁−z₁) + θ_v(y₂−z₂)))/b^(W₂+W₃).

**The only consumer of `SparseEstimate`** in the closure: `common_of_character` (also `discrepancy_of_original`
and `of_product_estimates`, both by the same call) → `common_of_split` → `near_bound`. In `near_bound` the common mask
u = χ + 2w (χ phased, the SAME χ at every position: it comes from `near_decomposition` of one common mask) is expanded
into 2^b branches; branch S (positions in S get w) is sent to `SparseComparison` when |S| ≤ ρb/2, with exceptional
set T ∪ S, and the masks off T ∪ S are all χ; branches with |S| > ρb/2 go to `ManySmall` at rate 100. The result
3^b·e^(−100b) ≤ e^(−98b) feeds `CommonMask` at rate c = min(c_far, 1) ≤ 1, and `CommonEstimate` only needs some c > 0.

**How the subtracted main term is evaluated downstream.** Not through the bridge: `Discrepancy` compares actual
with `projected` (the kernel model) per target; `MainEvaluation` (= `main_of_parts`: `PermutationEstimate` per n, and
`ExteriorEstimate`) evaluates the model's `value` against `mainTerm`. The kernel uses the same `fractions`, so ANY
change of spectrum changes `PermutationEstimate` (whose proof uses the spacing at positions kℓ, N6 referee §B).

**Prop N9.2 [P] (the weakest need).** Define CommonSparse(p, ρ, c₁): ∃ N, ∀ b ∈ F₂ with b ≥ N, ∀ χ phased (χ(d) =
ξ·e(βd), |ξ| = 1), ∀ T with |T| ≤ ρb, ∀ masks F bounded by 1 with F_i = χ for i ∉ T: |functional_{p,b}(wordProduct F)|
≤ e^(−c₁b). If CommonSparse(p, ρ, c₁) holds with c₁ > ln 3, then (with the F₂ versions of `FarEstimate`,
`ManyEstimates`) `CommonEstimate p` holds with c = min(c_far, 1, c₁ − ln 3) > 0.
*Proof.* Rerun `near_bound` with the bound of each sparse branch replaced by e^(−c₁b): branches with |S| ≤ ρb/2 are
exactly of CommonSparse's form (masks χ off T ∪ S, |T ∪ S| ≤ ρb); the others are ≤ e^(−100b) by `ManySmall`. The
expansion has total weight Σ_S 2^|S| = 3^b, so ‖D‖ ≤ 3^b·max(e^(−c₁b), e^(−100b)) = e^(−(c₁ − ln 3)b) for c₁ ≤ 100.
`common_of_split` then gives `CommonMask` at rate min(c_far, 1, c₁ − ln 3). Nothing else in the chain reads the
sparse estimate. ∎ (Read: `near_bound`, `common_of_split`, `common_of_character`, `discrepancy_of_products`.)
- Weaker than `SparseEstimate` in two ways: one common character (not one per position) and budget e^(−1.1b) (not
  e^(−100b)); finer, the entropy of |S| ≤ ρb/2 would allow e^(−(H₂(ρ/2)+ρ)b)·e^(−cb) [J, not needed].
- In the bridge's terms (unnormalised, per band): ‖Σ_band compareAt(f, g, n)‖ ≤ e^(−(c₁+1)b)|A_b| for f, g with a
  COMMON β off I, J (`normalize_words` removes the ξ's into c; the off-set masks stay `betaAL β` with the same β when
  the F_i are equal [L: its statement; `remove_phase`'s body not read]). Call this BridgeInput_common.
- The spectrum is untouched by N9.2: `compareAt`, the kernel and the downstream evaluation stay as they are.

## 2. Why the bridge fails, and what is forced

### 2.1 Prop N9.1 [P]: the mask-by-mask statements are false on F₂

**Statement.** Let C₀ > 0, 0 < η ≤ 1/20, ρ ≥ 0. There is b₀ such that for every b ∈ F₂ with b ≥ b₀ there are m ∈ A_b
and masks f, g with `FewMasks` (I = J = ∅) such that ‖Σ_{n∈band} compareAt(f, g, n)‖ ≥ (1/4)·2^(−(G+1)/2)·|A_b| >
e^(−101b)|A_b|; and phased masks F (T = ∅) with |functional(wordProduct F)| ≥ (1/2)·2^(−(G+1)/2) > e^(−100b). Hence
`BridgeInput p ρ` and `SparseEstimate p ρ` (port forms, family F₂) are false. (With F = v₂(b)·G + 2 the
same witness works at even b that are not powers of 2 only while v₂(b) is below about 485/η: the gap is
2^(−(v₂(b)G+1)/2); for larger 2-parts it fails as at b = 2^s — referee's E2. Outside F₂; I write b = 2ℓ.)

**Proof.** Put F := G + 2, f_i(d) := e(−d·b^i/2^F) (= `betaAL`(−b^i/2^F)) for all i, g_i := 1 (= `betaAL` 0).
(a) Actual word. For n ∈ band, n² < b^(L₂) (L₂ = len n²), so Π_{i<L₂} f_i(dig_i n²) = e(−n²/2^F); the n³ word is 1.
(b) Projected word of n². Low part Π_{i<G} f_i(·) and high part (positions ≥ G + M₂ ≥ F, phases b^i/2^F ∈ ℤ) have
modulus ≤ 1. Middle word on y < V = b^(M₂): e(−y·b^G/2^F) = e(−xy) with x = ℓ^G/4 mod 1 ∈ {1/4, 3/4}. For θ = u/q ∈ Θ,
q is odd, so x + θ = (x'q + 4u)/(4q) with odd numerator: ‖x + θ‖ ≥ 1/(4q), and |Σ_{y<V} e(−(x+θ)y)| ≤
1/(2‖x+θ‖) ≤ 2q ≤ 2H. With |Θ| ≤ (H+1)²: |projectAJ(…)(y)| ≤ 2H(H+1)²/V for every y. (θ = 0 ∈ Θ, from (0, 1).)
(c) Projected word of n³: middle ≡ 1; θ = 0 gives 1, θ ≠ 0 gives ≤ (1/V₃)·1/(2‖θ‖) ≤ H/(2V₃); so |·| ≤ 2.
(d) Hence |Σ_band P₂P₃| ≤ |band|·4H(H+1)²/b^(M₂), and M₂ = L₂ − 2G ≥ rootLen b for large b (G ≤ 0.15·rootLen,
L₂ ≥ 2·rootLen − 1 [L: `legal_bands`, `long_cores`]), so this is ≤ |band|·H^(−70) once rootLen·ln b ≥ 75·C₀b.
(e) The band is {n ∈ J : n² + n³ ≡ b(b−1)/2 mod (b−1)} for an interval J [L: `sieveRoots`, `lengthRoots`, `band`;
len is monotone in n]. For each admissible class r mod (b−1), n = r + (b−1)t; b − 1 is odd, so n mod 2^F runs through
all residues as t runs through 2^F consecutive integers. Summing e(−n²/2^F) over full periods gives
(count/2^F)·G(−1; 2^F), with |G(−1; 2^F)| = 2^((F+1)/2) for F ≥ 2 (classical quadratic Gauss sum mod 2^F; [C] F ≤ 20,
`gauss.out`); the incomplete period costs ≤ 2·2^F per class. So |Σ_band e(−n²/2^F) − |band|·G(−1;2^F)/2^F| ≤ 2b·2^F.
(f) A_b is the union of at most two bands [L: `two_bands` via `legal_bands`, base-general in the port per N10], so
some m ∈ A_b has |band| ≥ |A_b|/2 ≥ b^(rootLen−2)/2 (N6.0). Then
‖Σ compareAt‖ ≥ |band|·(2^(−(F−1)/2) − H^(−70)) − 2b·2^F ≥ (1/4)·2^(−(G+1)/2)|A_b|, because 2^F ≤ 2^(0.03b+3) is
negligible against |A_b|·2^(−F/2). Finally 2^(−(G+1)/2) ≥ 2^(−0.015(b+3)−1/2) > 4e^(−101b).
The two-band fact is not needed: the band lengths s range over fewer than b values, so some m has |band| ≥ |A_b|/b,
and the gap 2^(−(G+1)/2)|A_b|/(4b) still beats e^(−101b)|A_b| (referee's (f)); the proof does not lean on the read
statement.
(g) For `functional`: put F_i(d) := e(−d b^i/2^F) at every position i < b (phased, T = ∅). Positions ≥ F lie in n²'s
digits beyond F or in n³'s digits and have integral phase, so F(word n) = e(−n²/2^F). In `rewritten n z` (same length,
`splice` keeps G low and the high digits) the product is e(−(n² mod b^G)/2^F)·e(−x z₁). The kernel sum
Σ_z weight(n, z) e(−xz₁) factorises per (u, v) into Σ_{z₁} e(∓θ_u z₁ − x z₁)·Σ_{z₂}(…), bounded by 2H·b^(W₃);
so |model term| ≤ 2H(H+1)⁴/b^(W₂) (W₂ = M₂). With (e) over all of A_b: |functional| ≥ 2^(−(F−1)/2) − 2b2^F/|A_b|
− 2H(H+1)⁴/b^(W₂) ≥ (1/2)2^(−(G+1)/2). ∎
[C] toys of (b) and (e) in `gauss.out`: b = 10, 14 (G = 2, F = 4) and b = 22 (G = 3, F = 5): the band average of
e(−n²/2^F) over 200000 consecutive n in the digit-sum classes equals 2^(−(F−1)/2) to 4 digits; the coprime
projection of the middle character is below 2H/V for every θ (H = 15, 13, 9; V = 10^6, 14^5, 22^4).

**Consistency.** At b = 2^s the same masks give x = b^G/2^F ∈ ℤ (F = G + 2 ≤ Gs), the middle word is 1 and the
projection reproduces e(−n²/2^F) exactly through the exact low digits; frequencies with 2^F > b^G have Gauss
factor ≤ b^(−G/2) < e^(−101b) for large b. At odd prime powers 2^F is coprime to b and lies in Θ. So N9.1 is specific
to bases with a small prime-power component (as N6.1).

**What it means [J].** The actual counts DO carry a 2-adic correlation of size 2^(−G/2) between the bottom middle
digits and the low guard digits (this is Lemma N8.1's phenomenon, summed over a whole carry chain), and a
coprime-spectrum model does not contain it. A mask-by-mask test sees it because it can put one phase per position on
all ~G low positions. The corrected main term for the mask-by-mask statement would have to contain the 2-adic
Gauss factor G(−1; 2^F)/2^F for every F ≤ log₂ H, i.e. a spectrum with all denominators 2^f·q₂ — exactly what N6.2′
forbids for the large sieve. That route is not needed: the consumer does not ask for mask-by-mask tests (N9.2).

### 2.2 Lead (i) decided [P]

Take T = {G} (bottom middle position of n²), F_G(d) = (−1)^d, χ = 1 elsewhere. The middle word is (−1)^(dig₀ y) =
e(y/2) (b even), coefficient exactly 1 at 1/2. So no decay bound for the middle word's coefficient at frequencies
with a power of 2 above 2^a in the denominator can hold, even in the consumer's class: route (β) of N6 §4.1, read
literally, is refuted. In the same example the full word's coefficient at the corresponding small k = A/2^(a+1)
contains the low atoms (1/b)Σ_{d<b} e(dℓ^i/2^(a+1−i)), i < a, of which the one at i = a − 1 has modulus √2/b: the
full word is small there. The arithmetic side agrees: [C] `bias.out`: the actual average E_n(−1)^(d_G(n²)) (n
uniform mod b^G, which fixes it by Lemma N8.1) is 0.0070, 0.0101, 0.0025 at (b, G) = (10, 5), (14, 4), (22, 4), between 1.2 and 2.2 times
b^(−G/2); with arbitrary masks on the t low positions just below G it grows only to 0.015, 0.037, 0.0066 (t = 1) and
0.055, 0.066, 0.036 (t = 2). So in the consumer's class the 2-adic correlation pays about b^(−1/2) per low position
not in T [C, small b only], while a test with all G low positions in T recovers the 2-adic size (t = G − 1 gives 0.25
at G = 4 for b = 6, 10, 14).

### 2.3 What is forced at b = 2ℓ [P unless marked]

1. **Denominators.** Every small k (q ≤ H, ‖qk/A‖·A ≤ H) with v₂(q) = f > a gives a middle frequency with exact
   2-power denominator 2^(f−a) (`clear_dyadic` fails: N6.1). Any Θ that restores these needs points within
   H/b^(a+m) of c/2^(f−a) (N6.2), and then the large sieve at position ℓ is false (N6.2′).
2. **Collapse.** At position s, the 2^min(f−a, s) points θ + c/2^(f−a) of one 2-adic cluster have the same image
   b^s·θ mod 1 up to the error (the 2-part of b^s clears them); the Gram sum at position s of two such points is
   ≥ 2N/π (N6.2′'s computation). A large sieve sees only the cluster's sum.
3. **The 2-adic main term exists** (N9.1) but only for tests that use ~G positions with independent phases.
4. **Hence** [J]: any route that keeps one spectrum for restoration and the large sieve must avoid restoring the
   2-adic small frequencies; it must show they carry no mass in the consumer's class. Route R does that.

## 3. A route (route R)

### 3.1 Statements

- **Keep:** `fractions`/`spectrum` (coprime to b), `kernel`, `weight`, `compareAt`, `projectedAL`, `PermutationEstimate`,
  `MainEvaluation`, `ExteriorEstimate`. Nothing downstream has to evaluate a new main term.
- **Replace** `SparseEstimate` by CommonSparse(p, ρ, c₁) with c₁ ∈ (ln 3, 100] (N9.2), and `BridgeInput` by
  BridgeInput_common (masks phased with ONE common β off I, J; same budget e^(−101b)|A_b| or the wider e^(−(c₁+1)b)|A_b|).
  `sparse_band`, `two_bands`, `sparse_of_bridge` carry over verbatim with "common β" added to `FewMasks` [J: their
  proofs never change masks except by conjugation (`adjointMasks`: β ↦ −β, still common) and `skip` (a shift of the
  index; common stays common)].
- **Inside the bridge** (`bridge_at` → `make_rows` → `pack` → `apply_rows`): only the field `Rows.near` changes.

### 3.2 The split of the small frequencies

For k ∈ smallAL(A, H), A = b^(2a+m), pick q ≤ H, z with |qk − zA| ≤ H and z/q reduced (reducing keeps the
inequality); the reduced fraction is unique, since two distinct ones within H/A of k/A would differ by ≥ 1/H² > 2H/A
[P]. Write q = 2^f·ℓ^e·q₂, gcd(q₂, b) = 1.
**Cleared:** f ≤ a. **2-adic:** f > a. (ℓ^e ≤ H ≤ b^(a/40) < ℓ^a, so e ≤ a always.)

**Lemma N9.3 [P] (cleared frequencies).** If f ≤ a, then x := k·b^a/A satisfies NearGrid with Θ: r·b^a/q has reduced
denominator dividing q₂ (2^f ∣ 2^a, ℓ^e ∣ ℓ^a), so it is θ + z with θ ∈ Θ, and the error is |k/A − z/q|·b^a·b^m ≤
H/(q·b^a) ≤ H/U (U = b^a): this is `small_near`'s conclusion for this k. `restore` then gives
|Ŵ(k) − P̂(k)| ≤ loss (= (H+1)²(16H/b^a + H²/b^m) ≤ H^(−28) under H⁴⁰ ≤ b^a, b^m) [L: `restore_coeff` uses NearGrid
pointwise in k and spacing only at position 0 (`echo_off`), N6 referee §B]. Θ is unchanged, so `spaced_sub`,
`sample_l1` → `large_sieve` at positions 0 and ℓ, `decode_inj` are untouched: N6.2′ does not arise because no
θ ≈ 1/2 is required any more.

**Lemma N9.4 [P] (projected coefficient at 2-adic frequencies).** If f > a, then |P̂(k)| ≤ |Low(k)|·|High(k)|·2H²/V,
V = b^m ≥ H^40 (all that `make_rows`/`bridge_at` supply), so ≤ 2H^(−38)·|Low(k)·High(k)|, provided Σ_θ |sample(θ)| ≤ 2 (the `mass` hypothesis of `projected_boundAL`, supplied by `sample_l1`
[L]). *Proof.* `projectedAL` is a product of a function of the low a digits, the middle m digits and the high a
digits of n, so its transform at k factorises into Low(k)·Mid_P(x)·High(k) with x = k b^a/A (the identity behind
`transformAJ`). Mid_P(x) = Σ_θ sample(θ)·(1/V)Σ_{y<V} e((θ − x)y). x = c·b^a/q + ε b^a with |εb^a|·V ≤ H/(q b^a)
≤ H^(−39); c b^a/q has denominator divisible by 2^(f−a) ≥ 2 and ≤ H; θ has odd denominator ≤ H; so ‖θ − x‖ ≥ 1/H² −
H^(−39)/V ≥ 1/(2H²) and |(1/V)Σ| ≤ H²/V. ∎ So at 2-adic k: |Ŵ(k) − P̂(k)| ≤ |Ŵ(k)| + 2H^(−38)·|Low·High|.

**Lemma N9.5 [P] (pairing bound for the actual coefficient).** Let the inner masks be χ_β (common) at positions
outside T and bounded at T. With x_i := k·b^i/A mod 1 and δ_i := ‖x_{i+1} − x_i‖ = ‖(b−1)x_i‖:
|Ŵ(k)| ≤ Π_{pairs (i, i+1) ⊂ positions ∖ T, disjoint} min(1, 1/(b·δ_i)).
*Proof.* Each atom is |(1/b)Σ_{d<b} e((β − x_i)d)| ≤ min(1, 1/(2b‖β − x_i‖)); of two consecutive ones at least one
has ‖β − x_·‖ ≥ δ_i/2. Atoms at T are ≤ 1. ∎ For k = A·c/2^f exactly (q₂ = 1, no offset), x_i = c·ℓ^i/2^(f−i) and
δ_i = ‖c(b−1)b^i/2^f‖; with M := ℓ^f·(c(b−1) mod 2^f) < b^f, δ_i is small iff the base-b digits of M just below
position f − i are near 0 or near b − 1. So the pairing bound is a statement about the base-b digits of the numbers
ℓ^f·c'' (c'' odd < 2^f).

### 3.3 What the route needs at the 2-adic frequencies, and its cost

`Rows` consumes `near` only through `diff_mass`: Σ_{k small} ‖f(k) − g(k)‖ ≤ (b⁶H³)·err with err ≤ H^(−28)
(`RowSpec`), i.e. a total of b⁶H^(−25) [L: `TierMass`, `AssembleCut`]. Restating `near` as an L¹ field over the
2-adic k (and keeping the pointwise field for the cleared k) loses nothing in `low_mass`/`summed` [J: they use
`near` only via `diff_mass`; `low_mass` and `summed` not read line by line]. So the 2-adic part costs, by N9.4:
Σ_{2-adic k} |Ŵ(k)| + 2H^(−38)·|smallAL| ≤ Σ_{2-adic k}|Ŵ(k)| + 2b⁶H^(−35) (still inside b⁶H^(−25)).

**Budget against e^(−101b)|A_b| and the height** [J, from the field sizes]: the 2-adic L¹ must be ≤ b⁶H^(−25) ≈
e^(−2.5·10^9·b): far below anything a Gauss-sum saving can give (2^(−f/2) ≥ H^(−1/2) for f ≤ log₂ H), so the saving
must come from the word, not from the n-sum. Count: atoms ≤ b^(−1/2) at # free positions give b^(−#/2); the need is
# ≥ 50·log_b H ≈ 5·10^9·b/ln b among the a inner low positions plus the middle positions below f, after removing
the ≤ ρb positions of T (and their pair partners). IF a ≥ G/2 ≈ 0.06η(b+3) [J: a = guard − cut; `choose_cut` not
read] and ρ = η/(32·10⁶), the count is available once ln b ≥ 10^11/η (with κ = fraction of good positions, divide
by κ) [J]. Note the CONSUMER's own budget (e^(−1.1b)) is far wider than the bridge's
internal H^(−25): a different proof of CommonSparse not routed through `Rows` could exploit it; I found none [J].

**Evidence [C] `spread.out`** (atoms of a common character at c/2^f, worst β over a grid of 64 points plus the x_i,
t positions lifted to 1 by an adversary): exhaustive over odd c < 2^10 (f = 10, 10 positions): worst log_b|coef| =
−4.59, −4.33, −5.09, −6.86 for b = 10, 14, 22, 202 (t = 0) and −2.68, −2.25, −2.86, −4.74 (t = 2); 150 random c at f = 24
(14 positions): −6.67, −6.85, −7.59, −9.76. So about b^(−1/2) per free position in the worst case at these sizes.

### 3.4 The chain, each item marked

| # | Statement | Status |
|---|---|---|
| R1 | CommonSparse (c₁ > ln 3) suffices for `CommonEstimate` (N9.2) | proved [P] (Lean restatement of `near_bound` not written) |
| R2 | common β kept common by `remove_phase`/`normalize_words`; `sparse_band`/`two_bands`/`sparse_of_bridge` with "common β" | first part proved (referee §B) [P]; second [J] |
| R3 | cleared small k: NearGrid with coprime Θ (N9.3) | proved [P]; `restore` used as read [L] |
| R4 | large sieve, `echo_off`, `sample_l1`, `decode_inj` with coprime Θ | unchanged (spacing intact) [L] |
| R5 | projected coefficient at 2-adic k ≤ 2H^(−38)·|Low·High| (N9.4) | proved [P], given `sample_l1`'s mass ≤ 2 [L] |
| R6 | pairing bound (N9.5) | proved [P] |
| R7 | **Lemma S_avg** (below) | **open** |
| R8 | `Rows.near` split into pointwise (cleared) + L¹ (2-adic) fields; `diff_mass` unchanged in size | [J]; `low_mass`, `summed` not read line by line |
| R9 | the high side, `response_saves`, `boundAL` at b = 2ℓ | base-general per N10 [L]; not re-read |
| R10 | mask-by-mask `BridgeInput`/`SparseEstimate` on F₂ | **refuted** (N9.1) [P] |
| R11 | route (β) as stated (middle-word decay) | **refuted** (§2.2) [P] |

**Lemma S_avg (open, exact).** Let p have C₀ = 100000001, 0 < η ≤ 1/20, ρ = density p. There is N such that for every
b ∈ F₂, b ≥ N, every a, m, w as produced by `bridge_at` (H⁴⁰ ≤ b^a, H⁴⁰ ≤ b^m), every β ∈ ℝ, every I ⊂ [0, 2a+m) with
|I| ≤ ρb, every f with cap 1 and f_i = `betaAL` β for i ∉ I:
Σ { |fourierAL(b^(2a+m), digitsAJ b (2a+m) f)(k)| : k ∈ smallAL(b^(2a+m), H), some q ≤ H with |qk − zA| ≤ H has
v₂(q) > a } ≤ H^(−25).
Plausible [J, C] (blocked: N11 §1.3): by N9.5 it follows from "for every odd c'' < 2^f with a < f ≤ log₂ H, ℓ^f·c'' has at least
κ·(a − log_b H) base-b digits in [√b, b − √b] among its top a positions" plus the corresponding statement with an odd
part q₂ and an offset; [C] shows κ ≈ 1 at small sizes. The worst-case digit statement is of the type "many large
digits of a structured multiple in a second base" [J: I know only logarithmic lower bounds of Senge–Straus/Stewart
type for such counts, cited from memory, not checked; corrected literature: N11 §1.3, a bound logarithmic in f for
every c·ℓ^f (Radcliffe, arXiv 2511.15850 v2, Theorem 3, as read by the N11 referee)]. [WITHDRAWN by N11 §1.1: the L² form is equivalent to the
worst c up to 2^f ≤ H, so it is not weaker.] (Withdrawn text:) The averaged form (L¹ over c) should go by an L² bound over
the 2^f-subgroup (Parseval: Σ_{c mod 2^f}|Ŵ(c/2^f)|² = E_r|E(W | N ≡ r mod 2^f)|²) minus the cleared part, i.e. a
martingale-difference bound for a common-character digit product between 2-adic levels a and f — not attempted.

## 4. Kill criterion

- **Met for the statement as written:** `BridgeInput` and `SparseEstimate` are false on F₂ (N9.1). The corrected main
  term those statements would need contains the 2-adic Gauss factors G(−1; 2^F)/2^F for all F ≤ log₂ H (§2.1).
- **Not met for the consumer's need:** CommonSparse is not shown false; §2.2's computations suggest the 2-adic
  correlation in that class is ≈ b^(−(G − |T|)/2) [C at b ≤ 22, G ≤ 6; J beyond], far below e^(−1.1b) for large b.
  The referee's kill attempt (its §C, the referee's work): common (b−1)-adic or 2-adic β give no gap; t exceptional
  positions at the top of the guard give a best gap about b^(−(G−t)/2), computed at b ≤ 14, G ≤ 4 (the scaling is a
  judgement), far below e^(−100b) for large b. Its attempt on S_avg's worst-case form (its §E): a digit-structured k
  with β = j/(b−1) makes atoms ≈ 1 on at most log_b H positions, exactly the allowance in S_avg; not refuted.
- **No proof that no frequency set / conditioning can work** was found or attempted beyond N6.2′ (which stands).
  Conditioning on n mod 2^F with the coprime argument inside each class: inside a class the 2-adic frequencies are
  constants, and the class sums re-assemble into Gauss sums of size about 2^(−f/2) ≥ H^(−1/2) per frequency [J; the
  quadratic case is the computation of N9.1(e)]; that is far above the bridge's internal H^(−25) unless the word's 2-adic coefficients are themselves small,
  i.e. it reduces to S_avg again [J].

## 5. What was read, what was not

- **Read [L]:** archive `BridgeInput`, `BridgeConclusion`, `PermBands`, `SparseAll`, `TierMass` (`Rows`, `pack`, field
  list and `diff_mass`/`low_mass` statements), `AssembleCut` (`RowSpec`, `make_rows`, `apply_rows` statement and
  body head), `GridRestore.loss`, `LowCoeff.restore_coeff` (statement), `IntegralCharacter`, `Contour` (lines
  20–60, 300–440), `IntegralProducts` (lines 50–140), `IntegralJoint` (`sample`, `functional`), `PermInside`
  (`projectedProduct`), `PermReplace` (`shiftedProjection`, `projection_split`), `Joint` (lines 120–260), `Assembly`
  (whole), `BridgeNormalize.normalize_words` (statement), `NicenessConjectures/Basic` (A_b), regenerated `TariffBase`
  (`digitsAJ`, `transformAJ`, `projectAJ`, `sampleAK`), `Tariff` (`betaAL`, `projectedAL`, `boundAL` statement,
  `lowMassAL`, `billAL`). Port: `fractions` (patch line 2496ff, read in place), N6/N10 for the rest.
- **Not read:** `remove_phase`, `compare_formula`, `Rows.summed`/`low_mass` bodies, `response_saves`, `choose_cut`
  (so the size of the inner guard a relative to G is not checked), `restore`'s body (only via N6's referee), the high
  side, the permutation side's use of Θ beyond N6's referee, `FarEstimate`/`ManyEstimates` at b = 2ℓ (taken as
  base-general from N10 [L]), N7, N8 (only their summaries in the brief and N10). Lemma N8.1 used as stated in the
  brief; its content (n mod b^G fixes the parity of d_G(n²)) re-proved in one line: (n + b^G)² ≡ n² mod 2b^G [P].
- **Classical input:** |G(a; 2^F)| = 2^((F+1)/2) for odd a, F ≥ 2 [L, standard; C for a = −1, F ≤ 20].

## 6. Slips

- Two small Python edits of my own files ran on ivory without `nice`/`timeout` (a heredoc appending one line to
  this report at 00:09, and a string replacement in `checks.py`); each was instantaneous. Rule 2 asks for the wrapper
  on every Python run; I note them. All computing runs used the full wrapper.
- Nothing under /tmp or /dev/shm; no subagents; no Lean; nothing sent; the patch and the public working copy were
  only read in place (`grep`/`sed`); no git command anywhere.

## Corrections after the referee (`Z12/N9-REFEREE.md`; applied 00:29 UTC, date -u)

- E1 accepted: N9.4 uses only H^40 ≤ b^m; bound 2H^(−38)·|Low·High|, 2-adic cost Σ|Ŵ(k)| + 2b⁶H^(−35), still inside b⁶H^(−25) (§0, §3.2, §3.3, table R5).
- E2 accepted: the "every even b not a power of 2" parenthesis of N9.1 restricted to v₂(b) below about 485/η (outside F₂).
- Step (f) of N9.1: the two-band fact replaced by |band| ≥ |A_b|/b, which suffices (referee's (f)).
- Table R2: common β kept common by `remove_phase`/`normalize_words` now [P] (referee §B); the three restated consumers stay [J].
- §0: the referee's exact forms of CommonSparse(p) (budget e^(−100b); the e^(−c₁b), c₁ > ln 3 variant as a remark), BridgeInput_common, and the corrected conditional statement of its §F adopted.
- §4: the referee's kill attempts on CommonSparse (its §C) and on S_avg's worst-case form (its §E) recorded as the referee's.
- No point disputed. No new research, no Python run for this repair.
- 03:10 UTC (`date -u`), after the N11 referee (`Z12/N11-REFEREE.md` §8): the two "plausible" sentences (§0, §3.4) marked "(blocked: N11 §1.3)"; the literature remark points to the corrected paragraph of N11 §1.3; the state section's stale next step replaced by the present state. Results unchanged.
