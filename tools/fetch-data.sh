#!/usr/bin/env bash
# Trim a GGG poe2-skilltree-export data.json to the fields the planner embeds.
# Usage: bash tools/fetch-data.sh data.json
set -euo pipefail
SRC="${1:-data.json}"
python3 - "$SRC" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
N, G = d['nodes'], d['groups']

def xy(v):
    if 'x' in v and 'y' in v:
        return round(v['x'], 1), round(v['y'], 1)
    g = G.get(str(v.get('group')))
    return (round(g['x'], 1), round(g['y'], 1)) if g else (0, 0)

out = []
for i, v in N.items():
    x, y = xy(v)
    kind = 2 if v.get('isKeystone') else 1 if v.get('isNotable') else \
           3 if v.get('isMastery') else 4 if v.get('isJewelSocket') else 0
    out.append([i, x, y, kind, (v.get('name') or '')[:70],
                ' ; '.join(v.get('stats') or []).replace('\n', ' ')[:400],
                v.get('ascendancyId') or '', v.get('classStartIndex') or []])

edges, seen = [], set()
for i, v in N.items():
    for o in (v.get('out') or []):
        o = str(o)
        if (i, o) not in seen and o in N:
            seen.add((i, o)); edges.append([i, o])

classes = [{'name': c['name'],
            'asc': [(a.get('id'), a.get('name')) for a in (c.get('ascendancies') or []) if isinstance(a, dict)]}
           for c in d['classes']]
payload = json.dumps({'nodes': out, 'edges': edges, 'classes': classes}, separators=(',', ':'))
open('treedata.json', 'w').write(payload)
print(f"nodes {len(out)} edges {len(edges)} payload {len(payload)/1048576:.2f} MB -> treedata.json")
PY
