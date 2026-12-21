-- Rotina Comercial: schema Supabase
-- Rode isso inteiro no SQL Editor do Supabase (Project > SQL Editor > New query > Run)

create table if not exists weekly_entries (
  id bigint generated always as identity primary key,
  equipe text not null,
  nome text not null,
  week_key text not null,
  items jsonb not null default '{}'::jsonb,
  notes text default '',
  updated_at timestamptz not null default now(),
  unique (equipe, nome, week_key)
);

create table if not exists advisor_meta (
  equipe text not null,
  nome text not null,
  quadrant text,
  schedule_day text,
  schedule_time text,
  missoes_entregue jsonb,
  updated_at timestamptz not null default now(),
  primary key (equipe, nome)
);

-- Migracao (2026-09): se a tabela advisor_meta ja existia antes desta coluna,
-- rode so esta linha no SQL Editor do Supabase para adiciona-la sem perder dados:
-- alter table advisor_meta add column if not exists missoes_entregue jsonb;

-- Avisos/lembretes do gestor para os lideres, exibidos no topo da pagina da
-- equipe (ex: "estamos com oferta da Cyrela, direcionar alocacao"). Hoje so
-- existe uma linha (key = 'team_reminder'), mas a tabela ja fica generica
-- (key/value) caso surjam outros avisos no futuro.
create table if not exists app_notices (
  key text primary key,
  value text default '',
  expires_at date,
  updated_at timestamptz not null default now()
);

-- Migracao (2026-09): se a tabela app_notices ja existia antes desta coluna,
-- rode so esta linha no SQL Editor do Supabase para adiciona-la sem perder dados:
-- alter table app_notices add column if not exists expires_at date;

create table if not exists pipeline_deals (
  id bigint generated always as identity primary key,
  deal_id text not null unique,
  equipe text not null,
  nome text not null,
  cliente text default '',
  tipo text default '',
  tipo_outro text default '',
  valor numeric,
  estagio text default '',
  previsao text default '',
  updated_at timestamptz not null default now()
);

-- Row Level Security: esta e uma ferramenta interna sem login de usuario,
-- entao liberamos leitura/escrita para a chave publica (anon). Isso significa
-- que qualquer pessoa com a URL + chave anon do projeto consegue ler/escrever
-- nessas 3 tabelas -- aceitavel para uso interno de equipe, nao para dados sensiveis.

alter table weekly_entries enable row level security;
alter table advisor_meta enable row level security;
alter table pipeline_deals enable row level security;
alter table app_notices enable row level security;

create policy "anon full access" on weekly_entries
  for all using (true) with check (true);

create policy "anon full access" on advisor_meta
  for all using (true) with check (true);

create policy "anon full access" on pipeline_deals
  for all using (true) with check (true);

create policy "anon full access" on app_notices
  for all using (true) with check (true);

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

-- Temperatura do pipeline (quente/morno/frio) e motivo de encerramento. Rodado em 21/12/2026.
alter table pipeline_deals add column if not exists temperatura text default '', add column if not exists motivo text default '';
