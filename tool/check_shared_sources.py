#!/usr/bin/env python3
"""Compare shared Atlas source with a local checkout of the companion edition."""
import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('peer', type=Path, help='Local path to the other edition repository')
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
peer = args.peer.resolve()
config = json.loads((root / 'tool/shared_sources.json').read_text())
paths = config['paths']
excluded = set(config.get('exclude', []))

def manifest(directory):
    result = {}
    for relative in paths:
        path = directory / relative
        if not path.exists():
            raise SystemExit(f'Missing shared source: {path}')
        files = sorted(path.rglob('*')) if path.is_dir() else [path]
        for file in files:
            if (file.is_file() and '__pycache__' not in file.parts
                    and file.relative_to(directory).as_posix() not in excluded):
                result[file.relative_to(directory).as_posix()] = hashlib.sha256(file.read_bytes()).hexdigest()
    return result

if root == peer:
    raise SystemExit('Choose the companion repository, not this checkout.')
own = manifest(root)
other = manifest(peer)
changed = [p for p in sorted(own.keys() | other.keys()) if own.get(p) != other.get(p)]
if changed:
    print('Shared sources differ; port or explicitly review these changes:')
    print('\n'.join(changed))
    raise SystemExit(1)
print(f'Shared-source check passed: {len(own)} matching files.')
