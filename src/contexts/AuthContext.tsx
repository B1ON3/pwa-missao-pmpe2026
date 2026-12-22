import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from 'react'
import type { Session, User } from '@supabase/supabase-js'
import { isSupabaseConfigured, supabase } from '../lib/supabase'
import type { Profile } from '../types/database'

interface AuthActionResult {
  error: string | null
}

interface SignUpResult extends AuthActionResult {
  needsEmailConfirmation: boolean
}

interface AuthContextValue {
  session: Session | null
  user: User | null
  profile: Profile | null
  /** true enquanto a sessão inicial está sendo recuperada do armazenamento local */
  loading: boolean
  /** true enquanto o profile do usuário logado é carregado/criado */
  profileLoading: boolean
  signIn: (email: string, password: string) => Promise<AuthActionResult>
  signUp: (nome: string, email: string, password: string) => Promise<SignUpResult>
  signOut: () => Promise<void>
  refreshProfile: () => Promise<void>
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

const NOT_CONFIGURED_MESSAGE =
  'Conexão com o Supabase não configurada. Adicione VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY ao arquivo .env.'

function translateAuthError(message: string, code?: string): string {
  const full = `${code ?? ''} ${message}`.toLowerCase()

  if (full.includes('invalid login credentials') || full.includes('invalid_credentials')) {
    return 'E-mail ou senha incorretos. Confira e tente de novo.'
  }
  if (full.includes('email not confirmed') || full.includes('email_not_confirmed')) {
    return 'Confirme seu e-mail antes de entrar. Olhe sua caixa de entrada.'
  }
  if (full.includes('user already registered') || full.includes('email_exists')) {
    return 'Este e-mail já está cadastrado. Faça login.'
  }
  if (full.includes('weak_password') || full.includes('password should be')) {
    return 'Senha fraca. Use pelo menos 6 caracteres.'
  }
  if (
    full.includes('unable to validate email') ||
    full.includes('email_address_invalid') ||
    full.includes('invalid format')
  ) {
    return 'E-mail inválido. Verifique e tente novamente.'
  }
  if (full.includes('rate limit') || full.includes('over_')) {
    return 'Muitas tentativas em pouco tempo. Aguarde alguns instantes.'
  }
  if (
    full.includes('failed to fetch') ||
    full.includes('networkerror') ||
    full.includes('load failed')
  ) {
    return 'Não foi possível conectar. Verifique sua internet e tente novamente.'
  }
  return 'Algo deu errado por aqui. Tente novamente em instantes.'
}

function resolveNome(user: User, nomeOverride?: string): string {
  const fromOverride = nomeOverride?.trim()
  if (fromOverride) return fromOverride

  const metadataNome = user.user_metadata?.nome
  if (typeof metadataNome === 'string' && metadataNome.trim()) return metadataNome.trim()

  const emailPrefix = user.email?.split('@')[0]?.trim()
  return emailPrefix || 'Recruta'
}

/**
 * Busca o profile do usuário. Se ainda não existir, cria automaticamente
 * com pontos_totais = 0 e streak_dias = 0 (idempotente).
 */
async function fetchOrCreateProfile(user: User, nomeOverride?: string): Promise<Profile | null> {
  const { data: existing, error: selectError } = await supabase
    .from('profiles')
    .select('*')
    .eq('id', user.id)
    .maybeSingle()

  if (selectError) {
    console.error('[AuthContext] Erro ao buscar profile:', selectError.message)
  }

  if (existing) return existing as Profile

  const nome = resolveNome(user, nomeOverride)
  const { error: upsertError } = await supabase.from('profiles').upsert(
    {
      id: user.id,
      nome,
      pontos_totais: 0,
      streak_dias: 0,
    },
    { onConflict: 'id', ignoreDuplicates: true },
  )

  if (upsertError) {
    console.error('[AuthContext] Erro ao criar profile:', upsertError.message)
    return null
  }

  const { data: created, error: refetchError } = await supabase
    .from('profiles')
    .select('*')
    .eq('id', user.id)
    .maybeSingle()

  if (refetchError) {
    console.error('[AuthContext] Erro ao recarregar profile:', refetchError.message)
    return null
  }

  return (created as Profile | null) ?? null
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [session, setSession] = useState<Session | null>(null)
  const [profile, setProfile] = useState<Profile | null>(null)
  const [loading, setLoading] = useState(true)
  const [profileLoading, setProfileLoading] = useState(false)
  const initialSessionHandled = useRef(false)

  useEffect(() => {
    let active = true

    // Fallback: garante que o loading inicial termine mesmo se o evento
    // INITIAL_SESSION não disparar (ex.: falha de rede/storage).
    supabase.auth
      .getSession()
      .then(({ data }) => {
        if (!active || initialSessionHandled.current) return
        initialSessionHandled.current = true
        setSession(data.session ?? null)
        setLoading(false)
      })
      .catch((error: unknown) => {
        console.error('[AuthContext] Erro ao recuperar sessão:', error)
        if (!active || initialSessionHandled.current) return
        initialSessionHandled.current = true
        setLoading(false)
      })

    const { data: subscription } = supabase.auth.onAuthStateChange((_event, nextSession) => {
      if (!active) return
      initialSessionHandled.current = true
      setSession(nextSession)
      setLoading(false)
    })

    return () => {
      active = false
      subscription.subscription.unsubscribe()
    }
  }, [])

  const userId = session?.user?.id ?? null

  // Sempre que o usuário autenticado muda, garante que o profile exista.
  useEffect(() => {
    if (!userId || !session?.user) {
      setProfile(null)
      setProfileLoading(false)
      return
    }

    let cancelled = false
    const user = session.user
    setProfileLoading(true)

    fetchOrCreateProfile(user)
      .then((loaded) => {
        if (cancelled) return
        if (loaded) setProfile(loaded)
        setProfileLoading(false)
      })
      .catch((error: unknown) => {
        console.error('[AuthContext] Falha inesperada ao carregar profile:', error)
        if (!cancelled) setProfileLoading(false)
      })

    return () => {
      cancelled = true
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [userId])

  const refreshProfile = useCallback(async () => {
    const user = session?.user
    if (!user) return

    setProfileLoading(true)
    try {
      const loaded = await fetchOrCreateProfile(user)
      if (loaded) setProfile(loaded)
    } finally {
      setProfileLoading(false)
    }
  }, [session])

  const signIn = useCallback(async (email: string, password: string): Promise<AuthActionResult> => {
    if (!isSupabaseConfigured) return { error: NOT_CONFIGURED_MESSAGE }

    try {
      const { data, error } = await supabase.auth.signInWithPassword({
        email: email.trim().toLowerCase(),
        password,
      })

      if (error) {
        console.error('[AuthContext] signIn:', error.message)
        return { error: translateAuthError(error.message, error.code) }
      }

      // Garante o profile imediatamente (o effect do onAuthStateChange também roda).
      if (data.user) {
        const loaded = await fetchOrCreateProfile(data.user)
        if (loaded) setProfile(loaded)
      }

      return { error: null }
    } catch (error) {
      console.error('[AuthContext] signIn inesperado:', error)
      return { error: translateAuthError(error instanceof Error ? error.message : '') }
    }
  }, [])

  const signUp = useCallback(
    async (nome: string, email: string, password: string): Promise<SignUpResult> => {
      if (!isSupabaseConfigured) {
        return { error: NOT_CONFIGURED_MESSAGE, needsEmailConfirmation: false }
      }

      const nomeLimpo = nome.trim()

      try {
        const { data, error } = await supabase.auth.signUp({
          email: email.trim().toLowerCase(),
          password,
          options: {
            data: { nome: nomeLimpo },
            // No GitHub Pages o app vive em /pwa-missao-pmpe2026/; o link do e-mail
            // precisa voltar para a mesma base (na raiz, em dev, continua "/").
            emailRedirectTo: new URL(import.meta.env.BASE_URL, window.location.origin).toString(),
          },
        })

        if (error) {
          console.error('[AuthContext] signUp:', error.message)
          return {
            error: translateAuthError(error.message, error.code),
            needsEmailConfirmation: false,
          }
        }

        // Com confirmação de e-mail ativa, o Supabase "ofusca" e-mails já existentes
        // retornando um usuário sem identities.
        if (data.user && Array.isArray(data.user.identities) && data.user.identities.length === 0) {
          return {
            error: 'Este e-mail já está cadastrado. Faça login.',
            needsEmailConfirmation: false,
          }
        }

        if (data.session && data.user) {
          // Cadastro já autenticado: cria o profile na hora (0 XP e streak 0).
          // Caso a confirmação de e-mail esteja pendente, o profile é criado
          // automaticamente no primeiro login (fetchOrCreateProfile).
          const loaded = await fetchOrCreateProfile(data.user, nomeLimpo)
          if (loaded) setProfile(loaded)

          return { error: null, needsEmailConfirmation: false }
        }

        return { error: null, needsEmailConfirmation: true }
      } catch (error) {
        console.error('[AuthContext] signUp inesperado:', error)
        return {
          error: translateAuthError(error instanceof Error ? error.message : ''),
          needsEmailConfirmation: false,
        }
      }
    },
    [],
  )

  const signOut = useCallback(async () => {
    try {
      const { error } = await supabase.auth.signOut()
      if (error) console.error('[AuthContext] signOut:', error.message)
    } catch (error) {
      console.error('[AuthContext] signOut inesperado:', error)
    } finally {
      setProfile(null)
      setSession(null)
    }
  }, [])

  const value = useMemo<AuthContextValue>(
    () => ({
      session,
      user: session?.user ?? null,
      profile,
      loading,
      profileLoading,
      signIn,
      signUp,
      signOut,
      refreshProfile,
    }),
    [session, profile, loading, profileLoading, signIn, signUp, signOut, refreshProfile],
  )

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}

export function useAuth(): AuthContextValue {
  const context = useContext(AuthContext)
  if (!context) {
    throw new Error('useAuth precisa ser usado dentro de <AuthProvider>.')
  }
  return context
}
