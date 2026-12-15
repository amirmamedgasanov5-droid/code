import re,sqlite3,collections,sys,os
d={}
for l in open('dict.txt'):
    if '=' in l:
        k,v=l.rstrip('\n').split('=',1); d[k]=v
ov={}
if os.path.exists('over.txt'):
    for l in open('over.txt'):
        if '=' in l:
            k,v=l.rstrip('\n').split('=',1); ov[k.strip().lower()]=v.strip()
PR=['you','them','him','us','me','her','it','they','he','she','we','i']
CASES={
 'for':   dict(zip(PR,['для вас','для них','для него','для нас','для меня','для неё','для этого'])),
 'to':    dict(zip(PR,['вам','им','ему','нам','мне','ей','этому'])),
 'from':  dict(zip(PR,['от вас','от них','от него','от нас','от меня','от неё','от этого'])),
 'with':  dict(zip(PR,['с вами','с ними','с ним','с нами','со мной','с ней','с этим'])),
 'upon':  dict(zip(PR,['на вас','на них','на него','на нас','на меня','на неё','на это'])),
 'on':    dict(zip(PR,['на вас','на них','на него','на нас','на меня','на неё','на это'])),
 'over':  dict(zip(PR,['над вами','над ними','над ним','над нами','надо мной','над ней','над этим'])),
 'in':    dict(zip(PR,['в вас','в них','в нём','в нас','во мне','в ней','в этом'])),
 'against':dict(zip(PR,['против вас','против них','против него','против нас','против меня','против неё','против этого'])),
 'before':dict(zip(PR,['до вас','до них','до него','до нас','до меня','до неё','до этого'])),
 'after': dict(zip(PR,['после вас','после них','после него','после нас','после меня','после неё','после этого'])),
 'among': dict(zip(PR,['среди вас','среди них','среди него','среди нас','среди меня','среди неё','среди этого'])),
 'between':dict(zip(PR,['между вами','между ними','между ним','между нами','между мной','между ней','между этим'])),
 'besides':dict(zip(PR,['помимо вас','помимо него','помимо него','помимо нас','помимо меня','помимо неё','помимо этого'])),
 'about': dict(zip(PR,['о вас','о них','о нём','о нас','обо мне','о ней','об этом'])),
 'of':    dict(zip(PR,['из вас','из них','из него','из нас','из меня','из неё','из этого'])),
 'by':    dict(zip(PR,['вами','ими','им','нами','мной','ней','этим'])),
 'at':    dict(zip(PR,['у вас','у них','у него','у нас','у меня','у неё','у этого'])),
 'without':dict(zip(PR,['без вас','без них','без него','без нас','без меня','без неё','без этого'])),
 'behind':dict(zip(PR,['позади вас','позади них','позади него','позади нас','позади меня','позади неё','позади этого'])),
 'towards':dict(zip(PR,['к вам','к ним','к нему','к нам','ко мне','к ней','к этому'])),
 'unto':  dict(zip(PR,['к вам','к ним','к нему','к нам','ко мне','к ней','к этому'])),
 'like':  dict(zip(PR,['как вы','как они','как он','как мы','как я','как она','как это'])),
 'as':    dict(zip(PR,['как вы','как они','как он','как мы','как я','как она','как это'])),
 'into':  dict(zip(PR,['в вас','в них','в него','в нас','во мне','в неё','в это'])),
 'under': dict(zip(PR,['под вами','под ними','под ним','под нами','подо мной','под ней','под этим'])),
 'near':  dict(zip(PR,['близ вас','близ них','близ него','близ нас','близ меня','близ неё','близ этого'])),
 'beside':dict(zip(PR,['рядом с вами','рядом с ними','рядом с ним','рядом с нами','рядом со мной','рядом с ней','рядом с этим'])),
}
ALLAH={'to':'к Аллаху','for':'для Аллаха','from':'от Аллаха','in':'в Аллаха','with':'с Аллахом','by':'Аллахом','on':'на Аллаха','upon':'на Аллаха','against':'против Аллаха','besides':'помимо Аллаха','about':'об Аллахе','of':'Аллаха','at':'у Аллаха','before':'до Аллаха','after':'после Аллаха','without':'без Аллаха','towards':'к Аллаху','between':'между Аллахом','over':'над Аллахом'}
FUNC=set('to of in on from by with for is are was were do does did the a an will be has have had at into as they he you we it and that this who'.split())
PLURAL_SUBJ={'they','we','you'}
POSS={'our':('наш','наша','наше','наши'),'your':('ваш','ваша','ваше','ваши'),'my':('мой','моя','моё','мои'),'thy':('твой','твоя','твоё','твои')}
PLUR={'лица','дома','города','пути','уши','знамения','деяния','имена','создания','творения','поколения','доказательства','чудеса','послания','блага','милости','благодеяния','решения','мнения','желания','сомнения','украшения','наказания','испытания','обещания','слова','имущества','уделы','удел'}
def poss(p,nxt):
    m,f,n,pl=POSS[p]
    w=nxt.split(' ')[0].strip('()')
    if w in PLUR or w.endswith(('ы','и','ья')) and not w.endswith(('ий','ый')): return pl
    if w.endswith(('а','я')): return f
    if w.endswith(('о','е')): return n
    return m
VT={}
for l in open('vt.txt'):
    if '=' in l:
        k,v=l.rstrip('\n').split('=',1); VT[k]=v.split('|')
SUBJ={'i':0,'he':1,'she':1,'it':1,'we':2,'you':3,'they':4}
def tok(s): return re.findall(r"[A-Za-z][A-Za-z'’\-]*|\(|\)|\[|\]|[^\sA-Za-z()\[\]]+",s)
def tr(g):
    key=g.strip().lower()
    if key in ov: return ov[key]
    ts=tok(g.strip())
    # drop parenthesised function-word groups, unwrap brackets
    out=[];i=0
    while i<len(ts):
        t=ts[i]
        if t=='(':
            j=i+1; inner=[]
            while j<len(ts) and ts[j]!=')': inner.append(ts[j]); j+=1
            words=[x.lower() for x in inner if re.match(r"[A-Za-z]",x)]
            if words and all(w in FUNC for w in words): pass
            else: out+=['(']+inner+[')']
            i=j+1; continue
        if t in '[]': i+=1; continue
        out.append(t); i+=1
    toks=out
    res=[];i=0
    low=[t.lower() for t in toks]
    while i<len(toks):
        t=low[i]
        if t in CASES and i+1<len(toks) and low[i+1] in CASES[t]:
            res.append(CASES[t][low[i+1]]); i+=2; continue
        if t in ALLAH and i+1<len(toks) and low[i+1] in ('allah',):
            res.append(ALLAH[t]); i+=2; continue
        if t in ('allah',) and i+1<len(toks) and False: pass
        w=toks[i]
        if t in SUBJ and i+1<len(toks) and low[i+1] in VT:
            sub={'i':'я','he':'он','she':'она','it':'оно','we':'мы','you':'вы','they':'они'}[t]
            if t=='he' and w=='He' and i==0: sub='Он'
            res.append(sub+' '+VT[low[i+1]][SUBJ[t]]); i+=2; continue
        if t in POSS and i+1<len(toks) and re.match(r"[A-Za-z]",toks[i+1]):
            nx=d.get(low[i+1],toks[i+1]); res.append(poss(t,nx)); i+=1; continue
        if re.match(r"[A-Za-z]",w):
            r=d.get(t,w)
            if w in ('Him','His'): r={'Him':'Его','His':'Его'}[w]
            if w=='He' and i>0: r='Он'
            if i>0 and low[i-1] in PLURAL_SUBJ and r.endswith('л') and ' ' not in r: r+='и'
            if i>0 and low[i-1]=='she' and r.endswith('л') and ' ' not in r: r+='а'
            res.append(r)
        else: res.append(w)
        i+=1
    r=' '.join(x for x in res if x!='')
    r=re.sub(r"\(\s+","(",r); r=re.sub(r"\s+\)",")",r); r=re.sub(r"\s+([,.;:!?])",r"\1",r)
    r=re.sub(r"\s+"," ",r).strip()
    if not r:
        r=' '.join(d.get(x.lower(),x) for x in tok(g.strip()) if re.match(r'[A-Za-z]',x)).strip() or g
    return r
if __name__=='__main__':
    c=sqlite3.connect('/home/user/code/app/src/main/assets/sakina_data.db')
    cnt=collections.Counter(v.strip() for (v,) in c.execute("select v from arr where name like 'wbw\\_%' escape '\\'"))
    a=int(sys.argv[1]) if len(sys.argv)>1 else 0; b=int(sys.argv[2]) if len(sys.argv)>2 else 0
    if b:
        for k,v in cnt.most_common()[a:b]: print(f"{k}=>{tr(k)}")
    else:
        with open('wbw_ru.tsv','w') as f:
            for k in sorted(cnt):
                r=tr(k)
                f.write(f"{k}\t{r}\n")
        print(len(cnt))
