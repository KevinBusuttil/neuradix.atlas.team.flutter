"""Local reference checks for the fixed asset specification. Standard library only. No app, network or database."""
from collections import Counter, defaultdict
from decimal import Decimal as D, ROUND_HALF_UP
from pathlib import Path
import csv, json

HERE=Path(__file__).resolve().parent

def load():
    return json.loads((HERE/'ASSET_SCENARIOS.json').read_text(encoding='utf-8'))

def eq(label,a,b):
    if a!=b:
        raise ValueError(f"{label} got {a} expected {b}")

def read(n):
    with (HERE/f'ASSET_{n}.csv').open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f))

def registers():
    tests,findings,moves,owners=map(read,['ACCEPTANCE','FINDINGS','POSTING','WORKSTREAMS'])
    eq('counts',list(map(len,[tests,findings,moves,owners])),[60,28,28,47])
    cases={i['check']:i for i in tests}
    eq('sequence',list(cases),[f'FA{i:02}' for i in range(1,61)])
    eq('stages',Counter(i['stage'].split()[0] for i in tests),{'M3':57,'M4':3})
    eq('findings',Counter(x['code_evidence'] for x in findings),{'Conflict':6,'Partial':12,'Unproven':10})
    eq('coverage',{i for x in findings for i in x['checks'].split()},set(cases))
    eq('teams',{t['workstream'] for t in owners},set('ABCDE'))
    tasks={'#'+t['team_issue']:t for t in owners}
    eq('issues',set(tasks),{f'#{i}' for i in range(3,50)})
    eq('links',sum(bool(x['asset_checks']) for x in owners),37)
    for k,t in tasks.items():
        ids=[c for c,r in cases.items() if k in r['Team_issues'].split()]
        eq(k,t['asset_checks'].split(),ids)
        if t['state_at_review']=='closed':
            eq('closed',ids,[])
    for k,c in cases.items():
        tt=[tasks[x] for x in c['Team_issues'].split()]
        eq('task '+k,c['current_tasks'].split(),[r['task'] for r in tt])
        eq('lead '+k,c['lead_stream'],tt[0]['workstream'])
        eq('link '+k,c['lead_issue'],tt[0]['link'])
        eq('detail '+k,bool(c['procedure'] and c['expected']),True)
    for f in findings:
        eq('finding '+f['id'],set(f['Team_issues'].split()),{i for x in f['checks'].split() for i in cases[x]['Team_issues'].split()})
    for m in moves:
        eq('decision '+m['id'],m['Team_issues'],cases[m['check']]['Team_issues'])
    print('PASS | 28 findings, 60 checks, 28 posting decisions, 47 task references across five streams')

def money(x):
    return D(x).quantize(D('0.01'),rounding=ROUND_HALF_UP)

def schedule(basis,count):
    cumulative=[money(D(basis)*i/count) for i in range(count+1)]
    return [b-a for a,b in zip(cumulative,cumulative[1:])]

def examples(data):
    a=data['machine']
    gl=defaultdict(D)
    def post(label,**lines):
        eq(label,sum(lines.values()),0)
        for k,v in lines.items():
            gl[k]+=v
    def balance(*keys):
        return tuple(gl[k] for k in keys)
    def charge(k):
        cost,residual,life=a[k]
        return money(D(cost-residual)/life)
    def record(label):
        eq(label+' TB',sum(gl.values()),0)
        return balance('construction','plant','contra','charge','loss','gain','clearing')
    tax=D(a['tax'])
    stock=a['stock']
    post('opening',bank=a['opening_bank'],inventory=stock,equity=-a['opening_bank']-stock)
    post('receipt',construction=a['supplier'],accrual=-a['supplier'])
    for k,account in [('supplier','accrual'),('installation','construction')]:
        v=a[k]
        post(k,**{account:v},input_tax=v*tax,ap=-v*(1+tax))
    post('material',inventory=-stock,construction=stock)
    eq('January',balance('inventory','accrual','construction','input_tax','ap'),(0,0,12000,2200,-13200))
    base=a['main'][0]+a['old'][0]
    post('activate',plant=base,construction=-base)
    first,second=a['first_months'],a['last_months']
    eq('first component rates',(charge('main'),charge('old'),charge('replacement')),(140,100,100))
    for _ in range(first):
        value=charge('main')+charge('old')
        post('charge',charge=value,contra=-value)
    eq('March',record('March'),(0,12000,-480,480,0,0,0))
    eq('memorandum',(a['other_posts'],base-D(base)*first/a['other_life']),(False,11500))
    old=a['old'][0]
    accum=charge('old')*first
    post('remove part',plant=-old,contra=accum,loss=old-accum)
    new=a['replacement'][0]
    post('new part',plant=new,input_tax=new*tax,ap=-new*(1+tax))
    for _ in range(second):
        value=charge('main')+charge('replacement')
        post('charge',charge=value,contra=-value)
    eq('April',record('April'),(0,12600,-520,720,2800,0,0))
    other=D(a['main'][0])*(1-D(first+second)/a['other_life'])+D(new)*(1-D(second)/a['other_life'])
    eq('April other',other,D('11962.50'))
    sale=a['proceeds']
    post('invoice',ar=sale*(1+tax),clearing=-sale,output_tax=-sale*tax)
    carrying=gl['plant']+gl['contra']
    post('retire',plant=-gl['plant'],contra=-gl['contra'],clearing=sale,gain=carrying-sale)
    post('collect',bank=gl['ar'],ar=-gl['ar'])
    eq('May',record('May'),(0,0,0,720,2800,-420,0))
    eq('control balances',balance('bank','input_tax','ap','output_tax','ar'),(35000,2920,-17520,-2500,0))
    eq('net expense',sum(balance('loss','gain','charge')),3100)
    eq('balance sheet',sum(balance('bank','input_tax','output_tax')),35420)
    eq('closing trial',sum(v for v in gl.values() if v>0),41440)
    p=data['precision']
    for k,b,n in [('regular',900,7),('tiny',1,60)]:
        rows=schedule(*p[k])
        eq(k,(len(rows),sum(rows),min(rows)>=0),(n,b,True))
    b,n=p['tiny']
    eq('last-only defect',money(D(b)-money(D(b)/n)*(n-1)),D('-0.18'))
    pr=money(D(p['month_charge'])*(p['period_days']-p['start_day']+1)/p['period_days'])
    eq('split',(pr,pr*D(p['department_share'])),(150,90))
    count=p['bundled_units']
    cents,rem=divmod(p['supply_basis']*100,count)
    eq('shares',[cents+(i<rem) for i in range(count)],[33334,33333,33333])
    q=data['policy']
    eq('purchased cost',q['direct_net']*(1+D(q['tax'])*(1-D(q['recoverable']))),1050)
    eq('revised charge',D(9000-q['residual'])/q['future_months'],200)
    d=q['diminishing_start']*D(q['annual_rate'])
    eq('method',(d,(q['diminishing_start']-d)*D(q['annual_rate']),D(900)*q['meter_quantity']/q['expected_units']),(200,160,108))
    v=data['valuation']
    base,new,final=v['revalue']
    book,rec,ceiling=v['recover']
    eq('valuation',(new-base,new-final-(new-base),v['impair'][0]-v['impair'][1],min(rec,ceiling)-book,v['held'][0]-v['held'][1]),(2000,1000,2000,1800,500))
    basis=v['gross']-v['accumulated']
    share=D(v['portion'])
    eq('split or dispose',((basis-v['allowance'])*share,v['portion_proceeds']-basis*share,basis*(1-share)),(225,30,560))
    x=data['cross']
    remain=1-D(x['elapsed'])/x['months']
    eq('group',(x['buyer']*remain,x['seller']*remain,(x['buyer']-x['seller'])*(1-remain)),(800,640,40))
    r,s,t=map(D,x['rates'])
    eq('FX and absorption',(x['foreign']*r,x['foreign']*(s-r),x['foreign']*(t-s),x['charge']-x['absorbed']),(900,30,20,60))
    seen={};rights={};results=[]
    for action,key,period,version,amount in data['events']:
        intent=(period,version,amount)
        if action=='preview': result='preview'
        elif key in seen: result='replay' if seen[key]==intent else 'conflict'
        elif version!='rev1': result='stale'
        elif period in rights: result='duplicate'
        elif action=='fail': result='rollback'
        else:
            seen[key]=intent
            rights[period]=amount
            result='posted'
        results.append(result)
    eq('events',results,['preview','rollback','posted','replay','conflict','duplicate','stale','posted'])
    eq('charge once',sum(rights.values()),280)

if __name__=='__main__':
    registers()
    examples(load())
    print('PASS | March 11520, April 12080, May gain 420. Final debits and credits 41440 each.')
    print('PASS | Synthetic reference calculations and example event sequence only. No ERP execution.')
