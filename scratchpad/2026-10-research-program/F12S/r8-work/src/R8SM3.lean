import R8SM3H
import R8SCrossStage

/-!
# Round 8, M3 closed (`R8SM3`, builder A)

`c12_55s_M3 : Field55s` with no hypothesis: `c12_55s_M3_of` (`R8SM3H`: ledger, T1, T2, S6 closed) with S7 from
builder E's `stage_cross_H` and S8 from E's `stage_pair_H` (`R8SPair`, imported through `R8SCrossStage`), both in
E's forms of 20:13 UTC (explicit `hS6`, `hS3r`), with `hS6 := stage_pass2_closed` and `hS3r := s3r_of_ledger`.
-/

namespace F12S.R8.S

/-- the field `c12_55s` of `Remaining11`, closed -/
theorem c12_55s_M3 : Field55s :=
  c12_55s_M3_of
    (fun {rows} hL {i n u v a c} hi hd hN hac ha1 ham hc1 hcm hu1 hv1 =>
      stage_cross_H (fun {rows'} hL' {i' x} hi' hx1 hxm hg hend => stage_pass2_closed hL' hi' hx1 hxm hg hend) hL
        (s3r_of_ledger hL) hi hd hN hac ha1 ham hc1 hcm hu1 hv1)
    (fun {rows} hL {i n u v a c} hi hd hN hac ha1 ham hc1 hcm hga hgc hu hv =>
      stage_pair_H (fun {rows'} hL' {i' x} hi' hx1 hxm hg hend => stage_pass2_closed hL' hi' hx1 hxm hg hend) hL
        (s3r_of_ledger hL) hi hd hN hac ha1 ham hc1 hcm hga hgc hu hv)

end F12S.R8.S
