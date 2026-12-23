# Referee report on W2/P11-CEILING.md (P11, the ceiling of the reset skeleton)

*Written 2026-12-23 from 16:12 UTC (`date -u`), by an agent of this program, alone. Files: `W2/p11-ref/`. Computation:
the M4 (`~/claude/w2-p11ref/`, nice 19, one process at a time, busy count read before each start) and one sub-second
run on ivory (load 0.56). Nothing in `W2/P11-CEILING.md` or `W2/p11/` was changed.*

Labels: **proved here**, **verified by computation**, **read** (place), **a source's claim (unchecked)**, **my judgement**.

## Verdicts

| item | verdict |
|---|---|
| 1. Statement and slice | Theorem 1 is P11 restricted to a slice and a parameter range, correctly so; the slice is **described incompletely** (repair R1); (C) and (H\*) hold for infinitely many k with m → ∞ (A2 satisfies them for every odd k ≥ 21); one label slip (R4) |
| 2. Theorem 1 | **proved with a repair** (R2: an arithmetic slip, 13.5m + 5m written as 18m; the stated bound is still true after a one-line tightening of Step 2). Every other step and constant recomputed and correct |
| 3. Corollary, A2 line | **proved as stated** (after R2, which only lowers 48 to 46.7); orders right: b^(2/3) from m ≍ b^(1/3), s ≍ b^(2/3); at k = 21, 23, 25 the [P] leans on computed (C) (R5) |
| 4. Proposition 2 | (a) **proved as stated** (arithmetic of one named bound); (b) **proved with a repair** (R3: A₀, A₂ must be adjacent, else T₁'s hull is not 3/5); "no argument that uses only these data" is a theorem once the class is defined (below) |
| 5. Computation | my own program, exact integers, true digits: every intermediate inequality holds on 7 members at k = 21 (7 block slopes, 4 phase pairs) and A2 at k = 23 and the digit formulas match the true digits at k = 19 (4 slopes) and 21; nothing about 9/10 can be tested at these k |
| 6. Labels, wording | two places where [P] leans on a computed or derived record item (R5, R6); public sentences below |

## Repairs

- **R1 (slice).** "the q = 3, γ = 6 slice" should read: *the members of `AGENDA/br.py setup(k, j, gam=6, q=3, j0=1,
  ell0, t=0, e0_add=0, opp=False)` with any phases a, c: odd k, j ∈ 𝒥₆(k), j₀ = 1, no dropped blocks (t = 0), and e₀ the
  least integer ≥ s + 3V in the class 2 mod 3; any integer ℓ₀*. Not in it: even k; γ ≠ 6 (e.g. the γ = 12 S-members
  (−3, 2, 1), (−1, −2, 3) of LINE-A-STEP1 §3.1, C6A's γ = 9); q ≠ 3 (C6A's q = 12); j₀ = 2; t ≥ 1; larger e₀ (e0_add > 0)
  and opposite-sign steps (the O-member, §3.4). The report's §2 item 4 lists most of these as not proved, but the slice
  sentence of §1 should carry j₀ = 1, t = 0 and the minimal e₀ itself.
- **R2 (Theorem 1, the m-coefficient).** Step 5 adds Step 2's 13.5m (from |H| ≤ … + 27m) to Step 1's 5m and writes 18m;
  the sum is 18.5m. Repair: in Step 2 each square arc has n_ℓm ≤ (s + 2)m/3 = E/3 + 2m/3 elements (not E/3 + m), so
  |H| ≤ 4E + 6m² + 25m + 3(|λ₀| + |λ₂|)s + 12; Step 1 is in fact U ≤ 30b/m + 5m − 4 + 73s (b − 5E = 1 + 30b/m + 5V,
  V ≤ m − 1). Then D(n) ≤ 9b/10 + 30b/m + (145 + 72|ℓ₀+1| + 1.5|ℓ₀| + 1.5|ℓ₀+2|)s + 3m² + 17.5m + 9, which implies the
  stated bound. (The report's own `hullcheck.py` already uses 25m and 17.5m; the text does not.) With R2 the corollary's
  48·b^(1/3) can stay (17.5·8/3 < 47).
- **R3 (Proposition 2(b)).** "take disjoint arcs A₀, A₂ of length 3/10 each": they must be *adjacent* (A₀ ∪ A₂ one arc
  of length 3/5, residues counted from the start of A₀ ∪ A₂), otherwise T₁'s hull exceeds 3/5 and S is not one arc.
- **R4 (label).** §1: "the A1 member (ℓ₀ = −1) and the A2 member (ℓ₀ = 1) of C6B.1": A1 is C6B.2, A2 is C6B.1.
- **R5 (Corollary 1(b), k = 21, 23, 25).** (C) for the canonical member is proved analytically only for k ≥ 27; at k = 21,
  23, 25 it is an exact evaluation (Part 1, status table and Lemma 1(viii) proof). The matching lower bound C6B.1 is
  likewise computed (not analytic) at 21 ≤ k ≤ 29 (Part 2, Lemma 9.1). So "for every odd k ≥ 21" in Corollary 1(b) is
  [P] for k ≥ 27 and [P + V] at 21–25; the asymptotic statements are unaffected.
- **R6 (Proposition 2, its reach).** Prop. 2 is a statement about the hull–density model, and is proved there. Its
  application to "q-odd members of the larger family" uses the lane calculus of `LINE-A-STEP1.md` §1 for q ≠ 3, which the
  record labels *derived; calc_check.py: 126 cases*, not proved. The sentence should say "in the model; for q ≠ 3 via the
  record's derived lane calculus".

## 1. The statement

**Read.** P11 (`PUBLIC/OPEN.md`): "The ceiling 0.90 of the two-breakpoint reset skeleton as a theorem (the weak step of
`AGENDA/LINE-A-STEP1.md` §2.3), or a cap below 1 for every reset geometry whose lanes have length ≤ p^(1/2−ε). Known for
macroscopic lanes: W.3." The family (`LINE-A-STEP1.md` §2.1): m = 5·2ʲ, γ ∈ 3ℤ with 5 | p − γ2^(k−j), s = ⌊F/m⌋ − t,
outer thirds v₀ = (j₀p + e₀)/q, v₂ = v₀ − V, block slopes (ℓ₀, Γ − 2ℓ₀, ℓ₀ − Γ), Γ = −γ/3, phases a, c; e₀ is a further
free parameter (br.py's `e0_add`, `opp`). Part 1 §1 defines exactly the members listed in R1 (with c\* = C6A's head).

**My judgement.** Theorem 1 is P11's first alternative restricted to (slice of R1) × (range m → ∞, m²/b → 0,
ℓ₀/m → 0, plus (C), (H\*)). The range restriction is real, not cosmetic: for bounded m the term 30b/m is Θ(b) (these
members have Θ(b) positions outside the used grid), and for m ≳ b^(1/2) the m² terms are Θ(b); the theorem says nothing
there and the report says so (§2 item 4). The quantity bounded, D(n)/b, is the right reading of "0.90" (the record's
0.90 is a fraction of the circle of residues for the used positions, which are b − o(b) in the range).

**Satisfiability, proved here (from read facts).** The canonical member (Part 1 Lemma 1(viii), read) has
B₃/6 ≤ m < 8B₃/3, s ≤ (6/5)B₃², B₃ = b^(1/3), and (C) for every odd k ≥ 21. For fixed ℓ₀, (H\*) reads
2m² + 8m + (2|ℓ₀+1| + 1)s + 3 ≤ (128/9)B₃² + 22B₃ + (12|ℓ₀+1| + 6)B₃²/5 + 3 ≤ p/5 for B₃ large; for ℓ₀ = 1 the report's
computation (B₃ ≥ 128: 20.23B₃² + 22B₃ + 3 ≤ (B₃³ − 1)/5) is correct, so A2 satisfies (C) and (H\*) for every odd
k ≥ 21, and m → ∞, m²/b → 0 along it: the corollary is not vacuous. **Verified by computation:** at k = 21 (canonical
j = 5) the (H\*) left side is 63,128 ≤ p/5 = 419,430 (`batch1.txt`).

## 2. Theorem 1, step by step

Lemmas of the record used, with their status (read: `C6B/PROOF-PART1.md` status table and §§1–6): Lemma 1(ii)–(iv)
(proved, every member); Lemma 2 (proved, k ≥ 21 and (C1)); Lemma 3 incl. the square part (proved, every integer ℓ₀,
(C0), (C2)); Lemma 5(a), (b) (proved under (C)); Lemma 6(i), (ii), (vi) (proved; (i), (ii) do not involve ℓ₀; the
ℓ₀ = ±1 restriction of the header concerns only (iii), (iv), which Theorem 1 does not use). The interface's used
positions and |X_α|, |Y_h| bounds (read). **C6A Lemmas 5.1, 5.4 and Part 2 §10 item (v) are not used in the proof**:
they are cited only in §7 as nearest earlier items; §10(v) is the record's plan, which the proof replaces, not a
premise. Nothing in the proof leans on a merely verified statement.

Checked, all **proved here** (each line recomputed):
- Lemma A: x_t ∈ J − λ[0, s−1], an interval of ℓ + |λ|(s − 1) integers; ≤ ⌊(ℓ + |λ|(s−1) − 1)/(2s)⌋ + 1 points at
  mutual distance ≥ 2s; times s gives ≤ ℓ/2 + (|λ|/2 + 1)s. Correct (λ = 0 included).
- Lemma B: |X̂| < p makes π injective on X̂; an interval of < p integers meets at most two translates of Â (also when
  |Â| = p); twice Lemma A gives (|λ| + 2)s. Correct; |A′| ≤ p holds in Step 4 since H ≠ ∅.
- Step 1: used ≥ s(3m − 54) + s(2m − 18) − s = 5E − 73s; U ≤ 30b/m + 5m − 4 + 73s. Correct (report drops the −4).
- Step 2: Rise_{0,ρ} = N(e₀ + 3ρ + 3) + 9N(N − 1)/2, N ≤ (m − 1)/3; Ne₀ ≤ E/3 + (m − 1)² + 2(m − 1)/3 ≤ E/3 + m²;
  N(3ρ + 3) ≤ 3m; 9N(N−1)/2 ≤ (m − 1)²/2: Rise₀ ≤ E/3 + 1.5m² + 3m. Rise₂ ≤ E/3 + 0.5m² + 4m. hi − lo = Rise + |λ|(s − 1),
  arc π([lo, hi + 1]) contains every digit ≤ p − 1 (digit Y, or Y + 1 = π(Ŷ + 1)). Square: um + r runs over
  [0, n_ℓm − 1], half 0 digit ≤ p − 1 means digit = X, half 1 digit = π(X + 1): arcs as stated. Sum 4E + 6m² + 27m +
  3(|λ₀| + |λ₂|)s + 12: correct (25m with R2).
- Step 3: Drop_ρ = N(e₀ + e₂ + 6ρ + 6) + 9N(N − 1) ≤ 2E/3 + 2m² + 6m (N(e₀ + e₂) ≤ ((m−1)/3)(2s + 3m + 1) ≤ 2E/3 + m²).
  Anchors d, d + w₁, d + 2w₁ − 2 (C(2,2) = 1), cyclic gaps w₁, w₁ − 2, p − 2w₁ + 2 ≥ w₁ + 2; the hypothesis
  α_ρ + β < w₁ − 2 for each ρ gives the three lifts pairwise disjoint inside one window of p integers, so their images are
  disjoint. The inequality w₁ − 2 − (2E/3 + 2m² + 6m + |λ₁|s) > p/5 − 2m² − 7m − (|λ₁| + 2/3)s − 7/3 ≥ 0 under (H\*)
  (w₁ ≥ (p − 2s − 3m − 1)/3, E ≤ F < p/5) is correct.
- Step 4: the pair chosen for a digit determines the position, hence the digit: injective. Σ over ≤ 12 components ×
  3 lanes = 36 error terms; Σ_A(|A| + 1)/2 ≤ (p − |H|)/2 + 6. Correct.
- Step 5: D ≤ U + 1 + |H| + |T₁′| ≤ (p + |H|)/2 + U + 7 + 36(|λ₁| + 2)s; 36·2 = 72, 36|λ₁| = 72|ℓ₀ + 1|; 73 + 72 = 145;
  3m², 1.5(|λ₀| + |λ₂|)s, constant 6 + 7 = 13: correct; m-coefficient: **18.5m as written, R2**.
- Second form: s < b/(5m): 30 + 145/5 = 59, 72/5 = 14.4, 1.5/5 = 0.3. Correct.

## 3. Corollary and the A2 line

(a) The error is O((1 + |ℓ₀|)b/m + m²) = o(b) and (H\*) holds eventually in the range: **proved** (as written).
(b) Coefficient 59 + 14.4·2 + 0.3·1 + 0.3·3 = 89; b/m ≤ 6B₃²; 89·6 = 534; 3m² < (64/3)B₃² = 21.33B₃²; 534 + 21.33 =
555.33 ≤ 556; 18m < 48B₃ (after R2: 17.5m < 46.7B₃). With C6B.1 (D ≥ 9b/10 − 311b^(2/3), read: EXPERIMENTS.md C6B.1, Part 2
§9.2) the two-sided bound |D − 9b/10| ≤ 556b^(2/3) + 48b^(1/3) + 13 holds for every odd k ≥ 21 (R5 for the small k).
**Orders (my judgement, from the proof):** the losses are b/m, s ≍ b/m and m², so b^(2/3) is forced by the balance
b/m = m², i.e. m ≍ b^(1/3) (the canonical window); s ≍ b^(2/3). No choice of j improves the exponent of this upper bound.
"9/10 is the exact asymptotic ceiling of the three-lane family in the range of (a)" is right: limsup ≤ 9/10 there and A2,
which lies in the range, attains it.

## 4. Proposition 2

(a) **Proved here:** h = 2/5 + σ₁/5, h + (1 − h)/σ₁ = 0.2 + 0.2σ₁ + 0.6/σ₁; equal to 0.9 at σ₁ = 1.5 and 2
(0.2σ² − 0.7σ + 0.6 = 0), above 0.9 for σ₁ > 2 (for σ₁ > 3, h > 1 and the bound is trivial). Outer-third choice is worse
(f(h, σ) = 1 − (1 − h)(1 − 1/σ) increases in h, decreases in σ). It is the arithmetic of one named bound, as the
report says.

(b) **The class, stated precisely (my formulation, which the report's words support):** fix data
(h_F, c_F, δ_F, w)_F for five families F on ℤ/P. A configuration is a tuple of sets T_F ⊆ ℤ/P such that T_F lies in a
union of arcs of total length ≤ h_F·P, |T_F| ≤ c_F·P, and |T_F ∩ I| ≤ δ_F|I| + O(1) for every arc I with |I| ≥ w. A
*hull–density argument* is any upper bound on |⋃T_F|/P that is a function of these data alone and holds for every
configuration. **Proved here:** at σ = (3/2, 3/2, 3) (data: square h = c = 2/5, δ = 1; thirds 0, 2: h = 3/10, c = 1/5,
δ = 2/3; third 1: h = 3/5, c = 1/5, δ = 1/3) the configuration of R3 has union the whole circle, so every hull–density
argument gives ≥ 1. **Verified by computation** (`p11-ref/prop2b.py`, P = 3000, output `prop2b_out.txt`): counts 0.4, 0.2,
0.2, 0.2; hulls 0.4, 0.2997, 0.2997, 0.5993; maximal density over arcs of length ≥ 30: 1, 0.682, 0.682, 0.351
(→ 2/3, 1/3, excess O(1/|I|)); union 1.0. Theorem 1's proof is in this class (it uses per-lane hulls and the per-lane
local density of Lemma A, which the construction also satisfies with three lanes per family by repeating it with period
P/3). That the real members at such σ exist and behave so is **not** claimed by the report and not checked here.

## 5. Computation

`p11-ref/refcheck.py` (written from Part 1 §1, Lemmas 3, 5, 6 and the report's Steps 1–5 before I read `hullcheck.py`):
builds n from the definition as an exact integer, computes n², n³, their true base-2ᵏ digits, D(n), and at every used
position compares Lemma 5's formula with the true digit; then the 12 hull arcs (lane extremes computed directly), |H|,
the check that every **true** digit ≤ p − 1 of thirds 0, 2 and the square lies in H, the components of H^c, Step 3's
widths, overlaps of the projected middle intervals, |T₁′| from true digits, Lemma B per lane against
A′ = H^c ∪ (H^c − 1), and Step 5. Run on the M4: `nice -n 19 timeout 120 python3 -I refcheck.py k j ℓ₀ aN aD cN cD`,
outputs `run_k19_l1.txt`, `batch1.txt` (16:09–16:11 UTC).

**Verified by computation:**
- k = 19, j = 6, ℓ₀ ∈ {1, 2, −3, 0}, phases (56/180, 68/180): n ∈ I_b; formula vs true digit: 0 mismatches at all
  452,288 used positions each; D/b = 0.65934, 0.65008, 0.66049, 0.58170 (the last three equal the report's
  `k2_ell0_k19.txt`). (H\*) fails here (208,843 > p/5), H covers ℤ/p and the middle intervals overlap: Theorem 1 does not
  apply at k = 19, as expected.
- k = 21, j = 5 (canonical), seven members: (ℓ₀; phases) = (1; 56/180, 68/180) [A2], (−1; 53/180, 67/180) [A1 phases],
  (0; 1/7, 5/11), (2; 1/7, 5/11), (−3; 56/180, 68/180), (4; 3/10, 2/3), (−6; 1/7, 5/11): (C) and (H\*) hold; n ∈ I_b;
  0 formula mismatches over 1,549,912 used positions; U = 547,240 ≤ 549,433; every Rise and Drop bound holds; square
  arcs ≤ E/3 + 2m/3 (R2); |H| ≤ its bound (e.g. A2: 1,490,892 ≤ 1,546,040); **0 true digits of thirds 0, 2 and the
  square outside H**; ≤ 12 components; middle widths 268,841–295,450 < w₁ − 2 = 697,482, 0 overlaps; |T₁′| ≤ bound;
  Lemma B holds on all 21 lanes; D ≤ U + 1 + |H| + |T₁′| ≤ (p + |H|)/2 + U + 7 + … ≤ stated bound. Exact D/b: 0.716
  (A2), 0.631, 0.520, 0.581, 0.711, 0.580, 0.558. The stated bound is 1.28b to 1.65b.

**What it can and cannot support (my judgement):** it confirms the digit formulas for ℓ₀ ∉ {±1} against true digits
(the record had only ℓ₀ = ±1), the containment of every true exterior digit in H, Step 3's disjointness and each
inequality on these instances. It cannot test the theorem's content: at k ≤ 21 the final bound exceeds b, the
intermediate bounds are loose (|T₁′| against its bound: a factor 2.7 at k = 23 for A2, up to 10⁴ for A1's phases), and no member here comes near 0.9b. The 9/10
ceiling rests on the written proof alone. - k = 23, j = 6, A2 (ℓ₀ = 1, 56/180, 68/180), `run_k23.txt` (16:14–16:15 UTC, after a busy count of 4): (C), (H\*)
  hold; n ∈ I_b; 0 mismatches over 7,259,528 used positions; 0 true exterior digits outside H; |H| = 6,387,504 ≤
  6,761,344; middle intervals disjoint; |T₁′| = 757,955 ≤ 2,026,773; D/b = 0.79897 (equal to Part 1 §7's value); stated
  bound 1.198b.

**Their scripts (read after mine).** `hullcheck.py` checks formula digits (not true digits) at k = 21, 23 and uses
25m, 17.5m, a T₁ error 18 + (36|λ₁| + 72)s and (H\*) with +6: these differ from the text's constants (the text has 27m,
18m, 6, +3). The text's constants are the ones the proof supports (with R2); the inconsistency is cosmetic.

## 6. Labels and the public sentences

[P] items that lean on non-proved record items: Corollary 1(b) at k = 21–25 and its two-sided form at 21–29 (R5,
computed (C) and (Q)); the application of Proposition 2 beyond q = 3 (R6, derived lane calculus). Theorem 1 itself and
Corollary 1(a) lean only on proved, twice-checked Part 1 lemmas. §2 item 5's G/used = 0.927 is not re-checked (my run
gives D/b = 0.711 for ℓ₀ = −3, consistent with their G/b = 0.680 there).

**Public sentence for P11 (two sentences):** "On one slice of the two-breakpoint skeleton (C6B's three-lane members: q = 3,
γ = 6, odd k, any block slopes and phases) a written proof, refereed once and not in Lean, gives D(n) ≤ 9b/10 + O((1 +
|ℓ₀|)b/m + m²), so the ceiling 9/10 holds there whenever m → ∞, m²/b → 0 and ℓ₀/m → 0, and Theorem A2 is sharp to
O(b^(2/3)). The ceiling for the rest of the two-breakpoint family, and any cap below 1 for general reset geometries with
short lanes, remain open; the hull-and-density bookkeeping of that proof provably gives no cap below 1 at one other
point of the family's model (outer lane steps 3s/2)."

## Paragraph for DEAD-ENDS.md (referee's addition)

The report's own §8 paragraph stands (with R3). Addendum: Proposition 2(b) is a statement about the hull–density model;
whether real members with outer steps summing to more than 2s exist with the same data has not been checked.

## Rules

Followed: worked alone; wrote only in `W2/p11-ref/` and this file (and `~/claude/w2-p11ref/` on the M4); nothing under
/tmp or /dev/shm; one ivory run (prop2b.py, under a second, `nice -n 19 ionice -c3`, 1.5 GB cap, `timeout 60`, load 0.56
read first); M4 runs nice 19, one process at a time, busy count read before each start (readings 4, 3, 4, then 5 four times while I waited and wrote, then 4
before the k = 23 run); no model name in files; times from `date -u`. One deviation: the first M4 batch (16:09 UTC)
was started right after the single k = 19 run without a fresh busy count (the last reading, 3, was a minute old); it
failed at once on an argument-quoting error and was rerun after a fresh count of 4. Nothing pushed or sent.
At the end nothing of mine runs on ivory or the M4 (checked by `ps`, see hand-back).

Files: `W2/p11-ref/refcheck.py`, `run_k19_l1.txt`, `batch1.txt`, `run_k23.txt`, `prop2b.py`, `prop2b_out.txt`.
