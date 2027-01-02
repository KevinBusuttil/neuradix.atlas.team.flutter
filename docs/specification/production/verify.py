"""Verify the manufacturing registers and synthetic calculations. No Team access or writes."""
import csv
import json
from datetime import date, timedelta
from decimal import Decimal as D, ROUND_CEILING, ROUND_HALF_UP
from pathlib import Path
from collections import Counter

HERE = Path(__file__).resolve().parent


def check(label, actual, expected):
    if actual != expected:
        raise ValueError(f"{label}: found {actual}, expected {expected}")


def data():
    return json.loads((HERE / "PRODUCTION_SCENARIOS.json").read_text(encoding="utf-8"))


def read(key):
    with (HERE / f"PRODUCTION_{key}.csv").open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def registers():
    cases, outcomes, post, tasks, findings = map(read, ["ACCEPTANCE","COVERAGE","POSTING","WORKSTREAMS","FINDINGS"])
    check("counts",list(map(len,[cases,outcomes,post,tasks,findings])),[60,80,27,47,28])
    test = {x["check"]:x for x in cases}
    check("sequence",list(test),[f"MP{i:02}" for i in range(1,61)])
    task = {"#"+x["team_issue"]:x for x in tasks}
    check("Team issues",set(task),{f"#{i}" for i in range(3,50)})
    check("streams",{x["workstream"] for x in tasks},set("ABCDE"))
    catalog = json.loads((HERE.parent / "screens" / "SCREEN_CATALOG.json").read_text(encoding="utf-8"))
    screens = {r["id"].split("-")[-1]:r.get("production_checks",[]) for r in catalog["screens"]}
    for key,t in task.items():
        linked=[x["check"] for x in cases if key in x["Team_issues"].split()]
        check("reverse links "+key,t["production_checks"].split(),linked)
        if int(key[1:])<=5:
            check("closed baseline",linked,[])
        else:
            check("open task "+key,bool(linked),True)
    for key,c in test.items():
        owners=[task[x] for x in c["Team_issues"].split()]
        check(key+" tasks",c["current_tasks"].split(),[x["task"] for x in owners])
        check("lead",c["lead_stream"],owners[0]["workstream"])
        check("URL",c["lead_issue"],owners[0]["link"])
        check("stage",c["stage"].startswith("M3"),int(key[2:])<=57)
        check("procedure",bool(c["procedure"].strip() and c["expected"].strip()),True)
        for screen in c["screens"].split():
            check("screen check "+screen,key in screens[screen],True)
    check("outcome sequence",[o["id"] for o in outcomes],[f"MO{i:02}" for i in range(1,81)])
    check("posting sequence",[o["id"] for o in post],[f"MV{i:02}" for i in range(1,28)])
    check("outcomes cover all checks",{o["check"] for o in outcomes},set(test))
    for o in outcomes+post:
        check("corresponding task",o["Team_issues"],test[o["check"]]["Team_issues"])
        check("defined result "+o["id"],bool(o["expected"].strip()),True)
    for screen,links in screens.items():
        check("screen reverse "+screen,sorted(links),[k for k,t in test.items() if screen in t["screens"].split()])
    check("areas",dict(Counter(x["implementation_evidence"] for x in findings)),{"Conflict":7,"Partial":11,"Unproven":10})
    check("complete coverage",{k for f in findings for k in f["checks"].split()},set(test))
    for f in findings:
        expected={i for k in f["checks"].split() for i in test[k]["Team_issues"].split()}
        check("finding tasks "+f["id"],set(f["Team_issues"].split()),expected)
    print("PASS | 28 findings, 60 checks, 80 outcomes, 27 posting decisions, 47 task references")


def lot(required, mult):
    if mult <= 0:
        raise ValueError("Non-positive lot size")
    return int((D(max(0,required))/mult).to_integral_value(rounding=ROUND_CEILING))*mult


def schedule(d,capacity):
    gross=max(d["forecast"],d["matching_orders"])+d["protected_orders"]
    eligible=d["physical"]-d["held"]-d["external_claim"]
    need=gross+d["buffer"]-eligible-d["firm_fg"]
    fg=lot(need,d["multiple"])
    check("gross, eligible, need, make, closing",(gross,eligible,need,fg,eligible+d["firm_fg"]+fg-gross),(115,30,70,80,20))
    factor=D(d["yield"])
    if not (0<factor<=1):
        raise ValueError("Invalid yield")
    for early,expected in [(True,(100,200,175,35,0)),(False,(150,300,275,35,20))]:
        firm=d["intermediate_ontime"] if early else 0
        demand=fg*d["intermediate_per_fg"]
        make=lot(demand-d["intermediate_stock"]-firm,d["intermediate_lot"])
        kg=make*D(d["net_kg_per_intermediate"])/factor
        supply=d["raw_stock"]+d["firm_raw"]
        buy=lot(kg+d["buffer_raw"]-supply,d["purchase_pack"])
        check("source schedule",(make,kg,buy,supply+buy-kg,make+firm+d["intermediate_stock"]-demand),expected)
    day=date.fromisoformat(d["needed"])
    remaining=d["business_days"]
    while remaining>0:
        day-=timedelta(days=1)
        if day.weekday()<5 and day.isoformat() not in d["nonworking_dates"]:
            remaining-=1
    check("purchase release",day.isoformat(),"2027-03-12")
    forecast=D(d["alpha"])*d["previous_actual"]+(1-D(d["alpha"]))*d["previous_forecast"]
    check("forecast",forecast,86)
    c=capacity
    intervals=set()
    for a,b in c["unavailable"]:
        if not (0<=a<b<=c["shift_minutes"]):
            raise ValueError("minute bounds")
        intervals.update(range(a,b))
    free=c["shift_minutes"]-len(intervals)
    workload=c["setup"]+expected_first_make(d,fg)*c["run_per_unit"]
    full=(free-c["setup"])//c["run_per_unit"]
    check("capacity",(free,workload,workload-free,full,(100-full)*c["run_per_unit"]),(360,430,70,82,72))
    check("OEE",D(c["ideal_minutes"])*c["good"]/free,D("0.675"))
    check("availability and quality",(D(c["runtime"])/free,D(c["good"])/c["pieces"]),(D(5)/6,D("0.9")))


def expected_first_make(d,fg):
    return lot(fg*d["intermediate_per_fg"]-d["intermediate_stock"]-d["intermediate_ontime"],d["intermediate_lot"])


def material(m):
    physical=m["initial"]-m["consumed_A"]
    a=m["reserved_A"]-m["consumed_A"]
    check("ownership",(m["attempt_B"]>m["reserved_B"],physical,a,physical-a-m["reserved_B"]),(True,16,6,0))
    check("still staged",m["staged"]-m["measured"]-m["returned"],5)
    results={}
    produced=0
    used=m["consumed_before"]
    issues=[]
    for event in m["declarations"]:
        key=event["event"]
        qty=event["quantity"]
        intent=(qty,event["snapshot"])
        if key in results:
            result="replayed" if results[key]==intent else "conflict"
        elif qty<=0:
            result="invalid"
        elif qty+produced>m["target"]:
            result="overrun"
        elif event["snapshot"]!=len(results)+1:
            result="stale"
        else:
            results[key]=intent
            produced+=qty
            delta=produced*m["component_per_good"]-used
            if delta<0:
                raise ValueError("overconsumption must be reviewed")
            used+=delta
            issues.append(delta)
            result="committed"
        check("declaration "+key,result,event["expected"])
    check("effects",(produced,used,issues,len(results)),(10,20,[3,12],2))
    check("productive time",m["minutes"]-m["pause"],75)
    check("loss",m["good"]+m["normal_loss"]+m["abnormal_loss"],m["equivalents"])
    check("rework",m["restored"]+m["scrap"],m["rework"])


def cents(n):
    return n.quantize(D("0.01"),rounding=ROUND_HALF_UP)


def order(c):
    estimate=c["rate"]*c["planned_material"]+D(c["planned_hours"])*c["hourly"]+c["overhead"]
    check("estimate",estimate,160)
    actual=made=sold=0
    for i,p in enumerate(c["periods"]):
        added=p["input"]*c["rate"]+p["labour"]+p["overhead"]
        actual+=added
        made+=p["output"]
        sold+=p["sold"]
        wip=actual-made*c["provisional"]
        check("order period",(added,made,sold,wip),[(96,4,3,32),(67,10,4,3)][i])
    held=(made-sold)*c["provisional"]
    expense=sold*c["provisional"]
    check("standard bridge",(held,expense,wip,held+expense+wip),(96,64,3,actual))
    for extra,expected in [(0,("97.80","65.20")),(c["late_charge"],("103.80","69.20"))]:
        inventory=held+cents(D(wip+extra)*(made-sold)/made)
        cost=actual+extra-inventory
        check("actual bridge",(inventory,cost),tuple(map(D,expected)))


def examples(s):
    schedule(s["demand"],s["capacity"])
    material(s["materials"])
    v=s["conversion"]
    check("basic conversions",(sum(v["inputs"])+v["charge"],v["second_base"]+v["second_charge"]),(15,112))
    o=s["outbound"]
    check("outside custody",o["consumed"]+o["returned"]+o["retained"],o["sent"])
    check("outside value",((o["consumed"]*o["unit_rate"]+o["service"])/D(o["output"]),o["retained"]*o["unit_rate"]),(25,20))
    i=s["inbound"]
    check("customer property",(i["received"]-i["consumed"]-i["returned"],i["company_material_value"],i["output"],i["service"]),(0,0,8,60))
    j=s["joint"]
    shares=list(map(D,j["shares"]))
    check("weight total",sum(shares),1)
    check("joint allocation",[j["recovery"]]+[cents((j["cost"]-j["recovery"])*v) for v in shares],[20,147,63])
    order(s["cost"])


if __name__=="__main__":
    registers()
    examples(data())
    print("PASS | 80 finished, 100 intermediate, buy 175 kg. Delayed receipt gives 150 and 275 kg.")
    print("PASS | First WIP 32. Actual 97.80 held plus 65.20 sold. Standard 96 plus 64 plus 3 variance.")
    print("PASS | Synthetic examples only. No application, device or database was exercised.")
