-- =============================================================================
-- Missão PMPE 2026 — Seed: Exercícios de Pares (Associação 5x5)
-- =============================================================================
-- Tabela usada (schema public): exercicios_pares
--   - id uuid PK (default gen_random_uuid())
--   - materia_id uuid NOT NULL -> public.materias(id) ON DELETE CASCADE
--   - unidade_id uuid NULL -> public.jornada_unidades(id) ON DELETE SET NULL
--   - titulo text NOT NULL
--   - pares jsonb NOT NULL (o app espera [{ "esq": "...", "dir": "..." }, ...])
--   - created_at timestamptz NOT NULL DEFAULT now()
--
-- Conteúdo ......: 5 exercícios (5 pares cada)
--   - O campo "dificuldade" do JSON de origem não é persistido porque a tabela
--     exercicios_pares não possui essa coluna.
--   - As chaves "esquerda"/"direita" do JSON de origem são gravadas como
--     "esq"/"dir", formato lido por src/components/exercicios/ParesGame.tsx e
--     tipado em src/types/database.ts (ParItem).
--   - unidade_id fica NULL (o app não usa jornada_unidades aqui).
--
-- Idempotência (pode rodar quantas vezes quiser):
--   - matéria: vinculada por slug ou nome; reaproveita a matéria existente
--     (inclui fallback de "raciocinio-logico" para o slug real "rlm" /
--     nome "Raciocínio Lógico")
--   - exercício: não insere se já existir exercício com o mesmo titulo
--   - IDs são UUID fixos; se preferir que o banco gere, troque o literal por
--     gen_random_uuid() (o script continua funcionando).
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_exercicios_pares.sql
--
-- Não requer migration se a tabela exercicios_pares já existir conforme o
-- README (colunas listadas acima).
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- E1 — Prazos e Conceitos — Lei Maria da Penha & ECA (matéria: legislacao-obrigatoria-pe-2026)
-- -----------------------------------------------------------------------------
INSERT INTO public.exercicios_pares
  (id, materia_id, unidade_id, titulo, pares, created_at)
SELECT
  'e935e2ae-36d1-4d05-bd93-6861c1b820fb',
  m.id,
  NULL,
  'Prazos e Conceitos — Lei Maria da Penha & ECA',
  '[
      {"esq": "Violência Vicária (Lei 15.384/2026)", "dir": "Atingir a mulher agredindo dependente ou rede de apoio"},
      {"esq": "Auxílio-aluguel (LMP)", "dir": "Até 6 meses (prorrogável por igual período)"},
      {"esq": "Internação Provisória (ECA)", "dir": "Até 45 dias improrrogáveis"},
      {"esq": "Internação Socioeducativa (ECA)", "dir": "Máximo de 3 anos (liberação compulsória aos 21)"},
      {"esq": "Bizu 3-6-18 (Acolhimento ECA)", "dir": "3m reavaliação / 6m relatório / 18m limite ordinário"}
    ]'::jsonb,
  now()
FROM public.materias m
WHERE (m.slug = 'legislacao-obrigatoria-pe-2026' OR m.nome = 'Legislação Obrigatória PE 2026')
  AND NOT EXISTS (
    SELECT 1
    FROM public.exercicios_pares e
    WHERE e.titulo = 'Prazos e Conceitos — Lei Maria da Penha & ECA'
  )
ORDER BY
  (m.slug = 'legislacao-obrigatoria-pe-2026') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- E2 — Art. 5º e Segurança Pública (CF/88) (matéria: constitucional)
-- -----------------------------------------------------------------------------
INSERT INTO public.exercicios_pares
  (id, materia_id, unidade_id, titulo, pares, created_at)
SELECT
  '8f75315c-c263-4205-ba08-d31af2fa0242',
  m.id,
  NULL,
  'Art. 5º e Segurança Pública (CF/88)',
  '[
      {"esq": "RAÇÃO (Art. 5º)", "dir": "Inafiançáveis e Imprescritíveis (Racismo e Ação Armada)"},
      {"esq": "3TH (Art. 5º)", "dir": "Inafiançáveis e sem graça/anistia (mas prescrevem)"},
      {"esq": "MP3.COM", "dir": "Cargos privativos de brasileiro nato"},
      {"esq": "Polícia Militar (Art. 144, § 5º)", "dir": "Polícia ostensiva e preservação da ordem pública"},
      {"esq": "Polícia Penal (EC 104/2019)", "dir": "Segurança dos estabelecimentos penais"}
    ]'::jsonb,
  now()
FROM public.materias m
WHERE (m.slug = 'constitucional' OR m.nome = 'Direito Constitucional')
  AND NOT EXISTS (
    SELECT 1
    FROM public.exercicios_pares e
    WHERE e.titulo = 'Art. 5º e Segurança Pública (CF/88)'
  )
ORDER BY
  (m.slug = 'constitucional') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- E3 — Segurança da Informação e Atalhos (matéria: informatica)
-- -----------------------------------------------------------------------------
INSERT INTO public.exercicios_pares
  (id, materia_id, unidade_id, titulo, pares, created_at)
SELECT
  '86eeb3e1-54b2-4312-bf71-526cdd47720e',
  m.id,
  NULL,
  'Segurança da Informação e Atalhos',
  '[
      {"esq": "Ransomware", "dir": "Criptografa dados e exige resgate"},
      {"esq": "Phishing", "dir": "Engenharia social (e-mail/link falso)"},
      {"esq": "Pharming", "dir": "Altera DNS/hosts para redirecionar a site falso"},
      {"esq": "Ctrl + Shift + Esc", "dir": "Abre o Gerenciador de Tarefas diretamente"},
      {"esq": "HTTPS (porta 443)", "dir": "HTTP sobre SSL/TLS com criptografia"}
    ]'::jsonb,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.exercicios_pares e
    WHERE e.titulo = 'Segurança da Informação e Atalhos'
  )
ORDER BY
  (m.slug = 'informatica') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- E4 — Conjunções, Regência e Crase (matéria: portugues)
-- -----------------------------------------------------------------------------
INSERT INTO public.exercicios_pares
  (id, materia_id, unidade_id, titulo, pares, created_at)
SELECT
  '24f8458f-ef02-401a-a844-9fd4a3473cba',
  m.id,
  NULL,
  'Conjunções, Regência e Crase',
  '[
      {"esq": "Conquanto / Embora", "dir": "Valor semântico de Concessão"},
      {"esq": "Porquanto / Pois", "dir": "Valor semântico de Causa/Explicação"},
      {"esq": "Portanto / Logo", "dir": "Valor semântico de Conclusão"},
      {"esq": "Haver (existir) / Fazer (tempo)", "dir": "Verbos impessoais (sempre no singular)"},
      {"esq": "Antes de possessivo fem. singular", "dir": "Crase facultativa (a/à minha equipe)"}
    ]'::jsonb,
  now()
FROM public.materias m
WHERE (m.slug = 'portugues' OR m.nome = 'Língua Portuguesa')
  AND NOT EXISTS (
    SELECT 1
    FROM public.exercicios_pares e
    WHERE e.titulo = 'Conjunções, Regência e Crase'
  )
ORDER BY
  (m.slug = 'portugues') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- E5 — Tabela-Verdade, Equivalências e Negações (matéria: raciocinio-logico)
-- -----------------------------------------------------------------------------
INSERT INTO public.exercicios_pares
  (id, materia_id, unidade_id, titulo, pares, created_at)
SELECT
  '4b20932b-b084-4b29-934c-e502944c5b49',
  m.id,
  NULL,
  'Tabela-Verdade, Equivalências e Negações',
  '[
      {"esq": "Vera Fischer (V → F)", "dir": "Único caso em que a Condicional é Falsa"},
      {"esq": "MANÉ (p ∧ ~q)", "dir": "Negação da Condicional (Se p, então q)"},
      {"esq": "NEYMAR (~p ∨ q)", "dir": "Equivalência da Condicional"},
      {"esq": "PEA (Pelo menos um... não)", "dir": "Negação de ''Todo A é B''"},
      {"esq": "Leis de De Morgan", "dir": "Troca E/OU e nega ambas as proposições"}
    ]'::jsonb,
  now()
FROM public.materias m
WHERE (m.slug = 'raciocinio-logico' OR m.slug = 'rlm' OR m.nome = 'Raciocínio Lógico')
  AND NOT EXISTS (
    SELECT 1
    FROM public.exercicios_pares e
    WHERE e.titulo = 'Tabela-Verdade, Equivalências e Negações'
  )
ORDER BY
  (m.slug = 'raciocinio-logico') DESC,
  (m.slug = 'rlm') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT e.id, e.titulo, m.nome AS materia, m.slug AS materia_slug,
--        jsonb_array_length(e.pares) AS qtd_pares, e.unidade_id, e.created_at
-- FROM public.exercicios_pares e
-- JOIN public.materias m ON m.id = e.materia_id
-- ORDER BY m.ordem, e.titulo;
