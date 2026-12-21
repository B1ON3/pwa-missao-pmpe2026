import { useCallback, useEffect, useState } from 'react'
import { AnimatePresence, motion, type Variants } from 'framer-motion'
import {
  ArrowRight,
  BookOpen,
  Check,
  ChevronDown,
  CircleAlert,
  Layers,
  ListChecks,
  Play,
  RefreshCw,
  Sparkles,
  Target,
  type LucideIcon,
} from 'lucide-react'
import { useAuth } from '../contexts/AuthContext'
import SessaoEstudo, { type ModoSessao } from '../components/SessaoEstudo'
import { supabase } from '../lib/supabase'
import type { Materia } from '../types/database'

const META_QUESTOES = 10
const META_FLASHCARDS = 5

type LoadStatus = 'loading' | 'ready' | 'error'

interface ProgressoDiario {
  questoes: number
  flashcards: number
}

function inicioDoDiaISO(): string {
  const agora = new Date()
  return new Date(agora.getFullYear(), agora.getMonth(), agora.getDate()).toISOString()
}

/** Converte #RGB/#RRGGBB em rgba; se a cor não for hex, devolve a própria cor. */
function comAlpha(cor: string, alpha: number): string {
  const hex = cor.trim().replace('#', '')
  const full =
    hex.length === 3
      ? hex
          .split('')
          .map((c) => c + c)
          .join('')
      : hex
  if (/^[0-9a-fA-F]{6}$/.test(full)) {
    const r = parseInt(full.slice(0, 2), 16)
    const g = parseInt(full.slice(2, 4), 16)
    const b = parseInt(full.slice(4, 6), 16)
    return `rgba(${r}, ${g}, ${b}, ${alpha})`
  }
  return cor
}

const listVariants: Variants = {
  hidden: {},
  show: { transition: { staggerChildren: 0.06, delayChildren: 0.04 } },
}

const itemVariants: Variants = {
  hidden: { opacity: 0, y: 14 },
  show: {
    opacity: 1,
    y: 0,
    transition: { duration: 0.32, ease: [0.22, 1, 0.36, 1] },
  },
}

export default function Aprender() {
  const { user } = useAuth()

  const [materias, setMaterias] = useState<Materia[]>([])
  const [status, setStatus] = useState<LoadStatus>('loading')
  const [erro, setErro] = useState<string | null>(null)
  const [expandidaId, setExpandidaId] = useState<string | null>(null)
  const [progresso, setProgresso] = useState<ProgressoDiario>({ questoes: 0, flashcards: 0 })
  const [progressoCarregando, setProgressoCarregando] = useState(true)
  const [versaoProgresso, setVersaoProgresso] = useState(0)

  // Sessão guiada (trilha geral ou filtrada por matéria)
  const [sessaoAberta, setSessaoAberta] = useState(false)
  const [sessaoModo, setSessaoModo] = useState<ModoSessao>('trilha')
  const [sessaoMateria, setSessaoMateria] = useState<Materia | null>(null)

  const abrirTrilhaGeral = useCallback(() => {
    setSessaoMateria(null)
    setSessaoModo('trilha')
    setSessaoAberta(true)
  }, [])

  const abrirTrilhaDaMateria = useCallback((materia: Materia) => {
    setSessaoMateria(materia)
    setSessaoModo('trilha')
    setSessaoAberta(true)
  }, [])

  const fecharSessao = useCallback(() => {
    setSessaoAberta(false)
    setVersaoProgresso((valor) => valor + 1)
  }, [])

  const carregarMaterias = useCallback(async () => {
    setStatus('loading')
    setErro(null)
    try {
      const { data, error } = await supabase
        .from('materias')
        .select('*')
        .order('ordem', { ascending: true })

      if (error) {
        console.error('[Aprender] Erro ao carregar matérias:', error.message)
        setStatus('error')
        setErro('Não foi possível carregar as matérias agora.')
        return
      }

      setMaterias((data as Materia[] | null) ?? [])
      setStatus('ready')
    } catch (error) {
      console.error('[Aprender] Falha inesperada ao carregar matérias:', error)
      setStatus('error')
      setErro('Não foi possível carregar as matérias agora.')
    }
  }, [])

  useEffect(() => {
    void carregarMaterias()
  }, [carregarMaterias])

  // Progresso da missão diária (questões respondidas e flashcards revisados hoje)
  useEffect(() => {
    if (!user) return
    let cancelled = false
    const desde = inicioDoDiaISO()
    setProgressoCarregando(true)

    Promise.all([
      supabase
        .from('respostas_usuario')
        .select('id', { count: 'exact', head: true })
        .eq('user_id', user.id)
        .gte('created_at', desde),
      supabase
        .from('revisao_srs')
        .select('id', { count: 'exact', head: true })
        .eq('user_id', user.id)
        .eq('item_tipo', 'flashcard')
        .gte('updated_at', desde),
    ])
      .then(([respostasRes, srsRes]) => {
        if (cancelled) return
        if (respostasRes.error) {
          console.error('[Aprender] Erro ao contar respostas de hoje:', respostasRes.error.message)
        }
        if (srsRes.error) {
          console.error('[Aprender] Erro ao contar flashcards de hoje:', srsRes.error.message)
        }
        setProgresso({
          questoes: respostasRes.count ?? 0,
          flashcards: srsRes.count ?? 0,
        })
        setProgressoCarregando(false)
      })
      .catch((error: unknown) => {
        console.error('[Aprender] Falha ao carregar progresso diário:', error)
        if (!cancelled) setProgressoCarregando(false)
      })

    return () => {
      cancelled = true
    }
  }, [user, versaoProgresso])

  const questoesFeitas = Math.min(progresso.questoes, META_QUESTOES)
  const flashcardsFeitos = Math.min(progresso.flashcards, META_FLASHCARDS)
  const metaBatida = questoesFeitas >= META_QUESTOES && flashcardsFeitos >= META_FLASHCARDS

  return (
    <div className="flex flex-col gap-8 pt-1">
      {/* Missão Diária */}
      <section
        aria-labelledby="missao-diaria-titulo"
        className="relative overflow-hidden rounded-3xl border border-emerald-500/25 bg-zinc-900 p-5"
      >
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-24 -right-16 h-56 w-56 rounded-full bg-emerald-500/15 blur-3xl"
        />
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-emerald-400/60 to-transparent"
        />

        <div className="relative">
          <div className="flex items-start justify-between gap-3">
            <div className="flex items-center gap-3">
              <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-emerald-500/30 bg-emerald-500/10 text-emerald-400">
                <Target className="h-5 w-5" aria-hidden="true" />
              </span>
              <div>
                <p className="text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                  Missão diária
                </p>
                <h2
                  id="missao-diaria-titulo"
                  className="font-display text-xl leading-tight font-bold text-zinc-50"
                >
                  Treino de hoje
                </h2>
              </div>
            </div>

            <span
              className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[10px] font-bold tracking-wider uppercase ${
                metaBatida
                  ? 'border-emerald-500/30 bg-emerald-500/10 text-emerald-300'
                  : 'border-zinc-700/80 bg-zinc-950/60 text-zinc-400'
              }`}
            >
              {metaBatida ? (
                <>
                  <Check className="h-3 w-3" aria-hidden="true" />
                  Cumprida
                </>
              ) : (
                'Todo dia'
              )}
            </span>
          </div>

          <p className="mt-3 text-sm leading-relaxed text-zinc-400">
            Constância vence prova difícil. Bata a meta de hoje antes de qualquer desculpa.
          </p>

          <div className="mt-5 grid gap-3">
            <GoalRow
              icon={ListChecks}
              label="Questões"
              atual={progresso.questoes}
              meta={META_QUESTOES}
              loading={progressoCarregando}
            />
            <GoalRow
              icon={Layers}
              label="Flashcards"
              atual={progresso.flashcards}
              meta={META_FLASHCARDS}
              loading={progressoCarregando}
            />
          </div>

          <p className="mt-4 flex items-center gap-1.5 text-xs text-zinc-400">
            <Sparkles className="h-3.5 w-3.5 shrink-0 text-amber-400" aria-hidden="true" />
            Bata a meta para manter o streak aceso.
          </p>

          <motion.button
            type="button"
            whileTap={{ scale: 0.98 }}
            onClick={abrirTrilhaGeral}
            className="mt-4 flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(16,185,129,0.95)] transition-colors hover:bg-emerald-400 active:bg-emerald-400"
          >
            <Play className="h-4 w-4 fill-current" aria-hidden="true" />
            Começar Trilha
            <ArrowRight className="h-4 w-4" aria-hidden="true" />
          </motion.button>

          <p className="mt-3 text-center text-xs text-zinc-500">
            Até 10 itens por sessão: questões, flashcards e pares.
          </p>
        </div>
      </section>

      {/* Jornadas por Matéria */}
      <section aria-labelledby="jornadas-titulo">
        <div className="mb-3 flex items-end justify-between gap-3 px-0.5">
          <div>
            <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
              Trilha por matéria
            </p>
            <h2
              id="jornadas-titulo"
              className="font-display text-xl leading-tight font-bold text-zinc-50"
            >
              Jornadas por Matéria
            </h2>
          </div>
          {status === 'ready' && materias.length > 0 && (
            <span className="shrink-0 rounded-full border border-zinc-800 bg-zinc-900 px-2.5 py-1 text-[11px] font-semibold text-zinc-400">
              {materias.length} {materias.length === 1 ? 'matéria' : 'matérias'}
            </span>
          )}
        </div>

        {status === 'loading' && <SkeletonList />}

        {status === 'error' && (
          <div className="flex flex-col items-center rounded-3xl border border-red-500/25 bg-red-500/[0.06] px-5 py-8 text-center">
            <span className="flex h-12 w-12 items-center justify-center rounded-2xl border border-red-500/25 bg-red-500/10 text-red-400">
              <CircleAlert className="h-5 w-5" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              As matérias não carregaram
            </p>
            <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
              {erro ?? 'Confira sua conexão e tente novamente.'}
            </p>
            <button
              type="button"
              onClick={() => void carregarMaterias()}
              className="mt-4 inline-flex h-11 items-center justify-center gap-2 rounded-xl border border-zinc-700 bg-zinc-900 px-4 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-800"
            >
              <RefreshCw className="h-4 w-4" aria-hidden="true" />
              Tentar novamente
            </button>
          </div>
        )}

        {status === 'ready' && materias.length === 0 && (
          <div className="flex flex-col items-center rounded-3xl border border-dashed border-zinc-800 bg-zinc-900/50 px-5 py-9 text-center">
            <span className="flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900 text-zinc-500">
              <BookOpen className="h-5 w-5" aria-hidden="true" />
            </span>
            <p className="mt-3 font-display text-base font-bold text-zinc-100">
              Nenhuma matéria por aqui ainda
            </p>
            <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
              As jornadas aparecem assim que as matérias forem cadastradas na tabela{' '}
              <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                materias
              </code>{' '}
              do Supabase.
            </p>
            <button
              type="button"
              onClick={() => void carregarMaterias()}
              className="mt-4 inline-flex h-11 items-center justify-center gap-2 rounded-xl border border-zinc-700 bg-zinc-900 px-4 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-800"
            >
              <RefreshCw className="h-4 w-4" aria-hidden="true" />
              Recarregar
            </button>
          </div>
        )}

        {status === 'ready' && materias.length > 0 && (
          <motion.ul
            variants={listVariants}
            initial="hidden"
            animate="show"
            className="flex flex-col gap-3"
          >
            {materias.map((materia) => (
              <MateriaCard
                key={materia.id}
                materia={materia}
                aberto={expandidaId === materia.id}
                onToggle={() =>
                  setExpandidaId((atual) => (atual === materia.id ? null : materia.id))
                }
                onEstudar={() => abrirTrilhaDaMateria(materia)}
              />
            ))}
          </motion.ul>
        )}
      </section>

      <SessaoEstudo
        aberta={sessaoAberta}
        modo={sessaoModo}
        materiaId={sessaoModo === 'trilha' ? sessaoMateria?.id : undefined}
        materiaNome={sessaoModo === 'trilha' ? sessaoMateria?.nome : undefined}
        onClose={fecharSessao}
      />
    </div>
  )
}

function GoalRow({
  icon: Icon,
  label,
  atual,
  meta,
  loading = false,
}: {
  icon: LucideIcon
  label: string
  atual: number
  meta: number
  loading?: boolean
}) {
  const capped = Math.min(atual, meta)
  const pct = meta > 0 && !loading ? Math.round((capped / meta) * 100) : 0
  const done = !loading && capped >= meta

  return (
    <div className="rounded-2xl border border-zinc-800/90 bg-zinc-950/60 p-3.5">
      <div className="flex items-center justify-between gap-3">
        <div className="flex items-center gap-2.5">
          <span
            className={`flex h-8 w-8 items-center justify-center rounded-xl border ${
              done
                ? 'border-emerald-500/30 bg-emerald-500/15 text-emerald-400'
                : 'border-zinc-800 bg-zinc-900 text-zinc-400'
            }`}
          >
            {done ? (
              <Check className="h-4 w-4" aria-hidden="true" />
            ) : (
              <Icon className="h-4 w-4" aria-hidden="true" />
            )}
          </span>
          <span className="text-sm font-medium text-zinc-200">{label}</span>
        </div>
        <span className="font-display text-sm font-bold text-zinc-100 tabular-nums">
          {loading ? (
            <span className="skeleton inline-block h-4 w-10 rounded-md align-middle" />
          ) : (
            <>
              {capped}
              <span className="text-zinc-500">/{meta}</span>
            </>
          )}
        </span>
      </div>

      <div
        role="progressbar"
        aria-label={`${label} concluídas hoje`}
        aria-valuemin={0}
        aria-valuemax={meta}
        aria-valuenow={loading ? 0 : capped}
        className="mt-3 h-2 overflow-hidden rounded-full bg-zinc-800/80"
      >
        <motion.div
          className={`h-full rounded-full ${done ? 'bg-emerald-400' : 'bg-emerald-500'}`}
          initial={{ width: 0 }}
          animate={{ width: `${pct}%` }}
          transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
        />
      </div>
    </div>
  )
}

function MateriaCard({
  materia,
  aberto,
  onToggle,
  onEstudar,
}: {
  materia: Materia
  aberto: boolean
  onToggle: () => void
  onEstudar: () => void
}) {
  const cor = materia.cor?.trim() || '#10b981'

  return (
    <motion.li variants={itemVariants}>
      <motion.div
        whileTap={{ scale: 0.985 }}
        className="relative overflow-hidden rounded-3xl border border-zinc-800 bg-zinc-900 transition-colors"
        style={{ borderColor: aberto ? comAlpha(cor, 0.45) : undefined }}
      >
        <span
          aria-hidden="true"
          className="absolute top-4 bottom-4 left-0 w-1 rounded-r-full"
          style={{ backgroundColor: cor }}
        />

        <button
          type="button"
          onClick={onToggle}
          aria-expanded={aberto}
          className="flex w-full items-center gap-3.5 p-4 pl-5 text-left"
        >
          <span
            className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl border"
            style={{
              backgroundColor: comAlpha(cor, 0.14),
              borderColor: comAlpha(cor, 0.35),
              color: cor,
            }}
          >
            <BookOpen className="h-[22px] w-[22px]" aria-hidden="true" />
          </span>

          <span className="min-w-0 flex-1">
            <span className="block truncate font-display text-base font-bold text-zinc-50">
              {materia.nome}
            </span>
            <span className="mt-1 flex items-center gap-2 text-xs text-zinc-400">
              <span className="inline-flex items-center gap-1.5">
                <span
                  className="h-1.5 w-1.5 rounded-full"
                  style={{ backgroundColor: cor }}
                  aria-hidden="true"
                />
                Peso {materia.peso}
              </span>
              <span className="h-1 w-1 rounded-full bg-zinc-700" aria-hidden="true" />
              <span>Trilha da matéria</span>
            </span>
          </span>

          <motion.span
            animate={{ rotate: aberto ? 180 : 0 }}
            transition={{ duration: 0.2 }}
            className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full border border-zinc-800 bg-zinc-950/60 text-zinc-400"
            aria-hidden="true"
          >
            <ChevronDown className="h-4 w-4" />
          </motion.span>
        </button>

        <AnimatePresence initial={false}>
          {aberto && (
            <motion.div
              key="detalhe"
              initial={{ height: 0, opacity: 0 }}
              animate={{ height: 'auto', opacity: 1 }}
              exit={{ height: 0, opacity: 0 }}
              transition={{ duration: 0.25, ease: 'easeOut' }}
              className="overflow-hidden"
            >
              <div className="border-t border-zinc-800/80 px-5 pt-3.5 pb-4">
                <p className="flex items-center gap-2 text-xs font-semibold" style={{ color: cor }}>
                  <span
                    className="h-1.5 w-1.5 rounded-full"
                    style={{ backgroundColor: cor }}
                    aria-hidden="true"
                  />
                  Peso {materia.peso} no edital • {materia.nome}
                </p>
                <p className="mt-2 text-[13px] leading-relaxed text-zinc-400">
                  Monte uma sessão com até 10 questões, flashcards e exercícios de pares desta
                  matéria. Cada item concluído rende XP e entra na sua repetição espaçada.
                </p>
                <motion.button
                  type="button"
                  whileTap={{ scale: 0.98 }}
                  onClick={onEstudar}
                  className="mt-3.5 flex h-12 w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-sm font-semibold text-zinc-950 shadow-[0_14px_30px_-16px_rgba(16,185,129,0.95)] transition-colors hover:bg-emerald-400 active:bg-emerald-400"
                >
                  <Play className="h-4 w-4 fill-current" aria-hidden="true" />
                  Estudar esta matéria
                </motion.button>
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </motion.div>
    </motion.li>
  )
}

function SkeletonList() {
  return (
    <div role="status" aria-live="polite" className="flex flex-col gap-3">
      <span className="sr-only">Carregando matérias...</span>
      {[0, 1, 2, 3].map((i) => (
        <div
          key={i}
          aria-hidden="true"
          className="flex items-center gap-3.5 rounded-3xl border border-zinc-800/80 bg-zinc-900 p-4 pl-5"
        >
          <div className="skeleton h-12 w-12 shrink-0 rounded-2xl" />
          <div className="flex-1 space-y-2.5">
            <div className="skeleton h-4 w-1/2 rounded-full" />
            <div className="skeleton h-3 w-1/3 rounded-full" />
          </div>
          <div className="skeleton h-8 w-8 shrink-0 rounded-full" />
        </div>
      ))}
    </div>
  )
}
