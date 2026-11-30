-- ============================================================================
-- PROJETO: SGPFA (Sistema de Gestão de Prontuários e Fluxo de Atendimento Ambulatorial)
-- ARQUIVO: 04_update_delete_sgpfa.sql
-- SGBD: PostgreSQL 17 (sgpfa_db / schema public)
-- ============================================================================

-- UPDATE 1: Concluir atendimento em andamento pelo id_atendimento
UPDATE ATENDIMENTO
SET
    status_atendimento = 'Concluído',
    data_hora_fim = '2026-11-29 08:55:00'
WHERE id_atendimento = 1
  AND status_atendimento = 'Em Atendimento';

-- UPDATE 2: Atualizar status e localização de prontuário físico por código único
UPDATE PRONTUARIO
SET
    status_atual = 'Disponível',
    localizacao_atual = 'Arquivo Médico e Prontuários'
WHERE codigo_prontuario = 'PRONT-2026-0002';

-- UPDATE 3: Atualizar telefone de paciente específico por CPF único
UPDATE PACIENTE
SET
    telefone = '(11) 98111-9901'
WHERE cpf = '111.222.333-01';

-- UPDATE 4: Complementar observação de movimentação específica
UPDATE MOVIMENTACAO_PRONTUARIO
SET
    observacao = 'Entregue no Consultório Médico 01 e conferido pela equipe de apoio'
WHERE id_movimentacao = 2;

-- Registro temporário para teste controlado de exclusão sem impactar dados principais
INSERT INTO MOVIMENTACAO_PRONTUARIO (
    tipo_movimentacao, data_hora_movimentacao, observacao,
    id_prontuario, id_profissional, id_sala_setor
) VALUES (
    'Solicitação', '2026-11-29 09:00:00', 'Registro temporário de conferência de rotina',
    3, 2, 2
);

-- DELETE 1: Excluir registro temporário de movimentação
DELETE FROM MOVIMENTACAO_PRONTUARIO
WHERE tipo_movimentacao = 'Solicitação'
  AND observacao = 'Registro temporário de conferência de rotina';

-- DELETE 2: Excluir atendimento concluído específico sem dependências filhas
DELETE FROM ATENDIMENTO
WHERE id_atendimento = 4
  AND status_atendimento = 'Concluído';

-- DELETE 3: Excluir movimentação de devolução específica já auditada
DELETE FROM MOVIMENTACAO_PRONTUARIO
WHERE id_movimentacao = 4
  AND tipo_movimentacao = 'Devolução';
