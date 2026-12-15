# PR 36 (`cofactor-eight`, issue 35): referee A

Written 2026-12-15, work 09:26–10:07 UTC. Brief: `contrib-checks/BRIEF-CHECK.md`; assignment: `ASSIGNMENTS-2026-12-15b.md` §PR 36.
Contribution read: `~/.cache/nc-steward/pr36/contrib/lumen/cofactor-eight/` (PROOF.md, NOTES.md, Eight.lean read in full;
audit.py, tests.py, reproduce.sh not run). Working files: `contrib-checks/pr36/A/`.

## Verdict: PROVED AS STATED

I found no gap. Every step is proved in the text or cited from a lemma whose statement I re-read and whose hypotheses
hold (XII-5 Lemmas 1–8, XII-7 §6 Lemma R, XII-14 §1 and Corollary 8). Every explicit constant is recomputed and holds at
P = 2·10⁸ with margin, and improves as P grows.

## Statement that may be recorded

For every prime P ≥ 200,000,000, with m = 8P, b = m + 1 and 𝒦₈(m) = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)}: every
digit 1 ≤ x ≤ m − 1 not in 𝒦₈(m) has J(x) < 0.5999·P and K(x) < 0.5999·P (and J(0) = 0, J(m) ≤ 1, K(m) = 2 by [C12]).
Since L − P − 1,029 > 0.5999·P for P > 1.03·10⁷, this is (O8) of XII-14 §6 for P ≥ 2·10⁸. With XII-14 Corollary 8(c),
base 8P + 1 has no nice two-run number for every prime P ≥ 2·10⁸.

## The tension in the claim

From this result alone, **the exclusion for P ≥ 2·10⁸ is unconditional.** It is conditional only on XII-14 Corollary 8
and that corollary's own citations (Proposition E, [X8.4] = XII-8 Theorem 3 + XII-2 M2, [C12]). Both XII-14 referees
recorded PROVED AS STATED. It does not depend on the inside-class question (PR 38), for these reasons:

- Corollary 8(b) already excludes every word with both digits in 𝒦₈, through (a) and [X8.4]. The ±24 class is part of
  𝒦₈ there.
- Corollary 8(c) handles a word with one digit outside 𝒦₈. It bounds the other digit's end only by (a), the
  Proposition E bound m/8 + 1,029, which holds for every digit, inside 𝒦₈ or not. It then needs an end
  ≥ L − m/8 − 1,029 on the outside digit, which this result forbids.

A sharper end bound inside 𝒦₈ (τ = ±24, PR 38) would only matter for a different route to the exclusion, for example
below 2·10⁸. "The τ = ±24 class remains open" is a statement about that bound. It is not a hole in this exclusion.

## Gaps / slips

No gap and no substantive slip. Minor points of exposition:

1. §1: "Σ_h W(h/b)|V(h)| ≤ 2b/T" is Lemma 5 of XII-5 (the median law). The general nonnegative-weight form of (1) that
   §4.1 uses with sin² weights is the averaging of Lemma 6 with V(0) ≤ 1. It is valid, but the text does not say so
   separately.
2. §2.1: "within 8ce/P of the upper endpoint" means b{F(k₋)/m} lies within 8ce/P of the integer above it. The
   difference F(k₊) − F(k₋) ≡ 8εe/P (mod 8P) gives b·εe/P² = 8ceε/P after division by m. I rederived this, and the
   second difference formula, line by line.
3. §4.2 "at most five runs" (T·70/m < 3 gives at most four). This is harmless.

## What I recomputed and tested (`A/`)

- **Algebra, rederived by hand.** The §2 reductions (QY = 8PA + t; the g = 4 and g = 8 normalisations; q ≡ v mod 2;
  q = 1 ⇒ |v| ≥ 5 outside 𝒦₈). The §2.1 difference formulas and the S-interval length. The §3 identity
  F(k) = gQ(n) + ρ + 1 − σ/N + dₙ (also Lean `phase`). Rounding (4) with margin 4/N. The §3.1 lattice/drift bound. The
  Lemma R main term giving (5). The Fejér expansion of M and both error terms. The §3.3 separation, including the
  rational-cube step and the derivation y = 2P + ε. All of §3.4: B, s, (c, ρ, σ), Y/(8P²), a = 4P² + 6Pε + 3, R(i),
  increments 8(j + 4i) + 16 − 4η + 6εη. The §4 case split I/II. c(u) = |sin πu|/(2π|u(1 − u²)|). The (6) resummation.
  The 2-adic argument of §4.2. The cube argument of §4.3.
- **`consts36.py` → `consts36.out`.** All 70 numerical inequalities hold at P = 200,000,033, 10⁹ + 7 and 10¹² + 39. The
  tightest are:
  - bar: 0.5999 < 0.599995
  - sin² mass cost: 0.02668 < 0.027
  - g = 8 drift: 0.902 < 0.903
  - |V| bound: 0.0285 < 0.029
  - counting factor: 1.216 > 1.0006 (g = 8) and 1.396 (g = 4)
  - M: 0.04713 > 0.046 and 0.1078 > 0.106
- **`ends36.py`.** An exact J and K from the [C12] definitions, written from scratch: b-adic recurrences for the low end,
  b^j mod bM for the high end. It reproduces all 6 XII-14 kill-test ends at b = 120,105 exactly (for example
  K(m − 2) = P + 7 and K(4P − 2) = 8,120). `small-15013.out` and `small-21269.out` agree with `kt_*.out`.
- **At P = 200,000,033 (≡ 2 mod 3, so the class 2x³ ≡ ±16 outside 𝒦₈ is exactly x = 4P ± 2), on eventeo (~27
  core-min), `big-200000033.out`.** Both ends of every digit tested are below the cap 0.5999P:
  - x = 4P ± 2: K(4P − 2) = 0.50042P (the largest), J(4P + 2) = 0.25012P, others < 10⁻³P.
  - g = 8, x³ ≡ ±64: x = 4, 4P ± 4, m − 4; largest J(4P − 4) = 0.375P.
  - g = 8, q = 2, 4, 6 (12 digits): largest K = 0.4279P.
  - x = 1 and x = m − 1.
- **`verify34.py` → `verify34.out`.** The §3.4 sweep produces a collision in all four (end, ε) cases, inside the stated
  p-ranges, with i ≤ 4,108 ≤ √P. Each collision is confirmed by independent digit extraction: direct b-adic inverse
  for the low cube digit, my closed form x²·b·((p + 1)m − 1)/m² mod b for the low square digit (self-tested), and
  b^j mod bM for the high digits.

## Lean (`Eight.lean`)

- **Scan.** The only hits are three `#print axioms` lines. There is no sorry, admit, axiom declaration, native_decide,
  IO, unsafe, extern, macro or elab.
- **Build.** eventeo, `~/research/contrib-check-pr36-a/`, Mathlib fc4f59e (the same commit as the contributor's),
  Lean 4.36.0, `-DwarningAsError=true`. Exit 0 in 8 s.
- **Axioms.** My own `EightAxioms.lean` (exit 0) prints [propext, Classical.choice, Quot.sound] for all of `lift_mod`,
  `lift_hit`, `phase` and `matched`.
- **What it proves.** Three local algebraic lemmas: the lift from Z/P to the parity class in Z/λP; the polynomial
  identity behind F(k) = gQ(n) + …; and the floor identity (4) from explicit margin hypotheses.
- **What it does not prove.** It does not touch the windows, the analytic estimates (1), (2) and (6), Lemma R, the
  separation, §3.4 or the theorem. The Lean is auxiliary only.

## Not checked

- XII-5, XII-7 Lemma R and XII-14 Corollary 8 were not re-proved. I checked that their statements match their use.
- Numerical constants were computed in floating point, with margins ≥ 10⁻³ relative, not in interval arithmetic.
- Exact ends were tested at one prime ≈ 2·10⁸, and not at a prime ≡ 1 mod 3, where the class 2x³ ≡ ±16 has more
  members than 4P ± 2.

## Remains open for d = 8

- (O8) for P₀(8) ≈ 1.892·10⁶ ≤ P < 2·10⁸. The exact computation covers b ≤ 10⁶, with the 1.6·10⁷ run in progress.
- The inside-𝒦₈ end bounds, which are not needed for P ≥ 2·10⁸.

## Rule breaches

None. Nothing was run under /tmp, and no contributed script was run. I did not open referee B's files. While adding my
line I saw B's one-line summary in the State section of `PLAN-2026-12-13.md`, after my work was complete. Nothing is
left running on ivory or eventeo (checked 10:06 UTC).
