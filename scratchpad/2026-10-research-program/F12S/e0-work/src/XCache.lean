import EvalDefs
open F12S.Eval
-- does the kernel share identical |sin| evaluations between two different loops in one declaration?
theorem one : Nat.ble (sumS (fun j => absSinHiN j 1024) 8192) 0 = false := by decide +kernel
theorem two : Nat.ble (Nat.add (sumS (fun j => absSinHiN j 1024) 8192)
    (sumS (fun j => Nat.add (absSinHiN j 1024) 1) 8192)) 0 = false := by decide +kernel
