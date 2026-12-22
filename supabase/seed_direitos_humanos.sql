-- =============================================================================
-- Missão PMPE 2026 — Seed: Direitos Humanos
-- =============================================================================
-- Disciplina ....: Direitos Humanos
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Declaração Universal dos Direitos Humanos (DUDH - 1948) [ALTA]
--                  Teoria Geral, Características e Dimensões dos Direitos Humanos [ALTA]
--                  Direitos Humanos e Atuação Policial (Uso da Força) [ALTA]
-- Conteúdo ......: 9 flashcards + 5 questões (com gabarito e comentário)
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
--   ou: psql "$DATABASE_URL" -f supabase/seed_direitos_humanos.sql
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
  '538be1e2-b30d-4a08-ac34-3483c646028c',
  'Direitos Humanos',
  'direitos-humanos',
  '#8b5cf6',
  1,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'direitos-humanos'
     OR nome = 'Direitos Humanos'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Declaração Universal dos Direitos Humanos (DUDH - 1948) [ALTA] — questões

-- Q01 (dh_dudh) — gabarito D — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'c674abea-3b77-4b6b-b8cf-89838170e23f',
  m.id,
  NULL,
  'Declaração Universal dos Direitos Humanos (DUDH - 1948)',
  'Sobre a Declaração Universal dos Direitos Humanos (DUDH) de 1948, assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "Foi adotada como tratado internacional vinculante, exigindo ratificação pelo Congresso Nacional de cada país."},
      {"letra": "B", "texto": "Permite a restrição do direito de não ser submetido à tortura em situações excepcionais de estado de sítio."},
      {"letra": "C", "texto": "Estabelece que o direito de procurar e gozar asilo em outros países pode ser invocado mesmo em caso de perseguição legitimamente motivada por crimes de direito comum."},
      {"letra": "D", "texto": "Foi adotada por meio de Resolução da Assembleia Geral da ONU e consagra a presunção de inocência até que a culpabilidade seja provada de acordo com a lei em julgamento público."},
      {"letra": "E", "texto": "Reconhece a escravidão apenas quando praticada como sanção penal decorrente de sentença transitada em julgado."}
    ]'::jsonb,
  'D',
  'A DUDH é formalmente uma Resolução da Assembleia Geral da ONU (não é tratado). Além disso, seu Art. 11 consagra expressamente a presunção de inocência. Tortura e escravidão são proibidas de forma absoluta.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Declaração Universal dos Direitos Humanos (DUDH) de 1948, assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- Q02 (dh_dudh) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'cad710c6-c60b-4f29-8323-474d01a4c069',
  m.id,
  NULL,
  'Declaração Universal dos Direitos Humanos (DUDH - 1948)',
  'Conforme a Declaração Universal dos Direitos Humanos (Art. 1º), todos os seres humanos nascem:',
  '[
      {"letra": "A", "texto": "iguais perante a lei, porém diferenciados em dignidade conforme a origem social."},
      {"letra": "B", "texto": "livres e iguais em dignidade e direitos, devendo agir uns para com os outros com espírito de fraternidade."},
      {"letra": "C", "texto": "submetidos às leis do Estado, com direitos limitados à nacionalidade de origem."},
      {"letra": "D", "texto": "livres e com direitos adquiridos apenas após atingirem a maioridade civil."},
      {"letra": "E", "texto": "iguais em deveres, mas com direitos proporcionais à sua contribuição econômica."}
    ]'::jsonb,
  'B',
  'Literalidade do Art. 1º da DUDH: ''Todos os seres humanos nascem livres e iguais em dignidade e direitos. São dotados de razão e consciência e devem agir em relação uns aos outros com espírito de fraternidade.''',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Conforme a Declaração Universal dos Direitos Humanos (Art. 1º), todos os seres humanos nascem:'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- >>> Teoria Geral, Características e Dimensões dos Direitos Humanos [ALTA] — questões

-- Q03 (dh_geracoes_caracteristicas) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b2224c07-6b8f-4473-9c3e-a3c76ec80a2a',
  m.id,
  NULL,
  'Teoria Geral, Características e Dimensões dos Direitos Humanos',
  'Os direitos humanos de segunda dimensão (ou geração) caracterizam-se primordialmente:',
  '[
      {"letra": "A", "texto": "por exigirem abstenção do Estado (prestações negativas) em favor da liberdade individual."},
      {"letra": "B", "texto": "por compreenderem os direitos sociais, econômicos e culturais, demandando prestações positivas do Estado."},
      {"letra": "C", "texto": "por protegerem exclusivamente interesses difusos, como o meio ambiente ecologicamente equilibrado."},
      {"letra": "D", "texto": "por tratarem de engenharia genética e bioética."},
      {"letra": "E", "texto": "por terem surgido com o iluminismo e as revoluções liberais do século XVIII."}
    ]'::jsonb,
  'B',
  '1ª dimensão = liberdades/negativos (civis e políticos). 2ª dimensão = igualdade/positivos (sociais, econômicos e culturais). 3ª dimensão = fraternidade/difusos e coletivos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Os direitos humanos de segunda dimensão (ou geração) caracterizam-se primordialmente:'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- Q04 (dh_geracoes_caracteristicas) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '725d2259-29f0-4842-863d-6b801c94ed58',
  m.id,
  NULL,
  'Teoria Geral, Características e Dimensões dos Direitos Humanos',
  'De acordo com a Constituição Federal (Art. 5º, § 3º) e a jurisprudência do STF, os tratados internacionais sobre direitos humanos aprovados pelo rito ordinário (sem o quórum qualificado de 3/5 em dois turnos em cada Casa) possuem status de:',
  '[
      {"letra": "A", "texto": "Emenda Constitucional."},
      {"letra": "B", "texto": "Lei Ordinária."},
      {"letra": "C", "texto": "Norma Supralegal (acima das leis e abaixo da Constituição)."},
      {"letra": "D", "texto": "Decreto Autônomo."},
      {"letra": "E", "texto": "Norma Infralegal."}
    ]'::jsonb,
  'C',
  'Regra clássica de prova: rito qualificado (2 turnos, 3/5, cada Casa) = Emenda Constitucional. Rito comum = Supralegal (tese do STF no RE 466.343).',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'De acordo com a Constituição Federal (Art. 5º, § 3º) e a jurisprudência do STF, os tratados internacionais sobre direitos humanos aprovados pelo rito ordinário (sem o quórum qualificado de 3/5 em dois turnos em cada Casa) possuem status de:'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- >>> Direitos Humanos e Atuação Policial (Uso da Força) [ALTA] — questões

-- Q05 (dh_uso_forca_pndh) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '81a48a04-040e-46fd-807d-f6f259f1dd6d',
  m.id,
  NULL,
  'Direitos Humanos e Atuação Policial (Uso da Força)',
  'Nos termos da Lei nº 13.060/2014, que disciplina o uso dos instrumentos de menor potencial ofensivo pelos agentes de segurança pública, NÃO é legítimo o uso de arma de fogo:',
  '[
      {"letra": "A", "texto": "para conter agressor armado que efetue disparos contra a equipe policial."},
      {"letra": "B", "texto": "em legítima defesa de terceiro contra perigo iminente de morte."},
      {"letra": "C", "texto": "contra pessoa em fuga que esteja desarmada ou que não represente risco imediato de morte ou de lesão aos agentes de segurança pública ou a terceiros."},
      {"letra": "D", "texto": "quando indispensável para repelir ameaça letal atual e injusta."},
      {"letra": "E", "texto": "após esgotados os meios menos lesivos diante de agressão grave iminente."}
    ]'::jsonb,
  'C',
  'Art. 2º, parágrafo único, I, da Lei nº 13.060/2014: é vedado o uso de arma de fogo contra pessoa em fuga que esteja desarmada ou que não represente risco imediato de morte ou lesão.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Nos termos da Lei nº 13.060/2014, que disciplina o uso dos instrumentos de menor potencial ofensivo pelos agentes de segurança pública, NÃO é legítimo o uso de arma de fogo:'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Declaração Universal dos Direitos Humanos (DUDH - 1948) [ALTA] — flashcards

-- F01 (dh_dudh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '9f0a7524-25ca-4ea8-9f60-5d536e9cbfd3',
  m.id,
  NULL,
  'Qual a natureza jurídica da DUDH (1948)?',
  'É uma Resolução da Assembleia Geral da ONU (não é um tratado formal). Portanto, não possui força vinculante originária de tratado, mas ganhou força obrigatória pela via costumeira e interpretativa.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a natureza jurídica da DUDH (1948)?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F02 (dh_dudh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '47cd4099-cf7d-4f9a-827f-d67d09ac3e68',
  m.id,
  NULL,
  'O que prevê o Art. 1º da DUDH sobre liberdade e igualdade?',
  'Todos os seres humanos nascem livres e iguais em dignidade e direitos. São dotados de razão e consciência e devem agir em relação uns aos outros com espírito de fraternidade.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que prevê o Art. 1º da DUDH sobre liberdade e igualdade?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F03 (dh_dudh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'f0245874-407d-4851-a53d-28ab806dc8e0',
  m.id,
  NULL,
  'A DUDH admite tortura ou tratamento cruel em casos de guerra ou terrorismo?',
  'Não. Art. 5º: Ninguém será submetido à tortura, nem a tratamento ou castigo cruel, desumano ou degradante (vedação absoluta).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A DUDH admite tortura ou tratamento cruel em casos de guerra ou terrorismo?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F04 (dh_dudh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'b639fca4-d9f6-4519-ac22-ba6a6d31d4c9',
  m.id,
  NULL,
  'O direito de asilo previsto na DUDH (Art. 14) aplica-se a crimes comuns?',
  'Não. Esse direito não pode ser invocado em caso de perseguição legitimamente motivada por crimes de direito comum ou por atos contrários aos objetivos e princípios das Nações Unidas.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O direito de asilo previsto na DUDH (Art. 14) aplica-se a crimes comuns?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- >>> Teoria Geral, Características e Dimensões dos Direitos Humanos [ALTA] — flashcards

-- F05 (dh_geracoes_caracteristicas)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '5beea2cd-f9f1-4d35-8af8-f7442f704736',
  m.id,
  NULL,
  'Quais as principais características dos Direitos Humanos?',
  'Historicidade, Universalidade, Inalienabilidade, Imprescritibilidade, Irrenunciabilidade, Relatividade (não são absolutos), Indisponibilidade e Vedação ao Retrocesso.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as principais características dos Direitos Humanos?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F06 (dh_geracoes_caracteristicas)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '529c8b57-c953-47af-b16d-4eeed6e8acdb',
  m.id,
  NULL,
  'Resumo das 3 primeiras gerações/dimensões dos Direitos Humanos (Lema da Rev. Francesa):',
  '1ª Dimensão (Liberdade): direitos civis e políticos (prestações negativas do Estado). 2ª Dimensão (Igualdade): direitos sociais, econômicos e culturais (prestações positivas). 3ª Dimensão (Fraternidade): direitos difusos e coletivos (meio ambiente, paz, autodeterminação).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Resumo das 3 primeiras gerações/dimensões dos Direitos Humanos (Lema da Rev. Francesa):'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F07 (dh_geracoes_caracteristicas)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'af08fd95-67df-41e2-a415-333ae7a9ecff',
  m.id,
  NULL,
  'Qual o status hierárquico dos tratados internacionais de Direitos Humanos no Brasil (Art. 5º, § 3º da CF e STF)?',
  'Aprovados em 2 turnos por 3/5 em cada Casa do Congresso = Equivalem a EMENDA CONSTITUCIONAL. Aprovados pelo rito comum = Status SUPRALEGAL (acima das leis, abaixo da Constituição).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o status hierárquico dos tratados internacionais de Direitos Humanos no Brasil (Art. 5º, § 3º da CF e STF)?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- >>> Direitos Humanos e Atuação Policial (Uso da Força) [ALTA] — flashcards

-- F08 (dh_uso_forca_pndh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '301d29ce-a950-412f-b102-c00fe064919f',
  m.id,
  NULL,
  'Quais são os 3 princípios básicos do uso da força pela polícia (ONU / Código de Conduta)?',
  'Legalidade, Necessidade e Proporcionalidade (além da moderação/conveniência).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais são os 3 princípios básicos do uso da força pela polícia (ONU / Código de Conduta)?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

-- F09 (dh_uso_forca_pndh)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e5760218-0bba-4476-9357-9a77419515bf',
  m.id,
  NULL,
  'Segundo a Lei nº 13.060/2014 (uso de instrumentos de menor potencial ofensivo), quando o uso de arma de fogo é legítimo?',
  'Apenas em casos de legítima defesa própria ou de terceiro contra perigo iminente de morte ou lesão grave (vedado contra pessoa em fuga desarmada que não represente risco imediato).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direitos-humanos' OR m.nome = 'Direitos Humanos')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Segundo a Lei nº 13.060/2014 (uso de instrumentos de menor potencial ofensivo), quando o uso de arma de fogo é legítimo?'
  )
ORDER BY (m.slug = 'direitos-humanos') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'direitos-humanos';
