# PR 232, referee B: first statement (written after the claim and the record, before the Lean proofs)

Written 2026-12-29 after 00:14 UTC (date -u), from O §2, §3.4, §5–§7, C4.37 §2.1–2.2, C4.44 §3.1–3.2, the notes of 228/232.

**Objects.** p prime, R prime to p, b = pR; depth a: y uniform mod p^a, y ≡ a₀ mod p; words V_{e,a} = R^a(R^{−a}y^e mod p^a),
e = 2, 3, read units first, square then cube; weight ∏_c F_c(k_c), F_c(k) = p^k/(m_c)_k for k ≤ ⌊p/2⌋, 0 above, m_c = p − 1[c=0];
zero on a repeat or zero letter. Draw of (2) at (i, l): from the depth-j = i − l root, l further pairs, each letter uniform
among the spare letters of the bin fixed by divisibility, killed when the bin's count is already ⌊p/2⌋.

**S1 (O §6, C4.44 §3.1 last bullet).** For every i with d < i ≤ s, j = i − h, h = n + 1, the draws of (2) at (i, h) [block width
m_i = ⌊i/100⌋, or ⌊i/(100(A+1))⌋] and at (i − 1, n) [width m_{i−1}, equal to m_i or one less] have the same lower depth j and,
for EVERY lower root (with its weight M_j, the same object on both sides), the law of the first n new pairs of the long draw
equals the law of the n pairs of the short draw, as sub-probability (killed) measures on the shared 2(j + n) letters, cap
rule included; with deadlines evaluated on the path (C4.44). Equivalently for every payoff g of the shared path:
E_long[J·g] = E_short[1_surv·g], J = survival through n pairs only, the last pair NOT tested.

**S2 (O §6).** Hence the positive term with the last pair's survival dropped bounds the long one from above.

**S3 (O §7, f = 1).** On D_j < 1/10 both draws have mass one (no cap can intervene in h pairs); elsewhere
(short mass) − (long mass) ∈ [0, M_j]... the record says "at worst minus one per unit of starting weight". Hence
ν_i 1 ≥ ν_{i−1} 1 − ν_j{D ≥ 1/10} − 2ε_{i−1}, for d < i ≤ s, ε_a the (2) error at depth a (ε_i ≤ ε_{i−1}).

**What would refute a formal version.** A root where the two stopped laws differ (e.g. a split change m_i = m_{i−1} + 1 that
moves the frozen block, or a different inverse at depth j); Z < 0 or Z > M_j; Z ≠ 0 at a root with slack; the slack
condition being false on D < 1/10 for some allowed p (floors, bin 0 with p − 1 letters, small p).

**Small exact cases.** p = 5, 7, 11, 13, 23; R = 2, 3, 4, 5, 6; j = 1, 2; n = 0, 1, 2; both m = m′ and m = m′ + 1 with r ≠ r′;
every lower root; measures compared path by path; Z, exit mass, slack. The step theorems need 100^(2000N) ≤ p³: unreachable.

**Where I expect it to fall short.** (1) The long side "stopped after n new pairs" is not 228's `drawn` at depth i: the
link to ν_i must go through a statement that the full killed draw = stopped draw × last-pair kernel (mass only?) — the
partial-indicator form E[J·g] for a general g of S_+ (needed by O §5–§6 for exponential tests) may be missing, and the
unkilled last-pair kernel probably is not defined. (2) The event {∃s: λ_j − H_s ≥ 1/10} versus D ≥ 1/10: one-sided,
bin-test normalisation (|bin| = p, also for bin 0), target λ_j^1. (3) Slack 2(n+1) (both letters can fall in one bin).
(4) λ_j ≥ 3/4 and 20(n+1) ≤ p as extra hypotheses: met in range for large p; the bound on E_j itself stays written.
(5) Ranges of `fixed_step`/`variable_step` against R1 (n = 800, widths ⌊a/100⌋), C4.37 at A = 9 (n = 1129), C4.44 (n growing).
