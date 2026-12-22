-- =============================================================================
-- Missão PMPE 2026 — Seed: Direito Constitucional
-- =============================================================================
-- Disciplina ....: Direito Constitucional
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Direitos e Deveres Individuais e Coletivos (Art. 5º) [ALTA]
--                  Segurança Pública (Art. 144 da CF/88) [ALTA]
--                  Direitos de Nacionalidade e Direitos Políticos (Arts. 12 a 16) [MÉDIA]
-- Conteúdo ......: 14 flashcards + 5 questões (com gabarito e comentário)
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
--     (se já existir com outro slug, ex.: "constitucional", ela é reaproveitada
--     pelo nome e seus atributos atuais são preservados)
--   - questões: não insere se já existir questão com o mesmo enunciado
--   - flashcards: não insere se já existir flashcard com a mesma frente
--   - IDs são UUID fixos; se preferir que o banco gere, troque o literal por
--     gen_random_uuid() (o script continua funcionando).
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_direito_constitucional.sql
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
  'eaaa0e4e-3232-40e3-a4f0-2f0d7c9d44d2',
  'Direito Constitucional',
  'direito-constitucional',
  '#3b82f6',
  2,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'direito-constitucional'
     OR nome = 'Direito Constitucional'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Direitos e Deveres Individuais e Coletivos (Art. 5º) [ALTA] — questões

-- Q01 (dc_art5) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7b70536f-6b0f-4524-a0b7-66d20c71d885',
  m.id,
  NULL,
  'Direitos e Deveres Individuais e Coletivos (Art. 5º)',
  'Sobre a inviolabilidade de domicílio prevista no Art. 5º, XI, da Constituição Federal, assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "A entrada na residência por determinação judicial pode ocorrer a qualquer hora do dia ou da noite."},
      {"letra": "B", "texto": "A casa é asilo inviolável do indivíduo, ninguém nela podendo penetrar sem consentimento do morador, salvo em caso de flagrante delito ou desastre, ou para prestar socorro, ou, durante o dia, por determinação judicial."},
      {"letra": "C", "texto": "Apenas em caso de flagrante delito a autoridade policial pode ingressar no domicílio durante a noite sem consentimento."},
      {"letra": "D", "texto": "Durante a noite, é permitida a entrada mediante determinação da autoridade policial para cumprimento de busca e apreensão."},
      {"letra": "E", "texto": "Em caso de desastre, o ingresso sem consentimento só é permitido durante o período diurno."}
    ]'::jsonb,
  'B',
  'Literalidade do Art. 5º, XI da CF/88. Flagrante, desastre e socorro podem ocorrer a qualquer hora (dia ou noite); determinação judicial, apenas durante o dia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a inviolabilidade de domicílio prevista no Art. 5º, XI, da Constituição Federal, assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- Q02 (dc_art5) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8b71f04b-3ee4-495a-b280-f430f23f3465',
  m.id,
  NULL,
  'Direitos e Deveres Individuais e Coletivos (Art. 5º)',
  'Conforme a Constituição Federal, constitui crime inafiançável e imprescritível, sujeito à pena de reclusão, nos termos da lei:',
  '[
      {"letra": "A", "texto": "a prática da tortura."},
      {"letra": "B", "texto": "o tráfico ilícito de entorpecentes e drogas afins."},
      {"letra": "C", "texto": "a prática do racismo."},
      {"letra": "D", "texto": "o terrorismo."},
      {"letra": "E", "texto": "os crimes hediondos."}
    ]'::jsonb,
  'C',
  'Pegadinha clássica! Tortura, tráfico, terrorismo e hediondos (3TH) são inafiançáveis e insuscetíveis de graça/anistia, mas NÃO são imprescritíveis. Imprescritíveis + inafiançáveis são apenas Racismo e Ação de grupos armados (RAÇÃO).',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Conforme a Constituição Federal, constitui crime inafiançável e imprescritível, sujeito à pena de reclusão, nos termos da lei:'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- >>> Segurança Pública (Art. 144 da CF/88) [ALTA] — questões

-- Q03 (dc_seguranca_publica) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a7244dff-0ee5-4019-abde-c429642c4c9e',
  m.id,
  NULL,
  'Segurança Pública (Art. 144 da CF/88)',
  'Nos termos do Art. 144 da Constituição Federal, às polícias militares cabem:',
  '[
      {"letra": "A", "texto": "as funções de polícia judiciária e a apuração de infrações penais comuns."},
      {"letra": "B", "texto": "o patrulhamento ostensivo das rodovias federais."},
      {"letra": "C", "texto": "a polícia ostensiva e a preservação da ordem pública."},
      {"letra": "D", "texto": "a segurança dos estabelecimentos penais estaduais."},
      {"letra": "E", "texto": "as atividades de defesa civil com exclusividade."}
    ]'::jsonb,
  'C',
  'Art. 144, § 5º: Às polícias militares cabem a polícia ostensiva e a preservação da ordem pública; aos corpos de bombeiros militares, além das atribuições definidas em lei, incumbe a execução de atividades de defesa civil.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Nos termos do Art. 144 da Constituição Federal, às polícias militares cabem:'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- Q04 (dc_seguranca_publica) — gabarito B — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '36dd6883-9ab8-4182-9e47-e7b8202cc73d',
  m.id,
  NULL,
  'Segurança Pública (Art. 144 da CF/88)',
  'Em relação à segurança pública e à subordinação das forças estaduais (Art. 144, § 6º), é correto afirmar que as polícias militares e os corpos de bombeiros militares são forças auxiliares e reserva:',
  '[
      {"letra": "A", "texto": "das Forças Armadas (Exército, Marinha e Aeronáutica), subordinando-se aos respectivos Ministros."},
      {"letra": "B", "texto": "do Exército, subordinando-se, juntamente com as polícias civis e as polícias penais estaduais e distrital, aos Governadores dos Estados, do Distrito Federal e dos Territórios."},
      {"letra": "C", "texto": "da Polícia Federal, subordinando-se ao Ministro da Justiça."},
      {"letra": "D", "texto": "do Exército, subordinando-se diretamente ao Presidente da República."},
      {"letra": "E", "texto": "da Marinha e do Exército, subordinando-se aos Secretários de Segurança Pública."}
    ]'::jsonb,
  'B',
  'Atenção à pegadinha: a CF/88 diz especificamente que PM e CBM são forças auxiliares e reserva do EXÉRCITO (e não das Forças Armadas como um todo), e se subordinam aos Governadores.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em relação à segurança pública e à subordinação das forças estaduais (Art. 144, § 6º), é correto afirmar que as polícias militares e os corpos de bombeiros militares são forças auxiliares e reserva:'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- >>> Direitos de Nacionalidade e Direitos Políticos (Arts. 12 a 16) [MÉDIA] — questões

-- Q05 (dc_nacionalidade_politicos) — gabarito D — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '61058734-d603-4c8f-85fe-daee823497d8',
  m.id,
  NULL,
  'Direitos de Nacionalidade e Direitos Políticos (Arts. 12 a 16)',
  'De acordo com o Art. 12, § 3º, da Constituição Federal, NÃO é cargo privativo de brasileiro nato:',
  '[
      {"letra": "A", "texto": "Presidente da Câmara dos Deputados."},
      {"letra": "B", "texto": "Ministro do Supremo Tribunal Federal."},
      {"letra": "C", "texto": "Oficial das Forças Armadas."},
      {"letra": "D", "texto": "Ministro de Estado da Justiça."},
      {"letra": "E", "texto": "Ministro de Estado da Defesa."}
    ]'::jsonb,
  'D',
  'Pelo mnemônico MP3.COM, o Ministro de Estado privativo de brasileiro nato é o da DEFESA, e não o da Justiça.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'De acordo com o Art. 12, § 3º, da Constituição Federal, NÃO é cargo privativo de brasileiro nato:'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Direitos e Deveres Individuais e Coletivos (Art. 5º) [ALTA] — flashcards

-- F01 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e5a7f9d1-29f0-4e57-bc47-15dd7eb64a6b',
  m.id,
  NULL,
  'Quais são as 4 exceções constitucionais à inviolabilidade do domicílio (Art. 5º, XI)?',
  'Flagrante delito, desastre, para prestar socorro (a qualquer hora do dia ou da noite) ou por determinação judicial (apenas durante o dia).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais são as 4 exceções constitucionais à inviolabilidade do domicílio (Art. 5º, XI)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F02 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'a6b6174d-2d39-45a6-b6a8-6d310f1558fb',
  m.id,
  NULL,
  'Quais os crimes considerados INB (Imprescritíveis e Inafiançáveis) na Constituição?',
  'RAÇÃO: Racismo e Ação de grupos armados, civis ou militares, contra a ordem constitucional e o Estado Democrático.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais os crimes considerados INB (Imprescritíveis e Inafiançáveis) na Constituição?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F03 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e135bebf-62a3-490d-a20a-a5f96ac6c41f',
  m.id,
  NULL,
  'Quais os crimes considerados 3TH (Inafiançáveis e Insuscetíveis de Graça ou Anistia)?',
  'Tortura, Tráfico ilícito de entorpecentes, Terrorismo e crimes definidos como Hediondos. (Atenção: não são imprescritíveis).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais os crimes considerados 3TH (Inafiançáveis e Insuscetíveis de Graça ou Anistia)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F04 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '7847585b-8326-4d2a-925c-981c1623b8c1',
  m.id,
  NULL,
  'Qual o requisito para o direito de reunião (Art. 5º, XVI)?',
  'Reunião pacífica, sem armas, em locais abertos ao público, desde que não frustre outra reunião anteriormente convocada para o mesmo local, sendo exigido apenas prévio aviso à autoridade competente (independentemente de autorização).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual o requisito para o direito de reunião (Art. 5º, XVI)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F05 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e5c28373-0d40-4db6-b709-ed1f88af57ea',
  m.id,
  NULL,
  'Quando a autoridade pode usar propriedade particular em caso de iminente perigo público (Requisição Administrativa - Art. 5º, XXV)?',
  'Independentemente de autorização judicial, assegurada ao proprietário indenização ulterior (posterior), SE houver dano.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quando a autoridade pode usar propriedade particular em caso de iminente perigo público (Requisição Administrativa - Art. 5º, XXV)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F06 (dc_art5)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'fab70744-d472-4142-8845-fd5a7e343dd4',
  m.id,
  NULL,
  'A casa pode ser violada sem mandado judicial durante a noite em caso de crime permanente?',
  'Sim, desde que haja flagrante delito (ex.: tráfico ou sequestro) amparado por fundadas razões (STF Tema 280), pois o flagrante é exceção que autoriza o ingresso a qualquer hora.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A casa pode ser violada sem mandado judicial durante a noite em caso de crime permanente?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- >>> Segurança Pública (Art. 144 da CF/88) [ALTA] — flashcards

-- F07 (dc_seguranca_publica)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '67082471-bfe5-4d86-a9c1-f698a0d421bf',
  m.id,
  NULL,
  'Quais órgãos compõem a Segurança Pública no rol taxativo do Art. 144 da CF/88?',
  'PF, PRF, PFF, Polícias Civis, Polícias Militares, Corpos de Bombeiros Militares e Polícias Penais (federal, estaduais e distrital). Atenção: Guardas Municipais NÃO integram o rol dos incisos, estão no § 8º.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais órgãos compõem a Segurança Pública no rol taxativo do Art. 144 da CF/88?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F08 (dc_seguranca_publica)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'e5a8a22c-826f-4fff-b150-269341097434',
  m.id,
  NULL,
  'A quem compete a polícia ostensiva e a preservação da ordem pública?',
  'Às Polícias Militares (Art. 144, § 5º).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A quem compete a polícia ostensiva e a preservação da ordem pública?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F09 (dc_seguranca_publica)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '30cb2d3f-c074-4b96-8b4d-6304b5b0ce67',
  m.id,
  NULL,
  'A quem se subordinam as Polícias Militares, os Corpos de Bombeiros Militares e as Polícias Civis?',
  'Aos Governadores dos Estados, do Distrito Federal e dos Territórios (Art. 144, § 6º).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'A quem se subordinam as Polícias Militares, os Corpos de Bombeiros Militares e as Polícias Civis?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F10 (dc_seguranca_publica)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '4936d0e1-658a-47b1-b10a-ec2544c3bc5e',
  m.id,
  NULL,
  'Qual a função das Polícias Penais (criadas pela EC 104/2019)?',
  'A segurança dos estabelecimentos penais (Art. 144, § 5º-A).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a função das Polícias Penais (criadas pela EC 104/2019)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F11 (dc_seguranca_publica)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '592fab93-3285-4d6a-9d35-542331dd7a47',
  m.id,
  NULL,
  'As Polícias Militares e Corpos de Bombeiros Militares são forças auxiliares e reserva de qual instituição?',
  'Do Exército (Art. 144, § 6º).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'As Polícias Militares e Corpos de Bombeiros Militares são forças auxiliares e reserva de qual instituição?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- >>> Direitos de Nacionalidade e Direitos Políticos (Arts. 12 a 16) [MÉDIA] — flashcards

-- F12 (dc_nacionalidade_politicos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '91b75c77-5fa9-4214-a9d9-08939a68274d',
  m.id,
  NULL,
  'Quais cargos são PRIVATIVOS de brasileiro nato (MP3.COM)?',
  'Ministro do STF; Presidente e Vice da República; Presidente da Câmara dos Deputados; Presidente do Senado Federal; Carreira diplomática; Oficial das Forças Armadas; Ministro de Estado da Defesa.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais cargos são PRIVATIVOS de brasileiro nato (MP3.COM)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F13 (dc_nacionalidade_politicos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c34f8627-01b2-4717-a21e-7bfe788b8a63',
  m.id,
  NULL,
  'Quando o brasileiro nato ou naturalizado pode ser extraditado?',
  'Nato: NUNCA. Naturalizado: por crime comum praticado ANTES da naturalização, ou por comprovado envolvimento em tráfico ilícito de entorpecentes e drogas afins, na forma da lei (a qualquer tempo).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quando o brasileiro nato ou naturalizado pode ser extraditado?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

-- F14 (dc_nacionalidade_politicos)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '57a74923-e551-4dfd-a340-b49c72c7e899',
  m.id,
  NULL,
  'Quais as idades mínimas de elegibilidade (Art. 14, § 3º, VI)?',
  '18 anos: Vereador. 21 anos: Deputado (Fed/Est/Dist), Prefeito, Vice-Prefeito e Juiz de Paz. 30 anos: Governador e Vice. 35 anos: Presidente, Vice e Senador.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'direito-constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Quais as idades mínimas de elegibilidade (Art. 14, § 3º, VI)?'
  )
ORDER BY (m.slug = 'direito-constitucional') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'direito-constitucional';
