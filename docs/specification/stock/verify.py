"""Independent arithmetic and state checks for the supplied synthetic examples.
Runs offline. This checker has no access to an Atlas installation or database.
"""
from pathlib import Path
import csv
from collections import defaultdict
from datetime import date
from decimal import Decimal as D, ROUND_HALF_UP
import json

HERE = Path(__file__).resolve().parent


def read():
    return json.loads((HERE / 'STOCK_SCENARIOS.json').read_text(encoding='utf-8'))


def expect(a, b, where):
    if a != b:
        raise ValueError(f"{where} | computed {a}, reference {b}")


def require(ok, where):
    if not ok:
        raise ValueError(where)


def check_totals(x, **numbers):
    expect(numbers, {k: D(v) for k, v in x['expected'].items()}, x['check'])


def warehouse(w, replay):
    lots = w['lots']
    cost = {k: D(v['unit_cost']) for k, v in lots.items()}
    fefo = sorted(lots, key=lambda k: (lots[k]['expiry'], k))
    for k in fefo:
        require(date.fromisoformat(lots[k]['expiry']) > date.fromisoformat(w['on']), 'expiry')
    stock = defaultdict(D)
    sent, used, recorded = defaultdict(D), defaultdict(D), {}
    def move(k, a, b, qty):
        require(k in cost and qty > 0, 'lot or quantity')
        if a:
            require(stock[k, a] >= qty, f'{k}/{a} insufficient for {qty}')
            stock[k, a] -= qty
        if b:
            stock[k, b] += qty
    def totals():
        by = defaultdict(D)
        value = D(0)
        for (lot, loc), qty in stock.items():
            by[loc] += qty
            value += qty * cost[lot]
        return [sum(by.values()), by['A'] + by['B'], by['hold'],
                by['claimed'] + by['stage'] + by['truck'], by['transit'], value]
    def apply(e):
        ref, action, p = e['id'], e['action'], e['input']
        if ref in recorded:
            expect([action, p], recorded[ref], 'changed intent')
            return
        before = totals()
        k = p.get('lot')
        n = D(p.get('qty', '0'))
        simple = {'receive': (None, 'dock'), 'hold': ('dock', 'hold'),
                  'putaway': ('dock', 'A'), 'send': ('A', 'transit'),
                  'receive_transfer': ('transit', 'B')}
        stages = {'reserve': ('A', 'claimed'), 'pick': ('claimed', 'stage'),
                  'release_short': ('claimed', 'A'), 'verify_truck': ('stage', 'truck'),
                  'delivery_note': ('truck', None)}
        if action in simple:
            if action == 'receive_transfer':
                expect(p['source'], 'E13', 'transfer origin')
            move(k, *simple[action], n)
        elif action in stages:
            if action == 'release_short':
                require(bool(p['approval']), 'short approval missing')
            if action in ('verify_truck', 'delivery_note'):
                expect(p['truck'], 'V1', 'truck')
            a, b = stages[action]
            require(n > 0, 'positive quantity required')
            for lot in fefo:
                take = min(stock[lot, a], n)
                if take:
                    move(lot, a, b, take)
                    if action == 'delivery_note':
                        sent[lot] += take
                    n -= take
            expect(n, 0, 'insufficient task quantity')
        elif action == 'invoice':
            expect(p['source'], 'E10', 'invoice origin')
            expect(n, sum(sent.values()), 'invoice match')
        elif action == 'return_hold':
            expect(p['source'], 'E10', 'return origin')
            require(n <= sent[k] - used[k], 'over-return')
            used[k] += n
            move(k, None, 'hold', n)
        elif action == 'count_B':
            counted = D(p['observed'])
            require(bool(p['approval']) and counted >= 0, 'count or approval')
            move(k, 'B', None, stock[k, 'B'] - counted)
        else:
            raise ValueError(f'unknown warehouse action {action}')
        after = totals()
        expect(after, list(map(D, e['expected']['position'])), ref)
        expect(after[-1] - before[-1], D(e['expected']['inventory_delta']), ref + ' value')
        recorded[ref] = [action, p]
    expect([e['id'] for e in w['events']], [f'E{i:02}' for i in range(1, 16)], 'event IDs')
    for e in w['events']:
        apply(e)
        if e['id'] in replay['same_id_repeat']:
            snap = dict(stock)
            apply(e)
            expect(dict(stock), snap, 'repeat')
    expect({k+'/'+a: v for (k, a), v in stock.items() if v},
           {k: D(v) for k, v in w['end'].items()}, 'positions')
    expect(totals(), [11, 6, 4, 0, 1, 146], 'SW52')
    expect(dict(sent), {'E': 8, 'L': 2}, 'lot allocation')
    # A repeat with changed intent must fail before any state change in this model.
    e = dict(w['events'][9], input=dict(w['events'][9]['input'], qty='11'))
    snap = dict(stock)
    try:
        apply(e)
    except ValueError as ex:
        require('changed intent' in str(ex), 'wrong replay error')
    else:
        raise ValueError('conflicting retry accepted')
    expect(dict(stock), snap, 'changed replay')


def close(x):
    received, sold, returned, rate, old, price = [D(x[k]) for k in (
        'receipt','sold','old_return','rate','old_rate','price')]
    qty = received - sold + returned
    value = (received - sold) * rate + returned * old
    expense = sold * rate - returned * old
    revenue = (sold - returned) * price
    def results():
        return [qty, value, expense, revenue, revenue-expense]
    expect(results(), list(map(D, x['before'])), 'before close')
    active, run_ids = {}, set()
    expect([r['action'] for r in x['runs']], ['allocate','retry','allocate','reverse'], 'close sequence')
    for r in x['runs']:
        src, run = r['source'], r['run']
        require(run not in run_ids, 'duplicate run')
        run_ids.add(run)
        amount = D(x['sources'][src])
        if r['action'] == 'retry':
            require(src in active and not r['rows'], 'duplicate charge')
        else:
            if r['action'] == 'reverse':
                require(src in active and active[src] == r['reverses'], 'wrong reversal owner')
                del active[src]
                amount = -amount
            else:
                require(src not in active and r['reverses'] is None, 'allocated twice')
                active[src] = run
            sold_part = amount * sold / received
            expected = [('new_receipt', 'pending_freight', amount), ('new_issue', 'cost_of_sales', -sold_part)]
            expect([(v['target'], v['offset'], D(v['value'])) for v in r['rows']], expected, run)
            require(all(D(v['qty']) == 0 and v['movement_rate'] is None for v in r['rows']), 'value only')
            value += sum(D(v['value']) for v in r['rows'])
            expense += sold_part
        expect(results(), list(map(D, r['after'])), run + ' balance')
    expect(results(), [12,136,104,160,56], 'reversed second cost')
    expect(active, {'F1':'R1'}, 'charge ownership')


def finance(f):
    events = f['events']
    expect([e['id'] for e in events], ['OPEN','GR','PI','DN','SI'], 'finance order')
    a, r, b, d, i = [e['input'] for e in events]
    expect((b['receipt'], i['dispatch']), (r['line'], d['line']), 'matched lines')
    opening, rec, billed, issued, invoiced = (D(k['units']) for k in (a,r,b,d,i))
    require(0 < billed <= rec and 0 < invoiced <= issued <= opening, 'FIFO or match')
    oc, rc, bp = D(a['cost']), D(r['unit_cost']), D(b['unit_price'])
    expected = [(opening,opening*oc),(rec,rec*rc),(0,billed*(bp-rc)),(-issued,-issued*oc),(0,0)]
    gl = defaultdict(D)
    for e, (q, v) in zip(events, expected):
        event = defaultdict(D)
        for account, side, amt in e['expected']['gl']:
            require(side in ('Dr','Cr') and D(amt) > 0, 'invalid journal side')
            event[account] += D(amt) if side == 'Dr' else -D(amt)
        expect(sum(event.values()), 0, 'unbalanced ' + e['id'])
        expect(event['Inventory'], v, e['id'] + ' inventory')
        expect(list(map(D, e['expected'].get('stock', ['0','0']))), [q, v], e['id'] + ' movement')
        for k, val in event.items():
            gl[k] += val
    check_totals(f, units=opening+rec-issued, inventory=(opening-issued)*oc+(rec-billed)*rc+billed*bp,
                 grni_credit=(rec-billed)*rc, delivered=(issued-invoiced)*oc, cost_of_sales=invoiced*oc)
    check_totals(f, units=sum(p[0] for p in expected), inventory=gl['Inventory'],
                 grni_credit=-gl['GRNI'], delivered=gl['Delivered'], cost_of_sales=gl['CostOfSales'])


def verify(s):
    warehouse(s['warehouse'], s['replay'])
    close(s['close'])
    finance(s['finance'])
    x = s['moving_count']
    at = D(x['snapshot']) + D(x['through_count'])
    before = at + D(x['after_count'])
    delta = D(x['observed']) - at
    check_totals(x, at_observation=at, pre_commit=before, delta=delta, final=before+delta)
    x = s['route']
    loaded = D(x['cases'])*D(x['pack'])+D(x['loose'])
    expect(D(x['am']) + D(x['pm']), D(x['order']), 'order capacity')
    check_totals(x, loaded=loaded, short=D(x['am'])-loaded, replannable=D(x['order'])-loaded-D(x['pm']))
    x = s['receipt']
    q, c, n, p = [D(x[k]) for k in ('units','cost','billed','bill_rate')]
    check_totals(x, release=n*c, increase=n*(p-c), payable=n*p, inventory=(q-n)*c+n*p, grni=(q-n)*c)
    x = s['delivery']
    q,c,n,b,p,r = [D(x[k]) for k in ('opening','cost','sent','billed','price','cash')]
    check_totals(x, inventory=(q-n)*c, open_units=n-b, interim=(n-b)*c, cost_of_sales=b*c, receivable=b*p-r)
    x = s['return']
    for order in (x['issues'], reversed(x['issues'])):
        expect([D(i['cost']) for i in order if i['line'] == x['target']], [D(x['expected'])], 'return')
    x = s['depletion']
    total = sum(D(q)*D(c) for q,c in x['layers'])
    units = sum(D(q) for q,c in x['layers'])
    rounded = (total/units).quantize(D('0.01'), rounding=ROUND_HALF_UP)
    check_totals(x, issue=total, premature_rounded_residual=total-rounded*units, remaining_value=total-D(x['expected']['issue']))


def registers():
    def rows(name):
        with (HERE/name).open(encoding='utf-8-sig', newline='') as f:
            return list(csv.DictReader(f))
    tests, coverage = rows('STOCK_ACCEPTANCE.csv'), rows('STOCK_COVERAGE.csv')
    ids = {x['check'] for x in tests}
    expect(len(tests), 52, 'test count')
    expect(ids, {f'SW{i:02}' for i in range(1,53)}, 'test IDs')
    expect(len(coverage), 115, 'coverage')
    expect(len({x['source_object'] for x in coverage}), 115, 'identities')
    for kind, n in [('DocType',45),('Report',52)]:
        expect(sum(x['module']=='stock' and x['object_kind']==kind for x in coverage), n, kind)
    work = rows('STOCK_WORKSTREAMS.csv')
    expect(len(work), 47, 'execution task count')
    expect({r['workstream'] for r in work}, set('ABCDE'), 'workstreams')
    expect({int(r['team_issue']) for r in work}, set(range(3, 50)), 'Team issues')
    for r in work:
        ref = '#' + r['team_issue']
        expect(r['stock_checks'].split(), [t['check'] for t in tests if ref in t['Team_issues'].split()], ref)
    for x in coverage:
        require(x['checks'] and set(x['checks'].split()) <= ids and x['expected_evidence'], x['reference'])


if __name__ == '__main__':
    registers()
    verify(read())
    print('PASS | 52 check IDs, 47 task links and 115 reference mappings verified.')
    print('PASS | 15 warehouse checkpoints. 11 units, EUR 146, 6 free, 4 held, 1 in transit.')
    print('PASS | Count, route, return, depletion, receipt, delivery, close and finance controls.')
    print('Reference data only. Atlas execution remains pending.')
