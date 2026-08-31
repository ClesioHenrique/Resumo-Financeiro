-- Tabela com a base de faturamento ja consolidada (mesma logica do dashboard)
create table if not exists faturamento_consolidado (
  id bigint generated always as identity primary key,
  contrato text,
  fornecedor text,
  item text,
  tipo text,
  projeto text,
  mesano text,
  faturado text,
  fadfiarat text,
  valor numeric,
  qtd integer,
  created_at timestamptz default now()
);

-- Metadados da ultima atualizacao
create table if not exists faturamento_meta (
  id int primary key default 1,
  last_update timestamptz,
  file_name text,
  rows_processed integer,
  constraint singleton check (id = 1)
);
insert into faturamento_meta (id, last_update, file_name, rows_processed)
values (1, null, null, null)
on conflict (id) do nothing;

-- Row Level Security: leitura publica (chave anon), escrita somente via service_role
alter table faturamento_consolidado enable row level security;
alter table faturamento_meta enable row level security;

drop policy if exists "leitura publica consolidado" on faturamento_consolidado;
create policy "leitura publica consolidado" on faturamento_consolidado
  for select using (true);

drop policy if exists "leitura publica meta" on faturamento_meta;
create policy "leitura publica meta" on faturamento_meta
  for select using (true);

-- Nenhuma policy de insert/update/delete e criada para anon:
-- isso significa que a chave publica (anon) so consegue LER.
-- Gravacoes so acontecem com a service_role key (usada localmente, fora do navegador).
