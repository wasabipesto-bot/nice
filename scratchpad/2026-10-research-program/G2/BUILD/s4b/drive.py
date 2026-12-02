"""S4b driver: claims and submissions against a local API (127.0.0.1 only).

Usage:
  drive.py API zero N SHAPE SLICES      claim N fields and submit each with zero counters and no numbers
  drive.py API claim                    one claim, printed
  drive.py API submit CLAIM_JSON NUMBERS SHAPE SLICES [SURV CHECKED]   submit for a printed claim
"""
import json
import sys
import time
import urllib.error
import urllib.request

API = sys.argv[1]
assert API.startswith("http://127.0.0.1:"), API


def req(method, path, body=None):
    data = None if body is None else json.dumps(body).encode()
    r = urllib.request.Request(API + path, data=data, method=method,
                               headers={"Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(r, timeout=30) as resp:
            raw = resp.read()
            return resp.status, (json.loads(raw) if raw else None), raw
    except urllib.error.HTTPError as e:
        raw = e.read()
        try:
            return e.code, json.loads(raw), raw
        except Exception:
            return e.code, raw.decode(errors="replace"), raw


def claim():
    s, j, raw = req("GET", "/claim/midout")
    return s, j, raw


def body_for(c, numbers, shape, slices, surv=0, checked=0):
    return {
        "claim_id": c["claim_id"], "username": "s4b", "client_version": "s4b-probe",
        "field": {"base": c["base"], "coordinate": c["coordinate"],
                  "v_start": str(c["range_start"]), "v_size": str(c["range_end"] - c["range_start"]),
                  "range_size": str(c["range_size"])},
        "nice_numbers": numbers, "shape": shape, "survivors": surv, "checked": checked,
        "slices": slices, "telemetry": {"route": "midout", "s4b": True},
    }


def main():
    cmd = sys.argv[2]
    if cmd == "zero":
        n, shape, slices = int(sys.argv[3]), sys.argv[4], int(sys.argv[5])
        t0 = time.time()
        stats = {}
        for _ in range(n):
            s, c, raw = claim()
            if s != 200:
                print("claim", s, raw[:200])
                break
            s2, r, raw2 = req("POST", "/submit/midout", body_for(c, [], shape, slices))
            key = (s2, r.get("status") if isinstance(r, dict) else None)
            stats[key] = stats.get(key, 0) + 1
            if s2 != 200:
                print("submit", s2, raw2[:300])
        print(json.dumps({str(k): v for k, v in stats.items()}), f"{time.time() - t0:.1f} s")
    elif cmd == "claim":
        s, c, raw = claim()
        print(s, raw.decode())
    elif cmd == "submit":
        c = json.loads(sys.argv[3])
        numbers = json.loads(sys.argv[4])
        shape, slices = sys.argv[5], int(sys.argv[6])
        surv = int(sys.argv[7]) if len(sys.argv) > 7 else 0
        chk = int(sys.argv[8]) if len(sys.argv) > 8 else 0
        s, r, raw = req("POST", "/submit/midout", body_for(c, numbers, shape, slices, surv, chk))
        print(s, raw.decode())


main()
