-- =============================================================================
-- Missão PMPE 2026 — Seed: Informática
-- =============================================================================
-- Disciplina ....: Informática
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Módulos .......: Segurança da Informação (Princípios e Ameaças) [ALTA]
--                  Redes de Computadores, Internet e Navegadores [ALTA]
--                  Sistemas Operacionais e Atalhos Essenciais (Windows) [MÉDIA]
-- Conteúdo ......: 12 flashcards + 4 questões (com gabarito e comentário)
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
--   ou: psql "$DATABASE_URL" -f supabase/seed_informatica.sql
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
  'e1a17b18-1b50-40c2-ae11-691766c65ef3',
  'Informática',
  'informatica',
  '#06b6d4',
  1,
  o.proxima_ordem
FROM (SELECT COALESCE(MAX(ordem), 0) + 1 AS proxima_ordem FROM public.materias) AS o
WHERE NOT EXISTS (
  SELECT 1
  FROM public.materias
  WHERE slug = 'informatica'
     OR nome = 'Informática'
);

-- -----------------------------------------------------------------------------
-- 2) Questões
-- -----------------------------------------------------------------------------

-- >>> Segurança da Informação (Princípios e Ameaças) [ALTA] — questões

-- Q01 (inf_seguranca) — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '152f7b0e-b01e-4096-a9bc-bea195b0f655',
  m.id,
  NULL,
  'Segurança da Informação (Princípios e Ameaças)',
  'Um servidor público recebeu um e-mail falso se passando pelo banco e, após clicar no link, teve seus dados capturados em uma página idêntica à verdadeira. Esse tipo de ataque é conhecido como:',
  '[
      {"letra": "A", "texto": "Ransomware."},
      {"letra": "B", "texto": "Phishing."},
      {"letra": "C", "texto": "DDoS."},
      {"letra": "D", "texto": "Rootkit."},
      {"letra": "E", "texto": "Adware."}
    ]'::jsonb,
  'B',
  'Phishing é a técnica de fraude eletrônica que utiliza engenharia social (e-mails, SMS, sites falsos) para ''pescar'' informações sensíveis do usuário, como senhas e dados bancários.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Um servidor público recebeu um e-mail falso se passando pelo banco e, após clicar no link, teve seus dados capturados em uma página idêntica à verdadeira. Esse tipo de ataque é conhecido como:'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- Q02 (inf_seguranca) — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '08f3adf2-a5be-40c6-a31b-f6d7218c54df',
  m.id,
  NULL,
  'Segurança da Informação (Princípios e Ameaças)',
  'A propriedade da Segurança da Informação que garante que a informação não foi alterada de forma não autorizada ou acidental durante o armazenamento ou transmissão denomina-se:',
  '[
      {"letra": "A", "texto": "Confidencialidade."},
      {"letra": "B", "texto": "Disponibilidade."},
      {"letra": "C", "texto": "Integridade."},
      {"letra": "D", "texto": "Escalabilidade."},
      {"letra": "E", "texto": "Redundância."}
    ]'::jsonb,
  'C',
  'Confidencialidade = sigilo; Disponibilidade = estar acessível quando necessário; Integridade = manter a exatidão/não adulteração dos dados.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A propriedade da Segurança da Informação que garante que a informação não foi alterada de forma não autorizada ou acidental durante o armazenamento ou transmissão denomina-se:'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- >>> Redes de Computadores, Internet e Navegadores [ALTA] — questões

-- Q03 (inf_redes_navegadores) — gabarito C — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '2b7c2ec2-bd7f-4237-98ba-481fe2b02b17',
  m.id,
  NULL,
  'Redes de Computadores, Internet e Navegadores',
  'Sobre a navegação anônima (privativa) em navegadores como Google Chrome e Mozilla Firefox, assinale a alternativa correta:',
  '[
      {"letra": "A", "texto": "Impede que o provedor de internet e os sites visitados identifiquem o endereço IP do usuário."},
      {"letra": "B", "texto": "Criptografa automaticamente todo o tráfego de rede como se fosse uma VPN."},
      {"letra": "C", "texto": "Impede que o navegador salve localmente o histórico de navegação e cookies após o fechamento de todas as janelas anônimas, mas não impede que downloads e favoritos sejam mantidos."},
      {"letra": "D", "texto": "Bloqueia automaticamente qualquer tentativa de download de arquivos maliciosos (vírus)."},
      {"letra": "E", "texto": "Oculta totalmente as páginas acessadas pelo administrador da rede corporativa."}
    ]'::jsonb,
  'C',
  'Pegadinha clássica de prova! A guia anônima não é VPN e não esconde o IP do provedor ou da rede local. Ela apenas não persiste histórico, cookies e dados de formulário no dispositivo; favoritos e downloads feitos continuam salvos.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a navegação anônima (privativa) em navegadores como Google Chrome e Mozilla Firefox, assinale a alternativa correta:'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- >>> Sistemas Operacionais e Atalhos Essenciais (Windows) [MÉDIA] — questões

-- Q04 (inf_atalhos_windows) — gabarito B — PEGADINHA
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '955df213-9028-43f8-a816-a509aee3c229',
  m.id,
  NULL,
  'Sistemas Operacionais e Atalhos Essenciais (Windows)',
  'No sistema operacional Windows, para abrir diretamente o Gerenciador de Tarefas sem passar pela tela de opções de segurança, o usuário deve pressionar:',
  '[
      {"letra": "A", "texto": "Ctrl + Alt + Del."},
      {"letra": "B", "texto": "Ctrl + Shift + Esc."},
      {"letra": "C", "texto": "Windows + D."},
      {"letra": "D", "texto": "Alt + Tab."},
      {"letra": "E", "texto": "Windows + R."}
    ]'::jsonb,
  'B',
  'Ctrl + Alt + Del abre a tela de opções de segurança. Para abrir o Gerenciador de Tarefas DIRETAMENTE, usa-se Ctrl + Shift + Esc.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No sistema operacional Windows, para abrir diretamente o Gerenciador de Tarefas sem passar pela tela de opções de segurança, o usuário deve pressionar:'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- -----------------------------------------------------------------------------
-- 3) Flashcards
-- -----------------------------------------------------------------------------

-- >>> Segurança da Informação (Princípios e Ameaças) [ALTA] — flashcards

-- F01 (inf_seguranca)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '6efd25bf-b93d-4776-a3c8-2ccb570c9cba',
  m.id,
  NULL,
  'O que significa o mnemônico CIDAL na Segurança da Informação?',
  'Confidencialidade (sigilo/acesso só a autorizados), Integridade (dados não alterados indevidamente), Disponibilidade (acesso quando necessário), Autenticidade (identidade real) e Legalidade/Irretratabilidade (não repúdio).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que significa o mnemônico CIDAL na Segurança da Informação?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F02 (inf_seguranca)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '01e2ffa5-e24b-4096-ad35-d81fc2d0c32b',
  m.id,
  NULL,
  'Qual a diferença entre Vírus e Worm?',
  'Vírus precisa de um arquivo hospedeiro e da ação do usuário para se propagar. Worm é um programa independente que se propaga automaticamente pela rede explorando vulnerabilidades, sem precisar de hospedeiro.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre Vírus e Worm?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F03 (inf_seguranca)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '3e6b3cd0-7f56-43f1-99b8-04af3f2d779e',
  m.id,
  NULL,
  'O que é Ransomware?',
  'Código malicioso que torna inacessíveis os dados armazenados em um equipamento (geralmente usando criptografia) e exige pagamento de resgate para restabelecer o acesso.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que é Ransomware?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F04 (inf_seguranca)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'df413353-abed-4efb-afb9-087b0ded43f1',
  m.id,
  NULL,
  'Qual a diferença entre Phishing e Pharming?',
  'Phishing usa engenharia social (e-mail, SMS, links falsos) para enganar o usuário. Pharming altera o DNS (ou arquivo hosts) para redirecionar o usuário para um site falso mesmo digitando o endereço correto.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre Phishing e Pharming?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F05 (inf_seguranca)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'fff1ebae-3ea9-4ac7-aead-d4a06dd66d57',
  m.id,
  NULL,
  'O que diferencia Firewall de Antivírus?',
  'Firewall controla o tráfego de rede (entra/sai) com base em regras de segurança. Antivírus detecta, bloqueia e remove códigos maliciosos (malwares) dentro do sistema.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que diferencia Firewall de Antivírus?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- >>> Redes de Computadores, Internet e Navegadores [ALTA] — flashcards

-- F06 (inf_redes_navegadores)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'ace50e52-dc05-4009-a354-7798eb1f2254',
  m.id,
  NULL,
  'Qual a diferença entre Intranet e Extranet?',
  'Intranet é uma rede privada interna de uma organização (usa os mesmos protocolos da Internet). Extranet é a extensão controlada da Intranet para usuários externos autorizados (parceiros, fornecedores).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre Intranet e Extranet?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F07 (inf_redes_navegadores)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '1588932e-b128-4861-a483-f4d81fa5fbae',
  m.id,
  NULL,
  'O que significa HTTPS e qual porta padrão ele utiliza?',
  'HyperText Transfer Protocol Secure (HTTP sobre SSL/TLS, com criptografia). Porta padrão 443 (enquanto o HTTP simples usa a porta 80).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que significa HTTPS e qual porta padrão ele utiliza?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F08 (inf_redes_navegadores)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '6f0fa6f7-2d5d-452f-8529-34adc41e7b0a',
  m.id,
  NULL,
  'O que faz a navegação anônima (guia anônima) nos navegadores?',
  'Não salva histórico de navegação, cookies, dados de sites ou informações de formulários localmente após fechar as janelas. Porém, NÃO oculta sua atividade do provedor de internet, da rede da empresa ou dos sites acessados.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que faz a navegação anônima (guia anônima) nos navegadores?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F09 (inf_redes_navegadores)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  '1f3779db-1198-4c3d-8d0b-1abeb0bb7a56',
  m.id,
  NULL,
  'Qual a diferença entre os protocolos de e-mail POP3, IMAP e SMTP?',
  'SMTP envia e-mails (Sua Mensagem Tá Partindo). POP3 baixa os e-mails para o dispositivo (por padrão remove do servidor). IMAP sincroniza os e-mails mantendo-os no servidor.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual a diferença entre os protocolos de e-mail POP3, IMAP e SMTP?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- >>> Sistemas Operacionais e Atalhos Essenciais (Windows) [MÉDIA] — flashcards

-- F10 (inf_atalhos_windows)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'c3f8f795-5877-4295-838e-88b8fdd52f25',
  m.id,
  NULL,
  'O que fazem os atalhos Windows + D, Windows + E e Windows + L?',
  'Win + D: Mostra/oculta a Área de Trabalho. Win + E: Abre o Explorador de Arquivos. Win + L: Bloqueia o computador (ou troca de usuário).',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'O que fazem os atalhos Windows + D, Windows + E e Windows + L?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F11 (inf_atalhos_windows)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'a80ca3f4-1741-49f5-b99a-c54935a65537',
  m.id,
  NULL,
  'Qual atalho exclui um arquivo permanentemente sem enviá-lo para a Lixeira?',
  'Shift + Delete.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual atalho exclui um arquivo permanentemente sem enviá-lo para a Lixeira?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

-- F12 (inf_atalhos_windows)
INSERT INTO public.flashcards
  (id, materia_id, unidade_id, frente, verso, autor_id, created_at)
SELECT
  'efa33e62-edbf-490f-81fd-6ad44cf04c82',
  m.id,
  NULL,
  'Qual atalho abre o Gerenciador de Tarefas diretamente no Windows?',
  'Ctrl + Shift + Esc.',
  NULL,
  now()
FROM public.materias m
WHERE (m.slug = 'informatica' OR m.nome = 'Informática')
  AND NOT EXISTS (
    SELECT 1
    FROM public.flashcards f
    WHERE f.frente = 'Qual atalho abre o Gerenciador de Tarefas diretamente no Windows?'
  )
ORDER BY (m.slug = 'informatica') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.id, m.nome, m.slug, m.cor, m.peso, m.ordem,
--        (SELECT count(*) FROM public.questoes q WHERE q.materia_id = m.id) AS questoes,
--        (SELECT count(*) FROM public.flashcards f WHERE f.materia_id = m.id) AS flashcards
-- FROM public.materias m
-- WHERE m.slug = 'informatica';
