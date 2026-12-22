# Missão PMPE 2026

PWA mobile-first de preparação para o concurso da **PMPE (Instituto AOCP)**, feito para Bione e Duda estudarem juntos rumo à farda.

> Criado por Bione e Duda para fardarem juntos no final da missão. O único objetivo: irmãos de farda.

## Stack

- React 19 + TypeScript + Vite
- Tailwind CSS v4 (CSS-first, tokens em `src/index.css`)
- Framer Motion (transições de aba, sheets e microinterações)
- Lucide React (ícones)
- Supabase (`@supabase/supabase-js`) para autenticação e dados
- `vite-plugin-pwa` (service worker + manifest, `autoUpdate`)
- Fontes variáveis empacotadas localmente (`Inter` e `Space Grotesk`) para funcionar offline

## Como rodar

```bash
npm install
cp .env.example .env   # preencha com a URL e a anon key do seu projeto Supabase
npm run dev
```

Variáveis de ambiente:

| Variável | Descrição |
| --- | --- |
| `VITE_SUPABASE_URL` | URL do projeto Supabase (ex.: `https://xxxx.supabase.co`) |
| `VITE_SUPABASE_ANON_KEY` | Chave pública `anon` do projeto |

Sem `.env`, o app ainda abre a tela de login e mostra um aviso de configuração pendente.

Scripts:

- `npm run dev` — servidor de desenvolvimento
- `npm run build` — checagem de tipos (`tsc -b`) + build de produção em `dist/`
- `npm run preview` — serve o build de produção localmente

## Estrutura

```
public/                 ícones do PWA (192, 512, maskable, apple-touch) e favicon
src/
  lib/supabase.ts       client Supabase + flag isSupabaseConfigured
  types/database.ts     tipos das tabelas
  contexts/AuthContext.tsx  sessão, login, cadastro, logout e profile automático
  components/
    TopBar.tsx          marca, título da aba, streak e XP
    BottomNav.tsx       navegação inferior (Aprender, Revisão, Simulados, Perfil)
    SessaoEstudo.tsx    sessão guiada em tela cheia (trilha e revisão)
    exercicios/
      QuestaoCard.tsx   questão estilo AOCP com riscar alternativas e comentário
      FlashcardItem.tsx flashcard com virada 3D e avaliação (Errei / Difícil / Fácil)
      ParesGame.tsx     jogo de pares 5x5 (colunas A e B)
  pages/
    Login.tsx           entrar / criar conta
    Aprender.tsx        Missão Diária + Jornadas por Matéria
    Revisao.tsx         resumo, SRS vencendo, Caderno de Erros
    Simulados.tsx       Modo Prova, simulados disponíveis, histórico com veredito
    Perfil.tsx          perfil, Score de Aprovação PMPE, Bione vs Duda
  App.tsx               gate de autenticação + shell com abas animadas
  main.tsx              bootstrap
  index.css             tema, fontes e utilitários
```

## Integração com o Supabase

Tabelas esperadas (todas as consultas toleram erro e mostram estados de carregando / vazio / erro):

- `profiles` — `id` (= `auth.users.id`), `nome`, `apelido`, `avatar_url`, `pontos_totais`, `streak_dias`, `ultima_atividade`, `created_at`
- `materias` — `id`, `nome`, `slug`, `cor`, `peso`, `ordem`
- `questoes` — `id`, `materia_id`, `assunto`, `enunciado`, `alternativas`, `gabarito`, ...
- `flashcards` — `id`, `materia_id`, `unidade_id`, `frente`, `verso`, `autor_id`, `created_at`
- `exercicios_pares` — `id`, `materia_id`, `unidade_id`, `titulo`, `pares` (`[{ "esq": "...", "dir": "..." }]`), `created_at`
- `respostas_usuario` — `id`, `user_id`, `questao_id`, `acertou`, `tempo_seg`, `created_at`
- `revisao_srs` — `id`, `user_id`, `item_tipo` (`questao` | `flashcard` | `pares`), `item_id`, `nivel`, `acertos_consecutivos`, `proxima_revisao`, `updated_at`
- `simulados` — `id`, `titulo`, `tempo_limite_min`, `nota_corte_pct`, `questoes_ids`, `created_at`
- `simulado_tentativas` — `id`, `simulado_id`, `user_id`, `acertos`, `total_questoes`, `tempo_gasto_seg`, `aprovado`, `detalhes_por_materia`, `created_at`

Regras de acesso (RLS) sugeridas: cada usuário lê e escreve apenas o próprio `profiles`, `respostas_usuario` e `revisao_srs`; `materias`, `questoes`, `flashcards`, `exercicios_pares` e `simulados` são leitura para autenticados. Em `profiles`, o próprio usuário pode inserir e atualizar o próprio registro (`id = auth.uid()`), o que permite o cadastro automático e o acúmulo de XP. Para o comparativo entre Bione e Duda, os perfis precisam ser visíveis entre os autenticados.

Opcionalmente, crie um índice único em `revisao_srs (user_id, item_tipo, item_id)` para impedir linhas duplicadas do mesmo item. O app não depende dele: consulta o registro existente e faz `update` por `id` ou `insert`.

### Conteúdo inicial (seed)

O arquivo `supabase/seed_legislacao_obrigatoria_pe_2026.sql` cadastra a disciplina **Legislação Obrigatória PE 2026** (Lei Maria da Penha, ECA e Estatuto da Juventude): 1 matéria, 6 questões com gabarito/comentário e 14 flashcards. O script é transacional e idempotente — pode ser executado mais de uma vez sem duplicar nada:

- a matéria é reaproveitada se já existir por `slug` (`legislacao-obrigatoria-pe-2026`) ou `nome`;
- questões com o mesmo `enunciado` e flashcards com a mesma `frente` já cadastrados são ignorados;
- `questoes.assunto` recebe o título do módulo; `unidade_id` fica `NULL` (o app não usa `jornada_unidades`) e `banca = 'Instituto AOCP'`.

Para aplicar, cole o arquivo no **SQL Editor** do Supabase Dashboard e execute, ou rode `psql "$DATABASE_URL" -f supabase/seed_legislacao_obrigatoria_pe_2026.sql`. Não é necessária migration adicional se `materias`, `questoes` e `flashcards` já existirem com as colunas listadas acima.

## Motores de exercício e sessão guiada

- **Trilha** (`Começar Trilha`): monta até 10 itens intercalando questões, flashcards e exercícios de pares embaralhados. Em "Jornadas por Matéria", ao expandir uma matéria aparece "Estudar esta matéria", que abre a mesma sessão filtrada por `materia_id`.
- **Revisão** (`Revisar Agora`): monta a sessão com os itens vencidos em `revisao_srs` (`proxima_revisao <= agora`) e, em seguida, com as questões do Caderno de Erros que ainda não estejam na lista.
- **Questão**: alternativas A–E com botão de tesoura para riscar/restaurar opções; ao confirmar, destaca a correta (esmeralda) e a errada escolhida (vermelha), mostra o comentário do gabarito, o tempo gasto e "Continuar". Salva em `respostas_usuario`. Erro → `revisao_srs` com `nivel = 0`, `acertos_consecutivos = 0`, `proxima_revisao = agora`. Acerto → incrementa `acertos_consecutivos` e agenda +1, +3, +7 ou +15 dias conforme os acertos consecutivos.
- **Flashcard**: virada 3D; após revelar, avaliação Errei (agora, zera nível), Difícil (+1 dia) ou Fácil (+3 dias, subindo para 5, 7, 10 e 15 conforme o nível).
- **Pares**: duas colunas embaralhadas; par correto fica verde e travado, par errado treme em vermelho e soma erro. Ao concluir, sessão sem erros incrementa acertos/nível e agenda +1/+3/+7/+15 dias; com erros, volta para agora.
- **XP e streak**: +10 por questão certa, +5 por flashcard e +15 por jogo de pares. O XP é somado em `profiles.pontos_totais`; o dia do treino é o dia civil de Brasília (vira às 00:00 de Brasília, depois das 23:59). No primeiro estudo do dia, `ultima_atividade` é atualizada e `streak_dias` vira 1 (ou incrementa se o último estudo foi no dia anterior); estudar várias vezes no mesmo dia não soma mais de 1 dia. Se um dia inteiro passar sem treino, o streak zera. As gravações são feitas em fila para manter os valores consistentes.
- **Resumo**: ao concluir, mostra XP ganho, % de acerto (itens sem erro / itens da sessão), detalhamento por tipo e botão "Concluir". O botão X (ou Esc) pede confirmação antes de sair.
- Sem itens disponíveis, a sessão mostra uma mensagem explicando quais tabelas cadastrar; em falha de rede, oferece "Tentar de novo".

## O que já está funcional

- Autenticação completa (entrar, criar conta, logout) e criação automática de profile com `pontos_totais = 0` e `streak_dias = 0`
- Missão Diária com contagem real de questões respondidas e flashcards revisados hoje (atualizada ao fechar uma sessão)
- Jornadas por Matéria lidas da tabela `materias` (ordenadas por `ordem`, cor vinda do banco), com sessão filtrada por matéria
- Central de Revisão: erros pendentes (deduplicados por questão), itens vencidos no SRS, matéria mais fraca e sessão guiada de revisão
- Perfil: Score de Aprovação PMPE (média ponderada pelo peso das matérias), acerto por matéria e placar Bione vs Duda
- Simulados: regras do Modo Prova, lista de simulados disponíveis e histórico de tentativas com veredito Passaria / Não passaria

### Próxima etapa

O motor cronometrado de simulado (execução em Modo Prova e o Novo Simulado Rápido) ainda não foi implementado. As telas de Simulados já avisam isso e exibem os dados reais disponíveis.

## PWA

- `registerType: 'autoUpdate'`, manifest com nome **Missão PMPE 2026**, `short_name` **PMPE 2026**, `display: standalone`, `orientation: portrait`, tema `#09090b`
- Ícones em `public/` (192×192, 512×512, 512×512 maskable e apple-touch)
- Safe areas respeitadas no topo (`env(safe-area-inset-top)`) e na navegação inferior (`env(safe-area-inset-bottom)`)
- Fontes e assets principais entram no precache do service worker para uso offline

## Deploy (GitHub Pages)

- Site publicado em **https://b1on3.github.io/pwa-missao-pmpe2026/** a partir do repositório https://github.com/B1ON3/pwa-missao-pmpe2026
- O workflow `.github/workflows/deploy.yml` roda a cada push na branch `main` (ou manualmente em Actions → "Deploy no GitHub Pages" → Run workflow): instala dependências com `npm ci`, roda `npm run build:ghpages`, empacota `dist/` e publica no GitHub Pages.
- O script `build:ghpages` usa o modo `ghpages` do Vite (`vite build --mode ghpages`), que define `base = '/pwa-missao-pmpe2026/'`; o manifest, o service worker e os ícones do PWA são gerados com esse caminho. `npm run dev` e `npm run build` continuam usando a raiz `/`.
- **Supabase no deploy**: o build lê as variáveis `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY` de *Settings → Secrets and variables → Actions → Variables* (variables, não secrets). Sem elas, o site publicado abre com o aviso "Supabase não configurado". Depois de cadastrar as duas variables, rode o workflow novamente (Actions → Deploy no GitHub Pages → Run workflow) para gerar o build conectado.
