# Referee report on `W3/C4-QC.md` (conjecture 4, leg 3: the bookkeeping, Lemmas A and L, Corollary L′)

Brief: `W3/BRIEF-C4Q-REF.md` (rules) and the director's message of 2026-12-24 (scope). My files: `W3/c4qc-ref/`
(`qc_ref.py` with my transcription `pinned_ref.py`; outputs `L.out`, `Lp.out`, `A.out` from the M4 folder
`w3-c4qc-ref`). Started 19:22 UTC (`date -u`). No code of the author's was used. The report does not prove (C)
and does not claim to.

## 1. Verdict table

| # | Statement | Verdict | One line |
|---|---|---|---|
| 1 | Bookkeeping: s ∈ [(b − 6)/10, (b + 3)/10], fixed by b; d ≤ (b + 3)/5 | **proved** | L ≥ (b − 1)/5, s ≥ (L − 1)/2. |
| 2 | Family G: s − r = ⌈log_b(3(Mx(b−1)+2))⌉ − e ≤ (2s+e)log_b P + e·log_b Q + log_b(3b) + 1 − e | **proved** (arithmetic) | Uses Mx(b − 1) + 2 ≤ Mx·b. The cube list on the same levels is asserted, not written out; it holds by the same estimate with 3U²(M′ + 1) in place of 3U(M′ + 2). |
| 3 | o(b) exactly when log_b P → 0; Θ(b/ln b) for bounded P | **proved** | s = Θ(b). |
| 4 | "Lemma Z then fails" | **true after rewording** | Lemma Z stays true; what fails is Corollary GZ: for P ≤ b^(1/3 − ε) and large s the only zero-window suffix of family G is y = 0. |
| 5 | Lemma A | **proved as stated** | All integers of the node's square (cube) interval share its common top; positions p of an interval of length W take ⌊W/b^p⌋ + 2 consecutive values at most. |
| 6 | Lemma L | **proved as stated** | Every step checked; also for b divisible by 3 (only 2 must be invertible). |
| 7 | Corollary L′ | **proved under its hypothesis** | The hypothesis is never met by the true digits (§3). |
| 8 | (K) | **not precise enough yet** | §4. |
| 9 | Suffix-side sentence ("only P pairs on a line") | **asserted, labelled [J]; true, not proved in the text** | Two-line proof in §2. |

## 2. Details

**Lemma L**, step by step: τ(σ + 2) ≡ τ(σ) + 3; per parity class the τ are T + 3k mod b; Λ = 3m − 2 < 2b; the
preimage of [0, ℓ) mod b meets an interval of length < 2b in at most 3 runs; a run of λ integers holds ≥ (λ − 2)/3
of one class mod 3; an empty class (ℓ = 1) gives a negative, still valid, bound. Correct. **Corollary L′**: with
ℓ = ⌈0.7b⌉ and b ≥ 90 the minimum is ℓ; (2/3)(ℓ − 6) ≥ 0.4667b − 4 > 0.4b + 2.2 ≥ 4s + 1 for b ≥ 94; each used
digit removes ≤ 1 point as σ (2 invertible) and ≤ 1 as τ (3 invertible, b prime to 3); the diagonal one point.
Correct.

**Suffix sentence.** For y ≡ 0 (mod Q^s), i < s: y_i·P^i·Q^i ≡ −(y mod b^i) (mod Q^(i+1)) fixes y_i mod Q, so
P choices; digit i of y² is 2y₀y_i + (terms of lower digits) mod b with y₀ ≡ 0 (mod Q), so over the coset
y_i = r + Qt it varies by 2y₀Qt, an affine function of t ∈ [0, P); likewise the cube digit. So the pairs form an
affine image of P points (a "line of P points"). The consequence "fails for bounded P as soon as about P digits are
used" is heuristic.

**(K).** Missing for an attackable statement: the quantifier on b (all large b prime to 6?); that the chosen x must
lie on the Mx(b − 1)-grid of Lemma R2 with the residue r₁ and in I (the rule chooses free digits of x, but below
the grid level x is not free); what "looking ahead a bounded number of levels" bounds (number of levels, cost);
and "each used digit excludes O(1) choices per level as in Corollary L′" mixes a mechanism with a conclusion. A
precise form: "for all large b prime to 6 and Z of ⌈0.7b⌉ digits there is a string of the top r digits of x,
computable in poly(b), whose two `commonTop` lists to depth r are duplicate-free inside Z". Markers are not
included.

## 3. Own checks (`qc_ref.py`)

- **Lemma L** (`L.out`): exhaustive, every κ and every ℓ ∈ [1, b], at b = 3, 5, 7, 9, 11, 13, 15, 21, 25, 27, 35,
  45, 49, 63, 75, 99, 101 (37,721 cases): 0 failures; smallest slack 3.667 where the bound is positive.
- **Corollary L′** (`Lp.out`): the inequality holds at every b in [94, 5000] prime to 6; with exact minima instead
  of the bound, the last level keeps a point at every b < 400 prime to 6 (so b ≥ 94 is an artefact of the bound).
- **Lemma A** (`A.out`): 300 random nodes (all depths) at each of b = 50, 100, 101, 151, 200, all b children each,
  pinned `commonTop` on the cylinder ends: 326,255 new list entries, 0 outside the predicted values. Not exhaustive.
- **Hypothesis of L′ against the true digits** (same run): of the 1,493 nodes whose children extend both lists,
  3σ − 2τ is constant over the children at **none**; all b values of σ available at none. The hypothesis is never
  met in the sample; by Lemma A it cannot be met at a node where ⌊W/b^p⌋ + 2 < ℓ (fewer square values than the zone needs).

## 4. Not covered, slips, what runs

Not covered: §3's walks and searches (not re-run); the slopes in §2 (ii)–(iv); the [J] parts. Runs on the M4,
busy count 0 before each: PID 21799 (19:24:16 UTC, Lemma L and L′) and PID 21828 (19:24:23, Lemma A), both ended
with their markers. Nothing of mine runs. Slips: none beyond a diff on ivory (sub-second, as allowed).
