-- Protezione Figli — attivazione Calcolatore giornaliero (v1.5)
-- Da eseguire UNA volta sola in Supabase → SQL Editor (progetto Protezione Figli).
-- Sicuro da rieseguire: ogni istruzione e' idempotente.
-- Sul server finiscono SOLO gli aggregati di oggi per app (pacchetto, nome,
-- minuti) e il totale giornaliero: nessun contenuto, posizione o cronologia.
-- Conservazione minima: la RPC cancella le righe piu' vecchie di ieri.

create table if not exists public.pf_usage (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references auth.users (id) on delete cascade,
  child_key text not null,
  day date not null,
  total_minutes integer not null default 0,
  apps jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  unique (parent_id, child_key, day)
);

create index if not exists pf_usage_child_day_idx
  on public.pf_usage (child_key, day desc);

alter table public.pf_usage enable row level security;

-- Nessun accesso anonimo diretto alla tabella: il telefono del figlio
-- scrive solo tramite la funzione pf_report_usage qui sotto.
revoke all on table public.pf_usage from anon;
grant select, delete on table public.pf_usage to authenticated;

-- Il genitore autenticato legge (e puo' cancellare) solo le proprie righe.
drop policy if exists "pf_usage_select_own" on public.pf_usage;
create policy "pf_usage_select_own"
  on public.pf_usage for select
  to authenticated
  using (parent_id = auth.uid());

drop policy if exists "pf_usage_delete_own" on public.pf_usage;
create policy "pf_usage_delete_own"
  on public.pf_usage for delete
  to authenticated
  using (parent_id = auth.uid());

-- Scrittura dal telefono del figlio: verifica child_key + segreto di
-- sincronizzazione (hash SHA-256 hex UTF-8, come pf_get_rules) e ricava
-- parent_id dalla riga pf_rules. Ritorna true se salvato, false altrimenti.
create or replace function public.pf_report_usage(
  p_child_key text,
  p_secret text,
  p_day date,
  p_total_minutes integer,
  p_apps jsonb
)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  v_parent uuid;
begin
  select r.parent_id into v_parent
  from public.pf_rules r
  where r.child_key = p_child_key
    and r.sync_secret_hash = encode(sha256(convert_to(p_secret, 'UTF8')), 'hex')
  limit 1;
  if v_parent is null then
    return false;
  end if;
  -- Solo oggi (tolleranza fuso orario di un giorno): niente storico inventato.
  if p_day is null or p_day < current_date - 1 or p_day > current_date + 1 then
    return false;
  end if;
  if p_apps is null or jsonb_typeof(p_apps) <> 'array' then
    return false;
  end if;
  insert into public.pf_usage (parent_id, child_key, day, total_minutes, apps, updated_at)
  values (
    v_parent,
    p_child_key,
    p_day,
    greatest(0, least(coalesce(p_total_minutes, 0), 1440)),
    p_apps,
    now()
  )
  on conflict (parent_id, child_key, day) do update
    set total_minutes = excluded.total_minutes,
        apps = excluded.apps,
        updated_at = now();
  -- Minimizzazione: tieni solo oggi e ieri per questo figlio.
  delete from public.pf_usage
  where parent_id = v_parent
    and child_key = p_child_key
    and day < p_day - 1;
  return true;
end;
$$;

revoke all on function public.pf_report_usage(text, text, date, integer, jsonb) from public;
grant execute on function public.pf_report_usage(text, text, date, integer, jsonb) to anon, authenticated;
