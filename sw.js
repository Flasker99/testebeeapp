const V="apiario-v32",SHELL=["./","index.html","manifest.webmanifest","icons/icon-192.png","icons/icon-512.png"];
self.addEventListener("install",e=>{e.waitUntil(caches.open(V).then(c=>c.addAll(SHELL)).then(()=>self.skipWaiting()))});
self.addEventListener("activate",e=>{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==V).map(x=>caches.delete(x)))).then(()=>clients.claim()))});
/* só guarda em cache a própria app e os tipos de letra; meteorologia e mosaicos do mapa vão sempre à rede (nunca ficam desatualizados) */
self.addEventListener("fetch",e=>{if(e.request.method!=="GET")return;
 const u=new URL(e.request.url);if(u.origin!==location.origin)return;
 if(/\/admin\//.test(u.pathname))return; /* o painel de administração nunca fica em cache */
 if(u.origin===location.origin&&/\/config\.js$/.test(u.pathname)){e.respondWith(fetch(e.request,{cache:"no-store"}).then(r=>{if(r.ok){const c2=r.clone();caches.open(V).then(c=>c.put(e.request,c2))}return r}).catch(()=>caches.match(e.request).then(h=>h||new Response("",{headers:{"content-type":"text/javascript"}}))));return}
 e.respondWith(caches.open(V).then(async c=>{const hit=await c.match(e.request);
  const net=fetch(e.request).then(r=>{if(r.ok||r.type==="opaque")c.put(e.request,r.clone());return r}).catch(()=>hit||c.match("index.html"));
  return hit||net}))});
