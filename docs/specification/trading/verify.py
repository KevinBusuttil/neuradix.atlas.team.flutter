"""Independent expectations for selected sales and purchase examples. No Atlas connection."""
import csv
from collections import defaultdict
from decimal import Decimal as D, ROUND_HALF_UP
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent


def read():
    return json.loads((HERE / "TRADING_SCENARIOS.json").read_text(encoding="utf-8"))


def q(amount):
    return D(amount).quantize(D("0.01"), rounding=ROUND_HALF_UP)


def check(name, actual, expected):
    if actual != expected:
        raise ValueError(f"{name} returned {actual}, expected {expected}")


def amounts(row, keys):
    return tuple(D(row[k]) for k in keys.split())


def registers():
    def table(name):
        with (HERE / f"TRADING_{name}.csv").open(encoding="utf-8-sig", newline="") as f:
            return list(csv.DictReader(f))

    cases, coverage, tasks, findings = map(table, ("ACCEPTANCE", "COVERAGE", "WORKSTREAMS", "FINDINGS"))
    check("register sizes", list(map(len, [cases, coverage, tasks, findings])), [60, 145, 47, 28])
    case = {r["check"]: r for r in cases}
    check("sequence", list(case), [f"SP{i:02d}" for i in range(1, 61)])
    check("coverage uniqueness", len({(r["module"], r["object_kind"], r["source_object"]) for r in coverage}), 145)
    for mod, count in (("selling", 35), ("crm", 24), ("buying", 20)):
        check(mod, sum(r["module"] == mod for r in coverage), count)
    for r in coverage:
        c = case[r["check"]]
        check("lead screen", r["lead_screen"] in c["screens"].split(), True)
        check("related issues", r["Team_issues"], c["Team_issues"])
        check("observation", bool(r["expected_observation"].strip()), True)
    issue = {r["team_issue"]: r for r in tasks}
    check("assignments", set(map(int, issue)), set(range(3, 50)))
    check("five workstreams", {r["workstream"] for r in tasks}, set("ABCDE"))
    for i, t in issue.items():
        linked = [k for k, c in case.items() if "#" + i in c["Team_issues"].split()]
        check("reverse links " + i, t["trading_checks"].split(), linked)
        check("foundation unchanged " + i, bool(linked), int(i) >= 6)
    for c in cases:
        check(c["check"], [issue[i[1:]]["task"] for i in c["Team_issues"].split()], c["current_tasks"].split())
        check("instructions", bool(c["procedure"] and c["expected"]), True)
    check("review map", {k for r in findings for k in r["checks"].split()}, set(case))
    check("critical findings", sum(f["implementation_evidence"] == "Conflict" for f in findings), 7)
    for c in cases:
        row = issue[c["Team_issues"].split()[0][1:]]
        check("primary stream", c["lead_stream"], row["workstream"])
        check("primary task", c["first_task_url"], row["link"])
        check("core decision", bool(c["stage"].startswith("M3")), int(c["check"][2:]) < 58)
    for r in findings:
        expected = {i for key in r["checks"].split() for i in case[key]["Team_issues"].split()}
        check("finding assignments", set(r["issues"].split()), expected)
    # When installed in the repo, guard against drift in the common screen and task registers.
    screens = HERE.parent / "screens" / "SCREEN_CATALOG.json"
    if screens.exists():
        catalog = json.loads(screens.read_text(encoding="utf-8"))
        team = {s["id"]: s for s in catalog["screens"] if s["edition"] == "Team"}
        for r in cases:
            for sid in r["screens"].split():
                check("screen link " + sid, r["check"] in team[sid]["trading_checks"], True)
        with (screens.parent / "ERPNext16_Screen_Traceability.csv").open(encoding="utf-8-sig", newline="") as f:
            roster = list(csv.DictReader(f))
        observed = {(r["module"], r["object_kind"], r["source_object"], r["source_url"]) for r in coverage}
        approved = {(r["module"], r["object_kind"], r["source_object"], r["pinned_source_url"]) for r in roster}
        required = {(r["module"], r["object_kind"], r["source_object"], r["pinned_source_url"]) for r in roster
                    if r["module"] in ("buying", "selling", "crm")
                    or any(key in r["spec_requirement"] for key in ("F04", "F05", "F06", "F07", "F08"))}
        check("pinned outcomes", required <= observed <= approved, True)
        with (HERE.parent / "stock" / "STOCK_WORKSTREAMS.csv").open(encoding="utf-8-sig", newline="") as f:
            existing = list(csv.DictReader(f))
        check("task index", len(existing), len(tasks))
        for t, previous in zip(tasks, existing):
            check("same assignment", {k:v for k,v in t.items() if k != "trading_checks"},
                  {k:v for k,v in previous.items() if k != "stock_checks"})



def book(b):
    # Derive the journal from commercial facts. The expected rows are a separate comparison.
    a = {k: D(v) for k, v in b["input"].items()}
    buy, sell, ret = a["receipt_qty"], a["delivery_qty"], a["return_qty"]
    cost, final = a["receipt_unit"], a["bill_unit"]
    unit = q(q(a["list_unit"] * (1 - a["line_pct"]/100)) * (1 - a["end_pct"]/100))
    before = q(buy * cost)
    sold = q(sell * cost)
    revenue = q(sell * unit)
    tax = q(revenue * a["sales_tax_pct"] / 100)
    supplier = q(buy * final)
    paid_tax = q(supplier * a["input_tax_pct"] / 100)
    delta = final - cost
    credit = q(ret * unit)
    ret_tax = q(credit * a["sales_tax_pct"] / 100)
    earn = q((revenue-credit) * a["rebate_pct"]/100)
    data = [
        ("OPEN", {"Cash":a["opening"]}, {"Capital":a["opening"]}, 0),
        ("RECEIVE", {"Stock":before}, {"GRNI":before}, buy),
        ("DISPATCH", {"Interim":sold}, {"Stock":sold}, -sell),
        ("SALE", {"AR":revenue+tax, "Cost":sold}, {"Revenue":revenue,"OutputTax":tax,"Interim":sold}, 0),
        ("BILL", {"GRNI":before, "Stock":q(delta*(buy-sell)), "Cost":q(delta*sell), "InputTax":paid_tax}, {"AP":supplier+paid_tax}, 0),
        ("RETURN", {"Stock":q(ret*final)}, {"Cost":q(ret*final)}, ret),
        ("CREDIT", {"Revenue":credit,"OutputTax":ret_tax}, {"AR":credit+ret_tax}, 0),
        ("COLLECT", {"Cash":a["receipt_cash"]}, {"AR":a["receipt_cash"]}, 0),
        ("PAY", {"AP":a["payment_cash"]}, {"Cash":a["payment_cash"]}, 0),
        ("ACCRUE", {"Rebate":earn}, {"RebateAccrual":earn}, 0)
    ]
    bal = defaultdict(D)
    ids = set()

    def post(rows, expected):
        check("event count", len(rows), len(expected))
        for (ref, dr, cr, units), target in zip(rows, expected):
            check("event identity", ref, target["id"])
            check("duplicate", ref in ids, False)
            ids.add(ref)
            check(ref+" balance", sum(dr.values()), sum(cr.values()))
            check(ref+" quantity", D(units), D(target["units"]))
            bal["units"] += D(units)
            for key, direction, values in [("debit", 1, dr), ("credit", -1, cr)]:
                check(ref+" "+key, values, {k:D(v) for k,v in target[key].items()})
                for k, v in values.items():
                    bal[k] += direction*v

    post(data, b["journal"])
    close = dict(units=bal["units"], stock=bal["Stock"], GRNI=-bal["GRNI"], interim=bal["Interim"],
                 cash=bal["Cash"], AR=bal["AR"], AP=-bal["AP"], net_sales=-bal["Revenue"],
                 cost=bal["Cost"], output_tax=-bal["OutputTax"], input_tax=bal["InputTax"],
                 tax_asset=bal["InputTax"]+bal["OutputTax"], rebate=bal["Rebate"],
                 profit=-bal["Revenue"]-bal["Cost"]-bal["Rebate"])
    check("stock at adjusted cost", close["stock"], final * close["units"])
    close["balance_with_net_tax"] = close["stock"]+close["cash"]+close["AR"]+close["tax_asset"]
    check("capital and liabilities", close["balance_with_net_tax"],
          -bal["Capital"]+close["profit"]+close["AP"]-bal["RebateAccrual"])
    check("period one", close, {k:D(v) for k,v in b["expected_close"].items()})
    ar, ap = close["AR"], close["AP"]
    post([("COLLECT2", {"Cash":ar},{"AR":ar},0), ("PAY2", {"AP":ap},{"Cash":ap},0)], b["next_period"])
    check("period two", (bal["Cash"],bal["AR"],bal["AP"]), (D(b["expected_next_cash"]),0,0))
    return close


def verify(s):
    r = s["quotes"]
    check("quote partition", [r["accepted"]-r["ordered"], r["offered"]-r["accepted"]],
          [r["accepted_left"],r["undecided"]])
    r = s["pricing"]
    dis = sum(q(D(v)*D(r["end_pct"])/100) for v, ok in zip(r["bases"],r["eligible"]) if ok)
    check("discounts", (dis,sum(map(D,r["bases"]))-dis), amounts(r,"discount net"))
    check("explicit zero", D(r["approved_zero"] if r["approved_zero"] is not None else r["default_price"]), D(r["resolved_zero"]))
    r = s["lines"]
    remain = {k:v-r["fulfilled"][k] for k,v in r["ordered"].items()}
    check("line shares", remain, r["open"])
    check("unfulfilled value", sum(D(r["price"][k])*v for k,v in remain.items()), D(r["open_value"]))
    r = s["blanket"]
    available, accepted = r["limit"], []
    for amount in r["actions"]:
        ok = 0 <= available-amount <= r["limit"]
        accepted.append(ok)
        if ok:
            available -= amount
    check("blanket", (available,accepted), (r["left"],r["accept"]))
    r = s["credit"]
    limit, ar, goods, new = amounts(r,"limit ar unbilled proposed")
    check("exposure", (ar+goods+new-limit, (ar+goods)+new), amounts(r,"excess after_billing"))
    free, n = limit-ar-goods, 0
    for order in map(D,r["race"]):
        if order <= free:
            free -= order
            n += 1
    check("serial credit model", n, r["winners"])
    r = s["sale"]
    start, cost, ship, bill, price, cash = amounts(r,"start cost deliver bill price cash")
    check("sale", ((start-ship)*cost,(ship-bill)*cost,bill*cost,bill*price-cash), amounts(r,"stock interim cogs due"))
    check("undo", [bill*price,cash], list(map(D,r["after_undo"])))
    r = s["free_text"]
    gross = [q(D(net)*(1+D(rate)/100)) for net,rate in zip(r["net"],r["rates"])]
    cr = q(gross[0]/2)
    due = sum(gross)-cr
    check("free text", (sum(gross),cr,due-D(r["applied"]),due), amounts(r,"gross credit open undo_due"))
    r = s["service"]
    check("prorate and dispute", (q(D(r["cycle"])*r["active"]/r["days"]),D(r["supplier_claim"])-D(r["certified"])), amounts(r,"charge dispute"))
    r = s["rebate"]
    sales, exclude, ret, later, pct = amounts(r,"sales excluded returned later pct")
    first = q((sales-exclude-ret)*pct/100)
    second = q((sales-exclude-ret-later)*pct/100)
    base = sum(map(D,r["pooled"]))
    def pooled(x):
        return q(x*D(r["pooled_pct"])/100) if x >= D(r["pooled_threshold"]) else D(0)
    check("rebate", (first,second-first,pooled(base),pooled(base-D(r["group_return"]))-pooled(base)), amounts(r,"initial delta pool_award pool_delta"))
    r = s["bids"]
    demand, pack, case, fee, foreign, rate, cap = amounts(r,"required units_per_case case_price release_fee other_unit rate other_capacity")
    check("whole packs", (demand%pack, (demand-cap)%pack), (0,0))
    quotes = [demand/pack*case,demand*foreign*rate]
    check("comparison", quotes, list(map(D,r["quotes"])))
    check("freight", [quotes[0]+fee,quotes[1]], list(map(D,r["delivered"])))
    check("split", (demand-cap)/pack*case+fee+cap*foreign*rate,D(r["split"]))
    r = s["arrival"]
    own = r["owned_free"]+r["owned_held"]
    check("receipt custody", (own+r["supplier_reject"],own,r["order"]-own,r["owned_free"]), amounts(r,"arrived owned remaining eligible"))
    r = s["match"]
    recv,cost,bill,price = amounts(r,"received cost billed price")
    rel, var = bill*cost, bill*(price-cost)
    check("purchase", (rel,recv*cost-rel,var,bill*price,recv*cost+var), amounts(r,"grni_relief grni_left variance ap stock"))
    r = s["multi"]
    receipt = sum(n*D(v) for n,v in zip(r["receipt_quantities"],r["receipt_costs"]))
    relief = [n*D(v) for n,v in zip(r["allocations"],r["receipt_costs"])]
    differences = [n*D(r["price"])-v for n,v in zip(r["allocations"],relief)]
    check("relief", relief,list(map(D,r["grni_relief"])))
    check("line differences", differences,list(map(D,r["line_deltas"])))
    check("multi", (receipt-sum(relief),sum(relief)+sum(differences)),amounts(r,"grni_left ap"))
    r = s["tolerance"]
    limit = min(D(r["max"]), D(r["approval"])*D(r["pct"])/100)
    spent, allowed = D(0), []
    for share in map(D,r["slices"]):
        spent += share
        allowed.append(spent <= limit)
    check("tolerance", allowed,r["allowed"])
    r = s["residual"]
    v, n = D(r["amount"]), r["shares"]
    last = [q(v/n)]*(n-1)
    last.append(v-sum(last))
    cumulative = [q(v*i/n)-q(v*(i-1)/n) for i in range(1,n+1)]
    check("final residual",last,list(map(D,r["last"])))
    check("interval amounts",cumulative,list(map(D,r["cumulative"])))
    r = s["score"]
    check("weight total",sum(map(D,r["weights"])),100)
    score = q(sum(D(w)*x/y for w,x,y in zip(r["weights"],r["observed"],r["total"])))
    check("vendor", (score,score<D(r["threshold"])),(D(r["score"]),r["review"]))
    return book(s["book"])


if __name__ == "__main__":
    registers()
    close = verify(read())
    print("PASS | 28 findings, 60 checks, 145 outcomes, 47 task cross-references")
    for k,v in close.items():
        print(f"{k:24} {v:>8.2f}")
    print("PASS | Selected synthetic expectations only. No Atlas client, service or database was run.")
