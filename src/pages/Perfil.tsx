import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { AnimatePresence, motion } from 'framer-motion'
import {
  CircleAlert,
  Crown,
  Flame,
  LoaderCircle,
  LogOut,
  RefreshCw,
  ShieldCheck,
  Swords,
  Trophy,
  User,
  Zap,
  type LucideIcon,
} from 'lucide-react'
import { useAuth } from '../contexts/AuthContext'
import { supabase } from '../lib/supabase'
import { streakAtivo } from '../lib/streak'
import type {
  Materia,
  Profile,
  Questao,
  RespostaUsuario,
} from '../types/database'

type LoadStatus = 'loading' | 'ready' | 'error'

interface MateriaStats {
  materia: Materia
  total: number
  acertos: number
  pct: number
}

interface StatusScore {
  rotulo: string
  classe: string
  descricao: string
}

const numberFormatter = new Intl.NumberFormat('pt-BR')

function normalizar(texto: string): string {
  return texto
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()
}

function perfilCorresponde(perfil: Profile, alvo: string): boolean {
  const alvoNormalizado = normalizar(alvo)
  const nome = normalizar(perfil.nome ?? '')
  const apelido = normalizar(perfil.apelido ?? '')
  const tokens = `${nome} ${apelido}`.split(/\s+/).filter(Boolean)
  return tokens.includes(alvoNormalizado) || nome.includes(alvoNormalizado) || apelido.includes(alvoNormalizado)
}

function classificarScore(score: number, temRespostas: boolean): StatusScore {
  if (!temRespostas) {
    return {
      rotulo: 'Sem dados',
      classe: 'border-zinc-700 bg-zinc-800/60 text-zinc-300',
      descricao: 'Responda questões para começar a calcular seu score de aprovação.',
    }
  }
  if (score >= 85) {
    return {
      rotulo: 'Ritmo de aprovação',
      classe: 'border-emerald-500/30 bg-emerald-500/10 text-emerald-300',
      descricao: 'Aproveitamento excelente. Mantenha o ritmo e foque no que ainda escorrega.',
    }
  }
  if (score >= 70) {
    return {
      rotulo: 'No caminho certo',
      classe: 'border-emerald-500/30 bg-emerald-500/10 text-emerald-300',
      descricao: 'Você está brigando bem acima da média. Continue subindo o nível.',
    }
  }
  if (score >= 50) {
    return {
      rotulo: 'Aquecendo os motores',
      classe: 'border-amber-500/30 bg-amber-500/10 text-amber-300',
      descricao: 'Já está no jogo. Reforce as matérias com menor percentual de acerto.',
    }
  }
  return {
    rotulo: 'Precisa reforçar',
    classe: 'border-red-500/30 bg-red-500/10 text-red-300',
    descricao: 'Foco no básico: revise o caderno de erros e refaça questões das matérias mais fracas.',
  }
}

function montarLegendaDuelo(bione: Profile | null, duda: Profile | null): string {
  if (!bione || !duda) return 'Os dois precisam ter perfil cadastrado para o placar valer.'
  if (bione.pontos_totais === duda.pontos_totais) {
    return 'Empate técnico. Quem treinar mais hoje assume a liderança.'
  }
  const lider = bione.pontos_totais > duda.pontos_totais ? bione : duda
  const diferenca = Math.abs(bione.pontos_totais - duda.pontos_totais)
  const primeiroNome = (lider.nome || 'O líder').trim().split(/\s+/)[0]
  return `${primeiroNome} está na frente por ${numberFormatter.format(diferenca)} XP.`
}

export default function Perfil() {
  const { user, profile, profileLoading, signOut, refreshProfile } = useAuth()

  const [perfis, setPerfis] = useState<Profile[]>([])
  const [materias, setMaterias] = useState<Materia[]>([])
  const [respostas, setRespostas] = useState<RespostaUsuario[]>([])
  const [questoes, setQuestoes] = useState<Pick<Questao, 'id' | 'materia_id'>[]>([])
  const [status, setStatus] = useState<LoadStatus>('loading')
  const [erro, setErro] = useState<string | null>(null)
  const [sairAberto, setSairAberto] = useState(false)
  const [saindo, setSaindo] = useState(false)
  const requisicaoRef = useRef(0)

  // Mantém o profile do contexto fresco ao abrir a aba.
  useEffect(() => {
    void refreshProfile()
  }, [refreshProfile])

  const carregar = useCallback(async () => {
    if (!user) return
    const reqId = ++requisicaoRef.current

    setStatus('loading')
    setErro(null)

    try {
      const [perfisRes, materiasRes, respostasRes, questoesRes] = await Promise.all([
        supabase.from('profiles').select('*').order('pontos_totais', { ascending: false }),
        supabase.from('materias').select('*').order('ordem', { ascending: true }),
        supabase.from('respostas_usuario').select('*').eq('user_id', user.id),
        supabase.from('questoes').select('id, materia_id'),
      ])

      if (respostasRes.error && materiasRes.error) {
        console.error('[Perfil] Erro ao carregar respostas:', respostasRes.error.message)
        console.error('[Perfil] Erro ao carregar matérias:', materiasRes.error.message)
        if (requisicaoRef.current !== reqId) return
        setStatus('error')
        setErro('Não foi possível carregar seu desempenho agora.')
        return
      }

      if (perfisRes.error) console.error('[Perfil] Erro ao carregar perfis:', perfisRes.error.message)
      if (materiasRes.error) {
        console.error('[Perfil] Erro ao carregar matérias:', materiasRes.error.message)
      }
      if (respostasRes.error) {
        console.error('[Perfil] Erro ao carregar respostas:', respostasRes.error.message)
      }
      if (questoesRes.error) {
        console.error('[Perfil] Erro ao carregar questões:', questoesRes.error.message)
      }

      if (requisicaoRef.current !== reqId) return
      setPerfis((perfisRes.data as Profile[] | null) ?? [])
      setMaterias((materiasRes.data as Materia[] | null) ?? [])
      setRespostas((respostasRes.data as RespostaUsuario[] | null) ?? [])
      setQuestoes((questoesRes.data as Pick<Questao, 'id' | 'materia_id'>[] | null) ?? [])
      setStatus('ready')
    } catch (error) {
      console.error('[Perfil] Falha inesperada ao carregar desempenho:', error)
      if (requisicaoRef.current !== reqId) return
      setStatus('error')
      setErro('Não foi possível carregar seu desempenho agora.')
    }
  }, [user])

  useEffect(() => {
    void carregar()
    return () => {
      requisicaoRef.current += 1
    }
  }, [carregar])

  // Bloqueia scroll e fecha com Esc enquanto o diálogo de saída está aberto.
  useEffect(() => {
    if (!sairAberto) return
    const handleKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape' && !saindo) setSairAberto(false)
    }
    const previousOverflow = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    window.addEventListener('keydown', handleKey)
    return () => {
      window.removeEventListener('keydown', handleKey)
      document.body.style.overflow = previousOverflow
    }
  }, [sairAberto, saindo])

  const estatisticas = useMemo(() => {
    const totalRespostas = respostas.length
    const totalAcertos = respostas.filter((resposta) => resposta.acertou).length

    const materiaDaQuestao = new Map(questoes.map((questao) => [questao.id, questao.materia_id]))
    const porMateria = new Map<string, { total: number; acertos: number }>()

    for (const resposta of respostas) {
      const materiaId = materiaDaQuestao.get(resposta.questao_id)
      if (!materiaId) continue
      const atual = porMateria.get(materiaId) ?? { total: 0, acertos: 0 }
      atual.total += 1
      if (resposta.acertou) atual.acertos += 1
      porMateria.set(materiaId, atual)
    }

    const stats: MateriaStats[] = materias.map((materia) => {
      const dados = porMateria.get(materia.id) ?? { total: 0, acertos: 0 }
      return {
        materia,
        total: dados.total,
        acertos: dados.acertos,
        pct: dados.total > 0 ? Math.round((dados.acertos / dados.total) * 100) : 0,
      }
    })

    let somaPesos = 0
    let somaPonderada = 0
    for (const item of stats) {
      if (item.total === 0) continue
      const peso = Number.isFinite(item.materia.peso) && item.materia.peso > 0 ? item.materia.peso : 1
      somaPesos += peso
      somaPonderada += peso * (item.acertos / item.total)
    }

    const score =
      somaPesos > 0
        ? Math.round((somaPonderada / somaPesos) * 100)
        : totalRespostas > 0
          ? Math.round((totalAcertos / totalRespostas) * 100)
          : 0

    return { totalRespostas, totalAcertos, stats, score }
  }, [respostas, questoes, materias])

  const todosPerfis = useMemo(() => {
    const mapa = new Map<string, Profile>()
    for (const item of perfis) mapa.set(item.id, item)
    if (profile) mapa.set(profile.id, profile)
    return [...mapa.values()]
  }, [perfis, profile])

  const bione = useMemo(
    () => todosPerfis.find((item) => perfilCorresponde(item, 'bione')) ?? null,
    [todosPerfis],
  )
  const duda = useMemo(
    () =>
      todosPerfis.find((item) => item.id !== bione?.id && perfilCorresponde(item, 'duda')) ?? null,
    [todosPerfis, bione],
  )

  const lideranca: 'bione' | 'duda' | 'empate' | null =
    bione && duda
      ? bione.pontos_totais > duda.pontos_totais
        ? 'bione'
        : duda.pontos_totais > bione.pontos_totais
          ? 'duda'
          : 'empate'
      : null

  const maxXp = Math.max(bione?.pontos_totais ?? 0, duda?.pontos_totais ?? 0)
  const proporcaoBione =
    maxXp > 0 && bione ? Math.round((bione.pontos_totais / maxXp) * 100) : 0
  const proporcaoDuda = maxXp > 0 && duda ? Math.round((duda.pontos_totais / maxXp) * 100) : 0

  const carregando = status === 'loading'
  const temRespostas = status === 'ready' && estatisticas.totalRespostas > 0
  const statusScore = classificarScore(estatisticas.score, temRespostas)

  const nomeExibido = profile?.nome?.trim() || 'Recruta'
  const inicial = (
    profile?.nome?.trim().charAt(0) ||
    user?.email?.trim().charAt(0) ||
    '?'
  ).toUpperCase()
  const streak = streakAtivo(profile?.streak_dias ?? 0, profile?.ultima_atividade ?? null)
  const xp = profile?.pontos_totais ?? 0

  async function confirmarSaida() {
    if (saindo) return
    setSaindo(true)
    try {
      await signOut()
    } finally {
      setSaindo(false)
      setSairAberto(false)
    }
  }

  return (
    <div className="flex flex-col gap-6 pt-1">
      {/* Cabeçalho do perfil */}
      <section
        aria-labelledby="perfil-titulo"
        className="relative overflow-hidden rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-20 -left-16 h-44 w-44 rounded-full bg-emerald-500/10 blur-3xl"
        />
        <div className="relative">
          <div className="flex items-center gap-4">
            <div className="relative shrink-0">
              <div className="flex h-[68px] w-[68px] items-center justify-center rounded-full bg-gradient-to-br from-emerald-400 to-emerald-700 font-display text-3xl font-bold text-zinc-950 shadow-[0_0_0_4px_rgba(16,185,129,0.15)]">
                {inicial}
              </div>
              <span className="absolute -right-0.5 -bottom-0.5 flex h-6 w-6 items-center justify-center rounded-full border-2 border-zinc-900 bg-zinc-950 text-emerald-400">
                <ShieldCheck className="h-3.5 w-3.5" aria-hidden="true" />
              </span>
            </div>

            <div className="min-w-0 flex-1">
              <p className="text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                Em preparação
              </p>
              <h2
                id="perfil-titulo"
                className="truncate font-display text-xl leading-tight font-bold text-zinc-50"
              >
                {nomeExibido}
              </h2>
              <p className="mt-0.5 truncate text-xs text-zinc-500">{user?.email ?? '—'}</p>
            </div>

            <button
              type="button"
              onClick={() => setSairAberto(true)}
              aria-label="Sair da conta"
              className="flex h-10 shrink-0 items-center gap-1.5 rounded-xl border border-red-500/25 bg-red-500/10 px-3 text-xs font-semibold text-red-300 transition-colors active:bg-red-500/20"
            >
              <LogOut className="h-4 w-4" aria-hidden="true" />
              Sair
            </button>
          </div>

          <div className="mt-5 grid grid-cols-2 gap-3">
            <StatTile
              icon={Flame}
              tone="amber"
              label="Streak"
              value={`${numberFormatter.format(streak)} ${streak === 1 ? 'dia' : 'dias'}`}
              loading={profileLoading && !profile}
            />
            <StatTile
              icon={Zap}
              tone="emerald"
              label="XP total"
              value={numberFormatter.format(xp)}
              loading={profileLoading && !profile}
            />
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
            {erro ?? 'Não foi possível carregar seu desempenho.'}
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

      {/* Score de Aprovação PMPE */}
      <section
        aria-labelledby="score-titulo"
        className="relative overflow-hidden rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -top-24 -right-16 h-52 w-52 rounded-full bg-emerald-500/10 blur-3xl"
        />
        <div className="relative">
          <div className="flex items-start justify-between gap-3">
            <div className="flex items-center gap-3">
              <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-emerald-500/30 bg-emerald-500/10 text-emerald-400">
                <Trophy className="h-5 w-5" aria-hidden="true" />
              </span>
              <div>
                <p className="text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                  Desempenho geral
                </p>
                <h2
                  id="score-titulo"
                  className="font-display text-lg leading-tight font-bold text-zinc-50"
                >
                  Score de Aprovação PMPE
                </h2>
              </div>
            </div>
          </div>

          <div className="mt-4 flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-end gap-1">
              {carregando ? (
                <span className="skeleton inline-block h-12 w-28 rounded-xl" />
              ) : status === 'error' ? (
                <span className="font-display text-5xl leading-none font-bold tracking-tight text-zinc-500">
                  —
                </span>
              ) : (
                <>
                  <span className="font-display text-5xl leading-none font-bold tracking-tight text-zinc-50 tabular-nums">
                    {estatisticas.score}
                  </span>
                  <span className="font-display text-2xl leading-none font-bold text-emerald-400">
                    %
                  </span>
                </>
              )}
            </div>
            <span
              className={`inline-flex items-center rounded-full border px-2.5 py-1 text-[11px] font-bold ${
                carregando
                  ? 'border-zinc-700 bg-zinc-800/60 text-zinc-300'
                  : statusScore.classe
              }`}
            >
              {carregando
                ? 'Calculando...'
                : status === 'error'
                  ? 'Indisponível'
                  : statusScore.rotulo}
            </span>
          </div>

          <div className="mt-4">
            <div
              role="progressbar"
              aria-label="Score de aprovação PMPE"
              aria-valuemin={0}
              aria-valuemax={100}
              aria-valuenow={status === 'ready' ? estatisticas.score : 0}
              className="h-3.5 overflow-hidden rounded-full bg-zinc-800"
            >
              <motion.div
                initial={{ width: 0 }}
                animate={{ width: `${status === 'ready' ? estatisticas.score : 0}%` }}
                transition={{ duration: 0.9, ease: [0.22, 1, 0.36, 1] }}
                className="h-full rounded-full bg-gradient-to-r from-emerald-600 via-emerald-500 to-emerald-400"
              />
            </div>
            <div className="mt-1.5 flex justify-between font-display text-[10px] font-medium text-zinc-600 tabular-nums">
              <span>0</span>
              <span>25</span>
              <span>50</span>
              <span>75</span>
              <span>100%</span>
            </div>
          </div>

          <p className="mt-3 text-[13px] leading-relaxed text-zinc-400">
            {carregando
              ? 'Calculando seu aproveitamento...'
              : status === 'error'
                ? 'Não foi possível calcular seu score agora. Tente carregar de novo.'
                : statusScore.descricao}
          </p>
          {temRespostas && (
            <p className="mt-1 text-xs text-zinc-500">
              {estatisticas.totalAcertos} acertos em {estatisticas.totalRespostas}{' '}
              {estatisticas.totalRespostas === 1 ? 'resposta registrada' : 'respostas registradas'} •
              aproveitamento ponderado pelo peso das matérias.
            </p>
          )}
        </div>
      </section>

      {/* Acerto por matéria */}
      <section
        aria-labelledby="materias-perfil-titulo"
        className="rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div className="mb-4">
          <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
            Por disciplina
          </p>
          <h2
            id="materias-perfil-titulo"
            className="font-display text-lg leading-tight font-bold text-zinc-50"
          >
            Acerto por matéria
          </h2>
        </div>

        {carregando && (
          <div role="status" aria-live="polite" className="space-y-4">
            <span className="sr-only">Carregando desempenho por matéria...</span>
            {[0, 1, 2].map((i) => (
              <div key={i} aria-hidden="true" className="space-y-2">
                <div className="flex justify-between">
                  <div className="skeleton h-3.5 w-1/3 rounded-full" />
                  <div className="skeleton h-3.5 w-12 rounded-full" />
                </div>
                <div className="skeleton h-2 w-full rounded-full" />
              </div>
            ))}
          </div>
        )}

        {!carregando && status === 'ready' && estatisticas.stats.length === 0 && (
          <p className="text-sm leading-relaxed text-zinc-400">
            Nenhuma matéria cadastrada ainda. Quando as matérias existirem na tabela{' '}
            <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
              materias
            </code>
            , o percentual de acerto de cada uma aparece aqui.
          </p>
        )}

        {status === 'error' && (
          <p className="text-sm leading-relaxed text-zinc-400">
            Não foi possível carregar o acerto por matéria agora. Toque em “Tentar de novo” acima.
          </p>
        )}

        {!carregando && status === 'ready' && estatisticas.stats.length > 0 && (
          <ul className="space-y-4">
            {estatisticas.stats.map(({ materia, total, acertos, pct }, index) => {
              const cor = materia.cor?.trim() || '#10b981'
              return (
                <li key={materia.id}>
                  <div className="flex items-center justify-between gap-3">
                    <span className="flex min-w-0 items-center gap-2">
                      <span
                        aria-hidden="true"
                        className="h-2 w-2 shrink-0 rounded-full"
                        style={{ backgroundColor: cor }}
                      />
                      <span className="truncate text-sm font-medium text-zinc-200">
                        {materia.nome}
                      </span>
                    </span>
                    <span className="shrink-0 text-right">
                      {total > 0 ? (
                        <>
                          <span className="font-display text-sm font-bold text-zinc-50 tabular-nums">
                            {pct}%
                          </span>
                          <span className="ml-1.5 text-[11px] text-zinc-500 tabular-nums">
                            {acertos}/{total}
                          </span>
                        </>
                      ) : (
                        <span className="text-[11px] text-zinc-600">sem respostas</span>
                      )}
                    </span>
                  </div>
                  <div
                    role="progressbar"
                    aria-label={`${materia.nome}: ${total > 0 ? `${pct}% de acerto` : 'sem respostas'}`}
                    aria-valuemin={0}
                    aria-valuemax={100}
                    aria-valuenow={total > 0 ? pct : 0}
                    className="mt-2 h-2 overflow-hidden rounded-full bg-zinc-800/80"
                  >
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: total > 0 ? `${pct}%` : '0%' }}
                      transition={{ duration: 0.7, delay: index * 0.05, ease: [0.22, 1, 0.36, 1] }}
                      className="h-full rounded-full"
                      style={{ backgroundColor: cor }}
                    />
                  </div>
                </li>
              )
            })}
          </ul>
        )}
      </section>

      {/* Comparativo Bione vs Duda */}
      <section
        aria-labelledby="duelo-titulo"
        className="rounded-3xl border border-zinc-800 bg-zinc-900 p-5"
      >
        <div className="flex items-center gap-3">
          <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-amber-500/25 bg-amber-500/10 text-amber-400">
            <Swords className="h-5 w-5" aria-hidden="true" />
          </span>
          <div>
            <p className="text-[10px] font-semibold tracking-[0.2em] text-amber-400 uppercase">
              Sadio e necessário
            </p>
            <h2 id="duelo-titulo" className="font-display text-lg leading-tight font-bold text-zinc-50">
              Comparativo: Bione vs Duda
            </h2>
          </div>
        </div>

        {status === 'error' ? (
          <p className="mt-4 rounded-2xl border border-zinc-800 bg-zinc-950/60 p-3.5 text-[13px] leading-relaxed text-zinc-400">
            Não foi possível carregar o comparativo agora. Toque em “Tentar de novo” acima.
          </p>
        ) : (
          <>
            <div className="mt-6 grid grid-cols-[1fr_auto_1fr] items-stretch gap-2">
              <DuelCard
                alvo="Bione"
                perfil={bione}
                atual={Boolean(user && bione && bione.id === user.id)}
                lider={lideranca === 'bione'}
                proporcaoXp={proporcaoBione}
              />

              <div className="flex flex-col items-center justify-center gap-2" aria-hidden="true">
                <span className="w-px flex-1 bg-gradient-to-b from-transparent via-zinc-800 to-zinc-800/60" />
                <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-zinc-700 bg-zinc-950 font-display text-[11px] font-bold text-zinc-300">
                  VS
                </span>
                <span className="w-px flex-1 bg-gradient-to-b from-zinc-800/60 via-zinc-800 to-transparent" />
              </div>

              <DuelCard
                alvo="Duda"
                perfil={duda}
                atual={Boolean(user && duda && duda.id === user.id)}
                lider={lideranca === 'duda'}
                proporcaoXp={proporcaoDuda}
              />
            </div>

            <p className="mt-4 text-center text-xs leading-relaxed text-zinc-500">
              {montarLegendaDuelo(bione, duda)}
            </p>
          </>
        )}
      </section>

      {/* Crédito final */}
      <footer className="flex flex-col items-center gap-3 rounded-3xl border border-zinc-800/80 bg-zinc-900/50 px-5 py-6 text-center">
        <img
          src={`${import.meta.env.BASE_URL}icon-192.png`}
          alt=""
          width={36}
          height={36}
          aria-hidden="true"
          className="h-9 w-9 rounded-xl opacity-90"
        />
        <p className="text-[13px] leading-relaxed text-zinc-300">
          Criado para Mateus Bione e Duda Rodrigues fardarem juntos no final do proximo ano. O único objetivo:
            irmãos de farda.
        </p>
        <p className="text-[10px] font-semibold tracking-[0.2em] text-zinc-600 uppercase">
          Missão PMPE 2026 • Rumo à farda
        </p>
      </footer>

      {/* Diálogo de logout */}
      {createPortal(
        <AnimatePresence>
          {sairAberto && (
          <div className="fixed inset-0 z-50 flex items-center justify-center px-5">
            <motion.button
              type="button"
              aria-label="Cancelar saída"
              onClick={() => {
                if (!saindo) setSairAberto(false)
              }}
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{ duration: 0.18 }}
              className="absolute inset-0 cursor-default bg-black/70 backdrop-blur-sm"
            />
            <motion.div
              role="alertdialog"
              aria-modal="true"
              aria-labelledby="sair-titulo"
              aria-describedby="sair-descricao"
              initial={{ opacity: 0, scale: 0.94, y: 8 }}
              animate={{ opacity: 1, scale: 1, y: 0 }}
              exit={{ opacity: 0, scale: 0.96, y: 6 }}
              transition={{ duration: 0.18, ease: 'easeOut' }}
              className="relative z-10 w-full max-w-sm rounded-3xl border border-zinc-800 bg-zinc-900 p-5 shadow-2xl"
            >
              <span className="flex h-11 w-11 items-center justify-center rounded-2xl border border-red-500/25 bg-red-500/10 text-red-400">
                <LogOut className="h-5 w-5" aria-hidden="true" />
              </span>
              <h3
                id="sair-titulo"
                className="mt-3 font-display text-lg font-bold text-zinc-50"
              >
                Sair da conta?
              </h3>
              <p id="sair-descricao" className="mt-1 text-sm leading-relaxed text-zinc-400">
                Seu progresso fica salvo. Para voltar, é só entrar de novo com e-mail e senha.
              </p>

              <div className="mt-5 grid grid-cols-2 gap-2.5">
                <button
                  type="button"
                  disabled={saindo}
                  onClick={() => setSairAberto(false)}
                  className="h-11 rounded-xl border border-zinc-700 bg-zinc-950/60 text-sm font-semibold text-zinc-200 transition-colors active:bg-zinc-800 disabled:opacity-60"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  disabled={saindo}
                  onClick={() => void confirmarSaida()}
                  className="flex h-11 items-center justify-center gap-2 rounded-xl bg-red-500 text-sm font-semibold text-white transition-colors active:bg-red-400 disabled:opacity-60"
                >
                  {saindo ? (
                    <LoaderCircle className="h-4 w-4 animate-spin" aria-hidden="true" />
                  ) : (
                    <LogOut className="h-4 w-4" aria-hidden="true" />
                  )}
                  Sair
                </button>
              </div>
            </motion.div>
          </div>
        )}
        </AnimatePresence>,
        document.body,
      )}
    </div>
  )
}

function StatTile({
  icon: Icon,
  tone,
  label,
  value,
  loading = false,
}: {
  icon: LucideIcon
  tone: 'amber' | 'emerald'
  label: string
  value: string
  loading?: boolean
}) {
  const tile =
    tone === 'amber'
      ? 'border-amber-500/25 bg-amber-500/10 text-amber-400'
      : 'border-emerald-500/25 bg-emerald-500/10 text-emerald-400'
  const valor =
    tone === 'amber' ? 'text-amber-300' : 'text-emerald-300'

  return (
    <div className="flex items-center gap-3 rounded-2xl border border-zinc-800 bg-zinc-950/60 p-3.5">
      <span className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl border ${tile}`}>
        <Icon className="h-[18px] w-[18px]" aria-hidden="true" />
      </span>
      <div className="min-w-0">
        <p className="text-[10px] font-semibold tracking-[0.16em] text-zinc-500 uppercase">
          {label}
        </p>
        <p
          className={`mt-0.5 truncate font-display text-lg leading-none font-bold tabular-nums ${valor} ${
            loading ? 'opacity-40' : ''
          }`}
        >
          {loading ? '–' : value}
        </p>
      </div>
    </div>
  )
}

function DuelCard({
  alvo,
  perfil,
  atual,
  lider,
  proporcaoXp,
}: {
  alvo: string
  perfil: Profile | null
  atual: boolean
  lider: boolean
  proporcaoXp: number
}) {
  const inicial = perfil ? (perfil.nome.trim().charAt(0) || alvo.charAt(0)).toUpperCase() : alvo.charAt(0)

  return (
    <div
      className={`relative flex h-full flex-col items-center rounded-3xl border px-3 pt-5 pb-4 text-center ${
        lider ? 'border-amber-500/40 bg-amber-500/[0.06]' : 'border-zinc-800 bg-zinc-950/50'
      }`}
    >
      {lider && (
        <span className="absolute -top-2.5 left-1/2 inline-flex -translate-x-1/2 items-center gap-1 rounded-full border border-amber-500/40 bg-zinc-900 px-2 py-0.5 text-[10px] font-bold tracking-wider whitespace-nowrap text-amber-300 uppercase">
          <Crown className="h-3 w-3" aria-hidden="true" />
          Na frente
        </span>
      )}

      {perfil ? (
        <span
          className={`flex h-14 w-14 items-center justify-center rounded-full font-display text-2xl font-bold ${
            lider
              ? 'bg-gradient-to-br from-amber-300 to-amber-600 text-zinc-950 shadow-[0_0_0_4px_rgba(245,158,11,0.15)]'
              : 'bg-gradient-to-br from-emerald-400 to-emerald-700 text-zinc-950 shadow-[0_0_0_4px_rgba(16,185,129,0.15)]'
          }`}
        >
          {inicial}
        </span>
      ) : (
        <span className="flex h-14 w-14 items-center justify-center rounded-full border border-dashed border-zinc-700 bg-zinc-900 text-zinc-600">
          <User className="h-6 w-6" aria-hidden="true" />
        </span>
      )}

      <p className="mt-2.5 w-full truncate font-display text-base leading-tight font-bold text-zinc-50">
        {perfil?.nome ?? alvo}
      </p>

      <div className="mt-1.5 flex min-h-[22px] flex-wrap items-center justify-center gap-1">
        {atual && (
          <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-2 py-0.5 text-[10px] font-bold tracking-wider text-emerald-300 uppercase">
            Você
          </span>
        )}
        {!perfil && (
          <span className="rounded-full border border-zinc-800 bg-zinc-900 px-2 py-0.5 text-[10px] font-semibold text-zinc-500">
            Aguardando cadastro
          </span>
        )}
      </div>

      <div className="mt-3.5 w-full space-y-2">
        <div className="flex items-center justify-between gap-1 rounded-xl border border-zinc-800/80 bg-zinc-950/60 px-2.5 py-2">
          <span className="inline-flex items-center gap-1 text-[11px] font-medium text-zinc-400">
            <Zap className="h-3.5 w-3.5 text-emerald-400" aria-hidden="true" />
            XP
          </span>
          <span className="font-display text-sm font-bold text-zinc-50 tabular-nums">
            {perfil ? numberFormatter.format(perfil.pontos_totais) : '–'}
          </span>
        </div>
        <div className="flex items-center justify-between gap-1 rounded-xl border border-zinc-800/80 bg-zinc-950/60 px-2.5 py-2">
          <span className="inline-flex items-center gap-1 text-[11px] font-medium text-zinc-400">
            <Flame className="h-3.5 w-3.5 text-amber-400" aria-hidden="true" />
            Streak
          </span>
          <span className="font-display text-sm font-bold text-zinc-50 tabular-nums">
            {perfil
              ? `${streakAtivo(perfil.streak_dias, perfil.ultima_atividade)}d`
              : '–'}
          </span>
        </div>
      </div>

      <div className="mt-3 w-full">
        <div className="h-1.5 overflow-hidden rounded-full bg-zinc-800/80">
          <motion.div
            initial={{ width: 0 }}
            animate={{ width: `${perfil ? proporcaoXp : 0}%` }}
            transition={{ duration: 0.8, ease: [0.22, 1, 0.36, 1] }}
            className={`h-full rounded-full ${lider ? 'bg-amber-400' : 'bg-emerald-500'}`}
          />
        </div>
      </div>
    </div>
  )
}
