# Protezione Figli — parte web (PWA genitore)

Pagina web/PWA per il genitore: account, profili figli, regole (limite
giornaliero feriali/weekend, fascia di blocco/notte, pausa totale, PIN
genitore, limiti per singola app) e generazione del **codice di
collegamento** da incollare nell'app Android sul telefono del figlio.
Include anche il pulsante «Scarica l'app Android figlio».

Indirizzo previsto: https://marcodadamo.github.io/protezione-figli/

Questo progetto è una visione di Marco D'Adamo.

## File

- `index.html` — pagina autonoma (CSS/JS inline, italiano, mobile-first).
- `manifest.webmanifest` — nome/short_name «Protezione Figli», display
  `standalone`, `start_url`/`scope` `./`, icone 192/512 e maskable.
- `sw.js` — service worker: cache solo dell'app shell statica; mai in cache
  dati di autenticazione, chiamate a Supabase, `version.json`, APK.
- `favicon-32.png`, `icon-192.png`, `icon-512.png`, `maskable-192.png`,
  `maskable-512.png`, `apple-touch-icon.png` (180×180), `logo.png` (512×512)
  — logo ufficiale Protezione Figli fornito da Marco (scudo blu/oro,
  famiglia, lucchetto, testo «Protezione Figli»); le maskable hanno padding
  in zona sicura su fondo blu coerente.
- `version.json` — versione corrente dell'app Android figlio (per il
  controllo aggiornamenti): `versionCode` 1, `versionName` "1.0".
- `ProtezioneFigli.apk.b64` — **non incluso qui**: lo fornisce chi compila
  l'app Android figlio (APK codificato base64). Il pulsante di download lo
  scarica con `cache: no-store` + timestamp anti-cache, lo decodifica a
  chunk e lo salva come `ProtezioneFigli-1.0.apk`. Se il file manca, la
  pagina mostra un errore chiaro.

## Account genitore (Supabase)

- URL: `https://zesnqhjuzssaitjegzlb.supabase.co` (publishable key nel client).
- Funzioni: Registrati (nome, email, password, conferma; conferma via email),
  Accedi, Recupera password (il link di recupero riporta su questa pagina e
  mostra il modulo per impostare la nuova password), Profilo, Esci.
- Sessione persistente in `localStorage` con refresh token.
- **Configurazione una tantum:** in Supabase → Authentication → URL
  Configuration aggiungere come Redirect URL:
  `https://marcodadamo.github.io/protezione-figli/`
- La dashboard (profili e regole) richiede l'accesso. Se Supabase è
  irraggiungibile la pagina lo dichiara e non mostra dati inventati; con una
  sessione già presente su quel dispositivo le regole locali restano usabili.

## Dove stanno le regole (v1)

I profili figli e le regole sono salvati in `localStorage` sul dispositivo
del genitore (chiave per account). Non vengono sincronizzati sul server:
arrivano al telefono del figlio solo tramite codice di collegamento. A ogni
modifica va generato un nuovo codice e incollato di nuovo sul telefono del
figlio. La sincronizzazione live è il passo successivo (tabelle server).

Il PIN genitore (4–6 cifre) è salvato in locale, non viene mostrato in
chiaro dopo il salvataggio (campo password; vuoto = mantieni il precedente)
ed è incluso nel codice di collegamento: il codice va trattato come una
password.

Limiti per app: elenco predefinito (YouTube, TikTok, Instagram, WhatsApp,
Telegram, Chrome, Giochi (categoria), Roblox, Minecraft, Snapchat,
Facebook, Netflix) con package Android noti; «Giochi (categoria)» ha
`pkg: ""`. Campo vuoto = nessun limite specifico (non entra nel payload);
`0` = app bloccata.

## Codice di collegamento — formato esatto (per l'app Android)

```
PF1.<base64url>.<checksum>
```

- `<base64url>`: JSON codificato UTF-8, poi base64url (alfabeto con `-` e
  `_` al posto di `+` e `/`), **senza padding** (`=` finali rimossi).
- `<checksum>`: **FNV-1a a 32 bit** calcolato sui **byte ASCII del segmento
  base64url** (non sul JSON):
  - `hash = 2166136261` (0x811c9dc5, offset basis)
  - per ogni byte `b` del segmento, in ordine:
    `hash = hash XOR b`, poi `hash = (hash * 16777619) mod 2^32`
    (16777619 = 0x01000193, primo FNV)
  - risultato scritto come **8 cifre esadecimali minuscole**, con zeri
    iniziali se serve.
  - In Java/Kotlin: usare `Int` con overflow naturale (o `Long` mascherato
    con `0xFFFFFFFFL` a ogni moltiplicazione); il confronto va fatto sulla
    stringa esadecimale a 8 cifre.
- L'app Android deve: verificare prefisso `PF1`, ricalcolare il checksum sul
  segmento ricevuto e rifiutare il codice se non coincide, poi decodificare
  base64url (riaggiungendo il padding) e leggere il JSON.

### Payload JSON

Campi, in quest'ordine di generazione (l'app non deve dipendere dall'ordine):

```json
{
  "v": 1,
  "childName": "Luca",
  "age": 11,
  "dailyMinutes": 120,
  "weekendMinutes": 180,
  "nightEnabled": true,
  "nightStart": "22:00",
  "nightEnd": "07:00",
  "paused": false,
  "pin": "1234",
  "apps": [
    {"name": "YouTube", "pkg": "com.google.android.youtube", "minutes": 30},
    {"name": "TikTok", "pkg": "com.zhiliaoapp.musically", "minutes": 0},
    {"name": "Giochi (categoria)", "pkg": "", "minutes": 60}
  ],
  "issuedAt": "2026-12-14T20:00:00.000Z"
}
```

- `dailyMinutes` / `weekendMinutes`: limite smartphone minuti/giorno
  (feriali / sabato-domenica); 0 = bloccato tutto il giorno.
- `nightEnabled`, `nightStart`, `nightEnd`: fascia di blocco/notte `HH:MM`,
  può attraversare la mezzanotte.
- `paused`: pausa totale / blocco immediato.
- `pin`: PIN genitore, stringa di 4–6 cifre.
- `apps`: solo le app con limite specifico impostato; `minutes: 0` = bloccata.
- `issuedAt`: istante di generazione ISO 8601 UTC.

### Esempio di test (checksum da riprodurre identico)

Payload: quello qui sopra, con `issuedAt` fissato a
`2026-12-14T20:00:00.000Z`. JSON compatto (nessuno spazio):

```
{"v":1,"childName":"Luca","age":11,"dailyMinutes":120,"weekendMinutes":180,"nightEnabled":true,"nightStart":"22:00","nightEnd":"07:00","paused":false,"pin":"1234","apps":[{"name":"YouTube","pkg":"com.google.android.youtube","minutes":30},{"name":"TikTok","pkg":"com.zhiliaoapp.musically","minutes":0},{"name":"Giochi (categoria)","pkg":"","minutes":60}],"issuedAt":"2026-12-14T20:00:00.000Z"}
```

Codice risultante (checksum atteso `815f1c57`):

```
PF1.eyJ2IjoxLCJjaGlsZE5hbWUiOiJMdWNhIiwiYWdlIjoxMSwiZGFpbHlNaW51dGVzIjoxMjAsIndlZWtlbmRNaW51dGVzIjoxODAsIm5pZ2h0RW5hYmxlZCI6dHJ1ZSwibmlnaHRTdGFydCI6IjIyOjAwIiwibmlnaHRFbmQiOiIwNzowMCIsInBhdXNlZCI6ZmFsc2UsInBpbiI6IjEyMzQiLCJhcHBzIjpbeyJuYW1lIjoiWW91VHViZSIsInBrZyI6ImNvbS5nb29nbGUuYW5kcm9pZC55b3V0dWJlIiwibWludXRlcyI6MzB9LHsibmFtZSI6IlRpa1RvayIsInBrZyI6ImNvbS56aGlsaWFvYXBwLm11c2ljYWxseSIsIm1pbnV0ZXMiOjB9LHsibmFtZSI6Ikdpb2NoaSAoY2F0ZWdvcmlhKSIsInBrZyI6IiIsIm1pbnV0ZXMiOjYwfV0sImlzc3VlZEF0IjoiMjAyNi0xMi0xNFQyMDowMDowMC4wMDBaIn0.815f1c57
```

## Limiti dichiarati in pagina

- Senza i permessi sul telefono del figlio (Accessibilità, Accesso ai dati
  di utilizzo, sopra altre app, batteria) il blocco non è attivo.
- Se i permessi vengono revocati o l'app disinstallata, il figlio può
  aggirare i limiti; Device Admin opzionale rende la disinstallazione più
  difficile.
- Non è Google Family Link.
- v1: regole in locale genitore + trasferimento via codice; sincronizzazione
  live = passo successivo con tabelle server.
