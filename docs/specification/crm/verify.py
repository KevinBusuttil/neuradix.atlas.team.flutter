"""Independent review consistency and example checks only. Python 3.10+ and IANA zone data."""
from pathlib import Path
from collections import Counter
import csv, json, re, copy
from decimal import Decimal as D, ROUND_HALF_UP
from datetime import datetime, timedelta, timezone
from zoneinfo import ZoneInfo
B = Path(__file__).resolve().parent
def table(name):
    with (B / (name+'.csv')).open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f))

def require(cond, label):
    if not cond:
        raise ValueError(label)
def money(x):
    return str(x.quantize(D('0.01'),rounding=ROUND_HALF_UP))
def index(rows,key):
    result={x[key]:x for x in rows}
    require(len(rows)==len(result),'duplicate '+key)
    return result

def review_tables():
    src=index(table('SOURCES'),'ID')
    fs=index(table('CRM_FINDINGS'),'Finding')
    cs=index(table('CRM_ACCEPTANCE'),'Check')
    tasks=index(table('CRM_WORKSTREAMS'),'Issue')
    coverage=index(table('CRM_COVERAGE'),'Register_line')
    require(set(fs)=={f'CF{i:02}' for i in range(1,29)},'findings')
    require(set(cs)=={f'CR{i:02}' for i in range(1,61)},'checks')
    require(set(tasks)=={str(i) for i in range(3,50)},'tasks')
    require(set(x['Stream'] for x in tasks.values())==set('ABCDE'),'streams')
    require(len([x for x in tasks.values() if x['Before_1_21_F04']=='Yes'])==15,'F04')
    require(sum(x['State']=='open' for x in tasks.values())==44,'open')
    require(set(coverage)=={str(i) for i in range(2,61)},'coverage rows')
    require(Counter(x['Area'] for x in coverage.values())=={'selling':35,'crm':24},'coverage')
    require(Counter(x['Original_case'] for x in coverage.values() if x['Area']=='crm')==
            {'SP04':14,'SP05':7,'SP02':1,'SP06':1,'SP14':1},'prior links')
    for f,r in fs.items():
        require(set(r['Sources'].split()) <= set(src) and r['Sources'], f+' references')
        require(r['Checks'].split()==[k for k,x in cs.items() if x['Finding']==f],f+' links')
        require(r['Application_result']=='Pending execution',f+' result')
    for k,r in cs.items():
        ids=[t[1:] for t in r['Team_issues'].split()]
        require(len(set(ids))==len(ids) and all(tasks[n]['State']=='open' for n in ids), k+' issues')
        require([tasks[n]['Task'] for n in ids]==r['Tasks'].split(),k+' routing')
        t=tasks[ids[0]]
        require(r['Lead_issue']==t['URL'] and r['Stream']==t['Stream'] and k in t['Lead_checks'].split(), k+' owner')
        require(r['Stage']==('M3' if int(k[2:])<=57 else 'M4')==t['Task'][:2],k+' stage')
        require(r['Procedure'] and r['Expected'] and r['Application_result']=='Pending execution' and not r['Actual'], k+' evidence')
    for r in coverage.values():
        require(r['CRM_checks'] and set(r['CRM_checks'].split())<=set(cs),'coverage links')
        require(r['Review_result']=='Pending execution','reference result')
    effects=index(table('CRM_EFFECTS'),'ID')
    require(len(effects)==20,'effect count')
    for r in effects.values():
        require(set(r['Checks'].split())<=set(cs) and r['Application_result']=='Pending execution','effect mapping')
    require(sum(c['Lead_issue'].endswith('/11') for c in cs.values())==22,'lead task')
    print('20 CRM events and financial boundaries cross-checked')
    for x in src.values():
        require(x['URL'].startswith('https://'),x['ID'])
        if x['Git_blob']:
            require(re.fullmatch('[a-f0-9]{40}',x['Git_blob']) and '/blob/'+x['Revision_or_issue_update']+'/' in x['URL'],x['ID'])
    print('28 findings | 60 required checks | 47 tasks | 24 CRM and 35 selling links |',len(src),'sources')
    print('Source assessment',dict(Counter(f['Source_assessment'] for f in fs.values())))
    print('Pre-1.21 specification',dict(Counter(f['Before_1_21_spec'] for f in fs.values())))

def forecast(d):
    chosen=set()
    gross=weighted=D(0)
    active={n['id'] for n in d['needs'] if n['status']=='open'}
    for n in d['needs']:
        if n['status']!='open' or not n['selected']:
            continue
        require(n['id'] not in chosen,'duplicate option')
        chosen.add(n['id'])
        p=D(n['probability'])
        require(0<=p<=100,'probability')
        require(n['currency'] in d['rates'],'missing rate')
        rate=D(d['rates'][n['currency']])
        require(rate>0,'nonpositive rate')
        value=D(n['value'])*rate
        gross+=value
        weighted+=value*p/100
    require(active==chosen,'missing basis')
    return [money(gross),money(weighted)]

def allocate(v,shares):
    factors=list(map(D,shares))
    require(all(x>=0 for x in factors) and sum(factors)==1,'invalid allocation')
    # Fixture values divide exactly at cent precision.
    parts=[money(v*x) for x in factors]
    require(sum(map(D,parts))==v,'rounding residual')
    return parts

class Offer:
    """Small sequential oracle. It does not simulate locking or run any Atlas code."""
    def __init__(self, total):
        self.total=D(total)
        self.accepted=D(0)
        self.orders={}
        self.status='issued'
    def decide(self,amount):
        require(self.status=='issued','not current issued offer')
        require(0<D(amount)<=self.total,'decision quantity')
        self.accepted=D(amount)
        self.status='decided'
    def convert(self, intent, qty):
        q=D(qty)
        if intent in self.orders:
            require(self.orders[intent]==q,'changed intent')
            return intent
        require(0<q<=self.accepted-sum(self.orders.values()),'no accepted capacity')
        self.orders[intent]=q
        return intent
    def totals(self):
        ordered=sum(self.orders.values(),D(0))
        return list(map(str,[ordered,self.accepted-ordered,self.total-self.accepted]))

def clock(d):
    zone=ZoneInfo(d['zone'])
    def instant(s):
        return datetime.fromisoformat(s).replace(tzinfo=zone).astimezone(timezone.utc)
    start=instant(d['start'])
    first=min(instant(t) for kind,t in d['events'] if kind=='human')
    end=min(instant(t) for kind,t in d['events'] if kind=='qualified')
    def minutes(to):
        t=start
        count=0
        while t<to:
            local=t.astimezone(zone)
            if local.weekday()<5 and d['clock'][0]<=local.hour<d['clock'][1]:
                count+=1
            t+=timedelta(minutes=1)
        return count
    return [minutes(first), minutes(end)], int((end-start).total_seconds()//60)

def examples():
    x=json.loads((B/'CRM_EXAMPLE.json').read_text())
    bad=[]
    def reject(f,why):
        try:
            f()
        except ValueError as e:
            require(str(e)==why,'unexpected reason '+str(e))
            bad.append(why)
        else:
            raise ValueError('unexpected acceptance '+why)
    f=x['forecast']
    require(forecast(f)==f['expected'],'forecast')
    for variant,reason in [('two','duplicate option'),('none','missing basis'),('fx','missing rate'),('rate','nonpositive rate'),('prob','probability')]:
        v=copy.deepcopy(f)
        if variant=='two':v['needs'][1]['selected']=True
        if variant=='none':v['needs'][0]['selected']=False
        if variant=='fx':del v['rates']['USD']
        if variant=='rate':v['rates']['USD']='0'
        if variant=='prob':v['needs'][0]['probability']='101'
        reject(lambda:forecast(v),reason)
    q=x['offer']
    o=Offer(q['issued'])
    for state in ['draft','expired','superseded','withdrawn']:
        o.status=state
        reject(lambda:o.decide('6'),'not current issued offer')
    o.status='issued'
    reject(lambda:o.decide('11'),'decision quantity')
    o.decide(q['accepted'])
    o.convert('A',q['order'])
    o.convert('A',q['retry'])
    reject(lambda:o.convert('B',q['excess']),'no accepted capacity')
    reject(lambda:o.convert('A','2'),'changed intent')
    require(o.totals()==q['expected'] and len(o.orders)==1,'order split')
    c=x['campaign']
    sale,credit=D(c['invoiced']),D(c['credit'])
    amounts=allocate(sale-credit,c['shares'])
    reject(lambda:allocate(sale,['0.8','0.3']),'invalid allocation')
    ratios=[money(D(a)/D(b)) if D(b)>0 else None for a,b in zip(amounts,c['costs'])]
    allowed=sorted((set(c['audience']) & set(c['authority']))-set(c['objected']))
    require(amounts==c['expected'] and ratios==c['expected_multiples'] and allowed==c['expected_handoffs'],'campaign')
    r=x['commission']
    for label,basis in [('earned',sale),('reversal',credit),('net',sale-credit)]:
        require(allocate(basis*D(r['rate']),r['split'])==r[label],label)
    d=x['response']
    times=clock(d)
    require(times==(d['expected_working_minutes'],d['expected_elapsed_to_qualification']),'clocks')
    h=x['credit']
    exposure=D(h['already_exposed'])+D(h['proposed'])
    require(str(exposure)==h['expected_exposure'] and (exposure>D(h['limit']))==h['expected_hold'],'exposure')
    print('Gross and weighted EUR',forecast(f),'| order / accepted remaining / undecided',o.totals())
    print('Attributed net EUR', amounts,'| revenue / cost',ratios,'| eligible',allowed)
    print('Net commission EUR',r['net'],'| working minutes',times[0],'| exposure EUR',exposure)
    print('Expected negative examples rejected',len(bad))
def cross_checks():
    """Check links in both directions. Never turn a design check into acceptance."""
    rows = table('CRM_ACCEPTANCE')
    work = table('CRM_WORKSTREAMS')
    cases = index(rows, 'Check')
    for w in work:
        expected = [r['Check'] for r in rows if '#' + w['Issue'] in r['Team_issues'].split()]
        if w['Issue'] in ('37', '38'):
            expected = sorted(set(expected + [r['Check'] for r in rows[:56]]))
        require(w['All_checks'].split() == expected, w['Task'] + ' support')
        require(w['Lead_checks'].split() == [r['Check'] for r in rows if w['URL'] == r['Lead_issue']], w['Task'] + ' lead')
    require(sum(bool(r['All_checks']) for r in work) == 36, 'execution task count')
    require(Counter(r['Stream'] for r in rows) == dict(A=17, B=1, C=25, D=9, E=8), 'five leads')
    require({x for r in table('CRM_FINDINGS') for x in r['Checks'].split()} ==
            {r['Check'] for r in rows[:56]}, 'integrated evidence')
    require(all(r['Candidate_result'] == 'Pending execution' for r in table('CRM_COVERAGE')), 'initial coverage')
    base = B.parent
    catalog = json.loads((base/'screens'/'SCREEN_CATALOG.json').read_text(encoding='utf-8'))
    ui = {s['id']: s for s in catalog['screens'] if s['edition'] == 'Team'}
    for s, screen in ui.items():
        require([r['Check'] for r in rows if s in r['Screens'].split()] == screen.get('crm_checks', []), s + ' checks')
    trade = {x['check'] for x in table('../trading/TRADING_ACCEPTANCE')}
    for k, r in cases.items():
        require(set(r['Screens'].split()) <= set(ui), k + ' screen')
        require(set(r['Existing_cases'].split()) <= trade, k + ' trading')
    register = (base.parent/'evolution'/'phase-0'/'TEAM_ACCEPTANCE_BASELINE.md').read_text(encoding='utf-8')
    for w in work:
        body = register.split('id="task-' + w['Task'].lower() + '"', 1)[1].split('</details>', 1)[0]
        if w['All_checks']:
            require('CRM · 1.21 · pending' in body and 'F04' in body and w['Title'] in body, w['Task'] + ' baseline')
    print('CRM scope, native screens, trading references and gate assignments agree.')


if __name__=='__main__':
    review_tables()
    cross_checks()
    examples()
    print('CRM contracts and examples passed. No Atlas application checks executed.')
