import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { AnimatePresence, motion } from 'framer-motion'
import { Check, CircleX, Link2, Shuffle } from 'lucide-react'
import type { ExercicioPares } from '../../types/database'

interface ParesGameProps {
  exercicio: ExercicioPares
  onComplete: (erros: number, tempoSeg: number) => void
}

interface ItemColuna {
  key: number
  texto: string
}

function embaralhar<T>(lista: T[]): T[] {
  const copia = [...lista]
  for (let i = copia.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[copia[i], copia[j]] = [copia[j], copia[i]]
  }
  return copia
}

export default function ParesGame({ exercicio, onComplete }: ParesGameProps) {
  const totalPares = exercicio.pares.length

  const colunas = useMemo(() => {
    const baseEsq: ItemColuna[] = exercicio.pares.map((par, index) => ({
      key: index,
      texto: par.esq,
    }))
    const baseDir: ItemColuna[] = exercicio.pares.map((par, index) => ({
      key: index,
      texto: par.dir,
    }))
    const esq = embaralhar(baseEsq)
    let dir = embaralhar(baseDir)
    // Evita que a coluna da direita comece exatamente na mesma ordem da esquerda.
    if (dir.length > 1 && dir.every((item, i) => item.key === esq[i]?.key)) {
      dir = [...dir.slice(1), dir[0]]
    }
    return { esq, dir }
  }, [exercicio])

  const [selecionadoEsq, setSelecionadoEsq] = useState<number | null>(null)
  const [selecionadoDir, setSelecionadoDir] = useState<number | null>(null)
  const [concluidos, setConcluidos] = useState<Set<number>>(() => new Set())
  const [erros, setErros] = useState(0)
  const [errado, setErrado] = useState<{ esq: number; dir: number } | null>(null)
  const [finalizado, setFinalizado] = useState(false)

  const inicioRef = useRef<number>(Date.now())
  const concluiuRef = useRef(false)
  const timersRef = useRef<number[]>([])

  const agendar = useCallback((fn: () => void, ms: number) => {
    const id = window.setTimeout(fn, ms)
    timersRef.current.push(id)
  }, [])

  // Reinicia o jogo quando o exercício muda.
  useEffect(() => {
    setSelecionadoEsq(null)
    setSelecionadoDir(null)
    setConcluidos(new Set())
    setErros(0)
    setErrado(null)
    setFinalizado(false)
    inicioRef.current = Date.now()
    concluiuRef.current = false
    return () => {
      for (const id of timersRef.current) window.clearTimeout(id)
      timersRef.current = []
    }
  }, [exercicio.id])

  const travado = errado !== null || finalizado

  function avaliar(esqKey: number, dirKey: number) {
    setSelecionadoEsq(null)
    setSelecionadoDir(null)

    if (esqKey === dirKey) {
      const proximos = new Set(concluidos)
      proximos.add(esqKey)
      setConcluidos(proximos)

      if (proximos.size === totalPares && !concluiuRef.current) {
        concluiuRef.current = true
        setFinalizado(true)
        const segundos = Math.max(1, Math.round((Date.now() - inicioRef.current) / 1000))
        const errosFinais = erros
        agendar(() => onComplete(errosFinais, segundos), 1100)
      }
      return
    }

    setErros((valor) => valor + 1)
    setErrado({ esq: esqKey, dir: dirKey })
    agendar(() => setErrado(null), 650)
  }

  function clicarEsq(key: number) {
    if (travado || concluidos.has(key)) return
    if (selecionadoDir !== null) {
      avaliar(key, selecionadoDir)
      return
    }
    setSelecionadoEsq((atual) => (atual === key ? null : key))
  }

  function clicarDir(key: number) {
    if (travado || concluidos.has(key)) return
    if (selecionadoEsq !== null) {
      avaliar(selecionadoEsq, key)
      return
    }
    setSelecionadoDir((atual) => (atual === key ? null : key))
  }

  if (totalPares === 0) {
    return (
      <div className="rounded-3xl border border-zinc-800 bg-zinc-900 p-5 text-center">
        <p className="text-sm text-zinc-400">Este exercício de pares ainda não tem itens.</p>
      </div>
    )
  }

  return (
    <section className="rounded-3xl border border-zinc-800 bg-zinc-900 p-4 shadow-[0_18px_40px_-28px_rgba(0,0,0,0.9)]">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <span className="inline-flex items-center gap-1.5 rounded-full border border-amber-500/30 bg-amber-500/10 px-2.5 py-1 text-[10px] font-bold tracking-[0.16em] text-amber-300 uppercase">
            <Link2 className="h-3 w-3" aria-hidden="true" />
            Pares
          </span>
          <h3 className="mt-2 font-display text-lg leading-tight font-bold text-zinc-50">
            {exercicio.titulo}
          </h3>
        </div>
        <span className="inline-flex shrink-0 items-center gap-1.5 rounded-full border border-red-500/30 bg-red-500/10 px-2.5 py-1 text-[11px] font-bold text-red-300 tabular-nums">
          <CircleX className="h-3.5 w-3.5" aria-hidden="true" />
          {erros} {erros === 1 ? 'erro' : 'erros'}
        </span>
      </div>

      <p className="mt-2 flex items-start gap-1.5 text-[12px] leading-relaxed text-zinc-400">
        <Shuffle className="mt-0.5 h-3.5 w-3.5 shrink-0 text-zinc-500" aria-hidden="true" />
        Toque em um item da esquerda e no par correspondente da direita.
      </p>

      <div className="mt-4 flex items-center justify-between text-[11px] font-semibold text-zinc-500">
        <span className="tracking-[0.14em] uppercase">Coluna A</span>
        <span className="tabular-nums">
          {concluidos.size} de {totalPares} pares
        </span>
        <span className="tracking-[0.14em] uppercase">Coluna B</span>
      </div>

      <div className="mt-2 grid grid-cols-2 gap-2.5">
        {(
          [
            { itens: colunas.esq, lado: 'esq' as const },
            { itens: colunas.dir, lado: 'dir' as const },
          ]
        ).map(({ itens, lado }) => (
          <ul key={lado} className="flex flex-col gap-2.5" aria-label={lado === 'esq' ? 'Coluna A' : 'Coluna B'}>
            {itens.map((item, posicao) => {
              const concluido = concluidos.has(item.key)
              const selecionado =
                lado === 'esq' ? selecionadoEsq === item.key : selecionadoDir === item.key
              const ehErrado =
                errado !== null && (lado === 'esq' ? errado.esq === item.key : errado.dir === item.key)

              let classe =
                'border-zinc-800 bg-zinc-950/60 text-zinc-200 active:border-zinc-600 active:bg-zinc-800/80'
              if (selecionado) {
                classe = 'border-emerald-400 bg-emerald-500/15 text-zinc-50 shadow-[0_0_0_3px_rgba(16,185,129,0.12)]'
              }
              if (concluido) {
                classe = 'border-emerald-500/40 bg-emerald-500/10 text-emerald-200/80'
              }
              if (ehErrado) {
                classe = 'border-red-500 bg-red-500/15 text-red-200'
              }

              return (
                <motion.li key={item.key} initial={{ opacity: 0, y: 10 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: 0.25, delay: posicao * 0.035 }}>
                  <motion.button
                    type="button"
                    onClick={() => (lado === 'esq' ? clicarEsq(item.key) : clicarDir(item.key))}
                    disabled={concluido}
                    aria-pressed={selecionado}
                    animate={
                      ehErrado
                        ? { x: [0, -6, 6, -5, 5, -2, 0] }
                        : concluido
                          ? { scale: [1, 1.03, 1] }
                          : { x: 0, scale: 1 }
                    }
                    whileTap={concluido ? undefined : { scale: 0.97 }}
                    transition={{ duration: 0.36 }}
                    className={`flex min-h-[68px] w-full items-center justify-between gap-2 rounded-2xl border px-3 py-2.5 text-left text-[13px] leading-snug font-medium transition-colors disabled:cursor-default ${classe}`}
                  >
                    <span className={`min-w-0 flex-1 ${concluido ? 'opacity-70' : ''}`}>{item.texto}</span>
                    <AnimatePresence initial={false}>
                      {concluido && (
                        <motion.span
                          key="ok"
                          initial={{ scale: 0, opacity: 0 }}
                          animate={{ scale: 1, opacity: 1 }}
                          className="flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-emerald-500 text-zinc-950"
                        >
                          <Check className="h-3 w-3" aria-hidden="true" />
                        </motion.span>
                      )}
                    </AnimatePresence>
                  </motion.button>
                </motion.li>
              )
            })}
          </ul>
        ))}
      </div>

      <AnimatePresence initial={false}>
        {finalizado && (
          <motion.div
            key="pares-ok"
            role="status"
            initial={{ opacity: 0, y: 10, height: 0 }}
            animate={{ opacity: 1, y: 0, height: 'auto' }}
            exit={{ opacity: 0, height: 0 }}
            className="overflow-hidden"
          >
            <p className="mt-4 flex items-center justify-center gap-2 rounded-2xl border border-emerald-500/30 bg-emerald-500/10 px-4 py-3 text-sm font-semibold text-emerald-200">
              <Check className="h-4 w-4 text-emerald-400" aria-hidden="true" />
              Todos os pares! {erros === 0 ? 'Zero erros.' : `${erros} ${erros === 1 ? 'erro' : 'erros'} no caminho.`}
            </p>
          </motion.div>
        )}
      </AnimatePresence>
    </section>
  )
}
