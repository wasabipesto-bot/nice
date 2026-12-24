import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)
SUP = f"[Superseded {DAY}: the proof files are published since recorder round 116, by the user's decision of {DAY}.]"
E = "EXPERIMENTS.md"
rep(E, "audited by an independent rebuild and a second kernel; not in this repository as source)",
       f"audited by an independent rebuild and a second kernel; not in this repository as source {SUP})")
rep(E, "  layer, and the package states no licence). Published: the statements (`Z12/n4-lean/N4/Check.lean`), the manifest, the compile script, the\n  audit with its check file and logs, the written text.",
       "  layer, and the package states no licence). Published: the statements (`Z12/n4-lean/N4/Check.lean`), the manifest, the compile script, the\n"
       f"  audit with its check file and logs, the written text. {SUP} About a third of the long lines of the proof files (351 of 1,072)\n"
       "  repeat text of the outside proof of conjecture 1 or of its regenerated layer (the package of the user perfperfperf, which states no\n"
       "  licence of its own; it is hosted in the conjectures' author's repository, which is under the MIT licence); the files' headers name\n"
       "  what is restated.")
rep(E, "(the module Rate, one of the held proof files).", f"(the module Rate, one of the held proof files {SUP}).")
RM = "PUBLIC/README.md"
rep(RM, "First limitations: no explicit threshold (at least 2^120000; the bound is below 1 only from about 2.6·10^113), and the proof files are not published here yet (they repeat text of the outside package, which states no licence; their hashes and the statements are).",
        "First limitation: no explicit threshold (at least 2^120000; the bound is below 1 only from about 2.6·10^113). The proof files are in this repository under `Z12/n4-lean/N4/` (about a third of their long lines repeat text of the outside package; their headers name what is restated).")
PP = "PUBLIC/publish.py"
rep(PP, '("Z12/n4-lean/N4/Check.lean", "Z12/n4-lean/N4/Check.lean"),   # the eight proof files are NOT published (held)',
        '("Z12/n4-lean/N4", "Z12/n4-lean/N4"),   # the nine N4 files (the statements and the eight proof files; published since round 116, the user\'s decision)', log=False)
D = "DECIDED.md"
get(D); files[D] = files[D].rstrip("\n") + (f"\n\n## {DAY} (chat; the two open questions on the rate theorem's proof files and the fork's history, recorded {DAY} {ST} UTC)\n\n"
    "- The user, in chat, shortly before 18:23 UTC, verbatim: \"1. I agree to publish them with the existing attribution headers. 2. I agree to "
    "leave the history alone.\" So: (1) the eight proof files of the rate theorem (`Z12/n4-lean/N4/*.lean` other than `Check.lean`) are "
    "published in the public repository unchanged, with their existing headers (recorder round 116); (2) the fork branch's history is not "
    "rewritten and nothing is force-pushed; the question is not raised again.\n")
LOG.append({"file": D, "line": 0, "old": "(end)", "new": "section added", "times": 1})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: the eight proof files of Z12.4 published (user's decision); Z12.4 superseded notes; README clause.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 116):** round 115 published (`17cdc59a`) and synced. The user decided both open questions: "
    "the eight proof files of the rate theorem (Z12.4) are published with their existing headers (done in this round), and the fork branch's "
    "history is left alone (no rewrite, no force-push).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 116 done).** The eight N4 proof files on the allow-list (folder `Z12/n4-lean/N4/`, nine files, manifest 9/9);\n"
    "  Z12.4 superseded notes; README clause; DECIDED.md; log `RECORDER-SCRATCH/clerk-2026-12-24n.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r116_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
