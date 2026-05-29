-- ====================================================================
-- SCRIPT: Monitoramento de Conexões Ativas e Locks
-- Objetivo: Identificar queries travadas que estão impactando o banco.
-- ====================================================================

-- Query para listar conexões ativas há mais de 5 minutos executando algo
SELECT 
    pid,
    age(clock_timestamp(), query_start) AS tempo_execucao,
    usename AS usuario,
    datname AS banco_de_dados,
    state AS status,
    query AS comando_executado
FROM pg_stat_activity
WHERE state != 'idle' 
  AND (clock_timestamp() - query_start) > interval '5 minutes'
ORDER BY tempo_execucao DESC;

-- Query para descobrir o tamanho das tabelas e índices (Top Maiores)
SELECT 
    relname AS tabela,
    pg_size_pretty(pg_total_relation_size(relid)) AS tamanho_total,
    pg_size_pretty(pg_relation_size(relid)) AS tamanho_tabela,
    pg_size_pretty(pg_total_relation_size(relid) - pg_relation_size(relid)) AS tamanho_indices
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 10;
