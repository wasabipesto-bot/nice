import re
def stmt_end(t, i):
    """index of the ':=' that opens the proof of the declaration starting at i (depth 0, not a let's)"""
    depth = 0; lets = 0; k = i
    while k < len(t):
        c = t[k]
        if c in '([{⟨': depth += 1
        elif c in ')]}⟩': depth -= 1
        elif depth == 0 and t.startswith('let ', k) and not t[k-1].isalnum() and t[k-1] != '_': lets += 1
        elif depth == 0 and t.startswith(':=', k):
            if lets: lets -= 1
            else: return k
        k += 1
    raise ValueError
