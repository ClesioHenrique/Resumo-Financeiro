-- Permite que qualquer usuario autenticado (logado via Supabase Auth)
-- possa inserir/atualizar/apagar dados nas tabelas de faturamento.
-- Leitura continua publica (policy "leitura publica..." ja criada antes).

drop policy if exists "escrita autenticada consolidado" on faturamento_consolidado;
create policy "escrita autenticada consolidado" on faturamento_consolidado
  for all
  to authenticated
  using (true)
  with check (true);

drop policy if exists "escrita autenticada meta" on faturamento_meta;
create policy "escrita autenticada meta" on faturamento_meta
  for all
  to authenticated
  using (true)
  with check (true);
