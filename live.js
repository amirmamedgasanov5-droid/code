/* Live-трекинг в браузере: YOLOv8 (onnxruntime-web) -> трекинг игроков и мяча.
   Настройки: зона поля, ворота (рисуются на видео), команды (по цвету, по образцам-тапам или вручную),
   ручное указание мяча (шаблонный трекер), «следить только за одной командой».
   События: пасы, перехваты, дриблинг, удары, сейвы, голы, предполагаемые фолы. */
const Live=(()=>{
  const LIBS=['lib/ort.wasm.min.js','https://cdn.jsdelivr.net/npm/onnxruntime-web@1.16.3/dist/ort.wasm.min.js'];
  const MODELS={640:'models/yolov8n.onnx',416:'models/yolov8n-416.onnx'};
  let N=640,sess={};
  let running=false,stream=null,cfg=null,vid=null;
  let st={mode:'auto',watch:'both',goals:[],roi:null,samples:[],tiles:1,thr:.3,sens:'field'};
  let tracks=[],nid=0,ball=null,ballT=0,hist=[],cur=null,cand=null,cc=0,lastCurT=0,pend=null,shotCool=0,drib=null,tool='none';
  let centers=[null,null],fps=0,lastLoop=0,tpl=null,drag=null;
  const px=document.createElement('canvas').getContext('2d',{willReadFrequently:true});
  const inC=document.createElement('canvas');const inX=inC.getContext('2d',{willReadFrequently:true});
  const now=()=>performance.now()/1000;
  const d3=(a,b)=>Math.hypot(a[0]-b[0],a[1]-b[1],a[2]-b[2]);

  function loadScript(urls){return new Promise((ok,no)=>{let i=0;const n=()=>{if(i>=urls.length)return no(new Error('Не удалось загрузить библиотеку '+urls[0]));
    const s=document.createElement('script');s.src=urls[i++];s.onload=ok;s.onerror=()=>{s.remove();n()};document.head.appendChild(s)};n()})}
  async function load(status){
    const n=st.tiles===0?416:640;
    if(sess[n]){N=n;inC.width=inC.height=N;return}
    status('Загрузка модели YOLOv8 (13 МБ)…');
    if(!window.ort)await loadScript(LIBS);
    ort.env.wasm.numThreads=1;ort.env.wasm.wasmPaths=new URL('lib/',location.href).href;
    sess[n]=await ort.InferenceSession.create(new URL(MODELS[n],location.href).href,{executionProviders:['wasm'],graphOptimizationLevel:'all'});
    N=n;inC.width=inC.height=N;
  }

  // ---------- детектор ----------
  function iou(a,b){const x1=Math.max(a.x,b.x),y1=Math.max(a.y,b.y),x2=Math.min(a.x+a.w,b.x+b.w),y2=Math.min(a.y+a.h,b.y+b.h);
    const i=Math.max(0,x2-x1)*Math.max(0,y2-y1);return i/(a.w*a.h+b.w*b.h-i+1e-9)}
  function nms(L,t){L.sort((a,b)=>b.s-a.s);const o=[];for(const d of L)if(o.every(k=>iou(k,d)<t))o.push(d);return o}
  async function runTile(v,sx,sy,sw,sh,out){
    const sc=Math.min(N/sw,N/sh),pw=sw*sc,ph=sh*sc,ox=(N-pw)/2,oy=(N-ph)/2;
    inX.fillStyle='#727272';inX.fillRect(0,0,N,N);inX.drawImage(v,sx,sy,sw,sh,ox,oy,pw,ph);
    const d=inX.getImageData(0,0,N,N).data,T=new Float32Array(3*N*N),M=N*N;
    for(let i=0,p=0;i<M;i++,p+=4){T[i]=d[p]/255;T[M+i]=d[p+1]/255;T[2*M+i]=d[p+2]/255}
    const r=await sess[N].run({images:new ort.Tensor('float32',T,[1,3,N,N])});
    const o=r[Object.keys(r)[0]].data,A=o.length/84|0;
    for(let i=0;i<A;i++){
      const sp=o[(4+0)*A+i],sb=o[(4+32)*A+i];
      if(sp<st.thr&&sb<.12)continue;
      const cx=o[i],cy=o[A+i],w=o[2*A+i],h=o[3*A+i];
      const x=(cx-w/2-ox)/sc+sx,y=(cy-h/2-oy)/sc+sy,W=w/sc,H=h/sc;
      if(sp>=st.thr)out.p.push({x,y,w:W,h:H,s:sp});
      if(sb>=.12)out.b.push({x,y,w:W,h:H,s:sb});
    }
  }
  async function detect(v){
    const vw=v.videoWidth,vh=v.videoHeight,R=st.roi?{x:st.roi.x1,y:st.roi.y1,w:st.roi.x2-st.roi.x1,h:st.roi.y2-st.roi.y1}:{x:0,y:0,w:vw,h:vh};
    const out={p:[],b:[]};
    if(st.tiles===2){const ov=R.w*.08,hw=R.w/2+ov;await runTile(v,R.x,R.y,hw,R.h,out);await runTile(v,R.x+R.w-hw,R.y,hw,R.h,out)}
    else await runTile(v,R.x,R.y,R.w,R.h,out);
    return{p:nms(out.p,.5).filter(d=>d.h>vh*.04),b:nms(out.b,.4)};
  }

  // ---------- цвет формы, команды ----------
  function torso(v,b){
    const{x,y,w,h}=b;px.canvas.width=8;px.canvas.height=8;
    try{px.drawImage(v,x+w*.28,y+h*.18,Math.max(4,w*.44),Math.max(4,h*.28),0,0,8,8);
      const d=px.getImageData(0,0,8,8).data;let r=0,g=0,bl=0;for(let i=0;i<d.length;i+=4){r+=d[i];g+=d[i+1];bl+=d[i+2]}
      return[r/64,g/64,bl/64]}catch(e){return null}
  }
  function cluster(){
    const T=tracks.filter(t=>t.col&&t.n>=3&&!t.manual);if(T.length<2)return;
    let a=T[0].col,b=T[0].col,m=-1;for(const p of T)for(const q of T){const d=d3(p.col,q.col);if(d>m){m=d;a=p.col;b=q.col}}
    let c=[a.slice(),b.slice()];
    for(let k=0;k<6;k++){const g=[[],[]];for(const t of T)g[d3(t.col,c[0])<=d3(t.col,c[1])?0:1].push(t.col);
      c=g.map((G,i)=>G.length?[0,1,2].map(j=>G.reduce((s,x)=>s+x[j],0)/G.length):c[i])}
    if(centers[0]&&d3(c[0],centers[1])+d3(c[1],centers[0])<d3(c[0],centers[0])+d3(c[1],centers[1]))c=[c[1],c[0]];
    centers=c;return c;
  }
  function classify(){
    const c=st.mode==='auto'?cluster():null;
    for(const t of tracks){
      if(t.manual){t.team=t.manual.team;t.role=t.manual.role;continue}
      t.role=null;t.team=null;if(!t.col)continue;
      if(st.mode==='one')t.team=0;
      else if(st.mode==='auto')t.team=c?(d3(t.col,c[0])<=d3(t.col,c[1])?0:1):0;
      else if(st.mode==='samples'&&st.samples.length){
        let best=null,bd=1e9;for(const s of st.samples){const d=d3(t.col,s.c);if(d<bd){bd=d;best=s}}
        if(bd<80){t.team=best.team;t.role=best.role||null}
      }
    }
  }
  const watched=t=>t.team!=null&&t.team>=0&&(st.watch==='both'||+st.watch===t.team);

  // ---------- трекер игроков ----------
  function track(dets,v,t){
    for(const tr of tracks){tr.miss++;tr.seen=false}
    const used=new Set(),di=new Set(),pairs=[];
    dets.forEach((d,i)=>tracks.forEach((tr,j)=>{const dd=Math.hypot(tr.cx-(d.x+d.w/2),tr.fy-(d.y+d.h))/Math.max(d.h,tr.h,30);if(dd<.9)pairs.push([dd,i,j])}));
    pairs.sort((p,q)=>p[0]-q[0]);
    for(const[,i,j]of pairs){if(di.has(i)||used.has(j))continue;di.add(i);used.add(j);upd(tracks[j],dets[i],v,t)}
    dets.forEach((d,i)=>{if(di.has(i))return;const tr={id:++nid,cx:0,fy:0,w:0,h:0,col:null,n:0,miss:0,team:null,role:null,up:t,lie:0,cool:0};tracks.push(tr);upd(tr,d,v,t)});
    const keep=Math.max(10,fps*3);
    tracks.filter(tr=>tr.miss>keep).forEach(tr=>cfg.onLost&&cfg.onLost(tr.id));
    tracks=tracks.filter(tr=>tr.miss<=keep);
  }
  function upd(tr,d,v,t){
    tr.cx=d.x+d.w/2;tr.fy=d.y+d.h;tr.w=d.w;tr.h=d.h;tr.miss=0;tr.seen=true;tr.n++;tr.box=d;
    if(tr.n%3===1){const c=torso(v,d);if(c)tr.col=tr.col?tr.col.map((u,i)=>u*.8+c[i]*.2):c}
    const asp=d.w/d.h;
    if(asp<.8){tr.up=t;tr.lie=0}else if(asp>1.15)tr.lie++;else tr.lie=Math.max(0,tr.lie-1);
  }

  // ---------- мяч: детектор + шаблонный трекер по тапу ----------
  const PS=16;
  function grab(v,x,y,r){px.canvas.width=r*2;px.canvas.height=r*2;try{px.drawImage(v,x-r,y-r,r*2,r*2,0,0,r*2,r*2);return px.getImageData(0,0,r*2,r*2).data}catch(e){return null}}
  function setTemplate(v,x,y){const d=grab(v,x,y,PS/2);if(d)tpl={d:Float32Array.from(d),x,y,lost:0,vx:0,vy:0}}
  function matchBall(v){
    if(!tpl)return null;
    const vx=tpl.vx||0,vy=tpl.vy||0,cx=tpl.x+vx,cy=tpl.y+vy;
    const R=Math.min(260,Math.round(Math.max(PS*3,v.videoWidth*.1)+Math.hypot(vx,vy)*.8+tpl.lost*40)),S=R*2+PS;
    const d=grab(v,cx,cy,S/2);if(!d)return null;
    let best=1e18,bx=0,by=0;
    const step=S>150?3:2;
    for(let y=0;y<=S-PS;y+=step)for(let x=0;x<=S-PS;x+=step){
      let s=0;for(let j=0;j<PS;j+=2){const ro=((y+j)*S+x)*4,to=(j*PS)*4;for(let i=0;i<PS;i+=2){const a=ro+i*4,b=to+i*4;
        const e0=d[a]-tpl.d[b],e1=d[a+1]-tpl.d[b+1],e2=d[a+2]-tpl.d[b+2];s+=e0*e0+e1*e1+e2*e2}}
      if(s<best){best=s;bx=x;by=y}
    }
    const per=best/((PS/2)*(PS/2)*3);
    if(per>1400){tpl.lost++;return null}
    const nx=cx-S/2+bx+PS/2,ny=cy-S/2+by+PS/2;
    tpl.vx=(nx-tpl.x)*.6+vx*.4;tpl.vy=(ny-tpl.y)*.6+vy*.4;tpl.x=nx;tpl.y=ny;tpl.lost=0;
    return{x:nx,y:ny,score:.5,tpl:true};
  }

  // ---------- логика событий ----------
  const ctr=g=>[(g.x1+g.x2)/2,(g.y1+g.y2)/2];
  function logic(v,t){
    const vw=v.videoWidth,act=tracks.filter(tr=>tr.seen&&watched(tr));
    if(ball){
      let best=null,bd=1e9;
      for(const tr of act){const d=Math.hypot(tr.cx-ball.x,tr.fy-ball.y-tr.h*.1)/tr.h;if(d<bd){bd=d;best=tr}}
      const PR=st.sens==='room'?{hold:1.1,sp:.12,cos:.7}:{hold:.75,sp:.35,cos:.82};
      const h=bd<PR.hold?best:null;
      if(h){
        if(cur&&h.id===cur.id){cand=null;cc=0;lastCurT=t;
          // дриблинг: игрок с мячом прошёл > 1.5 роста и рядом был соперник
          if(!drib||drib.id!==h.id)drib={id:h.id,x:h.cx,y:h.fy,opp:0,cool:drib?drib.cool:0};
          if(act.some(o=>o.team!==h.team&&Math.hypot(o.cx-h.cx,o.fy-h.fy)<h.h*1.1))drib.opp=t;
          if(t>drib.cool&&t-drib.opp<1.5&&Math.hypot(h.cx-drib.x,h.fy-drib.y)>h.h*1.5){cfg.onEvent({type:'dribble',a:h.id,t});drib={id:h.id,x:h.cx,y:h.fy,opp:0,cool:t+3}}
        }else{
          if(cand&&cand.id===h.id)cc++;else{cand=h;cc=1}
          if(cc>=2){if(cur&&t-lastCurT<3)cfg.onEvent({type:'pass',a:cur.id,b:h.id,t});cur=h;cand=null;cc=0;lastCurT=t;drib=null}
        }
      }
    }
    // удар по воротам: мяч летит быстро в сторону нарисованных ворот
    if(st.goals.length&&ball&&hist.length>3&&t>shotCool&&!pend){
      const o=hist.find(p=>t-p.t<.6)||hist[0],dt=t-o.t;
      if(dt>.12){const vx=(ball.x-o.x)/dt,vy=(ball.y-o.y)/dt,sp=Math.hypot(vx,vy)/vw;
        if(sp>(st.sens==='room'?.12:.35))for(const g of st.goals){
          const c=ctr(g),dx=c[0]-ball.x,dy=c[1]-ball.y,cos=(vx*dx+vy*dy)/(Math.hypot(vx,vy)*Math.hypot(dx,dy)+1e-9);
          const sh=cur&&cur.team!==g.def?cur:null;
          if(cos>(st.sens==='room'?.7:.82)&&sh){pend={t,g,shooter:sh.id,zone:0,saved:null};shotCool=t+3;break}
        }}
    }
    if(pend){
      const p=pend,g=p.g,m=Math.max(g.x2-g.x1,g.y2-g.y1)*.15;
      if(ball&&ball.x>g.x1-m&&ball.x<g.x2+m&&ball.y>g.y1-m&&ball.y<g.y2+m)p.zone=t;
      if(ball)for(const tr of tracks){if(tr.seen&&tr.role==='gk'&&tr.team===g.def&&Math.hypot(tr.cx-ball.x,tr.fy-tr.h*.5-ball.y)<tr.h*.8)p.saved=tr.id}
      const lost=!ball||t-ballT>.5;
      if(p.saved&&!(p.zone&&lost)&&t-p.t>.6){cfg.onEvent({type:'shot_on',a:p.shooter,t});cfg.onEvent({type:'save',a:p.saved,t});pend=null}
      else if(p.zone&&lost&&t-p.zone>.5){cfg.onEvent({type:'goal',a:p.shooter,t,review:true});pend=null}
      else if(t-p.t>2.5){cfg.onEvent({type:p.zone?'shot_on':'shot_off',a:p.shooter,t});pend=null}
    }
    // предположительный фол
    for(const tr of act){
      if(tr.lie>=3&&t-tr.up<2&&t>tr.cool){
        let best=null,bd=1e9;for(const o of act){if(o.team===tr.team)continue;const d=Math.hypot(o.cx-tr.cx,o.fy-tr.fy)/tr.h;if(d<bd){bd=d;best=o}}
        if(best&&bd<1.6){cfg.onEvent({type:'foul',a:best.id,b:tr.id,t,review:true});tr.cool=t+6}
      }
    }
  }

  // ---------- цикл ----------
  async function loop(){
    if(!running)return;
    const v=vid,t0=now();
    if(v.readyState>=2&&!v.paused&&v.videoWidth){
      let r={p:[],b:[]};try{r=await detect(v)}catch(e){cfg.status('⚠ '+(e.message||e))}
      const t=t0;
      track(r.p,v,t);classify();
      const B=r.b.sort((a,b)=>b.s-a.s)[0];
      if(B){const x=B.x+B.w/2,y=B.y+B.h/2;ball={x,y,score:B.s};ballT=t;hist.push({t,x,y});if(tpl||st.tplAuto)setTemplate(v,x,y)}
      else{const m=matchBall(v);if(m){ball=m;ballT=t;hist.push({t,x:m.x,y:m.y})}else if(t-ballT>.8)ball=null}
      while(hist.length&&t-hist[0].t>1.2)hist.shift();
      logic(v,t);
      const dt=now()-lastLoop;lastLoop=now();fps=fps?fps*.8+(1/dt)*.2:1/dt;
      cfg.onFrame&&cfg.onFrame({tracks,ball,vw:v.videoWidth,vh:v.videoHeight,fps});
      redraw();
    }
    setTimeout(loop,10);
  }

  // ---------- оверлей и инструменты настройки ----------
  const TOOLS={roi:'Обведите на видео зону поля (где идёт игра) — так игроки и мяч будут крупнее',
    goal0:'Обведите ворота, которые защищает команда A',goal1:'Обведите ворота, которые защищает команда B',
    ball:'Нажмите на мяч в видео — дальше он будет отслеживаться по внешнему виду',
    team0:'Нажимайте на игроков команды A',team1:'Нажимайте на игроков команды B',
    gk0:'Нажмите на вратаря команды A',gk1:'Нажмите на вратаря команды B',ignore:'Нажимайте на судью и тех, кого не нужно учитывать'};
  function view(){const v=vid,cw=v.clientWidth,ch=v.clientHeight,k=Math.min(cw/v.videoWidth,ch/v.videoHeight);return{k,ox:(cw-v.videoWidth*k)/2,oy:(ch-v.videoHeight*k)/2}}
  function redraw(){
    const c=cfg&&cfg.overlay,v=vid;if(!c||!v||!v.videoWidth)return;
    const w=v.clientWidth,h=v.clientHeight;if(c.width!==w||c.height!==h){c.width=w;c.height=h}
    const x=c.getContext('2d'),V=view(),k=V.k;x.setTransform(1,0,0,1,0,0);x.clearRect(0,0,w,h);x.setTransform(k,0,0,k,V.ox,V.oy);
    const L=n=>n/k;x.lineWidth=L(2);x.font=L(12)+'px system-ui';
    const rect=(r,col,txt,dash)=>{x.setLineDash(dash?[L(6),L(4)]:[]);x.strokeStyle=col;x.strokeRect(r.x1,r.y1,r.x2-r.x1,r.y2-r.y1);x.setLineDash([]);if(txt){x.fillStyle=col;x.fillText(txt,r.x1+L(3),r.y1-L(4))}};
    if(st.roi)rect(st.roi,'#ffd84d','зона поля',true);
    st.goals.forEach(g=>rect(g,cfg.colors[g.def],'ворота '+'AB'[g.def]));
    for(const tr of tracks){if(!tr.seen)continue;const b=tr.box,on=watched(tr);
      x.globalAlpha=on||tr.team==null?1:.35;
      x.strokeStyle=tr.team==null?'#bbb':tr.team<0?'#666':cfg.colors[tr.team];x.lineWidth=L(tr.role==='gk'?4:2);x.strokeRect(b.x,b.y,b.w,b.h);
      x.fillStyle=x.strokeStyle;x.fillText((tr.label||('#'+tr.id))+(tr.role==='gk'?' 🧤':''),b.x+L(2),b.y-L(3));x.globalAlpha=1}
    if(ball){x.beginPath();x.arc(ball.x,ball.y,L(8),0,7);x.strokeStyle='#fff';x.lineWidth=L(3);x.stroke()}
    if(drag){x.setLineDash([L(4),L(3)]);x.lineWidth=L(2);x.strokeStyle='#fff';x.strokeRect(drag.x1,drag.y1,drag.x2-drag.x1,drag.y2-drag.y1);x.setLineDash([])}
  }
  function bindOverlay(){
    const c=cfg.overlay;if(c._b)return;c._b=1;
    const P=e=>{const b=c.getBoundingClientRect(),V=view();return{x:(e.clientX-b.left-V.ox)/V.k,y:(e.clientY-b.top-V.oy)/V.k}};
    c.addEventListener('pointerdown',e=>{if(tool==='none')return;const p=P(e);drag={x1:p.x,y1:p.y,x2:p.x,y2:p.y};c.setPointerCapture(e.pointerId)});
    c.addEventListener('pointermove',e=>{if(!drag)return;const p=P(e);drag.x2=p.x;drag.y2=p.y;redraw()});
    c.addEventListener('pointerup',e=>{
      if(!drag)return;const d=drag;drag=null;const p=P(e),moved=Math.hypot(d.x2-d.x1,d.y2-d.y1)>12;
      const R={x1:Math.min(d.x1,d.x2),y1:Math.min(d.y1,d.y2),x2:Math.max(d.x1,d.x2),y2:Math.max(d.y1,d.y2)};
      if(tool==='roi'&&moved)st.roi=R;
      else if((tool==='goal0'||tool==='goal1')&&moved){const def=+tool.slice(-1);st.goals=st.goals.filter(g=>g.def!==def).concat([{...R,def}])}
      else if(tool==='ball'){setTemplate(vid,p.x,p.y);ball={x:p.x,y:p.y,score:1};ballT=now()}
      else if(!moved&&/^(team|gk|ignore)/.test(tool)){
        let best=null,ba=1e18;for(const tr of tracks){if(!tr.seen)continue;const b=tr.box;
          if(p.x>=b.x&&p.x<=b.x+b.w&&p.y>=b.y&&p.y<=b.y+b.h&&b.w*b.h<ba){ba=b.w*b.h;best=tr}}
        if(best){
          const m=tool==='ignore'?{team:-1,role:null}:tool.startsWith('gk')?{team:+tool.slice(-1),role:'gk'}:{team:+tool.slice(-1),role:null};
          best.manual=m;best.team=m.team;best.role=m.role;
          if(best.col){st.samples.push({c:best.col.slice(),team:m.team,role:m.role});if(st.samples.length>80)st.samples.shift()}
        }
      }
      redraw();cfg.onSettings&&cfg.onSettings(api.get());
    });
  }

  const api={
    attach(c,v){cfg=c;vid=v;bindOverlay();redraw()},
    set(s){const t=st.tiles;st={...st,...s};if(running&&st.tiles!==t)load(cfg.status);redraw()},
    get(){return JSON.parse(JSON.stringify(st))},
    tool(n){tool=n;if(cfg&&cfg.overlay){cfg.overlay.style.pointerEvents=n==='none'?'none':'auto';cfg.overlay.style.cursor='crosshair'}return TOOLS[n]||''},
    clearTeams(){st.samples=[];tracks.forEach(t=>t.manual=null)},
    redraw,
    async startCamera(c,v){
      api.attach(c,v);c.status('Запрос камеры…');
      if(!navigator.mediaDevices||!navigator.mediaDevices.getUserMedia)throw new Error('Камера недоступна: откройте страницу напрямую по HTTPS, не внутри встроенного окна.');
      stream=await navigator.mediaDevices.getUserMedia({video:{facingMode:{ideal:'environment'},width:{ideal:1920},height:{ideal:1080}},audio:false});
      v.srcObject=stream;v.muted=true;v.playsInline=true;await v.play();return go();
    },
    async startVideo(c,v){api.attach(c,v);if(v.paused)await v.play().catch(()=>{});return go()},
    stop(){running=false;if(stream){stream.getTracks().forEach(t=>t.stop());stream=null}},
    isRunning:()=>running
  };
  async function go(){
    await load(cfg.status);
    tracks=[];ball=null;hist=[];cur=null;pend=null;centers=[null,null];running=true;cfg.status('Трекинг запущен');loop();
  }
  return api;
})();
