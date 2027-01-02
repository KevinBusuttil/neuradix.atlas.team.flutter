"""Independent project examples, standard library only. Does not connect to Atlas."""
import csv
import json
import sqlite3
from collections import Counter, defaultdict
from decimal import Decimal as D, ROUND_FLOOR, ROUND_HALF_UP
from pathlib import Path

HERE = Path(__file__).resolve().parent
ZERO = D(0)


def money(x):
    return D(x).quantize(D("0.01"), rounding=ROUND_HALF_UP)


def eq(label, got, want):
    if got != want:
        raise AssertionError(f"{label} | got {got} | expected {want}")


def inputs():
    return json.loads((HERE / "PROJECT_SCENARIOS.json").read_text(encoding="utf-8"))


def register_checks():
    def read(name):
        with (HERE / f"PROJECT_{name}.csv").open(encoding="utf-8-sig", newline="") as f:
            return list(csv.DictReader(f))

    cases, findings, moves, owners = map(read, ["ACCEPTANCE", "FINDINGS", "POSTING", "WORKSTREAMS"])
    eq("case order", [r["check"] for r in cases], [f"PJ{i:02}" for i in range(1, 61)])
    eq("findings", [r["id"] for r in findings], [f"R{i:02}" for i in range(1, 29)])
    eq("grading", Counter(r["code_evidence"] for r in findings), {"Conflict": 7, "Partial": 10, "Unproven": 11})
    eq("entries", [r["id"] for r in moves], [f"PV{i:02}" for i in range(1, 33)])
    eq("task count", len(owners), 47)
    eq("streams", {r["workstream"] for r in owners}, set("ABCDE"))
    eq("stages", Counter(t["stage"][:2] for t in cases), {"M3": 57, "M4": 3})
    owner = {"#" + r["team_issue"]: r for r in owners}
    case = {r["check"]: r for r in cases}
    eq("all tasks", set(owner), {f"#{i}" for i in range(3, 50)})
    eq("mapped", sum(bool(t["project_checks"]) for t in owners), 41)
    for k, item in owner.items():
        expected = [n for n, c in case.items() if k in c["Team_issues"].split()]
        eq(k, item["project_checks"].split(), expected)
        if item["state_at_review"] == "closed":
            eq("closed", expected, [])
    for k, item in case.items():
        refs = [owner[j] for j in item["Team_issues"].split()]
        eq(k, item["current_tasks"].split(), [o["task"] for o in refs])
        eq("lead", item["lead_stream"], refs[0]["workstream"])
        eq("url", item["lead_issue"], refs[0]["link"])
    for f in findings:
        eq(f["id"], set(f["Team_issues"].split()),
           {ref for j in f["checks"].split() for ref in case[j]["Team_issues"].split()})
    eq("check coverage", {j for f in findings for j in f["checks"].split()}, set(case))
    for row in moves:
        eq(row["id"], row["Team_issues"], case[row["check"]]["Team_issues"])
    for row in cases + moves + findings:
        eq("status", row.get("candidate_result", row.get("application_result")), "Pending execution")


def job_ledger(case):
    a = {k: D(v) for k, v in case.items()}
    cost = a["approved_hours"] * a["cost_rate"]
    units = a["issue"] - a["return"]
    stock = units * a["unit_cost"]
    remain = (a["billable_hours"] - a["billed_hours"]) * a["sale_rate"]
    claim, accepted, match, tax = (a[k] for k in ("claim", "accepted", "supplier_match", "tax"))
    net = a["billed_hours"] * a["sale_rate"] + claim + units * a["unit_price"]
    actual = cost + claim + stock + accepted
    open_po = a["order"] - accepted
    accrual = accepted - match
    forecast = actual + open_po + a["extra_forecast"]
    eq("earned inputs", (cost, units, stock, net, remain, actual), (320, 3, 90, 700, 150, 750))
    eq("budget", (open_po, accrual, a["budget"] - actual - open_po, forecast,
                  a["budget"] - forecast), (160, 40, 290, 1000, 200))
    book = defaultdict(D)

    def post(label, **entries):
        eq("balanced " + label, sum(entries.values(), ZERO), ZERO)
        for k, amt in entries.items():
            eq("precision " + label, money(amt), amt)
            book[k] += amt

    def check_totals(label, amount):
        eq(label, (sum(v for v in book.values() if v > 0),
                   -sum(v for v in book.values() if v < 0)), (D(amount), D(amount)))

    def snapshot(keys):
        return tuple(book[k] for k in keys.split())

    post("opening", bank=a["opening_bank"], stock=a["opening_units"] * a["unit_cost"], equity=-a["opening_equity"])
    post("approved payroll accrual", cost=cost, wages=-cost)
    post("claim", cost=claim, vat_in=claim * tax, ap=-claim * (1 + tax))
    for name, qty in (("issue", a["issue"]), ("return", -a["return"])):
        post(name, cost=qty * a["unit_cost"], stock=-qty * a["unit_cost"])
    post("accepted service", cost=accepted, grni=-accepted)
    post("first match", grni=match, vat_in=match * tax, ap=-match * (1 + tax))
    post("first invoice", ar=net * (1 + tax), earned=-net, vat_out=-net * tax)
    post("received", ar=-a["received"], bank=a["received"])
    eq("unearned alternative", -book["earned"] - book["cost"], -50)
    post("approved conditional earning", asset=remain, earned=-remain)
    old = net * (1 + tax) - claim
    margin = -book["earned"] - book["cost"]
    eq("report bridge", (old, margin, old - margin, money(100 * margin / -book["earned"])), (740, 100, 640, D("11.76")))
    keys = "bank stock ar asset vat_in cost equity ap grni wages vat_out earned"
    march = snapshot(keys)
    eq("March", march, (2600, 210, 240, 150, 60, 750, -2300, -360, -40, -320, -140, -850))
    check_totals("March trial", 4010)
    post("final invoice", ar=remain * (1 + tax), asset=-remain, vat_out=-remain * tax)
    post("final cash", bank=a["final_cash"], ar=-a["final_cash"])
    final = a["final_supplier"]
    post("last match", grni=accrual, cost=final - accrual, vat_in=final * tax, ap=-final * (1 + tax))
    eq("unused commitment", open_po - a["cancel_order"], 0)
    eq("April", snapshot(keys), (3020, 210, 0, 0, D("68.80"), 754, -2300, D("-412.80"), 0, -320, -170, -850))
    eq("margin", -book["earned"] - book["cost"], 96)
    check_totals("April trial", "4052.80")


def other_cases(s):
    f = {k: D(v) for k, v in s["fixed"].items()}
    first, revised = [money(f["eligible"] / f[k] * f["price"]) for k in ("estimate", "revised")]
    costs = f["eligible"] + f["excluded"]
    eq("progress", (first, revised, revised - first, first - costs, revised - costs), (4800, 3840, -960, 1400, 440))
    i = f["invoiced"]
    eq("contract", (first - i, revised - i, revised - i - f["new_bill"]), (1800, 840, -1160))
    r = s["retention"]
    held = prior = ZERO
    result = []
    for percent in r["certificates"]:
        current = money(r["contract"] * D(percent))
        delta = current - prior
        deduction = min(money(delta * D(r["rate"])), money(r["contract"] * D(r["cap"])) - held)
        result.append((delta, deduction, delta - deduction))
        held += deduction
        prior = current
    eq("certification", result, [(4000, 400, 3600), (4000, 100, 3900)])
    eq("retention", (held, sum(row[2] for row in result) + held), (500, 8000))
    other = s["other"]
    x, y, z = [D(t) * 1000 for t in other["fx"]]
    eq("FX", (x, y - x, z - y), (900, 30, 20))
    cost, internal, sale = other["group"]
    eq("group", (internal - cost, sale - internal, sale - cost), (100, 250, 350))
    d, a, b, finish = other["duration"]
    eq("schedule", (d + max(a, b) + finish, a - b, d + a + b + finish), (6, 2, 7))
    weights = other["shares"]
    raw = [D(10000) * w / sum(weights) for w in weights]
    cents = [int(x.to_integral_value(rounding=ROUND_FLOOR)) for x in raw]
    order = sorted(range(len(cents)), key=lambda n: (cents[n] - raw[n], n))
    for idx in order[:10000 - sum(cents)]:
        cents[idx] += 1
    eq("cent allocation", cents, [3334, 3333, 3333])


def right_example(a):
    """Single-threaded SQLite specimen. No PostgreSQL or real multi-device proof."""
    con = sqlite3.connect(":memory:")
    con.executescript("""
      create table rights(free integer check(free>=0), held integer check(held>=0), used integer check(used>=0));
      create table receipts(op text primary key, draft text unique, qty integer not null);
    """)
    with con:
        con.execute("insert into rights values (?,0,0)", (a["eligible"],))

    def status():
        return con.execute("select free, held, used from rights").fetchone()

    def hold(q):
        with con:
            return con.execute("update rights set free=free-?, held=held+? where free>=? and ?>0", (q, q, q, q)).rowcount

    def issue(key, draft, q, fail=False):
        with con:
            old = con.execute("select draft,qty from receipts where op=?", (key,)).fetchone()
            if old:
                return "replay" if old == (draft, q) else "changed"
            if con.execute("select op from receipts where draft=?", (draft,)).fetchone():
                return "consumed"
            if not con.execute("update rights set held=held-?, used=used+? where held>=? and ?>0", (q,q,q,q)).rowcount:
                return "unavailable"
            con.execute("insert into receipts values (?,?,?)", (key,draft,q))
            if fail:
                raise RuntimeError("injected stop before commit")
            return "posted"

    try:
        n = a["first"]
        eq("reservation", hold(n), 1)
        eq("balance", status(), (2, 6, 0))
        eq("competing", hold(a["competing"]), 0)
        with con:
            con.execute("update rights set free=free+held, held=0")
        eq("abandoned", status(), (8, 0, 0))
        eq("new proposal", hold(n), 1)
        try:
            issue("k", "d", n, True)
        except RuntimeError as err:
            eq("injection", str(err), "injected stop before commit")
        eq("rollback", status(), (2, 6, 0))
        eq("receipt rollback", con.execute("select count(*) from receipts").fetchone()[0], 0)
        eq("lost response", [issue("k","d",n), issue("k","d",n), issue("k","d",n+1), issue("v","d",n)],
           ["posted", "replay", "changed", "consumed"])
        tail = a["remaining"]
        eq("reserve rest", hold(tail), 1)
        eq("post rest", issue("q", "r", tail), "posted")
        eq("complete", status(), (0,0,8))
        eq("invoiced hours", con.execute("select sum(qty) from receipts").fetchone()[0], 8)
    finally:
        con.close()


def run(s):
    job_ledger(s["job"])
    other_cases(s)
    right_example(s["rights"])


if __name__ == "__main__":
    register_checks()
    run(inputs())
    print("PASS | 28 findings, 60 checks, 32 posting decisions, 47 tasks, 41 mapped, five streams")
    print("PASS | March 4010 each side, margin 100. April 4052.80 each side, margin 96.")
    print("PASS | Progress, retention, FX, elimination, schedule, rounding, reserve, release, rollback and replay.")
    print("Synthetic examples and a serial in-memory model only. No Atlas run.")
