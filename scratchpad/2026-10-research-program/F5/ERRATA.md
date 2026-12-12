# Errata to the F5 blueprint (`F5/BLUEPRINT-F5.md`)

## E1 (2026-12-12, found by runner MACRO, repaired by runner FIX1): `upF_lift` (§5.6, Appendix C.6) is false as stated

**As it was** (`Conj5/Macro.lean`, Appendix C.6):

```lean
theorem upF_lift {b m ns : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m 3) (hbulk : BulkCu m (μ .Y)) :
    (upF b m (macroOf b a L Hc) 3 μ / dd b) % dd b ^ 2
      = (upF b m (macroOf b a 0 Hc) 3 μ / dd b
          + 3 * kpr (μ .Y / m) * (b - 1) * ((L (μ .Y % m - 1) + 4 * (b - 1) - L (μ .Y % m)) % (4 * (b - 1))))
        % dd b ^ 2
```

**Why it is false.** No bound is put on `L`, and the shift is written with the truncated natural difference
`L(i−1) + 4p − L i` (i := μ.Y % m, p = b − 1). PROOF Lemma 3.8 (true, and proved here as the congruence inside
`upF_lift_of_le`) gives ξ_L ≡ ξ_0 + 3k′p(L_{i−1} − L_i) (mod d²) for all integer L. When `L i > L(i−1) + 4p` the
truncation turns `L(i−1) + 4p − L i` into 0, which is not ≡ L_{i−1} − L_i (mod 4p) in general.

**Counterexample.** b = 20 (p = d = 19, d² = 361), m = 8, ns = 0, any `a`, `Hc = 0`, μ = Y³ (∈ `macroSet 20 0 8 3`,
`BulkCu 8 3`, k′ = `kpr 0` = 1, i = 3), `L := fun i => if i = 3 then 77 else 0` (77 = 4p + 1). Left side
(ξ_0 − 3·19·77) mod 361; right side ξ_0 mod 361; 3·19·77 = 4389 = 12·361 + 57 ≢ 0. (Derived from the proved
congruence; the negation itself is not formalised.)

**The written proof is not affected.** PROOF Lemma 3.8 is stated for integer L_i with the integer difference
L_{i−1} − L_i; Definition 4.2 and Lemma 7.4 take L ∈ {0, …, 4p − 1}^m. The error is in the blueprint's
restatement only (the ℕ encoding of the difference without the range of L).

**Replacement** (weakens nothing that is used): the same statement with the hypothesis

```lean
    (hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1))
```

added after `hbulk` (it holds whenever every `L i < 4p`). `upF_lift` is now this statement, proved by
`upF_lift_of_le` (MACRO's proof, which does not need `hμ`; kept under its name).

**Where it is used.** Only `Conj5/Lifts.lean`: the auxiliary lemma `Lifts.lift_term` (STRINGS) now takes the same
hypothesis `hL : L i ≤ L (i − 1) + 4 * (b − 1)`; its one caller, the proof of `lifts_exist`, supplies it from
`liftOf_lt` (L := `liftOf b Δ'`). The statements of `lifts_exist`, `lifts_prime`, `liftsOf_spec` are unchanged.
No other module names `upF_lift` (`grep` over the package, 2026-12-12).

## E2 (2026-12-12, found by runners SW2 and EAF independently, repaired by EAF): `siteList_ok` and `topSite_mem` (§5.9, Appendix C.9) are false as stated

**As it was** (`Conj5/Expansion.lean`): `RootOk` had the fields `hm`, `hM`, `hH`, `hsep : Sep b (PP b) (Theta …) V x`;
`topSite_mem {M H j} (hj : j = 2 ∨ j = 3) : topSite b m ns j ∈ siteSet b m M H j`; `siteList_ok (h : RootOk …) (hj)`
with `TopOk … ⟨topSite b m ns j, topSite_mem hj⟩ …`.

**Why false.** (a) `Sep`'s last clause asks for a gap `Θ` only between offset sums that are *different*; it allows two
different multisets of at most three offsets with *equal* sums (e.g. x_j = P·(N + K·j) with K·P ≥ Θ, N ≥ K·b: then
x_0 + x_3 = x_1 + x_2 and every clause of `Sep` holds). The monomials `Y^a Z_0 Z_3` and `Y^a Z_1 Z_2` (a < 2(m+1)) are both
in `macroSet … 2`, hence distinct sites of `siteList … 2` at the same position: `Ok.inj` fails. (Checked by hand, not
compiled.) (b) `topSite_mem` has no hypothesis on `A_top`; for `H.Atop = 0` the coefficient of `Y^{j(m+1)} T^j` in
`npoly ^ j` is `A_top^j = 0` (proved: `Ex.coeff_topSite`), and the monomial is not in `macroSet`, so it is not a site.

**The written proof is not affected.** PROOF Definition 6.4 says "the sums Σ_{j∈S} x_j over multisets S of at most three
indices are pairwise ≥ Θ apart", i.e. distinct multisets; the blueprint's `Sep` weakened "distinct multisets" to
"distinct sums". PROOF Lemma 6.5 (S4) uses A_top ≥ 1 (Definition 6.1). Restatement errors only.

**Replacement.** `RootOk` gets a fifth field `hch : Chamber b (PP b) (Theta m M jmax ns) V x` (in the chamber distinct
multisets have sums ≥ ε₀V/2 ≥ Θ apart: `Ex.macro_sep`, from `Ex.sum_t0_sep`, valid for every b); `topSite_mem` gets the
first explicit hypothesis `(hA : 1 ≤ H.Atop)`, and `siteList_ok` refers to `topSite_mem h.hH.hAtop1 hj`. All other
statements keep their text (they quantify over `RootOk`).

**Where used / repaired.** `RootOk` is constructed only in `Main.theoremC` (now `⟨…, chamber_sep hb20 hch hxpos, hch⟩`;
the chamber point was already there). `topSite_mem` is used in `SwitchAux` (three places, now
`topSite_mem h.hH.hAtop1 …`, `h : RootOk` in scope). `Sep` itself is unchanged.
