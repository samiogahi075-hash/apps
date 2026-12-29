const vec3 L=normalize(vec3(0.,.12,1.));
float wlk(vec2 p){float d=cap(p,vec2(-.02,.48),vec2(-.055,.25),.06,.042);d=min(d,cap(p,vec2(-.055,.25),vec2(-.06,.035),.042,.028));float g=cap(p,vec2(.025,.48),vec2(.05,.27),.06,.042);g=min(g,cap(p,vec2(.05,.27),vec2(.035,.075),.042,.028));d=min(d,g);d=min(d,bx(p-vec2(-.065,.022),vec2(.034,.022),.015));d=min(d,bx(p-vec2(.034,.06),vec2(.03,.024),.015));
 float t=cap(p,vec2(0,.5),vec2(0,.74),.08,.098);t=smn(t,cap(p,vec2(-.095,.765),vec2(.095,.765),.04,.04),.05);float k=max(cap(p,vec2(0,.3),vec2(0,.66),.125,.1),.25-p.y+.012*sin(p.x*60.));d=min(smn(d,t,.03),k);
 d=smn(d,cap(p,vec2(-.125,.76),vec2(-.155,.58),.04,.033),.015);d=min(d,cap(p,vec2(-.155,.58),vec2(-.145,.42),.032,.024));d=smn(d,cap(p,vec2(.125,.76),vec2(.158,.59),.04,.033),.015);d=min(d,cap(p,vec2(.158,.59),vec2(.15,.44),.032,.024));d=min(d,cap(p,vec2(0,.79),vec2(0,.86),.036,.033));float h=length((p-vec2(0,.925))*vec2(1.12,.95))-.058;return smn(d,h,.014);}
vec3 sky(vec3 d){float y=max(d.y,0.),s=max(dot(d,L),0.);vec3 c=mix(vec3(1.15,.52,.36),vec3(.32,.17,.38),smoothstep(0.,.2,y));c=mix(c,vec3(.035,.045,.14),smoothstep(.14,.6,y));
 vec2 q=d.xz/(d.y+.12);vec2 w=vec2(fb(q*.55+1.),fb(q*.55+6.));float n=fb(q*vec2(.7,1.)+w*1.9),n0=fb(q*vec2(.7,1.)+w*1.9-normalize(q-vec2(0.,4.2))*.3);float cl=smoothstep(.38,.72,n);float R=length(d.xy-L.xy*1.);
 float li=sat((n-n0)*4.5+.4);vec3 cc=mix(vec3(.07,.05,.14),vec3(2.3,1.15,.62),li*li)*(.28+1.7*exp(-R*2.6));
 vec2 u=d.xy/d.z*64.,i=floor(u);c+=vec3(1.,.95,1.2)*smoothstep(.12,0.,length(fract(u)-.5-(vec2(h1(i+3.),h1(i+8.))-.5)*.6))*step(.92,h1(i))*smoothstep(.22,.5,y)*1.2;
 c=mix(c,cc,cl*.93*smoothstep(.0,.06,d.y)*smoothstep(.05,.2,R));
 c+=vec3(2.4,1.3,.6)*exp(-R*8.)*.6+vec3(8.,6.,3.6)*exp(-pow(R*19.,2.));
 float a=atan(d.x-L.x,d.y-L.y);float ry=fb(vec2(a*5.,2.))*.7+.5*fb(vec2(a*14.,7.));c+=vec3(1.7,1.05,.6)*pow(sat(ry*1.5-.35),1.8)*exp(-R*2.2)*.6;return c;}
float mt(float x,float k){return .55*rid(vec2(x*(1.1+k*.5)+k*7.3,k*3.))+.12*fb(vec2(x*9.,k));}
vec3 scene(vec2 p){float H=-.105;vec3 d=normalize(vec3(p.x,p.y-H,1.15));vec3 c;float R=length(p-vec2(0,.03));
 #define LAND(q,cc) for(int k=0;k<4;k++){float f=float(k);float side=smoothstep(.03+.05*f,.5+.12*f,abs(q.x+.02*sin(f*4.)));float y=H+.012*(4.-f)*.4+(.09+.075*f)*mt(q.x,f)*side*1.5;float m=smoothstep(.0018,-.0018,q.y-y);vec3 col=mix(vec3(1.15,.6,.45),vec3(.035,.025,.075),sat(.22+f*.27));col=mix(col,vec3(1.7,.9,.55),exp(-abs(q.x)*5.)*.55*(1.-f*.18));col+=vec3(1.5,.75,.4)*exp(-abs(q.y-y)*120.)*exp(-abs(q.x)*2.5)*.45;col=mix(col,vec3(1.2,.65,.5),exp(-(q.y-H)*26.)*.45);cc=mix(cc,col,m);}
 if(p.y>H){c=sky(d);LAND(p,c)}
 else{float t=1./(H-p.y+.002);vec2 w=vec2(p.x*t,t*1.15);float e=.02;float f=1./(1.+t*.05);
  #define W(q) (fb((q)*vec2(.5,1.4))+.3*fb((q)*vec2(2.,5.)+3.))
  float a=W(w);vec2 g=vec2(W(w+vec2(e,0))-a,W(w+vec2(0,e))-a)/e;vec2 q=vec2(p.x+g.x*.018*f*(1.+6./t),2.*H-p.y+abs(g.y)*.035*f*(1.+3./t));vec3 r=sky(normalize(vec3(q.x,max(q.y-H,.002),1.15)));LAND(q,r)
  float F=mix(.42,.95,exp(-(H-p.y)*4.));c=r*F*vec3(.88,.86,1.)+vec3(.008,.012,.035);
  // stone path
  float hw=.008+.33*(H-p.y)+.006*fb(vec2(t*3.,floor(p.x>0.?1.:0.)*5.));float cx=.035*sin(t*.9+.4)*sat((H-p.y)*9.)*exp(-(H-p.y)*3.);float X=(p.x-cx)/hw;float pm=smoothstep(1.02,.96,abs(X));
  vec2 st=vec2(X*1.7,t*1.05);st.x+=.5*mod(floor(st.y),2.);vec2 fr=abs(fract(st)-.5);float jo=smoothstep(.5,.44,fr.x)*smoothstep(.5,.4,fr.y);float hh=h1(floor(st)+3.);float wet=smoothstep(.35,.7,fb(st*1.3+hh*3.));
  vec3 sc=vec3(.05,.035,.06)*(.5+fb(st*7.))*(.5+.8*hh);sc+=vec3(1.7,.9,.5)*(.05+.5*wet*wet)*exp(-abs(p.x-.01)*4.5)*(.25+.75*jo)*(.35+1.1*exp(-(H-p.y)*4.))*(.6+.7*fb(st*vec2(9.,30.)));sc*=.25+.75*jo;c=mix(c,sc,pm);c+=vec3(1.4,.8,.5)*smoothstep(.035,.0,abs(abs(X)-1.01))*.35*exp(-abs(p.x)*3.)*fb(vec2(t*8.,3.));}
 c+=vec3(1.25,.68,.45)*exp(-abs(p.y-H-.01)*17.)*exp(-abs(p.x)*1.5)*.5*(.45+fb(vec2(p.x*4.,p.y*14.)));
 c+=vec3(1.5,.8,.4)*exp(-R*4.2)*.2;
 {vec2 z=(p-vec2(.0,-.262))*vec2(1.,-1.);float s2=max(cap(z,vec2(0,0),vec2(.0,.3),.02,.06),-z.y);c*=1.-.72*smoothstep(.022,-.022,s2)*smoothstep(.3,.05,z.y);}
 vec2 m=(p-vec2(0.,-.268))/.262;float s=wlk(m);c=mix(c,vec3(.02,.012,.03)+vec3(3.2,1.9,1.1)*smoothstep(-.016,-.001,s)*.5*smoothstep(.1,.9,m.y),smoothstep(.006,-.006,s));c+=vec3(1.5,.9,.5)*exp(-length((m-vec2(0,.95))*vec2(1.,.8))*2.4)*.06;
 for(int l=0;l<3;l++){vec2 u=p*(9.+float(l)*9.);u.y-=float(l);vec2 i=floor(u);float a=h1(i+float(l)*9.);c+=vec3(1.6,1.05,.6)*smoothstep(.1,0.,length(fract(u)-.5-(vec2(h1(i+3.),h1(i+8.))-.5)*.6))*step(.86,a)*.45*exp(-R*1.6);}
 return pow(c,vec3(1.18))*.62;}
