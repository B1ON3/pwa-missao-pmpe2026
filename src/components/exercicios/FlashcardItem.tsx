import { useEffect, useState } from 'react'
import { AnimatePresence, motion } from 'framer-motion'
import { Check, Frown, Layers, Meh, RotateCw, Smile } from 'lucide-react'
import type { Flashcard } from '../../types/database'

export type DificuldadeFlashcard = 'errei' | 'dificil' | 'facil'

interface FlashcardItemProps {
  flashcard: Flashcard
  onRate: (dificuldade: DificuldadeFlashcard) => void
}

const BOTOES: {
  id: DificuldadeFlashcard
  rotulo: string
  dica: string
  icone: typeof Smile
  classe: string
}[] = [
  {
    id: 'errei',
    rotulo: 'Errei',
    dica: 'Revisar já',
    icone: Frown,
    classe:
      'border-red-500/35 bg-red-500/10 text-red-300 active:bg-red-500/20 hover:bg-red-500/15',
  },
  {
    id: 'dificil',
    rotulo: 'Difícil',
    dica: 'Em 1 dia',
    icone: Meh,
    classe:
      'border-amber-500/35 bg-amber-500/10 text-amber-300 active:bg-amber-500/20 hover:bg-amber-500/15',
  },
  {
    id: 'facil',
    rotulo: 'Fácil',
    dica: 'Em 3+ dias',
    icone: Smile,
    classe:
      'border-emerald-500/35 bg-emerald-500/10 text-emerald-300 active:bg-emerald-500/20 hover:bg-emerald-500/15',
  },
]

export default function FlashcardItem({ flashcard, onRate }: FlashcardItemProps) {
  const [virado, setVirado] = useState(false)
  const [revelado, setRevelado] = useState(false)
  const [escolha, setEscolha] = useState<DificuldadeFlashcard | null>(null)

  useEffect(() => {
    setVirado(false)
    setRevelado(false)
    setEscolha(null)
  }, [flashcard.id])

  function virar() {
    if (escolha) return
    setVirado((atual) => !atual)
    setRevelado(true)
  }

  function avaliar(dificuldade: DificuldadeFlashcard) {
    if (escolha) return
    setEscolha(dificuldade)
    onRate(dificuldade)
  }

  return (
    <div className="flex flex-col gap-4">
      <div className="[perspective:1400px]">
        <motion.div
          animate={{ rotateY: virado ? 180 : 0 }}
          transition={{ duration: 0.55, ease: [0.22, 1, 0.36, 1] }}
          className="relative h-[352px] w-full"
          style={{ transformStyle: 'preserve-3d' }}
        >
          {/* Frente */}
          <button
            type="button"
            onClick={virar}
            aria-label="Virar flashcard para ver a resposta"
            tabIndex={virado ? -1 : 0}
            aria-hidden={virado}
            className="absolute inset-0 flex h-full w-full flex-col rounded-3xl border border-zinc-800 bg-zinc-900 p-5 text-left shadow-[0_18px_40px_-28px_rgba(0,0,0,0.9)] outline-none"
            style={{ backfaceVisibility: 'hidden', WebkitBackfaceVisibility: 'hidden' }}
          >
            <span
              aria-hidden="true"
              className="pointer-events-none absolute -top-16 -right-12 h-44 w-44 rounded-full bg-emerald-500/10 blur-3xl"
            />
            <span className="relative flex items-center justify-between gap-3">
              <span className="inline-flex items-center gap-1.5 rounded-full border border-zinc-700/80 bg-zinc-950/70 px-2.5 py-1 text-[10px] font-bold tracking-[0.16em] text-zinc-300 uppercase">
                <Layers className="h-3 w-3 text-emerald-400" aria-hidden="true" />
                Flashcard
              </span>
              <span className="inline-flex items-center gap-1.5 text-[11px] font-medium text-zinc-500">
                <RotateCw className="h-3.5 w-3.5" aria-hidden="true" />
                Toque para virar
              </span>
            </span>

            <span className="no-scrollbar relative mt-5 flex-1 overflow-y-auto">
              <span className="block text-[10px] font-semibold tracking-[0.2em] text-zinc-500 uppercase">
                Pergunta
              </span>
              <span className="mt-2 block font-display text-xl leading-snug font-bold whitespace-pre-line text-zinc-50">
                {flashcard.frente}
              </span>
            </span>

            <span className="relative mt-4 flex items-center justify-center gap-2 rounded-2xl border border-zinc-800 bg-zinc-950/60 py-3 text-[13px] font-semibold text-zinc-300">
              <RotateCw className="h-4 w-4 text-emerald-400" aria-hidden="true" />
              Revelar resposta
            </span>
          </button>

          {/* Verso */}
          <button
            type="button"
            onClick={virar}
            aria-label="Voltar para a pergunta do flashcard"
            tabIndex={virado ? 0 : -1}
            aria-hidden={!virado}
            className="absolute inset-0 flex h-full w-full flex-col rounded-3xl border border-emerald-500/35 bg-zinc-900 p-5 text-left shadow-[0_18px_40px_-28px_rgba(16,185,129,0.45)] outline-none"
            style={{
              backfaceVisibility: 'hidden',
              WebkitBackfaceVisibility: 'hidden',
              transform: 'rotateY(180deg)',
            }}
          >
            <span
              aria-hidden="true"
              className="pointer-events-none absolute -top-16 -right-12 h-44 w-44 rounded-full bg-emerald-500/15 blur-3xl"
            />
            <span className="relative flex items-center justify-between gap-3">
              <span className="inline-flex items-center gap-1.5 rounded-full border border-emerald-500/30 bg-emerald-500/10 px-2.5 py-1 text-[10px] font-bold tracking-[0.16em] text-emerald-300 uppercase">
                <Check className="h-3 w-3" aria-hidden="true" />
                Resposta
              </span>
              <span className="inline-flex items-center gap-1.5 text-[11px] font-medium text-zinc-500">
                <RotateCw className="h-3.5 w-3.5" aria-hidden="true" />
                Voltar à pergunta
              </span>
            </span>

            <span className="no-scrollbar relative mt-5 flex-1 overflow-y-auto">
              <span className="block text-[10px] font-semibold tracking-[0.2em] text-emerald-400 uppercase">
                Lei seca / conceito
              </span>
              <span className="mt-2 block text-[15px] leading-relaxed whitespace-pre-line text-zinc-100">
                {flashcard.verso}
              </span>
            </span>

            <span className="relative mt-4 rounded-2xl border border-zinc-800 bg-zinc-950/60 px-3 py-2.5 text-center text-xs font-medium text-zinc-400">
              Agora diga: como você foi?
            </span>
          </button>
        </motion.div>
      </div>

      {/* Avaliação */}
      <AnimatePresence initial={false}>
        {revelado && (
          <motion.div
            key="avaliacao"
            initial={{ opacity: 0, y: 12 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: 8 }}
            transition={{ duration: 0.26, ease: [0.22, 1, 0.36, 1] }}
          >
            <p className="mb-2 text-center text-[11px] font-semibold tracking-[0.16em] text-zinc-500 uppercase">
              Como você foi?
            </p>
            <div className="grid grid-cols-3 gap-2.5">
              {BOTOES.map(({ id, rotulo, dica, icone: Icone, classe }) => {
                const escolhido = escolha === id
                const apagado = escolha !== null && !escolhido
                return (
                  <motion.button
                    key={id}
                    type="button"
                    whileTap={{ scale: 0.96 }}
                    onClick={() => avaliar(id)}
                    disabled={escolha !== null}
                    aria-pressed={escolhido}
                    className={`flex flex-col items-center justify-center gap-1 rounded-2xl border px-2 py-3.5 transition-opacity disabled:cursor-default ${classe} ${
                      apagado ? 'opacity-35' : ''
                    } ${escolhido ? 'ring-2 ring-current/40' : ''}`}
                  >
                    <Icone className="h-5 w-5" aria-hidden="true" />
                    <span className="font-display text-sm leading-none font-bold">{rotulo}</span>
                    <span className="text-[10px] font-medium text-zinc-400">{dica}</span>
                  </motion.button>
                )
              })}
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  )
}
