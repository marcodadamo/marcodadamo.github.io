-- Protezione Figli — attivazione sincronizzazione automatica delle regole
-- Da eseguire UNA volta sola in Supabase → SQL Editor (progetto Protezione Figli).
-- Sicuro da rieseguire: ogni istruzione e' idempotente.
-- Sul server finiscono solo: regole (con PIN solo come hash SHA-256) e
-- l'hash SHA-256 del segreto di sincronizzazione. Mai PIN o segreto in chiaro.

create table if not exists public.pf_rules (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references auth.users (id) on delete cascade,
  child_key text not null,
  sync_secret_hash text not null,
  rules jsonb not null,
  updated_at timestamptz not null default now(),
  unique (parent_id, child_key)
);

create index if not exists pf_rules_child_key_idx
  on public.pf_rules (child_key);

alter table public.pf_rules enable row level security;

-- Nessun accesso anonimo diretto alla tabella: il telefono del figlio
-- legge solo tramite la funzione pf_get_rules qui sotto.
revoke all on table public.pf_rules from anon;
grant select, insert, update, delete on table public.pf_rules to authenticated;

-- Il genitore autenticato puo' gestire solo le proprie righe.
drop policy if exists "pf_rules_select_own" on public.pf_rules;
create policy "pf_rules_select_own"
  on public.pf_rules for select
  to authenticated
  using (parent_id = auth.uid());

drop policy if exists "pf_rules_insert_own" on public.pf_rules;
create policy "pf_rules_insert_own"
  on public.pf_rules for insert
  to authenticated
  with check (parent_id = auth.uid());

drop policy if exists "pf_rules_update_own" on public.pf_rules;
create policy "pf_rules_update_own"
  on public.pf_rules for update
  to authenticated
  using (parent_id = auth.uid())
  with check (parent_id = auth.uid());

drop policy if exists "pf_rules_delete_own" on public.pf_rules;
create policy "pf_rules_delete_own"
  on public.pf_rules for delete
  to authenticated
  using (parent_id = auth.uid());

-- Lettura per il telefono del figlio: restituisce regole e data di
-- aggiornamento solo se l'hash SHA-256 (hex, UTF-8) del segreto coincide.
create or replace function public.pf_get_rules(p_child_key text, p_secret text)
returns table (rules jsonb, updated_at timestamptz)
language sql
stable
security definer
set search_path = public
as $$
  select r.rules, r.updated_at
  from public.pf_rules r
  where r.child_key = p_child_key
    and r.sync_secret_hash = encode(sha256(convert_to(p_secret, 'UTF8')), 'hex')
  limit 1;
$$;

revoke all on function public.pf_get_rules(text, text) from public;
grant execute on function public.pf_get_rules(text, text) to anon, authenticated;
