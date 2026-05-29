# 🛠️ PostgreSQL DBA Toolbox

Este repositório reúne scripts de utilidade diária, automações e políticas de segurança desenvolvidas para a administração de instâncias PostgreSQL. É o meu laboratório prático de operações de infraestrutura de dados.

## 🚀 Tecnologias Utilizadas
* **Banco de Dados:** PostgreSQL 15+
* **Ambiente de Testes:** Docker & Linux

## 📁 Organização do Repositório
* 📁 **[/seguranca](https://github.com/joaodellangelica/postgres-dba-toolbox/tree/main/seguranca):** Scripts focados no princípio do menor privilégio (Least Privilege), gerenciamento de grupos (`Roles`), controle de permissões por schema e isolamento de usuários.
* 📁 **[/monitoramento](https://github.com/joaodellangelica/postgres-dba-toolbox/tree/main/monitoramento):** Consultas em tabelas de catálogo nativas (`pg_stat_activity`, `pg_statio_user_tables`) para identificar conexões presas, travamentos (locks) e análise de volumetria/tamanho de tabelas e índices.

## ⚙️ Como clonar e rodar o laboratório localmente
Para subir uma instância isolada do PostgreSQL via Docker e testar os scripts contidos neste repositório:

```bash
# Subir o container do Postgres
docker run --name lab-postgres -e POSTGRES_PASSWORD=suasenha-aqui -p 5432:5432 -d postgres

# Conectar via terminal ou ferramenta visual (pgAdmin / DBeaver) e executar os scripts das pastas
