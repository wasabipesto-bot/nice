import R8SDataOK
import R8STab_0
import R8STab_1
import R8STab_2
import R8STab_3
import R8STab_4
import R8STab_5
import R8STab_6
import R8STab_7
import R8STab_8
import R8STab_9
import R8SRows_0_z
import R8SRows_0_e
import R8SRows_1_z
import R8SRows_1_e
import R8SRows_2_z
import R8SRows_2_e
import R8SRows_3_z
import R8SRows_3_e
import R8SRows_4_z
import R8SRows_4_e
import R8SRows_5_z
import R8SRows_5_e
import R8SRows_6_z
import R8SRows_6_e
import R8SCheckSoundC

/-!
# Round 8, leg S6: the ledger of track S on the seven generated rows (builder F)

`rows55` = the seven checked rows, decoded; `rows55_ok` from `rowErr_of_check` and the kernel checks of the pieces
(`R8SRows_k`, `_z`, `_e`, the tables `R8STab_*`, `sq55` in `R8SDataOK`); `complete55` by `decide`;
`ledger55_holds : Ledger55 rows55`.
-/

namespace F12S.R8.S.C55

theorem row55_0_ok : check55 sq55 tab55_9_20_7_50 tab55_1_4_13_200 row55_0 = true := by
  simp only [check55, row55_0_a, row55_0_z, row55_0_e, Bool.and_self]

theorem row55_0_OK : (decode55 row55_0).OK :=
  rowErr_of_check sq55 tab55_9_20_7_50 tab55_1_4_13_200 row55_0 sq55_ok tab55_9_20_7_50_ok tab55_1_4_13_200_ok row55_0_ok

theorem row55_1_ok : check55 sq55 tab55_39_50_3_125 tab55_92_125_3_125 row55_1 = true := by
  simp only [check55, row55_1_a, row55_1_z, row55_1_e, Bool.and_self]

theorem row55_1_OK : (decode55 row55_1).OK :=
  rowErr_of_check sq55 tab55_39_50_3_125 tab55_92_125_3_125 row55_1 sq55_ok tab55_39_50_3_125_ok tab55_92_125_3_125_ok row55_1_ok

theorem row55_2_ok : check55 sq55 tab55_14_25_3_100 tab55_13_25_13_500 row55_2 = true := by
  simp only [check55, row55_2_a, row55_2_z, row55_2_e, Bool.and_self]

theorem row55_2_OK : (decode55 row55_2).OK :=
  rowErr_of_check sq55 tab55_14_25_3_100 tab55_13_25_13_500 row55_2 sq55_ok tab55_14_25_3_100_ok tab55_13_25_13_500_ok row55_2_ok

theorem row55_3_ok : check55 sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_3 = true := by
  simp only [check55, row55_3_a, row55_3_z, row55_3_e, Bool.and_self]

theorem row55_3_OK : (decode55 row55_3).OK :=
  rowErr_of_check sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_3 sq55_ok tab55_1_2_9_100_ok tab55_43_100_1_20_ok row55_3_ok

theorem row55_4_ok : check55 sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_4 = true := by
  simp only [check55, row55_4_a, row55_4_z, row55_4_e, Bool.and_self]

theorem row55_4_OK : (decode55 row55_4).OK :=
  rowErr_of_check sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_4 sq55_ok tab55_1_2_9_100_ok tab55_43_100_1_20_ok row55_4_ok

theorem row55_5_ok : check55 sq55 tab55_3_50_3_125 tab55_3_100_1_50 row55_5 = true := by
  simp only [check55, row55_5_a, row55_5_z, row55_5_e, Bool.and_self]

theorem row55_5_OK : (decode55 row55_5).OK :=
  rowErr_of_check sq55 tab55_3_50_3_125 tab55_3_100_1_50 row55_5 sq55_ok tab55_3_50_3_125_ok tab55_3_100_1_50_ok row55_5_ok

theorem row55_6_ok : check55 sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_6 = true := by
  simp only [check55, row55_6_a, row55_6_z, row55_6_e, Bool.and_self]

theorem row55_6_OK : (decode55 row55_6).OK :=
  rowErr_of_check sq55 tab55_1_2_9_100 tab55_43_100_1_20 row55_6 sq55_ok tab55_1_2_9_100_ok tab55_43_100_1_20_ok row55_6_ok

/-- the seven rows of the §5.3 table, decoded -/
def rows55 : List F12S.R8.S.Row55 :=
  [decode55 row55_0, decode55 row55_1, decode55 row55_2, decode55 row55_3, decode55 row55_4,
   decode55 row55_5, decode55 row55_6]

theorem rows55_ok : ∀ r ∈ rows55, r.OK := by
  intro r hr
  simp only [rows55, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  exacts [row55_0_OK, row55_1_OK, row55_2_OK, row55_3_OK, row55_4_OK, row55_5_OK, row55_6_OK]

/-- the ledger's `complete`: every entry of the §5.3 table has a row with its parameters and left side -/
theorem complete55 : ∀ e ∈ F12S.R8.S.table55, ∃ r ∈ rows55, r.tag = e.1 ∧ r.Qp = e.2.1 ∧ r.f = e.2.2.1 ∧
    r.w = e.2.2.2.1 ∧ r.h = e.2.2.2.2.1 ∧ r.p = e.2.2.2.2.2.1 ∧ r.c = e.2.2.2.2.2.2 ∧
    r.lhs = (if e.1 = 0 then (r.w - r.p) * F12S.R8.S.lam55 else r.w - r.p) := by
  decide +kernel

/-- the ledger of track S holds on the generated rows -/
theorem ledger55_holds : F12S.R8.S.Ledger55 rows55 := ⟨rows55_ok, complete55⟩

end F12S.R8.S.C55
