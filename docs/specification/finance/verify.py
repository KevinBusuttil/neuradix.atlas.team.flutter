"""Reconcile a synthetic Atlas finance expectation file with exact decimal maths.
Use python3 verify.py [CORE_FINANCE_MONTH.json]. No database or application is run.
"""
from pathlib import Path
from collections import defaultdict, Counter
from decimal import Decimal as D
import json, sys, re

def check(ok, label):
    if not ok:
        raise ValueError(label)

def dec(v):
    check(isinstance(v,str) and re.fullmatch(r'-?\d+(\.\d+)?',v), f'Non-decimal amount {v}')
    return D(v)

def amounts(table):
    return {k:dec(v) for k,v in table.items()}

def run(m):
    ledger=defaultdict(D)
    opened={}
    party={}
    credits={}
    used=defaultdict(D)
    totals=Counter()
    cash=defaultdict(D)
    tax=defaultdict(D)
    stock=value=gross=D(0)
    events=m['events']
    lookup={e['id']:e['input'] for e in events}
    check(len(events)==len(lookup)==22,'Event identity')
    check(sorted(e['date'] for e in events)==[e['date'] for e in events],'Event order')
    def inp(key, field):
        return dec(lookup[key][field])
    def postings(key):
        return {r:dec(v)*(1 if s=='Dr' else -1) for e in events if e['id']==key for r,s,v in e['expected']['gl']}
    def remaining():
        return {k:v for k,v in opened.items() if v}
    def total(*roles):
        return sum(ledger[k] for k in roles)
    for e in events:
        k=e['id']
        r=e['expected']
        lines=r['gl']
        delta=D(0)
        for a,s,v in lines:
            x=dec(v)
            check(s in ('Dr','Cr') and x>0 and re.fullmatch(r'\d+\.\d\d',v),k+' amount or side')
            if s=='Dr':
                gross+=x
            change=x if s=='Dr' else -x
            delta+=change
            ledger[a]+=change
            if a=='Bank':
                cash[k]+=change
        check(not delta,k+' voucher imbalance')
        if not lines:
            check(bool(r.get('allocations')),k+' empty event')
        for item,owner,amt in r.get('items',[]):
            check(item not in opened,k+' repeated item')
            opened[item]=dec(amt)
            party[item]=owner
            credits[item]=dec(amt)<0
        for a,b,v in r.get('allocations',[]):
            x=dec(v)
            check(party[a]==party[b] and not credits[a] and credits[b],k+' wrong pair')
            check(not lines,k+' duplicate financial effect for pure allocation')
            used[a,b]+=x
            opened[a]-=x
            opened[b]+=x
            check(used[a,b]>=0 and opened[a]>=0 and opened[b]<=0,k+' excess settlement or undo')
        if 'stock' in r:
            qty,amt=map(dec,r['stock'])
            stock+=qty
            value+=amt
        if 'tax' in r:
            side,base,amt=r['tax']
            check(dec(base)*D('.10')==dec(amt),k+' tax rate')
            tax[side]+=dec(amt)
        check(sum(v for item,v in opened.items() if party[item]=='C1')==ledger['AR'],k+' AR control')
        check(sum(v for item,v in opened.items() if party[item]=='S1')==-ledger['AP'],k+' AP control')
        check(value==ledger['Inventory'] and stock>=0,k+' inventory control')
        check(sum(ledger.values())==0,k+' unbalanced ledger')
        if k=='MATCH-RC':
            check(opened['SI']==96 and opened['RC']==0,k+' application')
        if k=='UNDO':
            check(opened['SI']==116 and opened['RC']==-20,k+' partial undo')
        if k=='VAT':
            j=m['january']
            check(e['date']==j['through'],'January cutoff')
            check(remaining()==amounts(j['open_items']),'Open items')
            check([stock,value]==list(map(dec,j['stock'])),'Quantity and value')
            check(dict(ledger)==amounts(j['trial_balance_debit_positive']),'Per-account trial balance')
            check(tax['Output']==21 and tax['Input']==D('8.40') and not ledger['InputVAT'] and not ledger['OutputVAT'],'Tax settlement')
            bank=j['bank_statement']
            check(set(cash)=={source for _,source,_ in bank['lines']}|{p for p,_ in bank['uncleared']}|{'OPEN'},'Bank completeness')
            check(len(set(i for i,_,_ in bank['lines']))==len(bank['lines']),'Duplicate bank reference')
            check(all(cash[s]==dec(v) for _,s,v in bank['lines']),'Bank match')
            check(all(cash[s]==dec(v) for s,v in bank['uncleared']),'Bank timing item')
            check(dec(bank['opening'])==cash['OPEN'] and dec(bank['opening'])+sum(dec(v) for _,_,v in bank['lines'])==dec(bank['closing']),'Statement roll forward')
            check(dec(bank['closing'])+sum(dec(v) for _,v in bank['uncleared'])==ledger['Bank']==dec(bank['adjusted']),'Adjusted bank')
            check(inp('GR','units')*inp('GR','unit_cost')==postings('GR')['Inventory'],'Receipt basis')
            check(inp('PI','units')*inp('GR','unit_cost')==postings('PI')['GRNI'],'Original receipt share relieved')
            check(inp('PI','units')*(inp('PI','unit_price')-inp('GR','unit_cost'))==postings('PI')['Inventory'],'Receipt variance')
            check([inp('GR','units')-inp('PI','units'),-ledger['GRNI']]==list(map(dec,j['unbilled_receipt'])),'Receipt residual')
            check([inp('DN','units')-inp('SI','units'),ledger['Delivered']]==list(map(dec,j['unbilled_delivery'])),'Delivery residual')
            check(inp('SI','units')*inp('OPEN','cost')==ledger['CostOfSales'],'Issue cost')
            check(inp('SI','units')*inp('SI','unit_price')==-ledger['Sales'],'Sale value')
            check(inp('PRE','net')/lookup['PRE']['months']==ledger['Insurance'],'Prepayment release')
            check(inp('REB','eligible_units')*inp('REB','per_unit')==ledger['Rebates']==-ledger['RebateDue'],'Rebate')
            net=-total('Sales','Fees','Allowances','Rebates')
            expenses=total('CostOfSales','BankFees','Insurance','Utilities')
            assets=total('Bank','Inventory','Delivered','AR','Prepaid')
            liabilities=-total('AP','GRNI','RebateDue','TaxDue','Accrual')
            equity=-ledger['Equity']+net-expenses
            check(assets==liabilities+equity,'Balance sheet')
            c=dict(receivable_gross=sum(v for i,v in opened.items() if party[i]=='C1' and v>0),unapplied_receipt=-opened['RC'],receivable_net=ledger['AR'],payable=-ledger['AP'],net_tax=tax['Output']-tax['Input'],net_revenue=net,expenses=expenses,profit=net-expenses,assets=assets,liabilities=liabilities,equity_including_result=equity,net_bank_change=ledger['Bank']-cash['OPEN'],closing_trial_balance_each_side=sum(x for x in ledger.values() if x>0),gross_journal_each_side_including_opening=gross)
            check(c==amounts(j['controls']),'January control totals')
            reported=ledger['AR']
            totals.update(c)
    f=m['february']
    check(e['date']==f['through'] and remaining()==amounts(f['open_items']),'February items')
    check(ledger['Bank']==dec(f['bank']) and ledger['AR']==dec(f['ar']) and -ledger['AP']==dec(f['ap']),'February controls')
    check(reported==dec(f['january_as_issued_receivable']) and ledger['Accrual']==ledger['Utilities']==0,'Historical balance and accrual reversal')
    return totals

if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('CORE_FINANCE_MONTH.json')
    result=run(json.loads(path.read_text(encoding='utf-8')))
    print('Synthetic expectations reconcile. No Atlas executable was run.')
    for key,v in result.items():
        print(f'{key:40} {v:10.2f}')
