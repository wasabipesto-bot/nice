#!/usr/bin/env python3
"""Every answer of POST /submit/midout's table (PROPOSAL-B §3), over real HTTP,
against a running API binary on 127.0.0.1, plus: the same submission twice, a
different second submission for a searched field (a check), an aged claim
re-issued to someone else (both outcomes of the race), and a midout claim id
sent to the old /submit.

usage: refusals.py API_BASE DB_URL
  API_BASE  e.g. http://127.0.0.1:18512 (must be 127.0.0.1)
  DB_URL    the API's database (postgres://...@127.0.0.1:.../db), holding bases
            10, 12, 13 as scripts/insert_midout_fields.rs inserts them; it is
            reset to unsearched first.
Exit 0 when every case answers as expected."""
import json
import subprocess
import sys
import urllib.error
import urllib.request

API, DB = sys.argv[1].rstrip("/"), sys.argv[2]
assert API.startswith("http://127.0.0.1:"), API
assert "@127.0.0.1:" in DB, DB

results = []


def sql(q):
    out = subprocess.run(
        ["psql", DB, "-X", "-q", "-At", "-v", "ON_ERROR_STOP=1", "-c", q],
        capture_output=True, text=True, check=True,
    ).stdout
    return [l.split("|") for l in out.splitlines()]


def http(method, path, body=None, raw=None):
    data = raw if raw is not None else (None if body is None else json.dumps(body).encode())
    req = urllib.request.Request(API + path, data=data, method=method)
    if data is not None:
        req.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.status, r.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()


def snapshot():
    """What a refusal must leave as it was."""
    return (
        sql("SELECT id, claim_id, field_id, numbers, shape, survivors, checked, slices, matches_canon FROM midout_submissions ORDER BY id"),
        sql("SELECT id, check_level, canon_submission_id FROM midout_fields ORDER BY id"),
        sql("SELECT COUNT(*) FROM midout_claims"),
        sql("SELECT COUNT(*) FROM submissions"),
    )


def case(name, method, path, want_status, want_in=None, body=None, raw=None, unchanged=True):
    before = snapshot() if unchanged else None
    status, text = http(method, path, body, raw)
    ok = status == want_status and (want_in is None or want_in in text)
    if unchanged:
        same = snapshot() == before
        ok = ok and same
    else:
        same = None
    results.append((name, want_status, status, ok, text[:160], same))
    print(f"{'PASS' if ok else 'FAIL'}  {name}: {status} (want {want_status}) {text[:160]}"
          + ("" if same is None else f"  [tables unchanged: {same}]"))
    return status, text


def claim():
    status, text = http("GET", "/claim/midout")
    assert status == 200, (status, text)
    return json.loads(text)


def age(claim_id):
    """Move a claim and its field's claim time back two hours (the claim lasts one)."""
    sql(f"""BEGIN;
        UPDATE midout_claims SET claim_time = claim_time - INTERVAL '2 hours' WHERE id = {claim_id};
        UPDATE midout_fields SET last_claim_time = last_claim_time - INTERVAL '2 hours'
         WHERE id = (SELECT field_id FROM midout_claims WHERE id = {claim_id});
        COMMIT;""")


# the searched result of each field (the CPU reference's, as recorded by the item-1 run)
def result_of(c):
    base, v = c["base"], c["range_start"]
    shape = "0,2" if base == 10 else "1,3"
    if base == 10 and v == 101:
        return ["69"], shape, 1, 1, 1
    if base == 13 and v in (528, 554):
        return [], shape, 1, 1, 1
    return [], shape, 0, 0, 1


def body_of(c, user="s3a", **over):
    nice, shape, s, ch, sl = result_of(c)
    b = {
        "claim_id": c["claim_id"], "username": user, "client_version": "3.4.9-dev",
        "field": {"base": c["base"], "coordinate": c["coordinate"],
                  "v_start": str(c["range_start"]), "v_size": str(c["range_end"] - c["range_start"]),
                  "range_size": str(c["range_size"])},
        "nice_numbers": nice, "shape": shape, "survivors": s, "checked": ch, "slices": sl,
        "telemetry": {"pipeline": {"route": "midout"}, "device": "crafted"},
    }
    for k, v in over.items():
        if v is None:
            b.pop(k, None)
        else:
            b[k] = v
    return b


def field(c, **over):
    f = body_of(c)["field"]
    f.update(over)
    return f


# ------------------------------------------------------------------ setup
sql("""BEGIN;
DELETE FROM midout_submissions; DELETE FROM midout_claims;
UPDATE midout_fields SET check_level = 0, canon_submission_id = NULL, last_claim_time = NULL;
UPDATE midout_chunks SET checked_niceonly = 0, checked_twice = 0, minimum_cl = 0;
UPDATE bases SET checked_niceonly = 0, minimum_cl = 0;
COMMIT;""")
assert sql("SELECT COUNT(*) FROM midout_fields") == [["35"]]

# claims in order: field ids 1..10 are base 10's (t = 0..9); field 10 (v 101) holds 69
c1 = claim()       # field 1 (v 47): padded, 5 n
c2 = claim()       # field 2
assert (c1["base"], c1["range_start"], c2["range_start"]) == (10, 47, 53), (c1, c2)

# ---------------------------------------------- row 1: parse, size, telemetry (400 / 413)
P = "/submit/midout"
case("row1 not JSON", "POST", P, 400, '"error"', raw=b"{")
case("row1 empty body", "POST", P, 400, raw=b"")
case("row1 claim_id a string", "POST", P, 400, body=body_of(c1, claim_id=str(c1["claim_id"])))
case("row1 claim_id fractional", "POST", P, 400, raw=json.dumps(body_of(c1)).replace(
    str(c1["claim_id"]), str(c1["claim_id"]) + ".5").encode())
case("row1 claim_id negative", "POST", P, 400, body=body_of(c1, claim_id=-1))
case("row1 field missing", "POST", P, 400, body=body_of(c1, field=None))
case("row1 v_start a JSON number", "POST", P, 400, body=body_of(c1, field={**field(c1), "v_start": 47}))
case("row1 nice number not a decimal string", "POST", P, 400, body=body_of(c1, nice_numbers=[69]))
case("row1 counter a string", "POST", P, 400, body=body_of(c1, survivors="0"))
case("row1 telemetry not an object", "POST", P, 400, body=body_of(c1, telemetry=[1, 2]))
case("row1 telemetry over 16 KB refused, not dropped", "POST", P, 413, "telemetry",
     body=body_of(c1, telemetry={"blob": "x" * 16400}))
case("row1 body over 1 MiB", "POST", P, 413, body=body_of(c1, username="u" * (1 << 20)))
# (S4-fix) a NUL, which PostgreSQL cannot store, in any string: 400, not 503
case("row1 NUL in username", "POST", P, 400, "NUL", body=body_of(c1, user="a\u0000b"))
case("row1 NUL in client_version", "POST", P, 400, "NUL", body=body_of(c1, client_version="3.4.9\u0000"))
# (S4-fix2) a NUL in the telemetry no longer refuses: see the end of the script
# (S4-fix2) more than 64 nice numbers: 422 before the claim is looked up
case("row1 65 nice numbers", "POST", P, 422, "the submission reports 65 nice numbers: at most 64",
     body=body_of(c1, nice_numbers=[str(n) for n in range(65)]))
case("row1 100,000 nice numbers, unknown claim", "POST", P, 422, "at most 64",
     body=body_of(c1, claim_id=c1["claim_id"] + 500, nice_numbers=[str(n) for n in range(100000)]))
case("row1 64 nice numbers reach row 4", "POST", P, 422, "not in the field",
     body=body_of(c1, nice_numbers=[str(n) for n in range(64)]))

# ---------------------------------------------- row 2: unknown claim (404)
case("row2 unknown claim id", "POST", P, 404, "unknown claim", body=body_of(c1, claim_id=c1["claim_id"] + 500))
case("row2 an n-range-sized claim id", "POST", P, 404, body=body_of(c1, claim_id=302505123))
case("row2 a claim id past i64", "POST", P, 404, body=body_of(c1, claim_id=2**64 + 5))

# ---------------------------------------------- row 3: the field equals the claim's row (422)
case("row3 another field's v_start", "POST", P, 422, "another field",
     body=body_of(c1, field=field(c1, v_start=str(c2["range_start"]))))
case("row3 another base", "POST", P, 422, "another field", body=body_of(c1, field=field(c1, base=12)))
case("row3 another coordinate", "POST", P, 422, "another field",
     body=body_of(c1, field=field(c1, coordinate="midout:0,1,1")))
case("row3 another v_size", "POST", P, 422, "another field", body=body_of(c1, field=field(c1, v_size="12")))
case("row3 range_size = v_size (not n_count)", "POST", P, 422, "range_size",
     body=body_of(c1, field=field(c1, range_size="6")))

# ---------------------------------------------- row 4: numbers in the field and nice (422)
case("row4 69 is not in field 1", "POST", P, 422, "not in the field", body=body_of(c1, nice_numbers=["69"]))
case("row4 a number outside the base's range", "POST", P, 422, "not in the field",
     body=body_of(c1, nice_numbers=["7"]))
case("row4 not ascending", "POST", P, 422, "ascending", body=body_of(c1, nice_numbers=["60", "50"]))
case("row4 repeated", "POST", P, 422, "ascending", body=body_of(c1, nice_numbers=["50", "50"]))
case("row4 in the field but not nice (50)", "POST", P, 422, "not nice", body=body_of(c1, nice_numbers=["50"]))

# ---------------------------------------------- row 5: counters (422)
case("row5 survivors missing", "POST", P, 422, "counters", body=body_of(c1, survivors=None))
case("row5 slices missing", "POST", P, 422, "counters", body=body_of(c1, slices=None))
case("row5 slices wrong", "POST", P, 422, "slices 2", body=body_of(c1, slices=2))
case("row5 slices 0 (an all-zero result with no work)", "POST", P, 422, "slices 0", body=body_of(c1, slices=0))
case("row5 checked > survivors", "POST", P, 422, "exceeds", body=body_of(c1, checked=1))
case("row5 shape not F0,K", "POST", P, 422, "shape", body=body_of(c1, shape="0;2"))
case("row5 shape that cannot search the field", "POST", P, 422, body=body_of(c1, shape="1,2"))
case("row5 a shape longer than n (0,3)", "POST", P, 422, body=body_of(c1, shape="0,3"))

# ---------------------------------------------- row 7: level 0 -> canon; row 6: the same claim again
s, t = case("row7 field 1 at level 0 -> canon", "POST", P, 200, '"canon"', body=body_of(c1), unchanged=False)
sid1 = json.loads(t)["submission_id"]
assert sql(f"SELECT check_level, canon_submission_id FROM midout_fields WHERE id = 1") == [["1", str(sid1)]]
s, t = case("row6 identical again -> already_recorded, same id", "POST", P, 200, f'"submission_id":{sid1}',
            body=body_of(c1))
assert json.loads(t)["status"] == "already_recorded", t
case("row6 identical but other telemetry -> already_recorded", "POST", P, 200, '"already_recorded"',
     body=body_of(c1, telemetry={"other": True}))
case("row6 identical without telemetry -> already_recorded", "POST", P, 200, '"already_recorded"',
     body=body_of(c1, telemetry=None))
case("row6 other counters -> 409", "POST", P, 409, "another result", body=body_of(c1, survivors=1, checked=0))
case("row6 other username -> 409", "POST", P, 409, "another result", body=body_of(c1, user="someone-else"))
case("row6 order: another field under the same claim is 422 (row 3 before row 6)", "POST", P, 422, "another field",
     body=body_of(c1, field=field(c1, v_start="53")))

# ---------------------------------------------- the old /submit with a midout claim id
before_old = snapshot()
case("old /submit with a midout claim id (niceonly body)", "POST", "/submit", 400, "Invalid claim_id",
     body={"claim_id": c2["claim_id"], "username": "s3a", "client_version": "3.4.9-dev",
           "unique_distribution": None, "nice_numbers": []})
case("old /submit with a midout claim id (detailed body)", "POST", "/submit", 400, "Invalid claim_id",
     body={"claim_id": c2["claim_id"], "username": "s3a", "client_version": "3.4.9-dev",
           "unique_distribution": [{"num_uniques": i, "count": 0} for i in range(1, 11)], "nice_numbers": []})
assert snapshot() == before_old

# c2 is submitted normally
case("row7 field 2 -> canon", "POST", P, 200, '"canon"', body=body_of(c2), unchanged=False)

# ---------------------------------------------- aged claims re-issued (row 7 late, row 8 checks)
# (a) the first holder submits late, after the field was re-issued: canon; the second: an agreeing check, level 2
a = claim()                                      # field 3
age(a["claim_id"])
b = claim()
assert (b["range_start"], b["claim_id"] != a["claim_id"]) == (a["range_start"], True), (a, b)
case("race (a) first holder late -> canon", "POST", P, 200, '"canon"', body=body_of(a, user="first"), unchanged=False)
case("race (a) second holder, same result -> check", "POST", P, 200, '"check"', body=body_of(b, user="second"),
     unchanged=False)
f3 = sql(f"SELECT f.check_level, s.username, (SELECT matches_canon FROM midout_submissions WHERE claim_id = {b['claim_id']}) "
         f"FROM midout_fields f JOIN midout_submissions s ON s.id = f.canon_submission_id WHERE f.id = 3")
print("   field 3 (level, canon user, check matches):", f3)
assert f3 == [["2", "first", "t"]], f3

# (b) the second holder submits first: canon; then the first, late, with ANOTHER result: a check that
#     disagrees (§7 item 3 default (a)): recorded, matches_canon false, level stays 1
a = claim()                                      # field 4
age(a["claim_id"])
b = claim()
assert b["range_start"] == a["range_start"]
case("race (b) second holder first -> canon", "POST", P, 200, '"canon"', body=body_of(b, user="second"),
     unchanged=False)
case("row8 a different second submission for a searched field -> check (recorded)", "POST", P, 200, '"check"',
     body=body_of(a, user="first", survivors=3, checked=2), unchanged=False)
f4 = sql(f"SELECT f.check_level, s.username, (SELECT matches_canon FROM midout_submissions WHERE claim_id = {a['claim_id']}) "
         f"FROM midout_fields f JOIN midout_submissions s ON s.id = f.canon_submission_id WHERE f.id = 4")
print("   field 4 (level, canon user, check matches):", f4)
assert f4 == [["1", "second", "f"]], f4
dis = sql("SELECT field_id FROM midout_submissions WHERE matches_canon = false")
assert dis == [["4"]], dis

# (c) the first holder never submits: the second's is the canon; the first claim stays, without a submission
a = claim()                                      # field 5
age(a["claim_id"])
b = claim()
assert b["range_start"] == a["range_start"]
case("race (c) the first holder never submits; second -> canon", "POST", P, 200, '"canon"',
     body=body_of(b, user="second"), unchanged=False)
f5 = sql(f"SELECT f.check_level, s.claim_id, (SELECT COUNT(*) FROM midout_submissions WHERE claim_id = {a['claim_id']}) "
         f"FROM midout_fields f JOIN midout_submissions s ON s.id = f.canon_submission_id WHERE f.id = 5")
print("   field 5 (level, canon claim, submissions of the first claim):", f5)
assert f5 == [["1", str(b["claim_id"]), "0"]], f5
# ... and that field is not handed out again: the next claim is field 6
n = claim()
assert n["range_start"] == 77, n

# (d) a searched field's live claim does not stop the claim moving on; an aged claim of a SEARCHED field is
#     not re-issued (the claim takes level 0 only)
age(n["claim_id"])
http("POST", P, body_of(n))                       # field 6 searched (late, by its only holder)
m = claim()
assert m["range_start"] == 83, m                 # field 7, not field 6 again

# (e) a claim id of base 10's field 69: found, recorded with 69
rest = [m] + [claim() for _ in range(3)]          # fields 7, 8, 9, 10
assert [x["range_start"] for x in rest] == [83, 89, 95, 101], rest
for x in rest:
    case(f"row7 field at v {x['range_start']} -> canon", "POST", P, 200, '"canon"', body=body_of(x), unchanged=False)

# (f) both holders of an aged, re-issued field submit at the same moment (two threads), ten fields of base 12:
#     exactly one canon and one check each, whatever the order
import threading
for i in range(10):
    a = claim()
    age(a["claim_id"])
    b = claim()
    assert b["range_start"] == a["range_start"] and b["base"] == 12, (a, b)
    out = {}
    def go(who, c):
        out[who] = http("POST", P, body_of(c, user=who))
    ts = [threading.Thread(target=go, args=(w, c)) for w, c in (("first", a), ("second", b))]
    [t.start() for t in ts]
    [t.join() for t in ts]
    statuses = sorted(json.loads(t)["status"] for (_, t) in out.values())
    ok = statuses == ["canon", "check"] and all(st == 200 for (st, _) in out.values())
    results.append((f"race (f) simultaneous submissions #{i}", 200, statuses, ok, "", None))
    print(f"{'PASS' if ok else 'FAIL'}  race (f) simultaneous submissions of field v {a['range_start']}: {statuses}")

# ---------------------------------------------- consistency of the tables afterwards
cons = {
    "every field at level >= 1 has its canon, a submission of that field with matches_canon NULL":
        "SELECT COUNT(*) FROM midout_fields f LEFT JOIN midout_submissions s ON s.id = f.canon_submission_id "
        "WHERE f.check_level >= 1 AND (s.id IS NULL OR s.field_id <> f.id OR s.matches_canon IS NOT NULL)",
    "one canon per field (submissions with matches_canon NULL per field <= 1)":
        "SELECT COUNT(*) FROM (SELECT field_id FROM midout_submissions WHERE matches_canon IS NULL "
        "GROUP BY field_id HAVING COUNT(*) > 1) x",
    "a field at level 0 has no submission":
        "SELECT COUNT(*) FROM midout_fields f JOIN midout_submissions s ON s.field_id = f.id WHERE f.check_level = 0",
    "a check exists only for a field with a canon, and a level-2 field has an agreeing check":
        "SELECT COUNT(*) FROM midout_fields f WHERE (f.check_level = 2) <> EXISTS (SELECT 1 FROM midout_submissions s "
        "WHERE s.field_id = f.id AND s.matches_canon)",
    "each submission's field is its claim's field":
        "SELECT COUNT(*) FROM midout_submissions s JOIN midout_claims c ON c.id = s.claim_id WHERE c.field_id <> s.field_id",
    "the old tables untouched": "SELECT (SELECT COUNT(*) FROM submissions) + (SELECT COUNT(*) FROM claims)",
}
for name, q in cons.items():
    v = sql(q)
    ok = v == [["0"]]
    results.append((name, 0, v, ok, "", None))
    print(f"{'PASS' if ok else 'FAIL'}  consistency: {name}: {v}")
# (S4-fix) a late submission for a field whose canon row was deleted by hand: 409 with a message saying so
#     (it was 503 "retry"), nothing written; then the field is reset as the operator notes say
a = claim()
age(a["claim_id"])
b = claim()
assert b["range_start"] == a["range_start"], (a, b)
s, t = case("missing canon: second holder -> canon", "POST", P, 200, '"canon"', body=body_of(b, user="second"),
            unchanged=False)
sql(f"DELETE FROM midout_submissions WHERE id = {json.loads(t)['submission_id']}")
case("missing canon: first holder late -> 409, not 503", "POST", P, 409, "does not exist",
     body=body_of(a, user="first"))
sql(f"UPDATE midout_fields SET check_level = 0, canon_submission_id = NULL, last_claim_time = NULL "
    f"WHERE id = (SELECT field_id FROM midout_claims WHERE id = {a['claim_id']})")
# (S4-fix2) a NUL in the telemetry: the telemetry is dropped (with a WARN in the API's log) and the
#     search recorded; it was 400
for name, tel in (("string", {"gpu": "x\u0000"}), ("key", {"k\u0000": 1})):
    c = claim()
    s, t = case(f"NUL in a telemetry {name} -> 200 canon, telemetry dropped", "POST", P, 200, '"canon"',
                body=body_of(c, telemetry=tel), unchanged=False)
    v = sql(f"SELECT telemetry IS NULL FROM midout_submissions WHERE id = {json.loads(t)['submission_id']}")
    ok = v == [["t"]]
    results.append((f"telemetry {name} stored as NULL", 0, v, ok, "", None))
    print(f"{'PASS' if ok else 'FAIL'}  telemetry {name} stored as NULL: {v}")
print("found numbers:", sql("SELECT s.field_id, s.numbers FROM midout_submissions s WHERE numbers <> '[]'"))
print("levels:", sql("SELECT check_level, COUNT(*) FROM midout_fields WHERE base_id = 10 GROUP BY 1 ORDER BY 1"))

fails = [r for r in results if not r[3]]
print(f"\n{len(results) - len(fails)} of {len(results)} as expected")
sys.exit(1 if fails else 0)
