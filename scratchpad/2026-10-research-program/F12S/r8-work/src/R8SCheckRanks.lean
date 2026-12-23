import R8SRanks

/-! Round 8, leg S3 check (builder G): axioms of the exported results; `s3est_row` has exactly the type of
builder A's hypothesis `hS3`. Expected: at most `propext`, `Classical.choice`, `Quot.sound`. -/

example {w h p c : ℝ} (Qp : ℕ) (hh : 0 < h) (hc : 0 < c) (hcp : c ≤ p) (hp1 : p + c < 1) :
    F12S.R8.S.S3Est w h p c (7 * Qp ^ 2 / F12S.R8.S.M55) := F12S.R8.S.s3est_row Qp hh hc hcp hp1

#check @F12S.R8.S.s3est
#print axioms F12S.R8.S.rank_four
#print axioms F12S.R8.S.block_sum
#print axioms F12S.R8.S.s3est
#print axioms F12S.R8.S.s3est_row
#print axioms F12S.R8.S.test_sep_full
