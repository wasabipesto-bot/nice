# C6A: referee B's report

Written 2026-12-14, 18:14–18:47 UTC, by an independent referee (B). I read `PROOF.md`, `SKETCH.md`, `NOTES.md`,
`check.out`, and the author's `c6a_lib.py`, `lanebound.py`, `k3formula.py` and part of `union2.py` (to see what the
computed tiers compute). I did **not** read `CHECK.md` or `check2/`. While finding the place for my line in the plan
(after all my experiments were done) I saw the plan's one-line summary of referee A; it changed nothing here.
Scripts and outputs: `C6A/checkB/`. All my code was written from the text of `PROOF.md`, not from the author's code.

## Verdict

**No error found. I would sign the theorem as stated below.** The analytic part (k ≥ 42) is correct; I re-derived
every step by hand. The finite part (k = 27 and 29 ≤ k ≤ 41) is a correct reduction to exact computations, and I
re-did those computations with my own code: G(27) = 101,276,666 exactly (same number), L(k) for every admissible
29 ≤ k ≤ 47 equal to the author's to six digits, and in addition the exact proved count G at k = 29 and 30 (each
≥ 3b/4 by itself). Findings: no ERROR; three minor GAPs (each true, each closed below); six SLIPs. The injectivity
flag (k = 18, j = 6; k = 21, j = 7) is harmless: the lemma is conditional, its hypothesis is false at exactly those
members, and the theorem never uses a member where it is not proved or checked.

## The theorem as I would sign it

Let k ≥ 27, 4 ∤ k, b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋. Put (μ, γ) = (5, 9) for odd k, (15, 3) for even k. Let j be the
unique j ∈ [1, k) with 5 | p − γ2^{k−j} and b/216 ≤ (μ2ʲ)³ < 512b/27; m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋,
E = sm, V = F − E. J = 1 (even k), J ∈ {1, 2} with Jp ≡ m (mod 3) (odd k); D* = (Jp − m)/3. δ_min = max(6V − 66, −30);
v₀ the least integer with 12v₀ − p − s − 6V ≥ δ_min, raised to a multiple of 3 for even k; v₂ = v₀ − V. h, z ∈ [0, p)
with 3h ≡ v₀, 3z ≡ −(v₂ + m) (mod p) (even k: h = v₀/3, z = (p − v₂ − m)/3); κ₀ = (3h − v₀)/p, κ₂ = (v₂ + m + 3z)/p;
β = m(m − 1)/2. a = nint(16p/360), c = nint(28p/360), for even k raised by < 3 to a ≡ κ₀, c ≡ 1 − s − κ₂ (mod 3).
T₀ = (a − κ₀ − 3h²)/3, T_s = (1 − s − κ₂ − mv₂ − β − c + 3z²)/3, T_ι = (−2 − mv₀ − β − J − 6hD* − 3(ι − 1)D*²)/3
(1 ≤ ι < s), least residues in ℤ/p (odd k: 3⁻¹ mod p; even k: exact division of the least residue). H₀ = h,
H_ι = D*, H_s = z. c* = ⌊b^t⌋, t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 (mod 4). Then

  n_k = c*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + pT_ι)·b^{E−ιm}

satisfies ℓ(n_k²) + ℓ(n_k³) = b (so n_k ∈ I_b, ℓ(n_k) = L), n_k is computed from k in poly(b) bit operations, and the
base-b digits of n_k² and n_k³ take at least 3b/4 distinct values. Proof: analytic for k ≥ 42; for k = 27 by the exact
size of an explicit set of digit values proved to occur; for 29 ≤ k ≤ 41 by an exactly computed proved lower bound.

(The algorithm of §1 outputs exactly this n_k for k ≥ 27, since its first branch is taken there. SKETCH.md's
selection rule (maximise G over the whole grid) would give a possibly different root with the same bound; PROOF.md's
rule is the one stated, and the one I sign.)

## What it means for conjecture 6 and what not

- It proves the **constructive form** (`conj6constructive`, θ = 3/4, b = 2ᵏ, 4 ∤ k) **for every b ∈ ℬ with b ≥ 2²⁷**.
  The Lean statement quantifies over **every** b ∈ `powTwoFamily`, so it is **not** proved: a fixed program may
  hard-code finitely many roots, but it needs a root with 4D ≥ 3b to exist at each remaining b. With C6M
  (k = 13, 17, 19; I did not check C6M) and the Lean-checked witnesses `diverse_8`, `diverse_32` (`Checks.lean`:
  k = 3, 5 — the PROOF lists k = 3, 5 as "not settled", which overstates: they are settled by those witnesses), the
  open bases are k ∈ {6, 7, 9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}. For those, existence of any root with
  D ≥ 3b/4 is unknown here; this family does not give one (§8, and my own counts agree at k ≤ 18).
- It implies `conj6` (the weak form) only for the family b = 2ᵏ, not for all admissible b; `conj6` needs every large
  admissible b (C6 already treats that with θ = 0.635).
- The count used is the conjecture's count: `distinctLetters b n` = number of distinct values among `Nat.digits b n²
  ++ Nat.digits b n³`; G counts digit values at positions below 3E ≤ ℓ(n³) and 2E ≤ ℓ(n²), so G ≤ D. `I b` is
  `range(b^rootBound)` filtered by the length equation, rootBound = ⌊(b + 3)/5⌋ = L, and n_k < b^L.

## Findings

No **ERROR**.

**GAP 1 (minor; closed here). §3 Lemma 3.2, "Conditions used ... true for all larger k by the bounds of §7".** Not
written out for k > 2000. Argument: o = L − 3 − E ≥ (p/5 − 3) − (p − 45b/m)/5 = 9b/m − 3 > 0; v₀ = (p + e₀)/12 with
e₀ ≤ s + 12m, so 6(v₀ + m + 1) ≤ p/2 + s/2 + 12m + 6 ≤ 5p; v₂ + m < v₀ + m < p; v₁ᶜ − 2(m − 1) = p − 1 − v₀ − v₂ − 2m + 2
≥ 5p/6 − s/6 − 3m − 6 ≥ 2; 10(s + 1 + 2c*) ≤ 10(b^{2/3} + 1 + 2b^{3/5}) < 4b. All hold with huge room once m ≤ 3b^{1/3},
s ≤ b^{2/3}; my `cond.py` checks them (and the rest below) for every canonical member 22 ≤ k ≤ 400: 0 failures.

**GAP 2 (minor; closed here). §3 Lemma 3.2, third-1 margin.** "6(v₀ + v₂) = p + e₁ > p" needs e₁ = s + δ > 0, which is
not in the list of conditions used; what is needed is v₀ + v₂ + 2 ≥ p/6, i.e. e₁ ≥ −12, i.e. s ≥ 18 suffices
(δ ≥ −30). True for every canonical member with k ≥ 22 (s ≥ 3495); checked to k = 400 (`cond.out`). For small
members with s < 18 the stated margin can fail; those members are not used.

**GAP 3 (minor; closed here). §1 "Canonical member ... exists for every k ≥ 22 (check.out A)".** Computed to 2000;
general argument: the j of 𝒥(k) form one class mod 4, so the m's form a geometric progression of ratio 16, and the
half-open window has m-ratio exactly 16 (512·216/27 = 16³): exactly one m falls in it; the corresponding j satisfies
2ʲ ≈ b^{1/3}/μ, so 1 ≤ j < k for k ≥ 22, and p > γ2^{k−j} ⟺ m > 45b/p, true since m ≥ b^{1/3}/6 > 46.

**SLIP 1. §7(b) third 1.** "deviation ≤ 2.34m² + 3.84s + 5m + 6" bounds only the lower end. The upper end is
anchor + s, deviation |ε| + s ≤ m²/3 + 4.84s + 5m + 6, which exceeds the stated bound when s > 2m² (x³ < 1/10, i.e.
x < 0.464, which happens in the canonical window x ∈ [1/6, 8/3)). It is still ≤ η* = 3m² + 5s + 5m + 7, which is all
that is used. No consequence.

**SLIP 2. §7(b) square half 0.** "κ ≡ κ₀ + Jℓ" should be κ ≡ 2κ₀ + 2Jℓ (mod 3) (2h = (2v₀ + 2κ₀p)/3 and
ℓ·st = ℓm/3 + 2Jℓp/3). Only "a permutation of 0, 1, 2" is used, which holds either way. No consequence.

**SLIP 3. §7(d), last sentence.** The final inequality is elided ("1195·2^{28}·…"). Complete: with u = b^{1/3} ≥ 2¹⁴,
12(1195u² + 744u + 438) + 10 = 14340u² + 8928u + 5266 < u³ ⟺ u²(u − 14340) > 8928u + 5266, true at u = 16384
(16384²·2044 ≈ 5.5·10¹¹ against 1.5·10⁸) and the difference increases in u. So it is proved for every k ≥ 42, not
evaluated at sample k; the bound 1195 is the maximum of 113.4/x + 162x² on [1/6, 8/3] (1194.5 at x = 8/3).

**SLIP 4. §1 Lemma 1.2, "both sides are monomials c*^e·b^f".** c* = ⌊b^t⌋ is not a monomial; the extension past
k = 2000 needs b^t − 1 < c* ≤ b^t, after which every one of the six inequalities has a strict exponent gap
(e.g. (c* + 2)³ ≤ (b^{3/5} + 2)³ < b² for k ≡ 2). True; wording only. (Also: the case k ≡ 3 lists (c* + 2)² < b for
n² < b^{2L−1} and needs n² ≥ b^{2L−2}, which is n ≥ b^{L−1}, i.e. c*p² ≥ b² — fine, c* ≥ 2.)

**SLIP 5. §5 Lemma 5.4, "Ext′ ... reduced mod p".** Digit values live in [0, p] (p = b − 1 is a digit; it arises
as (p − 1) + 1). If Ext′ were reduced mod p, digit p would be identified with 0 and an intersection count could be
low by one per pair. The text should say "pieces in [0, p − 1], each enlarged by one at the top, in [0, p]"; that is
what `lanebound.py` does (`(lo, hi + 1)` after splitting at p) and what my `lb.py` does. No numerical consequence
(margins are ≥ 0.0128b), and Theorem 7.1's real-interval bounds are unaffected.

**SLIP 6. "Not reached" lists k = 3, 5 as not settled.** `Checks.lean` has `diverse_8` and `diverse_32` (Lean-checked
roots with 4D ≥ 3b at b = 8, 32), so for the constructive form those two bases are settled by hard-coding. Scope
statement only.

Not findings, but noted: the SKETCH and PROOF define the selection rule differently (see above); §8 and the
"best G" table are outside the theorem; "Status table" row "for every admissible k ≥ 9" (Lemma 3.2 windows) is too
strong for small-s members (GAP 2), harmless because only canonical members k ≥ 27 are used.

## The injectivity flag (Lemma 5.1)

The lemma says: under H (lane steps ≥ s; no third-0 lane extent crosses a multiple of p; lane extents of one third
pairwise disjoint mod p and shorter than p), the pre-carry values of a third are pairwise distinct. My proof check:
thirds 1, 2 — columns are lifted intervals of s consecutive integers whose starts move monotonically by ≥ s, inside
an extent shorter than p, so disjoint after reduction. Third 0 — columns are s values of one parity in
[ℓ₀(r) − 2s + 2, ℓ₀(r)]; each 12-step changes ℓ₀ by e₀ + 12r + 66, odd because e₀ = 12v₀ − p is odd; two columns of
equal parity are ≥ 2 steps apart, hence ≥ 2s apart, hence disjoint; H1b makes reduction mod p a translation on the
extent, so parity is preserved. Correct.

**Is the hypothesis proved for every member the theorem uses?** k = 27: Lemma 5.1 is **not used** (G is the exact
size of a set of values proved to occur, Lemma 3.2 only; G ≤ D needs no injectivity). 29 ≤ k ≤ 41: H is checked by
exact computation; my own check (`lb.py`, brute force over rows, independent code) confirms H at every admissible
k from 25 to 47. k ≥ 42: Theorem 7.1(c) proves H from the band picture: 2η* + 2 < U (true for b^{1/3} ≥ 2¹⁴; max of
6x² + 2/x on the window is 43.4 and 43.4·180 = 7812 < 16384), gaps within a third and between square lanes ≥ 8U,
and third-0 extents inside [8U − η*, 176U + η*] ⊂ (0, p) as lifted integers (lower end ≥ a − 2s − 3 > 0). I
re-derived each of these.

**Is the hypothesis sharp?** No, it is sufficient, not necessary, and never too weak in my data. Sweep
`g_sweep.out`: 168 members (every j with s ≥ 2 at k = 19, 21, 22, 23, 25, 26, 27 × six phase pairs). H true: 25
members, all with injective pre-carry values in all three thirds and injective square digits. H false but injective
anyway: 23 (e.g. k = 18, j = 2 with (α, γ′) = (0, 0): a = 0 puts the third-0 lane 0 below 0, H1b fails, no collision
occurs). H false and not injective: 120 (including the author's (18, 6) and (21, 7), where my own H check also finds
H1b and H1c false). **No member with H true and a collision.** Lemma 5.2's carry bound held at every member
(including non-injective ones, in the form |digits| ≥ |Y| − Θ).

## What I re-derived by hand

- Lemma 1.1 (i)–(v): mF = (2ʲ − 9)p − 9 resp. 3((2ʲ − 3)p − 3); parity of e₀; the ranges of δ, e₀ ≤ s + 12V + 5,
  e₂ ≤ s + 5, e₁ ≤ s + 6m; divisibility by 3 for even k; positivity of all A_ι (z ≥ 1).
- Existence and uniqueness of the canonical j for both parities and every residue of k mod 4 (GAP 3).
- Lemma 1.2: the length cases. b ≡ 2, 3, 4 (mod 5) for k ≡ 1, 3, 2 (mod 4); with n = x·b^{L−1}, u = log_b x, the
  length sum is 5L − 3 + ⌊2u⌋ + ⌊3u⌋, which must be 0, 1, 2 more than 5L − 3: u ∈ [0, 1/3), [1/3, 1/2), [1/2, 2/3);
  t = 1/5, 2/5, 3/5 lie in them. N₁ < b^{E+2} ≤ b^{L−1} and the six head inequalities.
- pn = c*p³b^{P₀} + b^E·A(B^{−1}) (the (b^E − 1)/p term produces exactly the ±1 in A₀, A_s); the term list of (pn)³,
  (pn)²; positions mod m of the head cross terms (rows m − 1 − ρ, m − 1 − ρ₂); the per-position coefficient bound.
- Lemma 3.2 completely: the split into X_hi/X_lo by term position, X_hi/b^{y+1} ≡ W_t·bʳ (mod p³) (non-grid terms are
  multiples of p³), positivity of X_lo, the margin computation (both cases X₀ + X₁ < p and ≥ p), the tail bound
  6S²p⁶/b⁸ < 6S²/b², the square case including X₁ = 0 excluded in half 1.
- Lemma 4.1 (the base-p digits X₀, X₁, X₂ in each third, the floor of Z/p³, the thresholds θ_a) and Lemma 4.3.
- Lemma 2.2: the in-third steps, Γ ≡ mV + D*(2V − E) and Γ ≡ −3 for both parities (slopes −2, 1, 1). The transitions
  into thirds 1 and 2 and Lemma 2.4 I did not expand by hand to the last term; I verified them exactly (below).
- Lemma 4.2 (lifts, the three step formulas, all ≥ s from δ ≥ δ_min); Lemmas 5.1–5.4.
- Theorem 7.1 entirely: the ideal bands, the 15 square–cube and 12 cube–cube contact pairs and the total ideal
  overlap 30U = p/6 (I recounted: per 60U, 4U around [10, 22] and 6U around [50, 62]); every deviation bound
  (SLIP 1, 2); (c); (d) down to 5p/6 − 45b/m − 342s − 162m² − 279m − 438; the final inequality (SLIP 3).

## Experiments (all on ivory under the rules, except two on eventeo; my code only)

| experiment | file | result |
|---|---|---|
| formula digits vs true big-integer digits, every used position, every member, phases (16,28), (0,0), (7,13), (59,29) | `t1_k11/13/14/15/17.out` | k = 11, 13, 14, 15, 17 (residues 3, 1, 2, 3, 1 mod 4): **0 mismatches** (668 … 118,863 positions per member) |
| same, k = 18, every member (j = 2, 6, 10), three phase pairs | `t1_k18.out` | **0 mismatches**; G/b, D/b at (18, 2) and (18, 6) equal the author's (0.18893/0.25776, 0.64918/0.65476) |
| same, k = 22 canonical (j = 2), all 884,235 used positions incl. thirds 0, 1 | `t1_k22.out` (eventeo) | **0 mismatches**, H true, injective, G ≤ D |
| same, k = 23 canonical (j = 4, m = 80, V = 3: the δ_min = −30 branch), all 3,073,625 used positions | `t1_k23.out` (eventeo) | **0 mismatches**, H true, injective, G ≤ D |
| every prefix residue W_t (mod p³), W′_t (mod p²) from an independent Kronecker cube/square of A vs Lemmas 2.2–2.3; Lemma 2.4 | `t2_k26.out`, `t2_k27.out` | k = 26: 0/39,976 and 0/26,650 mismatches; k = 27: 0/60,703 and 0/40,468; a + c + d ≡ S both |
| true low digits of n², n³ at k = 26, 27 (exact mod b^{10⁶}) vs formulas at every used position < 10⁶ (cube third 2, square half 1) | `t2_k26.out`, `t2_k27.out` | k = 26: 990,622 + 993,748 positions, 0 mismatches; k = 27: 992,962 + 995,308, **0 mismatches** |
| G position by position from the formulas (C, `gcount.c`), k = 27 canonical | `g_k27.out` | **G = 101,276,666** (= author), |C| = 70,710,183, |S| = 51,434,827, |S ∩ C| = 20,868,344; thirds injective; H true |
| same, k = 29, 30 canonical | `g_k29.out`, `g_k30.out` | G/b = 0.773507, 0.793241 (≥ 3/4: these two k are proved by G alone, independently of the lane bound) |
| independent lane bound L(k) with H, admissible 25 ≤ k ≤ 47 | `lb_25_47.out` | equal to `lanebound_29_420.out` to 6 digits (0.762845 at 29 … 0.828940 at 41); H true at every k; L < 3b/4 at 25, 26, 27 as the author says |
| side conditions (Lemmas 1.1(v), 1.2, 3.2, 4.1, steps ≥ s, window, head inequalities) for every canonical member | `cond.out` | 284 members, 22 ≤ k ≤ 400: 0 failures |
| H vs real injectivity, 168 members | `g_sweep.out` | see the injectivity section |

One false alarm of my own, recorded for honesty: my first Kronecker run at k = 27 reported 55,077 prefix mismatches;
the slot width was too small (I had allowed log₂(3s) bits of headroom instead of 2·log₂ s). Fixed; 0 mismatches.

## What I did not check

- C6M (k = 13, 17, 19) and the §8 table beyond the members I ran (k ≤ 18 all members; the "best G" maxima for
  19 ≤ k ≤ 26 I did not reproduce).
- True big-integer digits of thirds 0 and 1 at k ≥ 26 (my true-digit checks there cover third 2 and square half 1
  at the lowest 10⁶ positions; thirds 0, 1 rest on Lemma 3.2, which I re-derived, on the exact prefix residues at
  k = 26, 27, and on full true-digit checks at k ≤ 23).
- Lemma 2.2's transitions into thirds 1 and 2 by hand to the last term (verified exactly instead, both parities, at
  every member I ran and exhaustively at k = 26, 27).
- The exact D(n_k) at k = 27 (not needed; G ≥ 3b/4 suffices).
- Theorem 7.1's (b) on data (`asym.py`): not rerun; I checked the bounds by hand.
- Poly(b): only by reading (n has O(kb) bits, s + 1 terms, c* by an integer root).

## Process

ivory: every run under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout ≤ 280`, one at a time, load ≤ 1.1
before each. One run of mine (`cond.py`, first version) looped in an integer-root helper and was ended by its own
`timeout`; rerun after the fix. eventeo: `~/research/c6a-refB/` only, one process at a time under `nice -n 10` and
`timeout 1500`; two runs (k = 22: 72 s; k = 23: 624 s). No pkill, no pgrep -f. Nothing left running.
