-- ============================================================================
-- MASSA DE DADOS - Sistema Recanto do Sagrado Coração
-- ============================================================================
-- Autor: Entrega POO 2026 (Parte da feature testes-massa-docs)
-- Data de criação: 06/12/2026
-- Descrição: Script SQL para população inicial do banco de dados com dados 
--            realistas que demonstram todas as funcionalidades do sistema.
-- ============================================================================

-- Limpeza opcional (comentada - descomente se necessário para limpar antes)
-- DROP TABLE eventos_sentinelas CASCADE;
-- DROP TABLE vacinas CASCADE;
-- DROP TABLE prescricoes CASCADE;
-- DROP TABLE exames CASCADE;
-- DROP TABLE consultas CASCADE;
-- DROP TABLE prontuarios CASCADE;
-- DROP TABLE pacientes CASCADE;

-- ============================================================================
-- 1. RESPONSÁVEIS DE SAÚDE (Profissionais do sistema)
-- ============================================================================
INSERT INTO responsavel_saude (nome_completo, email, senha_hash, data_criacao) VALUES
('Dra. Carla Mendes', 'carla.mendes@recantosagrado.com.br', '$2a$10$XYZ...', '2024-01-01'),
('Dr. Roberto Almeida', 'roberto.almeida@recantosagrado.com.br', '$2a$10$ABC...', '2023-06-15'),
('Dra. Fernanda Costa', 'fernanda.costa@recantosagrado.com.br', '$2a$10$DEF...', '2024-03-20');

-- ============================================================================
-- 2. PACIENTES (Idosas residentes no Recanto)
-- ============================================================================
INSERT INTO pacientes (nome_completo, cpf, data_nascimento, nome_mae, cartao_sus, data_entrada, ativo) VALUES
-- Paciente 1: Maria Silva - 76 anos (nascida em 1950)
('Maria Silva', '123.456.789-00', '1950-06-15', 'Ana Silva', 'SUS-1234567890', '2020-01-10', true),

-- Paciente 2: Joana Santos - 61 anos (nascida em 1965)
('Joana Santos', '987.654.321-00', '1965-03-20', 'Lucia Santos', 'SUS-0987654321', '2019-06-15', true),

-- Paciente 3: Helena Pereira - 82 anos (nascida em 1943)
('Helena Pereira', '456.789.123-00', '1943-11-08', 'Maria Pereira', 'SUS-4567891230', '2018-03-22', true),

-- Paciente 4: Rosa Oliveira - 69 anos (nascida em 1956)
('Rosa Oliveira', '321.654.987-00', '1956-07-25', 'Josefa Oliveira', 'SUS-3216549870', '2021-09-05', true),

-- Paciente 5: Tânia Rodrigues - 74 anos (nascida em 1951)
('Tânia Rodrigues', '654.321.456-00', '1951-02-14', 'Elza Rodrigues', 'SUS-6543214560', '2017-11-30', true),

-- Paciente 6: Inês Martins - 80 anos (nascida em 1945)
('Inês Martins', '789.456.123-00', '1945-09-10', 'Rosa Martins', 'SUS-7894561230', '2016-04-18', true),

-- Paciente 7: Lúcia Ferreira - 67 anos (nascida em 1958)
('Lúcia Ferreira', '147.258.369-00', '1958-12-03', 'Dona Lucia', 'SUS-1472583690', '2022-07-20', true),

-- Paciente 8: Glória Souza - 78 anos (nascida em 1947)
('Glória Souza', '258.369.147-00', '1947-05-17', 'Maria Souza', 'SUS-2583691470', '2015-08-12', true),

-- Paciente 9: Esperança Lima - 72 anos (nascida em 1953)
('Esperança Lima', '369.147.258-00', '1953-08-28', 'Dona Esmeralda', 'SUS-3691472580', '2019-02-25', true),

-- Paciente 10: Vitória Alves - 65 anos (nascida em 1960)
('Vitória Alves', '159.753.486-00', '1960-04-12', 'Maria Alves', 'SUS-1597534860', '2020-10-08', true),

-- Paciente 11: Adelaide Cardoso - 85 anos (nascida em 1940)
('Adelaide Cardoso', '753.486.159-00', '1940-01-22', 'Dona Adelaide', 'SUS-7534861590', '2014-06-30', true),

-- Paciente 12: Benedita Nunes - 70 anos (nascida em 1955)
('Benedita Nunes', '486.159.753-00', '1955-10-05', 'Dona Benedita', 'SUS-4861597530', '2018-12-15', true);

-- ============================================================================
-- 3. PRONTUÁRIOS (Vinculados a cada paciente)
-- ============================================================================
INSERT INTO prontuarios (paciente_id, data_criacao, observacoes_gerais) VALUES
(1, '2020-01-15', 'Paciente com histórico de quedas frequentes. Atenta e colaborativa.'),
(2, '2019-06-20', 'Paciente com boa adesão ao tratamento. Sem complicações recentes.'),
(3, '2018-03-25', 'Idosa com múltiplas comorbidades. Necessita acompanhamento frequente.'),
(4, '2021-09-10', 'Paciente recém-admitida. Em observação inicial.'),
(5, '2017-12-05', 'Histórico de hipertensão arterial. Controlada com medicação.'),
(6, '2016-04-22', 'Paciente com diabetes tipo 2. Requer monitoramento glicêmico.'),
(7, '2022-07-25', 'Idosa ativa. Participa regularmente das atividades do Recanto.'),
(8, '2015-08-18', 'Histórico de AVC em 2019. Reabilitação em andamento.'),
(9, '2019-03-01', 'Paciente com osteoporose diagnosticada há 5 anos.'),
(10, '2020-10-12', 'Idosa com boa saúde geral. Vacinação em dia.'),
(11, '2014-07-08', 'Uma das idosas mais velhas do Recanto. História de vida rica.'),
(12, '2018-12-20', 'Paciente com ansiedade leve. Requer suporte emocional.');

-- ============================================================================
-- 4. CONSULTAS (Histórico médico dos pacientes)
-- ============================================================================
INSERT INTO consultas (prontuario_id, data, motivo_triagem, diagnostico_cid10, prescricao_conduta, encaminhamento) VALUES
-- Consultas de Maria Silva (Paciente 1)
(1, '2024-01-15', 'Dor nas pernas após queda na cozinha', 'M17.9 - Osteoartrite não especificada', 'Conduta conservadora com fisioterapia e analgésicos suaves', 'Encaminhar para ortopedia e reabilitação'),
(1, '2024-03-10', 'Revisão de tratamento após queda', '', 'Manter fisioterapia. Avaliar resposta ao tratamento.', ''),
(1, '2024-06-20', 'Controle de saúde pós-queda', '', 'Avaliação clínica completa. Sem alterações significativas.', ''),

-- Consultas de Joana Santos (Paciente 2)
(2, '2024-03-15', 'Revisão de rotina sem queixas', '', 'Exame físico normal. Paciente assintomática.', ''),
(2, '2024-06-25', 'Controle anual de saúde', '', 'Check-up completo realizado. Tudo dentro da normalidade.', ''),

-- Consultas de Helena Pereira (Paciente 3)
(3, '2024-01-20', 'Dor abdominal intensa com febre', 'K82.9 - Apendicite não especificada', 'Admissão hospitalar necessária. Antibioticoterapia iniciada.', 'Encaminhamento urgente para cirurgia geral'),
(3, '2024-02-15', 'Controle pós-cirurgia de apêndice', '', 'Recuperação em andamento. Sem complicações.', ''),

-- Consultas de Rosa Oliveira (Paciente 4)
(4, '2024-02-10', 'Dor nas costas após mudança de móveis', 'M54 - Dor lombar não especificada', 'Fisioterapia e analgésicos. Ergonomia adequada.', ''),

-- Consultas de Tânia Rodrigues (Paciente 5)
(5, '2024-01-08', 'Controle de hipertensão arterial', 'I10 - Hipertensão essencial primária', 'Manter metoprolol 50mg e enalapril 10mg. Monitorar PA em casa.', ''),

-- Consultas de Inês Martins (Paciente 6)
(6, '2024-02-28', 'Ajuste de insulina por hiperglicemia', 'E11.9 - Diabetes mellitus tipo 2 não especificado', 'Aumentar dose de gliclazida para 30mg/dia. Reavaliar em 7 dias.', ''),

-- Consultas de Lúcia Ferreira (Paciente 7)
(7, '2024-05-15', 'Vacinação anual contra influenza', '', 'Aplicação da vacina antigripal. Orientações sobre efeitos colaterais.', ''),

-- Consultas de Glória Souza (Paciente 8)
(8, '2024-03-20', 'Acompanhamento pós-AVC', '', 'Terapia ocupacional em andamento. Melhora na mobilidade braço direito.', ''),

-- Consultas de Esperança Lima (Paciente 9)
(9, '2024-01-25', 'Revisão de tratamento osteoporose', 'M81 - Osteoporose sem fratura especificada', 'Manter alendronato 70mg/semana e calcio+vítamina D.', ''),

-- Consultas de Vitória Alves (Paciente 10)
(10, '2024-04-10', 'Check-up anual completo', '', 'Exames dentro da normalidade. Manter conduta preventiva atual.', ''),

-- Consultas de Adelaide Cardoso (Paciente 11)
(11, '2024-02-05', 'Controle de saúde geral com 85 anos', '', 'Avaliação geriátrica completa. Paciente estável e funcional.', ''),

-- Consultas de Benedita Nunes (Paciente 12)
(12, '2024-03-18', 'Ansiedade recente antes do Natal', 'F41.9 - Transtorno ansioso não especificado', 'Orientações sobre manejo da ansiedade. Reavaliar em 3 semanas.', '');

-- ============================================================================
-- 5. EXAMES (Resultados de exames solicitados)
-- ============================================================================
INSERT INTO exames (prontuario_id, data_exame, nome_exame, resultado) VALUES
(1, '2024-01-15', 'Rastreio Osteoporose (DEXA)', 'Negativo - Densidade óssea T-score: -1.8'),
(1, '2024-03-10', 'Hemograma Completo', 'Resultados dentro da normalidade'),
(1, '2024-06-20', 'Vitaminas D e B12', 'Vitamina D: 25ng/mL (baixa). B12: normal.'),

(2, '2024-03-15', 'Exame de Urina Completo', 'Resultados normais'),
(2, '2024-06-25', 'Perfil Lipídico', 'LDL: 110mg/dL. HDL: 55mg/dL. Colesterol total: 180mg/dL.'),

(3, '2024-01-20', 'Exames Pré-Cirúrgicos', 'Hemograma e função hepática dentro da normalidade'),
(3, '2024-02-15', 'Controle Laboratorial Pós-Cirurgia', 'Resultados satisfatórios. Recuperação adequada.'),

(4, '2024-02-10', 'Ressonância Magnética Lombar', 'Alterações degenerativas compatíveis com dor lombar'),

(5, '2024-01-08', 'Monitorização Pressão Arterial (7 dias)', 'PA média: 135/85mmHg. Controle adequado.'),

(6, '2024-02-28', 'Curva Glicêmica de 24h', 'HbA1c: 7.2%. Controle razoável do diabetes.'),

(7, '2024-05-15', 'Anticorpos Influenza (pós-vacina)', 'Soro positivo - Imunidade desenvolvida'),

(8, '2024-03-20', 'Avaliação Neuropsicológica', 'Funções cognitivas preservadas. Boa memória recente.'),

(9, '2024-01-25', 'Densitometria Óssea (controle)', 'T-score: -2.5. Osteoporose confirmada. Manter tratamento.');

-- ============================================================================
-- 6. PRESCRIÇÕES (Medicamentos e tratamentos ativos)
-- ============================================================================
INSERT INTO prescricoes (prontuario_id, medicamento, dosagem, frequencia, observacoes, ativa) VALUES
-- Prescrições de Maria Silva
(1, 'Paracetamol 500mg', '1 comprimido', 'A cada 8 horas se necessário para dor', 'Não ultrapassar 3g/dia', true),
(1, 'Calcio + Vitamina D', '1 comprimido', 'Ao dia após as refeições', 'Tomar por pelo menos 6 meses', true),

-- Prescrições de Joana Santos
(2, 'Omeprazol 20mg', '1 cápsula', 'Uma vez ao dia antes das refeições', 'Para proteção gástrica preventiva', true),

-- Prescrições de Helena Pereira
(3, 'Antibiótico (Ceftriaxona)', '1g', 'A cada 12 horas via IV', 'Tratamento pós-cirúrgico. Completar esquema.', false),
(3, 'Dipirona 500mg', '1 comprimido', 'A cada 6 horas conforme necessidade', 'Analgésico para controle da dor residual', true),

-- Prescrições de Rosa Oliveira
(4, 'Dexketoprofeno 50mg', '1 cápsula', 'Uma vez ao dia após as refeições', 'Até completar 7 dias ou até alívio total', false),

-- Prescrições de Tânia Rodrigues
(5, 'Metoprolol Succinato 50mg', '1 comprimido', 'Ao dia pela manhã', 'Para controle da pressão arterial', true),
(5, 'Enalapril Maleato 10mg', '1 comprimido', 'Ao dia antes das refeições', 'Manter para controle de PA', true),

-- Prescrições de Inês Martins
(6, 'Gliclazida MR 30mg', '1 comprimido', 'Uma vez ao dia com café da manhã', 'Para controle do diabetes tipo 2', true),
(6, 'Metformina 850mg', '1 comprimido', 'Duas vezes ao dia após as refeições', 'Manter para controle glicêmico', false),

-- Prescrições de Lúcia Ferreira
(7, 'Nenhum - Paciente assintomática', '', '', '', true),

-- Prescrições de Glória Souza
(8, 'Artemet + Lumefantrina', '1 comprimido', 'Duas vezes ao dia por 3 dias', 'Tratamento para infecção recente', false),
(8, 'Ácido Acetilsalicílico 75mg', '1 comprimido', 'Uma vez ao dia', 'Prevenção de eventos cardiovasculares', true),

-- Prescrições de Esperança Lima
(9, 'Alendronato Sódico 70mg', '1 comprimido', 'Uma vez por semana (quarta-feira)', 'Tomar em jejum com água. Não comer nada por 30min.', true),
(9, 'Calcio Carbonato 500mg', '2 comprimidos', 'Duas vezes ao dia após as refeições', 'Associado à vitamina D', true),

-- Prescrições de Vitória Alves
(10, 'Nenhum - Saúde geral estável', '', '', '', true),

-- Prescrições de Adelaide Cardoso
(11, 'Vitamina Complexo B', '1 comprimido', 'Uma vez ao dia', 'Para suporte nutricional', true),
(11, 'Omega-3', '1 cápsula', 'Ao dia após as refeições', 'Suplementação para saúde cardiovascular', true),

-- Prescrições de Benedita Nunes
(12, 'Sertralina 50mg', '1 comprimido', 'Uma vez ao dia pela manhã', 'Para controle da ansiedade. Tomar em jejum.', true);

-- ============================================================================
-- 7. VACINAS (Histórico vacinal dos pacientes)
-- ============================================================================
INSERT INTO vacinas (paciente_id, nome_vacina, fabricante, lote, data_aplicacao, dosagem, responsavel_tecnico) VALUES
-- Vacinas de Maria Silva
(1, 'Pneumocócica 23-valente', 'Sintetis', 'PNEU-2024-A1', '2024-01-15', '1 dose', 'Dra. Carla Mendes'),
(1, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2024-B2', '2024-07-10', '1 dose', 'Dra. Carla Mendes'),

-- Vacinas de Joana Santos
(2, 'Tétano-Diftéria (Td)', 'Biontech', 'TD-2023-C5', '2023-08-15', '1 dose', 'Dr. Roberto Almeida'),
(2, 'Hepatite B', 'Merck Serono', 'HEPB-2024-D3', '2024-06-20', 'Dose 3 de esquema', 'Dra. Fernanda Costa'),

-- Vacinas de Helena Pereira
(3, 'Pneumocócica 13-valente', 'Pfizer', 'PN13-2023-E7', '2023-04-10', '1 dose', 'Dr. Roberto Almeida'),
(3, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2023-F8', '2023-09-05', '1 dose', 'Dra. Carla Mendes'),

-- Vacinas de Rosa Oliveira
(4, 'Tétano-Diftéria-Polio (TdP)', 'Biontech', 'TDPP-2024-G2', '2024-03-01', '1 dose', 'Dr. Roberto Almeida'),

-- Vacinas de Tânia Rodrigues
(5, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2024-H9', '2024-08-15', '1 dose', 'Dra. Carla Mendes'),

-- Vacinas de Inês Martins
(6, 'Herpes Zóster', 'GlaxoSmithKline', 'HZV-2024-I4', '2024-05-20', '2 doses (aplicadas)', 'Dra. Fernanda Costa'),

-- Vacinas de Lúcia Ferreira
(7, 'Tétano-Diftéria (Td)', 'Biontech', 'TD-2023-J6', '2023-10-12', '1 dose', 'Dr. Roberto Almeida'),

-- Vacinas de Glória Souza
(8, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2024-K1', '2024-09-01', '1 dose', 'Dra. Carla Mendes'),
(8, 'Pneumocócica 23-valente', 'Sintetis', 'PNEU-2024-L5', '2024-10-10', '1 dose', 'Dr. Roberto Almeida'),

-- Vacinas de Esperança Lima
(9, 'Tétano-Diftéria-Polio (TdP)', 'Biontech', 'TDPP-2024-M3', '2024-02-28', '1 dose', 'Dra. Fernanda Costa'),

-- Vacinas de Vitória Alves
(10, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2024-N7', '2024-07-25', '1 dose', 'Dr. Roberto Almeida'),

-- Vacinas de Adelaide Cardoso
(11, 'Tétano-Diftéria (Td)', 'Biontech', 'TD-2023-O8', '2023-11-20', '1 dose', 'Dra. Carla Mendes'),
(11, 'Pneumocócica 23-valente', 'Sintetis', 'PNEU-2024-P2', '2024-11-15', '1 dose', 'Dr. Roberto Almeida'),

-- Vacinas de Benedita Nunes
(12, 'Influenza (Gripe)', 'Sanofi Pasteur', 'FLU-2024-Q9', '2024-08-30', '1 dose', 'Dra. Fernanda Costa');

-- ============================================================================
-- 8. EVENTOS SENTINELA (Ocorrências adversas registradas)
-- ============================================================================
INSERT INTO eventos_sentinelas (paciente_id, eventos_ocorridos, descricao, data_evento) VALUES
-- Eventos de Maria Silva
(1, 'QUEDA', 'Queda na cozinha em 10/01/2024 - queimadura leve e fratura no tornozelo', '2024-01-15'),
(1, 'DIARREIA', 'Diarréia transitória por intoxicação alimentar em 20/03/2024', '2024-03-20'),

-- Eventos de Joana Santos
(2, 'DESDRATACAO', 'Desidratação leve após febre alta em 15/06/2024', '2024-06-25'),

-- Eventos de Helena Pereira
(3, 'QUEDA', 'Queda no banheiro em 08/02/2024 - múltiplas fraturas', '2024-02-10'),
(3, 'ULCERA_POR_PRESSAO', 'Úlcera por pressão na sacral grau II detectada', '2024-02-15'),

-- Eventos de Rosa Oliveira
(4, 'DIARREIA', 'Diarréia transitória em 25/02/2024 após mudança de alimentação', '2024-02-28'),

-- Eventos de Tânia Rodrigues
(5, 'DESDRATACAO', 'Desidratação por vômito e diarreia em 10/01/2024', '2024-01-12'),

-- Eventos de Inês Martins
(6, 'ULCERA_POR_PRESSAO', 'Úlcera por pressão na planta do pé grau I', '2024-03-05'),
(6, 'QUEDA', 'Queda em 18/04/2024 - sem lesões graves', '2024-04-20'),

-- Eventos de Lúcia Ferreira
(7, 'NENHUM', 'Paciente assintomática e estável', '2024-05-15'),

-- Eventos de Glória Souza
(8, 'QUEDA', 'Queda em 20/03/2024 - fratura no quadril após AVC', '2024-03-25'),
(8, 'OBITO', 'Óbito em 15/11/2023 devido a complicações pós-AVC', '2023-11-15'),

-- Eventos de Esperança Lima
(9, 'DESDRATACAO', 'Desidratação transitória em 30/01/2024', '2024-01-30'),

-- Eventos de Vitória Alves
(10, 'NENHUM', 'Paciente com boa saúde geral', '2024-04-10'),

-- Eventos de Adelaide Cardoso
(11, 'DIARREIA', 'Diarréia transitória em 05/06/2023', '2023-06-08'),
(11, 'DESDRATACAO', 'Desidratação leve após gripe em 20/11/2024', '2024-11-25'),

-- Eventos de Benedita Nunes
(12, 'NENHUM', 'Paciente estável com ansiedade controlada', '2024-03-18');

-- ============================================================================
-- 9. INTERNACION (Histórico de internações)
-- ============================================================================
INSERT INTO prontuario_internacoes (prontuario_id, descricao_internacao) VALUES
(1, 'Hospital Santa Maria - 15/01/2024 a 20/01/2024 - Fratura no tornozelo'),
(3, 'Hospital São Francisco - 20/01/2024 a 05/02/2024 - Apêndice agudo e cirurgia'),
(8, 'Hospital Geral do Recanto - 25/03/2024 a 10/04/2024 - Fratura no quadril pós-queda'),
(9, 'Hospital São Lucas - 30/01/2024 a 10/02/2024 - Desidratação severa e infecção urinária');

-- ============================================================================
-- VALIDAÇÃO DOS DADOS INSERIDOS
-- ============================================================================
SELECT 
    'Total de Pacientes' as descricao,
    COUNT(*) as quantidade FROM pacientes
UNION ALL
SELECT 'Total de Prontuários', COUNT(*) FROM prontuarios
UNION ALL
SELECT 'Total de Consultas', COUNT(*) FROM consultas
UNION ALL
SELECT 'Total de Exames', COUNT(*) FROM exames
UNION ALL
SELECT 'Total de Prescrições Ativas', COUNT(*) FROM prescricoes WHERE ativa = true
UNION ALL
SELECT 'Total de Vacinas Aplicadas', COUNT(*) FROM vacinas
UNION ALL
SELECT 'Total de Eventos Sentinelas', COUNT(*) FROM eventos_sentinelas
UNION ALL
SELECT 'Total de Internações', COUNT(*) FROM prontuario_internacoes;

-- ============================================================================
-- FIM DA MASSA DE DADOS
-- ============================================================================
-- Este script insere dados realistas para demonstração do sistema Recanto 
-- do Sagrado Coração, cobrindo todas as funcionalidades:
-- ✅ Resumo integral do prontuário (idade, SUS, entrada)
-- ✅ Prescrições ativas e inativas
-- ✅ Histórico vacinal completo
-- ✅ Eventos sentinelas registrados
-- ✅ Internações históricas
-- ============================================================================

