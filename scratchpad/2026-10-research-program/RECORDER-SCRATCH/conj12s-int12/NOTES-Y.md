# NOTES-Y (role Y: Probe.lean, Endpoints.lean)

Started 2026-12-20 02:41 UTC; done 02:49 UTC. eventeo dir: ~/research/f12s-y/ (X's Defs.lean copied and
compiled there, exit 0). Compile: plain `lean -o build/F12S/<F>.olean F12S/<F>.lean` under the lock, LEAN_PATH =
leanpath.txt + build/.

## Proposed changes to frozen statements
None. No definition disagreed with any recorded datum.

## What compiles (eventeo, exit 0)
- `F12S/Endpoints.lean` (108 lines, imports only F12S.Defs): `endpoints : Endpoints`. Axioms: propext,
  Classical.choice, Quot.sound. Facts proved on the way: J(0) ≤ 1 (`lowOK_zero`, b ≥ 2), J(m) ≤ 2 (`lowOK_top`),
  no HighOK u ≥ 7 at x = 0 or x = m (`not_highOK`, uses only lead0 ≤ 2 and two equal square digits at positions 3, 4).
  Role X does NOT need a 20th field.
- `F12S/Probe.lean` (~470 lines incl. 108 lines of data; ~25 s to compile because of the #guard probes):
  twins `jEnd`, `kEnd` (upward search, as brute.py); `jGe_iff (hb : 2 ≤ b) : JGe b x E ↔ E ≤ jEnd b x` for EVERY x
  (stronger than the design's 1 ≤ x ≤ m); `kGe_iff : KGe b x E ↔ E ≤ kEnd b x` with no hypothesis; corollaries
  `jLe_iff`, `kLe_iff`, `long_iff`; `k3List_iff` (list = K3 for P ≥ 2). Axioms of all: the standard three.
  Note: Probe defines `climb, rep, yLow, zLow, lowOKb, highList, highOKb, k3List, killList, isPrimeB, killRange,
  inTableProbe, quadsProbe, endsSmall, endsMismatch` and lemmas `dvd_mod_sub, coprime_b, resid_unique, descend,
  dig_mod, ico_prefix ...` in namespace F12S (Endpoints' copies are private, so both files can be imported together).
- Axiom check file: `probe-tools/AxiomsY.lean`.

## Probes (all #guard, all pass)
- ends_small.out: 838 rows, 0 mismatches in J or K (data generated on eventeo by `probe-tools/gen_ends_small.py`,
  md5 of the source 03507a6b…, spliced by `probe-tools/splice.py`).
- K at m = 1857, x = 1431: 244 (J = 19). Matches C12.15.
- Kill test M = 619: exactly one class digit with an end ≥ U = 242: (1431, K = 244). M = 631: none, BUT 𝒦₃(3·631)
  is empty, so 631 alone is vacuous; primes 620 ≤ M < 1000: no end ≥ U (non-empty classes, 2–6 digits each).
- 101 ≤ M ≤ 619: exactly 10 digit-ends ≥ U, matching CHECK.md's "10 genuine violations at M ≤ 619".
- Table counts 267 and 175.

## Left
Nothing of leg 1's probe items or leg 3's endpoint lemma. (Main.lean is X's/leg 3's other item, not mine.)
