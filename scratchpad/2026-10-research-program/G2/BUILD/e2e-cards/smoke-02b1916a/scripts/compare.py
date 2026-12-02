#!/usr/bin/env python3
"""compare.py DB LOG...: for every field a client log says it searched, compare the client's counters with the row the
server stored for that claim (midout_submissions by claim_id), and print one line per claim plus a verdict.
Also prints, for each stored check, its canon's counters and matches_canon."""
import re, subprocess, sys, csv, io
db = sys.argv[1]
def q(sql):
    out = subprocess.run(["podman", "exec", "-i", "smoke-pg", "psql", "-U", "nice", "-d", db, "--csv", "-c", sql],
                         capture_output=True, text=True, check=True).stdout
    return list(csv.DictReader(io.StringIO(out)))
srch = re.compile(r"claim (\d+) searched in ([0-9.]+) s: survivors (\d+) checked (\d+) slices (\d+) nice \[(.*?)\]")
rec = re.compile(r"claim (\d+) (?:recorded \(submission (\d+), (canon)\)|recorded as a check of a field searched before \(submission (\d+)\)|was already recorded \(submission (\d+)\))")
bad = 0; n = 0
for log in sys.argv[2:]:
    S = {}; R = {}
    for line in open(log, errors="replace"):
        m = srch.search(line)
        if m: S[m[1]] = (float(m[2]), int(m[3]), int(m[4]), int(m[5]), m[6])
        m = rec.search(line)
        if m:
            R[m[1]] = (m[3] or ("check" if m[4] else "already_recorded"), m[2] or m[4] or m[5])
    print(f"## {log}: {len(S)} searched, {len(R)} replies logged")
    for cid, (secs, sv, ck, sl, nice) in S.items():
        n += 1
        rows = q(f"SELECT s.id, s.field_id, f.v_start, s.survivors, s.checked, s.slices, s.numbers::text, s.matches_canon, s.shape, "
                 f"f.check_level, f.canon_submission_id, c.survivors cs, c.checked cc, c.slices cl, length(s.telemetry::text) tl "
                 f"FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id "
                 f"LEFT JOIN midout_submissions c ON c.id = f.canon_submission_id WHERE s.claim_id = {cid}")
        if not rows:
            print(f"claim {cid}: searched {secs:.2f} s, NO ROW stored (client reply: {R.get(cid)})"); bad += 1; continue
        r = rows[0]
        ok = (int(r["survivors"]), int(r["checked"]), int(r["slices"])) == (sv, ck, sl) and sl == 4096
        role = "canon" if r["matches_canon"] == "" else ("check agrees" if r["matches_canon"] == "t" else "check DISAGREES")
        canon_ok = (int(r["cs"]), int(r["cc"]), int(r["cl"])) == (sv, ck, sl)
        if not ok or not canon_ok or "DIS" in role: bad += 1
        print(f"claim {cid} field {r['field_id']} sub {r['id']} {role:12s} lvl {r['check_level']} client {sv}/{ck}/{sl} "
              f"server {r['survivors']}/{r['checked']}/{r['slices']} canon {r['cs']}/{r['cc']}/{r['cl']} "
              f"{'EQUAL' if ok and canon_ok else 'DIFFERENT'} {secs:.2f}s reply={R.get(cid, ('-',))[0]} tel={r['tl']}B")
print(f"VERDICT: {n} searched fields, {bad} problems")
