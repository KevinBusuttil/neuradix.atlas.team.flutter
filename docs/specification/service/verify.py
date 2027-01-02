"""Independent examples, integrity and one SQLite race. Does not run Atlas."""
import csv, json, calendar, sqlite3, tempfile, threading, copy
from pathlib import Path
from datetime import datetime, date, timedelta, timezone
from zoneinfo import ZoneInfo
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
P=Path(__file__).resolve().parent

def require(test, label):
    if not test: raise ValueError(label)
def table(name):
    with open(P/(name+'.csv'),encoding='utf-8-sig',newline='') as f:
        rows=list(csv.DictReader(f))
    require(all(None not in row and None not in row.values() for row in rows),name)
    return rows

def registers():
    fs,cs,es,ts,ui,refs=map(table,['SERVICE_FINDINGS','SERVICE_ACCEPTANCE','SERVICE_EFFECTS','SERVICE_WORKSTREAMS','SERVICE_SCREENS','SOURCES'])
    for items,prefix,key,total in [(fs,'SF','Finding',28),(cs,'SV','Check',60),(es,'SE','Effect',24)]:
        require([i[key] for i in items]==[f'{prefix}{j:02}' for j in range(1,total+1)],prefix)
        require(all(i['Application_result']=='Pending' for i in items),'Original pending status')
    require(Counter(i['Source_assessment'] for i in fs)==Counter(Partial=9,Conflict=12,Unproven=7),'source assessment')
    require(Counter(i['Before_1_22_spec'] for i in fs)==Counter(Detailed=6,Partial=19,Gap=3),'spec assessment')
    sources={x['ID']:x for x in refs}
    require(len(sources)==len(refs) and all(t['URL'].startswith('https://') for t in refs),'evidence URLs')
    task={'#'+t['Issue']:t for t in ts}
    require(set(task)=={'#'+str(i) for i in range(3,50)},'47 issues')
    require({i for i,t in task.items() if t['Before_1_22_F22']=='Yes'}=={'#26','#32'},'prior F22')
    require(sum(t['Before_1_22_O10']=='Yes' for t in ts)==15,'prior O10')
    require({i for i,t in task.items() if t['State']=='closed'}=={'#3','#4','#5'},'closed')
    for f in fs:
        require(set(f['Sources'].split())<=set(sources),f['Finding']+' sources')
        require(f['Checks'].split()==[c['Check'] for c in cs if c['Finding']==f['Finding']] and len(f['Checks'].split())==2,'per finding')
    require({c['Stream'] for c in cs}==set('ABCDE'),'streams')
    xref=set()
    for i,c in enumerate(cs,1):
        ids=c['Issues'].split()
        require(len(set(ids))==len(ids) and all(task[x]['State']=='open' for x in ids),'active tasks')
        require([task[x]['Task'] for x in ids]==c['Tasks'].split(),'task mapping')
        require(all(task[x]['Task'].startswith(c['Gate']) for x in ids),'milestone alignment')
        require(c['Stream']==task[ids[0]]['Stream'] and c['Lead_issue']==task[ids[0]]['URL'],'lead')
        require(c['Gate']==('M3' if i<=57 else 'M4'),'stage')
        require('#37' in ids if i<=56 else ids[0]==['#38','#39','#45','#49'][i-57],'gate')
        require(c['Procedure'] and c['Expected'] and c['Screens'],'test body')
        xref.update(c['Existing_checks'].split())
        require(set(c['Screens'].split())<={s['Screen'] for s in ui},'screen link')
        require(c['Effects'].split()==[e['Effect'] for e in es if c['Check'] in e['Checks'].split()],'effects')
    require(len(xref)==72 and xref<=sources.keys(),'adjacent procedures')
    for row in es:
        require(row['Checks'] and set(row['Checks'].split())<={i['Check'] for i in cs[:56]},'pre-device controls')
    for row in ui:
        require(row['Service_checks'].split()==[c['Check'] for c in cs if row['Screen'] in c['Screens'].split()],'screens')
    for i,t in task.items():
        require(t['All_checks'].split()==[c['Check'] for c in cs if i in c['Issues'].split()],'assignments')
        require(t['Lead_checks'].split()==[c['Check'] for c in cs if i==c['Issues'].split()[0]],'leads')
    require(sum(bool(r['All_checks']) for r in ts)==42 and len(ui)==46,'coverage')
    print('28 findings | 57 M3 and 3 M4 checks | 24 effects | 42 of 47 tasks | 46 screen references | 72 related checks |',len(refs),'references')

def cross_checks():
    root = P.parent
    catalog = json.loads((root/'screens'/'SCREEN_CATALOG.json').read_text(encoding='utf-8'))
    ui = {s['id']: s for s in catalog['screens'] if s['edition']=='Team'}
    cs = table('SERVICE_ACCEPTANCE')
    require(len(ui)==80 and catalog['edition']=='1.20' and ui['O10']['scope']=='Core' and 'F22' in ui['O10']['requirements'], 'F22 edition')
    for key, screen in ui.items():
        required = [r['Check'] for r in cs if key in r['Screens'].split()]
        require(screen.get('service_checks',[])==required, key+' procedures')
    for row in table('SERVICE_SCREENS'):
        screen = ui[row['Screen']]
        require(screen['scope']==row['Current_scope'] and screen['title']==row['Title'] and screen['service_control'],row['Screen']+' catalogue')
    adjacent = set()
    for module in ('crm/CRM','assets/ASSET','projects/PROJECT','stock/STOCK','hr/HR','finance/FINANCE','production/PRODUCTION','retail/RETAIL','trading/TRADING','integrations/REST_MCP'):
        adjacent.update(next(iter(row.values())) for row in table('../'+module+'_ACCEPTANCE'))
    needed = {x for r in cs for x in r['Existing_checks'].split()}
    require(needed<=adjacent, 'missing related procedures '+str(needed-adjacent))
    baseline = (root.parent/'evolution'/'phase-0'/'TEAM_ACCEPTANCE_BASELINE.md').read_text(encoding='utf-8')
    for w in table('SERVICE_WORKSTREAMS'):
        section = baseline.split('id="task-'+w['Task'].lower()+'"',1)[1].split('</details>',1)[0]
        require(('Service · 1.22 · pending' in section)==bool(w['All_checks']), w['Task']+' assignment')
        if w['All_checks']:
            trace=next(line for line in section.splitlines() if line.startswith('**Requirements:**'))
            related = {s for r in cs if r['Check'] in w['All_checks'].split() for s in r['Screens'].split()}
            require(w['Title'] in section and 'F22' in trace and all('SCR-'+s in trace for s in related), w['Task']+' trace')
    print('Current screens, adjoining procedures and all task assignments agree.')

def repair(r):
    q=r['part_used']; h=r['hours']
    require(q>0 and h>0 and 0<=r['part_covered']<=q and 0<=r['hours_included']<=h,'measured usage')
    require(r['invoice_stock_qty']==0 and q<=r['opening_van_qty'],'one stock path')
    net=(q-r['part_covered'])*r['unit_sale']+(h-r['hours_included'])*r['hour_sale']+r['travel_fee']
    credit=r['price_credit_net']; pay=r['payment']
    require(0<=credit<=net,'credit')
    def tax(base):
        v=base*r['tax_percent']
        require(v%100==0,'fixture expects whole cents')
        return v//100
    parts=q*r['unit_cost']; wages=h*r['hour_cost']; travel=r['travel_cost']; later=r['late_cost']
    cost=parts+wages+travel
    balances=Counter()
    def entry(**v):
        require(sum(v.values())==0,'balancing')
        balances.update(v)
    entry(cost=parts,inventory=-parts)
    entry(cost=wages,labour_clear=-wages)
    entry(cost=travel,travel_clear=-travel)
    entry(ar=net+tax(net),sales=-net,vat=-tax(net))
    entry(ar=-credit-tax(credit),sales=credit,vat=tax(credit))
    require(0<=pay<=balances['ar'],'allocated payment')
    entry(ar=-pay,cash=pay)
    margin=-balances['sales']-balances['cost']
    entry(cost=later,source_adjustment=-later)
    actual=dict(net=net,tax=tax(net),gross=net+tax(net),stock_left=r['opening_van_qty']-q,cost=cost,credit_total=credit+tax(credit),posted_net=-balances['sales'],open=balances['ar'],before_late=margin,after_late=-balances['sales']-balances['cost'])
    require(r['expected']==actual and sum(balances.values())==0,'monetary or stock difference')
    return actual

def clocks(r):
    zone=ZoneInfo(r['timezone'])
    utc=lambda s:datetime.fromisoformat(s).replace(tzinfo=zone).astimezone(timezone.utc)
    local=lambda t:t.astimezone(zone).strftime('%Y-%m-%dT%H:%M')
    start,reply,end=map(utc,[r['received'],r['human'],r['resolved']])
    require(start<=reply<=end and start<=utc(r['auto'])<=reply,'event order')
    spans=[(utc(a),utc(b)) for a,b in r['pauses']]
    require(all(a<b for a,b in spans),'pause dates')
    t=start; used=[0,0]; stops=[reply,end]; targets=[r['response_target'],r['resolution_target']]
    due=[None,None]; observed=[None,None]; held=0; step=timedelta(minutes=1)
    while t<=end or None in due:
        require(t<start+timedelta(days=30),'invalid clock input')
        x=t.astimezone(zone)
        for i in range(2):
            if t==stops[i]:observed[i]=used[i]
        if x.weekday() in r['weekdays'] and x.date().isoformat() not in r['closed_dates'] and r['hours'][0]<=x.hour<r['hours'][1]:
            used[0]+=1
            if any(a<=t<b for a,b in spans) and held<r['pause_cap']:held+=1
            else:used[1]+=1
            for i in range(2):
                if targets[i]==used[i] and due[i] is None:due[i]=local(t+step)
        t+=step
    result=observed+due+[max(0,observed[1]-targets[1])]
    require(result==r['expected'],'clock result')
    return result

def capacity(r):
    def units(span):
        a,b=span;require(0<=a<b<=1440,'interval')
        return set(range(a,b))
    w=units(r['window'])
    lost=w & set().union(*(units(i) for i in r['planned']+r['failures']))
    available=len(w-lost); n=len(r['failures'])
    result=[len(lost),available,sum(len(units(i)) for i in r['failures'])/n if n else None,available/n if n else None]
    require(result==r['expected'],'downtime')
    return result

def plans(sample):
    x=sample['monthly']; start=date.fromisoformat(x['start'])
    for key in ['anchored','rolling']:
        out=[]; t=start
        while t<=date.fromisoformat(x['through']):
            out.append(str(t))
            y=t.year+t.month//12;m=t.month%12+1
            t=date(y,m,min(calendar.monthrange(y,m)[1],start.day if key=='anchored' else t.day))
        require(out==x[key],key+' day')
    m=sample['meter'];v=m['base']+m['current_raw']
    require(m['allowed_reset'] and m['current_raw']>=m['previous_raw']>=0,'unapproved meter')
    triggers={m['cycle'] for active in (True,v>=m['threshold'],True) if active}
    require([m['current_raw'],v,len(triggers)]==m['expected'] and v>=m['threshold'],'meter')
    a=sample['recovery']
    require(0<=a['collected']<=a['allowed']<=a['asked'] and [a['allowed']-a['collected'],a['asked']-a['allowed']]==a['expected'],'supplier')
    b=sample['billing'];free=b['approved']-b['posted']-b['held']
    require(free>=0 and [free,free>=b['attempt'],free+b['held']]==b['expected'],'billing balance')

def run(x):
    answer=[repair(x['repair']),clocks(x['clocks']),capacity(x['capacity'])]
    plans(x);return answer
def concurrency():
    # A minimal, serialised SQLite model. No PostgreSQL or application semantics are asserted.
    with tempfile.TemporaryDirectory() as tmp:
        db=Path(tmp)/'proof.sqlite'
        conn=sqlite3.connect(db)
        conn.executescript('''CREATE TABLE work(scope TEXT, intent TEXT, job TEXT, UNIQUE(scope,intent));
            CREATE TABLE receipt(scope TEXT, key TEXT, intent TEXT, job TEXT, UNIQUE(scope,key));
            CREATE TABLE event(scope TEXT, job TEXT, UNIQUE(scope,job));''')
        def submit(scope,key,intent,gate=None,fail=False):
            con=sqlite3.connect(db,timeout=10)
            try:
                if gate:gate.wait(timeout=10)
                with con:
                    con.execute('BEGIN IMMEDIATE')
                    prev=con.execute('SELECT intent, job FROM receipt WHERE scope=? AND key=?',(scope,key)).fetchone()
                    if prev:
                        require(prev[0]==intent,'changed intent')
                        return prev[1]
                    con.execute('INSERT OR IGNORE INTO work VALUES(?,?,?)',(scope,intent,'work-'+key))
                    job=con.execute('SELECT job FROM work WHERE scope=? AND intent=?',(scope,intent)).fetchone()[0]
                    if fail: raise RuntimeError('interrupted')
                    con.execute('INSERT OR IGNORE INTO event VALUES(?,?)',(scope,job))
                    con.execute('INSERT INTO receipt VALUES(?,?,?,?)',(scope,key,intent,job))
                    return job
            finally:con.close()
        def counts():return [conn.execute('SELECT count(*) FROM '+t).fetchone()[0] for t in ['work','event','receipt']]
        try:submit('A','K1','intent1',fail=True)
        except RuntimeError as err:require(str(err)=='interrupted','fault')
        require(counts()==[0,0,0],'rollback')
        gate=threading.Barrier(2)
        with ThreadPoolExecutor(max_workers=2) as pool:
            jobs=[pool.submit(submit,'A',key,'intent1',gate) for key in ['K1','K2']]
            hits=[t.result() for t in jobs]
        require(hits[0]==hits[1]==submit('A','K1','intent1') and counts()==[1,1,2],'replay')
        try:submit('A','K1','other')
        except ValueError as err:require(str(err)=='changed intent','unexpected validation')
        else:raise ValueError('key reuse accepted')
        submit('B','K1','intent1')
        require(counts()==[2,2,3],'scope')
        conn.close()
    print('SQLite model | rollback, two concurrent keys, one outcome, lost reply, changed intent and second scope passed')

if __name__=='__main__':
    registers()
    cross_checks()
    data=json.loads((P/'SERVICE_EXAMPLES.json').read_text())
    values=run(data)
    print('Repair in cents and units',values[0])
    print('Business time, local deadlines, breach',values[1])
    print('Union downtime, available, mean restoration, operating per failure',values[2])
    print('Plan anchors, usage, recovery and billing capacity passed')
    require(capacity(dict(window=[0,480],planned=[],failures=[],expected=[0,480,None,None]))[-1] is None,'empty sample')
    bad=[('repair','part_used',0),('repair','part_covered',3),('repair','invoice_stock_qty',2),('repair','hours_included',4),('repair','payment',9900),('repair','late_cost',0),('repair','price_credit_net',9100),('clocks','human',data['clocks']['auto']),('clocks','pause_cap',30),('clocks','closed_dates',['2027-01-11']),('capacity','planned',[[0,120]]),('monthly','anchored',data['monthly']['rolling']),('meter','current_raw',-1),('meter','allowed_reset',False),('recovery','collected',1900),('billing','held',7)]
    for section,key,wrong in bad:
        sample=copy.deepcopy(data);sample[section][key]=wrong
        try:run(sample)
        except ValueError:continue
        raise ValueError('invalid fixture accepted '+key)
    print(len(bad),'altered examples rejected')
    concurrency()
    print('PASS | Independent reference checks only. All Atlas application and release results remain pending.')
