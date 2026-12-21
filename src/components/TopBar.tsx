import { Flame, Zap } from 'lucide-react'

interface TopBarProps {
  title: string
  streak: number
  xp: number
  loading?: boolean
}

const numberFormatter = new Intl.NumberFormat('pt-BR')

export function TopBar({ title, streak, xp, loading = false }: TopBarProps) {
  const streakLabel = `${streak} ${streak === 1 ? 'dia' : 'dias'} de sequência`
  const xpLabel = `${xp} pontos de experiência`

  return (
    <header
      className="fixed inset-x-0 top-0 z-40 border-b border-zinc-800/70 bg-zinc-950/85 backdrop-blur-xl"
      style={{ paddingTop: 'env(safe-area-inset-top)' }}
    >
      <div className="mx-auto flex h-14 max-w-md items-center justify-between gap-3 px-4">
        <div className="min-w-0">
          <p className="font-display text-[10px] leading-none font-semibold tracking-[0.24em] text-zinc-500 uppercase">
            Missão PMPE 2026
          </p>
          <h1 className="mt-1 truncate font-display text-lg leading-none font-bold text-zinc-50">
            {title}
          </h1>
        </div>

        <div className="flex shrink-0 items-center gap-1.5">
          <div
            role="status"
            aria-label={streakLabel}
            title={streakLabel}
            className="flex items-center gap-1 rounded-full border border-amber-500/25 bg-amber-500/10 py-1 pr-2.5 pl-1.5"
          >
            <Flame className="h-3.5 w-3.5 fill-amber-400 text-amber-400" aria-hidden="true" />
            <span
              className={`font-display text-xs font-bold text-amber-300 tabular-nums transition-opacity ${
                loading ? 'opacity-40' : 'opacity-100'
              }`}
            >
              {loading ? '–' : numberFormatter.format(streak)}
            </span>
          </div>

          <div
            role="status"
            aria-label={xpLabel}
            title={xpLabel}
            className="flex items-center gap-1 rounded-full border border-emerald-500/25 bg-emerald-500/10 py-1 pr-2.5 pl-1.5"
          >
            <Zap className="h-3.5 w-3.5 fill-emerald-400 text-emerald-400" aria-hidden="true" />
            <span
              className={`font-display text-xs font-bold text-emerald-300 tabular-nums transition-opacity ${
                loading ? 'opacity-40' : 'opacity-100'
              }`}
            >
              {loading ? '–' : `${numberFormatter.format(xp)} XP`}
            </span>
          </div>
        </div>
      </div>
    </header>
  )
}
