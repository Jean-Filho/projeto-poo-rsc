-- ============================================================================
-- MASSA DE DADOS - Sistema Recanto do Sagrado Coração
-- ============================================================================
-- Autor: Rafael (feature/massa-dados)
-- Data de criacao: 07/12/2026
-- Descricao: Script SQL para populacao inicial do banco de dados com dados 
--            realistas que demonstram todas as funcionalidades do sistema.
-- ============================================================================

\echo 'Iniciando importacao de massa de dados...'

-- ============================================================================
-- 1. RESPONSAVEIS DE SAUDE (Profissionais do sistema)
-- Tabela: responsaveis_saude
-- Colunas: id, email, senha, nome_completo, especialidade, registro_profissional
-- ============================================================================
INSERT INTO responsaveis_saude (email, senha, nome_completo, especialidade, registro_profissional) VALUES
('carla.mendes@recantosagrado.com.br', 'senha123', 'Dra. Carla Mendes', 'Clinico Geral', 'CRM-SP-12345'),
('roberto.almeida@recantosagrado.com.br', 'senha123', 'Dr. Roberto Almeida', 'Cardiologista', 'CRM-SP-67890'),
('fernanda.costa@recantosagrado.com.br', 'senha123', 'Dra. Fernanda Costa', 'Enfermeira Chefe', 'COREN-SP-54321');

\echo '✓ Responsaveis de saude inseridos';

-- ============================================================================
-- 2. PACIENTES (Idosas residentes no Recanto)
-- Tabela: pacientes
-- Colunas: id, nome_completo, cpf, data_nascimento, nome_mae, cartao_sus, data_entrada, ativo
-- ============================================================================
INSERT INTO pacientes (nome_completo, cpf, data_nascimento, nome_mae, cartao_sus, data_entrada, ativo) VALUES
('Maria Silva', '123.456.789-00', '1950-06-15', 'Ana Silva', 'SUS-1234567890', '2020-01-10', true),
('Joana Santos', '987.654.321-00', '1965-03-20', 'Lucia Santos', 'SUS-0987654321', '2019-06-15', true),
('Helena Pereira', '456.789.123-00', '1943-11-08', 'Maria Pereira', 'SUS-4567891230', '2018-03-22', true),
('Rosa Oliveira', '321.654.987-00', '1956-07-25', 'Josefa Oliveira', 'SUS-3216549870', '2021-09-05', true),
('Tania Rodrigues', '654.321.456-00', '1951-02-14', 'Elza Rodrigues', 'SUS-6543214560', '2017-11-30', true),
('Ines Martins', '789.456.123-00', '1945-09-10', 'Rosa Martins', 'SUS-7894561230', '2016-04-18', true),
('Lucia Ferreira', '147.258.369-00', '1958-12-03', 'Dona Lucia', 'SUS-1472583690', '2022-07-20', true),
('Gloria Souza', '258.369.147-00', '1947-05-17', 'Maria Souza', 'SUS-2583691470', '2015-08-12', true),
('Esperanca Lima', '369.147.258-00', '1953-08-28', 'Dona Esmeralda', 'SUS-3691472580', '2019-02-25', true),
('Vitoria Alves', '159.753.486-00', '1960-04-12', 'Maria Alves', 'SUS-1597534860', '2020-10-08', true),
('Adelaide Cardoso', '753.486.159-00', '1940-01-22', 'Dona Adelaide', 'SUS-7534861590', '2014-06-30', true),
('Benedita Nunes', '486.159.753-00', '1955-10-05', 'Dona Benedita', 'SUS-4861597530', '2018-12-15', true);

\echo '✓ Pacientes inseridos';

-- ============================================================================
-- 3. PRONTUARIOS (Vinculados a cada paciente)
-- Tabela: prontuarios
-- Colunas: id, paciente_id, data_criacao, observacoes_gerais
-- ============================================================================
INSERT INTO prontuarios (paciente_id, data_criacao, observacoes_gerais) VALUES
(1, '2020-01-15', 'Paciente com historico de quedas frequentes. Atenta e colaborativa.'),
(2, '2019-06-20', 'Paciente com boa adesao ao tratamento. Sem complicacoes recentes.'),
(3, '2018-03-25', 'Idosa com multiplicas comorbidades. Necessita acompanhamento frequente.'),
(4, '2021-09-10', 'Paciente recem-admitida. Em observacao inicial.'),
(5, '2017-12-05', 'Historico de hipertensao arterial. Controlada com medicacao.'),
(6, '2016-04-22', 'Paciente com diabetes tipo 2. Requer monitoramento glicemico.'),
(7, '2022-07-25', 'Idosa ativa. Participa regularmente das atividades do Recanto.'),
(8, '2015-08-18', 'Historico de AVC em 2019. Reabilitacao em andamento.'),
(9, '2019-03-01', 'Paciente com osteoporose diagnosticada ha 5 anos.'),
(10, '2020-10-12', 'Idosa com boa saude geral. Vacinacao em dia.'),
(11, '2014-07-08', 'Uma das idosas mais velhas do Recanto. Historia de vida rica.'),
(12, '2018-12-20', 'Paciente com ansiedade leve. Requer suporte emocional.');

\echo '✓ Prontuarios inseridos';

-- ============================================================================
-- 4. CONSULTAS (Historico medico dos pacientes)
-- Tabela: consultas
-- Colunas: id, data, hora, tipo_consulta, responsavel_id, paciente_id, prontuario_id, 
--          motivo_triagem, diagnostico_cid10, prescricao_conduta, encaminhamento
-- ============================================================================

INSERT INTO consultas (data, hora, tipo_consulta, responsavel_id, paciente_id, prontuario_id, 
                      motivo_triagem, diagnostico_cid10, prescricao_conduta, encaminhamento) VALUES
('2024-01-15', '14:30:00', 'ROTINA', 1, 1, 1, 
 'Dor nas pernas apos queda na cozinha', 'M17.9 - Osteoartrite nao especificada', 
 'Conduta conservadora com fisioterapia e analgesicos suaves', 'Encaminhar para ortopedia e reabilitacao'),
('2024-03-10', '15:00:00', 'ROTINA', 1, 1, 1, 
 'Revisao de tratamento apos queda', '', 
 'Manter fisioterapia. Avaliar resposta ao tratamento.', ''),
('2024-06-20', '10:00:00', 'ROTINA', 1, 1, 1, 
 'Controle de saude pos-queda', '', 
 'Avaliacao clinica completa. Sem alteracoes significativas.', ''),
('2024-03-15', '16:00:00', 'ROTINA', 2, 2, 2, 
 'Revisao de rotina sem queixas', '', 
 'Exame fisico normal. Paciente assintomatica.', ''),
('2024-06-25', '11:30:00', 'ROTINA', 2, 2, 2, 
 'Controle anual de saude', '', 
 'Check-up completo realizado. Tudo dentro da normalidade.', ''),
('2024-01-20', '09:00:00', 'EMERGENCIAL', 1, 3, 3, 
 'Dor abdominal intensa com febre', 'K82.9 - Apendicite nao especificada', 
 'Admissao hospitalar necessaria. Antibioticoterapia iniciada.', 'Encaminhamento urgente para cirurgia geral'),
('2024-02-15', '14:00:00', 'ROTINA', 1, 3, 3, 
 'Controle pos-cirurgia de apendice', '', 
 'Recuperacao em andamento. Sem complicacoes.', '');

\echo '✓ Consultas inseridas';

-- ============================================================================
-- 5. VACINAS (Vacinacao dos pacientes)
-- Tabela: vacinas
-- Colunas: id, paciente_id, data_aplicacao, tipo_vacina, lote, local_aplicacao, responsavel_id
-- ============================================================================
INSERT INTO vacinas (paciente_id, data_aplicacao, tipo_vacina, lote, local_aplicacao, responsavel_id) VALUES
(1, '2024-05-10', 'Gripe 2024', 'LOTE-GRIPE-2024-A123', 'Braco direito', 1),
(1, '2024-05-10', 'Tetano/Difteria', 'LOTE-TD-2024-B456', 'Braco esquerdo', 1),
(2, '2024-04-15', 'Gripe 2024', 'LOTE-GRIPE-2024-C789', 'Braco direito', 2),
(3, '2024-06-01', 'Gripe 2024', 'LOTE-GRIPE-2024-D012', 'Braco direito', 1),
(4, '2024-05-20', 'Pneumococo', 'LOTE-PNEU-2024-E345', 'Braco esquerdo', 1);

\echo '✓ Vacinas inseridas';

-- ============================================================================
-- 6. EXAMES (Exames laboratoriais)
-- Tabela: exames
-- Colunas: id, paciente_id, data_solicitacao, tipo_exame, resultado, observacoes, responsavel_id
-- ============================================================================
INSERT INTO exames (paciente_id, data_solicitacao, tipo_exame, resultado, observacoes, responsavel_id) VALUES
(1, '2024-07-01', 'Hemograma Completo', 'Normal', 'Contagens dentro da faixa de referencia.', 1),
(3, '2024-06-15', 'Perfil Lipidico', 'Alto Colesterol (LDL: 180 mg/dL)', 'Recomenda dieta hipolipemiante e atividade fisica.', 1);

\echo '✓ Exames inseridos';

-- ============================================================================
-- 7. PRESCRICOES (Medicacoes prescritas)
-- Tabela: prescricoes
-- Colunas: id, consulta_id, paciente_id, nome_medicao, dosagem, frequencia, duracao_dia
-- ============================================================================
INSERT INTO prescricoes (consulta_id, paciente_id, nome_medicao, dosagem, frequencia, duracao_dia) VALUES
(1, 1, 'Paracetamol', '500mg', '3x ao dia por 7 dias', 7),
(6, 3, 'Ciprofloxacino', '500mg', '2x ao dia por 7 dias', 7),
(6, 3, 'Omeprazol', '20mg', '1x ao dia por 14 dias', 14);

\echo '✓ Prescricoes inseridas';

-- ============================================================================
-- 8. EVENTOS SENTINELA (Alertas de saude)
-- Tabela: eventos_sentinelas
-- Colunas: id, paciente_id, data_ocorrencia, tipo_evento, descricao_severidade, 
--          notificacao_enviada, responsavel_id
-- ============================================================================
INSERT INTO eventos_sentinelas (paciente_id, data_ocorrencia, tipo_evento, descricao_severidade, 
                               notificacao_enviada, responsavel_id) VALUES
(1, '2024-01-15', 'Queda', 'Moderada - Requer acompanhamento em 7 dias', true, 1),
(3, '2024-01-20', 'Emergencia Medica', 'Alta - Encaminhamento hospitalar realizado', true, 1);

\echo '✓ Eventos sentinela inseridos';

-- ============================================================================
-- RESUMO DA IMPORTACAO
-- ============================================================================
SELECT 
    (SELECT COUNT(*) FROM responsaveis_saude) AS "Responsaveis de Saude",
    (SELECT COUNT(*) FROM pacientes) AS "Pacientes",
    (SELECT COUNT(*) FROM prontuarios) AS "Prontuarios",
    (SELECT COUNT(*) FROM consultas) AS "Consultas Medicas",
    (SELECT COUNT(*) FROM vacinas) AS "Vacinas Aplicadas",
    (SELECT COUNT(*) FROM exames) AS "Exames Realizados",
    (SELECT COUNT(*) FROM prescricoes) AS "Medicacoes Prescritas",
    (SELECT COUNT(*) FROM eventos_sentinelas) AS "Eventos Sentinela";

\echo ''
\echo '========================================'
\echo 'MASSA DE DADOS IMPORTADA COM SUCESSO!'
\echo '========================================'
