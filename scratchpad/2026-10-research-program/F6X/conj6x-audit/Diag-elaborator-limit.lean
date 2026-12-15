import F6X.Main
set_option linter.constructorNameAsVariable false
theorem e1 : (F6X.IT00 29).Nonempty :=
  ⟨(0, 0), by
    simp only [F6X.IT00, F6X.rows00, F6A.rowsC, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    decide +kernel⟩
theorem e2 : ∃ x ∈ F6X.IT00 29, ∃ Φ : ℤ, 3 * (F6A.fT0 29 x : ℤ) ≡ Φ [ZMOD F6A.pp 29]
    ∧ F6A.bT1hi 29 < Φ ∧ Φ < F6A.bS0lo 29 :=
  Exists.elim e1 (fun x hx => ⟨x, hx, (F6X.ph_T00 F6X.side_29 F6X.big_29 F6X.t1_29 hx).2⟩)
#print axioms e2
