#!/usr/bin/env python3
"""The two real inequalities behind C = 5191 (F6P auditor's own check, exact integers).
small (3 <= k < 36, 4 does not divide k):  25*unitB(2^k) + k*2^k <= 5191*(2^k)^3,  unitB(2^k) = 6 + 9*((k+1) + 36)
large (k >= 36):  25*unitB(2^k) + 3 + 5190*(2^k)^3 <= 5191*(2^k)^3   (table, clearing, F6R's K0 = 5190)
Also: margin, and where each would first fail if the constant were smaller."""
def unitB(k): return 6 + 9 * ((k + 1) + 36)
ok = True
print("small: k, lhs, rhs, ratio")
for k in [k for k in range(3, 36) if k % 4]:
    lhs = 25 * unitB(k) + k * 2 ** k; rhs = 5191 * 8 ** k
    ok &= lhs <= rhs
    print(k, lhs, rhs, f"{lhs/rhs:.3e}")
    # with C = 1 instead? record
print("smallest C that makes the small inequality hold for all small k:",
      max(-(-(25 * unitB(k) + k * 2 ** k) // 8 ** k) for k in range(3, 36) if k % 4))
bad = [k for k in range(36, 5000) if 25 * unitB(k) + 3 + 5190 * 8 ** k > 5191 * 8 ** k]
print("large: k in [36,5000) where it fails:", bad)
ok &= not bad
print("large at k = 36: lhs - 5190 b^3 =", 25 * unitB(36) + 3, " b^3 =", 8 ** 36)
print("ALL OK" if ok else "FAIL")
