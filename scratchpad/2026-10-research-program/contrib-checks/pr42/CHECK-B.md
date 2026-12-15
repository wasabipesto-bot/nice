# PR 42 (`seven-bridge`, issue 41; strengthens PR 32): referee B (2026-12-15, finished 10:24 UTC)

Contribution: `~/.cache/nc-steward/pr42/contrib/lumen/seven-bridge/` (PROOF.md, NOTES.md, Margin.lean read; scripts
not run). It edits S7 = `contrib/lumen/cofactor-seven/PROOF.md` (PR 32). My files: `contrib-checks/pr42/B/`
(`FIRST.md` written before the proof; `margins.py/.out` = S7 at the new size; `margins2.py/.out` = this proof;
`ends.py`, `sep.py`; `validate.out`, `run_*.out` from eventeo `~/research/contrib-check-pr42-b/`).

## Verdict

**PROVED AS STATED** (relative to the same refereed inputs as S7: XII-5 Lemmas 1–8, XII-9 Theorem W, XII-7 Lemma R,
[C12]). No gap found; two cosmetic slips.

## Statement that may be recorded

For every prime P with 7P ≥ 16,000,000 (P ≥ 2,285,715; the smallest is P = 2,285,741), m = 7P, b = 7P + 1: every
digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10. Hence base 7P + 1 has no nice two-run number (closing argument
of XII-14 Theorem U, via S7 §5: u + v = L > m/5, u ≤ K(a), v ≤ J(c), J(0) = 0, J(m) ≤ 1, K(m) = 2; Corollary 7 not
needed). It settles (O7) of XII-14 §6 for every prime P ≥ 2,285,715. With the exact run to b ≤ 16,000,000 (once
finished; this proof does not use it), d = 7 is closed for all P; until then 142,857 < P < 2,285,715 stays open.
No class is left out.

## Foundations (S7 at P ≈ 2.29·10⁶, own exact computation, `B/margins.out`)

With S7's constants these fail at P = 2,285,741 (least P where each closes): √m/T < .004 (3,571,443) and the §2
reduction C1 + 13·.026 < .5 with C1 = 2b√m/T² + 8/b³ (3,483,818; C1 = .2000 here) — the two binding margins; §3
separation 16·45³ + 8³·64² < P (3,555,152); §3 sin² cost < .121 (3,512,666); §4 |t| ≥ 2 exclusion (2,565,529); §4
separation 144·26³ + 7·40³ < P (2,978,944); Lemma R count (H/P)(S/P)(.114)√P > 1 + 8/√P (2,492,875). Thin one:
|d₀| ≤ .639 (exact .637006), P-independent; unchanged and still holds. Odd wall 9100·245 ≤ P holds.

## How each is lifted (all re-derived and recomputed exactly, `B/margins2.out`, 0 failures at 2,285,741, 2,285,743, 3,603,619)

- **W mass kept.** (1) with |U(−h)| = |U(h)|, |V| ≤ 1 (median probability): ½ ≤ C1 + max|U(jP)|·Σ_{j≤13} 2W(jP/b).
  Σ 2W(j/7) = 6.5 exactly (W(t) + W(2−t) = ½, 2W(1) = ½), even j: 3; 2W is 1-Lipschitz and |j/7 − jP/b| < 2/b, so
  < 6.51, < 3.01. Correct. C1 = .2000 < .201; η = .045 (.4940 < .5); √.045 > .21.
- **Residues:** |τ| ≤ 130.73 (< 132), j = 7: 30.3, |t| ≤ 4.333 → 4. Odd wall: residue ≤ 196, 9100·196 = 1,783,600 ≤ P
  (replaces 100·7·13·245); end bound .5P + 553 + √(182P) < .7P. Odd wall only for odd reduced q; t, τ odd for even q.
- **§3 separation** |r| ≤ 5: 16·45³ + 125·64² = 1,970,000 < P; 2-adic argument as S7. Tail |r| ≥ 6: |u| ≥ 4,
  |c(u)| ≤ 1/(2π(15/16)u³) < .2/u³, total ≤ .01875 < .019. |V(jP)| ≤ .049 < .050; .151 + 3.01·.379·.050 = .2080 < .245.
- **§4**: |t| = 3 excluded (.339 < .5). R = ⌊.124P⌋: arc 2R < .249P − 8. Separation |r| ≤ 45, |ν| ≥ 23:
  144·22³ + 7·45³ = 2,171,187 < P, v₇ argument. M ≥ .1213 (> .120). Lemma R hypotheses (T_i ≤ P, odd prime, unit
  leading coefficient) as in S7.

**Binding inequality at the new cutoff:** √m/T < .005001 (value .0050000, chosen to close at P ≥ 2,284,815) feeding
C1 < .201 (.2000); the substantive thin one is the Lemma R count, (H/P)(S/P)(.120)√P = 1.0130 vs 1 + 8/√P = 1.0053
(closes from P ≈ 2,251,000). Others close at: C1 < .201 2,263,055; sin² cost 2,255,572; separations 2,171,187,
1,970,000. Every quantity is monotone through T ≥ .35P − 3.5, ⌊cP⌋ ≥ cP − 1 and √P, so all hold for P ≥ 2,285,715.

## Slips (no effect)

1. §2 "(1 − 13·180/m)/12 > .08" keeps S7's 180; the residue is now ≤ 132 (both true).
2. §2 "|τ| ≤ 64" means ≤ 63 (τ odd).

## Exact tests (eventeo, own stdlib code, one niced process, ~4 CPU-min total)

`ends.py` validated against four XII-14 bridge.c ends (K = 560,667 at b = 9,175,608 etc.): all match. Every digit
of the classes 7 | x, qY ≡ t (q ≤ 13, |t| ≤ 6 or 4), 7 ∤ x, qx³ ≡ τ (q even ≤ 12, τ odd ≤ 63; odd q, |τ| ≤ 30), plus
random digits, at P = 2,285,741 (932 digits), 2,285,743 (1,104; P ≡ 1 mod 3), 3,000,017 (880): **no end ≥ m/10.**
True room: largest .0566m (odd class q = 1, t = 1) and .0561m (even class q = 2, t = −1, P = 3,000,017); unit
classes ≤ .0006m; random ≤ .0006m. Separations on real digits: min |ν| ≥ 21,988 (need 46) and ≥ 535 (need 23).

## Lean (`Margin.lean`, not compiled by B)

Scan: only `#print axioms` (×2). `widths`: for integer P ≥ 2,285,715 the floors give H/P > .015999, S/P > .348999,
R/P > .123999, 2000R < 249P − 8000, 1511² < P. `rectangle`: real algebra, t ≥ 1511, H ≥ .015999t², S ≥ .348999t²,
R > 0, M ≥ .12 ⇒ (t + 8)HSR < (H²/t²)S²RM. It proves no analytic step (not M ≥ .120, not Lemma R, not the theorem).

## Not checked

XII-5 Lemmas 1–8, XII-9 Theorem W, XII-7 Lemma R, [C12] not re-proved (referee reports exist; hypotheses checked).
S7 steps reused unchanged were re-read, not re-tested. No all-digit run of a base in range (1.6·10⁷ digits). W sums
3a, 3b and 2W(6P/b) + 2W(12P/b) checked in floating point plus the exact identity.

## Rule breaches

None. Nothing under /tmp; no contributed script run; referee A's files not read; nothing of mine running on ivory or
eventeo (checked 10:23 UTC).
