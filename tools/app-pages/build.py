import re,json,html,subprocess,sys
sys.path.insert(0,'/home/claude/article');sys.argv=['x','a1']
from data import SLUG,UI,AB
S='/home/claude/apps/site/';B='https://samiogahi.com/'
g=open('/home/claude/article/gen.py').read();ns={};exec(g[g.index('YT={'):g.index('BAN=')],ns);exec(g[g.index("CSS='''"):g.index('def body')],ns)
YT,CSS,F=ns['YT'],ns['CSS'],ns['F']
h=open(S+'index.html').read()
APPS=json.loads(subprocess.check_output(['node','-e',h[h.index('const APPS='):h.index('/* ===== end of your apps')]+';console.log(JSON.stringify(APPS))']))
TR=json.loads(re.search(r'const TR=(\{.*?\});\n',h,re.S)[1])
it=re.findall(r'data-sd="([^"]*)"[^>]*>([^<]*)<',h[:h.index('<script>\n/* =====')]);assert len(it)==44
NAME=dict(en='English',ur='اردو',sd='سنڌي',hi='हिन्दी',bn='বাংলা',ta='தமிழ்',ar='العربية');O=list(NAME)
k0=next(i for i,x in enumerate(it) if x[1]=='How to install an app')
def s(l,i): return it[i][1] if l=='en' else it[i][0] if l=='sd' else TR[l]['s'][i]
BT={'en':('Download APK','Play now'),'sd':('APK ڊائونلوڊ ڪريو','هاڻي کيڏو'),**{l:(TR[l]['t'][0],TR[l]['t'][1]) for l in TR}}
u=lambda i,l:SLUG[i]+('' if l=='en' else '-'+l)
X='''.hero{height:auto;aspect-ratio:3/2;max-height:460px}article{padding-bottom:40px}.b{display:inline-flex;align-items:center;min-height:52px;padding:4px 26px;border-radius:12px;background:#d9134a;color:#fff;font-weight:700;text-decoration:none}.big{margin:22px 0 8px}small{color:var(--soft);font-size:16px}li{margin:6px 0}h3{margin:20px 0 2px;font-size:19px;line-height:1.5}[lang=ur] h3{line-height:2.1}.m{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,145px),1fr));gap:14px;margin:16px 0}.m a{color:inherit;text-decoration:none;font:700 15px/1.4 Rubik,system-ui,sans-serif;direction:ltr;text-align:center}.m img{display:block;width:100%;height:auto;aspect-ratio:3/2;object-fit:cover;border-radius:12px;margin-bottom:6px}'''
E=html.escape
for a in APPS:
  i=a['id']
  for n,l in enumerate(O):
    t,d,f=a[l] if l in('en','sd') else TR[l]['a'][APPS.index(a)];U=UI[l];ab=AB[i][l];apk=a['apk']
    btn=f'<a class="b" href="{apk}">{BT[l][0]}</a>' if apk else f'<a class="b" href="{a["web"]}" target="_blank" rel="noopener">{BT[l][1]}</a>'
    seg=re.split('[,،]',t)[0];title=f"{a['name']} - {seg} | {BT[l][0 if apk else 1]}";q='' if l=='en' else '?lang='+l
    rt='rtl' if l in('ur','sd','ar') else 'ltr'
    faq=[(U[7],U[8])]+([(U[9],U[10])] if apk else [])+[(U[11],U[12])]
    ld={"@context":"https://schema.org","@type":["SoftwareApplication","VideoGame"] if a['kind']=='game' else "SoftwareApplication","name":a['name'],"operatingSystem":"Android" if apk else "Any device with a web browser","applicationCategory":{"game":"GameApplication"}.get(a['kind'],"SocialNetworkingApplication" if i=='lehar' else "MultimediaApplication"),"description":d,"image":f"{B}img/{i}.jpg","url":B+u(i,l),"inLanguage":l,"author":{"@type":"Person","name":"SAMI OGAHI","url":B},"offers":{"@type":"Offer","price":"0","priceCurrency":"USD"}}
    if apk: ld["downloadUrl"]=apk
    alt=''.join(f'<link rel="alternate" hreflang="{x}" href="{B}{u(i,x)}">' for x in O)+f'<link rel="alternate" hreflang="x-default" href="{B}{u(i,"en")}">'
    nav='<nav class="lang" aria-label="Language">'+''.join(f'<a lang="{x}" hreflang="{x}" href="{u(i,x)}"{" aria-current=page" if x==l else ""}>{NAME[x]}</a>' for x in O)+'</nav>'
    ins=''
    if apk: ins=f'<h2>{s(l,k0)}</h2><ol>'+''.join(f'<li>{s(l,k0+j)}</li>' for j in (4,6))+f'</ol><p>{s(l,k0+7)}</p>'
    more=''.join(f'<a href="{u(o["id"],l)}"><img src="img/{o["id"]}.jpg" alt="" width="1200" height="800" loading="lazy">{o["name"]}</a>' for o in APPS if o is not a)
    desc=E(ab[0])
    open(f'{S}{u(i,l)}.html','w').write(f'''<!DOCTYPE html><html lang="{l}" dir="{rt}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{E(title)}</title><meta name="description" content="{desc}"><link rel="canonical" href="{B}{u(i,l)}">{alt}<meta property="og:type" content="website"><meta property="og:title" content="{E(title)}"><meta property="og:description" content="{desc}"><meta property="og:url" content="{B}{u(i,l)}"><meta property="og:image" content="{B}img/{i}.jpg"><meta name="twitter:card" content="summary_large_image"><link rel="icon" type="image/png" href="img/icon.png"><script type="application/ld+json">{json.dumps(ld,ensure_ascii=False)}</script>{F}<style>{CSS}{X}</style></head><body><header class="top" dir="ltr"><a href="{B}{q}">SAMI OGAHI</a></header><img class="hero" src="img/{i}.jpg" alt="{a['name']}" width="1200" height="800">{nav}<main><article><h1><bdi>{a['name']}</bdi></h1><p>{d}</p><p class="big">{btn}</p><small>{t}</small><h2>{U[0]}</h2><p>{ab[0]}</p><p>{ab[1]}</p><h2>{U[1]}</h2><ul>{''.join(f'<li>{x}</li>' for x in f)}</ul>{ins}<h2>{U[6]}</h2>{''.join(f'<h3>{x}</h3><p>{y}</p>' for x,y in faq)}<p class="big">{btn}</p><div class="yt"><h2>{YT[l][0]}</h2><p>{YT[l][1]}</p><a class="b" href="https://www.youtube.com/@samiogahiTV" target="_blank" rel="noopener">{YT[l][2]}</a></div><h2>{U[3]}</h2><div class="m">{more}</div><p><a href="{B}{q}">{U[4]}</a></p></article></main></body></html>''')
# home page
if 'const PAGE=' not in h:
  h=h.replace('/* ===== end of your apps ===== */','/* ===== end of your apps ===== */\nconst PAGE='+json.dumps(SLUG)+',MORE='+json.dumps({l:UI[l][5] for l in O},ensure_ascii=False)+';',1)
  x="<span class=\"go\">${go||`<span class=\"soon\">${T[L].soon}</span>`}</span>";assert x in h
  h=h.replace(x,x[:-7]+'<a class="btn inf" href="${PAGE[a.id]}${L===\'en\'?\'\':\'-\'+L}" aria-label="${MORE[L]}: ${a.name}">${MORE[L]}</a></span>',1)
  h=h.replace('.soon{min-height','.btn.inf{background:none;color:inherit;box-shadow:inset 0 0 0 2px var(--soft)}\n.soon{min-height',1)
  x='href="#apps" data-sd="ايپس ڏسو">See the apps</a>';assert x in h
  h=h.replace(x,x+' <a class="btn" style="background:#c4122f" href="https://www.youtube.com/@samiogahiTV" target="_blank" rel="noopener">YouTube</a>',1)
  for i in SLUG: h=h.replace(f'https://samiogahi.com/#{i}-app',B+SLUG[i])
  # plain links for search engines and visitors without JavaScript
  h=h.replace('<div id="list"></div>','<div id="list">'+''.join(f'<p><a href="{SLUG[a["id"]]}">{a["name"]}</a></p>' for a in APPS)+'</div>',1)
  open(S+'index.html','w').write(h)
# sitemap
m=open(S+'sitemap.xml').read()
m=re.sub(r'(samiogahi.com/</loc><lastmod>)[\d-]+',r'\g<1>2027-01-01',m)
for i in SLUG:
  for l in O:
    if f'{B}{u(i,l)}<' not in m: m=m.replace('</urlset>',f'  <url><loc>{B}{u(i,l)}</loc><lastmod>2027-01-01</lastmod></url>\n</urlset>')
open(S+'sitemap.xml','w').write(m);print(m.count('<url>'))
