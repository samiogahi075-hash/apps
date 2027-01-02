// Private visitor count for samiogahi.com. Keeps totals only: no names, no IP addresses, no cookies.
const APPS={'O FIRE':/OFIRE/i,'Last Shore':/LastShore/i,'Levu':/Lehar|Levu/i,'Sami Ogahi Maps':/SamiOgahiMaps/i,'EDITING STUDIO':/EditingStudio/i,'Indus Highway Run':/6Tvj8VGdyqYSuZWPEi17DK/};
const day=(o=0)=>new Date(Date.now()+5*36e5-o*864e5).toISOString().slice(0,10);
const hour=()=>String(new Date(Date.now()+5*36e5).getUTCHours()).padStart(2,'0');
const SRC=[[/tiktok|musical\.ly/,'TikTok'],[/facebook|fb\.com|fb\.me/,'Facebook'],[/instagram/,'Instagram'],[/youtu/,'YouTube'],[/google\./,'Google'],[/whatsapp|wa\.me/,'WhatsApp'],[/bing\.|duckduckgo|yahoo/,'Bing / Yahoo']];
const CLIENT=`(function(){try{if(navigator.webdriver)return;var s=function(d){try{navigator.sendBeacon('/s/hit',JSON.stringify(d))}catch(e){}};var r='';try{r=document.referrer?new URL(document.referrer).hostname:''}catch(e){}s({k:'v',p:location.pathname,r:r,u:navigator.userAgent.slice(0,300)});document.addEventListener('click',function(e){var a=e.target.closest&&e.target.closest('a[href]');if(a&&(/\\.apk($|\\?)/.test(a.href)||/6Tvj8VGdyqYSuZWPEi17DK/.test(a.href)))s({k:'d',h:a.href})},true)}catch(e){}})();`;
const H=(b,t,s=200,x={})=>new Response(b,{status:s,headers:{'content-type':t+'; charset=utf-8','x-content-type-options':'nosniff',...x}});
const OWNER=`(function(){try{if(document.getElementById('so-stats'))return;var a=document.createElement('a');a.id='so-stats';a.href='/s/me';a.textContent='\\u{1F4CA} منهنجو حساب';a.dir='rtl';a.style.cssText='position:fixed;left:14px;bottom:18px;z-index:8;background:#1b1724;color:#ffc21c;font:700 16px/1.5 system-ui,sans-serif;padding:11px 18px;border-radius:12px;text-decoration:none;border:2px solid #ffc21c';document.body.appendChild(a)}catch(e){}})();`;
const own=async(req,env)=>{const m=/(?:^|;\s*)so=([A-Za-z0-9]{20,60})(?:;|$)/.exec(req.headers.get('cookie')||'');return !!(m&&env.KEY&&await same(m[1],env.KEY))};
const esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
async function same(a,b){const f=async x=>new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(x)));const[x,y]=[await f(a),await f(b)];let d=0;for(let i=0;i<32;i++)d|=x[i]^y[i];return !d}
async function add(env,rows){const q=env.DB.prepare('INSERT INTO c(d,k,v,n) VALUES(?1,?2,?3,1) ON CONFLICT(d,k,v) DO UPDATE SET n=n+1');await env.DB.batch(rows.map(([k,v])=>q.bind(day(),k,v)))}
export default{async fetch(req,env,ctx){
  const u=new URL(req.url),p=u.pathname;
  if(p==='/s/c.js')return H(CLIENT+(await own(req,env)?OWNER:''),'application/javascript',200,{'cache-control':'private, no-cache','vary':'cookie'});
  if(p==='/s/hit'){
    if(req.method!=='POST')return H('','text/plain',405);
    if(!/^https:\/\/(www\.)?samiogahi\.com$/.test(req.headers.get('origin')||''))return H('','text/plain',403);
    const t=await req.text();if(t.length>900)return H('','text/plain',413);
    let j;try{j=JSON.parse(t)}catch{return H('','text/plain',400)}
    if(/bot|crawl|spider|headless|preview|facebookexternalhit/i.test((j.u||'')+(req.headers.get('user-agent')||'')))return H('','text/plain',200);
    const rows=[];
    if(j.k==='v'){
      let g=String(j.p||'/').replace(/\.html$/,'').slice(1)||'home';if(!/^[a-z0-9-]{1,60}$/.test(g))g='other';
      const r=String(j.r||'').toLowerCase().slice(0,100);rows.push(['view','all'],['page',g]);
      if(!/(^|\.)samiogahi\.com$/.test(r)){
        const ua=j.u||'';let s=r?(SRC.find(x=>x[0].test(r))||[0,/^[a-z0-9.-]+$/.test(r)?r:'other'])[1]:/musical_ly|tiktok|bytedance/i.test(ua)?'TikTok':/FBAN|FBAV/.test(ua)?'Facebook':'direct';
        rows.push(['visit','all'],['src',s],['cc',(req.cf&&req.cf.country)||'XX'],['hour',hour()]);
      }
    }else if(j.k==='d'){const a=Object.keys(APPS).find(x=>APPS[x].test(String(j.h||'')));if(!a)return H('','text/plain',400);rows.push(['dl',a])}
    else return H('','text/plain',400);
    ctx.waitUntil(add(env,rows));return H('','text/plain',200);
  }
  if(p==='/s/me')return await own(req,env)?dash(env,u):H('Not found','text/plain',404,{'cache-control':'no-store'});
  const m=p.match(/^\/s\/([A-Za-z0-9]{20,60})\/?$/);
  if(!m||!env.KEY||!(await same(m[1],env.KEY)))return H('Not found','text/plain',404,{'cache-control':'no-store'});
  const had=await own(req,env),res=await dash(env,u);
  res.headers.append('set-cookie','so='+env.KEY+'; Path=/s; Max-Age=34560000; Secure; HttpOnly; SameSite=Lax');
  if(!had)res.headers.set('clear-site-data','"cache"');
  return res;
}};
const CN={PK:'پاڪستان',IN:'هندستان',BD:'بنگلاديش',SA:'سعودي عرب',AE:'دبئي (امارات)',US:'آمريڪا',GB:'برطانيا',AF:'افغانستان',OM:'عمان',QA:'قطر',KW:'ڪويت',TR:'ترڪي',DE:'جرمني',FR:'فرانس',CA:'ڪينيڊا',NP:'نيپال',LK:'سريلنڪا',MY:'ملائيشيا',SG:'سنگاپور',FI:'فن لينڊ'};
const PG={home:'پهريون صفحو','o-fire':'O FIRE','last-shore':'Last Shore','indus-highway-run':'Indus Highway Run',levu:'Levu',lehar:'Levu','sami-ogahi-maps':'Sami Ogahi Maps','editing-studio':'EDITING STUDIO','after-death':'مضمون: موت کان پوءِ','indian-films-pakistan':'مضمون: هندستاني فلمون',privacy:'پرائيويسي'};
async function gh(env){
  const c=await env.DB.prepare("SELECT n,v FROM c WHERE d='gh' AND k='ofire'").first();
  if(c&&Date.now()-Number(c.v)<6e5)return c.n;
  try{const r=await fetch('https://api.github.com/repos/samiogahi075-hash/apps/releases?per_page=100',{headers:{'user-agent':'samiogahi-stats'}});if(!r.ok)throw 0;
    const n=(await r.json()).flatMap(x=>x.assets).filter(a=>/OFIRE/i.test(a.name)).reduce((s,a)=>s+a.download_count,0);
    await env.DB.batch([env.DB.prepare("DELETE FROM c WHERE d='gh'"),env.DB.prepare("INSERT INTO c(d,k,v,n) VALUES('gh','ofire',?1,?2)").bind(String(Date.now()),n)]);return n}catch{return c?c.n:null}
}
async function dash(env,u){
  const R={today:['اڄ',0,0],yday:['ڪالهه',1,1],week:['7 ڏينهن',6,0],month:['30 ڏينهن',29,0]};const r=R[u.searchParams.get('r')]?u.searchParams.get('r'):'today';const[,a,b]=R[r];
  const[tot,det,days,g]=await Promise.all([
    env.DB.prepare("SELECT d,n FROM c WHERE k='visit' AND d IN(?1,?2)").bind(day(),day(1)).all(),
    env.DB.prepare("SELECT k,v,SUM(n) n FROM c WHERE d BETWEEN ?1 AND ?2 GROUP BY k,v ORDER BY n DESC").bind(day(a),day(b)).all(),
    env.DB.prepare("SELECT d,k,n FROM c WHERE k='visit' AND d BETWEEN ?1 AND ?2").bind(day(6),day()).all(),gh(env)]);
  const by=k=>det.results.filter(x=>x.k===k).map(x=>[x.v,x.n]);const sum=k=>by(k).reduce((s,x)=>s+x[1],0);
  const pages={};for(const[v,n]of by('page')){const base=v.replace(/-(ur|sd|hi|bn|ta|ar)$/,'');const t=PG[base]||base;pages[t]=(pages[t]||0)+n}
  const list=(rows,none='اڃا ڪجهه ناهي')=>{rows=rows.slice(0,10);const mx=Math.max(1,...rows.map(x=>x[1]));return rows.length?'<ul>'+rows.map(([k,n])=>`<li><div class="r"><bdi>${esc(k)}</bdi><b>${n}</b></div><div class="t"><i style="width:${Math.max(2,n/mx*100).toFixed(1)}%"></i></div></li>`).join('')+'</ul>':`<p class="n">${none}</p>`};
  const dm=Object.fromEntries(days.results.map(x=>[x.d,x.n]));const ds=[...Array(7)].map((_,i)=>day(6-i));const mx=Math.max(1,...ds.map(d=>dm[d]||0));
  const chart=ds.map(d=>`<div class="c"><b>${dm[d]||0}</b><i style="height:${((dm[d]||0)/mx*96+2).toFixed(0)}px"></i><span>${Number(d.slice(8))}/${Number(d.slice(5,7))}</span></div>`).join('');
  const t=Object.fromEntries(tot.results.map(x=>[x.d,x.n]));const now=new Date(Date.now()+5*36e5).toISOString().slice(11,16);
  const html=`<!DOCTYPE html><html lang="sd" dir="rtl"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><meta http-equiv="refresh" content="120"><title>سائٽ جو حساب</title><meta name="theme-color" content="#ffc21c"><link rel="icon" type="image/png" href="/img/icon.png"><link rel="apple-touch-icon" href="/img/icon.png"><style>
*{box-sizing:border-box;margin:0}body{font:17px/1.75 system-ui,"Noto Naskh Arabic",sans-serif;background:#fbf7f1;color:#1b1724;padding-bottom:40px}header{background:#ffc21c;padding:18px 16px 20px}h1{font-size:24px;line-height:1.5}header p{font-size:15px}main{max-width:720px;margin:auto;padding:0 16px}nav{display:flex;gap:8px;flex-wrap:wrap;margin:16px 0}nav a{min-height:44px;padding:6px 16px;border-radius:10px;background:#fff;color:inherit;text-decoration:none;border:1px solid #ddd3c4}nav a[aria-current]{background:#1b1724;color:#fff;border-color:#1b1724}.k{display:grid;grid-template-columns:repeat(3,1fr);gap:10px}.k div{background:#fff;border-radius:14px;padding:12px 10px;text-align:center}.k b{display:block;font-size:32px;line-height:1.3}.k span{font-size:14px;line-height:1.5;display:block;color:#574f61}section{background:#fff;border-radius:14px;padding:14px 16px 16px;margin-top:14px}h2{font-size:19px;margin-bottom:6px}ul{list-style:none;padding:0}li{margin:8px 0}.r{display:flex;justify-content:space-between;gap:12px}.t{height:8px;border-radius:4px;background:#f1eae0}.t i{display:block;height:8px;border-radius:4px;background:#d9134a}.n{color:#6b6375}.g{display:flex;align-items:flex-end;gap:8px;direction:ltr;min-height:160px}.c{flex:1;text-align:center;font-size:13px}.c i{display:block;background:#d9134a;border-radius:5px 5px 0 0;margin:2px auto 4px;max-width:44px}.c b{font-size:14px}footer{max-width:720px;margin:16px auto;padding:0 16px;font-size:14px;color:#574f61}
@media(prefers-color-scheme:dark){body{background:#15121b;color:#f2edf7}header{color:#1b1724}nav a,.k div,section{background:#221d2b;border-color:#3a3346}nav a[aria-current]{background:#ffc21c;color:#1b1724;border-color:#ffc21c}.k span,.n,footer{color:#b9b0c6}.t{background:#3a3346}.t i,.c i{background:#ff5c86}}</style></head><body><header><h1>منهنجي سائٽ جو حساب</h1><p>هينئر ${now} (پاڪستان). هر 2 منٽن ۾ پاڻ نئون ٿئي ٿو.</p></header><main><nav>${Object.entries(R).map(([k,v])=>`<a href="?r=${k}"${k===r?' aria-current="page"':''}>${v[0]}</a>`).join('')}</nav><div class="k"><div><b>${sum('visit')}</b><span>ماڻهو آيا</span></div><div><b>${sum('view')}</b><span>صفحا کليا</span></div><div><b>${sum('dl')}</b><span>ڊائونلوڊ بٽڻ دٻيو</span></div></div>
<section><h2>O FIRE جا ڪل ڊائونلوڊ: ${g??'نه مليا'}</h2><p class="n">شروع کان هينئر تائين، GitHub جي ڳڻپ.</p></section>
<section><h2>پويان 7 ڏينهن</h2><div class="g">${chart}</div></section>
<section><h2>ڪٿان آيا</h2>${list(by('src').map(([k,n])=>[k==='direct'?'سڌو لنڪ سان':k==='other'?'ٻيون سائيٽون':k,n]))}</section>
<section><h2>ڪهڙي ملڪ مان</h2>${list(by('cc').map(([k,n])=>[CN[k]||k,n]))}</section>
<section><h2>ڪهڙو صفحو ڏٺو</h2>${list(Object.entries(pages).sort((x,y)=>y[1]-x[1]))}</section>
<section><h2>ڪهڙي ايپ جو بٽڻ دٻايو</h2>${list(by('dl'),'اڃا ڪنهن بٽڻ نه دٻايو آهي.')}</section>
${r==='today'||r==='yday'?`<section><h2>ڪهڙي وقت آيا</h2>${list(by('hour').sort((x,y)=>x[0]<y[0]?1:-1).map(([h,n])=>[`${Number(h)%12||12} ${h<12?'AM':'PM'}`,n]))}</section>`:''}
</main><footer>هي لنڪ ڪنهن کي نه ڏجو. هتي ماڻهن جا نالا يا نمبر نٿا رکيا وڃن، رڳو ڳڻپ.</footer></body></html>`;
  return H(html,'text/html',200,{'cache-control':'no-store','referrer-policy':'no-referrer','x-robots-tag':'noindex, nofollow','x-frame-options':'DENY','content-security-policy':"default-src 'none'; style-src 'unsafe-inline'; img-src 'self'"});
}
