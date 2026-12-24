# Referee report on W3/TL-2Q-JC.md §§1–2 (Propositions S and G)

*Independent referee, working alone. Started 12:24:03 UTC 2026-12-24 (`date -u`). Working files `W3/tl2q-jc-ref/`.
Labels: [P] checked step by step here, [C] computed (program, range), [J] judgement.*

## State and next step

(12:26:30 UTC, `date -u`.) **Complete.** Propositions S and G proved as stated in §§1–2 (three wording defects outside
them); enumeration on five full trees, 0 failures, both mutations fail. Nothing of mine runs.

## Verdicts

| clause | verdict |
|---|---|
| S (a): digits i of the child, y ≡ αx + γ (mod q), α = 3r₀/2 a unit | **proved as stated** [P] (⌊N²/b^i⌋ = A + 2Rt + t²b^i; 2Rt ≡ 2r₀t, 3R²t ≡ 3r₀²t mod b; 2α·r₀ = 3r₀²; r₀ ≢ 0 mod q at a node) |
| S (b), unit nodes: parities, the bijection t ↦ (x mod q, t mod 2), c(w) = Σ_{π′}(q − u_{π₂} − u_{π′} + r_{π₂π′}(γ)) − D_w | **proved as stated** [P] (inclusion–exclusion over the bijection ξ ↦ αξ + γ; the only collision is π′ = π₂, (α − 1)ξ + γ ≡ 0) |
| S (b), even nodes: c(w) = 2(q − u_{π₂} − u_{π₃} + r_{π₂π₃}(γ) − [π₃ = π₂]·D_w) | **proved as stated in §1** [P]; **§0 (l. 26) states it WITHOUT the factor [π₃ = π₂], which is false** (D1; my mutation test: 29 failures at b = 10, 4,549 at b = 34) |
| the diagonal D_w, and α ≡ 1 | **proved** [P]: for α ≢ 1, D_w ∈ {0, 1} (one root of (α − 1)ξ + γ); for α ≡ 1 (r₀ ≡ 2/3 mod q), D_w = f_{π₂}·[γ ≡ 0] (stated in §3, lead 2) |
| S (c): mean of r over γ | **proved as stated** [P] |
| S (d), i ≥ 2: next square and cube parities, the k-form, the unit form c_w ⊕ k_x ⊕ t | **proved as stated** [P] (2b = 4q divides t²b^i and 2(R − r₀)t, and 3(R² − r₀²)t since R + r₀ is even; mod 4 with b ≡ 2) |
| levels i = 1 and i = 2 | S (a)–(c) hold from i = 1; S (d) needs i ≥ 2 (at i = 1, t²b reaches digit 2), as stated; Proposition G needs i ≥ 3 (its node w′ of depth ≥ 2), as stated — at i = 2 it fails (my mutation test) |
| twins (unit node: t and t + q have the same square letter and opposite next square parity) | **proved as stated** [P] (x(t + q) = x(t) + r₀b ≡ x(t); t mod 2 flips, k_x unchanged) |
| Proposition G (i ≥ 3) | **proved as stated** [P] (A ≡ κ₂ + 2ρ₁t′, B ≡ κ₃ + 6r₀ρ₁t′ mod q, the terms with b^(i−2) or b vanish for i ≥ 3; 6r₀ − 2α = 3r₀) |
| "on the subtree ρ₁ ≡ 0 the shift does not depend on the new digit at all" (State, l. 14) | **false** (D2): §2 itself says correctly that it depends on t′ through the carries κ₂, κ₃; at b = 14 and 22 every depth-2 node with ρ₁ ≡ 0 has γ taking 4 to 11 distinct values over t′ [C, `rho0.py`] |

**Both propositions are proved as stated in §§1–2**, with the two wording defects D1 (§0's even-node count) and D2 (the
State line on ρ₁ ≡ 0) outside them.

**The three statements about the director's leads (one sentence each).**
- Lead 1: **true** — under the sequential measure (a uniform child at each step) the new square letter has its parity
  forced by the node (S (b)) and, for a unit node, a residue weighted by its number of surviving cube twins (1 or 2), so
  it is not uniform on its free set.
- Lead 2: **true** — the inclusion–exclusion of S (b) needs the residues of ALL used letters of each parity (square and
  cube letters alike), since a cube letter can collide with an earlier square letter and conversely.
- Lead 4: **not established as stated** — its one structural reason in the State line (independence of t′ on ρ₁ ≡ 0) is
  false (D2), and what remains is small-q data (§2: one digit hits 3.8 of 5 … 8.7 of 11 residues on average, uniform
  would be every residue twice) plus the correct observation that the carries perturb the shift at the scale of the leading
  term; that is a [J], not a proof that the shift is far from uniform at large q.

**§§4–5 (not refereed as proofs).** The regimes (P3), (W), (F), (E) of §4 are stated consistently with §§1–2: the child
weights n_{π′}(w) are those of S (b), the crude overlap 0 ≤ r ≤ min(u, u′) gives n_{π′} ≤ min(f_{π₂}, f_{π′}), and the split
statistic is the one S (d) defines. (SPLIT) is well posed as a statement for a fixed q, but as written it lacks the
quantifier on q that §5's next sentence uses ("for every θ > 0 and q ≥ q₀(θ)"); it should read "for every θ > 0 there is
q₀(θ) such that for q ≥ q₀(θ), every λ in the compact range and every 2 ≤ i ≤ y₁q" (D3). Its D(w) is consistent with S (d)
(for a unit node the twins with both cube letters free put one child on each side).

## My enumeration [C]

Program `W3/tl2q-jc-ref/sg.py` (plain Python, written from the statements; `onestep.py`, `gamcheck.py` not read). It
builds the full tree of b to depth K − 1 and, at every node w of depth 1 ≤ i ≤ K − 1 and every t ∈ [0, b), checks: S (a)
(digits from N², N³ directly against x(t), y(t), and y ≡ αx + γ mod q); S (b) (parities, the bijection, the c(w) formula of
§1 against the direct child count, D_w ≤ 1 for α ≢ 1 and D_w = f_{π₂}[γ ≡ 0] for α ≡ 1); S (c) for every γ; S (d) at
i ≥ 2 (both next parities from the actual digits i + 1, the k-form, the unit form c_w ⊕ k_x ⊕ t); the twins (same square
letter and opposite next square parity for t and t + q, unit nodes); Proposition G for every node of depth ≥ 2 and every
t′ ∈ [0, b) (γ of R + t′b^i from its own A, B). Run on the M4 (run1, `sg_out.txt`):

| b (q) | depths | nodes (S (b)) | unit / even | α ≡ 1 nodes | S (a) checks | S (d) and G checks | twin pairs | failures |
|---|---|---|---|---|---|---|---|---|
| 10 (5) | 1–5 | 337 | 196 / 141 | 131 | 3,370 | 3,310 | 965 | 0 |
| 14 (7) | 1–4 | 3,281 | 1,626 / 1,655 | 889 | 45,934 | 45,794 | 11,347 | 0 |
| 22 (11) | 1–3 | 4,491 | 2,350 / 2,141 | 546 | 98,802 | 98,406 | 25,751 | 0 |
| **26 (13)** | 1–3 | 9,000 | 4,585 / 4,415 | 827 | 234,000 | 233,428 | 59,462 | 0 |
| **34 (17)** | 1–3 | 23,636 | 12,085 / 11,551 | 1,507 | 803,624 | 802,604 | 205,190 | 0 |

(b = 26 and 34 are bases the author did not use; the author's node counts 337, 3,281, 4,491 at b = 10, 14, 22 are
reproduced.)

**Mutation tests (must fail, and do):** MUT1, the even-node count as §0 writes it (D_w without [π₃ = π₂]): 29, 307,
720, 1,620, 4,549 failures at b = 10, 14, 22, 26, 34 — exactly the even nodes with π₃ ≠ π₂ and D_w > 0; MUT2,
Proposition G applied at i = 2: 48, 120, 360, 528, 960 failures. `rho0.py` (ivory, under a second): the D2 counterexample.

## Defects

- **D1** (§0, l. 26): the even-node count is stated without [π₃ = π₂] before D_w; false whenever π₃ ≠ π₂ and D_w = 1
  (29 nodes at b = 10, depth ≤ 5; 4,549 at b = 34, depth ≤ 3). Repair: copy §1 (b)'s formula.
- **D2** (State, l. 14): "on the subtree with digit 1 ≡ 0 mod q the shift does not depend on the new digit at all" is
  false; repair: "depends on it through the carries only" (as §2, §3 say).
- **D3** (§5, (SPLIT)): the quantifier on q is missing in the displayed statement.

## Not covered

§§4–5 as proofs (only the consistency asked for); `budget.py` and its table; the author's own programs (not read, not
run); Proposition G at depths beyond those of my full trees (the author's random checks go to i = 7 and q = 101).

## Hygiene

ivory: `sg.py 10 4` smoke test (under a second, load 0.12) and `rho0.py` (under a second, load 0.08), under
`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`. M4 (`~/claude/w3-tl2q-jc-ref/`): busy count 0 read in a call of
its own; run1 (`run1.sh`, `sg.py` at five bases sequentially), PID 13902, started 12:25:45 UTC (`date -u` in the starting
call), `nohup nice -n 19`; marker `run1.done` read once at 12:26:23 UTC; `ps -p 13902` empty at 12:26:30 UTC. No look at
a running output. Nothing under /tmp or /dev/shm; eventeo not used; the author's files and `TL-2Q-BP-REFEREE.md` not
changed. Nothing of mine runs. No slip that I know of.
