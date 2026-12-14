# Protezione Figli — parte web (PWA genitore)

Pagina web/PWA per il genitore: account, profili figli, regole (limite
giornaliero feriali/weekend, fascia di blocco/notte, pausa totale, PIN
genitore, limiti per singola app) **sincronizzazione automatica** delle regole sul telefono del figlio e
generazione del **codice di collegamento PF2** (primo collegamento e
riserva offline; i vecchi PF1 restano accettati dall'app).
Include anche il pulsante pubblico «Scarica l'app Android figlio (APK)»
(versione 1.5) ben visibile in alto nella pagina, scaricabile anche
senza login, più lo stesso pulsante nella dashboard genitore.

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
- `version.json` — versione corrente dell'app Android figlio:
  `versionCode` 6, `versionName` "1.5".
- `ProtezioneFigli.apk.b64` — APK figlio codificato base64 (snapshot
  GitHub solo UTF-8). Il pulsante di download lo scarica con
  `cache: no-store` + timestamp anti-cache, lo decodifica a chunk e lo
  salva come `ProtezioneFigli-1.5.apk`.
- `attivazione-calcolatore.sql` — SQL una tantum per il Calcolatore
  giornaliero (tabella `pf_usage` + RPC `pf_report_usage`); stesso codice
  nel pannello di attivazione della dashboard.
- `attivazione-sincronizzazione.sql` — SQL da eseguire una volta in
  Supabase SQL Editor per attivare la sincronizzazione (vedi sotto);
  lo stesso codice è nel pannello di attivazione della pagina.

## Account genitore (Supabase)

- URL: `https://zmcfmjghzazlesiubkbn.supabase.co` (progetto dedicato) (publishable key nel client).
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

## App figlio in sola lettura (v1.5)

Nell'app del figlio le regole NON si possono modificare: la schermata
principale mostra solo stato, regole ricevute, tempo usato/residuo, fascia
notte, stato sincronizzazione e «Aggiorna regole ora». Codice di
collegamento, regole manuali e guida permessi stanno nell'**Area
genitore**, nascosta finche' non si inserisce il PIN attuale (alla prima
installazione, senza regole/PIN, la configurazione resta possibile).
Le regole si modificano solo dalla piattaforma genitore e arrivano con la
sincronizzazione automatica. Uscendo dall'app l'Area genitore si richiude.

## Sincronizzazione automatica (v1.2)

Al salvataggio (e alla generazione del codice) la piattaforma fa upsert
delle regole su `public.pf_rules` con la sessione del genitore
(RLS: solo `parent_id = auth.uid()`). Il telefono del figlio (app 1.2+)
le scarica circa ogni 60 secondi a schermo acceso, all'apertura e con
«Aggiorna regole ora», tramite la RPC `pf_get_rules(child_key, secret)`:
il segreto casuale (256 bit) arriva una volta sola nel codice PF2 e sul
server sta solo il suo hash SHA-256; nessuna lettura anonima diretta
della tabella. Nelle regole sincronizzate il PIN sta solo come hash
`sha256("PF-PIN:"+pin)` (stesso formato dell'app); anche il codice PF2
contiene solo `pinHash`, non il PIN in chiaro. Il codice va comunque
trattato come una password: contiene il segreto di sincronizzazione.

Attivazione una tantum: eseguire `attivazione-sincronizzazione.sql` in
Supabase → SQL Editor. Finché la tabella manca, la pagina mostra il
pannello di attivazione con l'SQL da copiare e continua a funzionare
con il codice di collegamento. Stato sync visibile in dashboard
(«Sincronizzato alle HH:MM» / errore con motivo) + pulsante
«Sincronizza ora». Eliminare un profilo elimina anche la riga server
(best effort), revocando il segreto.

I profili restano anche in `localStorage` sul dispositivo del genitore
(chiave per account); il PIN locale non viene mostrato dopo il
salvataggio (campo password; vuoto = mantieni il precedente).

Limiti per app: elenco predefinito (YouTube, TikTok, Instagram, WhatsApp,
Telegram, Chrome, Giochi (categoria), Roblox, Minecraft, Snapchat,
Facebook, Netflix) con package Android noti; «Giochi (categoria)» ha
`pkg: ""`. Campo vuoto = nessun limite specifico (non entra nel payload);
`0` = app bloccata.

## Codice di collegamento PF2 — formato esatto (per l'app Android)

```
PF2.<base64url>.<checksum>  (PF1 accettato come riserva)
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
- L'app Android deve: verificare prefisso `PF2` (o `PF1`), ricalcolare il checksum sul
  segmento ricevuto e rifiutare il codice se non coincide, poi decodificare
  base64url (riaggiungendo il padding) e leggere il JSON.

### Payload JSON

Campi, in quest'ordine di generazione (l'app non deve dipendere dall'ordine):

```json
{
  "v": 2,
  "childName": "Luca",
  "age": 11,
  "dailyMinutes": 120,
  "weekendMinutes": 180,
  "nightEnabled": true,
  "nightStart": "22:00",
  "nightEnd": "07:00",
  "paused": false,
  "pinHash": "<sha256 hex di PF-PIN:1234>",
  "apps": [
    {"name": "YouTube", "pkg": "com.google.android.youtube", "minutes": 30},
    {"name": "TikTok", "pkg": "com.zhiliaoapp.musically", "minutes": 0},
    {"name": "Giochi (categoria)", "pkg": "", "minutes": 60}
  ],
  "issuedAt": "2026-12-14T20:00:00.000Z",
  "sync": {"childKey": "<id profilo>", "secret": "<64 hex casuali>"}
}
```

- `dailyMinutes` / `weekendMinutes`: limite smartphone minuti/giorno
  (feriali / sabato-domenica); 0 = bloccato tutto il giorno.
- `nightEnabled`, `nightStart`, `nightEnd`: fascia di blocco/notte `HH:MM`,
  può attraversare la mezzanotte.
- `paused`: pausa totale / blocco immediato.
- `pinHash`: hash SHA-256 hex di `PF-PIN:<pin>` (nei vecchi PF1 c'era `pin` in chiaro).
- `sync`: credenziali di sincronizzazione (solo PF2), salvate solo sul telefono figlio.
- `apps`: solo le app con limite specifico impostato; `minutes: 0` = bloccata.
- `issuedAt`: istante di generazione ISO 8601 UTC.

### Nota compatibilità

I codici PF1 già generati (con `pin` in chiaro, senza `sync`) restano
accettati dall'app 1.2 come riserva offline; applicandone uno non si
perde la sincronizzazione già attiva.

## Limiti dichiarati in pagina

- Senza i permessi sul telefono del figlio (Accesso ai dati di utilizzo,
  sopra altre app, batteria; niente Accessibilità dalla 1.1) il blocco
  non è attivo.
- Se i permessi vengono revocati o l'app disinstallata, il figlio può
  aggirare i limiti; Device Admin opzionale rende la disinstallazione più
  difficile.
- Non è Google Family Link.
- Sincronizzazione: richiede l'SQL di attivazione una tantum, app figlio
  1.2+ e codice PF2 incollato una volta; consegna entro circa un minuto
  a schermo acceso con connessione, altrimenti al controllo successivo.


## Logo ufficiale dentro l'app (1.4)

Il logo ufficiale Protezione Figli è ben visibile dentro l'app del figlio: in testata nella schermata principale in sola lettura e nella schermata di blocco/pausa (in card bianca arrotondata sullo sfondo blu). Sola lettura, Area genitore PIN, sincronizzazione automatica e blocco/sblocco invariati.

## Restyling e loghi delle app (1.5)

Design coordinato piattaforma genitore + app figlio nell'identita' blu/oro
del logo ufficiale: testata hero blu con accenti oro, card arrotondate con
ombre morbide, pulsanti con gradiente, chip di stato (sincronizzazione,
fascia notte, residuo, bloccata/limitata/libera) e barra di avanzamento
del tempo giornaliero e per app.

I nomi delle app nelle liste sono sostituiti dai loro loghi: icone
vettoriali originali disegnate nei colori/simboli tipici (YouTube, TikTok,
Instagram, WhatsApp, Telegram, Chrome, Roblox, Minecraft, Snapchat,
Facebook, Netflix, gamepad generico per «Giochi (categoria)»), senza marchi
scaricati e senza CDN esterni: SVG inline nella piattaforma, disegno in
codice Canvas nell'app Android, tutto offline. Il nome resta come testo
piccolo accanto al logo per chiarezza/accessibilita'. Nell'app figlio le
app bloccate mostrano logo attenuato con lucchetto e chip «Bloccata»; la
schermata di blocco mostra il logo dell'app bloccata. Funzioni, regole,
sincronizzazione, account e sola lettura invariati.

## Calcolatore giornaliero (1.5)

Sezione in dashboard e nell'app figlio (sola lettura): tempo totale di oggi
e minuti per ogni singola app usata oggi, ordinate dalla piu' usata, con
logo, percentuale e barra proporzionale. L'app figlio invia al genitore
SOLO gli aggregati di oggi per app (pacchetto, nome, minuti) circa ogni
15 minuti a schermo acceso e all'apertura, tramite RPC `pf_report_usage`
che verifica lo stesso segreto di sincronizzazione (hash SHA-256) e ricava
il genitore da `pf_rules`: nessun accesso anonimo diretto a `pf_usage`,
RLS in lettura solo sulle proprie righe, conservazione solo oggi e ieri
(pulizia nella RPC). Nessun contenuto, posizione o cronologia. Attivazione
una tantum: eseguire `attivazione-calcolatore.sql` in Supabase SQL Editor;
finche' manca, la dashboard mostra il pannello di attivazione e il resto
continua a funzionare.
