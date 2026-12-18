-- Protezione Figli — attivazione Browser + Installazioni + Tempo in piu' (3.6)
-- Da eseguire in Supabase → SQL Editor (progetto Protezione Figli).
-- Va eseguito di nuovo anche se le versioni 2.0/2.4 erano gia' state
-- eseguite: la 3.6 aggiunge le richieste «Chiedi piu' tempo»
-- (kind = 'time') e la colonna extra_minutes con i minuti extra
-- concessi dal genitore (15 o 30) per oggi.
-- Sicuro da rieseguire piu' volte: ogni istruzione e' idempotente e
-- rieseguirlo NON cancella ne' modifica le richieste esistenti
-- (le vecchie righe restano e valgono come kind = 'browser').
-- Il telefono del figlio crea la richiesta e ne legge l'esito solo tramite
-- le funzioni qui sotto, con child_key + segreto di sincronizzazione
-- (sul server solo hash SHA-256 del segreto). Il genitore autenticato
-- legge e decide solo le proprie richieste (RLS parent_id = auth.uid()).
-- kind = 'browser': solo in modalita' Sotto controllo arrivano
-- sito/pagina/ricerca richiesti (host = dominio del sito).
-- kind = 'install': installazioni sotto controllo; host fisso
-- 'installazioni', query con nome app dichiarato dal figlio, nessuna
-- URL. Approvata, il telefono autorizza solo quell'app da installare
-- subito in quella sessione (nessun tempo).
-- kind = 'time': «Chiedi piu' tempo» dalla schermata di blocco; host
-- fisso 'tempo', nessuna URL, query con contesto leggibile (motivo
-- blocco, usato/limite). Approvata, extra_minutes contiene i minuti
-- extra concessi per oggi (15 o 30) e la webapp li aggiunge al limite.
-- Retention: richieste cancellate dopo 7 giorni; in attesa scadono in
-- 10 minuti (siti/installazioni) o 60 minuti (tempo in piu', cosi' il
-- genitore ha tempo di rispondere); massimo 20 richieste all'ora.

create table if not exists public.pf_browser_requests (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references auth.users (id) on delete cascade,
  child_key text not null,
  kind text not null default 'browser'
    check (kind in ('browser','install','time')),
  host text not null,
  url text not null default '',
  query text not null default '',
  status text not null default 'pending'
    check (status in ('pending','approved','rejected','expired','cancelled')),
  scope text not null default ''
    check (scope in ('','session','today','always')),
  extra_minutes integer not null default 0
    check (extra_minutes >= 0 and extra_minutes <= 1440),
  created_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '10 minutes'),
  decided_at timestamptz
);

-- 2.4 su tabella gia' esistente (2.0): colonna kind senza perdere dati.
alter table public.pf_browser_requests
  add column if not exists kind text not null default 'browser';

-- 3.6 su tabella gia' esistente: colonna extra_minutes e vincolo kind
-- aggiornato con 'time', senza perdere dati. Il vincolo viene ricreato
-- (drop + add) cosi' rieseguire resta idempotente anche se esisteva
-- gia' con i soli valori browser/install.
alter table public.pf_browser_requests
  add column if not exists extra_minutes integer not null default 0;

alter table public.pf_browser_requests
  drop constraint if exists pf_browser_requests_kind_check;
alter table public.pf_browser_requests
  add constraint pf_browser_requests_kind_check
  check (kind in ('browser','install','time'));

do $$
begin
  if not exists (
    select 1
      from pg_constraint con
      join pg_class rel on rel.oid = con.conrelid
      join pg_namespace nsp on nsp.oid = rel.relnamespace
     where con.conname = 'pf_browser_requests_extra_minutes_check'
       and nsp.nspname = 'public'
       and rel.relname = 'pf_browser_requests'
  ) then
    alter table public.pf_browser_requests
      add constraint pf_browser_requests_extra_minutes_check
      check (extra_minutes >= 0 and extra_minutes <= 1440);
  end if;
end;
$$;

create index if not exists pf_browser_requests_parent_idx
  on public.pf_browser_requests (parent_id, status, created_at desc);
create index if not exists pf_browser_requests_child_idx
  on public.pf_browser_requests (child_key, status, created_at desc);
create index if not exists pf_browser_requests_child_kind_idx
  on public.pf_browser_requests (child_key, kind, status, created_at desc);

alter table public.pf_browser_requests enable row level security;

revoke all on table public.pf_browser_requests from anon;
grant select, update, delete on table public.pf_browser_requests to authenticated;

drop policy if exists "pf_browser_requests_select_own" on public.pf_browser_requests;
create policy "pf_browser_requests_select_own"
  on public.pf_browser_requests for select
  to authenticated
  using (parent_id = auth.uid());

drop policy if exists "pf_browser_requests_update_own" on public.pf_browser_requests;
create policy "pf_browser_requests_update_own"
  on public.pf_browser_requests for update
  to authenticated
  using (parent_id = auth.uid())
  with check (parent_id = auth.uid());

drop policy if exists "pf_browser_requests_delete_own" on public.pf_browser_requests;
create policy "pf_browser_requests_delete_own"
  on public.pf_browser_requests for delete
  to authenticated
  using (parent_id = auth.uid());

-- Verifica segreto: ricava parent_id dalla riga pf_rules.
create or replace function public.pf_browser_parent(p_child_key text, p_secret text)
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select r.parent_id
  from public.pf_rules r
  where r.child_key = p_child_key
    and r.sync_secret_hash = encode(sha256(convert_to(p_secret, 'UTF8')), 'hex')
  limit 1;
$$;
revoke all on function public.pf_browser_parent(text, text) from public, anon, authenticated;

-- Creazione richiesta dal telefono del figlio (browser, installazioni, tempo):
-- una sola in attesa per kind + host (se gia' presente la restituisce),
-- massimo 20 richieste all'ora, pulizia richieste vecchie oltre 7 giorni.
-- p_kind ha default 'browser': le vecchie chiamate senza p_kind (app e
-- webapp precedenti) continuano a funzionare come richieste browser.
-- La vecchia firma a 5 argomenti e la nuova a 6 vanno eliminate prima di
-- ricrearle, perche' cambia anche il tipo restituito (aggiunta kind) e
-- "create or replace" non puo' cambiarlo: rieseguire resta idempotente.
drop function if exists public.pf_browser_request_create(text, text, text, text, text);
drop function if exists public.pf_browser_request_create(text, text, text, text, text, text);
create function public.pf_browser_request_create(
  p_child_key text, p_secret text, p_host text, p_url text, p_query text,
  p_kind text default 'browser')
returns table (id uuid, status text, scope text, host text, kind text,
               expires_at timestamptz, extra_minutes integer)
language plpgsql
security definer
set search_path = public
as $$
#variable_conflict use_column
declare
  v_parent uuid;
  v_kind text := lower(trim(coalesce(p_kind, 'browser')));
  v_host text := lower(trim(coalesce(p_host, '')));
  v_url text := left(coalesce(p_url, ''), 2048);
  v_query text := left(coalesce(p_query, ''), 300);
  v_existing public.pf_browser_requests%rowtype;
  v_recent integer;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  if v_kind not in ('browser', 'install', 'time') then return; end if;
  if v_kind = 'browser' then
    if v_host !~ '^[a-z0-9][a-z0-9.\-]*\.[a-z]{2,}$' or length(v_host) > 253 then
      return;
    end if;
    if v_url <> '' and v_url !~* '^https?://' then return; end if;
  elsif v_kind = 'install' then
    -- Installazioni: host fisso, nessuna URL; query con nome app
    -- dichiarato dal figlio.
    if v_host <> 'installazioni' then return; end if;
    v_url := '';
  else
    -- Tempo in piu': host fisso, nessuna URL; query con contesto
    -- leggibile (motivo blocco, usato/limite di oggi).
    if v_host <> 'tempo' then return; end if;
    v_url := '';
  end if;
  delete from public.pf_browser_requests as req
   where req.parent_id = v_parent
     and req.created_at < now() - interval '7 days';
  update public.pf_browser_requests as req
     set status = 'expired'
   where req.parent_id = v_parent and req.child_key = p_child_key
     and req.status = 'pending' and req.expires_at <= now();
  select req.* into v_existing
    from public.pf_browser_requests as req
   where req.parent_id = v_parent and req.child_key = p_child_key
     and req.kind = v_kind and req.host = v_host
     and req.status = 'pending'
   order by req.created_at desc limit 1;
  if found then
    return query select v_existing.id, v_existing.status, v_existing.scope,
                        v_existing.host, v_existing.kind,
                        v_existing.expires_at, v_existing.extra_minutes;
    return;
  end if;
  select count(*) into v_recent
    from public.pf_browser_requests as req
   where req.parent_id = v_parent and req.child_key = p_child_key
     and req.created_at > now() - interval '1 hour';
  if v_recent >= 20 then return; end if;
  return query
    insert into public.pf_browser_requests as req
      (parent_id, child_key, kind, host, url, query, expires_at)
    values (v_parent, p_child_key, v_kind, v_host, v_url, v_query,
            now() + case when v_kind = 'time'
                         then interval '60 minutes'
                         else interval '10 minutes' end)
    returning req.id, req.status, req.scope, req.host, req.kind,
              req.expires_at, req.extra_minutes;
end;
$$;
revoke all on function public.pf_browser_request_create(text, text, text, text, text, text) from public;
grant execute on function public.pf_browser_request_create(text, text, text, text, text, text)
  to anon, authenticated;

-- Esito richiesta per il telefono del figlio (scadenza applicata qui).
-- Eliminata e ricreata perche' il tipo restituito aggiunge extra_minutes.
drop function if exists public.pf_browser_request_status(text, text, uuid);
create function public.pf_browser_request_status(
  p_child_key text, p_secret text, p_id uuid)
returns table (id uuid, status text, scope text, host text, kind text,
               expires_at timestamptz, extra_minutes integer)
language plpgsql
security definer
set search_path = public
as $$
#variable_conflict use_column
declare
  v_parent uuid;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  update public.pf_browser_requests as req
     set status = 'expired'
   where req.id = p_id and req.parent_id = v_parent
     and req.child_key = p_child_key and req.status = 'pending'
     and req.expires_at <= now();
  return query
    select req.id, req.status, req.scope, req.host, req.kind,
           req.expires_at, req.extra_minutes
      from public.pf_browser_requests as req
     where req.id = p_id and req.parent_id = v_parent
       and req.child_key = p_child_key
     limit 1;
end;
$$;
revoke all on function public.pf_browser_request_status(text, text, uuid) from public;
grant execute on function public.pf_browser_request_status(text, text, uuid)
  to anon, authenticated;

-- Annullamento dal telefono del figlio (solo se ancora in attesa).
-- Eliminata e ricreata perche' il tipo restituito aggiunge extra_minutes.
drop function if exists public.pf_browser_request_cancel(text, text, uuid);
create function public.pf_browser_request_cancel(
  p_child_key text, p_secret text, p_id uuid)
returns table (id uuid, status text, scope text, host text, kind text,
               expires_at timestamptz, extra_minutes integer)
language plpgsql
security definer
set search_path = public
as $$
#variable_conflict use_column
declare
  v_parent uuid;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  update public.pf_browser_requests as req
     set status = 'cancelled', decided_at = now()
   where req.id = p_id and req.parent_id = v_parent
     and req.child_key = p_child_key and req.status = 'pending';
  return query
    select req.id, req.status, req.scope, req.host, req.kind,
           req.expires_at, req.extra_minutes
      from public.pf_browser_requests as req
     where req.id = p_id and req.parent_id = v_parent
       and req.child_key = p_child_key
     limit 1;
end;
$$;
revoke all on function public.pf_browser_request_cancel(text, text, uuid) from public;
grant execute on function public.pf_browser_request_cancel(text, text, uuid)
  to anon, authenticated;

-- Ricarica la cache schema di PostgREST: le nuove firme RPC sono subito
-- visibili all'app senza aspettare il ricaricamento automatico.
notify pgrst, 'reload schema';
