#!/usr/bin/env python3
"""Собирает assets/i18n_az.tsv и i18n_az_frag.tsv из исходников tools/i18n."""
import os,sys
H=os.path.dirname(os.path.abspath(__file__)); A=os.path.join(H,'..','..','app','src','main','assets')
S=os.environ.get('GLOSS_KEYS','')  # файл с русскими ключами (gloss.txt, content1.txt, content2.txt)
def keys(p): return open(p,encoding='utf-8').read().split('\n')
out={}
for l in open(os.path.join(H,'az_ui.tsv'),encoding='utf-8'):
    l=l.rstrip('\n')
    if '\t' in l: k,v=l.split('\t',1); out[k]=v
for keyf,valf,num in (('gloss.txt','gl_all.txt',False),('old_keys.txt','old_az.txt',False),('content1.txt','c1.txt',True),('content2.txt','c2.txt',True)):
    ks=keys(os.path.join(H,keyf))
    if num:
        for l in open(os.path.join(H,valf),encoding='utf-8'):
            l=l.rstrip('\n')
            if '\t' in l:
                n,v=l.split('\t',1); k=ks[int(n)-1]; out[k]=v
    else:
        vs=open(os.path.join(H,valf),encoding='utf-8').read().rstrip('\n').split('\n'); assert len(vs)==len(ks),(len(vs),len(ks))
        for k,v in zip(ks,vs): out[k]=v
for extra in ('az_q.tsv',):
    p=os.path.join(H,extra)
    if os.path.exists(p):
        for l in open(p,encoding='utf-8'):
            l=l.rstrip('\n')
            if '\t' in l: k,v=l.split('\t',1); out[k]=v
open(os.path.join(A,'i18n_az.tsv'),'w',encoding='utf-8').write(''.join(f'{k.replace(chr(10),"\\n")}\t{v}\n' for k,v in out.items()))
frag=open(os.path.join(H,'az_frag.tsv'),encoding='utf-8').read()
open(os.path.join(A,'i18n_az_frag.tsv'),'w',encoding='utf-8').write(frag)
print(len(out),'entries')

# English: интерфейс уроков (первые 184 строки az_ui.tsv) + числа
ks=[l.split('\t',1)[0] for l in open(os.path.join(H,'az_ui.tsv'),encoding='utf-8') if '\t' in l]
en=open(os.path.join(H,'en_ui.txt'),encoding='utf-8').read().rstrip('\n').split('\n'); assert len(en)==184,len(en)
eo=dict(zip(ks[:184],en))
eo.update({'Один':'One','Два':'Two','Три':'Three','Четыре':'Four','Пять':'Five','Шесть':'Six','Семь':'Seven','Во':'','Восемь':'Eight','Девять':'Nine','Десять':'Ten','Язык':'Language','Учиться':'Learn'})
eo.pop('Во')
for l in open(os.path.join(H,'en_extra.tsv'),encoding='utf-8'):
    l=l.rstrip('\n')
    if '\t' in l: k,v=l.split('\t',1); eo[k]=v
open(os.path.join(A,'i18n_en.tsv'),'w',encoding='utf-8').write(''.join(f'{k}\t{v}\n' for k,v in eo.items()))
open(os.path.join(A,'i18n_en_frag.tsv'),'w',encoding='utf-8').write(open(os.path.join(H,'en_frag.tsv'),encoding='utf-8').read())
print('en',len(eo))
