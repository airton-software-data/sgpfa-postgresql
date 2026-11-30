# SGPFA — Sistema de Gestão de Prontuários e Fluxo de Atendimento Ambulatorial

## 1. Descrição do Minimundo e Premissas
O **SGPFA** modelado nesta Experiência Prática IV organiza o cadastro de pacientes, o controle de prontuários (físicos e digitais), o registro de profissionais e setores ambulatoriais, o acompanhamento de atendimentos e o histórico de movimentação de prontuários.

Premissas e regras de negócio adotadas:
- **Integridade referencial (FK):** registros dependentes (`PRONTUARIO`, `ATENDIMENTO` e `MOVIMENTACAO_PRONTUARIO`) só podem referenciar chaves primárias existentes nas tabelas de origem.
- **Unicidade cadastral (UK):** identificadores e códigos críticos (`cpf`, `cns`, `codigo_prontuario`, `registro_conselho_matricula` e `codigo_setor`) possuem restrição `UNIQUE` para evitar duplicidade.
- **Normalização (1FN a 3FN):** atributos compostos foram decompostos em colunas atômicas (como `andar` e `ala` em `SALA_SETOR`) e dependências transitórias foram separadas em entidades próprias para reduzir redundância.
- **Nomenclatura padronizada:** a tabela de movimentação de prontuários utiliza o identificador `MOVIMENTACAO_PRONTUARIO` de forma uniforme nos scripts DDL, carga (`INSERT`), consultas (`SELECT`) e manutenção (`UPDATE`/`DELETE`).
- **Segurança em alterações e exclusões:** comandos `UPDATE` e `DELETE` devem sempre conter cláusula `WHERE` precisa e respeitar vínculos de chave estrangeira.

## 2. Estrutura do Modelo Implementado (`sgpfa_db` / `public`)
- **PACIENTE:** `id_paciente` (PK), `cpf` (UK), `cns` (UK), `nome_completo`, `data_nascimento`, `telefone`.
- **PROFISSIONAL:** `id_profissional` (PK), `registro_conselho_matricula` (UK), `nome_completo`, `perfil_atuacao`, `especialidade`.
- **SALA_SETOR:** `id_sala_setor` (PK), `codigo_setor` (UK), `nome_setor`, `andar`, `ala`, `tipo_fluxo`.
- **PRONTUARIO:** `id_prontuario` (PK), `codigo_prontuario` (UK), `tipo_midia`, `status_atual`, `localizacao_atual`, `id_paciente` (FK -> `PACIENTE`).
- **ATENDIMENTO:** `id_atendimento` (PK), `numero_senha`, `prioridade`, `data_hora_chegada`, `data_hora_inicio`, `data_hora_fim`, `status_atendimento`, `id_paciente` (FK -> `PACIENTE`), `id_profissional` (FK -> `PROFISSIONAL`), `id_sala_setor` (FK -> `SALA_SETOR`).
- **MOVIMENTACAO_PRONTUARIO:** `id_movimentacao` (PK), `tipo_movimentacao`, `data_hora_movimentacao`, `observacao`, `id_prontuario` (FK -> `PRONTUARIO`), `id_profissional` (FK -> `PROFISSIONAL`), `id_sala_setor` (FK -> `SALA_SETOR`).

## 3. Pré-requisitos e Configuração do Ambiente
- **SGBD:** PostgreSQL 17 em execução local na porta padrão `5432`.
- **Ferramenta de gerenciamento:** pgAdmin 4 (com apoio do VS Code para edição e organização dos arquivos `.sql`).
- **Banco de dados:** `sgpfa_db` criado no servidor PostgreSQL 17, utilizando o esquema `public` e a Query Tool para execução dos scripts.

## 4. Ordem de Execução Recomendada dos Scripts
1. **Criação estrutural (`01_ddl_sgpfa.sql`):** executar os `CREATE TABLE IF NOT EXISTS` na ordem de dependência (`PACIENTE`, `PROFISSIONAL`, `SALA_SETOR` e, em seguida, `PRONTUARIO`, `ATENDIMENTO` e `MOVIMENTACAO_PRONTUARIO`).
2. **Carga inicial (`02_insert_sgpfa.sql`):** popular primeiro as tabelas independentes (`PACIENTE`, `PROFISSIONAL`, `SALA_SETOR`) e depois as dependentes (`PRONTUARIO`, `ATENDIMENTO`, `MOVIMENTACAO_PRONTUARIO`). Caso precise reiniciar do zero com sequências em `1`, utilize `TRUNCATE TABLE MOVIMENTACAO_PRONTUARIO, ATENDIMENTO, PRONTUARIO, SALA_SETOR, PROFISSIONAL, PACIENTE RESTART IDENTITY CASCADE;` antes de inserir novamente.
3. **Consultas exploratórias (`03_select_sgpfa.sql`):** executar os `SELECT`s com `JOIN`, `WHERE`, `ORDER BY` e `LIMIT` na Query Tool e conferir os resultados na aba `Data Output`.
4. **Atualizações e exclusões controladas (`04_update_delete_sgpfa.sql`):** validar os registros alvo, executar os `UPDATE`s e `DELETE`s condicionados por `WHERE` respeitando as chaves estrangeiras e reconsultar as tabelas para confirmar o estado final.
