float el(vec3 p,vec3 r){float k=length(p/r);return k*(k-1.)/max(length(p/(r*r)),1e-4);}
float cp(vec3 p,vec3 a,vec3 b,float r){vec3 d=b-a;float h=sat(dot(p-a,d)/dot(d,d));return length(p-a-d*h)-r;}
float sit(vec3 p,float s,float t){p/=s;p.xz*=rot(t);float d=el(p-vec3(0,.34,0),vec3(.27,.42,.2));d=smn(d,cp(p,vec3(-.21,.62,0),vec3(.21,.62,0),.1),.12);d=smn(d,cp(p,vec3(-.29,.58,0),vec3(-.33,.22,.1),.075),.05);d=smn(d,cp(p,vec3(.29,.58,0),vec3(.33,.22,.1),.075),.05);d=smn(d,cp(p,vec3(0,.68,0),vec3(0,.82,0),.065),.05);
 float h=el(p-vec3(0,.95,.01),vec3(.13,.165,.145));d=smn(d,h,.03);d=smn(d,el(p-vec3(0,.05,.18),vec3(.42,.14,.3)),.1);return d*s;}
float chr(vec3 p){float d=b3(p-vec3(0,0,0),vec3(.33,.025,.3),.01);d=min(d,b3(vec3(abs(p.x)-.31,p.y-.12,p.z+.29),vec3(.025,.62,.025),.01));d=min(d,b3(vec3(p.x,abs(p.y-.42)-.16,p.z+.29),vec3(.31,.035,.015),.01));return min(d,b3(vec3(abs(p.x)-.31,p.y+.25,p.z-.27),vec3(.025,.25,.025),.01));}
vec2 M(vec3 p){vec2 r=vec2(p.y,0);
 float w=b3(p-vec3(0,1.5,5.6),vec3(9.,1.75,.25),.03);w=min(w,b3(p-vec3(0,3.3,5.55),vec3(9.,.07,.36),.02));{vec3 q=p-vec3(-3.55,1.05,5.3);float a=max(max(abs(q.x)-.62,-q.y-1.2),length(vec2(q.x,max(q.y-.35,0.)))-.62);w=max(w,-max(a,abs(q.z)-.16));q=p-vec3(3.7,1.6,5.3);a=max(abs(q.x)-.5,abs(q.y)-.5);w=max(w,-max(a,abs(q.z)-.16));}if(w<r.x)r=vec2(w,1);
 vec3 q=p-vec3(0,0,3.2);float tb=b3(q-vec3(0,.78,0),vec3(1.25,.045,.55),.02);tb=min(tb,b3(vec3(abs(q.x)-1.12,q.y-.38,abs(q.z)-.44),vec3(.045,.4,.045),.01));if(tb<r.x)r=vec2(tb,2);
 vec3 v=q-vec3(0,1.72,.05);float tv=b3(v,vec3(.98,.72,.5),.09);tv=max(tv,-b3(v-vec3(-.17,.02,-.56),vec3(.71,.57,.14),.1));float sc=el(v-vec3(-.17,.02,-.33),vec3(.95,.8,.17));tv=min(tv,b3(v-vec3(0,.75,0),vec3(.12,.05,.1),.03));tv=min(tv,min(cp(v,vec3(0,.75,0),vec3(-.62,1.55,.1),.012),cp(v,vec3(0,.75,0),vec3(.55,1.62,.1),.012)));tv=min(tv,min(length(v-vec3(.78,.38,-.52))-.075,length(v-vec3(.78,.13,-.52))-.075));if(tv<r.x)r=vec2(tv,3);sc=max(sc,b3(v-vec3(-.17,.02,-.4),vec3(.71,.57,.3),.1));if(sc<r.x)r=vec2(sc,4);
 float vc=b3(q-vec3(0,.91,-.05),vec3(.72,.1,.42),.02);if(vc<r.x)r=vec2(vc,5);
 float pp=1e3;
 pp=min(pp,sit(p-vec3(-2.35,.52,.35),1.02,-.35));pp=min(pp,sit(p-vec3(-1.42,.5,-.35),1.,-.2));pp=min(pp,sit(p-vec3(1.5,.52,-.25),1.03,.22));pp=min(pp,sit(p-vec3(2.42,.5,.45),.97,.38));pp=min(pp,sit(p-vec3(-.88,.02,.95),.76,-.15));pp=min(pp,sit(p-vec3(-.22,.02,.55),.68,-.02));pp=min(pp,sit(p-vec3(.46,.02,.85),.74,.1));pp=min(pp,sit(p-vec3(1.02,.02,1.35),.66,.2));pp=min(pp,sit(p-vec3(-3.35,.5,1.1),1.,-.5));pp=min(pp,sit(p-vec3(3.4,.5,1.2),1.,.55));if(pp<r.x)r=vec2(pp,6);
 float ch=1e3;for(int i=0;i<6;i++){vec3 c=i==4?vec3(-3.35,.5,1.1):i==5?vec3(3.4,.5,1.2):i==0?vec3(-1.42,.5,-.35):i==1?vec3(1.5,.52,-.25):i==2?vec3(2.42,.5,.45):vec3(-2.35,.52,.35);float a=i==4?-.5:i==5?.55:i==0?-.2:i==1?.22:i==2?.38:-.35;vec3 k=p-c;k.xz*=rot(a);ch=min(ch,chr(k));}if(ch<r.x)r=vec2(ch,7);
 return r;}
vec3 N(vec3 p){vec2 e=vec2(.0015,0);return normalize(vec3(M(p+e.xyy).x-M(p-e.xyy).x,M(p+e.yxy).x-M(p-e.yxy).x,M(p+e.yyx).x-M(p-e.yyx).x));}
const vec3 LS=vec3(-.17,1.74,2.35),LM=normalize(vec3(.55,.75,-.25)),LD=vec3(-3.55,1.55,5.05);
float sh(vec3 p,vec3 v,float D){float t=.04,s=1.;for(int i=0;i<44;i++){float h=M(p+v*t).x;s=min(s,9.*h/t);if(s<.01||t>D)break;t+=clamp(h,.025,.4);}return sat(s);}
vec3 pic(vec2 u){vec3 c=mix(vec3(1.5,.5,.14),vec3(2.7,1.65,.65),smoothstep(-.5,.35,u.y));c+=vec3(3.2,2.1,.9)*exp(-dot(u-vec2(.16,.16),u-vec2(.16,.16))*9.);c=mix(c,vec3(.55,.2,.14),smoothstep(.0,-.02,u.y+.3+.07*fb(vec2(u.x*6.,1.))));
 vec2 q=u-vec2(-.12,-.06);float m=length((q-vec2(0,.13))*vec2(1.15,1.))-.095;m=min(m,length((q-vec2(0,.175))*vec2(.95,1.15))-.105);m=smn(m,cap(q,vec2(0,-.05),vec2(0,.08),.055,.045),.03);m=smn(m,cap(q,vec2(-.2,-.1),vec2(.2,-.1),.07,.07),.05);m=smn(m,bx(q-vec2(0,-.4),vec2(.24,.3),.05),.05);c=mix(c,vec3(.1,.035,.05),smoothstep(.012,-.008,m));c+=vec3(2.4,1.2,.4)*smoothstep(.03,.0,abs(m))*.35*step(0.,q.x);
 c*=.82+.18*sin(u.y*330.);return c;}
vec3 bg(vec3 d){vec3 c=mix(vec3(.035,.07,.13),vec3(.006,.012,.04),smoothstep(.0,.5,d.y));vec2 q=d.xy/d.z;c+=vec3(.05,.07,.11)*smoothstep(.4,.8,fb(q*vec2(2.,4.)+3.))*.8;vec2 u=q*58.;vec2 i=floor(u);c+=vec3(.8,.9,1.2)*smoothstep(.13,0.,length(fract(u)-.5-(vec2(h1(i+3.),h1(i+8.))-.5)*.6))*step(.93,h1(i))*1.1;
 vec2 m=q-vec2(.66,.33);float a=length(m)-.047;c+=vec3(1.7,1.75,1.7)*smoothstep(.002,-.002,a)*(.75+.4*fb(m*30.))+vec3(.16,.22,.32)*exp(-max(a,0.)*9.);return c;}
vec3 shade(vec3 p,vec3 d,float id){vec3 n=N(p),al=vec3(.1),em=vec3(0);float gl=.12,ro=20.;
 if(id<.5){vec2 g=p.xz*1.6;g.x+=.5*mod(floor(g.y),2.);vec2 f=abs(fract(g)-.5);float e=smoothstep(.5,.45,max(f.x,f.y));al=vec3(.14,.075,.05)*(.45+.9*fb(p.xz*5.))*(.45+.55*e)*(.75+.5*h1(floor(g)));n=normalize(n+vec3(fb(p.xz*9.)-.5,0,fb(p.xz*9.+4.)-.5)*.16);gl=.25;}
 else if(id<1.5){vec2 g=vec2(p.x*2.3,p.y*6.5);g.x+=.5*mod(floor(g.y),2.);vec2 f=abs(fract(g)-.5);float e=smoothstep(.5,.4,f.x)*smoothstep(.5,.36,f.y);float pl=smoothstep(.46,.56,fb(p.xy*.9+2.));al=mix(vec3(.2,.085,.055)*(.5+.5*e)*(.7+.6*h1(floor(g))),vec3(.2,.17,.15)*(.6+.7*fb(p.xy*4.)),pl);if(p.z>5.38){al=abs(p.x)>3.6&&p.x>0.?vec3(.05):vec3(.03,.07,.075);if(p.x>0.){float b=step(.42,abs(fract((p.x-3.7)*3.+.5)-.5));em=vec3(1.5,.75,.24)*(1.-b)*.5;}}}
 else if(id<2.5){al=vec3(.13,.06,.03)*(.6+.8*fb(p.xz*vec2(2.,14.)));gl=.3;}
 else if(id<3.5){vec3 v=p-vec3(0,1.72,3.25);al=vec3(.09,.04,.022)*(.6+.8*fb(v.xy*vec2(3.,22.)));gl=.45;ro=34.;if(v.x>.58&&v.z<-.4){al=vec3(.035);if(v.y<-.08)al*=.4+1.6*step(.5,fract(v.y*16.));if(length(vec2(v.x-.78,abs(v.y-.255)-.125))<.09)al=vec3(.3,.27,.22);}}
 else if(id<4.5){vec3 v=p-vec3(-.17,1.74,3.25);return pic(v.xy)*.62*(.75+.5*smoothstep(.75,.2,length(v.xy)));}
 else if(id<5.5){vec3 v=p-vec3(0,.91,3.15);al=vec3(.05,.052,.06);gl=.5;ro=40.;if(v.z<-.38){if(abs(v.x+.25)<.3&&abs(v.y-.03)<.035)al=vec3(.004);em+=vec3(.15,2.6,.7)*step(abs(v.x-.42),.1)*step(abs(v.y),.026)*step(.3,fract(v.x*28.));em+=vec3(3.,.2,.1)*smoothstep(.016,.01,length(v.xy-vec2(.63,0.)));}}
 else if(id<6.5){float k=floor(p.x*1.13+8.);al=mix(vec3(.11,.1,.09),vec3(.06,.03,.035),h1(vec2(k,2.)));al*=.7+.6*fb(p.xy*9.);float hd=p.y-(abs(p.x)>1.25?1.36:.62);if(hd>0.)al=vec3(.022,.016,.014);gl=.1;ro=10.;}
 else{al=vec3(.12,.06,.03);gl=.3;}
 vec3 c=al*vec3(.03,.05,.09)*(1.+n.y)+em;vec3 v=LS-p;float D=length(v);v/=D;float s=sh(p+n*.02,v,D-.3);float fc=smoothstep(-.1,.7,-(-v.z)*-1.*-1.);fc=smoothstep(-.12,.5,v.z);vec3 K=vec3(2.7,1.4,.5)*7./(D*D+.6);if(id>1.5&&id<3.5)K*=.25;c+=K*s*mix(.06,1.,fc)*(al*(sat(dot(n,v))*.85+.15*sat(dot(n,v)+.5))+gl*.5*pow(sat(dot(n,normalize(v-d))),ro));
 if(id>5.5)c+=K*s*fc*vec3(1.,.75,.5)*pow(1.-sat(dot(-d,n)),2.5)*.085;
 s=sh(p+n*.02,LM,9.);c+=vec3(.16,.28,.5)*s*1.25*(al*sat(dot(n,LM))+gl*.35*pow(sat(dot(n,normalize(LM-d))),ro));
 v=LD-p;D=length(v);v/=D;c+=vec3(2.2,.9,.25)*.55/(D*D+.12)*al*sat(dot(n,v)*.8+.2);
 return c;}
vec3 scene(vec2 p){vec3 o=vec3(.35,2.35,-5.1),d=cam(o,vec3(0,1.62,3.))*normalize(vec3(p,1.42));float t=.3;vec2 h;bool hit=false;for(int i=0;i<190;i++){h=M(o+d*t);if(h.x<.0007*t){hit=true;break;}t+=h.x*.8;if(t>40.)break;}
 vec3 c=bg(d);if(hit){vec3 q=o+d*t;c=shade(q,d,h.y);if(h.y<.5){vec3 n=normalize(vec3((fb(q.xz*7.)-.5)*.14,1.,(fb(q.xz*7.+5.)-.5)*.14));vec3 r=reflect(d,n);float s=.05;vec2 g;bool k=false;for(int i=0;i<70;i++){g=M(q+r*s);if(g.x<.003){k=true;break;}s+=g.x;if(s>12.)break;}vec3 rc=k?shade(q+r*s,r,g.y):bg(r);c+=rc*(.05+.6*pow(1.-sat(-d.y),4.))*smoothstep(.35,.65,fb(q.xz*1.3+1.))*.7;}}
 vec3 v=vec3(0);float dt=.17,z=.4+dt*h1(p*731.+.5);for(int i=0;i<58;i++){if(z>t)break;vec3 q=o+d*z;vec3 l=LS-q;float D=length(l);l/=D;float f=smoothstep(.0,.65,l.z);if(f>.01){float s=sh(q,l,D-.3);v+=vec3(2.5,1.35,.55)*f*s/(D*D+.5)*(.3+1.3*fb3(q*1.1+vec3(0,2.,0)));}z+=dt;}c+=v*dt*.075;
 vec3 e=LD-o;vec2 w=vec2(dot(e,cam(o,vec3(0,1.62,3.))[0]),dot(e,cam(o,vec3(0,1.62,3.))[1]))/dot(e,cam(o,vec3(0,1.62,3.))[2])*1.42;c+=vec3(1.4,.6,.18)*exp(-length(p-w)*13.)*.22;
 for(int l=0;l<2;l++){vec2 u=p*(17.+float(l)*15.);vec2 i=floor(u);c+=vec3(1.3,.8,.35)*smoothstep(.09,0.,length(fract(u)-.5-(vec2(h1(i+3.),h1(i+8.))-.5)*.6))*step(.9,h1(i+float(l)*9.))*.28*exp(-length(p-vec2(0,.0))*2.2);}
 return pow(max(c,0.),vec3(1.1))*1.12;}
