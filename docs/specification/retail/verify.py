"""Independent retail checks for a design review. No Atlas connection or external effects."""
import csv
import json
import sqlite3
from collections import Counter
from copy import deepcopy
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

HERE = Path(__file__).resolve().parent

class Mismatch(ValueError):
    pass

def eq(actual, expected, label):
    if actual != expected:
        raise Mismatch(f"{label} got {actual!r}, expected {expected!r}")

def rounded(numerator, divisor):
    return int((Decimal(numerator) / Decimal(divisor)).quantize(Decimal(1), rounding=ROUND_HALF_UP))

def data():
    return json.loads((HERE / "RETAIL_SCENARIOS.json").read_text(encoding="utf-8"))

def register():
    def read(name):
        with (HERE / f"RETAIL_{name}.csv").open(encoding="utf-8-sig", newline="") as src:
            return list(csv.DictReader(src))
    tests, findings, posts, work = map(read, ["ACCEPTANCE","FINDINGS","POSTING","WORKSTREAMS"])
    keys = [f"RT{i:02}" for i in range(1,61)]
    eq([t["check"] for t in tests], keys, "test identifiers")
    eq([t["id"] for t in posts], [f"RV{i:02}" for i in range(1,33)], "postings")
    eq(Counter(x["code_evidence"] for x in findings), Counter(Conflict=9,Partial=10,Unproven=9), "review")
    eq({x["workstream"] for x in work}, set("ABCDE"), "streams")
    eq(len(work),47,"existing tasks")
    eq({int(w["team_issue"]) for w in work if w["retail_checks"]},set(range(6,50)),"mapped tasks")
    by_issue = {"#"+w["team_issue"]:w for w in work}
    for t in tests:
        group = [by_issue[i] for i in t["Team_issues"].split()]
        eq(t["current_tasks"].split(),[w["task"] for w in group],t["check"])
        eq(t["lead_stream"],group[0]["workstream"],"lead")
        eq(t["lead_issue"],group[0]["link"],"link")
        eq(bool(t["procedure"] and t["expected"] and t["screens"]), True, "procedure")
    for number,w in by_issue.items():
        eq(w["retail_checks"].split(), [t["check"] for t in tests if number in t["Team_issues"].split()], number)
    eq([r["check"] for r in tests if r["stage"].startswith("M3")],keys[:57],"M3")
    eq([r["check"] for r in tests if r["stage"].startswith("M4")],keys[57:],"M4")
    eq(set(c for f in findings for c in f["checks"].split()),set(keys),"findings coverage")
    for p in posts:
        eq(p["Team_issues"],tests[keys.index(p["check"])]["Team_issues"],p["id"])
    print("28 findings, 60 checks, 32 posting decisions, 47 existing tasks, 44 mapped across five streams.")

def post(book, **entries):
    eq(sum(entries.values()),0,"unbalanced journal")
    book.update(entries)

def trial(book, expected, label):
    eq(sum(v for v in book.values() if v>0),expected,label+" debits")
    eq(sum(-v for v in book.values() if v<0),expected,label+" credits")

def first_day(s):
    book = Counter()
    post(book,drawer=s["drawer"],safe=s["safe"],stock=s["inventory_units"]*s["unit_cost"],capital=-21000)
    eq((book["drawer"],book["safe"],book["stock"]),(10000,5000,6000),"opening")
    gross=s["sold"]*s["unit_price_inclusive"]
    tax=rounded(gross*s["tax_bps"],10000+s["tax_bps"])
    net=gross-tax
    wrong=gross+rounded(gross*s["tax_bps"],10000)
    eq((gross,tax,net,wrong),(2360,360,2000,2785),"inclusive quote and exclusive-preview risk")
    eq(s["sold"]*s["unit_price_exclusive"],net,"exclusive equivalent")
    card=s["captured_card"]
    presented=s["cash_presented"]
    change=presented+card-gross
    eq(0<=change<=presented,True,"cash funds change")
    eq((change,presented-change,card),(140,860,1500),"split tender")
    post(book,drawer=presented-change,card=card,sales=-net,tax=-tax)
    cost=s["sold"]*s["unit_cost"]
    post(book,cost=cost,stock=-cost)
    eq((s["inventory_units"]-s["sold"],cost,book["stock"],book["drawer"]),(8,1200,4800,10860),"issue")
    eq((s["drawer"]+presented)-book["drawer"],140,"cash overstatement without change")
    post(book,drawer=s["top_up"],safe=-s["top_up"])
    post(book,drawer=-s["sealed_drop"],transit=s["sealed_drop"])
    eq(book["transit"],5000,"cash transit")
    post(book,safe=s["received_drop"],transit=-s["received_drop"])
    post(book,drawer=-s["paid_out"],expense=s["paid_out"])
    short=book["drawer"]-s["count"]
    eq((book["drawer"],book["safe"],book["transit"],short),(7360,8000,0,60),"count")
    post(book,drawer=-short,shortage=short)
    eq((book["drawer"],book["expense"],book["card"]),(7300,500,1500),"approved close")
    trial(book,23360,"before payout")
    return book

def payout(book,s):
    post(book,bank=s["settled"],fee=s["fee"],card=-s["captured_card"])
    eq((book["bank"],book["fee"],book["card"]),(1455,45,0),"payout")
    trial(book,23360,"after payout")
    eq(-book["sales"]-book["cost"],800,"day one gross profit")

def day_two(book,s):
    value=s["unit_price_inclusive"]*s["returned"]
    vat=rounded(value*s["tax_bps"],10000+s["tax_bps"])
    eq((value,vat),(1180,180),"return")
    cost=s["returned"]*s["unit_cost"]
    post(book,sales=value-vat,tax=vat,refund=-value)
    post(book,stock=cost,cost=-cost)
    post(book,refund=value,card=-value)
    post(book,card=s["refund_debit"],bank=-s["refund_debit"])
    eq((book["card"],book["refund"],book["stock"],book["bank"]),(0,0,5400,275),"after reimbursement")
    eq((s["sold"]-s["returned"],s["captured_card"]-value),(1,320),"residual rights")
    eq(-book["sales"]-book["cost"],400,"cumulative gross profit")
    eq(-sum(book[k] for k in ("sales","cost","shortage","fee","expense")),-205,"example result")
    trial(book,22180,"day two closing")

def worked(d):
    s=d["shift"]
    book=first_day(s)
    opening=Counter(drawer=7300,safe=8000,card=1500,stock=4800,capital=-21000,expense=500,shortage=60,sales=-2000,tax=-360,cost=1200)
    eq(+opening,+book,"opening debits")
    eq(-opening,-book,"opening credits")
    for x in (book,opening):
        payout(x,s)
        day_two(x,s)
    eq(+book,+opening,"opening versus history")
    eq(-book,-opening,"opening versus history")
    a=d["side_cases"]
    extra=a["second_inclusive"]
    tax=rounded(extra*a["second_bps"],10000+a["second_bps"])
    eq((1180+extra+a["zero_rated"],180+tax),(2630,230),"mixed rates")
    eq(rounded(a["list_price"]*(10000-a["first_discount_bps"]),10000),9000,"first discount")
    eq(rounded(9000*(10000-a["second_discount_bps"]),10000),8550,"second discount")
    q,r=divmod(a["basket_discount"],a["lines"])
    eq([q+int(i<r) for i in range(a["lines"])],[34,33,33],"stable line allocation")
    balance=a["voucher"]-a["redeem"]
    eq((balance,balance-a["overclaim"]),(2000,-500),"value refusal")
    eq(a["credit"]-a["credit_used"],500,"credit")
    deferred=rounded(a["reward_price"]*a["standalone_reward"],a["standalone_goods"]+a["standalone_reward"])
    eq((a["reward_price"]-deferred,deferred,rounded(deferred*a["redeemed_bps"],10000)),(9000,1000,500),"reward")
    eq(a["exchange_gross"]-1180,236,"exchange")
    eq(a["offline_units"]-a["till_a"]-a["till_b"],-1,"offline exception")
    eq((a["container_count"]*a["container_deposit"],(a["container_count"]-a["returned_containers"])*a["container_deposit"]),(600,200),"deposits")
    eq(a["max_units"]-a["usable"]-a["inbound"],7,"reorder")
    eq(rounded(2000*a["commission_bps"],10000),100,"commission")
    eq(a["return_cost"]+a["landed_share"],850,"linked cost")
    eq(rounded(a["grams"]*a["price_per_kg"],1000),1000,"weight")
    rec=d["receipt"]
    eq(rec["lines"][0]["qty"],s["sold"],"quantity")
    eq(rec["lines"][0]["amount"],2360,"amount")
    eq((rec["methods"][0]["presented"],rec["methods"][0]["change"],rec["methods"][1]["confirmed"]),(1000,140,1500),"receipt")
    eq(rec["receipt_id"],f'{rec["series"]}-{rec["epoch"]}-{rec["sequence"]:06}',"series")
    eq(rec["quote_revision"],5,"quote")

def replay_model(receipt):
    """Serial in-memory reference model, not an implementation of the Atlas APIs."""
    db=sqlite3.connect(":memory:")
    db.executescript("""
    CREATE TABLE issued(company TEXT,receipt TEXT,op TEXT,content TEXT,
       PRIMARY KEY(company,receipt), UNIQUE(company,op));
    CREATE TABLE effect(company TEXT,receipt TEXT,kind TEXT,
       PRIMARY KEY(company,receipt,kind));
    CREATE TABLE rights(k TEXT PRIMARY KEY,amount INTEGER CHECK(amount>=0));
    INSERT INTO rights VALUES ('returnable',2),('refund',1500),('voucher',5000);
    """)
    def submit(r,stop=False):
        encoded=json.dumps(r,sort_keys=True)
        args=r["company"],r["receipt_id"],r["operation"]
        with db:
            prior=db.execute("select content from issued where company=? and (receipt=? or op=?)",args).fetchall()
            if prior:return "replay" if prior==[(encoded,)] else "hold"
            db.execute("insert into issued values(?,?,?,?)",(*args,encoded))
            for kind in ("stock","cash","card","sale","tax","dispatch-request"):
                db.execute("insert into effect values(?,?,?)",(*args[:2],kind))
                if kind=="cash" and stop:raise RuntimeError("interrupted")
            return "issued"
    try:submit(receipt,True)
    except RuntimeError as err:eq(str(err),"interrupted","fault point")
    eq(db.execute("select count(*) from effect").fetchone()[0],0,"atomic failure")
    eq(submit(receipt),"issued","first issue")
    eq(submit(receipt),"replay","lost reply")
    changed=deepcopy(receipt)
    changed["methods"][0]["change"]+=1
    changed["methods"][1]["confirmed"]+=1
    eq(submit(changed),"hold","changed split with same gross")
    eq(submit(dict(receipt,operation="other")),"hold","different command key")
    eq(db.execute("select count(*) from effect").fetchone()[0],6,"one set")
    eq(submit(dict(receipt,company="CO-B")),"issued","separate namespace")
    def take(*shares):
        try:
            with db:
                for key,amount in shares:
                    if amount<=0 or db.execute("update rights set amount=amount-? where k=? and amount>=?",(amount,key,amount)).rowcount!=1:
                        raise Mismatch(key)
            return True
        except Mismatch:return False
    eq(take(("returnable",1),("refund",1180)),True,"first return")
    eq(take(("returnable",1),("refund",1180)),False,"insufficient original card share")
    eq(take(("returnable",2)),False,"excess units")
    eq(take(("voucher",3000)),True,"spend")
    eq(take(("voucher",2500)),False,"excess spend")
    eq(dict(db.execute("select * from rights")),dict(returnable=1,refund=320,voucher=2000),"remaining")
    db.close()

if __name__=="__main__":
    register()
    d=data()
    worked(d)
    replay_model(d["receipt"])
    print("PASS | EUR 23.60 due, 8.60 drawer, 15.00 card, 1.40 change. Count 73.00, shortage 0.60.")
    print("PASS | Trial balance 233.60 and 221.80 per side. Two-day ledger, synthetic continuity and side cases.")
    print("PASS | Serial SQLite rollback, retry, conflict and remaining rights. No Atlas, network, concurrency, device or provider execution.")
