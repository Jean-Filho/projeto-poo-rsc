-- =====================================================================
-- Massa de dados de exemplo - Sistema Interno Recanto do Sagrado Coração
-- Autor: Rafael Amaral (ajustado ao modelo de dados atual pela equipe)
--
-- Pré-requisitos:
--   1. Executar a aplicação pelo menos uma vez: o Hibernate cria as tabelas
--      e a carga inicial (DatabaseConfig) cria os profissionais de saúde.
--   2. Banco base_estudos, schema bd_rsc_poo.
--
-- Execução:
--   psql -U postgres -d base_estudos -f scripts/massa-dados.sql
--   (ou abrir no Query Tool do pgAdmin, conectado ao base_estudos, e executar)
--
-- O script pode ser executado mais de uma vez: se os dados já existirem,
-- nada é inserido de novo.
-- =====================================================================

SET search_path TO bd_rsc_poo;

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pacientes WHERE cpf = '90000000001') THEN
        RAISE NOTICE 'A massa de dados já foi carregada. Nada foi inserido.';
        RETURN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM responsaveis_saude WHERE email = 'jose.medico@recanto.org') THEN
        RAISE EXCEPTION 'Execute a aplicação uma vez antes deste script (faltam os profissionais da carga inicial).';
    END IF;

    INSERT INTO pacientes (nome_completo, cpf, data_nascimento, nome_mae, cartao_sus, data_entrada, ativo) VALUES
        ('Maria das Graças Oliveira',    '90000000001', '1938-03-12', 'Ana Oliveira',      '700000000000001', '2021-02-10', true),
        ('Francisca Alves de Sousa',     '90000000002', '1942-07-25', 'Joana Alves',       '700000000000002', '2022-05-03', true),
        ('Raimunda Pereira Lima',        '90000000003', '1935-11-02', 'Teresa Pereira',    '700000000000003', '2020-09-18', true),
        ('Antônia Costa Ribeiro',        '90000000004', '1945-01-30', 'Luzia Costa',       '700000000000004', '2023-03-22', true),
        ('Josefa Martins Cavalcante',    '90000000005', '1940-06-14', 'Rita Martins',      '700000000000005', '2024-08-01', true),
        ('Terezinha Gomes Barros',       '90000000006', '1933-12-08', 'Helena Gomes',      '700000000000006', '2019-04-11', false);

    INSERT INTO prontuarios (paciente_id, data_criacao, observacoes_gerais)
    SELECT p.id, d.data_criacao::date, d.observacoes
    FROM (VALUES
        ('90000000001', '2021-02-10', 'Hipertensa e diabética tipo 2. Usa andador.'),
        ('90000000002', '2022-05-03', 'Alzheimer em estágio inicial. Supervisão nas refeições.'),
        ('90000000003', '2020-09-18', 'Cardiopata. Dieta hipossódica.'),
        ('90000000004', '2023-03-22', 'Osteoporose. Risco de queda elevado.'),
        ('90000000005', '2024-08-01', 'Lúcida e independente para atividades básicas.'),
        ('90000000006', '2019-04-11', 'Transferida para outra instituição em 2026.')
    ) AS d(cpf, data_criacao, observacoes)
    JOIN pacientes p ON p.cpf = d.cpf;

    INSERT INTO prontuario_internacoes (prontuario_id, descricao_internacao)
    SELECT pr.id, d.descricao
    FROM (VALUES
        ('90000000001', 'Internação por pneumonia - Hospital Geral de Fortaleza - 03/2025'),
        ('90000000003', 'Internação por insuficiência cardíaca - Hospital do Coração - 08/2024'),
        ('90000000004', 'Fratura de fêmur após queda - Instituto Dr. José Frota - 11/2025')
    ) AS d(cpf, descricao)
    JOIN pacientes p ON p.cpf = d.cpf
    JOIN prontuarios pr ON pr.paciente_id = p.id;

    INSERT INTO prescricoes (prontuario_id, medicamento, dosagem, instrucoes, data_prescricao, ativa)
    SELECT pr.id, d.medicamento, d.dosagem, d.instrucoes, d.data_prescricao::date, d.ativa
    FROM (VALUES
        ('90000000001', 'Losartana',   '50 mg',  '1 comprimido pela manhã',            '2026-01-10', true),
        ('90000000001', 'Metformina',  '850 mg', '1 comprimido após almoço e jantar',  '2026-01-10', true),
        ('90000000001', 'Amoxicilina', '500 mg', '8/8h por 7 dias (tratamento encerrado)', '2025-03-05', false),
        ('90000000002', 'Donepezila',  '10 mg',  '1 comprimido à noite',               '2025-06-15', true),
        ('90000000003', 'Furosemida',  '40 mg',  '1 comprimido pela manhã',            '2025-09-01', true),
        ('90000000003', 'AAS',         '100 mg', '1 comprimido após almoço',           '2025-09-01', true),
        ('90000000004', 'Alendronato', '70 mg',  '1 comprimido por semana, em jejum',  '2026-02-20', true),
        ('90000000005', 'Vitamina D',  '2000 UI','1 cápsula ao dia',                   '2026-05-02', true)
    ) AS d(cpf, medicamento, dosagem, instrucoes, data_prescricao, ativa)
    JOIN pacientes p ON p.cpf = d.cpf
    JOIN prontuarios pr ON pr.paciente_id = p.id;

    INSERT INTO exames (prontuario_id, nome_exame, data_exame, resultado)
    SELECT pr.id, d.nome_exame, d.data_exame::date, d.resultado
    FROM (VALUES
        ('90000000001', 'Hemoglobina glicada', '2026-10-05', '7,2%'),
        ('90000000001', 'Hemograma completo',  '2026-10-05', 'Sem alterações'),
        ('90000000003', 'Ecocardiograma',      '2026-08-20', 'Fração de ejeção 45%'),
        ('90000000004', 'Densitometria óssea', '2026-02-15', 'Osteoporose em colo de fêmur')
    ) AS d(cpf, nome_exame, data_exame, resultado)
    JOIN pacientes p ON p.cpf = d.cpf
    JOIN prontuarios pr ON pr.paciente_id = p.id;

    INSERT INTO vacinas (paciente_id, nome_vacina, fabricante, lote, data_aplicacao, dosagem, responsavel_aplicacao)
    SELECT p.id, d.nome_vacina, d.fabricante, d.lote, d.data_aplicacao::date, d.dosagem, d.responsavel
    FROM (VALUES
        ('90000000001', 'Gripe',      'Butantan',  'FLU26A01', '2026-04-15', '0,5 mL', 'Alisson'),
        ('90000000002', 'Gripe',      'Butantan',  'FLU26A01', '2026-04-15', '0,5 mL', 'Alisson'),
        ('90000000003', 'Gripe',      'Butantan',  'FLU26A01', '2026-04-16', '0,5 mL', 'Esdras'),
        ('90000000004', 'Gripe',      'Butantan',  'FLU26A02', '2026-04-16', '0,5 mL', 'Esdras'),
        ('90000000001', 'COVID-19',   'Pfizer',    'CV26B10',  '2026-03-02', '0,3 mL', 'Alisson'),
        ('90000000003', 'COVID-19',   'Pfizer',    'CV26B10',  '2026-03-02', '0,3 mL', 'Alisson'),
        ('90000000005', 'COVID-19',   'Pfizer',    'CV26B11',  '2026-03-03', '0,3 mL', 'Esdras'),
        ('90000000002', 'Pneumocócica 23', 'MSD',  'PN23C05',  '2025-11-20', '0,5 mL', 'Alisson'),
        ('90000000005', 'Hepatite B', 'Butantan',  'HB25D07',  '2025-08-12', '1 mL',   'Esdras')
    ) AS d(cpf, nome_vacina, fabricante, lote, data_aplicacao, dosagem, responsavel)
    JOIN pacientes p ON p.cpf = d.cpf;

    INSERT INTO eventos_sentinelas (paciente_id, eventos_ocorridos, descricao, data_evento)
    SELECT p.id, d.evento, d.descricao, d.data_evento::date
    FROM (VALUES
        ('90000000004', 'QUEDAS',             'Queda ao levantar da cama durante a madrugada', '2026-11-03'),
        ('90000000004', 'QUEDAS',             'Queda no banheiro, sem fratura',                '2026-12-01'),
        ('90000000002', 'DESIDRATACAO',       'Baixa ingestão de líquidos por 2 dias',         '2026-11-18'),
        ('90000000003', 'PRESSAO_ARTERIAL',   'Pico hipertensivo (180x110 mmHg)',              '2026-11-25'),
        ('90000000001', 'GLICEMIA',           'Glicemia capilar de 280 mg/dL após o jantar',   '2026-12-02'),
        ('90000000003', 'ULCERA_POR_PRESSAO', 'Lesão grau 1 em região sacral',                 '2026-10-14')
    ) AS d(cpf, evento, descricao, data_evento)
    JOIN pacientes p ON p.cpf = d.cpf;

    INSERT INTO consultas (data, hora, tipo_consulta, responsavel_id, paciente_id, prontuario_id,
                           motivo_consulta, diagnostico, codigo_cid, anotacoes_medico, encaminhamento)
    SELECT d.data::date, d.hora::time, d.tipo, r.id, p.id, pr.id,
           d.motivo, d.diagnostico, d.cid, d.anotacoes, d.encaminhamento
    FROM (VALUES
        ('90000000001', 'jose.medico@recanto.org', '2026-11-10', '09:00', 'ROTINA',
         'Acompanhamento da diabetes', 'Diabetes mellitus tipo 2 controlada', 'E11', 'Manter metformina e dieta', NULL),
        ('90000000003', 'jose.medico@recanto.org', '2026-11-26', '10:30', 'EMERGENCIAL',
         'Pico hipertensivo', 'Hipertensão essencial', 'I10', 'Ajuste de anti-hipertensivo', 'Cardiologia'),
        ('90000000004', 'vini.fisio@recanto.org',  '2026-12-02', '14:00', 'ESPECIALIZADA',
         'Reabilitação após quedas', NULL, NULL, NULL, NULL),
        ('90000000002', 'jose.medico@recanto.org', '2026-12-15', '08:30', 'ROTINA',
         'Avaliação cognitiva', NULL, NULL, NULL, NULL)
    ) AS d(cpf, email, data, hora, tipo, motivo, diagnostico, cid, anotacoes, encaminhamento)
    JOIN pacientes p ON p.cpf = d.cpf
    JOIN prontuarios pr ON pr.paciente_id = p.id
    JOIN responsaveis_saude r ON r.email = d.email;

    RAISE NOTICE 'Massa de dados carregada com sucesso.';
END $$;

SELECT 'Residentes' AS tabela, COUNT(*) AS total FROM pacientes
UNION ALL SELECT 'Prontuários', COUNT(*) FROM prontuarios
UNION ALL SELECT 'Prescrições', COUNT(*) FROM prescricoes
UNION ALL SELECT 'Exames', COUNT(*) FROM exames
UNION ALL SELECT 'Vacinas', COUNT(*) FROM vacinas
UNION ALL SELECT 'Eventos sentinela', COUNT(*) FROM eventos_sentinelas
UNION ALL SELECT 'Consultas', COUNT(*) FROM consultas
UNION ALL SELECT 'Internações', COUNT(*) FROM prontuario_internacoes;
