-- ====================================================================
-- SCRIPT: Criação de Roles e Políticas de Acesso (Least Privilege)
-- Objetivo: Garantir que o time de BI apenas leia dados e o app grave.
-- ====================================================================

-- 1. Criando as Roles de Grupo (Sem permissão de login direto)
CREATE ROLE read_only_group;
CREATE ROLE read_write_group;

-- 2. Concedendo permissões básicas nos Schemas
GRANT USAGE ON SCHEMA public TO read_only_group;
GRANT USAGE, CREATE ON SCHEMA public TO read_write_group;

-- 3. Aplicando permissões padrão para futuras tabelas
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO read_only_group;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO read_write_group;

-- 4. Criando usuários finais vinculados aos seus respectivos grupos
CREATE USER usuario_bi_estagio WITH PASSWORD 'SenhaSegura123!';
GRANT read_only_group TO usuario_bi_estagio;

CREATE USER usuario_aplicacao_producao WITH PASSWORD 'OutraSenhaSegura456!';
GRANT read_write_group TO usuario_aplicacao_producao;
