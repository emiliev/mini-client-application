"""bepstatus.py BEP: one line per test target: label and overall status (testSummary), plus skipped targets."""
import json, sys

DEC = json.JSONDecoder()
buf = open(sys.argv[1]).read()
i, n = 0, len(buf)
status = {}
while True:
    while i < n and buf[i].isspace():
        i += 1
    if i >= n:
        break
    o, i = DEC.raw_decode(buf, i)
    ident = o.get("id", {})
    if "testSummary" in ident:
        status[ident["testSummary"]["label"]] = o.get("testSummary", {}).get("overallStatus", "?")
    elif "targetCompleted" in ident and o.get("completed", {}).get("testTimeoutSeconds") is None:
        pass
    if "targetCompleted" in ident:
        c = o.get("completed")
        if c is None or c.get("success") is False:
            status.setdefault(ident["targetCompleted"]["label"], "NOT_BUILT")
    if "targetSkipped" in str(ident) or o.get("aborted", {}).get("reason") == "SKIPPED":
        lab = ident.get("targetCompleted", {}).get("label") or ident.get("configuredLabel", {}).get("label") or str(ident)
        status[lab] = "SKIPPED"
for k in sorted(status):
    print(status[k], k)
