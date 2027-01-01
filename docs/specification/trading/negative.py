"""Inject one error per independent copy. Tests only the supplied reference calculations."""
from copy import deepcopy
from verify import read, verify


def main():
    clean = read()
    verify(clean)
    faults = [
        ("extra conversion", "quotes.ordered", 7),
        ("exclusion lost", "pricing.eligible.3", True),
        ("free line defaulted", "pricing.approved_zero", None),
        ("greedy same-item shares", "lines.fulfilled", {"A": 3, "B": 0}),
        ("blanket over-release", "blanket.accept.1", True),
        ("count delivery twice", "credit.after_billing", "1250"),
        ("second credit reservation", "credit.winners", 2),
        ("all cost on delivery", "sale.cogs", "60"),
        ("wrong open amount after undo", "sale.after_undo.0", "30"),
        ("ordinary tax on zero row", "free_text.rates.1", "18"),
        ("whole month billed", "service.charge", "90"),
        ("service overclaim missed", "service.dispute", "0"),
        ("new claim instead of delta", "rebate.delta", "35"),
        ("pool threshold ignored", "rebate.pool_delta", "-18"),
        ("omitted award freight", "bids.split", "908"),
        ("custody owned", "arrival.owned", 82),
        ("held eligible for bill", "arrival.eligible", 80),
        ("bill used as receipt relief", "match.grni_relief", "480"),
        ("different receipt, same billed total", "multi.allocations", [4, 3]),
        ("cross-line netting loses trace", "multi.line_deltas", ["3","0"]),
        ("tolerance repeated", "tolerance.allowed.1", True),
        ("wrong residual order", "residual.cumulative", ["3.33","3.33","3.34"]),
        ("supplier grade changed", "score.score", "96.50"),
        ("duplicate bill quantity", "book.journal.4.units", "10"),
        ("balanced wrong cost split", "book.journal.4.debit", {"GRNI":"100","Stock":"20","InputTax":"12"}),
        ("wrong return cost", "book.journal.5.debit.Stock", "10"),
        ("credit issued twice", "book.journal.7.id", "CREDIT"),
        ("cash counted at accrual", "book.journal.9.credit", {"Cash":"4.28"}),
        ("later receipt backdated", "book.expected_close.AR", "0"),
        ("payment lost", "book.expected_next_cash", "194.05")
    ]
    for name, path, value in faults:
        data = deepcopy(clean)
        parent = data
        parts = path.split(".")
        for field in parts[:-1]:
            parent = parent[int(field) if isinstance(parent, list) else field]
        key = int(parts[-1]) if isinstance(parent, list) else parts[-1]
        parent[key] = value
        try:
            verify(data)
        except ValueError:
            print("REJECTED |", name)
        else:
            raise RuntimeError("Missed " + name)
    print(f"PASS | All {len(faults)} reference errors rejected. No Atlas run.")


if __name__ == "__main__":
    main()
