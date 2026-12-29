#version 300 es
precision highp float;out vec4 O;uniform vec2 R,J;uniform sampler2D tB,tC,tN,tH;
#define PI 3.14159265
#define rot(a) mat2(cos(a),-sin(a),sin(a),cos(a))
float sat(float x){return clamp(x,0.,1.);}
float h1(vec2 p){vec3 q=fract(vec3(p.xyx)*.1031);q+=dot(q,q.yzx+33.33);return fract((q.x+q.y)*q.z);}
float h3(vec3 p){p=fract(p*.1031);p+=dot(p,p.zyx+31.32);return fract((p.x+p.y)*p.z);}
float n2(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*f*(f*(f*6.-15.)+10.);return mix(mix(h1(i),h1(i+vec2(1,0)),f.x),mix(h1(i+vec2(0,1)),h1(i+1.),f.x),f.y);}
float n3(vec3 p){vec3 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);
 return mix(mix(mix(h3(i),h3(i+vec3(1,0,0)),f.x),mix(h3(i+vec3(0,1,0)),h3(i+vec3(1,1,0)),f.x),f.y),mix(mix(h3(i+vec3(0,0,1)),h3(i+vec3(1,0,1)),f.x),mix(h3(i+vec3(0,1,1)),h3(i+1.),f.x),f.y),f.z);}
float fb(vec2 p){float a=.5,s=0.;for(int i=0;i<7;i++){s+=a*n2(p);p=mat2(1.6,1.2,-1.2,1.6)*p+7.3;a*=.5;}return s;}
float fb3(vec3 p){float a=.5,s=0.;for(int i=0;i<5;i++){s+=a*n3(p);p=p.yzx*2.03+3.1;a*=.5;}return s;}
float rid(vec2 p){float a=.5,s=0.,w=1.;for(int i=0;i<8;i++){float n=1.-abs(2.*n2(p)-1.);n*=n*w;w=sat(n*1.6);s+=a*n;p=mat2(1.6,1.2,-1.2,1.6)*p+3.7;a*=.5;}return s;}
float cap(vec2 p,vec2 a,vec2 b,float r,float q){vec2 d=b-a;float h=sat(dot(p-a,d)/dot(d,d));return length(p-a-d*h)-mix(r,q,h);}
float bx(vec2 p,vec2 b,float r){vec2 d=abs(p)-b+r;return length(max(d,0.))+min(max(d.x,d.y),0.)-r;}
float b3(vec3 p,vec3 b,float r){vec3 d=abs(p)-b+r;return length(max(d,0.))+min(max(d.x,max(d.y,d.z)),0.)-r;}
float smn(float a,float b,float k){float h=sat(.5+.5*(b-a)/k);return mix(b,a,h)-k*h*(1.-h);}
vec3 aces(vec3 x){return clamp((x*(2.51*x+.03))/(x*(2.43*x+.59)+.14),0.,1.);}
mat3 cam(vec3 o,vec3 t){vec3 f=normalize(t-o),r=normalize(cross(vec3(0,1,0),f));return mat3(r,cross(f,r),f);}
// armed figure seen from behind, height 1, feet at 0
float man(vec2 p){float d=cap(p,vec2(-.046,.47),vec2(-.066,.27),.062,.043);d=min(d,cap(p,vec2(-.066,.27),vec2(-.082,.06),.045,.03));
 float g=cap(p,vec2(.046,.47),vec2(.078,.28),.062,.043);g=min(g,cap(p,vec2(.078,.28),vec2(.083,.07),.045,.03));d=min(d,g);
 d=min(d,bx(p-vec2(-.09,.032),vec2(.036,.032),.016));d=min(d,bx(p-vec2(.092,.04),vec2(.035,.034),.016));d=min(d,bx(p-vec2(-.068,.29),vec2(.043,.026),.015));d=min(d,bx(p-vec2(.08,.3),vec2(.042,.026),.015));
 float t=cap(p,vec2(0,.52),vec2(0,.73),.074,.098);t=smn(t,cap(p,vec2(-.088,.765),vec2(.088,.765),.042,.042),.05);d=smn(d,t,.025);
 d=min(d,bx(p-vec2(0,.665),vec2(.094+.012*(p.y-.6),.115),.03));d=min(d,bx(p-vec2(0,.535),vec2(.092,.022),.012));d=min(d,bx(p-vec2(-.085,.52),vec2(.026,.036),.012));d=min(d,bx(p-vec2(.088,.5),vec2(.022,.055),.012));
 d=smn(d,cap(p,vec2(-.118,.765),vec2(-.158,.64),.042,.034),.012);d=min(d,cap(p,vec2(-.158,.64),vec2(-.1,.555),.033,.026));
 d=smn(d,cap(p,vec2(.118,.765),vec2(.165,.66),.042,.034),.012);d=min(d,cap(p,vec2(.165,.66),vec2(.15,.74),.032,.025));
 d=min(d,cap(p,vec2(0,.79),vec2(0,.86),.036,.033));float h=length((p-vec2(0,.915))*vec2(1.,.95))-.06;h=smn(h,bx(p-vec2(0,.882),vec2(.058,.032),.022),.012);d=smn(d,h,.012);
 vec2 q=(p-vec2(.03,.66))*rot(-.72);d=min(d,bx(q-vec2(.2,.0),vec2(.16,.0075),.004));d=min(d,bx(q-vec2(.1,.0),vec2(.09,.019),.006));d=min(d,bx(q-vec2(.33,.0),vec2(.035,.011),.004));d=min(d,bx(q-vec2(-.2,-.012),vec2(.05,.028),.01));d=min(d,cap(p,vec2(-.07,.77),vec2(-.078,1.02),.0035,.002));return d;}
vec3 scene(vec2 p);
void main(){vec2 u=(gl_FragCoord.xy+J-.5*R)/R.y;vec3 c=scene(u);c*=1.-.55*dot(u,u);O=vec4(max(c,0.),1);}
