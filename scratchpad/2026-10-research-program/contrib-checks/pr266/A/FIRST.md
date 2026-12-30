# PR 266, referee A: what I expect before reading the proofs (written 2026-12-30)

Read so far: the record (C4.36 §§2, 6, 7; entries C4.49, C4.63 to C4.65), the notes' statement section and proof
map of `exceptional-sum/NOTES.md`. Not yet read: any Lean file of 266 or 264. (Corrected later the same day: the
first version gave a clock time not read in the same call; removed. The proof map of the notes, lines 71 to 123,
was read before this file was written.)

**The statement, in my words.** For every prime p, every R > 0 prime to p, every unit a₀ < p, every sequence of
inverses v with R^i v_i ≡ 1 (mod p^i) at every i, every d, s with e^(2 log p/5) ≤ d ≤ s, s > 0, 8s ≤ b = pR, every
M and extras with `Average.Data extra (s−1) n s M`, every real K with max(1, C) ≤ K ≤ log p/100 (C = coeff n M),
with 10000·H·L ≤ log p, L = (a+1)(n+46), and in one of two rows (R² ≤ p^15, a = 8, H = 1, n = 800; or R ≤ p^a,
H = a+1, n = (a+1)((a+1)²+a+2)+a+10): IF for every 1 ≤ i ≤ d, A_i = ν_i V_i(t_i) ≤ p·N_*, THEN ν_s 1 ≥ ν_d 1 − 1/(4p).
ν is the unnormalised weighted average over p^(i−1) roots (mass not 1), N_* the full signed slot count.

**The record it replaces.** C4.36 §7: for d < i ≤ s, ν_i 1 ≥ ν_(i−1) 1 − p^(O(1)) e^(−p^(1/4)/10) − 2ε_(i−1); at most
p^8 steps; with §2, ν_s 1 ≥ 1 − o(1). The exceptional term bounded through "the potential contains the exponential
of the maximum absolute discrepancy" and §6.2's max A_i ≤ p^(O(1)). The record's sum of 2ε over p^8 steps needs
ε_(i−1) = o(p^(−8)) — the record says nothing; a total of s·(1/b) ≤ 1/8 would NOT give 1 − o(1). Hence the new
2E ≤ 1/(pb).

**What would refute it.** (1) `bad` at lower depth j not implying D_j ≥ 1/10 for the family's bin at deadline s
(e.g. if the bin centre at deadline s is λ_s, not λ_j, or the spare fraction is out of p − 1 for bin 0);
(2) the exceptional event of C4.49's step at a different depth/root/width than the one bounded; (3) ν_q 1 of C4.49
(`originalMass`, a split-width object) not equal to Average.nu with payoff 1; (4) Delayed.enough applied with pR
where the lemma ties R to the family (then the substitution is not free); (5) the delayed bound of 264 used at a
j where its hypotheses (U at 1..d, Ready at j, the range m ≤ s) fail, e.g. j < 1 at the first short depth when
d − n < 1, or j > d needing the iterate; (6) arithmetic: e^(X/4) ≥ 30X³ needs X large (true from X ≥ 10000);
log N_* ≤ LX needs care with R(s+1) and b^40 (s up to b/8); (7) the conclusion being vacuous because the
hypotheses cannot hold together (K ≥ C ~ 1.8·10^775 forces log p ≥ 1.8·10^777: satisfiable in formulas only).

**Small exact cases.** detect on enumerated roots at small (p, R, j) (equality 1/10 needs 10 | p-ish denominators:
λ_j − H ≥ 1/10 exactly when p·(1 − 2j/b) − #spare = p/10, so p a multiple of 10 or b-denominator effects; p prime
cannot hit exact equality with R = 1 unless 10 | ... — expect equality only with composite p); the error
arithmetic at p = 2, R = 1, N = 2; the telescoped sum on synthetic step inequalities.

**Where I expect a proof of this shape to be weakest.** The joins between packages: (a) the identity of the
object ν across C4.49 (split widths, `originalMass`), C4.65 (`Average.nu`) and 264 (`A`); (b) j = i − n ≥ 1 and
the 264 iteration's hypotheses at every j used; (c) the substitution in `enough`; (d) the conversion of
log N_* (which contains b^40 and s) into a power of p; (e) "exp(jc) ≤ exp(sc)" needs c ≥ 0 (fine) but also that
the 264 bound is stated for m ≤ s with m = j. I also expect the result to be vacuous at every computable size
and to give no lower bound on ν_d 1.
