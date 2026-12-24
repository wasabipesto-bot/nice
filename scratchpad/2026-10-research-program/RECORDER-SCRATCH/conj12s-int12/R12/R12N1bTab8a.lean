import R12N1bCore

/-! Round 12, leg L13 (N1b), table: the pairs (d, q) = (8, 1) … (8, 72), each by `n1b_case` at the least
failing `t₀` (from `F12S/design12-work/n1b_first_fail.txt`; a wrong `t₀` would fail its `decide`). -/

namespace F12S.R12

open F12S

theorem n1b_8_1 : ∀ t, Adm 8 1 t → (44 / 100 : ℚ) ≤ S5q 8 1 t → (1, t) ∈ Tab 8 :=
  n1b_case 76 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_2 : ∀ t, Adm 8 2 t → (44 / 100 : ℚ) ≤ S5q 8 2 t → (2, t) ∈ Tab 8 :=
  n1b_case 75 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_3 : ∀ t, Adm 8 3 t → (44 / 100 : ℚ) ≤ S5q 8 3 t → (3, t) ∈ Tab 8 :=
  n1b_case 12 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_4 : ∀ t, Adm 8 4 t → (44 / 100 : ℚ) ≤ S5q 8 4 t → (4, t) ∈ Tab 8 :=
  n1b_case 74 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_5 : ∀ t, Adm 8 5 t → (44 / 100 : ℚ) ≤ S5q 8 5 t → (5, t) ∈ Tab 8 :=
  n1b_case 74 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_6 : ∀ t, Adm 8 6 t → (44 / 100 : ℚ) ≤ S5q 8 6 t → (6, t) ∈ Tab 8 :=
  n1b_case 10 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_7 : ∀ t, Adm 8 7 t → (44 / 100 : ℚ) ≤ S5q 8 7 t → (7, t) ∈ Tab 8 :=
  n1b_case 73 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_8 : ∀ t, Adm 8 8 t → (44 / 100 : ℚ) ≤ S5q 8 8 t → (8, t) ∈ Tab 8 :=
  n1b_case 72 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_9 : ∀ t, Adm 8 9 t → (44 / 100 : ℚ) ≤ S5q 8 9 t → (9, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_10 : ∀ t, Adm 8 10 t → (44 / 100 : ℚ) ≤ S5q 8 10 t → (10, t) ∈ Tab 8 :=
  n1b_case 71 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_11 : ∀ t, Adm 8 11 t → (44 / 100 : ℚ) ≤ S5q 8 11 t → (11, t) ∈ Tab 8 :=
  n1b_case 71 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_12 : ∀ t, Adm 8 12 t → (44 / 100 : ℚ) ≤ S5q 8 12 t → (12, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_13 : ∀ t, Adm 8 13 t → (44 / 100 : ℚ) ≤ S5q 8 13 t → (13, t) ∈ Tab 8 :=
  n1b_case 70 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_14 : ∀ t, Adm 8 14 t → (44 / 100 : ℚ) ≤ S5q 8 14 t → (14, t) ∈ Tab 8 :=
  n1b_case 69 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_15 : ∀ t, Adm 8 15 t → (44 / 100 : ℚ) ≤ S5q 8 15 t → (15, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_16 : ∀ t, Adm 8 16 t → (44 / 100 : ℚ) ≤ S5q 8 16 t → (16, t) ∈ Tab 8 :=
  n1b_case 68 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_17 : ∀ t, Adm 8 17 t → (44 / 100 : ℚ) ≤ S5q 8 17 t → (17, t) ∈ Tab 8 :=
  n1b_case 68 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_18 : ∀ t, Adm 8 18 t → (44 / 100 : ℚ) ≤ S5q 8 18 t → (18, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_19 : ∀ t, Adm 8 19 t → (44 / 100 : ℚ) ≤ S5q 8 19 t → (19, t) ∈ Tab 8 :=
  n1b_case 67 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_20 : ∀ t, Adm 8 20 t → (44 / 100 : ℚ) ≤ S5q 8 20 t → (20, t) ∈ Tab 8 :=
  n1b_case 66 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_21 : ∀ t, Adm 8 21 t → (44 / 100 : ℚ) ≤ S5q 8 21 t → (21, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_22 : ∀ t, Adm 8 22 t → (44 / 100 : ℚ) ≤ S5q 8 22 t → (22, t) ∈ Tab 8 :=
  n1b_case 65 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_23 : ∀ t, Adm 8 23 t → (44 / 100 : ℚ) ≤ S5q 8 23 t → (23, t) ∈ Tab 8 :=
  n1b_case 63 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_24 : ∀ t, Adm 8 24 t → (44 / 100 : ℚ) ≤ S5q 8 24 t → (24, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_25 : ∀ t, Adm 8 25 t → (44 / 100 : ℚ) ≤ S5q 8 25 t → (25, t) ∈ Tab 8 :=
  n1b_case 60 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_26 : ∀ t, Adm 8 26 t → (44 / 100 : ℚ) ≤ S5q 8 26 t → (26, t) ∈ Tab 8 :=
  n1b_case 58 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_27 : ∀ t, Adm 8 27 t → (44 / 100 : ℚ) ≤ S5q 8 27 t → (27, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_28 : ∀ t, Adm 8 28 t → (44 / 100 : ℚ) ≤ S5q 8 28 t → (28, t) ∈ Tab 8 :=
  n1b_case 54 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_29 : ∀ t, Adm 8 29 t → (44 / 100 : ℚ) ≤ S5q 8 29 t → (29, t) ∈ Tab 8 :=
  n1b_case 52 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_30 : ∀ t, Adm 8 30 t → (44 / 100 : ℚ) ≤ S5q 8 30 t → (30, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_31 : ∀ t, Adm 8 31 t → (44 / 100 : ℚ) ≤ S5q 8 31 t → (31, t) ∈ Tab 8 :=
  n1b_case 48 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_32 : ∀ t, Adm 8 32 t → (44 / 100 : ℚ) ≤ S5q 8 32 t → (32, t) ∈ Tab 8 :=
  n1b_case 46 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_33 : ∀ t, Adm 8 33 t → (44 / 100 : ℚ) ≤ S5q 8 33 t → (33, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_34 : ∀ t, Adm 8 34 t → (44 / 100 : ℚ) ≤ S5q 8 34 t → (34, t) ∈ Tab 8 :=
  n1b_case 42 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_35 : ∀ t, Adm 8 35 t → (44 / 100 : ℚ) ≤ S5q 8 35 t → (35, t) ∈ Tab 8 :=
  n1b_case 40 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_36 : ∀ t, Adm 8 36 t → (44 / 100 : ℚ) ≤ S5q 8 36 t → (36, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_37 : ∀ t, Adm 8 37 t → (44 / 100 : ℚ) ≤ S5q 8 37 t → (37, t) ∈ Tab 8 :=
  n1b_case 37 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_38 : ∀ t, Adm 8 38 t → (44 / 100 : ℚ) ≤ S5q 8 38 t → (38, t) ∈ Tab 8 :=
  n1b_case 35 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_39 : ∀ t, Adm 8 39 t → (44 / 100 : ℚ) ≤ S5q 8 39 t → (39, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_40 : ∀ t, Adm 8 40 t → (44 / 100 : ℚ) ≤ S5q 8 40 t → (40, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_41 : ∀ t, Adm 8 41 t → (44 / 100 : ℚ) ≤ S5q 8 41 t → (41, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_42 : ∀ t, Adm 8 42 t → (44 / 100 : ℚ) ≤ S5q 8 42 t → (42, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_43 : ∀ t, Adm 8 43 t → (44 / 100 : ℚ) ≤ S5q 8 43 t → (43, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_44 : ∀ t, Adm 8 44 t → (44 / 100 : ℚ) ≤ S5q 8 44 t → (44, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_45 : ∀ t, Adm 8 45 t → (44 / 100 : ℚ) ≤ S5q 8 45 t → (45, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_46 : ∀ t, Adm 8 46 t → (44 / 100 : ℚ) ≤ S5q 8 46 t → (46, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_47 : ∀ t, Adm 8 47 t → (44 / 100 : ℚ) ≤ S5q 8 47 t → (47, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_48 : ∀ t, Adm 8 48 t → (44 / 100 : ℚ) ≤ S5q 8 48 t → (48, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_49 : ∀ t, Adm 8 49 t → (44 / 100 : ℚ) ≤ S5q 8 49 t → (49, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_50 : ∀ t, Adm 8 50 t → (44 / 100 : ℚ) ≤ S5q 8 50 t → (50, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_51 : ∀ t, Adm 8 51 t → (44 / 100 : ℚ) ≤ S5q 8 51 t → (51, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_52 : ∀ t, Adm 8 52 t → (44 / 100 : ℚ) ≤ S5q 8 52 t → (52, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_53 : ∀ t, Adm 8 53 t → (44 / 100 : ℚ) ≤ S5q 8 53 t → (53, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_54 : ∀ t, Adm 8 54 t → (44 / 100 : ℚ) ≤ S5q 8 54 t → (54, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_55 : ∀ t, Adm 8 55 t → (44 / 100 : ℚ) ≤ S5q 8 55 t → (55, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_56 : ∀ t, Adm 8 56 t → (44 / 100 : ℚ) ≤ S5q 8 56 t → (56, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_57 : ∀ t, Adm 8 57 t → (44 / 100 : ℚ) ≤ S5q 8 57 t → (57, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_58 : ∀ t, Adm 8 58 t → (44 / 100 : ℚ) ≤ S5q 8 58 t → (58, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_59 : ∀ t, Adm 8 59 t → (44 / 100 : ℚ) ≤ S5q 8 59 t → (59, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_60 : ∀ t, Adm 8 60 t → (44 / 100 : ℚ) ≤ S5q 8 60 t → (60, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_61 : ∀ t, Adm 8 61 t → (44 / 100 : ℚ) ≤ S5q 8 61 t → (61, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_62 : ∀ t, Adm 8 62 t → (44 / 100 : ℚ) ≤ S5q 8 62 t → (62, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_63 : ∀ t, Adm 8 63 t → (44 / 100 : ℚ) ≤ S5q 8 63 t → (63, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_64 : ∀ t, Adm 8 64 t → (44 / 100 : ℚ) ≤ S5q 8 64 t → (64, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_65 : ∀ t, Adm 8 65 t → (44 / 100 : ℚ) ≤ S5q 8 65 t → (65, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_66 : ∀ t, Adm 8 66 t → (44 / 100 : ℚ) ≤ S5q 8 66 t → (66, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_67 : ∀ t, Adm 8 67 t → (44 / 100 : ℚ) ≤ S5q 8 67 t → (67, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_68 : ∀ t, Adm 8 68 t → (44 / 100 : ℚ) ≤ S5q 8 68 t → (68, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_69 : ∀ t, Adm 8 69 t → (44 / 100 : ℚ) ≤ S5q 8 69 t → (69, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_70 : ∀ t, Adm 8 70 t → (44 / 100 : ℚ) ≤ S5q 8 70 t → (70, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_71 : ∀ t, Adm 8 71 t → (44 / 100 : ℚ) ≤ S5q 8 71 t → (71, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_8_72 : ∀ t, Adm 8 72 t → (44 / 100 : ℚ) ≤ S5q 8 72 t → (72, t) ∈ Tab 8 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

end F12S.R12
