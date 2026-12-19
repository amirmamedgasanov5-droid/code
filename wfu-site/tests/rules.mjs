import assert from 'node:assert/strict';
import { mkUser, clearAll, launch, newPage, sleep } from './lib.mjs';
await clearAll();
const owner = await mkUser('amirmamedgasanov5@gmail.com');
const adminU = await mkUser('admin2@test.dev'); const opU = await mkUser('op@test.dev'); const chU = await mkUser('ch@test.dev');
const fan = await mkUser('fan@test.dev'); const fan2 = await mkUser('fan2@test.dev');
const b = await launch(); const p = await newPage(b, 'index.html'); await sleep(800);

// simpler: pass async function source
const exec = (email, src) => p.evaluate(async ({ email, src }) => {
  const w = window.__wfu; const out = {};
  await w.signOut(w.auth);
  if (email === 'anon') await w.signInAnonymously(w.auth); else if (email) await w.signInWithEmailAndPassword(w.auth, email, 'Passw0rd!');
  const D = (...a) => w.doc(w.db, ...a), ts = w.serverTimestamp;
  const T = async (name, fn) => { try { const r = await fn(); out[name] = (typeof r === 'string' || typeof r === 'number') ? r : 'ok'; } catch (e) { out[name] = e.code || e.message; } };
  await new Function('w', 'D', 'ts', 'T', 'return (async()=>{' + src + '})()')(w, D, ts, T);
  return out;
}, { email, src });

// seed as owner
await exec(owner.email, `
 await w.setDoc(D('events','pub'),{title:'Pub',status:'published',date:1,requireApproval:true,tiers:[]});
 await w.setDoc(D('events','free'),{title:'Free',status:'published',date:1,requireApproval:false,tiers:[]});
 await w.setDoc(D('events','draft'),{title:'Draft',status:'draft',date:1,tiers:[]});
 await w.setDoc(D('tournaments','tdraft'),{eventId:'pub',name:'D',status:'draft'});
 await w.setDoc(D('tournaments','tpub'),{eventId:'pub',name:'P',status:'bracket'});
 await w.setDoc(D('tournaments','tpub','matches','r1_0'),{round:1,idx:0,status:'ready',a:null,b:null,winner:null});
 await w.setDoc(D('staff','op@test.dev'),{role:'operator'}); await w.setDoc(D('staff','ch@test.dev'),{role:'checker'}); await w.setDoc(D('staff','admin2@test.dev'),{role:'admin'});
 await w.setDoc(D('tickets','WFUAAAAAAAAA'),{code:'WFUAAAAAAAAA',eventId:'free',uid:'${fan.uid}',holder:'F',kind:'spectator',status:'valid'});
 await w.setDoc(D('tickets','WFUBBBBBBBBB'),{code:'WFUBBBBBBBBB',eventId:'free',uid:'${fan2.uid}',holder:'F2',kind:'spectator',status:'valid'});
 await w.setDoc(D('tickets','WFUCCCCCCCCC'),{code:'WFUCCCCCCCCC',eventId:'free',uid:'x',holder:'C',kind:'vip',status:'valid'});
`);
const res = {};
res.anon = await exec('anon', `
 await T('read published event',()=>w.getDoc(D('events','pub')).then(s=>s.exists()?'ok':'missing'));
 await T('read draft event (must deny)',()=>w.getDoc(D('events','draft')));
 await T('write event (must deny)',()=>w.setDoc(D('events','x'),{title:'x',status:'published'}));
 await T('read ticket (must deny)',()=>w.getDoc(D('tickets','WFUAAAAAAAAA')));
 await T('create ticket (must deny)',()=>w.setDoc(D('tickets','WFUDDDDDDDDD'),{code:'WFUDDDDDDDDD',eventId:'free',uid:w.auth.currentUser.uid,holder:'a',kind:'spectator',status:'valid'}));
 await T('signal write (ok: needed for viewers)',()=>w.addDoc(w.collection(w.db,'streams','pub','signals'),{to:'root',from:'v1',kind:'join',payload:'null'}));
 await T('stream doc write (must deny)',()=>w.setDoc(D('streams','pub'),{live:true}));
 await T('read draft tournament (must deny)',()=>w.getDoc(D('tournaments','tdraft')));
`);
res.fan = await exec(fan.email, `
 const u=w.auth.currentUser.uid;
 await T('own ticket read',()=>w.getDoc(D('tickets','WFUAAAAAAAAA')).then(s=>s.exists()?'ok':'missing'));
 await T("other's ticket read (must deny)",()=>w.getDoc(D('tickets','WFUBBBBBBBBB')));
 await T('list all tickets (must deny)',()=>w.getDocs(w.collection(w.db,'tickets')));
 await T('own tickets query',()=>w.getDocs(w.query(w.collection(w.db,'tickets'),w.where('uid','==',u))).then(s=>s.size));
 await T('buy on free event valid',()=>w.setDoc(D('tickets','WFUEEEEEEEEE'),{code:'WFUEEEEEEEEE',eventId:'free',uid:u,holder:'me',kind:'spectator',status:'valid'}));
 await T('buy on approval event as valid (must deny)',()=>w.setDoc(D('tickets','WFUFFFFFFFFF'),{code:'WFUFFFFFFFFF',eventId:'pub',uid:u,holder:'me',kind:'spectator',status:'valid'}));
 await T('buy on approval event pending',()=>w.setDoc(D('tickets','WFUGGGGGGGGG'),{code:'WFUGGGGGGGGG',eventId:'pub',uid:u,holder:'me',kind:'spectator',status:'pending'}));
 await T('buy as VIP (must deny)',()=>w.setDoc(D('tickets','WFUHHHHHHHHH'),{code:'WFUHHHHHHHHH',eventId:'free',uid:u,holder:'me',kind:'vip',status:'valid'}));
 await T('buy for someone else uid (must deny)',()=>w.setDoc(D('tickets','WFUJJJJJJJJJ'),{code:'WFUJJJJJJJJJ',eventId:'free',uid:'zzz',holder:'me',kind:'spectator',status:'valid'}));
 await T('self-approve pending (must deny)',()=>w.updateDoc(D('tickets','WFUGGGGGGGGG'),{status:'valid'}));
 await T('mark own ticket used (must deny)',()=>w.updateDoc(D('tickets','WFUAAAAAAAAA'),{status:'used'}));
 await T('write event (must deny)',()=>w.setDoc(D('events','x'),{title:'x'}));
 await T('write staff self-admin (must deny)',()=>w.setDoc(D('staff','fan@test.dev'),{role:'admin'}));
 await T('read audit (must deny)',()=>w.getDocs(w.collection(w.db,'audit')));
 await T('apply as fighter (uid ok)',()=>w.setDoc(D('applications','a1'),{uid:u,status:'pending',name:'Fan',tournamentId:'tpub'}));
 await T('apply approved (must deny)',()=>w.setDoc(D('applications','a2'),{uid:u,status:'approved',name:'Fan',tournamentId:'tpub'}));
 await T('approve own application (must deny)',()=>w.updateDoc(D('applications','a1'),{status:'approved'}));
 await T('write match (must deny)',()=>w.updateDoc(D('tournaments','tpub','matches','r1_0'),{winner:'a'}));
 await T('write eventState (must deny)',()=>w.setDoc(D('eventState','pub'),{status:'live'}));
`);
res.checker = await exec(chU.email, `
 await T('read any ticket',()=>w.getDoc(D('tickets','WFUBBBBBBBBB')).then(s=>s.exists()?'ok':'missing'));
 await T('check in valid',()=>w.updateDoc(D('tickets','WFUBBBBBBBBB'),{status:'used',usedAt:ts(),usedBy:'ch'}));
 await T('check in again (must deny)',()=>w.updateDoc(D('tickets','WFUBBBBBBBBB'),{status:'used',usedAt:ts(),usedBy:'ch'}));
 await T('un-use ticket (must deny)',()=>w.updateDoc(D('tickets','WFUBBBBBBBBB'),{status:'valid'}));
 await T('void ticket (must deny)',()=>w.updateDoc(D('tickets','WFUCCCCCCCCC'),{status:'void'}));
 await T('change holder while checking in (must deny)',()=>w.updateDoc(D('tickets','WFUCCCCCCCCC'),{status:'used',usedAt:ts(),usedBy:'ch',holder:'hax'}));
 await T('read draft tournament (staff ok)',()=>w.getDoc(D('tournaments','tdraft')).then(s=>s.exists()?'ok':'missing'));
 await T('write event (must deny)',()=>w.setDoc(D('events','x'),{title:'x'}));
 await T('write match (must deny)',()=>w.updateDoc(D('tournaments','tpub','matches','r1_0'),{winner:'a'}));
 await T('write staff (must deny)',()=>w.setDoc(D('staff','ch@test.dev'),{role:'admin'}));
 await T('stream write (must deny)',()=>w.setDoc(D('streams','pub'),{live:true}));
 await T('read applications (must deny)',()=>w.getDocs(w.collection(w.db,'applications')));
`);
res.operator = await exec(opU.email, `
 await T('write eventState',()=>w.setDoc(D('eventState','pub'),{status:'live'}));
 await T('start stream',()=>w.setDoc(D('streams','pub'),{live:true}));
 await T('update match',()=>w.updateDoc(D('tournaments','tpub','matches','r1_0'),{winner:'a'}));
 await T('update tournament status+champion',()=>w.updateDoc(D('tournaments','tpub'),{status:'finished',championName:'X'}));
 await T('update tournament name (must deny)',()=>w.updateDoc(D('tournaments','tpub'),{name:'hax'}));
 await T('create match (must deny)',()=>w.setDoc(D('tournaments','tpub','matches','zz'),{round:1}));
 await T('read ticket (must deny)',()=>w.getDoc(D('tickets','WFUAAAAAAAAA')));
 await T('void ticket (must deny)',()=>w.updateDoc(D('tickets','WFUAAAAAAAAA'),{status:'void'}));
 await T('write event (must deny)',()=>w.setDoc(D('events','x'),{title:'x'}));
 await T('write staff (must deny)',()=>w.setDoc(D('staff','op@test.dev'),{role:'admin'}));
`);
res.admin = await exec(adminU.email, `
 await T('write event',()=>w.setDoc(D('events','x'),{title:'x',status:'draft'}));
 await T('void ticket',()=>w.updateDoc(D('tickets','WFUAAAAAAAAA'),{status:'void'}));
 await T('issue VIP ticket',()=>w.setDoc(D('tickets','WFUKKKKKKKKK'),{code:'WFUKKKKKKKKK',eventId:'free',uid:'',holder:'V',kind:'vip',status:'valid'}));
 await T('add operator',()=>w.setDoc(D('staff','new@test.dev'),{role:'operator'}));
 await T('add admin (owner only, must deny)',()=>w.setDoc(D('staff','new2@test.dev'),{role:'admin'}));
 await T('remove other admin (must deny)',()=>w.deleteDoc(D('staff','admin2@test.dev')));
 await T('read audit',()=>w.getDocs(w.collection(w.db,'audit')).then(()=> 'ok'));
 await T('read applications',()=>w.getDocs(w.collection(w.db,'applications')).then(s=>s.size));
`);
res.owner = await exec(owner.email, `
 await T('add admin',()=>w.setDoc(D('staff','new3@test.dev'),{role:'admin'}));
 await T('remove admin',()=>w.deleteDoc(D('staff','new3@test.dev')));
`);

let bad = 0;
for (const [who, r] of Object.entries(res)) for (const [name, v] of Object.entries(r)) {
  const mustDeny = /must deny/.test(name); const denied = v === 'permission-denied';
  const okExpected = !mustDeny; const pass = mustDeny ? denied : (v !== 'permission-denied' && !/^(failed|unauth|invalid)/.test(String(v)));
  if (!pass) { bad++; console.log('✗', who, '|', name, '→', v); }
}
console.log(Object.entries(res).map(([w, r]) => w + ': ' + Object.entries(r).map(([k, v]) => (v === 'ok' || typeof v === 'number' ? '✓' : v === 'permission-denied' ? '⛔' : '?' + v)).join('')).join('\n'), '\nfailures:', bad);
if (bad) process.exitCode = 1; else console.log('RULES OK');
await b.close();
