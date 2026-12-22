import { useCallback, useState } from 'react'
import { AnimatePresence, MotionConfig, motion } from 'framer-motion'
import { LoaderCircle } from 'lucide-react'
import { BottomNav, type TabId } from './components/BottomNav'
import { TopBar } from './components/TopBar'
import { AuthProvider, useAuth } from './contexts/AuthContext'
import { streakAtivo } from './lib/streak'
import Aprender from './pages/Aprender'
import Login from './pages/Login'
import Perfil from './pages/Perfil'
import Revisao from './pages/Revisao'
import Simulados from './pages/Simulados'

const TAB_TITLES: Record<TabId, string> = {
  aprender: 'Aprender',
  revisao: 'Revisão',
  simulados: 'Simulados',
  perfil: 'Perfil',
}

function BackgroundFx() {
  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-0 overflow-hidden">
      <div className="absolute -top-36 left-1/2 h-80 w-[38rem] -translate-x-1/2 rounded-full bg-emerald-500/10 blur-3xl" />
      <div className="absolute top-1/2 -right-24 h-64 w-64 rounded-full bg-emerald-500/[0.05] blur-3xl" />
      <div className="tactical-grid absolute inset-0 opacity-60 [mask-image:linear-gradient(to_bottom,black,transparent_42%)]" />
    </div>
  )
}

function SplashScreen() {
  return (
    <div className="relative flex min-h-dvh flex-col items-center justify-center overflow-hidden bg-zinc-950 px-6 text-center">
      <BackgroundFx />
      <motion.div
        initial={{ opacity: 0, scale: 0.92 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ duration: 0.4, ease: 'easeOut' }}
        className="relative z-10 flex flex-col items-center"
      >
        <img
          src={`${import.meta.env.BASE_URL}icon-512.png`}
          alt=""
          width={84}
          height={84}
          className="h-[84px] w-[84px] rounded-3xl shadow-2xl shadow-emerald-950/60 ring-1 ring-white/10"
        />
        <p className="mt-5 font-display text-lg font-bold text-zinc-100">Missão PMPE 2026</p>
        <p className="mt-1 text-xs text-zinc-500">Preparando o terreno...</p>
        <LoaderCircle className="mt-5 h-5 w-5 animate-spin text-emerald-400" aria-hidden="true" />
      </motion.div>
    </div>
  )
}

function AppShell() {
  const { profile, profileLoading } = useAuth()
  const [tab, setTab] = useState<TabId>('aprender')

  const trocarAba = useCallback((proxima: TabId) => setTab(proxima), [])

  return (
    <div className="relative min-h-dvh overflow-x-hidden bg-zinc-950 text-zinc-100">
      <BackgroundFx />

      <TopBar
        title={TAB_TITLES[tab]}
        streak={streakAtivo(profile?.streak_dias ?? 0, profile?.ultima_atividade ?? null)}
        xp={profile?.pontos_totais ?? 0}
        loading={profileLoading && !profile}
      />

      <main
        className="relative z-10 mx-auto w-full max-w-md px-4"
        style={{
          paddingTop: 'calc(env(safe-area-inset-top) + 4.75rem)',
          paddingBottom: 'calc(env(safe-area-inset-bottom) + 7rem)',
        }}
      >
        <AnimatePresence mode="wait" initial={false}>
          <motion.div
            key={tab}
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22, ease: [0.22, 1, 0.36, 1] }}
          >
            {tab === 'aprender' && <Aprender />}
            {tab === 'revisao' && <Revisao />}
            {tab === 'simulados' && <Simulados />}
            {tab === 'perfil' && <Perfil />}
          </motion.div>
        </AnimatePresence>
      </main>

      <BottomNav active={tab} onChange={trocarAba} />
    </div>
  )
}

function AppGate() {
  const { session, loading } = useAuth()

  if (loading) return <SplashScreen />

  return (
    <AnimatePresence mode="wait" initial={false}>
      {session ? (
        <motion.div
          key="app"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.2 }}
        >
          <AppShell />
        </motion.div>
      ) : (
        <motion.div
          key="login"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.2 }}
        >
          <Login />
        </motion.div>
      )}
    </AnimatePresence>
  )
}

export default function App() {
  return (
    <MotionConfig reducedMotion="user">
      <AuthProvider>
        <AppGate />
      </AuthProvider>
    </MotionConfig>
  )
}
