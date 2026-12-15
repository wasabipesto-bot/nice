# PR 42 (`seven-bridge`, issue 41): referee A

Contribution: `~/.cache/nc-steward/pr42/contrib/lumen/seven-bridge/` (PROOF.md, NOTES.md, Margin.lean; scripts read,
not run), on top of S7 = `../cofactor-seven/PROOF.md` (PR 32, refereed PROVED AS STATED twice:
`contrib-checks/pr32/CHECK-A.md`, `CHECK-B.md`). Working files `contrib-checks/pr42/A/` (FIRST.md written before the
proof body; `margins.py` + `margins_at.out`, `margins_least.out`; `ends42.py` + `*_2285741.out`, `*_2285747.out`; Lean
logs). Compile and exact tests on eventeo, `~/research/contrib-check-pr42-a/`.

## Verdict

**PROVED AS STATED** (relative to S7 and its refereed inputs: [C12]; XII-5 Lemmas 1–8; XII-9 Theorem W; XII-7 Lemma
R). No gap; two expository slips below.

## Statement that may be recorded

For every prime P with 7P ≥ 16,000,000 (smallest P = 2,285,741; m = 7P, b = 7P + 1): every digit 1 ≤ x ≤ m − 1 has
J(x) < m/10 and K(x) < m/10; hence base 7P + 1 has no nice two-run number (S7 §5 = closing argument of XII-14
Theorem U; no Corollary 7 needed). Contains (O7) of XII-14 §6 for these P. **Open for d = 7:** 142,857 < P ≤ 2,285,714
until the exact run to 1.6·10⁷ finishes; it then covers exactly P ≤ 2,285,714, so with this proof every prime P is
settled for cofactor 7.

## How the three old binding margins are lifted (each re-derived)

1. **√m/T < .004** (S7 §1) → **< .005001**, absorbed by keeping the W mass: W(t) + W(2 − t) = 1/2 and 2W is
   1-Lipschitz (2W′ = (cos πt − 1)/2), so Σ_{j=1}^{13} 2W(jP/b) ≤ 6.5 + 13·13/(7b) < 6.51 and the even-j sum < 3.01
   (|j/7 − jP/b| = j/(7b)); numerically 6.5000004, 3.0000002. Median: .2000 + 6.51·.045 = .49395 < .5, so |U(jP)| ≥ .045
   for some j; √.045 > .21; |τ| ≤ 130.73 → 132 (7 ∤ x), |t| ≤ 4.333 → 4 (7 | x).
2. **§3 separation 16·45³ + 8³·64² = 3,555,152** → separation only for 1 ≤ |r| ≤ 5: 16·45³ + 5³·64² = 1,970,000 < P;
   the 2-adic argument is unchanged. Tail |r| ≥ 6: |c(u)| ≤ 1/(2π|u|(u² − 1)), |u| ≥ |r| − 2 ≥ 4, total
   (1/π)Σ_{n≥4} 1/(n(n² − 1)) = .01326 < .019 (their .01875 also < .019). |V(jP)| ≤ .019 + 1.5·.020 + (7/2T)² < .050;
   final .151 + 3.01·.379·.050 = .2080 < .245.
3. **|d₀| ≤ .639** is P-independent (exact max over even q at P = 2,285,741: .63701; stated form .638753); kept.
   The **count** (old .0159·.348·.114·√P) is the one rebuilt: R = ⌊.124P⌋ (arc .249P − 8 > 2R), separation for
   |r| ≤ 45 with |ν| ≥ 23 (q²ν³ ≡ 7r³; 144·22³ + 7·45³ = 2,171,187 < P; 7-adic orders mod 3), M ≥ R/P − (P/(3.14·23S))²
   − P²/(3.14²·45²RS) = .121268 > .120.
- **Odd wall [X9.W]** (statement as quoted in XII-14 §1: G = 7, M = P, q odd ≤ 13 after reduction, M ∤ τ,
  M ≥ 100Gq|τ|): residue ≤ max(132, 49·4) = 196, 100·7·13·196 = 1,783,600 ≤ P; P/2 + 553 + √(182P) = .509P < .7P.
  Used only for odd reduced q; no inverse mod 7.

## Margins (exact floors, Fractions; `margins_at.out`, 0 failures at 2,285,715, 2,285,741, 10⁸ + 7)

Binding as written: **√m/T < .005001** (true .00499998547 at P = 2,285,741, relative margin 2.0·10⁻⁴; first holds
at P = 2,284,815). Then the count: stated 1.01301 vs 1 + 8/√P = 1.00529 (0.76 %; closes 2,251,243; with true floors
and true M bound 1.02375, closes 2,204,438); median cost .2000000 < .201 (closes 2,263,061); sine cost .1500 < .151
(closes 2,255,566); separations close at 2,171,188 and 1,970,001; odd wall at 1,783,600. All are monotone in P above
the cutoff (floor lower bounds ⌊cP⌋/P ≥ c − 1/P, T ≥ .35P − 3, √P).

## Exact tests (own code, eventeo, one niced process; digit formulas re-validated on m = 77, 707, 7063: 0 mismatches)

P = 2,285,741 and 2,285,747 (both ≡ 2 mod 3): all classes 7 | x, 1 ≤ q ≤ 13, 1 ≤ |t| ≤ 4 (104 digits each); 7 ∤ x,
all q ≤ 12 even, odd |τ| ≤ 131 (684 each); odd q ∈ {1,3,5,9,11,13} (684, at 2,285,741); 2,000 + 15,000 random
digits. **No end ≥ ⌈m/10⌉.** Largest: K = 899,973 = .0562m (7 | x, q = 1, t = 1).

## Lean

Margin.lean: scan clean (only `#print axioms`). Compiled with `-DwarningAsError=true`, exit 0; own AxA.lean, exit 0;
both theorems depend on [propext, Classical.choice, Quot.sound]. `widths`: the integer floor facts (H, S, R ratios,
2000R < 249P − 8000, 1511² < P). `rectangle`: the count inequality given H, S, R, M lower bounds and t = √P ≥ 1511.
Not proved in Lean: M ≥ .120, the Fourier argument, the theorem.

## Slips (no effect)

1. §2 "|τ| ≤ 64" for the remaining class: really |τ| ≤ 63 (τ odd, |τ| ≥ 64 already excluded).
2. §2 tail constant .4(4⁻³ + 1/(2·4²)) is quoted by analogy with S7's offset bound without the derivation; the
   direct bound above (.01326) confirms it.

## Not checked / rule notes

Not re-proved: S7's cited steps unchanged here (Lemma 8 form of (2), Σ|c| < 1.5, Lemma R, rounding test), relied on the
two PR 32 reports. No all-digit run (16·10⁶ digits too costly). While adding my line to PLAN-2026-12-13.md I saw
referee B's one-line State entry (after all my results were computed); I read none of B's files.
