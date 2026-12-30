-- Reconstruída a partir dos statements registrados no histórico remoto do
-- Supabase (versão 20260803012248). Aplicada por outra sessão/agente, sem
-- arquivo no repositório; trazida para cá para reconciliar o histórico
-- (OPS-01). Cópia fiel do que o banco registrou.

-- PostgREST only exposes the schemas listed in pgrst.db_schemas.
-- Access remains restricted by the grants from the admin workflow migration.
alter role authenticator
  set pgrst.db_schemas = 'public, graphql_public, research';

notify pgrst, 'reload config';
