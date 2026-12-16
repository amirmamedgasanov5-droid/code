#!/usr/bin/env python3
"""OSM tiles + Overture buildings/places -> data/world.json (local metres, x east, z south).
usage: convert2.py data/osm_*.osm  (reads data/ov_buildings.json, data/ov_places.json)"""
import glob, json, math, sys, xml.etree.ElementTree as ET

LON0, LAT0 = 49.98568, 40.40449          # origin: middle of 16-ci Qaracuxur kuc.
KX = 111320 * math.cos(math.radians(LAT0))
KY = 110540
CX, CZ, SIZE = -1575, -100, 5200
H = SIZE / 2
def loc(lon, lat): return [round((lon - LON0) * KX, 1), round(-(lat - LAT0) * KY, 1)]
def inside(p, m=0): return abs(p[0] - CX) < H + m and abs(p[1] - CZ) < H + m

nodes, ntags, ways = {}, {}, {}
for f in sorted(glob.glob('data/osm_*.osm') + glob.glob('data/osm2/*.osm')):
    root = ET.parse(f).getroot()
    for n in root.iter('node'):
        nodes[n.get('id')] = (float(n.get('lon')), float(n.get('lat')))
        t = {x.get('k'): x.get('v') for x in n.findall('tag')}
        if t: ntags[n.get('id')] = t
    for w in root.iter('way'):
        ways[w.get('id')] = ({x.get('k'): x.get('v') for x in w.findall('tag')}, [nd.get('ref') for nd in w.findall('nd')])

WIDTH = {'motorway': 14, 'trunk': 13, 'primary': 12, 'secondary': 10, 'tertiary': 9, 'unclassified': 7, 'residential': 7,
         'living_street': 5.5, 'service': 4.5, 'footway': 2, 'path': 2, 'track': 3.5, 'pedestrian': 3}
roads, areas, fences, pois = [], [], [], []
AREAK = ('residential', 'cemetery', 'forest', 'industrial', 'water', 'allotments', 'parking', 'school', 'grass', 'park', 'wood', 'scrub',
         'commercial', 'farmland', 'meadow', 'retail', 'sand', 'bare_rock', 'playground', 'pitch')
for wid, (t, refs) in ways.items():
    pts = [loc(*nodes[r]) for r in refs if r in nodes]
    if len(pts) < 2 or not any(inside(p, 200) for p in pts): continue
    if 'highway' in t and t['highway'] in WIDTH:
        wd = WIDTH[t['highway']]
        try:
            if 'lanes' in t: wd = max(wd, int(t['lanes']) * 3.3)
        except ValueError: pass
        roads.append({'id': wid, 'n': t.get('name', ''), 't': t['highway'], 'w': wd, 'p': pts})
    elif 'building' not in t:
        k = t.get('landuse') or t.get('natural') or t.get('amenity') or t.get('leisure')
        if k in AREAK and pts[0] == pts[-1]: areas.append({'k': k, 'p': pts})
    if t.get('name') and ('shop' in t or 'amenity' in t or 'tourism' in t or 'office' in t):
        cx = sum(p[0] for p in pts) / len(pts); cz = sum(p[1] for p in pts) / len(pts)
        pois.append({'n': t['name'], 'k': t.get('shop') or t.get('amenity') or t.get('tourism') or t.get('office'), 'p': [round(cx, 1), round(cz, 1)], 's': 'osm'})

signs = []
for nid, t in ntags.items():
    p = loc(*nodes[nid])
    if not inside(p): continue
    k = t.get('shop') or t.get('amenity') or t.get('tourism') or t.get('office')
    if t.get('name') and k:
        pois.append({'n': t['name'], 'k': k, 'p': p, 's': 'osm'})
    elif t.get('highway') in ('stop', 'give_way', 'traffic_signals', 'crossing', 'bus_stop'):
        signs.append({'k': t['highway'], 'p': p})
    elif t.get('natural') == 'tree':
        pass

# Overture places (dedupe by name proximity against OSM)
seen = {(q['n'].lower(), round(q['p'][0] / 25), round(q['p'][1] / 25)) for q in pois}
for pid, name, cat, conf, lon, lat, addr in json.load(open('data/ov_places.json')):
    p = loc(lon, lat)
    if not inside(p): continue
    key = (name.lower(), round(p[0] / 25), round(p[1] / 25))
    if key in seen: continue
    seen.add(key)
    pois.append({'n': name, 'k': cat or 'place', 'p': p, 's': 'ov'})

# places named in the user's own map screenshots (positions estimated from them / public place data)
for n, k, pos in [('Bull Gym', 'gym', loc(49.95364, 40.42734)), ('Qardaşlar market', 'convenience', [-1, 62]),
                  ('SR Market', 'convenience', [12, 145]), ('AL Market', 'supermarket', [-233.2, 160.1]), ('OMİD', 'supermarket', [-1676.1, 1284.5])]:
    pois = [q for q in pois if not (q['n'].lower() == n.lower() and abs(q['p'][0] - pos[0]) < 60 and abs(q['p'][1] - pos[1]) < 60)]
    pois.append({'n': n, 'k': k, 'p': pos, 's': 'user'})

# Overture buildings
blds = []
for bid, name, cls, h, fl, roof, rc, g, src in json.load(open('data/ov_buildings.json')):
    geo = json.loads(g)
    polys = geo['coordinates'] if geo['type'] == 'MultiPolygon' else [geo['coordinates']]
    for poly in polys:
        ring = poly[0]
        pts = [loc(x, y) for x, y in ring][:-1]
        if len(pts) < 3 or not inside(pts[0]): continue
        flat = [v for q in pts for v in q]
        blds.append({'p': flat, 'c': cls or '', 'h': h, 'f': fl, 'n': name or ''})

out = {'origin': [LON0, LAT0], 'area': [CX, CZ, SIZE], 'roads': roads, 'areas': areas, 'buildings': blds, 'pois': pois,
       'signs': signs, 'mainStreet': '186251227'}
import os
if os.path.exists('data/mly_features.json'):
    m = json.load(open('data/mly_features.json'))
    out['mly'] = [f for f in m['features'] if inside(f['p'])]; out['cov'] = m['coverage']
json.dump(out, open('data/world.json', 'w'), separators=(',', ':'), ensure_ascii=False)
print({k: (len(v) if isinstance(v, list) else v) for k, v in out.items()})
