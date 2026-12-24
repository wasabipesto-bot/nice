import R12N1bCore

/-! Round 12, leg L13 (N1b), table: the pairs (d, q) = (1, 1) … (1, 143), each by `n1b_case` at the least
failing `t₀` (from `F12S/design12-work/n1b_first_fail.txt`; a wrong `t₀` would fail its `decide`). -/

namespace F12S.R12

open F12S

theorem n1b_1_1 : ∀ t, Adm 1 1 t → (44 / 100 : ℚ) ≤ S5q 1 1 t → (1, t) ∈ Tab 1 :=
  n1b_case 72 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_2 : ∀ t, Adm 1 2 t → (44 / 100 : ℚ) ≤ S5q 1 2 t → (2, t) ∈ Tab 1 :=
  n1b_case 68 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_3 : ∀ t, Adm 1 3 t → (44 / 100 : ℚ) ≤ S5q 1 3 t → (3, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_4 : ∀ t, Adm 1 4 t → (44 / 100 : ℚ) ≤ S5q 1 4 t → (4, t) ∈ Tab 1 :=
  n1b_case 46 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_5 : ∀ t, Adm 1 5 t → (44 / 100 : ℚ) ≤ S5q 1 5 t → (5, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_6 : ∀ t, Adm 1 6 t → (44 / 100 : ℚ) ≤ S5q 1 6 t → (6, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_7 : ∀ t, Adm 1 7 t → (44 / 100 : ℚ) ≤ S5q 1 7 t → (7, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_8 : ∀ t, Adm 1 8 t → (44 / 100 : ℚ) ≤ S5q 1 8 t → (8, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_9 : ∀ t, Adm 1 9 t → (44 / 100 : ℚ) ≤ S5q 1 9 t → (9, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_10 : ∀ t, Adm 1 10 t → (44 / 100 : ℚ) ≤ S5q 1 10 t → (10, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_11 : ∀ t, Adm 1 11 t → (44 / 100 : ℚ) ≤ S5q 1 11 t → (11, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_12 : ∀ t, Adm 1 12 t → (44 / 100 : ℚ) ≤ S5q 1 12 t → (12, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_13 : ∀ t, Adm 1 13 t → (44 / 100 : ℚ) ≤ S5q 1 13 t → (13, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_14 : ∀ t, Adm 1 14 t → (44 / 100 : ℚ) ≤ S5q 1 14 t → (14, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_15 : ∀ t, Adm 1 15 t → (44 / 100 : ℚ) ≤ S5q 1 15 t → (15, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_16 : ∀ t, Adm 1 16 t → (44 / 100 : ℚ) ≤ S5q 1 16 t → (16, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_17 : ∀ t, Adm 1 17 t → (44 / 100 : ℚ) ≤ S5q 1 17 t → (17, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_18 : ∀ t, Adm 1 18 t → (44 / 100 : ℚ) ≤ S5q 1 18 t → (18, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_19 : ∀ t, Adm 1 19 t → (44 / 100 : ℚ) ≤ S5q 1 19 t → (19, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_20 : ∀ t, Adm 1 20 t → (44 / 100 : ℚ) ≤ S5q 1 20 t → (20, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_21 : ∀ t, Adm 1 21 t → (44 / 100 : ℚ) ≤ S5q 1 21 t → (21, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_22 : ∀ t, Adm 1 22 t → (44 / 100 : ℚ) ≤ S5q 1 22 t → (22, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_23 : ∀ t, Adm 1 23 t → (44 / 100 : ℚ) ≤ S5q 1 23 t → (23, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_24 : ∀ t, Adm 1 24 t → (44 / 100 : ℚ) ≤ S5q 1 24 t → (24, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_25 : ∀ t, Adm 1 25 t → (44 / 100 : ℚ) ≤ S5q 1 25 t → (25, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_26 : ∀ t, Adm 1 26 t → (44 / 100 : ℚ) ≤ S5q 1 26 t → (26, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_27 : ∀ t, Adm 1 27 t → (44 / 100 : ℚ) ≤ S5q 1 27 t → (27, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_28 : ∀ t, Adm 1 28 t → (44 / 100 : ℚ) ≤ S5q 1 28 t → (28, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_29 : ∀ t, Adm 1 29 t → (44 / 100 : ℚ) ≤ S5q 1 29 t → (29, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_30 : ∀ t, Adm 1 30 t → (44 / 100 : ℚ) ≤ S5q 1 30 t → (30, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_31 : ∀ t, Adm 1 31 t → (44 / 100 : ℚ) ≤ S5q 1 31 t → (31, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_32 : ∀ t, Adm 1 32 t → (44 / 100 : ℚ) ≤ S5q 1 32 t → (32, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_33 : ∀ t, Adm 1 33 t → (44 / 100 : ℚ) ≤ S5q 1 33 t → (33, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_34 : ∀ t, Adm 1 34 t → (44 / 100 : ℚ) ≤ S5q 1 34 t → (34, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_35 : ∀ t, Adm 1 35 t → (44 / 100 : ℚ) ≤ S5q 1 35 t → (35, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_36 : ∀ t, Adm 1 36 t → (44 / 100 : ℚ) ≤ S5q 1 36 t → (36, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_37 : ∀ t, Adm 1 37 t → (44 / 100 : ℚ) ≤ S5q 1 37 t → (37, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_38 : ∀ t, Adm 1 38 t → (44 / 100 : ℚ) ≤ S5q 1 38 t → (38, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_39 : ∀ t, Adm 1 39 t → (44 / 100 : ℚ) ≤ S5q 1 39 t → (39, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_40 : ∀ t, Adm 1 40 t → (44 / 100 : ℚ) ≤ S5q 1 40 t → (40, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_41 : ∀ t, Adm 1 41 t → (44 / 100 : ℚ) ≤ S5q 1 41 t → (41, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_42 : ∀ t, Adm 1 42 t → (44 / 100 : ℚ) ≤ S5q 1 42 t → (42, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_43 : ∀ t, Adm 1 43 t → (44 / 100 : ℚ) ≤ S5q 1 43 t → (43, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_44 : ∀ t, Adm 1 44 t → (44 / 100 : ℚ) ≤ S5q 1 44 t → (44, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_45 : ∀ t, Adm 1 45 t → (44 / 100 : ℚ) ≤ S5q 1 45 t → (45, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_46 : ∀ t, Adm 1 46 t → (44 / 100 : ℚ) ≤ S5q 1 46 t → (46, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_47 : ∀ t, Adm 1 47 t → (44 / 100 : ℚ) ≤ S5q 1 47 t → (47, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_48 : ∀ t, Adm 1 48 t → (44 / 100 : ℚ) ≤ S5q 1 48 t → (48, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_49 : ∀ t, Adm 1 49 t → (44 / 100 : ℚ) ≤ S5q 1 49 t → (49, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_50 : ∀ t, Adm 1 50 t → (44 / 100 : ℚ) ≤ S5q 1 50 t → (50, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_51 : ∀ t, Adm 1 51 t → (44 / 100 : ℚ) ≤ S5q 1 51 t → (51, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_52 : ∀ t, Adm 1 52 t → (44 / 100 : ℚ) ≤ S5q 1 52 t → (52, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_53 : ∀ t, Adm 1 53 t → (44 / 100 : ℚ) ≤ S5q 1 53 t → (53, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_54 : ∀ t, Adm 1 54 t → (44 / 100 : ℚ) ≤ S5q 1 54 t → (54, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_55 : ∀ t, Adm 1 55 t → (44 / 100 : ℚ) ≤ S5q 1 55 t → (55, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_56 : ∀ t, Adm 1 56 t → (44 / 100 : ℚ) ≤ S5q 1 56 t → (56, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_57 : ∀ t, Adm 1 57 t → (44 / 100 : ℚ) ≤ S5q 1 57 t → (57, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_58 : ∀ t, Adm 1 58 t → (44 / 100 : ℚ) ≤ S5q 1 58 t → (58, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_59 : ∀ t, Adm 1 59 t → (44 / 100 : ℚ) ≤ S5q 1 59 t → (59, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_60 : ∀ t, Adm 1 60 t → (44 / 100 : ℚ) ≤ S5q 1 60 t → (60, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_61 : ∀ t, Adm 1 61 t → (44 / 100 : ℚ) ≤ S5q 1 61 t → (61, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_62 : ∀ t, Adm 1 62 t → (44 / 100 : ℚ) ≤ S5q 1 62 t → (62, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_63 : ∀ t, Adm 1 63 t → (44 / 100 : ℚ) ≤ S5q 1 63 t → (63, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_64 : ∀ t, Adm 1 64 t → (44 / 100 : ℚ) ≤ S5q 1 64 t → (64, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_65 : ∀ t, Adm 1 65 t → (44 / 100 : ℚ) ≤ S5q 1 65 t → (65, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_66 : ∀ t, Adm 1 66 t → (44 / 100 : ℚ) ≤ S5q 1 66 t → (66, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_67 : ∀ t, Adm 1 67 t → (44 / 100 : ℚ) ≤ S5q 1 67 t → (67, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_68 : ∀ t, Adm 1 68 t → (44 / 100 : ℚ) ≤ S5q 1 68 t → (68, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_69 : ∀ t, Adm 1 69 t → (44 / 100 : ℚ) ≤ S5q 1 69 t → (69, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_70 : ∀ t, Adm 1 70 t → (44 / 100 : ℚ) ≤ S5q 1 70 t → (70, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_71 : ∀ t, Adm 1 71 t → (44 / 100 : ℚ) ≤ S5q 1 71 t → (71, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_72 : ∀ t, Adm 1 72 t → (44 / 100 : ℚ) ≤ S5q 1 72 t → (72, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_73 : ∀ t, Adm 1 73 t → (44 / 100 : ℚ) ≤ S5q 1 73 t → (73, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_74 : ∀ t, Adm 1 74 t → (44 / 100 : ℚ) ≤ S5q 1 74 t → (74, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_75 : ∀ t, Adm 1 75 t → (44 / 100 : ℚ) ≤ S5q 1 75 t → (75, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_76 : ∀ t, Adm 1 76 t → (44 / 100 : ℚ) ≤ S5q 1 76 t → (76, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_77 : ∀ t, Adm 1 77 t → (44 / 100 : ℚ) ≤ S5q 1 77 t → (77, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_78 : ∀ t, Adm 1 78 t → (44 / 100 : ℚ) ≤ S5q 1 78 t → (78, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_79 : ∀ t, Adm 1 79 t → (44 / 100 : ℚ) ≤ S5q 1 79 t → (79, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_80 : ∀ t, Adm 1 80 t → (44 / 100 : ℚ) ≤ S5q 1 80 t → (80, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_81 : ∀ t, Adm 1 81 t → (44 / 100 : ℚ) ≤ S5q 1 81 t → (81, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_82 : ∀ t, Adm 1 82 t → (44 / 100 : ℚ) ≤ S5q 1 82 t → (82, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_83 : ∀ t, Adm 1 83 t → (44 / 100 : ℚ) ≤ S5q 1 83 t → (83, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_84 : ∀ t, Adm 1 84 t → (44 / 100 : ℚ) ≤ S5q 1 84 t → (84, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_85 : ∀ t, Adm 1 85 t → (44 / 100 : ℚ) ≤ S5q 1 85 t → (85, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_86 : ∀ t, Adm 1 86 t → (44 / 100 : ℚ) ≤ S5q 1 86 t → (86, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_87 : ∀ t, Adm 1 87 t → (44 / 100 : ℚ) ≤ S5q 1 87 t → (87, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_88 : ∀ t, Adm 1 88 t → (44 / 100 : ℚ) ≤ S5q 1 88 t → (88, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_89 : ∀ t, Adm 1 89 t → (44 / 100 : ℚ) ≤ S5q 1 89 t → (89, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_90 : ∀ t, Adm 1 90 t → (44 / 100 : ℚ) ≤ S5q 1 90 t → (90, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_91 : ∀ t, Adm 1 91 t → (44 / 100 : ℚ) ≤ S5q 1 91 t → (91, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_92 : ∀ t, Adm 1 92 t → (44 / 100 : ℚ) ≤ S5q 1 92 t → (92, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_93 : ∀ t, Adm 1 93 t → (44 / 100 : ℚ) ≤ S5q 1 93 t → (93, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_94 : ∀ t, Adm 1 94 t → (44 / 100 : ℚ) ≤ S5q 1 94 t → (94, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_95 : ∀ t, Adm 1 95 t → (44 / 100 : ℚ) ≤ S5q 1 95 t → (95, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_96 : ∀ t, Adm 1 96 t → (44 / 100 : ℚ) ≤ S5q 1 96 t → (96, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_97 : ∀ t, Adm 1 97 t → (44 / 100 : ℚ) ≤ S5q 1 97 t → (97, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_98 : ∀ t, Adm 1 98 t → (44 / 100 : ℚ) ≤ S5q 1 98 t → (98, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_99 : ∀ t, Adm 1 99 t → (44 / 100 : ℚ) ≤ S5q 1 99 t → (99, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_100 : ∀ t, Adm 1 100 t → (44 / 100 : ℚ) ≤ S5q 1 100 t → (100, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_101 : ∀ t, Adm 1 101 t → (44 / 100 : ℚ) ≤ S5q 1 101 t → (101, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_102 : ∀ t, Adm 1 102 t → (44 / 100 : ℚ) ≤ S5q 1 102 t → (102, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_103 : ∀ t, Adm 1 103 t → (44 / 100 : ℚ) ≤ S5q 1 103 t → (103, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_104 : ∀ t, Adm 1 104 t → (44 / 100 : ℚ) ≤ S5q 1 104 t → (104, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_105 : ∀ t, Adm 1 105 t → (44 / 100 : ℚ) ≤ S5q 1 105 t → (105, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_106 : ∀ t, Adm 1 106 t → (44 / 100 : ℚ) ≤ S5q 1 106 t → (106, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_107 : ∀ t, Adm 1 107 t → (44 / 100 : ℚ) ≤ S5q 1 107 t → (107, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_108 : ∀ t, Adm 1 108 t → (44 / 100 : ℚ) ≤ S5q 1 108 t → (108, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_109 : ∀ t, Adm 1 109 t → (44 / 100 : ℚ) ≤ S5q 1 109 t → (109, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_110 : ∀ t, Adm 1 110 t → (44 / 100 : ℚ) ≤ S5q 1 110 t → (110, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_111 : ∀ t, Adm 1 111 t → (44 / 100 : ℚ) ≤ S5q 1 111 t → (111, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_112 : ∀ t, Adm 1 112 t → (44 / 100 : ℚ) ≤ S5q 1 112 t → (112, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_113 : ∀ t, Adm 1 113 t → (44 / 100 : ℚ) ≤ S5q 1 113 t → (113, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_114 : ∀ t, Adm 1 114 t → (44 / 100 : ℚ) ≤ S5q 1 114 t → (114, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_115 : ∀ t, Adm 1 115 t → (44 / 100 : ℚ) ≤ S5q 1 115 t → (115, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_116 : ∀ t, Adm 1 116 t → (44 / 100 : ℚ) ≤ S5q 1 116 t → (116, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_117 : ∀ t, Adm 1 117 t → (44 / 100 : ℚ) ≤ S5q 1 117 t → (117, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_118 : ∀ t, Adm 1 118 t → (44 / 100 : ℚ) ≤ S5q 1 118 t → (118, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_119 : ∀ t, Adm 1 119 t → (44 / 100 : ℚ) ≤ S5q 1 119 t → (119, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_120 : ∀ t, Adm 1 120 t → (44 / 100 : ℚ) ≤ S5q 1 120 t → (120, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_121 : ∀ t, Adm 1 121 t → (44 / 100 : ℚ) ≤ S5q 1 121 t → (121, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_122 : ∀ t, Adm 1 122 t → (44 / 100 : ℚ) ≤ S5q 1 122 t → (122, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_123 : ∀ t, Adm 1 123 t → (44 / 100 : ℚ) ≤ S5q 1 123 t → (123, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_124 : ∀ t, Adm 1 124 t → (44 / 100 : ℚ) ≤ S5q 1 124 t → (124, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_125 : ∀ t, Adm 1 125 t → (44 / 100 : ℚ) ≤ S5q 1 125 t → (125, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_126 : ∀ t, Adm 1 126 t → (44 / 100 : ℚ) ≤ S5q 1 126 t → (126, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_127 : ∀ t, Adm 1 127 t → (44 / 100 : ℚ) ≤ S5q 1 127 t → (127, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_128 : ∀ t, Adm 1 128 t → (44 / 100 : ℚ) ≤ S5q 1 128 t → (128, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_129 : ∀ t, Adm 1 129 t → (44 / 100 : ℚ) ≤ S5q 1 129 t → (129, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_130 : ∀ t, Adm 1 130 t → (44 / 100 : ℚ) ≤ S5q 1 130 t → (130, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_131 : ∀ t, Adm 1 131 t → (44 / 100 : ℚ) ≤ S5q 1 131 t → (131, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_132 : ∀ t, Adm 1 132 t → (44 / 100 : ℚ) ≤ S5q 1 132 t → (132, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_133 : ∀ t, Adm 1 133 t → (44 / 100 : ℚ) ≤ S5q 1 133 t → (133, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_134 : ∀ t, Adm 1 134 t → (44 / 100 : ℚ) ≤ S5q 1 134 t → (134, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_135 : ∀ t, Adm 1 135 t → (44 / 100 : ℚ) ≤ S5q 1 135 t → (135, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_136 : ∀ t, Adm 1 136 t → (44 / 100 : ℚ) ≤ S5q 1 136 t → (136, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_137 : ∀ t, Adm 1 137 t → (44 / 100 : ℚ) ≤ S5q 1 137 t → (137, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_138 : ∀ t, Adm 1 138 t → (44 / 100 : ℚ) ≤ S5q 1 138 t → (138, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_139 : ∀ t, Adm 1 139 t → (44 / 100 : ℚ) ≤ S5q 1 139 t → (139, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_140 : ∀ t, Adm 1 140 t → (44 / 100 : ℚ) ≤ S5q 1 140 t → (140, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_141 : ∀ t, Adm 1 141 t → (44 / 100 : ℚ) ≤ S5q 1 141 t → (141, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_142 : ∀ t, Adm 1 142 t → (44 / 100 : ℚ) ≤ S5q 1 142 t → (142, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_1_143 : ∀ t, Adm 1 143 t → (44 / 100 : ℚ) ≤ S5q 1 143 t → (143, t) ∈ Tab 1 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

end F12S.R12
