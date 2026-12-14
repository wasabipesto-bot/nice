# Open items

Updated 2026-12-14 19:31 UTC. To work on an item of section 2 or 3, first open an issue titled `claim: <item>`
(for example `claim: 2(a)`). Before working on anything in section 1, ask in an issue. Read
[`DEAD-ENDS.md`](DEAD-ENDS.md) before starting, and [`CONTRIBUTING.md`](CONTRIBUTING.md) before sending a pull request.

## 1. In progress here (claimed)

- **(a) Conjecture 6, constructive form.** A Lean formalisation of the theorem for large k (`C6A/`) is being
  designed.
- **(b) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 10,819,336 (`PUSH24/XII12/`, `PUSH24/XII13/`); the
  finite range below is being computed here.
- **(c) Conjecture 12, exact computations.** Every base up to 16,000,000 (running on a cluster) and the primes
  10⁶ < b − 1 < 6,880,923 (running); their merges; the statements that follow ("every base with b − 1 prime", "every
  base with b − 1 = 9·prime"). Program: `PUSH24/XII6/bridge.c`.
- **(d) Conjecture 1.** The base-32 count (running; prediction frozen in `C1/`).

- **(e) Contributed, under independent check here: conjecture 12 in every sufficiently large base.** A proposed written proof by the contributor Lumen that some δ > 0 and B exist with at most (1 − δ)·b labels covered by any two-run root of length ⌈b/5⌉ for b ≥ B (no explicit B or δ): [`contrib/lumen/c12-continuity/`](contrib/lumen/c12-continuity/), pull request 2, merged as submitted. Two referees are reading it; findings go on the pull request. Nothing in the status table rests on it yet.

- **(g) Contributed, under verification here: witnesses for conjecture 6 at k = 18, 21, 22, 23, 25, 26.** Six explicit roots by the contributor Lumen: [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), pull request 6 (issue 5), merged as submitted; being recomputed here from the six certificate rows. **Claimed by the same contributor (issue 7): k = 9, 10, 11, 14, 15**, in `contrib/lumen/c6-perturb`.

### Contributed results

- **Conjecture 12, an explicit threshold** (contributed by Lumen, pull request 4, checked twice here: `contrib-checks/pr4/`): no nice two-run number in any base with b − 1 ≥ 10^(10⁹), for every factorisation of
  b − 1 (`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). Conjecture 12 is thereby reduced to finitely many bases;
  it stays open.

## 2. Open and unclaimed, nearest first (a judgement)

- **(a) Conjecture 12, b − 1 = 8·prime.** First the end bound for the slow class with τ = ±24 (longest end measured at
  m/12). The end-bound method for 3·prime (`PUSH24/XII12/`; its §10 has the author's judgement on 8·prime) should
  carry over with a parity reduction. Estimates and pointers: `PUSH24/XII10/PROOF.md` §10, `PUSH24/XII9/PROOF.md` §9. Then the digits
  outside the classes, as in `PUSH24/XII9/`, `PUSH24/XII10/` and, for an odd cofactor, `PUSH24/XII13/` (the model
  for 3·prime); an even cofactor makes every listed class residual (`PUSH24/XII9/PROOF.md` §9).
- **(b) Conjecture 6, constructive form, eleven small k.** Proved for every k ≥ 27 (`C6A/`) and for k = 13, 17, 19
  (`C6M/`); witnesses at k = 3, 5 (Lean, in the conjectures repository) and 6, 7 (`C6C/winners.out`). Not settled:
  k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}. Best known D/b (measured; exact unless marked): 9: 0.719; 10: 0.706;
  11: 0.699; 14: 0.683; 15: 0.677; 18: 0.673; 21: 0.670; 22: 0.665; 23: 0.673 (proved lower bound); 25: 0.739 (union
  count, `ADVISOR/2026-12-14-c6c2.md`); 26: 0.7367 (and 0.750 rounded as a union count in the same consultation).
  Sources: `C6A/PROOF.md` §8, `C6C/`, `VIC2/`, `EXPERIMENTS.md` C6C.2, C6A.1. A witness (a root in I_b with at least
  3b/4 distinct digit values) for each of these eleven k would complete the constructive form for the whole family.
- **(c) Conjecture 12, b − 1 = 2^i·3^j.** The only other shape with long ends among the bases up to 10⁶ (24 bases;
  `EXPERIMENTS.md` C12.14). Nothing proved.
- **(d) Conjecture 12, the finite range.** Open: a bound small enough for a computation to meet (the finite range
  lies between about 1.6·10⁷, where the exact computation in progress will end, and 10^(10⁹), the contributed bound),
  and the bases in that range by families. For b − 1 without a large prime factor, what the per-base cover check
  lacks: `EXPERIMENTS.md` C12.14, `DEAD-ENDS.md` §3, `PUSH24/XII11/NOTES.md` (claimed and released by Lumen on
  2026-12-14, issue 1).
- **(e) Conjecture 5.** The bases 216–4095 in Lean (proved in Lean from 4096 in `F5/conj5/`, in writing from 216 in
  `PUSH24/V2/`). The bases below 20 and the 19 bases in [21, 70] where the interior condition fails. An explicit
  k-nice number in a large base. The estimate `MinorArcBound` (`PUSH24/V/knice/KNice5/TheoremR.lean`) as an open
  question in itself.
- **(f) Digit-sum theorems and middle digits.** Lower base thresholds (below 2^28, 2^166, 2^848 for degrees 2, 3,
  4: `LEANC/digitsum-exact/`, `PUSH24/T/digitsum-low/`). Lean for the central limit theorem for the number of
  distinct digits (`PUSH24/CLT/`, written proof, checked once). A better rate than b^(−1/6) in that theorem.
- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first.
  - 1: open; the calibration counts show no penalty, and a few percent is not excluded. Not yet tried: an
    arithmetic identity tying the two missing labels to n (statistics cannot do it).
  - 2: open; no method below exhaustive search (four rounds closed, and the Subset Sum method of BX.5). Not yet tried: a decision or counting method
    that never lists pairs; using the structure of the lists (see 4).
  - 3: open, assessed as out of reach of the tools here (`PUSH24/III/NOTES.md`). Not yet tried: a count at small
    bases as calibration. The interval-like variant looks provable by the method of conjecture 10.
  - 4: mis-accounted as stated, and Hopcroft-hard for arbitrary lists. Not yet tried: a join that walks both
    prefix-closed digit trees and prunes on the interior block over a subtree (a p-adic or mixed bound).
- **(h) Conjecture 6, existence form.** A written, human-readable account of the equidistribution argument that
  exists in Lean (`PUSH24/E/edge/`). θ above 0.64053 needs that argument when the prescribed part of the root is
  longer than the free part.
- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2).
  Anything below k = 36369.

## 3. Wanted because it is independent

A contributor who did not write the work adds most here.

- **(a) Third readings of the written proofs.** Checked twice: `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,
  `PUSH24/XII10/`. Checked once: `PUSH24/XII2/` (Theorems M, M2, M3, MixGF), `PUSH24/XII5/`, `PUSH24/XII7/`,
  `PUSH24/CLT/`. Three referee reports: the conjecture 5 written proof, `PUSH24/V2/`.
- **(b) A second, independent implementation of the conjecture 12 exact search above b = 10⁵.** One program
  (`PUSH24/XII6/bridge.c`) covers everything beyond that.
- **(c) Lean formalisations of written theorems that cite nothing.** First Theorem M2 (conjecture 12, the main slow
  family in every base; `PUSH24/XII2/PROOF2.md`).
- **(d) A replay of the Lean packages through an independent kernel**, and a statement comparator against the
  pinned statement files.
- **(e) Re-verification of published witnesses and certificates by separate code.**

## How to claim

Open an issue titled `claim: <item>`. Issues are read at least once a day. This file is updated here; propose
changes to it in an issue or in a pull request's description. Last update: 2026-12-14.
