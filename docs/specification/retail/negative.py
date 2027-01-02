"""One deliberate input change at a time. Never use as an application result."""
from copy import deepcopy
from verify import data, worked, Mismatch

def mutations(d):
    offsets={
        'tax_bps':100,'second_bps':100,'first_discount_bps':100,'second_discount_bps':100,
        'standalone_goods':100,'standalone_reward':100,'redeemed_bps':100,
        'commission_bps':100,'grams':100,'reward_price':100,'price_per_kg':100,
    }
    for section in ['shift','side_cases']:
        for field in d[section]:
            mod=deepcopy(d)
            mod[section][field]+=offsets.get(field,1)
            yield section+'.'+field,mod
    for route in [('methods',0,'presented'),('methods',0,'change'),('methods',1,'confirmed'),('lines',0,'qty'),('lines',0,'amount'),('sequence',),('epoch',),('quote_revision',)]:
        mod=deepcopy(d)
        at=mod['receipt']
        for field in route[:-1]:at=at[field]
        at[route[-1]]+=1
        yield 'receipt.'+'.'.join(map(str,route)),mod

if __name__=='__main__':
    d=data()
    worked(d)
    n=0
    for path,bad in mutations(d):
        try:worked(bad)
        except Mismatch as exc:
            n+=1
            print('REJECTED',path,str(exc))
        else:
            raise RuntimeError('Controls did not detect '+path)
    print('PASS | Rejected',n,'altered reference inputs. No application execution.')
