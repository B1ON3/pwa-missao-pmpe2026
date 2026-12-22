-- =============================================================================
-- Missão PMPE 2026 — Seed: Legislação Extravagante
-- =============================================================================
-- Disciplina ....: Legislação Extravagante
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Lei de Abuso de Autoridade (Lei nº 13.869/2019) [ALTA]
--                  Lei de Tortura (Lei nº 9.455/1997) [ALTA]
--                  Lei dos Crimes Hediondos (Lei nº 8.072/1990) [ALTA]
-- Conteúdo ......: 10 flashcards + 4 questões (com gabarito e comentário)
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
--   ou: psql "$DATABASE_URL" -f supabase/seed_legislacao_extravagante.sql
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
  '8bf62aef-1c1d-4bf0-bc1a-7031d67770b4',
  'Legislação Extravagante',
  'extravagante',
  '#ef4444',
  1,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'extravagante'
     OR nome = 'Legislação Extravagante'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Lei de Abuso de Autoridade (Lei nº 13.869/2019) [ALTA] — questões

-- Q01 (ext_abuso_autoridade) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '2967fcca-824c-4343-a2b9-a93a34fb3936',
  m.id,
  NULL,
  'Lei de Abuso de Autoridade (Lei nº 13.869/2019)',
  'Nos termos da Lei nº 13.869/2019 (Lei de Abuso de Autoridade), a divergência na interpretação de lei ou na avaliação de fatos e provas:',
  '[
      {"letra": "A", "texto": "configura crime de abuso de autoridade na modalidade culposa."},
      {"letra": "B", "texto": "configura abuso de autoridade se causar constrangimento à parte."},
      {"letra": "C", "texto": "não configura abuso de autoridade."},
      {"letra": "D", "texto": "acarreta a perda automática do cargo público."},
      {"letra": "E", "texto": "só afasta o crime se houver concordância do Ministério Público."}
    ]'::jsonb,
  'C',
  'Art. 1º, § 2º: A divergência na interpretação de lei ou na avaliação de fatos e provas não configura abuso de autoridade (vedação ao crime de hermenêutica).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Nos termos da Lei nº 13.869/2019 (Lei de Abuso de Autoridade), a divergência na interpretação de lei ou na avaliação de fatos e provas:'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- Q02 (ext_abuso_autoridade) — gabarito B — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1413162e-2e4b-4312-bc13-e77bba992701',
  m.id,
  NULL,
  'Lei de Abuso de Autoridade (Lei nº 13.869/2019)',
  'Sobre os efeitos da condenação previstos na Lei nº 13.869/2019, a inabilitação para o exercício de cargo, mandato ou função pública, pelo período de 1 a 5 anos, e a perda do cargo:',
  '[
      {"letra": "A", "texto": "são efeitos automáticos de qualquer condenação por abuso de autoridade."},
      {"letra": "B", "texto": "não são automáticos, exigindo reincidência em crime de abuso de autoridade e declaração motivada na sentença."},
      {"letra": "C", "texto": "aplicam-se apenas a agentes políticos, não alcançando servidores militares."},
      {"letra": "D", "texto": "têm prazo perpétuo em caso de reincidência específica."},
      {"letra": "E", "texto": "dependem exclusivamente de processo administrativo disciplinar prévio."}
    ]'::jsonb,
  'B',
  'Pegadinha clássica! Conforme o Art. 4º, parágrafo único, tanto a inabilitação quanto a perda do cargo NÃO são efeitos automáticos: exigem reincidência em crime de abuso de autoridade e declaração motivada na sentença.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre os efeitos da condenação previstos na Lei nº 13.869/2019, a inabilitação para o exercício de cargo, mandato ou função pública, pelo período de 1 a 5 anos, e a perda do cargo:'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- >>> Lei de Tortura (Lei nº 9.455/1997) [ALTA] — questões

-- Q03 (ext_tortura) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f173f3aa-aaeb-4aec-83a4-65fd80ee3421',
  m.id,
  NULL,
  'Lei de Tortura (Lei nº 9.455/1997)',
  'De acordo com a Lei nº 9.455/1997 (Lei de Tortura), a condenação acarretará a perda do cargo, função ou emprego público e a interdição para seu exercício pelo:',
  '[
      {"letra": "A", "texto": "prazo equivalente à metade da pena aplicada."},
      {"letra": "B", "texto": "prazo igual ao da pena aplicada."},
      {"letra": "C", "texto": "dobro do prazo da pena aplicada."},
      {"letra": "D", "texto": "triplo do prazo da pena aplicada."},
      {"letra": "E", "texto": "prazo fixo de 5 anos, somente em caso de reincidência."}
    ]'::jsonb,
  'C',
  'Art. 1º, § 5º da Lei nº 9.455/1997: a perda do cargo, função ou emprego público e a interdição para seu exercício pelo DOBRO do prazo da pena aplicada são efeitos automáticos da condenação.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'De acordo com a Lei nº 9.455/1997 (Lei de Tortura), a condenação acarretará a perda do cargo, função ou emprego público e a interdição para seu exercício pelo:'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- >>> Lei dos Crimes Hediondos (Lei nº 8.072/1990) [ALTA] — questões

-- Q04 (ext_hediondos) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8362a26f-1223-444d-9d9d-22ea2794d249',
  m.id,
  NULL,
  'Lei dos Crimes Hediondos (Lei nº 8.072/1990)',
  'Sobre a prisão temporária nos crimes hediondos e equiparados (Lei nº 8.072/1990), assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "Terá o prazo de 5 dias, prorrogável por igual período."},
      {"letra": "B", "texto": "Terá o prazo de 15 dias, improrrogável."},
      {"letra": "C", "texto": "Terá o prazo de 30 dias, prorrogável por igual período em caso de extrema e comprovada necessidade."},
      {"letra": "D", "texto": "Não é admitida nos crimes hediondos, apenas a prisão preventiva."},
      {"letra": "E", "texto": "Terá o prazo de 60 dias, prorrogável por mais 60 dias."}
    ]'::jsonb,
  'C',
  'Art. 2º, § 4º da Lei nº 8.072/1990: a prisão temporária nos crimes hediondos e equiparados tem prazo de 30 dias, prorrogável por igual período em caso de extrema e comprovada necessidade.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a prisão temporária nos crimes hediondos e equiparados (Lei nº 8.072/1990), assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Lei de Abuso de Autoridade (Lei nº 13.869/2019) [ALTA] — flashcards

-- F01 (ext_abuso_autoridade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '68cb7ea9-8ae8-4ccb-a3f5-3b762641370b',
  m.id,
  NULL,
  'Qual o elemento subjetivo (dolo específico) exigido em TODOS os crimes de Abuso de Autoridade (Art. 1º, § 1º)?',
  'A finalidade específica de prejudicar outrem, beneficiar a si mesmo ou a terceiro, ou agir por mero capricho ou satisfação pessoal. (Não existe crime culposo nem ''divergência na interpretação da lei'' — crime de hermenêutica é atípico).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o elemento subjetivo (dolo específico) exigido em TODOS os crimes de Abuso de Autoridade (Art. 1º, § 1º)?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F02 (ext_abuso_autoridade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '132a85fb-9f3b-4eb9-a801-f4aac2d2df9a',
  m.id,
  NULL,
  'Quais as penas restritivas de direitos previstas na Lei de Abuso de Autoridade?',
  '1) Prestação de serviços à comunidade ou a entidades públicas; 2) Suspensão do exercício do cargo, da função ou do mandato, pelo prazo de 1 a 6 meses, com a perda dos vencimentos e vantagens.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as penas restritivas de direitos previstas na Lei de Abuso de Autoridade?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F03 (ext_abuso_autoridade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '182a33f5-b9db-49bc-9f1e-e973c85655fe',
  m.id,
  NULL,
  'A perda do cargo/mandato ou inabilitação por 1 a 5 anos é efeito automático da condenação na Lei 13.869/2019?',
  'NÃO. É efeito condicionado à REINCIDÊNCIA em crime de abuso de autoridade e deve ser motivadamente declarado na sentença (Art. 4º, parágrafo único).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A perda do cargo/mandato ou inabilitação por 1 a 5 anos é efeito automático da condenação na Lei 13.869/2019?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F04 (ext_abuso_autoridade)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c5b7cdcc-4b0c-49c7-b088-8c9cb56df05e',
  m.id,
  NULL,
  'Quando ocorre o crime de violação de prerrogativas do advogado (Art. 7º-B)?',
  'Incluído na Lei 8.906/94 (Estatuto da OAB) pela Lei 13.869/2019: violar direito ou prerrogativa do advogado (ex.: negar vista de autos ou comunicação reservada).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quando ocorre o crime de violação de prerrogativas do advogado (Art. 7º-B)?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- >>> Lei de Tortura (Lei nº 9.455/1997) [ALTA] — flashcards

-- F05 (ext_tortura)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '49665217-7625-4b4e-97cc-362c1d4a0080',
  m.id,
  NULL,
  'A tortura no Brasil é crime próprio (só agente público) ou crime comum?',
  'Em regra, é crime COMUM (qualquer pessoa pode praticar). A exceção é a tortura-castigo/guarda/autoridade (Art. 1º, II), que é crime próprio (exige guarda, poder ou autoridade).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A tortura no Brasil é crime próprio (só agente público) ou crime comum?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F06 (ext_tortura)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c166455e-e90d-4ab5-b313-98460fabd379',
  m.id,
  NULL,
  'Quais as consequências automáticas da condenação por crime de tortura (Art. 1º, § 5º)?',
  'Perda do cargo, função ou emprego público E interdição para seu exercício pelo DOBRO do prazo da pena aplicada. (Atenção: diferente da Lei de Abuso de Autoridade, aqui É EFEITO AUTOMÁTICO).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as consequências automáticas da condenação por crime de tortura (Art. 1º, § 5º)?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F07 (ext_tortura)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '2441bc52-0389-4959-9dc8-947acbf1a1d6',
  m.id,
  NULL,
  'O crime de tortura-omissão (deixar de evitar ou apurar quando tinha o dever) tem a mesma pena da tortura ativa?',
  'NÃO. Tortura ativa: reclusão de 2 a 8 anos (inafiançável e insuscetível de graça/anistia). Tortura-omissão (§ 2º): detenção de 1 a 4 anos.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O crime de tortura-omissão (deixar de evitar ou apurar quando tinha o dever) tem a mesma pena da tortura ativa?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- >>> Lei dos Crimes Hediondos (Lei nº 8.072/1990) [ALTA] — flashcards

-- F08 (ext_hediondos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '6d8e940e-7cdf-4762-b80f-b270c88064f0',
  m.id,
  NULL,
  'Qual o critério adotado pelo Brasil para definir um crime como hediondo?',
  'Critério LEGAL (rol taxativo previsto em lei). O juiz não pode declarar um crime hediondo apenas pela gravidade do caso concreto.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o critério adotado pelo Brasil para definir um crime como hediondo?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F09 (ext_hediondos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'f50617a5-8504-4826-8b35-bac15fd8fafa',
  m.id,
  NULL,
  'Qual o prazo máximo da prisão temporária em crimes hediondos e equiparados?',
  '30 dias, prorrogável por igual período (+30 dias) em caso de extrema e comprovada necessidade. (Regra geral nos crimes comuns da Lei 7.960/89: 5 + 5 dias).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o prazo máximo da prisão temporária em crimes hediondos e equiparados?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

-- F10 (ext_hediondos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'ed0ff1ed-c29c-4971-b142-91fedd44ac1c',
  m.id,
  NULL,
  'Os crimes hediondos são imprescritíveis?',
  'NÃO. São inafiançáveis e insuscetíveis de graça, anistia e indulto, mas PRESCREVEM normalmente.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'extravagante' OR m.nome = 'Legislação Extravagante')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Os crimes hediondos são imprescritíveis?'
  )
ORDER BY (m.slug = 'extravagante') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'extravagante';
