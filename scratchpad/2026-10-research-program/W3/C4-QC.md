# C4QC: conjecture 4, leg 3: statement (C), square and cube lists designed together

Brief: the director's message of 2026-12-24 (leg 3; rules of `W3/BRIEF-C4Q.md`). Files: `W3/c4qc/`. Earlier legs
(frozen): `W3/C4-Q.md` = [Q1], `W3/C4-QS.md` = [Q2]. Labels [P] proved here, [C] computed, [J] judgement, [L] read.

## State and next step

- **[Director's note, 2026-12-24 20:02 UTC, from the SECOND referee's report `W3/C4-QCE-REFEREE-2.md` (a slow reading with
  exhaustive tests; the text below is otherwise the author's and unchanged).]** Every [P] statement of this report
  holds. Sharper forms found: Lemma A with ⌈W/b^p⌉ + 1 values; Lemma L with additive constant 1/2 in place of 6;
  the undesigned levels are s − r = ⌈log_b(3(Mx(b − 1) + 2))⌉ − e exactly; the cube list holds with the SAME depth
  r as the square list (a proof by concavity is in that report's §2.1; the first referee's constant falls slightly
  short). Two defects of wording or truth: (a) "the joint design controls both lists on the same levels" is true
  per list, not jointly; (b) **"Lemma Z needs P > b^(1/3)" is false when e = 1**: the threshold is
  b^(1/3 − e/(3s)) (smallest counterexample b = 33, P = 3, Q = 11: y = 1331 and y = 2662 have zero windows). Point
  (2) of the note below ("Corollary GZ leaves only y = 0") therefore holds for P ≤ b^(1/3 − ε) and large s, not at
  every finite b.
- **[Director's note, 2026-12-24 19:29 UTC, from the referee's report `W3/C4-QC-REFEREE.md`; the text below is otherwise
  the author's and unchanged.]** (1) In the bookkeeping, the statement for the cube list is asserted, not
  derived; it holds by the same estimate (the referee). (2) "Lemma Z then fails" should read "Corollary GZ
  leaves only y = 0". (3) The hypothesis of Corollary L′ is never met by the true digits (the referee: in
  1,493 sampled nodes 3σ − 2τ was never constant over the children): the corollary is a statement about the
  idealised law only. (4) The missing statement (K) is not yet precise enough to be attacked: it needs a
  quantifier on b, the Mx-grid with the residue and the interval, a bound for the look-ahead, and the
  mechanism separated from the conclusion. (5) The suffix sentence ("with y ≡ 0 (mod Q^s) each level offers
  only P pairs on a line") is true; its two-line proof is in the referee's report.
- (2026-12-24 19:07 UTC) Started.
- (19:17 UTC) Tests done on the M4 (all foreground, each under five minutes): one-step counts, random walks,
  depth-first searches, Lemma L. Writing §0–§6.
- (19:18 UTC) **Finished.** Next step for a successor: the carry statement (K) of §4.

## Running processes

None.

## 0. Result in short

1. **[P] Bookkeeping (§1).** s ∈ [(b − 6)/10, (b + 3)/10] is fixed by b, and d ≤ (b + 3)/5. In family G of [Q2] the
   top-down design reaches s + e − ⌈log_b(3(Mx(b − 1) + 2))⌉ ≈ s − (2s + e)·log_b P levels of both lists. The
   undesignable rest is (2s + e)·log_b P + O(1) levels, which is o(b) exactly when log_b P → 0 (bounded P: Θ(b/ln b)).
   Lemma Z needs P > b^(1/3), so with bounded P the suffixes keep their window.
2. **[C] The first lead fails as stated (§2).** At a node, the entries that become final take at most ⌊W/b^p⌋ + 2
   consecutive values over ALL children (Lemma A [P]). The count of good children is therefore close to all-or-
   nothing. Measured: 16–24 % of nodes have no good child for half-size zones, at b = 100 and 200, in every mantissa
   range tried (`onestep.out`). It is not "ℓ₁ℓ₂/b up to an error in λ, λ′ for every offset".
3. **[P] The sharper lead, idealised (§2).** Lemma L: for odd b, Z = [0, ℓ) and every κ,
   #{(σ, τ) ∈ Z² : 3σ − 2τ ≡ κ} ≥ 2(min(ℓ, 3⌊ℓ/2⌋ − 2 − (b − ℓ)) − 6)/3. Exact minima computed (`linecount.out`);
   bound checked on 2,696 cases with no failure. Hence, **if** the one-step law were exact (slopes 2 and 3, digits final
   when set), one zone of ⌈0.7b⌉ digits would give a deterministic construction to depth s for all b ≥ 94 prime to 6.
4. **[C, J] The real law (§3).** The slopes are not integers and the new digits are provisional (windows of about 3
   and 4 values). With windows required inside the free zone, the worst-case count reaches only about depth 0.04b
   < s. Random walks among valid children survive to full depth in 6–35 % of walks at b = 101, 1–24 % at 151 and
   0–7 % at 199 (zones of 70–90 %). The rate falls with b. Depth-first search with disjoint 40 % + 40 % zones finds
   full prefixes at b = 100 and 200 (no divisibility, no markers).
5. **The one missing statement: (K) of §4,** a carry-resolution lemma that turns the provisional windows back into
   the idealised count of item 3.

## 1. Bookkeeping [P]

- L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, so (b − 6)/10 ≤ s ≤ (b + 3)/10; e = L − 2s ∈ {0, 1}; all fixed by b. Proposition E of
  [Q2] has 5d − 3 ≤ b ≤ κd, so d ≤ (b + 3)/5 and the all-ones vector needs d markers among |D(x)| ≤ 2s entries.
- Family G ([Q2] Proposition G): Mx = P^(2s+e)Q^e. A prefix is a multiple of Mx·(b − 1) near a prescribed real
  value (Lemma R2 of [Q2]). Its top digits can be designed down to r = s + e − ⌈log_b(3(Mx(b − 1) + 2))⌉ levels; below
  that x is fixed by the grid.
  - log_b Mx = (2s + e)·log_b P + e·log_b Q.
  - The undesignable levels number s − r ≤ (2s + e)·log_b P + e·log_b Q + log_b(3b) + 1 − e, for each list (the
    joint design controls both lists on the same levels).
  - Bounded P: this is (2s + 1)·ln P/ln b + O(1) = Θ(b/ln b) = o(b). For P = b^π it is about 2πs = Θ(b).
- Suffix side: Lemma Z ([Q2]) needs P > b^(1/3), so it is lost for bounded P; S(y) then contains the s window digits.
  [J] With bounded P, family G still has P^s suffixes. In the random-digit model a share of about e^(−0.35b) has E(y)
  and the window inside a zone of 0.3b, so P above about 40 suffices for (E) heuristically.
- What Theorem I of [Q2] needs: success probability 2^(−o(d)) per entry. If the designed levels succeed with
  probability ≥ 2^(−o(b)) and the o(b) undesigned levels are good with probability 2^(−O(b/ln b)) (random-digit model
  [J]), the product is 2^(−o(b)). Both factors need proofs; the second concerns only O(b/ln b) digits.

## 2. The lead, checked

**Lemma A (what one new digit of x can still decide) [P].** Let a node be the cylinder C = [lo, hi] of prefixes, and
let W = (hi·B + B − 1)² − (lo·B)² be the length of its square interval. Let p be the highest position at which the two
ends differ (below their common top). Then for every child, the entry of its square list at position p, if present,
lies among the digits at position p of the integers in [(lo·B)², (hi·B + B − 1)²] that share the common top. Those
are at most ⌊W/b^p⌋ + 2 consecutive values. The same holds for cubes.
*Proof.* A child's square interval is a subinterval of the node's (x ↦ x² is increasing), so its common top extends
the node's. The integers of an interval of length W that agree above p have, at position p, at most ⌊W/b^p⌋ + 2
consecutive values. ∎
In the lead's terms W/b^p is the slope λ (resp. λ′). So the entry made final by the new digit takes ⌈λ⌉ + 1
values at most, fixed by the parent. The entry that runs along a line with slope λ is the next lower one, which is
still provisional.

**[C] The count per node** (`onestep_test.py` → `onestep.out`; 200 random nodes of depth 6 per line; zones half and
half; ℓ₁ℓ₂/b = 25 resp. 50). Mean counts 23–62, but the share of nodes with NO child whose new entries lie in the
zones is 0.20, 0.17, 0.20 at b = 100 and 0.16, 0.17, 0.24 at b = 200, for leading digit 2–5, about b/4 to b/3, and
about 0.7b to 0.77b. The deciles run from 0 to b: all-or-nothing, as Lemma A predicts.

**Where the lead was wrong.**
- (i) The count is not uniform over offsets: Lemma A, and for the provisional digit the two-dimensional line
  count has an error of order ℓ/λ, not O(λ), unless λ′/λ ≫ b/ℓ.
- (ii) The slopes are 2m and 3m² in the units of the digit at positions 2(n − 1) − j and 3(n − 1) − j, with m the
  mantissa of x in [1, b) (not 2c², 3c³). The sharper form (m just below b) gives cell slopes 2(1 − a/b) and
  3(1 − 2a/b) (agreed).
- (iii) In the first tests the leading digits of x² and x³ had to lie in their zones, which ties the zones to the
  mantissa range: t³ < t² excludes a cube zone above the square zone.
- (iv) The depth claimed, "constant times b (ℓ₁ℓ₂/(32b))", is below s ≈ b/10 for every admissible ℓ₁ + ℓ₂ ≤ b.

**Lemma L (the idealised count, the sharper lead's item 2) [P].** Let b be odd, 1 ≤ ℓ ≤ b, Z = [0, ℓ), κ ∈ Z/b. Then
N(κ) := #{(σ, τ) ∈ Z × Z : 3σ − 2τ ≡ κ (mod b)} ≥ (2/3)·(min(ℓ, 3⌊ℓ/2⌋ − 2 − (b − ℓ)) − 6).
*Proof.* For σ ∈ Z let τ(σ) ∈ [0, b) be the solution of 2τ ≡ 3σ − κ (b odd); each σ gives one pair, counted iff
τ(σ) < ℓ. Then 2(τ(σ) + 3) ≡ 3(σ + 2) − κ, so τ(σ + 2) ≡ τ(σ) + 3. For a parity class π, with m_π ≥ ⌊ℓ/2⌋ values of
σ, the values τ are T + 3k mod b (0 ≤ k < m_π) for an integer T: the integers ≡ T (mod 3) of J = [T, T + 3m_π − 3],
of length Λ = 3m_π − 2 ≥ 3⌊ℓ/2⌋ − 2, and Λ < 2b. Let G be the integers of J lying in [0, ℓ) mod b.
- If Λ ≤ b, J injects into Z/b, so at most b − ℓ of its integers are bad: |G| ≥ Λ − (b − ℓ).
- If Λ > b, J contains a full period: |G| ≥ ℓ.
So |G| ≥ min(ℓ, Λ − (b − ℓ)). G is a union of at most 3 runs of consecutive integers (Λ < 2b). A run of length λ_i
holds at least (λ_i − 2)/3 integers ≡ T (mod 3). So class π contributes ≥ (|G| − 6)/3; add the two classes and use
Λ ≥ 3⌊ℓ/2⌋ − 2. ∎
[C] `linecount.py` → `linecount.out`: exact minima over κ (e.g. b = 1009: ℓ = 0.64b min 402, 0.70b min 487, 0.80b min
605). `lemmaL_check.py` → `lemmaL_check.out`: the bound (with −4 in place of −6, so stronger) holds in all 2,696 cases
(every odd b ≤ 101 and every ℓ; b = 151, 199, 301, 401 with ℓ a multiple of 10); smallest slack 2.33.

**Corollary L′ (under the idealised law) [P].** Let b ≥ 94, prime to 6, and suppose each level adds one final square
digit σ and one final cube digit τ with 3σ − 2τ ≡ κ (κ fixed by the history), every pair on that line being
available. A used digit then removes at most one point as σ and one as τ (3 and 2 are invertible). The diagonal
σ = τ removes at most one point. So with Z of length ℓ = ⌈0.7b⌉ a valid pair exists at each of the s ≤ (b + 3)/10
levels: (2/3)(ℓ − 6) ≥ 0.4667b − 4 > 4s + 1 for b ≥ 94. **The hypothesis is false for the true digits:** slopes are
2(1 − a/b), 3(1 − 2a/b), and the digits are provisional (Lemma A).

## 3. Tests of the real law [C]

All exact integer arithmetic with the pinned `commonTop`; programs and outputs in `W3/c4qc/`. The prefix is all n
digits of x: no divisibility by Mx, no markers.
- **Random walks** (`tree_test.py`, `run_walk.sh` → `walk.out`; leading digit b − 3 … b − 1, one common zone
  [b − ℓ, b), distinct across both lists, 100 walks each). Walks reaching full depth:
  - b = 101 (s = 10): 6, 21, 35 for ℓ = 0.7b, 0.8b, 0.9b;
  - b = 151: 1, 2, 24;
  - b = 199: 0, 1, 7.

  Mean valid children fall from about 0.8b at depth 1 to below 1 near depth s/2 for ℓ ≤ 0.8b. Many successful walks
  end with one SHORT list (e.g. lengths (9, 1), (14, 1)): the cylinder straddles a carry near the top. [J] Making a
  list short on purpose forces the other list's digits (one degree of freedom per level), so it is no route.
- **Earlier walks with two disjoint zones** (`tree_test.py` runs at b = 50–200, recorded in §2's discussion): dead ends
  by depth 2–9 in every configuration.
- **Depth-first search** (`dfs_test.py` → `dfs.out`; disjoint zones for squares and cubes, leading digit about
  0.71b–0.79b):
  - full prefixes with both lists in zones exist at b = 100 (zones 40 %, 45 %, 50 % each) and b = 200 (40 %, 45 %,
    50 %), found after 326 to 225,381 nodes;
  - none exists at b = 100 for 35 % + 35 % with leading digit 71–79 (search exhausted at 3,309 nodes).
- [J] **Reading:** valid prefixes exist with about 80 % of the alphabet for D. A walk without lookahead survives with
  probability that decreases with b (roughly a factor 3–5 from b = 101 to 199 at ℓ = 0.9b). The worst case of §2 with
  windows reaches depth about (2ℓ/3)/12 ≈ 0.04b only (ℓ = 0.7b): each used value excludes up to about 3 + 3 children once the
  provisional windows (3 and 4 values) must avoid it.

## 4. Where I stop: the missing statement

> **(K) Carry resolution.** For b prime to 6 and leading digit of x in [b − 3, b − 1], there is a rule choosing each
> digit of x from its predecessors (looking ahead a bounded number of levels) such that, for a common zone Z of
> ⌈0.7b⌉ digits, the two lists stay duplicate-free inside Z to depth s + e − ⌈log_b(3(Mx(b − 1) + 2))⌉, and each used
> digit excludes O(1) choices per level as in Corollary L′.

(K) and the idealised count give the designed part of (C) deterministically. Two pieces would still be open: the
o(b) undesigned bottom levels below the Mx-grid, and the markers (one prescribed value at a chosen level: on the line
3σ − 2τ ≡ κ a prescribed σ fixes τ, which must then be free and in Z). [J] The markers look like the easier step; a
marker at level j costs one degree of freedom out of about 0.47b points of the line. I did not prove (K). With
provisional windows required to fit, our routes give depth about 0.04b only.

## 5. The suffix side (E), briefly [J]

b-adically the bottom digits are FINAL when set ([Q1]/C4.4 Lemma B1 [L]: digit i of y² depends only on y mod b^(i+1)),
so the carry problem of §3 does not arise. But in family G, y ≡ 0 (mod Q^s): each new digit of y runs over a coset
(P choices), and 2y₀ ≡ 0 (mod Q) makes the pair (σ, κ) run over a line of P points in (coset)². A guaranteed child
needs fewer than about P/2 blocked values per coset, which fails for bounded P as soon as about P digits are used.
Large P costs (2s + e)·log_b P prefix levels (§1). So the design idea transfers only with P growing, which conflicts
with the prefix side. (E) as a count of 2^(b^c) suffixes (the referee: plausible) was not attempted.

## 6. Not covered; slips; what runs

**Not covered:**
- a proof of (K);
- prefixes on the Mx-grid (all tests used free prefixes);
- markers;
- the non-integer slopes in Lemma L (only the idealised law);
- b divisible by 3 in Lemma L′.

**Slips:**
- The first random-walk tests (two disjoint zones, cube zone above the square zone) used zones incompatible with the
  leading digits, so their dead ends at depth 1–2 mean nothing beyond item (iii) of §2.
- `tree_test.py` first checked distinctness within each list only. That is harmless for disjoint zones and was fixed
  before the common-zone walks.
- Short debugging runs (`dbg.py`, under 2 s) and `linecount.py` (under 2 s) ran on ivory at nice 19 with the address
  cap.

**What runs:** nothing (all M4 runs were foreground).
