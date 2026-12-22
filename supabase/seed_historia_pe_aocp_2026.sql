-- =============================================================================
-- Missão PMPE 2026 — Seed: História de Pernambuco (Instituto AOCP 2026)
-- =============================================================================
-- Disciplina ....: História de Pernambuco (matéria existente, slug historia-pe)
-- Banca / foco ..: Instituto AOCP
-- Conteúdo ......: 100 questões (com gabarito e comentário)
-- Assuntos ......: Ocupação e colonização; açúcar e sociedade colonial;
--                  formação de Olinda e Recife; presença neerlandesa e Nassau;
--                  quilombos e Palmares; Insurreição Pernambucana; Guerra dos
--                  Mascates; Revolução Pernambucana de 1817; Confederação do
--                  Equador (1824).
--
-- Tabelas usadas (schema public): questoes (apenas)
--   - Reaproveita a matéria existente "História de Pernambuco" por slug ou nome
--     (preferindo o slug historia-pe); NÃO insere nem altera materias.
--   - questoes.alternativas é jsonb: [{ "letra": "A", "texto": "..." }, ...]
--   - questoes.unidade_id fica NULL (o app não usa jornada_unidades); o
--     assunto/tópico vai em questoes.assunto.
--   - banca = 'Instituto AOCP'
--   - pegadinha = false (questões de fixação, sem marcação de pegadinha)
--   - IDs são UUID v4 fixos (derivados deterministicamente do número da questão).
--
-- Idempotência (pode rodar quantas vezes quiser):
--   - questões: não insere se já existir questão com o mesmo enunciado
--   - se a matéria não existir, nenhuma questão é inserida
--
-- Como executar:
--   Supabase Dashboard > SQL Editor > colar todo o arquivo > Run
--   ou: psql "$DATABASE_URL" -f supabase/seed_historia_pe_aocp_2026.sql
-- =============================================================================

BEGIN;

-- Q001 — Ocupação e colonização de Pernambuco — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7221a419-b07c-4259-9cb2-1dcc60cce601',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'Durante a implantação do sistema de Capitanias Hereditárias, a Coroa portuguesa transferiu a particulares extensas parcelas do território americano, sem abdicar da soberania sobre elas. No caso de Pernambuco, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O donatário recebia soberania plena sobre a capitania, podendo romper os vínculos políticos com a Coroa portuguesa."},
      {"letra": "B", "texto": "Pernambuco permaneceu sob administração direta da Coroa desde o início, sem a figura de um donatário."},
      {"letra": "C", "texto": "A concessão de Pernambuco a Duarte Coelho ocorreu somente depois da União Ibérica, como resposta à presença neerlandesa."},
      {"letra": "D", "texto": "Duarte Coelho recebeu a capitania com direitos e atribuições de colonização e administração, exercidos dentro da ordem política da monarquia portuguesa."},
      {"letra": "E", "texto": "O sistema transferia apenas a exploração comercial temporária do litoral, sem atribuições de povoamento ou administração territorial."}
    ]'::jsonb,
  'D',
  'A capitania hereditária não era um pequeno país entregue ao donatário. Duarte Coelho recebeu do rei amplos poderes para administrar, povoar, defender e distribuir terras, mas Pernambuco continuava submetido à monarquia portuguesa. Essa é a fronteira que interessa: havia larga autoridade local, sem soberania. As alternativas se afastam da realidade quando fazem do donatário um governante independente, apagam suas atribuições ou reduzem a capitania a uma exploração comercial passageira.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Durante a implantação do sistema de Capitanias Hereditárias, a Coroa portuguesa transferiu a particulares extensas parcelas do território americano, sem abdicar da soberania sobre elas. No caso de Pernambuco, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q002 — Ocupação e colonização de Pernambuco — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'fde45e90-c02c-4f4f-bce5-8ffde17458b8',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'A presença portuguesa no território que viria a constituir Pernambuco não se iniciou, de imediato, com uma colonização organizada nos moldes implantados a partir da década de 1530. Sobre os contatos iniciais, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A ocupação começou com grandes engenhos de açúcar já instalados nos primeiros anos após 1500, antes da exploração do pau-brasil."},
      {"letra": "B", "texto": "Os contatos iniciais envolveram exploração de recursos, feitorias e relações diversas com grupos indígenas, antes da colonização sistemática."},
      {"letra": "C", "texto": "A Coroa proibiu qualquer atividade econômica no litoral pernambucano até a chegada de Duarte Coelho."},
      {"letra": "D", "texto": "As populações indígenas permaneceram sem contato relevante com os europeus até a implantação das Capitanias Hereditárias."},
      {"letra": "E", "texto": "O povoamento regular do território pernambucano começou com a ocupação neerlandesa do século XVII."}
    ]'::jsonb,
  'B',
  'Antes da colonização sistemática da década de 1530, o litoral pernambucano já participava de circuitos de exploração do pau-brasil, feitorias, navegação e contato com diferentes povos indígenas. A chegada de Duarte Coelho não inaugura a presença europeia, mas uma etapa mais estável de ocupação, povoamento e organização da capitania. Esses contatos anteriores envolveram troca, cooperação, violência e disputa; não havia território vazio nem economia açucareira já estruturada em larga escala.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A presença portuguesa no território que viria a constituir Pernambuco não se iniciou, de imediato, com uma colonização organizada nos moldes implantados a partir da década de 1530. Sobre os contatos iniciais, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q003 — Ocupação e colonização de Pernambuco — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '6876302d-dddf-4567-af12-1c015048a1de',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'A respeito das relações estabelecidas entre colonizadores europeus e populações indígenas no processo inicial de ocupação de Pernambuco, assinale a alternativa que NÃO corresponde ao quadro histórico do período.',
  '[
      {"letra": "A", "texto": "Diferentes grupos indígenas estabeleceram alianças e conflitos de acordo com circunstâncias e interesses próprios."},
      {"letra": "B", "texto": "As relações incluíram trocas, resistência, guerra, deslocamentos e utilização de trabalho indígena."},
      {"letra": "C", "texto": "A atuação indígena variou conforme o grupo, o território e o momento da expansão colonial."},
      {"letra": "D", "texto": "As populações indígenas agiram de forma politicamente passiva e aceitaram de maneira uniforme a ocupação portuguesa."},
      {"letra": "E", "texto": "A colonização portuguesa enfrentou resistências indígenas e também dependeu, em determinados contextos, de alianças locais."}
    ]'::jsonb,
  'D',
  'Os povos indígenas participaram da História colonial como agentes, não como um bloco único e passivo. Diferentes grupos fizeram alianças, guerrearam, negociaram, deslocaram-se, resistiram, converteram-se e foram incorporados de modos distintos ao trabalho colonial. A leitura fica errada tanto quando elimina a capacidade de escolha desses povos quanto quando imagina uma reação uniforme à expansão portuguesa. Comportamento indígena único e automático costuma ser um sinal de simplificação histórica.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito das relações estabelecidas entre colonizadores europeus e populações indígenas no processo inicial de ocupação de Pernambuco, assinale a alternativa que NÃO corresponde ao quadro histórico do período.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q004 — Ocupação e colonização de Pernambuco — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '84eb8353-01cb-4242-98d3-c8312ab8a47a',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'No processo de instalação da Capitania de Pernambuco, a atuação de Duarte Coelho esteve relacionada à formação dos primeiros núcleos de ocupação portuguesa. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A região de Igarassu integrou a fase inicial de ocupação, antes da consolidação de Olinda como principal sede da capitania."},
      {"letra": "B", "texto": "Recife foi escolhido por Duarte Coelho como sede político-administrativa da capitania antes do estabelecimento de Igarassu e Olinda."},
      {"letra": "C", "texto": "Olinda somente surgiu após 1630, como núcleo urbano planejado durante a administração de Maurício de Nassau."},
      {"letra": "D", "texto": "Igarassu foi fundada pelos neerlandeses e incorporada à colonização portuguesa apenas depois de 1654."},
      {"letra": "E", "texto": "Duarte Coelho concentrou o povoamento no interior da capitania e evitou a faixa litorânea por razões defensivas."}
    ]'::jsonb,
  'A',
  'Igarassu está ligado à fase inicial da ocupação organizada por Duarte Coelho. O donatário chegou à região em 1535 e depois deslocou o centro de sua administração para Olinda, que se consolidou como sede da capitania. Recife cresceu sobretudo em função do porto e da circulação mercantil, não como sede político-administrativa escolhida desde o início. A colonização inicial concentrou-se no litoral e na Zona da Mata, onde o açúcar encontrou melhores condições.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No processo de instalação da Capitania de Pernambuco, a atuação de Duarte Coelho esteve relacionada à formação dos primeiros núcleos de ocupação portuguesa. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q005 — Ocupação e colonização de Pernambuco — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '005615e5-30f1-48ad-ba2b-beae668b7992',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'Capitania hereditária e sesmaria foram institutos utilizados na colonização portuguesa, mas não eram equivalentes. Assinale a alternativa que estabelece corretamente essa distinção.',
  '[
      {"letra": "A", "texto": "A capitania definia apenas uma jurisdição territorial da Coroa, enquanto a sesmaria correspondia a uma propriedade urbana municipal."},
      {"letra": "B", "texto": "A sesmaria correspondia à área integral entregue ao donatário, ao passo que a capitania era parcela menor cedida aos colonos."},
      {"letra": "C", "texto": "Capitania e sesmaria exerciam a mesma função jurídica, variando apenas a denominação adotada em cada região colonial."},
      {"letra": "D", "texto": "A capitania possuía função militar, enquanto a sesmaria atuava como órgão administrativo subordinado ao governo do donatário."},
      {"letra": "E", "texto": "A capitania era a grande concessão territorial entregue ao donatário; dentro dela, sesmarias podiam ser distribuídas para ocupação e cultivo."}
    ]'::jsonb,
  'E',
  'Capitania e sesmaria faziam parte do mesmo processo de colonização, mas não eram a mesma coisa. A capitania era a grande faixa territorial entregue pela Coroa ao donatário; dentro dela, terras podiam ser concedidas em sesmaria para ocupação e produção. Uma boa forma de lembrar é pensar em escala: a capitania organiza o território da donataria, enquanto a sesmaria distribui parcelas desse espaço para aproveitamento econômico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Capitania hereditária e sesmaria foram institutos utilizados na colonização portuguesa, mas não eram equivalentes. Assinale a alternativa que estabelece corretamente essa distinção.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q006 — Ocupação e colonização de Pernambuco — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '594e825c-f48c-44e8-b37b-c2abe38abda9',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'Na organização jurídica das Capitanias Hereditárias, a Carta de Doação e o Foral exerciam funções relacionadas, porém distintas. Nesse contexto, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Carta de Doação instituía a Câmara Municipal, enquanto o Foral escolhia diretamente o governador-geral da colônia."},
      {"letra": "B", "texto": "A Carta de Doação formalizava a concessão da capitania e as prerrogativas do donatário; o Foral regulava direitos, deveres e aspectos fiscais da concessão."},
      {"letra": "C", "texto": "O Foral transferia soberania internacional ao donatário, e a Carta de Doação tratava apenas da catequese indígena."},
      {"letra": "D", "texto": "Os dois documentos eram editados pelas Câmaras Municipais e somente adquiriam validade após a instalação de uma vila."},
      {"letra": "E", "texto": "Carta de Doação e Foral foram criados depois da União Ibérica para reorganizar as capitanias ameaçadas pelos neerlandeses."}
    ]'::jsonb,
  'B',
  'Carta de Doação e Foral atuavam em conjunto, mas não eram documentos idênticos. A Carta de Doação formalizava a concessão da capitania e definia prerrogativas centrais do donatário; o Foral detalhava sobretudo direitos fiscais, obrigações e regras de exploração e administração. Como os dois documentos tratavam da relação entre Coroa e donatário, suas funções podem aparecer sobrepostas em descrições muito resumidas. O essencial para a questão é não confundi-los nem imaginar que qualquer deles transferisse soberania. O chamado Foral de Olinda, de 1537, pertence a outro contexto documental, ligado à vila.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na organização jurídica das Capitanias Hereditárias, a Carta de Doação e o Foral exerciam funções relacionadas, porém distintas. Nesse contexto, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q007 — Ocupação e colonização de Pernambuco — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '3dc151c2-e07f-4474-8c3b-5bbf4e00e8d2',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'Considerando o processo inicial de colonização de Pernambuco, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) A consolidação da capitania esteve associada à ação colonizadora do donatário e à organização de atividades produtivas.
( ) O regime de capitanias transformou Pernambuco em unidade politicamente independente da monarquia portuguesa.
( ) A expansão portuguesa envolveu tanto conflitos quanto alianças com populações indígenas.
( ) Recife foi, desde a chegada de Duarte Coelho, a sede político-administrativa principal da capitania.',
  '[
      {"letra": "A", "texto": "V-V-F-F."},
      {"letra": "B", "texto": "F-V-V-F."},
      {"letra": "C", "texto": "V-F-V-F."},
      {"letra": "D", "texto": "V-F-F-V."},
      {"letra": "E", "texto": "F-F-V-V."}
    ]'::jsonb,
  'C',
  'A combinação correta é V-F-V-F. Pernambuco se consolidou com a iniciativa colonizadora de Duarte Coelho e com a expansão de atividades produtivas, sobretudo a cana-de-açúcar, sem deixar de integrar a monarquia portuguesa. A ocupação envolveu alianças e conflitos com diferentes povos indígenas. Olinda concentrou administração e prestígio político; Recife ganhou força como porto e núcleo mercantil, diferença que terá peso nos séculos seguintes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Considerando o processo inicial de colonização de Pernambuco, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) A consolidação da capitania esteve associada à ação colonizadora do donatário e à organização de atividades produtivas.
( ) O regime de capitanias transformou Pernambuco em unidade politicamente independente da monarquia portuguesa.
( ) A expansão portuguesa envolveu tanto conflitos quanto alianças com populações indígenas.
( ) Recife foi, desde a chegada de Duarte Coelho, a sede político-administrativa principal da capitania.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q008 — Ocupação e colonização de Pernambuco — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '391674af-8dbe-4032-bc1a-c8fc41272372',
  m.id,
  NULL,
  'Ocupação e colonização de Pernambuco',
  'Sobre os primeiros núcleos portugueses da Capitania de Pernambuco e a organização inicial de seu espaço colonial, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Igarassu e Olinda vinculam-se à primeira fase da colonização portuguesa, enquanto Recife se desenvolveria como núcleo portuário ligado à economia regional."},
      {"letra": "B", "texto": "Recife precedeu Igarassu e Olinda como vila e sede política da capitania, perdendo essa condição apenas no século XIX."},
      {"letra": "C", "texto": "Olinda e Recife foram fundadas simultaneamente por Duarte Coelho e receberam desde o início idênticas funções administrativas e comerciais."},
      {"letra": "D", "texto": "Igarassu surgiu como centro mercantil neerlandês, ao passo que Olinda somente foi incorporada ao território português após a Insurreição Pernambucana."},
      {"letra": "E", "texto": "A formação dos primeiros núcleos dispensou qualquer relação com o litoral, pois a ocupação se concentrou inicialmente no sertão."}
    ]'::jsonb,
  'A',
  'Igarassu e Olinda pertencem ao primeiro momento da ocupação portuguesa. Olinda se firmou como centro político da capitania, enquanto Recife cresceu em torno do porto, do escoamento do açúcar e do comércio. Projetar para o século XVI a centralidade que o Recife alcançaria depois embaralha a cronologia: ele já existia como ancoradouro e núcleo portuário, mas não precedeu Igarassu e Olinda como vila ou sede administrativa.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre os primeiros núcleos portugueses da Capitania de Pernambuco e a organização inicial de seu espaço colonial, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q009 — O açúcar e a organização da sociedade colonial — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b1b3b7d2-e4ed-4271-a2e1-d0119d6fc43e',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'A economia açucareira tornou-se eixo da ocupação colonial de Pernambuco. Assinale a alternativa correta sobre sua consolidação.',
  '[
      {"letra": "A", "texto": "A expansão dependeu quase só de terra e clima; crédito e demanda externa foram secundários."},
      {"letra": "B", "texto": "O açúcar estruturou-se no século XVI, mas destinou-se sobretudo ao mercado interno até 1630."},
      {"letra": "C", "texto": "A expansão combinou condições ambientais, investimento, técnica, demanda externa e organização do trabalho."},
      {"letra": "D", "texto": "O comércio atlântico só ganhou escala depois da restauração de 1654."},
      {"letra": "E", "texto": "A produção organizou-se principalmente em pequenas propriedades, sem concentração fundiária."}
    ]'::jsonb,
  'C',
  'O sucesso do açúcar em Pernambuco resultou da combinação de condições naturais favoráveis, capital e crédito, técnicas de cultivo e beneficiamento, mão de obra, infraestrutura e demanda externa. Reduzir a expansão ao clima ou ao solo apaga essa rede econômica; tratá-la como voltada sobretudo ao mercado interno também erra. Desde cedo, o açúcar pernambucano integrou circuitos atlânticos de produção e comércio.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A economia açucareira tornou-se eixo da ocupação colonial de Pernambuco. Assinale a alternativa correta sobre sua consolidação.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q010 — O açúcar e a organização da sociedade colonial — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '5c05fa0d-f59f-4e16-b582-1b9a99b22ce5',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'Na documentação e na historiografia sobre a economia açucareira colonial, o termo "engenho" pode ser empregado em mais de um sentido. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O termo podia designar o aparato destinado à moagem da cana e, em sentido ampliado, a unidade produtiva açucareira composta por terras, instalações, trabalhadores e outras estruturas."},
      {"letra": "B", "texto": "Engenho era a denominação exclusiva da propriedade urbana utilizada pelos comerciantes do Recife para armazenar açúcar destinado à exportação."},
      {"letra": "C", "texto": "O termo correspondia juridicamente a toda sesmaria concedida pelo donatário, mesmo quando nela não havia produção açucareira."},
      {"letra": "D", "texto": "Engenho designava apenas a casa de residência do senhor de terras, sem relação direta com moagem, fabricação ou beneficiamento do açúcar."},
      {"letra": "E", "texto": "A palavra foi introduzida durante o domínio neerlandês para distinguir os estabelecimentos da Companhia das Índias Ocidentais das propriedades portuguesas."}
    ]'::jsonb,
  'A',
  'Nas fontes, ''engenho'' pode designar apenas o equipamento de moagem ou, em sentido mais amplo, toda a unidade produtiva açucareira, com terras, instalações, trabalhadores e estruturas de beneficiamento. Não é sinônimo de sesmaria, casa-grande ou armazém urbano. O termo e a própria produção açucareira já estavam consolidados em Pernambuco muito antes da ocupação neerlandesa de 1630.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na documentação e na historiografia sobre a economia açucareira colonial, o termo "engenho" pode ser empregado em mais de um sentido. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q011 — O açúcar e a organização da sociedade colonial — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e02be74b-a460-45c3-8bf6-3151e002264e',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'O conceito de plantation é frequentemente utilizado para analisar a produção açucareira na América portuguesa. Sobre o emprego desse conceito, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Plantation era a denominação jurídica dada pela Coroa às capitanias que possuíam autorização exclusiva para exportar açúcar."},
      {"letra": "B", "texto": "O conceito identifica somente o mecanismo de moagem da cana, razão pela qual pode ser empregado como sinônimo estrito de engenho."},
      {"letra": "C", "texto": "Trata-se de expressão criada pelos neerlandeses para designar as propriedades confiscadas durante a ocupação de Pernambuco."},
      {"letra": "D", "texto": "É uma categoria analítica associada à grande produção voltada ao mercado externo, à concentração fundiária e ao uso estrutural de trabalho escravizado."},
      {"letra": "E", "texto": "Plantation designa o sistema agrícola surgido após a Abolição, baseado no trabalho assalariado e na fragmentação das grandes propriedades rurais."}
    ]'::jsonb,
  'D',
  'Plantation é uma categoria usada pelos historiadores para explicar formas de produção em grande escala voltadas ao mercado externo. No açúcar pernambucano, costuma aparecer associada à grande propriedade e ao trabalho escravizado. Não era um nome oficial criado pela Coroa nem pelos neerlandeses, e tampouco designava o equipamento de moagem. O conceito ajuda a enxergar a estrutura geral da produção, embora a sociedade açucareira real fosse mais variada do que esse modelo sozinho consegue mostrar.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O conceito de plantation é frequentemente utilizado para analisar a produção açucareira na América portuguesa. Sobre o emprego desse conceito, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q012 — O açúcar e a organização da sociedade colonial — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ad93bc09-c666-4ff5-ae11-1b6938e19153',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'Na formação da economia açucareira pernambucana, o emprego de mão de obra indígena e africana ocorreu em contextos distintos. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O trabalho indígena esteve presente, sobretudo nas fases iniciais, enquanto o emprego de africanos escravizados se ampliou e se tornou estrutural sem substituição instantânea."},
      {"letra": "B", "texto": "A legislação portuguesa impediu desde o início o uso de trabalho indígena nos engenhos, levando diretamente à adoção de africanos escravizados."},
      {"letra": "C", "texto": "Africanos escravizados concentraram-se nas atividades portuárias, e os engenhos permaneceram dependentes de trabalho indígena durante todo o período colonial."},
      {"letra": "D", "texto": "A mudança do trabalho indígena para o africano decorreu de uma determinação régia única, aplicada de forma simultânea à produção açucareira."},
      {"letra": "E", "texto": "A escravização africana se expandiu porque o trabalho assalariado já predominava nos engenhos e passou a ser complementado por trabalhadores cativos."}
    ]'::jsonb,
  'A',
  'O trabalho indígena esteve presente na colonização e na produção açucareira, sobretudo nos momentos iniciais, enquanto a expansão do tráfico atlântico tornou a escravização de africanos elemento estrutural da economia pernambucana. A mudança foi gradual e não decorreu de uma única ordem régia. Também não significa que todo trabalho nos engenhos fosse escravo: trabalhadores livres e outras formas de vínculo coexistiram com a escravidão. O ponto histórico é a centralidade crescente do trabalho africano escravizado na economia açucareira, e não a exclusão absoluta de outras formas de trabalho.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na formação da economia açucareira pernambucana, o emprego de mão de obra indígena e africana ocorreu em contextos distintos. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q013 — O açúcar e a organização da sociedade colonial — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f789cd17-785c-4253-bc55-336ed7317fba',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'Sobre as formas de trabalho relacionadas à economia açucareira pernambucana, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) O trabalho indígena participou da produção colonial, especialmente nas fases iniciais, e não desapareceu de modo uniforme com a expansão da escravização africana.
( ) A ampliação do tráfico de africanos escravizados pode ser explicada exclusivamente por uma suposta inadequação dos indígenas ao trabalho agrícola.
( ) Africanos escravizados e seus descendentes tiveram papel estrutural na economia açucareira, embora a sociedade colonial também reunisse trabalhadores livres, libertos e outros grupos sociais.
( ) Em Pernambuco, a escravidão permaneceu restrita aos engenhos e não integrou atividades urbanas ou portuárias.',
  '[
      {"letra": "A", "texto": "V-V-F-F."},
      {"letra": "B", "texto": "F-V-V-F."},
      {"letra": "C", "texto": "V-F-F-V."},
      {"letra": "D", "texto": "F-F-V-V."},
      {"letra": "E", "texto": "V-F-V-F."}
    ]'::jsonb,
  'E',
  'A sequência é V-F-V-F. O trabalho indígena não desapareceu uniformemente com a expansão da escravização africana. Explicar o tráfico por uma suposta ''inadequação'' indígena é reducionista: entram em jogo guerra, legislação, interesses mercantis, redes atlânticas e diferentes formas de coerção. Africanos escravizados e seus descendentes foram estruturais, e a escravidão também alcançou atividades urbanas, portuárias, domésticas e artesanais.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre as formas de trabalho relacionadas à economia açucareira pernambucana, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) O trabalho indígena participou da produção colonial, especialmente nas fases iniciais, e não desapareceu de modo uniforme com a expansão da escravização africana.
( ) A ampliação do tráfico de africanos escravizados pode ser explicada exclusivamente por uma suposta inadequação dos indígenas ao trabalho agrícola.
( ) Africanos escravizados e seus descendentes tiveram papel estrutural na economia açucareira, embora a sociedade colonial também reunisse trabalhadores livres, libertos e outros grupos sociais.
( ) Em Pernambuco, a escravidão permaneceu restrita aos engenhos e não integrou atividades urbanas ou portuárias.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q014 — O açúcar e a organização da sociedade colonial — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '2636e0a6-af3b-45f8-9456-724d257888db',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'A sociedade formada em torno da produção açucareira possuía diferentes agentes econômicos e posições sociais. Nesse contexto, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O lavrador de cana era necessariamente um trabalhador escravizado responsável pelo corte da produção pertencente ao senhor de engenho."},
      {"letra": "B", "texto": "A expressão \"senhor de engenho\" designava apenas ocupante de cargo concedido pela Coroa e não guardava relação com o controle de unidades produtoras de açúcar."},
      {"letra": "C", "texto": "Lavradores de cana podiam cultivar e fornecer matéria-prima a engenhos sem serem proprietários dessas unidades, de modo que nem todo produtor de cana era senhor de engenho."},
      {"letra": "D", "texto": "Os comerciantes ligados ao açúcar permaneciam alheios ao crédito e à circulação da produção, atividades monopolizadas pelos proprietários rurais."},
      {"letra": "E", "texto": "A posse de qualquer roçado de cana conferia automaticamente ao proprietário a condição social e econômica de senhor de engenho."}
    ]'::jsonb,
  'C',
  'Lavrador de cana e senhor de engenho não eram categorias equivalentes. Havia lavradores que cultivavam cana e a entregavam para moagem em engenhos de terceiros, em relações variadas de propriedade, arrendamento, obrigação e crédito. O senhor de engenho, por sua vez, controlava a unidade de beneficiamento e ocupava posição econômica e social de grande prestígio. Esse é um ponto útil para concurso porque impede a visão simplista de uma sociedade formada apenas por ''senhores'' e ''escravizados'': a economia açucareira envolvia agentes intermediários e vínculos econômicos diversificados.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A sociedade formada em torno da produção açucareira possuía diferentes agentes econômicos e posições sociais. Nesse contexto, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q015 — O açúcar e a organização da sociedade colonial — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '62b4fa0c-e550-4e05-977d-5d7fdc896aa1',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'A expansão açucareira aumentou a importância econômica do porto do Recife. Sobre essa relação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O porto escoava açúcar, recebia mercadorias e fortalecia atividades mercantis no Recife."},
      {"letra": "B", "texto": "Sua importância decorreu de o Recife ser sede administrativa desde Duarte Coelho."},
      {"letra": "C", "texto": "Os engenhos exportavam diretamente, sem utilizar um porto regional."},
      {"letra": "D", "texto": "O porto só ganhou relevância no século XIX."},
      {"letra": "E", "texto": "O comércio recifense era exclusivo de funcionários da Coroa."}
    ]'::jsonb,
  'A',
  'O Recife cresceu em conexão direta com a economia açucareira porque seu porto concentrava o escoamento da produção e a entrada de mercadorias, pessoas e capitais. Esse movimento reforçou comerciantes, armazéns e serviços ligados à circulação atlântica. A relação entre açúcar e porto é o centro do item. O Recife não era a sede administrativa escolhida por Duarte Coelho desde o início, e os engenhos não exportavam de forma autossuficiente diretamente para a Europa. A centralidade mercantil recifense nasce justamente dessa função de conexão entre a produção regional e os circuitos atlânticos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A expansão açucareira aumentou a importância econômica do porto do Recife. Sobre essa relação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q016 — O açúcar e a organização da sociedade colonial — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '6dfda091-02df-46e1-ab62-7f33aa628994',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'A importância do açúcar pernambucano também ajuda a compreender o interesse neerlandês pela região no século XVII. Assinale a alternativa que apresenta corretamente essa relação.',
  '[
      {"letra": "A", "texto": "A ocupação de Pernambuco teve motivação religiosa e pretendia substituir o catolicismo por uma religião oficial neerlandesa."},
      {"letra": "B", "texto": "Os neerlandeses foram chamados pelos senhores de engenho com a finalidade principal de abolir a escravidão e reorganizar a produção com trabalho livre."},
      {"letra": "C", "texto": "A Companhia das Índias Ocidentais foi criada pela monarquia portuguesa para proteger os engenhos de Pernambuco contra concorrentes europeus."},
      {"letra": "D", "texto": "O controle de uma zona produtora e exportadora de açúcar tinha valor estratégico para a Companhia das Índias Ocidentais no conflito atlântico contra os domínios ibéricos."},
      {"letra": "E", "texto": "O interesse neerlandês concentrou-se no valor militar da área urbana do Recife, sem relação relevante com o açúcar."}
    ]'::jsonb,
  'D',
  'O interesse neerlandês por Pernambuco precisa ser colocado no cenário da guerra atlântica contra os domínios ibéricos. Pernambuco reunia duas vantagens enormes: açúcar de alto valor e um porto capaz de ligar essa produção ao comércio oceânico. Atacar a capitania significava atingir um ponto econômico estratégico. A religião fazia parte das tensões da época, mas não explica sozinha a invasão, que não foi uma cruzada para converter a população nem um projeto de acabar com a escravidão.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A importância do açúcar pernambucano também ajuda a compreender o interesse neerlandês pela região no século XVII. Assinale a alternativa que apresenta corretamente essa relação.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q017 — O açúcar e a organização da sociedade colonial — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4b03fd7e-c382-4705-9509-e0b3bb376ca6',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'A centralidade do açúcar produziu efeitos sociais duradouros em Pernambuco colonial. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A expansão açucareira reduziu a diversidade social ao integrar lavradores e comerciantes à condição de dependentes diretos dos senhores de engenho."},
      {"letra": "B", "texto": "A economia açucareira concentrou terras e riqueza e aprofundou a escravidão, convivendo com lavradores, comerciantes, libertos e trabalhadores livres."},
      {"letra": "C", "texto": "A produção de açúcar favoreceu distribuição mais equilibrada de terras e riqueza entre proprietários rurais, comerciantes e trabalhadores."},
      {"letra": "D", "texto": "A escravidão ligada ao açúcar concentrou-se nas áreas rurais, enquanto os núcleos urbanos e portuários se basearam predominantemente em trabalho livre."},
      {"letra": "E", "texto": "O predomínio do açúcar tornou economicamente irrelevantes outras atividades e reduziu a presença de trabalhadores fora dos engenhos."}
    ]'::jsonb,
  'B',
  'A riqueza açucareira concentrou terra e poder e se apoiou estruturalmente na escravidão, mas a sociedade formada ao redor dos engenhos era mais diversa do que a oposição simples entre senhores e cativos. Havia lavradores de cana, comerciantes, trabalhadores livres, libertos, artesãos e diferentes grupos urbanos e rurais. A desigualdade era estrutural; a composição social, heterogênea. É essa combinação que afasta as alternativas que falam em distribuição equilibrada de riqueza ou em separação rígida entre trabalho escravo rural e trabalho livre urbano.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A centralidade do açúcar produziu efeitos sociais duradouros em Pernambuco colonial. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q018 — O açúcar e a organização da sociedade colonial — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'cc2bf273-2acc-4bc8-a0b4-8cdafa7150d8',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'Produção açucareira, crédito e comércio estavam estreitamente relacionados no Pernambuco colonial. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Engenhos eram financeiramente autossuficientes e independiam de crédito mercantil."},
      {"letra": "B", "texto": "Negociantes recifenses atuavam apenas no varejo local, sem ligação com exportação ou financiamento."},
      {"letra": "C", "texto": "O crédito açucareiro era monopólio da Coroa e excluía agentes privados."},
      {"letra": "D", "texto": "Cada engenho exportava diretamente à Europa, dispensando um porto regional."},
      {"letra": "E", "texto": "Produção, transporte, comércio e crédito articulavam engenhos e lavradores a negociantes do Recife."}
    ]'::jsonb,
  'E',
  'A produção açucareira dependia de uma rede que ultrapassava o engenho. Plantio, moagem, transporte, armazenamento, crédito e exportação ligavam senhores de engenho, lavradores, negociantes e agentes do porto; adiantamentos e dívidas faziam parte desse circuito. O engenho era central, mas não autossuficiente. A expansão mercantil do Recife se explica justamente por sua posição entre a Zona da Mata e o comércio atlântico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Produção açucareira, crédito e comércio estavam estreitamente relacionados no Pernambuco colonial. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q019 — O açúcar e a organização da sociedade colonial — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '703b0bc7-1d14-4a5c-b3d5-31bf845fa387',
  m.id,
  NULL,
  'O açúcar e a organização da sociedade colonial',
  'Em relação à estrutura da economia açucareira pernambucana no período colonial, é correto afirmar que',
  '[
      {"letra": "A", "texto": "lavoura, fabricação e comércio do açúcar funcionavam sem articulação entre campo e porto."},
      {"letra": "B", "texto": "senhor de engenho era título administrativo da Coroa, independente da unidade produtiva."},
      {"letra": "C", "texto": "a escravização africana só ganhou importância no fim do período colonial."},
      {"letra": "D", "texto": "a economia açucareira articulava engenhos, transporte, crédito, Recife e mercado atlântico."},
      {"letra": "E", "texto": "os engenhos concentravam-se no Recife, principal área de cultivo desde o século XVI."}
    ]'::jsonb,
  'D',
  'A economia açucareira não era a soma de engenhos autossuficientes. Crédito, transporte, armazenamento e exportação pelo Recife conectavam produtores, lavradores, negociantes e financiadores. A força recifense estava sobretudo na função portuária e mercantil, não na concentração de engenhos em seu espaço urbano. Não se deve reduzir o senhor de engenho a um título administrativo nem empurrar a importância do trabalho africano para o fim do período colonial.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em relação à estrutura da economia açucareira pernambucana no período colonial, é correto afirmar que'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q020 — Formação de Olinda e Recife — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0e26a6dc-f744-4f4f-8b71-945b1e226113',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'Ao comparar a formação histórica de Olinda e Recife no período colonial, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Olinda surgiu como núcleo essencialmente portuário, enquanto Recife se consolidou desde o início como sede político-administrativa da capitania."},
      {"letra": "B", "texto": "Olinda e Recife exerceram, desde a primeira metade do século XVI, funções urbanas idênticas e possuíam o mesmo peso político e mercantil."},
      {"letra": "C", "texto": "Olinda consolidou-se como sede político-administrativa e espaço de forte presença senhorial, enquanto Recife se desenvolveu em torno do porto e das atividades mercantis."},
      {"letra": "D", "texto": "Recife somente adquiriu função portuária após 1709, quando foi elevado à condição de vila e rompeu seus vínculos econômicos com Olinda."},
      {"letra": "E", "texto": "A centralidade de Olinda resultou da ocupação neerlandesa, que transferiu para a vila as principais estruturas comerciais do Recife."}
    ]'::jsonb,
  'C',
  'Olinda e Recife pertenciam à mesma economia, mas ocupavam lugares diferentes nela. Olinda concentrou a administração da capitania e grande parte do prestígio das elites senhoriais; Recife cresceu com o porto, o comércio e os serviços ligados ao açúcar. Essa divisão de funções ajuda a entender tensões posteriores sem sugerir que os dois núcleos viviam isolados. O Recife já era portuário muito antes de 1709, e Olinda não se tornou importante apenas durante a ocupação neerlandesa.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Ao comparar a formação histórica de Olinda e Recife no período colonial, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q021 — Formação de Olinda e Recife — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '99b8d51b-9e36-4884-9996-0f07792f7c63',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'O documento de 12 de março de 1537 tradicionalmente associado à organização de Olinda é frequentemente referido como Foral de Olinda. Sobre esse marco, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O documento comprova que todo o núcleo urbano de Olinda foi criado em um único ato, sem ocupação anterior na região."},
      {"letra": "B", "texto": "O chamado Foral de Olinda corresponde ao mesmo documento da Carta de Doação da Capitania de Pernambuco, apenas com denominação posterior."},
      {"letra": "C", "texto": "O documento transferiu a capital da capitania de Recife para Olinda e extinguiu a função portuária do primeiro núcleo."},
      {"letra": "D", "texto": "A data de 1537 marca a elevação do Recife à condição de vila e a criação simultânea da Câmara de Olinda."},
      {"letra": "E", "texto": "O documento é marco da organização de Olinda, mas não prova que o povoado tenha surgido fisicamente, de uma só vez, em 1537."}
    ]'::jsonb,
  'E',
  'O chamado Foral de Olinda, de 12 de março de 1537, é uma referência importante para a consolidação da vila e para a definição de seu patrimônio. Ele não significa que Olinda tenha surgido pronta naquele dia; o próprio documento menciona espaços e benfeitorias já existentes. Tampouco deve ser confundido com a Carta de Doação da Capitania de Pernambuco. O documento registra e organiza uma formação urbana que já estava em curso.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O documento de 12 de março de 1537 tradicionalmente associado à organização de Olinda é frequentemente referido como Foral de Olinda. Sobre esse marco, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q022 — Formação de Olinda e Recife — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '233e99c9-0f9a-46af-b0a4-42556e318615',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'A expansão econômica do Recife esteve fortemente relacionada ao seu porto. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Exportação de açúcar, entrada de mercadorias e atuação mercantil fortaleceram o Recife."},
      {"letra": "B", "texto": "O Recife cresceu porque concentrava a maioria dos engenhos em seu espaço urbano."},
      {"letra": "C", "texto": "O porto só se tornou importante depois da Independência."},
      {"letra": "D", "texto": "O crescimento mercantil decorreu de o Recife ser sede da capitania desde Duarte Coelho."},
      {"letra": "E", "texto": "A atividade portuária foi secundária até o século XIX."}
    ]'::jsonb,
  'A',
  'O crescimento do Recife esteve diretamente ligado ao porto. Por ele circulavam o açúcar destinado à exportação, mercadorias importadas, capitais e agentes mercantis, criando uma centralidade econômica que se ampliou ao longo do período colonial. O Recife não cresceu porque concentrasse engenhos em sua área urbana, nem sua importância portuária nasceu no século XIX. Recife também não foi sede da capitania desde Duarte Coelho: durante boa parte do período inicial, a primazia político-administrativa estava em Olinda.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A expansão econômica do Recife esteve fortemente relacionada ao seu porto. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q023 — Formação de Olinda e Recife — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9c219f07-0d17-4ba3-a3f3-421400c01acd',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'A ocupação neerlandesa iniciada em 1630 produziu efeitos importantes sobre a dinâmica urbana de Olinda e Recife. A respeito desse processo, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Os neerlandeses preservaram Olinda como centro principal de sua administração e evitaram concentrar atividades no Recife e na ilha de Antônio Vaz."},
      {"letra": "B", "texto": "A ocupação eliminou definitivamente Olinda como núcleo habitado e impediu sua reconstrução após a restauração portuguesa."},
      {"letra": "C", "texto": "Recife perdeu relevância durante o domínio neerlandês porque suas funções portuárias foram transferidas para o interior da capitania."},
      {"letra": "D", "texto": "A destruição parcial de Olinda e a concentração neerlandesa no Recife e em Antônio Vaz reforçaram a centralidade do complexo portuário."},
      {"letra": "E", "texto": "O domínio neerlandês criou o Recife a partir de um território anteriormente sem povoamento ou atividade comercial."}
    ]'::jsonb,
  'D',
  'A tomada de Olinda e do Recife, em 1630, abriu a ocupação neerlandesa, mas o domínio do território ainda era instável. Em 1631, diante da resistência das forças vinculadas ao domínio português e das dificuldades defensivas de Olinda, os neerlandeses incendiaram grande parte da vila e passaram a concentrar-se no Recife e na ilha de Antônio Vaz. Nassau só chegaria em 1637. O crescimento urbano recifense foi acelerado pelo domínio neerlandês, embora sua função portuária fosse anterior a 1630.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A ocupação neerlandesa iniciada em 1630 produziu efeitos importantes sobre a dinâmica urbana de Olinda e Recife. A respeito desse processo, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q024 — Formação de Olinda e Recife — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e22ac5a2-7cd3-4ed8-9edc-f9c429715cab',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'No contexto do governo de Maurício de Nassau, a denominação Mauritsstad está relacionada às intervenções urbanas realizadas principalmente na ilha de Antônio Vaz. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Mauritsstad correspondia ao nome neerlandês de toda a Capitania de Pernambuco durante a ocupação da Companhia das Índias Ocidentais."},
      {"letra": "B", "texto": "Mauritsstad integrou a expansão urbana no entorno do Recife, com obras associadas ao governo de Nassau, especialmente na ilha de Antônio Vaz."},
      {"letra": "C", "texto": "Mauritsstad foi fundada por Duarte Coelho no século XVI e apenas recebeu nova denominação durante a administração de Nassau."},
      {"letra": "D", "texto": "A experiência urbana de Mauritsstad ocorreu em Olinda e teve como objetivo restaurar a condição da vila como principal porto da capitania."},
      {"letra": "E", "texto": "O núcleo foi criado somente depois de 1654 para substituir as estruturas destruídas durante a expulsão dos neerlandeses."}
    ]'::jsonb,
  'B',
  'Mauritsstad, ou Cidade Maurícia, desenvolveu-se durante o governo de Maurício de Nassau, sobretudo na ilha de Antônio Vaz, integrada ao núcleo do Recife. A expansão envolveu aterros, pontes, palácios e outras intervenções urbanas. Não era o nome de toda a Capitania, não foi fundada por Duarte Coelho e não correspondeu à reconstrução de Olinda.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No contexto do governo de Maurício de Nassau, a denominação Mauritsstad está relacionada às intervenções urbanas realizadas principalmente na ilha de Antônio Vaz. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q025 — Formação de Olinda e Recife — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'acc28f2c-b5b4-4c5e-98ae-152704b5c335',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'Considerando a formação histórica de Olinda e Recife, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) Olinda exerceu relevante função político-administrativa e esteve fortemente associada às elites senhoriais da capitania.
( ) Recife desenvolveu-se como núcleo portuário e mercantil vinculado à circulação do açúcar e de outras mercadorias.
( ) A ocupação neerlandesa criou o Recife do zero e suprimiu de forma definitiva a existência urbana de Olinda.
( ) A diferença de funções entre Olinda e Recife ajuda a compreender tensões políticas posteriores, sem significar que os dois espaços fossem social e economicamente isolados entre si.',
  '[
      {"letra": "A", "texto": "V-F-V-F."},
      {"letra": "B", "texto": "F-V-F-V."},
      {"letra": "C", "texto": "V-V-F-V."},
      {"letra": "D", "texto": "V-V-V-F."},
      {"letra": "E", "texto": "F-F-V-V."}
    ]'::jsonb,
  'C',
  'A mesma economia aproximava Olinda e Recife, mas não lhes dava a mesma função. Olinda reunia administração, prestígio senhorial e vida política; Recife se fortalecia como porto e centro mercantil. A ocupação neerlandesa acelerou a centralidade recifense, sem criar a povoação do zero nem apagar Olinda. Mais tarde, esse desequilíbrio entre poder político tradicional e ascensão econômica ajudaria a alimentar a Guerra dos Mascates.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Considerando a formação histórica de Olinda e Recife, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) Olinda exerceu relevante função político-administrativa e esteve fortemente associada às elites senhoriais da capitania.
( ) Recife desenvolveu-se como núcleo portuário e mercantil vinculado à circulação do açúcar e de outras mercadorias.
( ) A ocupação neerlandesa criou o Recife do zero e suprimiu de forma definitiva a existência urbana de Olinda.
( ) A diferença de funções entre Olinda e Recife ajuda a compreender tensões políticas posteriores, sem significar que os dois espaços fossem social e economicamente isolados entre si.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q026 — Formação de Olinda e Recife — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0577a232-cbe6-4d15-9b81-0f344fb7b8b4',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'Sobre a elevação do Recife à condição de vila no início do século XVIII, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A vila criada em 1709 ampliou a autonomia do Recife e antecedeu a Guerra dos Mascates."},
      {"letra": "B", "texto": "Em 1709, o Recife tornou-se imediatamente capital definitiva de Pernambuco."},
      {"letra": "C", "texto": "A vila foi criada por D. Pedro I após a Confederação do Equador."},
      {"letra": "D", "texto": "O ato extinguiu Olinda e transferiu ao Recife suas propriedades e instituições."},
      {"letra": "E", "texto": "Duarte Coelho concedeu autonomia municipal ao Recife no século XVI."}
    ]'::jsonb,
  'A',
  'A Carta Régia de 19 de novembro de 1709 elevou o Recife à condição de vila e ampliou sua autonomia municipal em relação a Olinda. Câmara e pelourinho tornaram visível essa mudança, que tocava diretamente no equilíbrio político local e ajudou a precipitar a Guerra dos Mascates. A nova condição não fez do Recife capital da capitania nem extinguiu Olinda. Recife só seria elevado a cidade em 1823, e a capitalidade provincial viria depois.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a elevação do Recife à condição de vila no início do século XVIII, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q027 — Formação de Olinda e Recife — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '795c77b5-e756-4e7a-9971-1a99a92d5281',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'A respeito das diferentes categorias administrativas assumidas pelo Recife ao longo do tempo, assinale a alternativa que apresenta a sequência historicamente correta.',
  '[
      {"letra": "A", "texto": "Cidade em 1709; vila em 1823; capital em 1825, com confirmação em 1827."},
      {"letra": "B", "texto": "Vila em 1537; capital em 1709; cidade em 1823, com perda posterior da capitalidade."},
      {"letra": "C", "texto": "Capital em 1709; cidade em 1711; vila em 1825, com confirmação em 1827."},
      {"letra": "D", "texto": "Vila em 1709; cidade em 1823; capital por ato de 1825, posteriormente confirmada em 1827."},
      {"letra": "E", "texto": "Vila em 1711; cidade em 1817; capital em 1824, durante a Confederação do Equador."}
    ]'::jsonb,
  'D',
  'Vale separar três marcos que costumam ser misturados. Recife tornou-se vila em 1709, cidade em 1823 e capital no processo iniciado em 1825 e confirmado em 1827. São mudanças diferentes. Virar vila significava ganhar autonomia municipal; tornar-se cidade era outra mudança de categoria; assumir a capitalidade dizia respeito à sede do poder provincial. Quando a banca mistura essas datas, o caminho mais seguro é perguntar: ela está falando de vila, cidade ou capital?',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito das diferentes categorias administrativas assumidas pelo Recife ao longo do tempo, assinale a alternativa que apresenta a sequência historicamente correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q028 — Formação de Olinda e Recife — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'cce4994c-78a8-4465-aa35-5aa9d6f6090b',
  m.id,
  NULL,
  'Formação de Olinda e Recife',
  'Sobre a trajetória histórica de Olinda e Recife entre os séculos XVI e XIX, assinale a alternativa que NÃO corresponde ao processo observado.',
  '[
      {"letra": "A", "texto": "O crescimento do Recife esteve relacionado, entre outros fatores, à atividade portuária e ao fortalecimento de grupos mercantis."},
      {"letra": "B", "texto": "A autonomia municipal concedida ao Recife em 1709 transformou a localidade imediatamente em capital e encerrou a importância político-administrativa de Olinda."},
      {"letra": "C", "texto": "A ocupação neerlandesa contribuiu para reforçar a centralidade urbana do Recife, embora o núcleo já existisse antes de 1630."},
      {"letra": "D", "texto": "Olinda e Recife apresentaram predominâncias funcionais distintas, mas mantiveram relações econômicas, sociais e políticas entre si."},
      {"letra": "E", "texto": "Vila, cidade e capital são categorias distintas e correspondem a momentos diferentes da trajetória administrativa do Recife."}
    ]'::jsonb,
  'B',
  'A autonomia municipal de 1709 não transformou o Recife imediatamente em capital nem eliminou a importância de Olinda. Recife tornou-se cidade apenas em 1823 e assumiu a capitalidade provincial depois. A trajetória correta combina crescimento portuário e mercantil, reforço de sua centralidade no período neerlandês e mudança gradual de estatuto administrativo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a trajetória histórica de Olinda e Recife entre os séculos XVI e XIX, assinale a alternativa que NÃO corresponde ao processo observado.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q029 — Presença neerlandesa e governo de Maurício de Nassau — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'fded547a-e439-492a-b61b-bff3525089f8',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'A criação da Companhia das Índias Ocidentais, em 1621, e a posterior ofensiva sobre Pernambuco devem ser compreendidas também no contexto da União Ibérica. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A União Ibérica aproximou politicamente Portugal das Províncias Unidas e eliminou os conflitos comerciais no Atlântico."},
      {"letra": "B", "texto": "A Companhia das Índias Ocidentais foi criada para o comércio asiático, enquanto outra companhia neerlandesa ficou responsável pelo Atlântico."},
      {"letra": "C", "texto": "A União Ibérica inseriu os domínios portugueses no conflito com as Províncias Unidas, e a importância do açúcar tornou Pernambuco alvo estratégico."},
      {"letra": "D", "texto": "A ofensiva neerlandesa sobre Pernambuco ocorreu somente depois de 1640, quando Portugal recuperou sua independência da Espanha."},
      {"letra": "E", "texto": "A União Ibérica impediu ataques neerlandeses às possessões portuguesas porque Espanha e Províncias Unidas mantinham aliança militar no período."}
    ]'::jsonb,
  'C',
  'A União Ibérica, entre 1580 e 1640, colocou Portugal e suas possessões sob a mesma monarquia dos Habsburgo espanhóis. Isso aproximou o império português da guerra travada pelas Províncias Unidas contra a Espanha. A Companhia das Índias Ocidentais, criada em 1621, foi o grande instrumento neerlandês dessa expansão atlântica. É nesse encadeamento que Pernambuco entra: uma capitania portuguesa, rica em açúcar e com porto estratégico, tornou-se alvo de uma guerra europeia que se projetava sobre o Atlântico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A criação da Companhia das Índias Ocidentais, em 1621, e a posterior ofensiva sobre Pernambuco devem ser compreendidas também no contexto da União Ibérica. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q030 — Presença neerlandesa e governo de Maurício de Nassau — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b06c741f-b536-4f69-a71a-e200fbff3595',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'A respeito da consolidação da ocupação neerlandesa iniciada em Pernambuco em 1630, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Nassau comandou o desembarque de 1630 e assumiu imediatamente o governo."},
      {"letra": "B", "texto": "A ocupação começou por Olinda e Recife e avançou, sob resistência, pelas zonas açucareiras."},
      {"letra": "C", "texto": "Em 1630, a Companhia controlou pacificamente todos os engenhos da capitania."},
      {"letra": "D", "texto": "Portugal cedeu voluntariamente Pernambuco à Companhia por prazo determinado."},
      {"letra": "E", "texto": "A invasão de 1630 ocorreu depois da Insurreição Pernambucana."}
    ]'::jsonb,
  'B',
  'A ofensiva de 1630 atingiu Olinda e Recife, mas a conquista desses núcleos não significou domínio imediato e pacífico sobre toda a zona açucareira. A resistência local, a necessidade de controlar caminhos, engenhos e posições fortificadas e a colaboração de agentes conhecedores do território marcaram a expansão neerlandesa nos anos seguintes. Maurício de Nassau só chegou em 1637, sete anos depois da invasão, e o domínio neerlandês não resultou de cessão voluntária portuguesa.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da consolidação da ocupação neerlandesa iniciada em Pernambuco em 1630, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q031 — Presença neerlandesa e governo de Maurício de Nassau — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ba7bf967-a0eb-4f53-b37a-8d6dab26c322',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Maurício de Nassau governou o Brasil neerlandês entre 1637 e 1644. Assinale a alternativa correta sobre sua administração em Pernambuco.',
  '[
      {"letra": "A", "texto": "A administração procurou reativar o açúcar, mas evitou financiar proprietários endividados, deixando o crédito fora da política da Companhia das Índias Ocidentais."},
      {"letra": "B", "texto": "As obras urbanas concentraram-se no Recife e em Antônio Vaz, enquanto ciência e artes permaneceram fora das iniciativas apoiadas pelo governo."},
      {"letra": "C", "texto": "Nassau estimulou atividades científicas e artísticas, mas reduziu a prioridade da economia açucareira em favor do comércio de produtos asiáticos."},
      {"letra": "D", "texto": "Nassau governou entre 1637 e 1644, e sua retirada marcou o encerramento imediato da administração neerlandesa em Pernambuco."},
      {"letra": "E", "texto": "A administração combinou obras no complexo Recife-Antônio Vaz, crédito para reativar a produção açucareira e apoio a iniciativas científicas e artísticas."}
    ]'::jsonb,
  'E',
  'O governo de Maurício de Nassau, entre 1637 e 1644, combinou objetivos econômicos e iniciativas urbanas, científicas e artísticas. A administração procurou reativar a produção açucareira, inclusive mediante mecanismos de crédito e reorganização de propriedades, ao mesmo tempo em que promoveu intervenções no complexo Recife-Antônio Vaz. Nassau também trouxe ou apoiou estudiosos e artistas que registraram a natureza e a sociedade locais. Sua saída em 1644 não encerrou o domínio neerlandês, que somente terminaria em 1654.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Maurício de Nassau governou o Brasil neerlandês entre 1637 e 1644. Assinale a alternativa correta sobre sua administração em Pernambuco.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q032 — Presença neerlandesa e governo de Maurício de Nassau — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a5d22f9d-8dde-4d0f-8fb6-5a87d97c062a',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Quanto à vida religiosa durante o domínio neerlandês em Pernambuco, assinale a alternativa INCORRETA.',
  '[
      {"letra": "A", "texto": "A tolerância religiosa do período correspondeu a plena liberdade de culto nos moldes contemporâneos, sem restrições relevantes a católicos, judeus ou outras confissões."},
      {"letra": "B", "texto": "A comunidade judaica ganhou maior visibilidade no Recife, onde se estabeleceu a congregação associada à Kahal Zur Israel."},
      {"letra": "C", "texto": "A política de tolerância foi relativa e esteve condicionada aos interesses e às regras da administração neerlandesa."},
      {"letra": "D", "texto": "A permanência de uma população majoritariamente católica coexistiu com restrições e tensões confessionais durante o domínio da Companhia das Índias Ocidentais."},
      {"letra": "E", "texto": "A experiência religiosa do período não autoriza concluir que as diferenças confessionais tenham desaparecido ou que todos os cultos possuíssem idêntica situação jurídica."}
    ]'::jsonb,
  'A',
  'Sob o domínio neerlandês houve, em determinados períodos e sob certas condições, margem de tolerância religiosa maior do que na ordem portuguesa. Isso favoreceu a visibilidade da comunidade judaica do Recife e o funcionamento da Kahal Zur Israel. A expressão ''tolerância'', porém, não deve ser lida com sentido contemporâneo: havia restrições, diferenças de tratamento e mudanças conforme a conjuntura política. O que a questão exige é reconhecer uma convivência confessional relativamente mais ampla, sem transformá-la em liberdade religiosa plena ou em Estado laico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto à vida religiosa durante o domínio neerlandês em Pernambuco, assinale a alternativa INCORRETA.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q033 — Presença neerlandesa e governo de Maurício de Nassau — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e69d41c1-6319-40f4-95ec-60d5363eb5ed',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'No Brasil neerlandês, qual associação entre personagem e atuação está correta?',
  '[
      {"letra": "A", "texto": "Frans Post - comando militar de contingentes indígenas."},
      {"letra": "B", "texto": "Albert Eckhout - rabino da Kahal Zur Israel."},
      {"letra": "C", "texto": "Willem Piso - direção das pontes e palácios de Mauritsstad."},
      {"letra": "D", "texto": "Georg Marcgraf - retratista exclusivo da corte de Nassau."},
      {"letra": "E", "texto": "Post e Eckhout - pintura; Marcgraf e Piso - ciência e medicina."}
    ]'::jsonb,
  'E',
  'Aqui o mais importante é não trocar os personagens. Frans Post ficou conhecido pelas paisagens; Albert Eckhout, pelas representações de pessoas, plantas e frutos; Georg Marcgraf, pelos trabalhos de história natural, cartografia e astronomia; Willem Piso, pela medicina e pela história natural. Todos estiveram ligados ao ambiente científico e artístico do governo de Nassau, mas cada um atuou em um campo próprio. É exatamente essa troca de funções que costuma aparecer como armadilha.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No Brasil neerlandês, qual associação entre personagem e atuação está correta?'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q034 — Presença neerlandesa e governo de Maurício de Nassau — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '23618763-9d30-47df-b5f8-eb7ca158fbf2',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'A trajetória de Domingos Fernandes Calabar está relacionada à fase de expansão da ocupação neerlandesa em Pernambuco. Sobre sua atuação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Calabar foi líder indígena aliado aos portugueses e comandou as forças que derrotaram a Companhia das Índias Ocidentais na primeira Batalha dos Guararapes."},
      {"letra": "B", "texto": "Sua mudança para o lado neerlandês ocorreu somente durante o governo de Nassau, depois de 1637, quando passou a integrar a administração de Mauritsstad."},
      {"letra": "C", "texto": "Calabar passou a colaborar com os neerlandeses em 1632 e auxiliou suas operações militares antes da chegada de Nassau a Pernambuco."},
      {"letra": "D", "texto": "Calabar foi comerciante judeu ligado à Kahal Zur Israel e atuou principalmente na concessão de crédito aos senhores de engenho."},
      {"letra": "E", "texto": "Depois de apoiar a Companhia das Índias Ocidentais, Calabar participou da Insurreição Pernambucana de 1645 e combateu os neerlandeses até 1654."}
    ]'::jsonb,
  'C',
  'Domingos Fernandes Calabar passou a colaborar com os neerlandeses em 1632, antes da chegada de Maurício de Nassau. O conhecimento que tinha dos caminhos, rios e posições locais ajudou a expansão militar da ocupação. Capturado em Porto Calvo, foi executado em 1635. Sua trajetória, portanto, pertence à fase inicial do domínio neerlandês, não à Insurreição de 1645, à comunidade judaica do Recife ou às batalhas dos Guararapes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A trajetória de Domingos Fernandes Calabar está relacionada à fase de expansão da ocupação neerlandesa em Pernambuco. Sobre sua atuação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q035 — Presença neerlandesa e governo de Maurício de Nassau — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd6739c4d-fba1-435b-9e2f-c91b6939b936',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Considerando a administração de Maurício de Nassau e o período que se seguiu à sua saída de Pernambuco, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) Nassau assumiu o governo em 1637, anos depois do início da invasão neerlandesa.
( ) Sua saída, em 1644, não significou o término imediato do domínio neerlandês em Pernambuco.
( ) Após sua partida, o endurecimento das cobranças e das relações da Companhia das Índias Ocidentais com proprietários endividados contribuiu para aumentar tensões locais.
( ) O domínio neerlandês encerrou-se em 1644, simultaneamente à saída de Nassau.',
  '[
      {"letra": "A", "texto": "V-F-V-F."},
      {"letra": "B", "texto": "V-V-F-V."},
      {"letra": "C", "texto": "F-V-F-V."},
      {"letra": "D", "texto": "V-V-V-F."},
      {"letra": "E", "texto": "F-F-V-V."}
    ]'::jsonb,
  'D',
  'Nassau governou de 1637 a 1644: não comandou a invasão de 1630 nem permaneceu até a expulsão de 1654. Depois de sua saída, tensões econômicas, políticas e religiosas se agravaram e contribuíram para a Insurreição de 1645, sem que sua partida deva ser tratada como causa única. O domínio neerlandês ainda duraria uma década após 1644.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Considerando a administração de Maurício de Nassau e o período que se seguiu à sua saída de Pernambuco, analise as assertivas e assinale a alternativa que apresenta a sequência correta.

( ) Nassau assumiu o governo em 1637, anos depois do início da invasão neerlandesa.
( ) Sua saída, em 1644, não significou o término imediato do domínio neerlandês em Pernambuco.
( ) Após sua partida, o endurecimento das cobranças e das relações da Companhia das Índias Ocidentais com proprietários endividados contribuiu para aumentar tensões locais.
( ) O domínio neerlandês encerrou-se em 1644, simultaneamente à saída de Nassau.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q036 — Presença neerlandesa e governo de Maurício de Nassau — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e24d83d8-4e49-47c5-acd6-1d3f8710efef',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos relacionados à presença neerlandesa em Pernambuco.',
  '[
      {"letra": "A", "texto": "Chegada de Nassau → criação da Companhia das Índias Ocidentais → invasão de Pernambuco → colaboração de Calabar → saída de Nassau."},
      {"letra": "B", "texto": "Criação da Companhia das Índias Ocidentais → invasão de Pernambuco → colaboração de Calabar → chegada de Nassau → saída de Nassau."},
      {"letra": "C", "texto": "Criação da Companhia das Índias Ocidentais → chegada de Nassau → invasão de Pernambuco → saída de Nassau → colaboração de Calabar."},
      {"letra": "D", "texto": "Invasão de Pernambuco → criação da Companhia das Índias Ocidentais → saída de Nassau → colaboração de Calabar → chegada de Nassau."},
      {"letra": "E", "texto": "Colaboração de Calabar → criação da Companhia das Índias Ocidentais → invasão de Pernambuco → chegada de Nassau → saída de Nassau."}
    ]'::jsonb,
  'B',
  'A cronologia correta começa com a criação da Companhia das Índias Ocidentais, em 1621. Depois vêm a invasão de Pernambuco, em 1630, a colaboração de Calabar com os neerlandeses a partir de 1632, a chegada de Maurício de Nassau em 1637 e sua saída em 1644. Esse tipo de questão exige separar acontecimentos próximos, mas não simultâneos: Nassau não comandou a invasão de 1630, e Calabar já havia morrido antes do início de seu governo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos relacionados à presença neerlandesa em Pernambuco.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q037 — Presença neerlandesa e governo de Maurício de Nassau — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '66ebb883-df24-4bf1-b848-0978787fb300',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'A administração de Maurício de Nassau integrou a estrutura colonial organizada pela Companhia das Índias Ocidentais. A respeito dessa relação institucional, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Nassau transformou Pernambuco em domínio pessoal independente da Companhia das Índias Ocidentais e das autoridades neerlandesas."},
      {"letra": "B", "texto": "A Companhia das Índias Ocidentais limitava-se ao financiamento da guerra e não interferia em questões comerciais, fiscais ou administrativas do território ocupado."},
      {"letra": "C", "texto": "Nassau exerceu amplas funções de governo dentro do empreendimento colonial neerlandês, enquanto a Companhia das Índias Ocidentais preservava interesses comerciais e financeiros sobre a conquista."},
      {"letra": "D", "texto": "A chegada de Nassau, em 1637, provocou a dissolução da Companhia das Índias Ocidentais e a transferência de seus negócios diretamente à Coroa portuguesa."},
      {"letra": "E", "texto": "A administração nassoviana subordinou a Companhia das Índias Ocidentais às Câmaras Municipais portuguesas, que passaram a definir a política econômica da ocupação."}
    ]'::jsonb,
  'C',
  'Maurício de Nassau governou o Brasil neerlandês entre 1637 e 1644, mas não era dono de um Estado independente. Ele administrava o território em nome da Companhia das Índias Ocidentais, que continuava financiando a conquista, cobrando resultados econômicos e orientando o empreendimento colonial. Pense assim: Nassau era o governador; a WIC era a companhia que sustentava e dirigia a ocupação. Separar essas duas figuras evita boa parte das confusões desse tema.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A administração de Maurício de Nassau integrou a estrutura colonial organizada pela Companhia das Índias Ocidentais. A respeito dessa relação institucional, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q038 — Presença neerlandesa e governo de Maurício de Nassau — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '70bed62b-1d87-4e5c-a04d-3866c059cf76',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'O crédito teve papel relevante na reorganização da economia açucareira durante o governo de Maurício de Nassau. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O crédito foi utilizado para substituir a produção de açúcar por atividades mineradoras, consideradas mais lucrativas pela Companhia das Índias Ocidentais."},
      {"letra": "B", "texto": "A concessão de recursos contribuiu para recuperar engenhos e reativar a produção, embora o endividamento de proprietários também se tornasse fonte posterior de tensões."},
      {"letra": "C", "texto": "Os empréstimos eram reservados a comerciantes judeus e não alcançavam proprietários vinculados à produção açucareira."},
      {"letra": "D", "texto": "Nassau condicionou o acesso ao crédito à libertação dos trabalhadores escravizados empregados nos engenhos."},
      {"letra": "E", "texto": "A política creditícia eliminou as dívidas anteriores e impediu conflitos econômicos entre a Companhia das Índias Ocidentais e os proprietários até a capitulação de 1654."}
    ]'::jsonb,
  'B',
  'Reativar engenhos destruídos, abandonados ou com dificuldades exigia recursos. Durante o governo de Nassau, mecanismos de crédito e negociação ajudaram proprietários a retomar a produção açucareira. Esses financiamentos também criaram relações de dívida com a Companhia das Índias Ocidentais; quando a cobrança se tornou mais dura, sobretudo num cenário já marcado por tensões políticas e religiosas, o endividamento passou a alimentar o desgaste. Crédito e conflito não formam uma relação automática, mas fazem parte do mesmo quadro econômico que antecede a Insurreição.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O crédito teve papel relevante na reorganização da economia açucareira durante o governo de Maurício de Nassau. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q039 — Presença neerlandesa e governo de Maurício de Nassau — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'dd2bbc0c-ef09-441f-983e-bfaf958d21ad',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'No contexto do Brasil neerlandês, o que designava Mauritsstad?',
  '[
      {"letra": "A", "texto": "Correspondia ao nome neerlandês atribuído a toda a Capitania de Pernambuco depois de 1630."},
      {"letra": "B", "texto": "Designava a área rural onde se concentravam os engenhos financiados pela Companhia das Índias Ocidentais."},
      {"letra": "C", "texto": "Foi implantada em Olinda com o objetivo de restaurar integralmente a antiga sede destruída no início da ocupação."},
      {"letra": "D", "texto": "Desenvolveu-se sobretudo em Antônio Vaz, integrada à expansão urbana nassoviana e articulada ao Recife."},
      {"letra": "E", "texto": "Surgiu apenas após 1654, quando os portugueses reorganizaram o Recife depois da capitulação neerlandesa."}
    ]'::jsonb,
  'D',
  'Mauritsstad designa o núcleo urbano desenvolvido sobretudo na ilha de Antônio Vaz durante o governo de Nassau, em ligação com o Recife. Pontes, aterros, canais e palácios ampliaram a área urbana. Não era o nome de toda a Capitania nem uma reconstrução de Olinda, parcialmente incendiada em 1631; a centralidade administrativa e urbana deslocou-se para o complexo Recife-Antônio Vaz.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No contexto do Brasil neerlandês, o que designava Mauritsstad?'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q040 — Presença neerlandesa e governo de Maurício de Nassau — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f10f3586-c7fa-4704-b772-2515a8ce2f70',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Sobre a chamada "tolerância religiosa" durante o domínio neerlandês em Pernambuco, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A administração aboliu qualquer distinção jurídica ou política entre as confissões e instituiu um Estado laico nos moldes contemporâneos."},
      {"letra": "B", "texto": "A população católica foi integralmente expulsa do território ocupado e substituída por colonos calvinistas e judeus."},
      {"letra": "C", "texto": "A liberdade religiosa era absoluta, razão pela qual não existiram tensões entre autoridades calvinistas, católicos e judeus."},
      {"letra": "D", "texto": "A Companhia das Índias Ocidentais proibiu a organização comunitária judaica e restringiu a prática religiosa exclusivamente ao calvinismo oficial."},
      {"letra": "E", "texto": "Houve espaço comparativamente mais amplo para diferentes grupos confessionais, mas a convivência permaneceu submetida a regras, interesses políticos e restrições do regime neerlandês."}
    ]'::jsonb,
  'E',
  'A tolerância religiosa no período neerlandês foi maior do que sob a ordem portuguesa, mas não deve ser confundida com liberdade religiosa moderna. Católicos, calvinistas e judeus encontraram algum espaço de convivência, e a comunidade judaica do Recife ganhou visibilidade inédita. Ainda assim, havia restrições, diferenças de tratamento e limites definidos pelo poder colonial. A palavra-chave, portanto, é tolerância relativa, não Estado laico.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a chamada "tolerância religiosa" durante o domínio neerlandês em Pernambuco, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q041 — Presença neerlandesa e governo de Maurício de Nassau — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '17a702d5-1f01-4dc0-b519-dc0e8d4e0967',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'No contexto do domínio neerlandês em Pernambuco, a Kahal Zur Israel esteve relacionada',
  '[
      {"letra": "A", "texto": "À organização da comunidade judaica do Recife e à possibilidade de vida congregacional durante o domínio neerlandês."},
      {"letra": "B", "texto": "À criação de uma ordem religiosa católica destinada à catequese das populações indígenas da Zona da Mata."},
      {"letra": "C", "texto": "À sede militar da Companhia das Índias Ocidentais responsável pelo comando das batalhas dos Guararapes."},
      {"letra": "D", "texto": "Ao conselho municipal criado em Olinda para administrar os engenhos confiscados pela Companhia."},
      {"letra": "E", "texto": "À academia científica dirigida por Willem Piso e Georg Marcgraf na ilha de Itamaracá."}
    ]'::jsonb,
  'A',
  'Kahal Zur Israel era a congregação judaica organizada no Recife neerlandês e se ligava à comunidade sefardita que ganhou maior visibilidade naquele contexto. Sua existência exemplifica a tolerância religiosa relativa do período, sem equivaler a liberdade religiosa irrestrita. Não era órgão militar da WIC nem Câmara municipal: associe-a à vida religiosa e comunitária judaica do Recife.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No contexto do domínio neerlandês em Pernambuco, a Kahal Zur Israel esteve relacionada'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q042 — Presença neerlandesa e governo de Maurício de Nassau — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '13742c1c-3dbd-429f-93aa-559bbcadaafd',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Sobre a atuação de Frans Post, Albert Eckhout, Georg Marcgraf e Willem Piso no Brasil neerlandês, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O patrocínio cultural restringiu-se à produção de propaganda militar e excluiu estudos sobre a natureza e a medicina."},
      {"letra": "B", "texto": "Os quatro atuaram principalmente como comandantes da Companhia das Índias Ocidentais e tiveram participação direta na ocupação dos engenhos do interior."},
      {"letra": "C", "texto": "A administração estimulou registros artísticos e investigações sobre paisagens, populações, flora, fauna e conhecimentos médicos, articulando produção cultural e científica ao período nassoviano."},
      {"letra": "D", "texto": "A atividade científica ficou a cargo de religiosos católicos e permaneceu desvinculada da administração neerlandesa."},
      {"letra": "E", "texto": "A produção de imagens e estudos naturais começou apenas depois da saída de Nassau, como reação ao endurecimento da política da Companhia das Índias Ocidentais."}
    ]'::jsonb,
  'C',
  'O governo de Nassau reuniu artistas e estudiosos que documentaram o território e sua população. Frans Post destacou-se pelas paisagens; Albert Eckhout, pelas representações de pessoas, plantas e frutos; Georg Marcgraf, pela história natural, cartografia e astronomia; Willem Piso, pela medicina e história natural. Esses registros uniam curiosidade científica, produção visual e interesses do empreendimento neerlandês.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a atuação de Frans Post, Albert Eckhout, Georg Marcgraf e Willem Piso no Brasil neerlandês, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q043 — Presença neerlandesa e governo de Maurício de Nassau — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '7475df7e-9d7e-45e6-b93f-7ba0756f7207',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Após a saída de Maurício de Nassau, em 1644, agravaram-se tensões em Pernambuco. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Companhia reduziu cobranças e afastou a questão financeira das tensões."},
      {"letra": "B", "texto": "Cobranças e dívidas somaram-se a tensões políticas e religiosas na crise que precedeu 1645."},
      {"letra": "C", "texto": "A crise decorreu quase só de conflitos religiosos; dívidas tiveram peso marginal."},
      {"letra": "D", "texto": "As dívidas, isoladamente, explicam a Insurreição Pernambucana."},
      {"letra": "E", "texto": "A resistência de 1645 resultou sobretudo de ordem direta da Coroa."}
    ]'::jsonb,
  'B',
  'A saída de Nassau, em 1644, marca uma mudança importante, mas não explica sozinha a Insurreição do ano seguinte. Depois de sua partida, ganharam peso a cobrança de dívidas, os conflitos com a WIC, as tensões políticas e os problemas religiosos que já vinham se acumulando. A revolta de 1645 nasceu dessa combinação. Reduzir o processo a um único acontecimento empobrece a causalidade histórica.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Após a saída de Maurício de Nassau, em 1644, agravaram-se tensões em Pernambuco. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q044 — Presença neerlandesa e governo de Maurício de Nassau — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '926a6c40-e3be-4d3f-a14d-343f3881bc46',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Sobre os fatores relacionados à Insurreição Pernambucana de 1645, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Insurreição resultou apenas da oposição religiosa ao calvinismo, sem participação de interesses econômicos ou políticos."},
      {"letra": "B", "texto": "O movimento de 1645 foi organizado pela Companhia das Índias Ocidentais para afastar antigos aliados portugueses e ampliar o controle sobre a produção açucareira."},
      {"letra": "C", "texto": "A Insurreição teve como objetivo imediato proclamar a independência política do Brasil em relação à Coroa portuguesa."},
      {"letra": "D", "texto": "A rebelião decorreu das dívidas dos senhores de engenho e terminou com a primeira Batalha dos Guararapes, em 1648."},
      {"letra": "E", "texto": "A ruptura de 1645 combinou tensões econômicas, políticas e religiosas e se voltou contra o domínio da Companhia das Índias Ocidentais."}
    ]'::jsonb,
  'E',
  'Em 1645, diferentes descontentamentos convergiram contra o domínio neerlandês: dívidas, pressões da Companhia das Índias Ocidentais, conflitos políticos e tensões religiosas. A Insurreição buscava derrubar o domínio da WIC e restaurar a autoridade portuguesa, não proclamar a independência do Brasil. As vitórias dos Guararapes, em 1648 e 1649, foram marcos militares importantes e enfraqueceram a posição neerlandesa, mas a ocupação do Recife só terminou com a capitulação de 1654.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre os fatores relacionados à Insurreição Pernambucana de 1645, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q045 — Presença neerlandesa e governo de Maurício de Nassau — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '509e7a74-408d-4848-a730-8ec92e2b1467',
  m.id,
  NULL,
  'Presença neerlandesa e governo de Maurício de Nassau',
  'Sobre a presença neerlandesa em Pernambuco, analise as assertivas a seguir.

I. A Companhia das Índias Ocidentais constituiu um instrumento da expansão comercial e militar neerlandesa no Atlântico.
II. Mauritsstad correspondeu à reconstrução integral de Olinda como sede exclusiva da administração nassoviana.
III. A tolerância religiosa do período foi relativa e não se confunde com liberdade de culto irrestrita nos moldes atuais.
IV. As tensões econômicas posteriores à saída de Nassau integraram, ao lado de outros fatores, o contexto que antecedeu a Insurreição Pernambucana.

Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I está correta."},
      {"letra": "B", "texto": "Apenas II e IV estão corretas."},
      {"letra": "C", "texto": "Apenas I e III estão corretas."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'D',
  'I, III e IV se confirmam. A Companhia das Índias Ocidentais era a principal estrutura econômica e militar da expansão neerlandesa; a tolerância religiosa existia, mas tinha limites; e as tensões agravadas após a saída de Nassau ajudaram a preparar a Insurreição. O item II desloca Mauritsstad para o lugar errado: o núcleo se desenvolveu sobretudo na ilha de Antônio Vaz, ligada ao Recife, e não como reconstrução de Olinda.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a presença neerlandesa em Pernambuco, analise as assertivas a seguir.

I. A Companhia das Índias Ocidentais constituiu um instrumento da expansão comercial e militar neerlandesa no Atlântico.
II. Mauritsstad correspondeu à reconstrução integral de Olinda como sede exclusiva da administração nassoviana.
III. A tolerância religiosa do período foi relativa e não se confunde com liberdade de culto irrestrita nos moldes atuais.
IV. As tensões econômicas posteriores à saída de Nassau integraram, ao lado de outros fatores, o contexto que antecedeu a Insurreição Pernambucana.

Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q046 — Quilombos e Palmares — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '15359a45-0b25-442c-bb43-5df242e3a756',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Quanto à formação e à organização de Palmares, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Palmares reuniu diferentes mocambos, mas todos permaneceram submetidos, desde a origem, a uma autoridade central fixa instalada em Macaco."},
      {"letra": "B", "texto": "Os mocambos palmarinos atuavam de forma isolada, sem articulações políticas, econômicas ou militares entre diferentes núcleos."},
      {"letra": "C", "texto": "Palmares era formado apenas por africanos recém-fugidos dos engenhos, sem pessoas nascidas no Brasil, indígenas ou outros grupos."},
      {"letra": "D", "texto": "A formação de Palmares ocorreu durante a ocupação neerlandesa, e o complexo se dissolveu com a restauração portuguesa de 1654."},
      {"letra": "E", "texto": "Palmares constituiu um complexo de mocambos articulados, com diferentes núcleos e formas de organização, e não uma comunidade homogênea reunida em um único assentamento."}
    ]'::jsonb,
  'E',
  'Palmares não era uma aldeia única, mas um conjunto de mocambos espalhados por uma área ampla e ligados por relações políticas, econômicas e militares. Macaco foi um de seus centros mais importantes, não o conjunto inteiro. A Serra da Barriga fica hoje em Alagoas, mas no século XVII essa área integrava o espaço colonial ligado à Capitania de Pernambuco. Outro cuidado: Palmares não reunia apenas africanos recém-fugidos; ali viveram africanos, seus descendentes nascidos no Brasil e pessoas conectadas a outros grupos da sociedade colonial.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto à formação e à organização de Palmares, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q047 — Quilombos e Palmares — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e5c48cc3-b16a-4297-bce7-f5e7713907a3',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Em 1678, Ganga Zumba e autoridades coloniais protagonizaram negociações que resultaram em condições de paz e no deslocamento de parte dos palmarinos para Cucaú. Sobre esse episódio, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "As negociações representaram uma tentativa de acomodação, associada à transferência de grupos para Cucaú, mas não encerraram a resistência palmarina."},
      {"letra": "B", "texto": "As condições negociadas determinaram a independência política de Palmares e foram reconhecidas formalmente pela Coroa portuguesa como tratado entre dois Estados soberanos."},
      {"letra": "C", "texto": "As condições de 1678 foram negociadas por Zumbi, que aceitou a transferência para Cucaú e assumiu a liderança dos grupos que a elas aderiram."},
      {"letra": "D", "texto": "As negociações ocorreram após a destruição de Macaco, em 1694, como condição para preservar a vida dos sobreviventes."},
      {"letra": "E", "texto": "As condições de 1678 aboliram a escravidão na Capitania de Pernambuco e determinaram a libertação geral dos africanos escravizados nos engenhos."}
    ]'::jsonb,
  'A',
  'Em 1678, Ganga Zumba aceitou negociar com as autoridades coloniais e parte dos palmarinos se deslocou para Cucaú. A decisão dividiu Palmares. Zumbi ficou ligado aos grupos que rejeitaram o acordo e mantiveram a resistência. A diferença entre os dois é política e estratégica: um seguiu o caminho da negociação; o outro, o da continuidade da luta.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em 1678, Ganga Zumba e autoridades coloniais protagonizaram negociações que resultaram em condições de paz e no deslocamento de parte dos palmarinos para Cucaú. Sobre esse episódio, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q048 — Quilombos e Palmares — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e790f91a-df1f-49fa-8b25-033c9988a79c',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Ganga Zumba e Zumbi assumiram posições distintas diante das condições negociadas em 1678. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Zumbi apoiou integralmente as condições negociadas e passou a comandar a comunidade transferida para Cucaú."},
      {"letra": "B", "texto": "Ganga Zumba rejeitou qualquer negociação, enquanto Zumbi teria aceitado as condições propostas pelas autoridades coloniais."},
      {"letra": "C", "texto": "A divergência entre ambos ocorreu somente depois de 1694, quando Macaco já havia sido destruído."},
      {"letra": "D", "texto": "Zumbi se associou à continuidade da resistência contra as condições negociadas, enquanto Ganga Zumba esteve ligado à negociação de 1678."},
      {"letra": "E", "texto": "A oposição entre Ganga Zumba e Zumbi resultou de diferenças religiosas, sem relação com os termos políticos da negociação."}
    ]'::jsonb,
  'D',
  'As negociações de 1678 colocaram Ganga Zumba e Zumbi em posições distintas. Ganga Zumba aceitou o acordo e se vinculou à experiência de Cucaú; Zumbi passou a simbolizar a resistência dos que recusaram essa saída. Não se trata apenas de rivalidade pessoal. E a queda de Macaco ainda estava distante: ocorreria em 1694.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Ganga Zumba e Zumbi assumiram posições distintas diante das condições negociadas em 1678. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q049 — Quilombos e Palmares — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0d34db4a-7468-4285-8eaf-3100454677de',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos relacionados a Palmares.',
  '[
      {"letra": "A", "texto": "Morte de Zumbi → negociação de 1678 ligada a Ganga Zumba → queda de Macaco."},
      {"letra": "B", "texto": "Negociação de 1678 ligada a Ganga Zumba → queda de Macaco → morte de Zumbi."},
      {"letra": "C", "texto": "Queda de Macaco → negociação de 1678 ligada a Ganga Zumba → morte de Zumbi."},
      {"letra": "D", "texto": "Negociação de 1678 ligada a Ganga Zumba → morte de Zumbi → queda de Macaco."},
      {"letra": "E", "texto": "Morte de Zumbi → queda de Macaco → negociação de 1678 ligada a Ganga Zumba."}
    ]'::jsonb,
  'B',
  'A ordem cronológica correta é: negociações de 1678 ligadas a Ganga Zumba, queda de Macaco em 1694 e morte de Zumbi em 1695. A diferença de um ano entre a destruição do principal núcleo palmarino e a morte de Zumbi é especialmente importante, pois a banca pode apresentar os dois acontecimentos como simultâneos. Zumbi conseguiu escapar após a ofensiva de 1694 e só foi localizado e morto em 20 de novembro de 1695. A cronologia ajuda a perceber que a queda de Macaco não significou captura imediata de todas as lideranças.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta a sequência cronológica correta de acontecimentos relacionados a Palmares.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q050 — Quilombos e Palmares — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '522c82ce-c124-4f1d-bcf8-f2c917c226aa',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Sobre Macaco e sua posição na história de Palmares, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Macaco foi o nome atribuído pelos neerlandeses ao conjunto completo de mocambos existentes em Pernambuco no século XVII."},
      {"letra": "B", "texto": "Macaco correspondia a uma fortificação portuguesa criada para impedir fugas de pessoas escravizadas dos engenhos da Zona da Mata."},
      {"letra": "C", "texto": "Macaco foi um núcleo formado somente após as negociações de 1678, quando os palmarinos foram deslocados para Cucaú."},
      {"letra": "D", "texto": "A destruição de Macaco ocorreu no mesmo momento da morte de Zumbi, encerrando todos os focos de resistência em 1694."},
      {"letra": "E", "texto": "Macaco foi um dos principais núcleos do complexo de Palmares, mas não deve ser confundido com a totalidade dos mocambos palmarinos."}
    ]'::jsonb,
  'E',
  'Macaco foi um dos principais núcleos de Palmares, não sinônimo de todo o complexo palmarino. Sua queda ocorreu em 1694; Zumbi escapou da ofensiva e foi morto em 1695. Não se deve ligar Macaco à WIC nem às negociações de Cucaú como se tivesse surgido apenas depois de 1678.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre Macaco e sua posição na história de Palmares, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q051 — Quilombos e Palmares — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b74de76a-3c00-4a22-b3e4-e54083ba5c00',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Domingos Jorge Velho aparece nas fontes e na historiografia associado à fase final da repressão contra Palmares. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi líder palmarino que sucedeu Ganga Zumba e organizou a resistência depois das negociações de 1678."},
      {"letra": "B", "texto": "Atuou como representante da Companhia das Índias Ocidentais e comandou tropas neerlandesas na ocupação de Macaco durante o governo de Nassau."},
      {"letra": "C", "texto": "Foi governador de Pernambuco responsável pela negociação de Cucaú com Zumbi."},
      {"letra": "D", "texto": "Liderou expedições paulistas empregadas pelas autoridades coloniais na ofensiva contra Palmares e participou do ataque decisivo a Macaco."},
      {"letra": "E", "texto": "Comandou o Quilombo do Catucá na primeira metade do século XIX e ficou conhecido pela designação Malunguinho."}
    ]'::jsonb,
  'D',
  'Domingos Jorge Velho era um sertanista paulista contratado para participar das campanhas coloniais contra Palmares. Suas tropas estiveram na ofensiva que levou à queda de Macaco, em 1694. Portanto, ele deve ser colocado do lado das forças repressoras, não entre as lideranças palmarinas. Para organizar os nomes: Ganga Zumba e Zumbi pertencem à história de Palmares; Domingos Jorge Velho, às forças que o atacaram; Malunguinho, ao Catucá do século XIX.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Domingos Jorge Velho aparece nas fontes e na historiografia associado à fase final da repressão contra Palmares. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q052 — Quilombos e Palmares — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '674e85a9-e1b9-479c-86c8-ed0ca390dde2',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'A respeito da resistência quilombola em Pernambuco e regiões historicamente vinculadas à capitania, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Os quilombos expressaram resistência ao cativeiro e à ordem escravista, sem que todos possam ser definidos como movimentos abolicionistas em sentido oitocentista."},
      {"letra": "B", "texto": "Os quilombos surgiram como movimentos militares voltados à separação territorial de Pernambuco da monarquia portuguesa."},
      {"letra": "C", "texto": "A fuga de pessoas escravizadas produzia sempre comunidades homogêneas, isoladas de qualquer relação econômica ou política com a sociedade colonial."},
      {"letra": "D", "texto": "A existência de quilombos deixou de ocorrer depois da destruição de Palmares, tornando-se fenômeno inexistente em Pernambuco no século XIX."},
      {"letra": "E", "texto": "Quilombo e aldeamento indígena eram instituições equivalentes criadas pela Coroa para organizar populações submetidas à administração colonial."}
    ]'::jsonb,
  'A',
  'Os quilombos foram formas variadas de resistência ao cativeiro e à sociedade escravista, sem que todos compartilhassem um programa político único ou um abolicionismo nos moldes do século XIX. Podiam manter trocas, alianças e conflitos com a sociedade ao redor, sem isolamento ou homogeneidade obrigatórios. A destruição de Palmares tampouco encerrou o fenômeno: outras experiências quilombolas surgiram em Pernambuco nos séculos seguintes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da resistência quilombola em Pernambuco e regiões historicamente vinculadas à capitania, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q053 — Quilombos e Palmares — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '652c7d4c-8664-451c-81b5-8a168cbc1cd8',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'O Quilombo do Catucá integra a história da resistência negra em Pernambuco, mas pertence a contexto distinto daquele de Palmares. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Catucá correspondeu ao nome adotado por Macaco depois da morte de Zumbi e permaneceu ativo no mesmo território até o século XIX."},
      {"letra": "B", "texto": "Catucá surgiu durante o governo de Maurício de Nassau e constituiu uma força auxiliar da Companhia das Índias Ocidentais contra os proprietários portugueses."},
      {"letra": "C", "texto": "A experiência de Catucá está vinculada à Guerra dos Mascates e desapareceu definitivamente com a elevação do Recife a vila."},
      {"letra": "D", "texto": "Catucá associa-se à primeira metade do século XIX e à resistência quilombola em áreas próximas ao Recife, com referências a Malunguinho."},
      {"letra": "E", "texto": "Catucá foi uma associação legal de libertos criada após a Abolição de 1888 para preservar a memória de Palmares."}
    ]'::jsonb,
  'D',
  'O Quilombo do Catucá pertence ao início do século XIX e às matas próximas do Recife, em área cortada por caminhos que ligavam a capital à Zona da Mata. Fontes e memória histórica associam o Catucá ao nome Malunguinho, embora essa designação possa aparecer ligada a mais de uma liderança e ganhar dimensão simbólica posterior. O essencial é separar os contextos: Catucá e Palmares não são o mesmo quilombo nem pertencem ao mesmo período.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Quilombo do Catucá integra a história da resistência negra em Pernambuco, mas pertence a contexto distinto daquele de Palmares. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q054 — Quilombos e Palmares — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd1e1d816-fc51-4fa1-a011-3d9bf6b44f12',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Palmares e Catucá pertencem a temporalidades distintas da resistência quilombola. A comparação entre essas experiências permite afirmar corretamente que',
  '[
      {"letra": "A", "texto": "Palmares e Catucá desenvolveram-se no século XVII e foram combatidos no mesmo ciclo de expedições contra quilombos da capitania."},
      {"letra": "B", "texto": "Palmares se destacou no século XVII, enquanto Catucá se associa à primeira metade do XIX, mostrando a continuidade histórica da resistência quilombola."},
      {"letra": "C", "texto": "Catucá antecedeu Palmares e teve Ganga Zumba como principal liderança durante sua fase de expansão territorial."},
      {"letra": "D", "texto": "As duas experiências reproduziram a mesma organização política e estabeleceram relações equivalentes com as autoridades coloniais."},
      {"letra": "E", "texto": "Catucá formou-se depois da Abolição como associação voltada à preservação da memória de Palmares e de Zumbi."}
    ]'::jsonb,
  'B',
  'Palmares e Catucá mostram a continuidade da resistência quilombola em Pernambuco, mas em tempos e circunstâncias diferentes. Palmares se destacou sobretudo no século XVII; Catucá, na primeira metade do XIX. A destruição de Palmares não encerrou a formação de quilombos, e a comparação só funciona quando essa diferença de contexto permanece clara.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Palmares e Catucá pertencem a temporalidades distintas da resistência quilombola. A comparação entre essas experiências permite afirmar corretamente que'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q055 — Quilombos e Palmares — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '270fb2d1-12b6-4238-9cc4-c3a8d61ff04f',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Sobre a interpretação histórica de Palmares, assinale a alternativa INCORRETA.',
  '[
      {"letra": "A", "texto": "A resistência palmarina deve ser compreendida no contexto da sociedade escravista e das fugas, conflitos e negociações que marcaram o período colonial."},
      {"letra": "B", "texto": "Palmares reuniu experiências sociais diversas e não deve ser apresentado como comunidade culturalmente uniforme e imutável."},
      {"letra": "C", "texto": "O episódio de 1678 evidencia que também existiram negociações entre lideranças palmarinas e autoridades coloniais."},
      {"letra": "D", "texto": "A memória posterior de Zumbi adquiriu significados políticos que não devem ser projetados automaticamente sobre todos os agentes do século XVII."},
      {"letra": "E", "texto": "Palmares pode ser definido, sem ressalvas, como uma república democrática moderna, com igualdade política plena e instituições equivalentes às democracias contemporâneas."}
    ]'::jsonb,
  'E',
  'Projetar sobre Palmares categorias políticas atuais leva a leituras enganosas. Não há base para descrevê-lo simplesmente como uma república democrática moderna, com igualdade política plena e instituições equivalentes às de hoje. Palmares deve ser entendido no mundo da escravidão colonial, como experiência complexa de resistência, organização social, conflito e negociação. Seus vários mocambos e mudanças de liderança também afastam a imagem de uma comunidade uniforme e imóvel.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a interpretação histórica de Palmares, assinale a alternativa INCORRETA.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q056 — Quilombos e Palmares — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ec308f01-05cd-4f95-97e1-092bed60cbcf',
  m.id,
  NULL,
  'Quilombos e Palmares',
  'Sobre Palmares e outras experiências de resistência quilombola relacionadas à história de Pernambuco, analise as assertivas a seguir.

I. Palmares compreendeu diferentes mocambos e não se limitou ao núcleo de Macaco.
II. As negociações de 1678 estiveram associadas a Ganga Zumba, enquanto Zumbi se vinculou à continuidade da resistência.
III. A queda de Macaco ocorreu em 1694, e a morte de Zumbi no ano seguinte.
IV. Catucá pertence a contexto posterior ao de Palmares e não deve ser tratado como simples continuação do mesmo agrupamento.

Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e IV estão corretas."},
      {"letra": "C", "texto": "I, II, III e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "E", "texto": "Apenas III está correta."}
    ]'::jsonb,
  'C',
  'Aqui não há item incorreto. Palmares reunia vários mocambos, e Macaco era um de seus principais núcleos; em 1678, Ganga Zumba seguiu a via da negociação enquanto Zumbi permaneceu ligado à resistência; Macaco caiu em 1694 e Zumbi morreu em 1695; Catucá pertence já ao século XIX. O conjunto testa, sobretudo, a capacidade de não misturar espaço, liderança e cronologia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre Palmares e outras experiências de resistência quilombola relacionadas à história de Pernambuco, analise as assertivas a seguir.

I. Palmares compreendeu diferentes mocambos e não se limitou ao núcleo de Macaco.
II. As negociações de 1678 estiveram associadas a Ganga Zumba, enquanto Zumbi se vinculou à continuidade da resistência.
III. A queda de Macaco ocorreu em 1694, e a morte de Zumbi no ano seguinte.
IV. Catucá pertence a contexto posterior ao de Palmares e não deve ser tratado como simples continuação do mesmo agrupamento.

Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q057 — Insurreição Pernambucana — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '52daddcb-54bc-403b-9735-0b7273ed676a',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Quanto às causas da Insurreição Pernambucana, iniciada em 1645, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O movimento resultou apenas de conflitos religiosos."},
      {"letra": "B", "texto": "Cobranças, dívidas e tensões políticas e religiosas combinaram-se na oposição ao domínio neerlandês."},
      {"letra": "C", "texto": "Buscou romper simultaneamente com a Companhia das Índias Ocidentais e com a Coroa portuguesa."},
      {"letra": "D", "texto": "Foi promovido pela própria Companhia para substituir proprietários endividados."},
      {"letra": "E", "texto": "Começou somente depois da segunda Batalha dos Guararapes."}
    ]'::jsonb,
  'B',
  'A Insurreição de 1645 amadureceu em meio a tensões econômicas, políticas e religiosas. A saída de Nassau, no ano anterior, alterou a conjuntura, mas não criou sozinha a rebelião. Cobranças, dívidas, oposição à Companhia das Índias Ocidentais e conflitos religiosos já se acumulavam. O objetivo dos insurgentes era expulsar os neerlandeses e restaurar a autoridade portuguesa, e não romper com Portugal.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto às causas da Insurreição Pernambucana, iniciada em 1645, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q058 — Insurreição Pernambucana — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '89464705-a913-4367-96c8-3588c6b0fc77',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'João Fernandes Vieira figura entre as principais lideranças da Insurreição Pernambucana. A respeito de sua atuação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi dirigente da Companhia das Índias Ocidentais responsável pela política de crédito implantada durante o governo de Nassau."},
      {"letra": "B", "texto": "Liderou contingentes indígenas potiguaras aliados aos portugueses e morreu antes da segunda Batalha dos Guararapes."},
      {"letra": "C", "texto": "Comandou tropas negras organizadas na luta contra os neerlandeses e ficou associado ao título de governador dos pretos."},
      {"letra": "D", "texto": "Atuou como representante diplomático das Províncias Unidas na negociação do Tratado de Haia de 1661."},
      {"letra": "E", "texto": "Senhor de engenho e liderança da resistência ao domínio neerlandês, participou da articulação do movimento iniciado em 1645 e das campanhas que se seguiram."}
    ]'::jsonb,
  'E',
  'João Fernandes Vieira era senhor de engenho e uma das figuras centrais na articulação da Insurreição Pernambucana de 1645. Sua importância aparece tanto na mobilização política quanto na atuação militar contra o domínio neerlandês. Para organizar as chefias sem projetar um nacionalismo posterior sobre o século XVII, associe Vieira e André Vidal de Negreiros ao comando do campo restaurador; Henrique Dias, aos contingentes negros; e Filipe Camarão, aos contingentes indígenas. Essas associações indicam funções predominantes, não exércitos socialmente isolados entre si.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'João Fernandes Vieira figura entre as principais lideranças da Insurreição Pernambucana. A respeito de sua atuação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q059 — Insurreição Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e9682a2e-8019-415f-aade-0499a5df96a7',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'No quadro das lideranças militares da Insurreição Pernambucana, André Vidal de Negreiros esteve associado',
  '[
      {"letra": "A", "texto": "às campanhas de restauração portuguesa contra os neerlandeses, inclusive às operações relacionadas às batalhas dos Guararapes."},
      {"letra": "B", "texto": "à administração civil de Mauritsstad e à execução das reformas urbanas promovidas por Nassau."},
      {"letra": "C", "texto": "à liderança da comunidade judaica do Recife e à organização da Kahal Zur Israel."},
      {"letra": "D", "texto": "ao comando das expedições paulistas empregadas na destruição de Palmares, no final do século XVII."},
      {"letra": "E", "texto": "às negociações de 1678 que levaram à transferência de grupos palmarinos para Cucaú."}
    ]'::jsonb,
  'A',
  'André Vidal de Negreiros foi uma das grandes chefias militares do campo restaurador e participou do ciclo de operações dos Guararapes. Ele e João Fernandes Vieira aparecem entre as lideranças políticas e militares da Insurreição; Henrique Dias e Filipe Camarão são associados, respectivamente, a contingentes negros e indígenas. Essa organização ajuda na prova sem transformar as forças de 1645-1654 em um exército nacional brasileiro já constituído. Nas campanhas finais contra Palmares, o nome mais característico é outro: Domingos Jorge Velho.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No quadro das lideranças militares da Insurreição Pernambucana, André Vidal de Negreiros esteve associado'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q060 — Insurreição Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'cb373b70-e0d1-4dec-bdcc-8999294de8b6',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Qual alternativa descreve corretamente a participação de Henrique Dias nas lutas contra o domínio neerlandês?',
  '[
      {"letra": "A", "texto": "Henrique Dias exerceu a chefia política da Companhia das Índias Ocidentais depois da saída de Nassau e negociou a capitulação de 1654."},
      {"letra": "B", "texto": "Sua atuação esteve ligada principalmente à cavalaria indígena potiguara, que ele comandou ao lado de Filipe Camarão."},
      {"letra": "C", "texto": "Henrique Dias liderou contingentes formados por combatentes negros e participou das campanhas contra as forças neerlandesas."},
      {"letra": "D", "texto": "Foi artista ligado à corte de Nassau, responsável por registros pictóricos das batalhas da Insurreição."},
      {"letra": "E", "texto": "Atuou como presidente da Câmara de Olinda e dirigiu a autonomia municipal do Recife durante a Guerra dos Mascates."}
    ]'::jsonb,
  'C',
  'Henrique Dias ficou associado ao comando de tropas formadas por homens negros livres, libertos e outros combatentes mobilizados nas guerras contra os neerlandeses. Essa é a relação personagem-grupo que a banca costuma cobrar. Não o confunda com Filipe Camarão, liderança indígena potiguara, nem com João Fernandes Vieira e André Vidal de Negreiros, que ocupam outros lugares na direção restauradora. A diversidade das chefias não apagava as diferenças sociais e jurídicas existentes entre esses grupos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Qual alternativa descreve corretamente a participação de Henrique Dias nas lutas contra o domínio neerlandês?'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q061 — Insurreição Pernambucana — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd26ac53b-2ce0-475c-b6d3-2db42688c8d6',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Filipe Camarão participou das lutas contra os neerlandeses. Assinale a alternativa correta sobre sua atuação.',
  '[
      {"letra": "A", "texto": "Liderança indígena potiguara, Camarão apoiou os neerlandeses até 1645 e só então passou ao lado português."},
      {"letra": "B", "texto": "Comandou os contingentes negros das forças restauradoras e ficou conhecido como governador dos pretos."},
      {"letra": "C", "texto": "Participou das duas batalhas dos Guararapes e permaneceu em combate até a capitulação neerlandesa de 1654."},
      {"letra": "D", "texto": "Atuou principalmente como articulador dos senhores de engenho e não exerceu liderança sobre contingentes indígenas."},
      {"letra": "E", "texto": "Liderança indígena potiguara aliada aos portugueses, Camarão morreu em 1648 e não participou da segunda Batalha dos Guararapes, em 1649."}
    ]'::jsonb,
  'E',
  'Filipe Camarão, ou Antônio Filipe Camarão, foi uma liderança indígena potiguara aliada aos portugueses nas guerras contra os neerlandeses. Lutou na primeira Batalha dos Guararapes, em abril de 1648, e morreu em agosto daquele ano; por isso não participou da segunda, em fevereiro de 1649. A associação útil é Camarão aos contingentes indígenas e Henrique Dias aos contingentes negros, ambos inseridos numa frente restauradora mais ampla.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Filipe Camarão participou das lutas contra os neerlandeses. Assinale a alternativa correta sobre sua atuação.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q062 — Insurreição Pernambucana — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '38aec94c-fe57-4716-9a30-7f12213b74e1',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'A Batalha do Monte das Tabocas integra a fase inicial da Insurreição Pernambucana. Sobre esse episódio, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A batalha, travada em 1645, constituiu importante vitória das forças insurgentes e antecedeu Tejucupapo e as duas batalhas dos Guararapes."},
      {"letra": "B", "texto": "Ocorreu em 1654, depois da capitulação neerlandesa, e teve como objetivo impedir o cumprimento do acordo de rendição."},
      {"letra": "C", "texto": "Foi o nome originalmente atribuído à primeira Batalha dos Guararapes, ocorrida em 1648 nas proximidades do Recife."},
      {"letra": "D", "texto": "Marcou o encerramento diplomático da guerra e foi seguida imediatamente pela assinatura do Tratado de Haia."},
      {"letra": "E", "texto": "Desenvolveu-se no interior de Alagoas durante a Cabanada, sem relação com a luta contra a Companhia das Índias Ocidentais."}
    ]'::jsonb,
  'A',
  'Monte das Tabocas, em 1645, pertence à fase inicial da Insurreição e foi uma vitória importante das forças insurgentes. A ordem dos principais marcos ajuda: Tabocas em 1645, Tejucupapo em 1646, Guararapes em 1648 e 1649, capitulação neerlandesa em 1654 e Tratado de Haia em 1661. Misturar esses momentos é uma das formas mais comuns de distorcer o processo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Batalha do Monte das Tabocas integra a fase inicial da Insurreição Pernambucana. Sobre esse episódio, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q063 — Insurreição Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'ef45508d-354c-4627-a34b-8aef30ec0861',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Em 1646, o episódio de Tejucupapo passou a integrar a memória da resistência ao domínio neerlandês em Pernambuco. Sobre esse acontecimento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Tejucupapo foi a denominação dada à segunda Batalha dos Guararapes, travada após a morte de Filipe Camarão."},
      {"letra": "B", "texto": "O episódio correspondeu à rendição formal da Companhia das Índias Ocidentais e à entrega das fortificações do Recife às forças portuguesas."},
      {"letra": "C", "texto": "A defesa local ocorreu durante a Guerra dos Mascates e opôs moradores de Goiana aos comerciantes do Recife."},
      {"letra": "D", "texto": "Em Tejucupapo, mulheres da comunidade tiveram participação destacada na resistência a um ataque neerlandês anterior aos Guararapes."},
      {"letra": "E", "texto": "Tejucupapo foi um mocambo subordinado a Palmares destruído pelas tropas de Domingos Jorge Velho."}
    ]'::jsonb,
  'D',
  'Tejucupapo, hoje distrito de Goiana, foi cenário, em 1646, de resistência local a um ataque neerlandês, com destaque memorial para a participação das chamadas Heroínas de Tejucupapo. O episódio integra a Insurreição entre Monte das Tabocas (1645) e Guararapes (1648-1649), mas possui identidade própria: não é outra denominação para Guararapes nem se relaciona à Guerra dos Mascates ou a Palmares.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Em 1646, o episódio de Tejucupapo passou a integrar a memória da resistência ao domínio neerlandês em Pernambuco. Sobre esse acontecimento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q064 — Insurreição Pernambucana — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'db9c0051-4e22-431a-b21a-c7fb16ab18c5',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'As batalhas dos Guararapes constituíram marcos militares da Insurreição Pernambucana. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A primeira ocorreu em 1645 e a segunda em 1646, encerrando a ocupação neerlandesa antes da saída de Nassau."},
      {"letra": "B", "texto": "As duas batalhas ocorreram em 1654 e foram seguidas, no mesmo dia, pela assinatura da capitulação da Campina do Taborda."},
      {"letra": "C", "texto": "Guararapes teve batalhas em 19 de abril de 1648 e 19 de fevereiro de 1649, sem encerrar de imediato o domínio neerlandês."},
      {"letra": "D", "texto": "A primeira batalha ocorreu depois da capitulação de 1654 e teve por objetivo impedir o retorno das tropas da Companhia das Índias Ocidentais ao Recife."},
      {"letra": "E", "texto": "As batalhas de 1648 e 1649 opuseram tropas portuguesas e espanholas, sem participação de forças locais de Pernambuco."}
    ]'::jsonb,
  'C',
  'As duas batalhas dos Guararapes ocorreram em 19 de abril de 1648 e 19 de fevereiro de 1649. Foram vitórias decisivas das forças restauradoras e enfraqueceram a posição neerlandesa, mas não encerraram a guerra imediatamente. O domínio neerlandês no Recife somente terminou com a capitulação de 1654. Essa distância temporal é a principal lição: Guararapes é um marco militar central da Insurreição, não o ato formal de expulsão definitiva. Lembre que Nassau já havia deixado Pernambuco em 1644, quatro anos antes da primeira batalha, o que impede atribuir-lhe comando nesses combates.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'As batalhas dos Guararapes constituíram marcos militares da Insurreição Pernambucana. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q065 — Insurreição Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '543bc9b5-befb-40b7-8f24-500d63020702',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'A Insurreição reuniu grupos distintos, e Guararapes ganhou forte presença na memória posterior do conflito. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A presença indígena e negra prova que já existia um Exército Brasileiro autônomo em 1648."},
      {"letra": "B", "texto": "A composição das tropas transformou a Insurreição em guerra de independência contra Portugal."},
      {"letra": "C", "texto": "A heterogeneidade das tropas eliminou diferenças sociais e jurídicas durante o conflito."},
      {"letra": "D", "texto": "As forças restauradoras foram plurais, e Guararapes ganhou posteriormente sentidos nacionais e militares."},
      {"letra": "E", "texto": "A memória de Guararapes foi formalizada no século XVII por um Exército Brasileiro já autônomo."}
    ]'::jsonb,
  'D',
  'João Fernandes Vieira, André Vidal de Negreiros, Henrique Dias e Filipe Camarão ficaram ligados à luta contra os neerlandeses, cada um com papel próprio. Muito depois, as batalhas dos Guararapes passaram a ser lembradas como símbolo da formação do Exército Brasileiro e da própria nacionalidade. É preciso separar o acontecimento de sua memória posterior. Em 1648 e 1649 existiam forças coloniais da monarquia portuguesa; a ideia de Guararapes como nascimento do Exército é uma construção comemorativa feita séculos depois.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Insurreição reuniu grupos distintos, e Guararapes ganhou forte presença na memória posterior do conflito. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q066 — Insurreição Pernambucana — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '46457d3c-678d-4190-b8d0-92a94fa06d31',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Campina do Taborda (1654) e Tratado de Haia (1661) marcaram etapas distintas do fim do conflito luso-neerlandês. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O Tratado de Haia precedeu a capitulação e autorizou a invasão de 1630."},
      {"letra": "B", "texto": "A capitulação de 1654 encerrou definitivamente a disputa diplomática."},
      {"letra": "C", "texto": "A capitulação ocorreu em 1644, e o Tratado de Haia durante Guararapes."},
      {"letra": "D", "texto": "O Tratado de Haia devolveu Pernambuco à Companhia das Índias Ocidentais."},
      {"letra": "E", "texto": "A capitulação encerrou a ocupação militar em 1654; Haia integrou a solução diplomática em 1661."}
    ]'::jsonb,
  'E',
  'A capitulação da Campina do Taborda, em 1654, encerrou a ocupação militar neerlandesa em Pernambuco e levou à entrega do Recife. Mas a disputa entre Portugal e as Províncias Unidas ainda precisava ser resolvida no plano diplomático. Isso só foi consolidado pelo Tratado de Haia, em 1661. Em resumo: 1654 é o fim militar da ocupação em Pernambuco; 1661 é o acerto diplomático que reconhece essa nova situação.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Campina do Taborda (1654) e Tratado de Haia (1661) marcaram etapas distintas do fim do conflito luso-neerlandês. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q067 — Insurreição Pernambucana — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'eeea2a5c-c4c2-45dd-af6e-4aea08a9d269',
  m.id,
  NULL,
  'Insurreição Pernambucana',
  'Sobre a Insurreição Pernambucana e seus principais marcos, analise as assertivas a seguir.

I. A Batalha do Monte das Tabocas, em 1645, antecedeu o episódio de Tejucupapo e as batalhas dos Guararapes.
II. Henrique Dias e Filipe Camarão estão associados, respectivamente, à liderança de contingentes negros e indígenas nas lutas contra os neerlandeses.
III. A capitulação de 1654 e o Tratado de Haia de 1661 correspondem ao mesmo ato jurídico, firmado na mesma ocasião.
IV. O movimento de 1645 voltou-se contra o domínio da Companhia das Índias Ocidentais e vinculou-se à restauração da autoridade portuguesa, não à proclamação de uma independência brasileira.

Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e III estão corretas."},
      {"letra": "B", "texto": "Apenas II e III estão corretas."},
      {"letra": "C", "texto": "Apenas I e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, II e IV estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'D',
  'I, II e IV estão corretos. Monte das Tabocas antecede Tejucupapo e Guararapes; Henrique Dias e Filipe Camarão se ligam, respectivamente, a contingentes negros e indígenas; e a Insurreição pretendia derrubar o domínio da WIC e restaurar a autoridade portuguesa. O item III funde dois momentos distintos: 1654 encerra a ocupação militar, enquanto 1661 fecha a questão diplomática com o Tratado de Haia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Insurreição Pernambucana e seus principais marcos, analise as assertivas a seguir.

I. A Batalha do Monte das Tabocas, em 1645, antecedeu o episódio de Tejucupapo e as batalhas dos Guararapes.
II. Henrique Dias e Filipe Camarão estão associados, respectivamente, à liderança de contingentes negros e indígenas nas lutas contra os neerlandeses.
III. A capitulação de 1654 e o Tratado de Haia de 1661 correspondem ao mesmo ato jurídico, firmado na mesma ocasião.
IV. O movimento de 1645 voltou-se contra o domínio da Companhia das Índias Ocidentais e vinculou-se à restauração da autoridade portuguesa, não à proclamação de uma independência brasileira.

Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q068 — Guerra dos Mascates — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '22e8f5c3-28ce-4627-b2b7-20a6c9f43114',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Quanto às causas da Guerra dos Mascates, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A prosperidade açucareira de Olinda eliminou sua dependência de crédito e tornou irrelevante o crescimento mercantil do Recife."},
      {"letra": "B", "texto": "O conflito nasceu da tentativa dos comerciantes recifenses de extinguir a produção de açúcar e substituir os engenhos por atividades urbanas."},
      {"letra": "C", "texto": "O endividamento de setores da elite açucareira, a ascensão econômica dos comerciantes do Recife e a disputa pelo controle político local contribuíram conjuntamente para o conflito."},
      {"letra": "D", "texto": "A rivalidade surgiu somente após a Independência do Brasil, quando Recife passou a disputar com Olinda a condição de capital provincial."},
      {"letra": "E", "texto": "A guerra decorreu principalmente da oposição entre católicos de Olinda e calvinistas que permaneciam no Recife após 1654."}
    ]'::jsonb,
  'C',
  'Crédito, endividamento, prestígio social e poder municipal se cruzam na Guerra dos Mascates. Parte da elite açucareira de Olinda enfrentava dificuldades financeiras e dependia de comerciantes do Recife, ao mesmo tempo em que esses negociantes enriqueciam e ganhavam influência. A busca recifense por autonomia transformou essa tensão econômica em disputa política. Ler o conflito apenas como choque religioso ou como oposição nacional entre brasileiros e portugueses esconde a dinâmica colonial concreta.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto às causas da Guerra dos Mascates, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q069 — Guerra dos Mascates — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '64174375-64b6-47bb-ac70-5f01dbf840e1',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'A denominação "mascates", empregada no contexto do conflito de 1710-1711, relacionava-se principalmente',
  '[
      {"letra": "A", "texto": "aos soldados enviados pela Coroa para reprimir os senhores de engenho de Pernambuco."},
      {"letra": "B", "texto": "aos comerciantes, em grande parte portugueses, estabelecidos no Recife e designados de forma depreciativa por seus adversários."},
      {"letra": "C", "texto": "aos trabalhadores livres responsáveis pelo transporte de açúcar entre os engenhos e o porto do Recife."},
      {"letra": "D", "texto": "aos integrantes das ordens religiosas que defendiam a autonomia política de Olinda."},
      {"letra": "E", "texto": "aos proprietários rurais de Olinda que abandonaram a produção açucareira e passaram a atuar no comércio ambulante."}
    ]'::jsonb,
  'B',
  '''Mascates'' era designação depreciativa aplicada sobretudo aos comerciantes do Recife, muitos deles portugueses. O termo não autoriza transformar a guerra numa oposição nacional entre ''brasileiros'' e ''portugueses''. O conflito envolveu ascensão mercantil do Recife, crédito, prestígio social e autonomia municipal; origem geográfica e interesse político não coincidiam automaticamente.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A denominação "mascates", empregada no contexto do conflito de 1710-1711, relacionava-se principalmente'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q070 — Guerra dos Mascates — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f9429a1e-59b9-4eee-a93b-42e1f4ad2458',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'A elevação do Recife à condição de vila, determinada pela Coroa no início do século XVIII, foi decisiva para a escalada das tensões com Olinda. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A medida extinguiu a Câmara de Olinda e transferiu imediatamente ao Recife a condição de capital de toda a América portuguesa."},
      {"letra": "B", "texto": "A autonomia foi concedida pelos próprios senhores de engenho olindenses como forma de reduzir as dívidas que mantinham com os comerciantes."},
      {"letra": "C", "texto": "A autonomia deu ao Recife estrutura municipal própria e reduziu sua subordinação político-administrativa a Olinda, atingindo interesses locais."},
      {"letra": "D", "texto": "A criação da vila ocorreu apenas depois da guerra, como punição aplicada pela Coroa aos participantes do conflito."},
      {"letra": "E", "texto": "A elevação transformou o Recife em território independente da monarquia portuguesa e autorizou a criação de legislação soberana."}
    ]'::jsonb,
  'C',
  'Em 19 de novembro de 1709, a Coroa autorizou a elevação do Recife a vila. Câmara, pelourinho e governo municipal próprios ameaçavam o predomínio político de Olinda e tornavam visível a nova autonomia local. Quando essas estruturas foram instaladas em 1710, a tensão acumulada explodiu em conflito. A autonomia municipal foi um estopim central, mas atuou junto a fatores anteriores, como crédito, endividamento, prestígio social e ascensão mercantil do Recife. Nada disso significava capitalidade ou independência.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A elevação do Recife à condição de vila, determinada pela Coroa no início do século XVIII, foi decisiva para a escalada das tensões com Olinda. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q071 — Guerra dos Mascates — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'e959e405-32b2-4827-8368-d3e5323703d7',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'No processo de instalação da nova vila do Recife, a Câmara e o pelourinho assumiram significado político particular. Sobre esses elementos, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Funcionavam como símbolos e instrumentos da autonomia municipal, razão pela qual sua instalação foi diretamente atingida pela reação olindense."},
      {"letra": "B", "texto": "Representavam instituições militares criadas para organizar a defesa do litoral contra uma nova invasão neerlandesa."},
      {"letra": "C", "texto": "Foram construídos pelos olindenses para demonstrar a continuidade da submissão administrativa do Recife à sua Câmara."},
      {"letra": "D", "texto": "Correspondem às primeiras instituições republicanas de Pernambuco, desvinculadas da autoridade do rei de Portugal."},
      {"letra": "E", "texto": "Sua implantação ocorreu somente em 1823, quando o Recife foi elevado à categoria de cidade."}
    ]'::jsonb,
  'A',
  'Câmara e pelourinho eram sinais concretos de autonomia municipal. Depois da Carta Régia de 1709, a instalação do pelourinho no Recife, em fevereiro de 1710, tornou visível a nova condição de vila e acabou se tornando alvo da reação olindense. A elevação a cidade pertence a outro momento, em 1823.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'No processo de instalação da nova vila do Recife, a Câmara e o pelourinho assumiram significado político particular. Sobre esses elementos, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q072 — Guerra dos Mascates — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '8a721242-e57e-4b1f-8817-6af7162e5dc2',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Na Guerra dos Mascates, a oposição entre a chamada "nobreza da terra" e os comerciantes do Recife assumiu dimensão política e econômica. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Os dois grupos possuíam interesses econômicos e políticos idênticos, e a guerra resultou apenas de uma divergência religiosa passageira."},
      {"letra": "B", "texto": "\"Nobreza da terra\" designava funcionários régios portugueses recém-chegados, enquanto os mascates eram senhores de engenho nascidos em Pernambuco."},
      {"letra": "C", "texto": "A oposição envolveu disputas de prestígio, crédito e poder local entre a elite agrária de Olinda e grupos mercantis fortalecidos no Recife."},
      {"letra": "D", "texto": "A expressão indicava uma divisão jurídica entre pessoas livres de Olinda e população escravizada do Recife."},
      {"letra": "E", "texto": "A oposição correspondia a dois exércitos nacionais, um brasileiro e outro português, já separados politicamente no início do século XVIII."}
    ]'::jsonb,
  'C',
  'A chamada ''nobreza da terra'' reunia sobretudo famílias ligadas aos engenhos, à propriedade rural e ao poder político de Olinda. No Recife, comerciantes enriqueciam com porto, crédito e comércio. A Guerra dos Mascates ganhou força quando essa ascensão mercantil se encontrou com a disputa pela autonomia municipal. É mais preciso vê-la como conflito de poder dentro da sociedade colonial do que como simples luta entre ''brasileiros'' e ''portugueses''.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Na Guerra dos Mascates, a oposição entre a chamada "nobreza da terra" e os comerciantes do Recife assumiu dimensão política e econômica. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q073 — Guerra dos Mascates — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'dcb6083f-51a1-41f4-9a75-02519bca57cf',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Durante a fase inicial do conflito, em 1710, forças vinculadas a Olinda avançaram sobre o Recife. A respeito desse episódio, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A ofensiva foi conduzida pelos comerciantes recifenses com o objetivo de destruir a Câmara de Olinda e anexar seu território."},
      {"letra": "B", "texto": "A invasão encerrou definitivamente a guerra, sem reação posterior do Recife ou intervenção das autoridades régias."},
      {"letra": "C", "texto": "Os olindenses preservaram os símbolos da nova vila e limitaram sua ação à cobrança judicial das dívidas comerciais."},
      {"letra": "D", "texto": "O movimento tinha como objetivo central restaurar o domínio neerlandês e devolver a administração do Recife à Companhia das Índias Ocidentais."},
      {"letra": "E", "texto": "Os olindenses atacaram símbolos da autonomia recifense, como o pelourinho, e a crise levou Castro Caldas a retirar-se para a Bahia."}
    ]'::jsonb,
  'E',
  'Em 1710, a reação de Olinda se voltou contra a autonomia recém-conquistada pelo Recife. Câmara e pelourinho mostravam que a nova vila passava a dispor de governo próprio na esfera municipal, reduzindo sua subordinação administrativa a Olinda; por isso esses símbolos foram atacados. Isso não equivalia a soberania política nem a separação da monarquia portuguesa. O governador Sebastião de Castro Caldas, visto pelos olindenses como próximo dos interesses recifenses, deixou a capitania e seguiu para a Bahia.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Durante a fase inicial do conflito, em 1710, forças vinculadas a Olinda avançaram sobre o Recife. A respeito desse episódio, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q074 — Guerra dos Mascates — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '63673b6f-4a81-42c1-a7df-6f8c7a2ee00d',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Bernardo Vieira de Melo aparece entre os personagens associados à Guerra dos Mascates. Sobre sua posição no conflito, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Atuou como comerciante recifense e principal defensor da criação de uma Câmara autônoma no Recife."},
      {"letra": "B", "texto": "Esteve ligado às forças olindenses que reagiram à autonomia do Recife e participou da mobilização contra o grupo mercantil recifense."},
      {"letra": "C", "texto": "Governou Pernambuco em nome das Províncias Unidas e tentou restaurar a administração da Companhia das Índias Ocidentais."},
      {"letra": "D", "texto": "Liderou contingentes indígenas na Insurreição Pernambucana e morreu na primeira Batalha dos Guararapes."},
      {"letra": "E", "texto": "Foi enviado pela Coroa apenas em 1711 para assumir o governo e reprimir indistintamente os dois lados do conflito."}
    ]'::jsonb,
  'B',
  'Bernardo Vieira de Melo deve ser situado no campo olindense da Guerra dos Mascates, ligado à reação contra o fortalecimento político do Recife. A tradição historiográfica atribui a ele, em novembro de 1710, a defesa de uma república aristocrática, mas esse episódio é discutido pelas fontes. Para não transformar controvérsia em certeza, guarde o que é seguro: Bernardo Vieira de Melo estava ligado à elite e à Câmara de Olinda, não ao grupo dos comerciantes mascates nem ao governo régio.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Bernardo Vieira de Melo aparece entre os personagens associados à Guerra dos Mascates. Sobre sua posição no conflito, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q075 — Guerra dos Mascates — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '422f2bac-42a5-4ec6-b5f4-7f090b42c086',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Depois da ofensiva olindense de 1710, a Guerra dos Mascates prosseguiu. Assinale a alternativa correta sobre o desenvolvimento posterior do conflito.',
  '[
      {"letra": "A", "texto": "Em 1711, Olinda e Recife formaram uma aliança militar para proclamar a independência de Pernambuco em relação a Portugal."},
      {"letra": "B", "texto": "Os comerciantes do Recife abandonaram a vila definitivamente, permitindo que Olinda restaurasse sem resistência a antiga subordinação municipal."},
      {"letra": "C", "texto": "O conflito foi solucionado pela reocupação neerlandesa do Recife, que permaneceu sob domínio da Companhia das Índias Ocidentais até meados do século XVIII."},
      {"letra": "D", "texto": "Houve reação dos grupos recifenses e novos episódios de violência, até que a intervenção régia e a reorganização do governo contribuíram para a pacificação da capitania."},
      {"letra": "E", "texto": "A guerra terminou pela assinatura do Tratado de Haia, em 1661, que fixou os limites políticos entre Olinda e Recife."}
    ]'::jsonb,
  'D',
  'A ocupação olindense do Recife em 1710 foi apenas uma fase da Guerra dos Mascates. Em 1711, grupos recifenses reagiram, a violência prosseguiu e a Coroa interveio para reorganizar o governo da capitania e pacificar o conflito. A autonomia municipal do Recife não foi anulada. Esse encadeamento impede duas confusões comuns: tratar a ofensiva de 1710 como desfecho da guerra ou relacionar o episódio ao retorno neerlandês e ao Tratado de Haia, acontecimentos de outro contexto.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Depois da ofensiva olindense de 1710, a Guerra dos Mascates prosseguiu. Assinale a alternativa correta sobre o desenvolvimento posterior do conflito.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q076 — Guerra dos Mascates — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0ec54d1d-41a5-44e9-96de-c848390ab4a7',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Quanto ao significado político da Guerra dos Mascates, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O conflito ocorreu no interior da monarquia portuguesa, envolvendo disputa local e contestação administrativa, sem constituir guerra de independência do Brasil."},
      {"letra": "B", "texto": "O confronto levou olindenses e recifenses a defenderem, em comum, a ruptura com D. João V e a criação de uma república autônoma."},
      {"letra": "C", "texto": "A vitória do Recife resultou em independência política reconhecida por Portugal em tratado internacional firmado em 1711."},
      {"letra": "D", "texto": "A Guerra dos Mascates retomou a Insurreição Pernambucana, com os mesmos adversários e o objetivo de expulsar novamente a Companhia das Índias Ocidentais."},
      {"letra": "E", "texto": "O movimento suspendeu por vários anos a autoridade régia em Pernambuco e manteve governo local autônomo até 1817."}
    ]'::jsonb,
  'A',
  'A Guerra dos Mascates aconteceu dentro da monarquia portuguesa. O conflito girava em torno de crédito, prestígio social, autonomia municipal e disputa pelo poder entre Olinda e Recife. Mesmo que algumas propostas atribuídas a personagens da época tenham sido mais radicais, o movimento como um todo não foi uma guerra de independência. A própria intervenção da Coroa foi decisiva para encerrar a crise. O cuidado histórico é não transformar uma disputa colonial de poder local em nacionalismo antecipado.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto ao significado político da Guerra dos Mascates, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q077 — Guerra dos Mascates — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '49901127-e1b6-45ad-bf9e-34f1522d2d56',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Assinale a alternativa que apresenta a sequência cronológica correta dos acontecimentos relacionados à Guerra dos Mascates.',
  '[
      {"letra": "A", "texto": "Reação armada olindense → elevação do Recife a vila → criação da Câmara recifense → pacificação régia."},
      {"letra": "B", "texto": "Pacificação régia → criação da vila do Recife → ofensiva recifense → reação olindense."},
      {"letra": "C", "texto": "Autonomia régia do Recife → instalação municipal → reação olindense em 1710 → contraofensiva e intervenção régia em 1711."},
      {"letra": "D", "texto": "Tratado de Haia → elevação do Recife a vila → Guerra dos Mascates → expulsão dos neerlandeses."},
      {"letra": "E", "texto": "Elevação do Recife a cidade → Revolução de 1817 → Guerra dos Mascates → transferência da capital para Olinda."}
    ]'::jsonb,
  'C',
  'A cronologia deixa o mecanismo do conflito claro. Em 1709, a Coroa autorizou a autonomia do Recife. No ano seguinte vieram a instalação da vila, da Câmara e do pelourinho e, em seguida, a reação armada de Olinda. Em 1711 ocorreram a resposta recifense e a intervenção régia. A autonomia, portanto, antecede a guerra e funciona como um de seus principais estopins.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Assinale a alternativa que apresenta a sequência cronológica correta dos acontecimentos relacionados à Guerra dos Mascates.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q078 — Guerra dos Mascates — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '200e6c9e-3e14-4b4a-8d10-463cfeaa0a16',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Insurreição Pernambucana e Guerra dos Mascates pertencem a momentos distintos da história de Pernambuco. A comparação entre os dois conflitos permite afirmar corretamente que',
  '[
      {"letra": "A", "texto": "ambos foram guerras de independência dirigidas contra a Coroa portuguesa e concluídas com a criação de governos republicanos."},
      {"letra": "B", "texto": "a Guerra dos Mascates ocorreu primeiro e abriu caminho para a expulsão dos neerlandeses na Insurreição Pernambucana."},
      {"letra": "C", "texto": "os dois conflitos tiveram como principal adversária a Companhia das Índias Ocidentais e foram encerrados pela capitulação de 1654."},
      {"letra": "D", "texto": "a Insurreição opôs Olinda ao Recife pela autonomia municipal, enquanto a Guerra dos Mascates combateu o domínio neerlandês."},
      {"letra": "E", "texto": "A Insurreição combateu o domínio neerlandês no século XVII; a Guerra dos Mascates envolveu disputas entre Olinda e Recife no início do XVIII."}
    ]'::jsonb,
  'E',
  'Insurreição Pernambucana e Guerra dos Mascates aconteceram em épocas e por razões diferentes. A Insurreição, iniciada em 1645, combateu a Companhia das Índias Ocidentais e buscou restaurar o domínio português. A Guerra dos Mascates, no início do século XVIII, colocou em tensão a elite agrária de Olinda e os grupos mercantis fortalecidos no Recife, especialmente por causa de crédito e autonomia municipal. Como os dois conflitos envolvem Recife e elites locais, a mistura parece plausível - mas os adversários e os objetivos eram completamente diferentes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Insurreição Pernambucana e Guerra dos Mascates pertencem a momentos distintos da história de Pernambuco. A comparação entre os dois conflitos permite afirmar corretamente que'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q079 — Guerra dos Mascates — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd609fe14-217e-4656-b2ba-97bd3d70132e',
  m.id,
  NULL,
  'Guerra dos Mascates',
  'Sobre a Guerra dos Mascates, analise as assertivas a seguir.

I. A ascensão econômica do Recife contrastava com dificuldades enfrentadas por setores da elite açucareira ligada a Olinda.
II. A criação de uma estrutura municipal própria no Recife reduziu sua dependência político-administrativa em relação a Olinda.
III. A reação olindense atingiu símbolos da autonomia da nova vila e foi seguida, em 1711, por reação dos grupos recifenses.
IV. Apesar da intensidade do conflito, sua dinâmica não deve ser confundida com a proclamação de uma independência nacional brasileira.

Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e III estão corretas."},
      {"letra": "C", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "D", "texto": "I, II, III e IV estão corretas."},
      {"letra": "E", "texto": "Apenas IV está correta."}
    ]'::jsonb,
  'D',
  'Todos os itens se sustentam. A crise de setores açucareiros, a dependência do crédito, o fortalecimento comercial do Recife e a autonomia municipal compõem o pano de fundo da reação de Olinda em 1710. Depois vieram a resposta recifense e a intervenção da Coroa. Economia, hierarquia social e poder municipal aparecem misturados, sem transformar a Guerra dos Mascates em movimento de independência.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Guerra dos Mascates, analise as assertivas a seguir.

I. A ascensão econômica do Recife contrastava com dificuldades enfrentadas por setores da elite açucareira ligada a Olinda.
II. A criação de uma estrutura municipal própria no Recife reduziu sua dependência político-administrativa em relação a Olinda.
III. A reação olindense atingiu símbolos da autonomia da nova vila e foi seguida, em 1711, por reação dos grupos recifenses.
IV. Apesar da intensidade do conflito, sua dinâmica não deve ser confundida com a proclamação de uma independência nacional brasileira.

Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q080 — Revolução Pernambucana de 1817 — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '4e0c6b69-aaca-4bba-9f4d-92178011e232',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A Revolução Pernambucana de 1817 resultou de um conjunto de tensões acumuladas no início do século XIX. Sobre esse contexto, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A seca de 1816 foi tomada pelas lideranças como causa suficiente do movimento, deixando em segundo plano tensões fiscais e políticas."},
      {"letra": "B", "texto": "A instalação da Corte no Rio de Janeiro reduziu a carga fiscal sobre Pernambuco e ampliou a autonomia política da capitania."},
      {"letra": "C", "texto": "Tensões fiscais, dificuldades econômicas e a circulação de ideias liberais e republicanas ajudaram a formar o ambiente revolucionário de 1817."},
      {"letra": "D", "texto": "A revolta resultou da rejeição dos proprietários a uma medida régia de abolição imediata da escravidão em Pernambuco."},
      {"letra": "E", "texto": "O movimento reagiu à independência do Brasil e buscou restaurar a autoridade portuguesa na província."}
    ]'::jsonb,
  'C',
  'A Revolução Pernambucana de 1817 não nasceu de uma causa única. Pesavam a carga fiscal, dificuldades econômicas, a presença da Corte no Rio de Janeiro e a circulação de ideias liberais e republicanas; a seca de 1816 agravou o quadro. Há ainda um contexto político que evita anacronismos: desde 1815, o Brasil integrava o Reino Unido de Portugal, Brasil e Algarves, com a monarquia instalada no Rio. A revolução rompeu com essa ordem monárquica e criou um governo republicano, não simplesmente uma revolta local provocada pela seca ou pelos impostos.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução Pernambucana de 1817 resultou de um conjunto de tensões acumuladas no início do século XIX. Sobre esse contexto, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q081 — Revolução Pernambucana de 1817 — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'a3ab3f28-bfbc-44b2-a05a-72a108fe2aff',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A eclosão do movimento revolucionário no Recife, em 6 de março de 1817, esteve relacionada a uma tentativa das autoridades de conter a conspiração. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A ordem de prisão de conspiradores provocou reação militar; o capitão José de Barros Lima, o Leão Coroado, matou o brigadeiro Manoel Joaquim Barbosa de Castro."},
      {"letra": "B", "texto": "A revolução começou quando Cruz Cabugá retornou dos Estados Unidos com reconhecimento diplomático formal da nova república."},
      {"letra": "C", "texto": "O primeiro ato do movimento foi a execução do governador Caetano Pinto de Miranda Montenegro no Forte das Cinco Pontas."},
      {"letra": "D", "texto": "A rebelião teve início com a chegada de tropas da Paraíba ao Recife, que depuseram o Governo Provisório monárquico."},
      {"letra": "E", "texto": "O levante começou após a aprovação da Constituição portuguesa de 1822, rejeitada pelos militares pernambucanos."}
    ]'::jsonb,
  'A',
  'Em 6 de março de 1817, a tentativa de prender envolvidos na conspiração acelerou a passagem do movimento para a revolução aberta. Nesse contexto, o capitão José de Barros Lima, o Leão Coroado, matou o brigadeiro Manoel Joaquim Barbosa de Castro. A cronologia resolve os principais distratores: Cruz Cabugá só seria enviado aos Estados Unidos depois da instalação do governo revolucionário, e o governador Caetano Pinto não foi executado. O episódio marca a ruptura entre conspiração e levante armado.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A eclosão do movimento revolucionário no Recife, em 6 de março de 1817, esteve relacionada a uma tentativa das autoridades de conter a conspiração. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q082 — Revolução Pernambucana de 1817 — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '436066f7-145e-4bdc-bacb-f035f68df6b4',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'O Governo Provisório criado durante a Revolução de 1817 buscou representar diferentes setores influentes da sociedade pernambucana. Assinale a alternativa que apresenta corretamente a associação entre integrante e setor representado.',
  '[
      {"letra": "A", "texto": "Domingos José Martins - clero; Padre João Ribeiro - comércio; Manuel Correia de Araújo - justiça; José Luís de Mendonça - agricultura; Domingos Teotônio Jorge - exército."},
      {"letra": "B", "texto": "Domingos José Martins - justiça; Padre João Ribeiro - agricultura; Manuel Correia de Araújo - exército; José Luís de Mendonça - clero; Domingos Teotônio Jorge - comércio."},
      {"letra": "C", "texto": "Domingos José Martins - comércio; Padre João Ribeiro - justiça; Manuel Correia de Araújo - clero; José Luís de Mendonça - exército; Domingos Teotônio Jorge - agricultura."},
      {"letra": "D", "texto": "Domingos José Martins - agricultura; Padre João Ribeiro - clero; Manuel Correia de Araújo - comércio; José Luís de Mendonça - justiça; Domingos Teotônio Jorge - exército."},
      {"letra": "E", "texto": "Domingos José Martins - comércio; Padre João Ribeiro - clero; Manuel Correia de Araújo - agricultura; José Luís de Mendonça - justiça; Domingos Teotônio Jorge - exército."}
    ]'::jsonb,
  'E',
  'O Governo Provisório de 1817 reuniu setores influentes: Domingos José Martins pelo comércio, Padre João Ribeiro pelo clero, Manuel Correia de Araújo pela agricultura, José Luís de Mendonça pela justiça e Domingos Teotônio Jorge pelas forças militares. A composição buscava dar base política ampla ao novo governo. Para memorizar, associe cada nome à função, pois a troca entre personagem e setor é a armadilha mais provável.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'O Governo Provisório criado durante a Revolução de 1817 buscou representar diferentes setores influentes da sociedade pernambucana. Assinale a alternativa que apresenta corretamente a associação entre integrante e setor representado.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q083 — Revolução Pernambucana de 1817 — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9dc656f0-dd7e-4254-8516-000718c205a6',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A respeito da organização política implantada pelos revolucionários de 1817, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O movimento manteve Caetano Pinto de Miranda Montenegro no governo e limitou-se a exigir redução de impostos dentro da monarquia portuguesa."},
      {"letra": "B", "texto": "Os revolucionários criaram um Governo Provisório republicano e colegiado para conduzir a nova ordem política enquanto se organizavam instituições permanentes."},
      {"letra": "C", "texto": "A nova administração concentrou todos os poderes em Domingos José Martins, proclamado presidente vitalício de Pernambuco."},
      {"letra": "D", "texto": "O Governo Provisório restaurou o sistema de capitanias hereditárias e entregou o comando político aos descendentes dos antigos donatários."},
      {"letra": "E", "texto": "A organização política de 1817 foi uma junta nomeada por D. João VI para preparar a independência do Brasil sob uma monarquia constitucional."}
    ]'::jsonb,
  'B',
  'A Revolução de 1817 rompeu com a autoridade portuguesa e instalou um Governo Provisório republicano e colegiado. ''Provisório'' não significa improvisado ou sem projeto: a ideia era conduzir a nova ordem enquanto se preparava uma organização constitucional mais estável, inclusive com perspectiva de assembleia constituinte. Isso diferencia o movimento de uma simples troca de governador. Não houve presidente vitalício, restauração de capitanias hereditárias nem continuidade do governo de Caetano Pinto. O que nasce em 1817 é uma experiência republicana que pretende criar novas instituições, ainda que tenha durado pouco mais de dois meses.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A respeito da organização política implantada pelos revolucionários de 1817, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q084 — Revolução Pernambucana de 1817 — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'f7cc6070-155b-4502-b5d8-8fe32cc3c0bb',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A Lei Orgânica elaborada durante a experiência republicana de 1817 constitui documento central para compreender o projeto político dos revolucionários. Sobre ela, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Era uma Constituição definitiva de monarquia hereditária, organizada com sucessão dinástica e Poder Moderador."},
      {"letra": "B", "texto": "Regulava o governo provisório e incluía a abolição geral da escravidão como medida imediata da nova ordem política."},
      {"letra": "C", "texto": "Organizava o novo governo, mas suspendia a liberdade de imprensa e extinguia as câmaras locais durante a experiência revolucionária."},
      {"letra": "D", "texto": "A Lei Orgânica era provisória, organizava o governo revolucionário e previa princípios republicanos e liberdades civis."},
      {"letra": "E", "texto": "Foi elaborada depois da derrota, por determinação de D. João VI, para disciplinar a anistia concedida aos revolucionários."}
    ]'::jsonb,
  'D',
  'A Lei Orgânica de 1817 organizou provisoriamente o governo revolucionário e estabeleceu princípios para a nova ordem. Ela não equivalia a uma Constituição definitiva, mas mostra que o movimento procurava criar instituições, distribuir funções e formular garantias políticas. Essa dimensão ajuda a perceber que 1817 não foi apenas uma revolta militar: havia um projeto de organização republicana, ainda que breve e incompleto.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Lei Orgânica elaborada durante a experiência republicana de 1817 constitui documento central para compreender o projeto político dos revolucionários. Sobre ela, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q085 — Revolução Pernambucana de 1817 — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9f37282c-e3d7-4529-99d9-4263721a6e88',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A Revolução Pernambucana de 1817 também ficou conhecida como "Revolução dos Padres". Essa denominação se explica principalmente',
  '[
      {"letra": "A", "texto": "pela instituição de um governo teocrático, no qual apenas sacerdotes podiam ocupar cargos civis e militares."},
      {"letra": "B", "texto": "pela presença expressiva de membros do clero entre articuladores e participantes, sem transformar o movimento em conflito religioso."},
      {"letra": "C", "texto": "pela oposição oficial da Igreja Católica à monarquia portuguesa e pela determinação papal de apoiar a separação de Pernambuco."},
      {"letra": "D", "texto": "pelo fato de todos os integrantes do Governo Provisório pertencerem a ordens religiosas."},
      {"letra": "E", "texto": "pela tentativa de substituir o catolicismo por uma religião civil inspirada diretamente na Revolução Francesa."}
    ]'::jsonb,
  'B',
  'A expressão ''Revolução dos Padres'' surgiu da participação marcante de membros do clero no movimento de 1817. Padres atuaram na articulação política, na propaganda, no governo e na circulação de ideias. Isso não transforma a revolução em guerra religiosa nem em governo teocrático. A presença clerical convivia com um programa político de inspiração liberal e republicana.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução Pernambucana de 1817 também ficou conhecida como "Revolução dos Padres". Essa denominação se explica principalmente'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q086 — Revolução Pernambucana de 1817 — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '262d5afa-391a-47f8-b7dd-77d1620c0dbf',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A Revolução Pernambucana ultrapassou os limites territoriais de Pernambuco. A respeito de sua expansão, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O movimento permaneceu restrito ao Recife e não obteve adesões em outras capitanias."},
      {"letra": "B", "texto": "A revolução alcançou a Bahia e o Rio de Janeiro, mas foi rejeitada pela Paraíba e pelo Rio Grande do Norte."},
      {"letra": "C", "texto": "Houve adesão na Paraíba e no Rio Grande do Norte, além de tentativas de propagação em outras áreas do Nordeste, inclusive no Ceará."},
      {"letra": "D", "texto": "A expansão ocorreu somente depois da derrota do Recife, quando grupos exilados organizaram novos governos republicanos no sertão."},
      {"letra": "E", "texto": "As capitanias vizinhas aderiram apenas após reconhecimento oficial dos Estados Unidos à República de Pernambuco."}
    ]'::jsonb,
  'C',
  'A Revolução de 1817 ultrapassou Pernambuco. Houve adesão efetiva na Paraíba e no Rio Grande do Norte. No Ceará, a propagação não ficou apenas no plano da tentativa: José Martiniano de Alencar participou de uma adesão localizada no Crato, em maio de 1817, rapidamente reprimida e incapaz de controlar a capitania como um todo. Essa nuance explica a alternativa: o movimento possuía ambição regional, mas sua implantação foi desigual. Na Bahia, Padre Roma tentou conquistar apoio e acabou preso e executado pelas autoridades monárquicas.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Revolução Pernambucana ultrapassou os limites territoriais de Pernambuco. A respeito de sua expansão, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q087 — Revolução Pernambucana de 1817 — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0c9355f4-7cac-4c2d-86fa-c12de84d770a',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'Padre Roma, personagem ligado à Revolução Pernambucana de 1817, teve papel importante na tentativa de ampliar o movimento. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi enviado aos Estados Unidos para negociar armas e reconhecimento diplomático da República de Pernambuco."},
      {"letra": "B", "texto": "Comandou o Governo Provisório após a morte de Domingos Teotônio Jorge e permaneceu no poder até 1824."},
      {"letra": "C", "texto": "Atuou como governador real de Pernambuco e organizou a repressão aos revolucionários."},
      {"letra": "D", "texto": "Liderou a adesão do Rio Grande do Norte e foi executado somente após a Confederação do Equador."},
      {"letra": "E", "texto": "Seguiu em missão para a Bahia com o objetivo de obter adesão ao movimento, mas foi preso e executado pelas autoridades realistas."}
    ]'::jsonb,
  'E',
  'Padre Roma era José Inácio Ribeiro de Abreu e Lima. Enviado à Bahia para buscar adesão à Revolução de 1817, foi preso e executado pelas autoridades monárquicas. Cruz Cabugá cumpriu outra missão, nos Estados Unidos. Separar os dois evita uma troca recorrente de personagens: Roma tentou ampliar o movimento para a Bahia; Cabugá buscou contatos e apoio no exterior.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Padre Roma, personagem ligado à Revolução Pernambucana de 1817, teve papel importante na tentativa de ampliar o movimento. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q088 — Revolução Pernambucana de 1817 — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'fe1712f1-a9f1-4591-b256-6d62103a7c4f',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A missão de Antônio Gonçalves da Cruz, conhecido como Cruz Cabugá, revela uma dimensão internacional do projeto revolucionário de 1817. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Cabugá viajou à França para oferecer a coroa pernambucana a Napoleão Bonaparte e obteve reconhecimento oficial imediato."},
      {"letra": "B", "texto": "Sua missão consistia em pedir a Portugal o reconhecimento de Pernambuco como capitania autônoma, sem ruptura com a monarquia."},
      {"letra": "C", "texto": "Cabugá foi enviado aos Estados Unidos como representante da República de Pernambuco para buscar apoio e recursos ao novo governo."},
      {"letra": "D", "texto": "O envio de Cabugá ocorreu depois de 1822 e tinha por finalidade convencer os Estados Unidos a reconhecerem o Império do Brasil."},
      {"letra": "E", "texto": "A missão diplomática resultou no ingresso de tropas norte-americanas em Pernambuco e garantiu a sobrevivência da república até 1824."}
    ]'::jsonb,
  'C',
  'Cruz Cabugá representou o governo revolucionário de 1817 nos Estados Unidos, buscando contatos, apoio político e recursos. Padre Roma, em contraste, foi enviado à Bahia para ampliar a adesão regional. A distinção útil é de função: Cabugá exerceu missão diplomática internacional; Roma tentou expandir politicamente o movimento para outra capitania.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A missão de Antônio Gonçalves da Cruz, conhecido como Cruz Cabugá, revela uma dimensão internacional do projeto revolucionário de 1817. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q089 — Revolução Pernambucana de 1817 — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '50a212a3-31b4-4c7d-b345-5f594234698c',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'Os ideais de liberdade defendidos em 1817 conviveram com os limites de uma sociedade escravista. Sobre essa questão, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O Governo Provisório decretou a abolição imediata da escravidão como primeira medida da revolução."},
      {"letra": "B", "texto": "A escravidão não existia mais em Pernambuco em 1817, razão pela qual o tema não apareceu nos debates revolucionários."},
      {"letra": "C", "texto": "Os revolucionários proibiram qualquer discussão futura sobre emancipação para garantir apoio irrestrito dos proprietários."},
      {"letra": "D", "texto": "O discurso liberal coexistiu com a preservação da propriedade escravista, e o governo afastou temores de libertação imediata."},
      {"letra": "E", "texto": "A revolução foi organizada exclusivamente por pessoas escravizadas e libertas com o objetivo central de abolir o cativeiro."}
    ]'::jsonb,
  'D',
  'O liberalismo de 1817 conviveu com os limites de uma sociedade escravista. O governo revolucionário não decretou abolição geral e procurou tranquilizar proprietários. A mobilização militar, contudo, abriu tensões e produziu situações pontuais de alforria ligadas ao serviço de guerra. Essas experiências não devem ser convertidas em política abolicionista do movimento. A linguagem republicana e a defesa de liberdades políticas coexistiram, portanto, com a manutenção da ordem escravista.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Os ideais de liberdade defendidos em 1817 conviveram com os limites de uma sociedade escravista. Sobre essa questão, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q090 — Revolução Pernambucana de 1817 — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd7052c97-9b23-4789-888a-7091c327d9df',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A bandeira de Pernambuco mantém relação direta com a Revolução Pernambucana de 1817. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A bandeira atual foi criada durante a Guerra dos Mascates e apenas recebeu novas cores em 1817."},
      {"letra": "B", "texto": "O pavilhão de 1817 foi proibido definitivamente após a revolução e não possui relação com os símbolos oficiais contemporâneos do Estado."},
      {"letra": "C", "texto": "O pavilhão da República de 1817 serviu de referência à atual bandeira estadual e foi hasteado solenemente em 2 de abril daquele ano."},
      {"letra": "D", "texto": "A bandeira foi criada por D. João VI para distinguir Pernambuco das demais capitanias que permaneceram fiéis à Coroa."},
      {"letra": "E", "texto": "O símbolo surgiu apenas em 1889, após a Proclamação da República brasileira, sem vínculo com movimentos pernambucanos anteriores."}
    ]'::jsonb,
  'C',
  'A atual bandeira de Pernambuco deriva diretamente do pavilhão da Revolução de 1817, solenemente hasteado em 2 de abril daquele ano. O símbolo foi retomado oficialmente pelo estado em 1917, no centenário do movimento. Essa origem explica por que elementos da bandeira remetem à experiência republicana pernambucana e não à Guerra dos Mascates ou à República de 1889.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A bandeira de Pernambuco mantém relação direta com a Revolução Pernambucana de 1817. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q091 — Revolução Pernambucana de 1817 — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '80aaa1ff-97ee-46c0-a3ab-ee9ce119bdf6',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'A experiência republicana iniciada em março de 1817 teve curta duração. Sobre o desfecho do movimento, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A República de Pernambuco permaneceu independente até 1822 e aderiu voluntariamente ao Império do Brasil após negociação com D. Pedro I."},
      {"letra": "B", "texto": "Após cerca de 74 dias, a revolução foi derrotada pela reação realista, seguida de prisões, execuções e outras medidas repressivas."},
      {"letra": "C", "texto": "O movimento terminou por acordo pacífico que garantiu anistia imediata e preservou o Governo Provisório no Recife."},
      {"letra": "D", "texto": "A derrota ocorreu somente em 1824, quando a Confederação do Equador foi vencida por tropas imperiais."},
      {"letra": "E", "texto": "A repressão limitou-se à substituição dos integrantes do Governo Provisório, sem aplicação de penas aos principais envolvidos."}
    ]'::jsonb,
  'B',
  'A Revolução Pernambucana começou em 6 de março de 1817 e foi derrotada em maio, pouco mais de dois meses depois. Nesse curto período houve governo próprio, legislação, símbolos, missões diplomáticas e tentativa de expansão regional. A duração reduzida não diminui sua importância: foi uma experiência republicana concreta no mundo luso-americano, anterior à Independência do Brasil.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A experiência republicana iniciada em março de 1817 teve curta duração. Sobre o desfecho do movimento, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q092 — Revolução Pernambucana de 1817 — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '3ef9e45c-d05d-4c54-96e0-0ffd9f13ca21',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'Frei Caneca participou do ambiente político de 1817 e voltaria a ocupar posição de destaque em outra crise pernambucana. Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi o governador português deposto em 1817 e, depois, tornou-se líder da Guerra dos Cabanos."},
      {"letra": "B", "texto": "Chefiou a missão diplomática enviada aos Estados Unidos e morreu em combate durante a Revolução de 1817."},
      {"letra": "C", "texto": "Foi o principal comandante militar da repressão realista em 1817 e defensor do Poder Moderador em 1824."},
      {"letra": "D", "texto": "Participou de 1817, foi preso após a derrota e mais tarde se tornou figura central da Confederação do Equador, sendo executado em 1825."},
      {"letra": "E", "texto": "Não teve qualquer vínculo com os acontecimentos de 1817, surgindo na vida política apenas durante a Revolução Praieira."}
    ]'::jsonb,
  'D',
  'Frei Caneca cria uma ponte biográfica entre 1817 e 1824, mas os dois movimentos não são a mesma revolta. Em 1817, ele participou do ambiente revolucionário e foi preso após a derrota. Nos anos seguintes, já dentro do Brasil independente, tornou-se jornalista e polemista importante, editou o Typhis Pernambucano e aderiu à Confederação do Equador. Foi executado em 1825. O melhor modo de organizar o personagem é perceber a permanência de certas ideias de autonomia e republicanismo em uma conjuntura que mudou profundamente: 1817 enfrenta a monarquia portuguesa; 1824 enfrenta a centralização do Império brasileiro.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Frei Caneca participou do ambiente político de 1817 e voltaria a ocupar posição de destaque em outra crise pernambucana. Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q093 — Revolução Pernambucana de 1817 — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'd2cb0bf4-9521-4de1-ac24-c797fd1212fa',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'Guerra dos Mascates e Revolução Pernambucana de 1817 ocorreram em contextos distintos. Assinale a alternativa que estabelece corretamente essa diferença.',
  '[
      {"letra": "A", "texto": "A Guerra dos Mascates foi uma disputa econômica e municipal dentro da monarquia; em 1817, houve ruptura com a autoridade portuguesa e experiência republicana."},
      {"letra": "B", "texto": "Ambos os movimentos proclamaram repúblicas independentes e enviaram representantes diplomáticos aos Estados Unidos."},
      {"letra": "C", "texto": "A Revolução de 1817 ocorreu antes da Guerra dos Mascates e teve como objetivo garantir a elevação do Recife à condição de vila."},
      {"letra": "D", "texto": "A Guerra dos Mascates combateu a Companhia das Índias Ocidentais, enquanto a Revolução de 1817 correspondeu à restauração do domínio neerlandês."},
      {"letra": "E", "texto": "Os dois movimentos tiveram como causa exclusiva a disputa entre senhores de engenho e comerciantes portugueses e foram encerrados por acordos municipais."}
    ]'::jsonb,
  'A',
  'Guerra dos Mascates e Revolução de 1817 ocorreram em Pernambuco, mas pertencem a níveis políticos muito diferentes. A Guerra dos Mascates permaneceu dentro da ordem colonial portuguesa e tratou sobretudo de crédito, prestígio e autonomia municipal entre Olinda e Recife. Em 1817, houve ruptura aberta com a monarquia, instalação de governo republicano e tentativa de criar uma nova ordem política. Assim, não basta notar que ambos envolveram elites locais e Recife. A pergunta decisiva é: o movimento pretendia reorganizar poder dentro da monarquia ou romper com ela? Mascates fica no primeiro caso; 1817, no segundo.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Guerra dos Mascates e Revolução Pernambucana de 1817 ocorreram em contextos distintos. Assinale a alternativa que estabelece corretamente essa diferença.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q094 — Revolução Pernambucana de 1817 — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '0cfdfe80-7334-4e26-b02e-dda923eaec48',
  m.id,
  NULL,
  'Revolução Pernambucana de 1817',
  'Sobre a Revolução Pernambucana de 1817, analise as assertivas a seguir.

I. A ruptura revolucionária ocorreu em 6 de março de 1817 e levou à instalação de uma experiência republicana.
II. O Governo Provisório reuniu representantes ligados ao comércio, ao clero, à agricultura, à justiça e ao meio militar.
III. A defesa de princípios liberais não se traduziu em abolição imediata da escravidão.
IV. A vitória dos revolucionários foi definitiva e retirou Pernambuco da monarquia portuguesa até a Independência do Brasil.

Assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Apenas I e II estão corretas."},
      {"letra": "B", "texto": "Apenas II e IV estão corretas."},
      {"letra": "C", "texto": "Apenas I, III e IV estão corretas."},
      {"letra": "D", "texto": "Apenas I, II e III estão corretas."},
      {"letra": "E", "texto": "I, II, III e IV estão corretas."}
    ]'::jsonb,
  'D',
  'I, II e III se confirmam. Em 1817, Pernambuco viveu uma experiência republicana; o Governo Provisório reuniu representantes ligados ao comércio, ao clero, à agricultura, à justiça e às forças militares; e o discurso liberal coexistiu com a manutenção da escravidão, sem abolição geral imediata. O item IV erra na duração, pois a revolução foi derrotada em maio do mesmo ano.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Sobre a Revolução Pernambucana de 1817, analise as assertivas a seguir.

I. A ruptura revolucionária ocorreu em 6 de março de 1817 e levou à instalação de uma experiência republicana.
II. O Governo Provisório reuniu representantes ligados ao comércio, ao clero, à agricultura, à justiça e ao meio militar.
III. A defesa de princípios liberais não se traduziu em abolição imediata da escravidão.
IV. A vitória dos revolucionários foi definitiva e retirou Pernambuco da monarquia portuguesa até a Independência do Brasil.

Assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q095 — Confederação do Equador — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '6f5cb48e-beff-4f93-a5a4-3878360242f5',
  m.id,
  NULL,
  'Confederação do Equador',
  'A Confederação do Equador foi proclamada em 1824, em meio às tensões do Primeiro Reinado. Assinale a alternativa correta sobre esse contexto.',
  '[
      {"letra": "A", "texto": "O movimento resultou da crise do açúcar e não apresentou relação com os conflitos políticos surgidos após a Independência."},
      {"letra": "B", "texto": "A Confederação surgiu para defender a restauração do domínio português e anular a Independência proclamada em 1822."},
      {"letra": "C", "texto": "A dissolução da Assembleia Constituinte de 1823, a centralização política do Primeiro Reinado e as disputas sobre o governo provincial contribuíram para a formação do movimento."},
      {"letra": "D", "texto": "O conflito começou como reação à abdicação de D. Pedro I e à instalação das Regências, ocorridas antes da revolta."},
      {"letra": "E", "texto": "A revolta teve origem imediata na transferência da Corte portuguesa para o Rio de Janeiro, em 1808, sem conexão com a ordem constitucional de 1824."}
    ]'::jsonb,
  'C',
  'A crise de 1824 foi construída em etapas. D. Pedro I dissolveu a Assembleia Constituinte em 12 de novembro de 1823; em 1824, a Constituição outorgada reforçou a centralização imperial e as disputas sobre o governo de Pernambuco se agravaram; em 2 de julho, a Confederação do Equador foi proclamada. A dissolução da Constituinte e a centralização não devem ser vistas como fatos soltos, mas como antecedentes que ajudam a explicar a ruptura. A abdicação de 1831 e as Regências são posteriores e não pertencem à causalidade imediata do movimento.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Confederação do Equador foi proclamada em 1824, em meio às tensões do Primeiro Reinado. Assinale a alternativa correta sobre esse contexto.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q096 — Confederação do Equador — gabarito B
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b323be19-f93f-46c3-8203-1c07cfc3484d',
  m.id,
  NULL,
  'Confederação do Equador',
  'A Constituição de 1824 ocupou lugar central nas críticas formuladas pelos confederados. Sobre essa relação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "A Constituição extinguiu a monarquia e instituiu uma federação de províncias autônomas, razão pela qual foi rejeitada pelos centralistas pernambucanos."},
      {"letra": "B", "texto": "A Carta de 1824 reforçou a centralização, instituiu o Poder Moderador e manteve a nomeação imperial dos presidentes de província."},
      {"letra": "C", "texto": "O texto constitucional foi elaborado e promulgado pela Confederação do Equador, sendo posteriormente recusado por D. Pedro I."},
      {"letra": "D", "texto": "A Constituição suprimiu o Poder Executivo imperial e transferiu aos governos provinciais a escolha dos ministros de Estado."},
      {"letra": "E", "texto": "A Carta de 1824 não regulava a organização das províncias nem a distribuição de poderes, limitando-se a disciplinar direitos civis."}
    ]'::jsonb,
  'B',
  'A Constituição de 1824 reforçou a centralização imperial. Para os críticos pernambucanos, dois mecanismos simbolizavam esse desenho: o Poder Moderador, concentrado no imperador, e a nomeação dos presidentes de província. A Carta não criou uma federação descentralizada nem retirou poderes de D. Pedro I; fez o oposto.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'A Constituição de 1824 ocupou lugar central nas críticas formuladas pelos confederados. Sobre essa relação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q097 — Confederação do Equador — gabarito D
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '3a0bcb33-b22f-42f3-aa6b-9914a9d92e11',
  m.id,
  NULL,
  'Confederação do Equador',
  'Manuel de Carvalho Paes de Andrade teve papel destacado na crise política pernambucana de 1824. Sobre sua atuação, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "Foi nomeado diretamente por D. Pedro I para impor o projeto centralizador imperial e combater os federalistas pernambucanos."},
      {"letra": "B", "texto": "Liderou as forças navais enviadas pelo governo imperial para bloquear o Recife e reprimir a Confederação."},
      {"letra": "C", "texto": "Rompeu com os confederados antes de julho de 1824 e passou a defender a posse de Francisco Paes Barreto na presidência da província."},
      {"letra": "D", "texto": "Paes de Andrade resistiu ao governo provincial imposto pelo centro imperial, proclamou a Confederação em 2 de julho de 1824 e buscou novas adesões."},
      {"letra": "E", "texto": "Foi o sacerdote responsável pela edição de O Typhis Pernambucano e acabou executado no Recife em janeiro de 1825."}
    ]'::jsonb,
  'D',
  'Manuel de Carvalho Paes de Andrade foi uma das principais autoridades políticas do campo autonomista pernambucano em 1824 e proclamou a Confederação do Equador em 2 de julho. Sua função deve ser separada da de Frei Caneca: Paes de Andrade aparece na direção política e na proclamação; Caneca, na imprensa e na elaboração pública das ideias; Cochrane e Francisco de Lima e Silva, na repressão imperial. Essa divisão de papéis evita trocar lideranças confederadas por comandantes do governo central.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Manuel de Carvalho Paes de Andrade teve papel destacado na crise política pernambucana de 1824. Sobre sua atuação, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q098 — Confederação do Equador — gabarito A
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '11adc971-b36f-447d-b535-8124f1b57d02',
  m.id,
  NULL,
  'Confederação do Equador',
  'Quanto ao projeto político defendido pela Confederação do Equador, assinale a alternativa correta.',
  '[
      {"letra": "A", "texto": "O movimento articulou ideias republicanas, constitucionalistas e federalistas, defendendo maior autonomia provincial em oposição à centralização do governo imperial."},
      {"letra": "B", "texto": "A Confederação pretendia preservar integralmente a Constituição de 1824 e ampliar o Poder Moderador como instrumento de autonomia das províncias."},
      {"letra": "C", "texto": "Os confederados defendiam a reunião do Brasil a Portugal sob uma monarquia absoluta dirigida por D. João VI."},
      {"letra": "D", "texto": "O objetivo comum do movimento era substituir a economia açucareira por um programa de industrialização estatal e abolir imediatamente a propriedade privada."},
      {"letra": "E", "texto": "A revolta restringiu-se a uma disputa administrativa pela Câmara do Recife, sem formular propostas para a organização política do Estado."}
    ]'::jsonb,
  'A',
  'Republicanismo, constitucionalismo e crítica ao centralismo atravessam a Confederação do Equador. O federalismo era decisivo porque os confederados defendiam maior autonomia provincial diante de um Império considerado excessivamente concentrado na figura de D. Pedro I e no governo central. Havia, porém, divergências internas sobre economia, escravidão e organização social. O eixo comum era a oposição ao centralismo e a defesa de uma ordem republicana e federativa.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Quanto ao projeto político defendido pela Confederação do Equador, assinale a alternativa correta.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q099 — Confederação do Equador — gabarito E
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  'b69b8860-44ae-4edc-9183-7f88b80b3189',
  m.id,
  NULL,
  'Confederação do Equador',
  'Qual periódico esteve ligado à atuação política de Frei Caneca no contexto que antecedeu e acompanhou a Confederação do Equador?',
  '[
      {"letra": "A", "texto": "Diário de Pernambuco."},
      {"letra": "B", "texto": "Aurora Fluminense."},
      {"letra": "C", "texto": "O Carapuceiro."},
      {"letra": "D", "texto": "Diário Novo."},
      {"letra": "E", "texto": "O Typhis Pernambucano."}
    ]'::jsonb,
  'E',
  'O Typhis Pernambucano era o periódico de Frei Caneca durante a crise que levou à Confederação do Equador. Suas páginas expressavam críticas ao centralismo imperial e ajudavam a divulgar argumentos políticos do campo oposicionista. Não é o mesmo jornal que o Diário Novo, ligado à Praieira duas décadas depois. A imprensa é uma boa forma de separar os movimentos: Typhis remete a 1824; Diário Novo, a 1848.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Qual periódico esteve ligado à atuação política de Frei Caneca no contexto que antecedeu e acompanhou a Confederação do Equador?'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

-- Q100 — Confederação do Equador — gabarito C
INSERT INTO public.questoes
  (id, materia_id, unidade_id, assunto, enunciado, alternativas, gabarito, comentario, banca, pegadinha, created_at)
SELECT
  '9d14f690-92c2-4954-a17d-d13b11eada67',
  m.id,
  NULL,
  'Confederação do Equador',
  'Revolução Pernambucana de 1817 e Confederação do Equador de 1824 ocorreram em contextos distintos. Assinale a alternativa correta sobre a relação entre os dois movimentos.',
  '[
      {"letra": "A", "texto": "Os dois movimentos ocorreram depois da Independência do Brasil e tiveram como adversário imediato o Poder Moderador."},
      {"letra": "B", "texto": "A Confederação de 1824 foi simples continuação militar de 1817, sem novos problemas constitucionais ou institucionais."},
      {"letra": "C", "texto": "Referências e lideranças de 1817 reapareceram em 1824, já no Império independente e em conflito com a centralização do Primeiro Reinado."},
      {"letra": "D", "texto": "Em 1817 e 1824, os revoltosos defenderam unanimemente a manutenção da monarquia portuguesa e rejeitaram ideias republicanas."},
      {"letra": "E", "texto": "A derrota de 1817 encerrou qualquer tradição de contestação política em Pernambuco, razão pela qual os dois movimentos não guardam relação histórica."}
    ]'::jsonb,
  'C',
  '1817 e 1824 possuem continuidades de memória, linguagem política e personagens, mas ocorreram sob ordens institucionais diferentes. Em 1817, Pernambuco rompeu com a monarquia do Reino Unido de Portugal, Brasil e Algarves e instalou um governo republicano; o Brasil ainda não era um Estado independente. Em 1824, a Independência já havia ocorrido, e a Confederação se voltou contra a centralização do Primeiro Reinado e o arranjo constitucional de D. Pedro I. A comparação é útil justamente porque mostra que ideias semelhantes reapareceram diante de problemas políticos diferentes.',
  'Instituto AOCP',
  false,
  now()
FROM public.materias m
WHERE (m.slug = 'historia-pe' OR m.nome = 'História de Pernambuco')
  AND NOT EXISTS (
    SELECT 1
    FROM public.questoes q
    WHERE q.enunciado = 'Revolução Pernambucana de 1817 e Confederação do Equador de 1824 ocorreram em contextos distintos. Assinale a alternativa correta sobre a relação entre os dois movimentos.'
  )
ORDER BY (m.slug = 'historia-pe') DESC
LIMIT 1;

COMMIT;

-- -----------------------------------------------------------------------------
-- Conferência (opcional): descomente para ver o que ficou cadastrado
-- -----------------------------------------------------------------------------
-- SELECT m.nome AS materia, m.slug, count(q.id) AS questoes
-- FROM public.materias m
-- JOIN public.questoes q ON q.materia_id = m.id
-- WHERE m.slug = 'historia-pe'
-- GROUP BY m.nome, m.slug;
