import { useEffect, useRef, useState } from 'react'
import { AnimatePresence, motion } from 'framer-motion'
import {
  ArrowRight,
  Check,
  CircleX,
  Clock,
  Lightbulb,
  Scissors,
  TriangleAlert,
  X,
} from 'lucide-react'
import type { Questao } from '../../types/database'

interface QuestaoCardProps {
  questao: Questao
  onAnswer: (acertou: boolean, tempoSeg: number) => void
}

function normalizarLetra(valor: string): string {
  return valor.trim().toUpperCase()
}

export default function QuestaoCard({ questao, onAnswer }: QuestaoCardProps) {
  const [selecionada, setSelecionada] = useState<string | null>(null)
  const [riscadas, setRiscadas] = useState<Set<string>>(() => new Set())
  const [respondida, setRespondida] = useState(false)
  const [acertou, setAcertou] = useState(false)
  const [tempoGasto, setTempoGasto] = useState(0)
  const inicioRef = useRef<number>(Date.now())

  // Reinicia o estado interno quando a questão exibida muda.
  useEffect(() => {
    setSelecionada(null)
    setRiscadas(new Set())
    setRespondida(false)
    setAcertou(false)
    setTempoGasto(0)
    inicioRef.current = Date.now()
  }, [questao.id])

  const gabarito = normalizarLetra(questao.gabarito)
  const banca = questao.banca?.trim() || 'Instituto AOCP'

  function alternarRiscada(letra: string) {
    if (respondida) return
    setRiscadas((atual) => {
      const proximo = new Set(atual)
      if (proximo.has(letra)) {
        proximo.delete(letra)
      } else {
        proximo.add(letra)
        if (selecionada === letra) setSelecionada(null)
      }
      return proximo
    })
  }

  function selecionar(letra: string) {
    if (respondida) return
    if (riscadas.has(letra)) return
    setSelecionada((atual) => (atual === letra ? null : letra))
  }

  function confirmar() {
    if (respondida || !selecionada) return
    const acertouAgora = selecionada === gabarito
    const segundos = Math.max(1, Math.round((Date.now() - inicioRef.current) / 1000))
    setAcertou(acertouAgora)
    setTempoGasto(segundos)
    setRespondida(true)
  }

  function continuar() {
    if (!respondida) return
    onAnswer(acertou, tempoGasto)
  }

  return (
    <article className="rounded-3xl border border-zinc-800 bg-zinc-900 p-4 shadow-[0_18px_40px_-28px_rgba(0,0,0,0.9)]">
      {/* Cabeçalho de badges */}
      <div className="flex flex-wrap items-center gap-2">
        <span className="inline-flex items-center rounded-full border border-zinc-700/80 bg-zinc-950/70 px-2.5 py-1 text-[10px] font-bold tracking-[0.14em] text-zinc-300 uppercase">
          {banca}
        </span>
        {questao.assunto && (
          <span className="inline-flex max-w-full items-center truncate rounded-full border border-emerald-500/25 bg-emerald-500/10 px-2.5 py-1 text-[11px] font-semibold text-emerald-300">
            <span className="truncate">{questao.assunto}</span>
          </span>
        )}
        {questao.pegadinha && (
          <span className="inline-flex items-center gap-1 rounded-full border border-amber-500/35 bg-amber-500/12 px-2.5 py-1 text-[10px] font-bold tracking-[0.12em] text-amber-300 uppercase">
            <TriangleAlert className="h-3 w-3" aria-hidden="true" />
            Pegadinha
          </span>
        )}
      </div>

      {/* Enunciado */}
      <p className="mt-4 text-[15px] leading-relaxed whitespace-pre-line text-zinc-100">
        {questao.enunciado}
      </p>

      <div className="mt-3 flex items-center justify-between gap-3">
        <p className="text-[11px] font-medium text-zinc-500">
          {respondida
            ? 'Alternativas travadas após a confirmação.'
            : 'Toque na alternativa. Use a tesoura para riscar opções.'}
        </p>
      </div>

      {/* Alternativas */}
      <ul className="mt-3 flex flex-col gap-2.5" aria-label="Alternativas">
        {questao.alternativas.map((alternativa, index) => {
          const letra = normalizarLetra(alternativa.letra)
          const riscada = riscadas.has(letra)
          const escolhida = selecionada === letra
          const ehCorreta = letra === gabarito
          const ehErradaEscolhida = respondida && escolhida && !ehCorreta

          let classeLinha = 'border-zinc-800 bg-zinc-950/50'
          let classeLetra = 'border-zinc-700 bg-zinc-900 text-zinc-300'

          if (!respondida) {
            if (escolhida) {
              classeLinha = 'border-emerald-400/70 bg-emerald-500/10'
              classeLetra = 'border-emerald-400 bg-emerald-500 text-zinc-950'
            } else if (riscada) {
              classeLinha = 'border-zinc-800/60 bg-zinc-950/30'
              classeLetra = 'border-zinc-800 bg-zinc-950 text-zinc-600'
            }
          } else if (ehCorreta) {
            classeLinha = 'border-emerald-500 bg-emerald-500/12'
            classeLetra = 'border-emerald-400 bg-emerald-500 text-zinc-950'
          } else if (ehErradaEscolhida) {
            classeLinha = 'border-red-500 bg-red-500/10'
            classeLetra = 'border-red-400 bg-red-500 text-zinc-950'
          } else {
            classeLinha = 'border-zinc-800/70 bg-zinc-950/30'
            classeLetra = 'border-zinc-800 bg-zinc-950 text-zinc-500'
          }

          return (
            <motion.li
              key={letra || index}
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.24, delay: 0.04 * index, ease: [0.22, 1, 0.36, 1] }}
            >
              <motion.div
                animate={
                  respondida && ehErradaEscolhida
                    ? { x: [0, -5, 5, -3, 3, 0] }
                    : { x: 0 }
                }
                transition={{ duration: 0.32 }}
                className={`flex items-stretch overflow-hidden rounded-2xl border transition-colors ${classeLinha} ${
                  respondida && !ehCorreta && !ehErradaEscolhida ? 'opacity-55' : ''
                }`}
              >
                <button
                  type="button"
                  onClick={() => selecionar(letra)}
                  disabled={respondida || riscada}
                  aria-pressed={escolhida}
                  aria-label={`Alternativa ${letra}${riscada ? ' (riscada)' : ''}`}
                  className="flex min-w-0 flex-1 items-start gap-3 px-3.5 py-3 text-left disabled:cursor-default"
                >
                  <span
                    className={`flex h-7 w-7 shrink-0 items-center justify-center rounded-lg border font-display text-xs font-bold transition-colors ${classeLetra}`}
                  >
                    {letra}
                  </span>
                  <span
                    className={`min-w-0 flex-1 text-sm leading-relaxed ${
                      riscada && !respondida
                        ? 'text-zinc-500 line-through decoration-amber-400/70 decoration-2'
                        : respondida && !ehCorreta && !ehErradaEscolhida
                          ? 'text-zinc-400'
                          : 'text-zinc-100'
                    }`}
                  >
                    {alternativa.texto}
                  </span>
                  {respondida && ehCorreta && (
                    <Check className="mt-0.5 h-5 w-5 shrink-0 text-emerald-400" aria-hidden="true" />
                  )}
                  {ehErradaEscolhida && (
                    <X className="mt-0.5 h-5 w-5 shrink-0 text-red-400" aria-hidden="true" />
                  )}
                </button>

                {!respondida && (
                  <button
                    type="button"
                    onClick={() => alternarRiscada(letra)}
                    aria-label={riscada ? `Restaurar alternativa ${letra}` : `Riscar alternativa ${letra}`}
                    aria-pressed={riscada}
                    title={riscada ? 'Restaurar alternativa' : 'Riscar alternativa'}
                    className={`flex w-11 shrink-0 items-center justify-center border-l transition-colors ${
                      riscada
                        ? 'border-amber-500/30 bg-amber-500/10 text-amber-300'
                        : 'border-zinc-800/80 text-zinc-500 active:bg-zinc-800 active:text-zinc-200'
                    }`}
                  >
                    <Scissors className="h-4 w-4" aria-hidden="true" />
                  </button>
                )}
              </motion.div>
            </motion.li>
          )
        })}
      </ul>

      {/* Feedback + comentário */}
      <AnimatePresence initial={false}>
        {respondida && (
          <motion.div
            key="feedback"
            initial={{ opacity: 0, y: 10, height: 0 }}
            animate={{ opacity: 1, y: 0, height: 'auto' }}
            exit={{ opacity: 0, height: 0 }}
            transition={{ duration: 0.28, ease: [0.22, 1, 0.36, 1] }}
            className="overflow-hidden"
          >
            <div className="mt-4 space-y-3">
              <div
                role="status"
                className={`flex items-center gap-2.5 rounded-2xl border px-4 py-3 ${
                  acertou
                    ? 'border-emerald-500/30 bg-emerald-500/10 text-emerald-200'
                    : 'border-red-500/30 bg-red-500/10 text-red-200'
                }`}
              >
                {acertou ? (
                  <Check className="h-4 w-4 shrink-0 text-emerald-400" aria-hidden="true" />
                ) : (
                  <CircleX className="h-4 w-4 shrink-0 text-red-400" aria-hidden="true" />
                )}
                <p className="flex-1 text-sm font-semibold">
                  {acertou
                    ? 'Resposta correta. Mandou bem!'
                    : `Resposta incorreta. O gabarito é a letra ${gabarito}.`}
                </p>
                <span className="inline-flex shrink-0 items-center gap-1 text-[11px] font-medium text-zinc-400 tabular-nums">
                  <Clock className="h-3.5 w-3.5" aria-hidden="true" />
                  {tempoGasto}s
                </span>
              </div>

              {questao.comentario && (
                <div className="rounded-2xl border border-zinc-800 bg-zinc-950/60 p-4">
                  <p className="flex items-center gap-1.5 text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                    <Lightbulb className="h-3.5 w-3.5" aria-hidden="true" />
                    Comentário do gabarito
                  </p>
                  <p className="mt-2 text-sm leading-relaxed whitespace-pre-line text-zinc-300">
                    {questao.comentario}
                  </p>
                </div>
              )}
            </div>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Ação */}
      <div className="mt-4">
        {!respondida ? (
          <motion.button
            type="button"
            whileTap={{ scale: 0.98 }}
            onClick={confirmar}
            disabled={!selecionada}
            className="flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(16,185,129,0.95)] transition-colors enabled:hover:bg-emerald-400 enabled:active:bg-emerald-400 disabled:cursor-not-allowed disabled:bg-zinc-800 disabled:text-zinc-500 disabled:shadow-none"
          >
            <Check className="h-4 w-4" aria-hidden="true" />
            Confirmar Resposta
          </motion.button>
        ) : (
          <motion.button
            type="button"
            whileTap={{ scale: 0.98 }}
            onClick={continuar}
            className="flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 text-base font-semibold text-zinc-950 shadow-[0_16px_36px_-16px_rgba(16,185,129,0.95)] transition-colors hover:bg-emerald-400 active:bg-emerald-400"
          >
            Continuar
            <ArrowRight className="h-4 w-4" aria-hidden="true" />
          </motion.button>
        )}
      </div>
    </article>
  )
}
