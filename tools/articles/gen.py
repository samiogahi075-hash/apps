import re,html,sys
import importlib
M=importlib.import_module(sys.argv[1]);T,SRC,N,VID=M.T,M.SRC,M.N,M.VID
O=['en','ur','sd','hi','bn','ta','ar'];B='https://samiogahi.com/'
YT={'en':('Sami Ogahi on YouTube','Documentaries on history, science and the world.','Watch on YouTube'),
'ur':('یوٹیوب پر Sami Ogahi','تاریخ، سائنس اور دنیا پر ڈاکیومنٹریاں۔','یوٹیوب پر دیکھیں'),
'sd':('يوٽيوب تي Sami Ogahi','تاريخ، سائنس ۽ دنيا بابت ڊاڪيومينٽريون.','يوٽيوب تي ڏسو'),
'hi':('YouTube पर Sami Ogahi','इतिहास, विज्ञान और दुनिया पर डॉक्यूमेंट्री।','YouTube पर देखें'),
'bn':('YouTube-এ Sami Ogahi','ইতিহাস, বিজ্ঞান ও বিশ্ব নিয়ে তথ্যচিত্র।','YouTube-এ দেখুন'),
'ta':('YouTube-இல் Sami Ogahi','வரலாறு, அறிவியல், உலகம் பற்றிய ஆவணப்படங்கள்.','YouTube-இல் பாருங்கள்'),
'ar':('Sami Ogahi على يوتيوب','أفلام وثائقية عن التاريخ والعلم والعالم.','شاهد على يوتيوب')}
BAN={'after-death':('maps','sami-ogahi-maps','Sami Ogahi Maps')}.get(N,('ofire','o-fire','O FIRE'))
url=lambda l:N if l=='en' else f'{N}-{l}'
CSS='''*{box-sizing:border-box}:root{color-scheme:light dark;--bg:light-dark(#fbf8f3,#14121b);--ink:light-dark(#1d1a26,#f1ede4);--soft:light-dark(#625c70,#b7b0c4);--line:light-dark(#ded7cb,#383245);--link:light-dark(#a83a12,#ffb066);--sun:#ffc21a;--night:#16131f}
body{margin:0;background:var(--bg);color:var(--ink);font:18px/1.7 Rubik,"Noto Sans Devanagari","Noto Sans Bengali","Noto Sans Tamil","Noto Sans Arabic",system-ui,sans-serif}
[dir=rtl]{line-height:2}[lang=ur]{font-family:"Noto Nastaliq Urdu","Noto Sans Arabic",serif;line-height:2.5}[lang=ta]{line-height:1.8}
.top{background:var(--sun);color:var(--night)}.top a{display:flex;align-items:center;min-height:52px;max-width:720px;margin:auto;padding-inline:18px;color:inherit;font-weight:900;text-decoration:none;font-family:Rubik,system-ui,sans-serif;line-height:1.4}
.hero{display:block;width:100%;height:clamp(210px,38vw,400px);object-fit:cover;background:#1b1a3a}
.lang{display:flex;gap:8px;flex-wrap:wrap;max-width:720px;margin:auto;padding:14px 18px 6px}.lang a{flex:none;display:flex;align-items:center;min-height:44px;padding:2px 16px;border:1px solid var(--line);border-radius:12px;color:inherit;text-decoration:none;font:500 16px/1.5 Rubik,"Noto Sans Devanagari","Noto Sans Bengali","Noto Sans Tamil","Noto Sans Arabic",system-ui,sans-serif}.lang [aria-current]{background:var(--ink);color:var(--bg);border-color:var(--ink)}
article{max-width:720px;margin:auto;padding:14px 18px 60px;overflow-wrap:break-word}article[hidden]{display:none}h1{font-size:clamp(29px,6vw,44px);line-height:1.25;margin:10px 0 18px;text-wrap:balance}h2{font-size:clamp(22px,4vw,27px);line-height:1.4;margin:40px 0 8px}
[dir=rtl] h1,[dir=rtl] h2,[lang=ta] h1,[lang=bn] h1,[lang=hi] h1{line-height:1.6}[lang=ur] h1,[lang=ur] h2{line-height:2.1}[lang=ta] h1{font-size:clamp(25px,5.4vw,38px)}p{margin:0 0 16px}
.end{font-size:1.18em;font-weight:600;margin:40px 0}.note{color:var(--soft);border-top:1px solid var(--line);padding-top:20px}sup{line-height:0}a{color:var(--link)}sup a{text-decoration:none;padding-inline:2px}
.src{font:15px/1.6 Rubik,system-ui,sans-serif;padding-left:22px;direction:ltr;text-align:left}.src li{margin:6px 0}.app{margin-top:44px;padding:22px;border-radius:16px;background:var(--night);color:#f7f3ea}.yt{margin-top:32px;padding:22px;border-radius:16px;border:2px solid #c4122f}.app h2,.yt h2{margin:0 0 4px}.yt .b{display:inline-flex;align-items:center;min-height:48px;padding:2px 22px;border-radius:12px;background:#c4122f;color:#fff;font-weight:700;text-decoration:none}.app .b{display:inline-flex;align-items:center;min-height:48px;padding:2px 22px;border-radius:12px;background:var(--sun);color:var(--night);font-weight:700;text-decoration:none}
.ban img{display:block;width:100%;height:auto;aspect-ratio:2/1;object-fit:cover;border-radius:12px;margin-bottom:18px}
iframe{display:block;margin:26px 0;width:100%;aspect-ratio:16/9;border:0;border-radius:14px}:focus-visible{outline:3px solid var(--link);outline-offset:3px}'''
F='<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Nastaliq+Urdu:wght@400;700&family=Noto+Sans+Arabic:wght@400;700&family=Noto+Sans+Bengali:wght@400;700&family=Noto+Sans+Devanagari:wght@400;700&family=Noto+Sans+Tamil:wght@400;700&family=Rubik:wght@400;500;700;900&display=swap">'
def body(l,multi=False):
    t=T[l];pre=f'{l}-' if multi else ''
    f=lambda x:re.sub(r'\s?\[(\d)\]',lambda m:f'<sup><a href="#{pre}s{m[1]}">{m[1]}</a></sup>',html.escape(x,quote=False))
    P=lambda ps:''.join(f'<p>{f(p)}</p>' for p in ps);u=t['ui']
    v=f'<iframe src="https://www.youtube-nocookie.com/embed/{VID}" title="{u[0]}" loading="lazy" allowfullscreen></iframe>' if VID else ''
    return f'''<article id="{l}" lang="{l}" dir="{t['dir']}"{' hidden' if multi and l!='sd' else ''}><h1>{html.escape(t['title'])}</h1>{P(t['lead'])}{v}{''.join(f"<h2>{h}</h2>{P(ps)}" for h,ps in t['s'])}<p class="end">{t['end']}</p>{f'<p class="note">{t["note"]}</p>' if t['note'] else ''}<div class="yt"><h2>{YT[l][0]}</h2><p>{YT[l][1]}</p><a class="b" href="https://www.youtube.com/@samiogahiTV" target="_blank" rel="noopener">{YT[l][2]}</a></div><h2>{u[1]}</h2><ol class="src">{''.join(f'<li id="{pre}s{i+1}"><a href="{a}">{n}</a></li>' for i,(n,a) in enumerate(SRC))}</ol><div class="app"><a class="ban" href="{B}{BAN[1]}{'' if l=='en' else '-'+l}"><img src="{B if multi else ''}img/{BAN[0]}.jpg" alt="{BAN[2]}" width="1200" height="800" loading="lazy"></a><h2>{u[2]}</h2><p>{u[3]}</p><a class="b" href="{B}{'' if l=='en' else '?lang='+l}">{u[4]}</a></div></article>'''
svg=''
def nav(cur,multi):return '<nav class="lang" aria-label="Language">'+''.join(f'<a lang="{l}" hreflang="{l}" href="{"#"+l if multi else url(l)}"{" aria-current=page" if l==cur else ""}>{T[l]["name"]}</a>' for l in O)+'</nav>'
def page(l,multi=False):
    t=T[l];h=''.join(f'<link rel="alternate" hreflang="{x}" href="{B}{url(x)}">' for x in O)+f'<link rel="alternate" hreflang="x-default" href="{B}{N}">'
    js='''<script>const show=()=>{const l=location.hash.slice(1),k=document.getElementById(l);if(!k||k.tagName!=='ARTICLE')return;document.querySelectorAll('article').forEach(a=>a.hidden=a!==k);document.querySelectorAll('.lang a').forEach(a=>a.lang===l?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'))};document.querySelectorAll('.lang a').forEach(a=>a.onclick=e=>{e.preventDefault();history.replaceState(null,'','#'+a.lang);show()});show()</script>''' if multi else ''
    img=svg if multi else f'<img class="hero" src="img/{N}-film.jpg" alt="" width="1200" height="630">'
    return f'''<!DOCTYPE html><html lang="{l}" dir="{'ltr' if multi else t['dir']}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{html.escape(t['title'])}</title><meta name="description" content="{html.escape(t['desc'])}">{'' if multi else f'<link rel="canonical" href="{B}{url(l)}">'+h+f'<meta property="og:type" content="article"><meta property="og:title" content="{html.escape(t["title"])}"><meta property="og:description" content="{html.escape(t["desc"])}"><meta property="og:url" content="{B}{url(l)}"><meta property="og:image" content="{B}img/{N}-film.jpg"><link rel="icon" type="image/png" href="img/icon.png">'}{F}<style>{CSS}</style></head><body><header class="top" dir="ltr"><a href="{B}{'' if l=='en' or multi else '?lang='+l}">SAMI OGAHI</a></header>{img}{nav(l,multi)}<main>{''.join(body(x,True) for x in O) if multi else body(l)}</main>{js}<script defer src="/s/c.js"></script></body></html>'''
for l in O: open(f'out/{url(l)}.html','w').write(page(l))
for l in O:
    t=T[l];w=' '.join(t['lead']+[p for _,ps in t['s'] for p in ps]);print(l,len(w.split()),len(t['s']),[len(ps) for _,ps in t['s']],sorted(re.findall(r'\[\d\]',w)))
