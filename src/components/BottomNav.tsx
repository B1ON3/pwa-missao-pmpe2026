import { motion } from 'framer-motion'
import { ClipboardCheck, GraduationCap, RotateCcw, User, type LucideIcon } from 'lucide-react'

export type TabId = 'aprender' | 'revisao' | 'simulados' | 'perfil'

interface BottomNavProps {
  active: TabId
  onChange: (tab: TabId) => void
}

const TABS: { id: TabId; label: string; icon: LucideIcon }[] = [
  { id: 'aprender', label: 'Aprender', icon: GraduationCap },
  { id: 'revisao', label: 'Revisão', icon: RotateCcw },
  { id: 'simulados', label: 'Simulados', icon: ClipboardCheck },
  { id: 'perfil', label: 'Perfil', icon: User },
]

export function BottomNav({ active, onChange }: BottomNavProps) {
  return (
    <nav
      aria-label="Navegação principal"
      className="fixed inset-x-0 bottom-0 z-40 border-t border-zinc-800/80 bg-zinc-950/90 backdrop-blur-xl"
      style={{ paddingBottom: 'env(safe-area-inset-bottom)' }}
    >
      <div className="mx-auto grid max-w-md grid-cols-4 px-2 pt-1.5 pb-1.5">
        {TABS.map(({ id, label, icon: Icon }) => {
          const isActive = active === id
          return (
            <button
              key={id}
              type="button"
              onClick={() => onChange(id)}
              aria-current={isActive ? 'page' : undefined}
              className="group relative flex min-h-[56px] flex-col items-center justify-center gap-1 rounded-2xl px-2 py-1.5 select-none"
            >
              <span
                className={`relative flex h-8 w-14 items-center justify-center rounded-xl transition-colors duration-200 ${
                  isActive ? 'text-emerald-400' : 'text-zinc-500 group-active:text-zinc-300'
                }`}
              >
                {isActive && (
                  <motion.span
                    layoutId="bottom-nav-active"
                    className="absolute inset-0 rounded-xl border border-emerald-500/25 bg-emerald-500/10"
                    transition={{ type: 'spring', stiffness: 480, damping: 36 }}
                  />
                )}
                <Icon
                  className="relative h-[22px] w-[22px]"
                  strokeWidth={isActive ? 2.4 : 2}
                  aria-hidden="true"
                />
              </span>
              <span
                className={`text-[11px] leading-none transition-colors duration-200 ${
                  isActive ? 'font-semibold text-emerald-300' : 'font-medium text-zinc-500'
                }`}
              >
                {label}
              </span>
            </button>
          )
        })}
      </div>
    </nav>
  )
}
