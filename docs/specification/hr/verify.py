"""Reference checks for one illustrative March and related controls. No production calculation or connectivity."""
from pathlib import Path
import calendar, csv, json, sqlite3, copy, datetime
from collections import defaultdict, Counter
from fractions import Fraction
from decimal import Decimal
P=Path(__file__).parent

def eq(a,b,what):
    if a!=b: raise ValueError(f"{what}: received {a}, expected {b}")

def read(n):
    with (P/(n+'.csv')).open(encoding='utf-8-sig',newline='') as f:
        rows=list(csv.DictReader(f))
    if any(None in x or None in x.values() for x in rows):raise ValueError(n+' column shape')
    return rows

def links():
    checks,finds,posting,tasks,sources=map(read,['HR_ACCEPTANCE','HR_FINDINGS','HR_POSTING','HR_WORKSTREAMS','SOURCES'])
    for prefix,n,items in [('HP',60,checks),('HV',32,posting),('FND',28,finds)]:
        eq([r['ID'] for r in items],[f'{prefix}{i:02}' for i in range(1,n+1)],prefix)
        eq({r['Application_status'] for r in items},{'Pending execution'},prefix+' initial status')
    eq(Counter(x['Review_status'] for x in finds),Counter({'Gap':13,'Partial':8,'Conflict':4,'Specified slice':3}),'findings')
    src={x['ID'] for x in sources}
    for r in finds:
        eq(set(r['Source_IDs'].split())-src,set(),'sources')
        eq(r['Procedures'].split(),[c['ID'] for c in checks if r['ID'] in c['Findings'].split()],'finding')
    by={'#'+t['Issue']:t for t in tasks}
    eq(set(by),{'#'+str(i) for i in range(3,50)},'complete task list')
    eq([t['Issue'] for t in tasks if t['Before_1_20_F27']=='Yes'],['6','32','33','34','41'],'existing owners')
    eq(sum(bool(t['All_checks']) for t in tasks),39,'mapped tasks')
    eq({c['Stream'] for c in checks},set('ABCDE'),'streams')
    for i,c in enumerate(checks,1):
        eq(c['Milestone'],'M3' if i<=57 else 'M4','stage')
        team=[by[k] for k in c['Issues'].split()]
        eq({x['State'] for x in team},{'open'},'open assignments')
        eq([c['Lead_task'],c['Stream'],c['Lead_issue']],[team[0][q] for q in ['Task','Stream','URL']],'lead')
        eq(team[0]['Task'][:2],c['Milestone'],'lead stage')
    for k,t in by.items():
        eq(t['All_checks'].split(),[c['ID'] for c in checks if k in c['Issues'].split()],'task mapping')
        eq(t['Lead_checks'].split(),[c['ID'] for c in checks if k==c['Issues'].split()[0]],'lead mapping')
    eq(set(x['Check'] for x in posting)-set(c['ID'] for c in checks),set(),'posting checks')

    eq(len(tasks),47,'unique execution tasks')
    eq(len(src),len(sources),'distinct source identities')
    eq(sum(row['State']=='closed' for row in tasks),3,'prior closed scope')
    eq({row['Task'] for row in tasks},{f'M3-T{x:02}' for x in range(1,37)} | {f'M4-T{x:02}' for x in range(1,12)},'task identities')
    screen_dir=P.parent/'screens'
    catalogue=json.loads((screen_dir/'SCREEN_CATALOG.json').read_text(encoding='utf-8'))
    with (screen_dir/'SCREEN_REGISTER.csv').open(encoding='utf-8-sig',newline='') as f:
        register=list(csv.DictReader(f))
    screens={s['id']:s for s in catalogue['screens']}
    eq((len(screens),catalogue['screen_count'],catalogue['edition']),(90,90,'1.18'),'edition')
    eq([s['screen_id'] for s in register],['SCR-'+s for s in screens],'register')
    eq(Counter(s['edition'] for s in screens.values()),Counter(Team=80,Solo=10),'edition totals')
    eq({x['ID'] for x in finds},{k for c in checks for k in c['Findings'].split()},'all findings')
    eq({p['ID'] for p in posting},{p for c in checks[:55] for p in c['Posting_decisions'].split()},'all postings')
    for c in checks:
        eq(set(c['Screens'].split())-set(screens),set(),c['ID']+' screens')
        for s in c['Screens'].split():
            if c['ID'] not in screens[s]['hr_checks']:raise ValueError('missing check '+s+' '+c['ID'])
    for p in posting:
        c=checks[int(p['Check'][2:])-1]
        if p['ID'] not in c['Posting_decisions'].split():raise ValueError('posting link '+p['ID'])
    for i in range(1,9):
        sid=f'H{i:02}'
        eq(screens[sid]['hr_checks'],[c['ID'] for c in checks if sid in c['Screens'].split()],sid)
        if not (screen_dir/'wireframes'/(sid+'.svg')).is_file():raise ValueError('missing design '+sid)

def cash(v):return f'{Decimal(v)/100:,.2f}'

def model(x):
    # This fixture deliberately fixes residency, eligibility, monthly pay group and exact-cent results.
    # It does not choose an FS4, determine a WRO, price a benefit or decide legal applicability.
    eq((x['year'],x['month'],x['birth_year'],x['periods'],x['elapsed']),(2027,3,1990,12,3),'fixture')
    eq((x['basic'],x['allowance'],x['commission']),(260000,12116,7884),'approved inputs')
    gross=x['basic']+x['allowance']+x['commission']
    annual=Fraction(gross+x['previous_main'],x['elapsed'])*x['periods']
    if not 1600000<annual<=6000000:raise ValueError('outside the selected single band')
    tax=annual/4-340000
    cumulative=tax*x['elapsed']/x['periods']
    fss=cumulative-x['prior_deducted']
    if fss<0 or 2*fss>gross or fss.denominator!=1: raise ValueError('exception or rounding path outside fixture')
    days=[d for d in range(1,calendar.monthrange(x['year'],x['month'])[1]+1) if calendar.weekday(x['year'],x['month'],d)==0]
    eq(x['eligible_mondays'],days,'continuous service')
    n=len(days)
    eq(Fraction(x['basic']*12,52),60000,'weekly basic')
    eq([x['weekly_employee'],x['weekly_employer'],x['weekly_fund']],[5743,5743,172],'2027 D younger cohort')
    ee=x['weekly_employee']*n
    er=x['weekly_employer']*n
    fund=x['weekly_fund']*n
    net=gross-fss-ee
    cost=gross+er+fund
    due=fss+ee+er+fund
    eq((x['prior_project'],x['prior_wip']),(32000,72000),'pre-booked labour')
    cleared=x['prior_project']+x['prior_wip']
    observed=dict(gross=gross,annual=annual,annual_tax=tax,cumulative=cumulative,fss=fss,employee_ssc=ee,employer_ssc=er,fund=fund,net=net,cost=cost,remittance=due,other_wages=gross-cleared)
    eq(observed,x['expectations'],'control totals')
    eq(net+due,cost,'settlement')
    gl=defaultdict(int)
    def post(**legs):
        eq(sum(legs.values()),0,'balanced posting')
        for k,v in legs.items(): gl[k]+=v
    post(project=x['prior_project'],wip=x['prior_wip'],clearing=-cleared)
    post(clearing=cleared,wages=gross-cleared,gross_control=-gross)
    post(gross_control=fss+ee+net,fss=-fss,employee=-ee,payable=-net)
    post(on_cost=er+fund,employer=-er,fund=-fund)
    eq(sum(gl[k] for k in ('project','wip','wages','on_cost')),309575,'recognition')
    post(payable=net,bank=-net)
    post(fss=fss,employee=ee,employer=er,fund=fund,bank=-due)
    eq({k:int(v) for k,v in gl.items() if v},{'project':32000,'wip':72000,'wages':176000,'on_cost':29575,'bank':-309575},'balances after settlement')
    claim=x['separate_claim']
    eq(claim['cost']-claim['advance'],claim['reimburse'],'expense')
    pj=x['separate_project']
    eq(pj['actual']-pj['hours']*pj['rate'],pj['delta'],'project difference')
    b=x['annual_test']; a=b['annual_chargeable']
    eq(a,3200000,'only this annual illustration')
    # Only the bands that contain EUR 32,000. The file is intentionally not a rate library.
    for k,rate,less in [('single',25,3400),('married',25,4550),('married_one',25,6000),('married_two_plus',15,4500),('parent',25,3700),('parent_one',25,4850),('parent_two_plus',15,3600)]:
        eq(Fraction(a*rate,100)-100*less,b[k],k)
    dates=[(1,1),(2,10),(3,19),(3,26),(3,31),(5,1),(6,7),(6,29),(8,15),(9,8),(9,21),(12,8),(12,13),(12,25)]
    extra=[(m,d) for m,d in dates if datetime.date(2027,m,d).weekday()>4]
    eq(extra,[(5,1),(8,15),(12,25)],'off days')
    lv=x['leave']
    eq((lv['base_hours'],lv['days_off_credit'],lv['hours_per_day']),(4*40+32,len(extra),8),'illustrative roster')
    eq(lv['base_hours']+len(extra)*lv['hours_per_day'],lv['total_hours'],'leave')
    return {k:int(v) for k,v in observed.items()}

def controls():
    # One local serial model. No claims about real concurrency, authorisation or durability.
    db=sqlite3.connect(':memory:')
    db.executescript('''
    CREATE TABLE run(company TEXT,period TEXT,engagement TEXT,kind TEXT,revision INTEGER,source TEXT,amount INTEGER,
                     PRIMARY KEY(company,period,engagement,kind,revision));
    CREATE TABLE effect(id INTEGER PRIMARY KEY,amount INTEGER);
    CREATE TABLE transfer(id INTEGER PRIMARY KEY,status TEXT,amount INTEGER);
    ''')
    def commit(company,source='native',amount=209585,interrupt=False):
        key=(company,'2027-03','e1','regular',1)
        with db:
            prior=db.execute('SELECT rowid,source,amount FROM run WHERE company=? AND period=? AND engagement=? AND kind=? AND revision=?',key).fetchone()
            if prior:
                if prior[1:]!=(source,amount):return 'conflict'
                return 'same'
            i=db.execute('INSERT INTO run VALUES(?,?,?,?,?,?,?)',key+(source,amount)).lastrowid
            db.execute('INSERT INTO effect VALUES(?,?)',(i,amount))
            if interrupt:raise RuntimeError('simulated rollback')
            db.execute("INSERT INTO transfer VALUES(?,'pending',?)",(i,amount))
            return 'new'
    try:commit('A',interrupt=True)
    except RuntimeError:pass
    for table in ('run','effect','transfer'):eq(db.execute('SELECT count(*) FROM '+table).fetchone()[0],0,'rollback')
    eq([commit('A'),commit('A'),commit('A','import'),commit('A',amount=209586),commit('B')],['new','same','conflict','conflict','new'],'ownership and replay')
    eq(db.execute('SELECT sum(amount) FROM effect').fetchone()[0],419170,'two employers')
    def change(a,b):
        return db.execute('UPDATE transfer SET status=? WHERE id=1 AND status=?',(b,a)).rowcount
    eq([change('pending','unknown'),change('pending','released'),change('unknown','confirmed'),change('unknown','confirmed')],[1,0,1,0],'lost acknowledgement')
    db.close()

def negative(x):
    # Change every numeric input or expected cell independently, including each eligible date.
    def paths(v,path=()):
        if isinstance(v,int):yield path
        elif isinstance(v,dict):
            for k,t in v.items():yield from paths(t,path+(k,))
        elif isinstance(v,list):
            for k,t in enumerate(v):yield from paths(t,path+(k,))
    rejected=0
    for path in paths(x):
        y=copy.deepcopy(x);t=y
        for k in path[:-1]:t=t[k]
        t[path[-1]]+=1
        try:model(y)
        except ValueError:rejected+=1
        else:raise ValueError('change escaped '+str(path))
    return rejected
if __name__=='__main__':
    links()
    x=json.loads((P/'MARCH_2027.json').read_text(encoding='utf-8'))
    obs=model(x)
    controls()
    print('28 findings | 60 procedures | 32 posting decisions | 39 mapped tasks | 5 streams')
    print('EUR '+' | '.join(k+' '+cash(obs[k]) for k in ('gross','fss','net','remittance','cost')))
    print('PASS | Rejected',negative(x),'single-value changes. Serial model verified. No Atlas run, payment or filing.')
