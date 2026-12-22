-- =============================================================================
-- Missão PMPE 2026 — Seed: História de Pernambuco (EBN Cursos — questões 101–180)
-- =============================================================================
-- Disciplina ....: História de Pernambuco (matéria existente, slug historia-pe)
-- Banca / foco ..: Instituto AOCP - Pós-Edital PMPE
-- Conteúdo ......: 80 questões (com gabarito e comentário)
--                  Nenhum flashcard neste lote (os módulos de origem vieram sem flashcards).
-- Módulos .......: Confederação do Equador (101–108) [ALTA]
--                  Guerra dos Cabanos (109–117) [ALTA]
--                  Revolução Praieira (118–126) [ALTA]
--                  Pernambuco no Período Republicano (127–144) [ALTA]
--                  Manifestações da Cultura Popular Pernambucana (145–162) [MÉDIA]
--                  Aspectos Afro-Brasileiros em Pernambuco (163–175) [MÉDIA]
--                  Fechamento Transversal – Questões Integradoras (176–180) [ALTA]
--
-- Tabelas usadas (schema public): questoes (apenas)
--   - Reaproveita a matéria existente "História de Pernambuco" por slug ou nome
--     (preferindo o slug historia-pe; aceita também historia-de-pernambuco);
--     NÃO insere nem altera materias.
--   - questoes.alternativas é jsonb: [{ "letra": "A", "texto": "..." }, ...]
--   - questoes.unidade_id fica NULL (o app não usa jornada_unidades); o
--     assunto/tópico vai em questoes.assunto.
--   - banca = 'Instituto AOCP'
--   - pegadinha conforme o JSON de origem (true nas questões 113, 129 e 148;
--     false nas demais).
--   - IDs são UUID v4 fixos (derivados deterministicamente do número da questão).
--   - Flashcards: nenhum registro neste lote; caso fossem incluídos, seguiriam
--     autor_id = NULL e dedupe por frente (NOT EXISTS em flashcards.frente).
--
-- Idempotência (pode rodar quantas vezes quiser):
--   - questões: não insere se já existir questão com o mesmo enunciado
--   - se a matéria não existir, nenhuma questão é inserida
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_historia_pe_101_180.sql
-- =============================================================================

BEGIN;

-- Q101 — Confederação do Equador — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'aee88b41-951d-44b3-9d1e-eea15f8cb03b',
  m.id,
  NULL,
  'Confederação do Equador',
  'A respeito da expansão territorial da Confederação do Equador, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O movimento permaneceu restrito ao Recife e não encontrou apoio fora da capital pernambucana."},
      {"letra": "B", "texto": "A articulação alcançou Ceará, Paraíba e Rio Grande do Norte, embora a adesão não tenha sido uniforme nem se estendido a todo o Império."},
      {"letra": "C", "texto": "Todas as províncias brasileiras aderiram simultaneamente à Confederação e romperam com D. Pedro I em julho de 1824."},
      {"letra": "D", "texto": "A principal base territorial do movimento localizou-se no Sul do Brasil, especialmente no Rio Grande do Sul e em Santa Catarina."},
      {"letra": "E", "texto": "A Confederação foi uma aliança diplomática entre Pernambuco e Portugal, sem participação de outras províncias brasileiras."}
    ]'::jsonb,
  'B',
  'A Confederação do Equador não ficou confinada ao Recife. O projeto encontrou adesões e articulações na Paraíba, no Ceará e no Rio Grande do Norte, embora com intensidade e duração diferentes em cada espaço. Isso ajuda a entender o nome ''Confederação'': havia uma proposta de articulação entre províncias, e não apenas uma rebelião municipal recifense. Ao mesmo tempo, o movimento não dominou todo o Império nem recebeu apoio uniforme sequer nas províncias do Norte.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da expansão territorial da Confederação do Equador, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q102 — Confederação do Equador — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1c7837b2-1844-4456-ac08-b2cbb3a97189',
  m.id,
  NULL,
  'Confederação do Equador',
  'A defesa de princípios liberais e republicanos por setores da Confederação do Equador deve ser analisada em conjunto com os limites sociais do movimento. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A proclamação da Confederação produziu a abolição geral e imediata da escravidão em todas as províncias que aderiram ao movimento."},
      {"letra": "B", "texto": "O movimento foi conduzido por pessoas escravizadas e não contou com proprietários, religiosos, militares ou letrados."},
      {"letra": "C", "texto": "A escravidão era inexistente em Pernambuco em 1824, razão pela qual o tema não interferia nas disputas políticas do período."},
      {"letra": "D", "texto": "Discursos liberais e republicanos coexistiram com a ordem escravista; não houve programa uniforme de abolição imediata entre os confederados."},
      {"letra": "E", "texto": "Os confederados defendiam o restabelecimento do tráfico de indígenas escravizados como fundamento econômico da federação."}
    ]'::jsonb,
  'D',
  'A Confederação combinou republicanismo e federalismo com os limites de uma sociedade escravista. Em 3 de julho de 1824, um dia depois da proclamação, autoridades confederadas decidiram suspender a entrada de africanos escravizados pelos portos sob seu controle até que uma futura assembleia constituinte tratasse do tema. A medida atingia o tráfico atlântico; não aboliu de forma geral e imediata a escravidão.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A defesa de princípios liberais e republicanos por setores da Confederação do Equador deve ser analisada em conjunto com os limites sociais do movimento. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q103 — Confederação do Equador — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f5daff49-32c9-4209-b197-37a7316c083f',
  m.id,
  NULL,
  'Confederação do Equador',
  'A repressão à Confederação do Equador combinou operações por terra e por mar. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O governo imperial mobilizou forças terrestres sob Francisco de Lima e Silva e empregou uma esquadra comandada por Thomas Cochrane na ofensiva contra os confederados."},
      {"letra": "B", "texto": "A repressão ficou a cargo de tropas portuguesas enviadas de Lisboa, sem participação do governo de D. Pedro I."},
      {"letra": "C", "texto": "Thomas Cochrane comandou as forças confederadas, enquanto Francisco de Lima e Silva organizou a resistência republicana no Ceará."},
      {"letra": "D", "texto": "Não houve bloqueio nem ação naval contra o Recife, pois o conflito permaneceu concentrado no sertão pernambucano."},
      {"letra": "E", "texto": "As forças imperiais somente intervieram em 1831, após a abdicação de D. Pedro I, quando a Confederação ainda controlava Pernambuco."}
    ]'::jsonb,
  'A',
  'A repressão à Confederação do Equador teve duas frentes: Thomas Cochrane comandou a força naval enviada pelo Império, enquanto Francisco de Lima e Silva atuou na repressão terrestre. Frei Caneca e Paes de Andrade estão no campo do movimento; Cochrane e Lima e Silva, no campo imperial que o derrotou.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A repressão à Confederação do Equador combinou operações por terra e por mar. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q104 — Confederação do Equador — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ac9fa840-37ee-40e0-a910-71c87180ff02',
  m.id,
  NULL,
  'Confederação do Equador',
  'Com o avanço das forças imperiais sobre o Recife, a situação das principais lideranças confederadas tornou-se insustentável. Sobre Manuel de Carvalho Paes de Andrade, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi capturado no Recife e executado junto com Frei Caneca em janeiro de 1825."},
      {"letra": "B", "texto": "Com a derrota no Recife, Paes de Andrade refugiou-se em embarcação estrangeira e deixou Pernambuco, ao contrário de outros líderes capturados."},
      {"letra": "C", "texto": "Passou para o lado imperial antes da entrada das tropas de Lima e Silva e foi nomeado presidente vitalício de Pernambuco."},
      {"letra": "D", "texto": "Morreu na primeira ofensiva naval de Cochrane e, por isso, não acompanhou a fase final da repressão."},
      {"letra": "E", "texto": "Permaneceu no comando militar da resistência sertaneja até 1826, quando negociou sua rendição com D. Pedro I."}
    ]'::jsonb,
  'B',
  'Com a derrota da posição confederada no Recife, Manuel de Carvalho Paes de Andrade conseguiu refugiar-se em embarcação estrangeira e deixar Pernambuco, diferenciando-se de Frei Caneca e de outros participantes capturados, julgados e punidos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Com o avanço das forças imperiais sobre o Recife, a situação das principais lideranças confederadas tornou-se insustentável. Sobre Manuel de Carvalho Paes de Andrade, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q105 — Confederação do Equador — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '182e5c43-e414-48ad-bd60-fbbc92e0ed1e',
  m.id,
  NULL,
  'Confederação do Equador',
  'A execução de Frei Caneca tornou-se um dos episódios mais conhecidos da repressão à Confederação do Equador. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O religioso foi executado ainda em julho de 1824, antes da chegada das forças imperiais ao Recife."},
      {"letra": "B", "texto": "Frei Caneca recebeu anistia imediata e voltou a editar O Typhis Pernambucano até a abdicação de D. Pedro I."},
      {"letra": "C", "texto": "Frei Caneca, condenado à morte, foi fuzilado no Recife em 13 de janeiro de 1825, após dificuldades para cumprir a sentença por enforcamento."},
      {"letra": "D", "texto": "Sua execução ocorreu em Fortaleza, ao lado do padre Mororó, depois da derrota dos confederados no Ceará."},
      {"letra": "E", "texto": "Frei Caneca morreu em combate na defesa do Recife e não chegou a ser submetido a julgamento pelas autoridades imperiais."}
    ]'::jsonb,
  'C',
  'Frei Caneca foi condenado à morte depois da derrota da Confederação do Equador e executado no Recife em 13 de janeiro de 1825. A sentença previa enforcamento, mas, diante da recusa dos executores em aplicar a pena dessa forma, ele acabou fuzilado.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A execução de Frei Caneca tornou-se um dos episódios mais conhecidos da repressão à Confederação do Equador. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q106 — Confederação do Equador — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f51fdd63-9a05-40b2-be93-1a5add4462bf',
  m.id,
  NULL,
  'Confederação do Equador',
  'Entre as medidas territoriais adotadas pelo governo imperial durante a reação à Confederação do Equador, destaca-se uma alteração nos limites de Pernambuco. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Pernambuco recebeu a comarca de Alagoas como compensação pela destruição provocada durante o conflito."},
      {"letra": "B", "texto": "A comarca do Rio de São Francisco foi retirada de Pernambuco em 1824, passou a Minas Gerais e, em 1827, à Bahia."},
      {"letra": "C", "texto": "O Recife foi separado de Pernambuco e transformado em província autônoma diretamente subordinada ao Poder Moderador."},
      {"letra": "D", "texto": "A ilha de Fernando de Noronha foi transferida definitivamente ao Ceará como resultado da adesão cearense à Confederação."},
      {"letra": "E", "texto": "Pernambuco perdeu Olinda e Goiana para a Paraíba, redefinição mantida durante todo o período imperial."}
    ]'::jsonb,
  'B',
  'A perda da comarca do Rio de São Francisco aconteceu em duas etapas: em 7 de julho de 1824, foi desligada de Pernambuco e incorporada provisoriamente a Minas Gerais; em 15 de outubro de 1827, passou para a Bahia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Entre as medidas territoriais adotadas pelo governo imperial durante a reação à Confederação do Equador, destaca-se uma alteração nos limites de Pernambuco. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q107 — Confederação do Equador — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '6b97d369-6d84-405c-9cbd-f108460d9b65',
  m.id,
  NULL,
  'Confederação do Equador',
  'Assinale a alternativa que apresenta a sequência cronológica correta dos acontecimentos relacionados à crise que culminou na Confederação do Equador.',
  '[
      {"letra": "A", "texto": "Proclamação da Confederação → dissolução da Assembleia Constituinte → outorga da Constituição → execução de Frei Caneca."},
      {"letra": "B", "texto": "Outorga da Constituição → Revolução de 1817 → dissolução da Assembleia Constituinte → repressão à Confederação."},
      {"letra": "C", "texto": "Execução de Frei Caneca → proclamação da Confederação → dissolução da Assembleia Constituinte."},
      {"letra": "D", "texto": "Dissolução da Constituinte (1823) → outorga da Constituição (1824) → Confederação do Equador (1824) → execução de Frei Caneca (1825)."},
      {"letra": "E", "texto": "Outorga da Constituição → execução de Frei Caneca → proclamação da Confederação → dissolução da Assembleia Constituinte."}
    ]'::jsonb,
  'D',
  'Dissolução da Constituinte em novembro de 1823; Constituição outorgada em 1824; proclamação da Confederação em 2 de julho de 1824; derrota militar ainda em 1824; execução de Frei Caneca em 13 de janeiro de 1825.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta a sequência cronológica correta dos acontecimentos relacionados à crise que culminou na Confederação do Equador.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q108 — Confederação do Equador — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '58fc8410-0864-441a-a75d-274a3e23b60a',
  m.id,
  NULL,
  'Confederação do Equador',
  'Sobre a Confederação do Equador, analise as assertivas a seguir:
I. O movimento criticou a centralização política do Primeiro Reinado e apresentou forte componente federalista.
II. Frei Caneca e Manuel de Carvalho Paes de Andrade estiveram associados à resistência confederada.
III. A Confederação ultrapassou Pernambuco e encontrou adesões em outras províncias do Norte.
IV. A repressão imperial encerrou militarmente o movimento em 1824, embora punições e execuções tenham avançado pelo ano seguinte.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "I, II, III e IV estão corretas."},
      {"letra": "B", "texto": "Apenas I e II estão corretas."},
      {"letra": "C", "texto": "Apenas II e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "Apenas III está correta."}
    ]'::jsonb,
  'A',
  'Os quatro itens se confirmam: crítica à centralização com federalismo, atuação de Frei Caneca e Paes de Andrade, expansão regional (Paraíba, Ceará e RN) e repressão prosseguindo em 1825 após a derrota militar de 1824.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Confederação do Equador, analise as assertivas a seguir:
I. O movimento criticou a centralização política do Primeiro Reinado e apresentou forte componente federalista.
II. Frei Caneca e Manuel de Carvalho Paes de Andrade estiveram associados à resistência confederada.
III. A Confederação ultrapassou Pernambuco e encontrou adesões em outras províncias do Norte.
IV. A repressão imperial encerrou militarmente o movimento em 1824, embora punições e execuções tenham avançado pelo ano seguinte.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q109 — Guerra dos Cabanos — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4baf4e1c-ed8b-44a5-a342-f69e354e5213',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'A composição e a dinâmica da Guerra dos Cabanos mudaram ao longo do conflito. A respeito dessa transformação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A participação de grupos rurais desapareceu depois dos primeiros confrontos, e o movimento passou a ser conduzido exclusivamente por oficiais do Exército."},
      {"letra": "B", "texto": "A guerra permaneceu limitada ao Recife, sem alcançar áreas do sul de Pernambuco ou do norte de Alagoas."},
      {"letra": "C", "texto": "Com setores restauradores no início, a revolta ganhou forte participação popular rural sob Vicente Ferreira de Paula nas matas de Pernambuco e Alagoas."},
      {"letra": "D", "texto": "A ampliação popular ocorreu somente depois de 1848, quando antigos praieiros assumiram a direção militar dos cabanos."},
      {"letra": "E", "texto": "O movimento foi organizado pelo governo provincial para incorporar indígenas e trabalhadores rurais às forças de repressão."}
    ]'::jsonb,
  'C',
  'Começou em 1832 com forte componente restauracionista (retorno de D. Pedro I), mas incorporou populações rurais pobres, indígenas, negros e outros grupos sob Vicente Ferreira de Paula nas matas de PE e AL.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A composição e a dinâmica da Guerra dos Cabanos mudaram ao longo do conflito. A respeito dessa transformação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q110 — Guerra dos Cabanos — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0c5751cb-ac5e-40d7-9caa-fc921ca99579',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'A dimensão espacial da Cabanada é essencial para distingui-la de outras revoltas do período regencial. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O conflito concentrou-se em áreas rurais situadas entre o sul de Pernambuco e o norte de Alagoas, alcançando regiões como Panelas e Jacuípe."},
      {"letra": "B", "texto": "A revolta ocorreu principalmente em Belém e no interior do Grão-Pará, estendendo-se posteriormente para Pernambuco."},
      {"letra": "C", "texto": "O movimento permaneceu restrito aos bairros centrais do Recife e não alcançou zonas de mata ou áreas rurais."},
      {"letra": "D", "texto": "As principais ações ocorreram no sertão do Ceará e do Piauí, sem participação de territórios pernambucanos ou alagoanos."},
      {"letra": "E", "texto": "A Cabanada desenvolveu-se exclusivamente na comarca do Rio de São Francisco, transferida de Pernambuco após 1824."}
    ]'::jsonb,
  'A',
  'A Cabanada desenvolveu-se principalmente em áreas rurais do sul de Pernambuco e do norte de Alagoas, atingindo zonas de mata como Panelas e Jacuípe, distinguindo-se da Cabanagem (Grão-Pará).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A dimensão espacial da Cabanada é essencial para distingui-la de outras revoltas do período regencial. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q111 — Guerra dos Cabanos — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7360cd03-2291-495a-b21f-df14bb7868e4',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'Sobre a composição social e a trajetória da Guerra dos Cabanos, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Cabanada manteve-se movimento de elite, sem forte adesão popular rural."},
      {"letra": "B", "texto": "Nasceu como levante popular homogêneo, sem proprietários ou restauracionistas."},
      {"letra": "C", "texto": "A morte de D. Pedro I encerrou imediatamente a resistência."},
      {"letra": "D", "texto": "Vicente Ferreira reuniu pequenos proprietários, mas excluiu indígenas e trabalhadores pobres."},
      {"letra": "E", "texto": "O movimento reuniu grupos diversos e ganhou forte participação popular rural sob Vicente Ferreira."}
    ]'::jsonb,
  'E',
  'O restauracionismo inicial conviveu com a participação de trabalhadores rurais, indígenas, negros e populações pobres das matas sob Vicente Ferreira de Paula.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a composição social e a trajetória da Guerra dos Cabanos, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q112 — Guerra dos Cabanos — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ca729259-2bc2-4eb4-b3ca-4796fbe4607b',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'Vicente Ferreira de Paula tornou-se a principal liderança associada à fase popular da Cabanada. A respeito de sua atuação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Comandou as tropas legalistas enviadas pelo governo regencial para pacificar Panelas e Jacuípe."},
      {"letra": "B", "texto": "Tornou-se liderança central da resistência cabana, articulando grupos rurais e mantendo a luta após a neutralização de outras lideranças."},
      {"letra": "C", "texto": "Foi presidente da província de Pernambuco e utilizou a Guarda Nacional para restabelecer D. Pedro I no trono."},
      {"letra": "D", "texto": "Liderou a Cabanagem do Grão-Pará e transferiu o movimento para Pernambuco após a retomada de Belém pelo governo central."},
      {"letra": "E", "texto": "Foi um dos chefes da Confederação do Equador executados ao lado de Frei Caneca em 1825."}
    ]'::jsonb,
  'B',
  'Vicente Ferreira de Paula articulou forças nas matas de Pernambuco e Alagoas e manteve a resistência quando chefias restauradoras perderam espaço.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Vicente Ferreira de Paula tornou-se a principal liderança associada à fase popular da Cabanada. A respeito de sua atuação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q113 — Guerra dos Cabanos — gabarito E — pegadinha
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e9165c5c-afe7-4550-9cdc-a717ad1de637',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'Cabanada e Cabanagem possuem nomes semelhantes, mas correspondem a processos históricos distintos. Assinale a alternativa que estabelece corretamente essa diferença.',
  '[
      {"letra": "A", "texto": "Cabanada e Cabanagem são duas denominações para a mesma revolta, que começou em Pernambuco e terminou no Pará."},
      {"letra": "B", "texto": "A Cabanada ocorreu no Grão-Pará entre 1835 e 1840, enquanto a Cabanagem se desenvolveu em Pernambuco e Alagoas entre 1832 e 1835."},
      {"letra": "C", "texto": "A Cabanada foi republicana e separatista, ao passo que a Cabanagem teve como objetivo central restaurar D. Pedro I no trono."},
      {"letra": "D", "texto": "A Cabanagem pertenceu ao Primeiro Reinado, enquanto a Cabanada somente ocorreu depois do início do Segundo Reinado."},
      {"letra": "E", "texto": "A Cabanada ocorreu em Pernambuco e Alagoas (1832-1835), com orientação restauracionista inicial; a Cabanagem ocorreu no Grão-Pará a partir de 1835."}
    ]'::jsonb,
  'E',
  'Cabanada: PE/AL (1832-1835), início restauracionista e forte presença rural. Cabanagem: Grão-Pará a partir de 1835, com outra dinâmica política e social.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Cabanada e Cabanagem possuem nomes semelhantes, mas correspondem a processos históricos distintos. Assinale a alternativa que estabelece corretamente essa diferença.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q114 — Guerra dos Cabanos — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f8fc7e9a-0f96-4e76-afa3-4b3823e14699',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'Sobre a Abrilada e a Guerra dos Cabanos, ocorridas em Pernambuco em 1832, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Abrilada foi uma batalha da Cabanada travada nas matas de Panelas, sob o comando de Vicente Ferreira de Paula."},
      {"letra": "B", "texto": "Os dois nomes designam exatamente o mesmo movimento, sem diferença espacial, social ou cronológica entre eles."},
      {"letra": "C", "texto": "A Abrilada foi breve e urbana, no Recife; a Cabanada tornou-se mais ampla, rural e prolongada em Pernambuco e Alagoas."},
      {"letra": "D", "texto": "A Cabanada encerrou-se antes da Abrilada e não apresentou qualquer vínculo com disputas restauracionistas do período."},
      {"letra": "E", "texto": "A Abrilada ocorreu em 1848 como primeira fase da Revolução Praieira, sendo posteriormente deslocada para o interior."}
    ]'::jsonb,
  'C',
  'A Abrilada foi uma crise breve concentrada no Recife e rapidamente contida. A Cabanada prolongou-se sobretudo nas matas do sul de PE e norte de AL.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Abrilada e a Guerra dos Cabanos, ocorridas em Pernambuco em 1832, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q115 — Guerra dos Cabanos — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7235b680-82e7-4813-8e7c-5238c87407be',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'A morte de D. Pedro I, em 1834, atingiu diretamente uma das referências políticas presentes na origem da Cabanada. Sobre os efeitos desse fato, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A morte do ex-imperador esvaziou o objetivo restaurador, mas a resistência prosseguiu sob Vicente Ferreira de Paula até a fase final da guerra."},
      {"letra": "B", "texto": "O falecimento de D. Pedro I fortaleceu o projeto restaurador, pois permitiu que os cabanos o reconduzissem simbolicamente ao trono brasileiro."},
      {"letra": "C", "texto": "O movimento encerrou-se automaticamente no mesmo dia da morte de D. Pedro I, sem novas operações militares ou negociações."},
      {"letra": "D", "texto": "A partir de 1834, a Cabanada transferiu-se integralmente para o Pará e passou a ser denominada Cabanagem."},
      {"letra": "E", "texto": "A morte de D. Pedro I levou os cabanos a reconhecer D. Pedro II como imperador maior de idade e a assumir o controle do governo provincial."}
    ]'::jsonb,
  'A',
  'A morte de D. Pedro I (1834) retirou o principal símbolo restaurador, mas a resistência continuou sob Vicente Ferreira de Paula até 1835.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A morte de D. Pedro I, em 1834, atingiu diretamente uma das referências políticas presentes na origem da Cabanada. Sobre os efeitos desse fato, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q116 — Guerra dos Cabanos — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7fabf61e-a572-40ca-bdae-c402507246e3',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'O encerramento da Guerra dos Cabanos não resultou de um único combate decisivo. A respeito da pacificação do movimento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A guerra terminou com a execução pública de Vicente Ferreira de Paula no Recife, em 1835."},
      {"letra": "B", "texto": "A Cabanada foi encerrada por um tratado internacional entre Brasil e Portugal que determinou a volta de D. Pedro I."},
      {"letra": "C", "texto": "O governo abandonou as operações militares e reconheceu a autonomia política dos territórios controlados pelos cabanos."},
      {"letra": "D", "texto": "Em 1835, pressão militar, desgaste e negociações de rendição contribuíram para a desarticulação da resistência; a missão do bispo de Pernambuco integrou esse processo."},
      {"letra": "E", "texto": "A derrota dos cabanos ocorreu somente em 1840, simultaneamente à maioridade de D. Pedro II e ao fim da Cabanagem no Pará."}
    ]'::jsonb,
  'D',
  'Em 1835, pressão militar, desgaste e negociações — incluindo a missão do bispo de Pernambuco, D. João da Purificação Marques Perdigão — desarticularam a resistência.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O encerramento da Guerra dos Cabanos não resultou de um único combate decisivo. A respeito da pacificação do movimento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q117 — Guerra dos Cabanos — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '15f24d68-61ff-42ee-a508-97b32dd50035',
  m.id,
  NULL,
  'Guerra dos Cabanos',
  'A morte de D. Pedro I, em 1834, atingiu uma referência política presente na origem da Guerra dos Cabanos. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A morte fortaleceu o restauracionismo ao permitir o retorno de D. Pedro I."},
      {"letra": "B", "texto": "A morte retirou o principal referente restaurador, mas a resistência continuou até 1835."},
      {"letra": "C", "texto": "Os cabanos migraram ao Pará e deram origem à Cabanagem."},
      {"letra": "D", "texto": "Paes de Andrade assumiu a chefia cabana após 1834."},
      {"letra": "E", "texto": "O fato antecipou a maioridade de D. Pedro II para 1834."}
    ]'::jsonb,
  'B',
  'Com a morte de D. Pedro I em 1834, o restauracionismo perdeu seu principal símbolo, mas a resistência já tinha bases sociais próprias e seguiu até 1835.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A morte de D. Pedro I, em 1834, atingiu uma referência política presente na origem da Guerra dos Cabanos. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q118 — Revolução Praieira — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '64cfe5be-087f-447f-96f7-130c007d4297',
  m.id,
  NULL,
  'Revolução Praieira',
  'A Revolução Praieira surgiu em meio a disputas políticas e sociais de Pernambuco durante o Segundo Reinado. Sobre o contexto que favoreceu a eclosão do movimento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A revolta relacionou-se à perda de espaço dos liberais, ao peso das oligarquias provinciais e a tensões sociais e econômicas de Pernambuco."},
      {"letra": "B", "texto": "A rebelião resultou da tentativa de restaurar D. Pedro I ao trono após sua abdicação, retomando o programa da Guerra dos Cabanos."},
      {"letra": "C", "texto": "O movimento foi organizado pela Coroa para conter a expansão do federalismo republicano após a Proclamação da República."},
      {"letra": "D", "texto": "A revolta decorreu diretamente da dissolução da Assembleia Constituinte de 1823 e teve as mesmas lideranças da Confederação do Equador."},
      {"letra": "E", "texto": "A insurreição começou como levante exclusivamente escravo destinado à abolição imediata do cativeiro em Pernambuco."}
    ]'::jsonb,
  'A',
  'Nasceu da mistura entre disputa partidária (perda de espaço dos liberais do Partido da Praia), concentração do poder provincial e tensões sociais e econômicas no Segundo Reinado.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução Praieira surgiu em meio a disputas políticas e sociais de Pernambuco durante o Segundo Reinado. Sobre o contexto que favoreceu a eclosão do movimento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q119 — Revolução Praieira — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'c549859f-4a82-4f89-8bb1-559b29daa937',
  m.id,
  NULL,
  'Revolução Praieira',
  'A denominação ''praieiros'' está relacionada à organização política e à imprensa pernambucana da década de 1840. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O nome derivava da concentração das tropas rebeldes nas praias do litoral sul durante as batalhas finais do movimento."},
      {"letra": "B", "texto": "A expressão foi criada pelo governo imperial para designar qualquer opositor político originário das cidades costeiras do Nordeste."},
      {"letra": "C", "texto": "O termo identificava inicialmente os comerciantes portugueses do Recife que controlavam o comércio a retalho e financiavam o Partido Conservador."},
      {"letra": "D", "texto": "O nome correspondia a uma organização militar criada por Pedro Ivo apenas depois da derrota dos rebeldes no Recife."},
      {"letra": "E", "texto": "A denominação ligou-se ao grupo do Diário Novo, sediado na Rua da Praia, no Recife, origem do nome da facção política."}
    ]'::jsonb,
  'E',
  'O nome ''praieiro'' vem da Rua da Praia, no Recife, onde funcionava a tipografia do Diário Novo, jornal ligado aos liberais que formaram o Partido da Praia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A denominação ''praieiros'' está relacionada à organização política e à imprensa pernambucana da década de 1840. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q120 — Revolução Praieira — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ece61285-a3ed-43cf-991f-cd1245ca0f88',
  m.id,
  NULL,
  'Revolução Praieira',
  'A deflagração armada da Revolução Praieira ocorreu em novembro de 1848. A respeito da passagem da disputa partidária para a insurreição, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A substituição do governo liberal e a perda de cargos e influência pelos praieiros contribuíram para a passagem da disputa partidária ao confronto armado."},
      {"letra": "B", "texto": "A revolta começou após a assinatura da Lei Áurea, quando proprietários rurais pernambucanos reagiram ao fim da escravidão."},
      {"letra": "C", "texto": "A insurreição foi determinada pela chegada imediata ao Recife de revolucionários franceses expulsos de Paris em 1848."},
      {"letra": "D", "texto": "O movimento teve início somente em fevereiro de 1849, após a morte de Nunes Machado durante o ataque à capital."},
      {"letra": "E", "texto": "A ruptura ocorreu quando D. Pedro II dissolveu a monarquia e transferiu o governo provincial aos republicanos pernambucanos."}
    ]'::jsonb,
  'A',
  'A fase armada começou em novembro de 1848, após a perda de espaço dos liberais praieiros no governo provincial e a substituição de autoridades ligadas ao grupo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A deflagração armada da Revolução Praieira ocorreu em novembro de 1848. A respeito da passagem da disputa partidária para a insurreição, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q121 — Revolução Praieira — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd87ed16a-5bbb-4d50-859e-74263d645cbf',
  m.id,
  NULL,
  'Revolução Praieira',
  'O chamado Manifesto ao Mundo, divulgado durante a Revolução Praieira, reuniu reivindicações de caráter político e econômico. Entre as propostas associadas ao documento, encontra-se:',
  '[
      {"letra": "A", "texto": "a restauração do Poder Moderador como instrumento de equilíbrio entre as províncias e o governo central."},
      {"letra": "B", "texto": "a limitação da liberdade de imprensa para impedir a circulação de jornais partidários no Recife."},
      {"letra": "C", "texto": "a manutenção do comércio a retalho como atividade reservada aos comerciantes portugueses residentes no Brasil."},
      {"letra": "D", "texto": "a substituição das eleições por nomeações imperiais para reduzir a influência das oligarquias provinciais."},
      {"letra": "E", "texto": "voto livre e universal, liberdade de imprensa, independência dos poderes, federalismo e fim do Poder Moderador."}
    ]'::jsonb,
  'E',
  'O Manifesto ao Mundo (1º de janeiro de 1849) reivindicava voto livre e universal, liberdade de imprensa, independência dos poderes, fim do Poder Moderador e introdução do elemento federal, além de críticas ao predomínio português no comércio a retalho.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O chamado Manifesto ao Mundo, divulgado durante a Revolução Praieira, reuniu reivindicações de caráter político e econômico. Entre as propostas associadas ao documento, encontra-se:'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q122 — Revolução Praieira — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4af67eff-1c25-4bc6-81ab-988db150b9ed',
  m.id,
  NULL,
  'Revolução Praieira',
  'Joaquim Nunes Machado foi uma das figuras centrais da Revolução Praieira. Sobre sua trajetória no movimento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Dirigiu o Diário Novo desde sua fundação em 1842 e permaneceu no comando das guerrilhas do interior até 1850."},
      {"letra": "B", "texto": "Era chefe militar conservador enviado pela Corte para reprimir a insurreição e morreu durante a perseguição a Pedro Ivo."},
      {"letra": "C", "texto": "Liderança política de grande prestígio entre os praieiros, aderiu à luta e morreu durante o ataque rebelde ao Recife, em fevereiro de 1849."},
      {"letra": "D", "texto": "Foi autor exclusivo do Manifesto ao Mundo e rompeu com os praieiros por rejeitar qualquer reforma constitucional."},
      {"letra": "E", "texto": "Participou da Confederação do Equador ao lado de Frei Caneca e reapareceu em 1848 como defensor do Poder Moderador."}
    ]'::jsonb,
  'C',
  'Joaquim Nunes Machado foi liderança política dos praieiros e morreu no ataque ao Recife, em fevereiro de 1849.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Joaquim Nunes Machado foi uma das figuras centrais da Revolução Praieira. Sobre sua trajetória no movimento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q123 — Revolução Praieira — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9bddf256-ccf8-4013-b9c6-688ccf408b33',
  m.id,
  NULL,
  'Revolução Praieira',
  'Em fevereiro de 1849, forças praieiras tentaram ocupar o Recife. A respeito desse episódio, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A ofensiva garantiu aos revoltosos o controle permanente da capital e obrigou D. Pedro II a aceitar imediatamente suas reivindicações."},
      {"letra": "B", "texto": "O ataque terminou com a derrota das forças insurgentes e a morte de Nunes Machado, constituindo duro golpe para a direção militar e política do movimento."},
      {"letra": "C", "texto": "A batalha foi travada entre tropas praieiras e neerlandesas remanescentes que ainda controlavam o porto do Recife."},
      {"letra": "D", "texto": "O combate marcou o início da revolta, antes da formação do Partido da Praia e da circulação do Diário Novo."},
      {"letra": "E", "texto": "Após a vitória rebelde, Pedro Ivo assumiu a presidência da província e dissolveu a Assembleia Geral do Império."}
    ]'::jsonb,
  'B',
  'Em fevereiro de 1849, os rebeldes atacaram o Recife e sofreram derrota importante, com a morte de Nunes Machado, embora a resistência no interior tenha seguido até 1850.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em fevereiro de 1849, forças praieiras tentaram ocupar o Recife. A respeito desse episódio, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q124 — Revolução Praieira — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd00e67a6-9f4c-47b3-a35f-5faf0b584b6c',
  m.id,
  NULL,
  'Revolução Praieira',
  'A derrota no Recife não encerrou a resistência praieira. Nesse contexto, Pedro Ivo Veloso da Silveira destacou-se por:',
  '[
      {"letra": "A", "texto": "assumir a presidência legal de Pernambuco após ser nomeado por D. Pedro II para negociar a pacificação."},
      {"letra": "B", "texto": "abandonar o movimento antes do ataque ao Recife e passar a comandar tropas imperiais contra os antigos aliados."},
      {"letra": "C", "texto": "concentrar sua ação exclusivamente na imprensa, sem participação em operações militares durante a revolta."},
      {"letra": "D", "texto": "manter resistência armada em áreas do interior após os principais reveses dos praieiros, prolongando a luta para além da derrota na capital."},
      {"letra": "E", "texto": "liderar a retomada definitiva do Recife em 1850, restaurando o governo praieiro por meio de nova ofensiva urbana."}
    ]'::jsonb,
  'D',
  'Pedro Ivo Veloso da Silveira ganhou destaque na fase posterior da Praieira, quando a derrota no Recife deslocou a resistência para o interior, prolongando os combates até 1850.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A derrota no Recife não encerrou a resistência praieira. Nesse contexto, Pedro Ivo Veloso da Silveira destacou-se por:'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q125 — Revolução Praieira — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '68b2856b-08ed-408a-bc53-c09bfb41b5d6',
  m.id,
  NULL,
  'Revolução Praieira',
  'Sobre as reivindicações políticas e a composição social da Revolução Praieira, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A crítica à presença portuguesa no comércio varejista levou os praieiros a defender a expulsão de todos os estrangeiros residentes na província."},
      {"letra": "B", "texto": "O movimento permaneceu restrito ao embate parlamentar entre liberais e conservadores e não chegou a assumir forma insurrecional armada."},
      {"letra": "C", "texto": "O Manifesto ao Mundo reuniu suas reivindicações políticas e incluiu, entre elas, a abolição imediata e geral da escravidão em Pernambuco."},
      {"letra": "D", "texto": "A participação popular levou a direção praieira a adotar um programa uniforme de expropriação dos grandes engenhos e redistribuição de terras."},
      {"letra": "E", "texto": "O movimento reuniu correntes diversas e críticas à concentração de poder e ao comércio, sem programa social único nem defesa unânime da abolição imediata."}
    ]'::jsonb,
  'E',
  'A Revolução Praieira reuniu liberais de posições diferentes e contou com participação popular, sem programa social único nem abolição imediata da escravidão.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre as reivindicações políticas e a composição social da Revolução Praieira, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q126 — Revolução Praieira — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b1d2901c-5d04-4b34-a8d2-11dd08b8375c',
  m.id,
  NULL,
  'Revolução Praieira',
  'Sobre a Revolução Praieira, analise as assertivas a seguir:
I. O Diário Novo, sediado na Rua da Praia, relaciona-se à origem da denominação ''praieiros''.
II. O Manifesto ao Mundo reivindicou liberdade de imprensa, voto livre e universal e extinção do Poder Moderador.
III. Nunes Machado morreu no ataque ao Recife, em 1849; Pedro Ivo manteve-se ligado à resistência armada posterior.
IV. A Revolução Praieira ocorreu no Segundo Reinado e é distinta da Confederação do Equador e da Cabanada.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e IV estão corretas."},
      {"letra": "C", "texto": "I, II, III e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "Apenas III está correta."}
    ]'::jsonb,
  'C',
  'Todas as assertivas (I, II, III e IV) estão corretas e retratam adequadamente a Revolução Praieira no Segundo Reinado.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Revolução Praieira, analise as assertivas a seguir:
I. O Diário Novo, sediado na Rua da Praia, relaciona-se à origem da denominação ''praieiros''.
II. O Manifesto ao Mundo reivindicou liberdade de imprensa, voto livre e universal e extinção do Poder Moderador.
III. Nunes Machado morreu no ataque ao Recife, em 1849; Pedro Ivo manteve-se ligado à resistência armada posterior.
IV. A Revolução Praieira ocorreu no Segundo Reinado e é distinta da Confederação do Equador e da Cabanada.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q127 — Pernambuco no Período Republicano — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7151ece0-5df4-4d7e-8cf0-e0e3ddb5819d',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Na historiografia política pernambucana, o termo ''rosismo'' não se limita à ocupação direta do governo estadual por Rosa e Silva. Assinale a alternativa que melhor caracteriza esse arranjo político.',
  '[
      {"letra": "A", "texto": "Correspondia a um governo militar exercido pessoalmente por Rosa e Silva em Pernambuco após a Revolução de 1930."},
      {"letra": "B", "texto": "Designa a rede oligárquica ligada a Rosa e Silva, sustentada por alianças e sucessões governistas até a crise de 1911."},
      {"letra": "C", "texto": "Rosismo foi a denominação de um movimento sindical urbano recifense criado para combater as oligarquias açucareiras no início do século XX."},
      {"letra": "D", "texto": "A expressão refere-se ao período em que Pernambuco permaneceu sob intervenção federal contínua, sem governadores estaduais escolhidos pelas forças políticas locais."},
      {"letra": "E", "texto": "O rosismo surgiu depois de 1945 como corrente interna do PSD organizada sob a liderança de Agamenon Magalhães."}
    ]'::jsonb,
  'B',
  'O rosismo designa a rede de poder ligada a Francisco de Assis Rosa e Silva, que influenciou sucessões e alianças políticas em Pernambuco entre 1896 e 1911.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na historiografia política pernambucana, o termo ''rosismo'' não se limita à ocupação direta do governo estadual por Rosa e Silva. Assinale a alternativa que melhor caracteriza esse arranjo político.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q128 — Pernambuco no Período Republicano — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '90b6f620-baa3-4d43-948e-4e1fb14b2759',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A disputa pelo governo de Pernambuco em 1911 colocou frente a frente Rosa e Silva e o general Emídio Dantas Barreto. Sobre essa crise política, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A eleição gerou intensa mobilização e violência no Recife; Dantas Barreto acabou reconhecido governador, encerrando o longo predomínio rosista."},
      {"letra": "B", "texto": "Rosa e Silva venceu sem contestação e permaneceu no governo estadual até a Revolução de 1930."},
      {"letra": "C", "texto": "O conflito de 1911 ocorreu porque Dantas Barreto defendia a restauração da monarquia e Rosa e Silva pretendia instaurar uma república socialista."},
      {"letra": "D", "texto": "A disputa permaneceu restrita à Assembleia Legislativa, sem manifestações de rua, participação militar ou ataques a órgãos de imprensa."},
      {"letra": "E", "texto": "A crise terminou com a nomeação de Agamenon Magalhães como interventor federal em Pernambuco."}
    ]'::jsonb,
  'A',
  'A disputa entre rosistas e dantistas em 1911 levou o Recife a confrontos de rua, atuação de tropas e ataques a jornais; Dantas Barreto foi reconhecido governador, encerrando o predomínio rosista.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A disputa pelo governo de Pernambuco em 1911 colocou frente a frente Rosa e Silva e o general Emídio Dantas Barreto. Sobre essa crise política, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q129 — Pernambuco no Período Republicano — gabarito D — pegadinha
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'c57e4333-647c-4032-9d22-d5c33fe2dc44',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A crise política pernambucana de 1911 permite observar características e tensões da Primeira República. Sobre esse episódio, assinale a alternativa INCORRETA.',
  '[
      {"letra": "A", "texto": "A polarização entre rosistas e dantistas ultrapassou a disputa estritamente parlamentar e alcançou as ruas do Recife."},
      {"letra": "B", "texto": "A vinculação do Diario de Pernambuco a Rosa e Silva tornou o jornal um dos alvos das tensões políticas daquele momento."},
      {"letra": "C", "texto": "A presença de forças militares na conjuntura demonstra que a competição política não se desenvolveu em ambiente de neutralidade institucional absoluta."},
      {"letra": "D", "texto": "A substituição do rosismo por Dantas Barreto ocorreu por alternância pacífica, com resultado aceito imediatamente pelos grupos concorrentes."},
      {"letra": "E", "texto": "O desfecho de 1911 é associado ao encerramento de aproximadamente quinze anos de predomínio da oligarquia rosista em Pernambuco."}
    ]'::jsonb,
  'D',
  'Incorreta: a crise de 1911 não foi transição pacífica; houve confrontos de rua, atuação militar e contestação eleitoral no Recife.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A crise política pernambucana de 1911 permite observar características e tensões da Primeira República. Sobre esse episódio, assinale a alternativa INCORRETA.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q130 — Pernambuco no Período Republicano — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '14a31917-8485-4731-8d31-db02c9c02d3b',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A Revolução de 1930 alterou o quadro político de Pernambuco e rompeu a sucessão de governos da Primeira República. Nesse contexto, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Estácio Coimbra permaneceu no governo após 1930 e foi confirmado por Getúlio Vargas como interventor federal."},
      {"letra": "B", "texto": "Carlos de Lima Cavalcanti apoiou o movimento de 1930 em Pernambuco e, após a vitória revolucionária, assumiu a interventoria federal no Estado."},
      {"letra": "C", "texto": "A Revolução de 1930 restaurou o rosismo e devolveu a Rosa e Silva o controle formal do governo pernambucano."},
      {"letra": "D", "texto": "O movimento de 1930 não produziu mudanças na administração estadual, limitando-se à substituição do presidente da República."},
      {"letra": "E", "texto": "Agamenon Magalhães assumiu a interventoria pernambucana em 1930 e permaneceu nela, sem interrupção, até 1952."}
    ]'::jsonb,
  'B',
  'A Revolução de 1930 derrubou Estácio Coimbra e levou Carlos de Lima Cavalcanti à interventoria federal em Pernambuco.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução de 1930 alterou o quadro político de Pernambuco e rompeu a sucessão de governos da Primeira República. Nesse contexto, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q131 — Pernambuco no Período Republicano — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8170a8bb-61be-467c-8ff4-e344823a41b6',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A implantação do Estado Novo, em 1937, também modificou a estrutura de poder em Pernambuco. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Carlos de Lima Cavalcanti foi mantido como governador constitucional durante todo o Estado Novo, eleito por voto direto em 1938."},
      {"letra": "B", "texto": "O Estado Novo extinguiu a figura dos interventores estaduais e ampliou a autonomia política das unidades da Federação."},
      {"letra": "C", "texto": "Agamenon Magalhães chegou ao governo pernambucano por eleição popular realizada imediatamente após a Constituição de 1937."},
      {"letra": "D", "texto": "Pernambuco permaneceu sem chefe do Executivo entre 1937 e 1945 porque a administração passou diretamente ao governo federal."},
      {"letra": "E", "texto": "A centralização do Estado Novo afastou Carlos de Lima Cavalcanti e levou Agamenon Magalhães à interventoria federal em Pernambuco, exercida de 1937 a 1945."}
    ]'::jsonb,
  'E',
  'Com o Estado Novo (1937), Carlos de Lima Cavalcanti foi afastado e Agamenon Magalhães assumiu a interventoria federal em Pernambuco (1937–1945).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A implantação do Estado Novo, em 1937, também modificou a estrutura de poder em Pernambuco. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q132 — Pernambuco no Período Republicano — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8718c5d7-7670-4a9a-8bda-85f6b97d0f11',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A respeito da primeira passagem de Agamenon Magalhães pelo governo de Pernambuco, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Sua administração entre 1937 e 1945 ocorreu como interventoria vinculada ao Estado Novo e, portanto, não resultou de uma eleição estadual competitiva para governador."},
      {"letra": "B", "texto": "Agamenon governou Pernambuco nesse período como opositor declarado de Getúlio Vargas e defensor da imediata descentralização federativa."},
      {"letra": "C", "texto": "A interventoria foi instituída depois da redemocratização de 1945, com a finalidade de impedir a reorganização partidária no Estado."},
      {"letra": "D", "texto": "Durante todo o período de 1937 a 1945, Pernambuco conservou Assembleia Legislativa em funcionamento regular e plena autonomia partidária."},
      {"letra": "E", "texto": "Agamenon assumiu o governo apenas após a morte de Getúlio Vargas, já na segunda metade da década de 1950."}
    ]'::jsonb,
  'A',
  'De 1937 a 1945, Agamenon Magalhães governou Pernambuco como interventor federal nomeado no regime autoritário do Estado Novo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da primeira passagem de Agamenon Magalhães pelo governo de Pernambuco, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q133 — Pernambuco no Período Republicano — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4a78b599-7d7a-4c06-ad5c-91c598f9cb7a',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Agamenon Magalhães voltou ao governo de Pernambuco em contexto distinto daquele da interventoria do Estado Novo. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Retornou em 1945 por nova nomeação de Getúlio Vargas e permaneceu como interventor até 1964."},
      {"letra": "B", "texto": "Foi escolhido governador pela Assembleia Constituinte estadual em 1934 e somente tomou posse dezesseis anos depois."},
      {"letra": "C", "texto": "Reassumiu o governo em 1955, após derrotar Miguel Arraes na primeira eleição direta para governador realizada no Estado."},
      {"letra": "D", "texto": "Eleito em 1950, voltou ao governo em 1951, no regime constitucional, e morreu no exercício do cargo em 1952."},
      {"letra": "E", "texto": "Seu retorno ocorreu como consequência direta do golpe de 1964, quando substituiu Miguel Arraes."}
    ]'::jsonb,
  'D',
  'Após ser interventor (1937–1945), Agamenon venceu a eleição de 1950, tomou posse em 1951 no regime democrático e morreu no cargo em 1952.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Agamenon Magalhães voltou ao governo de Pernambuco em contexto distinto daquele da interventoria do Estado Novo. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q134 — Pernambuco no Período Republicano — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '642e383c-cbad-4033-ab1d-35fb14f2d477',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos da história republicana de Pernambuco.',
  '[
      {"letra": "A", "texto": "Criação do MCP → crise de 1911 → interventoria de Agamenon Magalhães → Revolução de 1930 → organização de Galileia."},
      {"letra": "B", "texto": "Revolução de 1930 → crise de 1911 → organização de Galileia → interventoria de Agamenon → criação do MCP."},
      {"letra": "C", "texto": "Crise de 1911 → Revolução de 1930 → interventoria de Agamenon em 1937 → organização de Galileia em 1955 → MCP em 1960."},
      {"letra": "D", "texto": "Interventoria de Agamenon → crise de 1911 → criação do MCP → Revolução de 1930 → organização de Galileia."},
      {"letra": "E", "texto": "Organização de Galileia → Revolução de 1930 → crise de 1911 → interventoria de Agamenon → criação do MCP."}
    ]'::jsonb,
  'C',
  'Ordem correta: crise de 1911 → Revolução de 1930 → interventoria de Agamenon (1937) → Galileia (1955) → MCP (1960).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos da história republicana de Pernambuco.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q135 — Pernambuco no Período Republicano — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '09eb9f27-73f7-48f1-98a2-18eaaa2b83b4',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'O ressurgimento das Ligas Camponesas em Pernambuco, na década de 1950, está diretamente relacionado ao Engenho Galileia, em Vitória de Santo Antão. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A primeira organização de Galileia surgiu como sindicato patronal de usineiros destinado a impedir a aplicação da legislação trabalhista no campo."},
      {"letra": "B", "texto": "Em 1955, trabalhadores do Engenho Galileia organizaram uma sociedade agrícola que se tornou núcleo de referência das Ligas Camponesas e da mobilização em torno da questão agrária."},
      {"letra": "C", "texto": "A Liga da Galileia foi criada pelo governo federal depois do golpe de 1964 para reassentar trabalhadores expulsos de outros engenhos."},
      {"letra": "D", "texto": "O movimento nasceu no Sertão e somente chegou à Zona da Mata depois de sua expansão para a Paraíba e o Rio Grande do Norte."},
      {"letra": "E", "texto": "Desde sua fundação, Galileia funcionou como organização clandestina exclusivamente armada, sem atuação associativa ou jurídica."}
    ]'::jsonb,
  'B',
  'Em 1955, trabalhadores do Engenho Galileia (Vitória de Santo Antão) fundaram a sociedade agrícola referência das Ligas Camponesas.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O ressurgimento das Ligas Camponesas em Pernambuco, na década de 1950, está diretamente relacionado ao Engenho Galileia, em Vitória de Santo Antão. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q136 — Pernambuco no Período Republicano — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '46821fe2-9a6c-4da9-a59f-319c0e749e8d',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Qual personagem se destacou como advogado dos trabalhadores de Galileia e articulador das Ligas Camponesas em Pernambuco?',
  '[
      {"letra": "A", "texto": "Gregório Bezerra."},
      {"letra": "B", "texto": "Paulo Freire."},
      {"letra": "C", "texto": "Agamenon Magalhães."},
      {"letra": "D", "texto": "Miguel Arraes."},
      {"letra": "E", "texto": "Francisco Julião."}
    ]'::jsonb,
  'E',
  'Francisco Julião era advogado e deputado estadual, atuando como articulador jurídico e político das Ligas Camponesas em Pernambuco.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Qual personagem se destacou como advogado dos trabalhadores de Galileia e articulador das Ligas Camponesas em Pernambuco?'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q137 — Pernambuco no Período Republicano — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '03ed9564-11c2-40e6-aa1a-15bb6fcddfbc',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Em 1959, a questão do Engenho Galileia alcançou novo patamar político em Pernambuco. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A desapropriação de Galileia, sancionada no governo Cid Sampaio, teve grande repercussão para os trabalhadores, sem equivaler a uma reforma agrária nacional."},
      {"letra": "B", "texto": "A medida de 1959 dissolveu as Ligas Camponesas e proibiu a criação de novos núcleos em Pernambuco e em outros estados."},
      {"letra": "C", "texto": "Galileia foi desapropriada por decreto do governo militar, depois de 1964, como parte da repressão aos movimentos rurais."},
      {"letra": "D", "texto": "A desapropriação foi rejeitada pela Assembleia Legislativa e só ocorreu após decisão do Supremo Tribunal Federal na década de 1970."},
      {"letra": "E", "texto": "O episódio transferiu o engenho para proprietários estrangeiros e retirou os moradores da área, encerrando a mobilização camponesa."}
    ]'::jsonb,
  'A',
  'Em 1959, no governo Cid Sampaio, a desapropriação de Galileia deu visibilidade nacional à luta pela reforma agrária, sem equivaler a uma reforma agrária nacional.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em 1959, a questão do Engenho Galileia alcançou novo patamar político em Pernambuco. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q138 — Pernambuco no Período Republicano — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f0278387-c552-4679-8d32-6544b2144c45',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A respeito das Ligas Camponesas e da questão agrária em Pernambuco no final dos anos 1950 e início dos anos 1960, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A experiência de Galileia impulsionou outras associações em Pernambuco, mas as Ligas não alcançaram projeção organizada em outros estados do Nordeste."},
      {"letra": "B", "texto": "A atuação de Francisco Julião privilegiou a mobilização pública, mas rejeitou o uso dos tribunais em conflitos fundiários por considerá-los incompatíveis com a luta camponesa."},
      {"letra": "C", "texto": "A expansão das Ligas levou à sua incorporação integral aos sindicatos rurais reconhecidos pelo Estado, desaparecendo como forma associativa antes de 1964."},
      {"letra": "D", "texto": "As Ligas ampliaram o debate sobre reforma agrária e direitos no campo, articulando organização associativa, mobilização política e atuação jurídica."},
      {"letra": "E", "texto": "A desapropriação do Engenho Galileia, em 1959, encerrou a mobilização das Ligas e retirou a reforma agrária da agenda política pernambucana."}
    ]'::jsonb,
  'D',
  'As Ligas Camponesas combinavam organização associativa, mobilização política, reivindicação de direitos e uso de instrumentos judiciais nos conflitos fundiários.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito das Ligas Camponesas e da questão agrária em Pernambuco no final dos anos 1950 e início dos anos 1960, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q139 — Pernambuco no Período Republicano — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '645337a5-f9fa-43d0-bc7e-113fcd9a6a80',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'O Movimento de Cultura Popular (MCP) tornou-se uma das experiências mais conhecidas da vida política e cultural pernambucana do início da década de 1960. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Criado em 1960 na gestão municipal de Miguel Arraes, o MCP articulou educação e cultura popular e reuniu diferentes setores no Sítio da Trindade."},
      {"letra": "B", "texto": "Sua atividade restringiu-se a apresentações folclóricas, sem programas de alfabetização, educação popular ou participação de intelectuais e artistas."},
      {"letra": "C", "texto": "O MCP foi criado durante o Estado Novo como departamento de propaganda da interventoria de Agamenon Magalhães."},
      {"letra": "D", "texto": "O movimento foi fundado em 1964 pelo governo militar com o objetivo de substituir as organizações estudantis existentes no Recife."},
      {"letra": "E", "texto": "O MCP surgiu no Engenho Galileia como braço cultural das Ligas Camponesas e permaneceu exclusivamente voltado à população rural."}
    ]'::jsonb,
  'A',
  'Criado em 1960 na Prefeitura de Miguel Arraes, o MCP articulou educação e cultura popular com referência no Sítio da Trindade.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Movimento de Cultura Popular (MCP) tornou-se uma das experiências mais conhecidas da vida política e cultural pernambucana do início da década de 1960. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q140 — Pernambuco no Período Republicano — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8e44e740-3eaf-4a9e-83c1-69bd44d5dbed',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Paulo Freire esteve relacionado às experiências de educação popular desenvolvidas no início da década de 1960. A respeito dessa relação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Freire dirigiu a repressão ao MCP após 1964 e somente depois desse período passou a trabalhar com alfabetização de adultos."},
      {"letra": "B", "texto": "Freire participou do MCP no Recife; a experiência de alfabetização de Angicos ocorreu no Rio Grande do Norte, não no próprio Recife."},
      {"letra": "C", "texto": "O educador criou o MCP durante a interventoria de Agamenon Magalhães, na década de 1940, e o transferiu para Angicos em 1950."},
      {"letra": "D", "texto": "Sua atuação no MCP limitou-se à administração financeira, sem relação com debates sobre educação de adultos e cultura popular."},
      {"letra": "E", "texto": "Paulo Freire assumiu o governo de Pernambuco após a deposição de Miguel Arraes e transformou o MCP em secretaria estadual."}
    ]'::jsonb,
  'B',
  'Paulo Freire integrou o MCP no Recife; a famosa experiência de alfabetização de Angicos ocorreu posteriormente no Rio Grande do Norte.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Paulo Freire esteve relacionado às experiências de educação popular desenvolvidas no início da década de 1960. A respeito dessa relação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q141 — Pernambuco no Período Republicano — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '28408525-b20e-4446-bf8a-73054dc10cfa',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'A trajetória de Miguel Arraes antes de 1964 reuniu experiências no governo municipal e estadual. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Arraes chegou diretamente ao governo estadual em 1937, indicado por Getúlio Vargas, e somente depois exerceu a Prefeitura do Recife."},
      {"letra": "B", "texto": "Sua carreira política começou nas Ligas Camponesas como presidente da sociedade do Engenho Galileia, sem passagem por cargos administrativos."},
      {"letra": "C", "texto": "Foi prefeito do Recife apenas depois de retornar do exílio, na década de 1980, não tendo ocupado o cargo antes de 1964."},
      {"letra": "D", "texto": "Em 1962, Arraes perdeu a eleição para governador e permaneceu como prefeito até ser nomeado interventor após o golpe de 1964."},
      {"letra": "E", "texto": "Arraes foi prefeito do Recife antes de ser eleito governador em 1962; tomou posse em 1963 e foi deposto em 1964."}
    ]'::jsonb,
  'E',
  'Miguel Arraes foi prefeito do Recife (quando criou o MCP em 1960), elegeu-se governador em 1962, tomou posse em janeiro de 1963 e foi deposto em 1º de abril de 1964.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A trajetória de Miguel Arraes antes de 1964 reuniu experiências no governo municipal e estadual. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q142 — Pernambuco no Período Republicano — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd35e398a-0ecf-4191-a9bb-048759db5324',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'As relações de trabalho na zona canavieira constituíram um dos focos de tensão durante o governo de Miguel Arraes. Sobre esse tema, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O governo estadual mediou negociações entre trabalhadores e usineiros que ampliaram a aplicação de direitos trabalhistas e do salário mínimo na zona canavieira."},
      {"letra": "B", "texto": "Arraes revogou a legislação trabalhista rural e proibiu sindicatos e associações de trabalhadores na Zona da Mata."},
      {"letra": "C", "texto": "O chamado Acordo do Campo extinguiu a propriedade privada dos engenhos e transferiu toda a produção açucareira para o Estado."},
      {"letra": "D", "texto": "As relações entre governo e trabalhadores rurais permaneceram sem qualquer conflito político, pois usineiros e sindicatos apoiavam unanimemente a mesma política agrária."},
      {"letra": "E", "texto": "A política trabalhista estadual só começou depois do golpe de 1964, quando Arraes foi mantido no cargo pelas Forças Armadas."}
    ]'::jsonb,
  'A',
  'O Acordo do Campo (1963), mediado pelo governo estadual após greve, garantiu reajuste salarial e aplicação de direitos trabalhistas na zona canavieira.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'As relações de trabalho na zona canavieira constituíram um dos focos de tensão durante o governo de Miguel Arraes. Sobre esse tema, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q143 — Pernambuco no Período Republicano — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9fd847b9-4113-4100-95fe-e6727a3dc92e',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'O golpe de 1964 teve efeitos imediatos sobre o governo estadual e sobre organizações políticas e culturais de Pernambuco. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Miguel Arraes aderiu ao movimento militar, permaneceu governador e determinou o fechamento voluntário do MCP."},
      {"letra": "B", "texto": "O Palácio do Campo das Princesas não foi atingido pela crise, pois a deposição dos governos estaduais ocorreu apenas meses depois da queda de João Goulart."},
      {"letra": "C", "texto": "O MCP foi preservado como instituição pública de alfabetização e incorporado sem alterações à administração instalada após o golpe."},
      {"letra": "D", "texto": "Em 1º de abril de 1964, tropas cercaram o Palácio; Arraes foi deposto e preso, e o MCP foi reprimido."},
      {"letra": "E", "texto": "A ruptura de 1964 restaurou o governo de Agamenon Magalhães e reabriu as Ligas Camponesas sob direção oficial."}
    ]'::jsonb,
  'D',
  'Em 1º de abril de 1964, tropas cercaram o Palácio do Campo das Princesas. Arraes recusou-se a renunciar, foi deposto e preso, e o MCP foi reprimido e teve sua sede invadida.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O golpe de 1964 teve efeitos imediatos sobre o governo estadual e sobre organizações políticas e culturais de Pernambuco. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q144 — Pernambuco no Período Republicano — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e8c3bf15-e778-43f0-8555-b17715e402d5',
  m.id,
  NULL,
  'Pernambuco no Período Republicano',
  'Sobre Pernambuco no período republicano, analise as assertivas a seguir:
I. A crise de 1911 encerrou o longo predomínio rosista e levou Dantas Barreto ao governo de Pernambuco.
II. O Engenho Galileia tornou-se referência das Ligas Camponesas a partir de 1955, e sua desapropriação em 1959 teve forte repercussão política.
III. O MCP foi criado no Recife em 1960 e relacionou educação popular, cultura e participação de intelectuais e artistas.
IV. Miguel Arraes, eleito governador em 1962, foi deposto e preso durante o golpe de 1964.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e IV estão corretas."},
      {"letra": "C", "texto": "Apenas III está correta."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'E',
  'Os quatro enunciados (I, II, III e IV) estão corretos e sintetizam os marcos do século XX pernambucano.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre Pernambuco no período republicano, analise as assertivas a seguir:
I. A crise de 1911 encerrou o longo predomínio rosista e levou Dantas Barreto ao governo de Pernambuco.
II. O Engenho Galileia tornou-se referência das Ligas Camponesas a partir de 1955, e sua desapropriação em 1959 teve forte repercussão política.
III. O MCP foi criado no Recife em 1960 e relacionou educação popular, cultura e participação de intelectuais e artistas.
IV. Miguel Arraes, eleito governador em 1962, foi deposto e preso durante o golpe de 1964.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q145 — Manifestações da Cultura Popular Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd60e2ec1-933b-4c6a-ac78-39e5ffdb9d81',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'O frevo consolidou-se como uma das expressões mais características do carnaval pernambucano. A respeito de sua formação histórica, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi introduzido por companhias europeias de dança e permaneceu restrito aos teatros."},
      {"letra": "B", "texto": "Nasceu fora do carnaval e só chegou às ruas após 1950."},
      {"letra": "C", "texto": "Formou-se no fim do século XIX no Recife, ligado a bandas, agremiações e capoeiras."},
      {"letra": "D", "texto": "Originou-se nos engenhos da Mata Norte e migrou depois para o Recife."},
      {"letra": "E", "texto": "Nasceu de coroações de reis do Congo e só depois se tornou carnavalesco."}
    ]'::jsonb,
  'C',
  'O frevo tomou forma no ambiente urbano do Recife no final do século XIX, ligado às bandas de música, agremiações carnavalescas e capoeiras.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O frevo consolidou-se como uma das expressões mais características do carnaval pernambucano. A respeito de sua formação histórica, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q146 — Manifestações da Cultura Popular Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '11c1f720-7c16-45f4-b172-61f13bd2eeea',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Ao longo do século XX, consolidou-se uma classificação das modalidades musicais do frevo. Assinale a alternativa que apresenta corretamente essa diferenciação.',
  '[
      {"letra": "A", "texto": "O frevo de rua é essencialmente cantado, enquanto o frevo-canção se caracteriza pela ausência de letra e pelo predomínio dos metais."},
      {"letra": "B", "texto": "O frevo-canção é executado apenas por instrumentos de percussão e não guarda relação musical com o frevo de rua."},
      {"letra": "C", "texto": "O frevo de bloco corresponde ao nome utilizado em Pernambuco para o maracatu de baque solto, sendo acompanhado por caboclos de lança."},
      {"letra": "D", "texto": "O frevo de rua é instrumental; o frevo-canção incorpora letra e canto; e o frevo de bloco tem caráter lírico, com pau e corda e canto coletivo."},
      {"letra": "E", "texto": "As três modalidades foram definidas ainda no século XVII e permaneceram sem alterações desde o período colonial."}
    ]'::jsonb,
  'D',
  'Frevo de rua: instrumental; frevo-canção: letra e canto; frevo de bloco: lírico, orquestra de pau e corda e canto coletivo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Ao longo do século XX, consolidou-se uma classificação das modalidades musicais do frevo. Assinale a alternativa que apresenta corretamente essa diferenciação.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q147 — Manifestações da Cultura Popular Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0343b954-c2fe-4738-8a13-51b427040f07',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'A dança característica do frevo é conhecida como passo. Sobre sua formação e suas características, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O passo se desenvolveu com a música do frevo, marcado por improvisação e por movimentos historicamente relacionados à ginga da capoeira."},
      {"letra": "B", "texto": "O passo corresponde a uma coreografia fixa, executada obrigatoriamente em pares e sem possibilidade de criação individual do dançarino."},
      {"letra": "C", "texto": "A dança foi importada diretamente dos salões franceses e conservou a técnica do balé clássico como fundamento principal."},
      {"letra": "D", "texto": "O passo surgiu apenas depois do reconhecimento do frevo pela Unesco, como recurso de valorização turística da manifestação."},
      {"letra": "E", "texto": "Sua execução tradicional dispensa relação com a música, pois os movimentos são definidos exclusivamente pelo figurino do passista."}
    ]'::jsonb,
  'A',
  'O passo desenvolveu-se junto com a música do frevo, marcado pela improvisação e por movimentos ligados à ginga dos capoeiristas.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A dança característica do frevo é conhecida como passo. Sobre sua formação e suas características, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q148 — Manifestações da Cultura Popular Pernambucana — gabarito E — pegadinha
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'db971eb5-9cf4-4892-8537-72851c4f1339',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'O reconhecimento patrimonial do frevo ocorreu em diferentes esferas. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O frevo foi tombado como patrimônio material federal em 1937 e inscrito pela Unesco como patrimônio natural em 2001."},
      {"letra": "B", "texto": "A Unesco reconheceu o frevo antes de qualquer proteção nacional, e o Iphan somente realizou seu registro após 2020."},
      {"letra": "C", "texto": "O reconhecimento federal ocorreu exclusivamente sobre partituras e instrumentos históricos, sem alcançar a dança e as práticas sociais relacionadas ao frevo."},
      {"letra": "D", "texto": "O frevo foi registrado pelo Iphan em 2012 e reconhecido pela Unesco em 2007, nessa ordem."},
      {"letra": "E", "texto": "O frevo foi registrado como Patrimônio Cultural do Brasil em 2007 e reconhecido pela Unesco como Patrimônio Cultural Imaterial da Humanidade em 2012."}
    ]'::jsonb,
  'E',
  'Em 2007, o Iphan registrou o frevo como Patrimônio Cultural do Brasil; em 2012, a Unesco o incluiu como Patrimônio Cultural Imaterial da Humanidade.',
  'Instituto AOCP',
  true,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O reconhecimento patrimonial do frevo ocorreu em diferentes esferas. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q149 — Manifestações da Cultura Popular Pernambucana — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '275b9c2c-7cfc-4f98-9d26-25f6bd669560',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'O Maracatu Nação, também denominado Maracatu de Baque Virado, integra o patrimônio cultural pernambucano. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Sua formação histórica está vinculada principalmente aos trabalhadores do ciclo canavieiro da Zona da Mata Norte e tem no caboclo de lança sua figura central."},
      {"letra": "B", "texto": "O Maracatu Nação se concentra historicamente na Região Metropolitana do Recife e articula cortejo real, batuque, personagens simbólicos e calunga."},
      {"letra": "C", "texto": "Trata-se de um folguedo natalino encenado com dezenas de figuras mascaradas e encerrado tradicionalmente pela aparição do boi."},
      {"letra": "D", "texto": "O Maracatu Nação é uma modalidade instrumental do frevo, executada exclusivamente por orquestras de metais durante o carnaval."},
      {"letra": "E", "texto": "Sua principal característica é a dança em roda sem distinção entre participantes, acompanhada por versos respondidos coletivamente."}
    ]'::jsonb,
  'B',
  'O Maracatu Nação (Baque Virado) tem enraizamento no Recife e Olinda, articulando cortejo real, batuque, personagens simbólicos e a calunga.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Maracatu Nação, também denominado Maracatu de Baque Virado, integra o patrimônio cultural pernambucano. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q150 — Manifestações da Cultura Popular Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '269dc6c9-d31e-4302-b137-650fe415d5cf',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Qual alternativa caracteriza corretamente o Maracatu de Baque Solto, também conhecido como Maracatu Rural?',
  '[
      {"letra": "A", "texto": "A manifestação surgiu no centro urbano do Recife a partir das antigas coroações de reis do Congo e utiliza exclusivamente conjuntos percussivos de alfaias."},
      {"letra": "B", "texto": "O baque solto corresponde a uma modalidade de ciranda desenvolvida nas praias pernambucanas e organizada em grandes rodas de dançantes."},
      {"letra": "C", "texto": "Sua ocorrência tradicional está ligada ao ciclo natalino, com personagens mascarados, figuras cômicas e a presença final do boi."},
      {"letra": "D", "texto": "O Maracatu Rural liga-se à Zona da Mata Norte e ao universo canavieiro, reunindo música, dança e poesia e tendo o caboclo de lança como figura emblemática."},
      {"letra": "E", "texto": "O maracatu rural deixou de ser praticado após a mecanização da cana e atualmente existe apenas como reconstrução museológica."}
    ]'::jsonb,
  'D',
  'O Maracatu de Baque Solto (Rural) liga-se à Zona da Mata Norte e ao universo canavieiro, tendo o caboclo de lança como figura emblemática.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Qual alternativa caracteriza corretamente o Maracatu de Baque Solto, também conhecido como Maracatu Rural?'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q151 — Manifestações da Cultura Popular Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b0e4f8d9-3860-478a-b52b-b42d472b06c2',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Sobre as diferenças entre o Maracatu Nação e o Maracatu de Baque Solto, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Nação: Recife e baque virado; Baque Solto: Mata Norte e caboclo de lança."},
      {"letra": "B", "texto": "Nação é rural; Baque Solto nasceu nos clubes urbanos do Recife."},
      {"letra": "C", "texto": "Baque virado e baque solto designam a mesma manifestação."},
      {"letra": "D", "texto": "Nação pertence ao ciclo junino; Baque Solto, ao natalino."},
      {"letra": "E", "texto": "Baque Solto não possui música própria e usa orquestra de frevo."}
    ]'::jsonb,
  'A',
  'Maracatu Nação (Baque Virado): Recife/RMR e cortejo real. Maracatu de Baque Solto (Rural): Mata Norte canavieira e caboclo de lança.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre as diferenças entre o Maracatu Nação e o Maracatu de Baque Solto, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q152 — Manifestações da Cultura Popular Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '92cc1acd-d3b2-41c9-a1bf-7c4aeffe69ba',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Os Caboclinhos constituem uma forma de expressão presente na cultura popular pernambucana. Sobre essa manifestação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Os grupos reproduzem exclusivamente danças europeias de salão e não apresentam referências indígenas ou afro-indígenas em sua composição simbólica."},
      {"letra": "B", "texto": "A manifestação está limitada ao Sertão de Pernambuco e não possui relação histórica com o carnaval da Região Metropolitana do Recife."},
      {"letra": "C", "texto": "Os Caboclinhos combinam dança, música e referências indígenas e afro-indígenas; a manobra integra a dança e a preaca participa da marcação rítmica."},
      {"letra": "D", "texto": "O Caboclinho é outra denominação do Maracatu Nação, sendo a calunga o principal instrumento utilizado pelos dançarinos."},
      {"letra": "E", "texto": "O reconhecimento patrimonial federal extinguiu as variações entre os grupos e fixou uma coreografia única obrigatória para todas as agremiações."}
    ]'::jsonb,
  'C',
  'Os Caboclinhos combinam dança, música e referências indígenas e afro-indígenas; a manobra integra a dança e a preaca marca o ritmo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Os Caboclinhos constituem uma forma de expressão presente na cultura popular pernambucana. Sobre essa manifestação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q153 — Manifestações da Cultura Popular Pernambucana — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd0ee9865-b9bc-4a7f-928a-d826e74986bd',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'O Cavalo-Marinho é uma das manifestações tradicionais relacionadas à Zona da Mata pernambucana. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Trata-se de uma modalidade de frevo instrumental executada por bandas militares no carnaval de Recife e Olinda."},
      {"letra": "B", "texto": "É uma brincadeira da Zona da Mata que reúne teatro, música, dança e personagens, associada especialmente ao ciclo natalino."},
      {"letra": "C", "texto": "O Cavalo-Marinho se organiza exclusivamente como dança de roda e não possui personagens, diálogos ou elementos dramáticos."},
      {"letra": "D", "texto": "Sua origem está ligada aos comerciantes do Recife setecentista e às disputas políticas da Guerra dos Mascates."},
      {"letra": "E", "texto": "O folguedo foi criado depois de 1988 como política pública de recuperação de tradições rurais desaparecidas."}
    ]'::jsonb,
  'B',
  'O Cavalo-Marinho é uma brincadeira da Zona da Mata Norte que reúne teatro, música, dança e personagens, associada ao ciclo natalino (reconhecida pelo Iphan em 2014).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Cavalo-Marinho é uma das manifestações tradicionais relacionadas à Zona da Mata pernambucana. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q154 — Manifestações da Cultura Popular Pernambucana — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f5b995f9-97f4-4741-8585-f273370f9a64',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'A Ciranda do Nordeste apresenta formas variadas de realização, mas conserva elementos recorrentes. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A roda é formada por pares fixos, definidos antes da apresentação, e novos participantes não costumam ser incorporados durante a execução."},
      {"letra": "B", "texto": "É manifestação voltada predominantemente ao público infantil e se desenvolveu fora das festas comunitárias frequentadas por adultos."},
      {"letra": "C", "texto": "A prática se consolidou apenas em ambientes litorâneos, sem tradição relevante em engenhos, ruas ou praças."},
      {"letra": "D", "texto": "Sua forma musical depende de conjuntos de metais e prescinde de canto responsorial e instrumentos de percussão."},
      {"letra": "E", "texto": "A ciranda articula música, poesia e dança de roda, com participação coletiva marcada por canto, resposta do coro e movimentos compartilhados."}
    ]'::jsonb,
  'E',
  'A ciranda articula música, poesia e dança de roda, com participação coletiva marcada por canto, resposta do coro e movimentos compartilhados.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Ciranda do Nordeste apresenta formas variadas de realização, mas conserva elementos recorrentes. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q155 — Manifestações da Cultura Popular Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ebc51e03-3941-4726-9393-eceae922f383',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Sobre o registro da Ciranda do Nordeste como patrimônio cultural brasileiro, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O reconhecimento federal adotou abrangência regional, contemplando a circulação da ciranda para além de Pernambuco, com referências também em estados vizinhos como Paraíba e Alagoas."},
      {"letra": "B", "texto": "O registro definiu a ciranda como manifestação exclusivamente pernambucana e proibiu o reconhecimento de grupos existentes em outros estados do Nordeste."},
      {"letra": "C", "texto": "A manifestação foi inscrita no Livro dos Lugares, pois o patrimônio protegido corresponde apenas às praias onde as rodas ocorrem."},
      {"letra": "D", "texto": "O reconhecimento federal ocorreu em 1937 pelo instrumento do tombamento e protege somente instrumentos musicais antigos utilizados por mestres de ciranda."},
      {"letra": "E", "texto": "A decisão patrimonial transformou todas as formas locais de ciranda em um modelo coreográfico único, sem variações regionais."}
    ]'::jsonb,
  'A',
  'Em 2021, o Iphan registrou a Ciranda do Nordeste no Livro das Formas de Expressão com abrangência regional (PE, PB e AL).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre o registro da Ciranda do Nordeste como patrimônio cultural brasileiro, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q156 — Manifestações da Cultura Popular Pernambucana — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '26cf7e0d-dace-4ca2-b918-6724aae07bb2',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'O Mamulengo integra um conjunto mais amplo de tradições do Teatro de Bonecos Popular do Nordeste. A respeito dessa manifestação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Mamulengo é a denominação pernambucana de uma dança de caboclos que utiliza preacas e se apresenta em duas filas."},
      {"letra": "B", "texto": "Em Pernambuco, Mamulengo designa tradição do Teatro de Bonecos Popular do Nordeste, registrada como Patrimônio Cultural do Brasil em 2015."},
      {"letra": "C", "texto": "A manifestação foi reconhecida apenas como patrimônio estadual de Pernambuco e não integra qualquer registro cultural de abrangência nacional."},
      {"letra": "D", "texto": "O termo designa exclusivamente bonecos expostos em museus, não havendo relação com espetáculos, improvisação ou participação de brincantes."},
      {"letra": "E", "texto": "Mamulengo e Cavalo-Marinho são expressões sinônimas e correspondem ao mesmo folguedo, com personagens e estrutura invariáveis."}
    ]'::jsonb,
  'B',
  'Mamulengo designa o Teatro de Bonecos Popular do Nordeste em Pernambuco, registrado pelo Iphan em 2015 no Livro das Formas de Expressão.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Mamulengo integra um conjunto mais amplo de tradições do Teatro de Bonecos Popular do Nordeste. A respeito dessa manifestação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q157 — Manifestações da Cultura Popular Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '6df14cd7-c445-4dff-99df-6c239c58fabf',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Qual conjunto reúne elementos associados ao ciclo junino pernambucano?',
  '[
      {"letra": "A", "texto": "Calungas, cortejo real, gonguê e baque virado."},
      {"letra": "B", "texto": "Passo, sombrinhas, metais e clubes pedestres."},
      {"letra": "C", "texto": "Comidas de milho, pífanos, bacamarteiros, quadrilhas e forró."},
      {"letra": "D", "texto": "Caboclos de lança, surrão, gola e baque solto."},
      {"letra": "E", "texto": "Bonecos gigantes, troças, frevo-canção e estandartes."}
    ]'::jsonb,
  'C',
  'O ciclo junino pernambucano reúne comidas de milho, quadrilhas, forró, bandas de pífanos e bacamarteiros.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Qual conjunto reúne elementos associados ao ciclo junino pernambucano?'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q158 — Manifestações da Cultura Popular Pernambucana — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8c87a74c-cbe2-4a36-b51d-2754bca8a6f6',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'A culinária também participa da construção de referências culturais pernambucanas. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Bolo de rolo, Souza Leão e cartola surgiram apenas com a industrialização do século XX."},
      {"letra": "B", "texto": "Bolo de rolo, Souza Leão e cartola receberam reconhecimento patrimonial em Pernambuco."},
      {"letra": "C", "texto": "A Unesco regulamenta oficialmente ingredientes e modos de preparo dessas receitas."},
      {"letra": "D", "texto": "Bolo de rolo é simples sinônimo nacional de rocambole, sem especificidade pernambucana."},
      {"letra": "E", "texto": "Preparações à base de açúcar não podem constituir patrimônio culinário."}
    ]'::jsonb,
  'B',
  'Bolo Souza Leão (Lei nº 13.428/2008), bolo de rolo (Lei nº 13.436/2008) e cartola (Lei nº 13.751/2009) são patrimônios culturais e imateriais estaduais de Pernambuco.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A culinária também participa da construção de referências culturais pernambucanas. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q159 — Manifestações da Cultura Popular Pernambucana — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0f065df9-546a-4e78-af54-a260a937c93d',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'A Feira de Caruaru é reconhecida como importante referência da cultura popular do Agreste pernambucano. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O registro protege apenas os galpões físicos da feira."},
      {"letra": "B", "texto": "A feira foi criada por decreto estadual no século XX."},
      {"letra": "C", "texto": "O reconhecimento decorre exclusivamente da Festa de São João."},
      {"letra": "D", "texto": "A Feira foi registrada no Livro das Formas de Expressão."},
      {"letra": "E", "texto": "Registrada em 2006 no Livro dos Lugares, reúne comércio, sociabilidade e saberes regionais."}
    ]'::jsonb,
  'E',
  'A Feira de Caruaru foi registrada pelo Iphan em 2006 no Livro dos Lugares como espaço de comércio, sociabilidade, memória e saberes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Feira de Caruaru é reconhecida como importante referência da cultura popular do Agreste pernambucano. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q160 — Manifestações da Cultura Popular Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '5e505596-f5f3-44e6-b84a-b29f72e9c072',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Frevo, maracatus, caboclinhos e outras expressões convivem no carnaval de Recife e Olinda. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Maracatu Nação e Baque Solto são modalidades equivalentes, diferenciadas apenas pelo local."},
      {"letra": "B", "texto": "Baque Solto só chegou ao carnaval do Recife depois do reconhecimento patrimonial."},
      {"letra": "C", "texto": "O carnaval reúne manifestações distintas em trajetória, território, música e referências culturais."},
      {"letra": "D", "texto": "Maracatu Nação e Caboclinhos compartilham personagens e base instrumental."},
      {"letra": "E", "texto": "Maracatus e Caboclinhos permanecem restritos a seus locais de origem."}
    ]'::jsonb,
  'C',
  'O carnaval pernambucano é encontro de tradições distintas em história, ritmos, personagens e territorialidades próprias.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Frevo, maracatus, caboclinhos e outras expressões convivem no carnaval de Recife e Olinda. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q161 — Manifestações da Cultura Popular Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '3fa6750d-e8b1-467a-8aec-85ff7a5dc280',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Sobre a salvaguarda de bens culturais imateriais, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A salvaguarda busca valorizar e dar continuidade às referências culturais, admitindo transformações nas práticas e formas de transmissão com participação dos detentores."},
      {"letra": "B", "texto": "O registro admite transformações, mas fixa um repertório considerado essencial que só pode ser alterado mediante autorização do órgão de patrimônio."},
      {"letra": "C", "texto": "A salvaguarda concentra-se na documentação do bem; condições de transmissão, formação de novos praticantes e sustentabilidade dos grupos não integram seus objetivos."},
      {"letra": "D", "texto": "Registro e tombamento produzem os mesmos efeitos jurídicos, distinguindo-se apenas pelo livro em que o bem é inscrito."},
      {"letra": "E", "texto": "A circulação econômica da manifestação é incompatível com a salvaguarda, que se destina apenas a práticas desvinculadas de comércio, turismo ou remuneração."}
    ]'::jsonb,
  'A',
  'Patrimônio imaterial vivo não se preserva por congelamento; a salvaguarda busca continuidade, transmissão e transformação com participação dos detentores.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a salvaguarda de bens culturais imateriais, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q162 — Manifestações da Cultura Popular Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '32243b36-b512-40a2-9337-8f4e2fe27b1c',
  m.id,
  NULL,
  'Manifestações da Cultura Popular Pernambucana',
  'Sobre manifestações da cultura popular pernambucana, analise as assertivas a seguir:
I. O frevo possui raízes urbanas ligadas ao carnaval de Recife e Olinda, e o passo apresenta relações históricas com a ginga dos capoeiristas.
II. Maracatu Nação e Maracatu de Baque Solto são expressões equivalentes, diferenciadas apenas pela escolha do nome adotado por cada grupo.
III. O Cavalo-Marinho relaciona teatro, música e dança e possui forte presença histórica na Zona da Mata Norte, especialmente no ciclo natalino.
IV. A Feira de Caruaru foi registrada como Patrimônio Cultural do Brasil no Livro dos Lugares.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e III estão corretas."},
      {"letra": "C", "texto": "Apenas I, II e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'D',
  'I, III e IV estão corretas. O item II erra ao tratar Maracatu Nação e Baque Solto como equivalentes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre manifestações da cultura popular pernambucana, analise as assertivas a seguir:
I. O frevo possui raízes urbanas ligadas ao carnaval de Recife e Olinda, e o passo apresenta relações históricas com a ginga dos capoeiristas.
II. Maracatu Nação e Maracatu de Baque Solto são expressões equivalentes, diferenciadas apenas pela escolha do nome adotado por cada grupo.
III. O Cavalo-Marinho relaciona teatro, música e dança e possui forte presença histórica na Zona da Mata Norte, especialmente no ciclo natalino.
IV. A Feira de Caruaru foi registrada como Patrimônio Cultural do Brasil no Livro dos Lugares.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q163 — Aspectos Afro-Brasileiros em Pernambuco — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '087f17e7-abc9-4211-bf10-55442a261821',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'A presença africana em Pernambuco foi formada por pessoas trazidas compulsoriamente de diferentes regiões do continente africano. Sobre essa realidade histórica, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A população africana escravizada em Pernambuco possuía origem homogênea, falava uma única língua e conservava práticas culturais idênticas."},
      {"letra": "B", "texto": "As diferenças de procedência desapareceram imediatamente no desembarque, pois a escravidão impediu qualquer reconstrução de vínculos, identidades ou práticas coletivas."},
      {"letra": "C", "texto": "As tradições africanas permaneceram intactas e isoladas, sem trocas com outras populações nem transformações decorrentes da experiência colonial."},
      {"letra": "D", "texto": "A presença africana restringiu-se aos engenhos da Zona da Mata e não integrou atividades urbanas, portuárias, domésticas ou artesanais do Recife."},
      {"letra": "E", "texto": "Pessoas de distintas procedências africanas trouxeram línguas, crenças e experiências diversas, que foram reelaboradas no contexto da escravidão e das relações sociais construídas em Pernambuco."}
    ]'::jsonb,
  'E',
  'A população africana trazida a Pernambuco era diversa em origem, língua e religião; suas referências foram reelaboradas tanto no campo quanto nas cidades.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A presença africana em Pernambuco foi formada por pessoas trazidas compulsoriamente de diferentes regiões do continente africano. Sobre essa realidade histórica, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q164 — Aspectos Afro-Brasileiros em Pernambuco — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a5f96c58-6a44-4f56-91c8-c4d2db4c124f',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'As irmandades de homens pretos constituíram importantes espaços de organização social no Pernambuco colonial e imperial. A respeito da Irmandade de Nossa Senhora do Rosário dos Homens Pretos do Recife, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Tratava-se de associação criada pela Companhia das Índias Ocidentais para controlar o trabalho de africanos durante a ocupação neerlandesa."},
      {"letra": "B", "texto": "A irmandade inseria-se no universo católico, mas também funcionava como espaço de sociabilidade, solidariedade e organização de pessoas negras escravizadas e livres."},
      {"letra": "C", "texto": "A participação era reservada aos senhores de engenho, que utilizavam a devoção ao Rosário para impedir a formação de associações entre escravizados."},
      {"letra": "D", "texto": "Sua existência começou somente depois da Abolição, quando antigos escravizados passaram a organizar associações religiosas legalizadas pela República."},
      {"letra": "E", "texto": "As irmandades negras rejeitavam qualquer prática festiva ou forma de organização coletiva que não estivesse estritamente prevista na liturgia oficial católica."}
    ]'::jsonb,
  'B',
  'Inserida formalmente no catolicismo, a irmandade também funcionava como espaço de devoção, ajuda mútua, sociabilidade, sepultamento e organização de negros escravizados e livres.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'As irmandades de homens pretos constituíram importantes espaços de organização social no Pernambuco colonial e imperial. A respeito da Irmandade de Nossa Senhora do Rosário dos Homens Pretos do Recife, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q165 — Aspectos Afro-Brasileiros em Pernambuco — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '860ca3d0-fcd8-4e31-88c4-940b08a4dc13',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'Entre as práticas associadas às irmandades negras no Recife estiveram as coroações de reis e rainhas do Congo. Sobre essas cerimônias, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "As coroações conferiam aos eleitos autoridade civil reconhecida pela Coroa portuguesa sobre as populações africanas do Recife."},
      {"letra": "B", "texto": "O costume surgiu no século XIX e se desenvolveu sem vínculo relevante com irmandades, festas religiosas ou procissões."},
      {"letra": "C", "texto": "Reis do Congo assumiam funções municipais durante as festas e exerciam jurisdição criminal sobre os africanos da capitania."},
      {"letra": "D", "texto": "A prática foi criada sob a administração neerlandesa e deixou de existir com a capitulação de 1654."},
      {"letra": "E", "texto": "As coroações articulavam devoção católica, organização comunitária e referências africanas reelaboradas, sem conferir soberania política aos eleitos."}
    ]'::jsonb,
  'E',
  'As coroações de reis e rainhas do Congo eram instituições afro-católicas recriadas na diáspora, articulando devoção, organização comunitária e referências africanas, sem soberania política estatal.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Entre as práticas associadas às irmandades negras no Recife estiveram as coroações de reis e rainhas do Congo. Sobre essas cerimônias, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q166 — Aspectos Afro-Brasileiros em Pernambuco — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ee9241c5-013b-4c1d-b4ee-e1019aac8244',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'Sobre a população negra em Pernambuco no período pós-Abolição, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Abolição não eliminou desigualdades raciais; redes negras de trabalho, religião, cultura e resistência continuaram."},
      {"letra": "B", "texto": "A Constituição de 1891 instituiu sufrágio universal e ampliou imediatamente a participação dos libertos."},
      {"letra": "C", "texto": "A República extinguiu a repressão policial aos cultos afro-brasileiros antes de 1930."},
      {"letra": "D", "texto": "No pós-Abolição, o associativismo negro limitou-se às irmandades religiosas."},
      {"letra": "E", "texto": "A urbanização do Recife eliminou rapidamente desigualdades raciais no trabalho e no espaço público."}
    ]'::jsonb,
  'A',
  'A Abolição de 1888 encerrou juridicamente a escravidão, mas não as desigualdades raciais; redes negras de trabalho, religiosidade e resistência continuaram.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a população negra em Pernambuco no período pós-Abolição, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q167 — Aspectos Afro-Brasileiros em Pernambuco — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ca668fb7-1a7c-44f0-80d4-f3a4796fae0a',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'Na história das religiões de matriz africana em Pernambuco, a palavra ''Xangô'' possui emprego particular. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Em Pernambuco, ''Xangô'' permaneceu restrito ao nome do orixá; as casas religiosas locais eram identificadas historicamente apenas pela denominação ''candomblé''."},
      {"letra": "B", "texto": "O termo ''Xangô'' passou a designar, no Recife, as nações de maracatu vinculadas a terreiros, e não os próprios cultos de orixás."},
      {"letra": "C", "texto": "A aplicação de ''Xangô'' às casas religiosas surgiu como classificação acadêmica no Congresso Afro-Brasileiro de 1934, sem uso anterior entre praticantes ou observadores locais."},
      {"letra": "D", "texto": "Além de nomear um orixá, Xangô tornou-se em Pernambuco uma designação corrente para tradições e casas religiosas de matriz africana ligadas ao culto dos orixás."},
      {"letra": "E", "texto": "Em Pernambuco, ''Xangô'' designa exclusivamente cultos de matriz banta, em oposição às tradições Nagô/Yorubá presentes no Estado."}
    ]'::jsonb,
  'D',
  'Em Pernambuco, Xangô nomeia tanto o orixá quanto as tradições e casas religiosas de matriz africana voltadas ao culto dos orixás.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na história das religiões de matriz africana em Pernambuco, a palavra ''Xangô'' possui emprego particular. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q168 — Aspectos Afro-Brasileiros em Pernambuco — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '930a3ba3-8de2-42e3-9e9c-4f42c26bb476',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'O Ilê Obá Ogunté, conhecido como Sítio de Pai Adão, constitui referência importante para a história afro-religiosa do Recife. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Em Olinda, começou como irmandade católica do século XVII e depois virou terreiro."},
      {"letra": "B", "texto": "Fundado no século XIX por Tia Inês, em Água Fria, tornou-se referência Nagô/Yorubá."},
      {"letra": "C", "texto": "Surgiu como sede do Congresso Afro-Brasileiro de 1934."},
      {"letra": "D", "texto": "Vincula-se exclusivamente a cultos bantos, sem tradição Nagô/Yorubá."},
      {"letra": "E", "texto": "Pai Adão seria Henrique Dias, fundador do local após Guararapes."}
    ]'::jsonb,
  'B',
  'O Ilê Obá Ogunté (Sítio de Pai Adão) foi iniciado em 1875 por Tia Inês (Ifatinuké) em Água Fria, Recife, sendo referência da tradição Nagô/Yorubá.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Ilê Obá Ogunté, conhecido como Sítio de Pai Adão, constitui referência importante para a história afro-religiosa do Recife. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q169 — Aspectos Afro-Brasileiros em Pernambuco — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ea3af3c2-f131-466a-881e-a070e27c15bb',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'A história dos terreiros recifenses no século XX foi marcada por períodos de vigilância e repressão. Sobre esse processo, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "As religiões de matriz africana receberam proteção estatal contínua desde o início da República e ficaram excluídas das ações policiais dirigidas a práticas populares."},
      {"letra": "B", "texto": "A repressão aos terreiros ocorreu somente durante a ditadura iniciada em 1964, inexistindo controle policial sobre os xangôs nas décadas anteriores."},
      {"letra": "C", "texto": "Nas décadas de 1930 e 1940, houve repressão policial a práticas afro-religiosas; no Sítio de Pai Adão, objetos sagrados chegaram a ser escondidos."},
      {"letra": "D", "texto": "O controle estatal atingia apenas igrejas católicas frequentadas pela população negra e não se dirigia aos cultos de matriz africana."},
      {"letra": "E", "texto": "A repressão resultou de conflitos internos entre os terreiros e não guardava relação com preconceitos, políticas de controle social ou racismo."}
    ]'::jsonb,
  'C',
  'Nas décadas de 1930 e 1940, práticas afro-religiosas sofreram repressão policial no Recife; no Sítio de Pai Adão, objetos sagrados foram escondidos no tronco oco do Iroko.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A história dos terreiros recifenses no século XX foi marcada por períodos de vigilância e repressão. Sobre esse processo, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q170 — Aspectos Afro-Brasileiros em Pernambuco — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'aa6e1d6e-cee3-48b4-b108-3669f0786b9d',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'O I Congresso Afro-Brasileiro, realizado no Recife em 1934, integra a história da produção intelectual e da valorização de referências negras no Brasil. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O encontro foi uma reunião exclusivamente governamental convocada para regulamentar juridicamente o funcionamento dos terreiros pernambucanos."},
      {"letra": "B", "texto": "Sua programação rejeitou a participação de representantes de religiões de matriz africana e limitou-se a conferências acadêmicas fechadas ao público."},
      {"letra": "C", "texto": "O congresso ocorreu em Salvador e foi transferido para o Recife somente em sua segunda edição, realizada em 1937."},
      {"letra": "D", "texto": "O evento teve como objetivo principal organizar um partido político negro que disputaria as eleições nacionais de 1934."},
      {"letra": "E", "texto": "Realizado no Recife, o congresso reuniu estudiosos e representantes de práticas afro-brasileiras para discutir a presença negra na sociedade e na cultura."}
    ]'::jsonb,
  'E',
  'Realizado no Recife em novembro de 1934, o I Congresso Afro-Brasileiro reuniu estudiosos (como Gilberto Freyre e Ulysses Pernambucano) e praticantes afro-religiosos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O I Congresso Afro-Brasileiro, realizado no Recife em 1934, integra a história da produção intelectual e da valorização de referências negras no Brasil. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q171 — Aspectos Afro-Brasileiros em Pernambuco — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1092ccc3-bb54-46d2-8666-ff986a740ba4',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'A realização do Congresso Afro-Brasileiro e a repressão policial aos xangôs ocorreram em temporalidades próximas no Recife do século XX. A coexistência desses processos permite afirmar que:',
  '[
      {"letra": "A", "texto": "a valorização intelectual e pública de elementos afro-brasileiros podia coexistir com práticas estatais de vigilância, estigmatização e repressão dirigidas às comunidades religiosas negras."},
      {"letra": "B", "texto": "o Congresso de 1934 produziu reconhecimento oficial dos xangôs e levou à interrupção das ações policiais contra os terreiros ainda naquela década."},
      {"letra": "C", "texto": "o interesse intelectual e a repressão estatal ocorreram em períodos sucessivos: a valorização pública começou apenas depois de cessadas as perseguições policiais."},
      {"letra": "D", "texto": "Congresso e repressão foram iniciativas coordenadas pelas mesmas autoridades estaduais, voltadas simultaneamente ao estudo e ao controle administrativo dos terreiros."},
      {"letra": "E", "texto": "a repressão atingiu apenas práticas realizadas fora do Recife, enquanto os xangôs da capital ficaram protegidos pela visibilidade intelectual do congresso."}
    ]'::jsonb,
  'A',
  'Nos anos 1930, a valorização cultural/intelectual de referências afro-brasileiras coexistiu simultaneamente com a vigilância e repressão policial aos terreiros.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A realização do Congresso Afro-Brasileiro e a repressão policial aos xangôs ocorreram em temporalidades próximas no Recife do século XX. A coexistência desses processos permite afirmar que:'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q172 — Aspectos Afro-Brasileiros em Pernambuco — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '1841ac0e-f8bb-4450-8fb8-941480e4cc7d',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'No Sítio de Pai Adão, a árvore conhecida como Iroko possui importância religiosa e histórica. A respeito desse elemento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O Iroko foi plantado pelo Iphan em 2018 para sinalizar o tombamento federal do terreiro e não possui função religiosa para a comunidade."},
      {"letra": "B", "texto": "Trata-se de monumento esculpido em madeira que representa os reis do Congo das antigas irmandades negras do Recife."},
      {"letra": "C", "texto": "O Iroko, sagrado na tradição do terreiro, liga-se à ancestralidade e à memória das perseguições, quando objetos religiosos foram ocultados em seu tronco."},
      {"letra": "D", "texto": "A árvore funciona apenas como referência paisagística, sem ligação com ancestralidade, memória ou práticas religiosas da casa."},
      {"letra": "E", "texto": "O Iroko é um instrumento musical de origem africana utilizado exclusivamente nas cerimônias públicas de maracatu."}
    ]'::jsonb,
  'C',
  'No Sítio de Pai Adão, o Iroko é uma árvore sagrada ligada à ancestralidade e à memória das perseguições, pois objetos de culto foram escondidos em seu tronco oco.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No Sítio de Pai Adão, a árvore conhecida como Iroko possui importância religiosa e histórica. A respeito desse elemento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q173 — Aspectos Afro-Brasileiros em Pernambuco — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b6f8c337-9cf5-49db-902a-d1da7c12101b',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'A patrimonialização do Terreiro Ilê Obá Ogunté – Sítio de Pai Adão alcançou também a esfera federal. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Em 2018, o Iphan registrou o terreiro apenas como bem imaterial no Livro das Formas de Expressão, sem proteção sobre o espaço físico."},
      {"letra": "B", "texto": "O terreiro foi tombado pelo Iphan em 2018 e inscrito no Livro do Tombo Histórico e no Livro do Tombo Arqueológico, Etnográfico e Paisagístico."},
      {"letra": "C", "texto": "O reconhecimento federal ocorreu no século XIX por iniciativa de D. Pedro II, que declarou o local patrimônio religioso do Império."},
      {"letra": "D", "texto": "O tombamento extinguiu a autonomia religiosa da comunidade, transferindo ao Iphan a definição dos ritos e da sucessão sacerdotal da casa."},
      {"letra": "E", "texto": "A proteção federal abrange apenas a árvore Iroko, não alcançando edificações, paisagem ou outros elementos associados ao terreiro."}
    ]'::jsonb,
  'B',
  'Em 2018, o Sítio de Pai Adão recebeu tombamento federal pelo Iphan, inscrito no Livro do Tombo Histórico e no Livro do Tombo Arqueológico, Etnográfico e Paisagístico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A patrimonialização do Terreiro Ilê Obá Ogunté – Sítio de Pai Adão alcançou também a esfera federal. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q174 — Aspectos Afro-Brasileiros em Pernambuco — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '27a15c05-0f38-4e0f-a3b0-5fe7ccde6ebe',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'Sobre a proteção patrimonial de terreiros e sua relação com as comunidades religiosas, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O tombamento exige congelar as práticas religiosas na forma exata existente na data do reconhecimento, impedindo adaptações feitas pela própria comunidade."},
      {"letra": "B", "texto": "A patrimonialização substitui a autoridade religiosa da comunidade por decisões técnicas do Estado sobre liturgia, iniciação e culto aos orixás."},
      {"letra": "C", "texto": "A proteção pode conservar o espaço e valorizar a memória com participação da comunidade, sem retirar do terreiro sua função religiosa."},
      {"letra": "D", "texto": "Terreiros somente podem ser reconhecidos como patrimônio se deixarem de realizar cultos e passarem a funcionar exclusivamente como centros culturais abertos à visitação."},
      {"letra": "E", "texto": "O patrimônio de matriz africana é incompatível com instrumentos de tombamento, que juridicamente só podem ser aplicados a igrejas católicas e edifícios públicos."}
    ]'::jsonb,
  'C',
  'O tombamento protege território e memória mantendo o terreiro como espaço religioso vivo, sem retirar a autonomia litúrgica da comunidade.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a proteção patrimonial de terreiros e sua relação com as comunidades religiosas, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q175 — Aspectos Afro-Brasileiros em Pernambuco — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e9c5419a-db5c-4466-a259-e1a92d5a52f8',
  m.id,
  NULL,
  'Aspectos Afro-Brasileiros em Pernambuco',
  'Sobre aspectos afro-brasileiros da história de Pernambuco, analise as assertivas a seguir:
I. As irmandades de homens pretos constituíram espaços de devoção, sociabilidade e solidariedade entre populações negras.
II. Em Pernambuco, a expressão Xangô pode designar tradições e casas religiosas de matriz africana ligadas ao culto dos orixás.
III. O Sítio de Pai Adão, no Recife, possui tradição Nagô/Yorubá e foi tombado pelo Iphan em 2018.
IV. O interesse intelectual pela cultura afro-brasileira no século XX impediu qualquer repressão policial aos terreiros recifenses.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e IV estão corretas."},
      {"letra": "B", "texto": "Apenas II e III estão corretas."},
      {"letra": "C", "texto": "Apenas I, II e IV estão corretas."},
      {"letra": "D", "texto": "Apenas III e IV estão corretas."},
      {"letra": "E", "texto": "Apenas I, II e III estão corretas."}
    ]'::jsonb,
  'E',
  'I, II e III estão corretas. O item IV erra ao afirmar que o interesse intelectual impediu a repressão policial.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre aspectos afro-brasileiros da história de Pernambuco, analise as assertivas a seguir:
I. As irmandades de homens pretos constituíram espaços de devoção, sociabilidade e solidariedade entre populações negras.
II. Em Pernambuco, a expressão Xangô pode designar tradições e casas religiosas de matriz africana ligadas ao culto dos orixás.
III. O Sítio de Pai Adão, no Recife, possui tradição Nagô/Yorubá e foi tombado pelo Iphan em 2018.
IV. O interesse intelectual pela cultura afro-brasileira no século XX impediu qualquer repressão policial aos terreiros recifenses.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q176 — Fechamento Transversal — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '3def0865-1e38-403a-87a6-4cf12fe6c986',
  m.id,
  NULL,
  'Fechamento Transversal',
  'Considerando alguns dos principais acontecimentos estudados na História de Pernambuco, assinale a alternativa que apresenta a sequência cronológica correta.',
  '[
      {"letra": "A", "texto": "Revolução Pernambucana de 1817 → ocupação neerlandesa de Pernambuco → Guerra dos Mascates → Insurreição Pernambucana → Confederação do Equador."},
      {"letra": "B", "texto": "Ocupação neerlandesa → Insurreição Pernambucana → Guerra dos Mascates → Revolução de 1817 → Confederação do Equador."},
      {"letra": "C", "texto": "Ocupação neerlandesa de Pernambuco em 1630 → Guerra dos Mascates → Insurreição Pernambucana → Confederação do Equador → Revolução Pernambucana de 1817."},
      {"letra": "D", "texto": "Insurreição Pernambucana → ocupação neerlandesa de Pernambuco → Revolução Pernambucana de 1817 → Guerra dos Mascates → Confederação do Equador."},
      {"letra": "E", "texto": "Ocupação neerlandesa de Pernambuco → Insurreição Pernambucana → Revolução Pernambucana de 1817 → Guerra dos Mascates → Confederação do Equador."}
    ]'::jsonb,
  'B',
  'Sequência correta: Ocupação neerlandesa (1630) → Insurreição Pernambucana (1645) → Guerra dos Mascates (1710–1711) → Revolução de 1817 → Confederação do Equador (1824).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Considerando alguns dos principais acontecimentos estudados na História de Pernambuco, assinale a alternativa que apresenta a sequência cronológica correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q177 — Fechamento Transversal — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'edb34dd2-4664-429f-9304-08bc8d8c457f',
  m.id,
  NULL,
  'Fechamento Transversal',
  'Os conflitos ocorridos em Pernambuco entre os séculos XVII e XIX tiveram causas, projetos e contextos políticos distintos. Assinale a alternativa que associa corretamente o movimento ao seu núcleo histórico predominante.',
  '[
      {"letra": "A", "texto": "Insurreição Pernambucana – proclamação da independência do Brasil em relação a Portugal e fundação de uma república nacional em 1645."},
      {"letra": "B", "texto": "Guerra dos Mascates – movimento republicano e abolicionista organizado para romper os vínculos de Pernambuco com a monarquia portuguesa."},
      {"letra": "C", "texto": "Revolução Pernambucana de 1817 – reação provincial destinada a defender a Constituição imperial de 1824 e o Poder Moderador."},
      {"letra": "D", "texto": "Confederação do Equador – contestação ao arranjo centralizador do Primeiro Reinado, associada a propostas republicanas e federativas."},
      {"letra": "E", "texto": "Revolução Praieira – movimento restauracionista que pretendia reconduzir D. Pedro I ao trono brasileiro durante o Período Regencial."}
    ]'::jsonb,
  'D',
  'No Primeiro Reinado, a Confederação do Equador contestou a centralização política de 1824 com propostas republicanas e federativas.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Os conflitos ocorridos em Pernambuco entre os séculos XVII e XIX tiveram causas, projetos e contextos políticos distintos. Assinale a alternativa que associa corretamente o movimento ao seu núcleo histórico predominante.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q178 — Fechamento Transversal — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '02aa1462-63a9-474b-a6ee-ba55350dbbe8',
  m.id,
  NULL,
  'Fechamento Transversal',
  'A trajetória de Olinda e Recife relaciona açúcar, ocupação neerlandesa e disputas políticas. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Açúcar fortaleceu o porto; ocupação neerlandesa ampliou a centralidade recifense; autonomia de 1709 agravou tensões com Olinda."},
      {"letra": "B", "texto": "Duarte Coelho fez do Recife a capital, e Olinda surgiu apenas depois de 1654."},
      {"letra": "C", "texto": "Nassau abandonou o Recife e reconstruiu Olinda como único porto da capitania."},
      {"letra": "D", "texto": "A Guerra dos Mascates decorreu diretamente de 1817 e opôs republicanos a monarquistas."},
      {"letra": "E", "texto": "O açúcar reduziu a importância do Recife porque os engenhos exportavam diretamente."}
    ]'::jsonb,
  'A',
  'O açúcar fortaleceu o porto do Recife; a ocupação neerlandesa ampliou sua centralidade urbana; e a elevação a vila (1709) agravou as tensões com Olinda na Guerra dos Mascates.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A trajetória de Olinda e Recife relaciona açúcar, ocupação neerlandesa e disputas políticas. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q179 — Fechamento Transversal — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8a37f31a-aa91-4bb2-8420-38fe8659349a',
  m.id,
  NULL,
  'Fechamento Transversal',
  'No campo da preservação cultural, bens pernambucanos foram reconhecidos por instrumentos jurídicos distintos. Assinale a alternativa em que as três associações estão corretas.',
  '[
      {"letra": "A", "texto": "Frevo – tombamento material federal; Feira de Caruaru – Livro das Formas de Expressão; Sítio de Pai Adão – registro no Livro dos Saberes."},
      {"letra": "B", "texto": "Frevo – Livro dos Lugares; Feira de Caruaru – tombamento paisagístico federal; Sítio de Pai Adão – registro no Livro das Celebrações."},
      {"letra": "C", "texto": "Frevo – registro federal em 2012; Feira de Caruaru – Livro dos Lugares em 2007; Sítio de Pai Adão – reconhecimento pela Unesco em 2018."},
      {"letra": "D", "texto": "Frevo – reconhecimento pela Unesco em 2007; Feira de Caruaru – registro federal em 2012; Sítio de Pai Adão – registro imaterial em 2018."},
      {"letra": "E", "texto": "Frevo – registro federal em 2007; Feira de Caruaru – Livro dos Lugares em 2006; Sítio de Pai Adão – tombamento federal em 2018."}
    ]'::jsonb,
  'E',
  'Feira de Caruaru: Livro dos Lugares (2006); Frevo: registro federal pelo Iphan (2007); Sítio de Pai Adão: tombamento federal (2018).',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No campo da preservação cultural, bens pernambucanos foram reconhecidos por instrumentos jurídicos distintos. Assinale a alternativa em que as três associações estão corretas.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

-- Q180 — Fechamento Transversal — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '49531709-0c64-4592-9257-f619a125aa29',
  m.id,
  NULL,
  'Fechamento Transversal',
  'Considerando diferentes períodos e dimensões da História de Pernambuco, analise as assertivas a seguir:
I. Palmares e Catucá pertencem a temporalidades distintas e demonstram que a resistência quilombola não se encerrou com a destruição de Macaco no final do século XVII.
II. A Revolução Pernambucana de 1817 e a Confederação do Equador de 1824 ocorreram em contextos políticos diferentes, não devendo ser tratadas como um único movimento ou simples continuidade institucional.
III. As Ligas Camponesas e o Movimento de Cultura Popular constituíam a mesma organização, ambas dirigidas por Francisco Julião e voltadas exclusivamente à sindicalização dos trabalhadores rurais.
IV. O Frevo, a Feira de Caruaru e o Sítio de Pai Adão exemplificam formas distintas de reconhecimento patrimonial, de modo que a proteção da cultura pernambucana não se reduz a um único instrumento jurídico.
Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e III estão corretas."},
      {"letra": "B", "texto": "Apenas II e III estão corretas."},
      {"letra": "C", "texto": "Apenas I, II e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I e IV estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'C',
  'I, II e IV estão corretas. O item III erra ao dizer que Ligas Camponesas e MCP eram a mesma organização.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Considerando diferentes períodos e dimensões da História de Pernambuco, analise as assertivas a seguir:
I. Palmares e Catucá pertencem a temporalidades distintas e demonstram que a resistência quilombola não se encerrou com a destruição de Macaco no final do século XVII.
II. A Revolução Pernambucana de 1817 e a Confederação do Equador de 1824 ocorreram em contextos políticos diferentes, não devendo ser tratadas como um único movimento ou simples continuidade institucional.
III. As Ligas Camponesas e o Movimento de Cultura Popular constituíam a mesma organização, ambas dirigidas por Francisco Julião e voltadas exclusivamente à sindicalização dos trabalhadores rurais.
IV. O Frevo, a Feira de Caruaru e o Sítio de Pai Adão exemplificam formas distintas de reconhecimento patrimonial, de modo que a proteção da cultura pernambucana não se reduz a um único instrumento jurídico.
Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC, (m.slug = 'historia-de-pernambuco') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.nome AS materia, m.slug, count(q.id) AS questoes
-- FROM public.materias m
-- JOIN public.questoes q ON q.materia_id = m.id
-- WHERE m.slug = 'historia-pe' OR m.slug = 'historia-de-pernambuco' OR m.nome = 'História de Pernambuco'
-- GROUP BY m.nome, m.slug;
