/* TJSDS PDF aracı — çevrimdışı çalışma için önbellek. Yalnızca aracın kendi dosyalarını önbelleğe alır;
   hiçbir kullanıcı dosyası ağa gönderilmez (sayfa yalnızca bu sitenin kendi dosyalarını ister). */
const CACHE = 'tjsds-pdf-1.4-202612251236';
const FILES = ['./', './index.html', './manifest.webmanifest', './icon.svg', './icon-64.png', './icon-192.png', './icon-512.png', './icon-maskable-512.png', './apple-touch-icon.png', './TJSDS_PDF.bas'];

self.addEventListener('install', (e) => {
  e.waitUntil(caches.open(CACHE).then((c) => c.addAll(FILES.map((u) => new Request(u, { cache: 'reload' })))).then(() => self.skipWaiting()));
});
self.addEventListener('activate', (e) => {
  e.waitUntil(caches.keys()
    .then((keys) => Promise.all(keys.filter((k) => k.startsWith('tjsds-pdf-') && k !== CACHE).map((k) => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;
  if (req.mode === 'navigate') {
    // Sayfa: önce ağ (yeni sürüm gelsin), çevrimdışıysa önbellek
    e.respondWith(fetch(req).then((res) => {
      if (res.ok) { const copy = res.clone(); caches.open(CACHE).then((c) => c.put('./index.html', copy)); }
      return res;
    }).catch(() => caches.match('./index.html')));
    return;
  }
  e.respondWith(caches.match(req, { ignoreSearch: true }).then((hit) => hit || fetch(req)));
});
