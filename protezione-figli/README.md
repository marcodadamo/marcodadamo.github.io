## Webapp v87 (31 dicembre 2026) — nuova foto verticale Altre novità

Solo schermata mobile «Altre novità»: sostituita la foto precedente
con la nuova immagine verticale di Marco (941×1672), asset WebP
ottimizzato `landing-mobile-news.webp.b64`. Responsive
100vw/100dvh, immagine intera alla massima dimensione possibile,
senza deformazioni né tagli ai testi, centrata con sfondo blu/oro
coerente se il rapporto dello schermo differisce; pulsante Indietro
in overlay. Pagina principale, desktop, post-login, guardia
pannello e app figlio 3.23 invariati. Verifica: ?v=87,
version.json 3.23/44.

## Webapp v86 (31 dicembre 2026) — Altre novità responsive a tutto schermo

Solo schermata mobile «Altre novità»: viewport 100dvh, immagine
allegata intera senza tagli/deformazioni, centrata e alla massima
dimensione possibile; sfondo blu/oro a onde riempie ordinatamente
tutto lo schermo sopra/sotto, pulsante Indietro in overlay sicuro
senza fascia separata. Responsive portrait e landscape. Pagina principale mobile allineata a tutta
larghezza/altezza utile (100vw/100dvh, bordi senza bande/tagli),
desktop, post-login, guardia pannello e app figlio
3.23 invariati. Verifica: ?v=86, version.json 3.23/44.

## Webapp v85 (31 dicembre 2026) — Altre novità mobile

Solo mobile pre-login: il poster «Cosa fa Protezione Figli?» è
rimosso dalla pagina principale e compare soltanto nella schermata
separata raggiungibile dal pulsante «✨ Altre novità» sotto il login,
intero a tutta larghezza con solo il pulsante Indietro; indietro del
telefono/browser torna alla pagina principale conservando scroll e
login. Pagina principale ordinata v84, desktop, post-login, guardia
pannello e app figlio 3.23 invariati. Verifica: ?v=85,
version.json 3.23/44.

## Webapp v84 (31 dicembre 2026) — pagina mobile pubblicitaria ordinata

Marco ha segnalato dalla foto mobile che la pagina pre-login era
disordinata: grande vuoto blu sotto il login, Registrati/Privacy
isolati e fascia «Scorri» ridondante. Solo mobile pre-login:
apertura sempre dall'alto con logo/famiglia interi, Registrati e
Privacy subito sotto il login in una fascia chiara, indicatore
«Scopri Protezione Figli» piccolo e integrato, sezioni HTML
leggibili blu/oro «Cosa fa Protezione Figli?» con le 5 funzioni,
poster grafico Marco intero a tutta larghezza, «Perché
utilizzarla?», accesso riservato solo con account e login,
sviluppatore Marco D'Adamo e CTA Accedi/Registrati/Privacy.
Desktop, post-login, guardia pannello v83 e app figlio 3.23
invariati. Verifica: ?v=84, version.json 3.23/44.

## Webapp v83 (31 dicembre 2026) — pannello solo con account e login

Marco: «Soltanto chi ha l'account e dopo avere effettuato il login
può entrare nel pannello di controllo dei figli». Guardia rafforzata:
senza sessione valida nessuna scheda pannello (Home/Dashboard/Oggi/
Regole/App/Calcolatore/Impostazioni complete), dati o download app,
anche da URL ?scheda=..., scorciatoie e cache/offline con sessione
scaduta (prima refresh riuscito o nuovo login). Ospite solo landing
login+grafica informativa, Registrati, Recupera password e Privacy
(altre sezioni Impostazioni/Linee guida nascoste da ospite, nav e
azioni header nascoste). Dopo login pannello; logout torna alla
landing e pulisce la vista dati. App figlio 3.23 invariata.
Verifica: ?v=83, version.json 3.23/44.

## Webapp v82 (31 dicembre 2026) — pagina mobile completa pre-login

Marco: nella pagina principale mobile, oltre alla grafica login,
scorrendo in basso compare anche la grafica informativa allegata
(«Cosa fa Protezione Figli?», 1211x1299) intera a tutta larghezza,
senza tagli ne deformazioni (asset landing-mobile-info.webp.b64,
decodificato in pagina come le altre landing, in cache offline).
Indicatore «Scorri per scoprire Protezione Figli», dopo la grafica
pulsanti Accedi (torna su al login), Registrati, Privacy e termini;
nessun download app prima del login. Solo mobile pre-login;
desktop e post-login invariati, app figlio 3.23 invariata.
Verifica: ?v=82, version.json 3.23/44.

## 3.23 / v81 (31 dicembre 2026)

Marco: «Per il rilevamento della posizione usa la tecnologia di
Google Maps e non open street map». Mappa ricerca dentro PF Genitori
ora Google Maps incorporata ufficiale senza chiave (embed
maps.google.com, marker Google, aggiornamento coordinate solo al
cambio reale, legenda precisione reale/obiettivo e barra progresso;
niente tile di terze parti, niente cerchi personalizzati dichiarati
perche' l'embed non li consente). Indirizzo/localita' dal geocoder
Google/Android sul telefono figlio, inviati al genitore con le
coordinate; fallback coordinate + Apri in Google Maps. Coordinate dai
sensori GPS/rete del telefono e provider combinato Android/Google
Play services quando disponibile. Nessun riferimento alla vecchia
mappa/geocodifica in UI e guida.
Verifica: ?v=81, version.json 3.23/44.


## 3.22 / v80 (31 dicembre 2026)

Ricerca posizione più veloce: fix entro raggio scelto anche da rete completa subito al 100% (100 m con obiettivo 105 m), selettore/slider coerenti, raccolta richiesta ~5 s schermo acceso/30 s spento, polling 2 s, target larghi senza finestra statistica, retry 20 s e errore provider con miglior posizione visibile.
## Protezione Figli 3.21 / webapp v79 — 2026-12-31: posizione visibile durante ricerca

Marco: «Fa sempre il tentativo di ricerca ma non compare mai la
posizione del figlio». Causa: il tentativo con coordinate arrivava,
ma card PF Genitori lo nascondeva finche' non raggiungeva il raggio
scelto; un tentativo gia' entro un raggio piu' largo poteva restare
solo tentativo nelle versioni vecchie.
Ora appena arriva un tentativo con coordinate, card e mappa mostrano
subito la posizione migliore disponibile: via/localita' se ricavabile,
coordinate, ora, precisione reale, «Posizione rilevata · ricerca
precisione in corso» oltre raggio; entro raggio «Posizione precisa»
100%. Tentativo entro raggio promosso subito (14 m/obiettivo 100 m).
Timeout con esito «Posizione migliore disponibile», causa e retry
90 s, stato non bloccato. App figlio invia miglior tentativo, ultimo
tentativo, stato e ora esito; diagnosi versione figlio, coordinate,
precisione, satelliti, obiettivo e causa.
Verifica: ?v=79, version.json 3.21/42.

## Protezione Figli 3.20 / webapp v78 — 2026-12-31: mappa ricerca + ricerca veloce precisa

Marco: «il genitore deve avere la possibilità di aprire anche la
mappa e visionare la ricerca anche dentro la mappa. La ricerca è
lenta. Velocitizza l'esecuzione così da ottenere e sapere la
posizione del figlio» e «La ricerca deve ottenere la posizione
precisa del figlio».
PF Genitori v78: «Apri mappa ricerca» in barra superiore e card
posizione; mappa grande mobile/desktop (Google Maps incorporata ufficiale senza chiave), marker ultima posizione entro raggio o miglior
tentativo etichettato, cerchio blu precisione reale, cerchio oro
obiettivo scelto (rapidi 5/10/15/20 m o barra di scorrimento fino a 500 m, salvato database/sync figlio), barra avanzamento sopra mappa,
centra/zoom/chiudi, Google Maps esterno. Nessun marker inventato
prima del primo tentativo.
Velocita' (audit colli): sync regole figlio 30 s/5 min -> 10 s/60 s,
primo tentativo con coordinate subito, report live 15 s -> 3 s,
campioni GPS/fused 500 -> 250 ms, controllo stima 5 s -> 1 s,
finestra minima adattiva (20 m: 6 fix/8 s; 15: 8/10; 10: 10/12;
5: 16/25), cache fresca entro raggio immediata con eta', GPS
pre-riscaldato breve ogni ~60 s se posizione non attuale, polling
PF Genitori 12 s -> 3 s durante ricerca/mappa.
Precisione non ridotta: completamento/100% solo entro raggio scelto
con stima onesta; oltre raggio continua cercare, causa chiara.
Limite: interni GPS puo' restare oltre raggio.
Verifica: ?v=78, version.json 3.20/41.

## Protezione Figli 3.19 / webapp v77 — 2026-12-31: raggio precisione scelto dal genitore

Marco: prima «posizione nell'arco dei 10 metri», poi «Permetti al
genitore di scegliere la ricerca (5,10,15,20) metri». In PF Genitori,
nella barra orizzontale fissa superiore vicino a «Ricerca posizione
figlio» e alla barra di avanzamento, il genitore sceglie il raggio
5/10/15/20 m (predefinito 10, anche vecchi profili). La scelta e'
salvata nel profilo nel database (parentProfile in pf_rules), uguale
su telefono e computer con lo stesso account, sincronizzata nelle
regole all'app figlio (locTargetM); al cambio parte una nuova ricerca.
Il figlio non puo' modificarla (sola lettura in app).
App figlio 3.19: chiusura ricerca, retry 90 s oltre il raggio,
manuale fino a 5 minuti, stima statistica onesta, diagnosi/testi e
ultima posizione precisa usano il raggio scelto. PF Genitori v77:
barra progresso verso il raggio scelto, 100% verde solo entro il
raggio, card/mappa/cerchio coerenti. Sezioni comprimibili Cronologia
YouTube e WhatsApp v76 invariate. Limite onesto: in interni il GPS
puo' restare oltre il raggio scelto; continua a cercare senza
falsificare la precisione.
Verifica: ?v=77, version.json 3.19/40.

## Webapp v76 — 2026-12-31: barra posizione in header + YouTube/WhatsApp a comparsa

Solo webapp, app figlio invariata 3.18. Nella barra orizzontale
fissa superiore post-login (mobile e desktop): pulsante
«Ricerca posizione figlio» che avvia la ricerca entro 5 m e barra
di avanzamento orizzontale sempre visibile durante la ricerca, con
testo «Ricerca posizione… 14 m → obiettivo 5 m · 62%» (percentuale
da migliore precisione reale e tempo, mai 100% oltre 5 m; entro
5 m 100% verde, tentativo fallito con retry dichiarato). Logo,
campanella e Impostazioni non coperti; card posizione resta con i
dettagli. Nel Calcolatore, Cronologia YouTube e WhatsApp ultimi
contatti sono due sezioni comprimibili a comparsa separate,
chiuse di default con stato conservato, riassunto conteggio e
ultimo aggiornamento, contenuto completo dentro.
Verifica: ?v=76.

## Protezione Figli 3.18 / webapp v75 — 2026-12-31: posizione entro 5 metri

Foto Marco 11:02: Via Torre Covino, precisione 14 m GPS, media 4 fix.
Ora il raggio richiesto e' 5 metri: 14/25/30/50 m non chiudono la
ricerca e non sono mostrati come posizione precisa finale, solo come
miglior tentativo finora. Ricerca manuale fino a 5 minuti, campioni
GPS/combinata ogni 500 ms, stima statistica da fermo (media pesata,
scarto outlier, dispersione e bias correlato: pochi fix da 14 m o
dispersione alta non dichiarano 5 m), retry ogni 90 s finche oltre
5 m, poi 5/10 minuti con verifica. Diagnosi satelliti usati/visti,
C/N0, costellazioni, permesso, Wi-Fi, batteria. Limite onesto:
aperto cielo libero fermo 2-5 minuti 5 m raggiungibili; in interni
puo restare oltre 5 m, continua a cercare senza falsificare raggio.
Verifica: ?v=75, version.json 3.18/39.

## Protezione Figli 3.17 / webapp v74 — 2026-12-31: posizione reale precisa

Foto Marco: zona approssimativa Ascoli Satriano, 200 m fused, dato
5 minuti, satelliti 0/21. Ora un fix oltre 50 m non diventa mai la
posizione del figlio: PF Genitori mostra ultima posizione precisa nota
con ora, ricerca reale in corso con satelliti/migliore precisione e
causa esatta (permesso approssimativa, Consenti sempre, GPS, scansione
Wi-Fi, batteria). Ricerca manuale fino a 3 minuti obiettivo 30 m
accettata 50 m; retry ogni 90 s finche imprecisa, poi 5/10 minuti.
Limite onesto: in interni il GPS puo non agganciare i satelliti;
l'app continua a cercare e lo dichiara, non inventa precisione.
Verifica: ?v=74, version.json 3.17/38.

## Webapp v73 — 2026-12-31: landing mobile a tutta larghezza

Solo webapp, cache **v73**, app figlio invariata **3.16**, nessun SQL.
Correzione foto Marco in Bovser con tastiera aperta: la grafica mobile
pre-login si riduceva con grandi bande blu laterali perche' la larghezza
era vincolata all'altezza del viewport. Ora la grafica e' sempre larga
quanto il telefono (100%), altezza proporzionale, nessuna banda
laterale, nessuna deformazione; se piu' alta dello schermo la pagina
scorre verticalmente e all'apertura il logo in alto e' intero. Tastiera
aperta non riduce la grafica, campo focalizzato portato in vista.
Desktop, dopo login e download APK solo post-login invariati.
Grafica landing caricata dal file .webp.b64 pubblicato e decodificata in
pagina: nessuna richiesta .webp (404 al primo caricamento senza service
worker) e nessuna dipendenza dalla cache.
Verifica: ?v=73, ricaricare se cache vecchia.

## Webapp v72 — 2026-12-31: download app figlio solo dopo il login

Solo webapp, cache **v72**, app figlio invariata **3.16**, nessun SQL.
Richiesta Marco: solo dopo il login, dentro il pannello di controllo
genitori, si puo' scaricare l'applicazione Figli. Rimossi pulsante/link
APK dalla landing mobile v71 e desktop v70 (restano Registrati e
Privacy e termini), dalle viste ospite Home/Dashboard/Oggi e dalla card
pubblica in Impostazioni (ora solo dopo login). Dopo il login il
download app figlio 3.16 e' in Home e in Impostazioni (Collegamento e
app figlio + card App Android), mobile e desktop; il gestore download
rifiuta senza sessione e il file scaricato si chiama
ProtezioneFigli-3.16.apk. Testi guida aggiornati (niente piu' "senza
login" per l'APK figlio; Bovser invariato). Nota: il file su GitHub
Pages resta tecnicamente raggiungibile da URL diretto noto, la UI non
lo offre prima del login (nessuna protezione server).
Verifica: ?v=72, ricaricare/Ctrl+F5 se cache vecchia.

## Webapp v71 — 2026-12-31: landing mobile pre-login come foto Marco

Solo webapp, cache **v71**, app figlio invariata **3.16**, nessun APK/SQL.
In modalita' mobile (<1024px) prima del login la pagina principale e'
la grafica verticale allegata da Marco (scena 1024x1536 ottimizzata
WebP, cache offline), intera senza tagli ne deformazioni: logo/slogan,
famiglia e globo, card Accesso e fascia con le 5 funzioni uguali alla
foto. Email, password con occhio mostra/nascondi, Accedi e Recupera
password sono controlli reali sovrapposti esattamente ai campi
disegnati; login Supabase stesso account, errori leggibili, tastiera
con campo visibile. Sotto la grafica link secondari discreti
Registrati, App figlio 3.16 (APK senza login), Privacy e termini.
Splash logo non copre ne ritarda la landing mobile pre-login.
Desktop pre-login v70 e mobile/desktop dopo login invariati.
Verifica: ?v=71, ricaricare se cache vecchia.

## Webapp v70 — 2026-12-30: landing desktop pre-login come foto Marco

Solo webapp, cache **v70**, app figlio invariata **3.16**, nessun APK/SQL.
In modalita' desktop (>=1024px) prima del login la pagina principale e'
la grafica allegata da Marco a tutto schermo (scena 1672x941 ottimizzata
WebP, cache offline): top bar, famiglia, logo/slogan, card Accesso e
fascia funzioni uguali alla foto. Email, password con occhio
mostra/nascondi, Accedi e Recupera password sono controlli reali
sovrapposti esattamente ai campi disegnati; login Supabase stesso
account, errori leggibili sulla landing. Menu Home/Sicurezza/
Funzionalita'/Info/Assistenza cliccabile verso Linee guida; sotto la
card link secondari Registrati, App figlio 3.16 (APK senza login),
Privacy e termini. Splash logo non ritarda la landing desktop
pre-login. Dopo login desktop v67-v69 invariato; mobile invariato.
Verifica: ?v=70, Ctrl+F5 se cache vecchia.

## Webapp v69 — 2026-12-30: collegamento database con retry e banner unico

Solo webapp, cache **v69**, app figlio invariata **3.16**, nessun APK/SQL.
Foto Marco mobile Regole: banner "servizio account non raggiungibile"
duplicato. Verifica endpoint: Supabase attivo (Auth health 200), ma
connessioni singole possono cadere (rete 4G/server) e il client non
aveva retry: un fetch fallito durante il refresh sessione mostrava
subito il banner. Ora api() riprova rete/timeout/5xx/429 con backoff
(0,8/2/4,5 s, timeout 15 s a tentativo), refresh sessione
single-flight (niente refresh paralleli che invalidano il token),
errori classificati (rete/timeout/sessione/permessi/schema/server),
banner unico con causa leggibile, ultimo contatto riuscito, copia
locale dichiarata cache e pulsante "Riprova collegamento" (+ "Accedi
di nuovo" se sessione scaduta, profili/regole/coda locali conservati).
Salvataggio regole fallito anche online entra in coda e parte da solo
al ritorno del collegamento (retry automatico 15/30/60/120 s).
Barra salva mobile: spazio in fondo Regole/App, non copre titolo/campi.
Verifica: ?v=69, Ctrl+F5 se cache vecchia.

## Webapp v68 — 2026-12-30: grafici Calcolatore desktop chiari

Solo webapp, cache **v68**, app figlio invariata **3.16**, nessun APK/SQL.
Foto Marco Ultimi 7 giorni con grandi blocchi gialli: in modalita' desktop
(>=1024px) vero grafico a colonne verticali blu da baseline zero, griglia
con scala ore (0,2,4,6,8 h per massimo 6 h 14), valore sopra ogni colonna,
oggi blu pieno, massimo con bordo oro ed etichetta, linea media tratteggiata
oro con etichetta, giorno senza dati colonna vuota tratteggiata "non
disponibile", click giorno principali app con stato selezionato e
aria-pressed. Barre app orizzontali sottili blu con minuti/percentuale
allineati; barra usato/residuo/limite con etichette. Mobile invariato.
Verifica: ?v=68, Ctrl+F5 se cache vecchia.

## Webapp v67 — 2026-12-30: grafica desktop uguale alla foto modello Marco

Solo webapp, cache **v67**, app figlio invariata **3.16**, nessun APK/SQL.
A 1600x900: sidebar circa 260px con logo 155px e menu da y245, header blu
a filo bordo superiore/destro alto circa 145px con onde, barra schede e
card inset 25px nella colonna principale, icone/testi alle dimensioni del
modello, Browser chiuso con soli 2 download, Profilo/banner giallo/Posizione
come foto, onda fondo integrata. Header non piu' sticky sopra i titoli;
barra schede sticky con offset. Home e Dashboard restano distinte, Linee
guida/database/monitoraggio invariati, mobile invariato. Dati reali possono
differire dalla foto. Verifica: ?v=67, Ctrl+F5 se cache vecchia.

## Webapp v66 — 2026-12-30: allineamento desktop header/schede/contenuto

Solo webapp, cache **v66**, app figlio invariata **3.16**, nessun APK/SQL.
Foto Marco scheda Regole: la barra orizzontale sopra non raggiungeva il
lato destro come nel modello. Causa: header con margini negativi e
contenitore max-width centrato, header traslato a sinistra e piu' corto
di barra schede/card. Ora desktop >=1024px: header, barra schede e card
stessa larghezza e stessi bordi sinistro/destro, colonna fluida fino
quasi al lato destro con piccolo margine uniforme. Barra salva Regole/App
con spazio in fondo e margine di scorrimento: titoli e campi non restano
coperti. Mobile invariato. Verifica: ?v=66, Ctrl+F5 se cache vecchia.

## Webapp v65 — 2026-12-30: fedeltà desktop foto Marco, Home ≠ Dashboard

Solo webapp, cache **v65**, app figlio invariata **3.16**, nessun APK/SQL.
Desktop come foto modello: sidebar circa 16,5% con logo incorporato
affidabile, icone bianche grandi, badge Notifiche reale, onda con
scudo/slogan; header con onde, campanella/ingranaggio oro separati;
barra schede pill con icone grandi colorate; Browser azzurro a onde
chiuso con chevron e soli 2 download; Profilo figlio, banner giallo,
Posizione con pin grande anche da sloggato senza dati inventati;
onda blu in fondo, niente pulsante Linee guida duplicato desktop.
**Home e Dashboard distinte**: Home sintesi con Browser, profilo,
posizione, stato essenziale e accessi rapidi; Dashboard monitoraggio
dettagliato con azioni in atto, attività, limite/clessidra, batteria,
ricezione, memoria, comunicazione e richieste. `?scheda=home` e
`?scheda=dashboard` aprono viste diverse; mobile usa la stessa Home
con accesso alla Dashboard dettagliata. Database/monitoraggio/Linee
guida v64 invariati. Verifica: ?v=65, Ctrl+F5 se cache vecchia.

## Webapp v64 — 2026-12-30: grafica desktop foto Marco + Linee guida

Solo webapp, cache **v64**, app figlio invariata **3.16**, nessun APK/SQL.
Desktop computer (>=1024px) come foto Marco 30/12/2026: sidebar sinistra
blu scuro con logo ufficiale, Home/Dashboard/Impostazioni/Notifiche
(badge rosso richieste reali)/Linee guida, scudo e «Insieme per un mondo
più sicuro»; header blu con onda, «Protezione Figli — Genitori» con
Genitori giallo, sottotitolo foto, campanella e ingranaggio funzionanti;
barra schede pill bianca Oggi/Regole/App/Calcolatore/Home; card bianche
arrotondate, titoli blu con sottolineatura oro, card interne azzurre,
banner giallo, pulsanti blu pill in tutte le schede desktop e login.
Card Browser con icona Bovser e soli 2 pulsanti download telefono/PC;
dati reali (profilo, posizione 3.16), niente stati copiati dalla foto.
Mobile/tablet stretto invariato.
Nuova sezione **Linee guida** (sidebar desktop, da mobile via
Impostazioni e footer): tutte le spiegazioni della piattaforma per
argomenti, indice, sezioni a comparsa e ricerca testo.
Parità desktop completa: stesso account genitore e stessi dati/comandi
del telefono (Dashboard/posizione, Oggi richieste e azioni, Regole con
salvataggio/sincronizzazione, App, Calcolatore/YouTube/WhatsApp/chiamate,
notifiche, Impostazioni, Linee guida), polling attivo; app figlio resta
necessaria sul dispositivo del figlio.
Database fonte autorevole: profili/regole in pf_rules (parentProfile,
PIN/segreto solo hash, RLS esistente, nessun SQL nuovo), monitoraggio in
pf_usage, richieste in pf_browser_requests; locale solo cache offline,
coda invio, sessione e preferenze grafiche. Desktop e telefono stesso
account leggono/scrivono gli stessi dati dal database.
Verifica: link ?v=64, Ctrl+F5 se cache vecchia.

## 3.16 — 2026-12-30: posizione figlio precisa (webapp v63)

Segnalazione Marco 30/12: «Vico Ticino, Ascoli Satriano» con
precisione 162 m e dato vecchio 28 minuti. Cause: ricerca GPS
25/60 s con fine anticipata a 150 m, via mostrata come certa a
162 m, cadenza da fermo 15 minuti, nessuna causa del dato vecchio,
servizio foreground senza tipo location su Android 14.
Ora: ricerca 45 s periodica / 120 s manuale, fine solo ≤30 m
(≤50 m dopo 60/30 s), media ponderata fix GPS buoni (precisione
mai migliore del miglior fix), satelliti GNSS in diagnosi,
cadenza 5 min movimento / 10 fermo, tipo FGS location.
PF Genitori: via certa solo ≤50 m GPS, oltre zona
approssimativa/paese con «la via può non essere quella esatta»,
causa dato vecchio + ultimo tentativo, polling card durante
ricerca. Storico max 48 punti utili deduplicati.
App figlio **3.16 (versionCode 37)**, stessa firma, sopra 3.15;
cache webapp **v63**; nessun SQL/reset/Accessibilità.

# Protezione Figli — Genitori (webapp PWA del genitore)

Pagina web/PWA per il genitore: account, profili figli, regole (limite
giornaliero feriali/weekend, fascia di blocco/notte, pausa totale, PIN
genitore, limiti per singola app) **sincronizzazione automatica** delle regole sul telefono del figlio e
generazione del **codice di collegamento PF2** (primo collegamento e
riserva offline; i vecchi PF1 restano accettati dall'app).
Include anche il pulsante pubblico «Scarica l'app Android figlio (APK)»
(versione 2.7, file scaricato `ProtezioneFigli-2.7.apk`), scaricabile
anche senza login (scheda Oggi da non loggati e scheda Altro).

Indirizzo previsto: https://marcodadamo.github.io/protezione-figli/

Questo progetto è una visione di Marco D'Adamo.

## 3.15 — 2026-12-27: posizione figlio GPS precisa (webapp v62)

Foto Marco 27/12/2026 22:07: card posizione «Via Sassi, Candela»
precisione 400 m, ma il figlio era ad Ascoli Satriano. Causa 3.14:
il primo fix (rete, istantaneo) chiudeva la ricerca prima del GPS
e la cache lastKnown fino a 10 minuti veniva salvata come attuale;
provider non registrato, indirizzo mostrato anche con
precisione scarsa. App figlio **3.15 (versionCode 36)**, stessa
firma; cache webapp **v62**; nessun SQL/reset/Accessibilità.

- Ricerca a finestra 25 s periodica / 60 s su «Aggiorna posizione»:
  raccoglie GPS+rete (+getCurrentLocation API 30+), sceglie il fix
  migliore per età+accuratezza+provider; fine anticipata solo GPS
  fresco ≤75 m (≤150 m dopo 15 s); cache solo candidata.
- Fix rete/coarse/vecchio non sovrascrive GPS recente preciso.
- PF Genitori: attuale solo ≤2 min, oltre ultima nota con ora;
  >200 m o fonte rete = approssimativa gialla, niente indirizzo;
  coordinate/fonte/diagnosi/ricerca in corso visibili; avvisi
  permesso solo approssimativa e GPS spento con istruzioni.
- Storico deduplicato (niente punti cache ripetuti).
- **WhatsApp ultimi contatti**: sezione in Calcolatore vicino a
  Cronologia YouTube, ultimi 5 contatti/gruppi (nome, ora, numero
  messaggi rilevati) dalle sole notifiche in arrivo; testo mai
  letto/salvato, da ora in avanti, inviati senza risposta possono
  non comparire. Locale 50 contatti/30 giorni, meta esistente.
- **Ultime chiamate**: sezione in Calcolatore vicino a
  WhatsApp/YouTube, ultime 10 telefoniche ricevute/avviate/perse
  (nome/numero, tipo, data/ora, durata) da CallLog con permesso
  Registro chiamate dietro PIN; numero nascosto etichettato;
  chiamate WhatsApp incluse da notifiche chiamata (contatto,
  audio/video, in arrivo/in corso/persa, durata approssimata),
  ultime 10 complessive Telefono+WhatsApp con badge, da ora in
  avanti, senza notifica possono non comparire;
  cache locale per offline con ora ultima lettura.
- Installazione come 3.14: Play Protect temporaneamente off,
  Installazioni Libere temporanee, poi ripristinare entrambi.

## 3.11 — 2026-12-19: YouTube in PiP fermato col blocco attivo (webapp v58)

Foto Marco 19/12/2026 21:19: schermata di blocco attiva (limite
280 minuti, usato 4 h 40, residuo 0) ma YouTube continuava a
riprodurre in **finestra Picture-in-Picture sopra lo scudo**,
coprendo anche «Chiedi più tempo». La PiP è una finestra di sistema
sopra l'overlay: lo scudo non può coprirla. App figlio **3.11
(versionCode 32)**, stessa firma, installabile sopra la 3.10;
cache webapp **v58**; nessun SQL/reset/Accessibilità/permesso nuovo.

- **Rilevamento PiP** dagli eventi di utilizzo: app RESUMED poi
  PAUSED ma mai STOPPED, diversa dal primo piano (MediaGuardMath,
  33 controlli JVM). Trattata come app bloccata attiva se il motivo
  di blocco la riguarda (generale, app specifica, browser o
  installazioni sotto controllo).
- **Riproduzione fermata**: audio focus transiente esclusivo tenuto
  finché il blocco è attivo (`willPauseWhenDucked`) + tasto media
  **PAUSE** ripetuto ogni 2 s finché risulta attiva, **STOP** se
  dopo 5 s continua; anche audio in background a schermo spento.
- **Miniatura chiusa**: intent **Home** una volta per apparizione;
  se la PiP persiste dopo ~1,2 s, l'app viene **riaperta a tutto
  schermo sotto lo scudo** (la miniatura sparisce, pulsanti
  tappabili), max 3 tentativi per apparizione, mai a raffica;
  rimandata mentre il genitore digita il PIN.
- **Mai** durante chiamate/emergenze/SystemUI o sblocco PIN; **mai**
  su app consentite senza blocco (musica di un'altra app consentita
  in background non viene fermata per un blocco specifico altrui).
  Allo sblocco: PAUSE finale poi rilascio audio focus, la
  riproduzione **non riparte da sola**.
- **Diagnosi** «Guardia video/PiP» sul telefono figlio e nel report
  al genitore (motivo blocco, PiP rilevata, pausa inviata, audio
  focus), stesso JSON, nessun SQL.
- Limite onesto: senza Device Owner/Accessibilità Android non
  garantisce la chiusura forzata della PiP di ogni app; la
  combinazione pausa+audio focus+Home/riapertura ferma YouTube e le
  app media standard. Da provare sul telefono reale: video YouTube
  aperto, pausa/limite attivo, video fermo e miniatura sparita.

## Schermata di avvio con logo grande — 2026-12-19, webapp v57

Su richiesta di Marco («All'apertura della webapp genitori durante
l'avvio imposta questa immagine nitida con la grandezza attuale»): a
ogni apertura o ricarica della webapp PF Genitori compare subito una
**schermata di avvio** con il logo ufficiale intero — scudo blu/oro,
famiglia, lucchetto e scritta «Protezione Figli» — grande al centro
(94% della larghezza telefono, senza ritagli né deformazioni) e
nitido: è incorporata l'immagine originale fornita da Marco
(1254×1254, JPEG 199.613 byte, identica alla copia ufficiale già in
archivio), quindi compare subito anche offline dalla cache. Nessun
testo aggiunto. Resta il tempo di caricamento con un minimo di circa
1 secondo, poi scompare con dissolvenza rivelando la webapp sulla
scheda corretta (Home di default, link e notifiche rispettati); un
tocco la fa sparire subito e in ogni caso sparisce entro 2,5 secondi,
senza mai bloccare l'uso. Solo all'avvio, non al cambio scheda;
icona installata, manifest e logo in testata invariati. Solo webapp,
cache **v57**; app figlio 3.10 e app Bovser invariate.

## Bovser Android 1.1: icone barra in fondo più grandi — 2026-12-19, webapp v56

Su richiesta di Marco («Nell'app bovser android rendi più grandi le
icone presenti nella barra orizzontale»): nell'app **Bovser Android
1.1** (versionCode 2) le icone della barra orizzontale fissa in fondo
(Indietro/Avanti/Ricarica/Home/Schede/Menu) sono visibilmente più
grandi e comode da toccare: icona circa 27sp sopra, etichetta
leggibile 13sp sotto, barra alta 78dp. Nessun cambiamento funzionale
al browser (schede, cronologia, download, modalità desktop invariati).
Il pulsante «⬇ Scarica Bovser per telefono (Android)» nella sezione
Bovser in Home scarica ora **Bovser-1.1.apk** (201.700 byte, SHA-256
`db095ba2369af54e2e26b5df734316feafe20b915d34da8d5d386d92c757d4f5`,
parte base64 `Bovser-1.1.apk.b64.part01`, manifesto
`bovser-download.json` aggiornato); la sezione resta con i soli 2
pulsanti download telefono/PC. Cache webapp **v56**; app figlio 3.10
e Bovser Desktop 1.0 invariati. Installabile sopra Bovser 1.0.
Non ancora provata su telefono reale.

## Sezione Bovser in Home: solo download — 2026-12-19, webapp v55

Su richiesta di Marco («Nella webapp genitori nella sezione bovser
lascia soltanto i 2 pulsanti che permettono di scaricare bovser per
telefono e bovser per pc»): dentro la sezione a comparsa Bovser in
Home restano soltanto «⬇ Scarica Bovser per telefono (Android)» e
«⬇ Scarica Bovser per PC (Windows)», funzionanti anche senza login.
Rimossi pulsante «Apri Bovser» web, nota sul limite di
incorporamento, riga browser scelto (resta in Regole → Browser e
internet) e l'overlay Bovser web con il suo codice, non più
raggiungibile dalla webapp. Testata con icona, titolo «Bovser» su
una riga e riassunto «Scarica Bovser per telefono e PC»; stato
aperto/chiuso conservato come prima. Solo webapp, cache **v55**;
app figlio 3.10 e app Bovser 1.0 invariate.

## Correzione grafica sezione Bovser in Home — 2026-12-19, webapp v54

Su segnalazione di Marco con foto («il nome bovser risulta
distribuito in modo disordinato», titolo spezzato «Bo / vs / er»):
testate delle sezioni a comparsa riordinate. Icona a sinistra,
colonna con titolo sempre su una sola riga (`white-space:nowrap`,
mai spezzato per sillabe) e riassunto sotto il titolo allineato a
sinistra, freccia ▸/▾ a destra centrata. Correzione applicata alla
classe comune, quindi anche alle sezioni Oggi/Regole con lo stesso
difetto potenziale; conteggi e riassunti invariati. Solo webapp,
cache **v54**; app figlio 3.10 e app Bovser 1.0 invariate.

## Sezione a comparsa Bovser in Home — 2026-12-19, webapp v53

Su richiesta di Marco («Nella webapp pf genitori, scheda home crea la
sezione a comparsa per bovser»): in scheda **Home** tutto ciò che
riguarda Bovser sta in un'unica **sezione comprimibile** in alto,
coerente con le sezioni Oggi/Regole. Testata con icona ufficiale,
titolo «Bovser», riassunto visibile da chiusa («Apri Bovser · scarica
per telefono e PC», più il browser scelto dal figlio quando noto) e
freccia ▸/▾. Dentro la sezione aperta: pulsante «Apri Bovser»
(Bovser web a tutto schermo), download «⬇ Scarica Bovser per
telefono (Android)» e «⬇ Scarica Bovser per PC (Windows)» anche senza
login, nota sul limite di incorporamento di Bovser web e riga
«Browser scelto dal figlio» (spostata qui dalla card Dashboard, senza
doppioni in Home). Prima visita sezione **chiusa** per mantenere la
Home ordinata; stato aperto/chiuso conservato ai re-render e sul
dispositivo (`pf_fold_state_v1`). Solo webapp, cache **v53**; app
figlio 3.10 e app Bovser 1.0 invariate.

## Bovser 1.0 app a sé (telefono e PC) — 2026-12-19, webapp v52

Su richiesta di Marco («Crea soltanto l'app bovser scaricabile dalla
webapp genitori, scheda home. Crea bovser anche desktop per pc»):
**Bovser** esiste ora anche come app autonoma, senza creare l'app
PF Genitori completa.

- **Bovser per telefono (Android) 1.0**: app nativa autonoma
  `it.marcodadamo.bovser`, icona ufficiale di Marco, browser vero senza
  limiti nostri che apre tutte le pagine al suo interno (WebView
  top-level: Google, YouTube, social, banche), schede, cronologia
  locale con cancellazione, download, upload, video a schermo intero,
  modalità desktop/telefono. Nessuna autorizzazione genitore, nessun
  SafeSearch forzato. APK 201.700 byte, SHA-256
  `440c060a299074bba13e54bfea57651eb99382d41b734b2f2e8a863c38a7bc69`.
- **Bovser Desktop per PC (Windows 64 bit) 1.0**: app Windows portatile
  leggera (.NET 8 + WebView2, motore Edge integrato in Windows; ZIP con
  `Bovser.exe`, niente installazione obbligatoria), pagine top-level
  dentro Bovser, niente iframe e niente browser esterni, schede,
  cronologia locale, download gestiti. ZIP 853.466 byte, SHA-256
  `9d9adaf701efe84dae902af0691e640ade147153eb654981d6eeb73ac6ad2df0`.
  Requisiti: Windows 10/11 64 bit con WebView2 Runtime (già presente su
  Windows 11 e quasi tutti i Windows 10) e .NET 8 Desktop Runtime
  (link ufficiale Microsoft nel `LEGGIMI.txt` dentro lo ZIP se manca).
  App non firmata con certificato commerciale: al primo avvio Windows
  SmartScreen può avvisare («Ulteriori informazioni» → «Esegui
  comunque»). Nota tecnica: una prima versione Electron (146,8 MB) è
  stata scartata per il download perché la pubblicazione su GitHub
  Pages rifiuta parti oltre ~4 MB (HTTP 413): la versione WebView2
  apre le stesse pagine dentro Bovser pesando 853 KB.
- **Download dalla scheda Home di PF Genitori** (anche senza login,
  come l'APK figlio): pulsanti «⬇ Scarica Bovser per telefono
  (Android)» e «⬇ Scarica Bovser per PC (Windows)» sotto il pulsante
  Bovser. I file sono pubblicati in questa cartella in parti base64
  (`Bovser-1.0.apk.b64.part01`,
  `Bovser-Desktop-1.0-Windows.zip.b64.part01`, manifesto
  `bovser-download.json` con dimensioni e SHA-256) perché la
  pubblicazione accetta solo file di testo con limite di dimensione;
  la webapp scarica le parti e ricompone il file nel browser.
  Bovser dentro la webapp resta con il limite dei siti che vietano
  l'incorporamento: per aprire tutte le pagine senza browser esterni
  servono le app Bovser telefono/PC.
- Cache webapp **v52**. Non ancora provato su telefono reale né su PC
  Windows reale (Marco ha detto di non avere un computer: la prova PC
  resta da fare da chi userà il pacchetto).


## Correzione v50/v51 — 2026-12-19: Bovser si apre in PF Genitori e apre tutte le pagine

- Marco ha segnalato «Bovser non si apre nella webapp genitori»: la causa
  era che `pfBovserInit()` era definita ma mai chiamata, quindi il
  pulsante Bovser in Home non aveva listener (overlay e controlli stanno
  nel DOM dopo gli script). Ora l'init parte a DOM pronto
  (`DOMContentLoaded`, guardia anti doppia inizializzazione) e riempie
  anche le icone Bovser dell'overlay: pulsante Home apre Bovser a tutto
  schermo, Vai/Invio naviga, Chiudi/Esc/Indietro/Avanti/Ricarica/Home
  funzionano. Inoltre, su richiesta di Marco «Bovser deve aprire tutte
  le pagine. Non deve avere limiti»: Bovser genitore non ha limiti
  nostri e apre ogni pagina — dentro Bovser quando il sito consente
  l'incorporamento, direttamente in una nuova scheda del browser del
  telefono per i siti noti che lo vietano (Google/ricerca, YouTube,
  Facebook/Instagram, X, TikTok, WhatsApp Web, Netflix, PayPal, login
  Microsoft) o rilevati bloccati, con avviso chiaro e pulsante grande
  «↗ Apri [sito] in una nuova scheda» se il popup viene bloccato.
  L'incorporamento vietato è una protezione del sito
  (X-Frame-Options/CSP): non è rimovibile dalla webapp e non viene
  aggirata con proxy. Restano rifiutati solo `javascript:`/`data:` e
  schemi tecnici simili dalla barra indirizzo, come protezione tecnica.
  Le regole Bovser figlio (autorizzazione siti, Sotto controllo) sono
  invariate. Solo webapp cache **v51** (v50 era già stata pubblicata
  con la sola correzione init: il bump garantisce l'aggiornamento),
  app figlio invariata **3.10**,
  nessun SQL. Prova: ricarica
  https://marcodadamo.github.io/protezione-figli/?v=51, Home > pulsante
  Bovser; se la webapp installata mostra ancora la vecchia versione,
  chiudila e riaprila.

## 3.10 — 2026-12-19: Bovser moderno e scelta browser del figlio (webapp v49)

- **Bovser, il browser interno all'app Protezione Figli, ridisegnato moderno e
  leggero** (richiesta Marco 19/12/2026, perimetro confermato: solo il
  Bovser dentro l'app figlio, nessun browser esterno ridisegnato,
  nessuna impostazione browser di sistema Android modificata): barra
  superiore compatta con logo piccolo e **barra indirizzo a pillola**
  con icona 🔍/🔒 e pulsante **Vai** integrato, **barra di caricamento
  sottile oro**, **pagina iniziale nativa pulita** con ricerca grande,
  scorciatoie ai siti già autorizzati (oggi/sempre/sessione) e scelta
  browser, **navigazione fissa in fondo** affiancata
  (Indietro/Avanti/Ricarica/Home/Chiudi) coerente con la barra 3.9,
  overlay richiesta/blocco a **card chiara blu/oro**. Niente librerie
  nuove, stessa WebView e stesse autorizzazioni: richiesta automatica
  al Vai, attesa/rifiuto/scadenza/annulla/offline in coda invariati.
- **Il figlio sceglie il suo browser preferito dentro l'app**
  (pagina iniziale di Bovser e card Bovser): elenco browser
  installati con icona e segno ✓, incluso **Bovser**; rilevamento con query `MAIN/APP_BROWSER` + `VIEW https`
  dichiarate in `<queries>` e browser noti, **nessun permesso
  sensibile nuovo, niente `QUERY_ALL_PACKAGES`**; app Google/Google Go
  escluse (superfici di ricerca, non browser scelti). Se il browser
  scelto viene disinstallato, la scelta ricade onestamente su Bovser con nota. Scelta salvata sul telefono e inviata subito al
  genitore nel meta del report esistente (offline: parte col report
  successivo); diagnosi figlio con browser scelto e modalità.
- **Il genitore vede la scelta in PF Genitori**: card Home
  «🌐 Browser scelto dal figlio» e riga in Regole → Browser e internet,
  con nome, pacchetto, «aggiornato alle HH:MM», dato vecchio marcato;
  stati onesti «In attesa della 3.10 / nessuna scelta ancora» e
  «Nessuna scelta ancora». Privacy: al solo account genitore nome,
  pacchetto e ora della scelta, nessuna cronologia. Nessun SQL nuovo.
- **Le regole restano quelle del genitore**: Browser **Libero** =
  pulsante «Apri [browser scelto]» apre davvero quel browser; Browser
  **Sotto controllo** = navigazione solo da Bovser con
  autorizzazione sito per sito, browser esterni e ricerca Google
  restano coperti da scudo **anche se scelti** (detto chiaramente nelle
  interfacce; nessun controllo dei singoli siti dentro Chrome promesso).
- **Icona ufficiale Bovser fornita da Marco** (lettera «b» blu con
  globo, anello orbitale arancio/giallo, scritta «bovser»): intera
  nella pagina iniziale di Bovser, nella card Bovser dell'app figlio
  e nell'overlay richiesta; **ritaglio fedele del solo simbolo**
  (b+globo+anello) in testata Bovser, pulsante Bovser nella barra
  fissa, pulsante «Apri Bovser» su blocco/scudo ed elenco scelta
  browser. In PF Genitori simbolo accanto a card browser scelto (se
  scelto Bovser), riga Regole Browser e novità/download 3.10, alt
  «Bovser». File `bovser.png`/`bovser-symbol.png` in `protezione-figli/`
  pubblicati anche come `.b64` (snapshot UTF-8, service worker li
  serve come PNG e li precarica offline). Il logo Protezione Figli
  (scudo) resta l'icona dell'app: Bovser è solo il browser interno.
- App figlio **3.10 (versionCode 31)**, webapp cache **v49**. Logica
  pura `BrowserChoiceMath` con test JVM dedicato (17 controlli:
  elenco/deduplica, nessuna scelta, fallback disinstallato,
  Libero/Sotto controllo, note) + regressioni Java e Node PF Genitori
  verdi.
- **Prova per Marco (non ancora provato sul telefono reale):** installa
  la **3.10** sopra la 3.9 sul telefono figlio, apri il Browser
  (design nuovo), scegli un browser (es. Chrome) nella pagina iniziale
  o nella card Browser: in PF Genitori Home/Regole deve comparire
  «Browser scelto dal figlio: Chrome»; con **Sotto controllo** Chrome
  resta bloccato e Bovser chiede l'autorizzazione per un sito
  nuovo; con **Libero** «Apri Chrome» lo apre davvero.

## 3.9 — 2026-12-18: barra fissa in fondo all'app figlio (webapp v48)

- **Barra orizzontale fissa in fondo allo schermo** nella schermata
  principale dell'app figlio, fuori dal contenuto scorrevole: i pulsanti
  principali stanno **uno a fianco all'altro**, a larghezza uguale e sempre
  visibili mentre scorri: **🔄 Aggiorna** (aggiorna regole ora),
  **🌐 Browser** (apri il Browser Protezione Figli), **📲 Installa**
  (chiedi autorizzazione installazione) e **🔑 Genitore** (Area genitore
  con PIN; diventa **🔓 Chiudi** quando l'area è aperta).
- **Stesse azioni e stessi stati di prima, niente doppioni:** i pulsanti
  sono stati spostati dalle card alla barra (resta «Aggiorna calcolatore»
  nella sua card, azione contestuale diversa). **Installa** compare solo
  con installazioni sotto controllo e nessuna autorizzazione immediata
  attiva; durante la richiesta mostra **⏳ Invio… / ✅ In attesa**; con
  installazioni libere sparisce e gli altri pulsanti si allargano.
  Regole figlio in sola lettura e Area genitore protetta da PIN invariati;
  schermata di blocco/scudo invariata.
- Tema blu/oro, etichette brevi su due righe (icona sopra, parola sotto),
  area tocco ampia, descrizioni accessibili, inset di navigazione rispettato
  e tastiera gestita con `adjustResize` (la barra non copre i campi).
  Logica stati pura in `BottomBarMath` con test JVM dedicato.
- Solo testo/download versione in webapp: cache **v48**, app figlio
  **3.9 (versionCode 30)**, nessun SQL nuovo. Include tutto il contenuto 3.8.
- **Prova per Marco (non ancora provato sul telefono reale):** installa la
  **3.9** sopra la 3.8 sul telefono figlio, scorri la schermata principale:
  la barra in fondo deve restare fissa con Aggiorna/Browser/Installa/
  Genitore affiancati e funzionanti.

## Webapp v47 — 2026-12-18: correzione grafica striscia gialla

- **Barra memoria/tempo usato in Home corretta:** `.dash-bar` era uno
  `<span>` inline senza `display:block`, quindi il riempimento giallo
  con `height:100%` si allungava in verticale sopra testo e footer
  (foto di Marco del 18/12/2026). Ora contenitore e riempimento sono
  `display:block`, barra orizzontale alta 10px larga quanto la card,
  riempimento in percentuale (memoria 19% nella foto). Stessa
  correzione per la barra «Tempo usato oggi»; audit delle altre barre
  (Calcolatore minuti/app su `<div>`, Ultimi 7 giorni in contenitore
  flex) con `display:block` esplicito dove serviva. Solo webapp,
  cache v47, app figlio invariata 3.8.

## 3.8 — 2026-12-18: ricezione robusta, memoria in Home, ultimi 7 giorni nel Calcolatore

- **📶 Ricezione non più «non rilevata» senza motivo:** prima si leggeva
  solo la rete attiva (`getActiveNetwork` +
  `NetworkCapabilities.getSignalStrength()`); su molti telefoni quel
  valore è «sconosciuto» per Wi-Fi e/o rete mobile, e la rete attiva
  può essere una VPN senza segnale. Ora l'app figlio controlla
  **tutte le reti disponibili** (`getAllNetworks`), preferisce
  Wi-Fi/rete mobile con dBm validi, **ignora la VPN** come sorgente,
  valida i dBm con intervalli plausibili (Wi-Fi −110…−20, mobile
  −160…−30) e scarta le sentinelle (`MIN_VALUE`, `MAX_VALUE`, 0).
  Fallback Wi-Fi: **RSSI della connessione corrente** da WifiManager
  (permesso normale `ACCESS_WIFI_STATE` aggiunto; **SSID/BSSID mai
  letti né mostrati**). Fallback mobile con TelephonyManager **non
  usato**: su Android moderno richiede permessi sensibili
  (telefonici/posizione), quindi niente posizione e niente
  `READ_PHONE_STATE`. Se il telefono è connesso ma non fornisce il
  livello, Home/Oggi dicono «Connesso Wi-Fi/rete mobile · livello non
  fornito dal telefono» con l'ora; senza connessione «Nessuna
  connessione»; con app vecchia «In attesa della 3.8». La diagnosi
  nell'app figlio mostra ricezione locale con tipo, dBm, fonte o
  motivo. Limite onesto: le tacche sono derivate dai dBm, non le
  tacche esatte dell'operatore; niente 4G/5G senza permessi sensibili.
- **💾 Memoria telefono figlio in Home:** nuova card con utilizzata e
  disponibile in GB (una cifra decimale, virgola italiana), totale,
  barra di riempimento, percentuale utilizzata e ora di
  aggiornamento. Avviso «memoria quasi piena» se disponibile sotto
  **1 GB** o sotto il **10%** del totale. Lettura da `StatFs` sulla
  partizione dati, nessun permesso di accesso ai file; eventuale SD
  rimovibile come dato separato etichettato. Solo totali aggregati al
  solo account genitore, nessun nome file o contenuto. Confronto con
  Impostazioni → Memoria del telefono figlio: possibili piccole
  differenze di arrotondamento e spazio riservato al sistema.
- **📊 Ultimi 7 giorni nel Calcolatore:** sotto «Adesso sta usando»,
  grafico a barre degli ultimi 7 giorni (oggi incluso ed
  evidenziato), totale h/min per giorno, media giornaliera sui
  giorni con dato, giorno di massimo utilizzo; tocco su un giorno
  mostra le principali app di quel giorno (top 5) con i minuti.
  Stesso metodo credibile del Calcolatore 1.8 (solo schermo acceso e
  telefono sbloccato, niente doppi conteggi, niente
  Home/tastiera/servizi sistema/Protezione Figli): il totale di oggi
  coincide col Calcolatore di oggi e ieri col dato di ieri. Giorni
  chiusi da oltre un giorno in cache locale sul telefono figlio
  (niente scansioni pesanti a ogni ciclo); giorno senza eventi
  Android = «non disponibile», distinto da 0 minuti veri. Solo
  aggregati giornalieri e top app nel meta del report esistente,
  **nessun SQL nuovo**; gli invii rapidi app-adesso non cancellano
  ricezione, memoria né statistica.
- **Prova per Marco (non ancora provato sul telefono reale):**
  installa la **3.8** sopra la 3.7 sul telefono figlio, apri PF
  Genitori con `?v=46`: in **Home** la card Ricezione deve mostrare
  livello/dBm oppure «Connesso… · livello non fornito dal telefono»
  con l'ora, e la card Memoria utilizzata/disponibile da confrontare
  con Impostazioni → Memoria del figlio; nel **Calcolatore**,
  «Ultimi 7 giorni» con totale di oggi uguale al Calcolatore di oggi.
  Se la ricezione resta senza livello, screenshot della diagnosi
  nell'app figlio (ora mostra tipo/dBm/fonte o motivo).

## 3.7 — 2026-12-18: Home all'apertura, app adesso nel Calcolatore, offline con blocchi attivi

- **Apertura dalla scheda HOME (robusta):** la webapp Genitori si apre
  sempre su **Home** — icona installata (anche vecchia, con
  `?scheda=oggi` salvato), ricarica e login. L'URL viene ripulito a
  `?scheda=home` senza ricaricare. Solo le **notifiche richieste**
  aprono Oggi, con marcatore esplicito `?scheda=oggi&richieste=1`
  (service worker, notifiche webapp, click ntfy da webapp e app
  figlio, scorciatoia Oggi del manifest). Link espliciti ad altre
  schede rispettati; manifest `start_url`/`id` su `?scheda=home`.
- **📱 Adesso sta usando (Calcolatore, in alto):** l'app figlio 3.7
  rileva l'app in primo piano con gli eventi di utilizzo esistenti
  (niente Accessibilità) e invia nome app, pacchetto e ora nel meta
  del report `pf_usage` esistente — **nessun SQL nuovo**. Invio al
  cambio app con debounce 12 secondi + heartbeat 60 secondi a
  schermo acceso. Schermo spento/bloccato, Schermata Home e
  Protezione Figli sono rappresentati onestamente; la tastiera non
  risulta come app usata. In PF Genitori: nome grande, pacchetto,
  «aggiornato alle HH:MM:SS», «🟢 In tempo reale» se il dato ha meno
  di 2 minuti, altrimenti avviso con l'ora dell'ultimo dato; senza
  3.7 sul figlio: «In attesa della 3.7». Polling sobrio ogni
  12 secondi solo con scheda Calcolatore aperta e pagina visibile.
  Privacy: al solo account genitore arrivano nome/pacchetto/ora
  dell'app in uso adesso; nessun contenuto, posizione o cronologia.
- **Offline — blocchi attivi sul figlio:** senza internet (modalità
  aereo, Wi-Fi/dati spenti, rete persa) **tutti i blocchi restano
  attivi** con le ultime regole ricevute e salvate sul telefono:
  limite giornaliero e per app, pausa totale, blocco per stasera,
  fascia notte, Browser/Installazioni Sotto controllo, quarantena,
  scudo permanente e schermata fissa. Anche **dopo riavvio senza
  internet** regole e monitoraggio ripartono da soli (boot, sblocco
  utente, aggiornamento app, watchdog). Sblocco offline solo a fine
  naturale del blocco, con PIN genitore o con autorizzazione già
  ricevuta prima di andare offline.
- **Offline — richieste e report figlio:** richieste Tempo in più,
  sito e installazione create offline restano **in coda sul
  telefono** («in attesa di connessione», mai «inviata» falsa) e
  partono da sole al ritorno della rete, una sola volta, con
  deduplica; se scadono in coda (10 minuti siti/installazioni,
  60 minuti tempo) l'esito è dichiarato. Report minuti, inventario,
  batteria/ricezione e app adesso si aggiornano al ritorno online;
  se la mezzanotte passa offline, i minuti di ieri vengono inviati
  il giorno dopo. Indicatore in app: «📴 Offline: Protezione Figli
  continua con le regole già ricevute; tutti i blocchi restano
  attivi».
- **Offline — webapp Genitori:** si apre dall'icona da cache
  (service worker precache pagina/manifest/icone/logo), mostra gli
  **ultimi dati ricevuti** (Home con clessidra, Oggi, Regole, App,
  Calcolatore con app adesso marcata non in tempo reale) con avviso
  permanente «📴 Offline: stai vedendo gli ultimi dati delle
  HH:MM:SS; le modifiche partiranno appena torna internet».
  Modifiche regole/limiti, pausa/Riprendi, minuti extra e decisioni
  su richieste già visibili fatte offline restano **in coda sul
  dispositivo** e vengono inviate una sola volta al ritorno online,
  con esito visibile; mai falso «salvato/sincronizzato». Login già
  effettuato utilizzabile offline; nuovo login/registrazione/
  recupero password richiedono internet (detto in pagina). Al
  ritorno online: coda sincronizzata, dati aggiornati, avviso
  «Di nuovo online: modifiche in coda inviate».
- **Limite onesto:** offline i due telefoni non possono parlarsi in
  tempo reale: niente notifiche istantanee, niente app-adesso
  aggiornata, regole nuove e approvazioni arrivano solo alla
  risincronizzazione quando entrambi sono online. Protezione locale
  sul figlio e consultazione/modifiche in coda sul genitore invece
  funzionano.
- **Prova in modalità aereo:** 1) sul figlio attiva un blocco (pausa
  o limite raggiunto), metti modalità aereo: il blocco deve restare;
  riavvia il telefono in modalità aereo: blocco ancora attivo;
  chiedi più tempo offline: deve dire «in attesa di connessione»;
  togli la modalità aereo: la richiesta parte da sola e arriva in
  PF Genitori. 2) In PF Genitori apri l'icona, poi modalità aereo e
  riapri: deve aprirsi su Home con avviso offline e ultimi dati;
  tocca Pausa offline («in attesa di invio»), togli la modalità
  aereo: la modifica viene inviata e il telefono figlio si blocca
  entro circa un minuto.
- App figlio **3.7 (versionCode 28)**, webapp cache **v45**,
  `version.json` 3.7/28. Nessun SQL nuovo (resta necessario una
  volta il SQL aggiornato 3.6 se non ancora eseguito).

## Webapp 2026-12-18 sera — sezioni comprimibili Oggi e Regole (app figlio resta 3.6)

- Su richiesta di Marco («nelle schede Oggi e Regole crea sezioni
  comprimibili così da mantenere più un ordine»): le schede **Oggi** e
  **Regole** sono organizzate in sezioni apri/chiudi al tocco sul
  titolo (freccia ▸/▾, `aria-expanded`/`aria-controls`, tema blu/oro).
  Nel titolo chiuso resta un riassunto breve (conteggi richieste,
  limite, fascia notte, pausa, modalità Browser/Installazioni).
- **Oggi:** 📊 Stato di oggi (aperta), 🔔 Richieste in attesa
  (aperta se c'è almeno una richiesta, conteggi ⏳/🌐/📲 nel titolo),
  ⚡ Azioni rapide (chiusa), 📡 Comunicazione (chiusa). Saluto,
  profilo, avviso richiesta e campanella invariati; la campanella
  apre Oggi con la sezione richieste aperta.
- **Regole:** 👤 Profilo figlio (aperta), ⏱️ Limite giornaliero,
  🌙 Fascia notte automatica, ⏸️ Pausa immediata manuale,
  🌐 Browser e internet, 📲 Installazioni app, 🎛️ Preset rapidi,
  🔑 PIN genitore (chiuse), 🔔 Richieste in attesa (aperta se c'è
  almeno una richiesta, sempre presente anche a zero con conteggi
  nel titolo, pannello SQL 3.6 incluso), 🔄 Sincronizzazione
  automatica (chiusa). Riepilogo regole sempre visibile; barra
  **«Salva regole e sincronizza» fissa** in fondo alla scheda con
  avviso «modifiche non salvate» sempre visibile fuori dalle sezioni.
- Lo stato aperto/chiuso scelto dal genitore si conserva durante la
  sessione, ai re-render dei dati (polling richieste) e sul
  dispositivo (`localStorage`); una **nuova richiesta** apre da sola
  le sezioni richieste di Oggi e Regole. Nessuna funzione persa o
  duplicata: orologio minuti, preset, approvazioni (+15/+30 e
  sblocca), Aggiorna richieste, test comunicazione intatti.
  Home/Dashboard, App, Calcolatore, Impostazioni e apertura da Home
  non toccati.
- Solo webapp: app figlio invariata 3.6, nessun SQL/APK, cache
  service worker v44.

## Webapp 2026-12-18 sera — apertura dalla scheda Home (app figlio resta 3.6)

- Su richiesta di Marco («Fai aprire la webapp genitori dalla scheda
  HOME»): la webapp PF Genitori si apre sempre dalla scheda **Home**
  (Dashboard). Causa precedente: `manifest.webmanifest` aveva
  `start_url` e `id` su `./?scheda=oggi`, quindi la webapp installata
  partiva da Oggi anche se l'apertura senza parametro e il login
  portavano già alla Dashboard.
- Correzione: manifest `start_url` e `id` su `./?scheda=home`,
  scorciatoia **Home** come prima scorciatoia del manifest (seguono
  Oggi, Regole, Calcolatore), testo di installazione aggiornato
  («si aprirà … sulla scheda Home»). Apertura senza parametro
  `scheda`, ricarica normale e dopo il login: Home, con la voce Home
  evidenziata nella barra in basso; nessun ripristino dell'ultima
  scheda visitata.
- I link espliciti restano rispettati: `?scheda=oggi` (notifiche
  richieste e campanella), `regole`, `app`, `calcolatore`,
  `impostazioni` aprono quella scheda. Prima del login comportamento
  invariato (accesso/download), dopo il login Home.
- Solo webapp: app figlio invariata 3.6, nessun SQL/APK, cache
  service worker v43. Nota: se l'icona già installata su Android
  continua ad aprire Oggi, Android ha in cache il vecchio manifest:
  aprire una volta il link aggiornato, chiudere e riaprire la
  webapp; se ancora Oggi, disinstallare la scorciatoia PF Genitori
  e reinstallarla dal browser (account e dati restano sul server,
  basta riaccedere con la stessa email).

## Versione 3.6 (2026-12-18)

- **Correzione 2026-12-18 sera (solo webapp, cache v42, app figlio
  invariata 3.6, nessun SQL/APK):** approvando una richiesta
  «Tempo in più» (+15/+30) mentre è attiva la **pausa totale
  manuale** o il **blocco per stasera**, l'approvazione toglie
  anche quella pausa/blocco e il telefono si sblocca davvero con i
  minuti concessi (prima restava «in pausa» nonostante i +30
  concessi). La card richiesta avvisa prima dell'approvazione
  («⚠ Pausa totale attiva: approvando +15/+30 minuti la pausa viene
  tolta e il telefono si sblocca», pulsanti «✅ +15/+30 minuti e
  sblocca»). La **fascia notte automatica non viene bypassata**:
  se è attiva, la card lo dice («fascia notte attiva fino alle
  HH:MM: i minuti extra valgono ma il telefono resta in pausa
  notturna fino ad allora») e l'approvazione aggiunge solo gli
  extra. Rifiuto: nessuna modifica, pausa inclusa. Extra e
  rimozione pausa una sola volta (PATCH solo da `pending` + guardia
  doppio tocco), sincronizzati insieme al figlio; Dashboard/Home e
  Oggi coerenti dopo l'approvazione.

- **«Chiedi più tempo» vera, niente codice:** dalla schermata di blocco
  (classica e scudo overlay, in tutti i blocchi dove compare il
  pulsante: limite giornaliero, limite per app, pausa, fascia notte)
  il pulsante «⏳ Chiedi più tempo» invia una richiesta vera
  (`kind=time`, host fisso `tempo`, contesto con motivo blocco e
  usato/limite reali) invece di mostrare il vecchio codice
  `PF-REQ-…` da dire a voce, rimosso ovunque. «Inviata» solo dopo la
  risposta del server; errore leggibile e riprova se fallisce; una
  sola richiesta tempo in attesa alla volta (deduplica server +
  pulsante disabilitato), cooldown un minuto dopo rifiuto/scadenza.
- **Notifica al genitore:** avviso ntfy «[nome] chiede più tempo per
  oggi» anche a webapp chiusa (solo nome profilo e richiesta, canale
  segreto mai esposto), campanella con badge che include le richieste
  tempo, sezione «⏳ Tempo in più da approvare e revisionare» con
  conteggio in Oggi e Regole (in Regole anche a zero), card Dashboard
  Home coerente. Card con chi chiede, quando, contesto, usato/limite
  di oggi dai dati reali, pulsanti «✅ +15 minuti oggi» /
  «✅ +30 minuti oggi» (come le azioni rapide esistenti) e «❌ Rifiuta».
- **Approvazione:** aggiunge minuti extra per oggi con il meccanismo
  esistente (`extraMinutesToday`, scadenza mezzanotte), una sola volta
  (PATCH solo da `pending` + guardia doppio tocco), sincronizza al
  figlio; il blocco per limite si solleva alla sincronizzazione e il
  figlio vede «✅ Il genitore ti ha dato +X minuti per oggi». Rifiuto:
  «Il genitore non ha approvato più tempo per oggi», nessuna modifica.
  Richiesta tempo in attesa valida 60 minuti (siti/installazioni 10).
- **SQL da eseguire una volta:** `attivazione-browser.sql` aggiornato
  3.6 (anche incorporato nel pannello in PF Genitori, scheda Regole):
  aggiunge `kind='time'` e colonna `extra_minutes`, idempotente, non
  cancella dati. Senza questo SQL il server rifiuta le richieste
  tempo e l'app figlio lo dice chiaramente invece di fingere l'invio.
- Limite onesto invariato: senza avvisi ntfy attivi la notifica a
  webapp completamente chiusa non è garantita; la richiesta resta
  comunque visibile in PF Genitori all'apertura.
- **Schermata di blocco fissa, niente scroll:** rimossa la
  `ScrollView` da scudo overlay e schermata classica (tutte le
  varianti: limite raggiunto, Browser sotto controllo, installazioni,
  pausa/fascia notte, app bloccata/quarantena). Trascinare su/giù non
  muove la pagina, nessun rimbalzo/overscroll; logo, titolo, nota e
  margini si ridimensionano in base all'altezza schermo (variante
  installazioni compatta con logo piccolo; con tastiera aperta sui
  campi si nascondono gli elementi non essenziali) così i pulsanti
  essenziali (Chiedi più tempo, Apri Browser PF, PIN genitore, uscite)
  restano visibili senza scorrere, anche su schermi piccoli
  (dimensioni simulate nei test: 320×560, 360×640, 360×800, 412×915).
- Cache webapp v41, `version.json` 3.6/27, app figlio 3.6
  (versionCode 27) sopra la 3.5. Nessun reset, nessuna Accessibilità.
  Non ancora provata sui telefoni reali.

## Versione 3.5 (2026-12-17)

- **Elenco app sincronizzato (caso Amaze):** Amaze disinstallata dal
  telefono figlio restava nell'elenco PF Genitori perché la webapp
  fondeva app fisse note, regole salvate e righe minuti con l'inventario.
  Ora la scheda App mostra **solo le app attualmente installate**
  secondo l'ultimo inventario ricevuto (elenco sostituito integralmente,
  riga «Elenco aggiornato alle HH:MM · N app installate», pulsante
  «🔄 Aggiorna elenco», avviso se dati vecchi oltre 30 minuti). I minuti
  di oggi di un'app disinstallata restano nel Calcolatore con badge
  «disinstallata»; il limite salvato resta e si riapplica se l'app viene
  reinstallata. L'app figlio invia subito il report a
  installazione/disinstallazione (receiver manifest
  `PACKAGE_FULLY_REMOVED` + controllo impronta inventario a ogni ciclo,
  correzione entro circa un minuto a schermo acceso). Se il telefono
  figlio è spento/offline, la webapp mostra l'ultimo elenco con la sua
  ora: non può sapere in tempo reale.
- **Autorizzazione installazione immediata per una sola app:** niente
  finestra a minuti, niente conto alla rovescia, nessun tempo in UI.
  Il genitore conferma e il figlio installa **subito quell'app** in
  questa sessione («✅ Autorizzato ora: installa [app]» su schermata
  principale, scudo/schermata di richiesta e notifica). L'autorizzazione
  si chiude quando quell'app viene installata, quando viene installata
  un'app diversa (quarantena bloccata + avviso), quando il figlio esce
  stabilmente dall'installer senza installarla (Home/altra app;
  transizioni brevi e sheet di sistema durante download/installazione
  non chiudono), o se il genitore la annulla da PF Genitori
  (card «Autorizzazione in corso» in Oggi/Regole, revoca sincronizzata
  al ciclo successivo). Per un'altra app serve sempre un'altra
  richiesta. Limite tecnico onesto: senza Accessibilità non si legge
  quale pagina app è aperta in Play, quindi con autorizzazione attiva
  Play è utilizzabile e il controllo decisivo è sul nome dell'app
  effettivamente installata. Device Owner: la restrizione Android si
  apre solo con autorizzazione attiva per una specifica app o PIN.
  Migrazione: un'eventuale finestra precedente ancora attiva con nome
  approvato diventa autorizzazione per quell'app in sessione immediata.
- Cache webapp v39, `version.json` 3.5/26. Nessun SQL nuovo, nessun
  reset, nessuna Accessibilità.


## Webapp 2026-12-18 — clessidra tempo rimanente in Home (app figlio resta 3.5)
- Nella Home/Dashboard PF Genitori, dentro il quadrato «⏱️ Limite di
  oggi», è stata aggiunta una **clessidra** (disegno SVG blu/oro, nessuna
  libreria/immagine esterna) che mostra il tempo rimanente di oggi: la
  sabbia nella parte alta è proporzionale al residuo rispetto al limite
  totale di oggi (base + minuti extra), piena a inizio giornata e si
  svuota man mano che il tempo viene usato, con testo «Tempo rimanente:
  X h Y min» accanto. Residuo basso (≤30 min) evidenziato in arancio in
  modo sobrio; la card resta toccabile e apre il Calcolatore.
- Stati onesti da dati reali, mai valori inventati: limite raggiunto =
  clessidra vuota e «Tempo rimanente: 0 min · limite raggiunto»; nessun
  limite (0 minuti) = clessidra piena con simbolo ∞ e «Nessun limite
  oggi», senza tempo rimanente numerico; dati usato non ancora ricevuti
  = clessidra neutra «in attesa dei dati dal telefono del figlio»; dati
  vecchi oltre 30 minuti = avviso ⚠ già presente, rimanente dall'ultimo
  dato ricevuto. Aria-label della card aggiornato con il tempo rimanente.
- Solo webapp: app figlio invariata 3.5, nessun APK/SQL, cache service
  worker v40.

## File

- `index.html` — pagina autonoma (CSS/JS inline, italiano, mobile-first).
- `manifest.webmanifest` — name «Protezione Figli — Genitori»,
  short_name «PF Genitori», display `standalone`,
  `start_url` `./?scheda=oggi`, `scope` `./`, icone 192/512 any+maskable,
  shortcuts Oggi/Regole/Calcolatore (`?scheda=...`).
- `sw.js` — service worker: cache solo dell'app shell statica; mai in cache
  dati di autenticazione, chiamate a Supabase, `version.json`, APK.
- `favicon-32.png`, `icon-192.png`, `icon-512.png`, `maskable-192.png`,
  `maskable-512.png`, `apple-touch-icon.png` (180×180), `logo.png` (512×512)
  — logo ufficiale Protezione Figli fornito da Marco (scudo blu/oro,
  famiglia, lucchetto, testo «Protezione Figli»); le maskable hanno padding
  in zona sicura su fondo blu coerente.
- `version.json` — versione corrente dell'app Android figlio
  (aggiornamento a 2.7: finestra uso singolo, quarantena, watchdog).
- `ProtezioneFigli.apk.b64` — APK figlio codificato base64 (snapshot
  GitHub solo UTF-8). Il pulsante di download lo scarica con
  `cache: no-store` + timestamp anti-cache, lo decodifica a chunk e lo
  salva come `ProtezioneFigli-2.7.apk`.
- `attivazione-calcolatore.sql` — SQL una tantum per il Calcolatore
  giornaliero (tabella `pf_usage` + RPC `pf_report_usage`); stesso codice
  nel pannello di attivazione della dashboard.
- `attivazione-browser.sql` — SQL per Browser sotto controllo e
  richieste installazione (tabella `pf_browser_requests` con `kind` +
  RPC richieste); stesso codice nel pannello in scheda Regole.
  **SQL aggiornato 2.4: da rieseguire una volta anche se già eseguito**
  (corregge errore 400, attiva richieste installazione, non cancella dati).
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
  "extraMinutesToday": 15,
  "extraDate": "2026-12-14",
  "pauseUntil": 0,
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
- `paused`: pausa totale / blocco immediato (a tempo indeterminato,
  finché il genitore tocca «Riprendi»: azzera anche `pauseUntil`).
- `extraMinutesToday` / `extraDate`: minuti extra validi solo se
  `extraDate` è la data locale di oggi (`YYYY-MM-DD`); +15/+30 sommano
  solo nella stessa giornata, altrimenti ripartono da zero. Annullabili.
- `pauseUntil`: epoch ms di fine «Blocca per stasera» (domani 07:00
  locale), `0` se nessuna. Campi retrocompatibili: le app vecchie li
  ignorano, i profili vecchi senza campi valgono 0/"" .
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


## Webapp Genitori (schede)

Nome visibile «Protezione Figli — Genitori», icona «PF Genitori».
Cinque schede — **Oggi · Regole · App · Calcolatore · Altro** — barra
fissa in basso sul telefono (con safe-area), barra in alto su schermi
larghi; apertura diretta con `?scheda=oggi|regole|app|calcolatore|altro`
e shortcuts del manifest. Tema sempre chiaro blu/oro. Pulsante «Installa
webapp Genitori» quando `beforeinstallprompt` è disponibile, più
istruzioni Android/iPhone in Altro e nella sezione download.

- **Oggi**: saluto genitore, selettore profilo, card stato (usato/
  residuo dal calcolatore se disponibile, fascia notte, pausa, ultimo
  aggiornamento/sincronizzazione) e azioni rapide a un tocco che
  salvano in locale e sincronizzano subito: Pausa totale adesso
  (campo `paused`, finché «Riprendi»), Riprendi (azzera `paused` e
  `pauseUntil`), +15/+30 minuti oggi, Blocca per stasera
  (`pauseUntil` = domani 07:00), Sincronizza ora, annulla extra.
  Da non loggati: invito ad accedere + download APK figlio 2.3.
- **Regole**: profili, limiti feriali/weekend, fascia notte, pausa,
  PIN, sincronizzazione, stato extra/pausa con scadenza e annulla
  extra; **preset** Scuola/Weekend/Vacanze/Serata tranquilla in
  anteprima (valori per fascia d'età, senza salvare), con
  «Applica, salva e sincronizza» (conferma se sovrascrive) e
  «Annulla anteprima».
- **App**: elenco dinamico (app note + app installate sul telefono del
  figlio dalla 1.9, badge «🆕 Nuova» entro 7 giorni, minuti usati oggi),
  ricerca, ordinamento nuove prima/più usate/limite/nome,
  scorciatoie per riga Libera/15/30/60/Bloccata (segnano la modifica;
  pulsante «Salva e sincronizza» sempre visibile), copia regole da
  altro profilo (anteprima), duplica profilo (nuova chiave sync,
  extra/pausa azzerati), esporta/importa JSON profilo.
  L'esportazione contiene solo nome, età e regole: **niente PIN,
  pinHash o segreti di sincronizzazione**; all'importazione si imposta
  un nuovo PIN e nasce una nuova chiave sync.
- **Calcolatore**: toggle Oggi/Ieri (query `pf_usage` per `day`),
  totale, top app con loghi, confronto con il limite giornaliero
  (extra inclusi per oggi), aggiorna, pannello di attivazione SQL.
- **Altro**: account/profilo, installa webapp, scarica APK figlio 2.3,
  codice PF2, guida permessi, privacy (minuti giornalieri + elenco app installate),
  crediti.

Service worker `protezione-figli-genitori-v13`: cache solo della shell
statica (offline), mai auth/dati Supabase/APK/`version.json`.
Nessun nuovo SQL; logica «Giochi (categoria)» invariata.


## Schermata stabile (niente zoom a dita)

Webapp Genitori installata e app figlio: la schermata resta stabile, non si ingrandisce/rimpicciolisce con pinch a due dita o doppio tocco; resta solo lo scroll verticale normale. Webapp: viewport `maximum-scale=1, user-scalable=no`, `touch-action:pan-y`, campi a 16px (niente zoom automatico iOS), blocco gesti iOS. App figlio 1.7: UI nativa senza WebView/zoom, layout a larghezza piena, niente rimbalzo ai bordi, nomi app troncati con ellissi, loghi adattati agli schermi stretti.


## Conteggio tempo corretto (1.8, 15/12/2026)

Il Calcolatore contava piu' tempo del reale (app lasciate aperte senza
PAUSED accumulavano ore fantasma; totale = somma pacchetti con doppi
conteggi). App figlio 1.8 (versionCode 9): conta solo tempo reale a
schermo acceso e telefono sbloccato, unione wall-clock, esclusi
Home/sistema/telefono/tastiera/Protezione Figli. Webapp: se i dati del
calcolatore sono vecchi di oltre 30 minuti, schede Oggi e Calcolatore
mostrano «Dati non aggiornati da HH:MM — il telefono del figlio non
comunica». Nessun nuovo SQL.


## App installate visibili (1.9, 15/12/2026)

Richiesta di Marco: «Quando mio figlio installa una nuova applicazione
sullo smartphone la devo vedere nell'elenco delle app». App figlio 1.9
(versionCode 10): rileva le app installate avviabili (MAIN/LAUNCHER,
`<queries>` nel manifest, niente `QUERY_ALL_PACKAGES`), escluse
Protezione Figli/Home/SystemUI/telefono/tastiera/servizi di sistema;
app di sistema avviabili incluse con flag. L'elenco (nome, pacchetto,
data installazione) viaggia nello stesso invio del Calcolatore
(`pf_usage.apps`, anche 0 minuti): **nessun nuovo SQL**. Reinvio subito
a installazione/rimozione (receiver dinamico nel servizio), al
controllo periodico se l'insieme cambia, all'apertura e con «Aggiorna
calcolatore». Webapp scheda App: elenco dinamico deduplicato per
pacchetto, badge «🆕 Nuova» (7 giorni), limiti per le nuove app salvati
come chiavi `pkg:<pacchetto>` + `appMeta` e sincronizzati come
`{name,pkg,minutes}`; preset/copia/duplica/export/import li
preservano. Calcolatore: solo app usate, totale invariato. «Giochi
(categoria)» invariato: i singoli giochi installati compaiono e sono
limitabili uno per uno.


## Browser libero / sotto controllo (2.0, 15/12/2026)

Richiesta di Marco: impostazione di come il figlio usa i browser per
cercare pagine su internet, libero o sotto controllo; in Sotto
controllo ogni pagina richiede l'autorizzazione del genitore, che
riceve la notifica e conferma o rifiuta.

Vincolo tecnico: senza Accessibilità/Device Owner/VPN non si possono
intercettare le pagine dentro Chrome/altri browser. Soluzione: browser
sicuro integrato in Protezione Figli (WebView, barra indirizzo/ricerca
DuckDuckGo SafeSearch rigoroso kp=1, indietro/avanti/ricarica/home,
download e app esterne bloccati, SSL bloccato) + in Sotto controllo gli
altri browser installati (rilevati via intent VIEW https + lista nota)
bloccati dalle regole app esistenti. In Libero: browser PF libero e
altri browser secondo i loro limiti app. Pausa/notte/limite giornaliero
validi anche nel browser PF.

Regole sincronizzate: `browserMode` (`free` default retrocompatibile /
`controlled`) + `browserApproved` [{host,scope,date}] per approvazioni
per oggi/sempre (host esatto + www equivalente; sottodomini diversi =
nuova richiesta). Approvazione «solo questa volta» vive nella sessione
del browser PF. Redirect a dominio diverso = nuova richiesta; risorse
della pagina libere. Richieste: tabella `pf_browser_requests` + RPC
`pf_browser_request_create/status/cancel` (segreto sync solo hash, RLS
genitore, una pendente per sito, max 20/ora, scadenza 10 minuti,
retention 7 giorni) — SQL una tantum `attivazione-browser.sql`.
Webapp: impostazione in scheda Regole «🌐 Browser e internet», siti
approvati con rimozione, card richieste in Oggi + sezione in Regole con
Conferma (ambito) / Rifiuta, polling 12 s, badge sul tab Oggi, pulsante
notifiche di sistema. Limite onesto: senza app genitore nativa/FCM la
notifica push a webapp completamente chiusa non è garantita; la
richiesta resta in attesa in webapp. Privacy: solo in Sotto controllo
arrivano al genitore sito/pagina/ricerca richiesti; in Libero nessuna
cronologia inviata.

## Guida senza passi già fatti (15/12/2026)

Nella scheda Altro, il passo «Attiva la sincronizzazione» delle
istruzioni passo passo compare solo se l'attivazione SQL manca davvero
(pannello `sync-activation` visibile); con sincronizzazione attiva il
passo sparisce e l'elenco si rinumera. Solo webapp, app figlio resta
2.0; service worker cache v15.

## Pulsante Browser dalla schermata di blocco (2.1, 15/12/2026)

Segnalazione di Marco: bloccando Chrome in Sotto controllo, la
schermata diceva di aprire Protezione Figli e toccare «Browser», ma
non c'era nessun collegamento. Ora BlockActivity mostra in evidenza
come primo pulsante «🌐 Apri il Browser Protezione Figli» che apre
direttamente BrowserActivity e chiude la schermata di blocco (PF è
esclusa dal monitoraggio, quindi MonitorService non la rilancia sopra
il Browser PF). Testo motivo: «Tocca il pulsante qui sotto».
Pulsante secondario se è bloccata una singola app ma resta tempo
generale; nessun pulsante in pausa/pausa a tempo/fascia notte/limite
giornaliero, quando anche il Browser PF aspetta. In MainActivity la
card «🌐 Browser» con «🌐 Apri il Browser» è subito sotto «Stato e
regole ricevute». App figlio 2.1 (versionCode 12), stessa
firma/package/logo, nessun nuovo SQL; service worker cache v18.


## Barra indirizzo Browser PF visibile (2.2, 15/12/2026)

Segnalazione di Marco: nel Browser PF aperto mancava la barra dove
scrivere testo o indirizzo; in alto solo logo/Browser/Chiudi e pulsanti
◀ ▶ ↻ 🏠 enormi, con il campo indirizzo tagliato fuori a destra.
Causa: BrowserActivity metteva in una sola riga i quattro pulsanti
navigazione (minWidth Android 88dp) + campo indirizzo + «Vai».
Ora layout a tre righe stabili su telefono stretto: titolo con logo e
«Chiudi» compatto; subito sotto barra indirizzo bianca grande a tutta
larghezza con hint «Cerca o scrivi un sito (es. wikipedia.org)» e
pulsante «Vai» compatto; sotto riga navigazione ◀ ▶ ↻ 🏠 a larghezza
uguale contenuta (minWidth 0, peso 1, descrizioni
Indietro/Avanti/Ricarica/Home). Tastiera/Invio, overlay
richiesta/pausa e autorizzazione siti invariati. App figlio 2.2
(versionCode 13), stessa firma/package/logo, nessun nuovo SQL;
service worker cache v19.


## Notifiche richieste browser corrette (webapp, 15/12/2026)

Segnalazione di Marco: nella Webapp Genitori non compariva la
notifica di approvazione del sito. Cause: notifica creata con
`new Notification()` da pagina (su Chrome Android spesso non
compare), richieste già in attesa alla prima apertura soppresse,
nessun `notificationclick` nel service worker, ID duplicati
`scope-<id>` tra Oggi e Regole, nessuno stato visibile.

Ora: notifica di sistema via
`registration.showNotification` (fallback `new Notification`),
icona `icon-192.png` decodificata dal `.b64` e messa in cache dal
service worker, tag per richiesta, tocco sulla notifica apre la
scheda Oggi riusando la finestra esistente. Anche le richieste già
in attesa all'apertura vengono notificate una volta (ID visti
persistiti 24h in localStorage). Polling ogni 5 secondi a webapp
visibile + ricarica immediata a ritorno in primo piano/online.
Banner evidente in Oggi + vibrazione alla nuova richiesta.
In Regole/Oggi: stato permesso notifiche sul pulsante, pulsante
«Prova notifica», riga «Ultimo controllo richieste: HH:MM:SS ·
nessuna/N in attesa» ed errori di polling visibili. ID scope
univoci `scope-oggi-<id>` / `scope-regole-<id>` e lettura dalla
card cliccata (`data-scope-for`). Limite invariato: a webapp
completamente chiusa la push non è garantita senza app genitore
nativa/FCM. Solo webapp, app figlio invariata 2.2, nessun SQL;
service worker cache v20.


## Richiesta browser automatica (2.3, 15/12/2026)

In modalità Sotto controllo, quando il figlio scrive un sito o una
ricerca nel Browser PF e tocca Vai/Invio, la richiesta al genitore parte
automaticamente: niente secondo pulsante «Invia richiesta» nascosto
sotto la tastiera. La tastiera si chiude e l'overlay «⏳ Richiesta
inviata al genitore» è scorrevole e compatto, con Annulla richiesta.
Cooldown anti-spam con attesa indicata in secondi, errori con Riprova,
polling/approvazione/rifiuto/scadenza invariati. Per una ricerca il
testo dice chiaramente che si tratta della ricerca tramite DuckDuckGo
(SafeSearch rigoroso invariato); approvati i risultati, un link verso
un nuovo dominio richiede una nuova autorizzazione. Webapp: download
`ProtezioneFigli-2.3.apk`, cache v21, notifiche richieste browser
invariate. Nessun nuovo SQL.

## Installazioni app sotto controllo (2.4, 15/12/2026)

Webapp Genitori: in scheda Regole nuovo blocco «📲 Installazioni app»
(radio Libere/Sotto controllo, `c-install-mode`, predefinito Libere anche
per i profili esistenti). Campo profilo `child.installMode` in
form/payload/sync, copia/duplica/import/export; i preset **preservano**
Browser e Installazioni (dichiarato in anteprima). In Sotto controllo la
richiesta di installazione arriva in Oggi/Regole come card 📲 distinta
dalla card 🌐 sito (niente scelta ambito): conferma = `scope: session`,
finestra 15 minuti lato telefono figlio, nessun sito approvato/sync
browser. Query richieste con `kind`; se manca (errore 400 prima del SQL
rieseguito) fallback senza `kind` e pannello «SQL aggiornato 2.4:
rieseguilo una volta anche se già eseguito, corregge errore 400 e attiva
richieste installazione, non cancella dati» con pulsante Copia.
Scheda App: app con flag `unauthorized` dal report → badge
«⚠️ Installata senza autorizzazione» + pulsante Riconosci
(`child.recognizedInstalls[pkg]=installedAt`, evidenza rimossa finché
data installazione non cambia; limitarla/bloccarla rimuove l'evidenza).
Stato installazioni in Oggi (card + riga) e Regole; finestra 15 minuti
aperta non nota in tempo reale, non inventata. Limite onesto dichiarato
in pagina: niente Device Owner/ADB, aggiornamenti automatici non
controllati. Download `ProtezioneFigli-2.4.apk`, `version.json`
2.4/versionCode 15, service worker cache v22.


## Richiesta installazione automatica e diagnosi (2.5, 15/12/2026)

In Installazioni Sotto controllo, appena Play Store/installatore viene
bloccato la richiesta al genitore parte automaticamente (un tentativo
per apertura/pacchetto, Annulla richiesta, errori/cooldown con Riprova):
schermata «Richiesta inviata, in attesa approvazione: installazione non
può partire finché il genitore non conferma». Approvazione = finestra
15 minuti e riapertura Play invariati. Diagnosi figlio: versione app,
Installazioni Libere/Sotto controllo, finestra autorizzata, sblocco PIN
temporaneo (bypassa i blocchi) e ultimo sync regole; in Libere testo
esplicito che il genitore non riceve richieste finché non imposta Sotto
controllo. Report calcolatore include meta `__pf_meta__` nel json
esistente (versione, modalità ricevuta, finestra, sblocco PIN, sync):
webapp la estrae, non la mostra come app, e mostra in Oggi/Regole
«Telefono figlio: Protezione Figli X · Installazioni ... · aggiornato
HH:MM», avviso versione <2.4 e dati vecchi. Sync regole ogni 15 s se
installer in primo piano (60 s altrimenti), blocco al tick successivo
(2,5 s). Download già in corso in background non fermabile senza Device
Owner. Nessun SQL nuovo oltre al 2.4 da rieseguire se non fatto.
Download `ProtezioneFigli-2.5.apk`, `version.json` 2.5/versionCode 16,
service worker cache v23.

## Blocco permanente a scudo (2.6, 16/12/2026)

Marco: con blocco attivo il figlio toglieva la schermata (swipe/Home/
Recents) e l'app restava utilizzabile finché la schermata ricompariva
secondi dopo. Marco ha chiarito: blocco permanente e fisso, non a
secondi. 2.6: scudo overlay TYPE_APPLICATION_OVERLAY a tutto schermo
(BlockOverlay, permesso Mostra sopra altre app) che resta fisso sopra
app bloccata e Home, consuma tocchi e Indietro, azioni Chiedi piu'
tempo/Browser PF/autorizzazione installazioni/PIN con tastiera; una
sola superficie, rimozione solo a blocco finito/PIN/autorizzazione.
Senza overlay fallback BlockActivity rinforzata + avviso concedere il
permesso. Polling adattivo MonitorService (750 ms schermo acceso con blocco
attivo/app bloccata/installer/browser controllato davanti, 1,5 s
altrimenti, 5 s schermo spento; totali d'uso in cache 5 s, ricalcolo
immediato vicino ai limiti; notifica al massimo ogni 15 s), anti-rimbalzo
250 ms e niente rilancio/flicker se schermata già visibile stesso
pacchetto (REORDER_TO_FRONT), Indietro disabilitato, rilancio immediato
a uscita non intenzionale (onUserLeaveHint + controllo 350 ms; uscite
Browser PF/Home consentita/PIN/installazioni senza loop), pulsante Home
solo per app specifica bloccata e blocco generale che ricopre anche la
Home (telefono/emergenze/PF liberi). Diagnosi permessi blocco nell'app
figlio (dati utilizzo/sopra altre app/batteria). Limite onesto in pagina
e app: senza Device Owner/Family Link Home/Recents non si disabilitano,
la schermata torna quasi subito; Screen Pinning non attivato (senza
Device Owner si esce con gesture+PIN dispositivo). Nessuna Accessibilità,
nessun SQL nuovo. Download `ProtezioneFigli-2.6.apk`, `version.json`
2.6/versionCode 17, service worker cache v24.
Nome app installazione (stessa 2.6): niente richiesta generica
automatica; nello scudo/schermata blocco il figlio scrive nome esatto
app (obbligatorio, pulsante attivo solo col nome) e link Play facoltativo,
perche' Play Store non comunica a PF l'app visualizzata. Webapp mostra
in grande nome dichiarato in notifica/banner/card, richieste generiche
2.5 etichettate "nome app non indicato (versione precedente)", banner
rimosso quando ultimo controllo non ha richieste in attesa, badge in
scheda App se nuova app diversa dal nome approvato.

## Installazione senza conferma: finestra uso singolo + quarantena (2.7, 16/12/2026)

Foto Marco 21:05: Play Store installava «1 2 3 4 Player Games - Offline»
al 10% senza schermata PF, con 2.5 Sotto controllo confermata alle 15:38
(2.6 consegnata 20:58, installazione non confermata). Cause plausibili
nel codice e correzioni 2.7:
- finestra approvata generica 15 minuti riusabile per altre app:
  ora si chiude immediatamente alla prima nuova app installata
  (PackageChangeReceiver), nome installato confrontato col nome
  approvato; diversa/senza nome approvato = quarantena;
- app senza autorizzazione prima solo segnalata: ora bloccata in
  quarantena (scudo) finche' il genitore in webapp la riconosce
  (recognizedInstalls sincronizzato nelle regole, nessun SQL nuovo),
  la limita o la blocca; aggiornamenti esistenti mai quarantena;
- rilevamento foreground a ultimo evento: chiudendo PF sopra Play,
  Play risultava non rilevata e restava scoperta; ora pila
  RESUMED/PAUSED (BlockMath.foregroundFromEvents);
- scudo overlay che falliva in silenzio senza fallback: tryShow con
  esito reale, errore in diagnosi, fallback BlockActivity;
- watchdog AlarmManager ~10 minuti + riavvio servizio a boot, apertura
  app, installazione/rimozione; diagnosi figlio/genitore con servizio,
  ultimo controllo HH:MM:SS, app rilevata, motivo non blocco, permessi,
  finestra/PIN, quarantena, ultimo segnale webapp (ambra >5 min,
  rosso >30 min, senza falsi allarmi telefono spento).
Download `ProtezioneFigli-2.7.apk`, `version.json` 2.7/versionCode 18,
service worker cache v25. Nessun SQL nuovo.

## 2.9 (versionCode 20) — protezione forte senza computer (QR)
Device Owner via provisioning QR dopo reset di fabbrica: Webapp Genitori
scheda Altro genera il QR in locale (Wi-Fi facoltativo mai inviato a server),
payload ufficiale con componente AdminReceiver, APK pubblico temporaneo (connettore GitHub non pubblica binari; scadenza dichiarata in pagina) e checksum SHA-256 URL-safe base64. App con attività
GET_PROVISIONING_MODE / ADMIN_POLICY_COMPLIANCE (Android 12+), restrizione
installazioni attiva dal primo avvio. Reset cancella dati: backup e
password account Google (FRP) prima, non procedere alla cieca.


## 3.0 (versionCode 21) — avvisi richiesta affidabili

Richiesta installazione/sito: polling webapp anche in background, notifica segnata vista solo se mostrata, card Oggi con stato permesso/prova. Canale ntfy facoltativo: topic casuale lungo generato in webapp, sincronizzato nelle regole, figlio POST a ntfy.sh solo nome profilo e app/sito; genitore si iscrive con app ntfy. Disattivabile/rigenerabile, nessun SQL nuovo, nessun reset.
## 3.1 (versionCode 22) — notifica richiesta corretta

- Causa trovata: in PF Genitori la funzione che disegnava la card richiesta installazione si richiamava da sola (ricorsione) e bloccava rendering e notifica, anche con app figlio 3.0.
- Card richiesta ripristinata, notifica inviata prima del rendering, polling legge anche richieste recenti per diagnosi.
- Scheda Oggi: ultimo controllo, ultima richiesta ricevuta nome/stato, canale ntfy confermato o non confermato sul telefono figlio, ultimo avviso inviato/fallito, forza sincronizzazione canale, prova guidata.
- App figlio: diagnosi canale avvisi e ultimo avviso; meta sincronizzata senza SQL nuovo.

## 3.3 (versionCode 24) — comunicazione figlio ↔ PF Genitori verificabile
- Test comunicazione bidirezionale: ping con codice dal telefono figlio, ack automatico webapp Oggi, esito visibile su entrambi (max 60 s, errore chiaro + Riprova).
- Invii richiesta/avviso con timeout, retry limitato, stato invio/ricevuto server/attesa genitore, ultimo errore in diagnosi; niente pulsante bloccato infinito.
- Card Comunicazione in Oggi: ultimo segnale figlio, ultimo controllo richieste, ultima richiesta, canale ntfy confermato, Aggiorna ora; precedenza pausa totale/fascia notte/sblocco PIN chiarita in webapp e app figlio.
- Download `ProtezioneFigli-3.3.apk`, `version.json` 3.3/versionCode 24, service worker cache v32. Nessun SQL nuovo, nessun reset.

## 3.2 (versionCode 23) — campi richiesta leggibili

- Scudo installazioni figlio (overlay e schermata classica): etichette visibili sopra i campi «Nome esatto dell’app *» e «Link Play Store (facoltativo)», hint «Es. WhatsApp» e «Incolla il link, se lo hai», testo digitato scuro su bianco, hint grigio leggibile, bordo e focus oro, altezza minima 56 dp.
- Con tastiera aperta la schermata scorrevole porta campo e pulsante «Invia richiesta al genitore» nello schermo.
- Stesso stile leggibile per PIN genitore, barra Browser PF, dialogo richiesta in app figlio e campi Area genitore.
- Download `ProtezioneFigli-3.2.apk`, `version.json` 3.2/versionCode 23, service worker cache v31. Nessun SQL nuovo, nessun reset.

## Webapp 2026-12-17 — errore controllo richieste corretto (app figlio resta 3.3)
- Causa: `browserAlertReqId` assegnata senza dichiarazione in strict mode e `clearStaleBrowserAlert` chiamata ma mai definita: con una richiesta sito/installazione in attesa il polling/notifica si interrompeva (`browserAlertReqId is not defined`).
- Dichiarata la variabile, definita la pulizia dell'avviso stale, rendering card isolato dalla notifica (uno non blocca l'altro), errori tecnici tradotti in italiano con dettaglio solo in diagnosi, ID SVG duplicato `pf-games` rinominato.
- Test Node `tests/pf-genitori-requests.test.js`: polling simulato con richiesta sito + installazione, card Conferma/Rifiuta in Oggi/Regole, notifiche, banner stale, errori.
- Service worker cache v33. Nessuna nuova app Android, nessun SQL nuovo.

## Webapp 2026-12-17 — limiti con orologio (app figlio resta 3.3)
- I limiti giornaliero lun–ven, weekend e per singola app si impostano toccando il campo: si apre un selettore a quadrante (ore 0–23 su due anelli + 24 h, minuti ogni 5 con regolazione −1/+1), con Annulla/Conferma e opzione speciale «Nessun limite» / «Come lun–ven» / «Libera» per le app (0:00 confermato = app bloccata).
- I valori salvati restano minuti totali 0–1440 con la stessa semantica (0 lun–ven = nessun limite, 0 weekend = come lun–ven, vuoto app = libera): salvataggio, sincronizzazione e Supabase invariati, nessun SQL, nessun nuovo APK.
- Service worker cache v34.

## Webapp 2026-12-17 — richieste in attesa divise per tipo (app figlio resta 3.3)
- In PF Genitori, scheda Oggi e scheda Regole, le richieste in attesa sono ora in due sezioni separate e ben distinguibili: «🌐 Siti da approvare e revisionare» con il conteggio dei siti in attesa e sotto solo le card dei siti, e «📲 App da approvare e revisionare» con il conteggio delle app in attesa e sotto solo le card delle installazioni. Singolare/plurale corretto (1 sito / 2 siti, 1 app / 2 app) e conteggio sempre coerente con le card mostrate.
- In Regole le due sezioni si vedono sempre, anche a zero («Nessun sito in attesa di approvazione.» / «Nessuna app in attesa di approvazione.»). In Oggi le due sezioni compaiono quando c'è almeno una richiesta (anche con 0 nell'altra categoria); senza richieste la scheda Oggi resta pulita.
- Card Conferma/Rifiuta, ambito siti, badge di navigazione, notifiche e diagnosi invariati. Solo webapp: nessun SQL, nessun nuovo APK, app figlio resta 3.3.
- Service worker cache v35.

## Webapp 2026-12-17 — Dashboard Home, header fisso, Impostazioni (app figlio resta 3.3)
- Nuova scheda **Home** (🏠, al posto del pulsante «Altro» nella barra in basso; Oggi ora ha icona ☀️) con la **Dashboard**: riepilogo «Stato adesso» con precedenza sblocco PIN > pausa totale/blocco per stasera > fascia notte > limite raggiunto, sezione «⚡ Azioni in atto» (pausa, fascia notte con orario e attiva adesso, limite di oggi/residuo, sblocco PIN, minuti extra, modalità Browser e Installazioni, finestra installazione approvata/quarantena se note) e sezione «📊 Attività monitorate» (profilo selezionato, tempo usato oggi con barra sul limite, app più usate oggi, app installate e nuove ultimi 7 giorni, richieste 🌐 siti e 📲 app con conteggi separati, comunicazione/ultimo segnale con avviso dati vecchi oltre 30 minuti e versione app figlio). Solo dati già presenti nella webapp: dato non ancora ricevuto = «—»/«in attesa dei dati», mai zero inventato; ogni card al tocco apre la scheda pertinente. La Dashboard si aggiorna con Oggi, richieste e comunicazione e si apre di default (prima del login mostra accesso e download APK pubblico; dopo il login è la scheda di apertura).
- **Header fisso in alto** (sticky, logo ufficiale + «Protezione Figli — Genitori» a sinistra) con a destra **campanella 🔔** con badge del totale richieste in attesa (siti+app, aria-label con i due conteggi; al tocco apre Oggi sulle sezioni richieste da approvare) e **pulsante ⚙️ Impostazioni**.
- Tutte le funzioni della vecchia scheda «Altro» (account genitore, nuova password, profilo, download app Android figlio, collegamento/codice PF2, installazione webapp, privacy, protezione forte, istruzioni) sono ora in **Impostazioni**; nulla è stato rimosso. Compatibilità URL: `?scheda=altro` e `?scheda=impostazioni` aprono Impostazioni, `?scheda=home` la Dashboard, `?scheda=oggi` continua a funzionare (link notifiche); il link di recupero password apre Impostazioni.
- Solo webapp: nessun SQL, nessun nuovo APK, app figlio resta 3.3. Test Node esteso (nav Home senza Altro, header campanella/impostazioni, badge campanella 3 con 2 siti+1 app, Dashboard con pausa/fascia notte/conteggi da stato simulato, compatibilità schede).
- Service worker cache v36.

## 3.4 (versionCode 25) — tastiere in elenco + scheda Play coperta (2026-12-17)
Segnalazioni di Marco con foto: (1) app «Tastiera Em…» installata sul telefono figlio non visibile nell'elenco PF Genitori; (2) scheda Google Play «Empires & Puzzles» con pulsante Installa aperta sopra il cassetto app senza scudo Protezione Figli.
- Causa 1: l'inventario app usava le esclusioni del conteggio minuti (`Usage.countingExcluded`), che escludono tutte le tastiere abilitate, ed enumerava solo MAIN/LAUNCHER. Correzione: esclusioni inventario separate (solo mai-bloccabili: Protezione Figli, Home/launcher, SystemUI, telefono/emergenze), enumerazione anche tastiere/IME senza icona launcher (servizi `android.view.InputMethod` in `<queries>` + InputMethodManager, nessun QUERY_ALL_PACKAGES), deduplica launcher+IME. In scheda App la tastiera compare con nome/pacchetto, badge 🆕 Nuova se recente e badge «⌨️ Tastiera», limitabile/bloccabile come le altre app; il blocco agisce sull'app/impostazioni tastiera quando aperta, non sul pannello IME già aperto. Minuti tastiere restano non conteggiati (1.8). Cache inventario 5 s e invio immediato dopo installazione/rimozione senza anti-spam che lo scarta (retry se invio in corso).
- Causa 2: la guardia guardava solo il pacchetto in cima alla pila foreground (la sheet traslucida sopra il launcher può non risultarlo) e la logica generale nello stesso tick poteva nascondere lo scudo quando il foreground risultava il launcher escluso. Correzione: presenza installer dagli eventi RESUMED/PAUSED/STOPPED con pacchetto+classe (`InstallMath.installerPresence`: PAUSED da solo non chiude, STOPPED chiude senza scudo eterno, altra app vera davanti sposta la presenza, superfici sicure non la cancellano; classi Finsky/Play di installazione riconosciute anche ospitate da altri pacchetti Google, `com.google.android.gms` in generale non bloccato), scudo immediato sopra la sheet con richiesta nome app, e scudo non più nascosto dalla logica generale nello stesso tick.
- App comunque installata fuori autorizzazione (anche da sheet): quarantena bloccata, compare in elenco genitore come non autorizzata/nuova e avviso ntfy al genitore con nome app se il canale è attivo (receiver e scansione quarantena).
- Diagnosi figlio e meta webapp arricchite: ultimo pacchetto+classe in primo piano, motivo guardia installazioni (Libere / finestra approvata / PIN / permessi mancanti / guardia attiva), ultimo rilevamento Play/sheet con pacchetto+classe e scudo mostrato sì/no. Finestra approvata e sblocco PIN restano gli unici casi in cui la sheet libera è corretta, e la diagnosi lo dice.
- Download `ProtezioneFigli-3.4.apk`, `version.json` 3.4/versionCode 25, service worker cache v38. Nessun SQL nuovo, nessun reset, niente Accessibilità.
- Limite onesto: senza Device Owner/reset (esclusi da Marco) un tap velocissimo o un download già partito in background può non essere fermabile in assoluto; la sheet ferma in foto deve però essere coperta dallo scudo. Da confermare sui telefoni reali.
- Aggiunta stessa sera su foto di Marco (ricerca diretta app Google aperta senza scudo): in Browser Sotto controllo anche `com.google.android.googlequicksearchbox` (barra Google in Home, Discover, ricerca diretta; superficie Assistente ospitata dallo stesso pacchetto non distinguibile per solo pacchetto, telefono/emergenze mai coperti) e Google Go `com.google.android.apps.searchlite` sono coperti dallo scudo permanente con «🌐 Apri il Browser Protezione Figli» come primo pulsante e uscite Home/PIN come per Chrome; in Browser Libero nessuna copertura aggiuntiva. Controllo rapido anche da Home in Browser Sotto controllo, diagnosi «ricerca Google sotto controllo», testo Regole/Browser aggiornato in webapp.
- Aggiunta stessa sera su richiesta di Marco: **batteria e ricezione del telefono figlio** in Dashboard Home (card «🔋 Batteria telefono figlio» e «📶 Ricezione telefono figlio» nelle attività monitorate) e nella card Comunicazione in Oggi, con orario di aggiornamento e avviso se dati vecchi oltre 30 minuti; batteria bassa (≤20% non in carica) in evidenza, ⚡ se in carica. L'app figlio rileva percentuale/stato carica/carica completa/risparmio energetico (intent batteria sticky) e tipo connessione (Wi-Fi/rete mobile/ethernet/nessuna) con dBm da `NetworkCapabilities.getSignalStrength()` (permesso normale `ACCESS_NETWORK_STATE`), inviati nel meta `pf_usage` esistente: nessun SQL nuovo, nessuna posizione, nessun `READ_PHONE_STATE`. Livello qualitativo (ottima/buona/discreta/debole/assente) e tacche sono **derivati dai dBm** con soglie diverse Wi-Fi/mobile: non sono le tacche esatte dell'operatore e il tipo rete mobile 4G/5G non è rilevato senza permessi sensibili. Aggiornamento con report/sincronizzazione esistenti a schermo acceso, nessun polling aggiuntivo a schermo spento. Dato assente (app figlio precedente) = «in attesa della 3.4», mai valori inventati. Privacy aggiornata in webapp. Service worker cache v38 (la v37 era stata pubblicata minuti prima nella stessa versione 3.4).

## 3.12 (versionCode 33) — Non disturbare non ferma comunicazione e tempo, webapp v59

Segnalazione Marco 21/12/2026: con Non disturbare attivo sul telefono
figlio la comunicazione con PF Genitori si disattivava e il tempo
restava bloccato. Cause nel codice: sync/report solo a schermo acceso
ogni 60 s, report rapido con minuti in cache fino a 10 minuti, tick
MonitorService a singolo volo senza timeout, nessuno stato zen nel
meta. Correzione: cadenza sync/report 30 s schermo acceso / 5 min
schermo spento anche con zen attivo (ZenMath), backoff errori
15/30/60/120 s, wake lock breve 30 s solo durante invii, totale
usato sempre ricalcolato dagli eventi locali, report immediato al
cambio minuto usato e al cambio Non disturbare (receiver
ACTION_INTERRUPTION_FILTER_CHANGED), tick incastrato rubato dopo
30 s, residuo figlio aggiornato ogni 15 s a schermo aperto.
Stato zen nel meta esistente (dndActive/dndKnown/dndFilter/dndLabel/
dndSinceAt, lettura getCurrentInterruptionFilter, nessun permesso
sensibile): PF Genitori Home/Oggi mostra «🔕 Non disturbare attivo
sul telefono del figlio» con ultimo contatto e «🔴 Comunicazione
ferma» oltre 10 minuti con ultima ora. Avviso ntfy una tantum per
attivazione (cooldown 6 h). Silenzio del figlio rispettato: nessun
suono/vibrazione imposto. Nessuna Accessibilità/SQL/reset.

## 3.13 (versionCode 34) — comunicazione continua, tempo mai congelato, webapp v60

Segnalazione Marco 22/12/2026 con foto (Home PF Genitori 21:50:
limite 5 h 30, usato 45 min, residuo 4 h 45, «dato vecchio delle
11:38»): il figlio usa il telefono ma il tempo non si aggiorna.
Requisito Marco: «Deve evitare di fermare il tempo. La web app deve
sempre comunicare con l'app protezione figli».

Cause trovate nel codice 3.12: (1) reportUsageMode e
reportCurrentApp uscivano subito senza permesso «Accesso ai dati
di utilizzo» — silenzio totale, genitore senza motivo; (2)
queryEvents senza try/catch nel tick MonitorService: un'eccezione
saltava sync/report a ogni tick; (3) lucchetti sync/report senza
timeout: un thread incastrato bloccava ogni invio successivo;
(4) watchdog solo riavvio servizio, nessun heartbeat separato dal
calcolo utilizzo; (5) calcoli Usage concorrenti su campi statici.

Correzione 3.13: heartbeat separato sempre (anche senza permesso
o con calcolo in errore) con versione/versionCode, permessi
(uso/overlay/notifiche/batteria), servizio vivo, ultimo calcolo,
sorgente tempo (eventi/aggregati), errore — ultimo totale/elenco
noti di oggi conservati, mai azzerati da un heartbeat. Auto-
riparazione senza intervento manuale: watchdog 10 min con
sync+heartbeat, sblocco/schermo acceso, apertura app, ritorno
rete, boot/aggiornamento; retry invio con backoff persistente
15/30/60/120/300 s; thread incastrato rubato dopo 90 s; tick in
errore registrato + heartbeat. Tempo mai congelato: calcolo
sincronizzato con try/catch, fallback aggregati queryUsageStats
dichiarato se eventi assenti/implausibili, rilevamento minuti
congelati (app conteggiata davanti 3+ min e totale fermo ->
ricalcolo forzato + segnalazione). Recupero retroattivo: al
ritorno della comunicazione il report completo ricalcola i minuti
di oggi dagli eventi di utilizzo, il tempo usato mentre era fermo
non si perde. Schermata figlio: card rossa «Serve un permesso:
chiama un genitore» con pulsante dietro PIN che apre
l'impostazione giusta. PF Genitori v60: «dato vecchio» con causa
nota (permesso mancante con istruzioni esatte / servizio fermo /
nessun contatto / errore calcolo), ultima ora, versione app
figlio in Home/Oggi e avviso se vecchia rispetto alla 3.13.
Limite onesto: telefono spento, senza rete o servizio ucciso dal
produttore = comunicazione istantanea impossibile; blocchi locali
attivi con ultime regole, avviso genitore con motivo/ultima ora,
dati recuperati al ritorno. Nessuna Accessibilità/SQL/reset.


## 3.14 (versionCode 35) — cronologia YouTube + posizione, webapp v61

Richieste Marco 25/12/2026: «Attiva nella web app genitori la cronologia di YouTube» e «Attiva anche nella webapp genitori la posizione del figlio». Un'unica installazione.

Cronologia YouTube: sezione «▶️ Cronologia YouTube» in PF Genitori Calcolatore sotto «Adesso sta usando», raggruppata per giorno, titolo/canale/ora inizio/durata, totale minuti YouTube oggi, pulsante Aggiorna. App figlio: NotificationListenerService SOLO per sessione media YouTube/Kids (metadata titolo/artista, stato riproduzione), contenuti altre notifiche mai letti/salvati; permesso Accesso alle notifiche guidato da card figlio dietro PIN, stato e istruzioni in PF Genitori. Fallback senza permesso: sessioni app YouTube in primo piano senza titolo etichettate, mai titoli inventati. Locale figlio 7 giorni/max 200, deduplica/ripresa, pausa/PiP, blocco chiude sessione, coda offline nel meta report esistente, nessun SQL nuovo.

Posizione: card «📍 Posizione del figlio» in Home PF Genitori con indirizzo Google Maps/Android dichiarato + coordinate, precisione, ora, dato vecchio marcato, «Apri nella mappa» Google Maps, «Aggiorna posizione» (locRequestAt nelle regole sincronizzate, risposta appena il telefono riceve le regole). App figlio LocationManager GPS/rete e provider combinato Android/Google Play services quando disponibile, indirizzo dal geocoder Google/Android, permesso precisa + background «Consenti sempre» guidato dietro PIN (solo «durante l'uso» dichiarato), cadenza 5 min movimento/15 fermo, ultima posizione + storico 24 ore/max 96 punti nel meta esistente, coda offline ultima nota.

Limiti onesti: cronologia interna account YouTube/Google non leggibile, registrazione da ora in avanti, Shorts/navigazione senza riproduzione possono risultare solo sessione app; posizione spenta/permesso negato/telefono spento/offline = ultima nota con ora, precisione GPS variabile, consumo batteria cadenza dichiarata. Nessuna Accessibilità/reset/SQL.

## 3.24 / webapp v88 — aggiornamenti figlio frequenti

- App adesso/minuti ogni 30 s a schermo acceso, cambio app con debounce 3 s, immediato a sblocco/schermo acceso/spento e ritorno rete; heartbeat schermo bloccato ogni 3 minuti; watchdog ogni 3 minuti.
- Finestra permessi/sistema non mostrata come app usata: resta ultima app reale o «Finestra di sistema / permessi».
- PF Genitori Calcolatore polling 5 s, pulsante «Aggiorna ora», ultimo contatto con età/causa/versione, soglia comunicazione ferma 3 minuti e recupero retroattivo minuti al ritorno.
