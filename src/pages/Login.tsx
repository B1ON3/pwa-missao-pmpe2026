import { useState, type FormEvent } from 'react'
import { AnimatePresence, motion } from 'framer-motion'
import {
  CircleAlert,
  CircleCheck,
  Eye,
  EyeOff,
  LoaderCircle,
  Lock,
  LogIn,
  Mail,
  Star,
  User,
  UserPlus,
} from 'lucide-react'
import { useAuth } from '../contexts/AuthContext'
import { isSupabaseConfigured } from '../lib/supabase'

type Mode = 'entrar' | 'cadastro'

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

const INPUT_CLASS =
  'h-12 w-full rounded-xl border border-zinc-800 bg-zinc-950/70 pr-4 pl-11 text-base text-zinc-100 placeholder:text-zinc-600 outline-none transition focus:border-emerald-500/60 focus:ring-2 focus:ring-emerald-500/20'

const LABEL_CLASS = 'mb-1.5 block text-[11px] font-semibold tracking-[0.14em] text-zinc-400 uppercase'

export default function Login() {
  const { signIn, signUp } = useAuth()

  const [mode, setMode] = useState<Mode>('entrar')
  const [nome, setNome] = useState('')
  const [email, setEmail] = useState('')
  const [senha, setSenha] = useState('')
  const [mostrarSenha, setMostrarSenha] = useState(false)
  const [erro, setErro] = useState<string | null>(null)
  const [aviso, setAviso] = useState<string | null>(null)
  const [enviando, setEnviando] = useState(false)

  const isCadastro = mode === 'cadastro'

  function trocarModo(proximo: Mode) {
    if (enviando || proximo === mode) return
    setMode(proximo)
    setErro(null)
    setAviso(null)
  }

  async function handleSubmit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    if (enviando) return

    setErro(null)
    setAviso(null)

    const emailLimpo = email.trim()

    if (isCadastro && nome.trim().length < 2) {
      setErro('Informe seu nome (ex.: Bione ou Duda).')
      return
    }
    if (!EMAIL_REGEX.test(emailLimpo)) {
      setErro('Digite um e-mail válido.')
      return
    }
    if (isCadastro && senha.length < 6) {
      setErro('A senha precisa ter pelo menos 6 caracteres.')
      return
    }
    if (!isCadastro && senha.length === 0) {
      setErro('Digite sua senha.')
      return
    }

    setEnviando(true)
    try {
      if (isCadastro) {
        const result = await signUp(nome, emailLimpo, senha)
        if (result.error) {
          setErro(result.error)
          return
        }
        if (result.needsEmailConfirmation) {
          setAviso(
            'Conta criada! Enviamos um link de confirmação para o seu e-mail. Depois de confirmar, é só entrar.',
          )
          setMode('entrar')
          setSenha('')
        }
        // Se a sessão já foi criada, o App troca para o painel automaticamente.
      } else {
        const result = await signIn(emailLimpo, senha)
        if (result.error) setErro(result.error)
      }
    } finally {
      setEnviando(false)
    }
  }

  return (
    <div className="relative min-h-dvh overflow-x-hidden bg-zinc-950 text-zinc-100">
      {/* Fundo tático */}
      <div aria-hidden="true" className="pointer-events-none absolute inset-0 overflow-hidden">
        <div className="absolute -top-40 left-1/2 h-96 w-[42rem] -translate-x-1/2 rounded-full bg-emerald-500/15 blur-3xl" />
        <div className="absolute top-1/3 -left-24 h-64 w-64 rounded-full bg-emerald-500/10 blur-3xl" />
        <div className="tactical-grid absolute inset-0 [mask-image:radial-gradient(ellipse_80%_58%_at_50%_0%,black,transparent)]" />
      </div>

      <div
        className="relative z-10 mx-auto flex min-h-dvh w-full max-w-md flex-col px-5"
        style={{
          paddingTop: 'calc(env(safe-area-inset-top) + 1.5rem)',
          paddingBottom: 'calc(env(safe-area-inset-bottom) + 1.5rem)',
        }}
      >
        <motion.div
          initial={{ opacity: 0, y: 14 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.45, ease: [0.22, 1, 0.36, 1] }}
          className="my-auto flex flex-col gap-6 py-4"
        >
          <header className="flex flex-col items-center text-center">
            <div className="relative">
              <div
                aria-hidden="true"
                className="absolute inset-0 -z-10 scale-125 rounded-[2rem] bg-emerald-500/25 blur-2xl"
              />
              <img
                src={`${import.meta.env.BASE_URL}icon-512.png`}
                alt="Emblema do Missão PMPE 2026"
                width={92}
                height={92}
                className="h-[92px] w-[92px] rounded-[26px] shadow-2xl shadow-emerald-950/60 ring-1 ring-white/10"
              />
            </div>

            <p className="mt-5 inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/80 px-3 py-1 text-[10px] font-semibold tracking-[0.2em] text-zinc-400 uppercase">
              <span className="h-1.5 w-1.5 rounded-full bg-emerald-400" aria-hidden="true" />
              Preparação • Instituto AOCP
            </p>

            <h1 className="mt-3 font-display text-[2rem] leading-tight font-bold tracking-tight text-zinc-50">
              Missão <span className="text-emerald-400">PMPE</span> 2026
            </h1>
            <p className="mt-1.5 max-w-xs text-sm leading-relaxed text-zinc-400">
              Disciplina, revisão e simulado na medida certa para vestir a farda.
            </p>
          </header>

          <section
            aria-label="Acesso à conta"
            className="rounded-3xl border border-zinc-800 bg-zinc-900/85 p-5 shadow-[0_24px_70px_-30px_rgba(0,0,0,0.9)] backdrop-blur-sm"
          >
            {!isSupabaseConfigured && (
              <div
                role="alert"
                className="mb-4 flex items-start gap-2.5 rounded-2xl border border-amber-500/30 bg-amber-500/10 p-3 text-xs leading-relaxed text-amber-200"
              >
                <CircleAlert className="mt-0.5 h-4 w-4 shrink-0 text-amber-400" aria-hidden="true" />
                <span>
                  Supabase não configurado. Adicione <strong>VITE_SUPABASE_URL</strong> e{' '}
                  <strong>VITE_SUPABASE_ANON_KEY</strong> ao arquivo <strong>.env</strong>.
                </span>
              </div>
            )}

            {/* Alternar Entrar / Criar Conta */}
            <div
              role="tablist"
              aria-label="Entrar ou criar conta"
              className="relative grid grid-cols-2 rounded-2xl border border-zinc-800 bg-zinc-950/70 p-1"
            >
              {(['entrar', 'cadastro'] as const).map((opcao) => {
                const ativo = mode === opcao
                return (
                  <button
                    key={opcao}
                    type="button"
                    role="tab"
                    aria-selected={ativo}
                    onClick={() => trocarModo(opcao)}
                    className={`relative z-10 flex h-10 items-center justify-center rounded-xl text-sm font-semibold transition-colors ${
                      ativo ? 'text-emerald-300' : 'text-zinc-400 hover:text-zinc-200'
                    }`}
                  >
                    {ativo && (
                      <motion.span
                        layoutId="login-mode-pill"
                        className="absolute inset-0 -z-10 rounded-xl border border-emerald-500/30 bg-emerald-500/10"
                        transition={{ type: 'spring', stiffness: 500, damping: 38 }}
                      />
                    )}
                    {opcao === 'entrar' ? 'Entrar' : 'Criar Conta'}
                  </button>
                )
              })}
            </div>

            <form onSubmit={handleSubmit} noValidate className="mt-5 flex flex-col gap-4">
              <AnimatePresence initial={false}>
                {isCadastro && (
                  <motion.div
                    key="campo-nome"
                    initial={{ opacity: 0, height: 0 }}
                    animate={{ opacity: 1, height: 'auto' }}
                    exit={{ opacity: 0, height: 0 }}
                    transition={{ duration: 0.24, ease: 'easeOut' }}
                    className="overflow-hidden"
                  >
                    <div className="px-0.5 pt-0.5 pb-0.5">
                      <label htmlFor="nome" className={LABEL_CLASS}>
                        Nome
                      </label>
                      <div className="relative">
                        <User
                          className="pointer-events-none absolute top-1/2 left-3.5 h-[18px] w-[18px] -translate-y-1/2 text-zinc-500"
                          aria-hidden="true"
                        />
                        <input
                          id="nome"
                          name="nome"
                          type="text"
                          value={nome}
                          onChange={(event) => setNome(event.target.value)}
                          placeholder="Ex.: Bione ou Duda"
                          autoComplete="name"
                          autoCapitalize="words"
                          enterKeyHint="next"
                          maxLength={40}
                          disabled={enviando}
                          className={INPUT_CLASS}
                        />
                      </div>
                    </div>
                  </motion.div>
                )}
              </AnimatePresence>

              <div>
                <label htmlFor="email" className={LABEL_CLASS}>
                  E-mail
                </label>
                <div className="relative">
                  <Mail
                    className="pointer-events-none absolute top-1/2 left-3.5 h-[18px] w-[18px] -translate-y-1/2 text-zinc-500"
                    aria-hidden="true"
                  />
                  <input
                    id="email"
                    name="email"
                    type="email"
                    value={email}
                    onChange={(event) => setEmail(event.target.value)}
                    placeholder="voce@email.com"
                    autoComplete="email"
                    inputMode="email"
                    autoCapitalize="none"
                    autoCorrect="off"
                    spellCheck={false}
                    enterKeyHint="next"
                    disabled={enviando}
                    className={INPUT_CLASS}
                  />
                </div>
              </div>

              <div>
                <label htmlFor="senha" className={LABEL_CLASS}>
                  Senha
                </label>
                <div className="relative">
                  <Lock
                    className="pointer-events-none absolute top-1/2 left-3.5 h-[18px] w-[18px] -translate-y-1/2 text-zinc-500"
                    aria-hidden="true"
                  />
                  <input
                    id="senha"
                    name="senha"
                    type={mostrarSenha ? 'text' : 'password'}
                    value={senha}
                    onChange={(event) => setSenha(event.target.value)}
                    placeholder={isCadastro ? 'Mínimo de 6 caracteres' : 'Sua senha'}
                    autoComplete={isCadastro ? 'new-password' : 'current-password'}
                    autoCapitalize="none"
                    autoCorrect="off"
                    spellCheck={false}
                    enterKeyHint="done"
                    disabled={enviando}
                    className={`${INPUT_CLASS} pr-12`}
                  />
                  <button
                    type="button"
                    onClick={() => setMostrarSenha((valor) => !valor)}
                    aria-label={mostrarSenha ? 'Ocultar senha' : 'Mostrar senha'}
                    className="absolute top-1/2 right-2 flex h-9 w-9 -translate-y-1/2 items-center justify-center rounded-lg text-zinc-500 transition-colors active:bg-zinc-800 active:text-zinc-200"
                  >
                    {mostrarSenha ? (
                      <EyeOff className="h-[18px] w-[18px]" aria-hidden="true" />
                    ) : (
                      <Eye className="h-[18px] w-[18px]" aria-hidden="true" />
                    )}
                  </button>
                </div>
              </div>

              <AnimatePresence initial={false} mode="popLayout">
                {erro && (
                  <motion.div
                    key="erro"
                    role="alert"
                    initial={{ opacity: 0, y: -6 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0, y: -6 }}
                    transition={{ duration: 0.18 }}
                    className="flex items-start gap-2.5 rounded-2xl border border-red-500/30 bg-red-500/10 p-3 text-[13px] leading-snug text-red-200"
                  >
                    <CircleAlert
                      className="mt-0.5 h-4 w-4 shrink-0 text-red-400"
                      aria-hidden="true"
                    />
                    <span>{erro}</span>
                  </motion.div>
                )}
                {aviso && (
                  <motion.div
                    key="aviso"
                    role="status"
                    initial={{ opacity: 0, y: -6 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0, y: -6 }}
                    transition={{ duration: 0.18 }}
                    className="flex items-start gap-2.5 rounded-2xl border border-emerald-500/30 bg-emerald-500/10 p-3 text-[13px] leading-snug text-emerald-200"
                  >
                    <CircleCheck
                      className="mt-0.5 h-4 w-4 shrink-0 text-emerald-400"
                      aria-hidden="true"
                    />
                    <span>{aviso}</span>
                  </motion.div>
                )}
              </AnimatePresence>

              <motion.button
                type="submit"
                disabled={enviando}
                whileTap={enviando ? undefined : { scale: 0.98 }}
                className="mt-1 flex h-[52px] w-full items-center justify-center gap-2 rounded-2xl bg-emerald-500 px-4 text-base font-semibold text-zinc-950 shadow-[0_14px_34px_-14px_rgba(16,185,129,0.9)] transition-colors hover:bg-emerald-400 active:bg-emerald-400 disabled:cursor-not-allowed disabled:opacity-60"
              >
                {enviando ? (
                  <>
                    <LoaderCircle className="h-5 w-5 animate-spin" aria-hidden="true" />
                    {isCadastro ? 'Criando conta...' : 'Entrando...'}
                  </>
                ) : isCadastro ? (
                  <>
                    <UserPlus className="h-5 w-5" aria-hidden="true" />
                    Criar conta
                  </>
                ) : (
                  <>
                    <LogIn className="h-5 w-5" aria-hidden="true" />
                    Entrar
                  </>
                )}
              </motion.button>

              {isCadastro && (
                <p className="text-center text-xs leading-relaxed text-zinc-500">
                  Seu perfil é criado automaticamente com 0 XP e streak 0.
                </p>
              )}
            </form>
          </section>

          <footer className="rounded-2xl border border-zinc-800/80 bg-zinc-900/60 px-5 py-4 text-center backdrop-blur-sm">
            <div className="mb-2 flex items-center justify-center gap-1.5 text-amber-400">
              <Star className="h-3 w-3 fill-current" aria-hidden="true" />
              <span className="text-[10px] font-semibold tracking-[0.22em] uppercase">
                Nossa missão
              </span>
              <Star className="h-3 w-3 fill-current" aria-hidden="true" />
            </div>
            <p className="text-[13px] leading-relaxed text-zinc-300">
              Criado para Mateus Bione e Duda Rodrigues fardarem juntos no final do proximo ano. O único objetivo:
              irmãos de farda.
            </p>
          </footer>
        </motion.div>
      </div>
    </div>
  )
}
