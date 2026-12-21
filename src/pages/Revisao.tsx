import { useCallback, useEffect, useMemo, useRef, useState, type ReactNode } from 'react'
import { AnimatePresence, motion } from 'framer-motion'
import {
  BookX,
  CircleAlert,
  CircleCheck,
  Layers,
  ListChecks,
  NotebookPen,
  RefreshCw,
  Repeat,
  RotateCcw,
  TrendingDown,
  type LucideIcon,
} from 'lucide-react'
import SessaoEstudo from '../components/SessaoEstudo'
import { useAuth } from '../contexts/AuthContext'
import { supabase } from '../lib/supabase'
import type { RevisaoSrs } from '../types/database'

type LoadStatus = 'loading' | 'ready' | 'error'
type Tone = 'red' | 'emerald' | 'amber'

interface MateriaResumo {
  id: string
  nome: string
  cor: string
}

interface QuestaoResumo {
  id: string
  enunciado: string
  assunto: string | null
  materia_id: string
}

interface ErroCaderno {
  questaoId: string
  erradoEm: string
  enunciado: string
  assunto: string | null
  materiaNome: string | null
  materiaCor: string | null
}

interface SrsItemResumo {
  id: string
  item_tipo: RevisaoSrs['item_tipo']
  item_id: string
  proxima_revisao: string
}

interface DadosRevisao {
  erros: ErroCaderno[]
  srs: SrsItemResumo[]
}

const TONES: Record<Tone, { tile: string; accent: string }> = {
  red: {
    tile: 'border-red-500/25 bg-red-500/10 text-red-400',
    accent: 'rgba(239, 68, 68, 0.45)',
  },
  emerald: {
    tile: 'border-emerald-500/25 bg-emerald-500/10 text-emerald-400',
    accent: 'rgba(16, 185, 129, 0.45)',
  },
  amber: {
    tile: 'border-amber-500/25 bg-amber-500/10 text-amber-400',
    accent: 'rgba(245, 158, 11, 0.45)',
  },
}

const ERROS_VISIVEIS = 4

const formatadorData = new Intl.DateTimeFormat('pt-BR', { day: '2-digit', month: 'short' })

function formatarData(iso: string): string {
  const data = new Date(iso)
  if (Number.isNaN(data.getTime())) return ''
  return formatadorData.format(data).replace('.', '')
}

export default function Revisao() {
  const { user } = useAuth()

  const [dados, setDados] = useState<DadosRevisao | null>(null)
  const [status, setStatus] = useState<LoadStatus>('loading')
  const [erro, setErro] = useState<string | null>(null)
  const [sessaoAberta, setSessaoAberta] = useState(false)
  const [mostrarTodos, setMostrarTodos] = useState(false)
  const requisicaoRef = useRef(0)

  const carregar = useCallback(async () => {
    if (!user) return
    const reqId = ++requisicaoRef.current

    setStatus('loading')
    setErro(null)

    try {
      const agora = new Date().toISOString()

      const [respostasRes, srsRes] = await Promise.all([
        supabase
          .from('respostas_usuario')
          .select('id, questao_id, created_at')
          .eq('user_id', user.id)
          .eq('acertou', false)
          .order('created_at', { ascending: false })
          .limit(100),
        supabase
          .from('revisao_srs')
          .select('id, item_tipo, item_id, proxima_revisao')
          .eq('user_id', user.id)
          .lte('proxima_revisao', agora)
          .order('proxima_revisao', { ascending: true })
          .limit(200),
      ])

      if (respostasRes.error && srsRes.error) {
        console.error('[Revisao] Erro ao carregar respostas:', respostasRes.error.message)
        console.error('[Revisao] Erro ao carregar SRS:', srsRes.error.message)
        if (requisicaoRef.current !== reqId) return
        setStatus('error')
        setErro('Não foi possível carregar sua revisão agora.')
        return
      }

      if (respostasRes.error) {
        console.error('[Revisao] Erro ao carregar respostas:', respostasRes.error.message)
      }
      if (srsRes.error) {
        console.error('[Revisao] Erro ao carregar SRS:', srsRes.error.message)
      }

      const respostasErradas =
        (respostasRes.data as { id: string; questao_id: string; created_at: string }[] | null) ??
        []
      const srs = (srsRes.data as SrsItemResumo[] | null) ?? []

      // Mantém apenas o erro mais recente de cada questão (o mais antigo fica no histórico).
      const ultimoErroPorQuestao = new Map<string, string>()
      for (const resposta of respostasErradas) {
        if (!ultimoErroPorQuestao.has(resposta.questao_id)) {
          ultimoErroPorQuestao.set(resposta.questao_id, resposta.created_at)
        }
      }

      const idsQuestoes = [...ultimoErroPorQuestao.keys()]
      const questoesPorId = new Map<string, QuestaoResumo>()
      const materiasPorId = new Map<string, MateriaResumo>()

      if (idsQuestoes.length > 0) {
        const [questoesRes, materiasRes] = await Promise.all([
          supabase
            .from('questoes')
            .select('id, enunciado, assunto, materia_id')
            .in('id', idsQuestoes),
          supabase.from('materias').select('id, nome, cor'),
        ])

        if (questoesRes.error) {
          console.error('[Revisao] Erro ao carregar questões:', questoesRes.error.message)
        }
        if (materiasRes.error) {
          console.error('[Revisao] Erro ao carregar matérias:', materiasRes.error.message)
        }

        for (const questao of (questoesRes.data as QuestaoResumo[] | null) ?? []) {
          questoesPorId.set(questao.id, questao)
        }
        for (const materia of (materiasRes.data as MateriaResumo[] | null) ?? []) {
          materiasPorId.set(materia.id, materia)
        }
      }

      const erros: ErroCaderno[] = idsQuestoes.map((questaoId) => {
        const questao = questoesPorId.get(questaoId)
        const materia = questao ? materiasPorId.get(questao.materia_id) : undefined
        return {
          questaoId,
          erradoEm: ultimoErroPorQuestao.get(questaoId) ?? '',
          enunciado: questao?.enunciado ?? 'Enunciado indisponível no momento.',
          assunto: questao?.assunto ?? null,
          materiaNome: materia?.nome ?? null,
          materiaCor: materia?.cor ?? null,
        }
      })

      if (requisicaoRef.current !== reqId) return
      setDados({ erros, srs })
      setStatus('ready')
    } catch (error) {
      console.error('[Revisao] Falha inesperada ao carregar revisão:', error)
      if (requisicaoRef.current !== reqId) return
      setStatus('error')
      setErro('Não foi possível carregar sua revisão agora.')
    }
  }, [user])

  useEffect(() => {
    void carregar()
    return () => {
      requisicaoRef.current += 1
    }
  }, [carregar])

  const fecharSessao = useCallback(() => {
    setSessaoAberta(false)
    void carregar()
  }, [carregar])

  const contagemSrs = useMemo(() => {
    const contagem = { questao: 0, flashcard: 0, pares: 0 }
    if (!dados) return contagem
    for (const item of dados.srs) {
      if (item.item_tipo === 'questao') contagem.questao += 1
      else if (item.item_tipo === 'flashcard') contagem.flashcard += 1
      else if (item.item_tipo === 'pares') contagem.pares += 1
    }
    return contagem
  }, [dados])

  const materiaMaisFraca = useMemo(() => {
    if (!dados) return null
    const contagem = new Map<string, { nome: string; cor: string; erros: number }>()
    for (const item of dados.erros) {
      if (!item.materiaNome) continue
      const atual = contagem.get(item.materiaNome) ?? {
        nome: item.materiaNome,
        cor: item.materiaCor ?? '#10b981',
        erros: 0,
      }
      atual.erros += 1
      contagem.set(item.materiaNome, atual)
    }

    let pior: { nome: string; cor: string; erros: number } | null = null
    for (const item of contagem.values()) {
      if (!pior || item.erros > pior.erros) pior = item
    }
    return pior
  }, [dados])

  const carregando = status === 'loading'
  const erros = dados?.erros ?? []
  const totalSrs = dados?.srs.length ?? 0
  const errosVisiveis = mostrarTodos ? erros : erros.slice(0, ERROS_VISIVEIS)

  return (
    <div className="flex flex-col gap-6 pt-1">
      {/* Resumo */}
      <section aria-labelledby="revisao-titulo">
        <div className="mb-3 px-0.5">
          <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
            Repetição espaçada
          </p>
          <h2
            id="revisao-titulo"
            className="font-display text-xl leading-tight font-bold text-zinc-50"
          >
            Central de Revisão
          </h2>
        </div>

        <div className="grid grid-cols-2 gap-3">
          <SummaryCard
            icon={BookX}
            tone="red"
            label="Erros pendentes"
            value={
              carregando ? (
                <span className="skeleton inline-block h-9 w-12 rounded-lg align-middle" />
              ) : status === 'error' ? (
                '—'
              ) : (
                erros.length
              )
            }
            hint={erros.length === 1 ? 'questão no caderno' : 'no caderno de erros'}
          />
          <SummaryCard
            icon={Layers}
            tone="emerald"
            label="Flashcards para revisar"
            value={
              carregando ? (
                <span className="skeleton inline-block h-9 w-12 rounded-lg align-middle" />
              ) : status === 'error' ? (
                '—'
              ) : (
                contagemSrs.flashcard
              )
            }
            hint={
              status === 'error'
                ? 'indisponível agora'
                : contagemSrs.flashcard > 0
                  ? 'vencendo hoje'
                  : 'nada vencendo hoje'
            }
          />
          <SummaryCard
            wide
            icon={TrendingDown}
            tone="amber"
            label="Matéria mais fraca"
            value={
              carregando ? (
                <span className="skeleton inline-block h-6 w-32 rounded-lg align-middle" />
              ) : status === 'error' ? (
                '—'
              ) : materiaMaisFraca ? (
                materiaMaisFraca.nome
              ) : (
                'Sem dados ainda'
              )
            }
            hint={
              status === 'error'
                ? 'Não foi possível calcular agora'
                : materiaMaisFraca
                  ? `${materiaMaisFraca.erros} ${materiaMaisFraca.erros === 1 ? 'erro' : 'erros'} no caderno`
                  : 'Os erros do caderno apontam sua prioridade'
            }
            destaqueCor={materiaMaisFraca?.cor}
          />
        </div>

        {status === 'error' && (
          <div
            role="alert"
            className="mt-3 flex items-center justify-between gap-3 rounded-2xl border border-red-500/25 bg-red-500/[0.07] p-3.5 text-[13px] text-red-200"
          >
            <span className="flex items-center gap-2">
              <CircleAlert className="h-4 w-4 shrink-0 text-red-400" aria-hidden="true" />
              {erro ?? 'Não foi possível carregar sua revisão.'}
            </span>
            <button
              type="button"
              onClick={() => void carregar()}
              className="inline-flex h-9 shrink-0 items-center gap-1.5 rounded-xl border border-zinc-700 bg-zinc-900 px-3 text-xs font-semibold text-zinc-100 active:bg-zinc-800"
            >
              <RefreshCw className="h-3.5 w-3.5" aria-hidden="true" />
              Tentar de novo
            </button>
          </div>
        )}
      </section>

      {/* Itens vencendo no SRS */}
      <section
        aria-labelledby="srs-titulo"
        className="relative overflow-hidden rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-20 -right-16 h-48 w-48 rounded-full bg-emerald-500/10 blur-3xl"
        />
        <div className="relative">
          <div className="flex items-center gap-3">
            <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-emerald-500/30 bg-emerald-500/10 text-emerald-400">
              <RotateCcw className="h-5 w-5" aria-hidden="true" />
            </span>
            <div>
              <p className="text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                SRS
              </p>
              <h2 id="srs-titulo" className="font-display text-lg leading-tight font-bold text-zinc-50">
                Itens vencendo no SRS
              </h2>
            </div>
          </div>

          <div className="mt-4 flex items-baseline gap-2">
            <span className="font-display text-4xl leading-none font-bold text-zinc-50 tabular-nums">
              {carregando ? (
                <span className="skeleton inline-block h-9 w-12 rounded-lg align-middle" />
              ) : status === 'error' ? (
                '—'
              ) : (
                totalSrs
              )}
            </span>
            <span className="text-sm text-zinc-400">
              {status === 'error'
                ? 'fila indisponível agora'
                : totalSrs === 1
                  ? 'item pronto para revisar'
                  : 'itens prontos para revisar'}
            </span>
          </div>

          <div className="mt-4 grid grid-cols-3 gap-2.5">
            <MiniCount
              icon={ListChecks}
              label="Questões"
              value={contagemSrs.questao}
              loading={carregando || status === 'error'}
            />
            <MiniCount
              icon={Layers}
              label="Flashcards"
              value={contagemSrs.flashcard}
              loading={carregando || status === 'error'}
            />
            <MiniCount
              icon={Repeat}
              label="Pares"
              value={contagemSrs.pares}
              loading={carregando || status === 'error'}
            />
          </div>

          <motion.button
            type="button"
            whileTap={{ scale: 0.98 }}
            onClick={() => setSessaoAberta(true)}
            className="mt-5 flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(16,185,129,0.95)] transition-colors hover:bg-emerald-400 active:bg-emerald-400"
          >
            <RotateCcw className="h-4 w-4" aria-hidden="true" />
            Revisar Agora
          </motion.button>
          <p className="mt-3 text-center text-xs text-zinc-500">
            Sessão guiada com os erros do caderno e os itens vencidos no SRS.
          </p>
        </div>
      </section>

      {/* Caderno de Erros */}
      <section
        aria-labelledby="caderno-titulo"
        className="rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div className="flex items-center justify-between gap-3">
          <div className="flex items-center gap-3">
            <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-red-500/25 bg-red-500/10 text-red-400">
              <NotebookPen className="h-5 w-5" aria-hidden="true" />
            </span>
            <div>
              <p className="text-[10px] font-semibold tracking-[0.2em] text-red-400 uppercase">
                Caderno de erros
              </p>
              <h2
                id="caderno-titulo"
                className="font-display text-lg leading-tight font-bold text-zinc-50"
              >
                Para não errar de novo
              </h2>
            </div>
          </div>
          {!carregando && erros.length > 0 && (
            <span className="shrink-0 rounded-full border border-zinc-800 bg-zinc-950/60 px-2.5 py-1 text-[11px] font-semibold text-zinc-300">
              {erros.length}
            </span>
          )}
        </div>

        {carregando && (
          <div className="mt-4 space-y-3" role="status" aria-live="polite">
            <span className="sr-only">Carregando caderno de erros...</span>
            {[0, 1].map((i) => (
              <div key={i} aria-hidden="true" className="space-y-2 rounded-2xl bg-zinc-950/40 p-3">
                <div className="skeleton h-3 w-1/3 rounded-full" />
                <div className="skeleton h-3.5 w-full rounded-full" />
                <div className="skeleton h-3.5 w-2/3 rounded-full" />
              </div>
            ))}
          </div>
        )}

        {!carregando && status === 'ready' && erros.length === 0 && (
          <div className="mt-4 flex flex-col items-center rounded-2xl border border-dashed border-zinc-800 bg-zinc-950/40 px-4 py-7 text-center">
            <span className="flex h-12 w-12 items-center justify-center rounded-2xl border border-emerald-500/25 bg-emerald-500/10 text-emerald-400">
              <CircleCheck className="h-5 w-5" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              Nenhum erro pendente
            </p>
            <p className="mt-1 max-w-[16rem] text-sm leading-relaxed text-zinc-400">
              Quando você errar uma questão, ela cai aqui para ser revisada até virar acerto.
            </p>
          </div>
        )}

        {!carregando && status === 'ready' && erros.length > 0 && (
          <>
            <ul className="mt-3 divide-y divide-zinc-800/80">
              <AnimatePresence initial={false}>
                {errosVisiveis.map((item) => (
                  <motion.li
                    key={item.questaoId}
                    layout
                    initial={{ opacity: 0, y: 8 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0 }}
                    transition={{ duration: 0.2 }}
                    className="flex gap-3 py-3.5 first:pt-1 last:pb-0"
                  >
                    <span
                      aria-hidden="true"
                      className="mt-1.5 h-2 w-2 shrink-0 rounded-full"
                      style={{ backgroundColor: item.materiaCor ?? '#71717a' }}
                    />
                    <div className="min-w-0 flex-1">
                      <div className="flex flex-wrap items-center gap-x-2 gap-y-0.5 text-[11px] font-semibold tracking-wider uppercase">
                        <span style={{ color: item.materiaCor ?? '#a1a1aa' }}>
                          {item.materiaNome ?? 'Geral'}
                        </span>
                        {item.assunto && (
                          <span className="font-medium tracking-normal text-zinc-500 normal-case">
                            {item.assunto}
                          </span>
                        )}
                      </div>
                      <p className="mt-1 line-clamp-2 text-[13px] leading-relaxed text-zinc-300">
                        {item.enunciado}
                      </p>
                      {item.erradoEm && (
                        <p className="mt-1 text-[11px] text-zinc-500">
                          Último erro em {formatarData(item.erradoEm)}
                        </p>
                      )}
                    </div>
                  </motion.li>
                ))}
              </AnimatePresence>
            </ul>

            {erros.length > ERROS_VISIVEIS && (
              <button
                type="button"
                onClick={() => setMostrarTodos((valor) => !valor)}
                aria-expanded={mostrarTodos}
                className="mt-3 flex h-11 w-full items-center justify-center rounded-xl border border-zinc-800 bg-zinc-950/50 text-sm font-semibold text-zinc-300 transition-colors active:bg-zinc-800"
              >
                {mostrarTodos ? 'Mostrar menos' : `Ver todos os ${erros.length} erros`}
              </button>
            )}
          </>
        )}
      </section>

      <SessaoEstudo aberta={sessaoAberta} modo="revisao" onClose={fecharSessao} />
    </div>
  )
}

function SummaryCard({
  icon: Icon,
  tone,
  label,
  value,
  hint,
  wide = false,
  destaqueCor,
}: {
  icon: LucideIcon
  tone: Tone
  label: string
  value: ReactNode
  hint: string
  wide?: boolean
  destaqueCor?: string
}) {
  const t = TONES[tone]

  return (
    <motion.div
      whileTap={{ scale: 0.985 }}
      className={`rounded-3xl border border-b-[3px] border-zinc-800 bg-zinc-900 p-4 ${
        wide ? 'col-span-2 flex items-center gap-4' : 'flex h-full flex-col'
      }`}
      style={{ borderBottomColor: t.accent }}
    >
      {wide ? (
        <>
          <span
            className={`flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl border ${t.tile}`}
          >
            <Icon className="h-5 w-5" aria-hidden="true" />
          </span>
          <div className="min-w-0 flex-1">
            <p className="text-[11px] font-semibold tracking-[0.14em] text-zinc-400 uppercase">
              {label}
            </p>
            <p className="mt-1 flex items-center gap-2 truncate font-display text-xl leading-tight font-bold text-zinc-50">
              {destaqueCor && (
                <span
                  aria-hidden="true"
                  className="h-2 w-2 shrink-0 rounded-full"
                  style={{ backgroundColor: destaqueCor }}
                />
              )}
              <span className="truncate">{value}</span>
            </p>
            <p className="mt-1 truncate text-xs text-zinc-500">{hint}</p>
          </div>
        </>
      ) : (
        <>
          <div className="flex items-start justify-between gap-2">
            <p className="text-[11px] leading-snug font-semibold tracking-[0.12em] text-zinc-400 uppercase">
              {label}
            </p>
            <span
              className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-xl border ${t.tile}`}
            >
              <Icon className="h-4 w-4" aria-hidden="true" />
            </span>
          </div>
          <p className="mt-auto pt-3 font-display text-4xl leading-none font-bold text-zinc-50 tabular-nums">
            {value}
          </p>
          <p className="mt-2 text-xs text-zinc-500">{hint}</p>
        </>
      )}
    </motion.div>
  )
}

function MiniCount({
  icon: Icon,
  label,
  value,
  loading,
}: {
  icon: LucideIcon
  label: string
  value: number
  loading: boolean
}) {
  return (
    <div className="flex flex-col items-center rounded-2xl border border-zinc-800 bg-zinc-950/60 px-2 py-3 text-center">
      <Icon className="h-4 w-4 text-zinc-500" aria-hidden="true" />
      <span className="mt-1.5 font-display text-lg leading-none font-bold text-zinc-50 tabular-nums">
        {loading ? '–' : value}
      </span>
      <span className="mt-1 text-[10px] font-semibold tracking-wider text-zinc-500 uppercase">
        {label}
      </span>
    </div>
  )
}

