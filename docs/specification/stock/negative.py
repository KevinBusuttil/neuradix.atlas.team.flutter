"""Each injected fault must make the reference checker fail. No files are modified."""
from verify import read, verify


def mutate(copy, path, value):
    chain = path.split('.')
    for key in chain[:-1]:
        copy = copy[int(key) if key.isdigit() else key]
    last = chain[-1]
    copy[int(last) if last.isdigit() else last] = value


CASES = [
    ('expired lot', 'warehouse.lots.E.expiry', '2026-02-01'),
    ('free stock includes a hold', 'warehouse.events.4.expected.position.1', '20'),
    ('over-allocation', 'warehouse.events.5.input.qty', '19'),
    ('pick exceeds commitment', 'warehouse.events.6.input.qty', '13'),
    ('unsigned shortage', 'warehouse.events.7.input.approval', ''),
    ('wrong vehicle', 'warehouse.events.8.input.truck', 'V2'),
    ('duplicate issue on billing', 'warehouse.events.10.expected.inventory_delta', '-108'),
    ('excess tracked return', 'warehouse.events.11.input.qty', '3'),
    ('transit over-receipt', 'warehouse.events.13.input.qty', '5'),
    ('missing count loss', 'warehouse.events.14.expected.inventory_delta', '0'),
    ('stale snapshot', 'moving_count.expected.delta', '-7'),
    ('extra route unit', 'route.pm', '7'),
    ('wrong accrual relieved', 'receipt.expected.release', '480'),
    ('all cost expensed', 'delivery.expected.cost_of_sales', '60'),
    ('wrong repeated source', 'return.target', 'A'),
    ('residual on depletion', 'depletion.expected.issue', '32.01'),
    ('adjustment moves units', 'close.runs.0.rows.0.qty', '1'),
    ('invented movement rate', 'close.runs.0.rows.1.movement_rate', '0'),
    ('unrelated older return charged', 'close.runs.0.rows.1.target', 'old_return'),
    ('partial close visible', 'close.runs.0.after.1', '156'),
    ('charge replayed', 'close.runs.1.rows', [{'value':'40'}]),
    ('wrong reversal', 'close.runs.3.reverses', 'R1'),
    ('missing price difference', 'finance.events.2.expected.stock.1', '0'),
    ('wrong finance offset', 'finance.events.4.expected.gl.3.0', 'Inventory'),
]
if __name__ == '__main__':
    verify(read())
    for name, path, val in CASES:
        case = read()
        mutate(case, path, val)
        try:
            verify(case)
        except ValueError:
            print('REJECTED |', name)
        else:
            raise SystemExit('Fault missed: ' + name)
    print(f'PASS | All {len(CASES)} injected faults rejected by the reference checker. No Atlas run.')
