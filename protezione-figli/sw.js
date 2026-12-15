"use strict";
/* Protezione Figli — Genitori (webapp PWA) — service worker.
   Cache solo dell'app shell statica. Mai in cache: dati di autenticazione,
   chiamate a Supabase, version.json e il file APK (.b64/.apk). */
var CACHE = "protezione-figli-genitori-v17";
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
  "./logo.png.b64"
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
    }).then(function () { return self.clients.claim(); })
  );
});

self.addEventListener("fetch", function (event) {
  var req = event.request;
  if (req.method !== "GET") return;
  var url = new URL(req.url);
  // Mai intercettare: altri domini (Supabase), APK, version.json.
  if (url.origin !== self.location.origin) return;
  if (/\.apk(\.b64)?$/i.test(url.pathname) || /version\.json$/i.test(url.pathname)) return;


  if (/\.png$/i.test(url.pathname)) {
    event.respondWith(
      caches.match(req).then(function (cached) {
        if (cached) return cached;
        return fetch(req.url + ".b64").then(function (res) { return res.text(); }).then(function (b64) {
          var bin = atob(b64.trim()); var bytes = new Uint8Array(bin.length);
          for (var i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
          var resp = new Response(bytes, { headers: { "Content-Type": "image/png" } });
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
