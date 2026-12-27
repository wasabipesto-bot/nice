# Clerk note 160 (2026-12-27): two Lean results with audit, entries Z12.19 and Z12.20; the open list brought up to date

From the research coordinator. One recorder round, dry run only, as always. Sources for every figure below:
`Z12/AUDIT-FAM.md` (329 lines; read it whole before writing: its two verdict lines, "The theorems in words",
"Reservations", sections B, F and "Increment to 984c6ba") and its evidence folder `Z12/audit-fam/`. Nothing else is a
public source for this round: the builders' design, log, briefs and Lean files are NOT public and are not named in
any public file (no file name beginning `Z12/N13`, `Z12/n13/`, `Z12/BRIEF-`; no hold-file name; no stage or leg
names such as "R5" or "leg C3"; say "the work" or "the build"). The modified sources of the outside package are not
public; say only "the sources are not published", with no reason (the word for the reason does not appear).

## What happened (for the entries; every statement below is in the audit report)

The generalised existence proof of Z12.7 and Z12.8 (the outside Lean proof of conjecture 1, carried here to every
large admissible prime-power base) was given its family of bases as a parameter (`BaseFamily`), and the four places
where it used "b is a power of one prime" became the fields of a structure `Sites Φ`. Two general theorems are
proved from `Sites Φ` alone (`every_large_base_of_sites`, `many_nice_of_sites`); the audit's census by full
dependency closure finds no declaration in their closures that assumes a prime power (55,449 and 55,443 constants,
0 flagged). That is the machine check of the census of Z12.15, and it closes its one known gap G1. Then the four
fields were proved:

- two of them for EVERY family, with no condition on the base: the band (through the contributed `band_separate`
  of Z12.17, `contrib/lumen/band-ratio/`) and the upper estimate (through the contributed joint retention rule of
  Z12.16, `contrib/lumen/joint-retention/`; two definitions inside proofs, `Retained` and `Plenty`, were changed
  for it, neither reachable from a target's type);
- the clearing and the exterior (low start and transfer) under conditions on the whole prime-power components.

The twelve contributed Lean files (seven of Z12.16 and Z12.17, five of Z12.18's `contrib/lumen/linear-guard/`) are
in the build byte for byte as published (sha256 checked by the audit).

## Entry Z12.19 (above Z12.18): large admissible bases with every whole component at least b^(1/10): a theorem in Lean, audited

- **Statement** (as Lean prints it; audit section B): `every_large_base_comp : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 →
  b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n`; `many_nice_comp`, the same
  hypotheses, conclusion `11 * mainTerm b ≤ 25 * ↑(niceList b).length`; `every_large_base_two_primes` (primes
  p < q ≤ p⁹, B ≤ p·q, the two residue conditions) and its count form; the families `FWide`, `F3`, `F16`.
- **In words** (the audit's): every base b ≥ B with b ≢ 3 mod 4, b ≢ 1 mod 5 in which every whole prime-power
  component t^v ∥ b is at least b^(1/10) has a nice number, and at least 11/25 of the main term's count. It
  contains every admissible prime power (Z12.7, Z12.8), b = p·q with q ≤ p⁹, and bases with two to ten prime
  factors balanced to within a tenth power, even bases with a large 2-component included.
- **Level**: Lean 4.36.0 with Mathlib `fc4f59e5`; axioms propext, Classical.choice, Quot.sound; audited once by an
  agent of this program that took no part in the work: commit `924fbbb`, fresh build of 513 modules on Mathlib
  alone, 0 failures; the plain forms' types closed over unchanged statement-file definitions and `mainTerm` only;
  the prime-power statements of the second audit print word for word; second kernel (nanoda) "Checked 60951
  declarations with no errors". Verdict: ACCEPTED WITH RESERVATIONS.
- **Reservations** (all five of the audit, in its words, shortened): B is not a number (≥ 2^120000); existence
  only; not covered: every base with a whole component below b^(1/10) (b = 2ℓ for ℓ > 512, every b ≡ 2 mod 4 above
  1024, a small prime to a small power), b ≡ 3 mod 4, b ≡ 1 mod 5, b < B; 15 `set_option` lines added since the
  second audit's commit, all of them limits (3 with contributed files; of the other 12, 11 repeat the option of the
  declaration they copy); one helper changed form (definitionally equal). And ours: proofs read by nobody (machine
  checked only); one audit; the sources are not published, so nobody outside can rebuild it today.
- **What it does to earlier entries** (dated pointers at each, as the log allows): Z12.15 (the candidate on paper
  for b = p·q, q < p⁹) and Z12.16 (two to nine components above b^(1/10)): now theorems in Lean, by this entry.
  Not every paper lemma was formalised as written: Lemma N12.5 was replaced by the contributed `band_separate`,
  and the band and upper places turned out to need no condition on the base at all. The census of Z12.15 and its
  gap G1: settled by machine.

## Entry Z12.20 (above Z12.19): components above a constant; every multiple of a fixed M; a theorem in Lean, audited

- **Statement** (audit, "Increment", item 3): `every_large_base_const : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 →
  b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n`; `many_nice_const` (the count);
  `nice_multiples : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n`; `every_large_base_comp40`,
  `many_nice_comp40` (hypothesis `b ≤ (t ^ b.factorization t) ^ 40`, ∃ B only: the range of Z12.17; they contain
  the tenth-root forms of Z12.19).
- **In words**: there are constants K and B such that every base b ≥ B with the two residue conditions, all of
  whose whole prime-power components are at least K, has a nice number (and 11/25 of the main term); there is an
  M > 0 every positive multiple of which has a nice number. That the bases with a nice number have positive lower
  density (at least 1/M) follows in words and is not a compiled statement.
- **How**: the contributed argument of Z12.18 as two wirings into the build of Z12.19: the clearing at components
  of constant size (the contributed `Clearing`, `Family`: `cutoff`, `progression`), and the transfer by the
  contributed weighted sum (`weighted`) fed by the proof's own per-step bound at a rate that depends on the depth
  (every component at least 2^1024 there; the contributed one-step estimate, Proposition TV of the notes, is not
  used). The hypothesis `assembly` of `cutoff` and `progression` ("every growing admissible family is eventually
  good") is discharged by proved statements (`eventually_nice_grow`, `eventually_many_grow`): the audit shows it.
- **Level**: as Z12.19; commit `984c6ba`: nine new leaf modules, no existing file changed, compiled on the audit's
  own fresh build; no `set_option` in the nine; second kernel "Checked 60904 declarations with no errors".
  Verdict: ACCEPTED WITH RESERVATIONS.
- **Reservations**: K, B and M are not numbers: `cutoff` argues by contradiction and no witness can be read off
  (M = 20·(N+1)·(K!)^K in terms of them); the paper's estimate K ≥ e^(8·10⁹) of Z12.18 is NOT compiled and not
  claimed; existence only; not covered: every base with a whole component below K (b = 2ℓ, every b with
  v₂(b) = 1 unless K ≤ 2, a small prime to a small power), the two residue classes, b < B; every multiple of M is
  ≡ 0 mod 20; proofs read by nobody; one audit; the sources are not published.
- **Earlier entries**: Z12.17 (q ≤ p³⁹) and Z12.18 (components above a constant; conditional, on paper): now
  theorems in Lean in the forms above; Z12.18's conditions (the census, the uncompiled wirings, `BridgeInput`, the
  cut window read from a cross-reading) are all discharged by the build; its two open points stay open: nothing
  effective, and every base with a component below K.

## The other public files (current state only; no "new", no "done")

- **`PUBLIC/OPEN.md`**. 1(e): "In work here: nothing." (keep "Claimed" and "Under check" exactly as they stand
  now: issue 207 claimed, pull request 206 under check); the sentence on prime powers and "a candidate on paper,
  not compiled, Z12.15 to Z12.18" becomes the current state (theorems in Lean, Z12.19 and Z12.20). The lead
  paragraph of section 2 ("First, what would turn the candidates on paper … into theorems … in design here") is
  replaced: the candidates are theorems; what is open on existence is below. Item 3 (b) (the machine check of the
  reduction): done as far as the four hypotheses go: at b = 2ℓ the band and the upper estimate now hold by
  machine (they hold for every family); the clearing and the exterior are the two that stop there. Item 3 (d):
  (d1) compiled (Z12.19, Z12.20); (d2) **a whole component below the constant K** stays, and is now the single
  open case for existence at large admissible bases: b = 2ℓ first, every b with v₂(b) = 1; say exactly what is
  missing there in the proof's terms: the clearing (the bridge hypothesis at small η) and the transfer and low
  start (they use every component at least 2^1024 and one large odd component), while the band and the upper
  estimate are free; (d3) **an effective threshold** stays: K, B, M are not numbers; first step: make the choice
  of η explicit (it is existential inside the proof of the permutation estimate), which would give
  K ≥ max(2^1024, e^(4C₀/η₀)). Add one target in the same item: **(d4) a reading by a person or an independent
  rebuild**: the statements and the audit are public, the sources are not. Keep these among the high-value
  targets at the top of section 2, (d2) first. Numbers "46 to 204" stay (206 is under check).
- **`PUBLIC/README.md`**: the conjecture-1 line of the table (short: add "and to every large admissible base
  with all whole components above a constant (Z12.19, Z12.20; audited)") and the conjecture-1 section (current
  state: prime powers audited twice; the families of Z12.19 and Z12.20 audited once; what is not covered; the
  sources not published). The table keeps 12 lines and the sections 12 headings.
- **`PUBLIC/RESULTS.md`**: the two theorems with their level and reservations, in the place where Z12.7 and
  Z12.8 stand; the clause on Z12.18 (conditional, on paper) becomes the current state.
- **`PUBLIC/DEAD-ENDS.md`**: nothing, unless a sentence there says the candidate is uncompiled: then make it true.
- **`PUBLIC/publish.py`**: COPY entries `Z12/AUDIT-FAM.md` and `Z12/audit-fam` (a comment line of its own before
  them); IDs Z12.19, Z12.20. Run the staging lint on the audit folder as on the earlier audits' (no model name,
  login name, home path; no file of the outside package; no builders' file name). The exclusion of
  `contrib-checks/pr206/` stays.
- JOURNAL, LEDGER as usual (the line N13 of the plan: R1, R2, R4, R5 compiled and audited; legs D1, D2, G1 to G3
  fell away; open: the case b = 2ℓ, an effective K).

Hand back as always: what you changed, the dry run's file list, anything you held back and why.
