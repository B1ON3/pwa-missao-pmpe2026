-- =============================================================================
-- Missão PMPE 2026 — Seed: História de Pernambuco
-- =============================================================================
-- Disciplina ....: História de Pernambuco
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Capitania de Pernambuco e Período Holandês (1630–1654) [ALTA]
--                  Guerra dos Mascates (1710–1711) e Revolução Pernambucana (1817) [ALTA]
--                  Confederação do Equador (1824) e Revolução Praieira (1848–1850) [ALTA]
-- Conteúdo ......: 9 flashcards + 4 questões (com gabarito e comentário)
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
--     (se já existir com outro slug, ela é reaproveitada pelo nome/slug e seus
--     atributos atuais são preservados)
--   - questões: não insere se já existir questão com o mesmo enunciado
--   - flashcards: não insere se já existir flashcard com a mesma frente
--   - IDs são UUID fixos; se preferir que o banco gere, troque o literal por
--     gen_random_uuid() (o script continua funcionando).
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_historia_pe.sql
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
  '57499851-857a-4acf-a87b-999f9479632a',
  'História de Pernambuco',
  'historia-de-pernambuco',
  '#f59e0b',
  1,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'historia-de-pernambuco'
     OR nome = 'História de Pernambuco'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Capitania de Pernambuco e Período Holandês (1630–1654) [ALTA] — questões

-- Q01 (hp_capitania_holandeses) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'cd920148-eff3-461c-954a-c81b1edfab20',
  m.id,
  NULL,
  'Capitania de Pernambuco e Período Holandês (1630–1654)',
  'Sobre a presença holandesa em Pernambuco (1630–1654) e a administração de Maurício de Nassau, assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "A administração de Nassau caracterizou-se pela perseguição religiosa severa e pela proibição do culto católico em Recife."},
      {"letra": "B", "texto": "Os holandeses invadiram Pernambuco com o objetivo principal de explorar minas de ouro no Sertão."},
      {"letra": "C", "texto": "A saída de Nassau e a cobrança rigorosa de dívidas pela Companhia das Índias Ocidentais estiveram entre os fatores que impulsionaram a Insurreição Pernambucana."},
      {"letra": "D", "texto": "As Batalhas dos Guararapes resultaram na derrota definitiva das forças luso-brasileiras."},
      {"letra": "E", "texto": "O período nassoviano não deixou registros artísticos ou científicos relevantes sobre a fauna e a flora do Nordeste."}
    ]'::jsonb,
  'C',
  'A retirada de Maurício de Nassau (1644) e a cobrança implacável das dívidas aos senhores de engenho pela WIC (Companhia das Índias Ocidentais) foram estopins diretos da Insurreição Pernambucana (1645–1654).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a presença holandesa em Pernambuco (1630–1654) e a administração de Maurício de Nassau, assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- >>> Guerra dos Mascates (1710–1711) e Revolução Pernambucana (1817) [ALTA] — questões

-- Q02 (hp_mascates_1817) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0f9e8189-d413-41cf-8465-0dc6d7c6fc42',
  m.id,
  NULL,
  'Guerra dos Mascates (1710–1711) e Revolução Pernambucana (1817)',
  'A Revolução Pernambucana de 1817 diferenciou-se de diversos outros movimentos coloniais brasileiros por:',
  '[
      {"letra": "A", "texto": "ter defendido a manutenção do pacto colonial e da autoridade absoluta de D. João VI."},
      {"letra": "B", "texto": "ter ultrapassado a fase de conspiração, instaurando efetivamente um governo republicano provisório por mais de dois meses."},
      {"letra": "C", "texto": "ter sido um movimento exclusivamente liderado por escravizados fugidos para o Quilombo dos Palmares."},
      {"letra": "D", "texto": "ter ocorrido em apoio à invasão francesa da Península Ibérica."},
      {"letra": "E", "texto": "não apresentar qualquer influência das ideias iluministas ou liberais."}
    ]'::jsonb,
  'B',
  'Diferente de conjurações que foram sufocadas antes de eclodir (como a Mineira), a Revolução de 1817 tomou o poder, proclamou a República e governou por cerca de 75 dias.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução Pernambucana de 1817 diferenciou-se de diversos outros movimentos coloniais brasileiros por:'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- >>> Confederação do Equador (1824) e Revolução Praieira (1848–1850) [ALTA] — questões

-- Q03 (hp_equador_praieira) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7184f358-7b4f-444d-92f5-be5788a835e0',
  m.id,
  NULL,
  'Confederação do Equador (1824) e Revolução Praieira (1848–1850)',
  'A Confederação do Equador (1824), movimento que teve Pernambuco como centro e Frei Caneca como um de seus principais líderes, foi diretamente motivada:',
  '[
      {"letra": "A", "texto": "pela promulgação da Lei Áurea e pelo fim do trabalho escravo."},
      {"letra": "B", "texto": "pela dissolução da Assembleia Constituinte de 1823 e pela outorga da Constituição de 1824 por D. Pedro I."},
      {"letra": "C", "texto": "pela disputa comercial entre olindenses e mascates do Recife."},
      {"letra": "D", "texto": "pelo apoio dos pernambucanos ao fechamento dos portos às nações amigas."},
      {"letra": "E", "texto": "pela expulsão dos holandeses da Ilha de Itamaracá."}
    ]'::jsonb,
  'B',
  'A dissolução da Constituinte de 1823 e a outorga centralizadora da Constituição de 1824 (com o Poder Moderador) detonaram a Confederação do Equador em 1824.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Confederação do Equador (1824), movimento que teve Pernambuco como centro e Frei Caneca como um de seus principais líderes, foi diretamente motivada:'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q04 (hp_equador_praieira) — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a263561a-b47b-4360-8489-ff53672e7d72',
  m.id,
  NULL,
  'Confederação do Equador (1824) e Revolução Praieira (1848–1850)',
  'O documento conhecido como ''Manifesto ao Mundo'', que defendia, entre outros pontos, o voto livre e universal, a liberdade de imprensa e a extinção do Poder Moderador, está historicamente associado:',
  '[
      {"letra": "A", "texto": "à Guerra dos Mascates."},
      {"letra": "B", "texto": "à Insurreição Pernambucana."},
      {"letra": "C", "texto": "à Revolução Pernambucana de 1817."},
      {"letra": "D", "texto": "à Revolução Praieira."},
      {"letra": "E", "texto": "ao Quilombo dos Palmares."}
    ]'::jsonb,
  'D',
  'O ''Manifesto ao Mundo'' (1849) sintetizou as reivindicações liberais e populares da Revolução Praieira (1848–1850).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O documento conhecido como ''Manifesto ao Mundo'', que defendia, entre outros pontos, o voto livre e universal, a liberdade de imprensa e a extinção do Poder Moderador, está historicamente associado:'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Capitania de Pernambuco e Período Holandês (1630–1654) [ALTA] — flashcards

-- F01 (hp_capitania_holandeses)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '599c3799-d82d-4f0d-be77-1f41348bc2a1',
  m.id,
  NULL,
  'Quem foi o primeiro donatário da Capitania de Pernambuco e por que ela prosperou?',
  'Duarte Coelho. Prosperou devido ao solo massapê (ideal para cana-de-açúcar), clima favorável, proximidade com a Europa, boas relações iniciais com parte dos indígenas (e trabalho escravizado) e aliança com mercadores holandeses no financiamento e distribuição do açúcar.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quem foi o primeiro donatário da Capitania de Pernambuco e por que ela prosperou?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F02 (hp_capitania_holandeses)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e7a94daa-601a-42f1-9af9-75a19101029f',
  m.id,
  NULL,
  'Qual o papel de Maurício de Nassau em Pernambuco (1637–1644)?',
  'Concedeu empréstimos aos senhores de engenho, garantiu tolerância religiosa relativa, trouxe artistas e cientistas (como Frans Post e Albert Eckhout) e urbanizou o Recife (Cidade Maurícia, pontes e canais).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o papel de Maurício de Nassau em Pernambuco (1637–1644)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F03 (hp_capitania_holandeses)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '119f64e4-e11b-4ea9-a9c1-d20fb5c3613c',
  m.id,
  NULL,
  'O que foi a Insurreição Pernambucana (1645–1654)?',
  'Movimento de resistência luso-brasileira que expulsou os holandeses de Pernambuco. Teve como marco militar decisivo as Batalhas dos Guararapes (1648 e 1649) e culminou na Rendição de Taborda (1654).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que foi a Insurreição Pernambucana (1645–1654)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F04 (hp_capitania_holandeses)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'fc06031e-fe24-4a4d-84d1-0e665da13e34',
  m.id,
  NULL,
  'Quem foram os principais líderes da Insurreição Pernambucana (símbolo das três etnias)?',
  'João Fernandes Vieira e André Vidal de Negreiros (brancos/luso-brasileiros), Henrique Dias (negro, líder do terço dos homens pretos) e Filipe Camarão (indígena potiguar).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quem foram os principais líderes da Insurreição Pernambucana (símbolo das três etnias)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- >>> Guerra dos Mascates (1710–1711) e Revolução Pernambucana (1817) [ALTA] — flashcards

-- F05 (hp_mascates_1817)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e0c22d73-b5e9-4bb4-9632-983af3124689',
  m.id,
  NULL,
  'Qual foi a causa central da Guerra dos Mascates (1710–1711)?',
  'A rivalidade econômica e política entre a aristocracia açucareira decadente de Olinda e os comerciantes portugueses (''mascates'') em ascensão no Recife, que queriam a elevação do Recife à categoria de Vila.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual foi a causa central da Guerra dos Mascates (1710–1711)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F06 (hp_mascates_1817)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '5e19ef10-e636-4419-8ec4-b932cc7b4170',
  m.id,
  NULL,
  'Qual o caráter da Revolução Pernambucana de 1817?',
  'Movimento de caráter separatista e republicano (inspirado no Iluminismo e na Revolução Francesa), que chegou a instaurar um governo provisório por cerca de 75 dias antes de ser duramente reprimido pela Coroa.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o caráter da Revolução Pernambucana de 1817?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F07 (hp_mascates_1817)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '8e4c42ed-9292-4089-9d75-7fc402eb08ba',
  m.id,
  NULL,
  'Qual a relação entre a Revolução de 1817 e a bandeira atual de Pernambuco?',
  'A bandeira de Pernambuco deriva diretamente do estandarte revolucionário de 1817 (arco-íris, estrela, sol e cruz).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a relação entre a Revolução de 1817 e a bandeira atual de Pernambuco?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- >>> Confederação do Equador (1824) e Revolução Praieira (1848–1850) [ALTA] — flashcards

-- F08 (hp_equador_praieira)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'cd637529-3dc2-4e1d-93cb-648d3484d609',
  m.id,
  NULL,
  'O que motivou a Confederação do Equador (1824)?',
  'O autoritarismo de D. Pedro I após a dissolução da Assembleia Constituinte de 1823 e a outorga da Constituição de 1824 (que criava o Poder Moderador e centralizava o poder). Liderada por Frei Caneca, teve caráter republicano e federalista.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que motivou a Confederação do Equador (1824)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- F09 (hp_equador_praieira)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '7e42d851-64ff-4e28-9482-d00ff2950d63',
  m.id,
  NULL,
  'Quais as principais bandeiras da Revolução Praieira (1848–1850)?',
  'Registradas no ''Manifesto ao Mundo'': voto livre e universal, liberdade de imprensa, trabalho como garantia de vida (nacionalização do comércio a retalho), extinção do Poder Moderador e federalismo.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as principais bandeiras da Revolução Praieira (1848–1850)?'
  )
ORDER BY (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'historia-de-pernambuco';
