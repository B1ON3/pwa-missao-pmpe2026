-- =============================================================================
-- Missão PMPE 2026 — Seed: Raciocínio Lógico
-- =============================================================================
-- Disciplina ....: Raciocínio Lógico
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Conectivos Lógicos e Tabela-Verdade [ALTA]
--                  Equivalências e Negações Lógicas [ALTA]
-- Conteúdo ......: 7 flashcards + 4 questões (com gabarito e comentário)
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
--   ou: psql "$DATABASE_URL" -f supabase/seed_raciocinio_logico.sql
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
  '92633ae0-222e-47c1-9aeb-7ec16c8d5b86',
  'Raciocínio Lógico',
  'raciocinio-logico',
  '#a855f7',
  1,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'raciocinio-logico'
     OR nome = 'Raciocínio Lógico'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Conectivos Lógicos e Tabela-Verdade [ALTA] — questões

-- Q01 (rlm_tabela_verdade) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'c3b9f81b-9027-408a-b6a4-dd92057515e2',
  m.id,
  NULL,
  'Conectivos Lógicos e Tabela-Verdade',
  'Sabendo que a proposição ''Se o candidato estuda com constância, então ele é aprovado'' é FALSA, pode-se concluir necessariamente que:',
  '[
      {"letra": "A", "texto": "o candidato estuda com constância e é aprovado."},
      {"letra": "B", "texto": "o candidato estuda com constância e não é aprovado."},
      {"letra": "C", "texto": "o candidato não estuda com constância e é aprovado."},
      {"letra": "D", "texto": "o candidato não estuda com constância e não é aprovado."},
      {"letra": "E", "texto": "se o candidato for aprovado, então ele estuda com constância."}
    ]'::jsonb,
  'B',
  'A condicional (p → q) só é FALSA no caso ''Vera Fischer'' (V → F = F). Logo, a primeira parte é VERDADEIRA (''estuda com constância'') e a segunda é FALSA (''não é aprovado'').',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sabendo que a proposição ''Se o candidato estuda com constância, então ele é aprovado'' é FALSA, pode-se concluir necessariamente que:'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- >>> Equivalências e Negações Lógicas [ALTA] — questões

-- Q02 (rlm_equivalencias_negacoes) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a3dcf52d-7f22-4960-ad34-ab1d2173525f',
  m.id,
  NULL,
  'Equivalências e Negações Lógicas',
  'A negação lógica da proposição ''Se o policial está de serviço, então ele usa farda'' é:',
  '[
      {"letra": "A", "texto": "Se o policial não está de serviço, então ele não usa farda."},
      {"letra": "B", "texto": "Se o policial não usa farda, então ele não está de serviço."},
      {"letra": "C", "texto": "O policial está de serviço e não usa farda."},
      {"letra": "D", "texto": "O policial não está de serviço ou usa farda."},
      {"letra": "E", "texto": "O policial não está de serviço e não usa farda."}
    ]'::jsonb,
  'C',
  'Pegadinha clássica! A alternativa B e D são EQUIVALÊNCIAS (contrapositiva e Neymar). A questão pede a NEGAÇÃO da condicional, que segue o macete MANÉ: Mantém a primeira E Nega a segunda (''está de serviço E não usa farda'').',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A negação lógica da proposição ''Se o policial está de serviço, então ele usa farda'' é:'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- Q03 (rlm_equivalencias_negacoes) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'c9660daa-0cd9-485d-817d-5fca8f68cade',
  m.id,
  NULL,
  'Equivalências e Negações Lógicas',
  'Assinale a alternativa que apresenta uma proposição logicamente EQUIVALENTE a ''Se o trânsito está intenso, então chego atrasado'':',
  '[
      {"letra": "A", "texto": "O trânsito está intenso e não chego atrasado."},
      {"letra": "B", "texto": "Se chego atrasado, então o trânsito está intenso."},
      {"letra": "C", "texto": "O trânsito não está intenso ou chego atrasado."},
      {"letra": "D", "texto": "O trânsito está intenso ou não chego atrasado."},
      {"letra": "E", "texto": "Se o trânsito não está intenso, então não chego atrasado."}
    ]'::jsonb,
  'C',
  'Pela equivalência NEYMAR (NEga a primeira OU MAntém a segunda): ''O trânsito não está intenso OU chego atrasado''.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta uma proposição logicamente EQUIVALENTE a ''Se o trânsito está intenso, então chego atrasado'':'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- Q04 (rlm_equivalencias_negacoes) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1645c899-f9cb-4671-b175-eb95e97be1e7',
  m.id,
  NULL,
  'Equivalências e Negações Lógicas',
  'A negação lógica da afirmação ''Todo candidato inscrito leu o edital'' é:',
  '[
      {"letra": "A", "texto": "Nenhum candidato inscrito leu o edital."},
      {"letra": "B", "texto": "Todo candidato inscrito não leu o edital."},
      {"letra": "C", "texto": "Pelo menos um candidato inscrito não leu o edital."},
      {"letra": "D", "texto": "Algum candidato não inscrito leu o edital."},
      {"letra": "E", "texto": "Todos que leram o edital são candidatos inscritos."}
    ]'::jsonb,
  'C',
  'A negação de ''Todo A é B'' nunca é ''Nenhum''. Usa-se o macete PEA (Pelo menos um / Existe / Algum) + nega o predicado: ''Pelo menos um candidato inscrito não leu o edital''.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A negação lógica da afirmação ''Todo candidato inscrito leu o edital'' é:'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Conectivos Lógicos e Tabela-Verdade [ALTA] — flashcards

-- F01 (rlm_tabela_verdade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '6eb48860-0ca8-4905-be4c-c867ce7bac6a',
  m.id,
  NULL,
  'Qual o macete da condicional (Se p, então q) para ela ser FALSA?',
  'Vera Fischer é Falsa (V → F = F). Em todos os outros casos (V → V, F → V, F → F), a condicional é VERDADEIRA.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o macete da condicional (Se p, então q) para ela ser FALSA?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- F02 (rlm_tabela_verdade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '636efe62-c392-4f31-8190-073fb995b7c6',
  m.id,
  NULL,
  'Quando a conjunção (E / ∧) e a disjunção inclusiva (OU / ∨) são verdadeiras/falsas?',
  'E (∧): só é VERDADEIRA quando TODAS são verdadeiras (basta uma F para ser F). OU (∨): só é FALSA quando TODAS são falsas (basta uma V para ser V).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quando a conjunção (E / ∧) e a disjunção inclusiva (OU / ∨) são verdadeiras/falsas?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- F03 (rlm_tabela_verdade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '988ba69a-dcf8-4c73-bd73-b2860da498f2',
  m.id,
  NULL,
  'Quando a disjunção exclusiva (OU... OU... / ⊻) e a bicondicional (SE E SOMENTE SE / ↔) são verdadeiras?',
  'OU... OU... (⊻): verdadeira quando os valores são DIFERENTES (V/F ou F/V). SE E SOMENTE SE (↔): verdadeira quando os valores são IGUAIS (V/V ou F/F).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quando a disjunção exclusiva (OU... OU... / ⊻) e a bicondicional (SE E SOMENTE SE / ↔) são verdadeiras?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- >>> Equivalências e Negações Lógicas [ALTA] — flashcards

-- F04 (rlm_equivalencias_negacoes)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '9b273977-61ec-45f0-94b6-ffd3124eb084',
  m.id,
  NULL,
  'Qual a negação da condicional (p → q)?',
  'Macete MANÉ (Mantém a primeira E Nega a segunda): p ∧ ~q. Ex.: Negação de ''Se chove, levo guarda-chuva'' é ''Chove E não levo guarda-chuva''.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a negação da condicional (p → q)?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- F05 (rlm_equivalencias_negacoes)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '734fa657-267b-4d21-8e30-61327c1aa335',
  m.id,
  NULL,
  'Quais são as 2 principais equivalências da condicional (p → q)?',
  '1) Contrapositiva (inverte negando): ~q → ~p. 2) Neymar (NEga a primeira OU MAntém a segunda): ~p ∨ q.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais são as 2 principais equivalências da condicional (p → q)?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- F06 (rlm_equivalencias_negacoes)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c5fc5fd6-ba06-4ef9-9983-1df02767e072',
  m.id,
  NULL,
  'Como funcionam as Leis de De Morgan (negação de E e OU)?',
  'Troca o conectivo e nega tudo: ~(p ∧ q) ≡ ~p ∨ ~q | ~(p ∨ q) ≡ ~p ∧ ~q.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Como funcionam as Leis de De Morgan (negação de E e OU)?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

-- F07 (rlm_equivalencias_negacoes)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'bb005253-7fdf-415c-b88a-31a836aecd54',
  m.id,
  NULL,
  'Qual a negação dos quantificadores ''Todo A é B'' e ''Algum A é B''?',
  'Negação de ''Todo'': PEA (Pelo menos um / Existe / Algum) + A NÃO é B. Negação de ''Algum'': Nenhum A é B.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a negação dos quantificadores ''Todo A é B'' e ''Algum A é B''?'
  )
ORDER BY (m.slug = 'raciocinio-logico') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'raciocinio-logico';
