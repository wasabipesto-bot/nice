#!/usr/bin/env python3
# Second FAM audit (own script). For each declaration that defs.py reports CHANGED, print a token-level diff of the
# comment-free block (old -> new). Run on eventeo only and read on the terminal: its output holds source tokens and
# is NOT copied under the program directory.
# usage: defdiff.py OLD_SRC NEW_SRC NAME...
import difflib, importlib.util, sys, os
spec = importlib.util.spec_from_file_location('defs_mod', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'defs.py'))
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
old, new = m.tree(sys.argv[1]), m.tree(sys.argv[2])
for name in sys.argv[3:]:
    o, n = old[name][0][4].split(), new[name][0][4].split()
    print(f'### {name}')
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, o, n, autojunk=False).get_opcodes():
        if tag != 'equal':
            print(f'  {tag}: [{" ".join(o[i1:i2])}] -> [{" ".join(n[j1:j2])}]')
