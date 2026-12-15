#!/usr/bin/env python3
"""OSM XML -> compact game world JSON (local metres, x east, z south)."""
import json, math, sys, xml.etree.ElementTree as ET

src, dst = sys.argv[1], sys.argv[2]
root = ET.parse(src).getroot()
nodes = {}
ntags = {}
for n in root.iter('node'):
    nodes[n.get('id')] = (float(n.get('lon')), float(n.get('lat')))
    t = {x.get('k'): x.get('v') for x in n.findall('tag')}
    if t:
        ntags[n.get('id')] = t

# origin: middle of 16-ci Qaracuxur kuc.
street = None
for w in root.iter('way'):
    if w.get('id') == '186251227':
        street = [nodes[nd.get('ref')] for nd in w.findall('nd')]
lon0 = sum(p[0] for p in street) / len(street)
lat0 = sum(p[1] for p in street) / len(street)
KX = 111320 * math.cos(math.radians(lat0))
KY = 110540


def loc(p):
    return [round((p[0] - lon0) * KX, 2), round(-(p[1] - lat0) * KY, 2)]


roads, buildings, areas, fences = [], [], [], []
WIDTH = {'motorway': 14, 'trunk': 13, 'primary': 12, 'secondary': 10, 'tertiary': 9, 'unclassified': 7,
         'residential': 7, 'living_street': 5.5, 'service': 4.5, 'footway': 2, 'path': 2, 'track': 3.5,
         'pedestrian': 3}
for w in root.iter('way'):
    t = {x.get('k'): x.get('v') for x in w.findall('tag')}
    pts = [loc(nodes[nd.get('ref')]) for nd in w.findall('nd') if nd.get('ref') in nodes]
    if len(pts) < 2:
        continue
    if 'highway' in t and t['highway'] in WIDTH:
        wd = WIDTH[t['highway']]
        if 'lanes' in t:
            try:
                wd = max(wd, int(t['lanes']) * 3.3)
            except ValueError:
                pass
        roads.append({'id': w.get('id'), 'n': t.get('name', ''), 't': t['highway'], 'w': wd,
                      'o': t.get('oneway') == 'yes', 'p': pts})
    elif 'building' in t:
        h = None
        if 'height' in t:
            try: h = float(t['height'].split()[0])
            except ValueError: pass
        if h is None and 'building:levels' in t:
            try: h = float(t['building:levels']) * 3.1
            except ValueError: pass
        buildings.append({'k': t['building'], 'h': h, 'n': t.get('name', ''), 'p': pts})
    elif t.get('barrier') in ('fence', 'wall', 'retaining_wall', 'hedge'):
        fences.append({'k': t['barrier'], 'p': pts})
    else:
        k = t.get('landuse') or t.get('natural') or t.get('amenity') or t.get('leisure')
        if k and pts[0] == pts[-1] and k in ('residential', 'cemetery', 'forest', 'industrial', 'water', 'allotments',
                                              'parking', 'school', 'grass', 'park', 'wood', 'scrub', 'commercial',
                                              'farmland', 'meadow', 'retail', 'sand', 'bare_rock', 'playground', 'pitch'):
            areas.append({'k': k, 'p': pts})

trees, lamps, signs = [], [], []
for nid, t in ntags.items():
    p = loc(nodes[nid])
    if t.get('natural') == 'tree':
        trees.append(p)
    elif t.get('highway') == 'street_lamp':
        lamps.append(p)
    elif t.get('highway') in ('stop', 'give_way', 'traffic_signals', 'crossing', 'bus_stop') or 'traffic_sign' in t:
        signs.append({'k': t.get('highway') or 'sign', 'p': p})

out = {'origin': [lon0, lat0], 'roads': roads, 'buildings': buildings, 'areas': areas, 'fences': fences,
       'trees': trees, 'lamps': lamps, 'signs': signs, 'mainStreet': '186251227'}
json.dump(out, open(dst, 'w'), separators=(',', ':'), ensure_ascii=False)
print({k: (len(v) if isinstance(v, list) else v) for k, v in out.items()})
