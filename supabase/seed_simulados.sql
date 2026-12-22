-- =============================================================================
-- Missão PMPE 2026 — Seed: Simulados
-- =============================================================================
-- Tabela usada (schema public): simulados
--   - id uuid PK (default gen_random_uuid())
--   - titulo text NOT NULL
--   - tempo_limite_min integer NOT NULL DEFAULT 60
--   - nota_corte_pct numeric NOT NULL DEFAULT 60
--   - questoes_ids uuid[] NOT NULL (array de IDs de public.questoes)
--   - created_at timestamptz DEFAULT now()
--
-- Adaptação ao schema real (o JSON de origem tem campos que não existem na
-- tabela e não são gravados: descricao, total_questoes, tipo, banca):
--   - duracao_minutos         -> tempo_limite_min
--   - nota_corte_percentual   -> nota_corte_pct
--   - materias_slugs          -> filtro das questões que compõem questoes_ids
--   - total_questoes          -> quantidade de questões em questoes_ids
--   - questoes_ids            -> uuid[] montado dinamicamente a partir das
--                                questões existentes das matérias do simulado
--
-- Seleção das questões:
--   - Considera apenas questões cujo matéria bata por slug OU nome.
--   - Cada matéria recebe uma cota equilibrada de questões (divisão inteira
--     de total_questoes pelo número de matérias; o resto é distribuído em
--     ordem de matéria), para que todas as disciplinas fiquem representadas.
--   - Dentro de cada matéria, entram primeiro as questões mais antigas
--     (created_at, id) para manter o resultado determinístico.
--   - O simulado SÓ é inserido se cada matéria listada tiver questões
--     suficientes para cumprir sua cota (o que garante o total_questoes).
--     Assim evita cadastrar prova incompleta caso os seeds de questões ainda
--     não tenham sido executados.
--
-- Idempotência (pode rodar quantas vezes quiser):
--   - não insere se já existir simulado com o mesmo titulo
--   - IDs são UUID fixos
--
-- Ordem recomendada:
--   1) Executar os seeds de questões (materias/questoes/flashcards)
--   2) Executar este arquivo no SQL Editor
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_simulados.sql
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- S1 — Simulado Diagnóstico — Missão PMPE 2026
-- tipo: geral | banca: Instituto AOCP | corte: 60% | questões: 30
-- matérias: portugues, historia-pe, rlm, informatica, constitucional, extravagante, direitos-humanos, legislacao-obrigatoria-pe-2026
-- cotas: portugues=4, historia-pe=4, rlm=4, informatica=4, constitucional=4, extravagante=4, direitos-humanos=3, legislacao-obrigatoria-pe-2026=3
-- -----------------------------------------------------------------------------
INSERT INTO public.simulados
  (id, titulo, tempo_limite_min, nota_corte_pct, questoes_ids, created_at)
SELECT
  'b43ef814-8255-4a3a-ad31-9ef8fd790958',
  'Simulado Diagnóstico — Missão PMPE 2026',
  60,
  60,
  ARRAY(
    SELECT u.id
    FROM (
      -- portugues: até 4 questão(ões)
      SELECT id, 1 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'portugues' OR m.nome = 'Língua Portuguesa')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t1
      UNION ALL
      -- historia-pe: até 4 questão(ões)
      SELECT id, 2 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t2
      UNION ALL
      -- rlm: até 4 questão(ões)
      SELECT id, 3 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'rlm' OR m.nome = 'Raciocínio Lógico')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t3
      UNION ALL
      -- informatica: até 4 questão(ões)
      SELECT id, 4 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t4
      UNION ALL
      -- constitucional: até 4 questão(ões)
      SELECT id, 5 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'constitucional' OR m.nome = 'Direito Constitucional')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t5
      UNION ALL
      -- extravagante: até 4 questão(ões)
      SELECT id, 6 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t6
      UNION ALL
      -- direitos-humanos: até 3 questão(ões)
      SELECT id, 7 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
        ORDER BY q.created_at, q.id
        LIMIT 3
      ) AS t7
      UNION ALL
      -- legislacao-obrigatoria-pe-2026: até 3 questão(ões)
      SELECT id, 8 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
        ORDER BY q.created_at, q.id
        LIMIT 3
      ) AS t8
    ) AS u
    ORDER BY u.ordem_materia, u.id
    LIMIT 30
  )::uuid[],
  now()
FROM
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'portugues' OR m.nome = 'Língua Portuguesa')
  ) AS g1,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  ) AS g2,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'rlm' OR m.nome = 'Raciocínio Lógico')
  ) AS g3,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  ) AS g4,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'constitucional' OR m.nome = 'Direito Constitucional')
  ) AS g5,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  ) AS g6,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  ) AS g7,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  ) AS g8
WHERE g1.total >= 4
  AND g2.total >= 4
  AND g3.total >= 4
  AND g4.total >= 4
  AND g5.total >= 4
  AND g6.total >= 4
  AND g7.total >= 3
  AND g8.total >= 3
  AND NOT EXISTS (
    SELECT 1
    FROM public.simulados s
    WHERE s.titulo = 'Simulado Diagnóstico — Missão PMPE 2026'
  );

-- -----------------------------------------------------------------------------
-- S2 — Sprint Jurídico — PMPE (Legislação & Constitucional)
-- tipo: bloco_juridico | banca: Instituto AOCP | corte: 70% | questões: 15
-- matérias: constitucional, extravagante, direitos-humanos, legislacao-obrigatoria-pe-2026
-- cotas: constitucional=4, extravagante=4, direitos-humanos=4, legislacao-obrigatoria-pe-2026=3
-- -----------------------------------------------------------------------------
INSERT INTO public.simulados
  (id, titulo, tempo_limite_min, nota_corte_pct, questoes_ids, created_at)
SELECT
  '4156db18-7ecc-47db-a4f7-8fe88611bc78',
  'Sprint Jurídico — PMPE (Legislação & Constitucional)',
  30,
  70,
  ARRAY(
    SELECT u.id
    FROM (
      -- constitucional: até 4 questão(ões)
      SELECT id, 5 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'constitucional' OR m.nome = 'Direito Constitucional')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t1
      UNION ALL
      -- extravagante: até 4 questão(ões)
      SELECT id, 6 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t2
      UNION ALL
      -- direitos-humanos: até 4 questão(ões)
      SELECT id, 7 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t3
      UNION ALL
      -- legislacao-obrigatoria-pe-2026: até 3 questão(ões)
      SELECT id, 8 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
        ORDER BY q.created_at, q.id
        LIMIT 3
      ) AS t4
    ) AS u
    ORDER BY u.ordem_materia, u.id
    LIMIT 15
  )::uuid[],
  now()
FROM
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'constitucional' OR m.nome = 'Direito Constitucional')
  ) AS g1,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  ) AS g2,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  ) AS g3,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  ) AS g4
WHERE g1.total >= 4
  AND g2.total >= 4
  AND g3.total >= 4
  AND g4.total >= 3
  AND NOT EXISTS (
    SELECT 1
    FROM public.simulados s
    WHERE s.titulo = 'Sprint Jurídico — PMPE (Legislação & Constitucional)'
  );

-- -----------------------------------------------------------------------------
-- S3 — Sprint Básico — Português, RLM, Informática e História de PE
-- tipo: bloco_basico | banca: Instituto AOCP | corte: 65% | questões: 15
-- matérias: portugues, rlm, informatica, historia-pe
-- cotas: portugues=4, historia-pe=4, rlm=4, informatica=3
-- -----------------------------------------------------------------------------
INSERT INTO public.simulados
  (id, titulo, tempo_limite_min, nota_corte_pct, questoes_ids, created_at)
SELECT
  'ebac5a05-d744-49ad-96c8-76c95768bd3c',
  'Sprint Básico — Português, RLM, Informática e História de PE',
  30,
  65,
  ARRAY(
    SELECT u.id
    FROM (
      -- portugues: até 4 questão(ões)
      SELECT id, 1 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'portugues' OR m.nome = 'Língua Portuguesa')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t1
      UNION ALL
      -- historia-pe: até 4 questão(ões)
      SELECT id, 2 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t2
      UNION ALL
      -- rlm: até 4 questão(ões)
      SELECT id, 3 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'rlm' OR m.nome = 'Raciocínio Lógico')
        ORDER BY q.created_at, q.id
        LIMIT 4
      ) AS t3
      UNION ALL
      -- informatica: até 3 questão(ões)
      SELECT id, 4 AS ordem_materia
      FROM (
        SELECT q.id
        FROM public.questoes q
        JOIN public.materias m ON m.id = q.materia_id
        WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
        ORDER BY q.created_at, q.id
        LIMIT 3
      ) AS t4
    ) AS u
    ORDER BY u.ordem_materia, u.id
    LIMIT 15
  )::uuid[],
  now()
FROM
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'portugues' OR m.nome = 'Língua Portuguesa')
  ) AS g1,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  ) AS g2,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'rlm' OR m.nome = 'Raciocínio Lógico')
  ) AS g3,
  (
    SELECT count(*) AS total
    FROM public.questoes q
    JOIN public.materias m ON m.id = q.materia_id
    WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  ) AS g4
WHERE g1.total >= 4
  AND g2.total >= 4
  AND g3.total >= 4
  AND g4.total >= 3
  AND NOT EXISTS (
    SELECT 1
    FROM public.simulados s
    WHERE s.titulo = 'Sprint Básico — Português, RLM, Informática e História de PE'
  );

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT s.id, s.titulo, s.tempo_limite_min, s.nota_corte_pct,
--        array_length(s.questoes_ids, 1) AS total_questoes, s.created_at
-- FROM public.simulados s
-- ORDER BY s.created_at;
