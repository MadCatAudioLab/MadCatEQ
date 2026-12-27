// MadCatEQ instalado no PC: com internet, sempre a versão do GitHub; sem internet, a última cópia guardada.
// Só cuida da página do app; o resto (APK, Seletor de Slots, links) passa direto. Não precisa mudar a cada versão.
const CACHE = 'madcateq', HOME = new URL('./', self.location).href;
const WAIT = 6000;   // rede lenta: depois disso abre a cópia guardada, e a nova fica para a próxima abertura

const update = async () => {
  const r = await fetch(HOME, { cache: 'no-cache' });   // confere com o GitHub; só baixa se mudou
  if (r.ok) await (await caches.open(CACHE)).put(HOME, r.clone());
  return r;
};
self.addEventListener('install', e => { self.skipWaiting(); e.waitUntil(update()); });
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));
self.addEventListener('fetch', e => {
  if (e.request.mode !== 'navigate') return;
  const u = new URL(e.request.url), p = u.origin + u.pathname;
  if (p !== HOME && p !== HOME + 'index.html') return;
  const net = update();
  e.waitUntil(net.catch(() => {}));
  e.respondWith((async () => {
    const old = await (await caches.open(CACHE)).match(HOME);
    if (!old) return net;
    const slow = new Promise(ok => setTimeout(ok, WAIT, null));
    const r = await Promise.race([net.catch(() => null), slow]);
    return r && r.ok ? r : old;
  })());
});
