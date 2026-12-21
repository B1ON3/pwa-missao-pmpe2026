-- =============================================================================
-- Missão PMPE 2026 — Seed: Legislação Obrigatória PE 2026
-- =============================================================================
-- Disciplina ....: Legislação Obrigatória PE 2026
-- Banca / foco ..: Instituto AOCP (Pós-Edital PMPE)
-- Módulos .......: Lei Maria da Penha (Lei nº 11.340/2006) [ALTA]
--                  Estatuto da Criança e do Adolescente (Lei nº 8.069/1990) [ALTA]
--                  Estatuto da Juventude (Lei nº 12.852/2013) [MÉDIA]
-- Conteúdo ......: 14 flashcards + 6 questões (com gabarito e comentário)
--
-- Tabelas usadas (schema public): materias, questoes, flashcards
--   - questoes.alternativas é jsonb: [{ "letra": "A", "texto": "..." }, ...]
--   - questoes.unidade_id / flashcards.unidade_id ficam NULL (o app não usa
--     jornada_unidades); o módulo do edital vai em questoes.assunto.
--   - banca = 'Instituto AOCP'
--   - flashcards.autor_id = NULL (conteúdo do time)
--
-- Idempotência (pode rodar quantas vezes quiser):
--   - matéria: reaproveita a existente por slug ou nome; só insere se não houver
--   - questões: não insere se já existir questão com o mesmo enunciado
--   - flashcards: não insere se já existir flashcard com a mesma frente
--   - IDs são UUID fixos; se preferir que o banco gere, troque o literal por
--     gen_random_uuid() (o script continua funcionando).
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_legislacao_obrigatoria_pe_2026.sql
--
-- Não requer migration se as tabelas materias, questoes e flashcards já
-- existirem conforme o README (colunas listadas acima).
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 1) Matéria
-- -----------------------------------------------------------------------------
INSERT INTO public.materias (id, nome, slug, cor, peso, ordem)
SELECT
  'd577cddc-7200-4fe8-8006-3e2824ef657b',
  'Legislação Obrigatória PE 2026',
  'legislacao-obrigatoria-pe-2026',
  '#f43f5e',
  2,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'legislacao-obrigatoria-pe-2026'
     OR nome = 'Legislação Obrigatória PE 2026'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Lei Maria da Penha (Lei nº 11.340/2006) [ALTA] — questões

-- Q01 (lmp_11340) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4ddcdee1-361c-49d3-ab05-f62ec578dd0e',
  m.id,
  NULL,
  'Lei Maria da Penha (Lei nº 11.340/2006)',
  'Nos termos da Lei Maria da Penha, a conduta que visa controlar as ações, comportamentos, crenças e decisões da mulher, mediante ameaça e constrangimento, é definida como violência:',
  '[
      {"letra": "A", "texto": "patrimonial."},
      {"letra": "B", "texto": "emocional."},
      {"letra": "C", "texto": "psicológica."},
      {"letra": "D", "texto": "física."}
    ]'::jsonb,
  'C',
  'Art. 7º, II: A violência psicológica é entendida como qualquer conduta que cause dano emocional e diminuição da autoestima ou que vise degradar ou controlar ações, comportamentos, crenças e decisões, mediante ameaça, constrangimento, humilhação, manipulação, isolamento, vigilância constante, etc.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Nos termos da Lei Maria da Penha, a conduta que visa controlar as ações, comportamentos, crenças e decisões da mulher, mediante ameaça e constrangimento, é definida como violência:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- Q02 (lmp_11340) — gabarito D — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '2aeb56d3-f337-4d3f-b005-a578ce1863ed',
  m.id,
  NULL,
  'Lei Maria da Penha (Lei nº 11.340/2006)',
  'Sobre as providências da autoridade policial ao tomar conhecimento de violência doméstica, analise: I. Obrigatoriamente acompanhar a ofendida para retirada de pertences. II. Garantir proteção policial, comunicando ao MP e ao Judiciário. III. Fornecer transporte para abrigo/local seguro quando houver risco de vida. IV. Encaminhar ao hospital/posto e ao IML. Estão corretos:',
  '[
      {"letra": "A", "texto": "Somente I e II."},
      {"letra": "B", "texto": "Somente I e III."},
      {"letra": "C", "texto": "Somente I, III e IV."},
      {"letra": "D", "texto": "Somente II, III e IV."},
      {"letra": "E", "texto": "Todos os itens."}
    ]'::jsonb,
  'D',
  'O erro do item I está na palavra ''obrigatoriamente''. Conforme o Art. 11, IV, a autoridade deve acompanhar a ofendida SE NECESSÁRIO.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre as providências da autoridade policial ao tomar conhecimento de violência doméstica, analise: I. Obrigatoriamente acompanhar a ofendida para retirada de pertences. II. Garantir proteção policial, comunicando ao MP e ao Judiciário. III. Fornecer transporte para abrigo/local seguro quando houver risco de vida. IV. Encaminhar ao hospital/posto e ao IML. Estão corretos:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- >>> Estatuto da Criança e do Adolescente (Lei nº 8.069/1990) [ALTA] — questões

-- Q03 (eca_8069) — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '05027fd4-4284-4d58-a93f-cdf624a73789',
  m.id,
  NULL,
  'Estatuto da Criança e do Adolescente (Lei nº 8.069/1990)',
  'Pelo ECA, a inviolabilidade da integridade física, psíquica e moral da criança e do adolescente, abrangendo a preservação da imagem, da identidade, da autonomia, dos valores, ideias e crenças, dos espaços e objetos pessoais, caracteriza:',
  '[
      {"letra": "A", "texto": "Direito ao respeito."},
      {"letra": "B", "texto": "Garantia de segurança."},
      {"letra": "C", "texto": "Garantia de proteção."},
      {"letra": "D", "texto": "Direito à liberdade."},
      {"letra": "E", "texto": "Garantia de prioridade."}
    ]'::jsonb,
  'A',
  'Literalidade do Art. 17 do ECA: O direito ao respeito consiste na inviolabilidade da integridade física, psíquica e moral...',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Pelo ECA, a inviolabilidade da integridade física, psíquica e moral da criança e do adolescente, abrangendo a preservação da imagem, da identidade, da autonomia, dos valores, ideias e crenças, dos espaços e objetos pessoais, caracteriza:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- Q04 (eca_8069) — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1fbacbe5-ce53-4995-bb7a-6c7054a3ac13',
  m.id,
  NULL,
  'Estatuto da Criança e do Adolescente (Lei nº 8.069/1990)',
  'O art. 137 do ECA determina que as decisões do Conselho Tutelar, a pedido de quem tenha legítimo interesse, somente poderão ser revistas:',
  '[
      {"letra": "A", "texto": "pelo Procurador de Justiça."},
      {"letra": "B", "texto": "pela Defensoria Pública."},
      {"letra": "C", "texto": "pelo Ministério Público do Trabalho."},
      {"letra": "D", "texto": "pela Autoridade Judiciária."},
      {"letra": "E", "texto": "pelo Conselho Administrativo Municipal."}
    ]'::jsonb,
  'D',
  'Art. 137: As decisões do Conselho Tutelar somente poderão ser revistas pela autoridade judiciária a pedido de quem tenha legítimo interesse.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O art. 137 do ECA determina que as decisões do Conselho Tutelar, a pedido de quem tenha legítimo interesse, somente poderão ser revistas:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- >>> Estatuto da Juventude (Lei nº 12.852/2013) [MÉDIA] — questões

-- Q05 (juventude_12852) — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '804220b5-83b4-4e05-b2d7-5685ad965643',
  m.id,
  NULL,
  'Estatuto da Juventude (Lei nº 12.852/2013)',
  'Os Conselhos de Juventude previstos na Lei nº 12.852/2013:',
  '[
      {"letra": "A", "texto": "possuem natureza jurisdicional e competência para impor sanções penais em defesa dos jovens."},
      {"letra": "B", "texto": "possuem caráter temporário e subordinam-se funcionalmente ao Ministério Público."},
      {"letra": "C", "texto": "não podem expedir notificações nem solicitar informações às autoridades públicas."},
      {"letra": "D", "texto": "são órgãos permanentes e autônomos, não jurisdicionais, devendo sua composição observar participação da sociedade civil mediante critério, no mínimo, paritário com os representantes do poder público."},
      {"letra": "E", "texto": "possuem competência exclusiva para deliberar e controlar as ações relativas aos adolescentes entre 15 e 18 anos."}
    ]'::jsonb,
  'D',
  'Art. 45: Conselhos de Juventude são órgãos permanentes e autônomos, não jurisdicionais, com participação da sociedade civil no mínimo paritária em relação ao poder público.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Os Conselhos de Juventude previstos na Lei nº 12.852/2013:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- Q06 (juventude_12852) — gabarito B — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b6c77a55-de9f-4462-9dc6-e4ab1c904dd3',
  m.id,
  NULL,
  'Estatuto da Juventude (Lei nº 12.852/2013)',
  'A respeito da repartição de competências no âmbito do SINAJUVE, assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "O Distrito Federal exerce somente as competências atribuídas aos Estados."},
      {"letra": "B", "texto": "As competências atribuídas aos Estados e aos Municípios são conferidas cumulativamente ao Distrito Federal."},
      {"letra": "C", "texto": "Os Municípios são proibidos de formar consórcios para executar políticas públicas de juventude."},
      {"letra": "D", "texto": "Cabe exclusivamente à União elaborar os planos municipais de juventude."},
      {"letra": "E", "texto": "As Conferências Municipais de Juventude devem ocorrer com intervalo máximo de dois anos."}
    ]'::jsonb,
  'B',
  'Art. 44: As competências dos Estados e Municípios são atribuídas, cumulativamente, ao Distrito Federal. Conferências ocorrem com intervalo máximo de 4 anos.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da repartição de competências no âmbito do SINAJUVE, assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Lei Maria da Penha (Lei nº 11.340/2006) [ALTA] — flashcards

-- F01 (lmp_11340)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '4ce7df89-d408-43df-8506-b8762f88e508',
  m.id,
  NULL,
  'Qual a diferença cobrada em prova sobre o atendimento policial à mulher vítima de violência doméstica?',
  'O atendimento policial e pericial especializado, ininterrupto e por servidores previamente capacitados é PREFERENCIALMENTE do sexo feminino (e não obrigatoriamente/exclusivamente).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença cobrada em prova sobre o atendimento policial à mulher vítima de violência doméstica?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F02 (lmp_11340)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c9e6072f-c6f1-40f9-996b-eb3495e23d88',
  m.id,
  NULL,
  'O que é a Violência Vicária (inovação da Lei nº 15.384/2026)?',
  'Qualquer forma de violência praticada contra descendente, ascendente, dependente, enteado, parente, pessoa sob guarda ou responsabilidade direta da mulher ou pessoa de sua rede de apoio, com vistas a atingi-la.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que é a Violência Vicária (inovação da Lei nº 15.384/2026)?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F03 (lmp_11340)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '7ecccd71-70d9-4555-8d70-824dd4a84297',
  m.id,
  NULL,
  'Qual a pena atual do descumprimento de medida protetiva (Art. 24-A) e quando ela aumenta?',
  'Reclusão de 2 a 5 anos e multa (Lei nº 14.994/2024). Aumenta de 1/3 até a metade se houver violação de área de exclusão monitorada eletronicamente ou remoção/violação do dispositivo sem autorização judicial (Lei nº 15.383/2026).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a pena atual do descumprimento de medida protetiva (Art. 24-A) e quando ela aumenta?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F04 (lmp_11340)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '74bb4dad-04f3-4d0c-84c7-49b02ac87748',
  m.id,
  NULL,
  'As Medidas Protetivas de Urgência (MPUs) têm prazo fixo ou dependem de B.O.?',
  'Não. Vigoram enquanto persistir o risco (sem prazo fixo) e independem de tipificação penal, ação penal/cível, inquérito policial ou registro de boletim de ocorrência (Art. 19, §§ 5º e 6º / STJ).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'As Medidas Protetivas de Urgência (MPUs) têm prazo fixo ou dependem de B.O.?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F05 (lmp_11340)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '9093b1ce-170f-4de6-8530-4bb12cbe1296',
  m.id,
  NULL,
  'Qual o prazo do auxílio-aluguel na Lei Maria da Penha (Art. 23, VI)?',
  'Por período não superior a 6 meses (podendo ser prorrogado jurisprudencialmente por igual período, totalizando 1 ano, mediante relatório socioassistencial).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o prazo do auxílio-aluguel na Lei Maria da Penha (Art. 23, VI)?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- >>> Estatuto da Criança e do Adolescente (Lei nº 8.069/1990) [ALTA] — flashcards

-- F06 (eca_8069)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '6c1a6c59-e937-4bb3-8826-e665e7ca9f85',
  m.id,
  NULL,
  'Qual o critério etário do ECA para criança e adolescente?',
  'Criança: até 12 anos incompletos. Adolescente: entre 12 e 18 anos.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o critério etário do ECA para criança e adolescente?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F07 (eca_8069)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '0945eed5-8dc0-4efa-9a03-ebdf7dde4112',
  m.id,
  NULL,
  'Bizu 3-6-18 do acolhimento institucional no ECA:',
  '3 meses: reavaliação judicial máxima. 6 meses: relatório da entidade. 18 meses: limite ordinário de permanência no acolhimento institucional.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Bizu 3-6-18 do acolhimento institucional no ECA:'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F08 (eca_8069)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '5a426e24-6edd-41fc-8c46-ff74c5a7a01b',
  m.id,
  NULL,
  'Qual a diferença entre criança e adolescente na prática de ato infracional?',
  'Crianças recebem APENAS medidas de proteção. Adolescentes podem receber medidas socioeducativas e/ou medidas de proteção.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre criança e adolescente na prática de ato infracional?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F09 (eca_8069)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '3b23c2dc-0e17-45b1-bdbc-655b63dc0425',
  m.id,
  NULL,
  'Quais os prazos máximos da Internação e da Internação Provisória?',
  'Internação Provisória: até 45 dias improrrogáveis. Internação (medida socioeducativa): não comporta prazo determinado, mas limite máximo de 3 anos (com liberação compulsória aos 21 anos), reavaliada a cada 6 meses.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais os prazos máximos da Internação e da Internação Provisória?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F10 (eca_8069)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '85df2147-d82d-4259-806e-681c6fff9750',
  m.id,
  NULL,
  'O ato infracional análogo ao tráfico de drogas obriga a internação?',
  'Não. Súmula 492 do STJ: o ato infracional análogo ao tráfico de drogas, por si só, não conduz obrigatoriamente à imposição de medida socioeducativa de internação.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O ato infracional análogo ao tráfico de drogas obriga a internação?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- >>> Estatuto da Juventude (Lei nº 12.852/2013) [MÉDIA] — flashcards

-- F11 (juventude_12852)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '458d6289-3427-49cf-afc4-44489d6b8c2a',
  m.id,
  NULL,
  'Qual a faixa etária de ''jovem'' e qual lei prevalece entre 15 e 18 anos?',
  'Jovem: 15 a 29 anos. Entre 15 e 18 anos aplica-se o ECA; o Estatuto da Juventude só incide excepcionalmente quando não conflitar com as normas de proteção integral do adolescente.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a faixa etária de ''jovem'' e qual lei prevalece entre 15 e 18 anos?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F12 (juventude_12852)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '3bd187a8-66b1-4b03-bfcf-a8e43320713f',
  m.id,
  NULL,
  'Qual a faixa etária específica para jovens privados de liberdade e egressos (Art. 3º, XI)?',
  '18 a 29 anos (pegadinha clássica: não é 15 a 29).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a faixa etária específica para jovens privados de liberdade e egressos (Art. 3º, XI)?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F13 (juventude_12852)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '4cf50582-1b91-4e98-bcbd-84ae20106e49',
  m.id,
  NULL,
  'Como funciona a reserva de vagas no transporte coletivo interestadual (Art. 32)?',
  '2 vagas gratuitas por veículo + 2 vagas com desconto mínimo de 50% (estas usadas somente após esgotadas as gratuitas).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Como funciona a reserva de vagas no transporte coletivo interestadual (Art. 32)?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- F14 (juventude_12852)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'a28f20c3-4610-491e-a4f4-bb2b2f0fe94a',
  m.id,
  NULL,
  'Quais as regras da meia-entrada (Art. 23)?',
  '50% do valor do ingresso, limitado a 40% do total de ingressos disponíveis por evento. Baixa renda = CadÚnico com renda mensal de até 2 salários mínimos. CIE válida até 31 de março do ano seguinte.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as regras da meia-entrada (Art. 23)?'
  )
ORDER BY (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'legislacao-obrigatoria-pe-2026';
