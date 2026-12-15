# PR 20 (`c5-small`), referee A

Contribution: `~/.cache/nc-steward/pr20/contrib/lumen/c5-small/` (PROOF.md, NOTES.md, Orbit.lean; check.py and
reproduce.sh read, not run). Working files: `contrib-checks/pr20/A/`. Times from `date -u`: started 04:59 UTC,
finished 05:10 UTC on 2026-12-15.

## Verdict

**PROVED AS STATED**, with V2 (`PUSH24/V2/PROOF.md`) §1 and §6 (Lemmas 1.1–1.2, Cor. 1.4, Def. 6.1, Lemmas 6.2–6.6)
and Lemma 7.2 cited from their three checks. I re-read each cited proof and confirmed that it uses nothing about
the old d = p or 2p, nothing of b ≥ 20, and nothing of base 16 or 4 being related to b. It holds with the
replacements d = (b^L − 1)/p, P = L·d², D₀ = p·d², L₀ ≡ 1 (mod b²) and q = p.

## Recordable statement

For every integer b ≥ 2 there is K_b (not evaluated) such that for every k ≥ K_b with `KFeasible b k` some n ≥ 1
satisfies `KNice b k n`. So `Niceness.conj5` holds with b₀ = 2. Equivalently, for all sufficiently large k:
a k-nice number exists iff kb ≢ 1 (mod 5) and (b ≢ 3 (mod 4) or k is even). No example and no threshold.

## Attack points

1. **Statement against the pinned `KFeasible`.** `feasible ⇒ criterion` holds for every k ≥ 1: the length gap at
   5l − 4, and a parity obstruction mod p when b ≡ 3 (mod 4) and k is odd. So the theorem as stated is
   exactly conj5's inner clause, and the proof's use of the criterion as its hypothesis is legitimate. Exact
   computation (`A/feas.py`, `feas-300.out`) for b = 2…30 and k ≤ 300: exact integer roots for kb ≤ 1500, and
   above that the interval-length argument. KFeasible equals the criterion except at (b, k) = (2, 2), (2, 4),
   (2, 5), (4, 2), (5, 1). There the criterion holds but the k is infeasible, because the length class is too
   short to contain every residue. All are small k, so they do not affect the claim.
2. **(5)–(7).**
   - (5), formal test (`A/formal.py`, `formal.out`): I built n₀ with the real repunit d for b = 2, 3, 4, using
     both the §2 recipe lists and random lists. Exact rational upper masses agree with (5) at every bulk gap:
     square fraction 2c_i^{(l)}/d, never 0; cube d²·mass an integer ≡ 3k′(c_{i−1} − c_i) (mod d).
   - I also checked the state telescoping, C₀ − 1/d > 0 and gcd(d, 6pb) = 1.
   - (7) recomputed: square error ≤ 12m/L + 12; cube error ≤ 6bm/d + 6(b − 1) + 21; ‖G‖₁ = 5. The total is
     ≤ 12/L + 6b/d + (6b + 32)/(m + 1) < Δ.
   - Inverse bounds recomputed: ‖J⁻¹‖ ≤ b, ‖J⁻¹(A − J)‖ < 1/2, ‖A⁻¹‖ ≤ 2b, |t* − t⁰| ≤ 2bΔ < ρ/2.
3. **V2's switches.** (9) verified exactly for b = 2…8 with compressed padding (`A/lemmas.py`). X ≡ 1 (mod b²)
   gives d_p = e₀ − e_p, including at b = 2. Lattice decomposition and bounds tested on 200 vectors per base
   for b = 2…20. K bounds: K^al < 2X·b^h and K^sep < 2X·b^{h+3P}.
4. **Order of choices.** The order is L, m (Δ) → lists, C, D → β, B_* (macro data and H_c only) → J₀, j₀,
   j_max → high part, T → V₀ → K_b. Nothing is circular. V ≥ V₀ follows from the K_b formula.
5. **§6 table.** All 18 bases recomputed exactly (`A/table.py`): every row matches. For b ≡ 1 (mod 4),
   r = p/2 − 1 checked.
6. **Binary and ternary.** Followed by hand.
   - b = 2: q = 1; words "0…0001"/"0…0011" and "1…1001"/"1…1011"; v₀ ≈ (0.699, 0.301); lattice = ℤ(e₀ − e₁);
     residue trivial.
   - b = 3: q = 2; criterion k even and k ≢ 2 (mod 5).
   - Nothing degenerates.
7. **Exact tests.**
   - (1) for b = 2…7, L = 6p + 1 and 12p + 1: worst ℓ¹ deviation 6/L (4/L at b = 2).
   - (2) by full period at b = 2, L = 7 (P = 112,903), and at coset level for b = 3, 5.
   - b^P ≡ 1 (mod p·d³).
   - Chamber: center gap ≥ e for b = 2…20, v_l ≥ 1/(2b), Σ w_l·v_l = u, G(t⁰) = 5u, columns of J.

## Gaps and slips

None found that affects the claim. One cosmetic point: in (2) the "at most one" bound per prefix gives ±2 per
digit; the text states that correctly.

## Not checked

- No k-nice number was built or tested; none is feasible.
- V2 §§1, 6, 7 were re-read and their hypotheses checked, not re-proved line by line.
- (5) was tested formally (symbolic exponents), not through digit expansions of real-size squares and cubes.
- Contributed scripts were not run (rule).

## Lean

`Orbit.lean` was read in full. Scan: only three `#print axioms` lines, no other hits. It was compiled on eventeo
in `~/research/contrib-check-pr20-a/` with `-DwarningAsError=true`: exit 0. My `Axioms.lean`: exit 0.
- `stride` and `advance` use [propext].
- `noRepeat`, `orbit`, `prefixBound` and `digitBound` use [propext, Classical.choice, Quot.sound].

What it proves: the stride-(1 + pd) orbit mod d² hits each grid point x mod d + d·j exactly once, and the digit
counts of a shifted grid are within 2 of d/b. That is auxiliary to (2) only. It does not cover the repunit facts,
the period average or the theorem.

## Own rule breaches

- PROOF.md was read in full before FIRST.md was written.
- One 300-s ivory run was moved to the background by the harness. Its output file under /tmp was empty and has
  been deleted. The run was redone at under 100 s.
- Nothing of mine is left running on ivory or eventeo.
