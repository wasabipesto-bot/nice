# XII-2 round 2 notes (2026-12-12 06:24 UTC)

Files: `PROOF2.md` (Theorem M2 with all lemmas); `check2.py` and `check2.out` (exit 0); `check2_R_40000_70000.out`
(R1 checks extended); `cert.py` with `cert_12500_200000.out` (the finite part) and `cert_200000_1000000.out`
(cross-check); `lib2.py`; `t_seg.py`. `PROOF.md` is unchanged.

## Outcome

**Theorem M2 (proved, every base, no residual range):** no nice two-run number [a]^u [c]^v has both digits in the
g = 4, τ ∈ {±8, ±16}, 4 | P family F(m).

It rests on:
- `PROOF.md` (Theorem M, as independently checked);
- the [C12] reduction and the computation to b = 100,000;
- one new finite computation: `cert.py` over the 8,252 primes P ≡ 1 (mod 3) in [12,500, 200,000), 0 failures,
  5.4 s.

## Proved / measured / guessed

**Proved here, line by line:**
- Lemma T (transverse wall sweep) and its corollary (𝓔 → M = 2P);
- Lemma Sq (square segments as lifted progressions, intercept table, collision criterion);
- Lemmas Λ, Cov2, Cov3 (Eisenstein lattice covering, plane spacing);
- Lemma Ω (ω–ω);
- Lemmas R0, R6 (including the circular (C, D, t = 1) case), R7, B (box bound) and R.

I wrote every step from the definitions. The advisor's text was used as a plan. Corrections to it:
- Its (8) is not used.
- Lemma B's 2-dimensional count is proved by tiling with ℒ(hexagonal cell), not by "mean displacement".
- The pair count in Lemma T has an extra 2/H term.
- The circular case is closed by a sumset argument with an explicit hole for the Z-wrap.

**Measured** (exact, `check2.out`; nothing measured is used as proof except `cert.py`):
- T: the identity on 2,062 bases.
- S: the digit formula against big-integer n² at 12,353 positions.
- C: 492 covering tests.
- W: (4), (5) and the pigeonhole on 4,048 core primes up to 100,000; collisions found in 408 actual words.
- R: slopes, sums, (7) and box collisions on all core primes up to 70,000 (537 (6)-satisfying pairs).
- L: inequality (10) and the certificate.

**Guessed:** nothing that the theorem uses.

## What an independent checker should attack first

1. **Lemma B** (box bound): the split of μ into degenerate (μ ≡ 0 mod P) and nondegenerate parts, the parity
   bookkeeping (f(k) ≡ k + c mod 2 and the mod-2 Gauss factor), and the 2-dimensional count by tiles. Its margin at
   P = 200,000 is 1.2 %. The certificate also covers [200,000, 10⁶), and there the margin is 2.38×, so only P ≥ 10⁶
   depends on Lemma B.
2. **The collision criterion of §2 with Z-wrap margins**, and its use in the circular case of R6.
3. **Lemma Sq's ε bound for the downward segments.** It needs ≥ 3 positions above the segment's lowest exponent;
   𝓘 leaves ≥ 0.0029M.

## What remains of conjecture 12

Theorem M2 closes the g = 4 slow family F(m) entirely. A full proof of conjecture 12 for every base still needs every
other slow digit to be either short or closed in the same way. The liaison's corrected target list, in order:

1. **g = 3, τ = ±9.** True long runs up to 0.13m are measured. Not covered by any lemma. The tools here
   (normal form, walls, Eisenstein covering) should transfer; Lemma 5 has no odd-prime analogue (2v₃(n) ≥ v₃(m) only).
2. **The g = 4 digits outside F(m).** These are τ = ±24, ±32, and 4 ∤ P. Measured long in round 2's census; not
   covered.
3. **Then g = 9 (τ = ±27) and g = 8 (τ = ±64).** For g = 9, the advisor's Lemma 9A is supported to 400,000, its
   Lemma 9B was withdrawn, and "m − 3 is dead" is refuted.
4. **Exhaustiveness.** Even after all named families, the reduction from "a long end" to "a digit in a named
   family" is dialogue Lemma 1. That lemma is qualitative (its threshold is m > 8.3·10⁸ at α = 0.1). So "every base"
   needs either an effective Lemma 1 or a computation to its threshold.

## After the check (2026-12-12 07:13 UTC)

The independent check (`CHECK2.md`) found Theorem M2 sound: no ERROR, no GAP, two SLIPs. The first version is kept
as `PROOF2-v1.md`. Repairs in `PROOF2.md`, with no statement of a theorem changed:
1. **R6 step 2.** The case d ≥ 3.75 now states the range Cov2 guarantees, Z/M ∈ (0.2552, 0.2868), and the cell
   coordinates stay ≥ 0.0052 from ℤ. Only > 12b⁻³ is needed. (v1's "0.005" was false for the quoted Z-box itself,
   which gives 0.003.)
2. **Collision criterion.** It now requires Z₂ ∈ [1, M − 2], the range it actually needs (so that Z₂ + σ is the
   reduced residue Z₁). The circular case guarantees [2, M − 2] and Lemma Ω guarantees [2, M − 3]; both lie inside
   [1, M − 2]. Nothing else used M − 3.

Reruns: `cert.py` 12,500–200,000, exit 0 (8,252 primes, 0 failures); `check2.py`, exit 0.
