"use strict";
/* Protezione Figli — Genitori (webapp PWA) — service worker.
   Cache solo dell'app shell statica. Mai in cache: dati di autenticazione,
   chiamate a Supabase, version.json e il file APK (.b64/.apk). */
var CACHE = "protezione-figli-genitori-v71";
var SHELL = [
  "./",
  "./index.html",
  "./manifest.webmanifest",
  "./favicon-32.png.b64",
  "./icon-192.png.b64",
  "./icon-512.png.b64",
  "./maskable-192.png.b64",
  "./maskable-512.png.b64",
  "./apple-touch-icon.png.b64",
  "./logo.png.b64",
  "./bovser.png.b64",
  "./bovser-symbol.png.b64",
  "./landing-desktop.webp.b64",
  "./landing-mobile.webp.b64"
];

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(CACHE).then(function (cache) { return cache.addAll(SHELL); })
      .then(function () { return self.skipWaiting(); })
  );
});

self.addEventListener("activate", function (event) {
  event.waitUntil(
    caches.keys().then(function (keys) {
      return Promise.all(keys.filter(function (k) { return k !== CACHE; })
        .map(function (k) { return caches.delete(k); }));
    }).then(function () {
      // Icona notifiche: decodifica icon-192.png.b64 e mettila in cache
      // come icon-192.png, cosi' showNotification la trova davvero.
      return caches.open(CACHE).then(function (cache) {
        return fetch("./icon-192.png.b64").then(function (res) {
          return res.text();
        }).then(function (b64) {
          var bin = atob(b64.trim());
          var bytes = new Uint8Array(bin.length);
          for (var i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
          return cache.put("./icon-192.png",
            new Response(bytes, { headers: { "Content-Type": /\.webp$/i.test(url.pathname) ? "image/webp" : /\.jpe?g$/i.test(url.pathname) ? "image/jpeg" : "image/png" } }));
        }).catch(function () {});
      });
    }).then(function () { return self.clients.claim(); })
  );
});

self.addEventListener("fetch", function (event) {
  var req = event.request;
  if (req.method !== "GET") return;
  var url = new URL(req.url);
  // Mai intercettare: altri domini (Supabase), APK, version.json.
  if (url.origin !== self.location.origin) return;
  if (/\.(apk|zip)(\.b64(\.part\d+)?)?$/i.test(url.pathname) || /version\.json$/i.test(url.pathname) || /bovser-download\.json$/i.test(url.pathname)) return;


  if (/\.(png|webp|jpe?g)$/i.test(url.pathname)) {
    event.respondWith(
      caches.match(req).then(function (cached) {
        if (cached) return cached;
        return fetch(req.url + ".b64").then(function (res) { return res.text(); }).then(function (b64) {
          var bin = atob(b64.trim()); var bytes = new Uint8Array(bin.length);
          for (var i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
          var resp = new Response(bytes, { headers: { "Content-Type": /\.webp$/i.test(url.pathname) ? "image/webp" : /\.jpe?g$/i.test(url.pathname) ? "image/jpeg" : "image/png" } });
          var copy = resp.clone();
          caches.open(CACHE).then(function (cache) { cache.put(req, copy); });
          return resp;
        });
      })
    );
    return;
  }

  if (req.mode === "navigate") {
    // Pagina: prima la rete (versione aggiornata), poi la copia in cache offline.
    event.respondWith(
      fetch(req).then(function (res) {
        var copy = res.clone();
        caches.open(CACHE).then(function (cache) { cache.put("./index.html", copy); });
        return res;
      }).catch(function () {
        return caches.match("./index.html");
      })
    );
    return;
  }

  // Risorse statiche dell'app shell: cache prima, rete come riserva.
  event.respondWith(
    caches.match(req).then(function (cached) {
      return cached || fetch(req).then(function (res) {
        if (res.ok) {
          var copy = res.clone();
          caches.open(CACHE).then(function (cache) { cache.put(req, copy); });
        }
        return res;
      });
    })
  );
});

/* Notifiche richieste siti/installazioni: al tocco apri la scheda Oggi con la
   richiesta da confermare/rifiutare, riusando la finestra esistente. */
self.addEventListener("notificationclick", function (event) {
  event.notification.close();
  var target = (event.notification.data && event.notification.data.url) ||
    new URL("./?scheda=oggi&richieste=1", self.registration.scope).href;
  event.waitUntil(
    self.clients.matchAll({ type: "window", includeUncontrolled: true })
      .then(function (clientList) {
        for (var i = 0; i < clientList.length; i++) {
          var client = clientList[i];
          if (client.url.indexOf(self.registration.scope) === 0 &&
              "focus" in client) {
            if ("navigate" in client) {
              return client.navigate(target).then(function (c) {
                return (c || client).focus();
              }).catch(function () { return client.focus(); });
            }
            return client.focus();
          }
        }
        if (self.clients.openWindow) return self.clients.openWindow(target);
      })
  );
});
