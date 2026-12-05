/* Celi: funciona sem internet. A página principal busca a versão nova quando há rede;
   os demais arquivos vêm do cache primeiro. Mude VERSAO a cada atualização dos arquivos. */
const VERSAO = 'celi-v4';
const ARQUIVOS = [
  './', 'index.html', 'celi.webp', 'manifest.webmanifest', 'privacidade.html', 'termos.html',
  'icons/icon-192.png', 'icons/icon-512.png', 'icons/maskable-512.png', 'icons/apple-touch-icon.png', 'icons/favicon-32.png',
  'config.js', 'vendor/supabase.js', 'vendor/three.min.js', 'vendor/fonts/fonts.css',
  'vendor/fonts/fredoka-latin-500-normal.woff2', 'vendor/fonts/fredoka-latin-600-normal.woff2', 'vendor/fonts/fredoka-latin-700-normal.woff2',
  'vendor/fonts/nunito-latin-600-normal.woff2', 'vendor/fonts/nunito-latin-700-normal.woff2', 'vendor/fonts/nunito-latin-800-normal.woff2', 'vendor/fonts/nunito-latin-900-normal.woff2',
  'vendor/fonts/jetbrains-mono-latin-500-normal.woff2', 'vendor/fonts/jetbrains-mono-latin-700-normal.woff2'
];
self.addEventListener('install', e => {
  e.waitUntil(caches.open(VERSAO).then(c => c.addAll(ARQUIVOS)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== VERSAO).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const r = e.request;
  if (r.method !== 'GET' || new URL(r.url).origin !== location.origin) return;
  if (r.mode === 'navigate' || r.url.endsWith('/config.js')) {
    const chave = r.mode === 'navigate' ? 'index.html' : r;
    e.respondWith(fetch(r).then(res => { const cp = res.clone(); caches.open(VERSAO).then(c => c.put(chave, cp)); return res; })
      .catch(() => caches.match(chave, {ignoreSearch: true})));
    return;
  }
  e.respondWith(caches.match(r, {ignoreSearch: true}).then(hit => hit || fetch(r).then(res => {
    if (res.ok) { const cp = res.clone(); caches.open(VERSAO).then(c => c.put(r, cp)); }
    return res;
  })));
});
self.addEventListener('notificationclick', e => {
  e.notification.close();
  e.waitUntil(self.clients.matchAll({type: 'window'}).then(cs => cs.length ? cs[0].focus() : self.clients.openWindow('./')));
});
