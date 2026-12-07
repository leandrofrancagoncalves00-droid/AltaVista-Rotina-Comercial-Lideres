-- Resgates programados (Rotina Comercial). Rodar uma vez no SQL Editor do Supabase.
create table if not exists resgates (
  id bigint generated always as identity primary key,
  resgate_id text not null unique,
  equipe text not null,
  nome text not null,
  cliente text default '',
  valor numeric,
  data_prevista text default '',
  motivo text default '',
  status text default '',
  acao text default '',
  updated_at timestamptz not null default now()
);

alter table resgates enable row level security;

drop policy if exists "anon full access" on resgates;
create policy "anon full access" on resgates for all using (true) with check (true);
