#!/usr/bin/env python3
"""Mapillary map features + image coverage points -> data/mly_features.json  (CC BY-SA street-level data).
usage: MLY_TOKEN='MLY|..|..' python3 tools/fetch_mapillary.py   (token is NOT stored in the repo)"""
import json, math, os, urllib.parse, urllib.request
T = os.environ['MLY_TOKEN']
LON0, LAT0 = 49.98568, 40.40449
KX = 111320 * math.cos(math.radians(LAT0)); KY = 110540
def get(path, **q):
    q['access_token'] = T
    return json.load(urllib.request.urlopen('https://graph.mapillary.com/' + path + '?' + urllib.parse.urlencode(q), timeout=90))
def loc(c): return [round((c[0] - LON0) * KX, 1), round(-(c[1] - LAT0) * KY, 1)]
feats, cov = {}, {}
lo0, la0 = 49.936, 40.3695
for i in range(11):
    for j in range(9):
        bb = f"{lo0+i*0.006:.4f},{la0+j*0.0056:.4f},{lo0+(i+1)*0.006:.4f},{la0+(j+1)*0.0056:.4f}"
        for x in get('map_features', bbox=bb, fields='id,object_value,geometry', limit=2000).get('data', []): feats[x['id']] = x
        for x in get('images', bbox=bb, fields='id,computed_geometry', limit=2000).get('data', []):
            p = loc(x['computed_geometry']['coordinates']); cov[(round(p[0] / 25), round(p[1] / 25))] = p
def kind(v):
    if v == 'object--street-light': return 'light'
    if v == 'object--support--utility-pole': return 'upole'
    if v == 'object--support--pole': return 'pole'
    if v == 'object--sign--store': return 'store'
    if v == 'object--sign--advertisement': return 'ad'
    if v == 'object--trash-can': return 'bin'
    if v.startswith('object--traffic-light'): return 'tlight'
    if '--' in v and v.split('--')[0] in ('regulatory', 'warning', 'information', 'general', 'complementary'): return 'sign:' + v.split('--')[0]
    return None
out = []
for f in feats.values():
    k = kind(f['object_value'])
    if k: out.append({'k': k, 'p': loc(f['geometry']['coordinates'])})
json.dump({'features': out, 'coverage': list(cov.values())}, open('data/mly_features.json', 'w'), separators=(',', ':'))
print(len(out), 'features,', len(cov), 'coverage cells')
