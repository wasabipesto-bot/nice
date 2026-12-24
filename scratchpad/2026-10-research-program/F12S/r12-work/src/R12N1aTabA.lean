import R12N1aCore

/-! Round 12, leg L12 (N1a), table A: the entries 1 to 72 of `w72`, each by one inequality of naturals
(`n1a_up` for `j ≤ 72`, `n1a_lo` for `j > 72`), checked by `decide +kernel`. -/

namespace F12S.R12

open Real F12S F12S.R10 LayerI

theorem n1a_t1 : min 1 (2 * Fmin (((1 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 1 : ℚ) : ℝ) :=
  n1a_up 1 999998 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t2 : min 1 (2 * Fmin (((2 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 2 : ℚ) : ℝ) :=
  n1a_up 2 999983 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t3 : min 1 (2 * Fmin (((3 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 3 : ℚ) : ℝ) :=
  n1a_up 3 999941 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t4 : min 1 (2 * Fmin (((4 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 4 : ℚ) : ℝ) :=
  n1a_up 4 999860 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t5 : min 1 (2 * Fmin (((5 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 5 : ℚ) : ℝ) :=
  n1a_up 5 999726 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t6 : min 1 (2 * Fmin (((6 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 6 : ℚ) : ℝ) :=
  n1a_up 6 999526 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t7 : min 1 (2 * Fmin (((7 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 7 : ℚ) : ℝ) :=
  n1a_up 7 999248 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t8 : min 1 (2 * Fmin (((8 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 8 : ℚ) : ℝ) :=
  n1a_up 8 998879 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t9 : min 1 (2 * Fmin (((9 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 9 : ℚ) : ℝ) :=
  n1a_up 9 998406 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t10 : min 1 (2 * Fmin (((10 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 10 : ℚ) : ℝ) :=
  n1a_up 10 997818 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t11 : min 1 (2 * Fmin (((11 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 11 : ℚ) : ℝ) :=
  n1a_up 11 997101 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t12 : min 1 (2 * Fmin (((12 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 12 : ℚ) : ℝ) :=
  n1a_up 12 996245 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t13 : min 1 (2 * Fmin (((13 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 13 : ℚ) : ℝ) :=
  n1a_up 13 995237 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t14 : min 1 (2 * Fmin (((14 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 14 : ℚ) : ℝ) :=
  n1a_up 14 994066 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t15 : min 1 (2 * Fmin (((15 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 15 : ℚ) : ℝ) :=
  n1a_up 15 992721 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t16 : min 1 (2 * Fmin (((16 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 16 : ℚ) : ℝ) :=
  n1a_up 16 991192 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t17 : min 1 (2 * Fmin (((17 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 17 : ℚ) : ℝ) :=
  n1a_up 17 989468 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t18 : min 1 (2 * Fmin (((18 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 18 : ℚ) : ℝ) :=
  n1a_up 18 987540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t19 : min 1 (2 * Fmin (((19 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 19 : ℚ) : ℝ) :=
  n1a_up 19 985397 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t20 : min 1 (2 * Fmin (((20 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 20 : ℚ) : ℝ) :=
  n1a_up 20 983031 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t21 : min 1 (2 * Fmin (((21 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 21 : ℚ) : ℝ) :=
  n1a_up 21 980433 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t22 : min 1 (2 * Fmin (((22 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 22 : ℚ) : ℝ) :=
  n1a_up 22 977595 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t23 : min 1 (2 * Fmin (((23 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 23 : ℚ) : ℝ) :=
  n1a_up 23 974508 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t24 : min 1 (2 * Fmin (((24 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 24 : ℚ) : ℝ) :=
  n1a_up 24 971166 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t25 : min 1 (2 * Fmin (((25 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 25 : ℚ) : ℝ) :=
  n1a_up 25 967562 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t26 : min 1 (2 * Fmin (((26 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 26 : ℚ) : ℝ) :=
  n1a_up 26 963688 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t27 : min 1 (2 * Fmin (((27 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 27 : ℚ) : ℝ) :=
  n1a_up 27 959540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t28 : min 1 (2 * Fmin (((28 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 28 : ℚ) : ℝ) :=
  n1a_up 28 955113 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t29 : min 1 (2 * Fmin (((29 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 29 : ℚ) : ℝ) :=
  n1a_up 29 950400 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t30 : min 1 (2 * Fmin (((30 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 30 : ℚ) : ℝ) :=
  n1a_up 30 945399 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t31 : min 1 (2 * Fmin (((31 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 31 : ℚ) : ℝ) :=
  n1a_up 31 940105 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t32 : min 1 (2 * Fmin (((32 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 32 : ℚ) : ℝ) :=
  n1a_up 32 934515 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t33 : min 1 (2 * Fmin (((33 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 33 : ℚ) : ℝ) :=
  n1a_up 33 928627 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t34 : min 1 (2 * Fmin (((34 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 34 : ℚ) : ℝ) :=
  n1a_up 34 922439 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t35 : min 1 (2 * Fmin (((35 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 35 : ℚ) : ℝ) :=
  n1a_up 35 915948 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t36 : min 1 (2 * Fmin (((36 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 36 : ℚ) : ℝ) :=
  n1a_up 36 909155 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t37 : min 1 (2 * Fmin (((37 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 37 : ℚ) : ℝ) :=
  n1a_up 37 902060 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t38 : min 1 (2 * Fmin (((38 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 38 : ℚ) : ℝ) :=
  n1a_up 38 894661 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t39 : min 1 (2 * Fmin (((39 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 39 : ℚ) : ℝ) :=
  n1a_up 39 886961 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t40 : min 1 (2 * Fmin (((40 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 40 : ℚ) : ℝ) :=
  n1a_up 40 878960 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t41 : min 1 (2 * Fmin (((41 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 41 : ℚ) : ℝ) :=
  n1a_up 41 870661 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t42 : min 1 (2 * Fmin (((42 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 42 : ℚ) : ℝ) :=
  n1a_up 42 862066 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t43 : min 1 (2 * Fmin (((43 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 43 : ℚ) : ℝ) :=
  n1a_up 43 853178 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t44 : min 1 (2 * Fmin (((44 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 44 : ℚ) : ℝ) :=
  n1a_up 44 844002 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t45 : min 1 (2 * Fmin (((45 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 45 : ℚ) : ℝ) :=
  n1a_up 45 834540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t46 : min 1 (2 * Fmin (((46 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 46 : ℚ) : ℝ) :=
  n1a_up 46 824799 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t47 : min 1 (2 * Fmin (((47 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 47 : ℚ) : ℝ) :=
  n1a_up 47 814784 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t48 : min 1 (2 * Fmin (((48 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 48 : ℚ) : ℝ) :=
  n1a_up 48 804499 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t49 : min 1 (2 * Fmin (((49 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 49 : ℚ) : ℝ) :=
  n1a_up 49 793953 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t50 : min 1 (2 * Fmin (((50 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 50 : ℚ) : ℝ) :=
  n1a_up 50 783150 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t51 : min 1 (2 * Fmin (((51 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 51 : ℚ) : ℝ) :=
  n1a_up 51 772100 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t52 : min 1 (2 * Fmin (((52 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 52 : ℚ) : ℝ) :=
  n1a_up 52 760809 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t53 : min 1 (2 * Fmin (((53 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 53 : ℚ) : ℝ) :=
  n1a_up 53 749286 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t54 : min 1 (2 * Fmin (((54 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 54 : ℚ) : ℝ) :=
  n1a_up 54 737540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t55 : min 1 (2 * Fmin (((55 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 55 : ℚ) : ℝ) :=
  n1a_up 55 725580 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t56 : min 1 (2 * Fmin (((56 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 56 : ℚ) : ℝ) :=
  n1a_up 56 713414 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t57 : min 1 (2 * Fmin (((57 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 57 : ℚ) : ℝ) :=
  n1a_up 57 701055 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t58 : min 1 (2 * Fmin (((58 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 58 : ℚ) : ℝ) :=
  n1a_up 58 688510 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t59 : min 1 (2 * Fmin (((59 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 59 : ℚ) : ℝ) :=
  n1a_up 59 675792 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t60 : min 1 (2 * Fmin (((60 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 60 : ℚ) : ℝ) :=
  n1a_up 60 662911 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t61 : min 1 (2 * Fmin (((61 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 61 : ℚ) : ℝ) :=
  n1a_up 61 649879 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t62 : min 1 (2 * Fmin (((62 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 62 : ℚ) : ℝ) :=
  n1a_up 62 636707 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t63 : min 1 (2 * Fmin (((63 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 63 : ℚ) : ℝ) :=
  n1a_up 63 623406 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t64 : min 1 (2 * Fmin (((64 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 64 : ℚ) : ℝ) :=
  n1a_up 64 609990 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t65 : min 1 (2 * Fmin (((65 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 65 : ℚ) : ℝ) :=
  n1a_up 65 596470 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t66 : min 1 (2 * Fmin (((66 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 66 : ℚ) : ℝ) :=
  n1a_up 66 582859 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t67 : min 1 (2 * Fmin (((67 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 67 : ℚ) : ℝ) :=
  n1a_up 67 569170 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t68 : min 1 (2 * Fmin (((68 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 68 : ℚ) : ℝ) :=
  n1a_up 68 555415 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t69 : min 1 (2 * Fmin (((69 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 69 : ℚ) : ℝ) :=
  n1a_up 69 541608 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t70 : min 1 (2 * Fmin (((70 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 70 : ℚ) : ℝ) :=
  n1a_up 70 527761 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t71 : min 1 (2 * Fmin (((71 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 71 : ℚ) : ℝ) :=
  n1a_up 71 513887 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_t72 : min 1 (2 * Fmin (((72 : ℕ) : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 72 : ℚ) : ℝ) :=
  n1a_up 72 500001 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

end F12S.R12
