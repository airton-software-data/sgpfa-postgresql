-- ============================================================================
-- PROJETO: SGPFA (Sistema de Gestão de Prontuários e Fluxo de Atendimento Ambulatorial)
-- ARQUIVO: 02_insert_sgpfa.sql
-- SGBD: PostgreSQL 17 (sgpfa_db / schema public)
-- ============================================================================

-- Opcional para reexecução limpa reiniciando sequências SERIAL em 1:
-- TRUNCATE TABLE
--     MOVIMENTACAO_PRONTUARIO,
--     ATENDIMENTO,
--     PRONTUARIO,
--     SALA_SETOR,
--     PROFISSIONAL,
--     PACIENTE
-- RESTART IDENTITY CASCADE;

INSERT INTO PACIENTE (cpf, cns, nome_completo, data_nascimento, telefone) VALUES
    ('111.222.333-01', '700000000000001', 'Ana Paula Ferreira', '1988-04-12', '(11) 98111-1001'),
    ('111.222.333-02', '700000000000002', 'Carlos Eduardo Mendes', '1956-09-23', '(11) 98222-1002'),
    ('111.222.333-03', '700000000000003', 'Beatriz Lima Souza', '1995-01-17', '(11) 98333-1003'),
    ('111.222.333-04', '700000000000004', 'Roberto Carlos Rocha', '1972-11-05', '(11) 98444-1004'),
    ('111.222.333-05', '700000000000005', 'Fernanda Alves Costa', '2001-07-30', '(11) 98555-1005');

INSERT INTO PROFISSIONAL (registro_conselho_matricula, nome_completo, perfil_atuacao, especialidade) VALUES
    ('CRM-SP-123456', 'Dr. Marcos Antônio Silva', 'Médico', 'Clínica Médica'),
    ('COREN-SP-654321', 'Enf. Juliana Cristina Dias', 'Enfermagem', 'Triagem e Classificação'),
    ('MAT-00102', 'Patrícia Helena Santos', 'Recepção / SAME', 'Arquivo Médico e Atendimento'),
    ('CRM-SP-789012', 'Dra. Camila Regina Oliveira', 'Médico', 'Pediatria'),
    ('MAT-00105', 'Rafael Augusto Pereira', 'Apoio Operacional', 'Fluxo Ambulatorial');

INSERT INTO SALA_SETOR (codigo_setor, nome_setor, andar, ala, tipo_fluxo) VALUES
    ('REC-01', 'Recepção Central', 'Térreo', 'Ala A', 'Acolhimento e Senhas'),
    ('TRI-01', 'Sala de Triagem 01', 'Térreo', 'Ala A', 'Classificação de Risco'),
    ('CONS-01', 'Consultório Médico 01', '1º Andar', 'Ala B', 'Consulta Ambulatorial'),
    ('CONS-02', 'Consultório Médico 02', '1º Andar', 'Ala B', 'Consulta Pediátrica'),
    ('ARQ-01', 'Arquivo Médico e Prontuários', 'Térreo', 'Ala C', 'Guarda e Movimentação');

INSERT INTO PRONTUARIO (codigo_prontuario, tipo_midia, status_atual, localizacao_atual, id_paciente) VALUES
    ('PRONT-2026-0001', 'Físico', 'Em Atendimento', 'Consultório Médico 01', 1),
    ('PRONT-2026-0002', 'Físico', 'Em Trânsito', 'Sala de Triagem 01', 2),
    ('PRONT-2026-0003', 'Digital', 'Disponível', 'Arquivo Médico e Prontuários', 3),
    ('PRONT-2026-0004', 'Físico', 'Disponível', 'Arquivo Médico e Prontuários', 4),
    ('PRONT-2026-0005', 'Físico', 'Em Atendimento', 'Consultório Médico 02', 5);

INSERT INTO ATENDIMENTO (
    numero_senha, prioridade, data_hora_chegada, data_hora_inicio, data_hora_fim,
    status_atendimento, id_paciente, id_profissional, id_sala_setor
) VALUES
    ('N-001', 'Normal', '2026-11-29 08:00:00', '2026-11-29 08:20:00', NULL, 'Em Atendimento', 1, 1, 3),
    ('P-001', 'Prioritário', '2026-11-29 08:10:00', '2026-11-29 08:18:00', NULL, 'Aguardando Triagem', 2, 2, 2),
    ('N-002', 'Normal', '2026-11-29 08:25:00', NULL, NULL, 'Aguardando Consulta', 3, 1, 3),
    ('P-002', 'Prioritário', '2026-11-29 07:50:00', '2026-11-29 08:05:00', '2026-11-29 08:35:00', 'Concluído', 4, 4, 4),
    ('N-003', 'Normal', '2026-11-29 08:40:00', '2026-11-29 08:50:00', NULL, 'Em Atendimento', 5, 4, 4);

INSERT INTO MOVIMENTACAO_PRONTUARIO (
    tipo_movimentacao, data_hora_movimentacao, observacao,
    id_prontuario, id_profissional, id_sala_setor
) VALUES
    ('Solicitação', '2026-11-29 08:02:00', 'Solicitado para consulta agendada', 1, 3, 3),
    ('Encaminhamento', '2026-11-29 08:15:00', 'Encaminhado para triagem prioritária', 2, 2, 2),
    ('Devolução', '2026-11-29 08:40:00', 'Retorno ao arquivo após consulta concluída', 4, 5, 5),
    ('Devolução', '2026-11-29 08:45:00', 'Conferência documental no arquivo', 3, 3, 5),
    ('Solicitação', '2026-11-29 08:42:00', 'Prontuário requisitado para atendimento pediátrico', 5, 3, 4);
