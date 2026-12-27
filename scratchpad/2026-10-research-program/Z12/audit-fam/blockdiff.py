# ours (FAM audit): unified diff of the old and new block of each named declaration (defs_n5.py blocks). For reading on eventeo only.
import difflib, importlib.util, io, contextlib, os, sys
spec = importlib.util.spec_from_file_location("d", os.path.join(os.path.dirname(os.path.abspath(__file__)), "defs_n5.py"))
d = importlib.util.module_from_spec(spec); a = sys.argv; sys.argv = [a[0], a[1], a[2]]
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(d)
old, new = d.tree(a[1]), d.tree(a[2])
ob = {k: v for (f, k), v in old.items()}; nb = {k: v for (f, k), v in new.items()}
for k in a[3:]:
    print("#####", k)
    print("\n".join(difflib.unified_diff(ob[k][2].split("\n"), nb[k][2].split("\n"), lineterm="", n=0)))
