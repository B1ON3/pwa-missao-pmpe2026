import { useCallback, useEffect, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { AnimatePresence, motion } from 'framer-motion'
import {
  Check,
  CircleAlert,
  Database,
  Inbox,
  Layers,
  ListChecks,
  LoaderCircle,
  PartyPopper,
  RefreshCw,
  Repeat,
  Sparkles,
  Target,
  X,
  Zap,
} from 'lucide-react'
import { useAuth } from '../contexts/AuthContext'
import { supabase } from '../lib/supabase'
import type { ExercicioPares, Flashcard, Questao, RevisaoSrs } from '../types/database'
import FlashcardItem, { type DificuldadeFlashcard } from './exercicios/FlashcardItem'
import ParesGame from './exercicios/ParesGame'
import QuestaoCard from './exercicios/QuestaoCard'

export type ModoSessao = 'trilha' | 'revisao'

interface SessaoEstudoProps {
  aberta: boolean
  modo: ModoSessao
  materiaId?: string
  materiaNome?: string
  onClose: () => void
}

type SessaoItem =
  | { key: string; tipo: 'questao'; questao: Questao }
  | { key: string; tipo: 'flashcard'; flashcard: Flashcard }
  | { key: string; tipo: 'pares'; exercicio: ExercicioPares }

type Fase = 'loading' | 'pronto' | 'vazio' | 'erro' | 'resumo'

interface Resumo {
  xp: number
  totalItens: number
  total: number
  questoes: number
  acertosQuestoes: number
  flashcards: number
  pares: number
  itensSemErro: number
  falhas: number
}

interface SrsEstado {
  id: string | null
  nivel: number
  acertos: number
}

interface SrsLinha {
  id: string
  item_tipo: RevisaoSrs['item_tipo']
  item_id: string
  nivel: number
  acertos_consecutivos: number
}

interface PerfilResumo {
  pontos_totais: number | null
  streak_dias: number | null
  ultima_atividade: string | null
}

interface InfoConclusao {
  tipo: SessaoItem['tipo']
  xp: number
  semErro: boolean
  questaoAcertou?: boolean
}

const DIA_MS = 86_400_000
const MAX_ITENS = 10
const INTERVALOS_ACERTO_DIAS = [1, 3, 7, 15]
const INTERVALOS_FACIL_DIAS = [3, 5, 7, 10, 15]

const XP_QUESTAO_CERTA = 10
const XP_FLASHCARD = 5
const XP_PARES = 15

const resumoVazio: Resumo = {
  xp: 0,
  totalItens: 0,
  total: 0,
  questoes: 0,
  acertosQuestoes: 0,
  flashcards: 0,
  pares: 0,
  itensSemErro: 0,
  falhas: 0,
}

function embaralhar<T>(lista: T[]): T[] {
  const copia = [...lista]
  for (let i = copia.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[copia[i], copia[j]] = [copia[j], copia[i]]
  }
  return copia
}

/** Intercala grupos embaralhados (questões, flashcards, pares) até o limite de itens. */
function intercalar(grupos: SessaoItem[][], limite: number): SessaoItem[] {
  const resultado: SessaoItem[] = []
  const ponteiros = grupos.map(() => 0)
  let adicionou = true

  while (resultado.length < limite && adicionou) {
    adicionou = false
    for (let g = 0; g < grupos.length && resultado.length < limite; g += 1) {
      const grupo = grupos[g]
      const i = ponteiros[g]
      if (i < grupo.length) {
        resultado.push(grupo[i])
        ponteiros[g] = i + 1
        adicionou = true
      }
    }
  }

  return resultado
}

function mesmoDiaLocal(a: Date, b: Date): boolean {
  return (
    a.getFullYear() === b.getFullYear() &&
    a.getMonth() === b.getMonth() &&
    a.getDate() === b.getDate()
  )
}

function intervaloDeDias(dias: number): string {
  return new Date(Date.now() + dias * DIA_MS).toISOString()
}

export default function SessaoEstudo({
  aberta,
  modo,
  materiaId,
  materiaNome,
  onClose,
}: SessaoEstudoProps) {
  const { user, profile, refreshProfile } = useAuth()

  const [fase, setFase] = useState<Fase>('loading')
  const [itens, setItens] = useState<SessaoItem[]>([])
  const [indice, setIndice] = useState(0)
  const [resumo, setResumo] = useState<Resumo | null>(null)
  const [confirmandoSaida, setConfirmandoSaida] = useState(false)

  const cargaRef = useRef(0)
  const processandoRef = useRef(false)
  const filaPersistenciaRef = useRef<Promise<void>>(Promise.resolve())
  const acumuladoRef = useRef<Resumo>({ ...resumoVazio })
  const srsEstadoRef = useRef<Map<string, SrsEstado>>(new Map())
  const perfilRef = useRef<{ pontos: number; streak: number; ultima: string | null } | null>(null)
  const perfilCtxRef = useRef(profile)
  perfilCtxRef.current = profile
  const scrollRef = useRef<HTMLDivElement | null>(null)

  // ---------- Carregamento da sessão ----------
  const carregarItens = useCallback(async () => {
    if (!user) return
    const cargaId = ++cargaRef.current

    setFase('loading')
    setItens([])
    setIndice(0)
    setResumo(null)
    setConfirmandoSaida(false)
    acumuladoRef.current = { ...resumoVazio }
    processandoRef.current = false
    filaPersistenciaRef.current = Promise.resolve()

    try {
      // Estado atual do SRS + perfil (para calcular acertos consecutivos e XP/streak)
      const [srsRes, perfilRes] = await Promise.all([
        supabase
          .from('revisao_srs')
          .select('id, item_tipo, item_id, nivel, acertos_consecutivos')
          .eq('user_id', user.id)
          .limit(500),
        supabase
          .from('profiles')
          .select('pontos_totais, streak_dias, ultima_atividade')
          .eq('id', user.id)
          .maybeSingle(),
      ])

      if (srsRes.error) {
        console.error('[SessaoEstudo] Erro ao carregar SRS:', srsRes.error.message)
      }
      const mapaSrs = new Map<string, SrsEstado>()
      for (const linha of (srsRes.data as SrsLinha[] | null) ?? []) {
        mapaSrs.set(`${linha.item_tipo}:${linha.item_id}`, {
          id: linha.id,
          nivel: linha.nivel ?? 0,
          acertos: linha.acertos_consecutivos ?? 0,
        })
      }
      srsEstadoRef.current = mapaSrs

      if (perfilRes.error) {
        console.error('[SessaoEstudo] Erro ao carregar perfil:', perfilRes.error.message)
      }
      const perfilBanco = (perfilRes.data as PerfilResumo | null) ?? null
      const perfilCtx = perfilCtxRef.current
      if (perfilBanco) {
        perfilRef.current = {
          pontos: perfilBanco.pontos_totais ?? 0,
          streak: perfilBanco.streak_dias ?? 0,
          ultima: perfilBanco.ultima_atividade ?? null,
        }
      } else if (perfilCtx) {
        perfilRef.current = {
          pontos: perfilCtx.pontos_totais ?? 0,
          streak: perfilCtx.streak_dias ?? 0,
          ultima: perfilCtx.ultima_atividade ?? null,
        }
      } else {
        perfilRef.current = { pontos: 0, streak: 0, ultima: null }
      }

      let montados: SessaoItem[] = []

      if (modo === 'trilha') {
        const montarConsulta = (tabela: 'questoes' | 'flashcards' | 'exercicios_pares') => {
          let consulta = supabase.from(tabela).select('*')
          if (materiaId) consulta = consulta.eq('materia_id', materiaId)
          return consulta.order('created_at', { ascending: false }).limit(40)
        }

        const [qr, fr, pr] = await Promise.all([
          montarConsulta('questoes'),
          montarConsulta('flashcards'),
          montarConsulta('exercicios_pares'),
        ])

        if (qr.error) console.error('[SessaoEstudo] Erro ao carregar questões:', qr.error.message)
        if (fr.error) console.error('[SessaoEstudo] Erro ao carregar flashcards:', fr.error.message)
        if (pr.error) console.error('[SessaoEstudo] Erro ao carregar pares:', pr.error.message)

        if (qr.error && fr.error && pr.error) {
          if (cargaRef.current !== cargaId) return
          setFase('erro')
          return
        }

        const grupoQuestoes: SessaoItem[] = embaralhar((qr.data as Questao[] | null) ?? []).map(
          (questao) => ({ key: `questao:${questao.id}`, tipo: 'questao', questao }),
        )
        const grupoFlashcards: SessaoItem[] = embaralhar(
          (fr.data as Flashcard[] | null) ?? [],
        ).map((flashcard) => ({ key: `flashcard:${flashcard.id}`, tipo: 'flashcard', flashcard }))
        const grupoPares: SessaoItem[] = embaralhar(
          (pr.data as ExercicioPares[] | null) ?? [],
        ).map((exercicio) => ({ key: `pares:${exercicio.id}`, tipo: 'pares', exercicio }))

        montados = intercalar([grupoQuestoes, grupoFlashcards, grupoPares], MAX_ITENS)
      } else {
        const agora = new Date().toISOString()
        const [srsVencRes, erradasRes] = await Promise.all([
          supabase
            .from('revisao_srs')
            .select('item_tipo, item_id, proxima_revisao')
            .eq('user_id', user.id)
            .lte('proxima_revisao', agora)
            .order('proxima_revisao', { ascending: true })
            .limit(60),
          supabase
            .from('respostas_usuario')
            .select('questao_id, created_at')
            .eq('user_id', user.id)
            .eq('acertou', false)
            .order('created_at', { ascending: false })
            .limit(80),
        ])

        if (srsVencRes.error) {
          console.error('[SessaoEstudo] Erro ao carregar SRS vencendo:', srsVencRes.error.message)
        }
        if (erradasRes.error) {
          console.error('[SessaoEstudo] Erro ao carregar caderno de erros:', erradasRes.error.message)
        }
        if (srsVencRes.error && erradasRes.error) {
          if (cargaRef.current !== cargaId) return
          setFase('erro')
          return
        }

        const vencendo =
          (srsVencRes.data as { item_tipo: RevisaoSrs['item_tipo']; item_id: string }[] | null) ??
          []
        const erradas = (erradasRes.data as { questao_id: string }[] | null) ?? []

        const idsQuestoes = new Set<string>()
        const idsFlashcards = new Set<string>()
        const idsPares = new Set<string>()

        for (const v of vencendo) {
          if (v.item_tipo === 'questao') idsQuestoes.add(v.item_id)
          else if (v.item_tipo === 'flashcard') idsFlashcards.add(v.item_id)
          else if (v.item_tipo === 'pares') idsPares.add(v.item_id)
        }

        // Caderno de erros: questões erradas (mais recentes primeiro) que ainda não estão na lista
        const idsCaderno: string[] = []
        const vistos = new Set(idsQuestoes)
        for (const e of erradas) {
          if (!vistos.has(e.questao_id)) {
            vistos.add(e.questao_id)
            idsCaderno.push(e.questao_id)
            idsQuestoes.add(e.questao_id)
          }
        }

        const vazioQ = { data: [] as Questao[], error: null }
        const vazioF = { data: [] as Flashcard[], error: null }
        const vazioP = { data: [] as ExercicioPares[], error: null }

        const [qr, fr, pr] = await Promise.all([
          idsQuestoes.size > 0
            ? supabase.from('questoes').select('*').in('id', [...idsQuestoes])
            : Promise.resolve(vazioQ),
          idsFlashcards.size > 0
            ? supabase.from('flashcards').select('*').in('id', [...idsFlashcards])
            : Promise.resolve(vazioF),
          idsPares.size > 0
            ? supabase.from('exercicios_pares').select('*').in('id', [...idsPares])
            : Promise.resolve(vazioP),
        ])

        if (qr.error) console.error('[SessaoEstudo] Erro ao carregar questões:', qr.error.message)
        if (fr.error) console.error('[SessaoEstudo] Erro ao carregar flashcards:', fr.error.message)
        if (pr.error) console.error('[SessaoEstudo] Erro ao carregar pares:', pr.error.message)

        const mapaQuestoes = new Map(
          ((qr.data as Questao[] | null) ?? []).map((q) => [q.id, q] as const),
        )
        const mapaFlashcards = new Map(
          ((fr.data as Flashcard[] | null) ?? []).map((f) => [f.id, f] as const),
        )
        const mapaPares = new Map(
          ((pr.data as ExercicioPares[] | null) ?? []).map((p) => [p.id, p] as const),
        )

        const itensVencendo: SessaoItem[] = []
        const chavesIncluidas = new Set<string>()
        for (const v of vencendo) {
          if (v.item_tipo === 'questao') {
            const questao = mapaQuestoes.get(v.item_id)
            if (questao && !chavesIncluidas.has(`questao:${questao.id}`)) {
              chavesIncluidas.add(`questao:${questao.id}`)
              itensVencendo.push({ key: `questao:${questao.id}`, tipo: 'questao', questao })
            }
          } else if (v.item_tipo === 'flashcard') {
            const flashcard = mapaFlashcards.get(v.item_id)
            if (flashcard && !chavesIncluidas.has(`flashcard:${flashcard.id}`)) {
              chavesIncluidas.add(`flashcard:${flashcard.id}`)
              itensVencendo.push({ key: `flashcard:${flashcard.id}`, tipo: 'flashcard', flashcard })
            }
          } else if (v.item_tipo === 'pares') {
            const exercicio = mapaPares.get(v.item_id)
            if (exercicio && !chavesIncluidas.has(`pares:${exercicio.id}`)) {
              chavesIncluidas.add(`pares:${exercicio.id}`)
              itensVencendo.push({ key: `pares:${exercicio.id}`, tipo: 'pares', exercicio })
            }
          }
        }

        const itensCaderno: SessaoItem[] = []
        for (const id of idsCaderno) {
          const questao = mapaQuestoes.get(id)
          if (questao && !chavesIncluidas.has(`questao:${questao.id}`)) {
            chavesIncluidas.add(`questao:${questao.id}`)
            itensCaderno.push({ key: `questao:${questao.id}`, tipo: 'questao', questao })
          }
        }

        montados = [...itensVencendo, ...itensCaderno].slice(0, MAX_ITENS)
      }

      if (cargaRef.current !== cargaId) return
      setItens(montados)
      setFase(montados.length > 0 ? 'pronto' : 'vazio')
    } catch (error) {
      console.error('[SessaoEstudo] Falha inesperada ao montar sessão:', error)
      if (cargaRef.current !== cargaId) return
      setFase('erro')
    }
  }, [user, modo, materiaId])

  useEffect(() => {
    if (!aberta) {
      cargaRef.current += 1
      return
    }
    void carregarItens()
  }, [aberta, carregarItens])

  // Trava o scroll da página enquanto a sessão está aberta.
  useEffect(() => {
    if (!aberta) return
    const anterior = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    return () => {
      document.body.style.overflow = anterior
    }
  }, [aberta])

  // Esc: pede confirmação durante a sessão; fecha nas demais telas.
  useEffect(() => {
    if (!aberta) return

    const aoTeclar = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return
      event.preventDefault()
      if (confirmandoSaida) {
        setConfirmandoSaida(false)
        return
      }
      if (fase === 'pronto') {
        setConfirmandoSaida(true)
        return
      }
      onClose()
    }

    window.addEventListener('keydown', aoTeclar)
    return () => window.removeEventListener('keydown', aoTeclar)
  }, [aberta, confirmandoSaida, fase, onClose])

  // Volta ao topo ao trocar de item / fase.
  useEffect(() => {
    scrollRef.current?.scrollTo({ top: 0 })
  }, [indice, fase])

  // Libera o próximo item somente depois que a troca foi renderizada
  // (evita contar o mesmo item duas vezes em toques repetidos).
  useEffect(() => {
    if (fase === 'pronto') processandoRef.current = false
  }, [indice, fase])

  /** Executa as gravações em fila para manter XP, streak e SRS consistentes. */
  function enfileirar(persistir: () => Promise<boolean>): Promise<boolean> {
    const proxima = filaPersistenciaRef.current.then(() => persistir())
    filaPersistenciaRef.current = proxima.then(
      () => undefined,
      () => undefined,
    )
    return proxima
  }

  // ---------- Persistência ----------
  async function salvarSrs(
    tipo: RevisaoSrs['item_tipo'],
    itemId: string,
    anterior: SrsEstado,
    proximo: { nivel: number; acertos: number; proxima: string },
  ): Promise<boolean> {
    if (!user) return false
    const chave = `${tipo}:${itemId}`
    const atualizadoEm = new Date().toISOString()

    try {
      if (anterior.id) {
        const { error } = await supabase
          .from('revisao_srs')
          .update({
            nivel: proximo.nivel,
            acertos_consecutivos: proximo.acertos,
            proxima_revisao: proximo.proxima,
            updated_at: atualizadoEm,
          })
          .eq('id', anterior.id)

        if (error) {
          console.error('[SessaoEstudo] Erro ao atualizar SRS:', error.message)
          return false
        }
        srsEstadoRef.current.set(chave, {
          id: anterior.id,
          nivel: proximo.nivel,
          acertos: proximo.acertos,
        })
        return true
      }

      const { error } = await supabase.from('revisao_srs').insert({
        user_id: user.id,
        item_tipo: tipo,
        item_id: itemId,
        nivel: proximo.nivel,
        acertos_consecutivos: proximo.acertos,
        proxima_revisao: proximo.proxima,
        updated_at: atualizadoEm,
      })

      if (error) {
        console.error('[SessaoEstudo] Erro ao inserir SRS:', error.message)
        return false
      }
      // Sem o id retornado, uma eventual nova gravação do mesmo item nesta sessão
      // não acontece (cada item aparece uma única vez por sessão).
      srsEstadoRef.current.set(chave, {
        id: null,
        nivel: proximo.nivel,
        acertos: proximo.acertos,
      })
      return true
    } catch (error) {
      console.error('[SessaoEstudo] Falha inesperada ao salvar SRS:', error)
      return false
    }
  }

  async function creditarXp(xp: number): Promise<boolean> {
    if (!user) return false
    const perfil = perfilRef.current
    if (!perfil) return false
    if (xp <= 0) return true

    try {
      const agora = new Date()
      const ultima = perfil.ultima ? new Date(perfil.ultima) : null
      const primeiroEstudoHoje = !ultima || Number.isNaN(ultima.getTime()) || !mesmoDiaLocal(ultima, agora)

      let streak = perfil.streak
      let ultimaIso = perfil.ultima

      if (primeiroEstudoHoje) {
        const ontem = new Date(agora.getFullYear(), agora.getMonth(), agora.getDate() - 1)
        const eraOntem = ultima !== null && !Number.isNaN(ultima.getTime()) && mesmoDiaLocal(ultima, ontem)
        streak = eraOntem ? perfil.streak + 1 : 1
        ultimaIso = agora.toISOString()
      }

      const pontos = perfil.pontos + xp
      const atualizacao = primeiroEstudoHoje
        ? { pontos_totais: pontos, streak_dias: streak, ultima_atividade: ultimaIso }
        : { pontos_totais: pontos }

      const { error } = await supabase.from('profiles').update(atualizacao).eq('id', user.id)
      if (error) {
        console.error('[SessaoEstudo] Erro ao atualizar perfil:', error.message)
        return false
      }

      perfilRef.current = { pontos, streak, ultima: ultimaIso }
      return true
    } catch (error) {
      console.error('[SessaoEstudo] Falha inesperada ao atualizar perfil:', error)
      return false
    }
  }

  // ---------- Conclusão de itens ----------
  function concluirItem(info: InfoConclusao, persistir: () => Promise<boolean>) {
    if (processandoRef.current) return
    processandoRef.current = true

    const acc: Resumo = { ...acumuladoRef.current }
    acc.xp += info.xp
    acc.total += 1
    if (info.tipo === 'questao') {
      acc.questoes += 1
      if (info.questaoAcertou) acc.acertosQuestoes += 1
    } else if (info.tipo === 'flashcard') {
      acc.flashcards += 1
    } else {
      acc.pares += 1
    }
    if (info.semErro) acc.itensSemErro += 1
    acumuladoRef.current = acc

    const ehUltimo = indice >= itens.length - 1

    const aoFalhar = () => {
      acumuladoRef.current.falhas += 1
      setResumo((anterior) => (anterior ? { ...anterior, falhas: anterior.falhas + 1 } : anterior))
    }

    if (ehUltimo) {
      setResumo({ ...acc, totalItens: itens.length })
      setFase('resumo')
      void enfileirar(persistir)
        .then((ok) => {
          if (!ok) aoFalhar()
        })
        .catch((error: unknown) => {
          console.error('[SessaoEstudo] Falha ao salvar item:', error)
          aoFalhar()
        })
        .finally(() => {
          void refreshProfile()
        })
    } else {
      setIndice(indice + 1)
      void enfileirar(persistir)
        .then((ok) => {
          if (!ok) console.error('[SessaoEstudo] Um item da sessão não foi salvo no servidor.')
        })
        .catch((error: unknown) => console.error('[SessaoEstudo] Falha ao salvar item:', error))
    }
  }

  function responderQuestao(questao: Questao, acertou: boolean, tempoSeg: number) {
    concluirItem(
      {
        tipo: 'questao',
        xp: acertou ? XP_QUESTAO_CERTA : 0,
        semErro: acertou,
        questaoAcertou: acertou,
      },
      async () => {
        if (!user) return false
        let ok = true

        const { error } = await supabase.from('respostas_usuario').insert({
          user_id: user.id,
          questao_id: questao.id,
          acertou,
          tempo_seg: tempoSeg,
        })
        if (error) {
          console.error('[SessaoEstudo] Erro ao salvar resposta:', error.message)
          ok = false
        }

        const chave = `questao:${questao.id}`
        const anterior = srsEstadoRef.current.get(chave) ?? { id: null, nivel: 0, acertos: 0 }
        let proximo: { nivel: number; acertos: number; proxima: string }

        if (acertou) {
          const acertos = anterior.acertos + 1
          const nivel = anterior.nivel + 1
          const dias =
            INTERVALOS_ACERTO_DIAS[Math.min(acertos, INTERVALOS_ACERTO_DIAS.length) - 1] ?? 1
          proximo = { nivel, acertos, proxima: intervaloDeDias(dias) }
        } else {
          proximo = { nivel: 0, acertos: 0, proxima: new Date().toISOString() }
        }

        const srsOk = await salvarSrs('questao', questao.id, anterior, proximo)
        if (!srsOk) ok = false

        if (acertou) {
          const xpOk = await creditarXp(XP_QUESTAO_CERTA)
          if (!xpOk) ok = false
        }

        return ok
      },
    )
  }

  function avaliarFlashcard(flashcard: Flashcard, dificuldade: DificuldadeFlashcard) {
    concluirItem(
      {
        tipo: 'flashcard',
        xp: XP_FLASHCARD,
        semErro: dificuldade !== 'errei',
      },
      async () => {
        if (!user) return false
        let ok = true

        const chave = `flashcard:${flashcard.id}`
        const anterior = srsEstadoRef.current.get(chave) ?? { id: null, nivel: 0, acertos: 0 }
        let proximo: { nivel: number; acertos: number; proxima: string }

        if (dificuldade === 'errei') {
          proximo = { nivel: 0, acertos: 0, proxima: new Date().toISOString() }
        } else if (dificuldade === 'dificil') {
          proximo = {
            nivel: anterior.nivel + 1,
            acertos: anterior.acertos + 1,
            proxima: intervaloDeDias(1),
          }
        } else {
          const nivel = anterior.nivel + 1
          const dias = INTERVALOS_FACIL_DIAS[Math.min(nivel, INTERVALOS_FACIL_DIAS.length) - 1] ?? 3
          proximo = { nivel, acertos: anterior.acertos + 1, proxima: intervaloDeDias(dias) }
        }

        const srsOk = await salvarSrs('flashcard', flashcard.id, anterior, proximo)
        if (!srsOk) ok = false

        const xpOk = await creditarXp(XP_FLASHCARD)
        if (!xpOk) ok = false

        return ok
      },
    )
  }

  function completarPares(exercicio: ExercicioPares, erros: number, _tempoSeg: number) {
    concluirItem(
      {
        tipo: 'pares',
        xp: XP_PARES,
        semErro: erros === 0,
      },
      async () => {
        if (!user) return false
        let ok = true

        const chave = `pares:${exercicio.id}`
        const anterior = srsEstadoRef.current.get(chave) ?? { id: null, nivel: 0, acertos: 0 }
        let proximo: { nivel: number; acertos: number; proxima: string }

        if (erros === 0) {
          const acertos = anterior.acertos + 1
          const nivel = anterior.nivel + 1
          const dias =
            INTERVALOS_ACERTO_DIAS[Math.min(acertos, INTERVALOS_ACERTO_DIAS.length) - 1] ?? 1
          proximo = { nivel, acertos, proxima: intervaloDeDias(dias) }
        } else {
          proximo = { nivel: 0, acertos: 0, proxima: new Date().toISOString() }
        }

        const srsOk = await salvarSrs('pares', exercicio.id, anterior, proximo)
        if (!srsOk) ok = false

        const xpOk = await creditarXp(XP_PARES)
        if (!xpOk) ok = false

        return ok
      },
    )
  }

  // ---------- Saída ----------
  function tentarSair() {
    if (fase === 'pronto') {
      setConfirmandoSaida(true)
      return
    }
    onClose()
  }

  function atualizarPerfilAoFim() {
    const fila = filaPersistenciaRef.current
    void fila.then(() => refreshProfile())
  }

  function confirmarSaida() {
    setConfirmandoSaida(false)
    onClose()
    atualizarPerfilAoFim()
  }

  function concluirSessao() {
    onClose()
    atualizarPerfilAoFim()
  }

  const itemAtual = fase === 'pronto' ? itens[indice] : undefined
  const rotuloModo = modo === 'trilha' ? (materiaNome?.trim() ? materiaNome : 'Trilha geral') : 'Revisão'
  const pctAcerto = resumo && resumo.total > 0 ? Math.round((resumo.itensSemErro / resumo.total) * 100) : 0

  return createPortal(
    <AnimatePresence>
      {aberta && (
        <motion.div
          key="sessao-estudo"
          role="dialog"
          aria-modal="true"
          aria-label={modo === 'trilha' ? 'Sessão de estudo da trilha' : 'Sessão de revisão'}
          initial={{ opacity: 0, y: 28 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: 28 }}
          transition={{ duration: 0.3, ease: [0.22, 1, 0.36, 1] }}
          className="fixed inset-0 z-[60] flex justify-center bg-zinc-950"
        >
          <div className="relative flex h-full w-full max-w-md flex-col overflow-hidden">
            <div
              aria-hidden="true"
              className="pointer-events-none absolute -top-28 left-1/2 h-72 w-[30rem] -translate-x-1/2 rounded-full bg-emerald-500/10 blur-3xl"
            />

            {/* Barra superior: progresso + sair */}
            <header
              className="relative z-10 shrink-0 border-b border-zinc-800/70 bg-zinc-950/95 px-4 pb-3.5 backdrop-blur"
              style={{ paddingTop: 'calc(env(safe-area-inset-top) + 0.85rem)' }}
            >
              <div className="flex items-center gap-3">
                <button
                  type="button"
                  onClick={tentarSair}
                  aria-label={
                    fase === 'pronto'
                      ? 'Sair da sessão'
                      : fase === 'resumo'
                        ? 'Fechar resumo'
                        : 'Fechar'
                  }
                  className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full border border-zinc-800 bg-zinc-900 text-zinc-300 transition-colors active:bg-zinc-800"
                >
                  <X className="h-[18px] w-[18px]" aria-hidden="true" />
                </button>

                {fase === 'pronto' && itemAtual ? (
                  <div className="min-w-0 flex-1">
                    <div className="flex items-center justify-between gap-3 text-[11px] font-semibold">
                      <span className="truncate tracking-[0.14em] text-zinc-400 uppercase">
                        {rotuloModo}
                      </span>
                      <span className="shrink-0 text-zinc-300 tabular-nums">
                        {indice + 1} de {itens.length}
                      </span>
                    </div>
                    <div
                      role="progressbar"
                      aria-label="Progresso da sessão"
                      aria-valuemin={0}
                      aria-valuemax={itens.length}
                      aria-valuenow={indice}
                      className="mt-2 h-3 overflow-hidden rounded-full border border-zinc-800 bg-zinc-900"
                    >
                      <motion.div
                        className="relative h-full rounded-full bg-gradient-to-r from-emerald-600 to-emerald-400"
                        initial={false}
                        animate={{ width: `${(indice / itens.length) * 100}%` }}
                        transition={{ duration: 0.45, ease: [0.22, 1, 0.36, 1] }}
                      >
                        <span
                          aria-hidden="true"
                          className="absolute inset-x-1 top-0.5 h-1 rounded-full bg-white/25"
                        />
                      </motion.div>
                    </div>
                  </div>
                ) : (
                  <div className="min-w-0 flex-1">
                    <p className="text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                      {modo === 'trilha' ? 'Missão PMPE 2026' : 'Central de revisão'}
                    </p>
                    <p className="truncate font-display text-base leading-tight font-bold text-zinc-50">
                      {fase === 'resumo' ? 'Resumo da sessão' : rotuloModo}
                    </p>
                  </div>
                )}
              </div>
            </header>

            {/* Conteúdo */}
            <div
              ref={scrollRef}
              className="relative flex-1 overflow-y-auto overscroll-contain px-4 pt-5"
              style={{ paddingBottom: 'calc(env(safe-area-inset-bottom) + 1.5rem)' }}
            >
              {fase === 'loading' && (
                <div className="flex min-h-full flex-col items-center justify-center py-16 text-center">
                  <span className="flex h-14 w-14 items-center justify-center rounded-2xl border border-emerald-500/25 bg-emerald-500/10 text-emerald-400">
                    <LoaderCircle className="h-6 w-6 animate-spin" aria-hidden="true" />
                  </span>
                  <p className="mt-4 font-display text-lg font-bold text-zinc-100">
                    Montando sua sessão...
                  </p>
                  <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
                    {modo === 'trilha'
                      ? 'Selecionando questões, flashcards e pares para o seu treino.'
                      : 'Reunindo os erros do caderno e os itens vencidos no SRS.'}
                  </p>
                </div>
              )}

              {fase === 'erro' && (
                <div
                  role="alert"
                  className="flex min-h-full flex-col items-center justify-center py-12 text-center"
                >
                  <span className="flex h-14 w-14 items-center justify-center rounded-2xl border border-red-500/25 bg-red-500/10 text-red-400">
                    <CircleAlert className="h-6 w-6" aria-hidden="true" />
                  </span>
                  <p className="mt-4 font-display text-lg font-bold text-zinc-100">
                    Não deu para montar a sessão
                  </p>
                  <p className="mt-1 max-w-xs text-sm leading-relaxed text-zinc-400">
                    Confira sua conexão com o Supabase e tente de novo.
                  </p>
                  <div className="mt-5 flex w-full max-w-xs flex-col gap-2.5">
                    <button
                      type="button"
                      onClick={() => void carregarItens()}
                      className="flex h-12 items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-sm font-semibold text-zinc-950 transition-colors active:bg-emerald-400"
                    >
                      <RefreshCw className="h-4 w-4" aria-hidden="true" />
                      Tentar de novo
                    </button>
                    <button
                      type="button"
                      onClick={onClose}
                      className="h-12 rounded-2xl border border-zinc-700 bg-zinc-900 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-800"
                    >
                      Fechar
                    </button>
                  </div>
                </div>
              )}

              {fase === 'vazio' && (
                <div className="flex min-h-full flex-col items-center justify-center py-10 text-center">
                  <span className="flex h-16 w-16 items-center justify-center rounded-3xl border border-zinc-800 bg-zinc-900 text-zinc-400">
                    {modo === 'trilha' ? (
                      <Database className="h-7 w-7" aria-hidden="true" />
                    ) : (
                      <Inbox className="h-7 w-7" aria-hidden="true" />
                    )}
                  </span>
                  <h2 className="mt-4 font-display text-xl font-bold text-zinc-50">
                    {modo === 'trilha' ? 'Nada para estudar por aqui ainda' : 'Fila de revisão zerada'}
                  </h2>
                  {modo === 'trilha' ? (
                    <p className="mt-2 max-w-xs text-sm leading-relaxed text-zinc-400">
                      {materiaNome?.trim()
                        ? `Ainda não há questões, flashcards ou exercícios de pares cadastrados em ${materiaNome}.`
                        : 'Ainda não há questões, flashcards ou exercícios de pares cadastrados no Supabase.'}{' '}
                      Basta cadastrar conteúdos nas tabelas{' '}
                      <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                        questoes
                      </code>
                      ,{' '}
                      <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                        flashcards
                      </code>{' '}
                      e{' '}
                      <code className="rounded bg-zinc-800 px-1 py-0.5 text-[12px] text-zinc-300">
                        exercicios_pares
                      </code>{' '}
                      para montar sua trilha.
                    </p>
                  ) : (
                    <p className="mt-2 max-w-xs text-sm leading-relaxed text-zinc-400">
                      Nenhum erro pendente no caderno e nada vencendo no SRS agora. Quando você
                      errar uma questão ou tiver itens para revisar, eles aparecem aqui
                      automaticamente.
                    </p>
                  )}
                  <div className="mt-6 flex w-full max-w-xs flex-col gap-2.5">
                    <button
                      type="button"
                      onClick={() => void carregarItens()}
                      className="flex h-12 items-center justify-center gap-2 rounded-2xl border border-zinc-700 bg-zinc-900 text-sm font-semibold text-zinc-100 transition-colors active:bg-zinc-800"
                    >
                      <RefreshCw className="h-4 w-4" aria-hidden="true" />
                      Verificar de novo
                    </button>
                    <button
                      type="button"
                      onClick={onClose}
                      className="h-12 rounded-2xl bg-emerald-500 text-sm font-semibold text-zinc-950 transition-colors active:bg-emerald-400"
                    >
                      Voltar
                    </button>
                  </div>
                </div>
              )}

              {fase === 'pronto' && itemAtual && (
                <AnimatePresence mode="wait" initial={false}>
                  <motion.div
                    key={itemAtual.key}
                    initial={{ opacity: 0, x: 24 }}
                    animate={{ opacity: 1, x: 0 }}
                    exit={{ opacity: 0, x: -24 }}
                    transition={{ duration: 0.22, ease: [0.22, 1, 0.36, 1] }}
                  >
                    {itemAtual.tipo === 'questao' && (
                      <QuestaoCard
                        questao={itemAtual.questao}
                        onAnswer={(acertou, tempoSeg) =>
                          responderQuestao(itemAtual.questao, acertou, tempoSeg)
                        }
                      />
                    )}
                    {itemAtual.tipo === 'flashcard' && (
                      <FlashcardItem
                        flashcard={itemAtual.flashcard}
                        onRate={(dificuldade) => avaliarFlashcard(itemAtual.flashcard, dificuldade)}
                      />
                    )}
                    {itemAtual.tipo === 'pares' && (
                      <ParesGame
                        exercicio={itemAtual.exercicio}
                        onComplete={(erros, tempoSeg) =>
                          completarPares(itemAtual.exercicio, erros, tempoSeg)
                        }
                      />
                    )}
                  </motion.div>
                </AnimatePresence>
              )}

              {fase === 'resumo' && resumo && (
                <motion.div
                  key="resumo"
                  initial={{ opacity: 0, y: 16 }}
                  animate={{ opacity: 1, y: 0 }}
                  transition={{ duration: 0.35, ease: [0.22, 1, 0.36, 1] }}
                  className="flex min-h-full flex-col justify-center py-6"
                >
                  <div className="flex flex-col items-center text-center">
                    <motion.span
                      initial={{ scale: 0.6, rotate: -12, opacity: 0 }}
                      animate={{ scale: 1, rotate: 0, opacity: 1 }}
                      transition={{ type: 'spring', stiffness: 280, damping: 18, delay: 0.08 }}
                      className="flex h-20 w-20 items-center justify-center rounded-[28px] border border-emerald-500/30 bg-emerald-500/12 text-emerald-400 shadow-[0_20px_50px_-20px_rgba(16,185,129,0.7)]"
                    >
                      <PartyPopper className="h-9 w-9" aria-hidden="true" />
                    </motion.span>
                    <p className="mt-5 text-[10px] font-semibold tracking-[0.22em] text-emerald-400 uppercase">
                      {modo === 'trilha' ? 'Trilha concluída' : 'Revisão concluída'}
                    </p>
                    <h2 className="mt-1 font-display text-2xl leading-tight font-bold text-zinc-50">
                      {resumo.xp > 0 ? 'Missão cumprida!' : 'Sessão concluída!'}
                    </h2>
                    <p className="mt-2 max-w-xs text-sm leading-relaxed text-zinc-400">
                      {resumo.xp > 0
                        ? `${resumo.total} ${resumo.total === 1 ? 'item concluído' : 'itens concluídos'} rumo à farda. Constância é a sua arma.`
                        : 'Cada erro de hoje virou revisão programada. Volte amanhã e vire o jogo.'}
                    </p>
                  </div>

                  <div className="mt-6 grid grid-cols-2 gap-3">
                    <div className="flex flex-col rounded-3xl border border-amber-500/25 bg-zinc-900 p-4">
                      <span className="flex items-center gap-1.5 text-[10px] font-semibold tracking-[0.18em] text-amber-400 uppercase">
                        <Zap className="h-3.5 w-3.5" aria-hidden="true" />
                        XP ganho
                      </span>
                      <p className="mt-auto pt-3 font-display text-3xl leading-none font-bold text-zinc-50 tabular-nums">
                        <span className="text-amber-400">+</span>
                        {resumo.xp}
                      </p>
                    </div>
                    <div className="flex flex-col rounded-3xl border border-emerald-500/25 bg-zinc-900 p-4">
                      <span className="flex items-center gap-1.5 text-[10px] font-semibold tracking-[0.18em] text-emerald-400 uppercase">
                        <Target className="h-3.5 w-3.5 shrink-0" aria-hidden="true" />
                        Acerto na sessão
                      </span>
                      <p className="mt-auto pt-3 font-display text-3xl leading-none font-bold text-zinc-50 tabular-nums">
                        {pctAcerto}
                        <span className="text-lg text-emerald-400">%</span>
                      </p>
                    </div>
                  </div>

                  <div className="mt-3 rounded-3xl border border-zinc-800 bg-zinc-900 p-4">
                    <p className="flex items-center gap-1.5 text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
                      <Sparkles className="h-3.5 w-3.5 text-emerald-400" aria-hidden="true" />
                      O que passou pela sessão
                    </p>
                    <ul className="mt-3 divide-y divide-zinc-800/80 text-sm">
                      {resumo.questoes > 0 && (
                        <li className="flex items-center justify-between gap-3 pb-2.5">
                          <span className="flex items-center gap-2 text-zinc-300">
                            <ListChecks className="h-4 w-4 text-emerald-400" aria-hidden="true" />
                            Questões
                          </span>
                          <span className="text-zinc-400 tabular-nums">
                            <strong className="font-semibold text-zinc-100">
                              {resumo.acertosQuestoes}
                            </strong>
                            /{resumo.questoes} certas
                          </span>
                        </li>
                      )}
                      {resumo.flashcards > 0 && (
                        <li className="flex items-center justify-between gap-3 py-2.5">
                          <span className="flex items-center gap-2 text-zinc-300">
                            <Layers className="h-4 w-4 text-emerald-400" aria-hidden="true" />
                            Flashcards
                          </span>
                          <span className="text-zinc-400 tabular-nums">
                            {resumo.flashcards} {resumo.flashcards === 1 ? 'revisado' : 'revisados'}
                          </span>
                        </li>
                      )}
                      {resumo.pares > 0 && (
                        <li className="flex items-center justify-between gap-3 pt-2.5">
                          <span className="flex items-center gap-2 text-zinc-300">
                            <Repeat className="h-4 w-4 text-emerald-400" aria-hidden="true" />
                            Pares
                          </span>
                          <span className="text-zinc-400 tabular-nums">
                            {resumo.pares} {resumo.pares === 1 ? 'concluído' : 'concluídos'}
                          </span>
                        </li>
                      )}
                    </ul>
                  </div>

                  {resumo.falhas > 0 && (
                    <div
                      role="alert"
                      className="mt-3 flex items-start gap-2.5 rounded-2xl border border-amber-500/30 bg-amber-500/10 p-3.5 text-[13px] leading-relaxed text-amber-200"
                    >
                      <CircleAlert className="mt-0.5 h-4 w-4 shrink-0 text-amber-400" aria-hidden="true" />
                      <span>
                        {resumo.falhas === 1
                          ? '1 item não foi salvo no servidor.'
                          : `${resumo.falhas} itens não foram salvos no servidor.`}{' '}
                        Confira sua conexão: o progresso desses itens pode não aparecer no perfil.
                      </span>
                    </div>
                  )}

                  <motion.button
                    type="button"
                    whileTap={{ scale: 0.98 }}
                    onClick={concluirSessao}
                    className="mt-6 flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(16,185,129,0.95)] transition-colors hover:bg-emerald-400 active:bg-emerald-400"
                  >
                    <Check className="h-4 w-4" aria-hidden="true" />
                    Concluir
                  </motion.button>
                </motion.div>
              )}
            </div>

            {/* Confirmação de saída */}
            <AnimatePresence>
              {confirmandoSaida && (
                <motion.div
                  key="confirmar-saida"
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  exit={{ opacity: 0 }}
                  transition={{ duration: 0.18 }}
                  className="absolute inset-0 z-20 flex items-center justify-center bg-black/75 px-5 backdrop-blur-sm"
                >
                  <motion.div
                    role="alertdialog"
                    aria-modal="true"
                    aria-labelledby="sair-sessao-titulo"
                    aria-describedby="sair-sessao-descricao"
                    initial={{ opacity: 0, scale: 0.94, y: 12 }}
                    animate={{ opacity: 1, scale: 1, y: 0 }}
                    exit={{ opacity: 0, scale: 0.96, y: 8 }}
                    transition={{ duration: 0.2, ease: [0.22, 1, 0.36, 1] }}
                    className="w-full max-w-sm rounded-3xl border border-zinc-800 bg-zinc-900 p-5 shadow-2xl"
                  >
                    <h2
                      id="sair-sessao-titulo"
                      className="font-display text-lg font-bold text-zinc-50"
                    >
                      Sair da sessão?
                    </h2>
                    <p
                      id="sair-sessao-descricao"
                      className="mt-2 text-sm leading-relaxed text-zinc-400"
                    >
                      O que você já concluiu ficou salvo. Os itens restantes continuam disponíveis
                      na trilha ou na fila de revisão.
                    </p>
                    <div className="mt-5 flex flex-col gap-2.5">
                      <motion.button
                        type="button"
                        whileTap={{ scale: 0.98 }}
                        onClick={() => setConfirmandoSaida(false)}
                        className="h-12 w-full rounded-2xl bg-emerald-500 text-sm font-semibold text-zinc-950 transition-colors active:bg-emerald-400"
                      >
                        Continuar estudando
                      </motion.button>
                      <button
                        type="button"
                        onClick={confirmarSaida}
                        className="h-12 w-full rounded-2xl border border-red-500/30 bg-red-500/10 text-sm font-semibold text-red-300 transition-colors active:bg-red-500/20"
                      >
                        Sair da sessão
                      </button>
                    </div>
                  </motion.div>
                </motion.div>
              )}
            </AnimatePresence>
          </div>
        </motion.div>
      )}
    </AnimatePresence>,
    document.body,
  )
}
