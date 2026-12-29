# C4FW: conjecture 4, the full window of Proposition E: a construction, or a proved obstruction

Brief: `W3/BRIEF-C4FW.md`. Files: `W3/c4fw/`. One author, no agents. Marks: [P] proved here in writing, [L] read
elsewhere (place named), [C] computed (file named; exhaustive or not), [J] judgement. Started 06:29 UTC 2026-12-29
(`date -u` in the call that made `W3/c4fw/`). **Nothing here is a proof or a refutation of conjecture 4.**

## Limits first

- The construction of §3 (Theorem D) is NEW and has been read by nobody but its author. It is conditional on C4.44 (i)
  (written, read twice, one step three times) [L], on C4.44 §8's per-bin lower bound .03p for its matches [L], and on
  C4.43 with C4.44 §7's changes **at a changed prefix modulus p^(2s)·Q^(2δ)** instead of p^(2s) [J: not re-derived; the
  one place I expect a referee to look first after §3.3]. Asymptotic; thresholds not effective; the loss written o(b)
  is about 2.1·b/(log_p Q + 3) for the window and 4s/log_p Q for the prefix, so it is o(b) only because log_p Q → ∞ in
  C4.44's regime (at L = 8 of C4.44 §9 it is a constant fraction of b) [P for the arithmetic].
  [2026-12-29, after the referees: (A, correction 4 and §B) "per-bin lower bound .03p for its matches" is wrong as
  worded: the bound holds, for every bin, on every seed counted in C4.44 §6's lower bound (a matched seed satisfying
  §5's concentration), not on every match. (B, item 6) The [J] on C4.43 at p^(2s)·Q^(2δ) is no longer a judgement only:
  referee B lists every place the modulus enters and finds it enters only through N_x and the offset (read once, by B).
  (A §E, B 4(a)) At L = 8, the smallest value of C4.44 §9's schedule, the window loss is about 0.30·b bits and the
  transfer condition N ≥ b^(0.7606·s) fails (see D6's note); L exceeds 8 only when log₂log₂ d > 8^10; both losses are
  o(b) only as L → ∞.]
- What Theorem D gives is C4.44's joint result (ii) with I = all s window positions: random public data, a success
  bound averaged over public and private draws for one fixed pair, a translated (not separated) prefix progression.
  It does NOT give Proposition E (fixed public data, a guarantee for every vector, C4.43's deterministic background),
  it does not apply Theorem I, and it does not decide conjecture 4 in either direction. Whether C4.44 §9's reduction
  then goes through for the pinned join is for the referees and the coordinator; I do not claim it [J].
- The obstructions of §4 are for narrow named classes; the computations are toy-sized and random, not exhaustive.
  [2026-12-29, after the referees (A, correction 1; B, corrections 2, 3): the pinned-size run did not use the
  theorem's δ, and one toy split lies outside the setting; see the notes at the end of §5.]

## 0. Result in short

1. **The gap** (§1): C4.44 controls the window at o(b) positions through a public shift H that the suffix ignores; for
   the full window the record has only the upper bound .4^s for suffixes independent of H [L C4.44 §8].
2. **The map** (§2): on any shared-translate family, writing n = Q^k·ζ, the window is ⌊Q^(s−3(s−k))·ζ³/p^(2s)⌋ mod B,
   so window position i is read at p-adic depth 2s + i of ζ [P]. On C4.41's family (k = s) the suffix owns only depths
   below s, so no window position can be set in step with the low words, and the window even determines η up to three
   values [P]; zero carry needs y < B^(2/3), which forces at most B^(1/3) prefixes [P] (the coordinator's first remark
   is true in this form, and beside the point).
3. **The construction** (§3): take k = s − δ with δ = o(s) the least integer with Q^δ·p^(3δ) ≥ b·p^(2s). Then the suffix
   owns p-adic depths up to 3s − 3δ, window positions 0 … s − 3δ − 1 are set in step by its own fresh digits (no dead
   end when every bin has ≥ .03p allowed letters), and the top 3δ positions are randomised by the p-coordinate of the
   shared shift at cost .03^(3δ) = 2^(−o(b)). **Full window at cost 2^(−o(b)), conditional as stated above** [P + L + J].
   [2026-12-29, after the referees: (A, correction 4) "every bin has ≥ .03p allowed letters" holds, for every bin, on
   the seeds counted in C4.44 §6's lower bound (matched seeds satisfying §5), which is the event the bound sums over.]
4. **Obstructions** (§4): any scheme on C4.41's family that reads only k digits of H passes with probability ≤ .4^(s−k)
   [P]; a two-ended scheme controls at most r·log_b p + 1 top positions with r top digits [P]. These classes do not
   contain Theorem D's scheme, which reads all but 3δ digits of the shift's p-part and leaves the family.
5. **Verdict**: (K1) in writing, for two referees; see §6.

## 1. The gap, exactly

Pinned predicate [L `Z12/src-df752ab/.../Statements.lean` lines 77–95]: `JoinPasses b x y` = n ∈ A_b ∧ `forcedDigits`
has no repeat ∧ no forced digit lies in `joinWindow`. `forcedDigits` = low s digits of n², of n³, and the two capped
common lists D(x); `joinWindow` = digits L … L + s − 1 of n³ (L = rootLen b = 2s when 10 | b). **Window digits may
repeat among themselves and may be 0**; they must avoid E(y) ∪ D(x) only [L, same lines; also C4.41 §2 "no condition on
repeats within a window"]. Hence for one pair the allowed window alphabet has at most b − 4s = 0.6b letters [P]; for
per-entry control with markers (Proposition E, (S2)–(S3)) the window must lie in (Z_S ∪ A_v) ∖ E(y) [P from (S2), (S3)
and step 4 of Theorem I], and with C4.43's background (z ≥ 0.7b needed, (3/4 + o(1))b constructed [L pr218 CHECK-B (b)])
that is at most 0.3b − 2s + |A_v| ≈ 0.1b, and ≈ 0.04b + |V| with C4.44's data (|T| = b − ⌊3b/4⌋ − d) [P arithmetic].
Per bin (residue class mod Q, p letters): between .03p (C4.44's matches) and .4p (its public check) [L C4.44 §8].
[2026-12-29, after the referees: (A, §B) the lower bound .03p is on the seeds counted in C4.44 §6, not on every match.]
So a window that behaves like random digits passes with probability at most about 0.1^s: control is required [J].

| item | Proposition E needs (`W3/C4-QS.md` l. 54) | C4.44 delivers [L C4.44, pr220 CHECK-A] | Theorem D (§3) |
|---|---|---|---|
| public data | fixed, computable in d^κ | random (permutation, residue, shift) | random, same + shift mod p^(2s)Q^(2δ) |
| guarantee | every vector, given the data | averaged over data, uniform in V | as C4.44 |
| family | separated (Theorem P, step 4) | translated x = p^sH + p^(2s)t | translated, x ≡ h mod p^(2s)Q^(2δ) |
| low words | (S2) | both full, in T ∪ V | C4.44's, unchanged |
| window | all s positions, in Z_S ∖ E | o(b) positions in T ∖ E | **all s positions in T ∖ E** |
| alphabet | Z_S disjoint from C4.43's Z | complement of a random Z | as C4.44 |

What remains of target A after Theorem D (if it survives): fixed public data, the per-vector guarantee, and the suffix
alphabet inside the letters left by C4.43's deterministic Z [J].

## 2. The map of families

Notation: b = pQ, p > 5 prime, p ∤ Q, s = b/10, B = b^s. Suffix y = Q^k·η (p ∤ η; v_p(y) ≥ 1 together with v_Q(y) ≥ 1
gives b | y and a repeated 0 in E(y) [L pr220 CHECK-A G1]), prefix x ≡ h (mod M_x), h shared, x = h + M_x·t.

**Lemma W (window as a reading of ζ) [P].** If M_x = p^(2s)·Q^(2(s−k)) and s ≥ 3(s − k), put δ = s − k and
ζ = η + p^s·Q^δ·x = n/Q^k. Then the window (digits 2s … 3s − 1 of n³) is the low-first digit list of
W = ⌊G/p^(2s)⌋ mod B with G = Q^(s−3δ)·ζ³, it does not depend on t, and W mod b^(i+1) is a function of
(ζ mod p^(2s+i+1), ζ mod Q^(max(0, i+1−s+3δ))).
*Proof.* n = x·p^sQ^s + Q^kη = Q^k(η + p^sQ^δx), so n³/b^(2s) = Q^(3k)ζ³/(p^(2s)Q^(2s)) = G/p^(2s) and W = ⌊n³/b^(2s)⌋
mod b^s. ⌊G/p^(2s)⌋ mod m is fixed by G mod p^(2s)·m; with m = b^(i+1) and the Chinese remainder theorem this is
(G mod p^(2s+i+1), G mod Q^(i+1)), and G mod Q^(i+1) = Q^(s−3δ)(ζ³ mod Q^(i+1−s+3δ)) (zero when i + 1 ≤ s − 3δ).
x = h + M_x t moves ζ by p^(3s)Q^(3δ)t, which moves G by a multiple of p^(3s)Q^s = p^(2s)B. ∎
For k = s (δ = 0) this is W = ⌊B·R/p^(3s)⌋, R = ζ³ mod p^(3s), ζ ≡ η + p^s h (mod p^(3s)) [P, the same computation];
with h = p^sH it is C4.41's `window` (low digits of ⌊y³/B²⌋ + 3Q^sη²H) [L `cube-lifts/LiftsGrid.lean` `window`].

**Two facts used throughout [P].** (a) *Bins.* Digit i of W has residue mod Q fixed by W mod Q^(i+1) and digits
0 … i − 1, and residue mod p fixed by W mod p^(i+1) and digits 0 … i − 1 (from W ≡ Σ d_j p^jQ^j). (b) *Step.* If a change
of ζ by p^(2s+i)·z (z = 0 … p − 1) leaves W mod Q^s and ζ mod p^(2s+i) unchanged, then digits below i are unchanged and
digit i runs over one whole bin (p values, one residue mod Q): W mod p^(i+1) moves by p^i·Q^(s−3δ)·3ζ²·z, a unit
multiple of z since p ∤ 3ζ (p > 3, ζ ≡ η mod p).
[2026-12-29, after the referees: (A, correction 2) the hypothesis "W mod Q^s unchanged" is false in D3's use; fact (b)
holds with "W mod Q^(i+1) unchanged" (digits 0 … i are fixed by W mod b^(i+1)), which is what D3 has.]

**The families** (i) where the carry enters, which positions are set by η mod p^(i+1) (in step), by the top of η, or by
neither; (ii) fresh base-p digits per low level; (iii) prefix count N = B/((b−1)M_x) against C4.43's need
(s − R = log_b(B/N) + O(1) = o(b) levels beyond resolution [L prefix-sampler §2, §8; pr218 CHECK-B (b)]);
(iv) Theorem I steps 3–4.

- **F1, C4.41/C4.44: k = s, h = h₁ + p^s h₂ any.** (i) W = ⌊B·R/p^(3s)⌋: position i reads depth 2s + i of ζ; η lives
  at depths 0 … s − 1, so every position needs all of η (through ρ = ζ³ mod p^(2s)) and h₂ mod p^(i+1); none is in
  step, none is set from the top (h₂ ≠ 0 adds 3η²h₂ mod p^s, whose top digits need all of η). Stronger: W mod Q^s =
  ⌊Q^sρ/p^(2s)⌋, strictly increasing in ρ since Q ≥ p², and X³ ≡ ρ has at most gcd(3, φ(p^(2s))) ≤ 3 unit roots, so
  **the window determines η up to three values** [P]. (ii) one per level, p children [L C4.44 §2]. (iii) N ≈ b^(s−2s
  log_b p): fits C4.43 when log_b p → 0 [L C4.44 §7]. (iv) not separated (α + 2γ ≥ 2s fails at p); steps 3–4 hold for
  C4.44's modified join via `pair` and, at full width, `full` [L C4.44 Lean, §9].
- **F0, family G: k = s, h = 0.** W = ⌊Q^sη³/p^(2s)⌋ = the top s digits of y³: set from the top, at a rate of at most
  log_b p positions per top digit of η (§4, Lemma T); deep positions need all of η. (ii)–(iv) as F1 (separated here:
  Theorem P applies [L C4-QS §2]).
- **F2, F1 with η < p^(s′).** Then A = ⌊y³/B²⌋ < b^(s − 3(s−s′)log_b p), so the top 3(s − s′)log_b p positions are
  carry-free up to one carry bit, while levels s′ … s − 1 of the low words lose their fresh digit (2(s − s′) forced
  letters). A position both carry-free and in step needs i < s′ and i ≥ s − 3(s − s′)log_b p, impossible when
  log_b p < 1/3 [P]. Zero carry (A = 0 for some y ≠ 0) needs Q^sη³ < p^(2s), impossible when Q > p² [P].
- **F4, any valuations.** If x ≡ h (mod M_x), My | y and μ_ℓ + 2γ_ℓ ≥ 2s·v_ℓ(b) at every prime ℓ (what t-independence
  of 3xy²B mod B³ asks), then M_x·My² ≥ B², so y ≥ My ≥ B/√M_x; A = 0 for some y ≠ 0 forces M_x > B^(2/3), i.e. N <
  B^(1/3) [P]. The coordinator's first remark is therefore true in both forms (F2, F4), but zero carry is not needed:
  what is needed is that the carry be exposed in step, which F3 does. b ∤ y forces some prime ℓ with γ_ℓ < v_ℓ(b), hence
  μ_ℓ ≥ 2s·v_ℓ(b) − O(1): the prefix modulus always contains almost (ℓ^(v_ℓ(b)))^(2s), so F1's shape is forced up to
  o(s) valuations when N must be b^(s−o(s)) [P].
- **F3, the deep suffix: k = s − δ, δ ≥ 1, M_x = p^(2s)Q^(2δ).** (i) By Lemma W, positions i < s − 3δ (zone L) read
  only ζ mod p^(2s+i+1); positions s − 3δ … s − 1 (zone T) also read ζ mod Q^(≤3δ). If Q^δ ≥ p^(2s−3δ), η < p^sQ^δ owns
  depths up to 3s − 3δ, so **every zone-L position is set in step by a fresh digit of η at depth 2s + i** (§3).
  (ii) as F1, through Lemma D2. (iii) N = B/((b−1)p^(2s)Q^(2δ)): s − R grows by 2δ·log_b Q. (iv) as F1 [J].

## 3. The construction (first attack): Theorem D

**Setting.** C4.44's (1): b = pQ, p > 5 prime, p ∤ Q, 10 | b, s = b/10, p^6 ≤ Q ≤ p^A, A ≥ 7, A = O((log log p)^(1/10)),
log_b p → 0, d ≤ ⌊b/100⌋ [L C4.44 §1]. Note log_p Q = 1/log_b p − 1 → ∞. Let δ be the least integer with
Q^δ·p^(3δ) ≥ b·p^(2s), and k = s − δ. Then δ ≤ (2s·ln p + ln b)/(ln Q + 3 ln p) + 1 ≤ 2s/(log_p Q + 3) + 2 = o(s), and
eventually 3δ < s and 2k ≥ s [P].

**Data.** C4.44's public draw (markers M, Z of ⌊3b/4⌋ letters, T the rest, residue r, the public bin check), plus h
uniform mod p^(2s)Q^(2δ). Write h_p = h mod p^(2s) (the p-coordinate) and h_Q = h mod Q^(2δ).

**Trial SUF⁺(V).** (1) Run C4.44's low-word trial for V; on success it gives η′ mod p^s with E(Q^sη′) clean. Put
a = Q^δ·η′ mod p^s. (2) Draw m uniform mod p^s; e := a + p^s m. (3) For i = 0, …, s − 3δ − 1: among z = 0 … p − 1
keep those for which window digit i of any η ≡ e + p^(2s+i)z (mod p^(2s+i+1)) lies in T ∖ E (computable from e, h_p:
Lemma W); FAIL if none; draw one uniformly and put e := e + p^(2s+i)z. (4) Let u be the least integer ≥ 0 with
Q^k(e + p^(3s−3δ)u) ≡ r (mod b − 1); η := e + p^(3s−3δ)u (< p^sQ^δ by the choice of δ). (5) Output y = Q^kη after
checking (2) of C4.44 and the whole window (all s positions in T ∖ E(y)); else FAIL. Polynomial time [P].
**Prefix.** C4.43's trial on x ≡ h (mod p^(2s)Q^(2δ)), x ≡ −r (mod b − 1), x/B ∈ [1/2, 199/200), with C4.44 §7's changes.

**Theorem D (proposed).** In this setting, for every fixed pair (U, V), PRE and SUF⁺ succeed together with probability
at least 2^(−o(b)) over all public and private draws; on success D(x) has no repeat with U ⊆ D(x) ⊆ Z ∪ U, y satisfies
C4.44 (2), and **all s window digits lie in T ∖ E(y)**; verified outputs pass the pinned `JoinPasses` iff U ∩ V = ∅.
Status: steps D1–D6 below are [P]; the inputs are C4.44 (i) and its per-bin bound [L], and C4.43 at this modulus [J].
[2026-12-29, after the referees: (A, correction 4) the per-bin bound is used on C4.44 §6's counted seeds (above);
(B, item 6) C4.43 at this modulus: the modulus enters only through N_x and the offset, read once, by referee B.]

- **D1 (the window depends on y and h only) [P].** Lemma W with δ = s − k. [C] `pinned_deep.out` (T1).
- **D2 (low words) [P].** For i < s, y² mod b^(i+1) has Q-part 0 (2k ≥ s) and p-part Q^(2k)η² = Q^(2s)(Q^(−δ)η)²; the same
  for cubes. So E(Q^kη) = E(Q^sη′) for η′ ≡ Q^(−δ)η (mod p^s), and step (1)'s guarantee carries over unchanged. Steps
  (2)–(4) only change η at depths ≥ s. [C] T4, and the low words in T2.
- **D3 (zone L in step, no dead end) [P].** For i < s − 3δ, W mod Q^(i+1) = −(G mod p^(2s))·p^(−2s) mod Q^(i+1), fixed
  by e mod p^(2s) and h_p mod p^s before step (3) reaches level i. Changing η by p^(2s+i)z changes G mod p^(2s+i+1) and,
  through the integer η, only ζ mod Q^(3δ), which moves W mod Q^s at Q-depths ≥ s − 3δ alone. Fact (b) applies: digit i
  runs over its bin, lower digits fixed. Later steps (higher i, u in (4)) leave W mod b^(s−3δ) fixed. On C4.44's matches
  every bin holds ≥ ⌈.03p⌉ letters of T ∖ E [L C4.44 §8 with `ShiftCount.shifts`, lo = ⌈.03p⌉], so each level keeps
  ≥ ⌈.03p⌉ children: step (3) never FAILs there and zone L always passes. [C] T2, M1 (mutant fails), T5.
  [2026-12-29, after the referees: (A, correction 2) fact (b) is applied with W mod Q^(i+1) unchanged, not W mod Q^s.
  (A, correction 4) "On C4.44's matches every bin holds ≥ ⌈.03p⌉" is wrong as worded: it holds on every seed counted in
  C4.44 §6's lower bound (matched seed satisfying §5's concentration), and D3 needs it only there.]
- **D4 (zone T by the shift) [P].** Change h by Δ with Δ ≡ p^(2s−3δ+j)z (mod p^(2s)), Δ ≡ 0 (mod Q^(2δ)). Then ζ mod
  Q^(3δ) and ζ mod p^(2s+i) are unchanged (i = s − 3δ + j), so W mod Q^s and W mod p^i are unchanged, and W mod p^(i+1)
  moves by p^i·Q^(s−2δ)·3ζ²·z′ with z′ a unit multiple of z: by fact (a) the bins of all digits and digits below i stay,
  and digit i runs over its bin. SUF⁺ reads only h_p mod p^(2s−3δ) before its final check, so the digits of h_p at
  depths 2s − 3δ … 2s − 1 are uniform and independent of y. Exposing them in order, each zone-T position passes with
  conditional probability ≥ ⌈.03p⌉/p on a match: Pr[zone T] ≥ .03^(3δ) [P]. [C] T3.
  [2026-12-29, after the referees: (B, correction 1) "the bins of all digits and digits below i stay" is false for the
  digits above i (their bins move with digit i). What holds, and is all D4 uses: W mod Q^s is unchanged, the digits
  below i are unchanged, digit i keeps its residue mod Q and runs over its bin; the exposure takes each bin at the
  moment it is exposed. (A, correction 5) `ShiftCount.shifts` is about the F1 form and does not cover zone T; the
  product over the top 3δ digits is an argument of this report. "On a match" reads "on a seed counted in C4.44 §6".]
- **D5 (parameters) [P].** η < p^sQ^δ ⇒ y < B. The residue in (4) exists with u < b − 1 since Q^δp^(3δ) ≥ b·p^(2s).
  p ∤ η since η ≡ Q^δη′ and C4.44 starts at u ≡ 2 (mod p). .03^(3δ) = exp(−3δ ln(100/3)) = exp(−O(b/log_p Q)).
  [2026-12-29, after the check of the Lean formalisation of D1 to D5 (`contrib-checks/pr248/CHECK-A.md`, `CHECK-B.md`):
  the second sentence credits the wrong fact. The residue in (4) exists with u < b − 1 because Q^k·p^(3s−3δ) is a unit
  modulo b − 1 (b ≡ 1 there); the inequality Q^δp^(3δ) ≥ b·p^(2s) is what gives η < p^sQ^δ and so y < B. Step (4) says
  it correctly. No statement changes. The Lean statement `parameters` gives 3δ < s and 2k ≥ s for every p^6 ≤ Q and
  s ≥ 16, not only eventually.]
- **D6 (assembly) [P given the inputs].** The prefix bound is uniform in the shift [L C4.44 §7; J at this modulus:
  N = B/((b−1)p^(2s)Q^(2δ)) ≥ b^(0.76s) eventually, and s − R = 2s log_b p + 2δ log_b Q + O(1) = o(b), which is where
  C4.43 §8's term 2s·log_b p sits]. Private draws are independent given the public data, so
  Pr ≥ min_h Pr[PRE] · E_h Pr[SUF⁺] ≥ 2^(−o(b)) · Pr[C4.44 match] · .03^(3δ) = 2^(−o(b)). The pass equivalence is C4.44
  §9 step 2 with every window position tested: window ⊆ T ∖ E misses D(x) ⊆ Z ∪ U and E(y); forced repeats are only
  shared markers [L C4.39 `forced_exact`; C4.44 `pair`, `full`].
  [2026-12-29, after the referees: (A, correction 4 and §F) "Pr[C4.44 match]" reads "the mass of C4.44 §6's counted
  pairs (good root, matched seed satisfying §5)", and "min_h Pr[PRE]" reads "the minimum over suitable public data and
  all h". (A, correction 3) the citation of C4.44 `pair` does not apply as stated (it is for y = Q^s·η,
  x = p^s·h + p^(2s)·t and the F1 window); the equivalence holds by `band` and `forced_exact`, stated for general x, y,
  with the checked fact that the whole window lies in T ∖ E(y). (B, correction 4) "N ≥ b^(0.76s)" is wrong: the
  transfer needs N ≥ b^(0.7606·s), which at p^(2s)·Q^(2δ) asks about log_p Q ≥ 22 (about 7.4 at C4.44's modulus p^(2s)):
  true eventually, false at L = 8. (B, item 6) The [J] here: the modulus enters only through N_x and the offset (every
  place listed by referee B, read once, by B).]

**What a referee should check first.** (1) C4.43 at modulus p^(2s)Q^(2δ) (its grid, start, transfer and §8 sum see M_x
only through N and the offset? I believe so, not checked). (2) That C4.44's .03p bound is per bin for every bin of
T ∖ E on its matches. (3) D3/D4's claim that the integer change of η or h touches W mod Q^s only at Q-depths ≥ s − 3δ.
(4) The independence used in D6 (the prefix also reads h).

**Other ideas tried, and where each stops.** (a) H-dependent choices inside F1: every window position reads ζ-depth
≥ 2s, past all of η, so no choice in step can see it; a successful scheme must read all but o(s) digits of H
(Proposition H) and in effect solve for η given H. (b) Two-ended sampler on F0: Lemma T. (c) Several independent
shifts: k joins with independent shifts give ≤ k·.4^s for one witness, exp(−Θ(b)) for k = 2^(o(b)) (C4.44 §10's union
bound) [P]. (d) Whole bins as window alphabet: |T ∖ E| ≈ 0.04b fills about 0.04Q bins; on F1 the bins come from
⌊Q^sρ/p^(2s)⌋, a function of all of η, so the cost .04^s moves to the suffix side [J]. (e) Zero carry: F2, F4.
(f) A structured shift on F1 cannot cancel A(η), which depends on η and not on h [P]. Only F3 changes the picture.

## 4. Obstructions (second attack)

**Proposition H (H-shallow schemes on F1) [P].** On F1 with the public bin check (every bin ≤ .4p letters of T), let
the suffix law, given all public data, depend on h₂ only through h₂ mod p^k. Then Pr[window positions k … s − 1 all in
T ∖ E(y)] ≤ .4^(s−k). *Proof.* Surviving suffixes have p ∤ η. Expose the digits k … s − 1 of h₂, uniform and
independent of y; by C4.41's `step` [L] digit i runs bijectively over its bin as digit i of h₂ varies, lower digits
fixed; the bin holds ≤ .4p letters of T ⊇ T ∖ E. Multiply. ∎ (k = 0 is C4.44 §8's bound [L].) Consequence: success
2^(−o(b)) needs k ≥ s − o(s). Theorem D is consistent with this: its suffix reads all but 3δ digits of the shift's
p-part (and lives on F3, not F1).

**Lemma T (top control on F0) [P].** If the top j window digits are constant on a block η ∈ [c·p^(s−r), (c+1)p^(s−r))
with c ≥ p^r/2, then j ≤ r·log_b p + log_b(4/3) + o(1). *Proof.* A changes by ≥ Q^s((c+1)³ − c³)p^(s−3r) − 1 ≥
(3/4)B/p^r − 1 over the block, which must stay below b^(s−j). ∎ So s positions from the top need r > s top digits.

**The equidistribution a broader obstruction on F1 would need [J].** For units-first walks on F1 whose choices are
uniform among children passing level-local letter tests, with ≥ θp children per level, Pr[full window] ≤
(1/θ)^q·max_v #{completions of v passing}/p^q for nodes v at depth s − q [P, one line]. A bound c^s needs, for some
c < 1 and q = εs, at most p^q·c^s passing completions per node: an upper bound for the digits of ⌊B·R/p^(3s)⌋ along
p^q values of a cubic, where p^q = B^(o(1)). C4.42 §4 (7)–(8) proves an averaged form of this for interval alphabets at
b ≤ p^10, by writing window tests as characters e(U′R/p^(3s)) of ζ³ [L markers/NOTES.md §4, read only here]; C4.36 is
p-adic and silent on the carry; EX.18–EX.21 are total-variation statements for words narrower than the variable's
digit length (EX.21: width < 6/11 of it) [L headings only], while the window is s digits against ≤ s·log_b p digits of
variation, so no total-variation form can hold. Since Theorem D leaves F1, this statement is no longer on the path.

**The coordinator's second remark [J].** Solutions per vector and shift are numerous: C4.42 (6) gives, for one shift,
≥ (70.48 − o(1))^s distinct low sets passing the full translated window [L]; so an obstruction could only be about a
class. Theorem D, if it holds, makes the question moot for C4.44's data.

## 5. Computations [C] (own code; ivory, nice 19, 1.5 GB cap, timeout 20 s; random instances, NOT exhaustive)

- `W3/c4fw/deep_check.py` → `deep_check.out` (run 06:30:16–06:30:19 UTC, `date -u` in the call). Splits (p, Q, s, δ) =
  (5, 4096, 12, 3), (7, 10⁴, 16, 5), (11, 2²⁰, 14, 4) with s chosen freely (window = digits 2s … 3s − 1): T1 window
  independent of t and equal to Lemma W's form (40 each), T2 zone-L step (40·(s − 3δ)), T3 zone-T shift step (40·3δ),
  T4 low-word substitution (40), T5 forty end-to-end runs of step (3) with a random alphabet (≥ 1 letter per bin):
  **0 failures**; mutant M1 (depth 2s + i + 1) never sweeps a bin. Negative control (3, 1000, 14, 4): p | 3ζ², so T2,
  T3, T5 fail there, as they must. Zone-T toy pass rate 0/40 at each split (expected about density^(3δ) < 10⁻⁵; says
  nothing). Control C0 on F1 (k = s): window digit 0 is not a function of η mod p^(s−1) at 262/300, 273/300, 269/300
  random nodes at (7, 10, 5), (11, 20, 5), (13, 30, 4).
- `W3/c4fw/pinned_deep.py` → `pinned_deep.out` (06:31:13 UTC): the pinned sizes b = 7000 = 7·1000, rootLen 1400,
  s = 700, δ = 214, zone L = 58 positions: T1 (2), T4, T2 at i = 0, 1, 29, 57, T3 at i = 58, 59, 699: all true; M1
  false as required. Toy sizes show nothing about the success bound, C4.44's estimates or C4.43.
- [2026-12-29, after the referees: (A, correction 1; B, correction 2) at (7, 1000, 700) the theorem's least δ is 215,
  not 214 (zone L 55 positions, not 58); 214 meets only Q^δ ≥ p^(2s−3δ), which is all T1–T4 use; with δ one below the
  least, step (4) gives y ≥ B (referee A's mutant MD). (B) (7, 1000) has Q < p^6, outside C4.44's (1). (A, B, correction
  3) the toy split (5, 4096, 12, 3) is outside the setting: p = 5, and it fails Q^δp^(3δ) ≥ b·p^(2s) (least δ = 4).
  Rerun with δ = 215: `W3/c4fw/pinned_deep_215.py` (copy, the one number changed) → `pinned_deep_215.out` (07:13:31 UTC,
  `date -u` in the call): T1 (2), T4, T2 at i = 0, 1, 29, T3 at i = 55, 56, 699 true, M1 false as required; T2 at i = 57
  false, as it must be, since at δ = 215 position 57 lies in zone T (zone L is 0 … 54); the copy's header comment
  still says 0 … 57.]

## 6. Kill criterion and verdict

- **(K1): reached in writing, pending two referees.** Theorem D is a written construction of the full window at cost
  2^(−o(b)) with a fixed-pair guarantee of the same strength as C4.44's joint result, on the deep translated family F3,
  conditional on C4.44 (i), its per-bin bound, and C4.43 at the modulus p^(2s)Q^(2δ) (the last a judgement). The brief
  says: two referees read it before anything is recorded.
- (K2): partial and now secondary: Proposition H and Lemma T are proved for named classes on F1/F0 that contain C4.44
  §8's scheme and the families F0–F2, F4 of the map, but not F3.
- Neither outcome decides conjecture 4. Theorem D gives no fixed public data and no per-vector guarantee, so it is not
  Proposition E and Theorem I is not applied. Every record of this line should say so.
- [2026-12-29, after the referees: both referees read Theorem D (`W3/C4-FW-REFEREE-A.md`, `W3/C4-FW-REFEREE-B.md`);
  neither found a failing step; their corrections are entered above as dated notes. Read at the source: A, low-sampler
  §1, §2, §5 (concentration, as asserted), §6's summation lines, §8, §9, and the statements of `pair`, `band`,
  `forced_exact`, `shifts`; B, prefix-sampler §1–§8, low-sampler §1, §2, §5, §7–§9, the pr218 checks in part. Read by
  neither: the estimates of C4.44 §3, §4 and §6's (9); `W3/C4-QS.md` §1 steps 5 to 7.]

## 7. What was read, what was not

Read in full: the brief; `TOOLS/IVORY-RULES.md`; `W3/C4-QS.md`; `PUBLIC/OPEN.md` §2 target A and item 1; EXPERIMENTS
entries C4.41, C4.42, C4.43, C4.44; `low-sampler/NOTES.md` §1, §2 (first part), §7–§10; `cube-lifts/NOTES.md` §1–§2 and
`LiftsGrid.lean` (`window`, `step`, `children`); `prefix-sampler/NOTES.md` §1–§2; the verdict and statement parts of
pr220 CHECK-A, CHECK-C (start), pr218 CHECK-A, CHECK-B (verdict, (a), (b)); `Statements.lean` lines 20–100;
`markers/NOTES.md` §4. **Not read:** low-sampler §3–§6 (the estimates behind (i) and the matches), prefix-sampler §3–§8
(so the modulus question of D6 is unchecked), pr220 CHECK-B beyond grep, CHECK-C after its start, `W3/C4-PROVE.md` §1,
`W3/C4-Q.md`, `offset-words/NOTES.md` beyond §1–§2, the EX.18–EX.21 notes (headings only), the Lean files beyond
`LiftsGrid.lean`.

## 8. Slips, machines, processes

No Lean, cargo, lake or npm. Three Python runs on ivory, each under a second, inside the rule's wrapper with
`timeout 20`, after reading the load (1.37, 1.33, 0.75). One `sed` edit of my own script (a comment line) between the
first and second run; the first run's output was overwritten by the identical second run. The M4 and eventeo were not
used; nothing under /tmp or /dev/shm. A stray unused line (`ep = …`) remains in `deep_check.py`; harmless.
