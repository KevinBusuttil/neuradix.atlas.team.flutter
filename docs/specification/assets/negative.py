"""Corrupt one synthetic input per run. These exercise examples, never Atlas."""
from verify import examples, load
faults=[
('machine.opening_bank',20001),('machine.stock',999),('machine.supplier',9980),
('machine.installation',980),('machine.tax','0.19'),('machine.main.1',601),
('machine.old.2',29),('machine.replacement.0',3500),('machine.first_months',1),
('machine.last_months',2),('machine.proceeds',12501),('machine.other_posts',True),
('machine.other_life',60),('precision.tiny.0','0.98'),('precision.regular.1',6),
('precision.start_day',16),('precision.period_days',30),('precision.department_share','0.7'),
('precision.bundled_units',2),('policy.recoverable','1'),('policy.residual',1700),
('policy.annual_rate','0.3'),('policy.meter_quantity',121),('valuation.revalue.2',6999),
('valuation.recover.2',8200),('valuation.impair.1',6100),('valuation.held.1',8300),
('valuation.portion','0.4'),('valuation.allowance',0),('cross.elapsed',3),
('cross.rates.1','0.94'),('cross.absorbed',240),('events.1.0','post'),
('events.3.4',139),('events.5.2','Mar'),('events.6.3','rev1')]
def alter(node,path,value):
    first,_,tail=path.partition('.')
    k=int(first) if isinstance(node,list) else first
    if tail:alter(node[k],tail,value)
    else:node[k]=value
if __name__=='__main__':
    examples(load())
    for path,bad in faults:
        d=load()
        alter(d,path,bad)
        try:examples(d)
        except ValueError as exc:print('REJECTED',path,exc)
        else:raise AssertionError(path)
    print('PASS | Rejected',len(faults),'altered reference inputs. No application run.')
