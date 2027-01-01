"""Independent checks for the finance example. Run locally with Python 3."""
import copy,json
from pathlib import Path
from decimal import Decimal as D, ROUND_HALF_UP
from verify import run

def tests(m):
    def edit(x,k):
        return next(e for e in x['events'] if e['id']==k)['expected']
    faults=[
        ('Wrong voucher side',lambda x:edit(x,'RC')['gl'][0].__setitem__(1,'Cr')),
        ('Credit moved stock',lambda x:edit(x,'CN').update(stock=['-1','-10.00'])),
        ('Receipt relief based on invoice value',lambda x:edit(x,'PI')['gl'].__setitem__(slice(0,2),[['GRNI','Dr','84.00']])),
        ('Repeated payment allocation',lambda x:edit(x,'MATCH-PAY')['allocations'].append(['PI','PAY','20.00'])),
        ('Undo larger than match',lambda x:edit(x,'UNDO')['allocations'][0].__setitem__(2,'-81.00')),
        ('Customer cash applied to supplier',lambda x:edit(x,'MATCH-RC')['allocations'][0].__setitem__(0,'AP0')),
        ('Missing tax share',lambda x:edit(x,'CN').pop('tax')),
        ('Duplicate event ID',lambda x:x['events'][1].update(id='OPEN')),
        ('Missing uncleared payment',lambda x:x['january']['bank_statement'].update(uncleared=[])),
        ('Wrong historical receivable',lambda x:x['february'].update(january_as_issued_receivable='0.00')),
        ('GL rounding drift',lambda x:edit(x,'VAT')['gl'][0].__setitem__(2,'21.001')),
        ('Unparseable amount',lambda x:edit(x,'VAT')['gl'][0].__setitem__(2,'NaN')),
        ('Missing accrual reversal',lambda x:x['events'].__setitem__(19,dict(x['events'][19],expected={'gl':[],'allocations':[]}))),
        ('Different closing balance for the same trial balance',lambda x:x['january']['trial_balance_debit_positive'].update(Bank='980.00',Prepaid='105.00'))
    ]
    run(m)
    for name,change in faults:
        test=copy.deepcopy(m)
        change(test)
        try:
            run(test)
        except ValueError as exc:
            print('Rejected',name,'-',str(exc))
        else:
            raise RuntimeError('Undetected fault '+name)
    print(len(faults),'deliberately incorrect variants rejected by the local checker.')
    print('These checks test the example, not Atlas.')

if __name__=='__main__':
    tests(json.loads(Path(__file__).with_name('CORE_FINANCE_MONTH.json').read_text(encoding='utf-8')))
