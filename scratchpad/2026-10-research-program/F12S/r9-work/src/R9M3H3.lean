import R9M3H2
import R9F_CoverL9

/-!
# Round 9, the field `c12_62` against C6 alone (`R9M3H3`, builder B)

`c12_62_M3_of_C6'`: `Field62` with the ONLY hypothesis the frozen type of C6 `phase_main` (`l12_PhaseMain`);
D3, B4, D4, L9's rounds, L6's cases (`l6_cases_ok`, `l6_cover_l9`) and L10's progressions are all compiled.
-/

namespace F12S.R9

/-- `c12_62` from C6 `phase_main` alone -/
theorem c12_62_M3_of_C6' (hC6 : l12_PhaseMain) : Field62 :=
  c12_62_M3_of_C6 hC6 l6_cases_ok l6_cover_l9

end F12S.R9
