#!/usr/bin/env python3
"""Summarise a lean4export NDJSON file (format 3.1.0) without trusting Lean.

Usage:
  ndjson_summary.py EXPORT.ndjson [--show NAME ...] [--hashes OUT.tsv] [--compare REF.tsv]

Prints: the meta line, the count of declarations by kind, every axiom declared in the file, and for each
--show NAME the declaration kind, its type rendered as a term (crude printer, de Bruijn binders named
by their binder names), and the structural hash of its type and value.

--hashes writes one line per declaration: name, kind, hash(type), hash(value or "-"), and a short hash of
its other fields (level parameter names, mutual block, constructor and recursor data with rule hashes). The hash is a
structural hash computed from the file itself (names as strings, levels as canonical strings,
expressions recursively), so two exports produced in separate runs can be compared declaration by
declaration with --compare: every declaration of REF that also occurs here must have identical hashes.
"""
import sys, json, hashlib

def H(*parts):
    h = hashlib.blake2b(digest_size=16)
    for p in parts:
        if isinstance(p, bytes):
            h.update(p)
        else:
            h.update(str(p).encode())
        h.update(b"\x00")
    return h.digest()

def main():
    args = sys.argv[1:]
    path = args[0]
    show, hashes_out, compare = [], None, None
    i = 1
    while i < len(args):
        if args[i] == "--show":
            show.append(args[i + 1]); i += 2
        elif args[i] == "--hashes":
            hashes_out = args[i + 1]; i += 2
        elif args[i] == "--compare":
            compare = args[i + 1]; i += 2
        else:
            raise SystemExit("unknown arg " + args[i])
    names = {0: ""}
    levels = {0: "0"}
    eh = {}          # expr id -> hash
    ex = {}          # expr id -> compact tuple (kept for printing)
    decls = {}       # name -> (kind, type_id, value_id or None)
    kinds = {}
    axioms = []
    meta = None
    nlines = 0

    def extra_of(d, skip):
        """the remaining fields of a declaration, with name ids replaced by names and expression ids
        (recursor rule right-hand sides) by their structural hashes, so that two files compare."""
        out = {}
        for k, v in d.items():
            if k in skip: continue
            if k in ("levelParams", "all", "ctors"): v = [names[x] for x in v]
            elif k in ("induct",): v = names[v]
            elif k == "rules": v = [{"ctor": names[r["ctor"]], "nfields": r["nfields"], "rhs": eh[r["rhs"]].hex()} for r in v]
            elif k == "hints" and isinstance(v, dict): v = v
            out[k] = v
        return json.dumps(out, sort_keys=True)
    with open(path, "rb") as f:
        for line in f:
            nlines += 1
            o = json.loads(line)
            if "meta" in o:
                meta = o["meta"]; continue
            if "in" in o:
                if "str" in o:
                    s = o["str"]; p = names[s["pre"]]
                    names[o["in"]] = (p + "." if p else "") + s["str"]
                else:
                    s = o["num"]; p = names[s["pre"]]
                    names[o["in"]] = (p + "." if p else "") + str(s["i"])
                continue
            if "il" in o:
                k = o["il"]
                if "succ" in o: levels[k] = "succ(" + levels[o["succ"]] + ")"
                elif "max" in o: a, b = o["max"]; levels[k] = "max(" + levels[a] + "," + levels[b] + ")"
                elif "imax" in o: a, b = o["imax"]; levels[k] = "imax(" + levels[a] + "," + levels[b] + ")"
                elif "param" in o: levels[k] = "param(" + names[o["param"]] + ")"
                else: raise SystemExit("unknown level " + line.decode()[:200])
                continue
            if "ie" in o:
                k = o["ie"]
                if "bvar" in o:
                    eh[k] = H("bvar", o["bvar"]); ex[k] = ("bvar", o["bvar"])
                elif "sort" in o:
                    eh[k] = H("sort", levels[o["sort"]]); ex[k] = ("sort", levels[o["sort"]])
                elif "const" in o:
                    c = o["const"]; n = names[c["name"]]; us = [levels[u] for u in c["us"]]
                    eh[k] = H("const", n, *us); ex[k] = ("const", n)
                elif "app" in o:
                    a = o["app"]; eh[k] = H("app", eh[a["fn"]], eh[a["arg"]]); ex[k] = ("app", a["fn"], a["arg"])
                elif "lam" in o or "forallE" in o:
                    t = "lam" if "lam" in o else "forallE"; b = o[t]
                    # binder names and binder info do not matter to the kernel; hash without them
                    eh[k] = H(t, eh[b["type"]], eh[b["body"]])
                    ex[k] = (t, names[b["name"]], b["type"], b["body"], b["binderInfo"])
                elif "letE" in o:
                    b = o["letE"]; eh[k] = H("let", eh[b["type"]], eh[b["value"]], eh[b["body"]])
                    ex[k] = ("let", names[b["name"]], b["type"], b["value"], b["body"])
                elif "proj" in o:
                    b = o["proj"]; eh[k] = H("proj", names[b["typeName"]], b["idx"], eh[b["struct"]])
                    ex[k] = ("proj", names[b["typeName"]], b["idx"], b["struct"])
                elif "natVal" in o:
                    eh[k] = H("nat", o["natVal"]); ex[k] = ("nat", o["natVal"] if len(o["natVal"]) < 40 else o["natVal"][:20] + "…(%d digits)" % len(o["natVal"]))
                elif "strVal" in o:
                    eh[k] = H("str", o["strVal"]); ex[k] = ("str", o["strVal"][:40])
                elif "mdata" in o:
                    eh[k] = eh[o["mdata"]["expr"]]; ex[k] = ex[o["mdata"]["expr"]]
                else:
                    raise SystemExit("unknown expr " + line.decode()[:200])
                continue
            # declarations
            if "inductive" in o:
                d = o["inductive"]
                for t in d["types"]:
                    decls[names[t["name"]]] = ("inductive", t["type"], None, extra_of(t, ("name", "type")))
                for c in d["ctors"]:
                    decls[names[c["name"]]] = ("ctor", c["type"], None, extra_of(c, ("name", "type")))
                for r in d["recs"]:
                    decls[names[r["name"]]] = ("rec", r["type"], None, extra_of(r, ("name", "type")))
                kinds["inductive-block"] = kinds.get("inductive-block", 0) + 1
                kinds["inductive"] = kinds.get("inductive", 0) + len(d["types"])
                continue
            (kind, d), = [(k, v) for k, v in o.items()]
            n = names[d["name"]]
            kinds[kind] = kinds.get(kind, 0) + 1
            decls[n] = (kind, d["type"], d.get("value"), extra_of(d, ("name", "type", "value")))
            if kind == "axiom":
                axioms.append(n)
    print("file:", path)
    print("lines:", nlines)
    print("meta:", json.dumps(meta))
    print("declarations by kind:", json.dumps(kinds, sort_keys=True))
    print("declarations (names):", len(decls))
    print("axioms declared in the file:", sorted(axioms))

    def render(e, ctx, depth=0):
        t = ex[e]
        if depth > 60: return "…"
        if t[0] == "bvar":
            j = t[1]
            return ctx[-1 - j] if j < len(ctx) else "#%d" % j
        if t[0] == "sort": return "Sort(" + t[1] + ")"
        if t[0] == "const": return t[1]
        if t[0] == "nat": return t[1]
        if t[0] == "str": return json.dumps(t[1])
        if t[0] == "app":
            fn, argl = e, []
            while ex[fn][0] == "app":
                argl.append(ex[fn][2]); fn = ex[fn][1]
            return "(" + " ".join([render(fn, ctx, depth + 1)] + [render(a, ctx, depth + 1) for a in reversed(argl)]) + ")"
        if t[0] in ("lam", "forallE"):
            nm = t[1] or "_"
            br = {"default": "()", "implicit": "{}", "strictImplicit": "⦃⦄", "instImplicit": "[]"}[t[4]]
            sym = "fun" if t[0] == "lam" else "∀"
            return "(%s %s%s : %s%s, %s)" % (sym, br[0], nm, render(t[2], ctx, depth + 1), br[1], render(t[3], ctx + [nm], depth + 1))
        if t[0] == "let":
            return "(let %s : %s := %s; %s)" % (t[1], render(t[2], ctx, depth + 1), render(t[3], ctx, depth + 1), render(t[4], ctx + [t[1]], depth + 1))
        if t[0] == "proj":
            return "%s.%d(%s)" % (t[1], t[2], render(t[3], ctx, depth + 1))
        return "?"

    for n in show:
        if n not in decls:
            print("SHOW", n, ": not in the file"); continue
        kind, ty, val, extra = decls[n]
        print("SHOW", n, "kind", kind)
        print("  type:", render(ty, []))
        print("  hash(type):", eh[ty].hex(), " hash(value):", eh[val].hex() if val is not None else "-")
        if kind == "def" and val is not None:
            print("  value:", render(val, [])[:4000])

    if hashes_out:
        with open(hashes_out, "w") as g:
            for n, (kind, ty, val, extra) in sorted(decls.items()):
                g.write("%s\t%s\t%s\t%s\t%s\n" % (n, kind, eh[ty].hex(), eh[val].hex() if val is not None else "-", hashlib.sha1(extra.encode()).hexdigest()[:12]))
    if compare:
        ref = {}
        with open(compare) as g:
            for l in g:
                n, kind, ht, hv, hx = l.rstrip("\n").split("\t")
                ref[n] = (kind, ht, hv, hx)
        same = diff = missing = 0
        for n, (kind, ht, hv, hx) in ref.items():
            if n not in decls:
                missing += 1; continue
            k2, ty, val, extra = decls[n]
            mine = (k2, eh[ty].hex(), eh[val].hex() if val is not None else "-", hashlib.sha1(extra.encode()).hexdigest()[:12])
            if mine == (kind, ht, hv, hx):
                same += 1
            else:
                diff += 1
                print("DIFFERS:", n, (kind, ht, hv, hx), mine)
        print("compare with %s: %d identical, %d differ, %d of the reference not in this file" % (compare, same, diff, missing))

if __name__ == "__main__":
    main()
