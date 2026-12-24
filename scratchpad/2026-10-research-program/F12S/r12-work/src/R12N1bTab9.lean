import R12N1bCore

/-! Round 12, leg L13 (N1b), table: the pairs (d, q) = (9, 1) … (9, 143), each by `n1b_case` at the least
failing `t₀` (from `F12S/design12-work/n1b_first_fail.txt`; a wrong `t₀` would fail its `decide`). -/

namespace F12S.R12

open F12S

theorem n1b_9_1 : ∀ t, Adm 9 1 t → (44 / 100 : ℚ) ≤ S5q 9 1 t → (1, t) ∈ Tab 9 :=
  n1b_case 14 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_2 : ∀ t, Adm 9 2 t → (44 / 100 : ℚ) ≤ S5q 9 2 t → (2, t) ∈ Tab 9 :=
  n1b_case 13 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_3 : ∀ t, Adm 9 3 t → (44 / 100 : ℚ) ≤ S5q 9 3 t → (3, t) ∈ Tab 9 :=
  n1b_case 13 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_4 : ∀ t, Adm 9 4 t → (44 / 100 : ℚ) ≤ S5q 9 4 t → (4, t) ∈ Tab 9 :=
  n1b_case 12 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_5 : ∀ t, Adm 9 5 t → (44 / 100 : ℚ) ≤ S5q 9 5 t → (5, t) ∈ Tab 9 :=
  n1b_case 11 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_6 : ∀ t, Adm 9 6 t → (44 / 100 : ℚ) ≤ S5q 9 6 t → (6, t) ∈ Tab 9 :=
  n1b_case 10 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_7 : ∀ t, Adm 9 7 t → (44 / 100 : ℚ) ≤ S5q 9 7 t → (7, t) ∈ Tab 9 :=
  n1b_case 10 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_8 : ∀ t, Adm 9 8 t → (44 / 100 : ℚ) ≤ S5q 9 8 t → (8, t) ∈ Tab 9 :=
  n1b_case 9 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_9 : ∀ t, Adm 9 9 t → (44 / 100 : ℚ) ≤ S5q 9 9 t → (9, t) ∈ Tab 9 :=
  n1b_case 8 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_10 : ∀ t, Adm 9 10 t → (44 / 100 : ℚ) ≤ S5q 9 10 t → (10, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_11 : ∀ t, Adm 9 11 t → (44 / 100 : ℚ) ≤ S5q 9 11 t → (11, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_12 : ∀ t, Adm 9 12 t → (44 / 100 : ℚ) ≤ S5q 9 12 t → (12, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_13 : ∀ t, Adm 9 13 t → (44 / 100 : ℚ) ≤ S5q 9 13 t → (13, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_14 : ∀ t, Adm 9 14 t → (44 / 100 : ℚ) ≤ S5q 9 14 t → (14, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_15 : ∀ t, Adm 9 15 t → (44 / 100 : ℚ) ≤ S5q 9 15 t → (15, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_16 : ∀ t, Adm 9 16 t → (44 / 100 : ℚ) ≤ S5q 9 16 t → (16, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_17 : ∀ t, Adm 9 17 t → (44 / 100 : ℚ) ≤ S5q 9 17 t → (17, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_18 : ∀ t, Adm 9 18 t → (44 / 100 : ℚ) ≤ S5q 9 18 t → (18, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_19 : ∀ t, Adm 9 19 t → (44 / 100 : ℚ) ≤ S5q 9 19 t → (19, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_20 : ∀ t, Adm 9 20 t → (44 / 100 : ℚ) ≤ S5q 9 20 t → (20, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_21 : ∀ t, Adm 9 21 t → (44 / 100 : ℚ) ≤ S5q 9 21 t → (21, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_22 : ∀ t, Adm 9 22 t → (44 / 100 : ℚ) ≤ S5q 9 22 t → (22, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_23 : ∀ t, Adm 9 23 t → (44 / 100 : ℚ) ≤ S5q 9 23 t → (23, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_24 : ∀ t, Adm 9 24 t → (44 / 100 : ℚ) ≤ S5q 9 24 t → (24, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_25 : ∀ t, Adm 9 25 t → (44 / 100 : ℚ) ≤ S5q 9 25 t → (25, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_26 : ∀ t, Adm 9 26 t → (44 / 100 : ℚ) ≤ S5q 9 26 t → (26, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_27 : ∀ t, Adm 9 27 t → (44 / 100 : ℚ) ≤ S5q 9 27 t → (27, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_28 : ∀ t, Adm 9 28 t → (44 / 100 : ℚ) ≤ S5q 9 28 t → (28, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_29 : ∀ t, Adm 9 29 t → (44 / 100 : ℚ) ≤ S5q 9 29 t → (29, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_30 : ∀ t, Adm 9 30 t → (44 / 100 : ℚ) ≤ S5q 9 30 t → (30, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_31 : ∀ t, Adm 9 31 t → (44 / 100 : ℚ) ≤ S5q 9 31 t → (31, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_32 : ∀ t, Adm 9 32 t → (44 / 100 : ℚ) ≤ S5q 9 32 t → (32, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_33 : ∀ t, Adm 9 33 t → (44 / 100 : ℚ) ≤ S5q 9 33 t → (33, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_34 : ∀ t, Adm 9 34 t → (44 / 100 : ℚ) ≤ S5q 9 34 t → (34, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_35 : ∀ t, Adm 9 35 t → (44 / 100 : ℚ) ≤ S5q 9 35 t → (35, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_36 : ∀ t, Adm 9 36 t → (44 / 100 : ℚ) ≤ S5q 9 36 t → (36, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_37 : ∀ t, Adm 9 37 t → (44 / 100 : ℚ) ≤ S5q 9 37 t → (37, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_38 : ∀ t, Adm 9 38 t → (44 / 100 : ℚ) ≤ S5q 9 38 t → (38, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_39 : ∀ t, Adm 9 39 t → (44 / 100 : ℚ) ≤ S5q 9 39 t → (39, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_40 : ∀ t, Adm 9 40 t → (44 / 100 : ℚ) ≤ S5q 9 40 t → (40, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_41 : ∀ t, Adm 9 41 t → (44 / 100 : ℚ) ≤ S5q 9 41 t → (41, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_42 : ∀ t, Adm 9 42 t → (44 / 100 : ℚ) ≤ S5q 9 42 t → (42, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_43 : ∀ t, Adm 9 43 t → (44 / 100 : ℚ) ≤ S5q 9 43 t → (43, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_44 : ∀ t, Adm 9 44 t → (44 / 100 : ℚ) ≤ S5q 9 44 t → (44, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_45 : ∀ t, Adm 9 45 t → (44 / 100 : ℚ) ≤ S5q 9 45 t → (45, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_46 : ∀ t, Adm 9 46 t → (44 / 100 : ℚ) ≤ S5q 9 46 t → (46, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_47 : ∀ t, Adm 9 47 t → (44 / 100 : ℚ) ≤ S5q 9 47 t → (47, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_48 : ∀ t, Adm 9 48 t → (44 / 100 : ℚ) ≤ S5q 9 48 t → (48, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_49 : ∀ t, Adm 9 49 t → (44 / 100 : ℚ) ≤ S5q 9 49 t → (49, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_50 : ∀ t, Adm 9 50 t → (44 / 100 : ℚ) ≤ S5q 9 50 t → (50, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_51 : ∀ t, Adm 9 51 t → (44 / 100 : ℚ) ≤ S5q 9 51 t → (51, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_52 : ∀ t, Adm 9 52 t → (44 / 100 : ℚ) ≤ S5q 9 52 t → (52, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_53 : ∀ t, Adm 9 53 t → (44 / 100 : ℚ) ≤ S5q 9 53 t → (53, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_54 : ∀ t, Adm 9 54 t → (44 / 100 : ℚ) ≤ S5q 9 54 t → (54, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_55 : ∀ t, Adm 9 55 t → (44 / 100 : ℚ) ≤ S5q 9 55 t → (55, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_56 : ∀ t, Adm 9 56 t → (44 / 100 : ℚ) ≤ S5q 9 56 t → (56, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_57 : ∀ t, Adm 9 57 t → (44 / 100 : ℚ) ≤ S5q 9 57 t → (57, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_58 : ∀ t, Adm 9 58 t → (44 / 100 : ℚ) ≤ S5q 9 58 t → (58, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_59 : ∀ t, Adm 9 59 t → (44 / 100 : ℚ) ≤ S5q 9 59 t → (59, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_60 : ∀ t, Adm 9 60 t → (44 / 100 : ℚ) ≤ S5q 9 60 t → (60, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_61 : ∀ t, Adm 9 61 t → (44 / 100 : ℚ) ≤ S5q 9 61 t → (61, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_62 : ∀ t, Adm 9 62 t → (44 / 100 : ℚ) ≤ S5q 9 62 t → (62, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_63 : ∀ t, Adm 9 63 t → (44 / 100 : ℚ) ≤ S5q 9 63 t → (63, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_64 : ∀ t, Adm 9 64 t → (44 / 100 : ℚ) ≤ S5q 9 64 t → (64, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_65 : ∀ t, Adm 9 65 t → (44 / 100 : ℚ) ≤ S5q 9 65 t → (65, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_66 : ∀ t, Adm 9 66 t → (44 / 100 : ℚ) ≤ S5q 9 66 t → (66, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_67 : ∀ t, Adm 9 67 t → (44 / 100 : ℚ) ≤ S5q 9 67 t → (67, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_68 : ∀ t, Adm 9 68 t → (44 / 100 : ℚ) ≤ S5q 9 68 t → (68, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_69 : ∀ t, Adm 9 69 t → (44 / 100 : ℚ) ≤ S5q 9 69 t → (69, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_70 : ∀ t, Adm 9 70 t → (44 / 100 : ℚ) ≤ S5q 9 70 t → (70, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_71 : ∀ t, Adm 9 71 t → (44 / 100 : ℚ) ≤ S5q 9 71 t → (71, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_72 : ∀ t, Adm 9 72 t → (44 / 100 : ℚ) ≤ S5q 9 72 t → (72, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_73 : ∀ t, Adm 9 73 t → (44 / 100 : ℚ) ≤ S5q 9 73 t → (73, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_74 : ∀ t, Adm 9 74 t → (44 / 100 : ℚ) ≤ S5q 9 74 t → (74, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_75 : ∀ t, Adm 9 75 t → (44 / 100 : ℚ) ≤ S5q 9 75 t → (75, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_76 : ∀ t, Adm 9 76 t → (44 / 100 : ℚ) ≤ S5q 9 76 t → (76, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_77 : ∀ t, Adm 9 77 t → (44 / 100 : ℚ) ≤ S5q 9 77 t → (77, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_78 : ∀ t, Adm 9 78 t → (44 / 100 : ℚ) ≤ S5q 9 78 t → (78, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_79 : ∀ t, Adm 9 79 t → (44 / 100 : ℚ) ≤ S5q 9 79 t → (79, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_80 : ∀ t, Adm 9 80 t → (44 / 100 : ℚ) ≤ S5q 9 80 t → (80, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_81 : ∀ t, Adm 9 81 t → (44 / 100 : ℚ) ≤ S5q 9 81 t → (81, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_82 : ∀ t, Adm 9 82 t → (44 / 100 : ℚ) ≤ S5q 9 82 t → (82, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_83 : ∀ t, Adm 9 83 t → (44 / 100 : ℚ) ≤ S5q 9 83 t → (83, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_84 : ∀ t, Adm 9 84 t → (44 / 100 : ℚ) ≤ S5q 9 84 t → (84, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_85 : ∀ t, Adm 9 85 t → (44 / 100 : ℚ) ≤ S5q 9 85 t → (85, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_86 : ∀ t, Adm 9 86 t → (44 / 100 : ℚ) ≤ S5q 9 86 t → (86, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_87 : ∀ t, Adm 9 87 t → (44 / 100 : ℚ) ≤ S5q 9 87 t → (87, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_88 : ∀ t, Adm 9 88 t → (44 / 100 : ℚ) ≤ S5q 9 88 t → (88, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_89 : ∀ t, Adm 9 89 t → (44 / 100 : ℚ) ≤ S5q 9 89 t → (89, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_90 : ∀ t, Adm 9 90 t → (44 / 100 : ℚ) ≤ S5q 9 90 t → (90, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_91 : ∀ t, Adm 9 91 t → (44 / 100 : ℚ) ≤ S5q 9 91 t → (91, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_92 : ∀ t, Adm 9 92 t → (44 / 100 : ℚ) ≤ S5q 9 92 t → (92, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_93 : ∀ t, Adm 9 93 t → (44 / 100 : ℚ) ≤ S5q 9 93 t → (93, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_94 : ∀ t, Adm 9 94 t → (44 / 100 : ℚ) ≤ S5q 9 94 t → (94, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_95 : ∀ t, Adm 9 95 t → (44 / 100 : ℚ) ≤ S5q 9 95 t → (95, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_96 : ∀ t, Adm 9 96 t → (44 / 100 : ℚ) ≤ S5q 9 96 t → (96, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_97 : ∀ t, Adm 9 97 t → (44 / 100 : ℚ) ≤ S5q 9 97 t → (97, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_98 : ∀ t, Adm 9 98 t → (44 / 100 : ℚ) ≤ S5q 9 98 t → (98, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_99 : ∀ t, Adm 9 99 t → (44 / 100 : ℚ) ≤ S5q 9 99 t → (99, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_100 : ∀ t, Adm 9 100 t → (44 / 100 : ℚ) ≤ S5q 9 100 t → (100, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_101 : ∀ t, Adm 9 101 t → (44 / 100 : ℚ) ≤ S5q 9 101 t → (101, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_102 : ∀ t, Adm 9 102 t → (44 / 100 : ℚ) ≤ S5q 9 102 t → (102, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_103 : ∀ t, Adm 9 103 t → (44 / 100 : ℚ) ≤ S5q 9 103 t → (103, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_104 : ∀ t, Adm 9 104 t → (44 / 100 : ℚ) ≤ S5q 9 104 t → (104, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_105 : ∀ t, Adm 9 105 t → (44 / 100 : ℚ) ≤ S5q 9 105 t → (105, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_106 : ∀ t, Adm 9 106 t → (44 / 100 : ℚ) ≤ S5q 9 106 t → (106, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_107 : ∀ t, Adm 9 107 t → (44 / 100 : ℚ) ≤ S5q 9 107 t → (107, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_108 : ∀ t, Adm 9 108 t → (44 / 100 : ℚ) ≤ S5q 9 108 t → (108, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_109 : ∀ t, Adm 9 109 t → (44 / 100 : ℚ) ≤ S5q 9 109 t → (109, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_110 : ∀ t, Adm 9 110 t → (44 / 100 : ℚ) ≤ S5q 9 110 t → (110, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_111 : ∀ t, Adm 9 111 t → (44 / 100 : ℚ) ≤ S5q 9 111 t → (111, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_112 : ∀ t, Adm 9 112 t → (44 / 100 : ℚ) ≤ S5q 9 112 t → (112, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_113 : ∀ t, Adm 9 113 t → (44 / 100 : ℚ) ≤ S5q 9 113 t → (113, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_114 : ∀ t, Adm 9 114 t → (44 / 100 : ℚ) ≤ S5q 9 114 t → (114, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_115 : ∀ t, Adm 9 115 t → (44 / 100 : ℚ) ≤ S5q 9 115 t → (115, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_116 : ∀ t, Adm 9 116 t → (44 / 100 : ℚ) ≤ S5q 9 116 t → (116, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_117 : ∀ t, Adm 9 117 t → (44 / 100 : ℚ) ≤ S5q 9 117 t → (117, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_118 : ∀ t, Adm 9 118 t → (44 / 100 : ℚ) ≤ S5q 9 118 t → (118, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_119 : ∀ t, Adm 9 119 t → (44 / 100 : ℚ) ≤ S5q 9 119 t → (119, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_120 : ∀ t, Adm 9 120 t → (44 / 100 : ℚ) ≤ S5q 9 120 t → (120, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_121 : ∀ t, Adm 9 121 t → (44 / 100 : ℚ) ≤ S5q 9 121 t → (121, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_122 : ∀ t, Adm 9 122 t → (44 / 100 : ℚ) ≤ S5q 9 122 t → (122, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_123 : ∀ t, Adm 9 123 t → (44 / 100 : ℚ) ≤ S5q 9 123 t → (123, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_124 : ∀ t, Adm 9 124 t → (44 / 100 : ℚ) ≤ S5q 9 124 t → (124, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_125 : ∀ t, Adm 9 125 t → (44 / 100 : ℚ) ≤ S5q 9 125 t → (125, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_126 : ∀ t, Adm 9 126 t → (44 / 100 : ℚ) ≤ S5q 9 126 t → (126, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_127 : ∀ t, Adm 9 127 t → (44 / 100 : ℚ) ≤ S5q 9 127 t → (127, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_128 : ∀ t, Adm 9 128 t → (44 / 100 : ℚ) ≤ S5q 9 128 t → (128, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_129 : ∀ t, Adm 9 129 t → (44 / 100 : ℚ) ≤ S5q 9 129 t → (129, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_130 : ∀ t, Adm 9 130 t → (44 / 100 : ℚ) ≤ S5q 9 130 t → (130, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_131 : ∀ t, Adm 9 131 t → (44 / 100 : ℚ) ≤ S5q 9 131 t → (131, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_132 : ∀ t, Adm 9 132 t → (44 / 100 : ℚ) ≤ S5q 9 132 t → (132, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_133 : ∀ t, Adm 9 133 t → (44 / 100 : ℚ) ≤ S5q 9 133 t → (133, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_134 : ∀ t, Adm 9 134 t → (44 / 100 : ℚ) ≤ S5q 9 134 t → (134, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_135 : ∀ t, Adm 9 135 t → (44 / 100 : ℚ) ≤ S5q 9 135 t → (135, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_136 : ∀ t, Adm 9 136 t → (44 / 100 : ℚ) ≤ S5q 9 136 t → (136, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_137 : ∀ t, Adm 9 137 t → (44 / 100 : ℚ) ≤ S5q 9 137 t → (137, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_138 : ∀ t, Adm 9 138 t → (44 / 100 : ℚ) ≤ S5q 9 138 t → (138, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_139 : ∀ t, Adm 9 139 t → (44 / 100 : ℚ) ≤ S5q 9 139 t → (139, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_140 : ∀ t, Adm 9 140 t → (44 / 100 : ℚ) ≤ S5q 9 140 t → (140, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_141 : ∀ t, Adm 9 141 t → (44 / 100 : ℚ) ≤ S5q 9 141 t → (141, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_142 : ∀ t, Adm 9 142 t → (44 / 100 : ℚ) ≤ S5q 9 142 t → (142, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

theorem n1b_9_143 : ∀ t, Adm 9 143 t → (44 / 100 : ℚ) ≤ S5q 9 143 t → (143, t) ∈ Tab 9 :=
  n1b_case 1 (by norm_num) (by decide +kernel) (by decide +kernel)

end F12S.R12
