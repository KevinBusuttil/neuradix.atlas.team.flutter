"""One alteration per independent fixture run. Standard library only."""
from copy import deepcopy
from decimal import Decimal
from verify import run, inputs


def changed(path, value):
    if path == ["rights", "competing"]:
        return 2
    if isinstance(value, str):
        return str(Decimal(value) + Decimal("0.01"))
    return value + 1


def leaves(node, path):
    if isinstance(node, dict):
        for k, v in node.items():
            if k != "scope":
                yield from leaves(v, path + [k])
    elif isinstance(node, list):
        for k, v in enumerate(node):
            yield from leaves(v, path + [k])
    else:
        yield path, node


if __name__ == "__main__":
    source = inputs()
    run(source)
    rejected = 0
    for keys, value in leaves(source, []):
        altered = deepcopy(source)
        node = altered
        for part in keys[:-1]:
            node = node[part]
        node[keys[-1]] = changed(keys, value)
        label = ".".join(str(k) for k in keys)
        try:
            run(altered)
        except AssertionError as reason:
            print("REJECTED", label, str(reason).split(" | ")[0])
            rejected += 1
        else:
            raise AssertionError("Undetected mutation of " + label)
    print("PASS | Rejected", rejected, "altered inputs. No application execution.")
