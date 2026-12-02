#!/usr/bin/env python3
"""craft.py BANK API_PORT DB: one crafted, disagreeing second submission over HTTP.

Takes the first genuine claim reply stored in BANK (a claim issued before the field's canon), reads the canon the
server stored for that field, and submits the same field with the canon's counters except survivors + 1. Prints the
request body, the HTTP status and the reply. Only 127.0.0.1."""
import csv, http.client, io, json, subprocess, sys

bank, port, db = sys.argv[1], int(sys.argv[2]), sys.argv[3]
claim = json.loads(json.loads(open(bank).readline())["body"])

def q(sql):
    out = subprocess.run(["podman", "exec", "-i", "smoke-pg", "psql", "-U", "nice", "-d", db, "--csv", "-c", sql],
                         capture_output=True, text=True, check=True).stdout
    return list(csv.DictReader(io.StringIO(out)))

canon = q(f"SELECT s.id, s.field_id, s.survivors, s.checked, s.slices, s.shape, s.client_version FROM midout_fields f "
          f"JOIN midout_submissions s ON s.id = f.canon_submission_id WHERE f.v_start = {claim['range_start']} "
          f"AND f.base_id = {claim['base']}")[0]
body = {
    "claim_id": claim["claim_id"],
    "username": "smoke-crafted",
    "client_version": canon["client_version"],
    "field": {
        "base": claim["base"],
        "coordinate": claim["coordinate"],
        "v_start": str(claim["range_start"]),
        "v_size": str(claim["range_end"] - claim["range_start"]),
        "range_size": str(claim["range_size"]),
    },
    "nice_numbers": [],
    "shape": canon["shape"],
    "survivors": int(canon["survivors"]) + 1,
    "checked": int(canon["checked"]),
    "slices": int(canon["slices"]),
    "telemetry": {"route": "midout", "note": "crafted disagreeing check (smoke test)"},
}
raw = json.dumps(body)
print("canon:", json.dumps(canon))
print("request:", raw)
c = http.client.HTTPConnection("127.0.0.1", port, timeout=60)
c.request("POST", "/submit/midout", body=raw, headers={"Content-Type": "application/json"})
r = c.getresponse()
print("status:", r.status)
print("reply:", r.read().decode())
