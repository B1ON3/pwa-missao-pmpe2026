import { useCallback, useEffect, useMemo, useRef, useState, type ReactNode } from 'react'
import { createPortal } from 'react-dom'
import { AnimatePresence, motion, type Variants } from 'framer-motion'
import {
  CircleAlert,
  CircleCheck,
  CircleX,
  ClipboardCheck,
  Clock,
  EyeOff,
  FileText,
  History,
  ListChecks,
  LoaderCircle,
  Play,
  RefreshCw,
  Shuffle,
  Siren,
  Timer,
  Trophy,
  X,
  type LucideIcon,
} from 'lucide-react'
import { useAuth } from '../contexts/AuthContext'
import { supabase } from '../lib/supabase'
import type { Simulado, SimuladoTentativa } from '../types/database'

type LoadStatus = 'loading' | 'ready' | 'error'

type SheetState =
  | { tipo: 'simulado'; simulado: Simulado }
  | { tipo: 'rapido' }
  | { tipo: 'vazio' }
  | null

const formatadorData = new Intl.DateTimeFormat('pt-BR', {
  day: '2-digit',
  month: 'short',
  year: 'numeric',
})

function formatarData(iso: string): string {
  const data = new Date(iso)
  if (Number.isNaN(data.getTime())) return ''
  return formatadorData.format(data).replace(/\./g, '').replace(/ de /g, ' ')
}

function formatarTempo(segundos: number): string {
  const total = Math.max(0, Math.round(segundos))
  const horas = Math.floor(total / 3600)
  const minutos = Math.floor((total % 3600) / 60)
  const segs = total % 60
  if (horas > 0) return `${horas}h ${String(minutos).padStart(2, '0')}min`
  return `${minutos}min ${String(segs).padStart(2, '0')}s`
}

const listVariants: Variants = {
  hidden: {},
  show: { transition: { staggerChildren: 0.06, delayChildren: 0.03 } },
}

const itemVariants: Variants = {
  hidden: { opacity: 0, y: 12 },
  show: { opacity: 1, y: 0, transition: { duration: 0.3, ease: [0.22, 1, 0.36, 1] } },
}

export default function Simulados() {
  const { user } = useAuth()

  const [simulados, setSimulados] = useState<Simulado[]>([])
  const [tentativas, setTentativas] = useState<SimuladoTentativa[]>([])
  const [status, setStatus] = useState<LoadStatus>('loading')
  const [erro, setErro] = useState<string | null>(null)
  const [sheet, setSheet] = useState<SheetState>(null)
  const requisicaoRef = useRef(0)

  const carregar = useCallback(async () => {
    if (!user) return
    const reqId = ++requisicaoRef.current

    setStatus('loading')
    setErro(null)

    try {
      const [simuladosRes, tentativasRes] = await Promise.all([
        supabase.from('simulados').select('*').order('created_at', { ascending: false }),
        supabase
          .from('simulado_tentativas')
          .select('*')
          .eq('user_id', user.id)
          .order('created_at', { ascending: false }),
      ])

      if (simuladosRes.error && tentativasRes.error) {
        console.error('[Simulados] Erro ao carregar simulados:', simuladosRes.error.message)
        console.error('[Simulados] Erro ao carregar tentativas:', tentativasRes.error.message)
        if (requisicaoRef.current !== reqId) return
        setStatus('error')
        setErro('Não foi possível carregar os simulados agora.')
        return
      }

      if (simuladosRes.error) {
        console.error('[Simulados] Erro ao carregar simulados:', simuladosRes.error.message)
      }
      if (tentativasRes.error) {
        console.error('[Simulados] Erro ao carregar tentativas:', tentativasRes.error.message)
      }

      if (requisicaoRef.current !== reqId) return
      setSimulados((simuladosRes.data as Simulado[] | null) ?? [])
      setTentativas((tentativasRes.data as SimuladoTentativa[] | null) ?? [])
      setStatus('ready')
    } catch (error) {
      console.error('[Simulados] Falha inesperada ao carregar:', error)
      if (requisicaoRef.current !== reqId) return
      setStatus('error')
      setErro('Não foi possível carregar os simulados agora.')
    }
  }, [user])

  useEffect(() => {
    void carregar()
    return () => {
      requisicaoRef.current += 1
    }
  }, [carregar])

  const fecharSheet = useCallback(() => setSheet(null), [])

  const simuladosPorId = useMemo(
    () => new Map(simulados.map((simulado) => [simulado.id, simulado])),
    [simulados],
  )

  const aprovacoes = useMemo(
    () => tentativas.filter((tentativa) => tentativa.aprovado).length,
    [tentativas],
  )

  function iniciarPrincipal() {
    const primeiro = simulados[0]
    if (primeiro) setSheet({ tipo: 'simulado', simulado: primeiro })
    else setSheet({ tipo: 'vazio' })
  }

  const sheetTitulo =
    sheet?.tipo === 'simulado'
      ? 'Modo Prova'
      : sheet?.tipo === 'rapido'
        ? 'Novo Simulado Rápido'
        : 'Nenhum simulado disponível'

  return (
    <div className="flex flex-col gap-6 pt-1">
      {/* Identidade do Modo Prova */}
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="inline-flex items-center gap-1.5 rounded-full border border-amber-500/30 bg-amber-500/10 px-3 py-1.5 text-[10px] font-bold tracking-[0.16em] text-amber-300 uppercase">
          <Siren className="h-3.5 w-3.5" aria-hidden="true" />
          Modo Prova • Instituto AOCP
        </span>
        <span className="text-[11px] font-medium text-zinc-500">Separado da trilha de estudo</span>
      </div>

      {/* Card de regras + CTA */}
      <section
        aria-labelledby="regras-simulado"
        className="relative overflow-hidden rounded-3xl border border-amber-500/20 bg-zinc-900"
      >
        <div aria-hidden="true" className="hazard-stripes h-1.5 w-full opacity-80" />
        <div className="p-5">
          <div className="flex items-center gap-3">
            <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-amber-500/30 bg-amber-500/10 text-amber-400">
              <ClipboardCheck className="h-5 w-5" aria-hidden="true" />
            </span>
            <div>
              <p className="text-[10px] font-semibold tracking-[0.2em] text-amber-400 uppercase">
                Regras do jogo
              </p>
              <h2
                id="regras-simulado"
                className="font-display text-xl leading-tight font-bold text-zinc-50"
              >
                Como funciona o simulado
              </h2>
            </div>
          </div>

          <ul className="mt-5 grid gap-3">
            <RuleRow
              icon={Timer}
              title="Cronômetro ativo"
              text="O tempo corre do início ao fim, como na prova real. Sem pausa."
            />
            <RuleRow
              icon={EyeOff}
              title="Sem gabarito na hora"
              text="Você responde tudo primeiro e só depois confere o resultado."
            />
            <RuleRow
              icon={Trophy}
              title="Veredito Passaria / Não"
              text="Sua nota é comparada com a nota de corte de cada simulado."
            />
          </ul>

          <div className="mt-5 flex flex-col gap-2.5">
            <motion.button
              type="button"
              whileTap={status === 'loading' ? undefined : { scale: 0.98 }}
              disabled={status === 'loading'}
              onClick={iniciarPrincipal}
              className="flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-amber-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(245,158,11,0.9)] transition-colors hover:bg-amber-400 active:bg-amber-400 disabled:opacity-60"
            >
              {status === 'loading' ? (
                <LoaderCircle className="h-5 w-5 animate-spin" aria-hidden="true" />
              ) : (
                <Play className="h-4 w-4 fill-current" aria-hidden="true" />
              )}
              Iniciar Simulado
            </motion.button>

            <motion.button
              type="button"
              whileTap={{ scale: 0.98 }}
              onClick={() => setSheet({ tipo: 'rapido' })}
              className="flex h-12 w-full items-center justify-center gap-2 rounded-2xl border border-zinc-700 bg-zinc-950/60 text-sm font-semibold text-zinc-200 transition-colors hover:border-zinc-600 active:bg-zinc-800"
            >
              <Shuffle className="h-4 w-4 text-amber-400" aria-hidden="true" />
              Novo Simulado Rápido
            </motion.button>
          </div>
        </div>
      </section>

      {status === 'error' && (
        <div
          role="alert"
          className="flex items-center justify-between gap-3 rounded-2xl border border-red-500/25 bg-red-500/[0.07] p-3.5 text-[13px] text-red-200"
        >
          <span className="flex items-center gap-2">
            <CircleAlert className="h-4 w-4 shrink-0 text-red-400" aria-hidden="true" />
            {erro ?? 'Não foi possível carregar os simulados.'}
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

      {/* Simulados disponíveis */}
      <section aria-labelledby="disponiveis-titulo">
        <div className="mb-3 flex items-end justify-between gap-3 px-0.5">
          <div>
            <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
              Central de provas
            </p>
            <h2
              id="disponiveis-titulo"
              className="font-display text-xl leading-tight font-bold text-zinc-50"
            >
              Simulados disponíveis
            </h2>
          </div>
          {status === 'ready' && simulados.length > 0 && (
            <span className="shrink-0 rounded-full border border-zinc-800 bg-zinc-900 px-2.5 py-1 text-[11px] font-semibold text-zinc-400">
              {simulados.length} {simulados.length === 1 ? 'prova' : 'provas'}
            </span>
          )}
        </div>

        {status === 'loading' && <SkeletonCards count={2} />}

        {status === 'ready' && simulados.length === 0 && (
          <div className="flex flex-col items-center rounded-3xl border border-dashed border-zinc-800 bg-zinc-900/50 px-5 py-8 text-center">
            <span className="flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900 text-zinc-500">
              <FileText className="h-5 w-5" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              Nenhum simulado disponível
            </p>
            <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
              Assim que um simulado for cadastrado na tabela{' '}
              <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                simulados
              </code>
              , ele aparece aqui com tempo limite e nota de corte.
            </p>
          </div>
        )}

        {status === 'ready' && simulados.length > 0 && (
          <motion.ul
            variants={listVariants}
            initial="hidden"
            animate="show"
            className="flex flex-col gap-3"
          >
            {simulados.map((simulado) => {
              const totalQuestoes = Array.isArray(simulado.questoes_ids)
                ? simulado.questoes_ids.length
                : 0
              return (
                <motion.li key={simulado.id} variants={itemVariants}>
                  <motion.div
                    whileTap={{ scale: 0.985 }}
                    className="rounded-3xl border border-zinc-800 bg-zinc-900 p-4"
                  >
                    <div className="flex items-start gap-3">
                      <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-amber-500/25 bg-amber-500/10 text-amber-400">
                        <FileText className="h-5 w-5" aria-hidden="true" />
                      </span>
                      <div className="min-w-0 flex-1">
                        <h3 className="font-display text-base leading-snug font-bold text-zinc-50">
                          {simulado.titulo}
                        </h3>
                        <div className="mt-2 flex flex-wrap items-center gap-x-3 gap-y-1.5 text-xs text-zinc-400">
                          <span className="inline-flex items-center gap-1">
                            <ListChecks className="h-3.5 w-3.5 text-zinc-500" aria-hidden="true" />
                            {totalQuestoes} {totalQuestoes === 1 ? 'questão' : 'questões'}
                          </span>
                          <span className="inline-flex items-center gap-1">
                            <Clock className="h-3.5 w-3.5 text-zinc-500" aria-hidden="true" />
                            {simulado.tempo_limite_min} min
                          </span>
                          <span className="inline-flex items-center gap-1">
                            <Trophy className="h-3.5 w-3.5 text-zinc-500" aria-hidden="true" />
                            Corte {simulado.nota_corte_pct}%
                          </span>
                        </div>
                      </div>
                    </div>

                    <motion.button
                      type="button"
                      whileTap={{ scale: 0.98 }}
                      onClick={() => setSheet({ tipo: 'simulado', simulado })}
                      className="mt-4 flex h-11 w-full items-center justify-center gap-2 rounded-xl border border-amber-500/30 bg-amber-500/10 text-sm font-semibold text-amber-300 transition-colors active:bg-amber-500/20"
                    >
                      <Play className="h-3.5 w-3.5 fill-current" aria-hidden="true" />
                      Iniciar
                    </motion.button>
                  </motion.div>
                </motion.li>
              )
            })}
          </motion.ul>
        )}
      </section>

      {/* Histórico */}
      <section aria-labelledby="historico-titulo">
        <div className="mb-3 flex items-end justify-between gap-3 px-0.5">
          <div>
            <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
              Seus resultados
            </p>
            <h2
              id="historico-titulo"
              className="font-display text-xl leading-tight font-bold text-zinc-50"
            >
              Histórico de provas
            </h2>
          </div>
          {status === 'ready' && tentativas.length > 0 && (
            <span className="shrink-0 rounded-full border border-zinc-800 bg-zinc-900 px-2.5 py-1 text-[11px] font-semibold text-zinc-400">
              {aprovacoes}/{tentativas.length} {tentativas.length === 1 ? 'aprovado' : 'aprovados'}
            </span>
          )}
        </div>

        {status === 'loading' && <SkeletonCards count={1} />}

        {status === 'ready' && tentativas.length === 0 && (
          <div className="flex flex-col items-center rounded-3xl border border-dashed border-zinc-800 bg-zinc-900/50 px-5 py-8 text-center">
            <span className="flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900 text-zinc-500">
              <History className="h-5 w-5" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              Nenhuma prova registrada
            </p>
            <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
              Quando você concluir seu primeiro simulado, o resultado e o veredito Passaria / Não
              passaria aparecem aqui.
            </p>
          </div>
        )}

        {status === 'ready' && tentativas.length > 0 && (
          <motion.ul
            variants={listVariants}
            initial="hidden"
            animate="show"
            className="flex flex-col gap-3"
          >
            {tentativas.map((tentativa) => {
              const simulado = simuladosPorId.get(tentativa.simulado_id)
              const pct =
                tentativa.total_questoes > 0
                  ? Math.round((tentativa.acertos / tentativa.total_questoes) * 100)
                  : 0
              const corte = simulado?.nota_corte_pct

              return (
                <motion.li
                  key={tentativa.id}
                  variants={itemVariants}
                  className={`rounded-3xl border p-4 ${
                    tentativa.aprovado
                      ? 'border-emerald-500/25 bg-emerald-500/[0.05]'
                      : 'border-red-500/25 bg-red-500/[0.05]'
                  }`}
                >
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <p className="truncate font-display text-sm leading-snug font-bold text-zinc-50">
                        {simulado?.titulo ?? 'Simulado'}
                      </p>
                      <p className="mt-0.5 text-[11px] text-zinc-500">
                        {formatarData(tentativa.created_at)}
                      </p>
                    </div>
                    <span
                      className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-bold ${
                        tentativa.aprovado
                          ? 'border-emerald-500/30 bg-emerald-500/10 text-emerald-300'
                          : 'border-red-500/30 bg-red-500/10 text-red-300'
                      }`}
                    >
                      {tentativa.aprovado ? (
                        <CircleCheck className="h-3.5 w-3.5" aria-hidden="true" />
                      ) : (
                        <CircleX className="h-3.5 w-3.5" aria-hidden="true" />
                      )}
                      {tentativa.aprovado ? 'Passaria' : 'Não passaria'}
                    </span>
                  </div>

                  <div className="mt-3 flex items-end justify-between gap-3">
                    <div>
                      <p className="font-display text-2xl leading-none font-bold text-zinc-50 tabular-nums">
                        {pct}%
                      </p>
                      <p className="mt-1.5 text-[11px] text-zinc-500">
                        {tentativa.acertos} de {tentativa.total_questoes} acertos
                        {typeof corte === 'number' ? ` • corte ${corte}%` : ''}
                      </p>
                    </div>
                    <div className="flex items-center gap-1 text-[11px] text-zinc-400">
                      <Timer className="h-3.5 w-3.5 text-zinc-500" aria-hidden="true" />
                      {formatarTempo(tentativa.tempo_gasto_seg)}
                    </div>
                  </div>

                  <div className="relative mt-3">
                    <div className="h-2 overflow-hidden rounded-full bg-zinc-800/80">
                      <motion.div
                        initial={{ width: 0 }}
                        animate={{ width: `${Math.min(Math.max(pct, 0), 100)}%` }}
                        transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
                        className={`h-full rounded-full ${
                          tentativa.aprovado ? 'bg-emerald-500' : 'bg-red-500'
                        }`}
                      />
                    </div>
                    {typeof corte === 'number' && (
                      <span
                        aria-hidden="true"
                        title={`Nota de corte: ${corte}%`}
                        className="absolute top-1/2 h-3.5 w-0.5 -translate-y-1/2 rounded-full bg-zinc-100/90"
                        style={{ left: `calc(${Math.min(Math.max(corte, 0), 100)}% - 1px)` }}
                      />
                    )}
                  </div>
                </motion.li>
              )
            })}
          </motion.ul>
        )}
      </section>

      {/* Painel do Modo Prova */}
      <Sheet open={sheet !== null} onClose={fecharSheet} title={sheetTitulo}>
        {sheet?.tipo === 'simulado' && (
          <div className="pb-1">
            <span className="inline-flex items-center gap-1.5 rounded-full border border-amber-500/30 bg-amber-500/10 px-2.5 py-1 text-[10px] font-bold tracking-[0.14em] text-amber-300 uppercase">
              <Siren className="h-3 w-3" aria-hidden="true" />
              Modo Prova • Instituto AOCP
            </span>
            <h4 className="mt-3 font-display text-xl leading-snug font-bold text-zinc-50">
              {sheet.simulado.titulo}
            </h4>

            <div className="mt-4 grid grid-cols-3 gap-2.5">
              <SheetStat
                icon={ListChecks}
                label="Questões"
                value={String(
                  Array.isArray(sheet.simulado.questoes_ids)
                    ? sheet.simulado.questoes_ids.length
                    : 0,
                )}
              />
              <SheetStat
                icon={Timer}
                label="Tempo"
                value={`${sheet.simulado.tempo_limite_min} min`}
              />
              <SheetStat
                icon={Trophy}
                label="Corte"
                value={`${sheet.simulado.nota_corte_pct}%`}
              />
            </div>

            <ul className="mt-4 space-y-2 text-[13px] leading-snug text-zinc-400">
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                O cronômetro começa junto com a prova e não pausa.
              </li>
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                Nada de gabarito durante a prova: só no resultado final.
              </li>
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                <span>
                  Com {sheet.simulado.nota_corte_pct}% ou mais de acerto, o veredito é{' '}
                  <strong className="font-semibold text-emerald-300">Passaria</strong>. Abaixo
                  disso, <strong className="font-semibold text-red-300">Não passaria</strong>.
                </span>
              </li>
            </ul>

            <p className="mt-4 rounded-2xl border border-zinc-800 bg-zinc-950/60 p-3.5 text-xs leading-relaxed text-zinc-400">
              A execução cronometrada deste simulado entra na próxima etapa. Ele já está cadastrado
              e pronto para receber suas respostas.
            </p>

            <button
              type="button"
              onClick={fecharSheet}
              className="mt-4 h-12 w-full rounded-2xl bg-amber-500 text-sm font-semibold text-zinc-950 transition-colors active:bg-amber-400"
            >
              Entendi
            </button>
          </div>
        )}

        {sheet?.tipo === 'rapido' && (
          <div className="pb-1">
            <div className="flex items-center gap-3 rounded-2xl border border-zinc-800 bg-zinc-950/50 p-3.5">
              <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-amber-500/25 bg-amber-500/10 text-amber-400">
                <Shuffle className="h-5 w-5" aria-hidden="true" />
              </span>
              <p className="text-[13px] leading-relaxed text-zinc-300">
                O app vai montar automaticamente um simulado enxuto com questões do banco, no estilo
                AOCP, para encaixar no seu dia.
              </p>
            </div>

            <ul className="mt-4 space-y-2.5 text-[13px] leading-snug text-zinc-400">
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                Seleção aleatória de questões do banco.
              </li>
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                Cronômetro ativo e sem gabarito durante a prova.
              </li>
              <li className="flex gap-2.5">
                <span
                  aria-hidden="true"
                  className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-amber-400"
                />
                Veredito Passaria / Não passaria pela nota de corte.
              </li>
            </ul>

            <p className="mt-4 rounded-2xl border border-zinc-800 bg-zinc-950/60 p-3.5 text-xs leading-relaxed text-zinc-400">
              A montagem e a execução do simulado rápido entram na próxima etapa.
            </p>

            <button
              type="button"
              onClick={fecharSheet}
              className="mt-4 h-12 w-full rounded-2xl bg-zinc-800 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-700"
            >
              Fechar
            </button>
          </div>
        )}

        {sheet?.tipo === 'vazio' && (
          <div className="flex flex-col items-center py-4 text-center">
            <span className="flex h-14 w-14 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-950/60 text-zinc-500">
              <FileText className="h-6 w-6" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              Nenhum simulado para iniciar agora
            </p>
            <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
              Quando um simulado for cadastrado na tabela{' '}
              <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                simulados
              </code>
              , ele aparece aqui. O Novo Simulado Rápido também chega na próxima etapa.
            </p>
            <button
              type="button"
              onClick={fecharSheet}
              className="mt-5 h-12 w-full rounded-2xl bg-zinc-800 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-700"
            >
              Fechar
            </button>
          </div>
        )}
      </Sheet>
    </div>
  )
}

function RuleRow({
  icon: Icon,
  title,
  text,
}: {
  icon: LucideIcon
  title: string
  text: string
}) {
  return (
    <li className="flex items-start gap-3">
      <span className="mt-0.5 flex h-9 w-9 shrink-0 items-center justify-center rounded-xl border border-zinc-800 bg-zinc-950/60 text-amber-400">
        <Icon className="h-4 w-4" aria-hidden="true" />
      </span>
      <div className="min-w-0">
        <p className="text-sm font-semibold text-zinc-100">{title}</p>
        <p className="mt-0.5 text-[13px] leading-snug text-zinc-400">{text}</p>
      </div>
    </li>
  )
}

function SheetStat({
  icon: Icon,
  label,
  value,
}: {
  icon: LucideIcon
  label: string
  value: string
}) {
  return (
    <div className="rounded-2xl border border-zinc-800 bg-zinc-950/60 px-2 py-3 text-center">
      <Icon className="mx-auto h-4 w-4 text-amber-400" aria-hidden="true" />
      <p className="mt-1.5 font-display text-base leading-none font-bold text-zinc-50">{value}</p>
      <p className="mt-1 text-[10px] font-semibold tracking-wider text-zinc-500 uppercase">
        {label}
      </p>
    </div>
  )
}

function SkeletonCards({ count }: { count: number }) {
  return (
    <div role="status" aria-live="polite" className="flex flex-col gap-3">
      <span className="sr-only">Carregando simulados...</span>
      {Array.from({ length: count }).map((_, index) => (
        <div
          key={index}
          aria-hidden="true"
          className="rounded-3xl border border-zinc-800/80 bg-zinc-900 p-4"
        >
          <div className="flex items-start gap-3">
            <div className="skeleton h-11 w-11 shrink-0 rounded-2xl" />
            <div className="flex-1 space-y-2.5">
              <div className="skeleton h-4 w-2/3 rounded-full" />
              <div className="skeleton h-3 w-1/2 rounded-full" />
            </div>
          </div>
          <div className="skeleton mt-4 h-11 w-full rounded-xl" />
        </div>
      ))}
    </div>
  )
}

function Sheet({
  open,
  onClose,
  title,
  children,
}: {
  open: boolean
  onClose: () => void
  title: string
  children: ReactNode
}) {
  useEffect(() => {
    if (!open) return

    const handleKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') onClose()
    }
    const previousOverflow = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    window.addEventListener('keydown', handleKey)

    return () => {
      window.removeEventListener('keydown', handleKey)
      document.body.style.overflow = previousOverflow
    }
  }, [open, onClose])

  return createPortal(
    <AnimatePresence>
      {open && (
        <div className="fixed inset-0 z-50 flex items-end justify-center">
          <motion.button
            type="button"
            aria-label="Fechar painel"
            onClick={onClose}
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.2 }}
            className="absolute inset-0 cursor-default bg-black/70 backdrop-blur-sm"
          />
          <motion.div
            role="dialog"
            aria-modal="true"
            aria-label={title}
            initial={{ y: '100%' }}
            animate={{ y: 0 }}
            exit={{ y: '100%' }}
            transition={{ type: 'spring', stiffness: 380, damping: 36 }}
            className="relative z-10 w-full max-w-md rounded-t-[28px] border-x border-t border-zinc-800 bg-zinc-900 shadow-2xl"
            style={{ paddingBottom: 'calc(env(safe-area-inset-bottom) + 1rem)' }}
          >
            <span
              aria-hidden="true"
              className="absolute top-2.5 left-1/2 h-1 w-10 -translate-x-1/2 rounded-full bg-zinc-700"
            />
            <div className="flex items-center justify-between gap-3 px-5 pt-5 pb-2">
              <h3 className="font-display text-lg font-bold text-zinc-50">{title}</h3>
              <button
                type="button"
                onClick={onClose}
                aria-label="Fechar"
                className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-zinc-800 bg-zinc-950/60 text-zinc-400 transition-colors active:bg-zinc-800"
              >
                <X className="h-4 w-4" aria-hidden="true" />
              </button>
            </div>
            <div className="max-h-[68dvh] overflow-y-auto px-5 pt-2 pb-1">{children}</div>
          </motion.div>
        </div>
      )}
    </AnimatePresence>,
    document.body,
  )
}
