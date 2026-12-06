-- Plano Comercial 2027 (rotina-comercial-site/plano-2027)
-- Um documento por plano: colecao = 'planos' (assessor, doc_id = id do Louro),
-- 'lideres' (doc_id = slug da equipe) ou 'assistentes' (doc_id gerado na página).
-- Rodar uma vez no SQL editor do Supabase (projeto wklgqghxsddkhrmplpgu).

create table if not exists public.plano_2027 (
  path        text primary key,          -- colecao/doc_id
  colecao     text not null,
  doc_id      text not null,
  data        jsonb not null default '{}'::jsonb,
  updated_at  timestamptz not null default now()
);
create index if not exists plano_2027_colecao_idx on public.plano_2027 (colecao);

alter table public.plano_2027 enable row level security;
-- Mesmo modelo das outras tabelas da Rotina: ferramenta interna, sem login, a chave pública lê e grava.
drop policy if exists "plano_2027 anon all" on public.plano_2027;
create policy "plano_2027 anon all" on public.plano_2027 for all to anon using (true) with check (true);
