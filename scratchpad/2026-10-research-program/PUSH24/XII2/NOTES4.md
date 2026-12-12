# XII-2 round 4 notes (2026-12-12 19:12 UTC)

Files:
- `ROADMAP4.md`: the scoping, written first.
- `cls4.py` and `cls4_*.out`: every digit's J and K in 616 sampled bases from 1,000 to 99,400, classified by
  (g, τ). `cls4_lib.py` holds its J and K.
- `bridge4.py`: timing of the bridge.
- `PROOF4.md`, `check4.py` and `check4.out` (exit 0).
- `lib4.py`.
- `kt4.py` and `kt4_*.out`: the kill test to 160,000.

## Outcome

**Roadmap.** The decisive open piece is the classification lemma: beyond B₁, every end-passing pair has both digits
in a named finite list.
- **The list is not provably complete, only observed, and it is longer than named.** C12's last candidate
  (b = 99,532) and the one at b = 14,644 are pairs of g = 9 digits with 2x³ ≡ −27, a q = 2 class on nobody's list.
  The long ends of unnamed digits come from many small classes (g = 6, 7, 8, 16, 2, …).
- The wall route cannot give the classification: it needs |τ| ≲ m/768 and then bounds runs only by ≈ m/8.
- The available inverse theorem has m ≳ 10¹² at the needed α = 1/30.

**The bridge:**
- **All digits:** about 850 core-hours to 10⁶ (feasible); 2.7·10⁵ to 10⁷; infeasible at 10⁹.
- **Named family digits only** (needs the classification): about 0.1, 6 and 5·10⁴ C-core-hours to 10⁶, 10⁷, 10⁹.

**Proved this round:** Theorem MixGF. A nice word with one digit in G3 and one in F needs m = 3·2^f (b = 3·2^f + 1).
Every other base is closed.

## Proved / measured / guessed

**Proved:** Lemmas F3, G3W(c), the T3 inequality for D ≥ 71 and H ≥ 25, and Theorem MixGF (with the exact census of
100,001–10⁶ for the finite part).

**Measured:**
- the kill test (37 mixed pairs, all at b ≤ 133, all where the lemmas give no closure);
- cls4 (the long-end census of unnamed classes);
- the runs at m = 3·2^f (well below what a pair needs);
- the bridge timings.

**Guessed:**
- the roadmap's success estimate (well under 50 % for a complete proof in a few weeks);
- the cost extrapolations, which scale as b^2.5 from one measured C run.

## What an independent checker should attack first

Lemma F3's wall class for t = ±2. It needs t invertible mod M₄/3, i.e. M₄ odd, which follows from the t = ±2
algebra. This is the one place where t = ±2 digits enter a proof; earlier proofs removed them with Lemma 5, which
does not apply to mixed pairs. Second: case 3 of the MixGF proof (f ≥ 5 with all primes of Q large) relies on T3,
whose H here contains the whole 2-power.

## What remains

The roadmap table in `ROADMAP4.md`:
- the classification lemma, with no effective route;
- the G3 core;
- τ = ±24 partners of m − 2;
- G9 for q = 1 and q = 2;
- G8 and the small classes;
- G3–G4′;
- the rest of G4′;
- m = 3·2^f for G3–F.
