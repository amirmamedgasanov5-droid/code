/* Live-трекинг в браузере: TensorFlow.js + COCO-SSD (люди, мяч) -> трекинг, команды по цвету формы,
   владение мячом, пасы / перехваты / удары / голы и ПРЕДПОЛОЖИТЕЛЬНЫЕ фолы (падение игрока рядом с соперником).
   Источник: камера планшета или загруженное видео. Подключается из index.html как window.Live. */
const Live=(()=>{
  const LIBS=[['lib/tf.min.js','https://cdn.jsdelivr.net/npm/@tensorflow/tfjs@4.22.0/dist/tf.min.js'],
              ['lib/coco-ssd.min.js','https://cdn.jsdelivr.net/npm/@tensorflow-models/coco-ssd@2.2.3/dist/coco-ssd.min.js']];
  let model=null,running=false,stream=null,cfg=null;
  let tracks=[],nid=0,ball=null,ballT=0,hist=[],cur=null,cand=null,cc=0,lastCurT=0,pendShot=null,shotCool=0,swap=false;
  let centers=[null,null],fps=0,lastLoop=0;
  const px=document.createElement('canvas').getContext('2d',{willReadFrequently:true});

  function loadScript(urls){return new Promise((ok,no)=>{let i=0;const n=()=>{if(i>=urls.length)return no(new Error('не удалось загрузить '+urls[0]));
    const s=document.createElement('script');s.src=urls[i++];s.onload=ok;s.onerror=()=>{s.remove();n()};document.head.appendChild(s)};n()})}
  async function load(st){
    if(model)return;
    st('Загрузка модели…');
    if(!window.tf)await loadScript(LIBS[0]);
    if(!window.cocoSsd)await loadScript(LIBS[1]);
    model=await cocoSsd.load({modelUrl:new URL('models/coco/model.json',location.href).href});
  }
  const now=()=>performance.now()/1000;
  const dist=(a,b)=>Math.hypot(a[0]-b[0],a[1]-b[1],a[2]-b[2]);

  function torso(v,b){
    const [x,y,w,h]=b;px.canvas.width=8;px.canvas.height=8;
    try{px.drawImage(v,x+w*.28,y+h*.18,Math.max(4,w*.44),Math.max(4,h*.28),0,0,8,8);
      const d=px.getImageData(0,0,8,8).data;let r=0,g=0,bl=0;for(let i=0;i<d.length;i+=4){r+=d[i];g+=d[i+1];bl+=d[i+2]}
      return[r/64,g/64,bl/64]}catch(e){return null}
  }
  function cluster(){ // 2-means по цвету формы
    const T=tracks.filter(t=>t.col&&t.n>=3);if(T.length<2)return;
    let a=T[0].col,b=T[0].col,m=-1;for(const p of T)for(const q of T){const d=dist(p.col,q.col);if(d>m){m=d;a=p.col;b=q.col}}
    let c=[a.slice(),b.slice()];
    for(let k=0;k<6;k++){const g=[[],[]];for(const t of T)g[dist(t.col,c[0])<=dist(t.col,c[1])?0:1].push(t.col);
      c=g.map((G,i)=>G.length?[0,1,2].map(j=>G.reduce((s,x)=>s+x[j],0)/G.length):c[i])}
    if(centers[0]&&dist(c[0],centers[1])+dist(c[1],centers[0])<dist(c[0],centers[0])+dist(c[1],centers[1]))c=[c[1],c[0]];
    centers=c;
    for(const t of tracks)if(t.col){const k=dist(t.col,c[0])<=dist(t.col,c[1])?0:1;t.team=swap?1-k:k}
  }

  function track(dets,v,t){
    for(const tr of tracks){tr.miss++;tr.seen=false}
    const used=new Set();
    const pairs=[];
    dets.forEach((d,i)=>{const[x,y,w,h]=d.bbox;tracks.forEach((tr,j)=>{
      const dd=Math.hypot(tr.cx-(x+w/2),tr.fy-(y+h))/Math.max(h,tr.h,30);if(dd<.8)pairs.push([dd,i,j])})});
    pairs.sort((p,q)=>p[0]-q[0]);
    const di=new Set();
    for(const[,i,j]of pairs){if(di.has(i)||used.has(j))continue;di.add(i);used.add(j);upd(tracks[j],dets[i].bbox,v,t)}
    dets.forEach((d,i)=>{if(di.has(i))return;const tr={id:++nid,cx:0,fy:0,w:0,h:0,col:null,n:0,miss:0,team:null,up:t,lie:0,cool:0,first:t};tracks.push(tr);upd(tr,d.bbox,v,t)});
    const dead=tracks.filter(tr=>tr.miss>Math.max(12,fps*3));
    dead.forEach(tr=>cfg.onLost&&cfg.onLost(tr.id));
    tracks=tracks.filter(tr=>tr.miss<=Math.max(12,fps*3));
  }
  function upd(tr,b,v,t){
    const[x,y,w,h]=b;tr.cx=x+w/2;tr.fy=y+h;tr.w=w;tr.h=h;tr.miss=0;tr.seen=true;tr.n++;tr.box=b;
    if(tr.n%3===1){const c=torso(v,b);if(c)tr.col=tr.col?tr.col.map((u,i)=>u*.8+c[i]*.2):c}
    const asp=w/h;
    if(asp<.8){tr.up=t;tr.lie=0}else if(asp>1.15)tr.lie++;else tr.lie=Math.max(0,tr.lie-1);
  }

  function logic(v,t){
    const vw=v.videoWidth,vh=v.videoHeight;
    const act=tracks.filter(tr=>tr.seen&&tr.team!=null);
    // владение
    if(ball){
      let best=null,bd=1e9;
      for(const tr of act){const d=Math.hypot(tr.cx-ball.x,tr.fy-ball.y-tr.h*.1)/tr.h;if(d<bd){bd=d;best=tr}}
      const h=bd<.7?best:null;
      if(h){
        if(cur&&h.id===cur.id){cand=null;cc=0;lastCurT=t}
        else{if(cand&&cand.id===h.id)cc++;else{cand=h;cc=1}
          if(cc>=2){if(cur&&t-lastCurT<3&&cfg.onEvent)cfg.onEvent({type:'pass',a:cur.id,b:h.id,t});cur=h;cand=null;cc=0;lastCurT=t}}
      }
    }
    // удар / гол: быстрый полёт мяча к воротам стороны, чей игрок владел мячом
    if(ball&&hist.length>3&&cur&&t>shotCool&&!pendShot){
      const o=hist.find(p=>t-p.t<.5)||hist[0],dt=t-o.t;
      if(dt>.15){const vx=(ball.x-o.x)/dt,sp=Math.hypot(ball.x-o.x,ball.y-o.y)/dt/vw;
        const dir=cur.team===0?1:-1;
        if(sp>.55&&vx*dir>0&&Math.abs(vx)/vw>.4){pendShot={t,team:cur.team,id:cur.id,dir,zone:0,gone:0};shotCool=t+3}}
    }
    if(pendShot){
      const p=pendShot,edge=p.dir>0?vw*.88:vw*.12;
      if(ball){if((p.dir>0?ball.x>edge:ball.x<edge)&&Math.abs(ball.y-vh*.5)<vh*.25){p.zone=t;p.gone=0}}
      const lost=!ball||t-ballT>.5;
      if(p.zone&&lost&&t-p.zone>.6){cfg.onEvent({type:'goal',a:p.id,t,review:true});pendShot=null}
      else if(t-p.t>2.5){cfg.onEvent({type:p.zone?'shot_on':'shot_off',a:p.id,t});pendShot=null}
    }
    // предположительный фол: игрок упал рядом с соперником
    for(const tr of act){
      if(tr.lie>=4&&t-tr.up<2&&t>tr.cool){
        let best=null,bd=1e9;
        for(const o of act){if(o.team===tr.team)continue;const d=Math.hypot(o.cx-tr.cx,o.fy-tr.fy)/tr.h;if(d<bd){bd=d;best=o}}
        if(best&&bd<1.6){cfg.onEvent({type:'foul',a:best.id,b:tr.id,t,review:true});tr.cool=t+6}
      }
    }
  }

  async function loop(v){
    if(!running)return;
    const t0=now();
    if(v.readyState>=2&&!v.paused&&v.videoWidth){
      let dets=[];try{dets=await model.detect(v,25,.3)}catch(e){}
      const t=cfg.time?cfg.time():t0;
      const P=dets.filter(d=>d.class==='person'&&d.bbox[3]>v.videoHeight*.05);
      const B=dets.filter(d=>d.class==='sports ball').sort((a,b)=>b.score-a.score)[0];
      track(P,v,t);cluster();
      if(B){const x=B.bbox[0]+B.bbox[2]/2,y=B.bbox[1]+B.bbox[3]/2;ball={x,y,score:B.score};ballT=t;hist.push({t,x,y});while(hist.length&&t-hist[0].t>1.2)hist.shift()}
      else if(t-ballT>.8){ball=null}
      logic(v,t);
      fps=fps*.8+.2/Math.max(.001,now()-lastLoop);lastLoop=now();
      cfg.onFrame&&cfg.onFrame({tracks,ball,vw:v.videoWidth,vh:v.videoHeight,fps:1/(fps||1)});
      overlay(v);
    }
    setTimeout(()=>loop(v),Math.max(0,60-(now()-t0)*1000));
  }
  function overlay(v){
    const c=cfg.overlay;if(!c)return;const w=v.clientWidth,h=v.clientHeight;
    if(c.width!==w||c.height!==h){c.width=w;c.height=h}
    const x=c.getContext('2d'),k=w/v.videoWidth;x.clearRect(0,0,w,h);
    for(const tr of tracks){if(!tr.seen)continue;const[a,b,cw,ch]=tr.box;
      x.strokeStyle=tr.team==null?'#aaa':cfg.colors[tr.team];x.lineWidth=2;x.strokeRect(a*k,b*k,cw*k,ch*k);
      x.fillStyle=x.strokeStyle;x.font='12px system-ui';x.fillText(tr.label||('#'+tr.id),a*k+2,b*k-3)}
    if(ball){x.beginPath();x.arc(ball.x*k,ball.y*k,8,0,7);x.strokeStyle='#fff';x.lineWidth=3;x.stroke()}
  }

  return{
    async startCamera(c){
      cfg=c;c.status('Запрос камеры…');
      if(!navigator.mediaDevices||!navigator.mediaDevices.getUserMedia)throw new Error('Камера недоступна: откройте страницу напрямую по HTTPS, а не внутри встроенного окна.');
      stream=await navigator.mediaDevices.getUserMedia({video:{facingMode:{ideal:'environment'},width:{ideal:1280}},audio:false});
      const v=c.video;v.srcObject=stream;v.muted=true;v.playsInline=true;await v.play();
      return this._go(v);
    },
    async startVideo(c){cfg=c;const v=c.video;if(v.paused)await v.play().catch(()=>{});return this._go(v)},
    async _go(v){
      await load(cfg.status);
      tracks=[];ball=null;hist=[];cur=null;pendShot=null;centers=[null,null];running=true;cfg.status('Трекинг запущен');loop(v);
    },
    stop(){running=false;if(stream){stream.getTracks().forEach(t=>t.stop());stream=null}
      if(cfg&&cfg.overlay)cfg.overlay.getContext('2d').clearRect(0,0,9999,9999)},
    swapTeams(){swap=!swap},
    isRunning:()=>running
  };
})();
