-- ============================================================================
-- PROJETO: SGPFA (Sistema de Gestão de Prontuários e Fluxo de Atendimento Ambulatorial)
-- ARQUIVO: 01_ddl_sgpfa.sql
-- SGBD: PostgreSQL 17 (sgpfa_db / schema public)
-- ============================================================================

CREATE TABLE IF NOT EXISTS PACIENTE (
    id_paciente SERIAL PRIMARY KEY,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cns VARCHAR(20) NOT NULL UNIQUE,
    nome_completo VARCHAR(150) NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS PROFISSIONAL (
    id_profissional SERIAL PRIMARY KEY,
    registro_conselho_matricula VARCHAR(30) NOT NULL UNIQUE,
    nome_completo VARCHAR(150) NOT NULL,
    perfil_atuacao VARCHAR(60) NOT NULL,
    especialidade VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS SALA_SETOR (
    id_sala_setor SERIAL PRIMARY KEY,
    codigo_setor VARCHAR(20) NOT NULL UNIQUE,
    nome_setor VARCHAR(120) NOT NULL,
    andar VARCHAR(30) NOT NULL,
    ala VARCHAR(30) NOT NULL,
    tipo_fluxo VARCHAR(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS PRONTUARIO (
    id_prontuario SERIAL PRIMARY KEY,
    codigo_prontuario VARCHAR(30) NOT NULL UNIQUE,
    tipo_midia VARCHAR(20) NOT NULL,
    status_atual VARCHAR(30) NOT NULL,
    localizacao_atual VARCHAR(120) NOT NULL,
    id_paciente INT NOT NULL,
    CONSTRAINT fk_prontuario_paciente
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE (id_paciente)
);

CREATE TABLE IF NOT EXISTS ATENDIMENTO (
    id_atendimento SERIAL PRIMARY KEY,
    numero_senha VARCHAR(20) NOT NULL,
    prioridade VARCHAR(20) NOT NULL,
    data_hora_chegada TIMESTAMP NOT NULL,
    data_hora_inicio TIMESTAMP,
    data_hora_fim TIMESTAMP,
    status_atendimento VARCHAR(30) NOT NULL,
    id_paciente INT NOT NULL,
    id_profissional INT NOT NULL,
    id_sala_setor INT NOT NULL,
    CONSTRAINT fk_atendimento_paciente
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE (id_paciente),
    CONSTRAINT fk_atendimento_profissional
        FOREIGN KEY (id_profissional) REFERENCES PROFISSIONAL (id_profissional),
    CONSTRAINT fk_atendimento_sala_setor
        FOREIGN KEY (id_sala_setor) REFERENCES SALA_SETOR (id_sala_setor)
);

CREATE TABLE IF NOT EXISTS MOVIMENTACAO_PRONTUARIO (
    id_movimentacao SERIAL PRIMARY KEY,
    tipo_movimentacao VARCHAR(30) NOT NULL,
    data_hora_movimentacao TIMESTAMP NOT NULL,
    observacao TEXT,
    id_prontuario INT NOT NULL,
    id_profissional INT NOT NULL,
    id_sala_setor INT NOT NULL,
    CONSTRAINT fk_movimentacao_prontuario_prontuario
        FOREIGN KEY (id_prontuario) REFERENCES PRONTUARIO (id_prontuario),
    CONSTRAINT fk_movimentacao_prontuario_profissional
        FOREIGN KEY (id_profissional) REFERENCES PROFISSIONAL (id_profissional),
    CONSTRAINT fk_movimentacao_prontuario_sala_setor
        FOREIGN KEY (id_sala_setor) REFERENCES SALA_SETOR (id_sala_setor)
);
