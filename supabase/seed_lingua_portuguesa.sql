-- =============================================================================
-- Missão PMPE 2026 — Seed: Língua Portuguesa
-- =============================================================================
-- Disciplina ....: Língua Portuguesa
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Crase [ALTA]
--                  Concordância Verbal e Regência Verbal [ALTA]
--                  Conjunções (Coesão) e Pontuação [ALTA]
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
--   ou: psql "$DATABASE_URL" -f supabase/seed_lingua_portuguesa.sql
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
  '5bc46470-d85d-4be8-9afa-55ee6a846bc3',
  'Língua Portuguesa',
  'lingua-portuguesa',
  '#10b981',
  2,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'lingua-portuguesa'
     OR nome = 'Língua Portuguesa'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Crase [ALTA] — questões

-- Q01 (lp_crase) — gabarito E — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0fc56af2-ad7f-4719-b606-91564a963f46',
  m.id,
  NULL,
  'Crase',
  'Assinale a alternativa em que o emprego do acento indicativo de crase está CORRETO:',
  '[
      {"letra": "A", "texto": "O policial dirigiu-se à pé até o local da ocorrência."},
      {"letra": "B", "texto": "A reunião foi remarcada para às 14 horas em ponto."},
      {"letra": "C", "texto": "O relatório foi entregue à ela no final do expediente."},
      {"letra": "D", "texto": "O comando passou à revisar os procedimentos operacionais."},
      {"letra": "E", "texto": "O documento refere-se à situação descrita no boletim de ocorrência."}
    ]'::jsonb,
  'E',
  'Quem se refere, refere-se A + A situação = À situação. Nos demais casos: ''a pé'' (masculina), ''para as 14h'' (já há preposição ''para''), ''a ela'' (pronome pessoal) e ''a revisar'' (verbo) são proibidos.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa em que o emprego do acento indicativo de crase está CORRETO:'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- Q02 (lp_crase) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4aa878b0-fb4f-4c9b-b0a9-489c58f8b868',
  m.id,
  NULL,
  'Crase',
  'Em qual das frases abaixo o uso da crase é FACULTATIVO?',
  '[
      {"letra": "A", "texto": "Voltou à casa dos pais no domingo."},
      {"letra": "B", "texto": "O texto faz referência à minha equipe de plantão."},
      {"letra": "C", "texto": "Chegou à Brasília antes do amanhecer."},
      {"letra": "D", "texto": "Entregou o ofício à diretora."},
      {"letra": "E", "texto": "Ficou frente à frente com o suspeito."}
    ]'::jsonb,
  'B',
  'Antes de pronome possessivo feminino no singular (''minha''), o uso da crase é facultativo (''a minha equipe'' ou ''à minha equipe''). Em ''frente a frente'' é proibida; em ''a Brasília'' é proibida; em ''à casa dos pais'' (especificada) e ''à diretora'' é obrigatória.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em qual das frases abaixo o uso da crase é FACULTATIVO?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- >>> Concordância Verbal e Regência Verbal [ALTA] — questões

-- Q03 (lp_concordancia_regencia) — gabarito D — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '93fea726-fedf-4882-b96c-85bfc7fd1055',
  m.id,
  NULL,
  'Concordância Verbal e Regência Verbal',
  'Assinale a alternativa correta quanto à concordância verbal:',
  '[
      {"letra": "A", "texto": "Haviam muitas viaturas no pátio do batalhão."},
      {"letra": "B", "texto": "Fazem três meses que o edital foi publicado."},
      {"letra": "C", "texto": "Devem haver soluções mais rápidas para o trânsito."},
      {"letra": "D", "texto": "Existem diversas formas de resolver a questão."},
      {"letra": "E", "texto": "Necessitam-se de novos equipamentos de rádio."}
    ]'::jsonb,
  'D',
  '''Existir'' é pessoal e concorda com ''diversas formas''. Já ''haver'' (existir) e ''fazer'' (tempo) são impessoais e ficam no singular (''Havia'', ''Faz'', ''Deve haver''). Em ''Necessita-se de...'', o ''se'' é IIS (verbo fica no singular).',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa correta quanto à concordância verbal:'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- >>> Conjunções (Coesão) e Pontuação [ALTA] — questões

-- Q04 (lp_conjuncoes_pontuacao) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ba36a873-691d-459c-946c-abce1ec15eb7',
  m.id,
  NULL,
  'Conjunções (Coesão) e Pontuação',
  'Na frase ''Conquanto estivesse cansado, o candidato revisou todo o edital'', a conjunção destacada estabelece relação semântica de:',
  '[
      {"letra": "A", "texto": "causa."},
      {"letra": "B", "texto": "conclusão."},
      {"letra": "C", "texto": "concessão."},
      {"letra": "D", "texto": "condição."},
      {"letra": "E", "texto": "finalidade."}
    ]'::jsonb,
  'C',
  'Pegadinha clássica de prova! ''Conquanto'' equivale a ''embora'', expressando concessão. Não confundir com ''porquanto'' (causa) nem com ''portanto'' (conclusão).',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na frase ''Conquanto estivesse cansado, o candidato revisou todo o edital'', a conjunção destacada estabelece relação semântica de:'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Crase [ALTA] — flashcards

-- F01 (lp_crase)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c1836cb1-3a93-4bff-93d5-bdc597573c51',
  m.id,
  NULL,
  'Qual o macete prático para saber se ocorre crase antes de nomes de lugares?',
  '''Vou a, volto da: crase há! Vou a, volto de: crase pra quê?''. Ex.: Vou à Bahia (volto da Bahia). Vou a Recife (volto de Recife) — salvo se Recife vier especificado (''Vou à Recife dos poetas'').',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o macete prático para saber se ocorre crase antes de nomes de lugares?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F02 (lp_crase)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'f3806f43-fb9c-4d95-a623-c449c71d1e9b',
  m.id,
  NULL,
  'Em quais 4 casos a crase é SEMPRE proibida?',
  'Antes de palavras masculinas (salvo subentendido ''à moda de''), antes de verbos, antes de pronomes pessoais/indefinidos/de tratamento (exceto senhora, senhorita, dona) e entre palavras repetidas (dia a dia, cara a cara).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Em quais 4 casos a crase é SEMPRE proibida?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F03 (lp_crase)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'd1fee7ed-327d-4006-9bc0-5275746d7a29',
  m.id,
  NULL,
  'Em quais 3 casos a crase é FACULTATIVA?',
  'Antes de nomes próprios femininos (a/à Maria), antes de pronomes possessivos femininos no singular (a/à minha amiga) e depois da preposição ''até'' (até a/à escola).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Em quais 3 casos a crase é FACULTATIVA?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- >>> Concordância Verbal e Regência Verbal [ALTA] — flashcards

-- F04 (lp_concordancia_regencia)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '4e6f10bf-6ae3-462c-b9ac-8c7b02b0a0e5',
  m.id,
  NULL,
  'Como fica a concordância dos verbos ''haver'' (no sentido de existir) e ''fazer'' (tempo decorrido)?',
  'São impessoais! Ficam SEMPRE na 3ª pessoa do singular (''Havia muitos policiais'', ''Faz dois anos que ele passou''). Atenção: ''existir'' varia normalmente (''Existiam muitos policiais'').',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Como fica a concordância dos verbos ''haver'' (no sentido de existir) e ''fazer'' (tempo decorrido)?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F05 (lp_concordancia_regencia)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '996432f7-d912-4778-b5b3-cda553121094',
  m.id,
  NULL,
  'Qual a diferença de regência do verbo ''assistir'' (ver x ajudar)?',
  'No sentido de ver/presenciar: é VTI e exige preposição ''a'' (''Assistimos ao jogo''). No sentido de ajudar/prestar socorro: é VTD (''O médico assistiu o paciente'').',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença de regência do verbo ''assistir'' (ver x ajudar)?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F06 (lp_concordancia_regencia)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'b86b3432-7c55-4261-924c-526842fff2c7',
  m.id,
  NULL,
  'Como se comporta a partícula ''se'' na concordância de ''Aluga-se casa'' vs ''Precisa-se de policiais''?',
  'VTD + se (partícula apassivadora): o verbo concorda com o sujeito (''Alugam-se casas''). VTI/VI + se (índice de indeterminação): o verbo fica SEMPRE no singular (''Precisa-se de policiais'').',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Como se comporta a partícula ''se'' na concordância de ''Aluga-se casa'' vs ''Precisa-se de policiais''?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- >>> Conjunções (Coesão) e Pontuação [ALTA] — flashcards

-- F07 (lp_conjuncoes_pontuacao)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '128c0625-2861-4c5b-acbb-d44fab155bf0',
  m.id,
  NULL,
  'Quais as principais conjunções CONCESSIVAS (ideia de oposição/quebra de expectativa)?',
  'Embora, conquanto, ainda que, mesmo que, posto que, apesar de que, se bem que.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as principais conjunções CONCESSIVAS (ideia de oposição/quebra de expectativa)?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F08 (lp_conjuncoes_pontuacao)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'a0cbee5c-96f1-4e3b-b949-bc9f8f71d161',
  m.id,
  NULL,
  'Qual a diferença entre ''porquanto'', ''portanto'' e ''conquanto''?',
  'Porquanto = CAUSA/EXPLICAÇÃO (''porque/pois''). Portanto = CONCLUSÃO (''logo/assim''). Conquanto = CONCESSÃO (''embora'').',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre ''porquanto'', ''portanto'' e ''conquanto''?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

-- F09 (lp_conjuncoes_pontuacao)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c6949b13-5215-4ca1-a022-3b345779f695',
  m.id,
  NULL,
  'Qual a diferença de sentido entre uma oração adjetiva explicativa (com vírgula) e restritiva (sem vírgula)?',
  'Com vírgula (explicativa): generaliza, vale para todos os elementos. Sem vírgula (restritiva): limita, especifica apenas parte dos elementos.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'lingua-portuguesa' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença de sentido entre uma oração adjetiva explicativa (com vírgula) e restritiva (sem vírgula)?'
  )
ORDER BY (m.slug = 'lingua-portuguesa') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'lingua-portuguesa';
