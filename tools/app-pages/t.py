import http.server,threading,os,re,functools
from playwright.sync_api import sync_playwright
class H(http.server.SimpleHTTPRequestHandler):
  def translate_path(s,p):
    p=p.split('?')[0].split('#')[0]; p='/index' if p=='/' else p
    r='/home/claude/apps/site'+p
    return r if os.path.exists(r) else r+'.html'
  def log_message(s,*a):pass
sv=http.server.ThreadingHTTPServer(('127.0.0.1',8123),H);threading.Thread(target=sv.serve_forever,daemon=True).start()
S='/home/claude/apps/site/';pages=[f[:-5] for f in os.listdir(S) if f.endswith('.html') and f not in('index.html','privacy.html') and not f.startswith('lehar')]
bad=[]
for p in pages+['index']:
  for h in re.findall(r'href="([^"]+)"',open(S+p+'.html').read()):
    h=h.replace('https://samiogahi.com/','')
    if h.startswith(('http','#','mailto','?','$','/apk','apk')) or not h or '${' in h: continue
    f=h.split('?')[0].split('#')[0]
    if f and not (os.path.exists(S+f) or os.path.exists(S+f+'.html')): bad.append((p,h))
print(len(pages),'bad links',bad[:5])
with sync_playwright() as pw:
  b=pw.chromium.launch();g=b.new_page(viewport={'width':390,'height':844});er=[];g.on('pageerror',lambda e:er.append(str(e)))
  for p in pages+['']+['?lang='+l for l in('ur','sd','hi','bn','ta','ar')]:
    g.goto('http://127.0.0.1:8123/'+p,wait_until='domcontentloaded')
    o=g.evaluate('document.documentElement.scrollWidth-innerWidth')
    if o>0: print('overflow',p,o)
  print('errors',er)
  for p,n in(('o-fire-ur','1'),('sami-ogahi-maps','2'),('last-shore-ta','3')):
    g.goto('http://127.0.0.1:8123/'+p);g.evaluate("document.querySelectorAll('img').forEach(i=>i.loading='eager')");g.wait_for_timeout(700);g.screenshot(path=f'/tmp/s{n}.png',full_page=True)
  g.goto('http://127.0.0.1:8123/?lang=sd');g.wait_for_timeout(700);g.screenshot(path='/tmp/s4.png');g.locator('#ofire-app').scroll_into_view_if_needed();g.wait_for_timeout(500);g.screenshot(path='/tmp/s5.png')
  g.goto('http://127.0.0.1:8123/indian-films-pakistan-sd');g.locator('.app').scroll_into_view_if_needed();g.wait_for_timeout(600);g.screenshot(path='/tmp/s6.png')
from PIL import Image
im=[Image.open(f'/tmp/s{i}.png').convert('RGB') for i in range(1,7)];H_=max(i.height for i in im);H_=min(H_,3600)
c=Image.new('RGB',(400*6,H_),'gray')
for k,i in enumerate(im): c.paste(i,(400*k,0))
c.save('/tmp/c.png');print(c.size)
