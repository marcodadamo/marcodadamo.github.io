-- Protezione Figli — attivazione Browser sotto controllo (2.0)
-- Da eseguire UNA volta sola in Supabase → SQL Editor (progetto Protezione Figli).
-- Sicuro da rieseguire: ogni istruzione e' idempotente.
-- Il telefono del figlio crea la richiesta e ne legge l'esito solo tramite
-- le funzioni qui sotto, con child_key + segreto di sincronizzazione
-- (sul server solo hash SHA-256 del segreto). Il genitore autenticato
-- legge e decide solo le proprie richieste (RLS parent_id = auth.uid()).
-- Solo in modalita' Sotto controllo arrivano sito/pagina/ricerca richiesti.
-- Retention: richieste cancellate dopo 7 giorni; in attesa scadono in 10 minuti.

create table if not exists public.pf_browser_requests (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references auth.users (id) on delete cascade,
  child_key text not null,
  host text not null,
  url text not null default '',
  query text not null default '',
  status text not null default 'pending'
    check (status in ('pending','approved','rejected','expired','cancelled')),
  scope text not null default ''
    check (scope in ('','session','today','always')),
  created_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '10 minutes'),
  decided_at timestamptz
);

create index if not exists pf_browser_requests_parent_idx
  on public.pf_browser_requests (parent_id, status, created_at desc);
create index if not exists pf_browser_requests_child_idx
  on public.pf_browser_requests (child_key, status, created_at desc);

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

-- Creazione richiesta dal telefono del figlio: una sola in attesa per
-- sito (se gia' presente la restituisce), massimo 20 richieste all'ora,
-- pulizia richieste vecchie oltre 7 giorni.
create or replace function public.pf_browser_request_create(
  p_child_key text, p_secret text, p_host text, p_url text, p_query text)
returns table (id uuid, status text, scope text, host text, expires_at timestamptz)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_parent uuid;
  v_host text := lower(trim(coalesce(p_host, '')));
  v_url text := left(coalesce(p_url, ''), 2048);
  v_query text := left(coalesce(p_query, ''), 300);
  v_existing public.pf_browser_requests%rowtype;
  v_recent integer;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  if v_host !~ '^[a-z0-9][a-z0-9.\-]*\.[a-z]{2,}$' or length(v_host) > 253 then
    return;
  end if;
  if v_url <> '' and v_url !~* '^https?://' then return; end if;
  delete from public.pf_browser_requests
   where parent_id = v_parent and created_at < now() - interval '7 days';
  update public.pf_browser_requests
     set status = 'expired'
   where parent_id = v_parent and child_key = p_child_key
     and status = 'pending' and expires_at <= now();
  select * into v_existing
    from public.pf_browser_requests
   where parent_id = v_parent and child_key = p_child_key
     and host = v_host and status = 'pending'
   order by created_at desc limit 1;
  if found then
    return query select v_existing.id, v_existing.status, v_existing.scope,
                        v_existing.host, v_existing.expires_at;
    return;
  end if;
  select count(*) into v_recent
    from public.pf_browser_requests
   where parent_id = v_parent and child_key = p_child_key
     and created_at > now() - interval '1 hour';
  if v_recent >= 20 then return; end if;
  return query
    insert into public.pf_browser_requests
      (parent_id, child_key, host, url, query)
    values (v_parent, p_child_key, v_host, v_url, v_query)
    returning pf_browser_requests.id, pf_browser_requests.status,
              pf_browser_requests.scope, pf_browser_requests.host,
              pf_browser_requests.expires_at;
end;
$$;
revoke all on function public.pf_browser_request_create(text, text, text, text, text) from public;
grant execute on function public.pf_browser_request_create(text, text, text, text, text)
  to anon, authenticated;

-- Esito richiesta per il telefono del figlio (scadenza applicata qui).
create or replace function public.pf_browser_request_status(
  p_child_key text, p_secret text, p_id uuid)
returns table (id uuid, status text, scope text, host text, expires_at timestamptz)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_parent uuid;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  update public.pf_browser_requests
     set status = 'expired'
   where pf_browser_requests.id = p_id and parent_id = v_parent
     and child_key = p_child_key and status = 'pending'
     and expires_at <= now();
  return query
    select r.id, r.status, r.scope, r.host, r.expires_at
      from public.pf_browser_requests r
     where r.id = p_id and r.parent_id = v_parent
       and r.child_key = p_child_key
     limit 1;
end;
$$;
revoke all on function public.pf_browser_request_status(text, text, uuid) from public;
grant execute on function public.pf_browser_request_status(text, text, uuid)
  to anon, authenticated;

-- Annullamento dal telefono del figlio (solo se ancora in attesa).
create or replace function public.pf_browser_request_cancel(
  p_child_key text, p_secret text, p_id uuid)
returns table (id uuid, status text, scope text, host text, expires_at timestamptz)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_parent uuid;
begin
  v_parent := public.pf_browser_parent(p_child_key, p_secret);
  if v_parent is null then return; end if;
  update public.pf_browser_requests
     set status = 'cancelled', decided_at = now()
   where pf_browser_requests.id = p_id and parent_id = v_parent
     and child_key = p_child_key and status = 'pending';
  return query
    select r.id, r.status, r.scope, r.host, r.expires_at
      from public.pf_browser_requests r
     where r.id = p_id and r.parent_id = v_parent
       and r.child_key = p_child_key
     limit 1;
end;
$$;
revoke all on function public.pf_browser_request_cancel(text, text, uuid) from public;
grant execute on function public.pf_browser_request_cancel(text, text, uuid)
  to anon, authenticated;
