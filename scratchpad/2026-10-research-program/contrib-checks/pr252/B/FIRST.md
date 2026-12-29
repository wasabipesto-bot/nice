# FIRST.md, referee B, pull request 252 (written before reading the contributed proofs or check.py)

Sources read for this: `W3/C4-FW.md` §2 (Lemma W, facts (a), (b)), §3 (setting, SUF⁺ steps (1)-(5), D3-D6 with
their dated notes); `EXPERIMENTS.md` C4.58; `contrib-checks/pr248/CHECK-A.md` item 1 and (f), `CHECK-B.md` G1 and (f);
the statements of `deep_trial`, `passes`, `suffix_count`, `shift_count`, `fiber`, `Bins`, `W` as printed in
`contrib-checks/compile-2026-12-29g/REPORT.md` l. 189-243; the contributed NOTES.md l. 1-58 (statement only).

## Notation (from the record)

b = pQ = 10s, gcd(p, 3Q) = 1, 3δ ≤ s, b·p^(2s) ≤ Q^δ·p^(3δ); k = s − δ, m = s − 3δ, P = p^(2s), V = p^(s+m) = p^(2s−3δ),
R = Q^(2δ), M = P·R. Seed y with p ∤ y; a < P (or any a) with a ≡ Q^δ·y (mod p^s). W(η, h) = ⌊Q^m·(η + p^s·Q^δ·h)³/P⌋.
Alphabet A with `Bins p Q L A`. Residue r. η = e + p^(2s+m)·u, Y = Q^k·η.

## The per-value statement D6 needs (my own wording)

**(PV)** For EVERY e with e < p^(2s+m), e ≡ a (mod P), and digits 0 … m − 1 of W(e, h₀) (zeros included) all in A,
there is u < b − 1 such that for EVERY h < M with h ≡ h₀ (mod V): Y < B, Y ≡ r (mod b − 1), p ∤ η, and the fibre of h
(H < M, H ≡ h mod V, H ≡ h mod R) contains at least L^(3δ) shifts H such that for every x ≡ H (mod M) both low words
of x·B + Y equal those of Q^s·y and every letter of joinWindow(b, x, Y) lies in A.

Hypotheses: those of `deep_trial` (b = pQ = 10s, s > 0, gcd(p, 3Q) = 1, 3δ ≤ s, the fit inequality, p ∤ y,
a ≡ Q^δ·y mod p^s, Bins with L), any r, any h₀. Nothing about e beyond range, class and the zone-L test; in particular
NOT membership in a set made by `grow`. a < P is not needed (only its class). L may be 0 (then the statement is
weaker but still true: passes asks L^(3δ) = 0 shifts only when δ > 0; with δ ≥ 1 forced by the fit inequality).

Why this is what D6 needs: SUF⁺ step (3) draws uniformly among ALL children whose digit lies in T ∖ E; its output is
an arbitrary zone-L-passing e (depending on private coins), read from h_p mod p^(2s−3δ) = h mod V only (D4, l. 172).
D6's bound E_h Pr[SUF⁺] ≥ Pr[match]·.03^(3δ) needs: whatever e the walk outputs, step (4)'s u yields, for each h in
h₀'s class, ≥ L^(3δ) passing top-shifts of the fibre. Also needed (separately, and already in C4.58): no dead end
in the walk (`children`, `suffix_sweep`), which makes "passes zone L" the only constraint on e.

## The sense of the uniqueness of u

Y ≡ r (mod b − 1) with Y = Q^k·(e + p^(2s+m)·u): since b ≡ 1 (mod b − 1), p and Q are units modulo b − 1, so the
congruence fixes u modulo b − 1, and u < b − 1 picks exactly one representative. Uniqueness is therefore a statement
about the residue condition alone: unique among u < b − 1; NOT unique among all naturals (u + (b − 1) satisfies the
residue but may break Y < B: by `fit` only u < b − 1 is guaranteed to fit, at the least split u = b − 1 may or may not
give Y < B). The report uses only existence (step (4): "the least u ≥ 0"), and the least such u is exactly this one.
Uniqueness is harmless but adds nothing to D6. If "works" contains the residue condition, uniqueness of a working u is
immediate; the substance is existence for every e.

## What I expect of a converse

(CV) If some u (< b − 1) works for e (the clause of PV holds for every h ≡ h₀), then e passes zone L at h₀, PROVIDED
L ≥ 1 (and m ≥ 1 to have content). Proof sketch: take h = h₀ mod V (< V ≤ M); passes gives L^(3δ) ≥ 1 shifts, take one
H; its window lies in A; digits i < m of W(η, H) equal digits of W(e, h₀) because ζ(η, H) ≡ ζ(e, h₀) (mod p^(2s+m))
(η ≡ e mod p^(2s+m), H ≡ h₀ mod V, factor p^s·Q^δ) and the Q-part of locality is trivial for j ≤ m.
Counterexample at L = 0: A = ∅ satisfies Bins with L = 0; δ ≥ 1, so L^(3δ) = 0 and S = ∅ satisfies passes; Y < B,
Y ≡ r, p ∤ η hold for the residue's u; so every e in the class "works" while (m ≥ 1) no e passes zone L (digit 0 ∉ ∅).
Needs m ≥ 1: at (p, Q, s) = (2, 65, 13), δ = 4, m = 1; at (2, 85, 17), δ = 5, m = 2. At (2, 45, 9), m = 0: lowerOK is
vacuous and the converse holds trivially, so no counterexample there.

## What would refute PV, and small exact cases

A refutation: (p, Q, s, δ, y, a, A, r, h₀) satisfying the hypotheses, an e passing zone L at h₀ and NO u < b − 1 for
which some h ≡ h₀ has fewer than L^(3δ) passing fibre shifts, or broken low words, Y ≥ B, wrong residue, p | η.
Exact cases: b = 10s, p = 2: (Q, s) = (45, 9) δ = 3 m = 0; (65, 13) δ = 4 m = 1; (85, 17) δ = 5 m = 2; (95, 19) δ = ?
(to compute; 3δ ≤ s needed). For each: every e < p^(2s+m) in class a (2^m values... in fact p^m values), every h₀ mod V
(or many), unequal bins, L = 0 and L ≥ 1, each fibre's p^(3δ) top-shifts (the Q coordinate: a few values, all of
them when R is small enough), x = H and x = H + t·M. Join by direct cubing of x·b^s + Y, digits from position 2s.
Mutants: two u (u and u + (b − 1)); class of e mod p^(2s−1); L^(3δ+1); converse at L = 0.

## Where I expect a formal statement of this shape to be weakest

(1) `lowerOK` defined at e (not at η) and at h₀ (not h): fine only by locality; check the digits match joinWindow's
digits 0 … m − 1, zeros included. (2) The quantifier "for every h < M, h ≡ h₀ mod V" inside ∃ u: u must not depend on
h (it cannot: it is fixed by the residue). (3) Whether `works` uses the same `passes` of C4.58 unchanged, with all Q
coordinates (fibre fixes h mod R, h arbitrary). (4) `count`: L^m from `suffix_count`, needs gcd(p, a) = 1 and a < P.
(5) Uniqueness may be stated among u < b − 1 only (expected). (6) The converse's use of L > 0 and of the existence of
an h in the class below M.
