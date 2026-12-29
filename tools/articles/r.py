import sys,time,threading,http.server,functools,numpy as np,cv2
from playwright.sync_api import sync_playwright as P
W,H,SS=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]);names=sys.argv[4:]
class Q(http.server.SimpleHTTPRequestHandler):
    def log_message(s,*a):pass
sv=http.server.ThreadingHTTPServer(('127.0.0.1',0),Q);threading.Thread(target=sv.serve_forever,daemon=True).start()
JS='''async([src,W,H,SS])=>{const c=document.createElement('canvas');c.width=W;c.height=H;const g=c.getContext('webgl2');if(!g.getExtension('EXT_color_buffer_float'))return 'nofloat';
const sh=(t,s)=>{const o=g.createShader(t);g.shaderSource(o,s);g.compileShader(o);if(!g.getShaderParameter(o,g.COMPILE_STATUS))throw Error(g.getShaderInfoLog(o));return o};
const p=g.createProgram();g.attachShader(p,sh(g.VERTEX_SHADER,`#version 300 es
void main(){vec2 v=vec2(gl_VertexID==1?3:-1,gl_VertexID==2?3:-1);gl_Position=vec4(v,0,1);}`));g.attachShader(p,sh(g.FRAGMENT_SHADER,src));g.linkProgram(p);if(!g.getProgramParameter(p,g.LINK_STATUS))throw Error(g.getProgramInfoLog(p));g.useProgram(p);
let k=0;for(const[n,f]of[['tB','base'],['tC','clouds'],['tN','night'],['tH','height']]){const l=g.getUniformLocation(p,n);if(l){const im=new Image();im.src=f+'.jpg';await im.decode();g.activeTexture(g.TEXTURE0+k);g.bindTexture(g.TEXTURE_2D,g.createTexture());g.texImage2D(g.TEXTURE_2D,0,g.RGBA,g.RGBA,g.UNSIGNED_BYTE,im);g.texParameteri(g.TEXTURE_2D,g.TEXTURE_MIN_FILTER,g.LINEAR);g.texParameteri(g.TEXTURE_2D,g.TEXTURE_WRAP_S,g.REPEAT);g.uniform1i(l,k)}k++}
const t=g.createTexture();g.activeTexture(g.TEXTURE7);g.bindTexture(g.TEXTURE_2D,t);g.texStorage2D(g.TEXTURE_2D,1,g.RGBA32F,W,H);g.bindFramebuffer(g.FRAMEBUFFER,g.createFramebuffer());g.framebufferTexture2D(g.FRAMEBUFFER,g.COLOR_ATTACHMENT0,g.TEXTURE_2D,t,0);
g.uniform2f(g.getUniformLocation(p,'R'),W,H);const J=g.getUniformLocation(p,'J');g.viewport(0,0,W,H);g.enable(g.SCISSOR_TEST);const A=new Float32Array(W*H*3),B=new Float32Array(W*H*4);const S=96;
const O=SS==1?[[0,0]]:[[-.125,-.375],[.375,-.125],[.125,.375],[-.375,.125]].slice(0,SS);
for(const[a,b]of O){g.uniform2f(J,a,b);for(let y=0;y<H;y+=S)for(let x=0;x<W;x+=S){g.scissor(x,y,S,S);g.drawArrays(g.TRIANGLES,0,3);const z=new Float32Array(4);g.readPixels(x,y,1,1,g.RGBA,g.FLOAT,z);await new Promise(r=>setTimeout(r))}
g.readPixels(0,0,W,H,g.RGBA,g.FLOAT,B);for(let i=0;i<W*H;i++)for(let j=0;j<3;j++)A[i*3+j]+=Math.min(B[i*4+j]||0,12)/O.length}
const u=new Uint8Array(A.buffer);let s='';for(let i=0;i<u.length;i+=32768)s+=String.fromCharCode.apply(0,u.subarray(i,i+32768));return btoa(s)}'''
import base64
with P() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--use-angle=swiftshader','--enable-unsafe-swiftshader','--ignore-gpu-blocklist','--disable-gpu-watchdog'])
    for n in names:
        pg=b.new_page();pg.goto(f'http://127.0.0.1:{sv.server_port}/b.html');t=time.time()
        try:r=pg.evaluate(JS,[open('common.glsl').read()+open(n+'.glsl').read(),W,H,SS])
        except Exception as e:print(n,str(e)[:900]);pg.close();continue
        a=np.frombuffer(base64.b64decode(r),np.float32).reshape(H,W,3)[::-1].copy();np.save(n+'.npy',a.astype(np.float16))
        # bloom + film tone
        q=cv2.resize(np.maximum(a-.9,0),(W//4,H//4),interpolation=cv2.INTER_AREA);bl=sum(cv2.GaussianBlur(q,(0,0),W/4*s)*k for s,k in((.008,.3),(.03,.22),(.09,.14)))
        a=a+cv2.resize(bl,(W,H),interpolation=cv2.INTER_LINEAR)
        a=np.clip(a*(2.51*a+.03)/(a*(2.43*a+.59)+.14),0,1)**(1/2.2);l=a.mean(2,keepdims=True);a=l+(a-l)*1.08
        a+=np.random.default_rng(1).normal(0,.011,(H,W,1));cv2.imwrite(n+'.png',(np.clip(a,0,1)[...,::-1]*255).astype(np.uint8));print(n,round(time.time()-t,1),flush=True);pg.close()
