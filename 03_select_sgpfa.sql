-- ============================================================================
-- PROJETO: SGPFA (Sistema de Gestão de Prontuários e Fluxo de Atendimento Ambulatorial)
-- ARQUIVO: 03_select_sgpfa.sql
-- SGBD: PostgreSQL 17 (sgpfa_db / schema public)
-- ============================================================================

-- CONSULTA 1: Atendimentos em andamento com paciente, profissional e setor
SELECT
    a.id_atendimento,
    a.numero_senha,
    a.prioridade,
    a.status_atendimento,
    a.data_hora_chegada,
    p.nome_completo AS nome_paciente,
    pr.nome_completo AS nome_profissional,
    pr.especialidade,
    s.codigo_setor,
    s.nome_setor,
    s.andar,
    s.ala
FROM ATENDIMENTO a
INNER JOIN PACIENTE p
    ON p.id_paciente = a.id_paciente
INNER JOIN PROFISSIONAL pr
    ON pr.id_profissional = a.id_profissional
INNER JOIN SALA_SETOR s
    ON s.id_sala_setor = a.id_sala_setor
WHERE a.status_atendimento = 'Em Atendimento'
ORDER BY a.data_hora_chegada ASC
LIMIT 3;

-- CONSULTA 2: Movimentações de prontuários fora de 'Solicitação'
SELECT
    m.id_movimentacao,
    m.tipo_movimentacao,
    m.data_hora_movimentacao,
    m.observacao,
    prn.codigo_prontuario,
    prn.tipo_midia,
    pac.nome_completo AS nome_paciente,
    prof.nome_completo AS profissional_responsavel,
    s.nome_setor,
    s.andar,
    s.ala
FROM MOVIMENTACAO_PRONTUARIO m
INNER JOIN PRONTUARIO prn
    ON prn.id_prontuario = m.id_prontuario
INNER JOIN PACIENTE pac
    ON pac.id_paciente = prn.id_paciente
INNER JOIN PROFISSIONAL prof
    ON prof.id_profissional = m.id_profissional
INNER JOIN SALA_SETOR s
    ON s.id_sala_setor = m.id_sala_setor
WHERE m.tipo_movimentacao <> 'Solicitação'
ORDER BY m.data_hora_movimentacao DESC
LIMIT 5;

-- CONSULTA 3: Prontuários físicos que não estão 'Disponível'
SELECT
    prn.id_prontuario,
    prn.codigo_prontuario,
    prn.tipo_midia,
    prn.status_atual,
    prn.localizacao_atual,
    pac.nome_completo AS nome_paciente,
    pac.telefone
FROM PRONTUARIO prn
INNER JOIN PACIENTE pac
    ON pac.id_paciente = prn.id_paciente
WHERE prn.tipo_midia = 'Físico'
  AND prn.status_atual <> 'Disponível'
ORDER BY prn.codigo_prontuario ASC
LIMIT 4;

-- CONSULTA 4: Atendimentos prioritários no fluxo ambulatorial
SELECT
    a.numero_senha,
    a.prioridade,
    a.status_atendimento,
    a.data_hora_chegada,
    p.nome_completo AS nome_paciente,
    s.nome_setor,
    s.andar,
    s.ala
FROM ATENDIMENTO a
INNER JOIN PACIENTE p
    ON p.id_paciente = a.id_paciente
INNER JOIN SALA_SETOR s
    ON s.id_sala_setor = a.id_sala_setor
WHERE a.prioridade = 'Prioritário'
ORDER BY a.data_hora_chegada ASC
LIMIT 2;
