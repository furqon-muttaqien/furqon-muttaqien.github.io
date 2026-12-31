// Beranda: animasi jaringan peneliti dan karya, kartu yang muncul saat digulir, dan tombol Salin.
(()=>{
const kanvas=document.getElementById('jaringan');if(!kanvas)return;
const diam=matchMedia('(prefers-reduced-motion: reduce)');
document.querySelectorAll('.b-perintah button').forEach(b=>b.addEventListener('click',async()=>{const k=b.previousElementSibling;
  try{await navigator.clipboard.writeText(k.textContent);b.textContent='Tersalin';}catch{getSelection().selectAllChildren(k);b.textContent='Ctrl+C';}
  setTimeout(()=>b.textContent='Salin',2000);}));
if(!diam.matches&&'IntersectionObserver' in window){
  document.documentElement.classList.add('gerak');
  const lihat=new IntersectionObserver(a=>a.forEach(e=>{if(e.isIntersecting){e.target.classList.add('tampak');lihat.unobserve(e.target);}}),{rootMargin:'0px 0px -8% 0px'});
  document.querySelectorAll('.muncul').forEach(e=>lihat.observe(e));
}
const c=kanvas.getContext('2d');if(!c)return; // Tanpa kanvas, yang tampil gradasi diam.
const JARAK=150,LAJU=.16;let W=0,H=0,titik=[],denyut=[],kursor=null,jalan=0,tampak=true,jeda=false,lalu=0;
const acak=(a,b)=>a+Math.random()*(b-a);
function ukur(){const r=kanvas.getBoundingClientRect(),d=Math.min(devicePixelRatio||1,2);if(!r.width)return;
  const sx=W?r.width/W:1,sy=H?r.height/H:1;W=r.width;H=r.height;kanvas.width=W*d;kanvas.height=H*d;c.setTransform(d,0,0,d,0,0);
  const n=Math.round(Math.min(110,Math.max(34,W*H/9500)));titik.forEach(t=>{t.x*=sx;t.y*=sy;});
  while(titik.length<n){const s=acak(0,Math.PI*2);titik.push({x:acak(0,W),y:acak(0,H),vx:Math.cos(s)*LAJU,vy:Math.sin(s)*LAJU,r:titik.length%7===0?acak(4,5.5):acak(1.6,2.8),emas:titik.length%14===0});}
  titik.length=n;gambar();}
function gambar(){c.clearRect(0,0,W,H);c.lineWidth=1;
  for(let i=0;i<titik.length;i++){const a=titik[i];for(let j=i+1;j<titik.length;j++){const b=titik[j],dx=a.x-b.x,dy=a.y-b.y,q=dx*dx+dy*dy;if(q>JARAK*JARAK)continue;
      const k=1-Math.sqrt(q)/JARAK;c.strokeStyle=`rgba(160,215,222,${(k*.5).toFixed(3)})`;c.beginPath();c.moveTo(a.x,a.y);c.lineTo(b.x,b.y);c.stroke();}
    if(kursor){const d=Math.hypot(a.x-kursor.x,a.y-kursor.y);if(d<190){c.strokeStyle=`rgba(224,185,63,${((1-d/190)*.75).toFixed(3)})`;c.beginPath();c.moveTo(a.x,a.y);c.lineTo(kursor.x,kursor.y);c.stroke();}}}
  for(const p of denyut){const x=p.a.x+(p.b.x-p.a.x)*p.t,y=p.a.y+(p.b.y-p.a.y)*p.t;c.fillStyle='rgba(255,235,170,.95)';c.beginPath();c.arc(x,y,2,0,7);c.fill();}
  for(const a of titik){c.fillStyle=a.emas?'#e0b93f':a.r>3?'#bfe6eb':'rgba(190,228,233,.75)';c.beginPath();c.arc(a.x,a.y,a.r,0,7);c.fill();}}
function langkah(w){jalan=requestAnimationFrame(langkah);const d=Math.min((w-lalu)/16.7,3);if(w-lalu<30)return;lalu=w; // sekitar 30 gambar per detik sudah halus
  for(const a of titik){a.x+=a.vx*d;a.y+=a.vy*d;if(a.x<-20)a.x=W+20;if(a.x>W+20)a.x=-20;if(a.y<-20)a.y=H+20;if(a.y>H+20)a.y=-20;}
  denyut=denyut.filter(p=>(p.t+=.012*d)<1&&Math.hypot(p.a.x-p.b.x,p.a.y-p.b.y)<JARAK);
  if(denyut.length<7&&Math.random()<.08){const a=titik[Math.random()*titik.length|0],b=titik.find(t=>t!==a&&Math.random()<.4&&Math.hypot(a.x-t.x,a.y-t.y)<JARAK);if(b)denyut.push({a,b,t:0});}
  gambar();}
function atur(){const mau=tampak&&!jeda&&!diam.matches&&!document.hidden;if(mau&&!jalan){lalu=performance.now();jalan=requestAnimationFrame(langkah);}else if(!mau&&jalan){cancelAnimationFrame(jalan);jalan=0;}}
const kepala=kanvas.parentElement,tombol=document.getElementById('jeda');
tombol.hidden=diam.matches;tombol.addEventListener('click',()=>{jeda=!jeda;tombol.textContent=jeda?'Jalankan animasi':'Hentikan animasi';atur();});
kepala.addEventListener('pointermove',e=>{if(e.pointerType==='touch')return;const r=kanvas.getBoundingClientRect();kursor={x:e.clientX-r.left,y:e.clientY-r.top};});
kepala.addEventListener('pointerleave',()=>{kursor=null;});
diam.addEventListener('change',()=>{tombol.hidden=diam.matches;atur();gambar();});
document.addEventListener('visibilitychange',atur);
new ResizeObserver(ukur).observe(kanvas);
if('IntersectionObserver' in window)new IntersectionObserver(a=>{tampak=a[0].isIntersecting;atur();}).observe(kanvas);
ukur();atur();
})();
