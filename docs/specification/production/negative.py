"""Alter one independent reference fact at a time. This does not test the ERP."""
from verify import data, examples

faults = [
    ("demand.forecast", 170), ("demand.protected_orders",0), ("demand.held",0),
    ("demand.external_claim",0), ("demand.firm_fg",50), ("demand.multiple",1),
    ("demand.intermediate_per_fg",1), ("demand.intermediate_ontime",0),
    ("demand.yield","1"), ("demand.net_kg_per_intermediate","1.9"),
    ("demand.purchase_pack",1), ("demand.business_days",1),
    ("capacity.unavailable",[[0,30],[120,180],[240,265]]), ("capacity.setup",0),
    ("capacity.good",80), ("materials.reserved_B",11), ("materials.consumed_A",7),
    ("materials.returned",0), ("materials.consumed_before",0),
    ("materials.declarations.1.event","extra"), ("materials.declarations.2.quantity",4),
    ("materials.declarations.3.snapshot",1), ("materials.target",11),
    ("materials.pause",10), ("materials.normal_loss",5), ("materials.restored",5),
    ("conversion.charge",6), ("outbound.retained",1), ("outbound.service",80),
    ("inbound.company_material_value",50), ("joint.shares",["0.5","0.5"]),
    ("joint.recovery",0), ("cost.periods.0.labour",0), ("cost.periods.1.output",10),
    ("cost.periods.1.sold",0), ("cost.late_charge",20)
]

def main():
    examples(data())
    for path, replacement in faults:
        case=data()
        target=case
        *steps,leaf=path.split(".")
        for part in steps:
            target=target[int(part) if isinstance(target,list) else part]
        target[leaf]=replacement
        try:
            examples(case)
        except ValueError as exc:
            print("REJECTED |",path,"|",str(exc))
        else:
            raise RuntimeError("Missed altered case "+path)
    print(f"PASS | All {len(faults)} altered examples rejected by the reference checks. No application run.")


if __name__=="__main__":
    main()
