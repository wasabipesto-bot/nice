# CONJ5-ALL: conjecture 5 in Lean for every base b ≥ 2 (fallback b ≥ 20), on top of conj5b

Assessor: one agent, alone, 2026-12-15, 10:38–10:45 UTC (`date -u`). No proving. One compile test on eventeo.
Read: `contrib/lumen/c5-small/{PROOF,NOTES}.md` and `contrib/lumen/c5-interior/{PROOF,NOTES}.md` in full (public
working copy); `contrib-checks/pr20/CHECK-C.md` (table of cited V2 statements) and the gap/slip lines of the other four
reports; `F5B/conj5b/NOTES.md`; `ASSESS/CONJ5-216.md`; EXPERIMENTS C5.4–C5.7; in `F5/conj5/Conj5/`: the module
headers, the import chain, every `def`/`theorem` name of `Design`, `Arith`, `Cosets`, `Macro` (to 1163), `Solve`,
the definitions of `Formal`, and `grep` counts of `dd`/`PP`/`Astar`/`MacroBounds`/`20 ≤ b` per module; knice
`BigClass`/`class_big`; Lumen's `Interior.lean` statement names.

## Answer

| question | answer |
|---|---|
| **b ≥ 2: delta or new construction?** | **A new construction on the old skeleton.** The b ≥ 2 proof (PR 20) replaces V2's denominator d ∈ {p, 2p} by a long repunit d = (b^L − 1)/p, P = Ld², states as residues mod d (not mod p), q = p offsets with a new chamber, new state laws v_l = u + (e_l − w)/(2b), no strings lemma, no cosets, no lifts, new collision integers (L₀ ≡ 1 mod b²) and new switch vectors. It keeps V2's site calculus, root shape, high part, cluster/affine count (Lemma 7.2) and switch mechanism. In Lean: about half of conj5f (by lines) is replaced; the other half (Sites, Formal, HighPart, Expansion, Switch) is reused only if `dd`/`PP`/`MacroBounds`/chamber are re-specified behind the same names. |
| **b ≥ 20: delta?** | **Yes, a delta.** PR 18 changes only Definition 5.2 (A_* and A′) and Proposition IC. In Lean: two definitions in `Design`, ≈ 10 lemma re-proofs, a bridge from the coset law `uu` to the floor law, and a class lemma for 20 ≤ b < 216. Everything else in conj5f compiles unchanged. |
| **Cost, b ≥ 2** | **≈ 4,000–7,500 new or re-proved lines: a fresh design (one designer, ≈ 2 h, every statement compiling) + 8–12 proving legs + errata repair + audit.** Calibration: conj5f (14,938 lines) took 1 design + 13 legs + audit, 5 h wall (C5.4). |
| **Cost, b ≥ 20** | **≈ 700–1,100 lines: 2 legs + ½–1 leg of audit. No design; a one-page addendum to BLUEPRINT-F5 §5.5.** |
| **Recommendation** | **b ≥ 20: go now (cheap, self-contained). b ≥ 2: go, but only through a design whose first deliverable is a kill check on `Expansion` (below).** The b ≥ 20 work is not reused by b ≥ 2. |
| **Compiled statement** | `ASSESS/conj5all/Conj5All.lean`, exit 0 (below). The pinned `Niceness.conj5` is already proved (b₀ = 216); both targets are strictly stronger separate statements. |

## 1. Where V2/F5B use a large base, and what each contributed proof replaces

### 1.1 In Lean (from NOTES of conj5b and CONJ5-216)

- b ≥ 216 enters at exactly two lemmas: `F5B.ic_of_216` (IC chain, 0.53 % margin) and `F5B.class_big216`
  (`doubles`, ratio ≥ 2 between length thresholds, from `six_double`: (2.2)⁶ < b, true from b ≥ 114).
- Everything else on the path of `theoremC` needs `20 ≤ b` (chamber: `t0_sums_sep`, `t0_shape`, `chamber_sep`,
  `chamber_order`; `Fcnt_sum`, `count_affine`; `Amarg_prob`, `F_close`; `iota_pos`, `jac_lower`, `Sid_lip`;
  `slope_of_box`, `sys_lower`, `solve_round`; `macroOf_bounds`) or `7 ≤ b` (Arith collisions: `XX_mod` uses
  digit b − 6; `L0_props`, `hh_props`, `dvec_*`, `lam_decomp`; Cosets: `uk_eq`, `uu_close`, `uu_symm`) or `3 ≤ b`
  (`dd_pos`, `dd_coprime`, `pow_PP_mod`, `dd3_dvd`).

### 1.2 PR 18 (every b ≥ 20)

- **Replaced:** Definition 5.2. New X = (A_*)_0 = 10Q/17 (identical to V2's `Astar b 0` = Q/(2·17/20)), new
  A′_0 = Y = (Q − (1 − s)X)/s, A′_c = (1 − Y)/(p − 1) uniform, A_* = (Ā − sA′)/(1 − s). So the **uniform tail moves
  from A_* to A′**. Proposition IC replaced by a one-sided bound on u: (p − 1)u_c ≤ 1, p(p − 1)u_0 ≥ p − 3 (floor law
  of V2 Lemma 2.5, p ≥ 19, 3r ≥ p), giving (p − 1)A_l ≥ 553/1000 − 67/1280 > 1/2 (margin 0.14 %) and
  (1 − s)(p − 1)(A_*)_c ≥ 5/8.
- **Lemma 5.4 re-checked:** same triangular system, ι = (1 + 3/X)/ε unchanged in form.
- **Cited unchanged:** Lemma 2.5, 5.1, 4.1 (strings for any vector with floor 1/(2(p − 1))), §3 bulk, §6, 7.2–7.6,
  8.1, 8.2, §9. No statement below b = 20.
- **Note:** `uu_close` (|u_c − 1/b| ≤ 6/((b − 1)(b − 2))) is too weak at b = 20 for these bounds (it gives
  (p − 1)Ā_c ≥ 0.43, needed 3/4; Q ≤ 0.153, needed 0.11). The exact floor-law counts are needed. Lumen's
  `Interior.lean` (235 lines, standard axioms, same Mathlib pin) proves them for the floor law and the IC arithmetic
  (`binBounds`, `zeroBounds`, `interiorBounds`, `perturb`); the bridge to conj5f's coset form `uk_eq`
  (#`WW`/(csz·(p − 1)), ξ = g·i) is not written.

### 1.3 PR 20 (every b ≥ 2)

- **Replaced** (per its own text and CHECK-C table): denominator d, period P = Ld², the local laws (square: two
  adjacent residues h_a, h_a + 1 mod d give a near-pure digit a, error 6/L; cube: orbit of stride 1 + pd mod d² gives a
  near-uniform law, error 2b/d), the states (lists of m residues mod d, alternating within each digit group), the
  macro coefficients (C_i ∈ [d, 2d), D_ij ∈ [−2d, −d), telescoping mod d), q = p offsets with
  t⁰_j = 1/5 + e·4^{j−1}, the ideal map G with explicit inverse of norm b, the comparison (7) with full charging of
  ≤ b − 1 exceptional indices per formal gap, the collision integers (L₀ multiple of pd², L₀ ≡ 1 mod b²; switch
  vectors d_c = e_{c+1} − e_c − e_1 + e_0, d_p = e_0 − e_p), the lattice decomposition, the length classes for A_top
  (four intervals of length ≥ b^j(b^{1/6} − 1) > D₀ = pd², since (11/10)⁶ < 2), and the threshold K_b.
- **Removed:** IC, strings Lemma 4.1, cosets 2.3–2.5, lifts 7.4, the 3p² comparison, Lemmas 2.7–2.9, 3.6–3.8.
- **Cited unchanged** (valid from b = 2 per CHECK-C): Lemma 0.1, Setting 1.0, Lemmas 1.1–1.4, Remark 1.5, Lemma 3.1,
  (3.1), Def. 3.2, Lemma 3.3, the proof of Lemma 3.5, Def. 6.1, Lemmas 6.2, 6.3, Def. 6.4, Lemmas 6.5, 6.6 (with the new
  (9)), Lemma 7.2.
- **b = 2, 3:** p = 1 (residues mod 1, H_c = 0, one switch type, d_p = e_0 − e_1 only), q = 1 offset; b = 3: p = q = 2.
  The text handles both uniformly; nothing is special-cased.

## 2. Map onto the Lean package

Import chain of conj5f (linear): Sites → Arith → Cosets → Formal → **Design** → Macro → Strings → HighPart →
Expansion → {Compare, SwitchAux → Switch} → Lifts, Solve → Main; F5B adds IC, Classes, Main.

### 2.1 b ≥ 20 (fork from `Design` on; Sites, Arith, Cosets, Formal imported unchanged from conj5f)

| module | lines now | status | change | new/edited lines |
|---|---|---|---|---|
| Sites, Arith, Cosets, Formal | 3,065 | unchanged (imported) | none | 0 |
| Design | 1,102 | fork | `Astar`, `Aprime` re-defined; re-prove `des_Astar_pos_idx` (dropped), `des_sum_Astar_tail` (from normalisation), `des_sum_Astar`, `des_sum_Aprime`, `Fid_t0`, `des_Astar0_le_half`, `Sid_lip`, possibly `jac_lower`; new `ic_of_20` replacing `ic_of_large` | 250–400 |
| new `UFloor` | — | new | bridge `uk_eq` → floor law (ξ = g·i, i ∈ [0, pr), p ∤ i), then (1) of PR 18 | 150–250 |
| Lumen `Interior.lean` | 235 | imported verbatim, with credit | none | 0 |
| Strings | 647 | fork | `sum_Astar` unfolds `Astar`: re-prove | 10–30 |
| Macro, HighPart, Expansion, Compare, SwitchAux, Switch, Lifts, Solve | 9,553 | fork, text unchanged | recompile only (they use `Amarg`, `IC`, `iota`, not the tail of `Astar`; checked by `grep`) | 0 |
| Classes (new `class_big20`) | — | new | BigClass fails below 64 (`hN : N₁ ≤ M + 1`, `s2` need ratio ≥ 2); a weaker class record with exactly what `theoremC` uses (ClassData, `hN1`, `mem`, `r2`, `hw2`, and `b⁴ ≤ M`) | 120–250 |
| Main | 557 (+F5B 281) | fork | `theoremC` with `20 ≤ b`, `ic_of_20`, `class_big20`; lines 78–90 of F5B's copy re-proved | 50–100 |
| Check / statement | — | new | as `Conj5All.theoremA_20` | 20 |
| **total** | | | | **≈ 600–1,050**, 2 legs |

Fork mechanics: copy Design…Main (10 modules) into a new library (e.g. `Conj5I.*`), change the import paths, keep the
namespace `Conj5` (no file imports both), rename only the final theorems. Rebuild of the forked part ≈ 10–15 min on
eventeo (Expansion alone ≈ 6 min, NOTES of F5). Same pins, no `lake update`.

### 2.2 b ≥ 2 (new package; the design decides the reuse boundary)

| module | lines now | status | change | new/edited lines |
|---|---|---|---|---|
| Sites | 1,094 | reuse | no `dd` inside; site calculus is generic in D | 0 |
| Arith | 619 | rewrite (≈ 60 %) | `dd` := repunit (L(b) ≡ 1 mod 6p), `PP` := L·d², `pow_PP_mod` (b^P ≡ 1 mod pd³), `dd_coprime` (gcd(d, 6pb) = 1); new L₀, X, collision digits (low digits 1, 0), new `dvec` and `lam_decomp`; `p_dvd_dd` becomes false (d ≡ 1 mod p) | 400–600 |
| Cosets | 851 | replaced | repunit word lemma (1) and orbit lemma (2), the period average over P = Ld²; Lumen's `Orbit.lean` (118 lines) covers the grid | 400–700 |
| Formal | 501 | reuse, small edits | `Rpoly` uses `dd b` (fine); `Macro` has `Fin b` offsets: decision q = b with one frozen offset (as F5 does) or `Fin (b − 1)` | 0–150 |
| Design | 1,102 | replaced | new t⁰, chamber for all sums of ≤ 3 of q coordinates (base-4 proof reusable), v_l, G, inverse of norm b; the interface `Fid`/`iota`/`jac_lower`/`InBox`/`Chamber` kept by name so that Solve survives | 500–800 |
| Macro | 1,717 | ≈ 40 % reuse | `Wt`/`IsIntP`/state machinery (≈ 450 lines) reused; `macroOf` (residues mod d, telescoping), `MacroBounds` at scale d, `upF_sq`/`upF_cu` re-proved without `dd_sq_dvd_12`, `dd_dvd_psq`, `dd_twoP`; lift lemmas dropped | 600–1,000 |
| Strings | 647 | replaced | alternating group lists: exact counts m·v_l(a), ≤ b − 1 bad differences per state | 200–300 |
| HighPart | 763 | reuse, edits | new `L0_props`, `hh_props`; base-16/base-4 codes unchanged | 50–150 |
| Expansion | 4,370 | reuse, edits — **unknown** | uses `dd_pos`, `dd3_dvd`, `pow_PP_mod`, `p_dvd_dd` (3×, residue mod p: must come from pd ∣ B − 1 instead), `MacroBounds`, chamber order (`20 ≤ b` 3×), collisions; positivity of the lowest site (C₀ − 1/d)^j and the S2 constant must be re-checked at scale d | 200–600 (up to ≈ 2,000 if the interface cannot be kept) |
| Switch, SwitchAux | 130 | reuse, edits | `count_recoef` on the new (9) | 50–100 |
| Compare | 1,577 | ≈ 30 % reuse | new comparison (7): square by (1), cube by (2), exceptional indices, boundary columns; `Gam`/column split reused | 700–1,100 |
| Lifts | 489 | deleted | — | 0 |
| Solve | 521 | reuse, edits | same affine solve with the new jac lower bound (inverse norm 2b) | 100–200 |
| Main (+ class lemma) | 557 | rewrite | order of choices (L, m, lists, J₀, j₀, j_max, A_top in four intervals > D₀, V₀, K_b); length classes for all b ≥ 2 (new class lemma; knice `gaps`/`croot` reusable); residue r from the feasibility witness (as now) | 800–1,100 |
| knice | — | unchanged | `Feasible`, `Word`, `Classes` helpers imported | 0 |
| **total** | 14,938 | | | **≈ 4,000–7,500**, 8–12 legs |

## 3. Target statements (compiled)

File `ASSESS/conj5all/Conj5All.lean` (sha256 `72ee32da…e68585c`), in the scratch package
`eventeo:~/research/leanc/scratch-5all/` (`.lake/packages` = links to the targets of conj5b's, manifest = conj5b's plus
a path entry for `../conj5b`, name `scratch5all`). Command and result (log `ASSESS/conj5all/compile.log`):

```
cd ~/research/leanc/scratch-5all && timeout 500 nice -n 19 lake env lean Conj5All.lean    # exit 0, 30 s
warnings: `declaration uses sorry` at lines 21, 26, 31, 36 only (the four targets)
```

```lean
theorem Conj5All.theoremA_all : ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n                                              -- sorry (main target)
theorem Conj5All.theoremA_20  : ∀ b : ℕ, 20 ≤ b → … same …                 -- sorry (fallback)
theorem Conj5All.sufficiency_all : ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
    k * b % 5 ≠ 1 → (b % 4 ≠ 3 ∨ k % 2 = 0) → ∃ n, Niceness.KNice b k n    -- sorry (PR 20's (11))
theorem Conj5All.feasible_criterion {b k : ℕ} (hb : 2 ≤ b) (h : Niceness.KFeasible b k) :
    k * b % 5 ≠ 1 ∧ (b % 4 ≠ 3 ∨ k % 2 = 0)                                -- sorry (Lemma 0.1)
```

Proved in the same file (no `sorry`): `theoremA_all_of_parts` (the last two give the first);
`holdsFrom_216 := F5B.theoremA`; `holdsFrom_2_of_window` and `holdsFrom_20_of_window` (only bases below 216 are new:
`HoldsOn 2 216 → HoldsFrom 2`, `HoldsOn 20 216 → HoldsFrom 20`, using `F5B.theoremA`); `Niceness.conj5` from
`F5B.conj5_holds` and from `⟨2, theoremA_all⟩`; `Niceness.conj5 ↔ ∃ b₀, HoldsFrom b₀` by `Iff.rfl`; `HoldsFrom 2 →
HoldsFrom 216`.

**The pinned `Niceness.conj5` is already proved** (∃ b₀; F5B gives b₀ = 216). The new theorems are strictly stronger
separate statements; they change the public b₀ label only. The leg need not use `feasible_criterion`: conj5f takes
the residue from the feasibility witness directly, which works at every b ≥ 2.

## 4. Estimate (measured units)

| | b ≥ 20 | b ≥ 2 |
|---|---|---|
| new statements | ≈ 12 (re-defs 2, re-proofs ≈ 8, `ic_of_20`, bridge 2–3, `class_big20`, final 3) | ≈ 80–110 (conj5f had 93 at its skeleton) |
| lines | 600–1,050 | 4,000–7,500 |
| design | none: a one-page addendum to BLUEPRINT-F5 §5.5 (the new defs, the lemma list in 2.1, the fork recipe) | **fresh design**, one designer, ≈ 2 h, statements compiling in a fork skeleton; may need a second session for the Expansion interface |
| legs | 2 (DESIGN-I: Design + UFloor + Strings fix; CLASS20+MAIN) + audit ½–1 | 8–12 (ARITH, ORBIT/LOCAL, DESIGN, MACRO, LISTS, COMPARE, EXPANSION-PORT, HIGH+SWITCH, SOLVE, CLASS, MAIN) + errata repairs (conj5f had 3) + audit 1 |
| wall time | ≈ 2–3 h | ≈ 6–9 h (conj5f: 5 h for 1 design + 13 legs + audit) |
| hardware | eventeo only | eventeo only |

### Three riskiest points (b ≥ 2)

1. **Expansion port (4,370 lines).** Reuse depends on keeping `dd`, `PP`, `MacroBounds`, `L0`, chamber and collision
   facts behind the same names with new proofs. Known breaks: `p_dvd_dd` (false for the repunit, used 3×),
   `MacroBounds` at scale p, `20 ≤ b` from the chamber. If hidden uses of V2's d appear, Expansion needs a partial
   re-proof (up to ≈ 2,000 lines, 2–4 more legs).
2. **The new local laws in Lean.** The repunit word lemma, the orbit lemma (2) and the period average over P = Ld²
   must be connected to the existing `perVec`/gap-digit counting, with exceptional indices charged per formal gap.
   Nothing like it exists in conj5f; `Orbit.lean` covers only the finite grid.
3. **Small-base degeneracy.** At b = 2, p = 1 and q = 1; many conj5f lemmas carry `3 ≤ b`, `7 ≤ b` or `20 ≤ b`, use
   `b − 2` in ℕ, `range (b − 1)`, and `Fin b` offsets. Every reused lemma must be re-checked at b = 2, 3. A frozen
   b-th offset (to keep `Fin b`) must not break the chamber at q = 1.

(b ≥ 20 risk: the 0.14 % margin of PR 18's IC chain; it is a fixed rational inequality already proved in
`Interior.lean`, so low.)

### Kill criteria

- **b ≥ 2:** the design must deliver a fork skeleton in which Sites, Formal, HighPart, Expansion, Switch compile
  against the new `sorry`-ed interface with at most ≈ 300 changed lines in Expansion. If Expansion needs more than
  ≈ 1,000 lines of re-proof, or the total exceeds ≈ 8,000 lines / 12 legs, stop: keep b ≥ 20 and report. Also stop if
  any cited V2 statement turns out false as restated at b = 2 or 3 (send it back to the referees first).
- **b ≥ 20:** if, after the Design re-definition, any module outside Design/Strings/Classes/Main needs more than ≈ 300
  changed lines, stop and re-assess.

## 5. Recommendation

- **b ≥ 20: go now.** One addendum, two legs, one audit. It is materially cheaper (≈ 1/6 of the lines and no design),
  and it covers the 19 bases where the old IC fails. It is not on the path to b ≥ 2.
- **b ≥ 2: go, gated.** First step: a design session whose first deliverable is the Expansion kill check (fork
  skeleton: new Arith/Design/Macro interfaces with `sorry`, rebuild Expansion, count the breaks). Only then the legs.
- **Order:** b ≥ 20 legs and the b ≥ 2 design can run at the same time (different packages); the b ≥ 2 legs wait for
  the kill check.

## Not checked

- V2 `PROOF.md` itself; the referee reports beyond CHECK-C's table and the gap/slip lines.
- Whether `jac_lower` and `Sid_lip` re-prove without change under PR 18's vectors (I only saw that `des_Astar0_le_half`
  and `Sid_lip` use the old tail).
- The bodies of Expansion's proofs (only `grep` counts and the dd-lemma call sites); hence the Expansion line range is
  a guess with wide error.
- `Interior.lean` and `Orbit.lean` were not compiled here; the contributed scripts were not run.
- The fork recipe (namespace kept, library renamed) was not tried.
- `feasible_criterion` is stated, not proved; referee A's computation says it holds for every k ≥ 1.
